from django.shortcuts import render, redirect
from django.http import HttpResponse, JsonResponse
from .models import *
from django.core.exceptions import ObjectDoesNotExist
from django.views.decorators.csrf import csrf_exempt

def index(request):
    return render(request, 'index.html')

def login_view(request):
    if request.method == 'POST':
        usn = request.POST['username']
        psn = request.POST['password']

        # Query to check if the user exists in the login_table
        res = login_table.objects.filter(username=usn, password=psn)

        if res.exists():
            logid = res[0].id
            request.session['lid'] = logid

            # Redirect user based on user type
            if res[0].usertype == 'admin':
                return redirect('/admin_dashboard')  # Replace with your actual admin functions URL
            elif res[0].usertype == 'user':
                return redirect('/user_dashboard')  # Replace with your actual user functions URL
            else:
                return HttpResponse("<script>alert('Invalid user'); window.location='/'</script>")
        else:
            return HttpResponse("<script>alert('Check your username and password'); window.location='/'</script>")

    return render(request, 'index.html')  # Return login page if GET request

def admin_dashboard(request):
    # Get the count of each status
    total_count = complaint_table.objects.count()
    pending_count = complaint_table.objects.filter(status='pending').count()
    closed_count = complaint_table.objects.filter(status='closed').count()
    escalated_count = complaint_table.objects.filter(status='escalated').count()
    employees = registration_table.objects.all()
    complaints = complaint_table.objects.all()  # Get all employees (registration_table entries)

    # Pass counts to the template
    context = {

        'total_count' : total_count,
        'pending_count': pending_count,
        'closed_count': closed_count,
        'escalated_count': escalated_count,
        'employees': employees,
        'complaints': complaints
    }

    return render(request, 'admin_dashboard.html', context)

def register_employee(request):
    if request.method == 'POST':
        username = request.POST['email']
        password = request.POST['password']
        fname = request.POST['fname']
        lname = request.POST['lname']
        email = request.POST['email']

        if login_table.objects.filter(username=username).exists():
            return HttpResponse("<script>alert('Email already exists');window.location='/admin_dashboard'</script>")

        login = login_table.objects.create(username=username, password=password, usertype='user')
        registration_table.objects.create(login=login, fname=fname, lname=lname, email=email)

        return HttpResponse("<script>alert('Employee registered successfully');window.location='/admin_dashboard'</script>")

    return redirect('/admin_dashboard')

def register_complaint(request):
    if request.method == 'POST':
        customer_name = request.POST['customer_name']
        complaint_type = request.POST['complaint_type']
        description = request.POST['description']
        assigned_employee_id = request.POST.get('assigned_employee')  # Get employee ID from form

        # Retrieve the assigned employee from registration_table using the ID
        assigned_employee = login_table.objects.get(id=assigned_employee_id, usertype='user') if assigned_employee_id else None

        # Get the logged-in admin's ID to associate the complaint with them
        admin_id = request.session.get('lid')  # Assuming the admin's ID is stored in session
        created_by_admin = login_table.objects.get(id=admin_id)

        # Create the complaint
        complaint_table.objects.create(
            customer_name=customer_name,
            complaint_type=complaint_type,
            description=description,
            status='pending',
            created_by=created_by_admin,  # Link complaint to the admin who created it
            assigned_to=assigned_employee  # Link complaint to the assigned employee
        )

        return HttpResponse("<script>alert('Complaint registered successfully');window.location='/admin_dashboard'</script>")

    return redirect('/admin_dashboard')




def get_complaints_by_status(request, status):
    complaints = complaint_table.objects.filter(status=status)
    complaint_data = []

    for complaint in complaints:
        # Fetch the assigned employee name from registration_table
        if complaint.assigned_to:
            try:
                assigned_employee = registration_table.objects.get(login=complaint.assigned_to)
                assigned_to_name = f"{assigned_employee.fname} {assigned_employee.lname}"
            except ObjectDoesNotExist:
                assigned_to_name = "Assigned employee not found"
        else:
            assigned_to_name = "Not Assigned"

        # Fetch the created_by admin name from registration_table
        try:
            created_by_admin = registration_table.objects.get(login=complaint.created_by)
            created_by_name = f"{created_by_admin.fname} {created_by_admin.lname}"
        except ObjectDoesNotExist:
            created_by_name = "Admin not found"

        complaint_data.append({
            'customer_name': complaint.customer_name,
            'complaint_type': complaint.complaint_type,
            'description': complaint.description,
            'status': complaint.status,
            'assigned_to': assigned_to_name,
            'created_by': created_by_name,
        })

    return JsonResponse(complaint_data, safe=False)


