from django.shortcuts import render
from django.http import HttpResponse


def home_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Home Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'home.html', context)


def about_view(request):
    """
    Another Django view that renders a template.
    """
    context = {
        'title': 'About Us',
        'content': 'This is the about page of our application.'
    }
    return render(request, 'about.html', context)


def contact_view(request):
    """
    A third Django view that renders a template.
    """
    if request.method == 'POST':
        # Process form data here
        context = {
            'title': 'Contact Us - Success',
            'message': 'Thank you for your message!'
        }
    else:
        context = {
            'title': 'Contact Us',
            'form_data': {}
        }
    
    return render(request, 'contact.html', context)