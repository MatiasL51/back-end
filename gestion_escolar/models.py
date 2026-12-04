from django.db import models


class Profesor(models.Model):
  ASIGNATURAS = [
      ("Lenguaje", "Lenguaje"),
      ("Matematicas", "Matematicas"),
      ("Historia", "Historia"),
      ("Ciencias", "Ciencias"),
      ("Ingles", "Ingles"),
  ]

  rut = models.CharField(
      max_length=20,
      verbose_name="RUT / Identificación",
      help_text="Formato: 12.345.678-9",
  )
  nombre = models.CharField(max_length=30, verbose_name="Nombre(s)")
  apellido = models.CharField(max_length=30, verbose_name="Apellido(s)")
  email = models.EmailField(max_length=50, verbose_name="Correo Electrónico")
  fecha_nacimiento = models.DateField(
      verbose_name="Fecha de Nacimiento", null=True, blank=True
  )
  telefono = models.CharField(
      max_length=15, blank=True, null=True, verbose_name="Teléfono de Contacto"
  )
  direccion = models.TextField(blank=True, null=True, verbose_name="Dirección")
  asignatura = models.CharField(
      max_length=30,
      choices=ASIGNATURAS,
      verbose_name="Asignatura",
      help_text="Selecciona la asignatura que imparte.",
  )
  activo = models.BooleanField(
      default=True,
      verbose_name="Activo",
      help_text="Indica si el profesor se encuentra activo actualmente.",
  )
  fecha_registro = models.DateTimeField(
      auto_now_add=True, null=True, blank=True, verbose_name="Fecha de Registro"
  )
  ultima_actualizacion = models.DateTimeField(
      auto_now=True,
      null=True,
      blank=True,
      verbose_name="Última Actualización",
  )

  class Meta:
    verbose_name = "Profesor"
    verbose_name_plural = "Profesores"
    ordering = ["apellido", "nombre"]

  def __str__(self):
    return f"{self.apellido}, {self.nombre} ({self.asignatura})"


class Curso(models.Model):
  CURSOS_BASICOS = [
      ("1° Básico", "1° Básico"),
      ("2° Básico", "2° Básico"),
      ("3° Básico", "3° Básico"),
      ("4° Básico", "4° Básico"),
      ("5° Básico", "5° Básico"),
      ("6° Básico", "6° Básico"),
      ("7° Básico", "7° Básico"),
      ("8° Básico", "8° Básico"),
  ]

  nombre = models.CharField(
      max_length=50,
      choices=CURSOS_BASICOS,
      verbose_name="Nombre del Curso",
      help_text="Selecciona un curso de 1° a 8° Básico.",
  )
  descripcion = models.TextField(
      blank=True, null=True, verbose_name="Descripción del Curso"
  )
  profesor_jefe = models.ForeignKey(
      Profesor,
      on_delete=models.SET_NULL,
      null=True,
      blank=True,
      related_name="cursos_jefatura",
      verbose_name="Profesor Jefe",
      help_text="Selecciona el profesor jefe asignado al curso.",
  )

  # Metadatos y control
  activo = models.BooleanField(
      default=True,
      verbose_name="Activo",
      help_text="Indica si el curso se encuentra impartiendo actualmente.",
  )
  fecha_creacion = models.DateTimeField(
      auto_now_add=True, null=True, blank=True, verbose_name="Fecha de Creación"
  )
  ultima_actualizacion = models.DateTimeField(
      auto_now=True,
      null=True,
      blank=True,
      verbose_name="Última Actualización",
  )

  class Meta:
    verbose_name = "Curso"
    verbose_name_plural = "Cursos"
    ordering = ["nombre"]

  def __str__(self):
    return self.nombre


class Alumno(models.Model):
  rut = models.CharField(
      max_length=20,
      verbose_name="RUT / Identificación",
      help_text="Formato: 12.345.678-9",
  )
  nombre = models.CharField(max_length=30, verbose_name="Nombre(s)")
  apellido = models.CharField(max_length=30, verbose_name="Apellido(s)")
  email = models.EmailField(max_length=50, verbose_name="Correo Electrónico")
  fecha_nacimiento = models.DateField(
      verbose_name="Fecha de Nacimiento", null=True, blank=True
  )
  telefono = models.CharField(
      max_length=15, blank=True, null=True, verbose_name="Teléfono de Contacto"
  )
  direccion = models.TextField(blank=True, null=True, verbose_name="Dirección")
  curso = models.ForeignKey(
      Curso,
      on_delete=models.SET_NULL,
      null=True,
      blank=True,
      related_name="alumnos",
      verbose_name="Curso",
  )
  activo = models.BooleanField(
      default=True,
      verbose_name="Activo",
      help_text="Indica si el alumno se encuentra matriculado actualmente.",
  )
  fecha_registro = models.DateTimeField(
      auto_now_add=True, null=True, blank=True, verbose_name="Fecha de Registro"
  )
  ultima_actualizacion = models.DateTimeField(
      auto_now=True,
      null=True,
      blank=True,
      verbose_name="Última Actualización",
  )

  class Meta:
    verbose_name = "Alumno"
    verbose_name_plural = "Alumnos"
    ordering = ["apellido", "nombre"]

  def __str__(self):
    return f"{self.apellido}, {self.nombre} - {self.rut}"