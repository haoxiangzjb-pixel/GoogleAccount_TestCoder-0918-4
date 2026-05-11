using UnityEngine;

/// <summary>
/// Moves the GameObject forward along its local Z-axis.
/// Attach this script to any GameObject in your Unity scene.
/// </summary>
public class MoveForward : MonoBehaviour
{
    [Tooltip("Speed at which the object moves forward (units per second).")]
    public float speed = 5.0f;

    void Update()
    {
        // Move the object forward relative to its own orientation
        // Time.deltaTime ensures smooth movement regardless of frame rate
        transform.Translate(Vector3.forward * speed * Time.deltaTime);
    }
}
