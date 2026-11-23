using UnityEngine;
using UnityEngine.InputSystem;

public class CameraToggle : MonoBehaviour
{
    [SerializeField] GameObject[] extraCams;

    int mode;

    void Update()
    {
        if (Keyboard.current == null || !Keyboard.current.cKey.wasPressedThisFrame) return;

        mode = (mode + 1) % (extraCams.Length + 1);
        
        for (int i = 0; i < extraCams.Length; i++)
            extraCams[i].SetActive(mode == i + 1);
    }
}