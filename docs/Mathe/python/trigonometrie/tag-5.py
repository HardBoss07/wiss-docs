import numpy as np
import matplotlib.pyplot as plt

def trenner(seite, aufgabe):
    print("\n" + "=" * 60)
    print(f"PDF Seite {seite} | {aufgabe}")
    print("=" * 60)

# ============================================================
# PDF Seite 20 | Python-Übung: Skalarmultiplikation
# ============================================================
trenner(20, "Python-Übung: Skalarmultiplikation von v = [2, 1] mit λ = 3 und λ = -2")
v = np.array([[2],
              [1]])
v_pos = 3 * v
v_neg = -2 * v
print("3 * v =\n", v_pos)
print("-2 * v =\n", v_neg)

plt.figure(figsize=(6, 6))
for vec, label, color in zip([v, v_pos, v_neg], ["v", "3*v", "-2*v"], ["blue", "green", "red"]):
    plt.quiver(0, 0, vec[0, 0], vec[1, 0], angles="xy", scale_units="xy", scale=1, color=color, label=label)
plt.xlim(-5, 7)
plt.ylim(-3, 4)
plt.axhline(0, color="black", linewidth=0.5)
plt.axvline(0, color="black", linewidth=0.5)
plt.grid(True, linestyle="--", alpha=0.6)
plt.legend()
plt.title("Seite 20: Skalarmultiplikation")
plt.show()

# ============================================================
# PDF Seite 21 | Python-Übung: Parallelverschiebung von Kräften
# ============================================================

# Hilfsfunktion: Polar (Betrag in kN, Winkel in Grad) -> Kartesisch (x, y)
def polar_to_vec(betrag, winkel_grad):
    rad = np.radians(winkel_grad)
    return np.array([betrag * np.cos(rad), betrag * np.sin(rad)])

# Beispielwerte (optisch an die Skizze auf PDF Seite 21 angelehnt)
kraefte = [
    ("F1", polar_to_vec(6.0, 40),  "#d62728"),
    ("F2", polar_to_vec(6.5, 100), "#1f77b4"),
    ("F3", polar_to_vec(7.5, 200), "#2ca02c"),
    ("F4", polar_to_vec(4.0, 270), "#9467bd"),
]

# Resultierende Kraft berechnen
R = sum(v for _, v, _ in kraefte)

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 6))

# --- Links: Lageplan (gemeinsamer Angriffspunkt) ---
for name, v, color in kraefte:
    ax1.quiver(0, 0, v[0], v[1], angles="xy", scale_units="xy", scale=1, color=color, label=name)

# R ohne linestyle in quiver (verursacht sonst Fehler/leeren Plot)
ax1.quiver(0, 0, R[0], R[1], angles="xy", scale_units="xy", scale=1, color="black", label="R (Resultierende)")

ax1.set_xlim(-9, 8)
ax1.set_ylim(-6, 8)
ax1.axhline(0, color="gray", linewidth=0.5)
ax1.axvline(0, color="gray", linewidth=0.5)
ax1.grid(True, linestyle="--", alpha=0.5)
ax1.set_aspect("equal")
ax1.legend()
ax1.set_title("Lageplan (gleicher Angriffspunkt)")

# --- Rechts: Kräfteplan (Parallelverschiebung) ---
start = np.array([0.0, 0.0])
for name, v, color in kraefte:
    ax2.quiver(start[0], start[1], v[0], v[1], angles="xy", scale_units="xy", scale=1, color=color, label=name)
    start = start + v

ax2.quiver(0, 0, R[0], R[1], angles="xy", scale_units="xy", scale=1, color="black", label=f"R (|R| ≈ {np.linalg.norm(R):.2f})")

ax2.set_xlim(-6, 9)
ax2.set_ylim(-2, 12)
ax2.axhline(0, color="gray", linewidth=0.5)
ax2.axvline(0, color="gray", linewidth=0.5)
ax2.grid(True, linestyle="--", alpha=0.5)
ax2.set_aspect("equal")
ax2.legend()
ax2.set_title("Kräfteplan (Parallelverschiebung)")

plt.tight_layout()
plt.show()

# ============================================================
# PDF Seite 24 | Python-Übung: Skalierte Vektoren & Linearkombination
# ============================================================
trenner(24, "Python-Übung: 2*v1, -1*v2 und Linearkombination 2*v1 - 1*v2")
v1 = np.array([[1],
               [2]])
v2 = np.array([[3],
               [1]])
a_skalar = 2
b_skalar = -1
v_lin = a_skalar * v1 + b_skalar * v2
print("2 * v1 =\n", a_skalar * v1)
print("-1 * v2 =\n", b_skalar * v2)
print("Linearkombination =\n", v_lin)

plt.figure(figsize=(7, 7))
vectors = [v1, v2, a_skalar * v1, b_skalar * v2, v_lin]
labels = ["v1", "v2", "2*v1", "-1*v2", "2*v1 - 1*v2"]
colors = ["blue", "green", "orange", "red", "purple"]
for vec, label, color in zip(vectors, labels, colors):
    plt.quiver(0, 0, vec[0, 0], vec[1, 0], angles="xy", scale_units="xy", scale=1, color=color, label=label)
plt.xlim(-4, 5)
plt.ylim(-2, 5)
plt.axhline(0, color="black", linewidth=0.5)
plt.axvline(0, color="black", linewidth=0.5)
plt.grid(True, linestyle="--", alpha=0.6)
plt.legend()
plt.title("Seite 24: Linearkombination 2*v1 - 1*v2")
plt.show()


# ============================================================
# PDF Seite 26 | Lernkontrolle A1: Punkt P(2; 1) als Matrix
# ============================================================
trenner(26, "Lernkontrolle A1: Punkt P(2; 1) in Matrix-Schreibweise und Dimensionen")
P = np.array([[2],
              [1]])
print("P =\n", P)
print("Dimensionen:", P.shape[0])
