// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ae0a9e5b49cc268b
// glsl-fnv1a64: 1ae9cada3c0054df

#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

struct _217
{
    float4 _m0[1];
};

struct _535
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

struct _1643
{
    uint _m0[1];
};

struct _2211
{
    float4 _m0[1024];
};

struct _2246
{
    float4 _m0[1024];
};

struct _2254
{
    float4 _m0[1024];
};

struct _2349
{
    uint4 _m0[1024];
};

struct _2371
{
    uint4 _m0[1024];
};

struct _2606
{
    float4 _m0;
};

struct _2699
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
};

constant spvUnsafeArray<float3, 4> _1131 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1447 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1456 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _2047 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3414 [[color(0)]];
    float2 m_3422 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2221 [[user(locn0)]];
    float3 m_2591 [[user(locn1)]];
    float2 m_2586 [[user(locn2)]];
    float4 m_2603 [[user(locn3)]];
    float4 m_2754 [[user(locn5)]];
    float4 m_3423 [[user(locn6)]];
    float4 m_3424 [[user(locn7)]];
    float4 m_2644 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2699& _2701 [[buffer(2)]], constant _2211& _2213 [[buffer(3)]], constant _2246& _2248 [[buffer(4)]], constant _2254& _2256 [[buffer(5)]], constant _2349& _2351 [[buffer(6)]], constant _2371& _2373 [[buffer(7)]], constant _535& _537 [[buffer(15)]], constant _2606& _2608 [[buffer(16)]], const device _217& _219 [[buffer(20)]], const device _1643& _1645 [[buffer(22)]], texture2d<float> _555 [[texture(0)]], texture2d<float> _414 [[texture(1)]], texture2d<float> _301 [[texture(2)]], texture2d<float> _435 [[texture(3)]], texture2d<float> _2537 [[texture(4)]], texture2d<float> _317 [[texture(5)]], texture2d<float> _1986 [[texture(6)]], texture2d<float> _2091 [[texture(7)]], sampler _555Smplr [[sampler(0)]], sampler _303 [[sampler(1)]], sampler _2093 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _3537 = int(_219._m0[0].x + 0.5);
    int _3541 = int(_219._m0[0].y + 0.5);
    float2 _3549 = (in.m_2586 * _219._m0[0].z) + float2(_219._m0[0].w);
    float4 _3501 = _301.sample(_303, _3549, level(0.0));
    float4 _8738;
    if (_3537 > 4)
    {
        _8738 = _317.sample(_303, _3549, level(0.0));
    }
    else
    {
        _8738 = float4(0.0);
    }
    float4 _3502 = _8738;
    float2 _3571 = (in.m_2586 - float2(0.5)) * _219._m0[1].xy;
    float2 _3573 = dfdx(_3571);
    float2 _3575 = dfdy(_3571);
    float3 _8743;
    float3 _8747;
    float _8750;
    _8750 = 0.0;
    _8747 = float3(0.0);
    _8743 = float3(0.0);
    float3 _9543;
    float3 _9545;
    float _9546;
    for (int _8739 = 0; _8739 < 8; _8750 = _9546, _8747 = _9545, _8743 = _9543, _8739++)
    {
        if (_8739 >= _3537)
        {
            break;
        }
        float _8740;
        if (_8739 < 4)
        {
            _8740 = _3501[_8739];
        }
        else
        {
            _8740 = _3502[_8739 - 4];
        }
        if (_8740 < 0.001953125)
        {
            _9546 = _8750;
            _9545 = _8747;
            _9543 = _8743;
            continue;
        }
        int _3605 = 3 + (_8739 / 4);
        int _3607 = spvSMod(_8739, 4);
        float2 _3615 = _3573 * ((device float*)&_219._m0[_3605])[_3607];
        float2 _3618 = _3575 * ((device float*)&_219._m0[_3605])[_3607];
        float _3721 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_3615, _3615), dot(_3618, _3618)) * _219._m0[2].w) * _219._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_219._m0[2].w) - 2.0, 0.0));
        float _3734 = float(_8739);
        float _3749 = (0.5 * exp2(ceil(_3721))) / _219._m0[2].w;
        float2 _3763 = (float2(mod(_3734, _219._m0[2].y), floor(_3734 / _219._m0[2].y)) + fast::clamp(fract(_3571 * ((device float*)&_219._m0[_3605])[_3607]), float2(_3749), float2(1.0 - _3749))) / _219._m0[2].yz;
        float3 _8744;
        if (((_3541 >> _8739) & 1) != 0)
        {
            float3 _3652 = (_435.sample(_303, _3763, level(_3721)).xyz * 2.0) - float3(1.0);
            float2 _3657 = _3652.xy * _219._m0[1].z;
            float3 _8508 = _3652;
            _8508.x = _3657.x;
            _8508.y = _3657.y;
            _8744 = _8508;
        }
        else
        {
            _8744 = float3(0.0, 0.0, 1.0);
        }
        _9546 = _8750 + _8740;
        _9545 = _8747 + (_8744 * _8740);
        _9543 = _8743 + (_414.sample(_303, _3763, level(_3721)).xyz * _8740);
    }
    bool _3676 = _8750 > 0.0;
    float _8754;
    if (_3676)
    {
        _8754 = 1.0 / _8750;
    }
    else
    {
        _8754 = 0.0;
    }
    float3 _8760;
    if (_3676)
    {
        _8760 = _8747 * _8754;
    }
    else
    {
        _8760 = float3(0.0, 0.0, 1.0);
    }
    float3 _2618 = in.m_2603.xyz * fast::max(_8743 * _8754, float3(0.0));
    if (_2608._m0.y > 0.5)
    {
        if (1.0 < _2608._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _2642 = fast::normalize(in.m_2591);
    float3 _2653 = in.m_2644.xyz - (_2642 * dot(_2642, in.m_2644.xyz));
    bool _2658 = dot(_2653, _2653) > 9.9999999600419720025001879548654e-13;
    bool _2665;
    if (_2658)
    {
        _2665 = dot(_8760, _8760) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _2665 = _2658;
    }
    float3 _8766;
    if (_2665)
    {
        float3 _2669 = fast::normalize(_2653);
        float3 _2681 = fast::normalize(_8760);
        _8766 = fast::normalize(((_2669 * _2681.x) + ((cross(_2642, _2669) * ((in.m_2644.w < 0.0) ? (-1.0) : 1.0)) * _2681.y)) + (_2642 * _2681.z));
    }
    else
    {
        _8766 = _2642;
    }
    bool _2704 = _2701._m5.w > 0.5;
    float _8763;
    if (_2704)
    {
        _8763 = fast::clamp(_2701._m1.z, 0.0, 1.0);
    }
    else
    {
        _8763 = 0.0;
    }
    bool _2722;
    if (_2704)
    {
        _2722 = !gl_FrontFacing;
    }
    else
    {
        _2722 = _2704;
    }
    float3 _8944;
    if (_2722 && (_8763 <= 0.0))
    {
        _8944 = -_8766;
    }
    else
    {
        _8944 = _8766;
    }
    float3 _2734 = fast::normalize(_537._m4.xyz);
    float3 _2740 = _537._m6.xyz - in.m_2221;
    float3 _2741 = fast::normalize(_2740);
    float3 _2746 = fast::normalize(_2734 + _2741);
    float3 _2752 = _2642 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2757 = in.m_2754.x > 0.5;
    float3 _8941;
    float _8990;
    if ((_537._m5.w > 0.5) && _2757)
    {
        float _3800;
        float _8844;
        float3 _8845;
        do
        {
            int _3792 = int(_537._m21.x);
            _3800 = dot(_537._m20.xyz, in.m_2221) + _537._m20.w;
            int _8767;
            _8767 = 0;
            for (;;)
            {
                bool _3806 = _8767 < (_3792 - 1);
                bool _3814;
                if (_3806)
                {
                    _3814 = _3800 > _537._m16[_8767];
                }
                else
                {
                    _3814 = _3806;
                }
                if (_3814)
                {
                    _8767++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_3800 > _537._m16[_8767])
            {
                _8845 = float3(1.0);
                _8844 = 1.0;
                break;
            }
            float _3935;
            bool _3936;
            float _3832 = dot(_2752, _2734);
            float _3838 = sqrt(fast::max(1.0 - (_3832 * _3832), 0.0));
            float _8769;
            do
            {
                _3935 = _537._m25.z;
                _3936 = _3935 <= 0.0;
                if (_3936)
                {
                    _8769 = _537._m22.z;
                    break;
                }
                _8769 = fast::max(_537._m25.w * (length(float3(_537._m14[_8767][0].x, _537._m14[_8767][1].x, _537._m14[_8767][2].x)) / length(float3(_537._m14[0][0].x, _537._m14[0][1].x, _537._m14[0][2].x))), fast::min(_537._m25.w, 1.0));
                break;
            } while(false);
            float _8787;
            do
            {
                float4 _3993 = _537._m14[_8767] * float4(in.m_2221 + (_2752 * (_537._m18[_8767] * (1.0 + (_8769 * _3838)))), 1.0);
                float _3996 = _3993.x;
                bool _3997 = _3996 < 0.0;
                bool _4004;
                if (!_3997)
                {
                    _4004 = _3996 > 1.0;
                }
                else
                {
                    _4004 = _3997;
                }
                bool _4011;
                if (!_4004)
                {
                    _4011 = _3993.y < 0.0;
                }
                else
                {
                    _4011 = _4004;
                }
                bool _4018;
                if (!_4011)
                {
                    _4018 = _3993.y > 1.0;
                }
                else
                {
                    _4018 = _4011;
                }
                if (_4018)
                {
                    _8787 = 1.0;
                    break;
                }
                float2 _4031 = float2(float(_8767 & 1), float(_8767 >> 1)) * _537._m23.xy;
                float _4038 = fast::min(_3993.z, 1.0) - _537._m19[_8767];
                float2 _4061 = _4031 + (_3993.xy * _537._m23.xy);
                float2 _4074 = _537._m22.xy * 0.5;
                float4 _4087 = float4(_4031 + _4074, (_4031 + _537._m23.xy) - _4074);
                float _8785;
                do
                {
                    int _4104 = int(_3935);
                    if (_4104 > 0)
                    {
                        float2 _4138 = _537._m22.xy * _8769;
                        float _4140 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _4148 = 1.0 / float(_4104);
                        float _8783;
                        float _8784;
                        float2 _8786;
                        _8786 = float2(cos(_4140), sin(_4140));
                        _8784 = 0.0;
                        _8783 = 0.0;
                        for (int _8782 = 0; _8782 < _4104; )
                        {
                            float _4159 = (float(_8782) + 0.5) * _4148;
                            float _4166 = 1.0 - (0.5 * _4159);
                            float2 _4176 = fast::clamp(_4061 + ((_8786 * sqrt(_4159)) * _4138), _4087.xy, _4087.zw);
                            _8786 = float2((_8786.x * (-0.7373688220977783203125)) - (_8786.y * 0.675490319728851318359375), (_8786.x * 0.675490319728851318359375) + (_8786.y * (-0.7373688220977783203125)));
                            _8784 += _4166;
                            _8783 += (_4166 * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4176, _4038).xy, _4038));
                            _8782++;
                            continue;
                        }
                        _8785 = _8783 / _8784;
                        break;
                    }
                    float _8781;
                    do
                    {
                        int _4252 = int(_537._m22.z);
                        if (_4252 <= 0)
                        {
                            _8781 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_4061, _4087.xy, _4087.zw), _4038).xy, _4038);
                            break;
                        }
                        float2 _4275 = (_4061 / _537._m22.xy) + float2(0.5);
                        float2 _4276 = floor(_4275);
                        float2 _4281 = _4275 - _4276;
                        float2 _4284 = _4276 - float2(0.5);
                        bool _4288 = _4252 == 1;
                        spvUnsafeArray<float2, 3> _4236;
                        spvUnsafeArray<float2, 3> _4237;
                        if (_4288)
                        {
                            float2 _4291 = _4281 * 2.0;
                            _4236[0] = float2(3.0) - _4291;
                            _4236[1] = float2(1.0) + _4291;
                            _4237[0] = ((float2(2.0) - _4281) / _4236[0]) - float2(1.0);
                            _4237[1] = (_4281 / _4236[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _4318 = _4281 * 3.0;
                            _4236[0] = float2(4.0) - _4318;
                            _4236[1] = float2(7.0);
                            _4236[2] = float2(1.0) + _4318;
                            _4237[0] = ((float2(3.0) - (_4281 * 2.0)) / _4236[0]) - float2(2.0);
                            _4237[1] = (float2(3.0) + _4281) / _4236[1];
                            _4237[2] = (_4281 / _4236[2]) + float2(2.0);
                        }
                        int _9607 = _4288 ? 2 : 3;
                        int _8771;
                        float _8774;
                        _8774 = 0.0;
                        _8771 = 0;
                        float _8780;
                        for (; _8771 < _9607; _8774 = _8780, _8771++)
                        {
                            _8780 = _8774;
                            for (int _8777 = 0; _8777 < _9607; )
                            {
                                float2 _4380 = fast::clamp(_537._m22.xy * (_4284 + float2(_4237[_8777].x, _4237[_8771].y)), _4087.xy, _4087.zw);
                                _8780 += ((_4236[_8777].x * _4236[_8771].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4380, _4038).xy, _4038));
                                _8777++;
                                continue;
                            }
                        }
                        _8781 = _8774 * (_4288 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _8785 = _8781;
                    break;
                } while(false);
                _8787 = _8785;
                break;
            } while(false);
            float3 _8839;
            float _8842;
            if (_3800 > _537._m17[_8767])
            {
                float _3874 = (_3800 - _537._m17[_8767]) / (_537._m16[_8767] - _537._m17[_8767]);
                int _3876 = _8767 + 1;
                float3 _8840;
                float _8843;
                if (_3876 < _3792)
                {
                    float _8798;
                    do
                    {
                        if (_3936)
                        {
                            _8798 = _537._m22.z;
                            break;
                        }
                        _8798 = fast::max(_537._m25.w * (length(float3(_537._m14[_3876][0].x, _537._m14[_3876][1].x, _537._m14[_3876][2].x)) / length(float3(_537._m14[0][0].x, _537._m14[0][1].x, _537._m14[0][2].x))), fast::min(_537._m25.w, 1.0));
                        break;
                    } while(false);
                    float _8817;
                    do
                    {
                        float4 _4479 = _537._m14[_3876] * float4(in.m_2221 + (_2752 * (_537._m18[_3876] * (1.0 + (_8798 * _3838)))), 1.0);
                        float _4482 = _4479.x;
                        bool _4483 = _4482 < 0.0;
                        bool _4490;
                        if (!_4483)
                        {
                            _4490 = _4482 > 1.0;
                        }
                        else
                        {
                            _4490 = _4483;
                        }
                        bool _4497;
                        if (!_4490)
                        {
                            _4497 = _4479.y < 0.0;
                        }
                        else
                        {
                            _4497 = _4490;
                        }
                        bool _4504;
                        if (!_4497)
                        {
                            _4504 = _4479.y > 1.0;
                        }
                        else
                        {
                            _4504 = _4497;
                        }
                        if (_4504)
                        {
                            _8817 = 1.0;
                            break;
                        }
                        float2 _4517 = float2(float(_3876 & 1), float(_3876 >> 1)) * _537._m23.xy;
                        float _4524 = fast::min(_4479.z, 1.0) - _537._m19[_3876];
                        float2 _4547 = _4517 + (_4479.xy * _537._m23.xy);
                        float2 _4560 = _537._m22.xy * 0.5;
                        float4 _4573 = float4(_4517 + _4560, (_4517 + _537._m23.xy) - _4560);
                        float _8815;
                        do
                        {
                            int _4590 = int(_3935);
                            if (_4590 > 0)
                            {
                                float2 _4624 = _537._m22.xy * _8798;
                                float _4626 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _4634 = 1.0 / float(_4590);
                                float _8813;
                                float _8814;
                                float2 _8816;
                                _8816 = float2(cos(_4626), sin(_4626));
                                _8814 = 0.0;
                                _8813 = 0.0;
                                for (int _8812 = 0; _8812 < _4590; )
                                {
                                    float _4645 = (float(_8812) + 0.5) * _4634;
                                    float _4652 = 1.0 - (0.5 * _4645);
                                    float2 _4662 = fast::clamp(_4547 + ((_8816 * sqrt(_4645)) * _4624), _4573.xy, _4573.zw);
                                    _8816 = float2((_8816.x * (-0.7373688220977783203125)) - (_8816.y * 0.675490319728851318359375), (_8816.x * 0.675490319728851318359375) + (_8816.y * (-0.7373688220977783203125)));
                                    _8814 += _4652;
                                    _8813 += (_4652 * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4662, _4524).xy, _4524));
                                    _8812++;
                                    continue;
                                }
                                _8815 = _8813 / _8814;
                                break;
                            }
                            float _8811;
                            do
                            {
                                int _4738 = int(_537._m22.z);
                                if (_4738 <= 0)
                                {
                                    _8811 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_4547, _4573.xy, _4573.zw), _4524).xy, _4524);
                                    break;
                                }
                                float2 _4761 = (_4547 / _537._m22.xy) + float2(0.5);
                                float2 _4762 = floor(_4761);
                                float2 _4767 = _4761 - _4762;
                                float2 _4770 = _4762 - float2(0.5);
                                bool _4774 = _4738 == 1;
                                spvUnsafeArray<float2, 3> _4722;
                                spvUnsafeArray<float2, 3> _4723;
                                if (_4774)
                                {
                                    float2 _4777 = _4767 * 2.0;
                                    _4722[0] = float2(3.0) - _4777;
                                    _4722[1] = float2(1.0) + _4777;
                                    _4723[0] = ((float2(2.0) - _4767) / _4722[0]) - float2(1.0);
                                    _4723[1] = (_4767 / _4722[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _4804 = _4767 * 3.0;
                                    _4722[0] = float2(4.0) - _4804;
                                    _4722[1] = float2(7.0);
                                    _4722[2] = float2(1.0) + _4804;
                                    _4723[0] = ((float2(3.0) - (_4767 * 2.0)) / _4722[0]) - float2(2.0);
                                    _4723[1] = (float2(3.0) + _4767) / _4722[1];
                                    _4723[2] = (_4767 / _4722[2]) + float2(2.0);
                                }
                                int _9609 = _4774 ? 2 : 3;
                                int _8801;
                                float _8804;
                                _8804 = 0.0;
                                _8801 = 0;
                                float _8810;
                                for (; _8801 < _9609; _8804 = _8810, _8801++)
                                {
                                    _8810 = _8804;
                                    for (int _8807 = 0; _8807 < _9609; )
                                    {
                                        float2 _4866 = fast::clamp(_537._m22.xy * (_4770 + float2(_4723[_8807].x, _4723[_8801].y)), _4573.xy, _4573.zw);
                                        _8810 += ((_4722[_8807].x * _4722[_8801].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(_4866, _4524).xy, _4524));
                                        _8807++;
                                        continue;
                                    }
                                }
                                _8811 = _8804 * (_4774 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _8815 = _8811;
                            break;
                        } while(false);
                        _8817 = _8815;
                        break;
                    } while(false);
                    _8843 = mix(_8787, _8817, _3874);
                    _8840 = mix(_1131[_8767], _1131[_3876], float3(_3874));
                }
                else
                {
                    _8843 = mix(_8787, 1.0, _3874);
                    _8840 = _1131[_8767];
                }
                _8842 = _8843;
                _8839 = _8840;
            }
            else
            {
                _8842 = _8787;
                _8839 = _1131[_8767];
            }
            _8845 = select(float3(1.0), _8839, bool3(_537._m22.w > 0.5));
            _8844 = _8842;
            break;
        } while(false);
        float _8991;
        if (_8844 > 0.0)
        {
            float _8890;
            do
            {
                float _4923 = smoothstep(0.0, 0.100000001490116119384765625, dot(_2752, _2734));
                if ((_537._m21.y < 0.5) || (_4923 <= 0.0))
                {
                    _8890 = 1.0;
                    break;
                }
                int _4934 = int(_537._m24.w);
                int2 _4937 = int2(gl_FragCoord.xy);
                float2 _4944 = float2(_4937) / float2(float(1 << _4934));
                int2 _4948 = _4937 >> int2(_4934);
                int _4951 = int(_537._m21.y);
                float _4962 = (0.00999999977648258209228515625 * _3800) + 0.00200000009499490261077880859375;
                float _8874;
                float _8875;
                _8875 = 0.0;
                _8874 = 0.0;
                float _8881;
                float _8885;
                for (int _8873 = -1; _8873 <= 1; _8875 = _8881, _8874 = _8885, _8873++)
                {
                    _8885 = _8874;
                    _8881 = _8875;
                    float _9553;
                    float _9554;
                    for (int _8876 = -1; _8876 <= 1; _8885 = _9554, _8881 = _9553, _8876++)
                    {
                        int2 _4977 = _4948 + int2(_8876, _8873);
                        int _4979 = _4977.x;
                        bool _4980 = _4979 < 0;
                        bool _4987;
                        if (!_4980)
                        {
                            _4987 = _4977.y < 0;
                        }
                        else
                        {
                            _4987 = _4980;
                        }
                        bool _4995;
                        if (!_4987)
                        {
                            _4995 = _4979 >= _4951;
                        }
                        else
                        {
                            _4995 = _4987;
                        }
                        if (_4995)
                        {
                            _9554 = _8885;
                            _9553 = _8881;
                            continue;
                        }
                        float2 _5004 = fast::max(float2(1.5) - abs(_4944 - float2(_4977)), float2(0.0));
                        float _5009 = _5004.x * _5004.y;
                        int _5016 = (_4977.y * _4951) + _4979;
                        bool _5020 = _5009 <= 0.0;
                        bool _5032;
                        if (!_5020)
                        {
                            _5032 = abs(as_type<float>(_1645._m0[_5016] & 4294967040u) - _3800) > _4962;
                        }
                        else
                        {
                            _5032 = _5020;
                        }
                        if (_5032)
                        {
                            _9554 = _8885;
                            _9553 = _8881;
                            continue;
                        }
                        _9554 = _8885 + _5009;
                        _9553 = _8881 + (_5009 * float(_1645._m0[_5016] & 255u));
                    }
                }
                if (_8874 <= 0.0)
                {
                    _8890 = 1.0;
                    break;
                }
                _8890 = mix(1.0, _8875 / (255.0 * _8874), _4923);
                break;
            } while(false);
            _8991 = _8844 * _8890;
        }
        else
        {
            _8991 = _8844;
        }
        _8990 = _8991;
        _8941 = _2618 * _8845;
    }
    else
    {
        _8990 = 1.0;
        _8941 = _2618;
    }
    float3 _2796 = _537._m5.xyz * _537._m4.w;
    float _2803 = abs(in.m_2644.w);
    float _9067;
    if (_2803 > 0.0)
    {
        _9067 = fast::min(_2803, 1.0);
    }
    else
    {
        _9067 = 1.0;
    }
    float3 _9255;
    if (!_2704)
    {
        float _2819 = dot(_8944, _2734);
        float3 _9247;
        if (_537._m29.x > 0.5)
        {
            float _5123 = (_537._m29.z * _8944.x) - (_537._m29.w * _8944.z);
            float _5136 = (_537._m29.w * _8944.x) + (_537._m29.z * _8944.z);
            float _5154 = 1.09254801273345947265625 * _5123;
            spvUnsafeArray<float, 9> _8498 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8944.y, 0.48860299587249755859375 * _5136, 0.48860299587249755859375 * _5123, _5154 * _8944.y, (1.09254801273345947265625 * _8944.y) * _5136, 0.3153919875621795654296875 * (((3.0 * _5136) * _5136) - 1.0), _5154 * _5136, 0.546274006366729736328125 * ((_5123 * _5123) - (_8944.y * _8944.y)) });
            spvUnsafeArray<float, 9> _5068 = _8498;
            float3 _9246;
            _9246 = float3(0.0);
            for (int _9245 = 0; _9245 < 9; )
            {
                _9246 += (_1986.read(uint2((int2(496, 256) + int2(_9245, 0))), 0).xyz * _5068[_9245]);
                _9245++;
                continue;
            }
            _9247 = fast::max(_9246, float3(0.0)) * _537._m29.y;
        }
        else
        {
            _9247 = mix(_537._m9.xyz, _537._m8.xyz, float3((_8944.y * 0.5) + 0.5)) * _537._m8.w;
        }
        float3 _2869 = (_8941 * ((_9247 * _9067) + ((_2796 * fast::max(_2819, 0.0)) * _8990))) + ((_2796 * ((powr(fast::max(dot(_8944, _2746), 0.0), _2701._m1.w) * _2701._m1.z) * step(0.0, _2819))) * _8990);
        float3 _9256;
        if (_537._m13.w > 0.5)
        {
            float2 _5239 = fast::clamp(floor(gl_FragCoord.xy * _537._m12.xy), float2(0.0), _537._m13.xy - float2(1.0));
            uint _5267 = uint((((fast::clamp(floor((log2(fast::max(dot(_537._m11.xyz, in.m_2221) + _537._m11.w, 9.9999999747524270787835121154785e-07)) * _537._m12.z) + _537._m12.w), 0.0, _537._m13.z - 1.0) * _537._m13.y) + _5239.y) * _537._m13.x) + _5239.x);
            uint _5269 = _5267 >> uint(2);
            uint _5271 = _5267 & 3u;
            uint _5275 = _2351._m0[_5269][_5271] & 65535u;
            uint _5277 = _2351._m0[_5269][_5271] >> uint(16);
            float3 _9257;
            _9257 = _2869;
            float3 _2950;
            spvUnsafeArray<float2, 3> _5841;
            spvUnsafeArray<float2, 3> _5842;
            spvUnsafeArray<float2, 3> _6204;
            spvUnsafeArray<float2, 3> _6205;
            for (uint _9254 = _5275; _9254 < (_5275 + _5277); _9257 = _2950, _9254++)
            {
                uint _5283 = _9254 / 3u;
                uint _5296 = (_2373._m0[_5283 >> uint(2)][_5283 & 3u] >> ((_9254 - (_5283 * 3u)) * 10u)) & 1023u;
                float3 _5313 = _2213._m0[_5296].xyz - in.m_2221;
                float _5316 = dot(_5313, _5313);
                float _5320 = _5316 * _2213._m0[_5296].w;
                float _5325 = fast::clamp(1.0 - (_5320 * _5320), 0.0, 1.0);
                float3 _5330 = _5313 * rsqrt(fast::max(_5316, 9.9999999392252902907785028219223e-09));
                float _5348 = fast::clamp((dot(-_5330, _2256._m0[_5296].xyz) * _2248._m0[_5296].w) + _2256._m0[_5296].w, 0.0, 1.0);
                float3 _5361 = _2248._m0[_5296].xyz * ((((_5325 * _5325) * _5348) * _5348) / fast::max(_5316, 9.9999997473787516355514526367188e-05));
                float3 _9500;
                if (_2757)
                {
                    float _9434;
                    do
                    {
                        uint _5399 = uint(_537._m21.z);
                        if (_5296 < _5399)
                        {
                            float _5421 = _537._m26[_5296].z * fast::max((_537._m15[_5296] * float4(in.m_2221, 1.0)).w, 0.0);
                            float4 _5445 = _537._m15[_5296] * float4((in.m_2221 + (_2752 * (_5421 * _537._m25.x))) + (_5330 * (_5421 * _537._m25.y)), 1.0);
                            float _5447 = _5445.w;
                            if (_5447 <= 0.0)
                            {
                                _9434 = 1.0;
                                break;
                            }
                            float3 _5456 = _5445.xyz / float3(_5447);
                            float _5458 = _5456.x;
                            bool _5459 = _5458 < 0.0;
                            bool _5466;
                            if (!_5459)
                            {
                                _5466 = _5458 > 1.0;
                            }
                            else
                            {
                                _5466 = _5459;
                            }
                            bool _5473;
                            if (!_5466)
                            {
                                _5473 = _5456.y < 0.0;
                            }
                            else
                            {
                                _5473 = _5466;
                            }
                            bool _5480;
                            if (!_5473)
                            {
                                _5480 = _5456.y > 1.0;
                            }
                            else
                            {
                                _5480 = _5473;
                            }
                            bool _5487;
                            if (!_5480)
                            {
                                _5487 = _5456.z > 1.0;
                            }
                            else
                            {
                                _5487 = _5480;
                            }
                            if (_5487)
                            {
                                _9434 = 1.0;
                                break;
                            }
                            float _5493 = _5456.z;
                            float2 _5666 = _537._m26[_5296].xy + (_5456.xy * _537._m23.zw);
                            float2 _5679 = _537._m22.xy * 0.5;
                            float4 _5692 = float4(_537._m26[_5296].xy + _5679, (_537._m26[_5296].xy + _537._m23.zw) - _5679);
                            float _9432;
                            do
                            {
                                int _5709 = int(_537._m25.z);
                                if (_5709 > 0)
                                {
                                    float2 _5743 = _537._m22.xy * _537._m25.w;
                                    float _5745 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _5753 = 1.0 / float(_5709);
                                    float _9430;
                                    float _9431;
                                    float2 _9433;
                                    _9433 = float2(cos(_5745), sin(_5745));
                                    _9431 = 0.0;
                                    _9430 = 0.0;
                                    for (int _9429 = 0; _9429 < _5709; )
                                    {
                                        float _5764 = (float(_9429) + 0.5) * _5753;
                                        float2 _5768 = _9433 * sqrt(_5764);
                                        float _5771 = 1.0 - (0.5 * _5764);
                                        _9433 = float2((_9433.x * (-0.7373688220977783203125)) - (_9433.y * 0.675490319728851318359375), (_9433.x * 0.675490319728851318359375) + (_9433.y * (-0.7373688220977783203125)));
                                        _9431 += _5771;
                                        _9430 += (_5771 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_5666 + (_5768 * _5743), _5692.xy, _5692.zw), _5493).xy, _5493));
                                        _9429++;
                                        continue;
                                    }
                                    _9432 = _9430 / _9431;
                                    break;
                                }
                                float _9428;
                                do
                                {
                                    int _5857 = int(_537._m22.z);
                                    if (_5857 <= 0)
                                    {
                                        float2 _5867 = fast::clamp(_5666, _5692.xy, _5692.zw);
                                        _9428 = spvDepthCast(_555).sample_compare(_555Smplr, float3(_5867, _5493).xy, _5493);
                                        break;
                                    }
                                    float2 _5880 = (_5666 / _537._m22.xy) + float2(0.5);
                                    float2 _5881 = floor(_5880);
                                    float2 _5886 = _5880 - _5881;
                                    float2 _5889 = _5881 - float2(0.5);
                                    bool _5893 = _5857 == 1;
                                    if (_5893)
                                    {
                                        float2 _5896 = _5886 * 2.0;
                                        _5841[0] = float2(3.0) - _5896;
                                        _5841[1] = float2(1.0) + _5896;
                                        _5842[0] = ((float2(2.0) - _5886) / _5841[0]) - float2(1.0);
                                        _5842[1] = (_5886 / _5841[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _5923 = _5886 * 3.0;
                                        _5841[0] = float2(4.0) - _5923;
                                        _5841[1] = float2(7.0);
                                        _5841[2] = float2(1.0) + _5923;
                                        _5842[0] = ((float2(3.0) - (_5886 * 2.0)) / _5841[0]) - float2(2.0);
                                        _5842[1] = (float2(3.0) + _5886) / _5841[1];
                                        _5842[2] = (_5886 / _5841[2]) + float2(2.0);
                                    }
                                    int _9614 = _5893 ? 2 : 3;
                                    int _9418;
                                    float _9421;
                                    _9421 = 0.0;
                                    _9418 = 0;
                                    float _9427;
                                    for (; _9418 < _9614; _9421 = _9427, _9418++)
                                    {
                                        _9427 = _9421;
                                        for (int _9424 = 0; _9424 < _9614; )
                                        {
                                            _9427 += ((_5841[_9424].x * _5841[_9418].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_5889 + float2(_5842[_9424].x, _5842[_9418].y)), _5692.xy, _5692.zw), _5493).xy, _5493));
                                            _9424++;
                                            continue;
                                        }
                                    }
                                    _9428 = _9421 * (_5893 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _9432 = _9428;
                                break;
                            } while(false);
                            _9434 = _9432;
                            break;
                        }
                        uint _5505 = _5296 - _5399;
                        if (_5505 >= uint(_537._m21.w))
                        {
                            _9434 = 1.0;
                            break;
                        }
                        float _5526 = _537._m27[_5505].w * length(in.m_2221 - _537._m27[_5505].xyz);
                        float3 _5544 = ((in.m_2221 + (_2752 * (_5526 * _537._m25.x))) + (_5330 * (_5526 * _537._m25.y))) - _537._m27[_5505].xyz;
                        float3 _5546 = abs(_5544);
                        float _5548 = _5546.x;
                        float _5550 = _5546.y;
                        bool _5551 = _5548 >= _5550;
                        bool _5559;
                        if (_5551)
                        {
                            _5559 = _5548 >= _5546.z;
                        }
                        else
                        {
                            _5559 = _5551;
                        }
                        float _9398;
                        int _9400;
                        if (_5559)
                        {
                            _9400 = (_5544.x > 0.0) ? 0 : 1;
                            _9398 = _5548;
                        }
                        else
                        {
                            float _5571 = _5546.z;
                            bool _5572 = _5550 >= _5571;
                            int _9401;
                            if (_5572)
                            {
                                _9401 = (_5544.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _9401 = (_5544.z > 0.0) ? 4 : 5;
                            }
                            _9400 = _9401;
                            _9398 = _5572 ? _5550 : _5571;
                        }
                        if (_9398 <= 0.0)
                        {
                            _9434 = 1.0;
                            break;
                        }
                        float2 _5609 = float2(dot(_5544, _1447[_9400]), dot(_5544, _1456[_9400])) / float2(_9398 * _537._m24.z);
                        float _5616 = _537._m28[_5505].z + (_537._m28[_5505].w / _9398);
                        if (_5616 > 1.0)
                        {
                            _9434 = 1.0;
                            break;
                        }
                        float2 _5634 = _537._m28[_5505].xy + (float2(float(spvSMod(_9400, 3)), float(_9400 / 3)) * _537._m24.xy);
                        float2 _6029 = _5634 + (float2(0.5 + (0.5 * _5609.x), 0.5 - (0.5 * _5609.y)) * _537._m24.xy);
                        float2 _6042 = _537._m22.xy * 0.5;
                        float4 _6055 = float4(_5634 + _6042, (_5634 + _537._m24.xy) - _6042);
                        float _9416;
                        do
                        {
                            int _6072 = int(_537._m25.z);
                            if (_6072 > 0)
                            {
                                float2 _6106 = _537._m22.xy * _537._m25.w;
                                float _6108 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6116 = 1.0 / float(_6072);
                                float _9414;
                                float _9415;
                                float2 _9417;
                                _9417 = float2(cos(_6108), sin(_6108));
                                _9415 = 0.0;
                                _9414 = 0.0;
                                for (int _9413 = 0; _9413 < _6072; )
                                {
                                    float _6127 = (float(_9413) + 0.5) * _6116;
                                    float2 _6131 = _9417 * sqrt(_6127);
                                    float _6134 = 1.0 - (0.5 * _6127);
                                    _9417 = float2((_9417.x * (-0.7373688220977783203125)) - (_9417.y * 0.675490319728851318359375), (_9417.x * 0.675490319728851318359375) + (_9417.y * (-0.7373688220977783203125)));
                                    _9415 += _6134;
                                    _9414 += (_6134 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_6029 + (_6131 * _6106), _6055.xy, _6055.zw), _5616).xy, _5616));
                                    _9413++;
                                    continue;
                                }
                                _9416 = _9414 / _9415;
                                break;
                            }
                            float _9412;
                            do
                            {
                                int _6220 = int(_537._m22.z);
                                if (_6220 <= 0)
                                {
                                    _9412 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_6029, _6055.xy, _6055.zw), _5616).xy, _5616);
                                    break;
                                }
                                float2 _6243 = (_6029 / _537._m22.xy) + float2(0.5);
                                float2 _6244 = floor(_6243);
                                float2 _6249 = _6243 - _6244;
                                float2 _6252 = _6244 - float2(0.5);
                                bool _6256 = _6220 == 1;
                                if (_6256)
                                {
                                    float2 _6259 = _6249 * 2.0;
                                    _6204[0] = float2(3.0) - _6259;
                                    _6204[1] = float2(1.0) + _6259;
                                    _6205[0] = ((float2(2.0) - _6249) / _6204[0]) - float2(1.0);
                                    _6205[1] = (_6249 / _6204[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6286 = _6249 * 3.0;
                                    _6204[0] = float2(4.0) - _6286;
                                    _6204[1] = float2(7.0);
                                    _6204[2] = float2(1.0) + _6286;
                                    _6205[0] = ((float2(3.0) - (_6249 * 2.0)) / _6204[0]) - float2(2.0);
                                    _6205[1] = (float2(3.0) + _6249) / _6204[1];
                                    _6205[2] = (_6249 / _6204[2]) + float2(2.0);
                                }
                                int _9617 = _6256 ? 2 : 3;
                                int _9402;
                                float _9405;
                                _9405 = 0.0;
                                _9402 = 0;
                                float _9411;
                                for (; _9402 < _9617; _9405 = _9411, _9402++)
                                {
                                    _9411 = _9405;
                                    for (int _9408 = 0; _9408 < _9617; )
                                    {
                                        _9411 += ((_6204[_9408].x * _6204[_9402].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_6252 + float2(_6205[_9408].x, _6205[_9402].y)), _6055.xy, _6055.zw), _5616).xy, _5616));
                                        _9408++;
                                        continue;
                                    }
                                }
                                _9412 = _9405 * (_6256 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _9416 = _9412;
                            break;
                        } while(false);
                        _9434 = _9416;
                        break;
                    } while(false);
                    _9500 = _5361 * _9434;
                }
                else
                {
                    _9500 = _5361;
                }
                float _2921 = dot(_8944, _5330);
                _2950 = _9257 + (((_8941 * fast::max(_2921, 0.0)) * _9500) + (_9500 * ((powr(fast::max(dot(_8944, fast::normalize(_5330 + _2741)), 0.0), _2701._m1.w) * _2701._m1.z) * step(0.0, _2921))));
            }
            _9256 = _9257;
        }
        else
        {
            _9256 = _2869;
        }
        _9255 = _9256;
    }
    else
    {
        float _2956 = fast::clamp(_219._m0[2].x, 0.0, 1.0);
        float _2960 = fast::clamp(_219._m0[1].w, 0.04500000178813934326171875, 1.0);
        float _2964 = _2960 * _2960;
        float3 _2969 = _8941 * (1.0 - _2956);
        float3 _2975 = mix(float3(0.039999999105930328369140625), _8941, float3(_2956));
        bool _2979 = _8763 > 0.0;
        float3 _8981;
        if (_2979)
        {
            float3 _2984 = dfdx(in.m_2221);
            float3 _2986 = dfdy(in.m_2221);
            float3 _2987 = cross(_2984, _2986);
            float3 _8982;
            if (dot(_2987, _2987) > 9.9999996826552253889678874634872e-21)
            {
                _8982 = fast::normalize((fast::normalize(_2987) * ((dot(_2987, _2741) < 0.0) ? (-1.0) : 1.0)) + (_8944 - _2642));
            }
            else
            {
                _8982 = _8944;
            }
            _8981 = _8982;
        }
        else
        {
            _8981 = _8944;
        }
        float _3013 = fast::max(dot(_8981, _2741), 9.9999997473787516355514526367188e-05);
        float _3022 = dot(_8981, _2734);
        float _3023 = fast::clamp(_3022, 0.0, 1.0);
        float _3028 = fast::clamp(dot(_8981, _2746), 0.0, 1.0);
        float _3033 = fast::clamp(dot(_2741, _2746), 0.0, 1.0);
        float _8985;
        float _8986;
        if (_2979)
        {
            _8986 = fast::max(_3013, 0.5);
            _8985 = fast::max(_3033, 0.5);
        }
        else
        {
            _8986 = _3013;
            _8985 = _3033;
        }
        float3 _6388 = float3(1.0) - _2975;
        float3 _6391 = _2975 + (_6388 * powr(1.0 - _8985, 5.0));
        float _6398 = _2964 * _2964;
        float _6403 = _6398 - 1.0;
        float _6405 = ((_3028 * _3028) * _6403) + 1.0;
        float _6425 = 1.0 - _6398;
        float _6429 = sqrt(((_8986 * _8986) * _6425) + _6398);
        float3 _3079 = (((((float3(1.0) - _6391) * _2969) * fast::clamp(dot(_8944, _2734), 0.0, 1.0)) + (((_6391 * ((_6398 / ((3.1415927410125732421875 * _6405) * _6405)) * (0.5 / fast::max((_3023 * _6429) + (_8986 * sqrt(((_3023 * _3023) * _6425) + _6398)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3023)) * _2796) * _8990;
        float3 _9081;
        if (_2979)
        {
            _9081 = _3079 + (((((_2969 * _2796) * _8990) * _8763) * fast::clamp(-_3022, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2741, _2734), 0.0, 1.0), 3.0))));
        }
        else
        {
            _9081 = _3079;
        }
        float3 _9016;
        float2 _9032;
        float3 _9044;
        if (_537._m29.x > 0.5)
        {
            float4 _6462 = _2091.sample(_2093, (((float2(_8986, _2960) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _6521 = (_537._m29.z * _8944.x) - (_537._m29.w * _8944.z);
            float _6534 = (_537._m29.w * _8944.x) + (_537._m29.z * _8944.z);
            float _6552 = 1.09254801273345947265625 * _6521;
            spvUnsafeArray<float, 9> _8479 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8944.y, 0.48860299587249755859375 * _6534, 0.48860299587249755859375 * _6521, _6552 * _8944.y, (1.09254801273345947265625 * _8944.y) * _6534, 0.3153919875621795654296875 * (((3.0 * _6534) * _6534) - 1.0), _6552 * _6534, 0.546274006366729736328125 * ((_6521 * _6521) - (_8944.y * _8944.y)) });
            spvUnsafeArray<float, 9> _6466 = _8479;
            float3 _8999;
            _8999 = float3(0.0);
            for (int _8998 = 0; _8998 < 9; )
            {
                _8999 += (_1986.read(uint2((int2(496, 256) + int2(_8998, 0))), 0).xyz * _6466[_8998]);
                _8998++;
                continue;
            }
            float3 _3133 = reflect(-_2741, _8981);
            float _6647 = _3133.x;
            float _6652 = _3133.z;
            float2 _6684 = float2((precise::atan2((_537._m29.z * _6647) - (_537._m29.w * _6652), -((_537._m29.w * _6647) + (_537._m29.z * _6652))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3133.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _6616 = _2960 * 5.0;
            int _6619 = min(int(_6616), 4);
            float2 _6705 = (_6684 * float2(_2047[_6619].zw)) - float2(0.5);
            float2 _6707 = floor(_6705);
            float2 _6710 = _6705 - _6707;
            int _6713 = int(_6707.x);
            int _6716 = int(_6707.y);
            int _9001;
            if (_6713 < 0)
            {
                _9001 = _6713 + _2047[_6619].z;
            }
            else
            {
                _9001 = _6713;
            }
            int _9002;
            if (_9001 >= _2047[_6619].z)
            {
                _9002 = _9001 - _2047[_6619].z;
            }
            else
            {
                _9002 = _9001;
            }
            int _6736 = _9002 + 1;
            int _9618 = (_6736 == _2047[_6619].z) ? 0 : _6736;
            int _6751 = min((_6716 + 1), (_2047[_6619].w - 1));
            int _6753 = max(_6716, 0);
            float3 _6806 = float3(_6710.x);
            int _6626 = _6619 + 1;
            float2 _6838 = (_6684 * float2(_2047[_6626].zw)) - float2(0.5);
            float2 _6840 = floor(_6838);
            float2 _6843 = _6838 - _6840;
            int _6846 = int(_6840.x);
            int _6849 = int(_6840.y);
            int _9008;
            if (_6846 < 0)
            {
                _9008 = _6846 + _2047[_6626].z;
            }
            else
            {
                _9008 = _6846;
            }
            int _9009;
            if (_9008 >= _2047[_6626].z)
            {
                _9009 = _9008 - _2047[_6626].z;
            }
            else
            {
                _9009 = _9008;
            }
            int _6869 = _9009 + 1;
            int _9619 = (_6869 == _2047[_6626].z) ? 0 : _6869;
            int _6884 = min((_6849 + 1), (_2047[_6626].w - 1));
            int _6886 = max(_6849, 0);
            float3 _6939 = float3(_6843.x);
            float3 _6641 = mix(mix(mix(_1986.read(uint2((_2047[_6619].xy + int2(_9002, _6753))), 0).xyz, _1986.read(uint2((_2047[_6619].xy + int2(_9618, _6753))), 0).xyz, _6806), mix(_1986.read(uint2((_2047[_6619].xy + int2(_9002, _6751))), 0).xyz, _1986.read(uint2((_2047[_6619].xy + int2(_9618, _6751))), 0).xyz, _6806), float3(_6710.y)), mix(mix(_1986.read(uint2((_2047[_6626].xy + int2(_9009, _6886))), 0).xyz, _1986.read(uint2((_2047[_6626].xy + int2(_9619, _6886))), 0).xyz, _6939), mix(_1986.read(uint2((_2047[_6626].xy + int2(_9009, _6884))), 0).xyz, _1986.read(uint2((_2047[_6626].xy + int2(_9619, _6884))), 0).xyz, _6939), float3(_6843.y)), float3(_6616 - float(_6619))) * _537._m29.y;
            _9044 = fast::max(_8999, float3(0.0)) * _537._m29.y;
            _9032 = _6462.xy;
            _9016 = _6641;
        }
        else
        {
            float4 _6957 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _2960) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _6959 = _6957.x;
            float3 _6994 = mix(_537._m9.xyz, _537._m8.xyz, float3((_8944.y * 0.5) + 0.5)) * _537._m8.w;
            _9044 = _6994;
            _9032 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_6959 * _6959, exp2((-9.27999973297119140625) * _8986)) * _6959) + _6957.y)) + _6957.zw;
            _9016 = mix(mix(_537._m9.xyz, _537._m8.xyz, float3((reflect(-_2741, _8981).y * 0.5) + 0.5)) * _537._m8.w, _6994, float3(_2960));
        }
        bool _3159 = _2701._m6.w > 0.5;
        bool _3165;
        if (_3159)
        {
            _3165 = _537._m33.z > 0.5;
        }
        else
        {
            _3165 = _3159;
        }
        float3 _9053;
        if (_3165)
        {
            float3 _9029;
            do
            {
                float _7073 = ((_537._m32.x * (1.0 - smoothstep(_537._m33.x * 0.5, _537._m33.x, abs(dot(_537._m31.xyz, in.m_2221) - _537._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2752, _537._m31.xyz))) * (1.0 - smoothstep(_537._m32.y * 0.5, _537._m32.y, _2960));
                if (_7073 <= 0.0)
                {
                    _9029 = _9016;
                    break;
                }
                float4 _7098 = _537._m30 * float4(in.m_2221 + ((_8944 - (_537._m31.xyz * dot(_8944, _537._m31.xyz))) * _537._m32.w), 1.0);
                float2 _7111 = ((float2(_7098.x, -_7098.y) / float2(_7098.w)) * 0.5) + float2(0.5);
                float _7115 = _537._m32.z * _2960;
                float3 _9027;
                float _9028;
                _9028 = 0.0;
                _9027 = float3(0.0);
                for (int _9026 = 0; _9026 < 12; )
                {
                    float _7122 = float(_9026);
                    float _7130 = _7122 * 2.3999631404876708984375;
                    float2 _7142 = _7111 + (float2(cos(_7130) * _537._m33.y, sin(_7130)) * (sqrt((_7122 + 0.5) * 0.083333335816860198974609375) * _7115));
                    float2 _7147 = fast::min(_7142, float2(1.0) - _7142);
                    float _7153 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_7147.x, _7147.y));
                    float4 _7161 = _2537.sample(_303, fast::clamp(_7142, float2(0.0), float2(1.0)), level(0.0));
                    float3 _7163 = _7161.xyz;
                    _9028 += (_7161.w * _7153);
                    _9027 += ((_7163 / (float3(1.0) - fast::min(_7163, float3(0.99500000476837158203125)))) * _7153);
                    _9026++;
                    continue;
                }
                _9029 = mix(_9016, (_9027 * float3(0.083333335816860198974609375)) + (_9016 * (1.0 - (_9028 * 0.083333335816860198974609375))), float3(_7073));
                break;
            } while(false);
            _9053 = _9029;
        }
        else
        {
            _9053 = _9016;
        }
        float3 _3185 = (_2975 * _9032.x) + float3(_9032.y);
        float3 _3201 = _9081 + (((((float3(1.0) - _3185) * _2969) * _9044) + (_3185 * _9053)) * _9067);
        float3 _9258;
        if (_537._m13.w > 0.5)
        {
            float2 _7227 = fast::clamp(floor(gl_FragCoord.xy * _537._m12.xy), float2(0.0), _537._m13.xy - float2(1.0));
            uint _7255 = uint((((fast::clamp(floor((log2(fast::max(dot(_537._m11.xyz, in.m_2221) + _537._m11.w, 9.9999999747524270787835121154785e-07)) * _537._m12.z) + _537._m12.w), 0.0, _537._m13.z - 1.0) * _537._m13.y) + _7227.y) * _537._m13.x) + _7227.x);
            uint _7257 = _7255 >> uint(2);
            uint _7259 = _7255 & 3u;
            uint _7263 = _2351._m0[_7257][_7259] & 65535u;
            uint _7265 = _2351._m0[_7257][_7259] >> uint(16);
            float3 _9203;
            _9203 = _3201;
            float3 _3301;
            spvUnsafeArray<float2, 3> _7829;
            spvUnsafeArray<float2, 3> _7830;
            spvUnsafeArray<float2, 3> _8192;
            spvUnsafeArray<float2, 3> _8193;
            for (uint _9084 = _7263; _9084 < (_7263 + _7265); _9203 = _3301, _9084++)
            {
                uint _7271 = _9084 / 3u;
                uint _7284 = (_2373._m0[_7271 >> uint(2)][_7271 & 3u] >> ((_9084 - (_7271 * 3u)) * 10u)) & 1023u;
                float3 _7301 = _2213._m0[_7284].xyz - in.m_2221;
                float _7304 = dot(_7301, _7301);
                float _7308 = _7304 * _2213._m0[_7284].w;
                float _7313 = fast::clamp(1.0 - (_7308 * _7308), 0.0, 1.0);
                float3 _7318 = _7301 * rsqrt(fast::max(_7304, 9.9999999392252902907785028219223e-09));
                float _7336 = fast::clamp((dot(-_7318, _2256._m0[_7284].xyz) * _2248._m0[_7284].w) + _2256._m0[_7284].w, 0.0, 1.0);
                float3 _7349 = _2248._m0[_7284].xyz * ((((_7313 * _7313) * _7336) * _7336) / fast::max(_7304, 9.9999997473787516355514526367188e-05));
                float3 _9201;
                if (_2757)
                {
                    float _9121;
                    do
                    {
                        uint _7387 = uint(_537._m21.z);
                        if (_7284 < _7387)
                        {
                            float _7409 = _537._m26[_7284].z * fast::max((_537._m15[_7284] * float4(in.m_2221, 1.0)).w, 0.0);
                            float4 _7433 = _537._m15[_7284] * float4((in.m_2221 + (_2752 * (_7409 * _537._m25.x))) + (_7318 * (_7409 * _537._m25.y)), 1.0);
                            float _7435 = _7433.w;
                            if (_7435 <= 0.0)
                            {
                                _9121 = 1.0;
                                break;
                            }
                            float3 _7444 = _7433.xyz / float3(_7435);
                            float _7446 = _7444.x;
                            bool _7447 = _7446 < 0.0;
                            bool _7454;
                            if (!_7447)
                            {
                                _7454 = _7446 > 1.0;
                            }
                            else
                            {
                                _7454 = _7447;
                            }
                            bool _7461;
                            if (!_7454)
                            {
                                _7461 = _7444.y < 0.0;
                            }
                            else
                            {
                                _7461 = _7454;
                            }
                            bool _7468;
                            if (!_7461)
                            {
                                _7468 = _7444.y > 1.0;
                            }
                            else
                            {
                                _7468 = _7461;
                            }
                            bool _7475;
                            if (!_7468)
                            {
                                _7475 = _7444.z > 1.0;
                            }
                            else
                            {
                                _7475 = _7468;
                            }
                            if (_7475)
                            {
                                _9121 = 1.0;
                                break;
                            }
                            float _7481 = _7444.z;
                            float2 _7654 = _537._m26[_7284].xy + (_7444.xy * _537._m23.zw);
                            float2 _7667 = _537._m22.xy * 0.5;
                            float4 _7680 = float4(_537._m26[_7284].xy + _7667, (_537._m26[_7284].xy + _537._m23.zw) - _7667);
                            float _9119;
                            do
                            {
                                int _7697 = int(_537._m25.z);
                                if (_7697 > 0)
                                {
                                    float2 _7731 = _537._m22.xy * _537._m25.w;
                                    float _7733 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7741 = 1.0 / float(_7697);
                                    float _9117;
                                    float _9118;
                                    float2 _9120;
                                    _9120 = float2(cos(_7733), sin(_7733));
                                    _9118 = 0.0;
                                    _9117 = 0.0;
                                    for (int _9116 = 0; _9116 < _7697; )
                                    {
                                        float _7752 = (float(_9116) + 0.5) * _7741;
                                        float2 _7756 = _9120 * sqrt(_7752);
                                        float _7759 = 1.0 - (0.5 * _7752);
                                        _9120 = float2((_9120.x * (-0.7373688220977783203125)) - (_9120.y * 0.675490319728851318359375), (_9120.x * 0.675490319728851318359375) + (_9120.y * (-0.7373688220977783203125)));
                                        _9118 += _7759;
                                        _9117 += (_7759 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_7654 + (_7756 * _7731), _7680.xy, _7680.zw), _7481).xy, _7481));
                                        _9116++;
                                        continue;
                                    }
                                    _9119 = _9117 / _9118;
                                    break;
                                }
                                float _9115;
                                do
                                {
                                    int _7845 = int(_537._m22.z);
                                    if (_7845 <= 0)
                                    {
                                        float2 _7855 = fast::clamp(_7654, _7680.xy, _7680.zw);
                                        _9115 = spvDepthCast(_555).sample_compare(_555Smplr, float3(_7855, _7481).xy, _7481);
                                        break;
                                    }
                                    float2 _7868 = (_7654 / _537._m22.xy) + float2(0.5);
                                    float2 _7869 = floor(_7868);
                                    float2 _7874 = _7868 - _7869;
                                    float2 _7877 = _7869 - float2(0.5);
                                    bool _7881 = _7845 == 1;
                                    if (_7881)
                                    {
                                        float2 _7884 = _7874 * 2.0;
                                        _7829[0] = float2(3.0) - _7884;
                                        _7829[1] = float2(1.0) + _7884;
                                        _7830[0] = ((float2(2.0) - _7874) / _7829[0]) - float2(1.0);
                                        _7830[1] = (_7874 / _7829[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7911 = _7874 * 3.0;
                                        _7829[0] = float2(4.0) - _7911;
                                        _7829[1] = float2(7.0);
                                        _7829[2] = float2(1.0) + _7911;
                                        _7830[0] = ((float2(3.0) - (_7874 * 2.0)) / _7829[0]) - float2(2.0);
                                        _7830[1] = (float2(3.0) + _7874) / _7829[1];
                                        _7830[2] = (_7874 / _7829[2]) + float2(2.0);
                                    }
                                    int _9621 = _7881 ? 2 : 3;
                                    int _9105;
                                    float _9108;
                                    _9108 = 0.0;
                                    _9105 = 0;
                                    float _9114;
                                    for (; _9105 < _9621; _9108 = _9114, _9105++)
                                    {
                                        _9114 = _9108;
                                        for (int _9111 = 0; _9111 < _9621; )
                                        {
                                            _9114 += ((_7829[_9111].x * _7829[_9105].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_7877 + float2(_7830[_9111].x, _7830[_9105].y)), _7680.xy, _7680.zw), _7481).xy, _7481));
                                            _9111++;
                                            continue;
                                        }
                                    }
                                    _9115 = _9108 * (_7881 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _9119 = _9115;
                                break;
                            } while(false);
                            _9121 = _9119;
                            break;
                        }
                        uint _7493 = _7284 - _7387;
                        if (_7493 >= uint(_537._m21.w))
                        {
                            _9121 = 1.0;
                            break;
                        }
                        float _7514 = _537._m27[_7493].w * length(in.m_2221 - _537._m27[_7493].xyz);
                        float3 _7532 = ((in.m_2221 + (_2752 * (_7514 * _537._m25.x))) + (_7318 * (_7514 * _537._m25.y))) - _537._m27[_7493].xyz;
                        float3 _7534 = abs(_7532);
                        float _7536 = _7534.x;
                        float _7538 = _7534.y;
                        bool _7539 = _7536 >= _7538;
                        bool _7547;
                        if (_7539)
                        {
                            _7547 = _7536 >= _7534.z;
                        }
                        else
                        {
                            _7547 = _7539;
                        }
                        float _9085;
                        int _9087;
                        if (_7547)
                        {
                            _9087 = (_7532.x > 0.0) ? 0 : 1;
                            _9085 = _7536;
                        }
                        else
                        {
                            float _7559 = _7534.z;
                            bool _7560 = _7538 >= _7559;
                            int _9088;
                            if (_7560)
                            {
                                _9088 = (_7532.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _9088 = (_7532.z > 0.0) ? 4 : 5;
                            }
                            _9087 = _9088;
                            _9085 = _7560 ? _7538 : _7559;
                        }
                        if (_9085 <= 0.0)
                        {
                            _9121 = 1.0;
                            break;
                        }
                        float2 _7597 = float2(dot(_7532, _1447[_9087]), dot(_7532, _1456[_9087])) / float2(_9085 * _537._m24.z);
                        float _7604 = _537._m28[_7493].z + (_537._m28[_7493].w / _9085);
                        if (_7604 > 1.0)
                        {
                            _9121 = 1.0;
                            break;
                        }
                        float2 _7622 = _537._m28[_7493].xy + (float2(float(spvSMod(_9087, 3)), float(_9087 / 3)) * _537._m24.xy);
                        float2 _8017 = _7622 + (float2(0.5 + (0.5 * _7597.x), 0.5 - (0.5 * _7597.y)) * _537._m24.xy);
                        float2 _8030 = _537._m22.xy * 0.5;
                        float4 _8043 = float4(_7622 + _8030, (_7622 + _537._m24.xy) - _8030);
                        float _9103;
                        do
                        {
                            int _8060 = int(_537._m25.z);
                            if (_8060 > 0)
                            {
                                float2 _8094 = _537._m22.xy * _537._m25.w;
                                float _8096 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _537._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8104 = 1.0 / float(_8060);
                                float _9101;
                                float _9102;
                                float2 _9104;
                                _9104 = float2(cos(_8096), sin(_8096));
                                _9102 = 0.0;
                                _9101 = 0.0;
                                for (int _9100 = 0; _9100 < _8060; )
                                {
                                    float _8115 = (float(_9100) + 0.5) * _8104;
                                    float2 _8119 = _9104 * sqrt(_8115);
                                    float _8122 = 1.0 - (0.5 * _8115);
                                    _9104 = float2((_9104.x * (-0.7373688220977783203125)) - (_9104.y * 0.675490319728851318359375), (_9104.x * 0.675490319728851318359375) + (_9104.y * (-0.7373688220977783203125)));
                                    _9102 += _8122;
                                    _9101 += (_8122 * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_8017 + (_8119 * _8094), _8043.xy, _8043.zw), _7604).xy, _7604));
                                    _9100++;
                                    continue;
                                }
                                _9103 = _9101 / _9102;
                                break;
                            }
                            float _9099;
                            do
                            {
                                int _8208 = int(_537._m22.z);
                                if (_8208 <= 0)
                                {
                                    _9099 = spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_8017, _8043.xy, _8043.zw), _7604).xy, _7604);
                                    break;
                                }
                                float2 _8231 = (_8017 / _537._m22.xy) + float2(0.5);
                                float2 _8232 = floor(_8231);
                                float2 _8237 = _8231 - _8232;
                                float2 _8240 = _8232 - float2(0.5);
                                bool _8244 = _8208 == 1;
                                if (_8244)
                                {
                                    float2 _8247 = _8237 * 2.0;
                                    _8192[0] = float2(3.0) - _8247;
                                    _8192[1] = float2(1.0) + _8247;
                                    _8193[0] = ((float2(2.0) - _8237) / _8192[0]) - float2(1.0);
                                    _8193[1] = (_8237 / _8192[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8274 = _8237 * 3.0;
                                    _8192[0] = float2(4.0) - _8274;
                                    _8192[1] = float2(7.0);
                                    _8192[2] = float2(1.0) + _8274;
                                    _8193[0] = ((float2(3.0) - (_8237 * 2.0)) / _8192[0]) - float2(2.0);
                                    _8193[1] = (float2(3.0) + _8237) / _8192[1];
                                    _8193[2] = (_8237 / _8192[2]) + float2(2.0);
                                }
                                int _9624 = _8244 ? 2 : 3;
                                int _9089;
                                float _9092;
                                _9092 = 0.0;
                                _9089 = 0;
                                float _9098;
                                for (; _9089 < _9624; _9092 = _9098, _9089++)
                                {
                                    _9098 = _9092;
                                    for (int _9095 = 0; _9095 < _9624; )
                                    {
                                        _9098 += ((_8192[_9095].x * _8192[_9089].y) * spvDepthCast(_555).sample_compare(_555Smplr, float3(fast::clamp(_537._m22.xy * (_8240 + float2(_8193[_9095].x, _8193[_9089].y)), _8043.xy, _8043.zw), _7604).xy, _7604));
                                        _9095++;
                                        continue;
                                    }
                                }
                                _9099 = _9092 * (_8244 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _9103 = _9099;
                            break;
                        } while(false);
                        _9121 = _9103;
                        break;
                    } while(false);
                    _9201 = _7349 * _9121;
                }
                else
                {
                    _9201 = _7349;
                }
                float3 _3253 = fast::normalize(_7318 + _2741);
                float _3258 = fast::clamp(dot(_8944, _7318), 0.0, 1.0);
                float _3263 = fast::clamp(dot(_8944, _3253), 0.0, 1.0);
                float3 _8379 = _2975 + (_6388 * powr(1.0 - fast::clamp(dot(_2741, _3253), 0.0, 1.0), 5.0));
                float _8393 = ((_3263 * _3263) * _6403) + 1.0;
                _3301 = _9203 + (((((float3(1.0) - _8379) * _2969) + ((_8379 * ((_6398 / ((3.1415927410125732421875 * _8393) * _8393)) * (0.5 / fast::max((_3258 * _6429) + (_8986 * sqrt(((_3258 * _3258) * _6425) + _6398)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3258) * _9201);
            }
            _9258 = _9203;
        }
        else
        {
            _9258 = _3201;
        }
        _9255 = _9258;
    }
    float _3327 = -length(_2740);
    float _9304;
    if (_537._m9.w != 0.0)
    {
        float _3351 = _537._m9.w * (in.m_2221 - _537._m6.xyz).y;
        float _9301;
        if (abs(_3351) < 9.9999997473787516355514526367188e-05)
        {
            _9301 = 1.0 - (0.5 * _3351);
        }
        else
        {
            _9301 = (1.0 - exp(fast::min(-_3351, 60.0))) / _3351;
        }
        _9304 = 1.0 - exp((_3327 * (_537._m7.w * exp(fast::min((-_537._m9.w) * (_537._m6.y - _537._m6.w), 30.0)))) * _9301);
    }
    else
    {
        _9304 = 1.0 - exp(_3327 * _537._m7.w);
    }
    float3 _3402 = mix(mix(_9255, _8941, float3(_2701._m1.y)), _537._m7.xyz, float3(_9304));
    float3 _9305;
    if (_537._m33.w > 0.5)
    {
        _9305 = _3402 / (float3(1.0) + _3402);
    }
    else
    {
        _9305 = _3402;
    }
    out.m_3414 = float4(_9305, in.m_2603.w);
    float2 _9397;
    do
    {
        if (in.m_3424.w <= 0.0)
        {
            _9397 = float2(0.0);
            break;
        }
        _9397 = ((in.m_3424.xy / float2(in.m_3424.w)) - (in.m_3423.xy / float2(in.m_3423.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3422 = _9397;
    return out;
}

