CREATE TABLE productos (
  producto_id INT PRIMARY KEY,
  producto TEXT,
  categoria TEXT,
  costo_unitario REAL,
  precio_unitario REAL,
  stock INT
);

CREATE TABLE ventas (
  venta_id INT PRIMARY KEY,
  fecha DATE,
  producto_id INT,
  tienda TEXT,
  cantidad INT
);

