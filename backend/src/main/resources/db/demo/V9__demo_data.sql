-- Datos de DEMOSTRACION (ficticios). Solo se aplica con el perfil 'demo'.
-- Reemplaza el catalogo real cargado por V6/V7 para que la demo publica no muestre datos de un negocio real.

DELETE FROM stock_movement;
DELETE FROM project_assignment;
DELETE FROM project;
DELETE FROM product;
DELETE FROM category;
DELETE FROM supplier;

INSERT INTO category (name) VALUES
  ('Herramientas'),
  ('Electrónica'),
  ('Cables y conectores'),
  ('Iluminación'),
  ('Seguridad');

INSERT INTO supplier (name) VALUES
  ('Proveedor Alfa'),
  ('Distribuidora Beta'),
  ('Importadora Gamma');

INSERT INTO product (sku, name, description, category_id, supplier_id, unit, unit_price, stock, min_stock, active) VALUES
  ('DEMO-HER-001', 'Taladro inalámbrico 18V', 'Taladro con 2 baterías y cargador', (SELECT id FROM category WHERE name = 'Herramientas'), (SELECT id FROM supplier WHERE name = 'Proveedor Alfa'), 'unidad', 289000, 14, 5, TRUE),
  ('DEMO-HER-002', 'Juego de destornilladores 32 piezas', 'Puntas intercambiables', (SELECT id FROM category WHERE name = 'Herramientas'), (SELECT id FROM supplier WHERE name = 'Proveedor Alfa'), 'unidad', 45000, 30, 10, TRUE),
  ('DEMO-HER-003', 'Multímetro digital', 'Medición de voltaje, corriente y resistencia', (SELECT id FROM category WHERE name = 'Herramientas'), (SELECT id FROM supplier WHERE name = 'Distribuidora Beta'), 'unidad', 68000, 4, 6, TRUE),
  ('DEMO-ELE-001', 'Router WiFi doble banda', 'AC1200, 4 antenas', (SELECT id FROM category WHERE name = 'Electrónica'), (SELECT id FROM supplier WHERE name = 'Importadora Gamma'), 'unidad', 159000, 18, 6, TRUE),
  ('DEMO-ELE-002', 'Switch de red 8 puertos', 'Gigabit, sin administración', (SELECT id FROM category WHERE name = 'Electrónica'), (SELECT id FROM supplier WHERE name = 'Importadora Gamma'), 'unidad', 92000, 3, 5, TRUE),
  ('DEMO-ELE-003', 'Fuente de poder 12V 5A', 'Para cámaras y tiras LED', (SELECT id FROM category WHERE name = 'Electrónica'), (SELECT id FROM supplier WHERE name = 'Distribuidora Beta'), 'unidad', 38000, 25, 8, TRUE),
  ('DEMO-CAB-001', 'Cable UTP Cat6 (caja 305 m)', 'Cobre, uso interior', (SELECT id FROM category WHERE name = 'Cables y conectores'), (SELECT id FROM supplier WHERE name = 'Distribuidora Beta'), 'unidad', 420000, 6, 2, TRUE),
  ('DEMO-CAB-002', 'Conector RJ45 (bolsa 100 u)', 'Cat6, blindado', (SELECT id FROM category WHERE name = 'Cables y conectores'), (SELECT id FROM supplier WHERE name = 'Proveedor Alfa'), 'unidad', 55000, 12, 4, TRUE),
  ('DEMO-CAB-003', 'Patch cord 1 m', 'Cat6, varios colores', (SELECT id FROM category WHERE name = 'Cables y conectores'), (SELECT id FROM supplier WHERE name = 'Proveedor Alfa'), 'unidad', 9000, 60, 20, TRUE),
  ('DEMO-ILU-001', 'Panel LED 18W', 'Luz cálida, empotrable', (SELECT id FROM category WHERE name = 'Iluminación'), (SELECT id FROM supplier WHERE name = 'Importadora Gamma'), 'unidad', 24000, 40, 15, TRUE),
  ('DEMO-ILU-002', 'Tira LED 5 m', 'RGB con control remoto', (SELECT id FROM category WHERE name = 'Iluminación'), (SELECT id FROM supplier WHERE name = 'Importadora Gamma'), 'unidad', 32000, 2, 8, TRUE),
  ('DEMO-SEG-001', 'Cámara IP exterior', '1080p, visión nocturna, IP65', (SELECT id FROM category WHERE name = 'Seguridad'), (SELECT id FROM supplier WHERE name = 'Distribuidora Beta'), 'unidad', 135000, 16, 6, TRUE),
  ('DEMO-SEG-002', 'Grabador NVR 8 canales', 'Soporta disco de hasta 8 TB', (SELECT id FROM category WHERE name = 'Seguridad'), (SELECT id FROM supplier WHERE name = 'Distribuidora Beta'), 'unidad', 380000, 5, 2, TRUE),
  ('DEMO-SEG-003', 'Cerradura electrónica', 'Clave numérica y tarjeta', (SELECT id FROM category WHERE name = 'Seguridad'), (SELECT id FROM supplier WHERE name = 'Proveedor Alfa'), 'unidad', 210000, 0, 3, TRUE);

INSERT INTO project (name, client, status, start_date, end_date, notes) VALUES
  ('Instalación de red oficina', 'Cliente Ejemplo S.A.S.', 'IN_PROGRESS', DATE '2026-11-20', NULL, 'Cableado y red de una oficina de 12 puestos (datos de demostración).'),
  ('Sistema de cámaras bodega', 'Bodega Modelo Ltda.', 'PLANNED', DATE '2026-12-28', NULL, 'Instalación de 6 cámaras y grabador (datos de demostración).'),
  ('Iluminación local comercial', 'Tienda Ejemplo', 'COMPLETED', DATE '2026-10-05', DATE '2026-10-15', 'Cambio de iluminación a LED (datos de demostración).');

