// Generated from probe_debug.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: e78f5686f13c9d45
// glsl-fnv1a64: 3a90dad3ace297af

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _305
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

struct _1731
{
    uint4 _m0[1];
};

struct fragment_main_out
{
    float4 m_3741 [[color(0)]];
    float2 m_3748 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3310 [[user(locn0)]];
    float3 m_2687 [[user(locn1)]];
    float4 m_3681 [[user(locn3)]];
    float4 m_3749 [[user(locn6)]];
    float4 m_3750 [[user(locn7)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _305& _307 [[buffer(15)]], const device _1731& _1733 [[buffer(21)]])
{
    fragment_main_out out = {};
    float3 _3673 = fast::normalize(in.m_2687);
    float3 _5999;
    if (in.m_3681.x < 0.5)
    {
        int _3692 = int(in.m_3681.y + 0.5);
        int _4887 = int(((device uint*)&_1733._m0[_3692 + 6])[0u]);
        float3 _3701 = reflect(-fast::normalize(_307._m6.xyz - in.m_3310), _3673);
        float2 _5025 = (float2((precise::atan2(dot(as_type<float4>(_1733._m0[_3692]).xyz, _3701), -dot(as_type<float4>(_1733._m0[_3692 + 2]).xyz, _3701)) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(dot(as_type<float4>(_1733._m0[_3692 + 1]).xyz, _3701), -1.0, 1.0)) * 0.3183098733425140380859375) * float2(256.0, 128.0)) - float2(0.5);
        float2 _5027 = floor(_5025);
        float2 _5030 = _5025 - _5027;
        int _5033 = int(_5027.x);
        int _5036 = int(_5027.y);
        int _5971;
        if (_5033 < 0)
        {
            _5971 = _5033 + 256;
        }
        else
        {
            _5971 = _5033;
        }
        int _5972;
        if (_5971 >= 256)
        {
            _5972 = _5971 - 256;
        }
        else
        {
            _5972 = _5971;
        }
        int _5056 = _5972 + 1;
        int _6012 = (_5056 == 256) ? 0 : _5056;
        int _5124 = _4887 + (max(_5036, 0) * 256);
        int _5126 = _5124 + _5972;
        int _5128 = _5126 >> 1;
        uint2 _5978;
        if ((_5126 & 1) == 0)
        {
            _5978 = _1733._m0[_5128].xy;
        }
        else
        {
            _5978 = _1733._m0[_5128].zw;
        }
        int _5164 = _5124 + _6012;
        int _5166 = _5164 >> 1;
        uint2 _5980;
        if ((_5164 & 1) == 0)
        {
            _5980 = _1733._m0[_5166].xy;
        }
        else
        {
            _5980 = _1733._m0[_5166].zw;
        }
        int _5200 = _4887 + (min((_5036 + 1), 127) * 256);
        int _5202 = _5200 + _5972;
        int _5204 = _5202 >> 1;
        uint2 _5983;
        if ((_5202 & 1) == 0)
        {
            _5983 = _1733._m0[_5204].xy;
        }
        else
        {
            _5983 = _1733._m0[_5204].zw;
        }
        int _5240 = _5200 + _6012;
        int _5242 = _5240 >> 1;
        uint2 _5984;
        if ((_5240 & 1) == 0)
        {
            _5984 = _1733._m0[_5242].xy;
        }
        else
        {
            _5984 = _1733._m0[_5242].zw;
        }
        float3 _5102 = float3(_5030.x);
        _5999 = mix(mix(float3(float2(as_type<half2>(_5978.x)), float2(as_type<half2>(_5978.y)).x), float3(float2(as_type<half2>(_5980.x)), float2(as_type<half2>(_5980.y)).x), _5102), mix(float3(float2(as_type<half2>(_5983.x)), float2(as_type<half2>(_5983.y)).x), float3(float2(as_type<half2>(_5984.x)), float2(as_type<half2>(_5984.y)).x), _5102), float3(_5030.y));
    }
    else
    {
        int _3715 = int(in.m_3681.y + 0.5);
        int _5556 = _3715 + 3;
        float3 _5970;
        if (float2(as_type<half2>(((device uint*)&_1733._m0[_5556])[1u])).y > 0.5)
        {
            int _3725 = int(in.m_3681.z + 0.5);
            float _5571 = dot(as_type<float4>(_1733._m0[_3725]).xyz, _3673);
            float _5577 = dot(as_type<float4>(_1733._m0[_3725 + 1]).xyz, _3673);
            float _5583 = dot(as_type<float4>(_1733._m0[_3725 + 2]).xyz, _3673);
            float _5619 = 1.09254801273345947265625 * _5571;
            int _5683 = _3715 + 1;
            int _5687 = _3715 + 2;
            float2 _5699 = float2(as_type<half2>(_1733._m0[_3715].y));
            float2 _5708 = float2(as_type<half2>(_1733._m0[_5683].x));
            float2 _5717 = float2(as_type<half2>(_1733._m0[_5683].w));
            float2 _5726 = float2(as_type<half2>(_1733._m0[_5687].z));
            float3 _5804 = ((((((float3(float2(as_type<half2>(_1733._m0[_3715].x)), _5699.x) * 0.2820949852466583251953125) + (float3(_5699.y, float2(as_type<half2>(_1733._m0[_3715].z))) * (0.48860299587249755859375 * _5577))) + (float3(float2(as_type<half2>(_1733._m0[_3715].w)), _5708.x) * (0.48860299587249755859375 * _5583))) + (float3(_5708.y, float2(as_type<half2>(_1733._m0[_5683].y))) * (0.48860299587249755859375 * _5571))) + (float3(float2(as_type<half2>(_1733._m0[_5683].z)), _5717.x) * (_5619 * _5577))) + (float3(_5717.y, float2(as_type<half2>(_1733._m0[_5687].x))) * ((1.09254801273345947265625 * _5577) * _5583))) + (float3(float2(as_type<half2>(_1733._m0[_5687].y)), _5726.x) * (0.3153919875621795654296875 * (((3.0 * _5583) * _5583) - 1.0)));
            _5970 = fast::max((_5804 + (float3(_5726.y, float2(as_type<half2>(_1733._m0[_5687].w))) * (_5619 * _5583))) + (float3(float2(as_type<half2>(_1733._m0[_5556].x)), float2(as_type<half2>(_1733._m0[_5556].y)).x) * (0.546274006366729736328125 * ((_5571 * _5571) - (_5577 * _5577)))), float3(0.0));
        }
        else
        {
            _5970 = float3(0.60000002384185791015625, 0.0, 0.0);
        }
        _5999 = _5970;
    }
    out.m_3741 = float4(_5999, 1.0);
    float2 _6000;
    do
    {
        if (in.m_3750.w <= 0.0)
        {
            _6000 = float2(0.0);
            break;
        }
        _6000 = ((in.m_3750.xy / float2(in.m_3750.w)) - (in.m_3749.xy / float2(in.m_3749.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3748 = _6000;
    return out;
}

