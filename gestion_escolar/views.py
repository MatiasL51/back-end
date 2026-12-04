from django.contrib import messages
from django.shortcuts import get_object_or_404, redirect, render
from django.views.decorators.http import require_POST
from rest_framework import viewsets

from .forms import AlumnoForm, CursoForm, ProfesorForm
from .models import Alumno, Curso, Profesor
from .serializers import AlumnoSerializer, CursoSerializer, ProfesorSerializer


# --- API REST (Django REST Framework) ---
class CursoViewSet(viewsets.ModelViewSet):
  queryset = Curso.objects.all()
  serializer_class = CursoSerializer


class AlumnoViewSet(viewsets.ModelViewSet):
  queryset = Alumno.objects.all()
  serializer_class = AlumnoSerializer


class ProfesorViewSet(viewsets.ModelViewSet):
  queryset = Profesor.objects.all()
  serializer_class = ProfesorSerializer


# --- Vistas HTML (Panel Admin) ---
def vista_admin(request):
  context = {
      "total_alumnos": Alumno.objects.count(),
      "alumnos_activos": Alumno.objects.filter(activo=True).count(),
      "total_cursos": Curso.objects.count(),
      "cursos_activos": Curso.objects.filter(activo=True).count(),
      "total_profesores": Profesor.objects.count(),
      "profesores_activos": Profesor.objects.filter(activo=True).count(),
      "ultimos_alumnos": Alumno.objects.select_related("curso").order_by(
          "-fecha_registro", "-id"
      )[:5],
      "ultimos_profesores": Profesor.objects.order_by(
          "-fecha_registro", "-id"
      )[:5],
  }
  return render(request, "panel_admin/vista_admin.html", context)


def lista_alumnos(request):
  alumnos = Alumno.objects.select_related("curso").all()
  return render(request, "panel_admin/alumnos/lista_alumnos.html", {"alumnos": alumnos})


def lista_cursos(request):
  cursos = (
      Curso.objects.select_related("profesor_jefe")
      .prefetch_related("alumnos")
      .all()
  )
  return render(request, "panel_admin/cursos/lista_cursos.html", {"cursos": cursos})


def detalle_curso(request, pk):
  curso = get_object_or_404(
      Curso.objects.select_related("profesor_jefe").prefetch_related("alumnos"),
      pk=pk,
  )
  alumnos = curso.alumnos.all()
  return render(
      request,
      "panel_admin/cursos/detalle_curso.html",
      {"curso": curso, "alumnos": alumnos},
  )


def crear_alumno(request):
  if request.method == "POST":
    form = AlumnoForm(request.POST)
    if form.is_valid():
      form.save()
      messages.success(request, "Alumno creado correctamente.")
      return redirect("lista_alumnos")
    messages.error(request, "Revisa los campos del formulario.")
  else:
    form = AlumnoForm()

  return render(request, "panel_admin/alumnos/crear_alumno.html", {"form": form})


def editar_alumno(request, pk):
  alumno = get_object_or_404(Alumno, pk=pk)
  if request.method == "POST":
    form = AlumnoForm(request.POST, instance=alumno)
    if form.is_valid():
      form.save()
      messages.success(request, "Alumno actualizado correctamente.")
      return redirect("detalle_alumno", pk=alumno.pk)
    messages.error(request, "Revisa los campos del formulario.")
  else:
    form = AlumnoForm(instance=alumno)

  return render(
      request,
      "panel_admin/alumnos/editar_alumno.html",
      {"form": form, "alumno": alumno},
  )


@require_POST
def deshabilitar_alumno(request, pk):
  alumno = get_object_or_404(Alumno, pk=pk)
  alumno.activo = False
  alumno.save(update_fields=["activo", "ultima_actualizacion"])
  messages.warning(
      request, f"Alumno {alumno.nombre} {alumno.apellido} deshabilitado."
  )
  return redirect("lista_alumnos")


@require_POST
def activar_alumno(request, pk):
  alumno = get_object_or_404(Alumno, pk=pk)
  alumno.activo = True
  alumno.save(update_fields=["activo", "ultima_actualizacion"])
  messages.success(
      request, f"Alumno {alumno.nombre} {alumno.apellido} habilitado."
  )
  return redirect("lista_alumnos")


