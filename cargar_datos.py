import os
import django
from datetime import date, timedelta
from decimal import Decimal

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'config.settings')
django.setup()

from django.contrib.auth.hashers import make_password
from tienda.models import (
    Empleado, Cliente, Stock, Campana_Marketing,
    Ventas, Pagos_MSI, Devolucion_Garantia, Reportes
)

def cargar():
    clave_demo = make_password('123456')

    # 1. Empleados (4 roles internos)
    empleados_data = [
        ('Carlos Mendoza', 'admin@tienda.com', 'Administrador', 'Completo (09:00 - 18:00)', 500),
        ('Laura Ramírez', 'gerente@tienda.com', 'Gerente', 'Completo (10:00 - 19:00)', 350),
        ('Diego Torres', 'vendedor@tienda.com', 'Vendedor', 'Matutino (09:00 - 17:00)', 220),
        ('Sofía Herrera', 'almacen@tienda.com', 'Almacenista', 'Matutino (08:00 - 16:00)', 180),
    ]
    empleados = {}
    for nombre, correo, cargo, horario, puntos in empleados_data:
        emp, _ = Empleado.objects.get_or_create(
            correo_electronico=correo,
            defaults={
                'nombre': nombre,
                'contrasena': clave_demo,
                'cargo': cargo,
                'horario_asignado': horario,
                'puntos_empleado': puntos,
                'estado': 'Activo',
            }
        )
        empleados[cargo] = emp

    # 2. Cliente (5to rol)
    cliente, _ = Cliente.objects.get_or_create(
        correo='cliente@tienda.com',
        defaults={
            'nombre': 'Miguel Villegas',
            'telefono': '5512345678',
            'contrasena': clave_demo,
            'puntos': 450,
            'tarjeta_vinculada': '**** **** **** 4821',
            'intereses_deportivos': 'Fútbol, Running, Gimnasio',
        }
    )

    # 3. Productos en Stock
    productos_data = [
        ('7501001001', 'Tenis Running Pro X', 'Running', 25, Decimal('2499.00'), 90),
        ('7501001002', 'Balón Fútbol Oficial #5', 'Fútbol', 40, Decimal('799.00'), 30),
        ('7501001003', 'Mancuernas Hexagonales 10kg (Par)', 'Gimnasio', 15, Decimal('1250.00'), 180),
        ('7501001004', 'Playera Dry-Fit Entrenamiento', 'Ropa Deportiva', 50, Decimal('499.00'), 30),
        ('7501001005', 'Raqueta Tenis Carbono Lite', 'Tenis', 8, Decimal('3200.00'), 365),
        ('7501001006', 'Guantes Portero Pro Grip', 'Fútbol', 3, Decimal('950.00'), 60),
    ]
    productos = []
    for cod, nom, cat, cant, precio, gar in productos_data:
        prod, _ = Stock.objects.get_or_create(
            codigo_barras=cod,
            defaults={
                'nombre_producto': nom,
                'categoria_deportiva': cat,
                'cantidad': cant,
                'precio': precio,
                'estado': 'Disponible',
                'dias_garantia': gar,
            }
        )
        productos.append(prod)

    # 4. Campañas de Marketing
    camp1, _ = Campana_Marketing.objects.get_or_create(
        codigo_cupon='DEPORTE15',
        defaults={
            'nombre_campana': 'Temporada Maratón 15%',
            'segmento_objetivo': 'Running y Gimnasio',
            'porcentaje_descuento': Decimal('15.00'),
            'puntos_requeridos': 100,
            'pixel_analitica': 'PX-MARATON-2026',
        }
    )
    Campana_Marketing.objects.get_or_create(
        codigo_cupon='GOL20',
        defaults={
            'nombre_campana': 'Torneo Apertura 20%',
            'segmento_objetivo': 'Fútbol',
            'porcentaje_descuento': Decimal('20.00'),
            'puntos_requeridos': 200,
            'pixel_analitica': 'PX-FUTBOL-2026',
        }
    )

    # 5. Ventas, Plan MSI, Garantía y Reportes iniciales
    venta1, creada = Ventas.objects.get_or_create(
        folio_ticket='TCK-2026-0001',
        defaults={
            'id_cliente': cliente,
            'id_empleado': empleados['Vendedor'],
            'id_producto': productos[0],
            'id_campana': camp1,
            'cantidad': 1,
            'total': Decimal('2124.15'),
            'tipo_pago': 'MSI',
            'facturacion_fiscal': True,
        }
    )

    if creada:
        Pagos_MSI.objects.create(
            id_venta=venta1,
            id_cliente=cliente,
            monto_total=Decimal('2124.15'),
            mensualidad=Decimal('708.05'),
            meses_totales=3,
            meses_restantes=2,
            fecha_limite=date.today() + timedelta(days=20),
            estado='Al corriente',
        )
        Devolucion_Garantia.objects.create(
            id_venta=venta1,
            id_cliente=cliente,
            tipo_tramite='Cambio físico',
            motivo='Solicito cambio de talla de 27.5 a 28.0 cm.',
            estado='Pendiente',
        )
        Reportes.objects.create(
            id_empleado=empleados['Almacenista'],
            area_afectada='Inventario / Stock',
            tipo_reporte='Alerta de seguridad',
            descripcion='Stock bajo en Guantes Portero Pro Grip (solo 3 unidades restantes).',
            estado='Abierto',
        )
        Reportes.objects.create(
            id_cliente=cliente,
            area_afectada='Tienda en Línea',
            tipo_reporte='Encuesta de satisfacción',
            descripcion='Excelente atención en caja y rapidez en la entrega.',
            calificacion=5,
            estado='Resuelto',
        )

    print("Datos iniciales cargados correctamente.")

if __name__ == '__main__':
    cargar()