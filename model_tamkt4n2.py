import torch
import torch.nn as nn


class BinaryClassifier(nn.Module):
    """A simple neural network for binary classification."""

    def __init__(self, input_size: int, hidden_size: int = 64):
        super(BinaryClassifier, self).__init__()
        self.network = nn.Sequential(
            nn.Linear(input_size, hidden_size),
            nn.ReLU(),
            nn.Dropout(0.3),
            nn.Linear(hidden_size, hidden_size // 2),
            nn.ReLU(),
            nn.Dropout(0.3),
            nn.Linear(hidden_size // 2, 1),
            nn.Sigmoid()
        )

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        return self.network(x)


if __name__ == "__main__":
    # Example usage
    model = BinaryClassifier(input_size=10)
    dummy_input = torch.randn(1, 10)
    output = model(dummy_input)
    print(f"Model architecture:\n{model}")
    print(f"Input shape: {dummy_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Prediction: {output.item():.4f}")
