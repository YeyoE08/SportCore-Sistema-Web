from django.db import models


class Empleado(models.Model):
    CARGO_CHOICES = [
        ('Administrador', 'Administrador'),
        ('Gerente', 'Gerente'),
        ('Vendedor', 'Vendedor'),
        ('Almacenista', 'Almacenista'),
    ]
    ESTADO_CHOICES = [
        ('Activo', 'Activo'),
        ('Inactivo', 'Inactivo'),
        ('Suspendido', 'Suspendido'),
    ]

    id_empleado = models.AutoField(primary_key=True)
    nombre = models.CharField(max_length=150)
    correo_electronico = models.EmailField(unique=True)
    contrasena = models.CharField(max_length=255)
    cargo = models.CharField(max_length=50, choices=CARGO_CHOICES, default='Vendedor')
    horario_asignado = models.CharField(max_length=100, default='Matutino (09:00 - 17:00)')
    puntos_empleado = models.IntegerField(default=0)
    estado = models.CharField(max_length=30, choices=ESTADO_CHOICES, default='Activo')

    class Meta:
        db_table = 'empleado'

    def __str__(self):
        return f"{self.nombre} ({self.cargo})"


class Cliente(models.Model):
    id_cliente = models.AutoField(primary_key=True)
    nombre = models.CharField(max_length=150)
    correo = models.EmailField(unique=True)
    telefono = models.CharField(max_length=20, blank=True, null=True)
    contrasena = models.CharField(max_length=255)
    puntos = models.IntegerField(default=0)
    tarjeta_vinculada = models.CharField(max_length=100, blank=True, null=True)
    intereses_deportivos = models.CharField(max_length=200, blank=True, null=True)

    class Meta:
        db_table = 'cliente'

    def __str__(self):
        return f"{self.nombre} ({self.correo})"


class Stock(models.Model):
    ESTADO_CHOICES = [
        ('Disponible', 'Disponible'),
        ('Agotado', 'Agotado'),
        ('Descontinuado', 'Descontinuado'),
    ]

    id_producto = models.AutoField(primary_key=True)
    codigo_barras = models.CharField(max_length=50, unique=True)
    nombre_producto = models.CharField(max_length=150)
    categoria_deportiva = models.CharField(max_length=100)
    cantidad = models.IntegerField(default=0)
    precio = models.DecimalField(max_digits=10, decimal_places=2)
    estado = models.CharField(max_length=30, choices=ESTADO_CHOICES, default='Disponible')
    dias_garantia = models.IntegerField(default=30)

    class Meta:
        db_table = 'stock'

    def __str__(self):
        return f"{self.nombre_producto} (${self.precio})"


class Campana_Marketing(models.Model):
    id_campana = models.AutoField(primary_key=True)
    nombre_campana = models.CharField(max_length=150)
    segmento_objetivo = models.CharField(max_length=150)
    codigo_cupon = models.CharField(max_length=50, unique=True)
    porcentaje_descuento = models.DecimalField(max_digits=5, decimal_places=2, default=0.00)
    puntos_requeridos = models.IntegerField(default=0)
    pixel_analitica = models.CharField(max_length=255, blank=True, null=True)

    class Meta:
        db_table = 'campana_marketing'

    def __str__(self):
        return f"{self.nombre_campana} [{self.codigo_cupon}]"


class Ventas(models.Model):
    TIPO_PAGO_CHOICES = [
        ('Efectivo', 'Efectivo'),
        ('Tarjeta Contado', 'Tarjeta Contado'),
        ('MSI', 'Meses Sin Intereses'),
        ('Puntos', 'Canje de Puntos'),
    ]

    id_venta = models.AutoField(primary_key=True)
    folio_ticket = models.CharField(max_length=50, unique=True)
    id_cliente = models.ForeignKey(Cliente, on_delete=models.CASCADE, db_column='id_cliente')
    id_empleado = models.ForeignKey(Empleado, on_delete=models.SET_NULL, null=True, blank=True, db_column='id_empleado')
    id_producto = models.ForeignKey(Stock, on_delete=models.PROTECT, db_column='id_producto')
    id_campana = models.ForeignKey(Campana_Marketing, on_delete=models.SET_NULL, null=True, blank=True, db_column='id_campana')
    cantidad = models.IntegerField(default=1)
    total = models.DecimalField(max_digits=10, decimal_places=2)
    tipo_pago = models.CharField(max_length=50, choices=TIPO_PAGO_CHOICES, default='Efectivo')
    fecha_venta = models.DateTimeField(auto_now_add=True)
    facturacion_fiscal = models.BooleanField(default=False)

    class Meta:
        db_table = 'ventas'

    def __str__(self):
        return f"Ticket {self.folio_ticket} - ${self.total}"


