from django.contrib import messages
from django.shortcuts import get_object_or_404, redirect, render
from django.views.decorators.http import require_POST
from rest_framework import viewsets

from .forms import AlumnoForm, CursoForm
from .models import Alumno, Curso
from .serializers import AlumnoSerializer, CursoSerializer


# --- API REST (Django REST Framework) ---
class CursoViewSet(viewsets.ModelViewSet):
  queryset = Curso.objects.all()
  serializer_class = CursoSerializer


class AlumnoViewSet(viewsets.ModelViewSet):
  queryset = Alumno.objects.all()
  serializer_class = AlumnoSerializer


# --- Vistas HTML (Panel Admin) ---
def vista_admin(request):
  context = {
      "total_alumnos": Alumno.objects.count(),
      "total_cursos": Curso.objects.count(),
  }
  return render(request, "panel_admin/vista_admin.html", context)


def lista_alumnos(request):
  alumnos = Alumno.objects.select_related("curso").all()
  return render(request, "panel_admin/lista_alumnos.html", {"alumnos": alumnos})


def lista_cursos(request):
  cursos = Curso.objects.prefetch_related("alumnos").all()
  return render(request, "panel_admin/lista_cursos.html", {"cursos": cursos})


def detalle_curso(request, pk):
  curso = get_object_or_404(Curso.objects.prefetch_related("alumnos"), pk=pk)
  alumnos = curso.alumnos.all()
  return render(
      request,
      "panel_admin/detalle_curso.html",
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

  return render(request, "panel_admin/crear_alumno.html", {"form": form})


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
      "panel_admin/editar_alumno.html",
      {"form": form, "alumno": alumno},
  )


@require_POST
def deshabilitar_alumno(request, pk):
  alumno = get_object_or_404(Alumno, pk=pk)
  alumno.activo = False
  alumno.save(update_fields=["activo", "ultima_actualizacion"])
  messages.warning(request, f"Alumno {alumno.nombre} {alumno.apellido} deshabilitado.")
  return redirect("lista_alumnos")


@require_POST
def activar_alumno(request, pk):
  alumno = get_object_or_404(Alumno, pk=pk)
  alumno.activo = True
  alumno.save(update_fields=["activo", "ultima_actualizacion"])
  messages.success(request, f"Alumno {alumno.nombre} {alumno.apellido} habilitado.")
  return redirect("lista_alumnos")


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

  return render(request, "panel_admin/crear_curso.html", {"form": form})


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
      "panel_admin/editar_curso.html",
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


def detalle_alumno(request, pk):
  alumno = get_object_or_404(Alumno.objects.select_related("curso"), pk=pk)
  return render(request, "panel_admin/detalle_alumno.html", {"alumno": alumno})