def detalle_alumno(request, pk):
  alumno = get_object_or_404(Alumno.objects.select_related("curso"), pk=pk)
  return render(request, "panel_admin/alumnos/detalle_alumno.html", {"alumno": alumno})


def crear_curso(request):
  if request.method == "POST":
    form = CursoForm(request.POST)
    if form.is_valid():
      form.save()
      messages.success(request, "Curso creado correctamente.")
      return redirect("lista_cursos")
    messages.error(request, "Revisa los campos del formulario.")
  else:
    form = CursoForm()

  return render(request, "panel_admin/cursos/crear_curso.html", {"form": form})


def editar_curso(request, pk):
  curso = get_object_or_404(Curso, pk=pk)
  if request.method == "POST":
    form = CursoForm(request.POST, instance=curso)
    if form.is_valid():
      form.save()
      messages.success(request, "Curso actualizado correctamente.")
      return redirect("lista_cursos")
    messages.error(request, "Revisa los campos del formulario.")
  else:
    form = CursoForm(instance=curso)

  return render(
      request,
      "panel_admin/cursos/editar_curso.html",
      {"form": form, "curso": curso},
  )


@require_POST
def deshabilitar_curso(request, pk):
  curso = get_object_or_404(Curso, pk=pk)
  curso.activo = False
  curso.save(update_fields=["activo", "ultima_actualizacion"])
  messages.warning(request, f"Curso {curso.nombre} deshabilitado.")
  return redirect("lista_cursos")


@require_POST
def activar_curso(request, pk):
  curso = get_object_or_404(Curso, pk=pk)
  curso.activo = True
  curso.save(update_fields=["activo", "ultima_actualizacion"])
  messages.success(request, f"Curso {curso.nombre} habilitado.")
  return redirect("lista_cursos")


def lista_profesores(request):
  profesores = Profesor.objects.all()
  return render(
      request, "panel_admin/profesores/lista_profesores.html", {"profesores": profesores}
  )


def crear_profesor(request):
  if request.method == "POST":
    form = ProfesorForm(request.POST)
    if form.is_valid():
      form.save()
      messages.success(request, "Profesor registrado correctamente.")
      return redirect("lista_profesores")
    messages.error(request, "Revisa los campos del formulario.")
  else:
    form = ProfesorForm()

  return render(request, "panel_admin/profesores/crear_profesor.html", {"form": form})


def detalle_profesor(request, pk):
  profesor = get_object_or_404(Profesor, pk=pk)
  return render(
      request, "panel_admin/profesores/detalle_profesor.html", {"profesor": profesor}
  )


def editar_profesor(request, pk):
  profesor = get_object_or_404(Profesor, pk=pk)
  if request.method == "POST":
    form = ProfesorForm(request.POST, instance=profesor)
    if form.is_valid():
      form.save()
      messages.success(request, "Profesor actualizado correctamente.")
      return redirect("detalle_profesor", pk=profesor.pk)
    messages.error(request, "Revisa los campos del formulario.")
  else:
    form = ProfesorForm(instance=profesor)

  return render(
      request,
      "panel_admin/profesores/editar_profesor.html",
      {"form": form, "profesor": profesor},
  )


@require_POST
def deshabilitar_profesor(request, pk):
  profesor = get_object_or_404(Profesor, pk=pk)
  profesor.activo = False
  profesor.save(update_fields=["activo", "ultima_actualizacion"])
  messages.warning(
      request, f"Profesor {profesor.nombre} {profesor.apellido} deshabilitado."
  )
  return redirect("lista_profesores")


@require_POST
def activar_profesor(request, pk):
  profesor = get_object_or_404(Profesor, pk=pk)
  profesor.activo = True
  profesor.save(update_fields=["activo", "ultima_actualizacion"])
  messages.success(
      request, f"Profesor {profesor.nombre} {profesor.apellido} habilitado."
  )
  return redirect("lista_profesores")