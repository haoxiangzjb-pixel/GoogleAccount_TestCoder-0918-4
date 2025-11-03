from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template.
    """
    # Sample context data to pass to the template
    context = {
        'title': 'My Django Page',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)


# Alternative view with a simple template
def simple_view(request):
    """
    A simple Django view that renders a basic template.
    """
    context = {
        'page_title': 'Welcome',
        'content': 'This is a simple Django view rendering a template.'
    }
    
    return render(request, 'simple_template.html', context)