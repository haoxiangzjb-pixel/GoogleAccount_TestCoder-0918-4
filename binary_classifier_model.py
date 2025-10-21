import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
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
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_model(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Factory function to create a binary classifier model.
    
    Args:
        input_size (int): Size of the input features
        hidden_size1 (int): Size of the first hidden layer (default: 64)
        hidden_size2 (int): Size of the second hidden layer (default: 32)
        dropout_rate (float): Dropout rate for regularization (default: 0.2)
    
    Returns:
        BinaryClassifier: The created model
    """
    model = BinaryClassifier(
        input_size=input_size,
        hidden_size1=hidden_size1,
        hidden_size2=hidden_size2,
        dropout_rate=dropout_rate
    )
    return model

# Example usage
if __name__ == "__main__":
    # Create a model for binary classification with 10 input features
    input_size = 10
    model = create_model(input_size)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Test with a random input tensor
    test_input = torch.randn(5, input_size)  # 5 samples, 10 features each
    output = model(test_input)
    print(f"\nInput shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probabilities): {output.flatten()}")
    
    # Example of how to save the model
    model_save_path = f"binary_classifier_{random.choice(string.ascii_lowercase)}{random.randint(100, 999)}.pth"
    torch.save(model.state_dict(), model_save_path)
    print(f"\nModel saved to: {model_save_path}")