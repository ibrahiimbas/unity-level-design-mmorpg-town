using System.Collections.Generic;
using UnityEngine;

public class DayNightLight : MonoBehaviour
{
    private class LightData
    {
        public Light light;
        public float baseIntensity;
        public bool inRange = true;
    }

    [Header("Light Settings")]
    [SerializeField] private bool collectChildLights = true;

    [SerializeField] private Light[] assignedLights;

    private readonly List<LightData> lights = new();

    private void Awake()
    {
        CollectLights();
    }

    private void OnEnable()
    {
        if (DayNightLightRegistry.Instance != null)
            DayNightLightRegistry.Instance.Register(this);
    }

    private void OnDisable()
    {
        if (DayNightLightRegistry.Instance != null)
            DayNightLightRegistry.Instance.Unregister(this);
    }

    private void CollectLights()
    {
        lights.Clear();

        Light[] foundLights;

        if (assignedLights != null && assignedLights.Length > 0)
        {
            foundLights = assignedLights;
        }
        else if (collectChildLights)
        {
            foundLights = GetComponentsInChildren<Light>(true);
        }
        else
        {
            foundLights = GetComponents<Light>();
        }

        foreach (Light lightSource in foundLights)
        {
            if (lightSource == null)
                continue;

            lights.Add(new LightData
            {
                light = lightSource,
                baseIntensity = lightSource.intensity,
                inRange = true
            });

            lightSource.enabled = false;
        }
    }

    public void ApplyNightAmount(float nightAmount, Transform player, float activeRadius, bool limitByDistance, bool refreshDistance)
    {
        float radiusSqr = activeRadius * activeRadius;

        foreach (LightData data in lights)
        {
            if (data.light == null)
                continue;

            if (refreshDistance)
            {
                data.inRange = !limitByDistance || player == null || (data.light.transform.position - player.position).sqrMagnitude <= radiusSqr;
            }

            float intensity = data.baseIntensity * nightAmount;

            data.light.intensity = intensity;

            bool shouldBeEnabled = nightAmount > 0.001f && data.inRange;

            data.light.enabled = shouldBeEnabled;
        }
    }

    public void RefreshLights()
    {
        CollectLights();
    }
}
