import torch
import torch.nn as nn


class BinaryClassifier(nn.Module):
    """A simple neural network for binary classification."""

    def __init__(self, input_size, hidden_size=64, num_layers=2):
        super(BinaryClassifier, self).__init__()
        
        layers = []
        # Input layer
        layers.append(nn.Linear(input_size, hidden_size))
        layers.append(nn.ReLU())
        
        # Hidden layers
        for _ in range(num_layers - 1):
            layers.append(nn.Linear(hidden_size, hidden_size))
            layers.append(nn.ReLU())
        
        # Output layer (single neuron for binary classification)
        layers.append(nn.Linear(hidden_size, 1))
        layers.append(nn.Sigmoid())
        
        self.network = nn.Sequential(*layers)

    def forward(self, x):
        return self.network(x)


if __name__ == "__main__":
    # Example usage
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    # Create dummy input
    dummy_input = torch.randn(4, input_size)  # batch of 4 samples
    
    # Forward pass
    output = model(dummy_input)
    print(f"Input shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Predictions: {output}")
