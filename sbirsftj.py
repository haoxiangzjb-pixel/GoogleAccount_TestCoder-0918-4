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
        
        self.network = nn.Sequential(*layers)

    def forward(self, x):
        return torch.sigmoid(self.network(x))


if __name__ == "__main__":
    # Example usage
    model = BinaryClassifier(input_size=10, hidden_size=32, num_layers=2)
    
    # Create a dummy input batch
    dummy_input = torch.randn(4, 10)  # batch_size=4, input_size=10
    output = model(dummy_input)
    
    print(f"Input shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output probabilities: {output.squeeze()}")
