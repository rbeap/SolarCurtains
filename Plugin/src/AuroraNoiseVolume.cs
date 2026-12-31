// Solar Curtains, 2026. Licence: CC BY-NC-SA 4.0
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
using UnityEngine;

namespace RVA
{
    public static class AuroraNoiseVolume
    {
        const int Size = 64;
        static Texture3D texture;

        public static Texture3D Texture
        {
            get
            {
                if (texture == null) texture = Build();
                return texture;
            }
        }

        static byte Hash(int x, int y, int z)
        {
            unchecked
            {
                uint h = (uint)(x & (Size - 1)) * 0x9E3779B1u;
                h = (h ^ (uint)(y & (Size - 1))) * 0x85EBCA77u;
                h = (h ^ (uint)(z & (Size - 1))) * 0xC2B2AE3Du;
                h ^= h >> 15;
                h *= 0x27D4EB2Fu;
                h ^= h >> 13;
                return (byte)(h >> 24);
            }
        }

        static Texture3D Build()
        {
            var cells = new Color32[Size * Size * Size];
            int i = 0;
            for (int z = 0; z < Size; z++)
                for (int y = 0; y < Size; y++)
                    for (int x = 0; x < Size; x++)
                        cells[i++] = new Color32(Hash(x, y, z), Hash(x + 1, y, z), Hash(x, y + 1, z), Hash(x + 1, y + 1, z));
            var tex = new Texture3D(Size, Size, Size, TextureFormat.RGBA32, false)
            {
                name = "SolarCurtains noise 64",
                filterMode = FilterMode.Bilinear,
                wrapMode = TextureWrapMode.Repeat,
                anisoLevel = 0,
                hideFlags = HideFlags.HideAndDontSave
            };
            tex.SetPixels32(cells);
            tex.Apply(false);
            return tex;
        }
    }
}
