#include "InputHandler_32c5619e78ef1d9d.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

AInputHandler_32c5619e78ef1d9d::AInputHandler_32c5619e78ef1d9d()
{
	// Enable ticking
	PrimaryActorTick.bCanEverTick = true;

	// Set this player controller to call Tick() every frame
}

void AInputHandler_32c5619e78ef1d9d::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Ensure the input component is an Enhanced Input Component
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Bind actions for movement
		if (MoveForwardAction)
		{
			EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AInputHandler_32c5619e78ef1d9d::MoveForward);
		}

		if (MoveRightAction)
		{
			EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AInputHandler_32c5619e78ef1d9d::MoveRight);
		}

		if (LookUpAction)
		{
			EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AInputHandler_32c5619e78ef1d9d::LookUp);
		}

		if (TurnAction)
		{
			EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AInputHandler_32c5619e78ef1d9d::Turn);
		}

		if (JumpAction)
		{
			EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &AInputHandler_32c5619e78ef1d9d::Jump);
		}

		if (ShootAction)
		{
			EnhancedInputComponent->BindAction(ShootAction, ETriggerEvent::Started, this, &AInputHandler_32c5619e78ef1d9d::Shoot);
		}
	}
	else
	{
		UE_LOG(LogTemp, Error, TEXT("AInputHandler_32c5619e78ef1d9d::SetupInputComponent - Input component is not an Enhanced Input Component!"));
	}
}

void AInputHandler_32c5619e78ef1d9d::BeginPlay()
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

void AInputHandler_32c5619e78ef1d9d::MoveForward(float Value)
{
	// Add movement logic for forward/backward
	if (Value != 0.0f)
	{
		// Example: Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void AInputHandler_32c5619e78ef1d9d::MoveRight(float Value)
{
	// Add movement logic for left/right
	if (Value != 0.0f)
	{
		// Example: Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void AInputHandler_32c5619e78ef1d9d::LookUp(float Value)
{
	// Add look up/down logic
	if (Value != 0.0f)
	{
		// Example: Add pitch input
		AddControllerPitchInput(Value);
	}
}

void AInputHandler_32c5619e78ef1d9d::Turn(float Value)
{
	// Add turn logic
	if (Value != 0.0f)
	{
		// Example: Add yaw input
		AddControllerYawInput(Value);
	}
}

void AInputHandler_32c5619e78ef1d9d::Jump()
{
	// Add jump logic
	// Example: Make the character jump
	ACharacter* Character = Cast<ACharacter>(GetPawn());
	if (Character)
	{
		Character->Jump();
	}
}

void AInputHandler_32c5619e78ef1d9d::Shoot()
{
	// Add shooting logic
	// Example: Fire a weapon or perform an action
	UE_LOG(LogTemp, Warning, TEXT("Player is shooting!"));
}