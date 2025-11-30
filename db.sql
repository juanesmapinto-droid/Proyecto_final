CREATE DATABASE database_pintupro;
use database_pintupro;

CREATE table usuarios (
    id INT not null AUTO_INCREMENT PRIMARY KEY,
    name_user VARCHAR(120) NOT null,
    password_user VARCHAR(120) NOT NULL
);

CREATE TABLE proyectos (
    id INT not null AUTO_INCREMENT PRIMARY KEY,
    title_proyecto VARCHAR(120) NOT null,
    description_proyecto TEXT NOT null,
    image_proyecto VARCHAR(255) not null
    );




drop table proyectos;

INSERT INTO proyectos (title_proyecto, description_proyecto, image_proyecto) VALUES
('Proyecto pintado de paso peatonal', 'Señalización de cruce peatonal carretera con pintura reflectiva.', 'images/servicio1.png'),
('Proyecto pintado de Volqueta', 'Pintado de volqueta incluyendo cavina y carroceria', 'images/servicio2.png.jpg'),
('proyecto pintado linea continua.', 'Pintado de una sola linea continua.', 'images/servicio3.png.jpg'),
('Proyecto reductores', 'Colocasion de reductores.', 'images/proyecto4.jpg'),
('Proyecto pintado de estructuras', 'Pintado de estructuras con pintura industrial.', 'images/proyecto5.jpg'),
('Proyecto, contenedores', 'Pintado de contenedores de varias dimensios.', 'images/proyecto6.jpg'),
('Proyecto techo', 'Pintado de techos de locales y empresas.', 'images/proyecto7.jpg'),
('Proyecto piso', 'Pintado de pisos.', 'images/proyecto8.jpg'),
('Proyecto murales', 'Pintado de  murales con tematica de banderas, logos, etc.', 'images/proyecto9.jpg'),
('Proyecto muebles', 'Pintado de muebles interiores y exteriores.', 'images/proyecto10.jpg'),
('Proyecto pintado exteriores', 'Pintado de pared exterior con tematica de oxido.', 'images/proyecto11.jpg'),
('Proyecto señalizacion', 'Pintado de señalizacion de zona escolar.', 'images/proyecto12.jpg'),
('Proyecto bancas', 'Pintado de bancas en exterior.', 'images/proyecto13.jpg'),
('Proyecto muelle', 'Pintado de muelle.', 'images/proyecto14.jpg'),
('Proyecto carroceria', 'Pintado de carroceria de mula.', 'images/proyecto15.jpg'),
('Proyecto señalizacion', 'Pintado de señalizacion para discapacitados.', 'images/proyecto16.jpg'),
('Proyecto rejas', 'Pintado de rejas parqueadero.', 'images/proyecto17.jpg'),
('Proyecto parque de juegos', 'Pintado del piso de un parque de juegos para niños.', 'images/proyecto18.jpg');

SELECT * FROM proyectos;

alter table  proyectos
drop column rol;

alter table usuarios
add column rol varchar(10);

insert into usuarios(name_user, password_user, rol)
values('Claudia', '1234', 'admin');

alter table usuarios
drop column rol;

ALTER TABLE usuarios ADD COLUMN rol VARCHAR(20) DEFAULT 'user';
UPDATE usuarios SET rol='admin' WHERE id=1;

insert into usuarios(name_user, password_user)
values('Juan', '3110');

UPDATE usuarios 
SET role = 'admin'
WHERE name_user = 'Juan';

ALTER TABLE usuarios
ADD COLUMN role VARCHAR(20) DEFAULT 'user' AFTER name_user;

UPDATE usuarios 
SET role = 'admin'
WHERE name_user = 'Juan';

SELECT * FROM usuarios;

UPDATE usuarios 
SET role = 'admin'
WHERE id = 4;

update usuarios
set role = 'admin'
where id =5;

insert into usuarios(name_user, password_user, rol)
values('admin', 'password_user', 'admin' );

alter table usuarios
drop column rol;

select * from usuarios;



alter table usuarios
drop column rol;
alter table usuarios
drop column role;

ALTER TABLE usuarios ADD COLUMN rol VARCHAR(20) DEFAULT 'user';
UPDATE usuarios SET rol='admin' WHERE id=5;

ALTER TABLE usuarios
ADD COLUMN role VARCHAR(20) DEFAULT 'user' AFTER name_user;

update usuarios set role='admin' where id=5;

