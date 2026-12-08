from django.urls import path
from . import views

urlpatterns = [
    # Portada pública, registro y autenticación
    path('', views.inicio_view, name='inicio'),
    path('login/', views.login_view, name='login'),
    path('registro/', views.registro_cliente_view, name='registro'),
    path('logout/', views.logout_view, name='logout'),

    # Paneles de los 5 roles
    path('panel/administrador/', views.panel_admin, name='panel_admin'),
    path('panel/gerente/', views.panel_gerente, name='panel_gerente'),
    path('panel/vendedor/', views.panel_vendedor, name='panel_vendedor'),
    path('panel/almacenista/', views.panel_almacenista, name='panel_almacenista'),
    path('panel/cliente/', views.panel_cliente, name='panel_cliente'),

    # Acciones operativas del sistema
    path('accion/venta/', views.registrar_venta, name='registrar_venta'),
    path('accion/stock/', views.gestionar_stock, name='gestionar_stock'),
    path('accion/garantia/crear/', views.crear_garantia, name='crear_garantia'),
    path('accion/garantia/estado/', views.actualizar_garantia, name='actualizar_garantia'),
    path('accion/campana/', views.crear_campana, name='crear_campana'),
    path('accion/empleado/', views.gestionar_empleado, name='gestionar_empleado'),
    path('accion/reporte/', views.gestionar_reporte, name='gestionar_reporte'),
    path('accion/msi/pagar/', views.abonar_msi, name='abonar_msi'),
]