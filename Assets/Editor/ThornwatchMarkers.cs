using UnityEditor;
using UnityEngine;

public static class ThornwatchMarkers
{
    static readonly (string name, float x, float z)[] Items =
    {
        ("MK_CentralSquare",     0,    0),
        ("MK_Landmark_Monument", 0,    0),
        ("MK_Teleport",        -62,    2),
        ("MK_NPC_Weaponsmith", -25,   25),
        ("MK_NPC_Armorer",      25,   25),
        ("MK_NPC_Storage",    -27,  -25),
        ("MK_NPC_Alchemist",  -52,  -38),
        ("MK_NPC_Blacksmith",  31,  -52),
        ("MK_NPC_QuestGiver",   0,   51),
        ("MK_Inn",              0,  -37),
        ("MK_Exit_West",      -99,    2),
        ("MK_Exit_East",      100,    8),
        ("MK_River",            39,  -20),
        ("MK_Bridge_Main",      72,   10),
        ("MK_Bridge_Small",     11,  -57),
        ("MK_Alley_Courtyard", -48,   71),
        ("MK_Alley_Viewpoint", -17,  -86),
    };

    [MenuItem("Thornwatch/Create Markers")]
    static void Create()
    {
        Terrain t = Terrain.activeTerrain;
        GameObject root = GameObject.Find("Markers");
        if (root == null) 
            root = new GameObject("Markers");

        foreach (var (name, x, z) in Items)
        {
            if (GameObject.Find(name) != null)
                continue;
            
            float rotatedX = -z;
            float rotatedZ = x;

            float y = t != null ? t.SampleHeight(new Vector3(rotatedX, 0f, rotatedZ)) + t.transform.position.y : 0f;

            var go = new GameObject(name);
            go.transform.SetParent(root.transform);
            go.transform.position = new Vector3(rotatedX, y, rotatedZ);
            
            go.transform.rotation = Quaternion.Euler(0f, -90f, 0f);

            Texture2D icon = EditorGUIUtility.IconContent("sv_label_4").image as Texture2D;
            if (icon != null) EditorGUIUtility.SetIconForObject(go, icon);

            Undo.RegisterCreatedObjectUndo(go, "Create marker");
        }
    }
}