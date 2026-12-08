import uuid
from datetime import date, timedelta
from decimal import Decimal
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.contrib.auth.hashers import make_password, check_password
from .models import (
    Empleado, Cliente, Stock, Campana_Marketing,
    Ventas, Pagos_MSI, Devolucion_Garantia, Reportes
)


def redirigir_por_rol(rol):
    rutas = {
        'Administrador': 'panel_admin',
        'Gerente': 'panel_gerente',
        'Vendedor': 'panel_vendedor',
        'Almacenista': 'panel_almacenista',
        'Cliente': 'panel_cliente',
    }
    return redirect(rutas.get(rol, 'inicio'))


# ==========================================
# PORTADA PÚBLICA, REGISTRO Y AUTENTICACIÓN
# ==========================================
def inicio_view(request):
    categoria = request.GET.get('categoria', '').strip()
    productos = Stock.objects.filter(estado='Disponible', cantidad__gt=0)
    if categoria:
        productos = productos.filter(categoria_deportiva=categoria)

    categorias = (
        Stock.objects.filter(estado='Disponible', cantidad__gt=0)
        .values_list('categoria_deportiva', flat=True)
        .distinct()
    )
    campanas = Campana_Marketing.objects.all()

    context = {
        'productos': productos,
        'categorias': categorias,
        'categoria_activa': categoria,
        'campanas': campanas,
    }
    return render(request, 'inicio.html', context)


def registro_cliente_view(request):
    if request.session.get('rol'):
        return redirigir_por_rol(request.session['rol'])

    if request.method == 'POST':
        nombre = request.POST.get('nombre', '').strip()
        correo = request.POST.get('correo', '').strip().lower()
        telefono = request.POST.get('telefono', '').strip()
        intereses = request.POST.get('intereses_deportivos', '').strip()
        tarjeta = request.POST.get('tarjeta_vinculada', '').strip()
        contrasena = request.POST.get('contrasena', '')

        if Cliente.objects.filter(correo=correo).exists() or Empleado.objects.filter(correo_electronico=correo).exists():
            messages.error(request, 'Ese correo electrónico ya se encuentra registrado.')
            return render(request, 'registro.html')

        cliente = Cliente.objects.create(
            nombre=nombre,
            correo=correo,
            telefono=telefono,
            contrasena=make_password(contrasena),
            puntos=50,
            tarjeta_vinculada=tarjeta if tarjeta else 'Sin vincular',
            intereses_deportivos=intereses if intereses else 'Deporte general',
        )

        request.session['usuario_id'] = cliente.id_cliente
        request.session['usuario_nombre'] = cliente.nombre
        request.session['rol'] = 'Cliente'
        messages.success(request, f'¡Bienvenido a SportCore, {cliente.nombre}! Recibiste 50 puntos de bienvenida.')
        return redirect('panel_cliente')

    return render(request, 'registro.html')


def login_view(request):
    if request.session.get('rol'):
        return redirigir_por_rol(request.session['rol'])

    if request.method == 'POST':
        correo = request.POST.get('correo', '').strip().lower()
        contrasena = request.POST.get('contrasena', '')

        empleado = Empleado.objects.filter(correo_electronico=correo).first()
        if empleado:
            if empleado.estado != 'Activo':
                messages.error(request, f'Tu cuenta se encuentra en estado: {empleado.estado}.')
                return render(request, 'login.html')
            if check_password(contrasena, empleado.contrasena) or contrasena == empleado.contrasena:
                request.session['usuario_id'] = empleado.id_empleado
                request.session['usuario_nombre'] = empleado.nombre
                request.session['rol'] = empleado.cargo
                return redirigir_por_rol(empleado.cargo)

        cliente = Cliente.objects.filter(correo=correo).first()
        if cliente:
            if check_password(contrasena, cliente.contrasena) or contrasena == cliente.contrasena:
                request.session['usuario_id'] = cliente.id_cliente
                request.session['usuario_nombre'] = cliente.nombre
                request.session['rol'] = 'Cliente'
                return redirigir_por_rol('Cliente')

        messages.error(request, 'Correo o contraseña incorrectos.')

    return render(request, 'login.html')


def logout_view(request):
    request.session.flush()
    return redirect('inicio')


