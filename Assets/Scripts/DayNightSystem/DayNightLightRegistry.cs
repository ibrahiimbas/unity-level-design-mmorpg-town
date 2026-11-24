using System.Collections.Generic;
using UnityEngine;

[DefaultExecutionOrder(-100)]
public class DayNightLightRegistry : MonoBehaviour
{
    public static DayNightLightRegistry Instance { get; private set; }

    private readonly List<DayNightLight> registeredLights = new();

    private void Awake()
    {
        if (Instance != null && Instance != this)
        {
            Destroy(gameObject);
            return;
        }

        Instance = this;
    }

    public void Register(DayNightLight light)
    {
        if (light == null)
            return;

        if (!registeredLights.Contains(light))
            registeredLights.Add(light);
    }

    public void Unregister(DayNightLight light)
    {
        registeredLights.Remove(light);
    }

    public void UpdateLights(float nightAmount, Transform player, float activeRadius, bool limitByDistance, bool refreshDistance)
    {
        for (int i = registeredLights.Count - 1; i >= 0; i--)
        {
            DayNightLight light = registeredLights[i];

            if (light == null)
            {
                registeredLights.RemoveAt(i);
                continue;
            }

            light.ApplyNightAmount(nightAmount, player, activeRadius, limitByDistance, refreshDistance);
        }
    }

    public void RefreshAllLights()
    {
        foreach (DayNightLight light in registeredLights)
        {
            if (light != null)
                light.RefreshLights();
        }
    }

    private void OnDestroy()
    {
        if (Instance == this)
            Instance = null;
    }
}