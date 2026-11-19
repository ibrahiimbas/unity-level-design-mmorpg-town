using UnityEngine;
using UnityEditor;
using UnityEngine.Rendering;

public class TownBoundsGizmo : MonoBehaviour
{
    public Vector2 size = new(200, 200);
#if UNITY_EDITOR
    void OnDrawGizmos()
    {
        Handles.zTest = CompareFunction.Always;
        Handles.color = Color.yellow;
        var p = transform.position;
        var h = new Vector3(size.x, 0, size.y) * 0.5f;
        Handles.DrawPolyLine(p + new Vector3(-h.x, 0, -h.z), p + new Vector3(-h.x, 0, h.z), p + new Vector3(h.x, 0, h.z), p + new Vector3(h.x, 0, -h.z), p + new Vector3(-h.x, 0, -h.z));
        Handles.zTest = CompareFunction.LessEqual;
    }
#endif
}