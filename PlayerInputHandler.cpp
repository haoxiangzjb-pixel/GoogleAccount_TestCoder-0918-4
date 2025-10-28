#include "PlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Enable ticking
	PrimaryActorTick.bCanEverTick = true;

	// Set this player controller to call Tick() every frame
}

void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Ensure the input component is an Enhanced Input Component
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Bind actions for movement
		if (MoveForwardAction)
		{
			EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
		}

		if (MoveRightAction)
		{
			EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
		}

		if (LookUpAction)
		{
			EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
		}

		if (TurnAction)
		{
			EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);
		}

		if (JumpAction)
		{
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler::Jump);
		}

		if (ShootAction)
		{
			EnhancedInputComponent->BindAction(ShootAction, ETriggerEvent::Started, this, &APlayerInputHandler::Shoot);
		}
	}
	else
	{
		UE_LOG(LogTemp, Error, TEXT("APlayerInputHandler::SetupInputComponent - Input component is not an Enhanced Input Component!"));
	}
}

void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the enhanced input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		// Add the input mapping context
		if (InputMappingContext)
		{
			Subsystem->AddMappingContext(InputMappingContext, 0);
		}
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	// Add movement logic for forward/backward
	if (Value != 0.0f)
	{
		// Example: Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	// Add movement logic for left/right
	if (Value != 0.0f)
	{
		// Example: Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler::LookUp(float Value)
{
	// Add look up/down logic
	if (Value != 0.0f)
	{
		// Example: Add pitch input
		AddControllerPitchInput(Value);
	}
}

void APlayerInputHandler::Turn(float Value)
{
	// Add turn logic
	if (Value != 0.0f)
	{
		// Example: Add yaw input
		AddControllerYawInput(Value);
	}
}

void APlayerInputHandler::Jump()
{
	// Add jump logic
	// Example: Make the character jump
	ACharacter* Character = Cast<ACharacter>(GetPawn());
	if (Character)
	{
		Character->Jump();
	}
}

void APlayerInputHandler::Shoot()
{
	// Add shooting logic
	// Example: Fire a weapon or perform an action
	UE_LOG(LogTemp, Warning, TEXT("Player is shooting!"));
}