import numpy as np

# Punkt P(2, 1) als Spaltenvektor (2x1-Matrix) definieren
P = np.array([[2],
              [1]])

print("Punkt P in Matrix-Schreibweise:")
print(P)

# Anzahl der Dimensionen (Koordinatenachsen x und y)
print("Anzahl der Dimensionen:", P.shape[0])
