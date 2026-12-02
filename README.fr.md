# Asservissement en température d'une résistance chauffante

**STM32 NUCLEO-F411RE · thermistance CTN · correcteur PI · carte KiCad**

*[English version](README.md)*

![Vue 3D de la carte](docs/img/pcb_3d.png)

Une résistance chauffante de 15 W est maintenue à une température de consigne par un correcteur PI exécuté sur un STM32F411. Une thermistance CTN mesure la température à travers un pont et un amplificateur d'instrumentation. Un MOSFET logique, commuté à 1 kHz, règle la puissance de chauffe. Le projet couvre toute la chaîne : caractérisation du capteur, identification d'un modèle thermique à partir d'un essai de chauffe, conception du correcteur, carte fille pour la Nucleo et firmware.

C'est à l'origine un projet IPS de l'ENIB (instrumentation et traitement du signal, printemps 2024, groupe C-1). En 2026, tout le projet a été relu et refait : l'analyse, la carte (passée d'Eagle à KiCad) et le firmware. La [liste des corrections](#ce-qui-a-changé-dans-la-révision-de-2026) montre ce qui n'allait pas dans la première version.

| | |
|---|---|
| Modèle thermique | premier ordre avec retard : C = 27,2 J/K, G = 0,378 W/K, τ = 72 s, L = 6,3 s |
| Correcteur | PI, Kp = 2 W/K, Ki = 0,04 W/(K·s), exécuté toutes les 100 ms, puissance limitée à 0–15 W avec anti-emballement |
| Stabilité | marge de phase 59°, marge de gain 10,5 dB sur le modèle identifié |
| Réponse simulée | consigne de 50 °C atteinte sans dépassement, à ±0,5 K après 164 s |
| Mesure de température | Steinhart-Hart, < 0,12 K par rapport à la table de la fiche technique ; environ 0,025 K par pas d'ADC à 50 °C |
| Carte | 2 couches, composants traversants, format Arduino Uno ; ERC et DRC KiCad : 0 erreur, 0 avertissement |
| Firmware | C au niveau registres, 6,7 ko de flash ; 634 vérifications sur PC réussies, dont une boucle fermée comparée au modèle Python |

> **État :** la nouvelle carte et le nouveau firmware sont vérifiés par l'ERC et le DRC de KiCad, par simulation et par des tests sur PC, mais ils n'ont pas encore été fabriqués et essayés sur le banc. Les données de l'essai de chauffe viennent du prototype de 2024.

## Fonctionnement

```mermaid
flowchart LR
    PSU[Alimentation 15 V] --> HEATER[Résistance 15 W]
    HEATER --> Q1[IRLZ34N]
    Q1 --> SHUNT[Shunt 50 mOhm]
    DRV[Driver MIC4427, 5 V] --> Q1
    SHUNT --> IAMP[AD623, G = 24,3]
    NTC[CTN 47 k] --> BRIDGE[Pont]
    BRIDGE --> TAMP[AD623, G = 2]
    PSU --> DIV[Diviseur 47 k / 10 k]
    subgraph MCU[NUCLEO-F411RE]
        ADC[ADC1] --> PI[PI toutes les 100 ms] --> PWM[PWM TIM3 1 kHz]
    end
    TAMP -- PB0 --> ADC
    IAMP -- PA0 --> ADC
    DIV -- PA1 --> ADC
    PWM -- PB5 --> DRV
```

1. **Température.** La CTN (EPCOS B57045K473K, 47 kΩ à 25 °C) est placée dans un pont alimenté par le 3,3 V de la Nucleo. Un AD623 de gain 2 amplifie la différence entre la branche de la CTN et une branche de référence. La sortie couvre 0 à 100 °C (0,06 V à 2,66 V) et reste dans les limites de l'AD623 alimenté en 3,3 V (entrées jusqu'à 1,8 V, sortie jusqu'à 2,8 V). L'ADC a pour référence ce même 3,3 V : la mesure ne dépend pas de la valeur exacte de l'alimentation. Le firmware reconvertit le code ADC en résistance, puis en température avec l'équation de Steinhart-Hart ajustée sur la table de la fiche technique.
2. **Puissance.** La résistance est commutée côté masse par un IRLZ34N. La résistance à l'état passant de ce MOSFET n'est spécifiée qu'à partir de V_GS = 4 V : un driver MIC4427 commande donc la grille en 5 V au lieu des 3,3 V du GPIO. Des résistances de rappel maintiennent la chauffe coupée pendant le reset du microcontrôleur.
3. **Courant et alimentation.** Un second AD623 lit le shunt de 50 mΩ (1,21 V par ampère). Un filtre RC moyenne le courant de la PWM et un diviseur mesure l'alimentation 15 V. Le firmware en déduit la résistance de chauffe, ce qui lui permet de convertir la puissance demandée par le PI en rapport cyclique : D = P·R_h / V_s².
4. **Régulation.** Le correcteur travaille en puissance, l'entrée du modèle thermique. La période fixe de 100 ms vient du SysTick. La sortie est limitée à ce que la résistance peut réellement fournir, et l'intégrateur s'arrête quand cette limite est atteinte (anti-emballement).

## Analyse : des mesures au correcteur

L'analyse est dans [`notebooks/thermal_model_and_pi.ipynb`](notebooks/thermal_model_and_pi.ipynb) (en français, avec ses sorties enregistrées). [`scripts/thermal.py`](scripts/thermal.py) reprend les mêmes calculs sous forme de module, et [`scripts/make_figures.py`](scripts/make_figures.py) affiche les valeurs utilisées par le firmware et trace les figures ci-dessous.

**Modèle thermique.** Le bilan d'énergie de la résistance s'écrit C·dT/dt = P − G·(T − T_amb). Pendant l'essai de chauffe, la résistance recevait 12 W et la résistance de la CTN était relevée toutes les 20 s ([`data/heating_test_12W.csv`](data/heating_test_12W.csv)). Un ajustement du premier ordre laisse un résidu structuré au début, car le capteur voit la chauffe avec quelques secondes de retard. L'ajout d'un retard pur divise l'erreur par deux (0,23 K efficace).

![Identification du modèle thermique](docs/img/model_identification.png)

**Correcteur.** Sans retard, n'importe quel gain de PI paraît stable : c'est pour cela que l'étude de 2024 avait gardé Kp = 10 W/K. Avec le retard de 6,3 s, ce gain donne une marge de phase négative et la boucle oscille. Les nouveaux gains viennent de la méthode SIMC pour un premier ordre avec retard, avec une constante de temps en boucle fermée égale au retard : Kp = 2 W/K et Ti = 50 s. Le notebook les vérifie sur l'abaque de Black-Nichols et simule la boucle avec la limite de puissance, avec le même algorithme que le firmware.

![Simulation de la boucle PI](docs/img/pi_simulation.png)

Tenir 60 °C demanderait 14,6 W sur les 15 W disponibles, sans aucune marge pour rejeter une perturbation. La consigne par défaut est donc de 50 °C (10,8 W).

## Carte électronique

Le projet KiCad 10 est dans [`hardware/kicad`](hardware/kicad). C'est une carte fille qui s'enfiche sur les connecteurs Arduino de la NUCLEO-F411RE ; les barrettes mâles sont montées en face inférieure. Un [PDF du schéma](hardware/kicad/temperature_control_schematic.pdf) et la [nomenclature](hardware/kicad/bom.csv) sont fournis.

![Schéma](docs/img/schematic.png)

<p align="center"><img src="docs/img/pcb_layout.png" alt="Couches de cuivre et sérigraphie" width="560"></p>

| Repère | Valeur | Rôle |
|---|---|---|
| Q1 | IRLZ34N, TO-220 | interrupteur côté masse (55 V, 35 mΩ à V_GS = 10 V) |
| U1 | MIC4427YN, DIP-8 | driver de grille, alimenté en 5 V, entrée TTL |
| U2, U3 | AD623AN, DIP-8 | amplificateurs d'instrumentation (thermistance, courant) |
| D1 | 1N5819 | diode de roue libre aux bornes de la résistance |
| R9 | 0,05 Ω 1 % | shunt de courant |
| R1–R4 | 10 k, 10 k, 100 k, 4,7 k, 1 % | pont de mesure |
| R5, R7 | 100 k, 4,3 k, 1 % | résistances de gain (G = 2, G = 24,3) |
| R13, R14 | 47 k, 10 k, 1 % | diviseur de la tension d'alimentation |
| C1 | 100 µF 35 V | découplage du 15 V |
| J1, J2, J3 | borniers à vis, 5,08 mm | alimentation 15 V, résistance, CTN |

Notes de conception :

- Toutes les sorties analogiques restent dans la plage de l'ADC et dans les limites de l'AD623, y compris CTN débranchée (sortie à 0 V) ou en court-circuit (sortie saturée). Le firmware détecte les deux cas.
- La boucle du courant de chauffe (J1, J2, Q1, R9) reste courte, sur le bord gauche. La face inférieure est un plan de masse quasi continu sous la partie analogique.
- Les pistes de puissance font 1,2 mm de large (environ 2,7 A pour un échauffement de 10 °C sur un cuivre de 35 µm) ; les signaux sont en 0,4 mm. Les règles de conception imposent 0,25 mm d'isolement, et 0,3 mm pour les réseaux de puissance.
- La tolérance de la CTN (±10 % sur R25) représente à elle seule jusqu'à 2 K d'erreur environ. Un étalonnage en un point avec un thermomètre de référence fixe `NTC_T_OFFSET_C` dans le firmware.

## Firmware

[`firmware/IPS_Asserv`](firmware/IPS_Asserv) est un projet STM32CubeIDE. La HAL ne sert qu'à l'horloge et au SysTick ; les périphériques sont configurés au niveau des registres.

| Fichier | Contenu |
|---|---|
| [`Core/Src/main.c`](firmware/IPS_Asserv/Core/Src/main.c) | horloge à 84 MHz (HSI + PLL), boucle de 100 ms, chien de garde, télémétrie, LED d'état |
| [`Core/Src/board.c`](firmware/IPS_Asserv/Core/Src/board.c) | pilotes de la PWM TIM3, de l'ADC1, de l'USART2 et de la LED |
| [`Core/Src/control.c`](firmware/IPS_Asserv/Core/Src/control.c) | conversions des mesures, correcteur PI, rapport cyclique, sécurités ; C portable, sans accès aux registres |
| [`Core/Inc/control.h`](firmware/IPS_Asserv/Core/Inc/control.h) | toutes les constantes, avec leur origine (schéma ou notebook) |
| [`test/test_control.c`](firmware/IPS_Asserv/test/test_control.c) | test sur PC : conversions, boucle fermée sur le modèle thermique, défauts |

| Broche | Arduino | Fonction |
|---|---|---|
| PB5 | D4 | TIM3_CH2, PWM 1 kHz vers le driver de grille |
| PB0 | A3 | ADC1_IN8, thermistance |
| PA0 | A0 | ADC1_IN0, courant de chauffe |
| PA1 | A1 | ADC1_IN1, tension d'alimentation |
| PA2 | – | USART2_TX, port COM virtuel du ST-LINK, 115200 bauds |
| PA5 | D13 | LED utilisateur LD2 |

Toutes les 100 ms, le firmware moyenne 16 conversions par voie, exécute le PI et met à jour le rapport cyclique. Les défauts coupent la chauffe jusqu'au reset suivant : CTN débranchée ou en court-circuit, température au-dessus de 90 °C, alimentation au-dessus de 18 V, ou absence de courant alors que le rapport cyclique est élevé (résistance débranchée). Si l'alimentation 15 V manque, la chauffe est suspendue et l'intégrateur garde sa valeur. Si la boucle principale se bloque, le chien de garde indépendant réinitialise le microcontrôleur, ce qui coupe aussi la chauffe. La LED LD2 reste allumée pendant la régulation, clignote lentement sans le 15 V et rapidement après un défaut.

Chaque seconde, une ligne CSV part sur le port COM virtuel, prête à être enregistrée et tracée :

```
time_s,temp_c,setpoint_c,power_cmd_w,duty_pct,current_a,supply_v,r_heater_ohm,state
123.4,49.88,50.0,10.80,57.6,0.720,15.02,12.0,RUN
```

## Compiler et lancer

**Analyse** (Python 3.10 ou plus récent) :

```bash
pip install -r requirements.txt
python scripts/make_figures.py                       # valeurs pour le firmware et figures de docs/img
jupyter lab notebooks/thermal_model_and_pi.ipynb
```

**Firmware** : importer `firmware/IPS_Asserv` dans STM32CubeIDE (*File > Import > Existing Projects into Workspace*), compiler et flasher. Sans l'IDE, le Makefile compile les mêmes sources avec la chaîne Arm GNU :

```bash
cd firmware/IPS_Asserv
make                 # build/IPS_Asserv.bin : le copier sur le lecteur NOD_F411RE pour flasher
make test            # test de control.c sur PC (nécessite un gcc natif)
```

La consigne et les gains sont dans `Core/Inc/control.h`.

**Carte** : ouvrir `hardware/kicad/temperature_control.kicad_pro` avec KiCad 10 ou plus récent. Les fichiers de fabrication s'exportent depuis l'éditeur de PCB ou avec `kicad-cli pcb export gerbers` et `kicad-cli pcb export drill`.

## Organisation du dépôt

```
data/                  essai de chauffe (12 W) et table de la CTN en CSV ; tableur d'origine
docs/img/              figures et rendus de la carte
firmware/IPS_Asserv/   projet STM32CubeIDE, Makefile, test sur PC
hardware/kicad/        projet KiCad, PDF du schéma, nomenclature
notebooks/             thermistance, solveurs numériques, identification du modèle, conception du PI
scripts/               la même analyse sous forme de module Python, et le script des figures
```

## Ce qui a changé dans la révision de 2026

| | Version de 2024 | Révision de 2026 |
|---|---|---|
| Étage de puissance | MOSFET N côté alimentation avec sa grille à 3,3 V : il ne pouvait pas allumer la résistance | IRLZ34N côté masse, grille commandée en 5 V par un MIC4427 |
| Mesure de courant | AD623 câblé comme un amplificateur différentiel à AOP, gain ≈ 99 : la sortie aurait saturé vers 0,6 A | AD623 directement aux bornes d'un shunt côté masse, G = 24,3, pleine échelle à 2,3 A |
| Pont de la thermistance | gain ≈ 101, une résistance sans valeur, entrées hors de la plage de l'AD623 | pont dimensionné pour 0–100 °C dans les limites de l'AD623, G = 2, mesure ratiométrique |
| Broches | le schéma et le firmware n'utilisaient pas les mêmes broches | un seul brochage, commun au schéma et au firmware |
| Horloge | réglages du timer prévus pour 84 MHz alors que le MCU tournait à 16 MHz | PLL à 84 MHz, prédiviseur et débit série calculés à partir des horloges des bus |
| Température | polynôme du firmware en R/R25 alimenté en ohms ; mesures converties avec un polynôme de degré 9, jusqu'à 3,9 K trop hautes | Steinhart-Hart, erreur inférieure à 0,12 K |
| Modèle thermique | C = 23 J/K et G = 0,33 W/K, ajustés sur des températures fausses | C = 27,2 J/K, G = 0,378 W/K, plus un retard de 6,3 s |
| Correcteur | Kp = 10 W/K, instable avec le retard ; puissance négative possible ; pas d'anti-emballement ; période non respectée | Kp = 2, Ki = 0,04, puissance limitée à 0–15 W, anti-emballement, période fixe de 100 ms |
| Lecture du courant | valeurs brutes de l'ADC utilisées comme des ampères, division par zéro chauffe coupée | courant moyenné, résistance de chauffe estimée à partir de lui |
| Sécurité | aucune | capteur débranché ou en court-circuit, surchauffe, résistance débranchée, surtension, chien de garde |
| CAO de la carte | Eagle | KiCad 10, ERC et DRC sans erreur, schéma et PCB synchronisés |

## Améliorations possibles

- Fabriquer la carte, puis identifier à nouveau le modèle avec un essai indiciel enregistré par la télémétrie. Le retard de 6,3 s est estimé sur seulement 16 points.
- Accepter les changements de consigne par le port série au lieu de recompiler.
- Étalonner la CTN à deux températures pour corriger à la fois le décalage et la pente.

## Équipe

ENIB, groupe C-1 : Théo de Morais, Malo Follain, Tristan Roncin et Yonkeu Wandji.
