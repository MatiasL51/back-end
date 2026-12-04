from django import forms
from django.db.models import Q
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

        if "curso" in self.fields:
            queryset_cursos = Curso.objects.filter(activo=True)
            if self.instance and self.instance.pk and self.instance.curso_id:
                queryset_cursos = Curso.objects.filter(
                    Q(activo=True) | Q(pk=self.instance.curso_id)
                ).distinct()
            self.fields["curso"].queryset = queryset_cursos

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

        if "profesor_jefe" in self.fields:
            queryset_activos = Profesor.objects.filter(activo=True)
            # Si estamos editando un curso que ya tiene un profesor jefe asignado,
            # lo incluimos para que no desaparezca si fue deshabilitado posteriormente.
            if self.instance and self.instance.pk and self.instance.profesor_jefe_id:
                queryset_activos = Profesor.objects.filter(
                    Q(activo=True) | Q(pk=self.instance.profesor_jefe_id)
                ).distinct()
            self.fields["profesor_jefe"].queryset = queryset_activos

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