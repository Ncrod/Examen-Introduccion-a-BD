create database CampusCar;

use CampusCar;

create table if not exists cliente (
	id_cliente int not null auto_increment primary key,
    nombre varchar(100) not null,
    apellido varchar (100) not null,
    telefono varchar(10) not null,
    correo varchar(100) not null unique,
    direccion varchar(150),
    constraint ck_cliente_correo check (correo like '%_@_%')
);

create table if not exists vendedor (
	id_vendedor int not null auto_increment primary key,
    nombre varchar(100) not null,
    apellido varchar (100) not null,
    numeroEmpleado int not null unique,
    fechaContratacion date not null
);

create table if not exists vehiculo (
	id_vehiculo int not null auto_increment primary key,
    marca varchar(100) not null,
    modelo varchar(100) not null,
    ano smallint not null,
    vin varchar(20) not null unique,
    precio decimal(12,2) not null,
    color varchar(100) not null,
    tipoCombustible varchar(100) not null,
    tipoTransmision varchar(100) not null,
    estado varchar(100) not null,
    disponibilidad varchar(100) not null default 'disponible',
    
    constraint ck_vehiculo_ano check (ano between 1950 and 2100),
    constraint ck_vehiculo_precio check (precio > 0),
    constraint ck_vehiculo_combustible check (tipoCombustible in ('gasolina', 'diesel', 'electrico', 'hibrido')),
    constraint ck_vehiculo_transmision check (tipoTransmision in ('manual', 'automatica')),
    constraint ck_vehiculo_estado check (estado in ('nuevo', 'usado')),
    constraint ck_vehiculo_disponibilidad check (disponibilidad in ('disponible', 'no disponible'))
);

create table if not exists venta (
	id_venta int not null auto_increment primary key,
    id_cliente int not null,
    id_vendedor int not null,
    fechaVenta date not null default (curdate()),
    total decimal(12,2) not null default 0,
    metodoPago varchar(20) not null,
    
    foreign key (id_cliente) references cliente(id_cliente)
    on update cascade
    on delete restrict,
    foreign key (id_vendedor) references vendedor(id_vendedor)
    on update cascade
    on delete restrict,
    
    constraint ck_venta_total check (total >= 0),
    constraint ck_venta_metodo check (metodoPago in ('efectivo', 'tarjeta', 'transferencia', 'cheque', 'financiamiento'))
);

create table if not exists detalle_venta (
	id_venta int not null,
    id_vehiculo int not null unique,
    precioVenta decimal(12,2) not null,
    
    primary key (id_venta, id_vehiculo),
    
    foreign key (id_venta) references venta(id_venta)
    on update cascade
    on delete restrict,
    foreign key (id_vehiculo) references vehiculo(id_vehiculo)
    on update cascade
    on delete restrict,
    
    constraint ck_detalle_precio check (precioVenta > 0)
);

create table if not exists mantenimiento (
	id_mantenimiento int not null auto_increment primary key,
    id_vehiculo int not null,
    id_cliente int null,
    tipoServicio varchar(20) not null,
    descripcion varchar(300),
    costo decimal(12,2) not null,
    fechaServicio date not null default (curdate()),
    
    foreign key (id_vehiculo) references vehiculo(id_vehiculo)
    on update cascade
    on delete restrict,
    foreign key (id_cliente) references cliente(id_cliente)
    on update cascade
    on delete restrict,
    
    constraint ck_mantenimiento_tipo check (tipoServicio in ('preventivo', 'correctivo', 'revision')),
    constraint ck_mantenimiento_costo check (costo > 0)
);




