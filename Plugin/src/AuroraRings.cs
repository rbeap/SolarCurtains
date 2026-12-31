// Part of Solar Curtains, based on Realistic Volumetric Aurorae by HereComesTheBoom.
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace RVA
{
    public class AuroraRings
    {
        const string ScaledCameraName = "Camera ScaledSpace";
        const int    MaskPass = 4;

        static readonly int PlaneId = Shader.PropertyToID("_RingPlane"), CamId = Shader.PropertyToID("_RingCam"), FillId = Shader.PropertyToID("_RingFill");

        readonly List<MeshRenderer> rings = new List<MeshRenderer>();
        List<MeshRenderer> bodies;
        Transform     root;
        float         nextLook;
        RenderTexture black, white;
        CommandBuffer cbScaled;
        Camera        scaledCam;
        int           drawnFrame = -1;

        public void Look(Transform planet)
        {
            if (planet != root) { root = planet; rings.Clear(); nextLook = 0f; }
            if (Time.unscaledTime < nextLook) return;
            nextLook = Time.unscaledTime + 3f;
            rings.Clear();
            if (root == null) return;
            foreach (var r in root.GetComponentsInChildren<MeshRenderer>(true))
                if (r.transform != root && IsRing(r)) rings.Add(r);
        }

        static bool IsRing(MeshRenderer r)
        {
            if (r.GetComponent("Ring") != null || r.name.Contains("Ring")) return true;
            Material m = r.sharedMaterial;
            return m != null && m.shader != null && m.shader.name.Contains("Ring");
        }

        static bool Shown(MeshRenderer r) => r != null && r.enabled && r.gameObject.activeInHierarchy && r.sharedMaterial != null;

        static MeshRenderer First(List<MeshRenderer> of)
        {
            if (of != null) foreach (var r in of) if (Shown(r)) return r;
            return null;
        }

        public bool Prepare(CommandBuffer cb, Camera cam, Vector3 centre, Material material, Mesh sphere, List<MeshRenderer> inFront, bool drawnOver)
        {
            bodies = inFront;
            MeshRenderer ring = First(rings), body = First(bodies);
            if (ring == null && body == null) { Detach(); return false; }
            if ((cam.cullingMask & (1 << (ring != null ? ring : body).gameObject.layer)) != 0)
            {
                Detach();
                if (drawnOver) ring = null;
                if (ring == null && body == null || !Buffers(cam)) return false;
                Record(cb, cam, centre, material, sphere, ring);
                return true;
            }
            if (scaledCam == null)
            {
                Detach();
                foreach (var c in Camera.allCameras) if (c != null && c.name == ScaledCameraName) { scaledCam = c; break; }
                if (scaledCam == null) return false;
            }
            if (cbScaled == null)
            {
                cbScaled = new CommandBuffer { name = "RVA rings (scaled)" };
                scaledCam.AddCommandBuffer(CameraEvent.AfterForwardAlpha, cbScaled);
            }
            return drawnFrame == Time.frameCount;
        }

        public void OnOtherCamera(Camera cam, Material material, Mesh sphere, bool wanted)
        {
            if (cbScaled == null || cam != scaledCam) return;
            cbScaled.Clear();
            if (!wanted || root == null || material == null) return;
            MeshRenderer ring = First(rings);
            if (ring == null && First(bodies) == null || !Buffers(cam)) return;
            Record(cbScaled, cam, root.position, material, sphere, ring);
            drawnFrame = Time.frameCount;
        }

        public void Use(Material material, bool on)
        {
            material.SetFloat("_RingOn", on ? 1f : 0f);
            if (!on) return;
            material.SetTexture("_RingBlack", black);
            material.SetTexture("_RingWhite", white);
        }

        void Record(CommandBuffer cb, Camera cam, Vector3 centre, Material material, Mesh sphere, MeshRenderer ring)
        {
            Vector3 up = ring != null ? Normal(ring) : Vector3.up, from = cam.transform.position - centre;
            cb.SetGlobalVector(PlaneId, new Vector4(up.x, up.y, up.z, 0f));
            cb.SetGlobalVector(CamId, new Vector4(from.x, from.y, from.z, 0f));
            float size = Mathf.Clamp(5000f, cam.nearClipPlane * 4f, cam.farClipPlane * 0.5f);
            Matrix4x4 around = Matrix4x4.TRS(cam.transform.position, Quaternion.identity, Vector3.one * size * 2f);
            for (int i = 0; i < 2; i++)
            {
                cb.SetRenderTarget(i == 0 ? black : white);
                cb.ClearRenderTarget(false, true, i == 0 ? Color.black : Color.white);
                if (ring != null)
                {
                    foreach (var r in rings) if (Shown(r)) cb.DrawRenderer(r, r.sharedMaterial, 0, 0);
                    cb.SetGlobalFloat(FillId, i);
                    cb.DrawMesh(sphere, around, material, 0, MaskPass);
                }
                if (bodies != null)
                    foreach (var b in bodies) if (Shown(b)) DrawBody(cb, b);
            }
        }

        static void DrawBody(CommandBuffer cb, MeshRenderer body)
        {
            var shape = body.GetComponent<MeshFilter>();
            int parts = shape != null && shape.sharedMesh != null ? Mathf.Max(1, shape.sharedMesh.subMeshCount) : 1;
            var looks = body.sharedMaterials;
            for (int i = 0; i < looks.Length; i++) if (looks[i] != null) cb.DrawRenderer(body, looks[i], Mathf.Min(i, parts - 1), 0);
        }

        static Vector3 Normal(MeshRenderer ring)
        {
            var shape = ring.GetComponent<MeshFilter>();
            Vector3 side = Vector3.up;
            if (shape != null && shape.sharedMesh != null)
            {
                Vector3 s = shape.sharedMesh.bounds.size;
                if (s.x < s.y && s.x < s.z) side = Vector3.right;
                else if (s.z < s.y) side = Vector3.forward;
            }
            return ring.transform.TransformDirection(side).normalized;
        }

        bool Buffers(Camera cam)
        {
            int w = Mathf.Max(8, cam.pixelWidth), h = Mathf.Max(8, cam.pixelHeight);
            if (black != null && white != null && black.width == w && black.height == h && black.IsCreated() && white.IsCreated()) return true;
            Drop();
            black = Make("RVA_rings_black", w, h);
            white = Make("RVA_rings_white", w, h);
            return black.IsCreated() && white.IsCreated();
        }

        static RenderTexture Make(string name, int w, int h)
        {
            var t = new RenderTexture(w, h, 0, RenderTextureFormat.ARGBHalf) { name = name, filterMode = FilterMode.Bilinear, wrapMode = TextureWrapMode.Clamp };
            t.Create();
            return t;
        }

        void Drop()
        {
            foreach (var t in new[] { black, white })
                if (t != null) { t.Release(); UnityEngine.Object.Destroy(t); }
            black = white = null;
        }

        void Detach()
        {
            if (cbScaled == null) return;
            if (scaledCam != null) scaledCam.RemoveCommandBuffer(CameraEvent.AfterForwardAlpha, cbScaled);
            cbScaled.Release();
            cbScaled = null;
            drawnFrame = -1;
        }

        public void Release()
        {
            Detach();
            Drop();
            rings.Clear();
            bodies = null;
            root = null;
            scaledCam = null;
        }
    }
}
