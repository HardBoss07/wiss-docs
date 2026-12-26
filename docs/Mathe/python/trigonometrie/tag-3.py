import numpy as np

def trenner(seite, aufgabe):
    print("\n" + "=" * 60)
    print(f"PDF Seite {seite} | {aufgabe}")
    print("=" * 60)


# ============================================================
# PDF Seite 9 | Python-Übung: Punkt P(2; 1) als Matrix & Dimensionen
# ============================================================
trenner(9, "Python-Übung: Punkt P(2; 1) in Matrix-Schreibweise und Dimensionen")
P = np.array([[2],
              [1]])
print("Punkt P:")
print(P)
print("Anzahl der Dimensionen (shape[0]):", P.shape[0])


# ============================================================
# PDF Seite 10 | Python-Übung: Betrag und Einheitsvektor
# ============================================================
trenner(10, "Python-Übung: Betrag und Einheitsvektor von a = (1, 3, -2)")
a = np.array([[1],
              [3],
              [-2]])
betrag_a = np.linalg.norm(a)
einheitsvektor_a = a / betrag_a
print("Betrag von a:", betrag_a)
print("Einheitsvektor von a:")
print(einheitsvektor_a)


# ============================================================
# PDF Seite 11 | Python-Übung: Euklidische Norm in mehreren Dimensionen
# ============================================================
trenner(11, "Python-Übung: Euklidische Norm für v2, v3 und v5")
v2 = np.array([3, 4])
v3 = np.array([1, 2, 2])
v5 = np.array([1, -2, 3, 0, 4])
print("||v2|| =", np.linalg.norm(v2))
print("||v3|| =", np.linalg.norm(v3))
print("||v5|| =", np.linalg.norm(v5))


# ============================================================
# PDF Seite 14 | Python-Übung: 1-Norm, 2-Norm und ∞-Norm
# ============================================================
trenner(14, "Python-Übung: 1-Norm, 2-Norm und ∞-Norm für v = (3, -4, 1)")
v = np.array([3, -4, 1])
print("1-Norm (Manhattan):", np.linalg.norm(v, 1))
print("2-Norm (Euklidisch):", np.linalg.norm(v, 2))
print("∞-Norm (Maximum):", np.linalg.norm(v, np.inf))
