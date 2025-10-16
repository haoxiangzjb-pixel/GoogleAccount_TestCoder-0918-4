#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class APlayerInputHandler : public ACharacter
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);
	void JumpPressed();
	void JumpReleased();

	// Input mapping functions
	void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

private:
	// Components
	class USpringArmComponent* SpringArmComp;
	class UCameraComponent* CameraComp;

	// Variables to store input values
	float MoveForwardValue;
	float MoveRightValue;

	// Jump variable
	bool bPressedJump;
};