using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.Rendering;

public class DayNightManager : MonoBehaviour
{
    private static readonly string BlendProperty = "_Blend";

    [Header("Input")]
    [SerializeField] private Key toggleKey = Key.F;

    [Header("Presets")]
    [SerializeField] private DayNightPreset dayPreset;
    [SerializeField] private DayNightPreset nightPreset;

    [Header("Directional Lights")]
    [SerializeField] private Light dayDirectionalLight;
    [SerializeField] private Light nightDirectionalLight;

    [Header("Skybox Blend")]
    [SerializeField] private Shader blendShader;

    [Header("Transition")]
    [SerializeField, Min(0.01f)]
    private float transitionDuration = 1f;

    [SerializeField]
    private bool startAtNight = false;

    [Header("Environment")]
    [SerializeField] private bool controlAmbient = true;
    [SerializeField] private bool controlFog = true;

    [Header("Point Lights")]
    [SerializeField] private DayNightLightRegistry lightRegistry;
    [SerializeField] private Transform player;
    
    [Header("Window Emission")]
    [SerializeField] private Material windowMaterial;
    [SerializeField] private Color windowEmissionColor = Color.white;

    [SerializeField] private float dayEmissionIntensity = 0f;
    [SerializeField] private float nightEmissionIntensity = 2f;

    [SerializeField] private bool limitByDistance = true;

    [SerializeField, Min(0f)]
    private float activeRadius = 45f;

    [SerializeField, Min(0.01f)]
    private float distanceCheckInterval = 0.2f;

    private Material blendMaterial;
    private Material previousSkybox;

    private float nightAmount;
    private float targetNight;

    private float transitionStart;
    private float transitionTarget;
    private float transitionElapsed;
    private float currentTransitionDuration;

    private float nextDistanceCheck;

    private bool isTransitioning;

    private bool IsNight => targetNight > 0.5f;

    private void Awake()
    {
        previousSkybox = RenderSettings.skybox;
        
        if (blendShader == null)
        {
            Debug.LogError("DayNight: Blend shader missing", this);
            enabled = false;
            return;
        }

        if (dayPreset == null || nightPreset == null)
        {
            Debug.LogError("DayNight: missing preset", this);
            enabled = false;
            return;
        }

        if (dayPreset.skybox == null || nightPreset.skybox == null)
        {
            Debug.LogError("DayNight: missing skybox", this);
            enabled = false;
            return;
        }

        if (dayDirectionalLight == null || nightDirectionalLight == null)
        {
            Debug.LogError("DayNight: Missing directional light", this);
            enabled = false;
            return;
        }

        blendMaterial = new Material(blendShader);
        blendMaterial.name = "Runtime DayNight Skybox";

        ConfigureSkybox();
        ApplySkybox(startAtNight ? 1f : 0f);

        nightAmount = startAtNight ? 1f : 0f;
        targetNight = nightAmount;

        transitionStart = nightAmount;
        transitionTarget = nightAmount;

        ApplyEnvironment(nightAmount);
        ApplyDirectionalLights(nightAmount);
        ApplyWindowEmission(nightAmount);

        RenderSettings.skybox = blendMaterial;

        if (lightRegistry != null)
        {
            lightRegistry.UpdateLights(nightAmount, player, activeRadius, limitByDistance, true);
        }
    }

    private void Update()
    {
        HandleInput();
        UpdateTransition();
        UpdatePointLights();
    }

    private void HandleInput()
    {
        if (Keyboard.current == null)
            return;

        if (Keyboard.current[toggleKey].wasPressedThisFrame)
        {
            SetNight(!IsNight);
        }
    }

    public void SetNight(bool night)
    {
        float newTarget = night ? 1f : 0f;

        if (Mathf.Approximately(targetNight, newTarget))
            return;

        targetNight = newTarget;

        transitionStart = nightAmount;
        transitionTarget = targetNight;

        transitionElapsed = 0f;

        currentTransitionDuration = Mathf.Max(0.01f, transitionDuration) * Mathf.Abs(transitionTarget - transitionStart);

        isTransitioning = true;
    }

    private void UpdateTransition()
    {
        if (!isTransitioning)
            return;

        transitionElapsed += Time.deltaTime;

        float t = Mathf.Clamp01(transitionElapsed / currentTransitionDuration);

        float easedT = Mathf.SmoothStep(0f, 1f, t);

        nightAmount = Mathf.Lerp(transitionStart, transitionTarget, easedT
        );

        ApplyEnvironment(nightAmount);
        ApplyDirectionalLights(nightAmount);
        ApplyWindowEmission(nightAmount);

        if (blendMaterial != null)
        {
            blendMaterial.SetFloat(BlendProperty, nightAmount);
        }

        if (t >= 1f)
        {
            nightAmount = targetNight;
            isTransitioning = false;

            ApplyEnvironment(nightAmount);
            ApplyDirectionalLights(nightAmount);

            if (blendMaterial != null)
                ApplySkybox(nightAmount);

            DynamicGI.UpdateEnvironment();
        }
    }

