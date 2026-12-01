from core.models import NavbarBrand
from django.contrib import messages
from django.shortcuts import redirect, render
from .models import ContactMessage, Education, Experience, Profile, Project, Skill


def home(request):
    if request.method == "POST":
        ContactMessage.objects.create(
            naran_visitante=request.POST.get("naran_visitante", ""),
            email_visitante=request.POST.get("email_visitante", ""),
            assuntu=request.POST.get("assuntu", ""),
            mensajen=request.POST.get("mensajen", ""),
        )
        messages.success(request, "Mensajen haruka ona ho susesu!")
        return redirect("home")

    context = {
        "profile": Profile.objects.first(),
        "navbar_brand": NavbarBrand.objects.first(),
        "educations": Education.objects.all(),
        "skills": Skill.objects.all(),
        "projects": Project.objects.all(),
        "experiences": Experience.objects.all(),
    }
    return render(request, "index.html", context)

