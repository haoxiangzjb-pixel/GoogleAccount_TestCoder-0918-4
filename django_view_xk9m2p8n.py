from django.shortcuts import render

def my_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'message': 'Hello, this is a dynamically created view!',
    }
    return render(request, 'my_template.html', context)