    private void ApplyEnvironment(float amount)
    {
        if (controlAmbient)
        {
            RenderSettings.ambientMode = AmbientMode.Flat;

            RenderSettings.ambientLight = Color.Lerp(dayPreset.ambientColor, nightPreset.ambientColor, amount);
        }

        if (controlFog)
        {
            RenderSettings.fogColor = Color.Lerp(dayPreset.fogColor, nightPreset.fogColor, amount);
        }
    }

    private void ApplyDirectionalLights(float amount)
    {
        ApplyDirectionalLight(dayDirectionalLight, dayPreset, 1f - amount);

        ApplyDirectionalLight(nightDirectionalLight, nightPreset, amount);
    }

    private void ApplyDirectionalLight(Light targetLight, DayNightPreset preset, float weight)
    {
        if (targetLight == null)
            return;

        float intensity = preset.directionalIntensity * weight;

        targetLight.color = preset.directionalColor;

        targetLight.transform.rotation = Quaternion.Euler(preset.directionalEuler);

        targetLight.intensity = intensity;

        targetLight.enabled = intensity > 0.001f;
    }

    private void ConfigureSkybox()
    {
        CopySkyboxProperties(dayPreset.skybox, "Day");

        CopySkyboxProperties(nightPreset.skybox, "Night");

        blendMaterial.SetFloat("_Blend", 0f);

        blendMaterial.SetFloat("_Rotation", dayPreset.skybox.GetFloat("_Rotation"));
    }
    
    private void ApplySkybox(float amount)
    {
        float dayRotation = dayPreset.skybox.GetFloat("_Rotation");
        float nightRotation = nightPreset.skybox.GetFloat("_Rotation");

        blendMaterial.SetFloat("_Blend", amount);
        blendMaterial.SetFloat("_Rotation", Mathf.LerpAngle(dayRotation, nightRotation, amount));
    }

    private void CopySkyboxProperties(Material source, string prefix)
    {
        string[] faces =
        {
            "Front",
            "Back",
            "Left",
            "Right",
            "Up",
            "Down"
        };

        foreach (string face in faces)
        {
            string sourceTexture = "_" + face + "Tex";
            string targetTexture = "_" + prefix + face + "Tex";

            blendMaterial.SetTexture(targetTexture, source.GetTexture(sourceTexture));

            string sourceHDR = sourceTexture + "_HDR";
            string targetHDR = "_" + prefix + face + "HDR";

            Vector4 hdr = source.HasProperty(sourceHDR) ? source.GetVector(sourceHDR) : new Vector4(1f, 1f, 0f, 0f);

            blendMaterial.SetVector(targetHDR, hdr);
        }

        Color tint = source.HasProperty("_Tint") ? source.GetColor("_Tint") : Color.white;

        float exposure = source.HasProperty("_Exposure") ? source.GetFloat("_Exposure") : 1f;

        string tintProperty = "_" + prefix + "Tint";
        string exposureProperty = "_" + prefix + "Exposure";

        blendMaterial.SetColor(tintProperty, tint);
        blendMaterial.SetFloat(exposureProperty, exposure);
    }

    private void UpdatePointLights()
    {
        if (lightRegistry == null)
            return;

        bool refreshDistance = Time.time >= nextDistanceCheck;

        if (refreshDistance)
        {
            nextDistanceCheck = Time.time + distanceCheckInterval;
        }

        lightRegistry.UpdateLights(nightAmount, player, activeRadius, limitByDistance, refreshDistance);
    }
    
    private void ApplyWindowEmission(float amount)
    {
        if (windowMaterial == null)
            return;

        float intensity = Mathf.Lerp(dayEmissionIntensity, nightEmissionIntensity, amount);

        Color emissionColor = windowEmissionColor * intensity;

        windowMaterial.SetColor("_EmissionColor", emissionColor);
    }

    public void Toggle()
    {
        SetNight(!IsNight);
    }

    public bool IsCurrentlyNight()
    {
        return IsNight;
    }

    public float GetNightAmount()
    {
        return nightAmount;
    }

    private void OnDestroy()
    {
        if (blendMaterial != null)
        {
            if (RenderSettings.skybox == blendMaterial)
                RenderSettings.skybox = previousSkybox;

            Destroy(blendMaterial);
        }
    }
}
