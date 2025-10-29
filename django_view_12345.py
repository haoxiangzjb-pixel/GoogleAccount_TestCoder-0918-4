from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Django Page',
        'message': 'Welcome to my Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'my_template.html', context)


# Alternative view with a different template
def another_view(request):
    """
    Another example of a Django view rendering a template
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is content for another page'
    }
    
    return render(request, 'another_template.html', context)