# ========================
# PANELES DE LOS 5 ROLES
# ========================
def panel_admin(request):
    if request.session.get('rol') != 'Administrador':
        return redirect('login')
    context = {
        'empleados': Empleado.objects.all().order_by('id_empleado'),
        'clientes': Cliente.objects.all(),
        'reportes': Reportes.objects.all().order_by('-fecha_reporte'),
        'total_ventas': Ventas.objects.count(),
        'productos_count': Stock.objects.count(),
    }
    return render(request, 'panel_admin.html', context)


def panel_gerente(request):
    if request.session.get('rol') != 'Gerente':
        return redirect('login')
    ventas = Ventas.objects.all().order_by('-fecha_venta')
    ingresos = sum((v.total for v in ventas), Decimal('0.00'))
    context = {
        'ventas': ventas,
        'ingresos': ingresos,
        'campanas': Campana_Marketing.objects.all().order_by('-id_campana'),
        'garantias': Devolucion_Garantia.objects.all().order_by('-fecha_solicitud'),
        'reportes': Reportes.objects.all().order_by('-fecha_reporte'),
    }
    return render(request, 'panel_gerente.html', context)


def panel_vendedor(request):
    if request.session.get('rol') != 'Vendedor':
        return redirect('login')
    empleado = get_object_or_404(Empleado, id_empleado=request.session['usuario_id'])
    context = {
        'empleado': empleado,
        'productos': Stock.objects.filter(estado='Disponible', cantidad__gt=0),
        'clientes': Cliente.objects.all(),
        'campanas': Campana_Marketing.objects.all(),
        'ventas': Ventas.objects.all().order_by('-fecha_venta')[:15],
    }
    return render(request, 'panel_vendedor.html', context)


def panel_almacenista(request):
    if request.session.get('rol') != 'Almacenista':
        return redirect('login')
    context = {
        'productos': Stock.objects.all().order_by('cantidad'),
        'garantias': Devolucion_Garantia.objects.all().order_by('-fecha_solicitud'),
        'reportes': Reportes.objects.all().order_by('-fecha_reporte'),
    }
    return render(request, 'panel_almacenista.html', context)


def panel_cliente(request):
    if request.session.get('rol') != 'Cliente':
        return redirect('login')
    cliente = get_object_or_404(Cliente, id_cliente=request.session['usuario_id'])
    context = {
        'cliente': cliente,
        'productos': Stock.objects.filter(estado='Disponible', cantidad__gt=0),
        'producto_seleccionado': request.GET.get('producto', ''),
        'ventas': Ventas.objects.filter(id_cliente=cliente).order_by('-fecha_venta'),
        'planes_msi': Pagos_MSI.objects.filter(id_cliente=cliente).order_by('-id_plan'),
        'garantias': Devolucion_Garantia.objects.filter(id_cliente=cliente).order_by('-fecha_solicitud'),
        'campanas': Campana_Marketing.objects.all(),
    }
    return render(request, 'panel_cliente.html', context)


