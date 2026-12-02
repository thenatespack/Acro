// Generated from decal.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 6fc0838726857110
// glsl-fnv1a64: 0c25c26eb52d7739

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

struct _163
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
};

struct _1701
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
};

struct _2177
{
    uint4 _m0[1024];
};

struct _2211
{
    uint4 _m0[1024];
};

struct _2231
{
    float4 _m0[1024];
};

struct _2266
{
    float4 _m0[1024];
};

struct _2274
{
    float4 _m0[1024];
};

constant spvUnsafeArray<float3, 6> _1081 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1090 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1502 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_2395 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _1701& _1703 [[buffer(2)]], constant _2231& _2233 [[buffer(3)]], constant _2266& _2268 [[buffer(4)]], constant _2274& _2276 [[buffer(5)]], constant _2177& _2179 [[buffer(6)]], constant _2211& _2213 [[buffer(7)]], constant _163& _165 [[buffer(15)]], texture2d<float> _186 [[texture(0)]], texture2d<float> _1902 [[texture(1)]], texture2d<float> _1670 [[texture(2)]], texture2d<float> _1440 [[texture(6)]], texture2d<float> _1546 [[texture(7)]], sampler _186Smplr [[sampler(0)]], sampler _1442 [[sampler(1)]], sampler _1548 [[sampler(7)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    int2 _1736 = int2(_1670.get_width(), _1670.get_height());
    int2 _1740 = int2(gl_FragCoord.xy);
    int2 _2449 = _1736 - int2(1);
    int2 _2450 = clamp(_1740, int2(0), _2449);
    float _2464 = float(_1736.x);
    float _2474 = float(_1736.y);
    float4 _2486 = _1703._m2 * float4((((float(_2450.x) + 0.5) / _2464) * 2.0) - 1.0, 1.0 - (((float(_2450.y) + 0.5) / _2474) * 2.0), _1670.read(uint2(_2450), 0).x, 1.0);
    float3 _2492 = _2486.xyz / float3(_2486.w);
    float4 _2501 = float4(_2492, 1.0);
    float4 _2502 = _1703._m1 * _2501;
    if (any(abs(_2502.xyz) > float3(0.5)))
    {
        discard_fragment();
    }
    int2 _2513 = clamp(_1740 + int2(1, 0), int2(0), _2449);
    float4 _2549 = _1703._m2 * float4((((float(_2513.x) + 0.5) / _2464) * 2.0) - 1.0, 1.0 - (((float(_2513.y) + 0.5) / _2474) * 2.0), _1670.read(uint2(_2513), 0).x, 1.0);
    int2 _2565 = clamp(_1740 - int2(1, 0), int2(0), _2449);
    float4 _2601 = _1703._m2 * float4((((float(_2565.x) + 0.5) / _2464) * 2.0) - 1.0, 1.0 - (((float(_2565.y) + 0.5) / _2474) * 2.0), _1670.read(uint2(_2565), 0).x, 1.0);
    int2 _2617 = clamp(_1740 + int2(0, 1), int2(0), _2449);
    float4 _2653 = _1703._m2 * float4((((float(_2617.x) + 0.5) / _2464) * 2.0) - 1.0, 1.0 - (((float(_2617.y) + 0.5) / _2474) * 2.0), _1670.read(uint2(_2617), 0).x, 1.0);
    int2 _2669 = clamp(_1740 - int2(0, 1), int2(0), _2449);
    float4 _2705 = _1703._m2 * float4((((float(_2669.x) + 0.5) / _2464) * 2.0) - 1.0, 1.0 - (((float(_2669.y) + 0.5) / _2474) * 2.0), _1670.read(uint2(_2669), 0).x, 1.0);
    float3 _1793 = (_2549.xyz / float3(_2549.w)) - _2492;
    float3 _1797 = _2492 - (_2601.xyz / float3(_2601.w));
    float3 _1801 = (_2653.xyz / float3(_2653.w)) - _2492;
    float3 _1805 = _2492 - (_2705.xyz / float3(_2705.w));
    float3 _1817 = select(_1797, _1793, bool3(dot(_1793, _1793) < dot(_1797, _1797)));
    float3 _1829 = select(_1805, _1801, bool3(dot(_1801, _1801) < dot(_1805, _1805)));
    float3 _1835 = _165._m6.xyz - _2492;
    float3 _1839 = cross(_1817, _1829);
    float3 _5738;
    if (dot(_1839, _1839) > 9.9999996826552253889678874634872e-21)
    {
        _5738 = fast::normalize(_1839);
    }
    else
    {
        _5738 = fast::normalize(_1835);
    }
    float3 _5743;
    if (dot(_5738, _1835) < 0.0)
    {
        _5743 = -_5738;
    }
    else
    {
        _5743 = _5738;
    }
    float3 _1863 = fast::normalize(_1835);
    float2 _1880 = _2502.xy;
    float4 _5741;
    if (_1703._m4.w > 0.5)
    {
        _5741 = _1902.sample(_1442, float2(_2502.x + 0.5, 0.5 - _2502.y), gradient2d(((_1703._m1 * float4(_2492 + _1817, 1.0)).xy - _1880) * float2(1.0, -1.0), ((_1703._m1 * float4(_2492 + _1829, 1.0)).xy - _1880) * float2(1.0, -1.0)));
    }
    else
    {
        _5741 = float4(1.0);
    }
    float3 _1919 = _1703._m3.xyz * _5741.xyz;
    float _1925 = _1703._m3.w * _5741.w;
    float _5744;
    if (_1703._m4.z > 0.0)
    {
        _5744 = _1925 * fast::clamp(dot(_5743, -_1703._m5.xyz) / _1703._m4.z, 0.0, 1.0);
    }
    else
    {
        _5744 = _1925;
    }
    if (_5744 <= 0.0)
    {
        discard_fragment();
    }
    float _1954 = _1703._m4.y * _1703._m4.y;
    float3 _1962 = fast::normalize(_165._m4.xyz);
    float3 _1967 = fast::normalize(_1962 + _1863);
    float _5858;
    if (_165._m5.w > 0.5)
    {
        float _5801;
        do
        {
            int _2762 = int(_165._m21.x);
            float _2770 = dot(_165._m20.xyz, _2492) + _165._m20.w;
            int _5748;
            _5748 = 0;
            for (;;)
            {
                bool _2776 = _5748 < (_2762 - 1);
                bool _2784;
                if (_2776)
                {
                    _2784 = _2770 > _165._m16[_5748];
                }
                else
                {
                    _2784 = _2776;
                }
                if (_2784)
                {
                    _5748++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_2770 > _165._m16[_5748])
            {
                _5801 = 1.0;
                break;
            }
            float _2905;
            bool _2906;
            float _2802 = dot(_5743, _1962);
            float _2808 = sqrt(fast::max(1.0 - (_2802 * _2802), 0.0));
            float _5750;
            do
            {
                _2905 = _165._m25.z;
                _2906 = _2905 <= 0.0;
                if (_2906)
                {
                    _5750 = _165._m22.z;
                    break;
                }
                _5750 = fast::max(_165._m25.w * (length(float3(_165._m14[_5748][0].x, _165._m14[_5748][1].x, _165._m14[_5748][2].x)) / length(float3(_165._m14[0][0].x, _165._m14[0][1].x, _165._m14[0][2].x))), fast::min(_165._m25.w, 1.0));
                break;
            } while(false);
            float _5768;
            do
            {
                float4 _2963 = _165._m14[_5748] * float4(_2492 + (_5743 * (_165._m18[_5748] * (1.0 + (_5750 * _2808)))), 1.0);
                float _2966 = _2963.x;
                bool _2967 = _2966 < 0.0;
                bool _2974;
                if (!_2967)
                {
                    _2974 = _2966 > 1.0;
                }
                else
                {
                    _2974 = _2967;
                }
                bool _2981;
                if (!_2974)
                {
                    _2981 = _2963.y < 0.0;
                }
                else
                {
                    _2981 = _2974;
                }
                bool _2988;
                if (!_2981)
                {
                    _2988 = _2963.y > 1.0;
                }
                else
                {
                    _2988 = _2981;
                }
                if (_2988)
                {
                    _5768 = 1.0;
                    break;
                }
                float2 _3001 = float2(float(_5748 & 1), float(_5748 >> 1)) * _165._m23.xy;
                float _3008 = fast::min(_2963.z, 1.0) - _165._m19[_5748];
                float2 _3031 = _3001 + (_2963.xy * _165._m23.xy);
                float2 _3044 = _165._m22.xy * 0.5;
                float4 _3057 = float4(_3001 + _3044, (_3001 + _165._m23.xy) - _3044);
                float _5766;
                do
                {
                    int _3074 = int(_2905);
                    if (_3074 > 0)
                    {
                        float2 _3108 = _165._m22.xy * _5750;
                        float _3110 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _3118 = 1.0 / float(_3074);
                        float _5764;
                        float _5765;
                        float2 _5767;
                        _5767 = float2(cos(_3110), sin(_3110));
                        _5765 = 0.0;
                        _5764 = 0.0;
                        for (int _5763 = 0; _5763 < _3074; )
                        {
                            float _3129 = (float(_5763) + 0.5) * _3118;
                            float2 _3133 = _5767 * sqrt(_3129);
                            float _3136 = 1.0 - (0.5 * _3129);
                            _5767 = float2((_5767.x * (-0.7373688220977783203125)) - (_5767.y * 0.675490319728851318359375), (_5767.x * 0.675490319728851318359375) + (_5767.y * (-0.7373688220977783203125)));
                            _5765 += _3136;
                            _5764 += (_3136 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3031 + (_3133 * _3108), _3057.xy, _3057.zw), _3008).xy, _3008));
                            _5763++;
                            continue;
                        }
                        _5766 = _5764 / _5765;
                        break;
                    }
                    float _5762;
                    do
                    {
                        int _3215 = int(_165._m22.z);
                        if (_3215 <= 0)
                        {
                            _5762 = spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3031, _3057.xy, _3057.zw), _3008).xy, _3008);
                            break;
                        }
                        float2 _3238 = (_3031 / _165._m22.xy) + float2(0.5);
                        float2 _3239 = floor(_3238);
                        float2 _3244 = _3238 - _3239;
                        float2 _3247 = _3239 - float2(0.5);
                        bool _3251 = _3215 == 1;
                        spvUnsafeArray<float2, 3> _3199;
                        spvUnsafeArray<float2, 3> _3200;
                        if (_3251)
                        {
                            float2 _3254 = _3244 * 2.0;
                            _3199[0] = float2(3.0) - _3254;
                            _3199[1] = float2(1.0) + _3254;
                            _3200[0] = ((float2(2.0) - _3244) / _3199[0]) - float2(1.0);
                            _3200[1] = (_3244 / _3199[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _3281 = _3244 * 3.0;
                            _3199[0] = float2(4.0) - _3281;
                            _3199[1] = float2(7.0);
                            _3199[2] = float2(1.0) + _3281;
                            _3200[0] = ((float2(3.0) - (_3244 * 2.0)) / _3199[0]) - float2(2.0);
                            _3200[1] = (float2(3.0) + _3244) / _3199[1];
                            _3200[2] = (_3244 / _3199[2]) + float2(2.0);
                        }
                        int _6138 = _3251 ? 2 : 3;
                        int _5752;
                        float _5755;
                        _5755 = 0.0;
                        _5752 = 0;
                        float _5761;
                        for (; _5752 < _6138; _5755 = _5761, _5752++)
                        {
                            _5761 = _5755;
                            for (int _5758 = 0; _5758 < _6138; )
                            {
                                _5761 += ((_3199[_5758].x * _3199[_5752].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_3247 + float2(_3200[_5758].x, _3200[_5752].y)), _3057.xy, _3057.zw), _3008).xy, _3008));
                                _5758++;
                                continue;
                            }
                        }
                        _5762 = _5755 * (_3251 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _5766 = _5762;
                    break;
                } while(false);
                _5768 = _5766;
                break;
            } while(false);
            float _5799;
            if (_2770 > _165._m17[_5748])
            {
                float _2844 = (_2770 - _165._m17[_5748]) / (_165._m16[_5748] - _165._m17[_5748]);
                int _2846 = _5748 + 1;
                float _5800;
                if (_2846 < _2762)
                {
                    float _5779;
                    do
                    {
                        if (_2906)
                        {
                            _5779 = _165._m22.z;
                            break;
                        }
                        _5779 = fast::max(_165._m25.w * (length(float3(_165._m14[_2846][0].x, _165._m14[_2846][1].x, _165._m14[_2846][2].x)) / length(float3(_165._m14[0][0].x, _165._m14[0][1].x, _165._m14[0][2].x))), fast::min(_165._m25.w, 1.0));
                        break;
                    } while(false);
                    float _5798;
                    do
                    {
                        float4 _3442 = _165._m14[_2846] * float4(_2492 + (_5743 * (_165._m18[_2846] * (1.0 + (_5779 * _2808)))), 1.0);
                        float _3445 = _3442.x;
                        bool _3446 = _3445 < 0.0;
                        bool _3453;
                        if (!_3446)
                        {
                            _3453 = _3445 > 1.0;
                        }
                        else
                        {
                            _3453 = _3446;
                        }
                        bool _3460;
                        if (!_3453)
                        {
                            _3460 = _3442.y < 0.0;
                        }
                        else
                        {
                            _3460 = _3453;
                        }
                        bool _3467;
                        if (!_3460)
                        {
                            _3467 = _3442.y > 1.0;
                        }
                        else
                        {
                            _3467 = _3460;
                        }
                        if (_3467)
                        {
                            _5798 = 1.0;
                            break;
                        }
                        float2 _3480 = float2(float(_2846 & 1), float(_2846 >> 1)) * _165._m23.xy;
                        float _3487 = fast::min(_3442.z, 1.0) - _165._m19[_2846];
                        float2 _3510 = _3480 + (_3442.xy * _165._m23.xy);
                        float2 _3523 = _165._m22.xy * 0.5;
                        float4 _3536 = float4(_3480 + _3523, (_3480 + _165._m23.xy) - _3523);
                        float _5796;
                        do
                        {
                            int _3553 = int(_2905);
                            if (_3553 > 0)
                            {
                                float2 _3587 = _165._m22.xy * _5779;
                                float _3589 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _3597 = 1.0 / float(_3553);
                                float _5794;
                                float _5795;
                                float2 _5797;
                                _5797 = float2(cos(_3589), sin(_3589));
                                _5795 = 0.0;
                                _5794 = 0.0;
                                for (int _5793 = 0; _5793 < _3553; )
                                {
                                    float _3608 = (float(_5793) + 0.5) * _3597;
                                    float2 _3612 = _5797 * sqrt(_3608);
                                    float _3615 = 1.0 - (0.5 * _3608);
                                    _5797 = float2((_5797.x * (-0.7373688220977783203125)) - (_5797.y * 0.675490319728851318359375), (_5797.x * 0.675490319728851318359375) + (_5797.y * (-0.7373688220977783203125)));
                                    _5795 += _3615;
                                    _5794 += (_3615 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3510 + (_3612 * _3587), _3536.xy, _3536.zw), _3487).xy, _3487));
                                    _5793++;
                                    continue;
                                }
                                _5796 = _5794 / _5795;
                                break;
                            }
                            float _5792;
                            do
                            {
                                int _3694 = int(_165._m22.z);
                                if (_3694 <= 0)
                                {
                                    _5792 = spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_3510, _3536.xy, _3536.zw), _3487).xy, _3487);
                                    break;
                                }
                                float2 _3717 = (_3510 / _165._m22.xy) + float2(0.5);
                                float2 _3718 = floor(_3717);
                                float2 _3723 = _3717 - _3718;
                                float2 _3726 = _3718 - float2(0.5);
                                bool _3730 = _3694 == 1;
                                spvUnsafeArray<float2, 3> _3678;
                                spvUnsafeArray<float2, 3> _3679;
                                if (_3730)
                                {
                                    float2 _3733 = _3723 * 2.0;
                                    _3678[0] = float2(3.0) - _3733;
                                    _3678[1] = float2(1.0) + _3733;
                                    _3679[0] = ((float2(2.0) - _3723) / _3678[0]) - float2(1.0);
                                    _3679[1] = (_3723 / _3678[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _3760 = _3723 * 3.0;
                                    _3678[0] = float2(4.0) - _3760;
                                    _3678[1] = float2(7.0);
                                    _3678[2] = float2(1.0) + _3760;
                                    _3679[0] = ((float2(3.0) - (_3723 * 2.0)) / _3678[0]) - float2(2.0);
                                    _3679[1] = (float2(3.0) + _3723) / _3678[1];
                                    _3679[2] = (_3723 / _3678[2]) + float2(2.0);
                                }
                                int _6140 = _3730 ? 2 : 3;
                                int _5782;
                                float _5785;
                                _5785 = 0.0;
                                _5782 = 0;
                                float _5791;
                                for (; _5782 < _6140; _5785 = _5791, _5782++)
                                {
                                    _5791 = _5785;
                                    for (int _5788 = 0; _5788 < _6140; )
                                    {
                                        _5791 += ((_3678[_5788].x * _3678[_5782].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_3726 + float2(_3679[_5788].x, _3679[_5782].y)), _3536.xy, _3536.zw), _3487).xy, _3487));
                                        _5788++;
                                        continue;
                                    }
                                }
                                _5792 = _5785 * (_3730 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _5796 = _5792;
                            break;
                        } while(false);
                        _5798 = _5796;
                        break;
                    } while(false);
                    _5800 = mix(_5768, _5798, _2844);
                }
                else
                {
                    _5800 = mix(_5768, 1.0, _2844);
                }
                _5799 = _5800;
            }
            else
            {
                _5799 = _5768;
            }
            _5801 = _5799;
            break;
        } while(false);
        _5858 = _5801;
    }
    else
    {
        _5858 = 1.0;
    }
    float _1994 = fast::max(dot(_5743, _1863), 9.9999997473787516355514526367188e-05);
    float _1999 = fast::clamp(dot(_5743, _1962), 0.0, 1.0);
    float _2004 = fast::clamp(dot(_5743, _1967), 0.0, 1.0);
    float3 _3864 = float3(0.959999978542327880859375) * powr(1.0 - fast::clamp(dot(_1863, _1967), 0.0, 1.0), 5.0);
    float _3872 = _1954 * _1954;
    float _3877 = _3872 - 1.0;
    float _3879 = ((_2004 * _2004) * _3877) + 1.0;
    float _3899 = 1.0 - _3872;
    float _3903 = sqrt(((_1994 * _1994) * _3899) + _3872);
    float2 _5877;
    float3 _5885;
    float3 _5892;
    if (_165._m29.x > 0.5)
    {
        float4 _3936 = _1546.sample(_1548, (((float2(_1994, _1703._m4.y) * 31.0) + float2(0.5)) * float2(0.03125)));
        float _3995 = (_165._m29.z * _5743.x) - (_165._m29.w * _5743.z);
        float _4008 = (_165._m29.w * _5743.x) + (_165._m29.z * _5743.z);
        float _4026 = 1.09254801273345947265625 * _3995;
        spvUnsafeArray<float, 9> _5575 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _5743.y, 0.48860299587249755859375 * _4008, 0.48860299587249755859375 * _3995, _4026 * _5743.y, (1.09254801273345947265625 * _5743.y) * _4008, 0.3153919875621795654296875 * (((3.0 * _4008) * _4008) - 1.0), _4026 * _4008, 0.546274006366729736328125 * ((_3995 * _3995) - (_5743.y * _5743.y)) });
        spvUnsafeArray<float, 9> _3940 = _5575;
        float3 _5860;
        _5860 = float3(0.0);
        for (int _5859 = 0; _5859 < 9; )
        {
            _5860 += (_1440.read(uint2((int2(496, 256) + int2(_5859, 0))), 0).xyz * _3940[_5859]);
            _5859++;
            continue;
        }
        float3 _2065 = reflect(-_1863, _5743);
        float _4121 = _2065.x;
        float _4126 = _2065.z;
        float2 _4158 = float2((precise::atan2((_165._m29.z * _4121) - (_165._m29.w * _4126), -((_165._m29.w * _4121) + (_165._m29.z * _4126))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_2065.y, -1.0, 1.0)) * 0.3183098733425140380859375);
        float _4090 = _1703._m4.y * 5.0;
        int _4093 = min(int(_4090), 4);
        float2 _4179 = (_4158 * float2(_1502[_4093].zw)) - float2(0.5);
        float2 _4181 = floor(_4179);
        float2 _4184 = _4179 - _4181;
        int _4187 = int(_4181.x);
        int _4190 = int(_4181.y);
        int _5863;
        if (_4187 < 0)
        {
            _5863 = _4187 + _1502[_4093].z;
        }
        else
        {
            _5863 = _4187;
        }
        int _5864;
        if (_5863 >= _1502[_4093].z)
        {
            _5864 = _5863 - _1502[_4093].z;
        }
        else
        {
            _5864 = _5863;
        }
        int _4210 = _5864 + 1;
        int _6141 = (_4210 == _1502[_4093].z) ? 0 : _4210;
        int _4225 = min((_4190 + 1), (_1502[_4093].w - 1));
        int _4227 = max(_4190, 0);
        float3 _4280 = float3(_4184.x);
        int _4100 = _4093 + 1;
        float2 _4312 = (_4158 * float2(_1502[_4100].zw)) - float2(0.5);
        float2 _4314 = floor(_4312);
        float2 _4317 = _4312 - _4314;
        int _4320 = int(_4314.x);
        int _4323 = int(_4314.y);
        int _5870;
        if (_4320 < 0)
        {
            _5870 = _4320 + _1502[_4100].z;
        }
        else
        {
            _5870 = _4320;
        }
        int _5871;
        if (_5870 >= _1502[_4100].z)
        {
            _5871 = _5870 - _1502[_4100].z;
        }
        else
        {
            _5871 = _5870;
        }
        int _4343 = _5871 + 1;
        int _6142 = (_4343 == _1502[_4100].z) ? 0 : _4343;
        int _4358 = min((_4323 + 1), (_1502[_4100].w - 1));
        int _4360 = max(_4323, 0);
        float3 _4413 = float3(_4317.x);
        float3 _4115 = mix(mix(mix(_1440.read(uint2((_1502[_4093].xy + int2(_5864, _4227))), 0).xyz, _1440.read(uint2((_1502[_4093].xy + int2(_6141, _4227))), 0).xyz, _4280), mix(_1440.read(uint2((_1502[_4093].xy + int2(_5864, _4225))), 0).xyz, _1440.read(uint2((_1502[_4093].xy + int2(_6141, _4225))), 0).xyz, _4280), float3(_4184.y)), mix(mix(_1440.read(uint2((_1502[_4100].xy + int2(_5871, _4360))), 0).xyz, _1440.read(uint2((_1502[_4100].xy + int2(_6142, _4360))), 0).xyz, _4413), mix(_1440.read(uint2((_1502[_4100].xy + int2(_5871, _4358))), 0).xyz, _1440.read(uint2((_1502[_4100].xy + int2(_6142, _4358))), 0).xyz, _4413), float3(_4317.y)), float3(_4090 - float(_4093))) * _165._m29.y;
        _5892 = _4115;
        _5885 = fast::max(_5860, float3(0.0)) * _165._m29.y;
        _5877 = _3936.xy;
    }
    else
    {
        float4 _4431 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _1703._m4.y) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
        float _4433 = _4431.x;
        float3 _4468 = mix(_165._m9.xyz, _165._m8.xyz, float3((_5743.y * 0.5) + 0.5)) * _165._m8.w;
        _5892 = mix(mix(_165._m9.xyz, _165._m8.xyz, float3((reflect(-_1863, _5743).y * 0.5) + 0.5)) * _165._m8.w, _4468, float3(_1703._m4.y));
        _5885 = _4468;
        _5877 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_4433 * _4433, exp2((-9.27999973297119140625) * _1994)) * _4433) + _4431.y)) + _4431.zw;
    }
    float3 _2097 = (float3(0.039999999105930328369140625) * _5877.x) + float3(_5877.y);
    float3 _2109 = ((((((float3(0.959999978542327880859375) - _3864) * _1919) + (((float3(0.039999999105930328369140625) + _3864) * ((_3872 / ((3.1415927410125732421875 * _3879) * _3879)) * (0.5 / fast::max((_1999 * _3903) + (_1994 * sqrt(((_1999 * _1999) * _3899) + _3872)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _1999) * (_165._m5.xyz * _165._m4.w)) * _5858) + ((((float3(1.0) - _2097) * _1919) * _5885) + (_2097 * _5892));
    float3 _5902;
    if (_165._m13.w > 0.5)
    {
        float2 _2141 = fast::clamp(floor(gl_FragCoord.xy * _165._m12.xy), float2(0.0), _165._m13.xy - float2(1.0));
        uint _2172 = uint((((fast::clamp(floor((log2(fast::max(dot(_165._m11.xyz, _2492) + _165._m11.w, 9.9999999747524270787835121154785e-07)) * _165._m12.z) + _165._m12.w), 0.0, _165._m13.z - 1.0) * _165._m13.y) + _2141.y) * _165._m13.x) + _2141.x);
        uint _2181 = _2172 >> uint(2);
        uint _2183 = _2172 & 3u;
        uint _2190 = _2179._m0[_2181][_2183] & 65535u;
        uint _2193 = _2179._m0[_2181][_2183] >> uint(16);
        float3 _5903;
        _5903 = _2109;
        float3 _2370;
        spvUnsafeArray<float2, 3> _4958;
        spvUnsafeArray<float2, 3> _4959;
        spvUnsafeArray<float2, 3> _5314;
        spvUnsafeArray<float2, 3> _5315;
        for (uint _5901 = _2190; _5901 < (_2190 + _2193); _5903 = _2370, _5901++)
        {
            uint _2208 = _5901 / 3u;
            uint _2228 = (_2213._m0[_2208 >> uint(2)][_2208 & 3u] >> ((_5901 - (_2208 * 3u)) * 10u)) & 1023u;
            float3 _2241 = _2233._m0[_2228].xyz - _2492;
            float _2245 = dot(_2241, _2241);
            float _2250 = _2245 * _2233._m0[_2228].w;
            float _2256 = fast::clamp(1.0 - (_2250 * _2250), 0.0, 1.0);
            float3 _2263 = _2241 * rsqrt(fast::max(_2245, 9.9999999392252902907785028219223e-09));
            float _2292 = fast::clamp((dot(-_2263, _2276._m0[_2228].xyz) * _2268._m0[_2228].w) + _2276._m0[_2228].w, 0.0, 1.0);
            float _5986;
            do
            {
                uint _4523 = uint(_165._m21.z);
                if (_2228 < _4523)
                {
                    float _4545 = _165._m26[_2228].z * fast::max((_165._m15[_2228] * _2501).w, 0.0);
                    float4 _4569 = _165._m15[_2228] * float4((_2492 + (_5743 * (_4545 * _165._m25.x))) + (_2263 * (_4545 * _165._m25.y)), 1.0);
                    float _4571 = _4569.w;
                    if (_4571 <= 0.0)
                    {
                        _5986 = 1.0;
                        break;
                    }
                    float3 _4580 = _4569.xyz / float3(_4571);
                    float _4582 = _4580.x;
                    bool _4583 = _4582 < 0.0;
                    bool _4590;
                    if (!_4583)
                    {
                        _4590 = _4582 > 1.0;
                    }
                    else
                    {
                        _4590 = _4583;
                    }
                    bool _4597;
                    if (!_4590)
                    {
                        _4597 = _4580.y < 0.0;
                    }
                    else
                    {
                        _4597 = _4590;
                    }
                    bool _4604;
                    if (!_4597)
                    {
                        _4604 = _4580.y > 1.0;
                    }
                    else
                    {
                        _4604 = _4597;
                    }
                    bool _4611;
                    if (!_4604)
                    {
                        _4611 = _4580.z > 1.0;
                    }
                    else
                    {
                        _4611 = _4604;
                    }
                    if (_4611)
                    {
                        _5986 = 1.0;
                        break;
                    }
                    float _4617 = _4580.z;
                    float2 _4790 = _165._m26[_2228].xy + (_4580.xy * _165._m23.zw);
                    float2 _4803 = _165._m22.xy * 0.5;
                    float4 _4816 = float4(_165._m26[_2228].xy + _4803, (_165._m26[_2228].xy + _165._m23.zw) - _4803);
                    float _5984;
                    do
                    {
                        int _4833 = int(_165._m25.z);
                        if (_4833 > 0)
                        {
                            float2 _4867 = _165._m22.xy * _165._m25.w;
                            float _4869 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                            float _4877 = 1.0 / float(_4833);
                            float _5982;
                            float _5983;
                            float2 _5985;
                            _5985 = float2(cos(_4869), sin(_4869));
                            _5983 = 0.0;
                            _5982 = 0.0;
                            for (int _5981 = 0; _5981 < _4833; )
                            {
                                float _4888 = (float(_5981) + 0.5) * _4877;
                                float2 _4892 = _5985 * sqrt(_4888);
                                float _4895 = 1.0 - (0.5 * _4888);
                                _5985 = float2((_5985.x * (-0.7373688220977783203125)) - (_5985.y * 0.675490319728851318359375), (_5985.x * 0.675490319728851318359375) + (_5985.y * (-0.7373688220977783203125)));
                                _5983 += _4895;
                                _5982 += (_4895 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_4790 + (_4892 * _4867), _4816.xy, _4816.zw), _4617).xy, _4617));
                                _5981++;
                                continue;
                            }
                            _5984 = _5982 / _5983;
                            break;
                        }
                        float _5980;
                        do
                        {
                            int _4974 = int(_165._m22.z);
                            if (_4974 <= 0)
                            {
                                _5980 = spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_4790, _4816.xy, _4816.zw), _4617).xy, _4617);
                                break;
                            }
                            float2 _4997 = (_4790 / _165._m22.xy) + float2(0.5);
                            float2 _4998 = floor(_4997);
                            float2 _5003 = _4997 - _4998;
                            float2 _5006 = _4998 - float2(0.5);
                            bool _5010 = _4974 == 1;
                            if (_5010)
                            {
                                float2 _5013 = _5003 * 2.0;
                                _4958[0] = float2(3.0) - _5013;
                                _4958[1] = float2(1.0) + _5013;
                                _4959[0] = ((float2(2.0) - _5003) / _4958[0]) - float2(1.0);
                                _4959[1] = (_5003 / _4958[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _5040 = _5003 * 3.0;
                                _4958[0] = float2(4.0) - _5040;
                                _4958[1] = float2(7.0);
                                _4958[2] = float2(1.0) + _5040;
                                _4959[0] = ((float2(3.0) - (_5003 * 2.0)) / _4958[0]) - float2(2.0);
                                _4959[1] = (float2(3.0) + _5003) / _4958[1];
                                _4959[2] = (_5003 / _4958[2]) + float2(2.0);
                            }
                            int _6144 = _5010 ? 2 : 3;
                            int _5970;
                            float _5973;
                            _5973 = 0.0;
                            _5970 = 0;
                            float _5979;
                            for (; _5970 < _6144; _5973 = _5979, _5970++)
                            {
                                _5979 = _5973;
                                for (int _5976 = 0; _5976 < _6144; )
                                {
                                    _5979 += ((_4958[_5976].x * _4958[_5970].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_5006 + float2(_4959[_5976].x, _4959[_5970].y)), _4816.xy, _4816.zw), _4617).xy, _4617));
                                    _5976++;
                                    continue;
                                }
                            }
                            _5980 = _5973 * (_5010 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _5984 = _5980;
                        break;
                    } while(false);
                    _5986 = _5984;
                    break;
                }
                uint _4629 = _2228 - _4523;
                if (_4629 >= uint(_165._m21.w))
                {
                    _5986 = 1.0;
                    break;
                }
                float _4650 = _165._m27[_4629].w * length(_2492 - _165._m27[_4629].xyz);
                float3 _4668 = ((_2492 + (_5743 * (_4650 * _165._m25.x))) + (_2263 * (_4650 * _165._m25.y))) - _165._m27[_4629].xyz;
                float3 _4670 = abs(_4668);
                float _4672 = _4670.x;
                float _4674 = _4670.y;
                bool _4675 = _4672 >= _4674;
                bool _4683;
                if (_4675)
                {
                    _4683 = _4672 >= _4670.z;
                }
                else
                {
                    _4683 = _4675;
                }
                float _5950;
                int _5952;
                if (_4683)
                {
                    _5952 = (_4668.x > 0.0) ? 0 : 1;
                    _5950 = _4672;
                }
                else
                {
                    float _4695 = _4670.z;
                    bool _4696 = _4674 >= _4695;
                    int _5953;
                    if (_4696)
                    {
                        _5953 = (_4668.y > 0.0) ? 2 : 3;
                    }
                    else
                    {
                        _5953 = (_4668.z > 0.0) ? 4 : 5;
                    }
                    _5952 = _5953;
                    _5950 = _4696 ? _4674 : _4695;
                }
                if (_5950 <= 0.0)
                {
                    _5986 = 1.0;
                    break;
                }
                float2 _4733 = float2(dot(_4668, _1081[_5952]), dot(_4668, _1090[_5952])) / float2(_5950 * _165._m24.z);
                float _4740 = _165._m28[_4629].z + (_165._m28[_4629].w / _5950);
                if (_4740 > 1.0)
                {
                    _5986 = 1.0;
                    break;
                }
                float2 _4758 = _165._m28[_4629].xy + (float2(float(spvSMod(_5952, 3)), float(_5952 / 3)) * _165._m24.xy);
                float2 _5146 = _4758 + (float2(0.5 + (0.5 * _4733.x), 0.5 - (0.5 * _4733.y)) * _165._m24.xy);
                float2 _5159 = _165._m22.xy * 0.5;
                float4 _5172 = float4(_4758 + _5159, (_4758 + _165._m24.xy) - _5159);
                float _5968;
                do
                {
                    int _5189 = int(_165._m25.z);
                    if (_5189 > 0)
                    {
                        float2 _5223 = _165._m22.xy * _165._m25.w;
                        float _5225 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _5233 = 1.0 / float(_5189);
                        float _5966;
                        float _5967;
                        float2 _5969;
                        _5969 = float2(cos(_5225), sin(_5225));
                        _5967 = 0.0;
                        _5966 = 0.0;
                        for (int _5965 = 0; _5965 < _5189; )
                        {
                            float _5244 = (float(_5965) + 0.5) * _5233;
                            float2 _5248 = _5969 * sqrt(_5244);
                            float _5251 = 1.0 - (0.5 * _5244);
                            _5969 = float2((_5969.x * (-0.7373688220977783203125)) - (_5969.y * 0.675490319728851318359375), (_5969.x * 0.675490319728851318359375) + (_5969.y * (-0.7373688220977783203125)));
                            _5967 += _5251;
                            _5966 += (_5251 * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_5146 + (_5248 * _5223), _5172.xy, _5172.zw), _4740).xy, _4740));
                            _5965++;
                            continue;
                        }
                        _5968 = _5966 / _5967;
                        break;
                    }
                    float _5964;
                    do
                    {
                        int _5330 = int(_165._m22.z);
                        if (_5330 <= 0)
                        {
                            float2 _5340 = fast::clamp(_5146, _5172.xy, _5172.zw);
                            _5964 = spvDepthCast(_186).sample_compare(_186Smplr, float3(_5340, _4740).xy, _4740);
                            break;
                        }
                        float2 _5353 = (_5146 / _165._m22.xy) + float2(0.5);
                        float2 _5354 = floor(_5353);
                        float2 _5359 = _5353 - _5354;
                        float2 _5362 = _5354 - float2(0.5);
                        bool _5366 = _5330 == 1;
                        if (_5366)
                        {
                            float2 _5369 = _5359 * 2.0;
                            _5314[0] = float2(3.0) - _5369;
                            _5314[1] = float2(1.0) + _5369;
                            _5315[0] = ((float2(2.0) - _5359) / _5314[0]) - float2(1.0);
                            _5315[1] = (_5359 / _5314[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _5396 = _5359 * 3.0;
                            _5314[0] = float2(4.0) - _5396;
                            _5314[1] = float2(7.0);
                            _5314[2] = float2(1.0) + _5396;
                            _5315[0] = ((float2(3.0) - (_5359 * 2.0)) / _5314[0]) - float2(2.0);
                            _5315[1] = (float2(3.0) + _5359) / _5314[1];
                            _5315[2] = (_5359 / _5314[2]) + float2(2.0);
                        }
                        int _6147 = _5366 ? 2 : 3;
                        int _5954;
                        float _5957;
                        _5957 = 0.0;
                        _5954 = 0;
                        float _5963;
                        for (; _5954 < _6147; _5957 = _5963, _5954++)
                        {
                            _5963 = _5957;
                            for (int _5960 = 0; _5960 < _6147; )
                            {
                                _5963 += ((_5314[_5960].x * _5314[_5954].y) * spvDepthCast(_186).sample_compare(_186Smplr, float3(fast::clamp(_165._m22.xy * (_5362 + float2(_5315[_5960].x, _5315[_5954].y)), _5172.xy, _5172.zw), _4740).xy, _4740));
                                _5960++;
                                continue;
                            }
                        }
                        _5964 = _5957 * (_5366 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _5968 = _5964;
                    break;
                } while(false);
                _5986 = _5968;
                break;
            } while(false);
            float3 _2322 = fast::normalize(_2263 + _1863);
            float _2327 = fast::clamp(dot(_5743, _2263), 0.0, 1.0);
            float _2332 = fast::clamp(dot(_5743, _2322), 0.0, 1.0);
            float3 _5500 = float3(0.959999978542327880859375) * powr(1.0 - fast::clamp(dot(_1863, _2322), 0.0, 1.0), 5.0);
            float _5515 = ((_2332 * _2332) * _3877) + 1.0;
            _2370 = _5903 + (((((float3(0.959999978542327880859375) - _5500) * _1919) + (((float3(0.039999999105930328369140625) + _5500) * ((_3872 / ((3.1415927410125732421875 * _5515) * _5515)) * (0.5 / fast::max((_2327 * _3903) + (_1994 * sqrt(((_2327 * _2327) * _3899) + _3872)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _2327) * ((_2268._m0[_2228].xyz * ((((_2256 * _2256) * _2292) * _2292) / fast::max(_2245, 9.9999997473787516355514526367188e-05))) * _5986));
        }
        _5902 = _5903;
    }
    else
    {
        _5902 = _2109;
    }
    out.m_2395 = float4(mix(_5902 + (_1919 * _1703._m4.x), _165._m7.xyz, float3(1.0 - exp((-length(_1835)) * _165._m7.w))), _5744);
    return out;
}

