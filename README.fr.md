# Asservissement en température d'une résistance chauffante – STM32 et thermistance CTN

*[English version](README.md)*

Régulation en boucle fermée de la température d'une résistance chauffante de 15 W. Une thermistance mesure la température, une **STM32 NUCLEO-F411RE** exécute un **correcteur PI**, et un MOSFET commandé en PWM règle la puissance de chauffe. Le projet couvre toute la chaîne : modélisation thermique, identification à partir de mesures, conception du correcteur, carte électronique et firmware. Projet IPS (instrumentation et traitement du signal) de l'ENIB, printemps 2024, groupe C-1.

![Identification du modèle et boucle PI](docs/img/model_and_pi.png)

## Démarche

1. **Caractéristique de la thermistance** : la table de résistance de l'EPCOS B57045K473K (CTN de 47 kΩ) issue de la fiche technique est ajustée par un polynôme, pour que le firmware puisse convertir une résistance en température (`scripts/fit_thermistor_curve.py`, `scripts/find_temperature.py`).
2. **Modèle thermique** : un bilan d'énergie du premier ordre, P·Cp·dT/dt = Pe − hc·(T − T0). Un essai de chauffe à 12 W (`data/`) donne **P·Cp ≈ 23 J/K** et **hc ≈ 0,33 W/K**, soit une constante de temps d'environ 70 s (`scripts/fit_heating_curve.py`, `notebooks/thermal_model_and_pi.ipynb`).
3. **Conception du correcteur** : le notebook résout le modèle avec les schémas d'Euler et RK2, établit la fonction de transfert, trace l'abaque de Black-Nichols et simule la boucle fermée avec un correcteur PI et une limite de puissance.
4. **Firmware** (`firmware/IPS_Asserv`), écrit au niveau des registres sur la STM32F411 :
   - La voie 1 du TIM2 (PA0) commande le MOSFET en PWM.
   - L'ADC1 lit la tension du pont de la thermistance et le courant dans le shunt.
   - La tension du pont est convertie en résistance (R1 = R3 = R4 = 47 kΩ, 3,3 V), puis en température avec le polynôme ajusté.
   - Correcteur PI (Kp = 10, Ki = 0,01) avec une consigne de 60 °C et une puissance de chauffe limitée à 15 W. Le rapport cyclique est calculé à partir de la puissance demandée et du courant mesuré.
5. **Carte** (`hardware/eagle`) : une carte fille qui s'enfiche sur la Nucleo, avec deux amplificateurs d'instrumentation AD623 (pont de la thermistance et shunt de courant), un MOSFET logique IRLZ34N, un shunt de 0,05 Ω et des borniers pour l'alimentation 15 V, la résistance chauffante et la thermistance.

La figure ci-dessus compare le modèle à la courbe de chauffe mesurée, et montre la boucle PI du firmware simulée sur ce modèle.

## Organisation du dépôt

```
firmware/IPS_Asserv/     projet STM32CubeIDE (NUCLEO-F411RE)
notebooks/               modèle thermique, solveurs numériques, conception et simulation du PI
scripts/                 ajustements de la thermistance et de la courbe de chauffe, figure ci-dessus
data/                    essai de chauffe : temps, résistance de la thermistance
hardware/eagle/          schéma (.sch) et carte (.brd) au format Eagle
docs/img/                figures
```

## Compiler et lancer

- **Firmware** : importer `firmware/IPS_Asserv` dans STM32CubeIDE (*File > Import > Existing Projects into Workspace*), compiler et flasher la NUCLEO-F411RE.
- **Carte** : ouvrir les fichiers Eagle dans Eagle / Fusion Electronics, ou les importer dans KiCad, qui sait lire les projets Eagle.
- **Figure** :
  ```bash
  pip install numpy matplotlib
  python scripts/plot_model_and_pi.py docs/img/model_and_pi.png
  ```

## Améliorations possibles

- La configuration du timer suppose une horloge APB1 à 84 MHz, alors que `SystemClock_Config` garde l'oscillateur interne à 16 MHz sans PLL : la PWM tourne donc moins vite que le 1 kHz demandé. Activer la PLL, ou calculer le prédiviseur à partir de `HAL_RCC_GetPCLK1Freq()`, corrigerait le problème.
- L'intégrale du PI suppose une période de 0,1 s, mais la boucle principale n'a pas de temporisation. Exécuter le correcteur dans une interruption de timer ferait correspondre la période d'échantillonnage.
- La mesure de courant utilise directement les valeurs brutes de l'ADC, et seule PA1 est configurée en entrée analogique.
- Un anti-emballement (anti-windup) sur le terme intégral supprimerait le léger dépassement visible en simulation.

## Équipe

Groupe C-1, ENIB : Théo de Morais, Malo Follain, Tristan Roncin et Yonkeu Wandji.
