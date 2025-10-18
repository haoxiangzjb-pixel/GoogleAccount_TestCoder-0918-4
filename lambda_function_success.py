def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object containing information about the request
        context: The context object containing runtime information
        
    Returns:
        dict: A response object with a success message
    """
    # Create the response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        }
    }
    
    return response

# Example usage when running locally (not in AWS Lambda)
if __name__ == "__main__":
    # Simulate a basic event and context
    test_event = {}
    test_context = type('obj', (object,), {'function_name': 'test'})()
    
    result = lambda_handler(test_event, test_context)
    print(result)