// Realistic Volumetric Aurorae (RVA). Copyright (c) 2026 HereComesTheBoom ("Realistic Volumetric Aurorae")
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
using UnityEngine;

namespace RVA
{
    public static class AuroraCoordinates
    {
        struct Magnet { public float tilt, lon, night, bright, lag, day; public bool turns, dawn; }
        static readonly System.Collections.Generic.Dictionary<string, Magnet> magnets = new System.Collections.Generic.Dictionary<string, Magnet>();

        struct Spun { public Transform model; public Vector3 right; public float back; }
        static readonly System.Collections.Generic.Dictionary<string, Spun> spun = new System.Collections.Generic.Dictionary<string, Spun>();

        public static void Configure(string bodyName, AuroraSettings s)
        {
            if (string.IsNullOrEmpty(bodyName) || s == null) return;
            CelestialBody b = FlightGlobals.fetch != null ? FlightGlobals.Bodies.Find(x => x.bodyName == bodyName) : null;
            bool solarWind = !s.spotMode && (b == null || b.hasSolidSurface);
            bool giant = b != null && !b.hasSolidSurface;
            magnets[bodyName] = new Magnet
            {
                tilt  = s.spotMode ? 0f : s.magneticTilt >= 0f ? Mathf.Min(s.magneticTilt, 60f) : giant ? 2.5f : 10f,
                lon   = s.magneticLongitude,
                night  = solarWind ? Mathf.Clamp(s.nightShift, 0f, 6f) / 90f : 0f,
                bright = solarWind ? Mathf.Clamp(s.nightSide, 0f, 0.9f) : -1f,
                turns = s.turnsWithPlanet != "no",
                lag   = s.corotation >= 0f ? 1f - Mathf.Min(s.corotation, 1f) : 0f,
                day   = b != null && b.rotates ? (float)b.rotationPeriod : 0f,
                dawn  = s.dawnSide
            };
        }

        public static Quaternion WorldToAurora(Transform bodyFrame, CelestialBody body)
        {
            Magnet m;
            if (body == null || body.bodyTransform == null || !magnets.TryGetValue(body.bodyName, out m)) return Untilted(bodyFrame, body);
            Vector3 x = body.GetSurfaceNVector(0.0, 0.0), y = body.GetSurfaceNVector(90.0, 0.0), z = body.GetSurfaceNVector(0.0, 90.0);
            Vector3 north;
            if (TiltEmCompatibility.TryGetWorldNorth(body, out north))
            {
                Quaternion lean = Quaternion.FromToRotation(y, north);
                x = lean * x; y = lean * y; z = lean * z;
            }
            float t = m.tilt * Mathf.Deg2Rad, l = m.lon * Mathf.Deg2Rad;
            Vector3 pole = y * Mathf.Cos(t) + (x * Mathf.Cos(l) + z * Mathf.Sin(l)) * Mathf.Sin(t);
            Vector3 side = x;
            if (!m.turns && Planetarium.fetch != null && Planetarium.fetch.Sun != null && Planetarium.fetch.Sun != body)
                side = (Vector3)(Planetarium.fetch.Sun.position - body.position).normalized;
            if (m.turns && m.lag > 0f && m.day != 0f)
                side = Quaternion.AngleAxis((float)(m.lag * (Planetarium.GetUniversalTime() / m.day * 360.0 % 360000.0) % 360.0), pole) * side;
            side = Vector3.ProjectOnPlane(side, pole);
            if (pole.sqrMagnitude < 1e-6f || side.sqrMagnitude < 1e-6f) return Untilted(bodyFrame, body);
            return Quaternion.Inverse(Quaternion.LookRotation(side, pole));
        }

        public static void FollowMidnight(Material material, Quaternion worldToAurora, string bodyName, Vector3 toSun)
        {
            if (material == null || bodyName == null || !magnets.TryGetValue(bodyName, out Magnet m)) return;
            if (m.dawn)
            {
                Vector3 sun = worldToAurora * toSun;
                if (sun.x * sun.x + sun.z * sun.z < 1e-6f) return;
                float way = m.day < 0f ? -1f : 1f;
                material.SetFloat("_BrightLon", Mathf.Atan2(-sun.x * way, sun.z * way) / (2f * Mathf.PI) + 0.5f);
                return;
            }
            if (m.bright < 0f) return;
            Vector3 night = worldToAurora * -toSun;
            if (toSun.sqrMagnitude < 1e-6f || night.x * night.x + night.z * night.z < 1e-6f) { material.SetFloat("_NightShift", 0f); return; }
            material.SetFloat("_BrightLon",  Mathf.Atan2(night.z, night.x) / (2f * Mathf.PI) + 0.5f);
            material.SetFloat("_BrightSide", Mathf.Max(m.bright, 0f));
            material.SetFloat("_NightShift", m.night);
        }

        public static Vector3 ToStar(CelestialBody body)
        {
            CelestialBody star = body != null ? body.referenceBody : null;
            for (int i = 0; i < 8 && star != null && !star.isStar && star.referenceBody != star; i++) star = star.referenceBody;
            if (star == null || star == body) return Vector3.zero;
            return (Vector3)(star.position - body.position).normalized;
        }

        public static Quaternion ModelToAurora(Transform model, string bodyName)
        {
            if (model == null) return Quaternion.identity;
            magnets.TryGetValue(bodyName ?? "", out Magnet m);
            float t = m.tilt * Mathf.Deg2Rad, l = m.lon * Mathf.Deg2Rad;
            Vector3 pole = model.rotation * new Vector3(Mathf.Cos(l) * Mathf.Sin(t), Mathf.Cos(t), Mathf.Sin(l) * Mathf.Sin(t));
            Vector3 right = model.right;
            if (m.lag > 0f)
            {
                spun.TryGetValue(bodyName, out Spun was);
                float turned = was.model == model ? Vector3.SignedAngle(was.right, right, pole) : 0f;
                was.back = Mathf.Repeat(was.back - turned * m.lag, 360f);
                was.model = model;
                was.right = right;
                spun[bodyName] = was;
                right = Quaternion.AngleAxis(was.back, pole) * right;
            }
            Vector3 side = Vector3.ProjectOnPlane(right, pole);
            return Quaternion.Inverse(Quaternion.LookRotation(side, pole));
        }

        static Quaternion Untilted(Transform bodyFrame, CelestialBody body)
        {
            Vector3 pole;
            if (body == null || !TiltEmCompatibility.TryGetWorldNorth(body, out pole))
            {
                if (bodyFrame == null) return Quaternion.identity;
                pole = bodyFrame.up;
            }
            if (pole.sqrMagnitude < 1e-6f) return Quaternion.identity;
            return Quaternion.FromToRotation(pole.normalized, Vector3.up);
        }
    }
}