class Pagos_MSI(models.Model):
    ESTADO_CHOICES = [
        ('Al corriente', 'Al corriente'),
        ('Atrasado', 'Atrasado'),
        ('Liquidado', 'Liquidado'),
    ]

    id_plan = models.AutoField(primary_key=True)
    id_venta = models.ForeignKey(Ventas, on_delete=models.CASCADE, db_column='id_venta')
    id_cliente = models.ForeignKey(Cliente, on_delete=models.CASCADE, db_column='id_cliente')
    monto_total = models.DecimalField(max_digits=10, decimal_places=2)
    mensualidad = models.DecimalField(max_digits=10, decimal_places=2)
    meses_totales = models.IntegerField(default=3)
    meses_restantes = models.IntegerField(default=3)
    fecha_limite = models.DateField()
    estado = models.CharField(max_length=30, choices=ESTADO_CHOICES, default='Al corriente')

    class Meta:
        db_table = 'pagos_msi'

    def __str__(self):
        return f"Plan #{self.id_plan} - {self.id_cliente.nombre}"


class Devolucion_Garantia(models.Model):
    TRAMITE_CHOICES = [
        ('Devolución', 'Devolución'),
        ('Cambio físico', 'Cambio físico'),
        ('Garantía', 'Garantía'),
    ]
    ESTADO_CHOICES = [
        ('Pendiente', 'Pendiente'),
        ('Aprobada', 'Aprobada'),
        ('Rechazada', 'Rechazada'),
        ('Concluida', 'Concluida'),
    ]

    id_solicitud = models.AutoField(primary_key=True)
    id_venta = models.ForeignKey(Ventas, on_delete=models.CASCADE, db_column='id_venta')
    id_cliente = models.ForeignKey(Cliente, on_delete=models.CASCADE, db_column='id_cliente')
    tipo_tramite = models.CharField(max_length=50, choices=TRAMITE_CHOICES, default='Garantía')
    motivo = models.TextField()
    fecha_solicitud = models.DateTimeField(auto_now_add=True)
    estado = models.CharField(max_length=30, choices=ESTADO_CHOICES, default='Pendiente')

    class Meta:
        db_table = 'devolucion_garantia'

    def __str__(self):
        return f"{self.tipo_tramite} #{self.id_solicitud} ({self.estado})"


class Reportes(models.Model):
    TIPO_REPORTE_CHOICES = [
        ('Falla técnica', 'Falla técnica'),
        ('Encuesta de satisfacción', 'Encuesta de satisfacción'),
        ('Alerta de seguridad', 'Alerta de seguridad'),
        ('Conciliación contable', 'Conciliación contable'),
    ]
    ESTADO_CHOICES = [
        ('Abierto', 'Abierto'),
        ('En revisión', 'En revisión'),
        ('Resuelto', 'Resuelto'),
    ]

    id_reporte = models.AutoField(primary_key=True)
    id_empleado = models.ForeignKey(Empleado, on_delete=models.SET_NULL, null=True, blank=True, db_column='id_empleado')
    id_cliente = models.ForeignKey(Cliente, on_delete=models.SET_NULL, null=True, blank=True, db_column='id_cliente')
    area_afectada = models.CharField(max_length=100)
    tipo_reporte = models.CharField(max_length=80, choices=TIPO_REPORTE_CHOICES)
    descripcion = models.TextField()
    calificacion = models.IntegerField(null=True, blank=True)
    fecha_reporte = models.DateTimeField(auto_now_add=True)
    estado = models.CharField(max_length=30, choices=ESTADO_CHOICES, default='Abierto')

    class Meta:
        db_table = 'reportes'

    def __str__(self):
        return f"Reporte #{self.id_reporte} - {self.tipo_reporte}"