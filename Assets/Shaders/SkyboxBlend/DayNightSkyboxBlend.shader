Shader "Custom/DayNightSkyboxBlend"
{
    Properties
    {
        _Blend ("Day Night Blend", Range(0,1)) = 0

        _Rotation ("Rotation", Range(0,360)) = 0

        [NoScaleOffset] _DayFrontTex ("Day Front", 2D) = "grey" {}
        [NoScaleOffset] _DayBackTex  ("Day Back", 2D) = "grey" {}
        [NoScaleOffset] _DayLeftTex  ("Day Left", 2D) = "grey" {}
        [NoScaleOffset] _DayRightTex ("Day Right", 2D) = "grey" {}
        [NoScaleOffset] _DayUpTex    ("Day Up", 2D) = "grey" {}
        [NoScaleOffset] _DayDownTex  ("Day Down", 2D) = "grey" {}

        [NoScaleOffset] _NightFrontTex ("Night Front", 2D) = "grey" {}
        [NoScaleOffset] _NightBackTex  ("Night Back", 2D) = "grey" {}
        [NoScaleOffset] _NightLeftTex  ("Night Left", 2D) = "grey" {}
        [NoScaleOffset] _NightRightTex ("Night Right", 2D) = "grey" {}
        [NoScaleOffset] _NightUpTex    ("Night Up", 2D) = "grey" {}
        [NoScaleOffset] _NightDownTex  ("Night Down", 2D) = "grey" {}

        _DayTint ("Day Tint", Color) = (0.5,0.5,0.5,0.5)
        _NightTint ("Night Tint", Color) = (0.5,0.5,0.5,0.5)

        _DayExposure ("Day Exposure", Float) = 1
        _NightExposure ("Night Exposure", Float) = 1
    }

    SubShader
    {
        Tags
        {
            "Queue"="Background"
            "RenderType"="Background"
            "PreviewType"="Skybox"
        }

        Cull Off
        ZWrite Off

        CGINCLUDE

        #include "UnityCG.cginc"

        half _Blend;
        float _Rotation;

        half4 _DayTint;
        half4 _NightTint;

        half _DayExposure;
        half _NightExposure;

        half4 _DayFrontHDR;
        half4 _DayBackHDR;
        half4 _DayLeftHDR;
        half4 _DayRightHDR;
        half4 _DayUpHDR;
        half4 _DayDownHDR;

        half4 _NightFrontHDR;
        half4 _NightBackHDR;
        half4 _NightLeftHDR;
        half4 _NightRightHDR;
        half4 _NightUpHDR;
        half4 _NightDownHDR;

        struct appdata
        {
            float4 vertex : POSITION;
            float2 uv : TEXCOORD0;
        };

        struct v2f
        {
            float4 vertex : SV_POSITION;
            float2 uv : TEXCOORD0;
        };

        float3 RotateY(float3 vertex, float degrees)
        {
            float angle = degrees * UNITY_PI / 180.0;

            float s, c;
            sincos(angle, s, c);

            float2x2 rotationMatrix =float2x2(c, -s, s, c);

            float2 rotated =mul(rotationMatrix, vertex.xz);

            return float3(rotated.x, vertex.y, rotated.y);
        }

        v2f vert(appdata v)
        {
            v2f o;

            float3 rotated = RotateY(v.vertex.xyz, _Rotation);

            o.vertex = UnityObjectToClipPos(rotated);
            o.uv = v.uv;

            return o;
        }

        half3 DecodeSky(half4 raw,half4 hdr,half3 tint,half exposure)
        {
            half3 color = DecodeHDR(raw, hdr);

            color *= tint;
            color *= unity_ColorSpaceDouble.rgb;
            color *= exposure;

            return color;
        }

        half4 BlendSky(half3 dayColor,half3 nightColor)
        {
            half3 finalColor = lerp(dayColor,nightColor,_Blend);

            return half4(finalColor, 1);
        }

        ENDCG

        // Front +Z
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            sampler2D _DayFrontTex;
            sampler2D _NightFrontTex;

            half4 frag(v2f i) : SV_Target
            {
                half3 d = DecodeSky(tex2D(_DayFrontTex, i.uv),_DayFrontHDR,_DayTint.rgb,_DayExposure);

                half3 n = DecodeSky(tex2D(_NightFrontTex, i.uv),_NightFrontHDR,_NightTint.rgb,_NightExposure);

                return BlendSky(d, n);
            }
            ENDCG
        }

        // Back -Z
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            sampler2D _DayBackTex;
            sampler2D _NightBackTex;

            half4 frag(v2f i) : SV_Target
            {
                half3 d = DecodeSky(tex2D(_DayBackTex, i.uv),_DayBackHDR,_DayTint.rgb,_DayExposure);

                half3 n = DecodeSky(tex2D(_NightBackTex, i.uv),_NightBackHDR,_NightTint.rgb,_NightExposure);

                return BlendSky(d, n);
            }
            ENDCG
        }

        // Left +X
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            sampler2D _DayLeftTex;
            sampler2D _NightLeftTex;

            half4 frag(v2f i) : SV_Target
            {
                half3 d = DecodeSky(tex2D(_DayLeftTex, i.uv),_DayLeftHDR,_DayTint.rgb,_DayExposure);

                half3 n = DecodeSky(tex2D(_NightLeftTex, i.uv),_NightLeftHDR,_NightTint.rgb,_NightExposure);

                return BlendSky(d, n);
            }
            ENDCG
        }

        // Right -X
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            sampler2D _DayRightTex;
            sampler2D _NightRightTex;

            half4 frag(v2f i) : SV_Target
            {
                half3 d = DecodeSky(tex2D(_DayRightTex, i.uv),_DayRightHDR,_DayTint.rgb,_DayExposure);

                half3 n = DecodeSky(tex2D(_NightRightTex, i.uv),_NightRightHDR,_NightTint.rgb,_NightExposure);

                return BlendSky(d, n);
            }
            ENDCG
        }

        // Up +Y
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            sampler2D _DayUpTex;
            sampler2D _NightUpTex;

            half4 frag(v2f i) : SV_Target
            {
                half3 d = DecodeSky(tex2D(_DayUpTex, i.uv),_DayUpHDR,_DayTint.rgb,_DayExposure);

                half3 n = DecodeSky(tex2D(_NightUpTex, i.uv),_NightUpHDR,_NightTint.rgb,_NightExposure);

                return BlendSky(d, n);
            }
            ENDCG
        }

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            sampler2D _DayDownTex;
            sampler2D _NightDownTex;

            half4 frag(v2f i) : SV_Target
            {
                half3 d = DecodeSky(tex2D(_DayDownTex, i.uv),_DayDownHDR,_DayTint.rgb,_DayExposure);

                half3 n = DecodeSky(tex2D(_NightDownTex, i.uv),_NightDownHDR,_NightTint.rgb,_NightExposure);

                return BlendSky(d, n);
            }
            ENDCG
        }
    }

    FallBack Off
}
