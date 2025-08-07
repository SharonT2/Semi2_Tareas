CREATE TABLE `venta` (
  `id_venta` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `fecha` datetime NOT NULL,
  `id_cliente` int NOT NULL,
  `id_vendedor` int NOT NULL,
  `num_envio` varchar(255) NOT NULL,
  `tipo_pago` enum(Contado,Credito) NOT NULL,
  `dias_credito` int NOT NULL,
  `num_dte` number,
  `nombre_factura` text,
  `nit_factura` int,
  `precio_paquete` decimal NOT NULL,
  `total` decimal NOT NULL,
  `observaciones` text,
  `estado` enum(Vigente,Anulada) NOT NULL DEFAULT 'Vigente'
);

CREATE TABLE `cliente` (
  `id_cliente` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `code_cliente` varchar(255),
  `nombre` varchar(100) NOT NULL,
  `negocio` varchar(100),
  `id_departamento` int,
  `direccion` text,
  `nit` int,
  `encargado_bodega` varchar(100),
  `telefono` varchar(25),
  `tipo_venta` enum(Contado,Credito,Ambas),
  `observaciones` text
);

CREATE TABLE `producto` (
  `id_producto` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `unidad_medida` enum(Unidad,Fardo,Paquete) NOT NULL,
  `unidades_paquete` int NOT NULL,
  `cantidad_paquetes` int NOT NULL,
  `unidades_totales` int NOT NULL
);

CREATE TABLE `vendedor` (
  `id_vendedor` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `nombres` varchar(255) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `phone` varchar(25),
  `direccion` text,
  `comision` decimal NOT NULL
);

CREATE TABLE `departamento` (
  `id_departamento` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100),
  `code` varchar(2),
  `municipio` varchar(100)
);

CREATE TABLE `pago` (
  `id_pago` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `fecha_pago` datetime NOT NULL,
  `id_venta` int NOT NULL,
  `banco` varchar(100),
  `no_cuenta` int NOT NULL,
  `no_trans_depo` int,
  `monto_abono` decimal,
  `estado` enum(Pagado,Parcial) NOT NULL,
  `saldo` decimal
);

CREATE TABLE `infoVenta` (
  `id_infoVenta` int PRIMARY KEY NOT NULL AUTO_INCREMENT,
  `id_venta` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `unidades` int NOT NULL
);

ALTER TABLE `venta` ADD FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

ALTER TABLE `venta` ADD FOREIGN KEY (`id_vendedor`) REFERENCES `vendedor` (`id_vendedor`);

ALTER TABLE `venta` ADD FOREIGN KEY (`id_venta`) REFERENCES `infoVenta` (`id_venta`);

ALTER TABLE `cliente` ADD FOREIGN KEY (`id_departamento`) REFERENCES `departamento` (`id_departamento`);

ALTER TABLE `infoVenta` ADD FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`);

ALTER TABLE `pago` ADD FOREIGN KEY (`id_venta`) REFERENCES `venta` (`id_venta`);
