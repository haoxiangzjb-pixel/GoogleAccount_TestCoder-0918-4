import torch
import torch.nn as nn


class BinaryClassifier(nn.Module):
    """A simple neural network for binary classification."""

    def __init__(self, input_size, hidden_size=64, output_size=1):
        super(BinaryClassifier, self).__init__()
        self.network = nn.Sequential(
            nn.Linear(input_size, hidden_size),
            nn.ReLU(),
            nn.Dropout(0.3),
            nn.Linear(hidden_size, hidden_size // 2),
            nn.ReLU(),
            nn.Dropout(0.3),
            nn.Linear(hidden_size // 2, output_size),
            nn.Sigmoid()
        )

    def forward(self, x):
        return self.network(x)


if __name__ == "__main__":
    # Example usage
    model = BinaryClassifier(input_size=10)
    print(model)

    # Dummy input for testing
    dummy_input = torch.randn(1, 10)
    output = model(dummy_input)
    print(f"Output shape: {output.shape}")
    print(f"Prediction: {output.item():.4f}")
