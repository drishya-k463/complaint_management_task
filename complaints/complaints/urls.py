from django.urls import path
from cms import views
urlpatterns = [
    path('', views.login_view),
    path('index',views.index),
    path('admin_dashboard/', views.admin_dashboard, name='admin_dashboard'),
    path('register_employee/', views.register_employee, name='register_employee'),
    path('register_complaint/', views.register_complaint, name='register_complaint'),
    path('user_dashboard/', views.user_dashboard, name='user_dashboard'),
    path('get_complaints_by_status/<str:status>/', views.get_complaints_by_status, name='get_complaints_by_status'),
    path('submit_reply/', views.submit_reply, name='submit_reply'),
    path('get_assigned_complaints_by_status/', views.get_assigned_complaints_by_status, name='get_assigned_complaints_by_status'),
    # path('get_assigned_complaints_by_status/', views.get_assigned_complaints_by_status, name='get_assigned_complaints_by_status'),
    path('logout/', views.logout_view, name='logout'),
]