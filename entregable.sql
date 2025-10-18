CREATE TABLE CARRITO 
    ( 
     carrito_id          INTEGER  NOT NULL , 
     fecha_creacion1     DATE , 
     CLIENTES_cliente_id INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX CARRITOv1__IDX ON CARRITO 
    ( 
     CLIENTES_cliente_id ASC 
    ) 
;

ALTER TABLE CARRITO 
    ADD CONSTRAINT CARRITOv1_PK PRIMARY KEY ( carrito_id ) ;

CREATE TABLE CATEGORIAS 
    ( 
     categoria_id INTEGER  NOT NULL , 
     nombre       NVARCHAR2 (50)  NOT NULL , 
     descripcion  NVARCHAR2 (150) 
    ) 
;

ALTER TABLE CATEGORIAS 
    ADD CONSTRAINT CATEGORIAS_PK PRIMARY KEY ( categoria_id ) ;

CREATE TABLE CLIENTES 
    ( 
     cliente_id INTEGER  NOT NULL , 
     nombre     NVARCHAR2 (50)  NOT NULL , 
     apellido   NVARCHAR2 (50)  NOT NULL , 
     email      NVARCHAR2 (100)  NOT NULL , 
     telefono   NVARCHAR2 (15) , 
     direccion  NVARCHAR2 (200) , 
     ciudad     NVARCHAR2 (50) , 
     pais       NVARCHAR2 (50) 
    ) 
;

ALTER TABLE CLIENTES 
    ADD CONSTRAINT CLIENTES_PK PRIMARY KEY ( cliente_id ) ;

CREATE TABLE DETALLE_PEDIDO 
    ( 
     detalle_id            INTEGER  NOT NULL , 
     cantidad              INTEGER  NOT NULL , 
     precio_venta          NUMBER (10,2)  NOT NULL , 
     PEDIDOS_pedido_id     INTEGER  NOT NULL , 
     PRODUCTOS_producto_id INTEGER  NOT NULL 
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PK PRIMARY KEY ( detalle_id ) ;

CREATE TABLE EMPLEADOS 
    ( 
     empleado_id    INTEGER  NOT NULL , 
     nombre         NVARCHAR2 (50)  NOT NULL , 
     apellido       NVARCHAR2 (50) , 
     cargo          NVARCHAR2 (50) , 
     salario        NUMBER (10,2) , 
     fecha_contrato DATE 
    ) 
;

ALTER TABLE EMPLEADOS 
    ADD CONSTRAINT EMPLEADOS_PK PRIMARY KEY ( empleado_id ) ;

CREATE TABLE ENVIOS 
    ( 
     envio_id          INTEGER  NOT NULL , 
     fecha_envio       DATE , 
     direccion_envio   NVARCHAR2 (200)  NOT NULL , 
     empresa_envio     NVARCHAR2 (100) , 
     estado_envio      NVARCHAR2 (50) , 
     PEDIDOS_pedido_id INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX ENVIOS__IDX ON ENVIOS 
    ( 
     PEDIDOS_pedido_id ASC 
    ) 
;

ALTER TABLE ENVIOS 
    ADD CONSTRAINT ENVIOS_PK PRIMARY KEY ( envio_id ) ;

CREATE TABLE FACTURAS 
    ( 
     factura_id        INTEGER  NOT NULL , 
     fecha_emision     DATE  NOT NULL , 
     total             NUMBER (10,2)  NOT NULL , 
     PEDIDOS_pedido_id INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX FACTURAS__IDX ON FACTURAS 
    ( 
     PEDIDOS_pedido_id ASC 
    ) 
;

ALTER TABLE FACTURAS 
    ADD CONSTRAINT FACTURAS_PK PRIMARY KEY ( factura_id ) ;

CREATE TABLE HISTORIAL_VENTAS 
    ( 
     historial_id      INTEGER  NOT NULL , 
     fecha             DATE  NOT NULL , 
     total_vendido     NUMBER (10,2) , 
     total_pedidos     INTEGER , 
     PEDIDOS_pedido_id INTEGER  NOT NULL 
    ) 
;

ALTER TABLE HISTORIAL_VENTAS 
    ADD CONSTRAINT HISTORIAL_VENTAS_PK PRIMARY KEY ( historial_id ) ;

CREATE TABLE INVENTARIO 
    ( 
     inventario_id         INTEGER  NOT NULL , 
     stock_actual          INTEGER  NOT NULL , 
     stock_minimo          INTEGER , 
     PRODUCTOS_producto_id INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX INVENTARIO__IDX ON INVENTARIO 
    ( 
     PRODUCTOS_producto_id ASC 
    ) 
;

CREATE TABLE MARCAS 
    ( 
     marca_id INTEGER  NOT NULL , 
     nombre   NVARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE MARCAS 
    ADD CONSTRAINT MARCAS_PK PRIMARY KEY ( marca_id ) ;

CREATE TABLE PAGOS 
    ( 
     pago_id           INTEGER  NOT NULL , 
     monto             NUMBER (10,2)  NOT NULL , 
     metodo_pago       NVARCHAR2 (30)  NOT NULL , 
     fecha_pago        DATE , 
     PEDIDOS_pedido_id INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX PAGOS__IDX ON PAGOS 
    ( 
     PEDIDOS_pedido_id ASC 
    ) 
;

ALTER TABLE PAGOS 
    ADD CONSTRAINT PAGOS_PK PRIMARY KEY ( pago_id ) ;

CREATE TABLE PEDIDOS 
    ( 
     pedido_id             INTEGER  NOT NULL , 
     fecha                 DATE  NOT NULL , 
     estado                NVARCHAR2 (30)  NOT NULL , 
     CLIENTES_cliente_id   INTEGER  NOT NULL , 
     EMPLEADOS_empleado_id INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PEDIDOS 
    ADD CONSTRAINT PEDIDOS_PK PRIMARY KEY ( pedido_id ) ;

CREATE TABLE PRODUCTOS 
    ( 
     producto_id             INTEGER  NOT NULL , 
     nombre                  NVARCHAR2 (100)  NOT NULL , 
     descripcion             NVARCHAR2 (255) , 
     precio                  NUMBER (10,2)  NOT NULL , 
     stock                   INTEGER  NOT NULL , 
     CATEGORIAS_categoria_id INTEGER  NOT NULL , 
     MARCAS_marca_id         INTEGER  NOT NULL , 
     MARCAS_marca_id1        INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PRODUCTOS 
    ADD CONSTRAINT PRODUCTOS_PK PRIMARY KEY ( producto_id ) ;

CREATE TABLE ROLES 
    ( 
     rol_id      INTEGER  NOT NULL , 
     nombre      NVARCHAR2 (30)  NOT NULL , 
     descripcion NVARCHAR2 (100) 
    ) 
;

ALTER TABLE ROLES 
    ADD CONSTRAINT ROLES_PK PRIMARY KEY ( rol_id ) ;

CREATE TABLE USUARIOS 
    ( 
     usuario_id          INTEGER  NOT NULL , 
     username            NVARCHAR2 (50)  NOT NULL , 
     password            NVARCHAR2 (100)  NOT NULL , 
     rol                 NVARCHAR2 (30)  NOT NULL , 
     CLIENTES_cliente_id INTEGER  NOT NULL , 
     ROLES_rol_id        INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX USUARIOS__IDX ON USUARIOS 
    ( 
     CLIENTES_cliente_id ASC 
    ) 
;

ALTER TABLE USUARIOS 
    ADD CONSTRAINT USUARIOS_PK PRIMARY KEY ( usuario_id ) ;

ALTER TABLE CARRITO 
    ADD CONSTRAINT CARRITOv1_CLIENTES_FK FOREIGN KEY 
    ( 
     CLIENTES_cliente_id
    ) 
    REFERENCES CLIENTES 
    ( 
     cliente_id
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PEDIDOS_FK FOREIGN KEY 
    ( 
     PEDIDOS_pedido_id
    ) 
    REFERENCES PEDIDOS 
    ( 
     pedido_id
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PRODUCTOS_FK FOREIGN KEY 
    ( 
     PRODUCTOS_producto_id
    ) 
    REFERENCES PRODUCTOS 
    ( 
     producto_id
    ) 
;

ALTER TABLE ENVIOS 
    ADD CONSTRAINT ENVIOS_PEDIDOS_FK FOREIGN KEY 
    ( 
     PEDIDOS_pedido_id
    ) 
    REFERENCES PEDIDOS 
    ( 
     pedido_id
    ) 
;

ALTER TABLE FACTURAS 
    ADD CONSTRAINT FACTURAS_PEDIDOS_FK FOREIGN KEY 
    ( 
     PEDIDOS_pedido_id
    ) 
    REFERENCES PEDIDOS 
    ( 
     pedido_id
    ) 
;

ALTER TABLE HISTORIAL_VENTAS 
    ADD CONSTRAINT HISTORIAL_VENTAS_PEDIDOS_FK FOREIGN KEY 
    ( 
     PEDIDOS_pedido_id
    ) 
    REFERENCES PEDIDOS 
    ( 
     pedido_id
    ) 
;

ALTER TABLE INVENTARIO 
    ADD CONSTRAINT INVENTARIO_PRODUCTOS_FK FOREIGN KEY 
    ( 
     PRODUCTOS_producto_id
    ) 
    REFERENCES PRODUCTOS 
    ( 
     producto_id
    ) 
;

ALTER TABLE PAGOS 
    ADD CONSTRAINT PAGOS_PEDIDOS_FK FOREIGN KEY 
    ( 
     PEDIDOS_pedido_id
    ) 
    REFERENCES PEDIDOS 
    ( 
     pedido_id
    ) 
;

ALTER TABLE PEDIDOS 
    ADD CONSTRAINT PEDIDOS_CLIENTES_FK FOREIGN KEY 
    ( 
     CLIENTES_cliente_id
    ) 
    REFERENCES CLIENTES 
    ( 
     cliente_id
    ) 
;

ALTER TABLE PEDIDOS 
    ADD CONSTRAINT PEDIDOS_EMPLEADOS_FK FOREIGN KEY 
    ( 
     EMPLEADOS_empleado_id
    ) 
    REFERENCES EMPLEADOS 
    ( 
     empleado_id
    ) 
;

ALTER TABLE PRODUCTOS 
    ADD CONSTRAINT PRODUCTOS_CATEGORIAS_FK FOREIGN KEY 
    ( 
     CATEGORIAS_categoria_id
    ) 
    REFERENCES CATEGORIAS 
    ( 
     categoria_id
    ) 
;

ALTER TABLE PRODUCTOS 
    ADD CONSTRAINT PRODUCTOS_MARCAS_FK FOREIGN KEY 
    ( 
     MARCAS_marca_id
    ) 
    REFERENCES MARCAS 
    ( 
     marca_id
    ) 
;

ALTER TABLE PRODUCTOS 
    ADD CONSTRAINT PRODUCTOS_MARCAS_FKv1 FOREIGN KEY 
    ( 
     MARCAS_marca_id1
    ) 
    REFERENCES MARCAS 
    ( 
     marca_id
    ) 
;

ALTER TABLE USUARIOS 
    ADD CONSTRAINT USUARIOS_CLIENTES_FK FOREIGN KEY 
    ( 
     CLIENTES_cliente_id
    ) 
    REFERENCES CLIENTES 
    ( 
     cliente_id
    ) 
;

ALTER TABLE USUARIOS 
    ADD CONSTRAINT USUARIOS_ROLES_FK FOREIGN KEY 
    ( 
     ROLES_rol_id
    ) 
    REFERENCES ROLES 
    ( 
     rol_id
    ) 
;

-- Crear secuencias para todas las tablas del modelo

CREATE SEQUENCE seq_carrito START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_categorias START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_clientes START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_detalle_pedido START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_empleados START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_envios START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_facturas START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_historial_ventas START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_inventario START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_marcas START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_pagos START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_pedidos START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_productos START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_roles START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_usuarios START WITH 1 INCREMENT BY 1;

--clientes
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Ana', 'Zavala', 'ana@gmail.com', '999111222', 'Av. Perú 123', 'Piura', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Luis', 'Gomez', 'luisg@gmail.com', '988333444', 'Calle Lima 400', 'Trujillo', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'María', 'Torres', 'maria.t@gmail.com', '977444555', 'Jr. Ayacucho 120', 'Chiclayo', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Carlos', 'Ramirez', 'carlosr@gmail.com', '966555666', 'Av. Grau 505', 'Piura', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Laura', 'Castillo', 'laurac@gmail.com', '955777888', 'Calle Bolognesi 300', 'Lima', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Diego', 'Perez', 'diegop@gmail.com', '944888999', 'Av. Ica 320', 'Piura', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Lucía', 'Santos', 'lucias@gmail.com', '933222111', 'Calle Cusco 90', 'Arequipa', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Andrés', 'Rojas', 'andresr@gmail.com', '922333444', 'Av. Tacna 75', 'Piura', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Fernanda', 'Diaz', 'ferd@gmail.com', '911555666', 'Calle Lima 155', 'Cusco', 'Perú');
INSERT INTO CLIENTES VALUES (seq_clientes.NEXTVAL, 'Jorge', 'Nina', 'jorge.n@gmail.com', '900888777', 'Av. Grau 111', 'Piura', 'Perú');

--roles
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Administrador', 'Control total del sistema');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Vendedor', 'Gestión de pedidos y pagos');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Cliente', 'Acceso a compras');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Soporte', 'Atención al cliente');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Inventario', 'Control de stock');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Analista', 'Revisión de datos');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Gerente', 'Supervisión general');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Cajero', 'Procesa pagos físicos');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Técnico', 'Gestión técnica de productos');
INSERT INTO ROLES VALUES (seq_roles.NEXTVAL, 'Contador', 'Control financiero');

--usuarios
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'anaZ', 'ana123', 'Cliente', 1, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'luisG', 'luis123', 'Cliente', 2, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'mariaT', 'maria123', 'Cliente', 3, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'admin1', 'admin', 'Administrador', 4, 1);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'lauraC', 'lc123', 'Cliente', 5, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'diegoP', 'dp123', 'Cliente', 6, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'luciaS', 'ls123', 'Cliente', 7, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'andresR', 'ar123', 'Cliente', 8, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'ferD', 'fd123', 'Cliente', 9, 3);
INSERT INTO USUARIOS VALUES (seq_usuarios.NEXTVAL, 'jorgeN', 'jn123', 'Cliente', 10, 3);

--empleados
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Pedro', 'Santos', 'Vendedor', 2000, TO_DATE('2022-05-10','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Marta', 'Luna', 'Atención', 1800, TO_DATE('2023-01-15','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Luis', 'Campos', 'Gerente', 3500, TO_DATE('2020-10-01','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Carmen', 'Perez', 'Cajera', 1600, TO_DATE('2023-07-20','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Mario', 'Diaz', 'Soporte', 1900, TO_DATE('2021-09-10','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Rosa', 'Quiroz', 'Analista', 2400, TO_DATE('2022-04-25','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Andrés', 'Mena', 'Repartidor', 1500, TO_DATE('2023-03-18','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Sandra', 'Lara', 'Secretaria', 1300, TO_DATE('2021-12-12','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Patricio', 'Ortiz', 'Técnico', 2200, TO_DATE('2022-06-05','YYYY-MM-DD'));
INSERT INTO EMPLEADOS VALUES (seq_empleados.NEXTVAL, 'Hugo', 'Rios', 'Almacenero', 1600, TO_DATE('2023-08-09','YYYY-MM-DD'));

--categorias
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Laptops', 'Equipos portátiles');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Smartphones', 'Teléfonos móviles');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Tablets', 'Dispositivos intermedios');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Accesorios', 'Artículos complementarios');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Monitores', 'Pantallas LCD y LED');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Impresoras', 'Dispositivos de impresión');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Periféricos', 'Teclados, mouse, etc.');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Audio', 'Parlantes y audífonos');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Redes', 'Routers y cables');
INSERT INTO CATEGORIAS VALUES (seq_categorias.NEXTVAL, 'Software', 'Sistemas y licencias');

--marcas
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Lenovo');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'HP');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Samsung');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Apple');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Asus');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Dell');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Xiaomi');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Sony');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Logitech');
INSERT INTO MARCAS VALUES (seq_marcas.NEXTVAL, 'Epson');

