// Generated from probe_debug.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 2b2e063a8ab0124b
// glsl-fnv1a64: e93fe8d06869caa2

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _271
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float4 _m9;
    float4 _m10;
    float4 _m11;
    float4 _m12;
    float4 _m13;
    float4x4 _m14[4];
    float4x4 _m15[8];
    float4 _m16;
    float4 _m17;
    float4 _m18;
    float4 _m19;
    float4 _m20;
    float4 _m21;
    float4 _m22;
    float4 _m23;
    float4 _m24;
    float4 _m25;
    float4 _m26[8];
    float4 _m27[4];
    float4 _m28[4];
    float4 _m29;
    float4x4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float4 _m34;
};

struct _1269
{
    uint4 _m0[1];
};

struct fragment_main_out
{
    float4 m_3284 [[color(0)]];
    float2 m_3291 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2852 [[user(locn0)]];
    float3 m_2227 [[user(locn1)]];
    float4 m_3224 [[user(locn3)]];
    float4 m_3292 [[user(locn6)]];
    float4 m_3293 [[user(locn7)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _271& _273 [[buffer(15)]], const device _1269& _1271 [[buffer(21)]])
{
    fragment_main_out out = {};
    float3 _3216 = fast::normalize(in.m_2227);
    float3 _5420;
    if (in.m_3224.x < 0.5)
    {
        int _3235 = int(in.m_3224.y + 0.5);
        int _4308 = int(((device uint*)&_1271._m0[_3235 + 6])[0u]);
        float3 _3244 = reflect(-fast::normalize(_273._m6.xyz - in.m_2852), _3216);
        float2 _4446 = (float2((precise::atan2(dot(as_type<float4>(_1271._m0[_3235]).xyz, _3244), -dot(as_type<float4>(_1271._m0[_3235 + 2]).xyz, _3244)) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(dot(as_type<float4>(_1271._m0[_3235 + 1]).xyz, _3244), -1.0, 1.0)) * 0.3183098733425140380859375) * float2(256.0, 128.0)) - float2(0.5);
        float2 _4448 = floor(_4446);
        float2 _4451 = _4446 - _4448;
        int _4454 = int(_4448.x);
        int _4457 = int(_4448.y);
        int _5392;
        if (_4454 < 0)
        {
            _5392 = _4454 + 256;
        }
        else
        {
            _5392 = _4454;
        }
        int _5393;
        if (_5392 >= 256)
        {
            _5393 = _5392 - 256;
        }
        else
        {
            _5393 = _5392;
        }
        int _4477 = _5393 + 1;
        int _5433 = (_4477 == 256) ? 0 : _4477;
        int _4545 = _4308 + (max(_4457, 0) * 256);
        int _4547 = _4545 + _5393;
        int _4549 = _4547 >> 1;
        uint2 _5399;
        if ((_4547 & 1) == 0)
        {
            _5399 = _1271._m0[_4549].xy;
        }
        else
        {
            _5399 = _1271._m0[_4549].zw;
        }
        int _4585 = _4545 + _5433;
        int _4587 = _4585 >> 1;
        uint2 _5401;
        if ((_4585 & 1) == 0)
        {
            _5401 = _1271._m0[_4587].xy;
        }
        else
        {
            _5401 = _1271._m0[_4587].zw;
        }
        int _4621 = _4308 + (min((_4457 + 1), 127) * 256);
        int _4623 = _4621 + _5393;
        int _4625 = _4623 >> 1;
        uint2 _5404;
        if ((_4623 & 1) == 0)
        {
            _5404 = _1271._m0[_4625].xy;
        }
        else
        {
            _5404 = _1271._m0[_4625].zw;
        }
        int _4661 = _4621 + _5433;
        int _4663 = _4661 >> 1;
        uint2 _5405;
        if ((_4661 & 1) == 0)
        {
            _5405 = _1271._m0[_4663].xy;
        }
        else
        {
            _5405 = _1271._m0[_4663].zw;
        }
        float3 _4523 = float3(_4451.x);
        _5420 = mix(mix(float3(float2(as_type<half2>(_5399.x)), float2(as_type<half2>(_5399.y)).x), float3(float2(as_type<half2>(_5401.x)), float2(as_type<half2>(_5401.y)).x), _4523), mix(float3(float2(as_type<half2>(_5404.x)), float2(as_type<half2>(_5404.y)).x), float3(float2(as_type<half2>(_5405.x)), float2(as_type<half2>(_5405.y)).x), _4523), float3(_4451.y));
    }
    else
    {
        int _3258 = int(in.m_3224.y + 0.5);
        int _4977 = _3258 + 3;
        float3 _5391;
        if (float2(as_type<half2>(((device uint*)&_1271._m0[_4977])[1u])).y > 0.5)
        {
            int _3268 = int(in.m_3224.z + 0.5);
            float _4992 = dot(as_type<float4>(_1271._m0[_3268]).xyz, _3216);
            float _4998 = dot(as_type<float4>(_1271._m0[_3268 + 1]).xyz, _3216);
            float _5004 = dot(as_type<float4>(_1271._m0[_3268 + 2]).xyz, _3216);
            float _5040 = 1.09254801273345947265625 * _4992;
            int _5104 = _3258 + 1;
            int _5108 = _3258 + 2;
            float2 _5120 = float2(as_type<half2>(_1271._m0[_3258].y));
            float2 _5129 = float2(as_type<half2>(_1271._m0[_5104].x));
            float2 _5138 = float2(as_type<half2>(_1271._m0[_5104].w));
            float2 _5147 = float2(as_type<half2>(_1271._m0[_5108].z));
            float3 _5225 = ((((((float3(float2(as_type<half2>(_1271._m0[_3258].x)), _5120.x) * 0.2820949852466583251953125) + (float3(_5120.y, float2(as_type<half2>(_1271._m0[_3258].z))) * (0.48860299587249755859375 * _4998))) + (float3(float2(as_type<half2>(_1271._m0[_3258].w)), _5129.x) * (0.48860299587249755859375 * _5004))) + (float3(_5129.y, float2(as_type<half2>(_1271._m0[_5104].y))) * (0.48860299587249755859375 * _4992))) + (float3(float2(as_type<half2>(_1271._m0[_5104].z)), _5138.x) * (_5040 * _4998))) + (float3(_5138.y, float2(as_type<half2>(_1271._m0[_5108].x))) * ((1.09254801273345947265625 * _4998) * _5004))) + (float3(float2(as_type<half2>(_1271._m0[_5108].y)), _5147.x) * (0.3153919875621795654296875 * (((3.0 * _5004) * _5004) - 1.0)));
            _5391 = fast::max((_5225 + (float3(_5147.y, float2(as_type<half2>(_1271._m0[_5108].w))) * (_5040 * _5004))) + (float3(float2(as_type<half2>(_1271._m0[_4977].x)), float2(as_type<half2>(_1271._m0[_4977].y)).x) * (0.546274006366729736328125 * ((_4992 * _4992) - (_4998 * _4998)))), float3(0.0));
        }
        else
        {
            _5391 = float3(0.60000002384185791015625, 0.0, 0.0);
        }
        _5420 = _5391;
    }
    out.m_3284 = float4(_5420, 1.0);
    float2 _5421;
    do
    {
        if (in.m_3293.w <= 0.0)
        {
            _5421 = float2(0.0);
            break;
        }
        _5421 = ((in.m_3293.xy / float2(in.m_3293.w)) - (in.m_3292.xy / float2(in.m_3292.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3291 = _5421;
    return out;
}

