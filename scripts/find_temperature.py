from scipy.optimize import fsolve
import numpy as np

# Définir l'équation de la courbe
def equation(x):
    return -3.182e-17 * x**9 + 1.846e-14 * x**8 - 4.26e-12 * x**7 + 5.025e-10 * x**6 - 3.404e-08 * x**5 + 1.731e-06 * x**4 - 0.0001023 * x**3 + 0.005682 * x**2 - 0.1986 * x + 3.532

# Fonction pour trouver la valeur de x correspondante à chaque valeur de y
def find_x_values(y_values):
    x_values = []
    for y in y_values:
        solution = fsolve(lambda x: equation(x) - y, 0)
        x_values.append(solution[0])
    return x_values

# Liste de valeurs de y en entrée
y_values_input = [
    1.18170212765957, 0.893617021276596, 0.697872340425532, 0.546808510638298,
    0.459574468085106, 0.406382978723404, 0.372765957446809, 0.351063829787234,
    0.334042553191489, 0.324893617021277, 0.313829787234043, 0.305957446808511,
    0.299787234042553, 0.296170212765957, 0.294042553191489, 0.291489361702128
]


# Trouver les valeurs correspondantes de x
x_values_output = find_x_values(y_values_input)

print("Liste des valeurs de x correspondant à chaque valeur de y:", x_values_output)
