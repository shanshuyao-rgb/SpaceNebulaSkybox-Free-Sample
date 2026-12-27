// Space Nebula Skybox (free sample) - panoramic (equirectangular) skybox shader.
// SubShader 1: Universal Render Pipeline. SubShader 2: Built-in Render Pipeline.
// HDRP: use the panorama textures with an HDRI Sky volume (see the documentation PDF).
Shader "SpaceNebula Free/Skybox Panoramic"
{
    Properties
    {
        _Tint ("Tint Color", Color) = (0.5, 0.5, 0.5, 0.5)
        [Gamma] _Exposure ("Exposure", Range(0, 8)) = 1.0
        _Rotation ("Rotation", Range(0, 360)) = 0
        [NoScaleOffset] _MainTex ("Panorama (HDR)", 2D) = "grey" {}
    }

    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox" }
        Cull Off ZWrite Off

        Pass
        {
            Name "SkyboxURP"
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);
            CBUFFER_START(UnityPerMaterial)
                half4 _Tint;
                half _Exposure;
                float _Rotation;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; float3 dir : TEXCOORD0; UNITY_VERTEX_OUTPUT_STEREO };

            float3 RotateY(float3 v, float deg)
            {
                float a = deg * PI / 180.0;
                float s = sin(a), c = cos(a);
                return float3(c * v.x - s * v.z, v.y, s * v.x + c * v.z);
            }

            Varyings vert(Attributes i)
            {
                Varyings o;
                UNITY_SETUP_INSTANCE_ID(i);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                float3 p = RotateY(i.positionOS.xyz, _Rotation);
                o.positionCS = TransformObjectToHClip(p);
                o.dir = i.positionOS.xyz;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float3 d = normalize(i.dir);
                // same mapping as Unity's built-in Skybox/Panoramic (latitude-longitude)
                float2 uv = float2(0.5 - atan2(d.z, d.x) / (2.0 * PI), 1.0 - acos(clamp(d.y, -1.0, 1.0)) / PI);
                half3 c = SAMPLE_TEXTURE2D_LOD(_MainTex, sampler_MainTex, uv, 0).rgb;
                #if defined(UNITY_COLORSPACE_GAMMA)
                const half colorSpaceDouble = 2.0;
                #else
                const half colorSpaceDouble = 4.59479380; // same as unity_ColorSpaceDouble in linear space
                #endif
                c = c * _Tint.rgb * colorSpaceDouble * _Exposure;
                return half4(c, 1);
            }
            ENDHLSL
        }
    }

    SubShader
    {
        Tags { "Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox" }
        Cull Off ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            half4 _MainTex_HDR;
            half4 _Tint;
            half _Exposure;
            float _Rotation;

            struct appdata { float4 vertex : POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct v2f { float4 pos : SV_POSITION; float3 dir : TEXCOORD0; UNITY_VERTEX_OUTPUT_STEREO };

            float3 RotateY(float3 v, float deg)
            {
                float a = deg * UNITY_PI / 180.0;
                float s = sin(a), c = cos(a);
                return float3(c * v.x - s * v.z, v.y, s * v.x + c * v.z);
            }

            v2f vert(appdata v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.pos = UnityObjectToClipPos(RotateY(v.vertex.xyz, _Rotation));
                o.dir = v.vertex.xyz;
                return o;
            }

            half4 frag(v2f i) : SV_Target
            {
                float3 d = normalize(i.dir);
                float2 uv = float2(0.5 - atan2(d.z, d.x) / (2.0 * UNITY_PI), 1.0 - acos(clamp(d.y, -1.0, 1.0)) / UNITY_PI);
                half4 tex = tex2Dlod(_MainTex, float4(uv, 0, 0));
                half3 c = DecodeHDR(tex, _MainTex_HDR);
                c = c * _Tint.rgb * unity_ColorSpaceDouble.rgb * _Exposure;
                return half4(c, 1);
            }
            ENDCG
        }
    }

    Fallback Off
}
