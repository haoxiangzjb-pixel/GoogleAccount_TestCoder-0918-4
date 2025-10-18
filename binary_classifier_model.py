import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Number of neurons in the first hidden layer
            hidden_size2 (int): Number of neurons in the second hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
    def forward(self, x):
        """
        Forward pass of the model.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with logits
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def save_model_to_random_file(model_class, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Creates an instance of the model and saves the model class definition to a randomly named file.
    
    Args:
        model_class: The model class to save
        input_size (int): Number of input features
        hidden_size1 (int): Number of neurons in the first hidden layer
        hidden_size2 (int): Number of neurons in the second hidden layer
        dropout_rate (float): Dropout rate for regularization
    """
    # Create an instance of the model
    model = model_class(input_size, hidden_size1, hidden_size2, dropout_rate)
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Save the model definition to the randomly named file
    import inspect
    with open(random_filename, 'w') as f:
        f.write(inspect.getsource(BinaryClassifier))
        f.write('\n\n# Model instance\n')
        f.write(f'model = BinaryClassifier(input_size={input_size}, hidden_size1={hidden_size1}, hidden_size2={hidden_size2}, dropout_rate={dropout_rate})\n')
    
    print(f"Model saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Example usage
    # Create a model for binary classification with 10 input features
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    # Create a random input tensor to test the model
    test_input = torch.randn(5, input_size)  # 5 samples, input_size features each
    output = model(test_input)
    
    print(f"Input shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
    
    # Save the model to a randomly named file
    random_file = save_model_to_random_file(BinaryClassifier, input_size=10)
    print(f"Model definition saved to: {random_file}")