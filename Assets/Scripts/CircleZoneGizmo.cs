using UnityEngine;
#if UNITY_EDITOR
using UnityEditor;
using UnityEngine.Rendering;
#endif

public class CircleZoneGizmo : MonoBehaviour
{
    public float radius = 26f;
    public Color color = Color.cyan;
    [Range(24, 128)] public int segments = 64;
    public bool followTerrain = true;
    public float heightOffset = 0.3f;
    public string label = "Square";
    public float areaPerPlayer = 4f;
    public bool isLabelActive = true;

#if UNITY_EDITOR
    void OnDrawGizmos()
    {
        Terrain terrain = followTerrain ? Terrain.activeTerrain : null;
        var pts = new Vector3[segments + 1];
        Vector3 c = transform.position;

        for (int i = 0; i <= segments; i++)
        {
            float a = i / (float)segments * Mathf.PI * 2f;
            Vector3 p = c + new Vector3(Mathf.Cos(a), 0f, Mathf.Sin(a)) * radius;
            p.y = (terrain != null ? terrain.SampleHeight(p) + terrain.transform.position.y : c.y) + heightOffset;
            pts[i] = p;
        }

        Handles.zTest = CompareFunction.Always;
        Handles.color = color;
        Handles.DrawAAPolyLine(3f, pts);

        float area = Mathf.PI * radius * radius;
        if (isLabelActive)
        {
            Handles.Label(c + Vector3.up * (heightOffset + 2f), $"{label}  r={radius:0.#} m  ~{area:0} m²  ~{area / areaPerPlayer:0} player");
        }
        Handles.zTest = CompareFunction.LessEqual;
    }
#endif
}