--productos
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Laptop Lenovo IdeaPad 3', 'Portátil con procesador AMD Ryzen 5 y SSD de 512GB', 2500.00, 15, 1, 1, 1);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Monitor Samsung 24"', 'Pantalla LED Full HD con modo juego', 850.00, 30, 2, 3, 3);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Teclado Logitech K380', 'Teclado inalámbrico Bluetooth', 120.00, 50, 3, 9, 9);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Mouse HP X200', 'Mouse inalámbrico ergonómico', 75.00, 40, 3, 2, 2);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Impresora Epson EcoTank L3250', 'Multifuncional con WiFi', 950.00, 10, 4, 10, 10);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Celular Xiaomi Redmi Note 12', 'Pantalla AMOLED y cámara 50MP', 1100.00, 25, 5, 7, 7);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Tablet Samsung Galaxy Tab S6 Lite', 'Pantalla de 10.4 pulgadas y S-Pen incluido', 1300.00, 20, 5, 3, 3);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Auriculares Sony WH-1000XM4', 'Cancelación activa de ruido', 1450.00, 18, 6, 8, 8);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Laptop Dell Inspiron 15', 'Procesador Intel i5, 16GB RAM, 512GB SSD', 2900.00, 12, 1, 6, 6);
INSERT INTO PRODUCTOS VALUES (seq_productos.NEXTVAL, 'Monitor Asus TUF 27"', 'Monitor gaming 165Hz 1ms', 1650.00, 8, 2, 5, 5);

