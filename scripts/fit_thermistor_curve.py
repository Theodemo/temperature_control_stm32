import numpy as np
import matplotlib.pyplot as plt

# Données des points
y_points = np.array([
    103.81, 73.707, 52.723, 37.988, 27.565, 20.142, 14.801, 10.976, 8.1744,
    6.1407, 4.6331, 3.5243, 2.6995, 2.0831, 1.6189, 1.2666, 1.0, 0.78351,
    0.62372, 0.49937, 0.40218, 0.32557, 0.26402, 0.21527, 0.17693, 0.14616,
    0.12097, 0.10053, 0.083761, 0.070039, 0.058937, 0.049777, 0.042146,
    0.035803
])
x_points = np.array([
    -55.0, -50.0, -45.0, -40.0, -35.0, -30.0, -25.0, -20.0, -15.0, -10.0,
    -5.0, 0.0, 5.0, 10.0, 15.0, 20.0, 25.0, 30.0, 35.0, 40.0, 45.0, 50.0,
    55.0, 60.0, 65.0, 70.0, 75.0, 80.0, 85.0, 90.0, 95.0, 100.0, 105.0,
    110.0
])

# Ajustement d'une fonction polynomiale
coefficients = np.polyfit(x_points, y_points, deg=5)  # Choisir le degré du polynôme (ici 3)

# Création de la fonction polynomiale
polynomial = np.poly1d(coefficients)

# Affichage de l'équation
print("L'équation de la courbe est :\n", polynomial)

# Génération de valeurs x pour tracer la courbe
x_values = np.linspace(-60, 160, 1000)

# Calcul des valeurs y correspondantes
y_values = polynomial(x_values)

# Tracer du graphique
plt.plot(x_points, y_points, 'o', label='Points')
plt.plot(x_values, y_values, label='Courbe trouvée')
plt.xlabel('x')
plt.ylabel('y')
plt.title('Ajustement de courbe polynomiale')
plt.legend()
plt.grid(True)
plt.show()
