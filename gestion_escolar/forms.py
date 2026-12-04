from django import forms
from .models import Alumno, Curso, Profesor


class AlumnoForm(forms.ModelForm):

  class Meta:
    model = Alumno
    exclude = ["fecha_registro", "ultima_actualizacion"]
    widgets = {
        "fecha_nacimiento": forms.DateInput(attrs={"type": "date"}),
        "direccion": forms.Textarea(attrs={"rows": 2}),
    }

  def __init__(self, *args, **kwargs):
    super().__init__(*args, **kwargs)
    for field in self.fields.values():
      if isinstance(field.widget, forms.CheckboxInput):
        field.widget.attrs.update({"class": "form-check-input"})
      elif isinstance(field.widget, forms.Select):
        field.widget.attrs.update({"class": "form-select"})
      else:
        current_class = field.widget.attrs.get("class", "")
        field.widget.attrs["class"] = f"{current_class} form-control".strip()

class CursoForm(forms.ModelForm):

  class Meta:
    model = Curso
    exclude = ["fecha_creacion", "ultima_actualizacion"]
    widgets = {
        "descripcion": forms.Textarea(attrs={"rows": 3}),
    }

  def __init__(self, *args, **kwargs):
    super().__init__(*args, **kwargs)
    for field in self.fields.values():
      if isinstance(field.widget, forms.CheckboxInput):
        field.widget.attrs.update({"class": "form-check-input"})
      elif isinstance(field.widget, forms.Select):
        field.widget.attrs.update({"class": "form-select"})
      else:
        current_class = field.widget.attrs.get("class", "")
        field.widget.attrs["class"] = f"{current_class} form-control".strip()

class ProfesorForm(forms.ModelForm):

  class Meta:
    model = Profesor
    exclude = ["fecha_registro", "ultima_actualizacion"]
    widgets = {
        "fecha_nacimiento": forms.DateInput(attrs={"type": "date"}),
        "direccion": forms.Textarea(attrs={"rows": 2}),
    }

  def __init__(self, *args, **kwargs):
    super().__init__(*args, **kwargs)
    for field in self.fields.values():
      if isinstance(field.widget, forms.CheckboxInput):
        field.widget.attrs.update({"class": "form-check-input"})
      elif isinstance(field.widget, forms.Select):
        field.widget.attrs.update({"class": "form-select"})
      else:
        current_class = field.widget.attrs.get("class", "")
        field.widget.attrs["class"] = f"{current_class} form-control".strip()