--inventario
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 15, 5, 1);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 30, 10, 2);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 50, 15, 3);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 40, 10, 4);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 10, 3, 5);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 25, 5, 6);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 20, 5, 7);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 18, 5, 8);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 12, 3, 9);
INSERT INTO INVENTARIO VALUES (seq_inventario.NEXTVAL, 8, 2, 10);

--pedidos
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 10, 'Completado', 1, 1);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 8, 'Pendiente', 2, 1);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 6, 'Enviado', 3, 2);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 5, 'Cancelado', 4, 2);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 3, 'Completado', 5, 3);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 2, 'Pendiente', 6, 3);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE - 1, 'Enviado', 7, 4);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE, 'Completado', 8, 4);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE, 'Pendiente', 9, 5);
INSERT INTO PEDIDOS VALUES (seq_pedidos.NEXTVAL, SYSDATE, 'Completado', 10, 5);

--detalle_pedido
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 2, 2500.00, 1, 1);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 1, 850.00, 1, 2);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 3, 120.00, 2, 3);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 1, 75.00, 3, 4);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 1, 950.00, 3, 5);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 1, 1100.00, 4, 6);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 2, 1300.00, 5, 7);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 1, 1450.00, 6, 8);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 1, 2900.00, 7, 9);
INSERT INTO DETALLE_PEDIDO VALUES (seq_detalle_pedido.NEXTVAL, 2, 1650.00, 8, 10);

