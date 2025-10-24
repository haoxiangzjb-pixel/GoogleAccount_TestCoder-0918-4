import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function
    context (object): The context object passed to the Lambda function
    
    Returns:
    dict: A response object with a success message
    """
    # Create the response body
    response_body = {
        "message": "Success! The Lambda function executed successfully.",
        "status": "200"
    }
    
    # Return the response in the required format for API Gateway
    return {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json',
        },
        'body': json.dumps(response_body)
    }


# Example test event (for local testing)
if __name__ == "__main__":
    # Simulate a test event
    test_event = {}
    test_context = type('Context', (), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))