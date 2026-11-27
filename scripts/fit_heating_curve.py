import numpy as np
import matplotlib.pyplot as plt

# Données des points
x_points = np.array([0, 20, 40, 60, 80, 100, 120, 140, 160, 180, 200, 220, 240, 260, 280, 300])
y_points = np.array([20.48878513528458, 26.765220386508666, 33.1667751714519, 40.20206167446994, 45.203934060959774, 48.50909162315184, 50.67299223586825, 52.09814651034223, 53.23190957268118, 53.84752157820866, 54.598247471638786, 55.13689631457367, 55.56187105555019, 55.812196012619346, 55.959876658032066, 56.1375259331021])

# Ajustement d'une fonction polynomiale
coefficients = np.polyfit(x_points, y_points, deg=5)  # Choisir le degré du polynôme (ici 3)

# Création de la fonction polynomiale
polynomial = np.poly1d(coefficients)

# Affichage de l'équation
print("L'équation de la courbe est :\n", polynomial)

# Génération de valeurs x pour tracer la courbe
x_values = np.linspace(0, 300, 1000)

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
