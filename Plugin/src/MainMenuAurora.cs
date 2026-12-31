// Part of Solar Curtains, based on Realistic Volumetric Aurorae by HereComesTheBoom.
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
using System.Collections;
using UnityEngine;

namespace RVA
{
    [KSPAddon(KSPAddon.Startup.MainMenu, false)]
    public class MainMenuAurora : MonoBehaviour
    {
        const float DaylightFade = 0.6f;

        GameObject     go;
        Transform      model;
        Material       material;
        AuroraRenderer view;
        Light          sun;
        readonly Vector4[] sunDirs = new Vector4[AuroraStarLighting.MaxStars];

        IEnumerator Start()
        {
            while (!RVABootstrap.ShaderLoaded) yield return null;
            var wait = new WaitForSeconds(0.5f);
            while (true)
            {
                if (model == null || !model.gameObject.activeInHierarchy)
                {
                    Clear();
                    if (AuroraConfigs.Global.mainMenu) TryBuild();
                }
                yield return wait;
            }
        }

        void TryBuild()
        {
            if (FlightGlobals.fetch == null || FlightGlobals.Bodies == null) return;
            foreach (var t in FindObjectsOfType<Transform>())
            {
                if (t.parent == null || !t.parent.name.Contains("Scene") || t.GetComponent<MeshRenderer>() == null) continue;
                string found = t.name.Replace("(Clone)", "");
                CelestialBody body = FlightGlobals.Bodies.Find(b => b != null && (b.name == found || b.bodyName == found));
                if (body == null || body.scaledBody == null) continue;
                if (!AuroraConfigs.Has(body.bodyName) || !AuroraStyleSelector.IsEnabled(body.bodyName)) continue;
                Camera cam = CameraFor(t.gameObject.layer);
                if (cam == null) continue;
                Build(t, body, cam);
                return;
            }
        }

        static Camera CameraFor(int layer)
        {
            Camera best = null;
            foreach (var c in Camera.allCameras)
            {
                if (c == null || !c.isActiveAndEnabled || (c.cullingMask & (1 << layer)) == 0 || c.targetTexture != null) continue;
                if (c == Camera.main) return c;
                if (best == null || c.farClipPlane > best.farClipPlane) best = c;
            }
            return best;
        }

        void Build(Transform planet, CelestialBody body, Camera cam)
        {
            var s = AuroraConfigs.Get(body.bodyName);
            float scaledSize = body.scaledBody.transform.lossyScale.x;
            if (scaledSize <= 0f) return;
            float r = (float)(body.Radius / ScaledSpace.ScaleFactor) * planet.lossyScale.x / scaledSize;
            if (r <= 0f || float.IsNaN(r) || float.IsInfinity(r)) return;

            model = planet;
            go = new GameObject("SolarCurtains menu aurora");
            go.transform.SetParent(planet, false);

            material = new Material(RVABootstrap.AuroraShader);
            material.SetFloat("_SphereRadius", r);
            material.SetFloat("_AltBase",      r * s.altBaseFraction);
            material.SetFloat("_AltTop",       r * (s.altBaseFraction + s.altTopFraction));
            material.SetFloat("_Activity",     s.baseActivity);
            material.SetFloat("_AnimSpeed",    s.baseAnimSpeed);
            material.SetFloat("_AnimTime",     0f);
            RVAFlightSetup.PushMaterial(s, material, r, (float)(r / body.Radius), body.bodyName);
            material.SetFloat("_DaylightFade", Mathf.Min(s.daylightFade, DaylightFade));

            var meander = go.AddComponent<AuroraMeanderTexture>();
            meander.auroraMaterial = material;
            meander.resolution     = Mathf.Clamp(s.meanderResolution, 32, 1024);
            meander.threaded       = s.meanderThreaded;

            var storm = go.AddComponent<AuroraStormScheduler>();
            storm.auroraMaterial = material;
            storm.worldScale     = r / 10f;
            storm.Seed(body.bodyName.GetHashCode() ^ 7919);
            RVAFlightSetup.ConfigureStorm(storm, s);

            cam.forceIntoRenderTexture = true;
            view = go.AddComponent<AuroraRenderer>();
            view.auroraMaterial      = material;
            view.modelName           = body.bodyName;
            view.axisTransform       = planet;
            view.blitShader          = RVABootstrap.BlitShader;
            view.cameraName          = cam.name;
            view.cloudOcclusion      = false;
            view.sceneDepthOcclusion = true;
            view.edgeAware           = false;
            view.exposure            = s.exposure;
            view.flipY               = s.flipY;
            view.compositeEvent      = s.mapCompositeEvent;
            view.smoothing           = Mathf.Clamp01(s.upsampleSmoothing);
            view.renderScale         = Mathf.Clamp(Mathf.Max(s.renderScale, 0.5f), 0.1f, 1f);
            RVAFlightSetup.PushRendererPerf(view, s);
            view.renderingEnabled    = true;
            Debug.Log($"[SolarCurtains] main menu: aurora on {body.bodyName}, radius {r:F1}, camera '{cam.name}'");
        }

        void LateUpdate()
        {
            if (material == null) return;
            if (sun == null || !sun.isActiveAndEnabled)
            {
                sun = null;
                foreach (var l in FindObjectsOfType<Light>())
                    if (l.type == LightType.Directional && l.isActiveAndEnabled && (model == null || (l.cullingMask & (1 << model.gameObject.layer)) != 0)
                        && (sun == null || l.intensity > sun.intensity)) sun = l;
            }
            if (sun != null)
            {
                Vector3 to = -sun.transform.forward;
                if (view != null) view.modelSun = to;
                sunDirs[0] = new Vector4(to.x, to.y, to.z, 1f);
            }
            material.SetVectorArray("_SunDirs", sunDirs);
            material.SetFloat("_SunCount", sun != null ? 1f : 0f);
        }

        void Clear()
        {
            if (view != null) view.renderingEnabled = false;
            if (go != null) Destroy(go);
            if (material != null) Destroy(material);
            go = null; view = null; material = null; model = null;
        }

        void OnDestroy() { Clear(); }
    }
}
