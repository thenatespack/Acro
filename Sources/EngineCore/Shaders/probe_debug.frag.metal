// Generated from probe_debug.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: bfe79b6d4ff694f0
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
    float3 _5529;
    if (in.m_3224.x < 0.5)
    {
        int _3235 = int(in.m_3224.y + 0.5);
        int _4417 = int(((device uint*)&_1271._m0[_3235 + 6])[0u]);
        float3 _3244 = reflect(-fast::normalize(_273._m6.xyz - in.m_2852), _3216);
        float2 _4555 = (float2((precise::atan2(dot(as_type<float4>(_1271._m0[_3235]).xyz, _3244), -dot(as_type<float4>(_1271._m0[_3235 + 2]).xyz, _3244)) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(dot(as_type<float4>(_1271._m0[_3235 + 1]).xyz, _3244), -1.0, 1.0)) * 0.3183098733425140380859375) * float2(256.0, 128.0)) - float2(0.5);
        float2 _4557 = floor(_4555);
        float2 _4560 = _4555 - _4557;
        int _4563 = int(_4557.x);
        int _4566 = int(_4557.y);
        int _5501;
        if (_4563 < 0)
        {
            _5501 = _4563 + 256;
        }
        else
        {
            _5501 = _4563;
        }
        int _5502;
        if (_5501 >= 256)
        {
            _5502 = _5501 - 256;
        }
        else
        {
            _5502 = _5501;
        }
        int _4586 = _5502 + 1;
        int _5542 = (_4586 == 256) ? 0 : _4586;
        int _4654 = _4417 + (max(_4566, 0) * 256);
        int _4656 = _4654 + _5502;
        int _4658 = _4656 >> 1;
        uint2 _5508;
        if ((_4656 & 1) == 0)
        {
            _5508 = _1271._m0[_4658].xy;
        }
        else
        {
            _5508 = _1271._m0[_4658].zw;
        }
        int _4694 = _4654 + _5542;
        int _4696 = _4694 >> 1;
        uint2 _5510;
        if ((_4694 & 1) == 0)
        {
            _5510 = _1271._m0[_4696].xy;
        }
        else
        {
            _5510 = _1271._m0[_4696].zw;
        }
        int _4730 = _4417 + (min((_4566 + 1), 127) * 256);
        int _4732 = _4730 + _5502;
        int _4734 = _4732 >> 1;
        uint2 _5513;
        if ((_4732 & 1) == 0)
        {
            _5513 = _1271._m0[_4734].xy;
        }
        else
        {
            _5513 = _1271._m0[_4734].zw;
        }
        int _4770 = _4730 + _5542;
        int _4772 = _4770 >> 1;
        uint2 _5514;
        if ((_4770 & 1) == 0)
        {
            _5514 = _1271._m0[_4772].xy;
        }
        else
        {
            _5514 = _1271._m0[_4772].zw;
        }
        float3 _4632 = float3(_4560.x);
        _5529 = mix(mix(float3(float2(as_type<half2>(_5508.x)), float2(as_type<half2>(_5508.y)).x), float3(float2(as_type<half2>(_5510.x)), float2(as_type<half2>(_5510.y)).x), _4632), mix(float3(float2(as_type<half2>(_5513.x)), float2(as_type<half2>(_5513.y)).x), float3(float2(as_type<half2>(_5514.x)), float2(as_type<half2>(_5514.y)).x), _4632), float3(_4560.y));
    }
    else
    {
        int _3258 = int(in.m_3224.y + 0.5);
        int _5086 = _3258 + 3;
        float3 _5500;
        if (float2(as_type<half2>(((device uint*)&_1271._m0[_5086])[1u])).y > 0.5)
        {
            int _3268 = int(in.m_3224.z + 0.5);
            float _5101 = dot(as_type<float4>(_1271._m0[_3268]).xyz, _3216);
            float _5107 = dot(as_type<float4>(_1271._m0[_3268 + 1]).xyz, _3216);
            float _5113 = dot(as_type<float4>(_1271._m0[_3268 + 2]).xyz, _3216);
            float _5149 = 1.09254801273345947265625 * _5101;
            int _5213 = _3258 + 1;
            int _5217 = _3258 + 2;
            float2 _5229 = float2(as_type<half2>(_1271._m0[_3258].y));
            float2 _5238 = float2(as_type<half2>(_1271._m0[_5213].x));
            float2 _5247 = float2(as_type<half2>(_1271._m0[_5213].w));
            float2 _5256 = float2(as_type<half2>(_1271._m0[_5217].z));
            float3 _5334 = ((((((float3(float2(as_type<half2>(_1271._m0[_3258].x)), _5229.x) * 0.2820949852466583251953125) + (float3(_5229.y, float2(as_type<half2>(_1271._m0[_3258].z))) * (0.48860299587249755859375 * _5107))) + (float3(float2(as_type<half2>(_1271._m0[_3258].w)), _5238.x) * (0.48860299587249755859375 * _5113))) + (float3(_5238.y, float2(as_type<half2>(_1271._m0[_5213].y))) * (0.48860299587249755859375 * _5101))) + (float3(float2(as_type<half2>(_1271._m0[_5213].z)), _5247.x) * (_5149 * _5107))) + (float3(_5247.y, float2(as_type<half2>(_1271._m0[_5217].x))) * ((1.09254801273345947265625 * _5107) * _5113))) + (float3(float2(as_type<half2>(_1271._m0[_5217].y)), _5256.x) * (0.3153919875621795654296875 * (((3.0 * _5113) * _5113) - 1.0)));
            _5500 = fast::max((_5334 + (float3(_5256.y, float2(as_type<half2>(_1271._m0[_5217].w))) * (_5149 * _5113))) + (float3(float2(as_type<half2>(_1271._m0[_5086].x)), float2(as_type<half2>(_1271._m0[_5086].y)).x) * (0.546274006366729736328125 * ((_5101 * _5101) - (_5107 * _5107)))), float3(0.0));
        }
        else
        {
            _5500 = float3(0.60000002384185791015625, 0.0, 0.0);
        }
        _5529 = _5500;
    }
    out.m_3284 = float4(_5529, 1.0);
    float2 _5530;
    do
    {
        if (in.m_3293.w <= 0.0)
        {
            _5530 = float2(0.0);
            break;
        }
        _5530 = ((in.m_3293.xy / float2(in.m_3293.w)) - (in.m_3292.xy / float2(in.m_3292.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3291 = _5530;
    return out;
}

