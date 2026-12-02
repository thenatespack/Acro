// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 29df79cfcb933ff9
// glsl-fnv1a64: a99dffffb0ba0ac6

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

struct _212
{
    float4 _m0[1];
};

struct _530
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

struct _2015
{
    float4 _m0[1024];
};

struct _2050
{
    float4 _m0[1024];
};

struct _2058
{
    float4 _m0[1024];
};

struct _2153
{
    uint4 _m0[1024];
};

struct _2175
{
    uint4 _m0[1024];
};

struct _2410
{
    float4 _m0;
};

struct _2503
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

constant spvUnsafeArray<float3, 4> _1117 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1433 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1442 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1851 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3205 [[color(0)]];
    float2 m_3213 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2025 [[user(locn0)]];
    float3 m_2395 [[user(locn1)]];
    float2 m_2390 [[user(locn2)]];
    float4 m_2407 [[user(locn3)]];
    float4 m_2558 [[user(locn5)]];
    float4 m_3214 [[user(locn6)]];
    float4 m_3215 [[user(locn7)]];
    float4 m_2448 [[user(locn8)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2503& _2505 [[buffer(2)]], constant _2015& _2017 [[buffer(3)]], constant _2050& _2052 [[buffer(4)]], constant _2058& _2060 [[buffer(5)]], constant _2153& _2155 [[buffer(6)]], constant _2175& _2177 [[buffer(7)]], constant _530& _532 [[buffer(15)]], constant _2410& _2412 [[buffer(16)]], const device _212& _214 [[buffer(20)]], texture2d<float> _550 [[texture(0)]], texture2d<float> _409 [[texture(1)]], texture2d<float> _296 [[texture(2)]], texture2d<float> _430 [[texture(3)]], texture2d<float> _2341 [[texture(4)]], texture2d<float> _312 [[texture(5)]], texture2d<float> _1790 [[texture(6)]], texture2d<float> _1895 [[texture(7)]], sampler _550Smplr [[sampler(0)]], sampler _298 [[sampler(1)]], sampler _1897 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    int _3323 = int(_214._m0[0].x + 0.5);
    int _3327 = int(_214._m0[0].y + 0.5);
    float2 _3335 = (in.m_2390 * _214._m0[0].z) + float2(_214._m0[0].w);
    float4 _3287 = _296.sample(_298, _3335, level(0.0));
    float4 _8307;
    if (_3323 > 4)
    {
        _8307 = _312.sample(_298, _3335, level(0.0));
    }
    else
    {
        _8307 = float4(0.0);
    }
    float4 _3288 = _8307;
    float2 _3357 = (in.m_2390 - float2(0.5)) * _214._m0[1].xy;
    float2 _3359 = dfdx(_3357);
    float2 _3361 = dfdy(_3357);
    float3 _8312;
    float3 _8316;
    float _8319;
    _8319 = 0.0;
    _8316 = float3(0.0);
    _8312 = float3(0.0);
    float3 _9062;
    float3 _9064;
    float _9065;
    for (int _8308 = 0; _8308 < 8; _8319 = _9065, _8316 = _9064, _8312 = _9062, _8308++)
    {
        if (_8308 >= _3323)
        {
            break;
        }
        float _8309;
        if (_8308 < 4)
        {
            _8309 = _3287[_8308];
        }
        else
        {
            _8309 = _3288[_8308 - 4];
        }
        if (_8309 < 0.001953125)
        {
            _9065 = _8319;
            _9064 = _8316;
            _9062 = _8312;
            continue;
        }
        int _3391 = 3 + (_8308 / 4);
        int _3393 = spvSMod(_8308, 4);
        float2 _3401 = _3359 * ((device float*)&_214._m0[_3391])[_3393];
        float2 _3404 = _3361 * ((device float*)&_214._m0[_3391])[_3393];
        float _3507 = fast::clamp(0.5 * log2(fast::max((fast::max(dot(_3401, _3401), dot(_3404, _3404)) * _214._m0[2].w) * _214._m0[2].w, 9.9999999392252902907785028219223e-09)), 0.0, fast::max(log2(_214._m0[2].w) - 2.0, 0.0));
        float _3520 = float(_8308);
        float _3535 = (0.5 * exp2(ceil(_3507))) / _214._m0[2].w;
        float2 _3549 = (float2(mod(_3520, _214._m0[2].y), floor(_3520 / _214._m0[2].y)) + fast::clamp(fract(_3357 * ((device float*)&_214._m0[_3391])[_3393]), float2(_3535), float2(1.0 - _3535))) / _214._m0[2].yz;
        float3 _8313;
        if (((_3327 >> _8308) & 1) != 0)
        {
            float3 _3438 = (_430.sample(_298, _3549, level(_3507)).xyz * 2.0) - float3(1.0);
            float2 _3443 = _3438.xy * _214._m0[1].z;
            float3 _8084 = _3438;
            _8084.x = _3443.x;
            _8084.y = _3443.y;
            _8313 = _8084;
        }
        else
        {
            _8313 = float3(0.0, 0.0, 1.0);
        }
        _9065 = _8319 + _8309;
        _9064 = _8316 + (_8313 * _8309);
        _9062 = _8312 + (_409.sample(_298, _3549, level(_3507)).xyz * _8309);
    }
    bool _3462 = _8319 > 0.0;
    float _8323;
    if (_3462)
    {
        _8323 = 1.0 / _8319;
    }
    else
    {
        _8323 = 0.0;
    }
    float3 _8329;
    if (_3462)
    {
        _8329 = _8316 * _8323;
    }
    else
    {
        _8329 = float3(0.0, 0.0, 1.0);
    }
    float3 _2422 = in.m_2407.xyz * fast::max(_8312 * _8323, float3(0.0));
    if (_2412._m0.y > 0.5)
    {
        if (1.0 < _2412._m0.z)
        {
            discard_fragment();
        }
    }
    float3 _2446 = fast::normalize(in.m_2395);
    float3 _2457 = in.m_2448.xyz - (_2446 * dot(_2446, in.m_2448.xyz));
    bool _2462 = dot(_2457, _2457) > 9.9999999600419720025001879548654e-13;
    bool _2469;
    if (_2462)
    {
        _2469 = dot(_8329, _8329) > 9.9999999600419720025001879548654e-13;
    }
    else
    {
        _2469 = _2462;
    }
    float3 _8335;
    if (_2469)
    {
        float3 _2473 = fast::normalize(_2457);
        float3 _2485 = fast::normalize(_8329);
        _8335 = fast::normalize(((_2473 * _2485.x) + ((cross(_2446, _2473) * ((in.m_2448.w < 0.0) ? (-1.0) : 1.0)) * _2485.y)) + (_2446 * _2485.z));
    }
    else
    {
        _8335 = _2446;
    }
    bool _2508 = _2505._m5.w > 0.5;
    float _8332;
    if (_2508)
    {
        _8332 = fast::clamp(_2505._m1.z, 0.0, 1.0);
    }
    else
    {
        _8332 = 0.0;
    }
    bool _2526;
    if (_2508)
    {
        _2526 = !gl_FrontFacing;
    }
    else
    {
        _2526 = _2508;
    }
    float3 _8480;
    if (_2526 && (_8332 <= 0.0))
    {
        _8480 = -_8335;
    }
    else
    {
        _8480 = _8335;
    }
    float3 _2538 = fast::normalize(_532._m4.xyz);
    float3 _2544 = _532._m6.xyz - in.m_2025;
    float3 _2545 = fast::normalize(_2544);
    float3 _2550 = fast::normalize(_2538 + _2545);
    float3 _2556 = _2446 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2561 = in.m_2558.x > 0.5;
    float3 _8477;
    float _8518;
    if ((_532._m5.w > 0.5) && _2561)
    {
        float _8413;
        float3 _8414;
        do
        {
            int _3578 = int(_532._m21.x);
            float _3586 = dot(_532._m20.xyz, in.m_2025) + _532._m20.w;
            int _8336;
            _8336 = 0;
            for (;;)
            {
                bool _3592 = _8336 < (_3578 - 1);
                bool _3600;
                if (_3592)
                {
                    _3600 = _3586 > _532._m16[_8336];
                }
                else
                {
                    _3600 = _3592;
                }
                if (_3600)
                {
                    _8336++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_3586 > _532._m16[_8336])
            {
                _8414 = float3(1.0);
                _8413 = 1.0;
                break;
            }
            float _3721;
            bool _3722;
            float _3618 = dot(_2556, _2538);
            float _3624 = sqrt(fast::max(1.0 - (_3618 * _3618), 0.0));
            float _8338;
            do
            {
                _3721 = _532._m25.z;
                _3722 = _3721 <= 0.0;
                if (_3722)
                {
                    _8338 = _532._m22.z;
                    break;
                }
                _8338 = fast::max(_532._m25.w * (length(float3(_532._m14[_8336][0].x, _532._m14[_8336][1].x, _532._m14[_8336][2].x)) / length(float3(_532._m14[0][0].x, _532._m14[0][1].x, _532._m14[0][2].x))), fast::min(_532._m25.w, 1.0));
                break;
            } while(false);
            float _8356;
            do
            {
                float4 _3779 = _532._m14[_8336] * float4(in.m_2025 + (_2556 * (_532._m18[_8336] * (1.0 + (_8338 * _3624)))), 1.0);
                float _3782 = _3779.x;
                bool _3783 = _3782 < 0.0;
                bool _3790;
                if (!_3783)
                {
                    _3790 = _3782 > 1.0;
                }
                else
                {
                    _3790 = _3783;
                }
                bool _3797;
                if (!_3790)
                {
                    _3797 = _3779.y < 0.0;
                }
                else
                {
                    _3797 = _3790;
                }
                bool _3804;
                if (!_3797)
                {
                    _3804 = _3779.y > 1.0;
                }
                else
                {
                    _3804 = _3797;
                }
                if (_3804)
                {
                    _8356 = 1.0;
                    break;
                }
                float2 _3817 = float2(float(_8336 & 1), float(_8336 >> 1)) * _532._m23.xy;
                float _3824 = fast::min(_3779.z, 1.0) - _532._m19[_8336];
                float2 _3847 = _3817 + (_3779.xy * _532._m23.xy);
                float2 _3860 = _532._m22.xy * 0.5;
                float4 _3873 = float4(_3817 + _3860, (_3817 + _532._m23.xy) - _3860);
                float _8354;
                do
                {
                    int _3890 = int(_3721);
                    if (_3890 > 0)
                    {
                        float2 _3924 = _532._m22.xy * _8338;
                        float _3926 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _3934 = 1.0 / float(_3890);
                        float _8352;
                        float _8353;
                        float2 _8355;
                        _8355 = float2(cos(_3926), sin(_3926));
                        _8353 = 0.0;
                        _8352 = 0.0;
                        for (int _8351 = 0; _8351 < _3890; )
                        {
                            float _3945 = (float(_8351) + 0.5) * _3934;
                            float _3952 = 1.0 - (0.5 * _3945);
                            float2 _3962 = fast::clamp(_3847 + ((_8355 * sqrt(_3945)) * _3924), _3873.xy, _3873.zw);
                            _8355 = float2((_8355.x * (-0.7373688220977783203125)) - (_8355.y * 0.675490319728851318359375), (_8355.x * 0.675490319728851318359375) + (_8355.y * (-0.7373688220977783203125)));
                            _8353 += _3952;
                            _8352 += (_3952 * spvDepthCast(_550).sample_compare(_550Smplr, float3(_3962, _3824).xy, _3824));
                            _8351++;
                            continue;
                        }
                        _8354 = _8352 / _8353;
                        break;
                    }
                    float _8350;
                    do
                    {
                        int _4031 = int(_532._m22.z);
                        if (_4031 <= 0)
                        {
                            _8350 = spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_3847, _3873.xy, _3873.zw), _3824).xy, _3824);
                            break;
                        }
                        float2 _4054 = (_3847 / _532._m22.xy) + float2(0.5);
                        float2 _4055 = floor(_4054);
                        float2 _4060 = _4054 - _4055;
                        float2 _4063 = _4055 - float2(0.5);
                        bool _4067 = _4031 == 1;
                        spvUnsafeArray<float2, 3> _4015;
                        spvUnsafeArray<float2, 3> _4016;
                        if (_4067)
                        {
                            float2 _4070 = _4060 * 2.0;
                            _4015[0] = float2(3.0) - _4070;
                            _4015[1] = float2(1.0) + _4070;
                            _4016[0] = ((float2(2.0) - _4060) / _4015[0]) - float2(1.0);
                            _4016[1] = (_4060 / _4015[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _4097 = _4060 * 3.0;
                            _4015[0] = float2(4.0) - _4097;
                            _4015[1] = float2(7.0);
                            _4015[2] = float2(1.0) + _4097;
                            _4016[0] = ((float2(3.0) - (_4060 * 2.0)) / _4015[0]) - float2(2.0);
                            _4016[1] = (float2(3.0) + _4060) / _4015[1];
                            _4016[2] = (_4060 / _4015[2]) + float2(2.0);
                        }
                        int _9119 = _4067 ? 2 : 3;
                        int _8340;
                        float _8343;
                        _8343 = 0.0;
                        _8340 = 0;
                        float _8349;
                        for (; _8340 < _9119; _8343 = _8349, _8340++)
                        {
                            _8349 = _8343;
                            for (int _8346 = 0; _8346 < _9119; )
                            {
                                float2 _4159 = fast::clamp(_532._m22.xy * (_4063 + float2(_4016[_8346].x, _4016[_8340].y)), _3873.xy, _3873.zw);
                                _8349 += ((_4015[_8346].x * _4015[_8340].y) * spvDepthCast(_550).sample_compare(_550Smplr, float3(_4159, _3824).xy, _3824));
                                _8346++;
                                continue;
                            }
                        }
                        _8350 = _8343 * (_4067 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _8354 = _8350;
                    break;
                } while(false);
                _8356 = _8354;
                break;
            } while(false);
            float3 _8408;
            float _8411;
            if (_3586 > _532._m17[_8336])
            {
                float _3660 = (_3586 - _532._m17[_8336]) / (_532._m16[_8336] - _532._m17[_8336]);
                int _3662 = _8336 + 1;
                float3 _8409;
                float _8412;
                if (_3662 < _3578)
                {
                    float _8367;
                    do
                    {
                        if (_3722)
                        {
                            _8367 = _532._m22.z;
                            break;
                        }
                        _8367 = fast::max(_532._m25.w * (length(float3(_532._m14[_3662][0].x, _532._m14[_3662][1].x, _532._m14[_3662][2].x)) / length(float3(_532._m14[0][0].x, _532._m14[0][1].x, _532._m14[0][2].x))), fast::min(_532._m25.w, 1.0));
                        break;
                    } while(false);
                    float _8386;
                    do
                    {
                        float4 _4258 = _532._m14[_3662] * float4(in.m_2025 + (_2556 * (_532._m18[_3662] * (1.0 + (_8367 * _3624)))), 1.0);
                        float _4261 = _4258.x;
                        bool _4262 = _4261 < 0.0;
                        bool _4269;
                        if (!_4262)
                        {
                            _4269 = _4261 > 1.0;
                        }
                        else
                        {
                            _4269 = _4262;
                        }
                        bool _4276;
                        if (!_4269)
                        {
                            _4276 = _4258.y < 0.0;
                        }
                        else
                        {
                            _4276 = _4269;
                        }
                        bool _4283;
                        if (!_4276)
                        {
                            _4283 = _4258.y > 1.0;
                        }
                        else
                        {
                            _4283 = _4276;
                        }
                        if (_4283)
                        {
                            _8386 = 1.0;
                            break;
                        }
                        float2 _4296 = float2(float(_3662 & 1), float(_3662 >> 1)) * _532._m23.xy;
                        float _4303 = fast::min(_4258.z, 1.0) - _532._m19[_3662];
                        float2 _4326 = _4296 + (_4258.xy * _532._m23.xy);
                        float2 _4339 = _532._m22.xy * 0.5;
                        float4 _4352 = float4(_4296 + _4339, (_4296 + _532._m23.xy) - _4339);
                        float _8384;
                        do
                        {
                            int _4369 = int(_3721);
                            if (_4369 > 0)
                            {
                                float2 _4403 = _532._m22.xy * _8367;
                                float _4405 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _4413 = 1.0 / float(_4369);
                                float _8382;
                                float _8383;
                                float2 _8385;
                                _8385 = float2(cos(_4405), sin(_4405));
                                _8383 = 0.0;
                                _8382 = 0.0;
                                for (int _8381 = 0; _8381 < _4369; )
                                {
                                    float _4424 = (float(_8381) + 0.5) * _4413;
                                    float _4431 = 1.0 - (0.5 * _4424);
                                    float2 _4441 = fast::clamp(_4326 + ((_8385 * sqrt(_4424)) * _4403), _4352.xy, _4352.zw);
                                    _8385 = float2((_8385.x * (-0.7373688220977783203125)) - (_8385.y * 0.675490319728851318359375), (_8385.x * 0.675490319728851318359375) + (_8385.y * (-0.7373688220977783203125)));
                                    _8383 += _4431;
                                    _8382 += (_4431 * spvDepthCast(_550).sample_compare(_550Smplr, float3(_4441, _4303).xy, _4303));
                                    _8381++;
                                    continue;
                                }
                                _8384 = _8382 / _8383;
                                break;
                            }
                            float _8380;
                            do
                            {
                                int _4510 = int(_532._m22.z);
                                if (_4510 <= 0)
                                {
                                    _8380 = spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_4326, _4352.xy, _4352.zw), _4303).xy, _4303);
                                    break;
                                }
                                float2 _4533 = (_4326 / _532._m22.xy) + float2(0.5);
                                float2 _4534 = floor(_4533);
                                float2 _4539 = _4533 - _4534;
                                float2 _4542 = _4534 - float2(0.5);
                                bool _4546 = _4510 == 1;
                                spvUnsafeArray<float2, 3> _4494;
                                spvUnsafeArray<float2, 3> _4495;
                                if (_4546)
                                {
                                    float2 _4549 = _4539 * 2.0;
                                    _4494[0] = float2(3.0) - _4549;
                                    _4494[1] = float2(1.0) + _4549;
                                    _4495[0] = ((float2(2.0) - _4539) / _4494[0]) - float2(1.0);
                                    _4495[1] = (_4539 / _4494[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _4576 = _4539 * 3.0;
                                    _4494[0] = float2(4.0) - _4576;
                                    _4494[1] = float2(7.0);
                                    _4494[2] = float2(1.0) + _4576;
                                    _4495[0] = ((float2(3.0) - (_4539 * 2.0)) / _4494[0]) - float2(2.0);
                                    _4495[1] = (float2(3.0) + _4539) / _4494[1];
                                    _4495[2] = (_4539 / _4494[2]) + float2(2.0);
                                }
                                int _9121 = _4546 ? 2 : 3;
                                int _8370;
                                float _8373;
                                _8373 = 0.0;
                                _8370 = 0;
                                float _8379;
                                for (; _8370 < _9121; _8373 = _8379, _8370++)
                                {
                                    _8379 = _8373;
                                    for (int _8376 = 0; _8376 < _9121; )
                                    {
                                        float2 _4638 = fast::clamp(_532._m22.xy * (_4542 + float2(_4495[_8376].x, _4495[_8370].y)), _4352.xy, _4352.zw);
                                        _8379 += ((_4494[_8376].x * _4494[_8370].y) * spvDepthCast(_550).sample_compare(_550Smplr, float3(_4638, _4303).xy, _4303));
                                        _8376++;
                                        continue;
                                    }
                                }
                                _8380 = _8373 * (_4546 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _8384 = _8380;
                            break;
                        } while(false);
                        _8386 = _8384;
                        break;
                    } while(false);
                    _8412 = mix(_8356, _8386, _3660);
                    _8409 = mix(_1117[_8336], _1117[_3662], float3(_3660));
                }
                else
                {
                    _8412 = mix(_8356, 1.0, _3660);
                    _8409 = _1117[_8336];
                }
                _8411 = _8412;
                _8408 = _8409;
            }
            else
            {
                _8411 = _8356;
                _8408 = _1117[_8336];
            }
            _8414 = select(float3(1.0), _8408, bool3(_532._m22.w > 0.5));
            _8413 = _8411;
            break;
        } while(false);
        _8518 = _8413;
        _8477 = _2422 * _8414;
    }
    else
    {
        _8518 = 1.0;
        _8477 = _2422;
    }
    float3 _2587 = _532._m5.xyz * _532._m4.w;
    float _2594 = abs(in.m_2448.w);
    float _8594;
    if (_2594 > 0.0)
    {
        _8594 = fast::min(_2594, 1.0);
    }
    else
    {
        _8594 = 1.0;
    }
    float3 _8782;
    if (!_2508)
    {
        float _2610 = dot(_8480, _2538);
        float3 _8774;
        if (_532._m29.x > 0.5)
        {
            float _4727 = (_532._m29.z * _8480.x) - (_532._m29.w * _8480.z);
            float _4740 = (_532._m29.w * _8480.x) + (_532._m29.z * _8480.z);
            float _4758 = 1.09254801273345947265625 * _4727;
            spvUnsafeArray<float, 9> _8074 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8480.y, 0.48860299587249755859375 * _4740, 0.48860299587249755859375 * _4727, _4758 * _8480.y, (1.09254801273345947265625 * _8480.y) * _4740, 0.3153919875621795654296875 * (((3.0 * _4740) * _4740) - 1.0), _4758 * _4740, 0.546274006366729736328125 * ((_4727 * _4727) - (_8480.y * _8480.y)) });
            spvUnsafeArray<float, 9> _4672 = _8074;
            float3 _8773;
            _8773 = float3(0.0);
            for (int _8772 = 0; _8772 < 9; )
            {
                _8773 += (_1790.read(uint2((int2(496, 256) + int2(_8772, 0))), 0).xyz * _4672[_8772]);
                _8772++;
                continue;
            }
            _8774 = fast::max(_8773, float3(0.0)) * _532._m29.y;
        }
        else
        {
            _8774 = mix(_532._m9.xyz, _532._m8.xyz, float3((_8480.y * 0.5) + 0.5)) * _532._m8.w;
        }
        float3 _2660 = (_8477 * ((_8774 * _8594) + ((_2587 * fast::max(_2610, 0.0)) * _8518))) + ((_2587 * ((powr(fast::max(dot(_8480, _2550), 0.0), _2505._m1.w) * _2505._m1.z) * step(0.0, _2610))) * _8518);
        float3 _8783;
        if (_532._m13.w > 0.5)
        {
            float2 _4843 = fast::clamp(floor(gl_FragCoord.xy * _532._m12.xy), float2(0.0), _532._m13.xy - float2(1.0));
            uint _4871 = uint((((fast::clamp(floor((log2(fast::max(dot(_532._m11.xyz, in.m_2025) + _532._m11.w, 9.9999999747524270787835121154785e-07)) * _532._m12.z) + _532._m12.w), 0.0, _532._m13.z - 1.0) * _532._m13.y) + _4843.y) * _532._m13.x) + _4843.x);
            uint _4873 = _4871 >> uint(2);
            uint _4875 = _4871 & 3u;
            uint _4879 = _2155._m0[_4873][_4875] & 65535u;
            uint _4881 = _2155._m0[_4873][_4875] >> uint(16);
            float3 _8784;
            _8784 = _2660;
            float3 _2741;
            spvUnsafeArray<float2, 3> _5438;
            spvUnsafeArray<float2, 3> _5439;
            spvUnsafeArray<float2, 3> _5794;
            spvUnsafeArray<float2, 3> _5795;
            for (uint _8781 = _4879; _8781 < (_4879 + _4881); _8784 = _2741, _8781++)
            {
                uint _4887 = _8781 / 3u;
                uint _4900 = (_2177._m0[_4887 >> uint(2)][_4887 & 3u] >> ((_8781 - (_4887 * 3u)) * 10u)) & 1023u;
                float3 _4917 = _2017._m0[_4900].xyz - in.m_2025;
                float _4920 = dot(_4917, _4917);
                float _4924 = _4920 * _2017._m0[_4900].w;
                float _4929 = fast::clamp(1.0 - (_4924 * _4924), 0.0, 1.0);
                float3 _4934 = _4917 * rsqrt(fast::max(_4920, 9.9999999392252902907785028219223e-09));
                float _4952 = fast::clamp((dot(-_4934, _2060._m0[_4900].xyz) * _2052._m0[_4900].w) + _2060._m0[_4900].w, 0.0, 1.0);
                float3 _4965 = _2052._m0[_4900].xyz * ((((_4929 * _4929) * _4952) * _4952) / fast::max(_4920, 9.9999997473787516355514526367188e-05));
                float3 _9019;
                if (_2561)
                {
                    float _8953;
                    do
                    {
                        uint _5003 = uint(_532._m21.z);
                        if (_4900 < _5003)
                        {
                            float _5025 = _532._m26[_4900].z * fast::max((_532._m15[_4900] * float4(in.m_2025, 1.0)).w, 0.0);
                            float4 _5049 = _532._m15[_4900] * float4((in.m_2025 + (_2556 * (_5025 * _532._m25.x))) + (_4934 * (_5025 * _532._m25.y)), 1.0);
                            float _5051 = _5049.w;
                            if (_5051 <= 0.0)
                            {
                                _8953 = 1.0;
                                break;
                            }
                            float3 _5060 = _5049.xyz / float3(_5051);
                            float _5062 = _5060.x;
                            bool _5063 = _5062 < 0.0;
                            bool _5070;
                            if (!_5063)
                            {
                                _5070 = _5062 > 1.0;
                            }
                            else
                            {
                                _5070 = _5063;
                            }
                            bool _5077;
                            if (!_5070)
                            {
                                _5077 = _5060.y < 0.0;
                            }
                            else
                            {
                                _5077 = _5070;
                            }
                            bool _5084;
                            if (!_5077)
                            {
                                _5084 = _5060.y > 1.0;
                            }
                            else
                            {
                                _5084 = _5077;
                            }
                            bool _5091;
                            if (!_5084)
                            {
                                _5091 = _5060.z > 1.0;
                            }
                            else
                            {
                                _5091 = _5084;
                            }
                            if (_5091)
                            {
                                _8953 = 1.0;
                                break;
                            }
                            float _5097 = _5060.z;
                            float2 _5270 = _532._m26[_4900].xy + (_5060.xy * _532._m23.zw);
                            float2 _5283 = _532._m22.xy * 0.5;
                            float4 _5296 = float4(_532._m26[_4900].xy + _5283, (_532._m26[_4900].xy + _532._m23.zw) - _5283);
                            float _8951;
                            do
                            {
                                int _5313 = int(_532._m25.z);
                                if (_5313 > 0)
                                {
                                    float2 _5347 = _532._m22.xy * _532._m25.w;
                                    float _5349 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _5357 = 1.0 / float(_5313);
                                    float _8949;
                                    float _8950;
                                    float2 _8952;
                                    _8952 = float2(cos(_5349), sin(_5349));
                                    _8950 = 0.0;
                                    _8949 = 0.0;
                                    for (int _8948 = 0; _8948 < _5313; )
                                    {
                                        float _5368 = (float(_8948) + 0.5) * _5357;
                                        float2 _5372 = _8952 * sqrt(_5368);
                                        float _5375 = 1.0 - (0.5 * _5368);
                                        _8952 = float2((_8952.x * (-0.7373688220977783203125)) - (_8952.y * 0.675490319728851318359375), (_8952.x * 0.675490319728851318359375) + (_8952.y * (-0.7373688220977783203125)));
                                        _8950 += _5375;
                                        _8949 += (_5375 * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_5270 + (_5372 * _5347), _5296.xy, _5296.zw), _5097).xy, _5097));
                                        _8948++;
                                        continue;
                                    }
                                    _8951 = _8949 / _8950;
                                    break;
                                }
                                float _8947;
                                do
                                {
                                    int _5454 = int(_532._m22.z);
                                    if (_5454 <= 0)
                                    {
                                        float2 _5464 = fast::clamp(_5270, _5296.xy, _5296.zw);
                                        _8947 = spvDepthCast(_550).sample_compare(_550Smplr, float3(_5464, _5097).xy, _5097);
                                        break;
                                    }
                                    float2 _5477 = (_5270 / _532._m22.xy) + float2(0.5);
                                    float2 _5478 = floor(_5477);
                                    float2 _5483 = _5477 - _5478;
                                    float2 _5486 = _5478 - float2(0.5);
                                    bool _5490 = _5454 == 1;
                                    if (_5490)
                                    {
                                        float2 _5493 = _5483 * 2.0;
                                        _5438[0] = float2(3.0) - _5493;
                                        _5438[1] = float2(1.0) + _5493;
                                        _5439[0] = ((float2(2.0) - _5483) / _5438[0]) - float2(1.0);
                                        _5439[1] = (_5483 / _5438[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _5520 = _5483 * 3.0;
                                        _5438[0] = float2(4.0) - _5520;
                                        _5438[1] = float2(7.0);
                                        _5438[2] = float2(1.0) + _5520;
                                        _5439[0] = ((float2(3.0) - (_5483 * 2.0)) / _5438[0]) - float2(2.0);
                                        _5439[1] = (float2(3.0) + _5483) / _5438[1];
                                        _5439[2] = (_5483 / _5438[2]) + float2(2.0);
                                    }
                                    int _9126 = _5490 ? 2 : 3;
                                    int _8937;
                                    float _8940;
                                    _8940 = 0.0;
                                    _8937 = 0;
                                    float _8946;
                                    for (; _8937 < _9126; _8940 = _8946, _8937++)
                                    {
                                        _8946 = _8940;
                                        for (int _8943 = 0; _8943 < _9126; )
                                        {
                                            _8946 += ((_5438[_8943].x * _5438[_8937].y) * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_532._m22.xy * (_5486 + float2(_5439[_8943].x, _5439[_8937].y)), _5296.xy, _5296.zw), _5097).xy, _5097));
                                            _8943++;
                                            continue;
                                        }
                                    }
                                    _8947 = _8940 * (_5490 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _8951 = _8947;
                                break;
                            } while(false);
                            _8953 = _8951;
                            break;
                        }
                        uint _5109 = _4900 - _5003;
                        if (_5109 >= uint(_532._m21.w))
                        {
                            _8953 = 1.0;
                            break;
                        }
                        float _5130 = _532._m27[_5109].w * length(in.m_2025 - _532._m27[_5109].xyz);
                        float3 _5148 = ((in.m_2025 + (_2556 * (_5130 * _532._m25.x))) + (_4934 * (_5130 * _532._m25.y))) - _532._m27[_5109].xyz;
                        float3 _5150 = abs(_5148);
                        float _5152 = _5150.x;
                        float _5154 = _5150.y;
                        bool _5155 = _5152 >= _5154;
                        bool _5163;
                        if (_5155)
                        {
                            _5163 = _5152 >= _5150.z;
                        }
                        else
                        {
                            _5163 = _5155;
                        }
                        float _8917;
                        int _8919;
                        if (_5163)
                        {
                            _8919 = (_5148.x > 0.0) ? 0 : 1;
                            _8917 = _5152;
                        }
                        else
                        {
                            float _5175 = _5150.z;
                            bool _5176 = _5154 >= _5175;
                            int _8920;
                            if (_5176)
                            {
                                _8920 = (_5148.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _8920 = (_5148.z > 0.0) ? 4 : 5;
                            }
                            _8919 = _8920;
                            _8917 = _5176 ? _5154 : _5175;
                        }
                        if (_8917 <= 0.0)
                        {
                            _8953 = 1.0;
                            break;
                        }
                        float2 _5213 = float2(dot(_5148, _1433[_8919]), dot(_5148, _1442[_8919])) / float2(_8917 * _532._m24.z);
                        float _5220 = _532._m28[_5109].z + (_532._m28[_5109].w / _8917);
                        if (_5220 > 1.0)
                        {
                            _8953 = 1.0;
                            break;
                        }
                        float2 _5238 = _532._m28[_5109].xy + (float2(float(spvSMod(_8919, 3)), float(_8919 / 3)) * _532._m24.xy);
                        float2 _5626 = _5238 + (float2(0.5 + (0.5 * _5213.x), 0.5 - (0.5 * _5213.y)) * _532._m24.xy);
                        float2 _5639 = _532._m22.xy * 0.5;
                        float4 _5652 = float4(_5238 + _5639, (_5238 + _532._m24.xy) - _5639);
                        float _8935;
                        do
                        {
                            int _5669 = int(_532._m25.z);
                            if (_5669 > 0)
                            {
                                float2 _5703 = _532._m22.xy * _532._m25.w;
                                float _5705 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _5713 = 1.0 / float(_5669);
                                float _8933;
                                float _8934;
                                float2 _8936;
                                _8936 = float2(cos(_5705), sin(_5705));
                                _8934 = 0.0;
                                _8933 = 0.0;
                                for (int _8932 = 0; _8932 < _5669; )
                                {
                                    float _5724 = (float(_8932) + 0.5) * _5713;
                                    float2 _5728 = _8936 * sqrt(_5724);
                                    float _5731 = 1.0 - (0.5 * _5724);
                                    _8936 = float2((_8936.x * (-0.7373688220977783203125)) - (_8936.y * 0.675490319728851318359375), (_8936.x * 0.675490319728851318359375) + (_8936.y * (-0.7373688220977783203125)));
                                    _8934 += _5731;
                                    _8933 += (_5731 * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_5626 + (_5728 * _5703), _5652.xy, _5652.zw), _5220).xy, _5220));
                                    _8932++;
                                    continue;
                                }
                                _8935 = _8933 / _8934;
                                break;
                            }
                            float _8931;
                            do
                            {
                                int _5810 = int(_532._m22.z);
                                if (_5810 <= 0)
                                {
                                    _8931 = spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_5626, _5652.xy, _5652.zw), _5220).xy, _5220);
                                    break;
                                }
                                float2 _5833 = (_5626 / _532._m22.xy) + float2(0.5);
                                float2 _5834 = floor(_5833);
                                float2 _5839 = _5833 - _5834;
                                float2 _5842 = _5834 - float2(0.5);
                                bool _5846 = _5810 == 1;
                                if (_5846)
                                {
                                    float2 _5849 = _5839 * 2.0;
                                    _5794[0] = float2(3.0) - _5849;
                                    _5794[1] = float2(1.0) + _5849;
                                    _5795[0] = ((float2(2.0) - _5839) / _5794[0]) - float2(1.0);
                                    _5795[1] = (_5839 / _5794[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _5876 = _5839 * 3.0;
                                    _5794[0] = float2(4.0) - _5876;
                                    _5794[1] = float2(7.0);
                                    _5794[2] = float2(1.0) + _5876;
                                    _5795[0] = ((float2(3.0) - (_5839 * 2.0)) / _5794[0]) - float2(2.0);
                                    _5795[1] = (float2(3.0) + _5839) / _5794[1];
                                    _5795[2] = (_5839 / _5794[2]) + float2(2.0);
                                }
                                int _9129 = _5846 ? 2 : 3;
                                int _8921;
                                float _8924;
                                _8924 = 0.0;
                                _8921 = 0;
                                float _8930;
                                for (; _8921 < _9129; _8924 = _8930, _8921++)
                                {
                                    _8930 = _8924;
                                    for (int _8927 = 0; _8927 < _9129; )
                                    {
                                        _8930 += ((_5794[_8927].x * _5794[_8921].y) * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_532._m22.xy * (_5842 + float2(_5795[_8927].x, _5795[_8921].y)), _5652.xy, _5652.zw), _5220).xy, _5220));
                                        _8927++;
                                        continue;
                                    }
                                }
                                _8931 = _8924 * (_5846 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _8935 = _8931;
                            break;
                        } while(false);
                        _8953 = _8935;
                        break;
                    } while(false);
                    _9019 = _4965 * _8953;
                }
                else
                {
                    _9019 = _4965;
                }
                float _2712 = dot(_8480, _4934);
                _2741 = _8784 + (((_8477 * fast::max(_2712, 0.0)) * _9019) + (_9019 * ((powr(fast::max(dot(_8480, fast::normalize(_4934 + _2545)), 0.0), _2505._m1.w) * _2505._m1.z) * step(0.0, _2712))));
            }
            _8783 = _8784;
        }
        else
        {
            _8783 = _2660;
        }
        _8782 = _8783;
    }
    else
    {
        float _2747 = fast::clamp(_214._m0[2].x, 0.0, 1.0);
        float _2751 = fast::clamp(_214._m0[1].w, 0.04500000178813934326171875, 1.0);
        float _2755 = _2751 * _2751;
        float3 _2760 = _8477 * (1.0 - _2747);
        float3 _2766 = mix(float3(0.039999999105930328369140625), _8477, float3(_2747));
        bool _2770 = _8332 > 0.0;
        float3 _8509;
        if (_2770)
        {
            float3 _2775 = dfdx(in.m_2025);
            float3 _2777 = dfdy(in.m_2025);
            float3 _2778 = cross(_2775, _2777);
            float3 _8510;
            if (dot(_2778, _2778) > 9.9999996826552253889678874634872e-21)
            {
                _8510 = fast::normalize((fast::normalize(_2778) * ((dot(_2778, _2545) < 0.0) ? (-1.0) : 1.0)) + (_8480 - _2446));
            }
            else
            {
                _8510 = _8480;
            }
            _8509 = _8510;
        }
        else
        {
            _8509 = _8480;
        }
        float _2804 = fast::max(dot(_8509, _2545), 9.9999997473787516355514526367188e-05);
        float _2813 = dot(_8509, _2538);
        float _2814 = fast::clamp(_2813, 0.0, 1.0);
        float _2819 = fast::clamp(dot(_8509, _2550), 0.0, 1.0);
        float _2824 = fast::clamp(dot(_2545, _2550), 0.0, 1.0);
        float _8513;
        float _8514;
        if (_2770)
        {
            _8514 = fast::max(_2804, 0.5);
            _8513 = fast::max(_2824, 0.5);
        }
        else
        {
            _8514 = _2804;
            _8513 = _2824;
        }
        float3 _5978 = float3(1.0) - _2766;
        float3 _5981 = _2766 + (_5978 * powr(1.0 - _8513, 5.0));
        float _5988 = _2755 * _2755;
        float _5993 = _5988 - 1.0;
        float _5995 = ((_2819 * _2819) * _5993) + 1.0;
        float _6015 = 1.0 - _5988;
        float _6019 = sqrt(((_8514 * _8514) * _6015) + _5988);
        float3 _2870 = (((((float3(1.0) - _5981) * _2760) * fast::clamp(dot(_8480, _2538), 0.0, 1.0)) + (((_5981 * ((_5988 / ((3.1415927410125732421875 * _5995) * _5995)) * (0.5 / fast::max((_2814 * _6019) + (_8514 * sqrt(((_2814 * _2814) * _6015) + _5988)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _2814)) * _2587) * _8518;
        float3 _8608;
        if (_2770)
        {
            _8608 = _2870 + (((((_2760 * _2587) * _8518) * _8332) * fast::clamp(-_2813, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2545, _2538), 0.0, 1.0), 3.0))));
        }
        else
        {
            _8608 = _2870;
        }
        float3 _8543;
        float2 _8559;
        float3 _8571;
        if (_532._m29.x > 0.5)
        {
            float4 _6052 = _1895.sample(_1897, (((float2(_8514, _2751) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _6111 = (_532._m29.z * _8480.x) - (_532._m29.w * _8480.z);
            float _6124 = (_532._m29.w * _8480.x) + (_532._m29.z * _8480.z);
            float _6142 = 1.09254801273345947265625 * _6111;
            spvUnsafeArray<float, 9> _8055 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _8480.y, 0.48860299587249755859375 * _6124, 0.48860299587249755859375 * _6111, _6142 * _8480.y, (1.09254801273345947265625 * _8480.y) * _6124, 0.3153919875621795654296875 * (((3.0 * _6124) * _6124) - 1.0), _6142 * _6124, 0.546274006366729736328125 * ((_6111 * _6111) - (_8480.y * _8480.y)) });
            spvUnsafeArray<float, 9> _6056 = _8055;
            float3 _8526;
            _8526 = float3(0.0);
            for (int _8525 = 0; _8525 < 9; )
            {
                _8526 += (_1790.read(uint2((int2(496, 256) + int2(_8525, 0))), 0).xyz * _6056[_8525]);
                _8525++;
                continue;
            }
            float3 _2924 = reflect(-_2545, _8509);
            float _6237 = _2924.x;
            float _6242 = _2924.z;
            float2 _6274 = float2((precise::atan2((_532._m29.z * _6237) - (_532._m29.w * _6242), -((_532._m29.w * _6237) + (_532._m29.z * _6242))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_2924.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _6206 = _2751 * 5.0;
            int _6209 = min(int(_6206), 4);
            float2 _6295 = (_6274 * float2(_1851[_6209].zw)) - float2(0.5);
            float2 _6297 = floor(_6295);
            float2 _6300 = _6295 - _6297;
            int _6303 = int(_6297.x);
            int _6306 = int(_6297.y);
            int _8528;
            if (_6303 < 0)
            {
                _8528 = _6303 + _1851[_6209].z;
            }
            else
            {
                _8528 = _6303;
            }
            int _8529;
            if (_8528 >= _1851[_6209].z)
            {
                _8529 = _8528 - _1851[_6209].z;
            }
            else
            {
                _8529 = _8528;
            }
            int _6326 = _8529 + 1;
            int _9130 = (_6326 == _1851[_6209].z) ? 0 : _6326;
            int _6341 = min((_6306 + 1), (_1851[_6209].w - 1));
            int _6343 = max(_6306, 0);
            float3 _6396 = float3(_6300.x);
            int _6216 = _6209 + 1;
            float2 _6428 = (_6274 * float2(_1851[_6216].zw)) - float2(0.5);
            float2 _6430 = floor(_6428);
            float2 _6433 = _6428 - _6430;
            int _6436 = int(_6430.x);
            int _6439 = int(_6430.y);
            int _8535;
            if (_6436 < 0)
            {
                _8535 = _6436 + _1851[_6216].z;
            }
            else
            {
                _8535 = _6436;
            }
            int _8536;
            if (_8535 >= _1851[_6216].z)
            {
                _8536 = _8535 - _1851[_6216].z;
            }
            else
            {
                _8536 = _8535;
            }
            int _6459 = _8536 + 1;
            int _9131 = (_6459 == _1851[_6216].z) ? 0 : _6459;
            int _6474 = min((_6439 + 1), (_1851[_6216].w - 1));
            int _6476 = max(_6439, 0);
            float3 _6529 = float3(_6433.x);
            float3 _6231 = mix(mix(mix(_1790.read(uint2((_1851[_6209].xy + int2(_8529, _6343))), 0).xyz, _1790.read(uint2((_1851[_6209].xy + int2(_9130, _6343))), 0).xyz, _6396), mix(_1790.read(uint2((_1851[_6209].xy + int2(_8529, _6341))), 0).xyz, _1790.read(uint2((_1851[_6209].xy + int2(_9130, _6341))), 0).xyz, _6396), float3(_6300.y)), mix(mix(_1790.read(uint2((_1851[_6216].xy + int2(_8536, _6476))), 0).xyz, _1790.read(uint2((_1851[_6216].xy + int2(_9131, _6476))), 0).xyz, _6529), mix(_1790.read(uint2((_1851[_6216].xy + int2(_8536, _6474))), 0).xyz, _1790.read(uint2((_1851[_6216].xy + int2(_9131, _6474))), 0).xyz, _6529), float3(_6433.y)), float3(_6206 - float(_6209))) * _532._m29.y;
            _8571 = fast::max(_8526, float3(0.0)) * _532._m29.y;
            _8559 = _6052.xy;
            _8543 = _6231;
        }
        else
        {
            float4 _6547 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _2751) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _6549 = _6547.x;
            float3 _6584 = mix(_532._m9.xyz, _532._m8.xyz, float3((_8480.y * 0.5) + 0.5)) * _532._m8.w;
            _8571 = _6584;
            _8559 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_6549 * _6549, exp2((-9.27999973297119140625) * _8514)) * _6549) + _6547.y)) + _6547.zw;
            _8543 = mix(mix(_532._m9.xyz, _532._m8.xyz, float3((reflect(-_2545, _8509).y * 0.5) + 0.5)) * _532._m8.w, _6584, float3(_2751));
        }
        bool _2950 = _2505._m6.w > 0.5;
        bool _2956;
        if (_2950)
        {
            _2956 = _532._m33.z > 0.5;
        }
        else
        {
            _2956 = _2950;
        }
        float3 _8580;
        if (_2956)
        {
            float3 _8556;
            do
            {
                float _6663 = ((_532._m32.x * (1.0 - smoothstep(_532._m33.x * 0.5, _532._m33.x, abs(dot(_532._m31.xyz, in.m_2025) - _532._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2556, _532._m31.xyz))) * (1.0 - smoothstep(_532._m32.y * 0.5, _532._m32.y, _2751));
                if (_6663 <= 0.0)
                {
                    _8556 = _8543;
                    break;
                }
                float4 _6688 = _532._m30 * float4(in.m_2025 + ((_8480 - (_532._m31.xyz * dot(_8480, _532._m31.xyz))) * _532._m32.w), 1.0);
                float2 _6701 = ((float2(_6688.x, -_6688.y) / float2(_6688.w)) * 0.5) + float2(0.5);
                float _6705 = _532._m32.z * _2751;
                float3 _8554;
                float _8555;
                _8555 = 0.0;
                _8554 = float3(0.0);
                for (int _8553 = 0; _8553 < 12; )
                {
                    float _6712 = float(_8553);
                    float _6720 = _6712 * 2.3999631404876708984375;
                    float2 _6732 = _6701 + (float2(cos(_6720) * _532._m33.y, sin(_6720)) * (sqrt((_6712 + 0.5) * 0.083333335816860198974609375) * _6705));
                    float2 _6737 = fast::min(_6732, float2(1.0) - _6732);
                    float _6743 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_6737.x, _6737.y));
                    float4 _6751 = _2341.sample(_298, fast::clamp(_6732, float2(0.0), float2(1.0)), level(0.0));
                    float3 _6753 = _6751.xyz;
                    _8555 += (_6751.w * _6743);
                    _8554 += ((_6753 / (float3(1.0) - fast::min(_6753, float3(0.99500000476837158203125)))) * _6743);
                    _8553++;
                    continue;
                }
                _8556 = mix(_8543, (_8554 * float3(0.083333335816860198974609375)) + (_8543 * (1.0 - (_8555 * 0.083333335816860198974609375))), float3(_6663));
                break;
            } while(false);
            _8580 = _8556;
        }
        else
        {
            _8580 = _8543;
        }
        float3 _2976 = (_2766 * _8559.x) + float3(_8559.y);
        float3 _2992 = _8608 + (((((float3(1.0) - _2976) * _2760) * _8571) + (_2976 * _8580)) * _8594);
        float3 _8785;
        if (_532._m13.w > 0.5)
        {
            float2 _6817 = fast::clamp(floor(gl_FragCoord.xy * _532._m12.xy), float2(0.0), _532._m13.xy - float2(1.0));
            uint _6845 = uint((((fast::clamp(floor((log2(fast::max(dot(_532._m11.xyz, in.m_2025) + _532._m11.w, 9.9999999747524270787835121154785e-07)) * _532._m12.z) + _532._m12.w), 0.0, _532._m13.z - 1.0) * _532._m13.y) + _6817.y) * _532._m13.x) + _6817.x);
            uint _6847 = _6845 >> uint(2);
            uint _6849 = _6845 & 3u;
            uint _6853 = _2155._m0[_6847][_6849] & 65535u;
            uint _6855 = _2155._m0[_6847][_6849] >> uint(16);
            float3 _8730;
            _8730 = _2992;
            float3 _3092;
            spvUnsafeArray<float2, 3> _7412;
            spvUnsafeArray<float2, 3> _7413;
            spvUnsafeArray<float2, 3> _7768;
            spvUnsafeArray<float2, 3> _7769;
            for (uint _8611 = _6853; _8611 < (_6853 + _6855); _8730 = _3092, _8611++)
            {
                uint _6861 = _8611 / 3u;
                uint _6874 = (_2177._m0[_6861 >> uint(2)][_6861 & 3u] >> ((_8611 - (_6861 * 3u)) * 10u)) & 1023u;
                float3 _6891 = _2017._m0[_6874].xyz - in.m_2025;
                float _6894 = dot(_6891, _6891);
                float _6898 = _6894 * _2017._m0[_6874].w;
                float _6903 = fast::clamp(1.0 - (_6898 * _6898), 0.0, 1.0);
                float3 _6908 = _6891 * rsqrt(fast::max(_6894, 9.9999999392252902907785028219223e-09));
                float _6926 = fast::clamp((dot(-_6908, _2060._m0[_6874].xyz) * _2052._m0[_6874].w) + _2060._m0[_6874].w, 0.0, 1.0);
                float3 _6939 = _2052._m0[_6874].xyz * ((((_6903 * _6903) * _6926) * _6926) / fast::max(_6894, 9.9999997473787516355514526367188e-05));
                float3 _8728;
                if (_2561)
                {
                    float _8648;
                    do
                    {
                        uint _6977 = uint(_532._m21.z);
                        if (_6874 < _6977)
                        {
                            float _6999 = _532._m26[_6874].z * fast::max((_532._m15[_6874] * float4(in.m_2025, 1.0)).w, 0.0);
                            float4 _7023 = _532._m15[_6874] * float4((in.m_2025 + (_2556 * (_6999 * _532._m25.x))) + (_6908 * (_6999 * _532._m25.y)), 1.0);
                            float _7025 = _7023.w;
                            if (_7025 <= 0.0)
                            {
                                _8648 = 1.0;
                                break;
                            }
                            float3 _7034 = _7023.xyz / float3(_7025);
                            float _7036 = _7034.x;
                            bool _7037 = _7036 < 0.0;
                            bool _7044;
                            if (!_7037)
                            {
                                _7044 = _7036 > 1.0;
                            }
                            else
                            {
                                _7044 = _7037;
                            }
                            bool _7051;
                            if (!_7044)
                            {
                                _7051 = _7034.y < 0.0;
                            }
                            else
                            {
                                _7051 = _7044;
                            }
                            bool _7058;
                            if (!_7051)
                            {
                                _7058 = _7034.y > 1.0;
                            }
                            else
                            {
                                _7058 = _7051;
                            }
                            bool _7065;
                            if (!_7058)
                            {
                                _7065 = _7034.z > 1.0;
                            }
                            else
                            {
                                _7065 = _7058;
                            }
                            if (_7065)
                            {
                                _8648 = 1.0;
                                break;
                            }
                            float _7071 = _7034.z;
                            float2 _7244 = _532._m26[_6874].xy + (_7034.xy * _532._m23.zw);
                            float2 _7257 = _532._m22.xy * 0.5;
                            float4 _7270 = float4(_532._m26[_6874].xy + _7257, (_532._m26[_6874].xy + _532._m23.zw) - _7257);
                            float _8646;
                            do
                            {
                                int _7287 = int(_532._m25.z);
                                if (_7287 > 0)
                                {
                                    float2 _7321 = _532._m22.xy * _532._m25.w;
                                    float _7323 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7331 = 1.0 / float(_7287);
                                    float _8644;
                                    float _8645;
                                    float2 _8647;
                                    _8647 = float2(cos(_7323), sin(_7323));
                                    _8645 = 0.0;
                                    _8644 = 0.0;
                                    for (int _8643 = 0; _8643 < _7287; )
                                    {
                                        float _7342 = (float(_8643) + 0.5) * _7331;
                                        float2 _7346 = _8647 * sqrt(_7342);
                                        float _7349 = 1.0 - (0.5 * _7342);
                                        _8647 = float2((_8647.x * (-0.7373688220977783203125)) - (_8647.y * 0.675490319728851318359375), (_8647.x * 0.675490319728851318359375) + (_8647.y * (-0.7373688220977783203125)));
                                        _8645 += _7349;
                                        _8644 += (_7349 * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_7244 + (_7346 * _7321), _7270.xy, _7270.zw), _7071).xy, _7071));
                                        _8643++;
                                        continue;
                                    }
                                    _8646 = _8644 / _8645;
                                    break;
                                }
                                float _8642;
                                do
                                {
                                    int _7428 = int(_532._m22.z);
                                    if (_7428 <= 0)
                                    {
                                        float2 _7438 = fast::clamp(_7244, _7270.xy, _7270.zw);
                                        _8642 = spvDepthCast(_550).sample_compare(_550Smplr, float3(_7438, _7071).xy, _7071);
                                        break;
                                    }
                                    float2 _7451 = (_7244 / _532._m22.xy) + float2(0.5);
                                    float2 _7452 = floor(_7451);
                                    float2 _7457 = _7451 - _7452;
                                    float2 _7460 = _7452 - float2(0.5);
                                    bool _7464 = _7428 == 1;
                                    if (_7464)
                                    {
                                        float2 _7467 = _7457 * 2.0;
                                        _7412[0] = float2(3.0) - _7467;
                                        _7412[1] = float2(1.0) + _7467;
                                        _7413[0] = ((float2(2.0) - _7457) / _7412[0]) - float2(1.0);
                                        _7413[1] = (_7457 / _7412[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7494 = _7457 * 3.0;
                                        _7412[0] = float2(4.0) - _7494;
                                        _7412[1] = float2(7.0);
                                        _7412[2] = float2(1.0) + _7494;
                                        _7413[0] = ((float2(3.0) - (_7457 * 2.0)) / _7412[0]) - float2(2.0);
                                        _7413[1] = (float2(3.0) + _7457) / _7412[1];
                                        _7413[2] = (_7457 / _7412[2]) + float2(2.0);
                                    }
                                    int _9133 = _7464 ? 2 : 3;
                                    int _8632;
                                    float _8635;
                                    _8635 = 0.0;
                                    _8632 = 0;
                                    float _8641;
                                    for (; _8632 < _9133; _8635 = _8641, _8632++)
                                    {
                                        _8641 = _8635;
                                        for (int _8638 = 0; _8638 < _9133; )
                                        {
                                            _8641 += ((_7412[_8638].x * _7412[_8632].y) * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_532._m22.xy * (_7460 + float2(_7413[_8638].x, _7413[_8632].y)), _7270.xy, _7270.zw), _7071).xy, _7071));
                                            _8638++;
                                            continue;
                                        }
                                    }
                                    _8642 = _8635 * (_7464 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _8646 = _8642;
                                break;
                            } while(false);
                            _8648 = _8646;
                            break;
                        }
                        uint _7083 = _6874 - _6977;
                        if (_7083 >= uint(_532._m21.w))
                        {
                            _8648 = 1.0;
                            break;
                        }
                        float _7104 = _532._m27[_7083].w * length(in.m_2025 - _532._m27[_7083].xyz);
                        float3 _7122 = ((in.m_2025 + (_2556 * (_7104 * _532._m25.x))) + (_6908 * (_7104 * _532._m25.y))) - _532._m27[_7083].xyz;
                        float3 _7124 = abs(_7122);
                        float _7126 = _7124.x;
                        float _7128 = _7124.y;
                        bool _7129 = _7126 >= _7128;
                        bool _7137;
                        if (_7129)
                        {
                            _7137 = _7126 >= _7124.z;
                        }
                        else
                        {
                            _7137 = _7129;
                        }
                        float _8612;
                        int _8614;
                        if (_7137)
                        {
                            _8614 = (_7122.x > 0.0) ? 0 : 1;
                            _8612 = _7126;
                        }
                        else
                        {
                            float _7149 = _7124.z;
                            bool _7150 = _7128 >= _7149;
                            int _8615;
                            if (_7150)
                            {
                                _8615 = (_7122.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _8615 = (_7122.z > 0.0) ? 4 : 5;
                            }
                            _8614 = _8615;
                            _8612 = _7150 ? _7128 : _7149;
                        }
                        if (_8612 <= 0.0)
                        {
                            _8648 = 1.0;
                            break;
                        }
                        float2 _7187 = float2(dot(_7122, _1433[_8614]), dot(_7122, _1442[_8614])) / float2(_8612 * _532._m24.z);
                        float _7194 = _532._m28[_7083].z + (_532._m28[_7083].w / _8612);
                        if (_7194 > 1.0)
                        {
                            _8648 = 1.0;
                            break;
                        }
                        float2 _7212 = _532._m28[_7083].xy + (float2(float(spvSMod(_8614, 3)), float(_8614 / 3)) * _532._m24.xy);
                        float2 _7600 = _7212 + (float2(0.5 + (0.5 * _7187.x), 0.5 - (0.5 * _7187.y)) * _532._m24.xy);
                        float2 _7613 = _532._m22.xy * 0.5;
                        float4 _7626 = float4(_7212 + _7613, (_7212 + _532._m24.xy) - _7613);
                        float _8630;
                        do
                        {
                            int _7643 = int(_532._m25.z);
                            if (_7643 > 0)
                            {
                                float2 _7677 = _532._m22.xy * _532._m25.w;
                                float _7679 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7687 = 1.0 / float(_7643);
                                float _8628;
                                float _8629;
                                float2 _8631;
                                _8631 = float2(cos(_7679), sin(_7679));
                                _8629 = 0.0;
                                _8628 = 0.0;
                                for (int _8627 = 0; _8627 < _7643; )
                                {
                                    float _7698 = (float(_8627) + 0.5) * _7687;
                                    float2 _7702 = _8631 * sqrt(_7698);
                                    float _7705 = 1.0 - (0.5 * _7698);
                                    _8631 = float2((_8631.x * (-0.7373688220977783203125)) - (_8631.y * 0.675490319728851318359375), (_8631.x * 0.675490319728851318359375) + (_8631.y * (-0.7373688220977783203125)));
                                    _8629 += _7705;
                                    _8628 += (_7705 * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_7600 + (_7702 * _7677), _7626.xy, _7626.zw), _7194).xy, _7194));
                                    _8627++;
                                    continue;
                                }
                                _8630 = _8628 / _8629;
                                break;
                            }
                            float _8626;
                            do
                            {
                                int _7784 = int(_532._m22.z);
                                if (_7784 <= 0)
                                {
                                    _8626 = spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_7600, _7626.xy, _7626.zw), _7194).xy, _7194);
                                    break;
                                }
                                float2 _7807 = (_7600 / _532._m22.xy) + float2(0.5);
                                float2 _7808 = floor(_7807);
                                float2 _7813 = _7807 - _7808;
                                float2 _7816 = _7808 - float2(0.5);
                                bool _7820 = _7784 == 1;
                                if (_7820)
                                {
                                    float2 _7823 = _7813 * 2.0;
                                    _7768[0] = float2(3.0) - _7823;
                                    _7768[1] = float2(1.0) + _7823;
                                    _7769[0] = ((float2(2.0) - _7813) / _7768[0]) - float2(1.0);
                                    _7769[1] = (_7813 / _7768[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7850 = _7813 * 3.0;
                                    _7768[0] = float2(4.0) - _7850;
                                    _7768[1] = float2(7.0);
                                    _7768[2] = float2(1.0) + _7850;
                                    _7769[0] = ((float2(3.0) - (_7813 * 2.0)) / _7768[0]) - float2(2.0);
                                    _7769[1] = (float2(3.0) + _7813) / _7768[1];
                                    _7769[2] = (_7813 / _7768[2]) + float2(2.0);
                                }
                                int _9136 = _7820 ? 2 : 3;
                                int _8616;
                                float _8619;
                                _8619 = 0.0;
                                _8616 = 0;
                                float _8625;
                                for (; _8616 < _9136; _8619 = _8625, _8616++)
                                {
                                    _8625 = _8619;
                                    for (int _8622 = 0; _8622 < _9136; )
                                    {
                                        _8625 += ((_7768[_8622].x * _7768[_8616].y) * spvDepthCast(_550).sample_compare(_550Smplr, float3(fast::clamp(_532._m22.xy * (_7816 + float2(_7769[_8622].x, _7769[_8616].y)), _7626.xy, _7626.zw), _7194).xy, _7194));
                                        _8622++;
                                        continue;
                                    }
                                }
                                _8626 = _8619 * (_7820 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _8630 = _8626;
                            break;
                        } while(false);
                        _8648 = _8630;
                        break;
                    } while(false);
                    _8728 = _6939 * _8648;
                }
                else
                {
                    _8728 = _6939;
                }
                float3 _3044 = fast::normalize(_6908 + _2545);
                float _3049 = fast::clamp(dot(_8480, _6908), 0.0, 1.0);
                float _3054 = fast::clamp(dot(_8480, _3044), 0.0, 1.0);
                float3 _7955 = _2766 + (_5978 * powr(1.0 - fast::clamp(dot(_2545, _3044), 0.0, 1.0), 5.0));
                float _7969 = ((_3054 * _3054) * _5993) + 1.0;
                _3092 = _8730 + (((((float3(1.0) - _7955) * _2760) + ((_7955 * ((_5988 / ((3.1415927410125732421875 * _7969) * _7969)) * (0.5 / fast::max((_3049 * _6019) + (_8514 * sqrt(((_3049 * _3049) * _6015) + _5988)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3049) * _8728);
            }
            _8785 = _8730;
        }
        else
        {
            _8785 = _2992;
        }
        _8782 = _8785;
    }
    float _3118 = -length(_2544);
    float _8831;
    if (_532._m9.w != 0.0)
    {
        float _3142 = _532._m9.w * (in.m_2025 - _532._m6.xyz).y;
        float _8828;
        if (abs(_3142) < 9.9999997473787516355514526367188e-05)
        {
            _8828 = 1.0 - (0.5 * _3142);
        }
        else
        {
            _8828 = (1.0 - exp(fast::min(-_3142, 60.0))) / _3142;
        }
        _8831 = 1.0 - exp((_3118 * (_532._m7.w * exp(fast::min((-_532._m9.w) * (_532._m6.y - _532._m6.w), 30.0)))) * _8828);
    }
    else
    {
        _8831 = 1.0 - exp(_3118 * _532._m7.w);
    }
    float3 _3193 = mix(mix(_8782, _8477, float3(_2505._m1.y)), _532._m7.xyz, float3(_8831));
    float3 _8832;
    if (_532._m33.w > 0.5)
    {
        _8832 = _3193 / (float3(1.0) + _3193);
    }
    else
    {
        _8832 = _3193;
    }
    out.m_3205 = float4(_8832, in.m_2407.w);
    float2 _8916;
    do
    {
        if (in.m_3215.w <= 0.0)
        {
            _8916 = float2(0.0);
            break;
        }
        _8916 = ((in.m_3215.xy / float2(in.m_3215.w)) - (in.m_3214.xy / float2(in.m_3214.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3213 = _8916;
    return out;
}

