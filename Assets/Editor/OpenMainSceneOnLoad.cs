using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

[InitializeOnLoad]
public static class OpenMainSceneOnLoad
{
    const string ScenePath = "Assets/Scenes/Thornwatch.unity";
    static readonly string SessionKey = "Thornwatch_MainSceneOpened_" + Application.dataPath.GetHashCode();

    static OpenMainSceneOnLoad()
    {
        if (SessionState.GetBool(SessionKey, false)) return;
        EditorApplication.update += WaitAndOpen;
    }

    static void WaitAndOpen()
    {
        if (EditorApplication.isCompiling || EditorApplication.isUpdating) return;

        EditorApplication.update -= WaitAndOpen;

        if (EditorApplication.isPlayingOrWillChangePlaymode) return;

        var active = EditorSceneManager.GetActiveScene();
        if (!string.IsNullOrEmpty(active.path) || active.isDirty) return;

        if (AssetDatabase.LoadAssetAtPath<SceneAsset>(ScenePath) == null)
        {
            Debug.LogWarning($"OpenMainSceneOnLoad: scene is missing: {ScenePath}");
            return;
        }

        EditorSceneManager.OpenScene(ScenePath, OpenSceneMode.Single);
        SessionState.SetBool(SessionKey, true);
    }
}