# ========================
# ACCIONES OPERATIVAS
# ========================
def registrar_venta(request):
    rol = request.session.get('rol')
    if request.method != 'POST' or rol not in ['Vendedor', 'Cliente']:
        return redirect('login')

    producto = get_object_or_404(Stock, id_producto=request.POST.get('id_producto'))
    cantidad = int(request.POST.get('cantidad', 1))

    if cantidad <= 0 or producto.cantidad < cantidad:
        messages.error(request, f'Stock insuficiente para {producto.nombre_producto}.')
        return redirigir_por_rol(rol)

    if rol == 'Cliente':
        cliente = get_object_or_404(Cliente, id_cliente=request.session['usuario_id'])
        empleado = None
    else:
        cliente = get_object_or_404(Cliente, id_cliente=request.POST.get('id_cliente'))
        empleado = get_object_or_404(Empleado, id_empleado=request.session['usuario_id'])

    subtotal = producto.precio * cantidad
    campana = None
    campana_id = request.POST.get('id_campana')
    if campana_id:
        campana = Campana_Marketing.objects.filter(id_campana=campana_id).first()
        if campana:
            if cliente.puntos < campana.puntos_requeridos:
                messages.error(request, f'Se requieren {campana.puntos_requeridos} pts para aplicar {campana.codigo_cupon}.')
                return redirigir_por_rol(rol)
            cliente.puntos -= campana.puntos_requeridos
            descuento = subtotal * (campana.porcentaje_descuento / Decimal('100'))
            subtotal -= descuento

    total = subtotal.quantize(Decimal('0.01'))
    tipo_pago = request.POST.get('tipo_pago', 'Efectivo')

    if tipo_pago == 'Puntos':
        puntos_necesarios = int(total)
        if cliente.puntos < puntos_necesarios:
            messages.error(request, f'Puntos insuficientes ({cliente.puntos} pts disponibles, se requieren {puntos_necesarios}).')
            return redirigir_por_rol(rol)
        cliente.puntos -= puntos_necesarios
    else:
        cliente.puntos += int(total // Decimal('10'))

    folio = f"TCK-{uuid.uuid4().hex[:8].upper()}"
    venta = Ventas.objects.create(
        folio_ticket=folio,
        id_cliente=cliente,
        id_empleado=empleado,
        id_producto=producto,
        id_campana=campana,
        cantidad=cantidad,
        total=total,
        tipo_pago=tipo_pago,
        facturacion_fiscal=bool(request.POST.get('facturacion_fiscal')),
    )

    producto.cantidad -= cantidad
    if producto.cantidad <= 0:
        producto.cantidad = 0
        producto.estado = 'Agotado'
    producto.save()
    cliente.save()

    if empleado:
        empleado.puntos_empleado += 15
        empleado.save()

    if tipo_pago == 'MSI':
        meses = int(request.POST.get('meses_msi', 3))
        mensualidad = (total / Decimal(meses)).quantize(Decimal('0.01'))
        Pagos_MSI.objects.create(
            id_venta=venta,
            id_cliente=cliente,
            monto_total=total,
            mensualidad=mensualidad,
            meses_totales=meses,
            meses_restantes=meses,
            fecha_limite=date.today() + timedelta(days=30),
            estado='Al corriente',
        )

    messages.success(request, f'Compra/Venta registrada con folio {folio} por ${total}.')
    return redirigir_por_rol(rol)


def gestionar_stock(request):
    rol = request.session.get('rol')
    if request.method != 'POST' or rol not in ['Almacenista', 'Administrador', 'Gerente']:
        return redirect('login')

    accion = request.POST.get('accion')
    if accion == 'reabastecer':
        prod = get_object_or_404(Stock, id_producto=request.POST.get('id_producto'))
        extra = int(request.POST.get('cantidad_agregar', 0))
        prod.cantidad += extra
        if prod.cantidad > 0:
            prod.estado = 'Disponible'
        prod.save()
        messages.success(request, f'Se sumaron {extra} unidades a {prod.nombre_producto}.')
    elif accion == 'nuevo':
        cant = int(request.POST.get('cantidad', 0))
        Stock.objects.create(
            codigo_barras=request.POST.get('codigo_barras').strip(),
            nombre_producto=request.POST.get('nombre_producto').strip(),
            categoria_deportiva=request.POST.get('categoria_deportiva').strip(),
            cantidad=cant,
            precio=Decimal(request.POST.get('precio', '0.00')),
            estado='Disponible' if cant > 0 else 'Agotado',
            dias_garantia=int(request.POST.get('dias_garantia', 30)),
        )
        messages.success(request, 'Producto agregado al inventario.')

    return redirigir_por_rol(rol)


def crear_garantia(request):
    if request.method != 'POST' or request.session.get('rol') != 'Cliente':
        return redirect('login')

    cliente = get_object_or_404(Cliente, id_cliente=request.session['usuario_id'])
    venta = get_object_or_404(Ventas, id_venta=request.POST.get('id_venta'), id_cliente=cliente)
    Devolucion_Garantia.objects.create(
        id_venta=venta,
        id_cliente=cliente,
        tipo_tramite=request.POST.get('tipo_tramite', 'Garantía'),
        motivo=request.POST.get('motivo', '').strip(),
        estado='Pendiente',
    )
    messages.success(request, 'Solicitud de garantía/devolución enviada correctamente.')
    return redirect('panel_cliente')


def actualizar_garantia(request):
    rol = request.session.get('rol')
    if request.method != 'POST' or rol not in ['Gerente', 'Almacenista', 'Administrador']:
        return redirect('login')

    solicitud = get_object_or_404(Devolucion_Garantia, id_solicitud=request.POST.get('id_solicitud'))
    solicitud.estado = request.POST.get('estado', 'Pendiente')
    solicitud.save()
    messages.success(request, f'Solicitud #{solicitud.id_solicitud} actualizada a {solicitud.estado}.')
    return redirigir_por_rol(rol)


def crear_campana(request):
    rol = request.session.get('rol')
    if request.method != 'POST' or rol not in ['Gerente', 'Administrador']:
        return redirect('login')

    Campana_Marketing.objects.create(
        nombre_campana=request.POST.get('nombre_campana').strip(),
        segmento_objetivo=request.POST.get('segmento_objetivo').strip(),
        codigo_cupon=request.POST.get('codigo_cupon').strip().upper(),
        porcentaje_descuento=Decimal(request.POST.get('porcentaje_descuento', '10')),
        puntos_requeridos=int(request.POST.get('puntos_requeridos', 0)),
        pixel_analitica=request.POST.get('pixel_analitica', '').strip(),
    )
    messages.success(request, 'Campaña de marketing creada y activa.')
    return redirigir_por_rol(rol)


def gestionar_empleado(request):
    if request.method != 'POST' or request.session.get('rol') != 'Administrador':
        return redirect('login')

    accion = request.POST.get('accion')
    if accion == 'estado':
        emp = get_object_or_404(Empleado, id_empleado=request.POST.get('id_empleado'))
        emp.estado = request.POST.get('estado', 'Activo')
        emp.save()
        messages.success(request, f'Estado de {emp.nombre} cambiado a {emp.estado}.')
    elif accion == 'nuevo':
        Empleado.objects.create(
            nombre=request.POST.get('nombre').strip(),
            correo_electronico=request.POST.get('correo_electronico').strip().lower(),
            contrasena=make_password(request.POST.get('contrasena', '123456')),
            cargo=request.POST.get('cargo', 'Vendedor'),
            horario_asignado=request.POST.get('horario_asignado', 'Matutino (09:00 - 17:00)'),
            estado='Activo',
        )
        messages.success(request, 'Nuevo empleado registrado.')

    return redirect('panel_admin')


def gestionar_reporte(request):
    rol = request.session.get('rol')
    if request.method != 'POST' or not rol:
        return redirect('login')

    accion = request.POST.get('accion')
    if accion == 'resolver' and rol in ['Administrador', 'Gerente', 'Almacenista']:
        rep = get_object_or_404(Reportes, id_reporte=request.POST.get('id_reporte'))
        rep.estado = 'Resuelto'
        rep.save()
        messages.success(request, f'Reporte #{rep.id_reporte} marcado como Resuelto.')
    elif accion == 'nuevo':
        calif = request.POST.get('calificacion')
        Reportes.objects.create(
            id_empleado_id=request.session['usuario_id'] if rol != 'Cliente' else None,
            id_cliente_id=request.session['usuario_id'] if rol == 'Cliente' else None,
            area_afectada=request.POST.get('area_afectada', 'General'),
            tipo_reporte=request.POST.get('tipo_reporte', 'Falla técnica'),
            descripcion=request.POST.get('descripcion', '').strip(),
            calificacion=int(calif) if calif else None,
            estado='Abierto',
        )
        messages.success(request, 'Reporte registrado correctamente.')

    return redirigir_por_rol(rol)


def abonar_msi(request):
    if request.method != 'POST' or request.session.get('rol') != 'Cliente':
        return redirect('login')

    plan = get_object_or_404(Pagos_MSI, id_plan=request.POST.get('id_plan'), id_cliente_id=request.session['usuario_id'])
    if plan.meses_restantes > 0:
        plan.meses_restantes -= 1
        plan.fecha_limite = plan.fecha_limite + timedelta(days=30)
        if plan.meses_restantes == 0:
            plan.estado = 'Liquidado'
        plan.save()
        messages.success(request, f'Mensualidad abonada al Plan #{plan.id_plan}.')

    return redirect('panel_cliente')