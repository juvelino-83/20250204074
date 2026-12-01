from django.db import models

class Profile(models.Model):
    naran_kompletu = models.CharField(max_length=150)
    fotografia = models.ImageField(upload_to='profile/')
    foto_sampul = models.ImageField(upload_to='sampul/', blank=True, null=True)
    foto_sampul_avatar = models.ImageField(upload_to='sampul_avatar/', blank=True, null=True)
    titulu_profisaun = models.CharField(max_length=150)
    introdusaun_badak = models.TextField()
    biografia = models.TextField()
    data_moris = models.DateField(null=True, blank=True)
    fatin_moris = models.CharField(max_length=150)
    email = models.EmailField()
    telefone = models.CharField(max_length=30)

    def __str__(self):
        return self.naran_kompletu

class Education(models.Model):
    naran_instituisaun = models.CharField(max_length=200)
    nivel_edukasaun = models.CharField(max_length=100)
    tinan_hahu = models.IntegerField()
    tinan_remata = models.CharField(max_length=20, help_text="Ezemplu: 2026 ka 'Atual'")

    class Meta:
        ordering = ['-tinan_hahu']

    def __str__(self):
        return f"{self.nivel_edukasaun} - {self.naran_instituisaun}"

class Skill(models.Model):
    naran_skill = models.CharField(max_length=100)
    fotografia = models.ImageField(upload_to='skills/', blank=True, null=True)
    nivel_persentajen = models.IntegerField(default=80, help_text="1 to'o 100")

    def __str__(self):
        return self.naran_skill

class Project(models.Model):
    naran_projetu = models.CharField(max_length=200)
    deskrisaun = models.TextField()
    fotografia = models.ImageField(upload_to='projects/')
    teknolojia = models.CharField(max_length=200, help_text="Ezemplu: Python, Django, MySQL, Bootstrap 5")
    link_projetu = models.URLField(blank=True, null=True)

    def __str__(self):
        return self.naran_projetu

class Experience(models.Model):
    naran_empresa = models.CharField(max_length=200)
    kargu_servisu = models.CharField(max_length=150)
    data_hahu = models.DateField()
    data_remata = models.DateField(null=True, blank=True, help_text="Husik mamuk se sei servisu hela")
    deskrisaun = models.TextField()

    class Meta:
        ordering = ['-data_hahu']

    def __str__(self):
        return f"{self.kargu_servisu} iha {self.naran_empresa}"

class ContactMessage(models.Model):
    naran_visitante = models.CharField(max_length=150)
    email_visitante = models.EmailField()
    assuntu = models.CharField(max_length=200)
    mensajen = models.TextField()
    data_haruka = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ['-data_haruka']

    def __str__(self):
        return f"{self.naran_visitante} - {self.assuntu}"

class Home(Profile):
    class Meta:
        proxy = True
        verbose_name = "Home"
        verbose_name_plural = "Home"


class AboutMe(Profile):
    class Meta:
        proxy = True
        verbose_name = "About Me"
        verbose_name_plural = "About Me"

class NavbarBrand(models.Model):
    titulu_navbar = models.CharField(
        max_length=120,
        default="Ola! Juvelino Portofolio26",
        verbose_name="Títulu Menu Leten (Navbar)"
    )

    class Meta:
        verbose_name = "Navbar Title"
        verbose_name_plural = "Navbar Title"

    def __str__(self):
        return self.titulu_navbar



