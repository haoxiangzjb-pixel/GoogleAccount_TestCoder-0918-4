import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object containing information about the triggering event
    context (object): The context object containing runtime information
    
    Returns:
    dict: A dictionary containing the HTTP response
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "success"
        })
    }
    
    return response


# Example invocation for testing purposes
if __name__ == "__main__":
    # Simulate an event and context
    test_event = {}
    test_context = type('Context', (), {
        'function_name': 'test_function',
        'memory_limit_in_mb': 128,
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))