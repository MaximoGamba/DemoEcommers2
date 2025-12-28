-- =============================================
-- DATOS DE DEMO PARA E-COMMERCE DE TECNOLOGÍA
-- =============================================
-- Nota: Con spring.jpa.hibernate.ddl-auto=create-drop las tablas 
-- se crean vacías al inicio, no necesitamos DELETE.

-- =============================================
-- USUARIO DEMO (Para checkout sin registro real)
-- =============================================
INSERT INTO usuarios (id, nombre, apellido, email, password, telefono, direccion, ciudad, codigo_postal, rol, activo, fecha_registro, fecha_actualizacion) VALUES
(1, 'Usuario', 'Demo', 'demo@techstore.com', 'demo123', '1155667788', 'Av. Corrientes 1234, Piso 5', 'Buenos Aires', '1414', 'CLIENTE', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'Admin', 'Sistema', 'admin@techstore.com', 'admin123', '1122334455', 'Av. Santa Fe 5678', 'Buenos Aires', '1425', 'ADMIN', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- =============================================
-- CATEGORÍAS
-- =============================================
INSERT INTO categorias (id, nombre, descripcion, activa, orden_visualizacion, fecha_creacion, fecha_actualizacion) VALUES
(1, 'Celulares', 'Smartphones y teléfonos móviles', true, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'Televisores', 'Smart TV y televisores LED, OLED, QLED', true, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'Notebooks', 'Laptops y notebooks para trabajo y gaming', true, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 'Tablets', 'Tablets y dispositivos táctiles', true, 4, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- =============================================
-- TALLES (Adaptados para variantes tecnológicas)
-- =============================================
-- Nota: Los "talles" se usan para representar variantes como capacidad, tamaño, etc.
INSERT INTO talles (id, nombre, descripcion, orden_visualizacion, activo) VALUES
(1, '128GB', '128GB de almacenamiento', 1, true),
(2, '256GB', '256GB de almacenamiento', 2, true),
(3, '512GB', '512GB de almacenamiento', 3, true),
(4, '1TB', '1TB de almacenamiento', 4, true),
(5, '55"', 'Tamaño 55 pulgadas', 5, true);

-- =============================================
-- PRODUCTOS
-- =============================================

-- Celulares (categoria_id = 1)
INSERT INTO productos (id, nombre, descripcion, precio, precio_oferta, imagen_principal_url, sku, marca, especificaciones, activo, destacado, categoria_id, fecha_creacion, fecha_actualizacion) VALUES
(1, 'iPhone 15 Pro 256GB', 'El iPhone más avanzado con chip A17 Pro, cámara de 48MP y pantalla Super Retina XDR de 6.1". Diseño en titanio premium.', 1299999.00, 1199999.00, 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=400', 'CEL-IPH-001', 'Apple', 'Pantalla: 6.1" Super Retina XDR | Procesador: A17 Pro | RAM: 8GB | Almacenamiento: 256GB | Cámara: 48MP + 12MP + 12MP | Batería: 3274 mAh', true, true, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(2, 'Samsung Galaxy S24 Ultra', 'Smartphone flagship con pantalla Dynamic AMOLED 2X de 6.8", S Pen incluido y cámara de 200MP. Potencia máxima para productividad.', 1399999.00, NULL, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400', 'CEL-SAM-002', 'Samsung', 'Pantalla: 6.8" Dynamic AMOLED 2X | Procesador: Snapdragon 8 Gen 3 | RAM: 12GB | Almacenamiento: 512GB | Cámara: 200MP + 50MP + 12MP + 10MP | Batería: 5000 mAh', true, true, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(3, 'Xiaomi Redmi Note 13 Pro', 'Excelente relación precio-calidad. Pantalla AMOLED de 6.67", cámara de 200MP y carga rápida de 67W.', 399999.00, 349999.00, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400', 'CEL-XIA-003', 'Xiaomi', 'Pantalla: 6.67" AMOLED | Procesador: Snapdragon 7s Gen 2 | RAM: 8GB | Almacenamiento: 256GB | Cámara: 200MP + 8MP + 2MP | Batería: 5100 mAh', true, false, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Televisores (categoria_id = 2)
INSERT INTO productos (id, nombre, descripcion, precio, precio_oferta, imagen_principal_url, sku, marca, especificaciones, activo, destacado, categoria_id, fecha_creacion, fecha_actualizacion) VALUES
(4, 'Samsung QLED 55" QE55Q80C', 'Smart TV QLED 4K de 55 pulgadas con Quantum HDR, procesador Neural Quantum 4K y sistema operativo Tizen.', 899999.00, 799999.00, 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=400', 'TV-SAM-001', 'Samsung', 'Tamaño: 55" | Resolución: 4K UHD (3840x2160) | Tecnología: QLED | HDR: Quantum HDR | Smart TV: Tizen | Conexiones: 4x HDMI, 2x USB, WiFi, Bluetooth', true, true, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(5, 'LG OLED 65" OLED65C3PSA', 'Televisor OLED de 65 pulgadas con tecnología OLED evo, procesador α9 AI Processor Gen6 y Dolby Vision IQ.', 1499999.00, NULL, 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=400', 'TV-LG-002', 'LG', 'Tamaño: 65" | Resolución: 4K UHD (3840x2160) | Tecnología: OLED evo | HDR: Dolby Vision IQ, HDR10 Pro | Smart TV: webOS 23 | Conexiones: 4x HDMI 2.1, 3x USB, WiFi 6, Bluetooth 5.2', true, false, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(6, 'TCL 50" 50C645K', 'Smart TV Android de 50 pulgadas con 4K HDR, Google TV integrado y sonido Dolby Atmos.', 449999.00, NULL, 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=400', 'TV-TCL-003', 'TCL', 'Tamaño: 50" | Resolución: 4K UHD (3840x2160) | Tecnología: LED | HDR: HDR10, HLG | Smart TV: Google TV | Conexiones: 3x HDMI, 2x USB, WiFi, Bluetooth', true, false, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Notebooks (categoria_id = 3)
INSERT INTO productos (id, nombre, descripcion, precio, precio_oferta, imagen_principal_url, sku, marca, especificaciones, activo, destacado, categoria_id, fecha_creacion, fecha_actualizacion) VALUES
(7, 'MacBook Pro 14" M3 Pro', 'Laptop profesional con chip M3 Pro, pantalla Liquid Retina XDR de 14.2" y hasta 18 horas de batería. Ideal para profesionales creativos.', 2499999.00, 2299999.00, 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400', 'NOT-APP-001', 'Apple', 'Pantalla: 14.2" Liquid Retina XDR | Procesador: Apple M3 Pro (12-core CPU, 18-core GPU) | RAM: 18GB | Almacenamiento: 512GB SSD | Batería: Hasta 18 horas | Peso: 1.6 kg', true, true, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(8, 'ASUS ROG Strix G16', 'Notebook gaming con Intel Core i7-13650HX, RTX 4060, pantalla de 16" 165Hz y RGB personalizable.', 1799999.00, NULL, 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400', 'NOT-ASU-002', 'ASUS', 'Pantalla: 16" FHD 165Hz | Procesador: Intel Core i7-13650HX | GPU: NVIDIA RTX 4060 8GB | RAM: 16GB DDR5 | Almacenamiento: 512GB SSD NVMe | Batería: 90Wh | Peso: 2.3 kg', true, true, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),

(9, 'Lenovo ThinkPad E14', 'Laptop empresarial con AMD Ryzen 7, pantalla de 14" Full HD y diseño robusto. Perfecta para trabajo y productividad.', 899999.00, 799999.00, 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400', 'NOT-LEN-003', 'Lenovo', 'Pantalla: 14" FHD IPS | Procesador: AMD Ryzen 7 7730U | GPU: Integrada AMD Radeon | RAM: 16GB DDR4 | Almacenamiento: 512GB SSD | Batería: Hasta 10 horas | Peso: 1.6 kg', true, false, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Tablets (categoria_id = 4)
INSERT INTO productos (id, nombre, descripcion, precio, precio_oferta, imagen_principal_url, sku, marca, especificaciones, activo, destacado, categoria_id, fecha_creacion, fecha_actualizacion) VALUES
(10, 'iPad Air 11" M2', 'Tablet versátil con chip M2, pantalla Liquid Retina de 11" y soporte para Apple Pencil. Perfecta para creatividad y productividad.', 899999.00, NULL, 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=400', 'TAB-APP-001', 'Apple', 'Pantalla: 11" Liquid Retina | Procesador: Apple M2 | RAM: 8GB | Almacenamiento: 256GB | Cámara: 12MP trasera, 12MP frontal | Batería: Hasta 10 horas | Compatible con Apple Pencil 2', true, false, 4, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- =============================================
-- VARIANTES DE PRODUCTOS (Stock por capacidad/color)
-- =============================================

-- Variantes para iPhone 15 Pro (producto_id = 1)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(1, 1, 2, 'Titanio Natural', '#D4D4D4', 15, 5, 'CEL-IPH-001-256-TIT', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 2, 'Titanio Azul', '#4A90E2', 20, 5, 'CEL-IPH-001-256-AZU', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 1, 2, 'Titanio Blanco', '#FFFFFF', 18, 5, 'CEL-IPH-001-256-BLA', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 1, 2, 'Titanio Negro', '#000000', 10, 5, 'CEL-IPH-001-256-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(5, 1, 3, 'Titanio Natural', '#D4D4D4', 12, 5, 'CEL-IPH-001-512-TIT', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(6, 1, 3, 'Titanio Azul', '#4A90E2', 8, 5, 'CEL-IPH-001-512-AZU', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para Samsung Galaxy S24 Ultra (producto_id = 2)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(7, 2, 3, 'Negro Titanio', '#1A1A1A', 8, 5, 'CEL-SAM-002-512-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(8, 2, 3, 'Gris Titanio', '#808080', 15, 5, 'CEL-SAM-002-512-GRI', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(9, 2, 3, 'Violeta', '#8B5CF6', 12, 5, 'CEL-SAM-002-512-VIO', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(10, 2, 4, 'Negro Titanio', '#1A1A1A', 5, 3, 'CEL-SAM-002-1TB-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para Xiaomi Redmi Note 13 Pro (producto_id = 3)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(11, 3, 2, 'Negro', '#000000', 10, 5, 'CEL-XIA-003-256-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(12, 3, 2, 'Azul', '#0066CC', 12, 5, 'CEL-XIA-003-256-AZU', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 3, 2, 'Blanco', '#FFFFFF', 8, 5, 'CEL-XIA-003-256-BLA', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para Samsung QLED 55" (producto_id = 4)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(14, 4, 5, 'Negro', '#000000', 20, 3, 'TV-SAM-001-55-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para LG OLED 65" (producto_id = 5)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(16, 5, 5, 'Negro', '#000000', 18, 3, 'TV-LG-002-65-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para TCL 50" (producto_id = 6)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(18, 6, 5, 'Negro', '#000000', 22, 5, 'TV-TCL-003-50-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para MacBook Pro 14" (producto_id = 7)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(20, 7, 3, 'Gris Espacial', '#3C3C3C', 5, 2, 'NOT-APP-001-512-GRI', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(21, 7, 3, 'Plateado', '#C0C0C0', 8, 2, 'NOT-APP-001-512-PLA', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(22, 7, 4, 'Gris Espacial', '#3C3C3C', 4, 2, 'NOT-APP-001-1TB-GRI', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para ASUS ROG Strix G16 (producto_id = 8)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(23, 8, 3, 'Negro', '#000000', 35, 5, 'NOT-ASU-002-512-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para Lenovo ThinkPad E14 (producto_id = 9)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(25, 9, 3, 'Negro', '#000000', 16, 3, 'NOT-LEN-003-512-NEG', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Variantes para iPad Air 11" (producto_id = 10)
INSERT INTO producto_variantes (id, producto_id, talle_id, color, codigo_color, stock, stock_minimo, sku, activo, fecha_creacion, fecha_actualizacion) VALUES
(27, 10, 2, 'Azul', '#4A90E2', 8, 3, 'TAB-APP-001-256-AZU', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(28, 10, 2, 'Rosa', '#FF69B4', 12, 3, 'TAB-APP-001-256-ROS', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(29, 10, 2, 'Púrpura', '#9370DB', 15, 3, 'TAB-APP-001-256-PUR', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(30, 10, 2, 'Estelar', '#C0C0C0', 10, 3, 'TAB-APP-001-256-EST', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- =============================================
-- CUPONES DE DESCUENTO
-- =============================================
-- Cupón 1: 10% de descuento sin restricciones
INSERT INTO cupones (id, codigo, descripcion, tipo_descuento, valor_descuento, monto_minimo, descuento_maximo, fecha_inicio, fecha_fin, usos_maximos, usos_actuales, activo, fecha_creacion, fecha_actualizacion) VALUES
(1, 'BIENVENIDA10', '10% de descuento en tu primera compra', 'PORCENTAJE', 10.00, NULL, NULL, CURRENT_TIMESTAMP, TIMESTAMPADD(YEAR, 1, CURRENT_TIMESTAMP), 100, 0, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Cupón 2: $50000 de descuento fijo
INSERT INTO cupones (id, codigo, descripcion, tipo_descuento, valor_descuento, monto_minimo, descuento_maximo, fecha_inicio, fecha_fin, usos_maximos, usos_actuales, activo, fecha_creacion, fecha_actualizacion) VALUES
(2, 'DESC50000', 'Descuento fijo de $50000 en compras mayores a $500000', 'FIJO', 50000.00, 500000.00, NULL, CURRENT_TIMESTAMP, TIMESTAMPADD(MONTH, 6, CURRENT_TIMESTAMP), 50, 0, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Cupón 3: 15% de descuento con monto mínimo de $800000
INSERT INTO cupones (id, codigo, descripcion, tipo_descuento, valor_descuento, monto_minimo, descuento_maximo, fecha_inicio, fecha_fin, usos_maximos, usos_actuales, activo, fecha_creacion, fecha_actualizacion) VALUES
(3, 'SUPER15', '15% de descuento en compras mayores a $800000', 'PORCENTAJE', 15.00, 800000.00, NULL, CURRENT_TIMESTAMP, TIMESTAMPADD(MONTH, 3, CURRENT_TIMESTAMP), 30, 0, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Cupón 4: 20% de descuento con límite máximo de $200000
INSERT INTO cupones (id, codigo, descripcion, tipo_descuento, valor_descuento, monto_minimo, descuento_maximo, fecha_inicio, fecha_fin, usos_maximos, usos_actuales, activo, fecha_creacion, fecha_actualizacion) VALUES
(4, 'MEGA20', '20% de descuento (máximo $200000)', 'PORCENTAJE', 20.00, NULL, 200000.00, CURRENT_TIMESTAMP, TIMESTAMPADD(MONTH, 2, CURRENT_TIMESTAMP), 20, 0, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Cupón 5: $200000 de descuento para compras grandes
INSERT INTO cupones (id, codigo, descripcion, tipo_descuento, valor_descuento, monto_minimo, descuento_maximo, fecha_inicio, fecha_fin, usos_maximos, usos_actuales, activo, fecha_creacion, fecha_actualizacion) VALUES
(5, 'VIP200000', 'Descuento de $200000 en compras mayores a $2000000', 'FIJO', 200000.00, 2000000.00, NULL, CURRENT_TIMESTAMP, TIMESTAMPADD(YEAR, 1, CURRENT_TIMESTAMP), 10, 0, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
