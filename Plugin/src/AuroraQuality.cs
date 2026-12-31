// Solar Curtains, 2026. Licence: CC BY-NC-SA 4.0
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
using UnityEngine;

namespace RVA
{
    public static class AuroraQuality
    {
        public static readonly string[] Names = { "auto", "high", "medium", "low" };

        static readonly float[] Steps = { 1f, 0.85f, 0.7f, 0.58f, 0.48f };
        const float SlowFrame = 1f / 35f, VerySlowFrame = 1f / 18f, FastFrame = 1f / 50f;
        const float Window = 1.5f, Settle = 0.5f, FullHeight = 1440f, AutoSharpest = 0.4f;

        public static bool Inside;

        static int level, floor, before, lastFrame = -1;
        static float sum, waited, beforeTime, blockedUntil, backoff = 60f, good, raisedAt = -1000f;
        static int frames;
        static bool trial;

        public static int Index
        {
            get
            {
                string q = AuroraConfigs.Global.quality;
                for (int i = 0; i < Names.Length; i++)
                    if (string.Equals(q, Names[i], System.StringComparison.OrdinalIgnoreCase)) return i;
                return 0;
            }
        }

        static float Factor
        {
            get
            {
                switch (Index)
                {
                    case 1:  return 1f;
                    case 2:  return 0.72f;
                    case 3:  return 0.5f;
                    default: return Steps[level];
                }
            }
        }

        public static float Scale(float configured, float screenHeight)
        {
            float big = Mathf.Min(1f, FullHeight / Mathf.Max(screenHeight, 1f));
            if (Index == 0) configured = Mathf.Min(configured, AutoSharpest);
            return Mathf.Clamp(configured * big * Factor, 0.1f, 1f);
        }

        static void Restart() { sum = 0f; frames = 0; waited = -Settle; }

        static void Set(int to)
        {
            level = Mathf.Clamp(to, 0, Steps.Length - 1);
            good = 0f;
            Restart();
        }

        public static void Drawn()
        {
            if (Time.frameCount == lastFrame) return;
            bool gap = Time.frameCount - lastFrame > 1;
            lastFrame = Time.frameCount;
            if (Index != 0) return;

            float dt = Time.unscaledDeltaTime, now = Time.realtimeSinceStartup;
            if (gap || dt > 0.7f) { Restart(); return; }
            waited += dt;
            if (waited <= 0f) return;
            sum += dt;
            frames++;
            if (waited < Window || frames < 6) return;
            float mean = sum / frames;
            Restart();
            waited = 0f;

            if (trial)
            {
                trial = false;
                if (mean > beforeTime * 0.94f)
                {
                    blockedUntil = now + backoff;
                    backoff = Mathf.Min(backoff * 2f, 900f);
                    Set(before);
                    return;
                }
                backoff = 60f;
            }

            if (mean > (Inside ? 1f / 48f : SlowFrame))
            {
                good = 0f;
                if (level >= Steps.Length - 1 || now < blockedUntil) return;
                before = level;
                beforeTime = mean;
                trial = true;
                Set(level + (mean > VerySlowFrame ? 2 : 1));
                if (now - raisedAt < 10f) floor = level;
            }
            else if (mean < (Inside ? 1f / 57f : FastFrame) && level > floor)
            {
                good += Window;
                if (good < 15f) return;
                raisedAt = now;
                Set(level - 1);
            }
            else good = 0f;
        }
    }
}
