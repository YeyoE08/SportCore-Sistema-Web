from decimal import Decimal
from django.test import TestCase, Client
from django.contrib.auth.hashers import make_password
from .models import Empleado, Cliente, Stock, Campana_Marketing, Ventas, Reportes


class SportCoreUnitTests(TestCase):
    def setUp(self):
        self.client = Client()
        self.cliente = Cliente.objects.create(
            nombre='Cliente Prueba',
            correo='test_cli@tienda.com',
            contrasena=make_password('123456'),
            puntos=300,
        )
        self.vendedor = Empleado.objects.create(
            nombre='Vendedor Prueba',
            correo_electronico='test_vend@tienda.com',
            contrasena=make_password('123456'),
            cargo='Vendedor',
            estado='Activo',
        )
        self.producto = Stock.objects.create(
            codigo_barras='999000111',
            nombre_producto='Balón Test',
            categoria_deportiva='Fútbol',
            cantidad=10,
            precio=Decimal('500.00'),
            estado='Disponible',
            dias_garantia=30,
        )
        self.campana = Campana_Marketing.objects.create(
            nombre_campana='Promo Test',
            segmento_objetivo='Fútbol',
            codigo_cupon='TEST10',
            porcentaje_descuento=Decimal('10.00'),
            puntos_requeridos=50,
        )

    def test_registro_nuevo_cliente(self):
        resp = self.client.post('/registro/', {
            'nombre': 'Nuevo Usuario',
            'correo': 'nuevo@tienda.com',
            'telefono': '5511223344',
            'contrasena': 'clave123',
        })
        self.assertEqual(resp.status_code, 302)
        self.assertTrue(Cliente.objects.filter(correo='nuevo@tienda.com', puntos=50).exists())

    def test_venta_con_cupon_y_descuento_stock(self):
        session = self.client.session
        session['usuario_id'] = self.vendedor.id_empleado
        session['usuario_nombre'] = self.vendedor.nombre
        session['rol'] = 'Vendedor'
        session.save()

        resp = self.client.post('/accion/venta/', {
            'id_cliente': self.cliente.id_cliente,
            'id_producto': self.producto.id_producto,
            'cantidad': 2,
            'id_campana': self.campana.id_campana,
            'tipo_pago': 'Efectivo',
        })
        self.assertEqual(resp.status_code, 302)
        self.producto.refresh_from_db()
        self.assertEqual(self.producto.cantidad, 8)
        venta = Ventas.objects.first()
        self.assertEqual(venta.total, Decimal('900.00'))

    def test_generacion_reporte_satisfaccion(self):
        session = self.client.session
        session['usuario_id'] = self.cliente.id_cliente
        session['usuario_nombre'] = self.cliente.nombre
        session['rol'] = 'Cliente'
        session.save()

        resp = self.client.post('/accion/reporte/', {
            'accion': 'nuevo',
            'area_afectada': 'Tienda en Línea',
            'tipo_reporte': 'Encuesta de satisfacción',
            'calificacion': 5,
            'descripcion': 'Excelente servicio.',
        })
        self.assertEqual(resp.status_code, 302)
        self.assertEqual(Reportes.objects.count(), 1)