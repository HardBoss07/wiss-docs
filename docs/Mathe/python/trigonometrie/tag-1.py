import numpy as np

winkel_grad = np.random.uniform(0, 360, 5)

for deg in winkel_grad:
  rad = np.radians(deg)

  x = np.cos(rad)
  y = np.sin(rad)

  v = np.array([x, y])

  laenge = np.sqrt(v[0] ** 2 + v[1] ** 2)

  print(f"Winkel: {deg:6.2f}° | Vektor: [{v[0]:7.4f}, {v[1]:7.4f}] | Länge: {laenge:.10f}")