def get_complaints_by_status(request):
    status = request.GET.get('status', '').upper()
    complaints = complaint_table.objects.filter(status=status).select_related('created_by', 'assigned_to')

    data = {
        'complaints': [{
            'customer_name': f"{c.created_by.fname} {c.created_by.lname}",
            'complaint_type': c.complaint_type,
            'description': c.description,
            'created_at': c.created_at.strftime('%Y-%m-%d %H:%M'),
            'assigned_to': f"{c.assigned_to.fname} {c.assigned_to.lname}" if c.assigned_to else 'Not assigned'
        } for c in complaints]
    }
    return JsonResponse(data)

def user_dashboard(request):
    # Get the logged-in user's ID from the session
    user_id = request.session.get('lid')  # Assuming the user's ID is stored in the session

    if not user_id:
        return HttpResponse("Unauthorized access", status=401)

    try:
        # Fetch the logged-in user's login object
        user = login_table.objects.get(id=user_id, usertype='user')

        # Get all complaints assigned to the logged-in user
        assigned_complaints = complaint_table.objects.filter(assigned_to=user)

        # Get the counts of complaints by status
        pending_count = assigned_complaints.filter(status='pending').count()
        closed_count = assigned_complaints.filter(status='closed').count()
        escalated_count = assigned_complaints.filter(status='escalated').count()

        # Prepare the context to pass to the template
        context = {
            'pending_count': pending_count,
            'closed_count': closed_count,
            'escalated_count': escalated_count,
            'assigned_complaints': assigned_complaints

        }

        return render(request, 'emp.html', context)

    except login_table.DoesNotExist:
        return HttpResponse("User not found", status=404)


@csrf_exempt
def submit_reply(request):
    if request.method == 'POST':
        complaint_id = request.POST.get('complaint_id')
        reply_text = request.POST.get('reply')
        action = request.POST.get('action')  # "close" or "escalate"

        if not complaint_id:
            return HttpResponse("<script>alert('Invalid complaint ID');window.location='/user_dashboard'</script>")

        try:
            complaint = complaint_table.objects.get(id=complaint_id)
            complaint.reply = reply_text

            if action == 'close':
                complaint.status = 'closed'
                complaint.save()
                return HttpResponse("<script>alert('Reply submitted and complaint marked as closed');window.location='/user_dashboard'</script>")

            elif action == 'escalate':
                complaint.status = 'escalated'
                complaint.save()
                return HttpResponse("<script>alert('Reply submitted and complaint escalated successfully');window.location='/user_dashboard'</script>")

            else:
                return HttpResponse("<script>alert('Invalid action');window.location='/user_dashboard'</script>")

        except complaint_table.DoesNotExist:
            return HttpResponse("<script>alert('Complaint not found');window.location='/user_dashboard'</script>")

    return redirect('/user_dashboard')

def get_assigned_complaints_by_status(request):
    status = request.GET.get('status', '').lower()
    login_id = request.session.get('lid')
    employee = login_table.objects.get(id=login_id, usertype='employee')

    complaints = complaint_table.objects.filter(assigned_to=employee, status=status)

    data = {
        'complaints': [{
            'customer_name': c.customer_name,
            'complaint_type': c.complaint_type,
            'description': c.description,
            'created_at': c.created_at.strftime('%Y-%m-%d %H:%M'),
            'status': c.status.title()
        } for c in complaints]
    }
    return JsonResponse(data)



# def get_assigned_complaints_by_status(request):
#     # Get the status from the query parameters
#     status = request.GET.get('status', 'pending')

#     # Filter complaints based on the status
#     complaints = complaint_table.objects.filter(status=status)

#     # Prepare the response data
#     complaint_data = []
#     for complaint in complaints:
#         complaint_data.append({
#             'complaint_type': complaint.complaint_type,
#             'status': complaint.status,
#             'customer_name': complaint.customer_name,
#             'description': complaint.description,
#             'created_at': complaint.created_at.strftime('%Y-%m-%d %H:%M:%S'),
#         })

#     return JsonResponse({'complaints': complaint_data})

def get_assigned_complaints_by_status(request):
    status = request.GET.get('status', '').lower()

    if status == 'total':
        complaints = complaint_table.objects.all()
    else:
        complaints = complaint_table.objects.filter(status=status)

    # Prepare the response data
    complaint_data = []
    for complaint in complaints:
        complaint_data.append({
            'complaint_type': complaint.complaint_type,
            'status': complaint.status,
            'customer_name': complaint.customer_name,
            'description': complaint.description,
            'created_at': complaint.created_at.strftime('%Y-%m-%d %H:%M:%S'),
        })

    return JsonResponse({'complaints': complaint_data})


def logout_view(request):
    request.session.flush()
    return redirect('/')
