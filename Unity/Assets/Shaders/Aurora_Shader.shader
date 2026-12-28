// Realistic Volumetric Aurorae (RVA). Copyright (c) 2026 HereComesTheBoom ("Realistic Volumetric Aurorae")
// SPDX-License-Identifier: CC-BY-NC-SA-4.0  (see LICENSE.txt)
Shader "SolarCurtains/Aurora"
{
    Properties
    {
        _Activity    ("Activity", Range(0, 1)) = 0.3

        _ColorLow    ("Color (low, green)",  Color) = (0.4, 0.9, 0.5, 1)
        _ColorMid    ("Color (mid, blue)",   Color) = (0.4, 0.2, 0.9, 1)
        _ColorHigh   ("Color (high, pink)",  Color) = (0.9, 0.3, 0.5, 1)

        _GreenTop    ("Green until",  Range(0, 1)) = 0.05
        _BlueBottom  ("Blue from",    Range(0, 1)) = 0.5
        _BlueTop     ("Blue until",   Range(0, 1)) = 0.5
        _PinkBottom  ("Pink from",    Range(0, 1)) = 1.0
        _GainLow     ("Green brightness", Range(0, 3)) = 1.0
        _GainMid     ("Blue brightness",  Range(0, 3)) = 1.0
        _GainHigh    ("Pink brightness",  Range(0, 3)) = 1.0

        _HighAltBoost   ("High-altitude density boost", Range(0, 3)) = 0.6

        _CompressFactor ("Upper band compression", Range(0.2, 1)) = 0.55

        _RayThreshold   ("Ray threshold (higher = sparser)", Range(0, 0.6)) = 0.3
        _RayGain        ("Ray contrast (higher = crisper)", Range(0.5, 5)) = 1.4

        _RayTaper       ("Ray taper (columns narrow toward the top)", Range(0, 1)) = 0.4

        _RayZone        ("Ray zone", Range(-1, 1)) = 1.0

        _DetailStrength ("Close-range detail", Range(0, 1)) = 0.5

        _NoiseScale  ("Noise scale", Range(0.1, 5.0)) = 2.5

        _AnimSpeed   ("Animation speed", Range(0, 5)) = 0.35
        _AnimTime    ("Anim time (driven by C#)", Float) = 0.0

        _AltBase     ("Altitude base",  Float) = 0.0
        _AltTop      ("Altitude top",   Float) = 2.0

        _LatCenter   ("Latitude center", Range(0, 1)) = 0.65
        _LatWidth    ("Ribbon half-width", Range(0, 0.6)) = 0.03
        _SpotMode    ("H3+ infrared patches", Range(0, 1)) = 0
        _SpotScale   ("Patch scale", Range(0.25, 8)) = 3.5
        _SpotThreshold ("Patch coverage threshold", Range(0.35, 0.8)) = 0.6

        _FoldStrength   ("Ribbon folds (amplitude)", Range(0, 0.3)) = 0.12
        _FoldScale      ("Ribbon fold scale", Range(0.2, 4)) = 1.0

        _BandSpacing    ("Band spacing", Range(0, 2)) = 1.0
        _BandIndependence ("Band fold independence", Range(0, 1)) = 0.7

        _Arc2Fade       ("Second arc visibility", Range(0, 1)) = 1.0
        _Arc3Fade       ("Third arc visibility", Range(0, 1)) = 1.0

        _EdgeSharpness  ("Ribbon edge sharpness", Range(0, 1)) = 0.6

        _TopSpread      ("Top spread (diffuse cap)", Range(0, 3)) = 0.8

        _RayScale       ("Ray fineness", Range(0.5, 6)) = 2.5

        _BottomSoftness ("Bottom edge softness", Range(0.02, 0.3)) = 0.07

        _WidthVariance  ("Band width variance", Range(0, 3)) = 0.0

        _HeightVariance ("Band height variance", Range(0, 1)) = 1.0

        _Spikiness      ("Spike height", Range(0, 2)) = 0.0
        _SpikeThreshold ("Spike sparsity (higher = fewer)", Range(0.3, 0.9)) = 0.6

        _GreenSpikes    ("Green rays into upper bands", Range(0, 1)) = 0.0

        _SphereRadius ("Sphere radius", Float) = 10.0

        _Occluder     ("Occluder sphere (set by C#)", Vector) = (0, 0, 0, 0)

        _OccluderDepth ("Occluder body model, 1 / eye depth (set by C#)", 2D) = "black" {}
        _OccluderDepthParams ("Occluder model depth params (set by C#)", Vector) = (0, 0, 0, 0)

        _ForceFar     ("All samples to the far target", Float) = 0

        _StepLength  ("Step length (fraction of planet radius)", Range(0.0005, 0.05)) = 0.005

        _StepNear    ("Step scale near the band", Range(0.1, 1)) = 0.25

        _StepGrowth  ("Step growth per unit distance", Range(0, 0.1)) = 0.03
        _StepFarMul  ("Far step (x step length)", Range(1, 8)) = 3
        _MaxSteps    ("Max steps per ray", Range(8, 512)) = 192
        _Jitter      ("Sample jitter", Range(0, 1)) = 0.75

        _BlueNoise   ("Blue-noise tile (set by C#)", 2D) = "gray" {}
        _BlueNoiseOn ("1 = use the tile", Float) = 0.0

        _StepFilter  ("Noise filter width (x step)", Range(0.2, 1.5)) = 0.75

        _Brightness  ("Brightness", Range(0, 40)) = 8.0

        _MeanderTex  ("Meander/flare LUT (set by C#)", 2D) = "gray" {}

        _UseSceneDepth ("Occlude by scene depth (0 or 1)", Float) = 0.0

        _CloudTopAlt   ("Cloud top altitude (set by C#)", Float) = 0.0
        _CloudBaseAlt ("Cloud base altitude (carried on the material for the composite's horizon boost; the march does not read it)", Float) = 0.0

        _FarSplit      ("Split at the cloud shell (0 or 1)", Float) = 0.0

        _SunCount      ("Number of lighting stars (set by C#)", Float) = 0
        _DaylightFade  ("Hide in daylight", Range(0, 1)) = 1.0

        _PixelAngle  ("Pixel angle (set by C#)", Float) = 0.0

        _DebugMode   ("Debug mode (0 = off)", Float) = 0.0

        _RVAShaderBuild ("Shader build (read by C#)", Float) = 1143
        _Look    ("Look (0 = classic, 1 = natural)", Float) = 1.0
        _Thin    ("Natural: arc half thickness (x shell height)", Range(0.002, 0.1)) = 0.030
        _Diffuse ("Natural: diffuse glow", Range(0, 1)) = 0.05
        _Lively  ("Natural: how much it changes over time", Range(0, 1.5)) = 1.0
        _Fringe  ("Natural: lower fringe", Range(0, 2)) = 1.0
        _ColorFringe ("Natural: lower fringe colour", Color) = (1.0, 0.25, 0.75, 1.0)
        _OuterArcs ("Natural: arcs outside the oval", Range(0, 2)) = 0
        _OuterGap  ("Natural: distance of the outermost arc (degrees)", Range(1, 20)) = 6
        _PolarGlow ("Natural: emission inside the oval", Range(0, 2)) = 0
        _Spiral    ("Natural: oval opens into a spiral (degrees)", Range(0, 12)) = 0
        _Wobble    ("Natural: how uneven the oval is", Range(0, 1.5)) = 1
        _BrightSide ("Natural: one side brighter", Range(0, 0.9)) = 0
        _StormGlow ("Storm brightness (driven by C#)", Float) = 1
        _LatQuiet ("Latitude center outside storms (set by C#)", Float) = 0.65
        _SpotStreaks ("Spots: thin arcs inside the patches", Range(0, 1)) = 0
        _SpotSize ("Spots: size of the patches", Range(0.2, 1.5)) = 1
        _SpotTilt   ("Spots: magnetic axis tilt (degrees)", Range(0, 90)) = 59
        _SpotOffset ("Spots: magnetic centre offset (x radius)", Range(0, 0.7)) = 0.3
    }

    SubShader
    {
        Tags { "Queue" = "Transparent" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Blend One One
        ZWrite Off
        Cull Off

        CGINCLUDE
            #include "UnityCG.cginc"

            float  _DebugMode;
            float  _Activity;
            float4 _ColorLow, _ColorMid, _ColorHigh;
            float  _GreenTop, _BlueBottom, _BlueTop, _PinkBottom;
            float  _GainLow, _GainMid, _GainHigh;
            float  _HighAltBoost, _CompressFactor;
            float  _RayThreshold, _RayGain, _RayTaper, _RayZone, _DetailStrength;
            float  _NoiseScale, _AnimSpeed, _AnimTime;
            float  _AltBase, _AltTop;
            float4 _PlanetCenter;
            float4x4 _AuroraWorldToLocal;
            float  _LatCenter, _LatWidth, _SpotMode, _SpotScale, _SpotThreshold;
            float  _FoldStrength, _FoldScale, _EdgeSharpness, _TopSpread, _RayScale, _BottomSoftness;
            float  _BandSpacing, _BandIndependence, _Arc2Fade, _Arc3Fade;
            float  _WidthVariance, _HeightVariance, _Spikiness, _SpikeThreshold, _GreenSpikes;
            float  _CloudTopAlt, _FarSplit;
            float  _CloudBaseAlt;
            float  _SphereRadius;
            float4 _Occluder;
            sampler2D _OccluderDepth;
            float4 _OccluderDepthParams;
            float  _ForceFar;
            float  _StepLength, _StepNear, _MaxSteps, _Jitter, _StepGrowth, _StepFarMul, _StepFilter;
            sampler2D _BlueNoise;
            float  _BlueNoiseOn;

            float4    _RayJitter;
            float     _TemporalOffset;
            float4 _SunDirs[8];
            float  _SunCount;
            float  _DaylightFade;
            float  _Brightness;
            float  _PixelAngle;
            sampler2D _MeanderTex;
            float  _UseSceneDepth;
            UNITY_DECLARE_DEPTH_TEXTURE(_CameraDepthTexture);

            struct appdata { float4 vertex : POSITION; };
            struct v2f
            {
                float4 pos       : SV_POSITION;
                float3 worldPos  : TEXCOORD0;
                float4 screenPos : TEXCOORD1;
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.worldPos  = mul(unity_ObjectToWorld, v.vertex).xyz - _PlanetCenter.xyz;
                o.screenPos = ComputeScreenPos(o.pos);
                return o;
            }

            float  _Look, _Thin, _Diffuse, _Fringe, _Lively;
            float  _OuterArcs, _OuterGap, _PolarGlow, _Spiral, _Wobble, _BrightSide, _SpotStreaks, _SpotSize, _SpotTilt, _SpotOffset, _StormGlow, _LatQuiet;
            float4 _ColorFringe;
            uint hashLattice(int3 i)
            {
                uint h = (uint)i.x * 0x9E3779B1u;
                h = (h ^ (uint)i.y) * 0x85EBCA77u;
                h = (h ^ (uint)i.z) * 0xC2B2AE3Du;
                h ^= h >> 15;
                h *= 0x27D4EB2Fu;
                h ^= h >> 13;
                return h >> 8;
            }
            float hash(int3 i) { return (float)hashLattice(i) * (1.0 / 16777216.0); }

            float noise3(float3 p)
            {
                float3 fl = floor(p);
                int3   i  = (int3)fl;
                float3 f  = p - fl;
                f = f * f * (3.0 - 2.0 * f);
                float n000 = hash(i + int3(0,0,0));
                float n100 = hash(i + int3(1,0,0));
                float n010 = hash(i + int3(0,1,0));
                float n110 = hash(i + int3(1,1,0));
                float n001 = hash(i + int3(0,0,1));
                float n101 = hash(i + int3(1,0,1));
                float n011 = hash(i + int3(0,1,1));
                float n111 = hash(i + int3(1,1,1));
                float nx00 = lerp(n000, n100, f.x);
                float nx10 = lerp(n010, n110, f.x);
                float nx01 = lerp(n001, n101, f.x);
                float nx11 = lerp(n011, n111, f.x);
                float nxy0 = lerp(nx00, nx10, f.y);
                float nxy1 = lerp(nx01, nx11, f.y);
                return lerp(nxy0, nxy1, f.z);
            }

            float fbm(float3 p)
            {
                float v = 0.0, amp = 0.5;
                for (int i = 0; i < 3; i++)
                {
                    v += amp * noise3(p);
                    p *= 2.0;
                    amp *= 0.5;
                }
                return v * 1.143;
            }

            float3 rotXZ(float3 p, float c, float s)
            {
                return float3(p.x * c - p.z * s, p.y, p.x * s + p.z * c);
            }

            float fbmAA(float3 p, float cellSize, float px)
            {
                float v = 0.0, amp = 0.5, size = cellSize;
                px = max(px, 1e-6);
                for (int i = 0; i < 3; i++)
                {
                    float fade = saturate((size / px - 1.0) * 0.5);

                    if (fade > 0.0) v += amp * lerp(0.5, noise3(p), fade);
                    else            v += amp * 0.5;
                    p = rotXZ(p, 0.7986355, 0.6018150) * 2.0 + float3(3.7, 0.0, 1.9);
                    amp *= 0.5;
                    size *= 0.5;
                }
                return v * 1.143;
            }

            float4 noise3d(float3 p)
            {
                float3 fl = floor(p);
                int3   i  = (int3)fl;
                float3 f  = p - fl;
                float3 u  = f * f * (3.0 - 2.0 * f);
                float3 du = 6.0 * f * (1.0 - f);
                float a = hash(i + int3(0,0,0));
                float b = hash(i + int3(1,0,0));
                float c = hash(i + int3(0,1,0));
                float d = hash(i + int3(1,1,0));
                float e = hash(i + int3(0,0,1));
                float f1= hash(i + int3(1,0,1));
                float g = hash(i + int3(0,1,1));
                float h = hash(i + int3(1,1,1));
                float k0 = a, k1 = b - a, k2 = c - a, k3 = e - a;
                float k4 = a - b - c + d, k5 = a - c - e + g, k6 = a - b - e + f1;
                float k7 = -a + b + c - d + e - f1 - g + h;
                float v = k0 + k1*u.x + k2*u.y + k3*u.z
                        + k4*u.x*u.y + k5*u.y*u.z + k6*u.z*u.x + k7*u.x*u.y*u.z;
                float3 grad = du * float3(k1 + k4*u.y + k6*u.z + k7*u.y*u.z,
                                          k2 + k4*u.x + k5*u.z + k7*u.z*u.x,
                                          k3 + k5*u.y + k6*u.x + k7*u.x*u.y);
                return float4(v, grad);
            }

            float4 fbmd(float3 p)
            {
                float4 r = 0.0;
                float amp = 0.5, freq = 1.0;
                for (int i = 0; i < 3; i++)
                {
                    float4 n = noise3d(p);
                    r.x   += amp * n.x;
                    r.yzw += amp * freq * n.yzw;
                    p *= 2.0;
                    amp *= 0.5;
                    freq *= 2.0;
                }
                return r * 1.143;
            }

            float4 foldAt(float3 sP, float t, float hemi, float seedOffset, float foldStrength)
            {
                if (foldStrength <= 0.0005) return float4(0, 0, 0, 0);
                float k = _BandIndependence;
                float sa, ca;
                sincos(k * seedOffset * 0.0173, sa, ca);
                float3 dom = float3(sP.x * ca - sP.z * sa, sP.y, sP.x * sa + sP.z * ca)
                           + float3(seedOffset * 0.37, 0.0, seedOffset * 0.11) * k;
                float  sc = 0.6 * _FoldScale;
                float3 fs = dom * sc + float3(t * 0.03 + 3.1 + hemi * 500.0, 0.0, t * 0.02 + 7.7);
                float4 n  = fbmd(fs);

                float gx = (n.y * ca + n.w * sa) * sc;
                float gy = n.z * sc;
                float gz = (-n.y * sa + n.w * ca) * sc;
                return float4(n.x - 0.5, gx, gy, gz) * foldStrength;
            }

            struct SampleGeo
            {
                float3 p;
                float  r;
                float  altitude;
                float  latNorm;
                float  lon01;
                float  hemi;
                float3 hp;
                float3 hpN;
                float  internalAltTop;
                float3 east3, north3;
            };

            float ribbonDistance(float F, float4 fold, SampleGeo geo)
            {

                float  gE = dot(fold.yzw, geo.east3);
                float  gN = dot(fold.yzw, geo.north3);
                float2 gradArc = float2(gE, 0.063662 + gN);
                return abs(F) / max(length(gradArc), 0.01);
            }

            struct BandTweak
            {
                float latWidth;
                float foldStrength;
                float foldZoom;
                float shiftScale;
                float widthVar;
                float topSpread;
            };
            BandTweak mainTweak()
            {
                BandTweak tw;
                tw.latWidth = _LatWidth; tw.foldStrength = _FoldStrength; tw.foldZoom = 1.0;
                tw.shiftScale = 1.0; tw.widthVar = _WidthVariance; tw.topSpread = _TopSpread;
                return tw;
            }

            float2 auroraBand(SampleGeo geo, float t, int bandIndex, float bandLatCenter,
                              float seedOffset, float detail, float pxI, float envPx,
                              inout float4 foldCache, inout float foldCached, BandTweak tw)
            {

                const float3 drift = float3(0.57735, 0.57735, 0.57735);
                float altitude       = geo.altitude;
                float internalAltTop = geo.internalAltTop;
                float latNorm        = geo.latNorm;
                float hemi           = geo.hemi;
                float3 hp            = geo.hp;
                float3 hpN           = geo.hpN;
                float3 p             = geo.p;
                bool   spots          = _SpotMode > 0.5;

                float rowV  = ((float)bandIndex * 2.0 + hemi + 0.5) / 6.0;
                float4 lut  = tex2Dlod(_MeanderTex, float4(geo.lon01, rowV, 0, 0));
                float bandShift = (lut.r - 0.5) * tw.shiftScale;
                float flare     = lerp(0.7, 1.6, lut.g);

                float widthScale = lerp(1.0 - tw.widthVar, 1.0 + tw.widthVar, lut.b);
                float localWidth = tw.latWidth * max(widthScale, 0.15);
                float spotBandGate = 1.0;

                {
                    if (!spots)
                    {
                        float wLat = max(localWidth * (1.0 + max(tw.topSpread, 0.0)), pxI * 1.5 * 0.063662);
                        float fineGate = wLat + 0.65 * tw.foldStrength + 0.01;
                        if (abs(latNorm - (bandLatCenter + bandShift)) > fineGate) return float2(0, 0);
                    }
                    else
                    {
                        float bandCenter = bandLatCenter + bandShift * 0.06;
                        float bandHalfWidth = max(localWidth * (1.0 + 0.25 * max(tw.topSpread, 0.0)),
                                                  pxI * 1.5 * 0.063662);
                        float bandDistance = abs(latNorm - bandCenter);
                        if (bandDistance >= bandHalfWidth) return float2(0, 0);
                        spotBandGate = 1.0 - smoothstep(bandHalfWidth * 0.65, bandHalfWidth, bandDistance);
                    }
                }

                float4 fold;
                float dist = 0.0;
                if (!spots && _BandIndependence <= 0.0)
                {
                    if (foldCached < 0.5)
                    {
                        foldCache = foldAt(hpN * tw.foldZoom, t, hemi, seedOffset, tw.foldStrength);
                        foldCache.yzw *= tw.foldZoom;
                        foldCached = 1.0;
                    }
                    fold = foldCache;
                }
                else if (!spots)
                {
                    fold = foldAt(hpN * tw.foldZoom, t, hemi, seedOffset, tw.foldStrength);
                    fold.yzw *= tw.foldZoom;
                }
                else fold = 0.0;
                if (!spots)
                {
                    float F = latNorm - (bandLatCenter + bandShift) + fold.x;
                    dist = ribbonDistance(F, fold, geo);
                }

                float wMin    = pxI * 1.5;
                float ceilMin = min(internalAltTop * (1.0 - 0.7 * _HeightVariance), internalAltTop);
                float anMax   = (ceilMin > 1e-6) ? saturate(altitude / ceilMin) : 1.0;
                float wMaxHere = localWidth * (1.0 + max(tw.topSpread, 0.0) * anMax * anMax) * 15.70796;
                if (!spots && dist >= max(wMaxHere, wMin)) return float2(0, 0);

                float c1 = fbm(hp * 0.137 * _NoiseScale
                            + float3( 13.41 + seedOffset,  0,  7.93 + seedOffset)
                            + float3(t * 0.04, 0, t * 0.06));
                float c2 = fbm(hp * 0.318 * _NoiseScale
                            + float3(-29.17 + seedOffset, 0, 41.23 + seedOffset)
                            + float3(t * 0.07, 0, t * 0.03));
                float ceilingNoise = saturate(c1 * 0.65 + c2 * 0.55 - 0.1);
                float localCeiling = lerp(internalAltTop * (1.0 - 0.7 * _HeightVariance), internalAltTop, ceilingNoise);

                float altNormRaw = saturate(altitude / localCeiling);

                float widthComp = 1.0;
                float latGate;
                if (spots)
                {
                    float spotScale = max(_SpotScale, 0.1);
                    float3 spotDrift = float3(t * 0.018, -t * 0.013, t * 0.021);
                    float spotNoise = fbmAA(hpN * spotScale + float3(seedOffset + 17.3, 0.0, 4.7) + spotDrift,
                                            1.0 / spotScale, pxI);
                    float edge = 0.06;
                    latGate = spotBandGate * smoothstep(_SpotThreshold - edge, _SpotThreshold + edge, spotNoise);
                }
                else
                {
                    float wEff = localWidth * (1.0 + tw.topSpread * altNormRaw * altNormRaw) * 15.70796;
                    if (wEff < wMin) { widthComp = wEff / wMin; wEff = wMin; }
                    latGate = smoothstep(wEff, wEff * 0.9 * _EdgeSharpness, dist);
                }
                if (latGate <= 0.001) return float2(0, 0);

                float activityMul = 0.3 + 0.7 * _Activity;

                float g = 0.0;
                bool  needG = _GreenSpikes > 0.001;
                if (needG && _Spikiness > 0.001)
                {
                    float3 gs = hpN * (0.25 * _NoiseScale) + float3(seedOffset * 2.3 + 41.0, 0, 0) + drift * (t * 0.12);
                    g = smoothstep(0.55, 0.80, fbm(gs)) * _GreenSpikes;
                    needG = false;
                }

                float spikeDensity = 0.0, spikeColorAlt = 1.0;
                if (_Spikiness > 0.001)
                {
                    float3 hs = hpN * (0.9 * _NoiseScale) + float3(seedOffset * 1.7 + 5.0, 0, 0) + drift * (t * 0.25);
                    float m = saturate((fbmAA(hs, 1.0 / (0.9 * _NoiseScale), pxI) - _SpikeThreshold) / max(1.0 - _SpikeThreshold, 0.05));
                    m = m * m * m;
                    if (m > 0.002)
                    {
                        float rootAlt = localCeiling * 0.5;
                        float topAlt  = localCeiling * (1.0 + 1.6 * _Spikiness * m);
                        float v = smoothstep(rootAlt, rootAlt + 0.25 * localCeiling, altitude)
                                * (1.0 - smoothstep(topAlt * 0.8, topAlt, altitude));
                        spikeDensity  = m * v * 0.7 * latGate * flare * activityMul * (1.0 + 0.5 * g);
                        spikeColorAlt = saturate(altitude / localCeiling) * (1.0 - 0.85 * g);
                    }
                }

                float altNorm = saturate(altitude / localCeiling);

                {
                    float extra = (altNorm - 0.45) * (1.0 / _CompressFactor - 1.0);
                    altNorm = saturate(altNorm + extra * smoothstep(0.35, 0.55, altNorm));
                }

                if (altNorm <= 0.001 || altNorm >= 0.999) return float2(spikeDensity * widthComp, spikeColorAlt);

                float thrH = _RayThreshold + _RayTaper * 0.2 * altNorm;

                bool  boundsOk = (_RayGain >= 0.0) && (abs(_RayZone) <= 1.0);
                float patMax   = max(0.6501, 1.0002 + 0.225 * abs(detail));
                float density  = 0.0;
                if (!(boundsOk && patMax * latGate * 1.0001 <= thrH))
                {

                    float fpN = envPx / max(localCeiling, 1e-4);
                    float bs  = clamp(max(_BottomSoftness, fpN), 0.02, 0.5);
                    float ts  = clamp(1.5 * fpN, 0.15, 1.0);
                    float vEnvelope = smoothstep(0.0, bs, altNorm)
                                    * (1.0 - 0.38 * smoothstep(bs, 0.85, altNorm))
                                    * (1.0 - smoothstep(1.0 - ts, 1.0, altNorm));

                    float warpStrength = 0.5 + 1.5 * _Activity;
                    float3 warpInput = hpN * 0.05 * _NoiseScale
                                     + float3(t * 0.1 + seedOffset, 0, 0);
                    float3 warp = float3(
                        fbm(warpInput),
                        fbm(warpInput + float3(17.3, 0, 0)),
                        fbm(warpInput + float3(0, 31.7, 0))
                    ) - 0.5;
                    float3 pWarped = hpN + warp * warpStrength * 2.0;

                    float3 baseInput = pWarped * 0.25 * _NoiseScale
                                     + float3(seedOffset, 0, 0) + drift * (t * 0.15);
                    float basePattern = fbm(baseInput);
                    basePattern = lerp(0.45, 0.65, basePattern);

                    float  rayCell  = 1.0 / (0.4 * _NoiseScale * _RayScale);
                    float3 raySpace = pWarped * 0.4 * _NoiseScale * _RayScale + float3(seedOffset, 0, 0);
                    float3 rayInput = raySpace + drift * (t * 0.3);
                    float upperPattern = fbmAA(rayInput, rayCell, pxI);

                    if (detail > 0.001)
                    {
                        float px = max(pxI, 1e-6);
                        float f7  = saturate((rayCell / 7.0  / px - 1.0) * 0.5);
                        float f16 = saturate((rayCell / 16.1 / px - 1.0) * 0.5);
                        if (f7 > 0.0)
                        {

                            float3 r7 = rotXZ(raySpace, 0.4848096, 0.8746197);
                            float3 dp = r7 * 7.0 + drift * (t * 0.6) + 11.7;
                            float  d7 = lerp(0.5, noise3(dp), f7) * 0.6;
                            float  d16 = 0.5 * 0.4;
                            if (f16 > 0.0)
                            {
                                float3 dp2 = rotXZ(dp, 0.7986355, 0.6018150) * 2.3 + float3(5.1, 0.0, 2.3);
                                d16 = lerp(0.5, noise3(dp2), f16) * 0.4;
                            }
                            float d = d7 + d16;
                            upperPattern += (d - 0.5) * detail * 0.45;
                        }

                    }

                    float zoneS    = smoothstep(0.30, 0.60, altNorm);
                    float zoneMix  = (_RayZone >= 0.0) ? zoneS : (1.0 - zoneS);
                    float layerMix = 1.0 - abs(_RayZone) * (1.0 - zoneMix);
                    float rayPattern = lerp(basePattern, upperPattern, layerMix);

                    if (!(boundsOk && rayPattern * latGate * 1.0001 <= thrH))
                    {

                        if (needG)
                        {
                            float3 gs = hpN * (0.25 * _NoiseScale) + float3(seedOffset * 2.3 + 41.0, 0, 0) + drift * (t * 0.12);
                            g = smoothstep(0.55, 0.80, fbm(gs)) * _GreenSpikes;
                        }

                        float flicker = lerp(0.85, 1.0,
                            fbm(p * 1.2 + float3(seedOffset, t * 2, 0)));

                        density = rayPattern * latGate * flicker;
                        density = saturate((density - thrH) * _RayGain);
                        density *= vEnvelope * (1.0 + _HighAltBoost * altNorm);
                        density *= flare * activityMul;
                        density *= 1.0 + 0.5 * g;
                    }
                }

                float colorAlt = altNorm * (1.0 - 0.85 * g);

                float total = (density + spikeDensity) * widthComp;
                if (total <= 1e-5) return float2(0, colorAlt);
                return float2(total, (density * colorAlt + spikeDensity * spikeColorAlt) / total);
            }

            float3 auroraField(float3 pWorld, float t, float detail, float pxI, float envPx)
            {
                SampleGeo g;
                float internalScale = 10.0 / _SphereRadius;
                g.p = mul((float3x3)_AuroraWorldToLocal, pWorld) * internalScale;
                float internalBase   = _AltBase * internalScale;
                g.internalAltTop     = max(_AltTop - _AltBase, 1e-5) * internalScale;
                g.r        = length(g.p);
                g.altitude = g.r - 10.0 - internalBase;
                if (g.altitude <= 0.0) return float3(0, 0.5, 0);

                bool spots = _SpotMode > 0.5;
                float3 sP = g.p * (10.0 / g.r);
                float latS = asin(clamp(g.p.y / g.r, -1.0, 1.0)) / 1.5707963;
                if (spots)
                {
                    // Uranus approximation: 59-degree dipole tilt and 0.3-radius offset.
                    float3 magneticAxis = float3(0.8571673, 0.5150381, 0.0);
                    float3 magneticPosition = sP - float3(0.0, 0.0, 3.0);
                    float3 magneticDirection = normalize(magneticPosition);
                    latS = asin(clamp(dot(magneticDirection, magneticAxis), -1.0, 1.0)) / 1.5707963;
                }

                float preGate = _LatWidth * (1.0 + _WidthVariance) * (1.0 + _TopSpread) + 0.23 + 0.65 * _FoldStrength + 0.01;
                // Patch mode uses two separated bands around each magnetic pole.
                float c1Lat = spots ? saturate(_LatCenter + 0.10) : _LatCenter;
                float c2Lat = spots ? saturate(_LatCenter - 0.10) : _LatCenter - 0.05 * _BandSpacing;
                float c3Lat = _LatCenter + 0.04 * _BandSpacing;
                bool  a2 = _Arc2Fade > 0.001, a3 = _Arc3Fade > 0.001;
                float n1 = spots ? 0.0 : abs(latS - c1Lat) - preGate;
                float n2 = spots ? 0.0 : (a2 ? abs(latS - c2Lat) - preGate : 1e30);
                float n3 = spots ? 0.0 : (a3 ? abs(latS - c3Lat) - preGate : 1e30);
                float s1 = spots ? 0.0 : abs(-latS - c1Lat) - preGate;
                float s2 = spots ? 0.0 : (a2 ? abs(-latS - c2Lat) - preGate : 1e30);
                float s3 = spots ? 0.0 : (a3 ? abs(-latS - c3Lat) - preGate : 1e30);
                float mN = min(n1, min(n2, n3)), mS = min(s1, min(s2, s3));
                float mMin = min(mN, mS);
                if (!spots && mMin > 0.0)
                {

                    return float3(0, 0.5, mMin * 1.5707963 * (_SphereRadius + _AltBase) * 0.999);
                }

                g.lon01 = atan2(g.p.z, g.p.x) * 0.15915494 + 0.5;

                g.hp  = sP;
                g.hpN = sP;
                float3 up   = sP * 0.1;
                float  rho  = length(up.xz);
                float3 east = rho > 1e-4 ? float3(-up.z, 0.0, up.x) / rho : float3(1, 0, 0);
                float3 north = cross(east, up);
                g.east3 = east;

                BandTweak mt = mainTweak();
                float dSum = 0.0, aSum = 0.0;

                [loop]
                for (int h = 0; h < 2; h++)
                {
                    bool  south = h > 0;
                    if (!spots && (south ? mS : mN) > 0.0) continue;
                    g.latNorm = south ? -latS : latS;
                    g.hemi    = south ? 1.0 : 0.0;
                    g.north3  = south ? -north : north;
                    float4 fc = float4(0, 0, 0, 0); float fcd = 0.0;
                    [loop]
                    for (int b = 0; b < 3; b++)
                    {
                        if (spots && b > 1) continue;

                        float gate = (b == 0) ? (south ? s1 : n1) : (b == 1) ? (south ? s2 : n2) : (south ? s3 : n3);
                        if (gate > 0.0) continue;
                        float cLat = (b == 0) ? c1Lat : (b == 1) ? c2Lat : c3Lat;
                        float seed = (b == 0) ? 0.0 : (b == 1) ? 73.41 : 218.93;
                        float fade = spots ? (b == 0 ? 1.0 : 0.85)
                                           : (b == 0) ? 1.0 : (b == 1) ? _Arc2Fade : _Arc3Fade;
                        float2 bd = auroraBand(g, t, b, cLat, seed, detail, pxI, envPx, fc, fcd, mt);
                        bd.x *= fade;
                        dSum += bd.x;
                        aSum += bd.x * bd.y;
                    }
                }

                if (dSum <= 0.001) return float3(0, 0.5, 0);
                return float3(saturate(dSum * 0.6), aSum / dSum, 0);
            }

            float3 auroraColor(float a)
            {
                float gTop = _GreenTop;
                float bBot = max(_BlueBottom, gTop);
                float bTop = max(_BlueTop,    bBot);
                float pBot = max(_PinkBottom, bTop);
                float c1 = 0.5 * (gTop + bBot), h1 = max(0.5 * (bBot - gTop), 0.06);
                float c2 = 0.5 * (bTop + pBot), h2 = max(0.5 * (pBot - bTop), 0.06);
                float3 low  = _ColorLow.rgb  * _GainLow;
                float3 mid  = _ColorMid.rgb  * _GainMid;
                float3 high = _ColorHigh.rgb * _GainHigh;
                float3 c = lerp(low, mid, smoothstep(c1 - h1, c1 + h1, a));
                return     lerp(c, high,  smoothstep(c2 - h2, c2 + h2, a));
            }

            float2 raySphereShell(float3 ro, float3 rd, float rOut)
            {
                float b = dot(ro, rd);
                float c = dot(ro, ro) - rOut * rOut;
                float disc = b*b - c;
                if (disc < 0) return float2(-1, -1);
                float sd = sqrt(disc);
                return float2(max(-b - sd, 0), -b + sd);
            }

            // ---------------------------------------------------------------- Uranus / Urlum (_SpotMode)
            // After Hubble (Lamy et al. 2012, 2017) and JWST/NIRSpec (Tiranti et al. 2026): no curtains
            // and no rays. Soft extended spots and broken bands sit around two magnetic poles that are
            // tilted 59 degrees and off-centre, the layer is tall and peaks about 1000 km up, spots
            // brighten and fade, and a darker lane separates the bands from a faint planet-wide glow.
            float spotAt(float3 m, float lat, float lon, float size)
            {
                float cl = cos(lat);
                float3 c = float3(cl * cos(lon), sin(lat), cl * sin(lon));
                float d2 = max(2.0 - 2.0 * dot(m, c), 0.0);
                return exp(-d2 / (size * size));
            }

            float4 auroraSpots(float3 p, float r, float h, float S, float t)
            {
                float3 sP = p * (10.0 / r);
                float  tiltS, tiltC;
                sincos(_SpotTilt * 0.0174533, tiltS, tiltC);
                float3 axis = float3(tiltS, tiltC, 0.0);
                float3 m0 = normalize(sP - float3(0.0, 0.0, _SpotOffset * 10.0));

                // slow turbulent warp, so edges are ragged and nothing is a clean circle
                float3 q = m0 * 3.1 + float3(t * 0.020, 5.0, -t * 0.015);
                float3 wv = float3(noise3(q), noise3(q + 17.0), noise3(q + 41.0)) - 0.5;
                float3 q2 = m0 * 9.0 + float3(3.0, -t * 0.05, t * 0.04);
                wv += (float3(noise3(q2), noise3(q2 + 23.0), noise3(q2 + 57.0)) - 0.5) * 0.35;
                float3 md = normalize(m0 + wv * 0.36);

                float  my = dot(md, axis);
                float3 e1 = float3(-tiltC, tiltS, 0.0);
                float3 m  = float3(dot(md, e1), my, md.z);          // magnetic frame, y = magnetic pole
                float  south = my < 0.0 ? 1.0 : 0.0;
                float  ay  = abs(my);
                float3 mm  = float3(m.x, ay, m.z);
                float  colat = acos(clamp(ay, -1.0, 1.0));
                float  size = clamp(0.35 / max(_SpotScale, 0.05), 0.4, 2.5);
                float  act = saturate(_Activity);

                // one pole has the weaker field: its band is wider and fainter
                float ring  = lerp(0.36, 0.50, south) * _SpotSize;
                float width = lerp(0.13, 0.20, south) * _SpotSize;
                float gain  = lerp(1.0, 0.62, south);

                float x = (colat - ring) / width;
                float lon = atan2(mm.z, mm.x);
                float arc = 0.5 + 0.5 * sin(lon + 0.8 + south * 2.1 + t * 0.010);
                arc = arc * arc * (0.45 + 1.1 * noise3(mm * 2.6 + float3(south * 9.0, t * 0.03, 0.0)));
                float band = exp(-x * x) * arc;

                // bright spots on the band, each with its own rhythm
                float spots = 0.0;
                [loop]
                for (int k = 0; k < 4; k++)
                {
                    float fk = k + south * 4.0;
                    float ph = frac(sin(fk * 12.9898 + 4.1) * 437.585);
                    float lk = ph * 6.2831853 + t * 0.006 * (ph - 0.5);
                    float ck = ring + (frac(ph * 7.31) - 0.5) * 0.22 * _SpotSize;
                    float sk = lerp(0.10, 0.22, frac(ph * 3.77)) * size * _SpotSize;
                    float bt = noise3(float3(t * 0.05 + fk * 11.0, fk * 3.0, 0.5));      // minutes-long brightenings
                    float beat = smoothstep(0.30 - 0.15 * act, 0.72, bt);
                    beat *= 0.86 + 0.14 * sin(t * (1.1 + ph) + fk);
                    spots += beat * spotAt(mm, 1.5707963 - ck, lk, sk);
                }

                float mottle = 0.35 + 1.3 * noise3(q2 * 0.8 + 71.0);
                if (_SpotStreaks > 0.001)
                {
                    // thin broken arcs inside the patches (a guess: no telescope resolves this yet)
                    float  k0 = noise3(m * 5.0 + 40.0);
                    float3 us = float3(mm.x * 3.6 + k0 * 1.5, colat * 17.0 + k0 * 2.5 + t * 0.02, mm.z * 3.6);
                    float  s1 = 1.0 - abs(noise3(us) * 2.0 - 1.0);
                    float  s2 = 1.0 - abs(noise3(us * 1.9 + 9.0) * 2.0 - 1.0);
                    float  st = pow(saturate(s1), 5.0) + 0.55 * pow(saturate(s2), 5.0);
                    mottle *= lerp(1.0, 0.38 + 1.9 * st, _SpotStreaks);
                }
                float glow = (band * 0.085 + spots * 0.34) * gain * mottle * (0.55 + 0.75 * act);

                // airglow of the whole ionosphere, with the dark lane next to the bands
                float lane = exp(-pow((colat - ring - width * 2.6) / 0.17, 2.0));
                float air  = 0.0045 * (1.0 - 0.85 * lane);

                // tall, soft ionospheric layer (peak at about a third of the shell)
                float z  = (h - 0.31) / 0.15;
                float ch = exp(1.0 - z - exp(-z));
                float z2 = (h - 0.42) / 0.20;
                float hi = exp(1.0 - z2 - exp(-z2));
                float3 low = _ColorLow.rgb * _GainLow, mid = _ColorMid.rgb * max(_GainMid, 1.0) * 2.0, high = _ColorHigh.rgb * _GainHigh;
                float3 core = lerp(low, mid, saturate(glow * 2.5));   // brightest parts go paler
                float  end  = smoothstep(0.0, 0.06, h) * (1.0 - smoothstep(0.75, 1.0, h));
                float3 col = (core * (glow * ch) + high * (glow * hi * 0.22) + high * (air * ch)) * end;
                return float4(col, S * 0.3);
            }

            // ---------------------------------------------------------------- giant planet extras
            // Outside the main oval (Hubble, Juno): three thin moon footprint arcs (Io, Europa, Ganymede), each a
            // bright spot dragging a long fading tail, and a patchy diffuse belt between Io's arc and the oval.
            // Inside it: broken filaments and soft patches over the whole polar cap.
            // F = distance from the centre line of the oval, positive towards the pole. near = distance to emission.
            float3 auroraExtras(float3 sP, float F, float lon, float h, float S, float t, float mood, float pxI, out float near)
            {
                near = 1e30;
                float3 low = _ColorLow.rgb * _GainLow, high = _ColorHigh.rgb * _GainHigh;
                float vb = smoothstep(0.03, 0.11, h) * exp(-max(h - 0.11, 0.0) / 0.13);
                float vt = smoothstep(0.15, 0.48, h) * exp(-max(h - 0.42, 0.0) / 0.18);
                float3 vert = (low * vb + high * vt * 0.55) * (1.0 - smoothstep(0.60, 1.0, h));
                float  e = 0.0;

                if (_OuterArcs > 0.001)
                {
                    float gap = _OuterGap * 0.1745329;      // degrees to distance on the r = 10 sphere
                    float rho = max(length(sP.xz), 1e-3);
                    [loop]
                    for (int k = 0; k < 3; k++)
                    {
                        float pos  = (k == 0) ? 1.0 : (k == 1) ? 0.66 : 0.40;
                        float gain = (k == 0) ? 1.0 : (k == 1) ? 0.40 : 0.50;
                        float tail = (k == 0) ? 3.2 : (k == 1) ? 9.0 : 14.0;
                        float w0 = S * ((k == 0) ? 0.17 : 0.12);
                        float w  = max(w0, pxI);
                        float d  = abs(F + gap * pos);
                        near = min(near, max(d - w * 2.4, 0.0));
                        if (d > w * 2.4) continue;
                        float x   = d / w;
                        float ang = frac(lon - t * (0.0011 - 0.0003 * k) + 0.37 * k + 0.13);
                        float hd  = min(ang, 1.0 - ang) * 6.2831853 * rho / (max(w, S * 0.30) * 1.3);
                        float trail = 0.05 + 0.60 * exp(-ang * tail) + 2.2 * exp(-hd * hd);
                        // beads in the tail, standing waves behind the footprint
                        trail *= 0.75 + 0.5 * noise3(float3(ang * 60.0, 3.0 * k, t * 0.05));
                        e += gain * trail * exp(-x * x * 1.4) * (w0 / w);
                    }
                    float bx = (F + gap * 0.52) / (gap * 0.36);
                    near = min(near, max(abs(F + gap * 0.52) - gap * 0.72, 0.0));
                    if (abs(bx) < 2.0)
                    {
                        float inj = noise3(sP * (0.20 / S) + float3(t * 0.03, 5.0, 2.0));
                        // ragged injection patches: torn edges, drawn out along the oval
                        float  i2 = noise3(float3(sP.x * (0.55 / S), F * (1.5 / S) + inj * 3.0, sP.z * (0.55 / S)) + 7.0);
                        float  i3 = noise3(sP * (1.4 / S) + float3(i2 * 2.0, t * 0.06, 13.0));
                        float  blob = inj * 0.50 + i2 * 0.33 + i3 * 0.17;
                        e += exp(-bx * bx) * (0.030 + 0.42 * smoothstep(0.50, 0.74, blob) * (0.35 + 1.1 * i3));
                    }
                    e *= _OuterArcs * 0.75;
                }

                if (_PolarGlow > 0.001)
                {
                    near = min(near, max(S * 0.8 - F, 0.0));
                    float inside = smoothstep(S * 0.8, S * 2.4, F);
                    if (inside > 0.0)
                    {
                        float3 q  = sP * (0.24 / S) + float3(t * 0.03, 11.0, -t * 0.02);
                        float  n0 = noise3(q), n1 = noise3(q * 1.7 + 19.0);
                        // stretched along the oval, so the filaments read as inner arcs and bridges
                        float3 u  = float3(sP.x * (0.17 / S) + n0 * 1.3, F * (0.62 / S) + n1 * 1.6 + t * 0.03, sP.z * (0.17 / S) + n1 * 1.3);
                        float  rd = 1.0 - abs(noise3(u) * 2.0 - 1.0);
                        float  fil = lerp(pow(saturate(rd), 5.0), 0.22, saturate(pxI / (S * 0.45) - 0.25));
                        float  on = smoothstep(0.34, 0.66, noise3(sP * (0.13 / S) + float3(2.0, t * 0.05, 31.0)));
                        float  flare = smoothstep(0.62, 0.85, noise3(float3(t * 0.35, n0 * 3.0, 8.0)));
                        // second, finer set of broken threads, and gaps torn into both
                        float  n2 = noise3(sP * (0.95 / S) + float3(n1 * 2.5, t * 0.05, n0 * 2.5));
                        float  r2 = 1.0 - abs(noise3(u * 2.3 + float3(n2 * 1.2, 5.0, n0)) * 2.0 - 1.0);
                        float  fine = saturate(1.0 - pxI / (S * 0.5));
                        fil = fil * lerp(0.8, 0.25 + 1.3 * smoothstep(0.30, 0.68, n2), fine) + 0.45 * pow(saturate(r2), 7.0) * n2 * fine;
                        e += inside * _PolarGlow * 0.34 * (0.6 + 0.6 * mood) * (fil * (0.03 + 0.62 * on) + 0.03 + 0.55 * n0 * n1 * (0.5 + n2) + 0.30 * flare * on * n0);
                    }
                }
                return vert * e;
            }

            // ---------------------------------------------------------------- natural look (_Look = 1)
            // Every length is measured in shell heights (S), so arcs, folds and rays keep the same
            // proportions on Kerbin, Earth or a gas giant.
            //   - arcs: thin sheets that follow one folded line around the oval, in parallel
            //   - rays: fine columns along the sheet, bright and sharp at the bottom, fading upwards
            //   - colour: low colour, a thin fringe under active rays, a faint high colour on top
            //   - a weak diffuse band fills the oval between the arcs
            // Returns the colour, and in w how far the nearest sheet is (for the step length).
            float4 auroraNatural(float3 pWorld, float t, float mood, float pxI, out float sheetW)
            {
                float is = 10.0 / _SphereRadius;
                float3 p = mul((float3x3)_AuroraWorldToLocal, pWorld) * is;
                float  S = max(_AltTop - _AltBase, 1e-5) * is;
                float  r = length(p);
                float  h = (r - 10.0 - _AltBase * is) / S;
                sheetW = S * 0.02;
                if (h <= 0.0 || h >= 1.0) return float4(0, 0, 0, S * 0.05);

                if (_SpotMode > 0.5) { sheetW = S * 0.12; return auroraSpots(p, r, h, S, t); }

                float3 sP   = p * (10.0 / r);
                float  hemi = p.y < 0.0 ? 1.0 : 0.0;
                float  lat  = asin(clamp(abs(p.y) / r, 0.0, 1.0)) * 0.63661977;
                float  lon  = atan2(p.z, p.x) * 0.15915494 + 0.5;
                float4 lut  = tex2Dlod(_MeanderTex, float4(lon, (hemi + 0.5) / 6.0, 0, 0));
                float  F0   = (lat - (_LatCenter + (lut.r - 0.5) * _Wobble)) * 15.70796;
                float  foldAmp = _FoldStrength * 3.3333;
                float  Fx = F0 + (lut.r - 0.5) * _Wobble * 11.0;   // moon arcs and polar cap follow the oval only loosely
                float  spiralFade = 1.0;
                if (_Spiral > 0.01)
                {
                    // an open spiral: the line drifts towards the pole once around, and fades out at both ends
                    float sp = frac(lon - t * 0.0006 + 0.2);
                    F0 -= _Spiral * 0.1745329 * (sp - 0.5);
                    spiralFade = smoothstep(0.0, 0.10, sp) * (1.0 - smoothstep(0.80, 1.0, sp));
                }
                float3 extra = float3(0, 0, 0);
                float  extraD = 1e30;
                if (_OuterArcs + _PolarGlow > 0.001) extra = auroraExtras(sP, Fx, lon, h, S, t, mood, pxI, extraD);
                float  margin  = S * (1.9 + 1.0 * foldAmp);
                if (abs(F0) > margin)
                {
                    float jump0 = min((abs(F0) - margin) * 0.95, extraD * 0.8) + S * 0.05;
                    if (extraD <= 0.0) { sheetW = max(S * 0.16, pxI); return float4(extra, 0); }
                    sheetW = -1.0;                                   // -1: safe to jump
                    return float4(0, 0, 0, jump0);
                }

                // folds: wide bends plus smaller curls
                float  act  = saturate((_Activity - 0.12) * 6.0);

                // Changing conditions. "mood" is the whole oval calming down and waking up over minutes,
                // "surge" is a bright, disturbed front that travels along the arcs while it is awake.
                float  surge = smoothstep(0.50, 0.80, noise3(sP * (0.13 / S) + float3(t * 0.16, 1.7, -t * 0.12)));
                surge *= (0.25 + 0.95 * max(mood, act)) * _Lively;
                act = saturate(act + 0.40 * mood * _Lively + 0.55 * surge);
                F0 += S * 0.45 * (mood - 0.4) * _Lively;      // the oval swells towards the equator when active
                float3 seed = float3(3.1 + hemi * 57.0, 0.0, 7.7);
                float  k1 = _FoldScale * 0.0625 / S, k2 = _FoldScale * 0.42 / S;
                float  a1 = S * 1.45 * foldAmp;
                float  curl = saturate(0.35 / (k2 * max(pxI, 1e-6)) - 0.6);   // curls smaller than a few pixels fade out
                // some stretches stay calm, others roll up into tight curls and spirals
                float  twist = noise3(sP * (0.30 / S) + float3(t * 0.04, 3.0, 21.0 - t * 0.03));
                twist = smoothstep(0.38, 0.72, twist);
                float  a2 = S * lerp(0.06, 0.62 + 0.30 * act, twist) * foldAmp * curl;
                // swirl: bend the pattern before folding it
                float3 q = sP * (0.95 / S);
                float3 swirl = float3(0, 0, 0);
                if (twist * curl > 0.02) swirl = float3(noise3(q + float3(t * 0.06, 0.0, 5.0)), 0.5, noise3(q + float3(31.0, t * 0.05, 0.0))) - 0.5;
                float3 sQ = sP + swirl * (S * 0.95 * twist * curl);
                float3 p1 = sP * k1 + seed + float3(t * 0.020, 0.0, t * 0.013);
                float4 n1 = noise3d(p1) * 0.62, n1b = noise3d(p1 * 2.0 + 5.3) * 0.38;
                n1 += float4(n1b.x, n1b.yzw * 2.0);
                float4 n2 = noise3d(sQ * k2 + seed + float3(t * 0.110, t * 0.05, -t * 0.08));
                float  F  = F0 + (n1.x - 0.5) * a1 + (n2.x - 0.5) * a2;

                // large patches: parts of the oval are quiet, others bright
                float region = noise3(sP * (0.22 / S) + float3(t * 0.05, 9.0, t * 0.03));
                float region0 = region;

                // drapery: S-bends along the arc. The phase also leans with latitude, which makes the
                // bends overhang, so a curtain passes in front of itself instead of being a flat wall.
                // Whole numbers of bends around the oval, so there is no seam at 180 degrees longitude.
                float  rhoL = max(length(sP.xz), 1e-3);
                float  ang  = lon * 6.2831853;
                float  nA   = max(floor(52.0 / S * max(cos(_LatQuiet * 1.5707963), 0.05) + 0.5), 1.0);   // quiet latitude: the count must not jump while a storm moves the oval
                float  nB   = max(floor(nA * 0.53 + 0.5), 1.0);
                float  kd   = nA / rhoL;
                float  drape = S * lerp(0.05, 0.17 + 0.08 * surge, saturate(twist + 0.35 * region0)) * foldAmp * curl;
                float  ph   = ang * nA + (n1.x * 9.0 + n2.x * 5.0) + F * (2.6 / S) - t * 0.22;
                float  sd, cd; sincos(ph, sd, cd);
                float  sd2 = sin(ang * nB + 1.7 + n1.x * 11.0 + F * (1.4 / S) - t * 0.12);
                F += drape * (sd + 0.6 * sd2);
                float3 up    = sP * 0.1;
                float  rho   = max(length(up.xz), 1e-4);
                float3 east  = float3(-up.z, 0.0, up.x) / rho;
                float3 north = cross(east, up) * (hemi > 0.5 ? -1.0 : 1.0);
                if (north.y * (0.5 - hemi) < 0.0) north = -north;
                float3 g3   = n1.yzw * (k1 * a1) + n2.yzw * (k2 * a2) + (east * kd + n1.yzw * (k1 * 9.0) + n2.yzw * (k2 * 5.0) + north * (2.6 / S)) * (drape * cd);
                float  grad = clamp(length(float2(dot(g3, east), 1.0 + dot(g3, north))), 0.45, 5.0);

                float bright = lerp(0.35, 1.45, smoothstep(0.25, 0.75, region)) * lerp(1.0, 0.42 + 0.68 * mood, _Lively) * (1.0 + 0.50 * surge) * 0.62 * spiralFade;

                bright *= 1.0 + _BrightSide * cos((lon - 0.18) * 6.2831853);

                // Red oxygen light lasts almost two minutes, so it cannot follow single rays:
                // on green skies the top is a smooth haze above the sharp green part.
                float haze = saturate(_Fringe * 2.0);

                float w0 = S * _Thin * (1.0 + 2.5 * h * h);
                float w  = max(w0, pxI);
                float comp = w0 / w;
                sheetW = w;
                float nearest = 1e30, sheet = 0.0, veil = 0.0;
                [loop]
                for (int k = 0; k < 4; k++)
                {
                    // every arc has its own strength along the oval, so arcs start, end, merge and split
                    float off = (k == 0) ? 0.0 : (k == 1) ? 0.55 : (k == 2) ? -0.42 : 1.25;
                    float wob = (k == 0) ? 0.35 : 0.9;
                    float far0 = (abs(F - off * S) - wob * 0.5 * S) / grad - S * 0.45;
                    if (far0 > 0.0) { nearest = min(nearest, far0 + S * 0.1); continue; }   // cannot reach this arc from here
                    float nk  = noise3(sP * (0.26 / S) + float3(k * 17.3 + 2.0, t * 0.05, k * 5.1));
                    off += (nk - 0.5) * wob;
                    float d   = abs(F - off * S) / grad;
                    float cut = (k == 0) ? 0.24 : (0.44 - 0.12 * act);
                    float on  = smoothstep(cut, cut + 0.22, nk) * (k == 0 ? 1.0 : 0.8);
                    if (on <= 0.001) { nearest = min(nearest, max(d, S * 0.10)); continue; }
                    nearest = min(nearest, d);
                    float v = d / (S * (0.17 + 0.10 * surge));
                    veil += on * exp(-v * v);
                    if (d > w * 2.6) continue;
                    float x = d / w;
                    sheet += on * exp(-x * x * 1.6);
                }

                float3 col = float3(0, 0, 0);
                float3 low = _ColorLow.rgb * _GainLow, high = _ColorHigh.rgb * _GainHigh;

                if (sheet > 0.002)
                {
                    float fineK = _RayScale * 0.1666667;
                    float c1 = 0.16 * S / fineK, c2 = 0.035 * S / fineK;
                    float r1 = fbmAA(sP / c1 + float3(t * 0.35, 0.0, -t * 0.22), c1, pxI);
                    float r2 = fbmAA(sP / c2 + float3(-t * 0.9, t * 0.3, t * 0.7), c2, pxI);
                    float rb   = noise3(sP / (0.55 * S) + float3(4.0, t * 0.12, t * 0.08));   // ray bundles with quiet gaps
                    float ray  = smoothstep(0.24, 0.78, r1) * 1.6 + 0.12;
                    ray *= lerp(0.30, 1.55, smoothstep(0.28, 0.70, rb));
                    ray *= lerp(1.0, 0.35 + 1.3 * r2, 0.75);
                    float tall = lerp(0.055, 0.21 + 0.12 * act, smoothstep(0.30, 0.72, r1 * 0.40 + r2 * 0.22 + rb * 0.38));
                    tall *= lerp(0.55, 1.35, twist * 0.5 + 0.5 * region) * lerp(1.0, 0.70, haze);
                    // single spikes shoot up and sink back, higher and faster during a surge
                    float jump = noise3(sP / (0.20 * S) + float3(t * 0.55, 13.0, -t * 0.40));
                    tall *= lerp(1.0, lerp(0.70, 1.55 + 0.9 * surge, smoothstep(0.32, 0.78, jump)), _Lively);
                    float h0   = 0.075 + 0.05 * (region - 0.5) - 0.02 * act;
                    float soft = max(0.018, pxI / S);
                    float rise = smoothstep(h0 - soft, h0 + soft, h);
                    float body = rise * exp(-max(h - h0, 0.0) / tall);
                    float top  = smoothstep(h0 + 0.10 + 0.10 * haze, h0 + 0.42 + 0.10 * haze, h) * exp(-max(h - h0 - 0.30, 0.0) / 0.22);
                    float x    = (h - h0 + 0.004) / (0.022 + 0.5 * soft);
                    float edge = exp(-x * x) * saturate(ray - 0.6) * _Fringe;
                    // ripples of light running up the rays, only while disturbed
                    ray *= 1.0 + 0.30 * surge * sin(h * 26.0 - t * 7.0 + r1 * 9.0);
                    float e = sheet * comp * bright * (0.80 + 0.40 * act);
                    col += e * ray * (low * body * 2.6 + _ColorFringe.rgb * _GainLow * edge * 1.5);
                    col += e * lerp(0.35 + 0.65 * ray, 0.45, haze) * high * top * lerp(0.30, 0.16, haze);
                }

                // soft veil hanging around the arcs, with only the broad rays in it
                if (veil > 0.01)
                {
                    float vr = noise3(sP / (0.24 * S) + float3(t * 0.2, 7.0, 0.0));
                    float vb = smoothstep(0.05, 0.13, h) * exp(-max(h - 0.11, 0.0) / lerp(0.08, 0.26, vr));
                    float vt = smoothstep(0.18, 0.50, h) * exp(-max(h - 0.42, 0.0) / 0.18);
                    col += min(veil, 1.5) * bright * _Diffuse * (0.5 + 1.2 * vr) * (low * vb * 0.75);
                    col += min(veil, 1.5) * bright * high * vt * lerp(_Diffuse * (0.5 + 1.2 * vr) * 0.45, 0.034, haze);
                }

                // diffuse glow between and around the arcs
                float dx = (F - 0.3 * S) / (S * 0.95);
                float glow = exp(-dx * dx) * _Diffuse * (0.4 + 0.6 * bright) * spiralFade;
                col += glow * (low * smoothstep(0.03, 0.12, h) * exp(-max(h - 0.10, 0.0) / 0.10)
                             + high * 0.16 * smoothstep(0.15, 0.55, h) * exp(-max(h - 0.45, 0.0) / 0.20));
                col *= 1.0 - smoothstep(0.60, 1.0, h);
                col *= smoothstep(0.0, 0.05, lat);   // the two hemispheres have separate curtains, hide the seam at the equator
                return float4(col + extra, max(min(nearest - w * 2.6, extraD + S * 0.10), 0.0));
            }

            struct FragOut
            {
                float4 near : SV_Target0;
                float4 far  : SV_Target1;
                float4 aux  : SV_Target2;

            };

            FragOut outNF(float3 near, float3 far, float chord, float depthKm, float tMean, float tSpread)
            {
                FragOut o;
                o.near = float4(near, chord);
                o.far  = float4(far, depthKm);
                o.aux  = float4(tMean, tSpread, 0, 0);
                return o;
            }
            FragOut outNF(float3 near, float3 far, float chord, float depthKm, float tMean)
            {
                return outNF(near, far, chord, depthKm, tMean, 0.0);
            }

            FragOut frag (v2f i)
            {
                float3 ro = _WorldSpaceCameraPos - _PlanetCenter.xyz;
                float3 rd = normalize(i.worldPos - ro);

                if (abs(_RayJitter.x) + abs(_RayJitter.y) > 1e-12)
                {
                    float3 right = UNITY_MATRIX_V[0].xyz, up = UNITY_MATRIX_V[1].xyz, fwd = -UNITY_MATRIX_V[2].xyz;
                    float  k = max(dot(rd, fwd), 1e-4);
                    rd = normalize(rd / k + right * _RayJitter.x + up * (_RayJitter.y * -_ProjectionParams.x));
                }

                if (_DebugMode > 0.5 && _DebugMode < 1.5)
                    return outNF(float3(2.0, 0.0, 0.0), float3(0, 0, 0), 1.0, 0.0, 0.0);

                float thick  = max(_AltTop - _AltBase, 1e-5);
                float rOuter = _SphereRadius + _AltTop + thick * 1.6 * _Spikiness;
                float2 tNearFar = raySphereShell(ro, rd, rOuter);
                if (tNearFar.y <= tNearFar.x) discard;

                float t    = tNearFar.x;
                float tEnd = tNearFar.y;

                float gapStart = 1e30, gapLen = 0.0;
                if (_AltBase > 0.0)
                {
                    float rIn = _SphereRadius + _AltBase;
                    float b = dot(ro, rd);
                    float c = dot(ro, ro) - rIn * rIn;
                    float disc = b * b - c;
                    if (disc > 0)
                    {
                        float sd = sqrt(disc);
                        float i0 = -b - sd, i1 = -b + sd;
                        if (i1 > t)
                        {
                            if (i0 > t) { gapStart = i0; gapLen = max(i1 - i0, 0.0); }
                            else        { t = max(t, i1); }
                        }
                    }
                }

                float tPlanet = -1.0;
                {
                    float b = dot(ro, rd);
                    float c = dot(ro, ro) - _SphereRadius * _SphereRadius;
                    float disc = b * b - c;
                    if (disc > 0)
                    {
                        float tPlanetNear = -b - sqrt(disc);
                        if (tPlanetNear > 0)
                        {
                            tPlanet = tPlanetNear;
                            if (tPlanetNear < tEnd) tEnd = tPlanetNear;
                            if (gapLen > 0.0 && gapStart < tEnd) { tEnd = gapStart; gapLen = 0.0; }
                        }
                    }
                }

                bool sphereCut = false;
                bool modelCut = false;
                bool modelDepthOn = _OccluderDepthParams.z > 0.5;
                if (!modelDepthOn && _Occluder.w > 0.0)
                {
                    float3 roO = ro - _Occluder.xyz;
                    float  bO  = dot(roO, rd);
                    float  cO  = dot(roO, roO) - _Occluder.w * _Occluder.w;
                    if (cO > 0.0)
                    {
                        float dO = bO * bO - cO;
                        if (dO > 0.0)
                        {
                            float tO = -bO - sqrt(dO);
                            if (tO > 0.0 && tO < tEnd)
                            {
                                tEnd = tO; sphereCut = true;
                                if (gapLen > 0.0 && gapStart + gapLen > tEnd) { if (gapStart < tEnd) tEnd = gapStart; gapLen = 0.0; }
                            }
                        }
                    }
                }
                if (modelDepthOn)
                {
                    float iM = tex2Dlod(_OccluderDepth, float4(i.pos.xy * _OccluderDepthParams.xy, 0.0, 0.0)).r;
                    if (iM > 0.0)
                    {
                        float tM = (1.0 / iM) / max(dot(rd, -UNITY_MATRIX_V[2].xyz), 0.05);
                        if (tM > 0.0 && tM < tEnd)
                        {
                            tEnd = tM; modelCut = true;
                            if (gapLen > 0.0 && gapStart + gapLen > tEnd) { if (gapStart < tEnd) tEnd = gapStart; gapLen = 0.0; }
                        }
                    }
                }

                float tScene  = 1e30;
                float depthKm = 0.0;
                bool  nearHit = false;
                if (_UseSceneDepth > 0.5)
                {
                    float rawDepth = SAMPLE_DEPTH_TEXTURE_PROJ(_CameraDepthTexture, UNITY_PROJ_COORD(i.screenPos));
                    float sceneZ   = LinearEyeDepth(rawDepth);
                    float3 camFwd  = -UNITY_MATRIX_V[2].xyz;
                    tScene  = sceneZ / max(dot(rd, camFwd), 0.05);
                    nearHit = rawDepth > 0.0 && rawDepth < 1.0 && sceneZ < _SphereRadius * 0.05;   // empty sky is not an object
                    if (nearHit && tScene < tEnd)
                    {
                        tEnd = tScene;
                        if (gapLen > 0.0 && gapStart + gapLen > tEnd) { if (gapStart < tEnd) tEnd = gapStart; gapLen = 0.0; }
                    }

                    depthKm = nearHit ? min(sceneZ, 1e7) * 0.001 : 0.0;
                }

                bool bodyCut = tPlanet > 0.0 || sphereCut || modelCut;
                if (!nearHit && bodyCut) depthKm = -1.0;

                if (_DebugMode > 6.5 && _DebugMode < 7.5)
                {
                    float3 c = nearHit ? float3(1, 0, 0) : (bodyCut ? float3(0, 1, 0) : float3(0, 0, 1));
                    return outNF(c * 2.0, float3(0, 0, 0), 1.0, depthKm, 0.0);
                }

                if (_DebugMode > 7.5 && _DebugMode < 8.5)
                {
                    float3 c = float3(0, 0, 0);
                    if (_UseSceneDepth > 0.5)
                    {
                        float z = tScene * max(dot(rd, -UNITY_MATRIX_V[2].xyz), 0.05);
                        float l = log10(max(z, 1.0));
                        if      (z >= _ProjectionParams.z * 0.98) c = float3(1, 1, 1);
                        else if (l >= 6.0) c = float3(1, 0, 0);
                        else if (l >= 5.0) c = float3(1, 0.5, 0);
                        else if (l >= 4.0) c = float3(1, 1, 0);
                        else if (l >= 3.0) c = float3(0, 1, 0);
                        else if (l >= 2.0) c = float3(0, 1, 1);
                        else               c = float3(0, 0, 1);
                    }
                    return outNF(c * 2.0, float3(0, 0, 0), 1.0, depthKm, 0.0);
                }

                if (_DebugMode > 8.5 && _DebugMode < 9.5)
                {
                    float3 c = float3(0, 0, 0);
                    if (_OccluderDepthParams.z > 0.5)
                    {
                        float iM = tex2Dlod(_OccluderDepth, float4(i.pos.xy * _OccluderDepthParams.xy, 0.0, 0.0)).r;
                        if (iM <= 0.0) c = float3(0, 0, 0.3);
                        else
                        {
                            float l = log10(max(1.0 / iM, 1.0));
                            if      (l >= 6.0) c = float3(1, 0, 0);
                            else if (l >= 5.0) c = float3(1, 0.5, 0);
                            else if (l >= 4.0) c = float3(1, 1, 0);
                            else if (l >= 3.0) c = float3(0, 1, 0);
                            else if (l >= 2.0) c = float3(0, 1, 1);
                            else               c = float3(0, 0, 1);
                        }
                    }
                    return outNF(c * 2.0, float3(0, 0, 0), 1.0, depthKm, 0.0);
                }

                float tCloud = 1e30;
                {
                    float rCloud = _SphereRadius + max(_CloudTopAlt, 0.0);
                    float bC = dot(ro, rd);
                    float cC = dot(ro, ro) - rCloud * rCloud;
                    float dC = bC * bC - cC;
                    if (dC > 0.0)
                    {
                        float sdC = sqrt(dC);
                        if (dot(ro, ro) > rCloud * rCloud)
                        {
                            float tn = -bC - sdC;
                            if (tn > 0.0) tCloud = tn;
                        }
                        else
                        {
                            float tf = -bC + sdC;
                            tCloud = tf;
                        }
                    }
                    if (_ForceFar > 0.5) tCloud = 0.0;
                }

                float slabChord = 0.0;
                {
                    float rTop  = _SphereRadius + max(_CloudTopAlt, 0.0);
                    float rBase = _SphereRadius + clamp(_CloudBaseAlt, 0.0, max(_CloudTopAlt, 0.0) * 0.9);
                    float thick = max(rTop - rBase, 1e-4 * _SphereRadius);
                    float bS = dot(ro, rd), rrS = dot(ro, ro);
                    float dT = bS * bS - (rrS - rTop * rTop);
                    if (dT > 0.0)
                    {
                        float sT = sqrt(dT);
                        float t0 = max(-bS - sT, 0.0), t1 = -bS + sT;
                        if (t1 > t0)
                        {
                            float Lc = t1 - t0;
                            float dB = bS * bS - (rrS - rBase * rBase);
                            if (dB > 0.0)
                            {
                                float sB = sqrt(dB);
                                float lo = max(max(-bS - sB, 0.0), t0), hi = min(-bS + sB, t1);
                                if (hi > lo) Lc -= hi - lo;
                            }
                            slabChord = Lc / thick;
                        }
                    }
                }

                if (tEnd <= t) discard;

                if (_DebugMode > 1.5 && _DebugMode < 2.5)
                    return outNF(float3(0.0, 0.0, 2.0), float3(0, 0, 0), 1.0, depthKm, 0.0);

                float shell = max(_AltTop - _AltBase, 1e-5);
                float dtMin = max(_StepLength, 0.0001) * _SphereRadius * clamp(_StepNear, 0.05, 1.0);
                float dtMax = max(_StepLength, 0.0001) * _SphereRadius * max(_StepFarMul, 1.0);
                float grow  = max(_StepGrowth, 0.0);
                if (gapLen > 0.0 && gapStart + gapLen >= tEnd) { gapLen = 0.0; if (gapStart < tEnd) tEnd = gapStart; }
                float L = (tEnd - t) - gapLen;
                if (L <= 0.0) discard;

                float segEnd = (gapLen > 0.0) ? gapStart : tEnd;
                float tFar   = gapStart + gapLen;
                bool  farSeg = false;

                float jitter = (_BlueNoiseOn > 0.5)
                             ? tex2Dlod(_BlueNoise, float4(i.pos.xy * (1.0 / 64.0), 0, 0)).r
                             : frac(52.9829189 * frac(dot(i.pos.xy, float2(0.06711056, 0.00583715))));

                jitter = frac(jitter + _TemporalOffset);
                float offset = 0.5 + (jitter - 0.5) * _Jitter;
                float tc = t + offset * clamp(grow * t, dtMin, dtMax);

                float kShell = 0.6 / shell;
                float internalScale = 10.0 / _SphereRadius;
                int   maxN = (int)max(_MaxSteps, 8.0);
                float filt = clamp(_StepFilter, 0.2, 1.5);

                float3 colorNear = float3(0, 0, 0), colorFar = float3(0, 0, 0);

                float  alpha = 0.0, dSum = 0.0, d2Sum = 0.0, tRef = tc;
                float  time  = _AnimTime;
                float  moodN = smoothstep(0.28, 0.72, noise3(float3(time * 0.045, 3.3, 8.1)));

                if (_DebugMode > 5.5 && _DebugMode < 6.5)
                {
                    float maxDens = 0.0, sumAlt = 0.0;
                    int hitCount = 0, nTaken = 0;
                    float tcd = tc, segEndD = segEnd; bool farD = false;
                    [loop]
                    for (int sd = 0; sd < maxN; sd++)
                    {
                        if (tcd >= segEndD)
                        {
                            if (farD || gapLen <= 0.0) break;
                            farD = true; tcd = tFar + (tcd - segEndD); segEndD = tEnd;
                            if (tcd >= segEndD) break;
                        }
                        float dtd = clamp(grow * tcd, dtMin, dtMax);
                        float pxP = max(max(tcd, 1.0) * _PixelAngle, dtd * filt) * internalScale;
                        float3 fld = auroraField(ro + rd * tcd, time, 0.0, pxP, dtd * filt * internalScale);
                        if (fld.x > 0.0001) { maxDens = max(maxDens, fld.x); sumAlt += fld.y; hitCount++; }
                        nTaken++;
                        tcd += dtd;
                    }
                    float avgAlt  = (hitCount > 0) ? (sumAlt / (float)hitCount) : 0.0;
                    float hitFrac = (float)hitCount / (float)max(nTaken, 1);
                    return outNF(float3(saturate(maxDens * 4.0), saturate(avgAlt), saturate(hitFrac * 4.0)), float3(0, 0, 0), 1.0, depthKm, 0.0);
                }

                [loop]
                for (int s = 0; s < maxN; s++)
                {
                    if (tc >= segEnd)
                    {
                        if (farSeg || gapLen <= 0.0) break;
                        farSeg = true; tc = tFar + (tc - segEnd); segEnd = tEnd;
                        if (tc >= segEnd) break;
                    }
                    if (_Look > 0.5)
                    {
                        float  wS;
                        // never thinner than the march can resolve: from far away thin sheets turn into grain otherwise
                        float  pxN = max(tc, 1.0) * max(_PixelAngle, 0.0024) * internalScale;
                        float4 an  = auroraNatural(ro + rd * tc, time, moodN, pxN, wS);
                        an.xyz *= _StormGlow;
                        // small steps inside a sheet, long ones towards the next
                        float  fine = max(max(wS * 0.75 / internalScale, tc * 0.0017), dtMin * 0.25);
                        float  dtn  = clamp(an.w * 0.40 / internalScale, fine, max(shell * 0.16, fine));
                        // looking down, don't step over the thin bright lower edge
                        dtn = min(dtn, shell * 0.045 / max(abs(dot(rd, normalize(ro + rd * tc))), 0.02));
                        dtn *= 0.75 + 0.5 * frac(jitter + s * 0.618);   // breaks up banding, the history buffer averages it out
                        if (wS < 0.0) dtn = an.w / internalScale;
                        float  lum  = max(an.x, max(an.y, an.z));
                        if (lum > 0.0005)
                        {
                            float dn = 1.0;
                            if (_SunCount > 0.0 && _DaylightFade > 0.001)
                            {
                                [unroll]
                                for (int si = 0; si < 8; si++)
                                    if (si < (int)_SunCount && _SunDirs[si].w > 0.001)
                                        dn *= 1.0 - _DaylightFade * _SunDirs[si].w * smoothstep(-0.2, 0.05, dot(normalize(ro + rd * tc), _SunDirs[si].xyz));
                            }
                            float dts = min(dtn, segEnd - tc);
                            float cn  = lum * 0.3333 * dts * kShell * dn * saturate((1.6 - alpha) * 1.6667);
                            float3 addn = an.xyz * (dts * kShell * dn * saturate((1.6 - alpha) * 1.6667));
                            if (tc < tCloud || _FarSplit < 0.5) colorNear += addn; else colorFar += addn;
                            alpha += cn;
                            float dR = tc - tRef;
                            dSum += cn * dR; d2Sum += cn * dR * dR;
                            if (alpha >= 1.6) break;
                        }
                        tc += dtn;
                        continue;
                    }

                    float  dtc = clamp(grow * tc, dtMin, dtMax);
                    float3 p   = ro + rd * tc;

                    float detail = _DetailStrength * (1.0 - smoothstep(3.0, 12.0, tc * internalScale));

                    float stepI = dtc * filt * internalScale;
                    float pxI   = max(max(tc, 1.0) * _PixelAngle * internalScale, stepI);
                    float3 fld  = auroraField(p, time, detail, pxI, stepI);
                    if (fld.x > 0.001)
                    {

                        float dayAtten = 1.0;
                        if (_SunCount > 0.0 && _DaylightFade > 0.001)
                        {
                            [unroll]
                            for (int starIndex = 0; starIndex < 8; starIndex++)
                            {
                                if (starIndex < (int)_SunCount)
                                {
                                    float4 sun = _SunDirs[starIndex];
                                    if (sun.w > 0.001)
                                        dayAtten *= 1.0 - _DaylightFade * sun.w * smoothstep(-0.2, 0.05, dot(normalize(p), sun.xyz));
                                }
                            }
                        }

                        float knee = saturate((1.6 - alpha) * 1.6667);
                        float contribution = fld.x * dtc * kShell * dayAtten * knee;
                        float3 add = auroraColor(fld.y) * contribution;
                        if (tc < tCloud || _FarSplit < 0.5) colorNear += add; else colorFar += add;
                        alpha += contribution;
                        float dRef = tc - tRef;
                        dSum  += contribution * dRef;
                        d2Sum += contribution * dRef * dRef;
                        if (alpha >= 1.6) break;
                    }
                    else if (fld.z > 0.0)
                    {

                        float room = farSeg ? 1e30 : (segEnd - tc);
                        float skip = min(fld.z, room);
                        if (skip > dtc) tc += skip - dtc + offset * dtc;
                    }
                    tc += dtc;
                }

                float dMean   = (alpha > 1e-6) ? dSum / alpha : 0.0;
                float tMean   = (alpha > 1e-6) ? tRef + dMean : 0.0;
                float tSpread = (alpha > 1e-6) ? sqrt(max(d2Sum / alpha - dMean * dMean, 0.0)) : 0.0;
                return outNF(colorNear * _Brightness, colorFar * _Brightness, slabChord, depthKm, tMean, tSpread);
            }
        ENDCG

        Pass
        {
            ZTest Always
            CGPROGRAM
            #pragma vertex   vert
            #pragma fragment frag
            #pragma target   4.0
            ENDCG
        }
    }
}
