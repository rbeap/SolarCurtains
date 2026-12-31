using System;
using System.Collections.Generic;
using UnityEngine;

namespace RVA
{
    static class AuroraShape
    {
        struct Shape { public float equator, pole, until; }

        static readonly Dictionary<string, Shape> known = new Dictionary<string, Shape>();
        static readonly int FlatId = Shader.PropertyToID("_Oblateness"), AxisId = Shader.PropertyToID("_FlatAxis"), SqueezeId = Shader.PropertyToID("_FlatSqueeze");

        static Shape Of(CelestialBody body)
        {
            if (known.TryGetValue(body.bodyName, out Shape s) && Time.unscaledTime < s.until) return s;
            s = new Shape { equator = 1f, pole = 1f, until = Time.unscaledTime + 5f };
            try
            {
                Renderer r = body.scaledBody != null ? body.scaledBody.GetComponent<Renderer>() : null;
                float flat = 0f;
                if (r != null) foreach (Material m in r.sharedMaterials) if (m != null && m.HasProperty(FlatId)) flat = Mathf.Max(flat, m.GetFloat(FlatId));
                if (flat > 0f && flat < 0.5f) s.equator = 1f / (1f - flat);
                else if (!body.hasSolidSurface && Heights(body, out double low, out double high))
                {
                    s.equator = (float)(1.0 + high / body.Radius);
                    s.pole    = (float)(1.0 + low / body.Radius);
                }
            }
            catch (Exception e) { Debug.LogWarning("[SolarCurtains] shape of " + body.bodyName + ": " + e.Message); }
            if (!known.TryGetValue(body.bodyName, out Shape was) || was.equator != s.equator)
                Debug.Log($"[SolarCurtains] {body.bodyName}: equator {s.equator:F4}, pole {s.pole:F4} of its radius");
            known[body.bodyName] = s;
            return s;
        }

        static bool Heights(CelestialBody body, out double low, out double high)
        {
            low = high = 0;
            foreach (ConfigNode root in GameDatabase.Instance.GetConfigNodes("ParallaxTerrain"))
                foreach (ConfigNode n in root.GetNodes("Body"))
                {
                    if (n.GetValue("name") != body.bodyName) continue;
                    ConfigNode p = n.GetNode("ParallaxScaledProperties");
                    if (p != null && p.TryGetValue("minTerrainAltitude", ref low) && p.TryGetValue("maxTerrainAltitude", ref high)
                        && low >= 0 && high > low && high < 0.15 * body.Radius) return true;
                }
            return false;
        }

        public static bool IsFlat(CelestialBody body) => body != null && Of(body).equator > 1.001f;

        public static void Apply(Material material, CelestialBody body, Vector3 axis)
        {
            Shape s = body != null ? Of(body) : new Shape { equator = 1f, pole = 1f };
            axis = axis.normalized;
            material.SetVector(AxisId, new Vector4(axis.x, axis.y, axis.z, 0f));
            material.SetVector(SqueezeId, new Vector4(1f / s.equator - 1f, 1f / s.pole - 1f, 0f, 0f));
        }
    }
}
