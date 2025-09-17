from django.db import models

# Login Table for both Admin and Employee
class login_table(models.Model):
    username = models.CharField(max_length=100, unique=True)
    password = models.CharField(max_length=30)
    usertype = models.CharField(max_length=50)  # 'admin' or 'employee'

    def __str__(self):
        return f"{self.username} ({self.usertype})"
    
class hey(models.Model):
    namee = models.CharField(max_length=100, unique=True)

class registration_table(models.Model):
    login = models.OneToOneField(
        login_table,
        on_delete=models.CASCADE,
        limit_choices_to={'usertype': 'employee'}
    )
    fname = models.CharField(max_length=100, null=True)
    lname = models.CharField(max_length=100, null=True)
    email = models.EmailField(max_length=100, unique=True, null=True)

    def __str__(self):
        return f"{self.fname} {self.lname}"


class complaint_table(models.Model):
    STATUS_CHOICES = (
        
        ('pending', 'Pending'),
        ('closed', 'Closed'),
        ('escalated', 'Escalated'),
    )

    customer_name = models.CharField(max_length=100)
    complaint_type = models.CharField(max_length=100)
    description = models.TextField()
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default='pending')
    created_at = models.DateTimeField(auto_now_add=True)

    created_by = models.ForeignKey(
        login_table,
        on_delete=models.CASCADE,
        related_name='complaints_created',
        limit_choices_to={'usertype': 'admin'}
    )

    assigned_to = models.ForeignKey(
        login_table,
        null=True,
        blank=True,
        on_delete=models.SET_NULL,
        related_name='complaints_assigned',
        limit_choices_to={'usertype': 'employee'}
    )

    reply = models.TextField(null=True, blank=True)  # NEW FIELD
    replied_at = models.DateTimeField(null=True, blank=True)  # NEW FIELD

    def __str__(self):
        return f"{self.customer_name} - {self.complaint_type} ({self.status})"
    