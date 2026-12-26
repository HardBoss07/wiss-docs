import numpy as np
import matplotlib.pyplot as plt

def trenner(seite, aufgabe):
    print("\n" + "=" * 60)
    print(f"PDF Seite {seite} | {aufgabe}")
    print("=" * 60)


# ============================================================
# PDF Seite 26 | Lernkontrolle A2: Vektoraddition
# ============================================================
trenner(26, "Lernkontrolle A2: Vektoraddition v1 = [2, 1] und v2 = [3, 4]")
v1 = np.array([[2],
               [1]])
v2 = np.array([[3],
               [4]])
v_sum = v1 + v2
print("v1 + v2 =\n", v_sum)


# ============================================================
# PDF Seite 27 | Lernkontrolle A6: Linearkombination und Norm
# ============================================================
trenner(27, "Lernkontrolle A6: Linearkombination 3*v1 - 2*v2 und Norm")
v1 = np.array([[2],
               [1]])
v2 = np.array([[-1],
               [3]])
w = 3 * v1 - 2 * v2
norm_w = np.linalg.norm(w)
print("Ergebnis w =\n", w)
print(f"Länge (Norm): {norm_w:.2f}")


# ============================================================
# PDF Seite 27 | Lernkontrolle A7: Visualisierung Head-to-tail
# ============================================================
trenner(27, "Lernkontrolle A7: Visualisierung Head-to-tail s = [1, 2] + [3, 1]")
a = np.array([[1],
              [2]])
b = np.array([[3],
              [1]])
s = a + b

plt.figure(figsize=(6, 6))
plt.arrow(0, 0, a[0, 0], a[1, 0], head_width=0.2, color="blue", length_includes_head=True, label="a")
plt.arrow(a[0, 0], a[1, 0], b[0, 0], b[1, 0], head_width=0.2, color="green", length_includes_head=True, label="b (an Spitze von a)")
plt.arrow(0, 0, s[0, 0], s[1, 0], head_width=0.2, color="red", alpha=0.6, width=0.04, length_includes_head=True, label="Summe s")
plt.xlim(0, 5)
plt.ylim(0, 5)
plt.grid(True, linestyle="--", alpha=0.6)
plt.legend()
plt.title("Seite 27 (A7): Vektoraddition Head-to-tail")
plt.show()


# ============================================================
# PDF Seite 28 | Lernkontrolle A9: Vektoraddition inkl. Plot
# ============================================================
trenner(28, "Lernkontrolle A9: Vektoraddition c = a + b mit grafischer Darstellung")
a = np.array([3, 4])
b = np.array([1, 2])
c = a + b
print("Ergebnis c =", c)

plt.figure(figsize=(6, 6))
plt.quiver(0, 0, a[0], a[1], color="blue", angles="xy", scale_units="xy", scale=1, label="a")
plt.quiver(a[0], a[1], b[0], b[1], color="green", angles="xy", scale_units="xy", scale=1, label="b")
plt.quiver(0, 0, c[0], c[1], color="red", angles="xy", scale_units="xy", scale=1, label="c = a + b")
plt.xlim(-1, 6)
plt.ylim(-1, 8)
plt.grid(True)
plt.legend()
plt.title("Seite 28 (A9): Vektoraddition c = a + b")
plt.show()


# ============================================================
# PDF Seite 28 | Lernkontrolle A10: Schiffsweg als Vektor
# ============================================================
trenner(28, "Lernkontrolle A10: Schiffsweg v = (4, 3) grafisch darstellen")
ost = 4
nord = 3

plt.figure(figsize=(5, 5))
plt.quiver(0, 0, ost, nord, angles="xy", scale_units="xy", scale=1, color="orange", label="Schiffsweg v")
plt.xlim(-1, 5)
plt.ylim(-1, 5)
plt.grid(True)
plt.axhline(0, color="black", linewidth=1)
plt.axvline(0, color="black", linewidth=1)
plt.title("Seite 28 (A10): Schiffsweg (4 km Osten, 3 km Norden)")
plt.xlabel("Osten (x)")
plt.ylabel("Norden (y)")
plt.legend()
plt.show()


# ============================================================
# PDF Seite 28 | Lernkontrolle A11: Das Ziel erreichen (Inverses Problem)
# ============================================================
trenner(28, "Lernkontrolle A11: Inverses Problem x1*v1 + x2*v2 = [10, 10]")
v1 = np.array([[4],
               [1]])
v2 = np.array([[2],
               [3]])
target = np.array([[10],
                   [10]])

for x1 in range(6):
    for x2 in range(6):
        if np.array_equal(x1 * v1 + x2 * v2, target):
            print(f"Lösung gefunden: x1 = {x1}, x2 = {x2}")
            A = np.column_stack((v1, v2))
            x = np.array([[x1],
                          [x2]])
            print("Kontrolle A @ x =\n", A @ x)


# ============================================================
# PDF Seite 29 | Lernkontrolle A12: Den Raum aufspannen (The Grid)
# ============================================================
trenner(29, "Lernkontrolle A12: Den Raum aufspannen (Unabhängig vs. Abhängig)")


def plot_span(v1, v2, title):
    points_x = []
    points_y = []
    for c in range(-4, 5):
        for d in range(-4, 5):
            p = c * v1 + d * v2
            points_x.append(p[0, 0])
            points_y.append(p[1, 0])

    plt.figure(figsize=(6, 6))
    plt.scatter(points_x, points_y, s=15, color="blue", label="Linearkombinationen")
    plt.scatter(0, 0, s=60, color="red", label="Ursprung")
    plt.axhline(0, color="black", linewidth=0.5)
    plt.axvline(0, color="black", linewidth=0.5)
    plt.grid(True, linestyle="--", alpha=0.6)
    plt.legend()
    plt.title(title)
    plt.show()


v1_unabh = np.array([[2], [1]])
v2_unabh = np.array([[1], [-1]])
plot_span(v1_unabh, v2_unabh, "Seite 29 (A12): Unabhängige Vektoren (2D-Gitter)")

v1_abh = np.array([[1], [2]])
v2_abh = np.array([[2], [4]])
plot_span(v1_abh, v2_abh, "Seite 29 (A12): Abhängige Vektoren (1D-Gerade)")