--pagos
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 3350.00, 'Tarjeta de Crédito', SYSDATE - 9, 1);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 360.00, 'Efectivo', SYSDATE - 7, 2);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 1025.00, 'Transferencia', SYSDATE - 5, 3);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 1100.00, 'Tarjeta de Débito', SYSDATE - 4, 4);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 2600.00, 'Yape', SYSDATE - 3, 5);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 1450.00, 'Efectivo', SYSDATE - 2, 6);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 2900.00, 'Transferencia', SYSDATE - 1, 7);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 3300.00, 'Tarjeta de Crédito', SYSDATE, 8);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 1650.00, 'Yape', SYSDATE, 9);
INSERT INTO PAGOS VALUES (seq_pagos.NEXTVAL, 1200.00, 'Efectivo', SYSDATE, 10);

--envios
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE - 8, 'Av. Grau 120, Piura', 'Olva Courier', 'Entregado', 1);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE - 6, 'Jr. Lima 350, Sullana', 'Serpost', 'Pendiente', 2);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE - 5, 'Av. Arequipa 450, Piura', 'DHL', 'En camino', 3);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE - 4, 'Calle Junín 234, Piura', 'Olva Courier', 'Cancelado', 4);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE - 2, 'Av. Bolognesi 189, Paita', 'Serpost', 'Entregado', 5);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE - 1, 'Jr. Ica 301, Piura', 'Olva Courier', 'Pendiente', 6);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE, 'Av. Sánchez Cerro 540, Piura', 'DHL', 'Enviado', 7);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE, 'Av. Loreto 700, Catacaos', 'Olva Courier', 'Entregado', 8);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE, 'Jr. Cusco 122, Piura', 'Serpost', 'Pendiente', 9);
INSERT INTO ENVIOS VALUES (seq_envios.NEXTVAL, SYSDATE, 'Calle Lima 99, Piura', 'DHL', 'Entregado', 10);

