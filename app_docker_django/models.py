from django.db import models
from django.contrib.auth.models import AbstractUser

# Create your models here.

class User(AbstractUser):
    ...

class Person(models.Model):
    name = models.CharField(max_length=255)
    age = models.PositiveIntegerField()
    profession = models.CharField(max_length=255)
    email= models.CharField(max_length=255,null=True,blank=True)