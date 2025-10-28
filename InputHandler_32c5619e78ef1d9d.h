#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "InputHandler_32c5619e78ef1d9d.generated.h"

/**
 * AInputHandler_32c5619e78ef1d9d - Handles player input for Unreal Engine games
 */
UCLASS()
class AInputHandler_32c5619e78ef1d9d : public APlayerController
{
	GENERATED_BODY()

public:
	AInputHandler_32c5619e78ef1d9d();

protected:
	virtual void SetupInputComponent() override;
	virtual void BeginPlay() override;

private:
	// Input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);
	void Jump();
	void Shoot();

	// Input mapping context
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputMappingContext* InputMappingContext;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputAction* MoveForwardAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputAction* MoveRightAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputAction* LookUpAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputAction* TurnAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputAction* JumpAction;

	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	class UInputAction* ShootAction;
};