import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The runtime information of the Lambda function
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "success"
        }),
        "headers": {
            "Content-Type": "application/json"
        }
    }
    
    return response


# Example usage (this would normally be handled by AWS Lambda runtime)
if __name__ == "__main__":
    # Simulate a test event
    test_event = {}
    test_context = None
    result = lambda_handler(test_event, test_context)
    print(result)