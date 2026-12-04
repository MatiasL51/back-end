from django.urls import include, path
from rest_framework.routers import DefaultRouter
from . import views

router = DefaultRouter()
router.register(r"alumnos", views.AlumnoViewSet, basename="alumno")
router.register(r"cursos", views.CursoViewSet, basename="curso")
router.register(r"profesores", views.ProfesorViewSet, basename="profesor")

urlpatterns = [
    # Endpoints de la API REST (URLs de la app)
    path("api/", include(router.urls)),
    # Vistas HTML (URLs de la app)
    path("", views.vista_admin, name="vista_admin"),
    path("alumnos/", views.lista_alumnos, name="lista_alumnos"),
    path("alumnos/crear/", views.crear_alumno, name="crear_alumno"),
    path("alumnos/<int:pk>/", views.detalle_alumno, name="detalle_alumno"),
    path("alumnos/<int:pk>/editar/", views.editar_alumno, name="editar_alumno"),
    path("alumnos/<int:pk>/deshabilitar/", views.deshabilitar_alumno, name="deshabilitar_alumno"),
    path("alumnos/<int:pk>/activar/", views.activar_alumno, name="activar_alumno"),
    path("cursos/", views.lista_cursos, name="lista_cursos"),
    path("cursos/crear/", views.crear_curso, name="crear_curso"),
    path("cursos/<int:pk>/", views.detalle_curso, name="detalle_curso"),
    path("cursos/<int:pk>/editar/", views.editar_curso, name="editar_curso"),
    path("cursos/<int:pk>/deshabilitar/", views.deshabilitar_curso, name="deshabilitar_curso"),
    path("cursos/<int:pk>/activar/", views.activar_curso, name="activar_curso"),
    path("profesores/", views.lista_profesores, name="lista_profesores"),
    path("profesores/crear/", views.crear_profesor, name="crear_profesor"),
    path("profesores/<int:pk>/", views.detalle_profesor, name="detalle_profesor"),
    path("profesores/<int:pk>/editar/", views.editar_profesor, name="editar_profesor"),
    path("profesores/<int:pk>/deshabilitar/", views.deshabilitar_profesor, name="deshabilitar_profesor"),
    path("profesores/<int:pk>/activar/", views.activar_profesor, name="activar_profesor"),
]