using UnityEngine;

[CreateAssetMenu(
    fileName = "DayNightPreset",
    menuName = "Environment/Day Night Preset"
)]
public class DayNightPreset : ScriptableObject
{
    [Header("Skybox")]
    public Material skybox;

    [Header("Directional Light")]
    public Color directionalColor = Color.white;
    public float directionalIntensity = 1f;

    [Header("Ambient")]
    public Color ambientColor = Color.gray;

    [Header("Fog")]
    public Color fogColor = Color.gray;

    [Header("Light Rotation")]
    public Vector3 directionalEuler = new Vector3(50f, -30f, 0f);
}