INSERT INTO project_assignment (project_id, product_id, assigned_quantity, delivered_quantity, returned_quantity) VALUES
  ((SELECT id FROM project WHERE name = 'Instalación de red oficina'), (SELECT id FROM product WHERE sku = 'DEMO-CAB-001'), 2, 2, 0),
  ((SELECT id FROM project WHERE name = 'Instalación de red oficina'), (SELECT id FROM product WHERE sku = 'DEMO-CAB-002'), 3, 3, 1),
  ((SELECT id FROM project WHERE name = 'Instalación de red oficina'), (SELECT id FROM product WHERE sku = 'DEMO-ELE-001'), 1, 1, 0),
  ((SELECT id FROM project WHERE name = 'Instalación de red oficina'), (SELECT id FROM product WHERE sku = 'DEMO-ELE-002'), 2, 2, 0),
  ((SELECT id FROM project WHERE name = 'Sistema de cámaras bodega'), (SELECT id FROM product WHERE sku = 'DEMO-SEG-001'), 6, 0, 0),
  ((SELECT id FROM project WHERE name = 'Sistema de cámaras bodega'), (SELECT id FROM product WHERE sku = 'DEMO-SEG-002'), 1, 0, 0),
  ((SELECT id FROM project WHERE name = 'Sistema de cámaras bodega'), (SELECT id FROM product WHERE sku = 'DEMO-ELE-003'), 3, 0, 0),
  ((SELECT id FROM project WHERE name = 'Iluminación local comercial'), (SELECT id FROM product WHERE sku = 'DEMO-ILU-001'), 10, 10, 0),
  ((SELECT id FROM project WHERE name = 'Iluminación local comercial'), (SELECT id FROM product WHERE sku = 'DEMO-ILU-002'), 2, 2, 1);

INSERT INTO stock_movement (product_id, movement_type, quantity, previous_stock, new_stock, note, created_at, project_id) VALUES
  ((SELECT id FROM product WHERE sku = 'DEMO-HER-001'), 'IN', 20, 0, 20, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-HER-001'), 'OUT', 6, 20, 14, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-HER-002'), 'IN', 38, 0, 38, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-HER-002'), 'OUT', 8, 38, 30, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-HER-003'), 'IN', 7, 0, 7, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-HER-003'), 'OUT', 3, 7, 4, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-001'), 'IN', 24, 0, 24, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-001'), 'OUT', 5, 24, 19, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-001'), 'OUT', 1, 19, 18, 'Entrega a proyecto (demo)', now() - interval '9 days', (SELECT id FROM project WHERE name = 'Instalación de red oficina')),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-002'), 'IN', 9, 0, 9, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-002'), 'OUT', 4, 9, 5, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-002'), 'OUT', 2, 5, 3, 'Entrega a proyecto (demo)', now() - interval '9 days', (SELECT id FROM project WHERE name = 'Instalación de red oficina')),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-003'), 'IN', 31, 0, 31, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ELE-003'), 'OUT', 6, 31, 25, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-001'), 'IN', 10, 0, 10, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-001'), 'OUT', 2, 10, 8, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-001'), 'OUT', 2, 8, 6, 'Entrega a proyecto (demo)', now() - interval '9 days', (SELECT id FROM project WHERE name = 'Instalación de red oficina')),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-002'), 'IN', 17, 0, 17, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-002'), 'OUT', 3, 17, 14, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-002'), 'OUT', 3, 14, 11, 'Entrega a proyecto (demo)', now() - interval '9 days', (SELECT id FROM project WHERE name = 'Instalación de red oficina')),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-002'), 'IN', 1, 11, 12, 'Devolucion de proyecto (demo)', now() - interval '3 days', (SELECT id FROM project WHERE name = 'Instalación de red oficina')),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-003'), 'IN', 75, 0, 75, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-CAB-003'), 'OUT', 15, 75, 60, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-001'), 'IN', 60, 0, 60, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-001'), 'OUT', 10, 60, 50, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-001'), 'OUT', 10, 50, 40, 'Entrega a proyecto (demo)', now() - interval '9 days', (SELECT id FROM project WHERE name = 'Iluminación local comercial')),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-002'), 'IN', 8, 0, 8, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-002'), 'OUT', 5, 8, 3, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-002'), 'OUT', 2, 3, 1, 'Entrega a proyecto (demo)', now() - interval '9 days', (SELECT id FROM project WHERE name = 'Iluminación local comercial')),
  ((SELECT id FROM product WHERE sku = 'DEMO-ILU-002'), 'IN', 1, 1, 2, 'Devolucion de proyecto (demo)', now() - interval '3 days', (SELECT id FROM project WHERE name = 'Iluminación local comercial')),
  ((SELECT id FROM product WHERE sku = 'DEMO-SEG-001'), 'IN', 23, 0, 23, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-SEG-001'), 'OUT', 7, 23, 16, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-SEG-002'), 'IN', 6, 0, 6, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-SEG-002'), 'OUT', 1, 6, 5, 'Venta mostrador (demo)', now() - interval '12 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-SEG-003'), 'IN', 2, 0, 2, 'Compra inicial (demo)', now() - interval '40 days', NULL),
  ((SELECT id FROM product WHERE sku = 'DEMO-SEG-003'), 'OUT', 2, 2, 0, 'Venta mostrador (demo)', now() - interval '12 days', NULL);
