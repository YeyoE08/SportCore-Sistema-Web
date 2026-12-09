# SportCore — Sistema Web de Gestión Comercial e Inventario

Proyecto final de **Análisis y Diseño de Software**.

## Tecnologías utilizadas
- **Backend:** Python 3 / Django 6.1
- **Base de datos:** MariaDB (`tienda_deportes_db.sql` incluido en el repositorio)
- **Frontend:** HTML5, CSS3, Bootstrap 5.3

## Instalación y ejecución local
1. Importar el archivo `tienda_deportes_db.sql` en MariaDB / HeidiSQL.
2. Crear y activar el entorno virtual:
   `python -m venv venv` y `venv\Scripts\activate`
3. Instalar dependencias:
   `pip install django mysqlclient`
4. Ejecutar migraciones e iniciar el servidor:
   `python manage.py runserver`