--facturas
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 9, 3350.00, 1);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 7, 360.00, 2);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 5, 1025.00, 3);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 4, 1100.00, 4);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 3, 2600.00, 5);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 2, 1450.00, 6);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE - 1, 2900.00, 7);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE, 3300.00, 8);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE, 1650.00, 9);
INSERT INTO FACTURAS VALUES (seq_facturas.NEXTVAL, SYSDATE, 1200.00, 10);

--historial_ventas
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 9, 3350.00, 2, 1);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 7, 360.00, 1, 2);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 5, 1025.00, 2, 3);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 4, 1100.00, 1, 4);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 3, 2600.00, 2, 5);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 2, 1450.00, 1, 6);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE - 1, 2900.00, 1, 7);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE, 3300.00, 1, 8);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE, 1650.00, 1, 9);
INSERT INTO HISTORIAL_VENTAS VALUES (seq_historial_ventas.NEXTVAL, SYSDATE, 1200.00, 1, 10);

--carrito
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE - 2, 1);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE - 1, 2);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE - 1, 3);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 4);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 5);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 6);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 7);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 8);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 9);
INSERT INTO CARRITO VALUES (seq_carrito.NEXTVAL, SYSDATE, 10);

--consultas:

--Libros/Productos caros:
SELECT nombre, precio
FROM PRODUCTOS
WHERE precio > 1500
ORDER BY nombre;

