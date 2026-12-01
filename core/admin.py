from django.contrib import admin
from .models import Profile, Education, Skill, Project, Experience, ContactMessage

@admin.register(Profile)
class ProfileAdmin(admin.ModelAdmin):
    list_display = ('naran_kompletu', 'titulu_profisaun', 'email', 'telefone')

@admin.register(Education)
class EducationAdmin(admin.ModelAdmin):
    list_display = ('naran_instituisaun', 'nivel_edukasaun', 'tinan_hahu', 'tinan_remata')

@admin.register(Skill)
class SkillAdmin(admin.ModelAdmin):
    list_display = ('naran_skill', 'nivel_persentajen')

@admin.register(Project)
class ProjectAdmin(admin.ModelAdmin):
    list_display = ('naran_projetu', 'teknolojia', 'link_projetu')

@admin.register(Experience)
class ExperienceAdmin(admin.ModelAdmin):
    list_display = ('kargu_servisu', 'naran_empresa', 'data_hahu', 'data_remata')

@admin.register(ContactMessage)
class ContactMessageAdmin(admin.ModelAdmin):
    list_display = ('naran_visitante', 'email_visitante', 'assuntu', 'data_haruka')
    readonly_fields = ('naran_visitante', 'email_visitante', 'assuntu', 'mensajen', 'data_haruka')

from django.contrib import admin
from core.models import Profile, Home, AboutMe, Education, Skill, Project, Experience, ContactMessage


@admin.register(Home)
class HomeAdmin(admin.ModelAdmin):
    list_display = ("naran_kompletu", "titulu_profisaun")
    fieldsets = (
        ("Informasaun Home", {
            "fields": ("naran_kompletu", "titulu_profisaun", "introdusaun_badak", "fotografia", "foto_sampul", "foto_sampul_avatar")
        }),
    )


@admin.register(AboutMe)
class AboutMeAdmin(admin.ModelAdmin):
    list_display = ("naran_kompletu", "email", "telefone", "fatin_moris")
    fieldsets = (
        ("Sobre Ha'u (About Me)", {
            "fields": ("biografia", "fatin_moris", "data_moris", "email", "telefone")
        }),
    )

from core.models import NavbarBrand

@admin.register(NavbarBrand)
class NavbarBrandAdmin(admin.ModelAdmin):
    list_display = ("titulu_navbar",)

