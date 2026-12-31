// Part of Solar Curtains, based on Realistic Volumetric Aurorae by HereComesTheBoom.
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace RVA
{
    public sealed class AuroraBlockers
    {
        struct Blocker { public Mesh mesh; public Matrix4x4 matrix; }

        const float Smallest = 0.0003f;

        static readonly int HeightParams = Shader.PropertyToID("_OccluderHeightParams");
        readonly List<Blocker> found = new List<Blocker>();
        MaterialPropertyBlock noMap;

        public readonly List<MeshRenderer> Drawn = new List<MeshRenderer>();

        public int Count => found.Count;

        public void Look(CelestialBody own, CelestialBody drawnAlready, Vector3 eye, Vector3 centre, float shell, bool scaled, bool meshes)
        {
            found.Clear();
            Drawn.Clear();
            if (own == null || FlightGlobals.fetch == null || FlightGlobals.Bodies == null) return;
            float unit = scaled ? ScaledSpace.InverseScaleFactor : 1f;
            foreach (CelestialBody b in FlightGlobals.Bodies)
            {
                if (b == null || b == own || b.scaledBody == null) continue;
                Vector3 at = scaled ? b.scaledBody.transform.position : (Vector3)b.position;
                if (!Covers(at - eye, (float)b.Radius * unit, centre - eye, shell)) continue;
                MeshRenderer look = b.scaledBody.GetComponent<MeshRenderer>();
                if (look != null) Drawn.Add(look);
                if (!meshes || b == drawnAlready) continue;
                Mesh mesh = ScaledAuroraInstance.ScaledMesh(b);
                if (mesh == null) continue;
                Add(mesh, scaled ? b.scaledBody.transform.localToWorldMatrix : Matrix4x4.Translate(at) * ScaledAuroraInstance.ScaledMeshRS(b));
            }
        }

        public void LookInMenu(Transform own, Vector3 eye, float shell)
        {
            found.Clear();
            Drawn.Clear();
            if (own == null || own.parent == null) return;
            foreach (Transform t in own.parent)
            {
                if (t == own || !t.gameObject.activeInHierarchy) continue;
                MeshFilter shape = t.GetComponent<MeshFilter>();
                MeshRenderer look = t.GetComponent<MeshRenderer>();
                if (shape == null || shape.sharedMesh == null || look == null || !look.enabled || !IsBody(t.name)) continue;
                Vector3 size = look.bounds.extents;
                if (!Covers(t.position - eye, Mathf.Max(size.x, Mathf.Max(size.y, size.z)), own.position - eye, shell)) continue;
                Drawn.Add(look);
                Add(shape.sharedMesh, t.localToWorldMatrix);
            }
        }

        static bool IsBody(string name)
        {
            name = name.Replace("(Clone)", "");
            return FlightGlobals.fetch != null && FlightGlobals.Bodies != null && FlightGlobals.Bodies.Exists(b => b != null && (b.name == name || b.bodyName == name));
        }

        static bool Covers(Vector3 to, float radius, Vector3 toPlanet, float shell)
        {
            float d = to.magnitude, far = toPlanet.magnitude;
            if (d <= 0f || d >= far || radius <= 0f) return false;
            float size = Mathf.Asin(Mathf.Clamp01(radius * 2f / d));
            return size > Smallest && Vector3.Angle(to, toPlanet) * Mathf.Deg2Rad < size + Mathf.Asin(Mathf.Clamp01(shell / far));
        }

        void Add(Mesh mesh, Matrix4x4 matrix) => found.Add(new Blocker { mesh = mesh, matrix = matrix });

        public void Draw(CommandBuffer cb, Material material, int pass)
        {
            if (found.Count == 0) return;
            if (noMap == null) noMap = new MaterialPropertyBlock();
            noMap.SetVector(HeightParams, Vector4.zero);
            foreach (Blocker b in found)
                for (int i = 0; i < b.mesh.subMeshCount; i++) cb.DrawMesh(b.mesh, b.matrix, material, i, pass, noMap);
        }
    }
}