--Clientes cuyo nombre empieza con A o L:
SELECT nombre, email
FROM CLIENTES
WHERE UPPER(SUBSTR(nombre,1,1)) IN ('A','L');

--Número total de pedidos:
SELECT COUNT(*) AS total_pedidos FROM PEDIDOS;

--Ventas agrupadas por método de pago
SELECT metodo_pago, COUNT(*) AS total
FROM PAGOS
GROUP BY metodo_pago
HAVING COUNT(*) > 2;

--Detalle del pedido
SELECT c.nombre || ' ' || c.apellido AS cliente, p.fecha, pr.nombre AS producto
FROM PEDIDOS p
JOIN CLIENTES c ON p.CLIENTES_cliente_id = c.cliente_id
JOIN DETALLE_PEDIDO d ON p.pedido_id = d.PEDIDOS_pedido_id
JOIN PRODUCTOS pr ON d.PRODUCTOS_producto_id = pr.producto_id
ORDER BY p.fecha DESC;

--productos por marca
SELECT m.nombre AS marca, COUNT(p.producto_id) AS cantidad
FROM MARCAS m
LEFT JOIN PRODUCTOS p ON p.MARCAS_marca_id = m.marca_id
GROUP BY m.nombre;

--total recaudado por venta:
SELECT p.pedido_id, p.fecha, SUM(d.cantidad * d.precio_venta) AS total
FROM PEDIDOS p
JOIN DETALLE_PEDIDO d ON p.pedido_id = d.PEDIDOS_pedido_id
GROUP BY p.pedido_id, p.fecha;

--Mejor cliente
SELECT cliente, gasto_total 
FROM (SELECT c.cliente_id, c.nombre || ' ' || c.apellido AS cliente,SUM(d.cantidad * d.precio_venta) AS gasto_total,RANK() OVER (ORDER BY SUM(d.cantidad * d.precio_venta) DESC) AS rnk
  FROM CLIENTES c
  JOIN PEDIDOS p ON c.cliente_id = p.CLIENTES_cliente_id
  JOIN DETALLE_PEDIDO d ON p.pedido_id = d.PEDIDOS_pedido_id
  GROUP BY c.cliente_id, c.nombre, c.apellido
)
WHERE rnk = 1;

--ventas > promedio por item
SELECT pr.nombre
FROM PRODUCTOS pr
JOIN DETALLE_PEDIDO d 
    ON pr.producto_id = d.PRODUCTOS_producto_id
GROUP BY pr.producto_id, pr.nombre
HAVING AVG(d.cantidad) > (SELECT AVG(cantidad) FROM DETALLE_PEDIDO);

--Ranking de marcas por ingresos
SELECT m.nombre AS marca,SUM(d.cantidad * d.precio_venta) AS ingresos,
RANK() OVER (ORDER BY SUM(d.cantidad * d.precio_venta) DESC) AS ranking
FROM MARCAS m
JOIN PRODUCTOS pr ON pr.MARCAS_marca_id = m.marca_id
JOIN DETALLE_PEDIDO d ON d.PRODUCTOS_producto_id = pr.producto_id
GROUP BY m.nombre;














