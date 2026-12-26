import numpy as np
import matplotlib.pyplot as plt

def trenner(seite, aufgabe):
    print("\n" + "=" * 60)
    print(f"PDF Seite {seite} | {aufgabe}")
    print("=" * 60)

# ============================================================
# PDF Seite 16 | Python-Übung: Differenz zweier Vektoren
# ============================================================
trenner(16, "Python-Übung: Differenz von a = [1, 3, -2] und b = [1, 4, -1]")
a = np.array([[1],
              [3],
              [-2]])
b = np.array([[1],
              [4],
              [-1]])
differenz = a - b
print("Differenz a - b:")
print(differenz)
