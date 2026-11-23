Shader "Custom/ParallaxFogPlane"
{
    Properties
    {
        [Header(Fog Color)]
        _ColorLow ("Color (dense / low)", Color) = (0.62, 0.68, 0.72, 1)
        _ColorHigh ("Color (thin / high)", Color) = (0.80, 0.85, 0.90, 1)
        _LayerColorSpread ("Back Layers Lean Toward High Color", Range(0, 1)) = 0.5
        _LightInfluence ("Main Light Tint", Range(0, 1)) = 0.5
        [HDR] _ScatterColor ("Sun Scatter Color", Color) = (1.0, 0.9, 0.7, 1)
        _SunScatter ("Sun Scatter Amount", Range(0, 3)) = 0.5
        _SunScatterPower ("Sun Scatter Tightness", Range(1, 16)) = 4

        [Header(Density)]
        _Density ("Overall Density", Range(0, 3)) = 1.2
        _MaxOpacity ("Max Opacity", Range(0, 1)) = 0.9
        _Coverage ("Coverage (how much of the plane has fog)", Range(0, 1)) = 0.65
        _Softness ("Wisp Softness", Range(0.05, 1)) = 0.5
        _Contrast ("Wisp Contrast", Range(0.3, 4)) = 1
        _BaseFog ("Base Haze (always-on thin fog)", Range(0, 1)) = 0.12

        [Header(Layer 1 Front)]
        _L1Size ("Wisp Size (m)", Range(0.5, 60)) = 6
        _L1Speed ("Drift (X, Y in m/s)", Vector) = (0.25, 0.02, 0, 0)
        _L1Depth ("Parallax Depth (m)", Range(0, 15)) = 0.5
        _L1Strength ("Strength", Range(0, 1)) = 0.6

        [Header(Layer 2 Middle)]
        _L2Size ("Wisp Size (m)", Range(0.5, 60)) = 11
        _L2Speed ("Drift (X, Y in m/s)", Vector) = (0.15, 0.0, 0, 0)
        _L2Depth ("Parallax Depth (m)", Range(0, 15)) = 2.5
        _L2Strength ("Strength", Range(0, 1)) = 0.7

        [Header(Layer 3 Back)]
        _L3Size ("Wisp Size (m)", Range(0.5, 60)) = 20
        _L3Speed ("Drift (X, Y in m/s)", Vector) = (0.08, 0.0, 0, 0)
        _L3Depth ("Parallax Depth (m)", Range(0, 15)) = 6
        _L3Strength ("Strength", Range(0, 1)) = 0.8

        [Header(Parallax)]
        _ParallaxStrength ("Parallax Multiplier", Range(0, 3)) = 1
        _MaxParallax ("Max Parallax Angle (tangent)", Range(0.2, 5)) = 2.5

        [Header(Noise Shape)]
        [Toggle(_USE_NOISE_TEX)] _UseNoiseTex ("Use Noise Texture Instead Of Procedural", Float) = 0
        _NoiseTex ("Noise Texture (R channel, set Wrap Mode = Repeat)", 2D) = "gray" {}
        _Detail ("Fine Detail", Range(0, 1)) = 0.5
        _Warp ("Swirl (domain warp)", Range(0, 2)) = 0.6
        _Wobble ("Gentle Wobble (m)", Range(0, 2)) = 0.25
        _WobbleSpeed ("Wobble Speed", Range(0, 3)) = 0.4
        _Seed ("Pattern Offset (XY)", Vector) = (0, 0, 0, 0)
        _TimeScale ("Time Scale", Range(0, 3)) = 1

        [Header(Plane Size and Edges)]
        _PlaneSize ("Plane Size (Width, Height in m)", Vector) = (30, 6, 0, 0)
        [Toggle] _FlipV ("Flip Vertical (if fog is upside down)", Float) = 0
        _SideFade ("Side Fade (m)", Range(0, 200)) = 3
        _TopFade ("Top Fade (m)", Range(0, 512)) = 2.5
        _TopBreakup ("Top Edge Wispiness (m)", Range(0, 30)) = 1.2
        _BottomFade ("Bottom Fade (m)", Range(0, 128)) = 0

        [Header(Height Profile)]
        _GroundBias ("Denser Near Bottom", Range(0, 1)) = 0.5
        _HeightPower ("Height Falloff Power", Range(0.2, 6)) = 1.5

        [Header(Camera and Surface Fades)]
        _NearFadeStart ("Near Fade Start (m)", Range(0, 20)) = 1.5
        _NearFadeEnd ("Near Fade End (m)", Range(0.1, 40)) = 5
        _FarFadeStart ("Far Fade Start (m)", Range(0, 5000)) = 300
        _FarFadeEnd ("Far Fade End (m)", Range(1, 6000)) = 400
        _GrazingFade ("Grazing Angle Fade", Range(0, 1)) = 0.25
        _DepthFadeDistance ("Ground / Geometry Soft Edge (m, 0 = off)", Range(0, 5)) = 0.3

        [Header(PSX Style)]
        _PixelSize ("Pixel Size (m, 0 = smooth)", Range(0, 1)) = 0
        _AlphaSteps ("Opacity Steps (0 = smooth)", Range(0, 16)) = 0
        _ColorSteps ("Color Steps (0 = smooth)", Range(0, 32)) = 0
        _DitherStrength ("Dither Strength", Range(0, 1)) = 0
        _DitherScale ("Dither Pixel Size", Range(1, 8)) = 2

        [Header(Rendering)]
        [Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 0
        [Enum(UnityEngine.Rendering.CompareFunction)] _ZTest ("ZTest", Float) = 4
    }

    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Transparent" "Queue"="Transparent" "IgnoreProjector"="True" }
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off
        ZTest [_ZTest]
        Cull [_Cull]

        Pass
        {
            Name "ParallaxFogForward"
            Tags { "LightMode"="UniversalForward" }

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5
            #pragma shader_feature_local_fragment _USE_NOISE_TEX

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"

            TEXTURE2D(_NoiseTex); SAMPLER(sampler_NoiseTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _NoiseTex_ST;

                float4 _ColorLow, _ColorHigh;
                float _LayerColorSpread, _LightInfluence;
                float4 _ScatterColor;
                float _SunScatter, _SunScatterPower;

                float _Density, _MaxOpacity, _Coverage, _Softness, _Contrast, _BaseFog;

                float _L1Size, _L1Depth, _L1Strength;
                float4 _L1Speed;
                float _L2Size, _L2Depth, _L2Strength;
                float4 _L2Speed;
                float _L3Size, _L3Depth, _L3Strength;
                float4 _L3Speed;

                float _ParallaxStrength, _MaxParallax;

                float _Detail, _Warp, _Wobble, _WobbleSpeed, _TimeScale;
                float4 _Seed;

                float4 _PlaneSize;
                float _FlipV, _SideFade, _TopFade, _TopBreakup, _BottomFade;
                float _GroundBias, _HeightPower;

                float _NearFadeStart, _NearFadeEnd, _FarFadeStart, _FarFadeEnd;
                float _GrazingFade, _DepthFadeDistance;

                float _PixelSize, _AlphaSteps, _ColorSteps, _DitherStrength, _DitherScale;
            CBUFFER_END

            static const float kBayer4[16] =
            {
                 0.0,  8.0,  2.0, 10.0,
                12.0,  4.0, 14.0,  6.0,
                 3.0, 11.0,  1.0,  9.0,
                15.0,  7.0, 13.0,  5.0
            };

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS   : NORMAL;
                float4 tangentOS  : TANGENT;
                float2 uv         : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv         : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                float3 normalWS   : TEXCOORD2;
                float4 tangentWS  : TEXCOORD3;
                float4 screenPos  : TEXCOORD4;
            };

            // ---------- Noise ----------
            float Hash21(float2 p)
            {
                p = frac(p * float2(123.34, 456.21));
                p += dot(p, p + 45.32);
                return frac(p.x * p.y);
            }

            float ValueNoise(float2 p)
            {
                float2 i = floor(p);
                float2 f = frac(p);
                f = f * f * (3.0 - 2.0 * f);
                float a = Hash21(i);
                float b = Hash21(i + float2(1, 0));
                float c = Hash21(i + float2(0, 1));
                float d = Hash21(i + float2(1, 1));
                return lerp(lerp(a, b, f.x), lerp(c, d, f.x), f.y);
            }

            // Three octaves, ~0..1. Procedural by default, texture based if enabled (cheaper).
            float FogNoise(float2 c)
            {
            #if defined(_USE_NOISE_TEX)
                float a = SAMPLE_TEXTURE2D(_NoiseTex, sampler_NoiseTex, c).r;
                float b = SAMPLE_TEXTURE2D(_NoiseTex, sampler_NoiseTex, c * 2.03 + 0.37).r;
                float d = SAMPLE_TEXTURE2D(_NoiseTex, sampler_NoiseTex, c * 4.11 + 0.71).r;
            #else
                float a = ValueNoise(c);
                float b = ValueNoise(c * 2.03 + 17.1);
                float d = ValueNoise(c * 4.11 + 31.7);
            #endif
                float w2 = 0.5 * _Detail;
                float w3 = 0.25 * _Detail;
                return (a + b * w2 + d * w3) / (1.0 + w2 + w3);
            }

            // One fog layer. p = position on the plane in meters.
            float FogLayer(float2 p, float time, float size, float2 speed, float depth,
                           float strength, float2 parallaxDir, float layerId)
            {
                // Parallax: deeper layers shift with the view angle
                float2 q = p - parallaxDir * depth * _ParallaxStrength;

                // Wind drift
                q += speed * time;

                // Gentle wobble
                q += float2(sin(q.y * 0.7 + time * _WobbleSpeed + layerId * 2.1),
                            cos(q.x * 0.6 - time * _WobbleSpeed * 0.8 + layerId * 3.7)) * _Wobble;

                // Per-layer pattern offset so layers never line up
                q += _Seed.xy + float2(layerId * 37.1, layerId * 11.3);

                // PSX: chunky world-space pixels
                if (_PixelSize > 0.0001)
                    q = floor(q / _PixelSize) * _PixelSize;

                float2 c = q / max(size, 0.01);

                // Swirl
                float2 w = float2(ValueNoise(c * 0.8 + 3.1 + time * 0.02),
                                  ValueNoise(c * 0.8 + 9.7 - time * 0.02)) - 0.5;
                c += w * _Warp;

                float n = FogNoise(c);
                float thr = 1.0 - _Coverage;
                float d = saturate((n - thr) / max(_Softness, 0.01));
                d = pow(d, _Contrast);
                return d * strength;
            }

            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                VertexPositionInputs vp = GetVertexPositionInputs(IN.positionOS.xyz);
                VertexNormalInputs vn = GetVertexNormalInputs(IN.normalOS, IN.tangentOS);
                OUT.positionCS = vp.positionCS;
                OUT.positionWS = vp.positionWS;
                OUT.normalWS = vn.normalWS;
                OUT.tangentWS = float4(vn.tangentWS, IN.tangentOS.w * GetOddNegativeScale());
                OUT.uv = IN.uv;
                OUT.screenPos = ComputeScreenPos(vp.positionCS);
                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                float time = _Time.y * _TimeScale;

                float2 uv = IN.uv;
                uv.y = lerp(uv.y, 1.0 - uv.y, _FlipV);

                float W = max(_PlaneSize.x, 0.01);
                float H = max(_PlaneSize.y, 0.01);
                float2 p = uv * float2(W, H);   // position on the plane in meters

                // ----- Tangent frame and view direction -----
                float3 nWS = normalize(IN.normalWS);
                float3 tWS = normalize(IN.tangentWS.xyz);
                float3 bWS = cross(nWS, tWS) * IN.tangentWS.w;
                float3 vWS = GetWorldSpaceNormalizeViewDir(IN.positionWS);
                float3 vTS = float3(dot(vWS, tWS), dot(vWS, bWS), dot(vWS, nWS));

                float2 pd = vTS.xy / max(abs(vTS.z), 0.2);
                pd.y *= lerp(1.0, -1.0, _FlipV);
                float pl = length(pd);
                pd *= min(1.0, _MaxParallax / max(pl, 1e-4));

                // ----- Three fog layers -----
                float d1 = FogLayer(p, time, _L1Size, _L1Speed.xy, _L1Depth, _L1Strength, pd, 0.0);
                float d2 = FogLayer(p, time, _L2Size, _L2Speed.xy, _L2Depth, _L2Strength, pd, 1.0);
                float d3 = FogLayer(p, time, _L3Size, _L3Speed.xy, _L3Depth, _L3Strength, pd, 2.0);

                // Stack like overlapping translucent sheets
                float total = 1.0 - (1.0 - d1) * (1.0 - d2) * (1.0 - d3);
                total = saturate(total + _BaseFog * (1.0 - total));

                // ----- Height profile -----
                float h = uv.y * H;
                float x = uv.x * W;

                float gradient = pow(saturate(1.0 - uv.y), _HeightPower);
                float heightMul = lerp(1.0, gradient, _GroundBias);

                float topNoise = (ValueNoise(float2(x * 0.25 + time * 0.05, 0.5)) - 0.5) * _TopBreakup;
                float hTop = h + topNoise;
                float topFade = _TopFade <= 0.001 ? 1.0 : 1.0 - smoothstep(H - _TopFade, H, hTop);
                float bottomFade = _BottomFade <= 0.001 ? 1.0 : smoothstep(0.0, _BottomFade, h);
                float sideFade = _SideFade <= 0.001 ? 1.0: smoothstep(0.0, _SideFade, x) * (1.0 - smoothstep(W - _SideFade, W, x));

                // ----- Color: per layer, paler toward the back, thinner toward the top -----
                float heightT = saturate(uv.y);
                float3 c1 = lerp(_ColorLow.rgb, _ColorHigh.rgb, saturate(heightT));
                float3 c2 = lerp(_ColorLow.rgb, _ColorHigh.rgb, saturate(heightT + _LayerColorSpread * 0.5));
                float3 c3 = lerp(_ColorLow.rgb, _ColorHigh.rgb, saturate(heightT + _LayerColorSpread * 1.0));
                float3 col = (c1 * d1 + c2 * d2 + c3 * d3) / max(d1 + d2 + d3, 1e-4);
                col = lerp(c2, col, saturate((d1 + d2 + d3) * 4.0)); // avoid flicker where there is almost no fog

                // ----- Light: tint and forward scattering toward the sun -----
                Light mainLight = GetMainLight();
                float3 lightTint = lerp(float3(1, 1, 1), saturate(mainLight.color), _LightInfluence);
                col *= lightTint;
                float scatter = pow(saturate(dot(-vWS, mainLight.direction)), _SunScatterPower) * _SunScatter;
                col += _ScatterColor.rgb * mainLight.color * scatter * total;

                // ----- Alpha -----
                float alpha = saturate(total * heightMul * _Density) * topFade * bottomFade * sideFade;
                alpha = min(alpha, _MaxOpacity);

                // Camera distance fades
                float camDist = distance(_WorldSpaceCameraPos, IN.positionWS);
                float nearFade = smoothstep(_NearFadeStart, max(_NearFadeEnd, _NearFadeStart + 0.01), camDist);
                float farFade = 1.0 - smoothstep(_FarFadeStart, max(_FarFadeEnd, _FarFadeStart + 0.01), camDist);

                // Grazing angle fade so the plane edge-on does not show as a hard strip
                float ang = abs(dot(nWS, vWS));
                float grazing = _GrazingFade <= 0.001 ? 1.0 : smoothstep(0.0, _GrazingFade, ang);

                // Soft intersection with ground / geometry
                float depthFade = 1.0;
                if (_DepthFadeDistance > 0.0001)
                {
                    float2 screenUV = IN.screenPos.xy / IN.screenPos.w;
                    float sceneLinear = LinearEyeDepth(SampleSceneDepth(screenUV), _ZBufferParams);
                    depthFade = saturate((sceneLinear - IN.screenPos.w) / _DepthFadeDistance);
                }

                alpha *= nearFade * farFade * grazing * depthFade;

                // ----- PSX style -----
                if (_AlphaSteps > 0.5)
                    alpha = floor(alpha * _AlphaSteps + 0.5) / _AlphaSteps;

                if (_DitherStrength > 0.001)
                {
                    float2 pix = floor(IN.positionCS.xy / max(_DitherScale, 1.0));
                    int idx = (((int)pix.y) & 3) * 4 + (((int)pix.x) & 3);
                    float thr = (kBayer4[idx] + 0.5) / 16.0;
                    float dithered = step(thr * _MaxOpacity, alpha) * _MaxOpacity;
                    alpha = lerp(alpha, dithered, _DitherStrength);
                }

                if (_ColorSteps > 0.5)
                    col = floor(col * _ColorSteps + 0.5) / _ColorSteps;

                return half4(col, alpha);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
