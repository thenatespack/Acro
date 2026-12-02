// Generated from probe_debug.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 57d19d9eb91536c0
// glsl-fnv1a64: e93fe8d06869caa2

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _300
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

struct _1535
{
    uint4 _m0[1];
};

struct fragment_main_out
{
    float4 m_3548 [[color(0)]];
    float2 m_3555 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3117 [[user(locn0)]];
    float3 m_2493 [[user(locn1)]];
    float4 m_3488 [[user(locn3)]];
    float4 m_3556 [[user(locn6)]];
    float4 m_3557 [[user(locn7)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _300& _302 [[buffer(15)]], const device _1535& _1537 [[buffer(21)]])
{
    fragment_main_out out = {};
    float3 _3480 = fast::normalize(in.m_2493);
    float3 _5793;
    if (in.m_3488.x < 0.5)
    {
        int _3499 = int(in.m_3488.y + 0.5);
        int _4681 = int(((device uint*)&_1537._m0[_3499 + 6])[0u]);
        float3 _3508 = reflect(-fast::normalize(_302._m6.xyz - in.m_3117), _3480);
        float2 _4819 = (float2((precise::atan2(dot(as_type<float4>(_1537._m0[_3499]).xyz, _3508), -dot(as_type<float4>(_1537._m0[_3499 + 2]).xyz, _3508)) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(dot(as_type<float4>(_1537._m0[_3499 + 1]).xyz, _3508), -1.0, 1.0)) * 0.3183098733425140380859375) * float2(256.0, 128.0)) - float2(0.5);
        float2 _4821 = floor(_4819);
        float2 _4824 = _4819 - _4821;
        int _4827 = int(_4821.x);
        int _4830 = int(_4821.y);
        int _5765;
        if (_4827 < 0)
        {
            _5765 = _4827 + 256;
        }
        else
        {
            _5765 = _4827;
        }
        int _5766;
        if (_5765 >= 256)
        {
            _5766 = _5765 - 256;
        }
        else
        {
            _5766 = _5765;
        }
        int _4850 = _5766 + 1;
        int _5806 = (_4850 == 256) ? 0 : _4850;
        int _4918 = _4681 + (max(_4830, 0) * 256);
        int _4920 = _4918 + _5766;
        int _4922 = _4920 >> 1;
        uint2 _5772;
        if ((_4920 & 1) == 0)
        {
            _5772 = _1537._m0[_4922].xy;
        }
        else
        {
            _5772 = _1537._m0[_4922].zw;
        }
        int _4958 = _4918 + _5806;
        int _4960 = _4958 >> 1;
        uint2 _5774;
        if ((_4958 & 1) == 0)
        {
            _5774 = _1537._m0[_4960].xy;
        }
        else
        {
            _5774 = _1537._m0[_4960].zw;
        }
        int _4994 = _4681 + (min((_4830 + 1), 127) * 256);
        int _4996 = _4994 + _5766;
        int _4998 = _4996 >> 1;
        uint2 _5777;
        if ((_4996 & 1) == 0)
        {
            _5777 = _1537._m0[_4998].xy;
        }
        else
        {
            _5777 = _1537._m0[_4998].zw;
        }
        int _5034 = _4994 + _5806;
        int _5036 = _5034 >> 1;
        uint2 _5778;
        if ((_5034 & 1) == 0)
        {
            _5778 = _1537._m0[_5036].xy;
        }
        else
        {
            _5778 = _1537._m0[_5036].zw;
        }
        float3 _4896 = float3(_4824.x);
        _5793 = mix(mix(float3(float2(as_type<half2>(_5772.x)), float2(as_type<half2>(_5772.y)).x), float3(float2(as_type<half2>(_5774.x)), float2(as_type<half2>(_5774.y)).x), _4896), mix(float3(float2(as_type<half2>(_5777.x)), float2(as_type<half2>(_5777.y)).x), float3(float2(as_type<half2>(_5778.x)), float2(as_type<half2>(_5778.y)).x), _4896), float3(_4824.y));
    }
    else
    {
        int _3522 = int(in.m_3488.y + 0.5);
        int _5350 = _3522 + 3;
        float3 _5764;
        if (float2(as_type<half2>(((device uint*)&_1537._m0[_5350])[1u])).y > 0.5)
        {
            int _3532 = int(in.m_3488.z + 0.5);
            float _5365 = dot(as_type<float4>(_1537._m0[_3532]).xyz, _3480);
            float _5371 = dot(as_type<float4>(_1537._m0[_3532 + 1]).xyz, _3480);
            float _5377 = dot(as_type<float4>(_1537._m0[_3532 + 2]).xyz, _3480);
            float _5413 = 1.09254801273345947265625 * _5365;
            int _5477 = _3522 + 1;
            int _5481 = _3522 + 2;
            float2 _5493 = float2(as_type<half2>(_1537._m0[_3522].y));
            float2 _5502 = float2(as_type<half2>(_1537._m0[_5477].x));
            float2 _5511 = float2(as_type<half2>(_1537._m0[_5477].w));
            float2 _5520 = float2(as_type<half2>(_1537._m0[_5481].z));
            float3 _5598 = ((((((float3(float2(as_type<half2>(_1537._m0[_3522].x)), _5493.x) * 0.2820949852466583251953125) + (float3(_5493.y, float2(as_type<half2>(_1537._m0[_3522].z))) * (0.48860299587249755859375 * _5371))) + (float3(float2(as_type<half2>(_1537._m0[_3522].w)), _5502.x) * (0.48860299587249755859375 * _5377))) + (float3(_5502.y, float2(as_type<half2>(_1537._m0[_5477].y))) * (0.48860299587249755859375 * _5365))) + (float3(float2(as_type<half2>(_1537._m0[_5477].z)), _5511.x) * (_5413 * _5371))) + (float3(_5511.y, float2(as_type<half2>(_1537._m0[_5481].x))) * ((1.09254801273345947265625 * _5371) * _5377))) + (float3(float2(as_type<half2>(_1537._m0[_5481].y)), _5520.x) * (0.3153919875621795654296875 * (((3.0 * _5377) * _5377) - 1.0)));
            _5764 = fast::max((_5598 + (float3(_5520.y, float2(as_type<half2>(_1537._m0[_5481].w))) * (_5413 * _5377))) + (float3(float2(as_type<half2>(_1537._m0[_5350].x)), float2(as_type<half2>(_1537._m0[_5350].y)).x) * (0.546274006366729736328125 * ((_5365 * _5365) - (_5371 * _5371)))), float3(0.0));
        }
        else
        {
            _5764 = float3(0.60000002384185791015625, 0.0, 0.0);
        }
        _5793 = _5764;
    }
    out.m_3548 = float4(_5793, 1.0);
    float2 _5794;
    do
    {
        if (in.m_3557.w <= 0.0)
        {
            _5794 = float2(0.0);
            break;
        }
        _5794 = ((in.m_3557.xy / float2(in.m_3557.w)) - (in.m_3556.xy / float2(in.m_3556.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3555 = _5794;
    return out;
}

