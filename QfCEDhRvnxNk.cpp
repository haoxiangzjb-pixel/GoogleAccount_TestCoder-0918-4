#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "GameFramework/Character.h"
#include "GameFramework/Controller.h"
#include "Engine/Engine.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize movement speed
	MovementSpeed = 1000.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Setup input bindings
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement events
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
	PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
	PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Find the owning character and move it forward
		ACharacter* Character = Cast<ACharacter>(GetOwner());
		if (Character != nullptr)
		{
			Character->AddMovementInput(Character->GetActorForwardVector(), Value * MovementSpeed);
		}
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Find the owning character and move it right
		ACharacter* Character = Cast<ACharacter>(GetOwner());
		if (Character != nullptr)
		{
			Character->AddMovementInput(Character->GetActorRightVector(), Value * MovementSpeed);
		}
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up input to the controller
		AController* Controller = GetOwner()->GetController();
		if (Controller != nullptr)
		{
			Controller->AddPitchInput(Value);
		}
	}
}

void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn input to the controller
		AController* Controller = GetOwner()->GetController();
		if (Controller != nullptr)
		{
			Controller->AddYawInput(Value);
		}
	}
}