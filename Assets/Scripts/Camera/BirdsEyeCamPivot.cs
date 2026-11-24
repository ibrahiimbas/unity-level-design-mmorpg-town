using UnityEngine;
using UnityEngine.InputSystem;

public class BirdsEyeCamPivot : MonoBehaviour
{
    [SerializeField] Transform player;
    [SerializeField] float startDirection = 270f;
    [SerializeField] float rotateSpeed = 70f;
    [SerializeField] float smoothTime = 0.35f;

    float targetDirection, yaw, yawVel;

    void Start()
    {
        targetDirection = yaw = startDirection;
    }

    void LateUpdate()
    {
        transform.position = player.position;

        var kb = Keyboard.current;
        if (kb != null)
        {
            if (kb.qKey.isPressed) targetDirection -= rotateSpeed * Time.deltaTime;
            if (kb.eKey.isPressed) targetDirection += rotateSpeed * Time.deltaTime;
            if (kb.rKey.wasPressedThisFrame) targetDirection = startDirection;
        }

        yaw = Mathf.SmoothDampAngle(yaw, targetDirection, ref yawVel, smoothTime);
        transform.rotation = Quaternion.Euler(0f, yaw, 0f);
    }
}