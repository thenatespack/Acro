// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 4225fe7ff86df1e7
// glsl-fnv1a64: e309292037e28414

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

struct _315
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

struct _1313
{
    uint4 _m0[1];
};

struct _2908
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

struct _3593
{
    float4 _m0[1024];
};

struct _3627
{
    float4 _m0[1024];
};

struct _3635
{
    float4 _m0[1024];
};

struct _3729
{
    uint4 _m0[1024];
};

struct _3750
{
    uint4 _m0[1024];
};

constant float3 _22501 = {};
constant float2 _22533 = {};
constant float4 _22545 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5168 [[color(0)]];
    float2 m_5176 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4259 [[user(locn5)]];
    float4 m_5177 [[user(locn6)]];
    float4 m_5178 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float4 m_4035 [[user(locn9)]];
    float4 m_4526 [[user(locn10)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4511 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5018 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22474;
    float3 _22488;
    float3 _22505;
    float2 _22521;
    float4 _22537;
    float2 _22559;
    float4 _22576;
    float2 _22600;
    float4 _22619;
    if (_3987)
    {
        float3 _5278 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5284 = fast::max(abs(_5278) - float3(0.5), float3(0.0));
        float3 _5287 = _5284 * _5284;
        float3 _5299 = _5287 / float3(fast::max((_5287.x + _5287.y) + _5287.z, 9.9999999392252902907785028219223e-09));
        float3 _5302 = in.m_3014 * _2910._m7.x;
        float3 _5304 = dfdx(in.m_3014);
        float3 _5306 = _5304 * _2910._m7.x;
        float3 _5308 = dfdy(in.m_3014);
        float3 _5310 = _5308 * _2910._m7.x;
        bool _5369 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22462;
        if (_5369)
        {
            _22462 = _5302.yz;
        }
        else
        {
            _22462 = float2(_5302.z, -_5302.y);
        }
        float2 _5318 = _22462 + _2910._m7.zw;
        bool _5386 = _2910._m7.y > 1.5;
        float2 _22463;
        if (_5386)
        {
            _22463 = _5302.zx;
        }
        else
        {
            _22463 = _5302.xz;
        }
        float2 _5323 = _22463 + _2910._m7.zw;
        float2 _22464;
        if (_5369)
        {
            _22464 = _5302.yx;
        }
        else
        {
            _22464 = float2(_5302.x, -_5302.y);
        }
        float2 _5328 = _22464 + _2910._m7.zw;
        float2 _22465;
        if (_5369)
        {
            _22465 = _5306.yz;
        }
        else
        {
            _22465 = float2(_5306.z, -_5306.y);
        }
        float2 _22466;
        if (_5369)
        {
            _22466 = _5310.yz;
        }
        else
        {
            _22466 = float2(_5310.z, -_5310.y);
        }
        float4 _5339 = float4(_22465, _22466);
        float2 _22467;
        if (_5386)
        {
            _22467 = _5306.zx;
        }
        else
        {
            _22467 = _5306.xz;
        }
        float2 _22468;
        if (_5386)
        {
            _22468 = _5310.zx;
        }
        else
        {
            _22468 = _5310.xz;
        }
        float4 _5350 = float4(_22467, _22468);
        float2 _22469;
        if (_5369)
        {
            _22469 = _5306.yx;
        }
        else
        {
            _22469 = float2(_5306.x, -_5306.y);
        }
        float2 _22470;
        if (_5369)
        {
            _22470 = _5310.yx;
        }
        else
        {
            _22470 = float2(_5310.x, -_5310.y);
        }
        float4 _5361 = float4(_22469, _22470);
        float _5525 = _5299.x;
        float4 _22471;
        if (_5525 > 0.0)
        {
            _22471 = _3993.sample(_2567, _5318, gradient2d(_5339.xy, _5339.zw)) * _5525;
        }
        else
        {
            _22471 = float4(0.0);
        }
        float _5544 = _5299.y;
        float4 _22472;
        if (_5544 > 0.0)
        {
            _22472 = _22471 + (_3993.sample(_2567, _5323, gradient2d(_5350.xy, _5350.zw)) * _5544);
        }
        else
        {
            _22472 = _22471;
        }
        float _5563 = _5299.z;
        float4 _22473;
        if (_5563 > 0.0)
        {
            _22473 = _22472 + (_3993.sample(_2567, _5328, gradient2d(_5361.xy, _5361.zw)) * _5563);
        }
        else
        {
            _22473 = _22472;
        }
        _22619 = _5361;
        _22600 = _5328;
        _22576 = _5350;
        _22559 = _5323;
        _22537 = _5339;
        _22521 = _5318;
        _22505 = _5299;
        _22488 = _5278;
        _22474 = _22473;
    }
    else
    {
        _22619 = _22545;
        _22600 = _22533;
        _22576 = _22545;
        _22559 = _22533;
        _22537 = _22545;
        _22521 = _22533;
        _22505 = _22501;
        _22488 = _22501;
        _22474 = _3993.sample(_2567, _3983);
    }
    if ((_2910._m0.w * _22474.w) < _2910._m6.x)
    {
        discard_fragment();
    }
    float3 _4039 = ((in.m_4002.xyz * _2910._m0.xyz) * _22474.xyz) * in.m_4035.xyz;
    float3 _22477;
    if (_2910._m1.x > 0.5)
    {
        float2 _4054 = floor(in.m_3602.xz * float2(0.5));
        _22477 = _4039 * ((mod(abs(_4054.x + _4054.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22477 = _4039;
    }
    float3 _22731;
    float _23090;
    float2 _23141;
    if (_2910._m3.w > 0.5)
    {
        float3 _5640;
        float2 _5647;
        float _22475;
        do
        {
            float3 _5611 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5614 = floor(_5611 * float3(1.52587890625e-05));
            float3 _5619 = _5611 - (_5614 * 65536.0);
            float3 _5622 = floor(_5619 * float3(0.00390625));
            float3 _5630 = _5619 - (_5622 * 256.0);
            _5640 = (float3(_5630.x, _5622.x, _5614.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5647 = float2(_5630.y, _5622.y) * float2(0.0039215688593685626983642578125);
            float _5650 = _5614.y - 128.0;
            float _5656 = floor(_5650 * 0.03125) * 0.3333333432674407958984375;
            float3 _5662 = fast::normalize(in.m_2980);
            float _5666 = dot(_5662, in.m_2986.xyz);
            float _5678 = (_5666 / fast::max(length(in.m_2986.xyz - (_5662 * _5666)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5678) < (-2.0))
            {
                _22475 = 0.0;
                break;
            }
            float3 _5686 = in.m_3014 * (4.0 * exp2(mod(_5650, 32.0) * 0.3333333432674407958984375));
            float3 _5730 = floor(_5686);
            float3 _5733 = _5686 - _5730;
            float3 _5741 = (_5733 * _5733) * (float3(3.0) - (_5733 * 2.0));
            uint3 _5808 = uint3(int3(_5730));
            uint _5821 = (((_5808.x * 1597334677u) ^ (_5808.y * 3812015801u)) ^ (_5808.z * 2798796415u)) * 1597334677u;
            uint3 _5836 = uint3(int3(_5730 + float3(1.0, 0.0, 0.0)));
            uint _5849 = (((_5836.x * 1597334677u) ^ (_5836.y * 3812015801u)) ^ (_5836.z * 2798796415u)) * 1597334677u;
            float _5750 = _5741.x;
            uint3 _5864 = uint3(int3(_5730 + float3(0.0, 1.0, 0.0)));
            uint _5877 = (((_5864.x * 1597334677u) ^ (_5864.y * 3812015801u)) ^ (_5864.z * 2798796415u)) * 1597334677u;
            uint3 _5892 = uint3(int3(_5730 + float3(1.0, 1.0, 0.0)));
            uint _5905 = (((_5892.x * 1597334677u) ^ (_5892.y * 3812015801u)) ^ (_5892.z * 2798796415u)) * 1597334677u;
            float _5766 = _5741.y;
            uint3 _5920 = uint3(int3(_5730 + float3(0.0, 0.0, 1.0)));
            uint _5933 = (((_5920.x * 1597334677u) ^ (_5920.y * 3812015801u)) ^ (_5920.z * 2798796415u)) * 1597334677u;
            uint3 _5948 = uint3(int3(_5730 + float3(1.0, 0.0, 1.0)));
            uint _5961 = (((_5948.x * 1597334677u) ^ (_5948.y * 3812015801u)) ^ (_5948.z * 2798796415u)) * 1597334677u;
            uint3 _5976 = uint3(int3(_5730 + float3(0.0, 1.0, 1.0)));
            uint _5989 = (((_5976.x * 1597334677u) ^ (_5976.y * 3812015801u)) ^ (_5976.z * 2798796415u)) * 1597334677u;
            uint3 _6004 = uint3(int3(_5730 + float3(1.0)));
            uint _6017 = (((_6004.x * 1597334677u) ^ (_6004.y * 3812015801u)) ^ (_6004.z * 2798796415u)) * 1597334677u;
            float3 _5692 = (_5686 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6043 = floor(_5692);
            float3 _6046 = _5692 - _6043;
            float3 _6054 = (_6046 * _6046) * (float3(3.0) - (_6046 * 2.0));
            uint3 _6121 = uint3(int3(_6043));
            uint _6134 = (((_6121.x * 1597334677u) ^ (_6121.y * 3812015801u)) ^ (_6121.z * 2798796415u)) * 1597334677u;
            uint3 _6149 = uint3(int3(_6043 + float3(1.0, 0.0, 0.0)));
            uint _6162 = (((_6149.x * 1597334677u) ^ (_6149.y * 3812015801u)) ^ (_6149.z * 2798796415u)) * 1597334677u;
            float _6063 = _6054.x;
            uint3 _6177 = uint3(int3(_6043 + float3(0.0, 1.0, 0.0)));
            uint _6190 = (((_6177.x * 1597334677u) ^ (_6177.y * 3812015801u)) ^ (_6177.z * 2798796415u)) * 1597334677u;
            uint3 _6205 = uint3(int3(_6043 + float3(1.0, 1.0, 0.0)));
            uint _6218 = (((_6205.x * 1597334677u) ^ (_6205.y * 3812015801u)) ^ (_6205.z * 2798796415u)) * 1597334677u;
            float _6079 = _6054.y;
            uint3 _6233 = uint3(int3(_6043 + float3(0.0, 0.0, 1.0)));
            uint _6246 = (((_6233.x * 1597334677u) ^ (_6233.y * 3812015801u)) ^ (_6233.z * 2798796415u)) * 1597334677u;
            uint3 _6261 = uint3(int3(_6043 + float3(1.0, 0.0, 1.0)));
            uint _6274 = (((_6261.x * 1597334677u) ^ (_6261.y * 3812015801u)) ^ (_6261.z * 2798796415u)) * 1597334677u;
            uint3 _6289 = uint3(int3(_6043 + float3(0.0, 1.0, 1.0)));
            uint _6302 = (((_6289.x * 1597334677u) ^ (_6289.y * 3812015801u)) ^ (_6289.z * 2798796415u)) * 1597334677u;
            uint3 _6317 = uint3(int3(_6043 + float3(1.0)));
            uint _6330 = (((_6317.x * 1597334677u) ^ (_6317.y * 3812015801u)) ^ (_6317.z * 2798796415u)) * 1597334677u;
            float _5697 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5656);
            float _5701 = ((mix(mix(mix(float((_5821 ^ (_5821 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5849 ^ (_5849 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5750), mix(float((_5877 ^ (_5877 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5905 ^ (_5905 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5750), _5766), mix(mix(float((_5933 ^ (_5933 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5961 ^ (_5961 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5750), mix(float((_5989 ^ (_5989 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6017 ^ (_6017 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5750), _5766), _5741.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6134 ^ (_6134 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6162 ^ (_6162 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6063), mix(float((_6190 ^ (_6190 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6218 ^ (_6218 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6063), _6079), mix(mix(float((_6246 ^ (_6246 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6274 ^ (_6274 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6063), mix(float((_6302 ^ (_6302 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6330 ^ (_6330 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6063), _6079), _6054.z) * 0.3499999940395355224609375)) - 0.5;
            _22475 = smoothstep(-_5697, _5697, (_5678 + (-24.450000762939453125)) + (_5701 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5656)));
            break;
        } while(false);
        _23141 = _5647;
        _23090 = _22475;
        _22731 = mix(_22477, (in.m_4002.xyz * _5640) * mix(float3(1.0), _22474.xyz * 2.0, float3(0.5)), float3(_22475));
    }
    else
    {
        _23141 = float2(0.0);
        _23090 = 0.0;
        _22731 = _22477;
    }
    float3 _4096 = fast::normalize(in.m_2980);
    bool _4099 = _2910._m6.y > 0.5;
    float3 _22640;
    if (_4099 && _3987)
    {
        bool _6377 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6380 = sign(_22488 + float3(9.9999999747524270787835121154785e-07));
        float3 _22592;
        if (_22505.x > 0.0)
        {
            bool3 _6386 = bool3(_6377);
            float3 _6387 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6386);
            float3 _6390 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6386);
            float3 _6395 = float3(_6380.x, 0.0, 0.0);
            float4 _6508 = _3378.sample(_2567, _22521, gradient2d(_22537.xy, _22537.zw));
            float3 _22548;
            if (_2910._m6.z > 0.5)
            {
                float2 _22547;
                if (_2910._m6.z > 1.5)
                {
                    _22547 = _6508.xw;
                }
                else
                {
                    _22547 = _6508.xy;
                }
                float2 _6570 = (_22547 * 2.0) - float2(1.0);
                _22548 = float3(_6570, sqrt(fast::clamp(1.0 - dot(_6570, _6570), 0.0, 1.0)));
            }
            else
            {
                _22548 = (_6508.xyz * 2.0) - float3(1.0);
            }
            float2 _6592 = _22548.xy * _2910._m4.z;
            float3 _21057 = _22548;
            _21057.x = _6592.x;
            _21057.y = _6592.y;
            float3 _6520 = float3(dot(_22488, _6387), dot(_22488, _6390), dot(_22488, _6395)) + float3(0.0, 0.0, 1.0);
            float3 _6522 = _21057 * float3(-1.0, -1.0, 1.0);
            float3 _6533 = ((_6520 * dot(_6520, _6522)) / float3(_6520.z)) - _6522;
            _22592 = (((_6387 * _6533.x) + (_6390 * _6533.y)) + (_6395 * _6533.z)) * _22505.x;
        }
        else
        {
            _22592 = float3(0.0);
        }
        float3 _22635;
        if (_22505.y > 0.0)
        {
            bool3 _6411 = bool3(_2910._m7.y > 1.5);
            float3 _6412 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6411);
            float3 _6416 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6411);
            float3 _6421 = float3(0.0, _6380.y, 0.0);
            float4 _6613 = _3378.sample(_2567, _22559, gradient2d(_22576.xy, _22576.zw));
            float3 _22586;
            if (_2910._m6.z > 0.5)
            {
                float2 _22585;
                if (_2910._m6.z > 1.5)
                {
                    _22585 = _6613.xw;
                }
                else
                {
                    _22585 = _6613.xy;
                }
                float2 _6675 = (_22585 * 2.0) - float2(1.0);
                _22586 = float3(_6675, sqrt(fast::clamp(1.0 - dot(_6675, _6675), 0.0, 1.0)));
            }
            else
            {
                _22586 = (_6613.xyz * 2.0) - float3(1.0);
            }
            float2 _6697 = _22586.xy * _2910._m4.z;
            float3 _21068 = _22586;
            _21068.x = _6697.x;
            _21068.y = _6697.y;
            float3 _6625 = float3(dot(_22488, _6412), dot(_22488, _6416), dot(_22488, _6421)) + float3(0.0, 0.0, 1.0);
            float3 _6627 = _21068 * float3(-1.0, -1.0, 1.0);
            float3 _6638 = ((_6625 * dot(_6625, _6627)) / float3(_6625.z)) - _6627;
            _22635 = _22592 + ((((_6412 * _6638.x) + (_6416 * _6638.y)) + (_6421 * _6638.z)) * _22505.y);
        }
        else
        {
            _22635 = _22592;
        }
        float3 _22636;
        if (_22505.z > 0.0)
        {
            bool3 _6436 = bool3(_6377);
            float3 _6437 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6436);
            float3 _6440 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6436);
            float3 _6445 = float3(0.0, 0.0, _6380.z);
            float4 _6718 = _3378.sample(_2567, _22600, gradient2d(_22619.xy, _22619.zw));
            float3 _22629;
            if (_2910._m6.z > 0.5)
            {
                float2 _22628;
                if (_2910._m6.z > 1.5)
                {
                    _22628 = _6718.xw;
                }
                else
                {
                    _22628 = _6718.xy;
                }
                float2 _6780 = (_22628 * 2.0) - float2(1.0);
                _22629 = float3(_6780, sqrt(fast::clamp(1.0 - dot(_6780, _6780), 0.0, 1.0)));
            }
            else
            {
                _22629 = (_6718.xyz * 2.0) - float3(1.0);
            }
            float2 _6802 = _22629.xy * _2910._m4.z;
            float3 _21079 = _22629;
            _21079.x = _6802.x;
            _21079.y = _6802.y;
            float3 _6730 = float3(dot(_22488, _6437), dot(_22488, _6440), dot(_22488, _6445)) + float3(0.0, 0.0, 1.0);
            float3 _6732 = _21079 * float3(-1.0, -1.0, 1.0);
            float3 _6743 = ((_6730 * dot(_6730, _6732)) / float3(_6730.z)) - _6732;
            _22636 = _22635 + ((((_6437 * _6743.x) + (_6440 * _6743.y)) + (_6445 * _6743.z)) * _22505.z);
        }
        else
        {
            _22636 = _22635;
        }
        float3 _6466 = cross(in.m_3122, in.m_3124);
        _22640 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6466) * _22636) * ((dot(_6466, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22641;
        if (_4099)
        {
            float3 _4120 = in.m_2986.xyz - (_4096 * dot(_4096, in.m_2986.xyz));
            float3 _22642;
            if (dot(_4120, _4120) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4128 = fast::normalize(_4120);
                float4 _4143 = _3378.sample(_2567, _3983);
                float3 _22481;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22480;
                    if (_2910._m6.z > 1.5)
                    {
                        _22480 = _4143.xw;
                    }
                    else
                    {
                        _22480 = _4143.xy;
                    }
                    float2 _4164 = (_22480 * 2.0) - float2(1.0);
                    _22481 = float3(_4164, sqrt(fast::clamp(1.0 - dot(_4164, _4164), 0.0, 1.0)));
                }
                else
                {
                    _22481 = (_4143.xyz * 2.0) - float3(1.0);
                }
                float2 _4186 = _22481.xy * _2910._m4.z;
                _22642 = fast::normalize(((_4128 * _4186.x) + ((cross(_4096, _4128) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4186.y)) + (_4096 * _22481.z));
            }
            else
            {
                _22642 = _4096;
            }
            _22641 = _22642;
        }
        else
        {
            _22641 = _4096;
        }
        _22640 = _22641;
    }
    bool _4209 = _2910._m5.w > 0.5;
    float _22637;
    if (_4209)
    {
        _22637 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22637 = 0.0;
    }
    bool _4227;
    if (_4209)
    {
        _4227 = !gl_FrontFacing;
    }
    else
    {
        _4227 = _4209;
    }
    float3 _23200;
    if (_4227 && (_22637 <= 0.0))
    {
        _23200 = -_22640;
    }
    else
    {
        _23200 = _22640;
    }
    float3 _4239 = fast::normalize(_317._m4.xyz);
    float3 _4245 = _317._m6.xyz - in.m_3602;
    float3 _4246 = fast::normalize(_4245);
    float3 _4251 = fast::normalize(_4239 + _4246);
    float3 _4257 = _4096 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4262 = in.m_4259.x > 0.5;
    float3 _23186;
    float _23242;
    if ((_317._m5.w > 0.5) && _4262)
    {
        float _22698;
        float3 _22699;
        do
        {
            int _6828 = int(_317._m21.x);
            float _6836 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22643;
            _22643 = 0;
            for (;;)
            {
                bool _6842 = _22643 < (_6828 - 1);
                bool _6850;
                if (_6842)
                {
                    _6850 = _6836 > _317._m16[_22643];
                }
                else
                {
                    _6850 = _6842;
                }
                if (_6850)
                {
                    _22643++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6836 > _317._m16[_22643])
            {
                _22699 = float3(1.0);
                _22698 = 1.0;
                break;
            }
            float _22656;
            do
            {
                float4 _6952 = _317._m14[_22643] * float4(in.m_3602 + (_4257 * _317._m18[_22643]), 1.0);
                float _6955 = _6952.x;
                bool _6956 = _6955 < 0.0;
                bool _6963;
                if (!_6956)
                {
                    _6963 = _6955 > 1.0;
                }
                else
                {
                    _6963 = _6956;
                }
                bool _6970;
                if (!_6963)
                {
                    _6970 = _6952.y < 0.0;
                }
                else
                {
                    _6970 = _6963;
                }
                bool _6977;
                if (!_6970)
                {
                    _6977 = _6952.y > 1.0;
                }
                else
                {
                    _6977 = _6970;
                }
                if (_6977)
                {
                    _22656 = 1.0;
                    break;
                }
                float2 _6990 = float2(float(_22643 & 1), float(_22643 >> 1)) * _317._m23.xy;
                float _6997 = fast::min(_6952.z, 1.0) - _317._m19[_22643];
                float2 _7016 = _317._m22.xy * 0.5;
                float2 _7021 = _6990 + (_6952.xy * _317._m23.xy);
                float4 _7034 = float4(_6990 + _7016, (_6990 + _317._m23.xy) - _7016);
                float _22655;
                do
                {
                    int _7060 = int(_317._m22.z);
                    if (_7060 <= 0)
                    {
                        _22655 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7021, _7034.xy, _7034.zw), _6997).xy, _6997);
                        break;
                    }
                    float2 _7083 = (_7021 / _317._m22.xy) + float2(0.5);
                    float2 _7084 = floor(_7083);
                    float2 _7089 = _7083 - _7084;
                    float2 _7092 = _7084 - float2(0.5);
                    bool _7096 = _7060 == 1;
                    spvUnsafeArray<float2, 3> _7044;
                    spvUnsafeArray<float2, 3> _7045;
                    if (_7096)
                    {
                        float2 _7099 = _7089 * 2.0;
                        _7044[0] = float2(3.0) - _7099;
                        _7044[1] = float2(1.0) + _7099;
                        _7045[0] = ((float2(2.0) - _7089) / _7044[0]) - float2(1.0);
                        _7045[1] = (_7089 / _7044[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7126 = _7089 * 3.0;
                        _7044[0] = float2(4.0) - _7126;
                        _7044[1] = float2(7.0);
                        _7044[2] = float2(1.0) + _7126;
                        _7045[0] = ((float2(3.0) - (_7089 * 2.0)) / _7044[0]) - float2(2.0);
                        _7045[1] = (float2(3.0) + _7089) / _7044[1];
                        _7045[2] = (_7089 / _7044[2]) + float2(2.0);
                    }
                    int _24460 = _7096 ? 2 : 3;
                    int _22645;
                    float _22648;
                    _22648 = 0.0;
                    _22645 = 0;
                    float _22654;
                    for (; _22645 < _24460; _22648 = _22654, _22645++)
                    {
                        _22654 = _22648;
                        for (int _22651 = 0; _22651 < _24460; )
                        {
                            _22654 += ((_7044[_22651].x * _7044[_22645].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7092 + float2(_7045[_22651].x, _7045[_22645].y)), _7034.xy, _7034.zw), _6997).xy, _6997));
                            _22651++;
                            continue;
                        }
                    }
                    _22655 = _22648 * (_7096 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22656 = _22655;
                break;
            } while(false);
            float3 _22693;
            float _22696;
            if (_6836 > _317._m17[_22643])
            {
                float _6890 = (_6836 - _317._m17[_22643]) / (_317._m16[_22643] - _317._m17[_22643]);
                int _6892 = _22643 + 1;
                float3 _22694;
                float _22697;
                if (_6892 < _6828)
                {
                    float _22676;
                    do
                    {
                        float4 _7239 = _317._m14[_6892] * float4(in.m_3602 + (_4257 * _317._m18[_6892]), 1.0);
                        float _7242 = _7239.x;
                        bool _7243 = _7242 < 0.0;
                        bool _7250;
                        if (!_7243)
                        {
                            _7250 = _7242 > 1.0;
                        }
                        else
                        {
                            _7250 = _7243;
                        }
                        bool _7257;
                        if (!_7250)
                        {
                            _7257 = _7239.y < 0.0;
                        }
                        else
                        {
                            _7257 = _7250;
                        }
                        bool _7264;
                        if (!_7257)
                        {
                            _7264 = _7239.y > 1.0;
                        }
                        else
                        {
                            _7264 = _7257;
                        }
                        if (_7264)
                        {
                            _22676 = 1.0;
                            break;
                        }
                        float2 _7277 = float2(float(_6892 & 1), float(_6892 >> 1)) * _317._m23.xy;
                        float _7284 = fast::min(_7239.z, 1.0) - _317._m19[_6892];
                        float2 _7303 = _317._m22.xy * 0.5;
                        float2 _7308 = _7277 + (_7239.xy * _317._m23.xy);
                        float4 _7321 = float4(_7277 + _7303, (_7277 + _317._m23.xy) - _7303);
                        float _22675;
                        do
                        {
                            int _7347 = int(_317._m22.z);
                            if (_7347 <= 0)
                            {
                                _22675 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7308, _7321.xy, _7321.zw), _7284).xy, _7284);
                                break;
                            }
                            float2 _7370 = (_7308 / _317._m22.xy) + float2(0.5);
                            float2 _7371 = floor(_7370);
                            float2 _7376 = _7370 - _7371;
                            float2 _7379 = _7371 - float2(0.5);
                            bool _7383 = _7347 == 1;
                            spvUnsafeArray<float2, 3> _7331;
                            spvUnsafeArray<float2, 3> _7332;
                            if (_7383)
                            {
                                float2 _7386 = _7376 * 2.0;
                                _7331[0] = float2(3.0) - _7386;
                                _7331[1] = float2(1.0) + _7386;
                                _7332[0] = ((float2(2.0) - _7376) / _7331[0]) - float2(1.0);
                                _7332[1] = (_7376 / _7331[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7413 = _7376 * 3.0;
                                _7331[0] = float2(4.0) - _7413;
                                _7331[1] = float2(7.0);
                                _7331[2] = float2(1.0) + _7413;
                                _7332[0] = ((float2(3.0) - (_7376 * 2.0)) / _7331[0]) - float2(2.0);
                                _7332[1] = (float2(3.0) + _7376) / _7331[1];
                                _7332[2] = (_7376 / _7331[2]) + float2(2.0);
                            }
                            int _24462 = _7383 ? 2 : 3;
                            int _22665;
                            float _22668;
                            _22668 = 0.0;
                            _22665 = 0;
                            float _22674;
                            for (; _22665 < _24462; _22668 = _22674, _22665++)
                            {
                                _22674 = _22668;
                                for (int _22671 = 0; _22671 < _24462; )
                                {
                                    _22674 += ((_7331[_22671].x * _7331[_22665].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7379 + float2(_7332[_22671].x, _7332[_22665].y)), _7321.xy, _7321.zw), _7284).xy, _7284));
                                    _22671++;
                                    continue;
                                }
                            }
                            _22675 = _22668 * (_7383 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22676 = _22675;
                        break;
                    } while(false);
                    _22697 = mix(_22656, _22676, _6890);
                    _22694 = mix(_691[_22643], _691[_6892], float3(_6890));
                }
                else
                {
                    _22697 = mix(_22656, 1.0, _6890);
                    _22694 = _691[_22643];
                }
                _22696 = _22697;
                _22693 = _22694;
            }
            else
            {
                _22696 = _22656;
                _22693 = _691[_22643];
            }
            _22699 = select(float3(1.0), _22693, bool3(_317._m22.w > 0.5));
            _22698 = _22696;
            break;
        } while(false);
        _23242 = _22698;
        _23186 = _22731 * _22699;
    }
    else
    {
        _23242 = 1.0;
        _23186 = _22731;
    }
    float3 _4288 = _317._m5.xyz * _317._m4.w;
    bool _4292 = _2910._m6.w > 0.5;
    float _23029;
    if (_4292)
    {
        _23029 = 1.0;
    }
    else
    {
        float4 _23028;
        if (_3987)
        {
            float4 _22952;
            if (_22505.x > 0.0)
            {
                _22952 = _3916.sample(_2567, _22521, gradient2d(_22537.xy, _22537.zw)) * _22505.x;
            }
            else
            {
                _22952 = float4(0.0);
            }
            float4 _23026;
            if (_22505.y > 0.0)
            {
                _23026 = _22952 + (_3916.sample(_2567, _22559, gradient2d(_22576.xy, _22576.zw)) * _22505.y);
            }
            else
            {
                _23026 = _22952;
            }
            float4 _23027;
            if (_22505.z > 0.0)
            {
                _23027 = _23026 + (_3916.sample(_2567, _22600, gradient2d(_22619.xy, _22619.zw)) * _22505.z);
            }
            else
            {
                _23027 = _23026;
            }
            _23028 = _23027;
        }
        else
        {
            _23028 = _3916.sample(_2567, _3983);
        }
        _23029 = 1.0 + (_2910._m4.w * (_23028.x - 1.0));
    }
    float _4319 = abs(in.m_2986.w);
    float _23340;
    if (_4319 > 0.0)
    {
        _23340 = _23029 * fast::min(_4319, 1.0);
    }
    else
    {
        _23340 = _23029;
    }
    float3 _23893;
    if (!_4209)
    {
        float _4335 = dot(_23200, _4239);
        bool _4360 = _317._m29.x > 0.5;
        float3 _23868;
        if (_4360)
        {
            float _7625 = (_317._m29.z * _23200.x) - (_317._m29.w * _23200.z);
            float _7638 = (_317._m29.w * _23200.x) + (_317._m29.z * _23200.z);
            float _7656 = 1.09254801273345947265625 * _7625;
            spvUnsafeArray<float, 9> _20959 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23200.y, 0.48860299587249755859375 * _7638, 0.48860299587249755859375 * _7625, _7656 * _23200.y, (1.09254801273345947265625 * _23200.y) * _7638, 0.3153919875621795654296875 * (((3.0 * _7638) * _7638) - 1.0), _7656 * _7638, 0.546274006366729736328125 * ((_7625 * _7625) - (_23200.y * _23200.y)) });
            spvUnsafeArray<float, 9> _7570 = _20959;
            float3 _23867;
            _23867 = float3(0.0);
            for (int _23866 = 0; _23866 < 9; )
            {
                _23867 += (_2565.read(uint2((int2(496, 256) + int2(_23866, 0))), 0).xyz * _7570[_23866]);
                _23866++;
                continue;
            }
            _23868 = fast::max(_23867, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23868 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23200.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4385 = (_23186 * ((_23868 * _23340) + ((_4288 * fast::max(_4335, 0.0)) * _23242))) + ((_4288 * ((powr(fast::max(dot(_23200, _4251), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4335))) * _23242);
        float3 _23895;
        if (_317._m34.y > 0.5)
        {
            float3 _23879;
            if (_4360)
            {
                float _7771 = (_317._m29.z * _23200.x) - (_317._m29.w * _23200.z);
                float _7784 = (_317._m29.w * _23200.x) + (_317._m29.z * _23200.z);
                float _7802 = 1.09254801273345947265625 * _7771;
                spvUnsafeArray<float, 9> _20940 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23200.y, 0.48860299587249755859375 * _7784, 0.48860299587249755859375 * _7771, _7802 * _23200.y, (1.09254801273345947265625 * _23200.y) * _7784, 0.3153919875621795654296875 * (((3.0 * _7784) * _7784) - 1.0), _7802 * _7784, 0.546274006366729736328125 * ((_7771 * _7771) - (_23200.y * _23200.y)) });
                spvUnsafeArray<float, 9> _7716 = _20940;
                float3 _23878;
                _23878 = float3(0.0);
                for (int _23877 = 0; _23877 < 9; )
                {
                    _23878 += (_2565.read(uint2((int2(496, 256) + int2(_23877, 0))), 0).xyz * _7716[_23877]);
                    _23877++;
                    continue;
                }
                _23879 = fast::max(_23878, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _23879 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23200.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _7979 = int(_317._m34.y);
            int _7982 = int(_317._m34.x);
            float3 _23885;
            _23885 = _23879;
            float3 _24327;
            for (int _23884 = 0; _23884 < _7979; _23885 = _24327, _23884++)
            {
                int _7994 = 8 * (_7982 + _23884);
                float4 _8203 = as_type<float4>(_1315._m0[_7994 + 3]);
                float4 _8247 = as_type<float4>(_1315._m0[_7994]);
                float4 _8253 = as_type<float4>(_1315._m0[_7994 + 1]);
                float4 _8259 = as_type<float4>(_1315._m0[_7994 + 2]);
                float3 _8221 = _8247.xyz;
                float _8225 = _8247.w;
                float3 _8228 = _8253.xyz;
                float _8232 = _8253.w;
                float3 _8235 = _8259.xyz;
                float _8239 = _8259.w;
                float3 _8241 = float3(dot(_8221, in.m_3602) + _8225, dot(_8228, in.m_3602) + _8232, dot(_8235, in.m_3602) + _8239);
                float3 _8003 = _8203.xyz;
                float _8005 = _8203.w;
                float _24290;
                do
                {
                    float3 _8271 = _8003 - abs(_8241);
                    float _8279 = fast::min(_8271.x, fast::min(_8271.y, _8271.z));
                    if (_8279 <= 0.0)
                    {
                        _24290 = 0.0;
                        break;
                    }
                    if (_8005 <= 0.0)
                    {
                        _24290 = 1.0;
                        break;
                    }
                    float _8291 = fast::min(_8279 / _8005, 1.0);
                    _24290 = (_8291 * _8291) * (3.0 - (2.0 * _8291));
                    break;
                } while(false);
                if (_24290 <= 0.0)
                {
                    _24327 = _23885;
                    continue;
                }
                float3 _8014 = as_type<float4>(_1315._m0[_7994 + 4]).xyz;
                float4 _8312 = as_type<float4>(_1315._m0[_7994 + 5]);
                int _8318 = int(((device uint*)&_1315._m0[_7994 + 6])[0u]);
                float _8328 = dot(_8221, _23200);
                float _8334 = dot(_8228, _23200);
                float _8340 = dot(_8235, _23200);
                float3 _8341 = float3(_8328, _8334, _8340);
                float3 _8034 = (in.m_3602 + (_23200 * _8312.x)) + (_4246 * _8312.y);
                float3 _8053 = fast::clamp((((float3(dot(_8221, _8034) + _8225, dot(_8228, _8034) + _8232, dot(_8235, _8034) + _8239) + _8003) / fast::max(_8003 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8014) - float3(0.5), float3(0.0), _8014 - float3(1.0));
                int3 _8055 = int3(_8014);
                int3 _8062 = min(int3(_8053), max((_8055 - int3(2)), int3(0)));
                float3 _8066 = _8053 - float3(_8062);
                float _8421 = 0.48860299587249755859375 * _8334;
                float _8424 = 0.48860299587249755859375 * _8340;
                float _8427 = 0.48860299587249755859375 * _8328;
                float _8432 = 1.09254801273345947265625 * _8328;
                float _8435 = _8432 * _8334;
                float _8441 = (1.09254801273345947265625 * _8334) * _8340;
                float _8449 = 0.3153919875621795654296875 * (((3.0 * _8340) * _8340) - 1.0);
                float _8455 = _8432 * _8340;
                float _8469 = 0.546274006366729736328125 * ((_8328 * _8328) - (_8334 * _8334));
                int3 _8488 = _8055 - int3(1);
                int3 _8489 = min(_8062, _8488);
                int _8494 = _8055.x;
                int _8498 = _8055.y;
                int _8506 = _8318 + ((_8489.x + (_8494 * (_8489.y + (_8498 * _8489.z)))) * 4);
                float3 _8509 = float3(1.0) - _8066;
                float3 _8527 = (((((float3(_8489) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _8537 = dot(_8527 * rsqrt(fast::max(dot(_8527, _8527), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                float _8540 = _8509.x;
                float _8542 = _8509.y;
                float _8543 = _8540 * _8542;
                float _8545 = _8509.z;
                int _8569 = _8506 + 3;
                float _8555 = ((_8543 * _8545) * ((0.25 * (_8537 * _8537)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8569])[1u])).y > 0.5);
                int _8599 = _8506 + 1;
                int _8603 = _8506 + 2;
                float2 _8615 = float2(as_type<half2>(_1315._m0[_8506].y));
                float2 _8624 = float2(as_type<half2>(_1315._m0[_8599].x));
                float2 _8633 = float2(as_type<half2>(_1315._m0[_8599].w));
                float2 _8642 = float2(as_type<half2>(_1315._m0[_8603].z));
                float3 _8730 = (((((((float3(float2(as_type<half2>(_1315._m0[_8506].x)), _8615.x) * 0.2820949852466583251953125) + (float3(_8615.y, float2(as_type<half2>(_1315._m0[_8506].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_8506].w)), _8624.x) * _8424)) + (float3(_8624.y, float2(as_type<half2>(_1315._m0[_8599].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_8599].z)), _8633.x) * _8435)) + (float3(_8633.y, float2(as_type<half2>(_1315._m0[_8603].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_8603].y)), _8642.x) * _8449)) + (float3(_8642.y, float2(as_type<half2>(_1315._m0[_8603].w))) * _8455);
                int3 _8758 = min((_8062 + int3(1, 0, 0)), _8488);
                int _8775 = _8318 + ((_8758.x + (_8494 * (_8758.y + (_8498 * _8758.z)))) * 4);
                float3 _8796 = (((((float3(_8758) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _8806 = dot(_8796 * rsqrt(fast::max(dot(_8796, _8796), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                float _8812 = _8066.x * _8542;
                int _8838 = _8775 + 3;
                float _8824 = ((_8812 * _8545) * ((0.25 * (_8806 * _8806)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8838])[1u])).y > 0.5);
                int _8868 = _8775 + 1;
                int _8872 = _8775 + 2;
                float2 _8884 = float2(as_type<half2>(_1315._m0[_8775].y));
                float2 _8893 = float2(as_type<half2>(_1315._m0[_8868].x));
                float2 _8902 = float2(as_type<half2>(_1315._m0[_8868].w));
                float2 _8911 = float2(as_type<half2>(_1315._m0[_8872].z));
                float3 _8999 = (((((((float3(float2(as_type<half2>(_1315._m0[_8775].x)), _8884.x) * 0.2820949852466583251953125) + (float3(_8884.y, float2(as_type<half2>(_1315._m0[_8775].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_8775].w)), _8893.x) * _8424)) + (float3(_8893.y, float2(as_type<half2>(_1315._m0[_8868].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_8868].z)), _8902.x) * _8435)) + (float3(_8902.y, float2(as_type<half2>(_1315._m0[_8872].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_8872].y)), _8911.x) * _8449)) + (float3(_8911.y, float2(as_type<half2>(_1315._m0[_8872].w))) * _8455);
                int3 _9027 = min((_8062 + int3(0, 1, 0)), _8488);
                int _9044 = _8318 + ((_9027.x + (_8494 * (_9027.y + (_8498 * _9027.z)))) * 4);
                float3 _9065 = (((((float3(_9027) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _9075 = dot(_9065 * rsqrt(fast::max(dot(_9065, _9065), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                float _9081 = _8540 * _8066.y;
                int _9107 = _9044 + 3;
                float _9093 = ((_9081 * _8545) * ((0.25 * (_9075 * _9075)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9107])[1u])).y > 0.5);
                int _9137 = _9044 + 1;
                int _9141 = _9044 + 2;
                float2 _9153 = float2(as_type<half2>(_1315._m0[_9044].y));
                float2 _9162 = float2(as_type<half2>(_1315._m0[_9137].x));
                float2 _9171 = float2(as_type<half2>(_1315._m0[_9137].w));
                float2 _9180 = float2(as_type<half2>(_1315._m0[_9141].z));
                float3 _9268 = (((((((float3(float2(as_type<half2>(_1315._m0[_9044].x)), _9153.x) * 0.2820949852466583251953125) + (float3(_9153.y, float2(as_type<half2>(_1315._m0[_9044].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_9044].w)), _9162.x) * _8424)) + (float3(_9162.y, float2(as_type<half2>(_1315._m0[_9137].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_9137].z)), _9171.x) * _8435)) + (float3(_9171.y, float2(as_type<half2>(_1315._m0[_9141].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_9141].y)), _9180.x) * _8449)) + (float3(_9180.y, float2(as_type<half2>(_1315._m0[_9141].w))) * _8455);
                int3 _9296 = min((_8062 + int3(1, 1, 0)), _8488);
                int _9313 = _8318 + ((_9296.x + (_8494 * (_9296.y + (_8498 * _9296.z)))) * 4);
                float3 _9334 = (((((float3(_9296) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _9344 = dot(_9334 * rsqrt(fast::max(dot(_9334, _9334), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                float _9350 = _8066.x * _8066.y;
                int _9376 = _9313 + 3;
                float _9362 = ((_9350 * _8545) * ((0.25 * (_9344 * _9344)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9376])[1u])).y > 0.5);
                int _9406 = _9313 + 1;
                int _9410 = _9313 + 2;
                float2 _9422 = float2(as_type<half2>(_1315._m0[_9313].y));
                float2 _9431 = float2(as_type<half2>(_1315._m0[_9406].x));
                float2 _9440 = float2(as_type<half2>(_1315._m0[_9406].w));
                float2 _9449 = float2(as_type<half2>(_1315._m0[_9410].z));
                float3 _9537 = (((((((float3(float2(as_type<half2>(_1315._m0[_9313].x)), _9422.x) * 0.2820949852466583251953125) + (float3(_9422.y, float2(as_type<half2>(_1315._m0[_9313].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_9313].w)), _9431.x) * _8424)) + (float3(_9431.y, float2(as_type<half2>(_1315._m0[_9406].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_9406].z)), _9440.x) * _8435)) + (float3(_9440.y, float2(as_type<half2>(_1315._m0[_9410].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_9410].y)), _9449.x) * _8449)) + (float3(_9449.y, float2(as_type<half2>(_1315._m0[_9410].w))) * _8455);
                int3 _9565 = min((_8062 + int3(0, 0, 1)), _8488);
                int _9582 = _8318 + ((_9565.x + (_8494 * (_9565.y + (_8498 * _9565.z)))) * 4);
                float3 _9603 = (((((float3(_9565) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _9613 = dot(_9603 * rsqrt(fast::max(dot(_9603, _9603), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                int _9645 = _9582 + 3;
                float _9631 = ((_8543 * _8066.z) * ((0.25 * (_9613 * _9613)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9645])[1u])).y > 0.5);
                int _9675 = _9582 + 1;
                int _9679 = _9582 + 2;
                float2 _9691 = float2(as_type<half2>(_1315._m0[_9582].y));
                float2 _9700 = float2(as_type<half2>(_1315._m0[_9675].x));
                float2 _9709 = float2(as_type<half2>(_1315._m0[_9675].w));
                float2 _9718 = float2(as_type<half2>(_1315._m0[_9679].z));
                float3 _9806 = (((((((float3(float2(as_type<half2>(_1315._m0[_9582].x)), _9691.x) * 0.2820949852466583251953125) + (float3(_9691.y, float2(as_type<half2>(_1315._m0[_9582].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_9582].w)), _9700.x) * _8424)) + (float3(_9700.y, float2(as_type<half2>(_1315._m0[_9675].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_9675].z)), _9709.x) * _8435)) + (float3(_9709.y, float2(as_type<half2>(_1315._m0[_9679].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_9679].y)), _9718.x) * _8449)) + (float3(_9718.y, float2(as_type<half2>(_1315._m0[_9679].w))) * _8455);
                float4 _8133 = (((float4((_8730 + (float3(float2(as_type<half2>(_1315._m0[_8569].x)), float2(as_type<half2>(_1315._m0[_8569].y)).x) * _8469)) * _8555, _8555) + float4((_8999 + (float3(float2(as_type<half2>(_1315._m0[_8838].x)), float2(as_type<half2>(_1315._m0[_8838].y)).x) * _8469)) * _8824, _8824)) + float4((_9268 + (float3(float2(as_type<half2>(_1315._m0[_9107].x)), float2(as_type<half2>(_1315._m0[_9107].y)).x) * _8469)) * _9093, _9093)) + float4((_9537 + (float3(float2(as_type<half2>(_1315._m0[_9376].x)), float2(as_type<half2>(_1315._m0[_9376].y)).x) * _8469)) * _9362, _9362)) + float4((_9806 + (float3(float2(as_type<half2>(_1315._m0[_9645].x)), float2(as_type<half2>(_1315._m0[_9645].y)).x) * _8469)) * _9631, _9631);
                int3 _9834 = min((_8062 + int3(1, 0, 1)), _8488);
                int _9851 = _8318 + ((_9834.x + (_8494 * (_9834.y + (_8498 * _9834.z)))) * 4);
                float3 _9872 = (((((float3(_9834) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _9882 = dot(_9872 * rsqrt(fast::max(dot(_9872, _9872), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                int _9914 = _9851 + 3;
                float _9900 = ((_8812 * _8066.z) * ((0.25 * (_9882 * _9882)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9914])[1u])).y > 0.5);
                int _9944 = _9851 + 1;
                int _9948 = _9851 + 2;
                float2 _9960 = float2(as_type<half2>(_1315._m0[_9851].y));
                float2 _9969 = float2(as_type<half2>(_1315._m0[_9944].x));
                float2 _9978 = float2(as_type<half2>(_1315._m0[_9944].w));
                float2 _9987 = float2(as_type<half2>(_1315._m0[_9948].z));
                float3 _10075 = (((((((float3(float2(as_type<half2>(_1315._m0[_9851].x)), _9960.x) * 0.2820949852466583251953125) + (float3(_9960.y, float2(as_type<half2>(_1315._m0[_9851].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_9851].w)), _9969.x) * _8424)) + (float3(_9969.y, float2(as_type<half2>(_1315._m0[_9944].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_9944].z)), _9978.x) * _8435)) + (float3(_9978.y, float2(as_type<half2>(_1315._m0[_9948].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_9948].y)), _9987.x) * _8449)) + (float3(_9987.y, float2(as_type<half2>(_1315._m0[_9948].w))) * _8455);
                int3 _10103 = min((_8062 + int3(0, 1, 1)), _8488);
                int _10120 = _8318 + ((_10103.x + (_8494 * (_10103.y + (_8498 * _10103.z)))) * 4);
                float3 _10141 = (((((float3(_10103) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _10151 = dot(_10141 * rsqrt(fast::max(dot(_10141, _10141), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                int _10183 = _10120 + 3;
                float _10169 = ((_9081 * _8066.z) * ((0.25 * (_10151 * _10151)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10183])[1u])).y > 0.5);
                int _10213 = _10120 + 1;
                int _10217 = _10120 + 2;
                float2 _10229 = float2(as_type<half2>(_1315._m0[_10120].y));
                float2 _10238 = float2(as_type<half2>(_1315._m0[_10213].x));
                float2 _10247 = float2(as_type<half2>(_1315._m0[_10213].w));
                float2 _10256 = float2(as_type<half2>(_1315._m0[_10217].z));
                float3 _10344 = (((((((float3(float2(as_type<half2>(_1315._m0[_10120].x)), _10229.x) * 0.2820949852466583251953125) + (float3(_10229.y, float2(as_type<half2>(_1315._m0[_10120].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_10120].w)), _10238.x) * _8424)) + (float3(_10238.y, float2(as_type<half2>(_1315._m0[_10213].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_10213].z)), _10247.x) * _8435)) + (float3(_10247.y, float2(as_type<half2>(_1315._m0[_10217].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_10217].y)), _10256.x) * _8449)) + (float3(_10256.y, float2(as_type<half2>(_1315._m0[_10217].w))) * _8455);
                int3 _10372 = min((_8062 + int3(1)), _8488);
                int _10389 = _8318 + ((_10372.x + (_8494 * (_10372.y + (_8498 * _10372.z)))) * 4);
                float3 _10410 = (((((float3(_10372) + float3(0.5)) / _8014) * _8003) * 2.0) - _8003) - _8241;
                float _10420 = dot(_10410 * rsqrt(fast::max(dot(_10410, _10410), 1.0000000133514319600180897396058e-10)), _8341) + 1.0;
                int _10452 = _10389 + 3;
                float _10438 = ((_9350 * _8066.z) * ((0.25 * (_10420 * _10420)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10452])[1u])).y > 0.5);
                int _10482 = _10389 + 1;
                int _10486 = _10389 + 2;
                float2 _10498 = float2(as_type<half2>(_1315._m0[_10389].y));
                float2 _10507 = float2(as_type<half2>(_1315._m0[_10482].x));
                float2 _10516 = float2(as_type<half2>(_1315._m0[_10482].w));
                float2 _10525 = float2(as_type<half2>(_1315._m0[_10486].z));
                float3 _10613 = (((((((float3(float2(as_type<half2>(_1315._m0[_10389].x)), _10498.x) * 0.2820949852466583251953125) + (float3(_10498.y, float2(as_type<half2>(_1315._m0[_10389].z))) * _8421)) + (float3(float2(as_type<half2>(_1315._m0[_10389].w)), _10507.x) * _8424)) + (float3(_10507.y, float2(as_type<half2>(_1315._m0[_10482].y))) * _8427)) + (float3(float2(as_type<half2>(_1315._m0[_10482].z)), _10516.x) * _8435)) + (float3(_10516.y, float2(as_type<half2>(_1315._m0[_10486].x))) * _8441)) + (float3(float2(as_type<half2>(_1315._m0[_10486].y)), _10525.x) * _8449)) + (float3(_10525.y, float2(as_type<half2>(_1315._m0[_10486].w))) * _8455);
                float4 _8172 = ((_8133 + float4((_10075 + (float3(float2(as_type<half2>(_1315._m0[_9914].x)), float2(as_type<half2>(_1315._m0[_9914].y)).x) * _8469)) * _9900, _9900)) + float4((_10344 + (float3(float2(as_type<half2>(_1315._m0[_10183].x)), float2(as_type<half2>(_1315._m0[_10183].y)).x) * _8469)) * _10169, _10169)) + float4((_10613 + (float3(float2(as_type<half2>(_1315._m0[_10452].x)), float2(as_type<half2>(_1315._m0[_10452].y)).x) * _8469)) * _10438, _10438);
                float _8176 = _8172.w;
                float3 _24328;
                if (_8176 > 9.9999997473787516355514526367188e-06)
                {
                    _24328 = mix(_23885, (fast::max(_8172.xyz, float3(0.0)) / float3(_8176)) * _8312.z, float3(_24290));
                }
                else
                {
                    _24328 = _23885;
                }
                _24327 = _24328;
            }
            _23895 = _4385 + ((_23186 * (_23885 - _23879)) * _23340);
        }
        else
        {
            _23895 = _4385;
        }
        float3 _23894;
        if (_317._m13.w > 0.5)
        {
            float2 _10651 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10679 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10651.y) * _317._m13.x) + _10651.x);
            uint _10681 = _10679 >> uint(2);
            uint _10683 = _10679 & 3u;
            uint _10687 = _3731._m0[_10681][_10683] & 65535u;
            uint _10689 = _3731._m0[_10681][_10683] >> uint(16);
            float3 _23896;
            _23896 = _23895;
            float3 _4502;
            spvUnsafeArray<float2, 3> _11097;
            spvUnsafeArray<float2, 3> _11098;
            spvUnsafeArray<float2, 3> _11310;
            spvUnsafeArray<float2, 3> _11311;
            for (uint _23892 = _10687; _23892 < (_10687 + _10689); _23896 = _4502, _23892++)
            {
                uint _10695 = _23892 / 3u;
                uint _10708 = (_3752._m0[_10695 >> uint(2)][_10695 & 3u] >> ((_23892 - (_10695 * 3u)) * 10u)) & 1023u;
                float3 _10725 = _3595._m0[_10708].xyz - in.m_3602;
                float _10728 = dot(_10725, _10725);
                float _10732 = _10728 * _3595._m0[_10708].w;
                float _10737 = fast::clamp(1.0 - (_10732 * _10732), 0.0, 1.0);
                float3 _10742 = _10725 * rsqrt(fast::max(_10728, 9.9999999392252902907785028219223e-09));
                float _10760 = fast::clamp((dot(-_10742, _3637._m0[_10708].xyz) * _3629._m0[_10708].w) + _3637._m0[_10708].w, 0.0, 1.0);
                float3 _10773 = _3629._m0[_10708].xyz * ((((_10737 * _10737) * _10760) * _10760) / fast::max(_10728, 9.9999997473787516355514526367188e-05));
                float3 _24255;
                if (_4262)
                {
                    float _24204;
                    do
                    {
                        uint _10809 = uint(_317._m21.z);
                        if (_10708 < _10809)
                        {
                            float _10831 = _317._m26[_10708].z * fast::max((_317._m15[_10708] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _10855 = _317._m15[_10708] * float4((in.m_3602 + (_4257 * (_10831 * _317._m25.x))) + (_10742 * (_10831 * _317._m25.y)), 1.0);
                            float _10857 = _10855.w;
                            if (_10857 <= 0.0)
                            {
                                _24204 = 1.0;
                                break;
                            }
                            float3 _10866 = _10855.xyz / float3(_10857);
                            float _10868 = _10866.x;
                            bool _10869 = _10868 < 0.0;
                            bool _10876;
                            if (!_10869)
                            {
                                _10876 = _10868 > 1.0;
                            }
                            else
                            {
                                _10876 = _10869;
                            }
                            bool _10883;
                            if (!_10876)
                            {
                                _10883 = _10866.y < 0.0;
                            }
                            else
                            {
                                _10883 = _10876;
                            }
                            bool _10890;
                            if (!_10883)
                            {
                                _10890 = _10866.y > 1.0;
                            }
                            else
                            {
                                _10890 = _10883;
                            }
                            bool _10897;
                            if (!_10890)
                            {
                                _10897 = _10866.z > 1.0;
                            }
                            else
                            {
                                _10897 = _10890;
                            }
                            if (_10897)
                            {
                                _24204 = 1.0;
                                break;
                            }
                            float _10903 = _10866.z;
                            float2 _11069 = _317._m22.xy * 0.5;
                            float2 _11074 = _317._m26[_10708].xy + (_10866.xy * _317._m23.zw);
                            float4 _11087 = float4(_317._m26[_10708].xy + _11069, (_317._m26[_10708].xy + _317._m23.zw) - _11069);
                            float _24203;
                            do
                            {
                                int _11113 = int(_317._m22.z);
                                if (_11113 <= 0)
                                {
                                    float2 _11123 = fast::clamp(_11074, _11087.xy, _11087.zw);
                                    _24203 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11123, _10903).xy, _10903);
                                    break;
                                }
                                float2 _11136 = (_11074 / _317._m22.xy) + float2(0.5);
                                float2 _11137 = floor(_11136);
                                float2 _11142 = _11136 - _11137;
                                float2 _11145 = _11137 - float2(0.5);
                                bool _11149 = _11113 == 1;
                                if (_11149)
                                {
                                    float2 _11152 = _11142 * 2.0;
                                    _11097[0] = float2(3.0) - _11152;
                                    _11097[1] = float2(1.0) + _11152;
                                    _11098[0] = ((float2(2.0) - _11142) / _11097[0]) - float2(1.0);
                                    _11098[1] = (_11142 / _11097[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11179 = _11142 * 3.0;
                                    _11097[0] = float2(4.0) - _11179;
                                    _11097[1] = float2(7.0);
                                    _11097[2] = float2(1.0) + _11179;
                                    _11098[0] = ((float2(3.0) - (_11142 * 2.0)) / _11097[0]) - float2(2.0);
                                    _11098[1] = (float2(3.0) + _11142) / _11097[1];
                                    _11098[2] = (_11142 / _11097[2]) + float2(2.0);
                                }
                                int _24466 = _11149 ? 2 : 3;
                                int _24193;
                                float _24196;
                                _24196 = 0.0;
                                _24193 = 0;
                                float _24202;
                                for (; _24193 < _24466; _24196 = _24202, _24193++)
                                {
                                    _24202 = _24196;
                                    for (int _24199 = 0; _24199 < _24466; )
                                    {
                                        _24202 += ((_11097[_24199].x * _11097[_24193].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11145 + float2(_11098[_24199].x, _11098[_24193].y)), _11087.xy, _11087.zw), _10903).xy, _10903));
                                        _24199++;
                                        continue;
                                    }
                                }
                                _24203 = _24196 * (_11149 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24204 = _24203;
                            break;
                        }
                        uint _10913 = _10708 - _10809;
                        if (_10913 >= uint(_317._m21.w))
                        {
                            _24204 = 1.0;
                            break;
                        }
                        float _10934 = _317._m27[_10913].w * length(in.m_3602 - _317._m27[_10913].xyz);
                        float3 _10952 = ((in.m_3602 + (_4257 * (_10934 * _317._m25.x))) + (_10742 * (_10934 * _317._m25.y))) - _317._m27[_10913].xyz;
                        float3 _10954 = abs(_10952);
                        float _10956 = _10954.x;
                        float _10958 = _10954.y;
                        bool _10959 = _10956 >= _10958;
                        bool _10967;
                        if (_10959)
                        {
                            _10967 = _10956 >= _10954.z;
                        }
                        else
                        {
                            _10967 = _10959;
                        }
                        float _24178;
                        int _24180;
                        if (_10967)
                        {
                            _24180 = (_10952.x > 0.0) ? 0 : 1;
                            _24178 = _10956;
                        }
                        else
                        {
                            float _10979 = _10954.z;
                            bool _10980 = _10958 >= _10979;
                            int _24181;
                            if (_10980)
                            {
                                _24181 = (_10952.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24181 = (_10952.z > 0.0) ? 4 : 5;
                            }
                            _24180 = _24181;
                            _24178 = _10980 ? _10958 : _10979;
                        }
                        if (_24178 <= 0.0)
                        {
                            _24204 = 1.0;
                            break;
                        }
                        float2 _11017 = float2(dot(_10952, _995[_24180]), dot(_10952, _1004[_24180])) / float2(_24178 * _317._m24.z);
                        float _11024 = _317._m28[_10913].z + (_317._m28[_10913].w / _24178);
                        if (_11024 > 1.0)
                        {
                            _24204 = 1.0;
                            break;
                        }
                        float2 _11042 = _317._m28[_10913].xy + (float2(float(spvSMod(_24180, 3)), float(_24180 / 3)) * _317._m24.xy);
                        float2 _11282 = _317._m22.xy * 0.5;
                        float2 _11287 = _11042 + (float2(0.5 + (0.5 * _11017.x), 0.5 - (0.5 * _11017.y)) * _317._m24.xy);
                        float4 _11300 = float4(_11042 + _11282, (_11042 + _317._m24.xy) - _11282);
                        float _24192;
                        do
                        {
                            int _11326 = int(_317._m22.z);
                            if (_11326 <= 0)
                            {
                                _24192 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11287, _11300.xy, _11300.zw), _11024).xy, _11024);
                                break;
                            }
                            float2 _11349 = (_11287 / _317._m22.xy) + float2(0.5);
                            float2 _11350 = floor(_11349);
                            float2 _11355 = _11349 - _11350;
                            float2 _11358 = _11350 - float2(0.5);
                            bool _11362 = _11326 == 1;
                            if (_11362)
                            {
                                float2 _11365 = _11355 * 2.0;
                                _11310[0] = float2(3.0) - _11365;
                                _11310[1] = float2(1.0) + _11365;
                                _11311[0] = ((float2(2.0) - _11355) / _11310[0]) - float2(1.0);
                                _11311[1] = (_11355 / _11310[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11392 = _11355 * 3.0;
                                _11310[0] = float2(4.0) - _11392;
                                _11310[1] = float2(7.0);
                                _11310[2] = float2(1.0) + _11392;
                                _11311[0] = ((float2(3.0) - (_11355 * 2.0)) / _11310[0]) - float2(2.0);
                                _11311[1] = (float2(3.0) + _11355) / _11310[1];
                                _11311[2] = (_11355 / _11310[2]) + float2(2.0);
                            }
                            int _24469 = _11362 ? 2 : 3;
                            int _24182;
                            float _24185;
                            _24185 = 0.0;
                            _24182 = 0;
                            float _24191;
                            for (; _24182 < _24469; _24185 = _24191, _24182++)
                            {
                                _24191 = _24185;
                                for (int _24188 = 0; _24188 < _24469; )
                                {
                                    _24191 += ((_11310[_24188].x * _11310[_24182].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11358 + float2(_11311[_24188].x, _11311[_24182].y)), _11300.xy, _11300.zw), _11024).xy, _11024));
                                    _24188++;
                                    continue;
                                }
                            }
                            _24192 = _24185 * (_11362 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24204 = _24192;
                        break;
                    } while(false);
                    _24255 = _10773 * _24204;
                }
                else
                {
                    _24255 = _10773;
                }
                float _4473 = dot(_23200, _10742);
                _4502 = _23896 + (((_23186 * fast::max(_4473, 0.0)) * _24255) + (_24255 * ((powr(fast::max(dot(_23200, fast::normalize(_10742 + _4246)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4473))));
            }
            _23894 = _23896;
        }
        else
        {
            _23894 = _23895;
        }
        _23893 = _23894;
    }
    else
    {
        float4 _23075;
        if (_3987)
        {
            float4 _23059;
            if (_22505.x > 0.0)
            {
                _23059 = _4511.sample(_2567, _22521, gradient2d(_22537.xy, _22537.zw)) * _22505.x;
            }
            else
            {
                _23059 = float4(0.0);
            }
            float4 _23073;
            if (_22505.y > 0.0)
            {
                _23073 = _23059 + (_4511.sample(_2567, _22559, gradient2d(_22576.xy, _22576.zw)) * _22505.y);
            }
            else
            {
                _23073 = _23059;
            }
            float4 _23074;
            if (_22505.z > 0.0)
            {
                _23074 = _23073 + (_4511.sample(_2567, _22600, gradient2d(_22619.xy, _22619.zw)) * _22505.z);
            }
            else
            {
                _23074 = _23073;
            }
            _23075 = _23074;
        }
        else
        {
            _23075 = _4511.sample(_2567, _3983);
        }
        float _4530 = fast::clamp((_2910._m4.x * _23075.z) * in.m_4526.y, 0.0, 1.0);
        float _4541 = fast::clamp((_2910._m4.y * _23075.y) * in.m_4526.x, 0.04500000178813934326171875, 1.0);
        float _23178;
        float _23191;
        if (_23090 > 0.0)
        {
            _23191 = mix(_4530, _23141.y, _23090);
            _23178 = mix(_4541, fast::max(_23141.x, 0.04500000178813934326171875), _23090);
        }
        else
        {
            _23191 = _4530;
            _23178 = _4541;
        }
        float _4560 = _23178 * _23178;
        float3 _4565 = _23186 * (1.0 - _23191);
        float3 _4571 = mix(float3(0.039999999105930328369140625), _23186, float3(_23191));
        bool _4575 = _22637 > 0.0;
        float3 _23227;
        if (_4575)
        {
            float3 _4580 = dfdx(in.m_3602);
            float3 _4582 = dfdy(in.m_3602);
            float3 _4583 = cross(_4580, _4582);
            float3 _23228;
            if (dot(_4583, _4583) > 9.9999996826552253889678874634872e-21)
            {
                _23228 = fast::normalize((fast::normalize(_4583) * ((dot(_4583, _4246) < 0.0) ? (-1.0) : 1.0)) + (_23200 - _4096));
            }
            else
            {
                _23228 = _23200;
            }
            _23227 = _23228;
        }
        else
        {
            _23227 = _23200;
        }
        float _4609 = fast::max(dot(_23227, _4246), 9.9999997473787516355514526367188e-05);
        float _4618 = dot(_23227, _4239);
        float _4619 = fast::clamp(_4618, 0.0, 1.0);
        float _4624 = fast::clamp(dot(_23227, _4251), 0.0, 1.0);
        float _4629 = fast::clamp(dot(_4246, _4251), 0.0, 1.0);
        float _23231;
        float _23232;
        if (_4575)
        {
            _23232 = fast::max(_4609, 0.5);
            _23231 = fast::max(_4629, 0.5);
        }
        else
        {
            _23232 = _4609;
            _23231 = _4629;
        }
        float3 _11555 = float3(1.0) - _4571;
        float3 _11558 = _4571 + (_11555 * powr(1.0 - _23231, 5.0));
        float _11565 = _4560 * _4560;
        float _11570 = _11565 - 1.0;
        float _11572 = ((_4624 * _4624) * _11570) + 1.0;
        float _11592 = 1.0 - _11565;
        float _11596 = sqrt(((_23232 * _23232) * _11592) + _11565);
        float3 _4675 = (((((float3(1.0) - _11558) * _4565) * fast::clamp(dot(_23200, _4239), 0.0, 1.0)) + (((_11558 * ((_11565 / ((3.1415927410125732421875 * _11572) * _11572)) * (0.5 / fast::max((_4619 * _11596) + (_23232 * sqrt(((_4619 * _4619) * _11592) + _11565)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4619)) * _4288) * _23242;
        float3 _23354;
        if (_4575)
        {
            _23354 = _4675 + (((((_4565 * _4288) * _23242) * _22637) * fast::clamp(-_4618, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4246, _4239), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23354 = _4675;
        }
        bool _4710 = _317._m29.x > 0.5;
        float3 _23276;
        float2 _23300;
        float3 _23312;
        if (_4710)
        {
            float4 _11629 = _2666.sample(_2668, (((float2(_23232, _23178) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11688 = (_317._m29.z * _23200.x) - (_317._m29.w * _23200.z);
            float _11701 = (_317._m29.w * _23200.x) + (_317._m29.z * _23200.z);
            float _11719 = 1.09254801273345947265625 * _11688;
            spvUnsafeArray<float, 9> _20802 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23200.y, 0.48860299587249755859375 * _11701, 0.48860299587249755859375 * _11688, _11719 * _23200.y, (1.09254801273345947265625 * _23200.y) * _11701, 0.3153919875621795654296875 * (((3.0 * _11701) * _11701) - 1.0), _11719 * _11701, 0.546274006366729736328125 * ((_11688 * _11688) - (_23200.y * _23200.y)) });
            spvUnsafeArray<float, 9> _11633 = _20802;
            float3 _23258;
            _23258 = float3(0.0);
            for (int _23257 = 0; _23257 < 9; )
            {
                _23258 += (_2565.read(uint2((int2(496, 256) + int2(_23257, 0))), 0).xyz * _11633[_23257]);
                _23257++;
                continue;
            }
            float3 _4727 = reflect(-_4246, _23227);
            float _11814 = _4727.x;
            float _11819 = _4727.z;
            float2 _11851 = float2((precise::atan2((_317._m29.z * _11814) - (_317._m29.w * _11819), -((_317._m29.w * _11814) + (_317._m29.z * _11819))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4727.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11783 = _23178 * 5.0;
            int _11786 = min(int(_11783), 4);
            float2 _11872 = (_11851 * float2(_2622[_11786].zw)) - float2(0.5);
            float2 _11874 = floor(_11872);
            float2 _11877 = _11872 - _11874;
            int _11880 = int(_11874.x);
            int _11883 = int(_11874.y);
            int _23261;
            if (_11880 < 0)
            {
                _23261 = _11880 + _2622[_11786].z;
            }
            else
            {
                _23261 = _11880;
            }
            int _23262;
            if (_23261 >= _2622[_11786].z)
            {
                _23262 = _23261 - _2622[_11786].z;
            }
            else
            {
                _23262 = _23261;
            }
            int _11903 = _23262 + 1;
            int _24470 = (_11903 == _2622[_11786].z) ? 0 : _11903;
            int _11918 = min((_11883 + 1), (_2622[_11786].w - 1));
            int _11920 = max(_11883, 0);
            float3 _11973 = float3(_11877.x);
            int _11793 = _11786 + 1;
            float2 _12005 = (_11851 * float2(_2622[_11793].zw)) - float2(0.5);
            float2 _12007 = floor(_12005);
            float2 _12010 = _12005 - _12007;
            int _12013 = int(_12007.x);
            int _12016 = int(_12007.y);
            int _23268;
            if (_12013 < 0)
            {
                _23268 = _12013 + _2622[_11793].z;
            }
            else
            {
                _23268 = _12013;
            }
            int _23269;
            if (_23268 >= _2622[_11793].z)
            {
                _23269 = _23268 - _2622[_11793].z;
            }
            else
            {
                _23269 = _23268;
            }
            int _12036 = _23269 + 1;
            int _24471 = (_12036 == _2622[_11793].z) ? 0 : _12036;
            int _12051 = min((_12016 + 1), (_2622[_11793].w - 1));
            int _12053 = max(_12016, 0);
            float3 _12106 = float3(_12010.x);
            float3 _11808 = mix(mix(mix(_2565.read(uint2((_2622[_11786].xy + int2(_23262, _11920))), 0).xyz, _2565.read(uint2((_2622[_11786].xy + int2(_24470, _11920))), 0).xyz, _11973), mix(_2565.read(uint2((_2622[_11786].xy + int2(_23262, _11918))), 0).xyz, _2565.read(uint2((_2622[_11786].xy + int2(_24470, _11918))), 0).xyz, _11973), float3(_11877.y)), mix(mix(_2565.read(uint2((_2622[_11793].xy + int2(_23269, _12053))), 0).xyz, _2565.read(uint2((_2622[_11793].xy + int2(_24471, _12053))), 0).xyz, _12106), mix(_2565.read(uint2((_2622[_11793].xy + int2(_23269, _12051))), 0).xyz, _2565.read(uint2((_2622[_11793].xy + int2(_24471, _12051))), 0).xyz, _12106), float3(_12010.y)), float3(_11783 - float(_11786))) * _317._m29.y;
            _23312 = fast::max(_23258, float3(0.0)) * _317._m29.y;
            _23300 = _11629.xy;
            _23276 = _11808;
        }
        else
        {
            float4 _12124 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23178) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12126 = _12124.x;
            float3 _12161 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23200.y * 0.5) + 0.5)) * _317._m8.w;
            _23312 = _12161;
            _23300 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12126 * _12126, exp2((-9.27999973297119140625) * _23232)) * _12126) + _12124.y)) + _12124.zw;
            _23276 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4246, _23227).y * 0.5) + 0.5)) * _317._m8.w, _12161, float3(_23178));
        }
        bool _4759;
        if (_4292)
        {
            _4759 = _317._m33.z > 0.5;
        }
        else
        {
            _4759 = _4292;
        }
        float3 _23321;
        if (_4759)
        {
            float3 _23297;
            do
            {
                float _12240 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4257, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23178));
                if (_12240 <= 0.0)
                {
                    _23297 = _23276;
                    break;
                }
                float4 _12265 = _317._m30 * float4(in.m_3602 + ((_23200 - (_317._m31.xyz * dot(_23200, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12278 = ((float2(_12265.x, -_12265.y) / float2(_12265.w)) * 0.5) + float2(0.5);
                float _12282 = _317._m32.z * _23178;
                float3 _23295;
                float _23296;
                _23296 = 0.0;
                _23295 = float3(0.0);
                for (int _23294 = 0; _23294 < 12; )
                {
                    float _12289 = float(_23294);
                    float _12297 = _12289 * 2.3999631404876708984375;
                    float2 _12309 = _12278 + (float2(cos(_12297) * _317._m33.y, sin(_12297)) * (sqrt((_12289 + 0.5) * 0.083333335816860198974609375) * _12282));
                    float2 _12314 = fast::min(_12309, float2(1.0) - _12309);
                    float _12320 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12314.x, _12314.y));
                    float4 _12328 = _3916.sample(_2567, fast::clamp(_12309, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12330 = _12328.xyz;
                    _23296 += (_12328.w * _12320);
                    _23295 += ((_12330 / (float3(1.0) - fast::min(_12330, float3(0.99500000476837158203125)))) * _12320);
                    _23294++;
                    continue;
                }
                _23297 = mix(_23276, (_23295 * float3(0.083333335816860198974609375)) + (_23276 * (1.0 - (_23296 * 0.083333335816860198974609375))), float3(_12240));
                break;
            } while(false);
            _23321 = _23297;
        }
        else
        {
            _23321 = _23276;
        }
        float3 _4779 = (_4571 * _23300.x) + float3(_23300.y);
        float3 _4784 = (float3(1.0) - _4779) * _4565;
        float3 _4795 = _23354 + (((_4784 * _23312) + (_4779 * _23321)) * _23340);
        float3 _23827;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23362;
            if (_317._m34.y > 0.5)
            {
                int _12486 = int(_317._m34.y);
                int _12489 = int(_317._m34.x);
                float3 _23361;
                _23361 = _23312;
                float3 _24297;
                for (int _23360 = 0; _23360 < _12486; _23361 = _24297, _23360++)
                {
                    int _12501 = 8 * (_12489 + _23360);
                    float4 _12710 = as_type<float4>(_1315._m0[_12501 + 3]);
                    float4 _12754 = as_type<float4>(_1315._m0[_12501]);
                    float4 _12760 = as_type<float4>(_1315._m0[_12501 + 1]);
                    float4 _12766 = as_type<float4>(_1315._m0[_12501 + 2]);
                    float3 _12728 = _12754.xyz;
                    float _12732 = _12754.w;
                    float3 _12735 = _12760.xyz;
                    float _12739 = _12760.w;
                    float3 _12742 = _12766.xyz;
                    float _12746 = _12766.w;
                    float3 _12748 = float3(dot(_12728, in.m_3602) + _12732, dot(_12735, in.m_3602) + _12739, dot(_12742, in.m_3602) + _12746);
                    float3 _12510 = _12710.xyz;
                    float _12512 = _12710.w;
                    float _23861;
                    do
                    {
                        float3 _12778 = _12510 - abs(_12748);
                        float _12786 = fast::min(_12778.x, fast::min(_12778.y, _12778.z));
                        if (_12786 <= 0.0)
                        {
                            _23861 = 0.0;
                            break;
                        }
                        if (_12512 <= 0.0)
                        {
                            _23861 = 1.0;
                            break;
                        }
                        float _12798 = fast::min(_12786 / _12512, 1.0);
                        _23861 = (_12798 * _12798) * (3.0 - (2.0 * _12798));
                        break;
                    } while(false);
                    if (_23861 <= 0.0)
                    {
                        _24297 = _23361;
                        continue;
                    }
                    float3 _12521 = as_type<float4>(_1315._m0[_12501 + 4]).xyz;
                    float4 _12819 = as_type<float4>(_1315._m0[_12501 + 5]);
                    int _12825 = int(((device uint*)&_1315._m0[_12501 + 6])[0u]);
                    float _12835 = dot(_12728, _23200);
                    float _12841 = dot(_12735, _23200);
                    float _12847 = dot(_12742, _23200);
                    float3 _12848 = float3(_12835, _12841, _12847);
                    float3 _12541 = (in.m_3602 + (_23200 * _12819.x)) + (_4246 * _12819.y);
                    float3 _12560 = fast::clamp((((float3(dot(_12728, _12541) + _12732, dot(_12735, _12541) + _12739, dot(_12742, _12541) + _12746) + _12510) / fast::max(_12510 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12521) - float3(0.5), float3(0.0), _12521 - float3(1.0));
                    int3 _12562 = int3(_12521);
                    int3 _12569 = min(int3(_12560), max((_12562 - int3(2)), int3(0)));
                    float3 _12573 = _12560 - float3(_12569);
                    float _12928 = 0.48860299587249755859375 * _12841;
                    float _12931 = 0.48860299587249755859375 * _12847;
                    float _12934 = 0.48860299587249755859375 * _12835;
                    float _12939 = 1.09254801273345947265625 * _12835;
                    float _12942 = _12939 * _12841;
                    float _12948 = (1.09254801273345947265625 * _12841) * _12847;
                    float _12956 = 0.3153919875621795654296875 * (((3.0 * _12847) * _12847) - 1.0);
                    float _12962 = _12939 * _12847;
                    float _12976 = 0.546274006366729736328125 * ((_12835 * _12835) - (_12841 * _12841));
                    int3 _12995 = _12562 - int3(1);
                    int3 _12996 = min(_12569, _12995);
                    int _13001 = _12562.x;
                    int _13005 = _12562.y;
                    int _13013 = _12825 + ((_12996.x + (_13001 * (_12996.y + (_13005 * _12996.z)))) * 4);
                    float3 _13016 = float3(1.0) - _12573;
                    float3 _13034 = (((((float3(_12996) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _13044 = dot(_13034 * rsqrt(fast::max(dot(_13034, _13034), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    float _13047 = _13016.x;
                    float _13049 = _13016.y;
                    float _13050 = _13047 * _13049;
                    float _13052 = _13016.z;
                    int _13076 = _13013 + 3;
                    float _13062 = ((_13050 * _13052) * ((0.25 * (_13044 * _13044)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13076])[1u])).y > 0.5);
                    int _13106 = _13013 + 1;
                    int _13110 = _13013 + 2;
                    float2 _13122 = float2(as_type<half2>(_1315._m0[_13013].y));
                    float2 _13131 = float2(as_type<half2>(_1315._m0[_13106].x));
                    float2 _13140 = float2(as_type<half2>(_1315._m0[_13106].w));
                    float2 _13149 = float2(as_type<half2>(_1315._m0[_13110].z));
                    float3 _13237 = (((((((float3(float2(as_type<half2>(_1315._m0[_13013].x)), _13122.x) * 0.2820949852466583251953125) + (float3(_13122.y, float2(as_type<half2>(_1315._m0[_13013].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_13013].w)), _13131.x) * _12931)) + (float3(_13131.y, float2(as_type<half2>(_1315._m0[_13106].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_13106].z)), _13140.x) * _12942)) + (float3(_13140.y, float2(as_type<half2>(_1315._m0[_13110].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_13110].y)), _13149.x) * _12956)) + (float3(_13149.y, float2(as_type<half2>(_1315._m0[_13110].w))) * _12962);
                    int3 _13265 = min((_12569 + int3(1, 0, 0)), _12995);
                    int _13282 = _12825 + ((_13265.x + (_13001 * (_13265.y + (_13005 * _13265.z)))) * 4);
                    float3 _13303 = (((((float3(_13265) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _13313 = dot(_13303 * rsqrt(fast::max(dot(_13303, _13303), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    float _13319 = _12573.x * _13049;
                    int _13345 = _13282 + 3;
                    float _13331 = ((_13319 * _13052) * ((0.25 * (_13313 * _13313)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13345])[1u])).y > 0.5);
                    int _13375 = _13282 + 1;
                    int _13379 = _13282 + 2;
                    float2 _13391 = float2(as_type<half2>(_1315._m0[_13282].y));
                    float2 _13400 = float2(as_type<half2>(_1315._m0[_13375].x));
                    float2 _13409 = float2(as_type<half2>(_1315._m0[_13375].w));
                    float2 _13418 = float2(as_type<half2>(_1315._m0[_13379].z));
                    float3 _13506 = (((((((float3(float2(as_type<half2>(_1315._m0[_13282].x)), _13391.x) * 0.2820949852466583251953125) + (float3(_13391.y, float2(as_type<half2>(_1315._m0[_13282].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_13282].w)), _13400.x) * _12931)) + (float3(_13400.y, float2(as_type<half2>(_1315._m0[_13375].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_13375].z)), _13409.x) * _12942)) + (float3(_13409.y, float2(as_type<half2>(_1315._m0[_13379].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_13379].y)), _13418.x) * _12956)) + (float3(_13418.y, float2(as_type<half2>(_1315._m0[_13379].w))) * _12962);
                    int3 _13534 = min((_12569 + int3(0, 1, 0)), _12995);
                    int _13551 = _12825 + ((_13534.x + (_13001 * (_13534.y + (_13005 * _13534.z)))) * 4);
                    float3 _13572 = (((((float3(_13534) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _13582 = dot(_13572 * rsqrt(fast::max(dot(_13572, _13572), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    float _13588 = _13047 * _12573.y;
                    int _13614 = _13551 + 3;
                    float _13600 = ((_13588 * _13052) * ((0.25 * (_13582 * _13582)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13614])[1u])).y > 0.5);
                    int _13644 = _13551 + 1;
                    int _13648 = _13551 + 2;
                    float2 _13660 = float2(as_type<half2>(_1315._m0[_13551].y));
                    float2 _13669 = float2(as_type<half2>(_1315._m0[_13644].x));
                    float2 _13678 = float2(as_type<half2>(_1315._m0[_13644].w));
                    float2 _13687 = float2(as_type<half2>(_1315._m0[_13648].z));
                    float3 _13775 = (((((((float3(float2(as_type<half2>(_1315._m0[_13551].x)), _13660.x) * 0.2820949852466583251953125) + (float3(_13660.y, float2(as_type<half2>(_1315._m0[_13551].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_13551].w)), _13669.x) * _12931)) + (float3(_13669.y, float2(as_type<half2>(_1315._m0[_13644].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_13644].z)), _13678.x) * _12942)) + (float3(_13678.y, float2(as_type<half2>(_1315._m0[_13648].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_13648].y)), _13687.x) * _12956)) + (float3(_13687.y, float2(as_type<half2>(_1315._m0[_13648].w))) * _12962);
                    int3 _13803 = min((_12569 + int3(1, 1, 0)), _12995);
                    int _13820 = _12825 + ((_13803.x + (_13001 * (_13803.y + (_13005 * _13803.z)))) * 4);
                    float3 _13841 = (((((float3(_13803) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _13851 = dot(_13841 * rsqrt(fast::max(dot(_13841, _13841), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    float _13857 = _12573.x * _12573.y;
                    int _13883 = _13820 + 3;
                    float _13869 = ((_13857 * _13052) * ((0.25 * (_13851 * _13851)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13883])[1u])).y > 0.5);
                    int _13913 = _13820 + 1;
                    int _13917 = _13820 + 2;
                    float2 _13929 = float2(as_type<half2>(_1315._m0[_13820].y));
                    float2 _13938 = float2(as_type<half2>(_1315._m0[_13913].x));
                    float2 _13947 = float2(as_type<half2>(_1315._m0[_13913].w));
                    float2 _13956 = float2(as_type<half2>(_1315._m0[_13917].z));
                    float3 _14044 = (((((((float3(float2(as_type<half2>(_1315._m0[_13820].x)), _13929.x) * 0.2820949852466583251953125) + (float3(_13929.y, float2(as_type<half2>(_1315._m0[_13820].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_13820].w)), _13938.x) * _12931)) + (float3(_13938.y, float2(as_type<half2>(_1315._m0[_13913].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_13913].z)), _13947.x) * _12942)) + (float3(_13947.y, float2(as_type<half2>(_1315._m0[_13917].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_13917].y)), _13956.x) * _12956)) + (float3(_13956.y, float2(as_type<half2>(_1315._m0[_13917].w))) * _12962);
                    int3 _14072 = min((_12569 + int3(0, 0, 1)), _12995);
                    int _14089 = _12825 + ((_14072.x + (_13001 * (_14072.y + (_13005 * _14072.z)))) * 4);
                    float3 _14110 = (((((float3(_14072) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _14120 = dot(_14110 * rsqrt(fast::max(dot(_14110, _14110), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    int _14152 = _14089 + 3;
                    float _14138 = ((_13050 * _12573.z) * ((0.25 * (_14120 * _14120)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14152])[1u])).y > 0.5);
                    int _14182 = _14089 + 1;
                    int _14186 = _14089 + 2;
                    float2 _14198 = float2(as_type<half2>(_1315._m0[_14089].y));
                    float2 _14207 = float2(as_type<half2>(_1315._m0[_14182].x));
                    float2 _14216 = float2(as_type<half2>(_1315._m0[_14182].w));
                    float2 _14225 = float2(as_type<half2>(_1315._m0[_14186].z));
                    float3 _14313 = (((((((float3(float2(as_type<half2>(_1315._m0[_14089].x)), _14198.x) * 0.2820949852466583251953125) + (float3(_14198.y, float2(as_type<half2>(_1315._m0[_14089].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_14089].w)), _14207.x) * _12931)) + (float3(_14207.y, float2(as_type<half2>(_1315._m0[_14182].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_14182].z)), _14216.x) * _12942)) + (float3(_14216.y, float2(as_type<half2>(_1315._m0[_14186].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_14186].y)), _14225.x) * _12956)) + (float3(_14225.y, float2(as_type<half2>(_1315._m0[_14186].w))) * _12962);
                    float4 _12640 = (((float4((_13237 + (float3(float2(as_type<half2>(_1315._m0[_13076].x)), float2(as_type<half2>(_1315._m0[_13076].y)).x) * _12976)) * _13062, _13062) + float4((_13506 + (float3(float2(as_type<half2>(_1315._m0[_13345].x)), float2(as_type<half2>(_1315._m0[_13345].y)).x) * _12976)) * _13331, _13331)) + float4((_13775 + (float3(float2(as_type<half2>(_1315._m0[_13614].x)), float2(as_type<half2>(_1315._m0[_13614].y)).x) * _12976)) * _13600, _13600)) + float4((_14044 + (float3(float2(as_type<half2>(_1315._m0[_13883].x)), float2(as_type<half2>(_1315._m0[_13883].y)).x) * _12976)) * _13869, _13869)) + float4((_14313 + (float3(float2(as_type<half2>(_1315._m0[_14152].x)), float2(as_type<half2>(_1315._m0[_14152].y)).x) * _12976)) * _14138, _14138);
                    int3 _14341 = min((_12569 + int3(1, 0, 1)), _12995);
                    int _14358 = _12825 + ((_14341.x + (_13001 * (_14341.y + (_13005 * _14341.z)))) * 4);
                    float3 _14379 = (((((float3(_14341) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _14389 = dot(_14379 * rsqrt(fast::max(dot(_14379, _14379), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    int _14421 = _14358 + 3;
                    float _14407 = ((_13319 * _12573.z) * ((0.25 * (_14389 * _14389)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14421])[1u])).y > 0.5);
                    int _14451 = _14358 + 1;
                    int _14455 = _14358 + 2;
                    float2 _14467 = float2(as_type<half2>(_1315._m0[_14358].y));
                    float2 _14476 = float2(as_type<half2>(_1315._m0[_14451].x));
                    float2 _14485 = float2(as_type<half2>(_1315._m0[_14451].w));
                    float2 _14494 = float2(as_type<half2>(_1315._m0[_14455].z));
                    float3 _14582 = (((((((float3(float2(as_type<half2>(_1315._m0[_14358].x)), _14467.x) * 0.2820949852466583251953125) + (float3(_14467.y, float2(as_type<half2>(_1315._m0[_14358].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_14358].w)), _14476.x) * _12931)) + (float3(_14476.y, float2(as_type<half2>(_1315._m0[_14451].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_14451].z)), _14485.x) * _12942)) + (float3(_14485.y, float2(as_type<half2>(_1315._m0[_14455].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_14455].y)), _14494.x) * _12956)) + (float3(_14494.y, float2(as_type<half2>(_1315._m0[_14455].w))) * _12962);
                    int3 _14610 = min((_12569 + int3(0, 1, 1)), _12995);
                    int _14627 = _12825 + ((_14610.x + (_13001 * (_14610.y + (_13005 * _14610.z)))) * 4);
                    float3 _14648 = (((((float3(_14610) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _14658 = dot(_14648 * rsqrt(fast::max(dot(_14648, _14648), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    int _14690 = _14627 + 3;
                    float _14676 = ((_13588 * _12573.z) * ((0.25 * (_14658 * _14658)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14690])[1u])).y > 0.5);
                    int _14720 = _14627 + 1;
                    int _14724 = _14627 + 2;
                    float2 _14736 = float2(as_type<half2>(_1315._m0[_14627].y));
                    float2 _14745 = float2(as_type<half2>(_1315._m0[_14720].x));
                    float2 _14754 = float2(as_type<half2>(_1315._m0[_14720].w));
                    float2 _14763 = float2(as_type<half2>(_1315._m0[_14724].z));
                    float3 _14851 = (((((((float3(float2(as_type<half2>(_1315._m0[_14627].x)), _14736.x) * 0.2820949852466583251953125) + (float3(_14736.y, float2(as_type<half2>(_1315._m0[_14627].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_14627].w)), _14745.x) * _12931)) + (float3(_14745.y, float2(as_type<half2>(_1315._m0[_14720].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_14720].z)), _14754.x) * _12942)) + (float3(_14754.y, float2(as_type<half2>(_1315._m0[_14724].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_14724].y)), _14763.x) * _12956)) + (float3(_14763.y, float2(as_type<half2>(_1315._m0[_14724].w))) * _12962);
                    int3 _14879 = min((_12569 + int3(1)), _12995);
                    int _14896 = _12825 + ((_14879.x + (_13001 * (_14879.y + (_13005 * _14879.z)))) * 4);
                    float3 _14917 = (((((float3(_14879) + float3(0.5)) / _12521) * _12510) * 2.0) - _12510) - _12748;
                    float _14927 = dot(_14917 * rsqrt(fast::max(dot(_14917, _14917), 1.0000000133514319600180897396058e-10)), _12848) + 1.0;
                    int _14959 = _14896 + 3;
                    float _14945 = ((_13857 * _12573.z) * ((0.25 * (_14927 * _14927)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14959])[1u])).y > 0.5);
                    int _14989 = _14896 + 1;
                    int _14993 = _14896 + 2;
                    float2 _15005 = float2(as_type<half2>(_1315._m0[_14896].y));
                    float2 _15014 = float2(as_type<half2>(_1315._m0[_14989].x));
                    float2 _15023 = float2(as_type<half2>(_1315._m0[_14989].w));
                    float2 _15032 = float2(as_type<half2>(_1315._m0[_14993].z));
                    float3 _15120 = (((((((float3(float2(as_type<half2>(_1315._m0[_14896].x)), _15005.x) * 0.2820949852466583251953125) + (float3(_15005.y, float2(as_type<half2>(_1315._m0[_14896].z))) * _12928)) + (float3(float2(as_type<half2>(_1315._m0[_14896].w)), _15014.x) * _12931)) + (float3(_15014.y, float2(as_type<half2>(_1315._m0[_14989].y))) * _12934)) + (float3(float2(as_type<half2>(_1315._m0[_14989].z)), _15023.x) * _12942)) + (float3(_15023.y, float2(as_type<half2>(_1315._m0[_14993].x))) * _12948)) + (float3(float2(as_type<half2>(_1315._m0[_14993].y)), _15032.x) * _12956)) + (float3(_15032.y, float2(as_type<half2>(_1315._m0[_14993].w))) * _12962);
                    float4 _12679 = ((_12640 + float4((_14582 + (float3(float2(as_type<half2>(_1315._m0[_14421].x)), float2(as_type<half2>(_1315._m0[_14421].y)).x) * _12976)) * _14407, _14407)) + float4((_14851 + (float3(float2(as_type<half2>(_1315._m0[_14690].x)), float2(as_type<half2>(_1315._m0[_14690].y)).x) * _12976)) * _14676, _14676)) + float4((_15120 + (float3(float2(as_type<half2>(_1315._m0[_14959].x)), float2(as_type<half2>(_1315._m0[_14959].y)).x) * _12976)) * _14945, _14945);
                    float _12683 = _12679.w;
                    float3 _24298;
                    if (_12683 > 9.9999997473787516355514526367188e-06)
                    {
                        _24298 = mix(_23361, (fast::max(_12679.xyz, float3(0.0)) / float3(_12683)) * _12819.z, float3(_23861));
                    }
                    else
                    {
                        _24298 = _23361;
                    }
                    _24297 = _24298;
                }
                _23362 = _23361;
            }
            else
            {
                _23362 = _23312;
            }
            float3 _23590;
            if (_317._m34.x > 0.5)
            {
                float3 _23399;
                if (_4710)
                {
                    float3 _4840 = reflect(-_4246, _23227);
                    float _15185 = _4840.x;
                    float _15190 = _4840.z;
                    float2 _15222 = float2((precise::atan2((_317._m29.z * _15185) - (_317._m29.w * _15190), -((_317._m29.w * _15185) + (_317._m29.z * _15190))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4840.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15154 = _23178 * 5.0;
                    int _15157 = min(int(_15154), 4);
                    float2 _15243 = (_15222 * float2(_2622[_15157].zw)) - float2(0.5);
                    float2 _15245 = floor(_15243);
                    float2 _15248 = _15243 - _15245;
                    int _15251 = int(_15245.x);
                    int _15254 = int(_15245.y);
                    int _23385;
                    if (_15251 < 0)
                    {
                        _23385 = _15251 + _2622[_15157].z;
                    }
                    else
                    {
                        _23385 = _15251;
                    }
                    int _23386;
                    if (_23385 >= _2622[_15157].z)
                    {
                        _23386 = _23385 - _2622[_15157].z;
                    }
                    else
                    {
                        _23386 = _23385;
                    }
                    int _15274 = _23386 + 1;
                    int _24472 = (_15274 == _2622[_15157].z) ? 0 : _15274;
                    int _15289 = min((_15254 + 1), (_2622[_15157].w - 1));
                    int _15291 = max(_15254, 0);
                    float3 _15344 = float3(_15248.x);
                    int _15164 = _15157 + 1;
                    float2 _15376 = (_15222 * float2(_2622[_15164].zw)) - float2(0.5);
                    float2 _15378 = floor(_15376);
                    float2 _15381 = _15376 - _15378;
                    int _15384 = int(_15378.x);
                    int _15387 = int(_15378.y);
                    int _23392;
                    if (_15384 < 0)
                    {
                        _23392 = _15384 + _2622[_15164].z;
                    }
                    else
                    {
                        _23392 = _15384;
                    }
                    int _23393;
                    if (_23392 >= _2622[_15164].z)
                    {
                        _23393 = _23392 - _2622[_15164].z;
                    }
                    else
                    {
                        _23393 = _23392;
                    }
                    int _15407 = _23393 + 1;
                    int _24473 = (_15407 == _2622[_15164].z) ? 0 : _15407;
                    int _15422 = min((_15387 + 1), (_2622[_15164].w - 1));
                    int _15424 = max(_15387, 0);
                    float3 _15477 = float3(_15381.x);
                    float3 _15179 = mix(mix(mix(_2565.read(uint2((_2622[_15157].xy + int2(_23386, _15291))), 0).xyz, _2565.read(uint2((_2622[_15157].xy + int2(_24472, _15291))), 0).xyz, _15344), mix(_2565.read(uint2((_2622[_15157].xy + int2(_23386, _15289))), 0).xyz, _2565.read(uint2((_2622[_15157].xy + int2(_24472, _15289))), 0).xyz, _15344), float3(_15248.y)), mix(mix(_2565.read(uint2((_2622[_15164].xy + int2(_23393, _15424))), 0).xyz, _2565.read(uint2((_2622[_15164].xy + int2(_24473, _15424))), 0).xyz, _15477), mix(_2565.read(uint2((_2622[_15164].xy + int2(_23393, _15422))), 0).xyz, _2565.read(uint2((_2622[_15164].xy + int2(_24473, _15422))), 0).xyz, _15477), float3(_15381.y)), float3(_15154 - float(_15157))) * _317._m29.y;
                    _23399 = _15179;
                }
                else
                {
                    _23399 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4246, _23227).y * 0.5) + 0.5)) * _317._m8.w, _23312, float3(_23178));
                }
                float3 _4860 = reflect(-_4246, _23227);
                int _15543 = int(_317._m34.x);
                float _23415;
                float3 _23481;
                _23481 = float3(0.0);
                _23415 = 0.0;
                float _24311;
                float3 _24312;
                for (int _23414 = 0; _23414 < _15543; _23481 = _24312, _23415 = _24311, _23414++)
                {
                    if (_23415 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15555 = _23414 * 8;
                    float4 _15670 = as_type<float4>(_1315._m0[_15555]);
                    float4 _15676 = as_type<float4>(_1315._m0[_15555 + 1]);
                    float4 _15682 = as_type<float4>(_1315._m0[_15555 + 2]);
                    float3 _15644 = _15670.xyz;
                    float3 _15651 = _15676.xyz;
                    float3 _15658 = _15682.xyz;
                    float3 _15664 = float3(dot(_15644, in.m_3602) + _15670.w, dot(_15651, in.m_3602) + _15676.w, dot(_15658, in.m_3602) + _15682.w);
                    float4 _15688 = as_type<float4>(_1315._m0[_15555 + 3]);
                    float _15566 = _15688.w;
                    float _23416;
                    do
                    {
                        float3 _15700 = _15688.xyz - abs(_15664);
                        float _15708 = fast::min(_15700.x, fast::min(_15700.y, _15700.z));
                        if (_15708 <= 0.0)
                        {
                            _23416 = 0.0;
                            break;
                        }
                        if (_15566 <= 0.0)
                        {
                            _23416 = 1.0;
                            break;
                        }
                        float _15720 = fast::min(_15708 / _15566, 1.0);
                        _23416 = (_15720 * _15720) * (3.0 - (2.0 * _15720));
                        break;
                    } while(false);
                    if (_23416 <= 0.0)
                    {
                        _24312 = _23481;
                        _24311 = _23415;
                        continue;
                    }
                    float4 _15735 = as_type<float4>(_1315._m0[_15555 + 4]);
                    float4 _15741 = as_type<float4>(_1315._m0[_15555 + 5]);
                    float3 _15764 = float3(dot(_15644, _4860), dot(_15651, _4860), dot(_15658, _4860));
                    float3 _23418;
                    if (_15735.w > 0.5)
                    {
                        float3 _15588 = _15735.xyz;
                        float3 _15794 = -_15588;
                        float3 _15796 = fast::clamp(_15664, _15794, _15588);
                        float3 _15806 = step(float3(9.9999999747524270787835121154785e-07), abs(_15764));
                        float3 _15816 = mix(float3(1000000015047466219876688855040.0), (mix(_15794, _15588, step(float3(0.0), _15764)) - _15796) / mix(float3(9.9999999747524270787835121154785e-07), _15764, _15806), _15806);
                        float3 _15832 = (_15796 + (_15764 * fast::max(fast::min(_15816.x, fast::min(_15816.y, _15816.z)), 0.0))) - _15741.xyz;
                        float3 _23417;
                        if (dot(_15832, _15832) > 9.9999999600419720025001879548654e-13)
                        {
                            _23417 = fast::normalize(_15832);
                        }
                        else
                        {
                            _23417 = _15764;
                        }
                        _23418 = _23417;
                    }
                    else
                    {
                        _23418 = _15764;
                    }
                    int _15849 = int(((device uint*)&_1315._m0[_15555 + 6])[0u]);
                    float2 _15899 = float2((precise::atan2(_23418.x, -_23418.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23418.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15865 = _23178 * 5.0;
                    int _15868 = min(int(_15865), 4);
                    int _15939 = _15849 + _1387[_15868].x;
                    float2 _15946 = (_15899 * float2(_1387[_15868].yz)) - float2(0.5);
                    float2 _15948 = floor(_15946);
                    float2 _15951 = _15946 - _15948;
                    int _15954 = int(_15948.x);
                    int _15957 = int(_15948.y);
                    int _23419;
                    if (_15954 < 0)
                    {
                        _23419 = _15954 + _1387[_15868].y;
                    }
                    else
                    {
                        _23419 = _15954;
                    }
                    int _23420;
                    if (_23419 >= _1387[_15868].y)
                    {
                        _23420 = _23419 - _1387[_15868].y;
                    }
                    else
                    {
                        _23420 = _23419;
                    }
                    int _15977 = _23420 + 1;
                    int _24474 = (_15977 == _1387[_15868].y) ? 0 : _15977;
                    int _16045 = _15939 + (max(_15957, 0) * _1387[_15868].y);
                    int _16047 = _16045 + _23420;
                    int _16049 = _16047 >> 1;
                    uint2 _23426;
                    if ((_16047 & 1) == 0)
                    {
                        _23426 = _1315._m0[_16049].xy;
                    }
                    else
                    {
                        _23426 = _1315._m0[_16049].zw;
                    }
                    int _16085 = _16045 + _24474;
                    int _16087 = _16085 >> 1;
                    uint2 _23428;
                    if ((_16085 & 1) == 0)
                    {
                        _23428 = _1315._m0[_16087].xy;
                    }
                    else
                    {
                        _23428 = _1315._m0[_16087].zw;
                    }
                    int _16121 = _15939 + (min((_15957 + 1), (_1387[_15868].z - 1)) * _1387[_15868].y);
                    int _16123 = _16121 + _23420;
                    int _16125 = _16123 >> 1;
                    uint2 _23431;
                    if ((_16123 & 1) == 0)
                    {
                        _23431 = _1315._m0[_16125].xy;
                    }
                    else
                    {
                        _23431 = _1315._m0[_16125].zw;
                    }
                    int _16161 = _16121 + _24474;
                    int _16163 = _16161 >> 1;
                    uint2 _23432;
                    if ((_16161 & 1) == 0)
                    {
                        _23432 = _1315._m0[_16163].xy;
                    }
                    else
                    {
                        _23432 = _1315._m0[_16163].zw;
                    }
                    float3 _16023 = float3(_15951.x);
                    int _15874 = _15868 + 1;
                    int _16226 = _15849 + _1387[_15874].x;
                    float2 _16233 = (_15899 * float2(_1387[_15874].yz)) - float2(0.5);
                    float2 _16235 = floor(_16233);
                    float2 _16238 = _16233 - _16235;
                    int _16241 = int(_16235.x);
                    int _16244 = int(_16235.y);
                    int _23433;
                    if (_16241 < 0)
                    {
                        _23433 = _16241 + _1387[_15874].y;
                    }
                    else
                    {
                        _23433 = _16241;
                    }
                    int _23434;
                    if (_23433 >= _1387[_15874].y)
                    {
                        _23434 = _23433 - _1387[_15874].y;
                    }
                    else
                    {
                        _23434 = _23433;
                    }
                    int _16264 = _23434 + 1;
                    int _24475 = (_16264 == _1387[_15874].y) ? 0 : _16264;
                    int _16332 = _16226 + (max(_16244, 0) * _1387[_15874].y);
                    int _16334 = _16332 + _23434;
                    int _16336 = _16334 >> 1;
                    uint2 _23440;
                    if ((_16334 & 1) == 0)
                    {
                        _23440 = _1315._m0[_16336].xy;
                    }
                    else
                    {
                        _23440 = _1315._m0[_16336].zw;
                    }
                    int _16372 = _16332 + _24475;
                    int _16374 = _16372 >> 1;
                    uint2 _23442;
                    if ((_16372 & 1) == 0)
                    {
                        _23442 = _1315._m0[_16374].xy;
                    }
                    else
                    {
                        _23442 = _1315._m0[_16374].zw;
                    }
                    int _16408 = _16226 + (min((_16244 + 1), (_1387[_15874].z - 1)) * _1387[_15874].y);
                    int _16410 = _16408 + _23434;
                    int _16412 = _16410 >> 1;
                    uint2 _23445;
                    if ((_16410 & 1) == 0)
                    {
                        _23445 = _1315._m0[_16412].xy;
                    }
                    else
                    {
                        _23445 = _1315._m0[_16412].zw;
                    }
                    int _16448 = _16408 + _24475;
                    int _16450 = _16448 >> 1;
                    uint2 _23446;
                    if ((_16448 & 1) == 0)
                    {
                        _23446 = _1315._m0[_16450].xy;
                    }
                    else
                    {
                        _23446 = _1315._m0[_16450].zw;
                    }
                    float3 _16310 = float3(_16238.x);
                    float3 _15604 = mix(mix(mix(float3(float2(as_type<half2>(_23426.x)), float2(as_type<half2>(_23426.y)).x), float3(float2(as_type<half2>(_23428.x)), float2(as_type<half2>(_23428.y)).x), _16023), mix(float3(float2(as_type<half2>(_23431.x)), float2(as_type<half2>(_23431.y)).x), float3(float2(as_type<half2>(_23432.x)), float2(as_type<half2>(_23432.y)).x), _16023), float3(_15951.y)), mix(mix(float3(float2(as_type<half2>(_23440.x)), float2(as_type<half2>(_23440.y)).x), float3(float2(as_type<half2>(_23442.x)), float2(as_type<half2>(_23442.y)).x), _16310), mix(float3(float2(as_type<half2>(_23445.x)), float2(as_type<half2>(_23445.y)).x), float3(float2(as_type<half2>(_23446.x)), float2(as_type<half2>(_23446.y)).x), _16310), float3(_16238.y)), float3(_15865 - float(_15868))) * _15741.w;
                    float _15608 = _23416 * (1.0 - _23415);
                    _24312 = _23481 + (_15604 * _15608);
                    _24311 = _23415 + _15608;
                }
                float3 _15626 = _23481 + (_23399 * (1.0 - _23415));
                bool _4877;
                if (_4292)
                {
                    _4877 = _317._m33.z > 0.5;
                }
                else
                {
                    _4877 = _4292;
                }
                float3 _23591;
                if (_4877)
                {
                    float3 _23557;
                    do
                    {
                        float _16535 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4257, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23178));
                        if (_16535 <= 0.0)
                        {
                            _23557 = _15626;
                            break;
                        }
                        float4 _16560 = _317._m30 * float4(in.m_3602 + ((_23200 - (_317._m31.xyz * dot(_23200, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16573 = ((float2(_16560.x, -_16560.y) / float2(_16560.w)) * 0.5) + float2(0.5);
                        float _16577 = _317._m32.z * _23178;
                        float3 _23555;
                        float _23556;
                        _23556 = 0.0;
                        _23555 = float3(0.0);
                        for (int _23554 = 0; _23554 < 12; )
                        {
                            float _16584 = float(_23554);
                            float _16592 = _16584 * 2.3999631404876708984375;
                            float2 _16604 = _16573 + (float2(cos(_16592) * _317._m33.y, sin(_16592)) * (sqrt((_16584 + 0.5) * 0.083333335816860198974609375) * _16577));
                            float2 _16609 = fast::min(_16604, float2(1.0) - _16604);
                            float _16615 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16609.x, _16609.y));
                            float4 _16623 = _3916.sample(_2567, fast::clamp(_16604, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16625 = _16623.xyz;
                            _23556 += (_16623.w * _16615);
                            _23555 += ((_16625 / (float3(1.0) - fast::min(_16625, float3(0.99500000476837158203125)))) * _16615);
                            _23554++;
                            continue;
                        }
                        _23557 = mix(_15626, (_23555 * float3(0.083333335816860198974609375)) + (_15626 * (1.0 - (_23556 * 0.083333335816860198974609375))), float3(_16535));
                        break;
                    } while(false);
                    _23591 = _23557;
                }
                else
                {
                    _23591 = _15626;
                }
                _23590 = _23591;
            }
            else
            {
                _23590 = _23321;
            }
            _23827 = _4795 + (((_4784 * (_23362 - _23312)) + (_4779 * (_23590 - _23321))) * _23340);
        }
        else
        {
            _23827 = _4795;
        }
        float3 _23897;
        if (_317._m13.w > 0.5)
        {
            float2 _16689 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16717 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16689.y) * _317._m13.x) + _16689.x);
            uint _16719 = _16717 >> uint(2);
            uint _16721 = _16717 & 3u;
            uint _16725 = _3731._m0[_16719][_16721] & 65535u;
            uint _16727 = _3731._m0[_16719][_16721] >> uint(16);
            float3 _23826;
            _23826 = _23827;
            float3 _5006;
            spvUnsafeArray<float2, 3> _17135;
            spvUnsafeArray<float2, 3> _17136;
            spvUnsafeArray<float2, 3> _17348;
            spvUnsafeArray<float2, 3> _17349;
            for (uint _23692 = _16725; _23692 < (_16725 + _16727); _23826 = _5006, _23692++)
            {
                uint _16733 = _23692 / 3u;
                uint _16746 = (_3752._m0[_16733 >> uint(2)][_16733 & 3u] >> ((_23692 - (_16733 * 3u)) * 10u)) & 1023u;
                float3 _16763 = _3595._m0[_16746].xyz - in.m_3602;
                float _16766 = dot(_16763, _16763);
                float _16770 = _16766 * _3595._m0[_16746].w;
                float _16775 = fast::clamp(1.0 - (_16770 * _16770), 0.0, 1.0);
                float3 _16780 = _16763 * rsqrt(fast::max(_16766, 9.9999999392252902907785028219223e-09));
                float _16798 = fast::clamp((dot(-_16780, _3637._m0[_16746].xyz) * _3629._m0[_16746].w) + _3637._m0[_16746].w, 0.0, 1.0);
                float3 _16811 = _3629._m0[_16746].xyz * ((((_16775 * _16775) * _16798) * _16798) / fast::max(_16766, 9.9999997473787516355514526367188e-05));
                float3 _23824;
                if (_4262)
                {
                    float _23719;
                    do
                    {
                        uint _16847 = uint(_317._m21.z);
                        if (_16746 < _16847)
                        {
                            float _16869 = _317._m26[_16746].z * fast::max((_317._m15[_16746] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _16893 = _317._m15[_16746] * float4((in.m_3602 + (_4257 * (_16869 * _317._m25.x))) + (_16780 * (_16869 * _317._m25.y)), 1.0);
                            float _16895 = _16893.w;
                            if (_16895 <= 0.0)
                            {
                                _23719 = 1.0;
                                break;
                            }
                            float3 _16904 = _16893.xyz / float3(_16895);
                            float _16906 = _16904.x;
                            bool _16907 = _16906 < 0.0;
                            bool _16914;
                            if (!_16907)
                            {
                                _16914 = _16906 > 1.0;
                            }
                            else
                            {
                                _16914 = _16907;
                            }
                            bool _16921;
                            if (!_16914)
                            {
                                _16921 = _16904.y < 0.0;
                            }
                            else
                            {
                                _16921 = _16914;
                            }
                            bool _16928;
                            if (!_16921)
                            {
                                _16928 = _16904.y > 1.0;
                            }
                            else
                            {
                                _16928 = _16921;
                            }
                            bool _16935;
                            if (!_16928)
                            {
                                _16935 = _16904.z > 1.0;
                            }
                            else
                            {
                                _16935 = _16928;
                            }
                            if (_16935)
                            {
                                _23719 = 1.0;
                                break;
                            }
                            float _16941 = _16904.z;
                            float2 _17107 = _317._m22.xy * 0.5;
                            float2 _17112 = _317._m26[_16746].xy + (_16904.xy * _317._m23.zw);
                            float4 _17125 = float4(_317._m26[_16746].xy + _17107, (_317._m26[_16746].xy + _317._m23.zw) - _17107);
                            float _23718;
                            do
                            {
                                int _17151 = int(_317._m22.z);
                                if (_17151 <= 0)
                                {
                                    float2 _17161 = fast::clamp(_17112, _17125.xy, _17125.zw);
                                    _23718 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17161, _16941).xy, _16941);
                                    break;
                                }
                                float2 _17174 = (_17112 / _317._m22.xy) + float2(0.5);
                                float2 _17175 = floor(_17174);
                                float2 _17180 = _17174 - _17175;
                                float2 _17183 = _17175 - float2(0.5);
                                bool _17187 = _17151 == 1;
                                if (_17187)
                                {
                                    float2 _17190 = _17180 * 2.0;
                                    _17135[0] = float2(3.0) - _17190;
                                    _17135[1] = float2(1.0) + _17190;
                                    _17136[0] = ((float2(2.0) - _17180) / _17135[0]) - float2(1.0);
                                    _17136[1] = (_17180 / _17135[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17217 = _17180 * 3.0;
                                    _17135[0] = float2(4.0) - _17217;
                                    _17135[1] = float2(7.0);
                                    _17135[2] = float2(1.0) + _17217;
                                    _17136[0] = ((float2(3.0) - (_17180 * 2.0)) / _17135[0]) - float2(2.0);
                                    _17136[1] = (float2(3.0) + _17180) / _17135[1];
                                    _17136[2] = (_17180 / _17135[2]) + float2(2.0);
                                }
                                int _24477 = _17187 ? 2 : 3;
                                int _23708;
                                float _23711;
                                _23711 = 0.0;
                                _23708 = 0;
                                float _23717;
                                for (; _23708 < _24477; _23711 = _23717, _23708++)
                                {
                                    _23717 = _23711;
                                    for (int _23714 = 0; _23714 < _24477; )
                                    {
                                        _23717 += ((_17135[_23714].x * _17135[_23708].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17183 + float2(_17136[_23714].x, _17136[_23708].y)), _17125.xy, _17125.zw), _16941).xy, _16941));
                                        _23714++;
                                        continue;
                                    }
                                }
                                _23718 = _23711 * (_17187 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23719 = _23718;
                            break;
                        }
                        uint _16951 = _16746 - _16847;
                        if (_16951 >= uint(_317._m21.w))
                        {
                            _23719 = 1.0;
                            break;
                        }
                        float _16972 = _317._m27[_16951].w * length(in.m_3602 - _317._m27[_16951].xyz);
                        float3 _16990 = ((in.m_3602 + (_4257 * (_16972 * _317._m25.x))) + (_16780 * (_16972 * _317._m25.y))) - _317._m27[_16951].xyz;
                        float3 _16992 = abs(_16990);
                        float _16994 = _16992.x;
                        float _16996 = _16992.y;
                        bool _16997 = _16994 >= _16996;
                        bool _17005;
                        if (_16997)
                        {
                            _17005 = _16994 >= _16992.z;
                        }
                        else
                        {
                            _17005 = _16997;
                        }
                        float _23693;
                        int _23695;
                        if (_17005)
                        {
                            _23695 = (_16990.x > 0.0) ? 0 : 1;
                            _23693 = _16994;
                        }
                        else
                        {
                            float _17017 = _16992.z;
                            bool _17018 = _16996 >= _17017;
                            int _23696;
                            if (_17018)
                            {
                                _23696 = (_16990.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _23696 = (_16990.z > 0.0) ? 4 : 5;
                            }
                            _23695 = _23696;
                            _23693 = _17018 ? _16996 : _17017;
                        }
                        if (_23693 <= 0.0)
                        {
                            _23719 = 1.0;
                            break;
                        }
                        float2 _17055 = float2(dot(_16990, _995[_23695]), dot(_16990, _1004[_23695])) / float2(_23693 * _317._m24.z);
                        float _17062 = _317._m28[_16951].z + (_317._m28[_16951].w / _23693);
                        if (_17062 > 1.0)
                        {
                            _23719 = 1.0;
                            break;
                        }
                        float2 _17080 = _317._m28[_16951].xy + (float2(float(spvSMod(_23695, 3)), float(_23695 / 3)) * _317._m24.xy);
                        float2 _17320 = _317._m22.xy * 0.5;
                        float2 _17325 = _17080 + (float2(0.5 + (0.5 * _17055.x), 0.5 - (0.5 * _17055.y)) * _317._m24.xy);
                        float4 _17338 = float4(_17080 + _17320, (_17080 + _317._m24.xy) - _17320);
                        float _23707;
                        do
                        {
                            int _17364 = int(_317._m22.z);
                            if (_17364 <= 0)
                            {
                                _23707 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17325, _17338.xy, _17338.zw), _17062).xy, _17062);
                                break;
                            }
                            float2 _17387 = (_17325 / _317._m22.xy) + float2(0.5);
                            float2 _17388 = floor(_17387);
                            float2 _17393 = _17387 - _17388;
                            float2 _17396 = _17388 - float2(0.5);
                            bool _17400 = _17364 == 1;
                            if (_17400)
                            {
                                float2 _17403 = _17393 * 2.0;
                                _17348[0] = float2(3.0) - _17403;
                                _17348[1] = float2(1.0) + _17403;
                                _17349[0] = ((float2(2.0) - _17393) / _17348[0]) - float2(1.0);
                                _17349[1] = (_17393 / _17348[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17430 = _17393 * 3.0;
                                _17348[0] = float2(4.0) - _17430;
                                _17348[1] = float2(7.0);
                                _17348[2] = float2(1.0) + _17430;
                                _17349[0] = ((float2(3.0) - (_17393 * 2.0)) / _17348[0]) - float2(2.0);
                                _17349[1] = (float2(3.0) + _17393) / _17348[1];
                                _17349[2] = (_17393 / _17348[2]) + float2(2.0);
                            }
                            int _24480 = _17400 ? 2 : 3;
                            int _23697;
                            float _23700;
                            _23700 = 0.0;
                            _23697 = 0;
                            float _23706;
                            for (; _23697 < _24480; _23700 = _23706, _23697++)
                            {
                                _23706 = _23700;
                                for (int _23703 = 0; _23703 < _24480; )
                                {
                                    _23706 += ((_17348[_23703].x * _17348[_23697].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17396 + float2(_17349[_23703].x, _17349[_23697].y)), _17338.xy, _17338.zw), _17062).xy, _17062));
                                    _23703++;
                                    continue;
                                }
                            }
                            _23707 = _23700 * (_17400 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _23719 = _23707;
                        break;
                    } while(false);
                    _23824 = _16811 * _23719;
                }
                else
                {
                    _23824 = _16811;
                }
                float3 _4958 = fast::normalize(_16780 + _4246);
                float _4963 = fast::clamp(dot(_23200, _16780), 0.0, 1.0);
                float _4968 = fast::clamp(dot(_23200, _4958), 0.0, 1.0);
                float3 _17535 = _4571 + (_11555 * powr(1.0 - fast::clamp(dot(_4246, _4958), 0.0, 1.0), 5.0));
                float _17549 = ((_4968 * _4968) * _11570) + 1.0;
                _5006 = _23826 + (((((float3(1.0) - _17535) * _4565) + ((_17535 * ((_11565 / ((3.1415927410125732421875 * _17549) * _17549)) * (0.5 / fast::max((_4963 * _11596) + (_23232 * sqrt(((_4963 * _4963) * _11592) + _11565)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4963) * _23824);
            }
            _23897 = _23826;
        }
        else
        {
            _23897 = _23827;
        }
        _23893 = _23897;
    }
    float4 _5023 = _5018.sample(_2567, _3983);
    float _5044 = -length(_4245);
    float _23979;
    if (_317._m9.w != 0.0)
    {
        float _5068 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _23976;
        if (abs(_5068) < 9.9999997473787516355514526367188e-05)
        {
            _23976 = 1.0 - (0.5 * _5068);
        }
        else
        {
            _23976 = (1.0 - exp(fast::min(-_5068, 60.0))) / _5068;
        }
        _23979 = 1.0 - exp((_5044 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _23976);
    }
    else
    {
        _23979 = 1.0 - exp(_5044 * _317._m7.w);
    }
    float3 _24026;
    if (_317._m34.z > 0.5)
    {
        float3 _23990;
        if (_317._m29.x > 0.5)
        {
            float _17648 = (_317._m29.z * _23200.x) - (_317._m29.w * _23200.z);
            float _17661 = (_317._m29.w * _23200.x) + (_317._m29.z * _23200.z);
            float _17679 = 1.09254801273345947265625 * _17648;
            spvUnsafeArray<float, 9> _20664 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23200.y, 0.48860299587249755859375 * _17661, 0.48860299587249755859375 * _17648, _17679 * _23200.y, (1.09254801273345947265625 * _23200.y) * _17661, 0.3153919875621795654296875 * (((3.0 * _17661) * _17661) - 1.0), _17679 * _17661, 0.546274006366729736328125 * ((_17648 * _17648) - (_23200.y * _23200.y)) });
            spvUnsafeArray<float, 9> _17593 = _20664;
            float3 _23989;
            _23989 = float3(0.0);
            for (int _23988 = 0; _23988 < 9; )
            {
                _23989 += (_2565.read(uint2((int2(496, 256) + int2(_23988, 0))), 0).xyz * _17593[_23988]);
                _23988++;
                continue;
            }
            _23990 = fast::max(_23989, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23990 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23200.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _23995;
        if (_317._m34.y > 0.5)
        {
            int _17856 = int(_317._m34.y);
            int _17859 = int(_317._m34.x);
            float3 _23994;
            _23994 = _23990;
            float3 _24341;
            for (int _23993 = 0; _23993 < _17856; _23994 = _24341, _23993++)
            {
                int _17871 = 8 * (_17859 + _23993);
                float4 _18080 = as_type<float4>(_1315._m0[_17871 + 3]);
                float4 _18124 = as_type<float4>(_1315._m0[_17871]);
                float4 _18130 = as_type<float4>(_1315._m0[_17871 + 1]);
                float4 _18136 = as_type<float4>(_1315._m0[_17871 + 2]);
                float3 _18098 = _18124.xyz;
                float _18102 = _18124.w;
                float3 _18105 = _18130.xyz;
                float _18109 = _18130.w;
                float3 _18112 = _18136.xyz;
                float _18116 = _18136.w;
                float3 _18118 = float3(dot(_18098, in.m_3602) + _18102, dot(_18105, in.m_3602) + _18109, dot(_18112, in.m_3602) + _18116);
                float3 _17880 = _18080.xyz;
                float _17882 = _18080.w;
                float _24173;
                do
                {
                    float3 _18148 = _17880 - abs(_18118);
                    float _18156 = fast::min(_18148.x, fast::min(_18148.y, _18148.z));
                    if (_18156 <= 0.0)
                    {
                        _24173 = 0.0;
                        break;
                    }
                    if (_17882 <= 0.0)
                    {
                        _24173 = 1.0;
                        break;
                    }
                    float _18168 = fast::min(_18156 / _17882, 1.0);
                    _24173 = (_18168 * _18168) * (3.0 - (2.0 * _18168));
                    break;
                } while(false);
                if (_24173 <= 0.0)
                {
                    _24341 = _23994;
                    continue;
                }
                float3 _17891 = as_type<float4>(_1315._m0[_17871 + 4]).xyz;
                float4 _18189 = as_type<float4>(_1315._m0[_17871 + 5]);
                int _18195 = int(((device uint*)&_1315._m0[_17871 + 6])[0u]);
                float _18205 = dot(_18098, _23200);
                float _18211 = dot(_18105, _23200);
                float _18217 = dot(_18112, _23200);
                float3 _18218 = float3(_18205, _18211, _18217);
                float3 _17911 = (in.m_3602 + (_23200 * _18189.x)) + (_4246 * _18189.y);
                float3 _17930 = fast::clamp((((float3(dot(_18098, _17911) + _18102, dot(_18105, _17911) + _18109, dot(_18112, _17911) + _18116) + _17880) / fast::max(_17880 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _17891) - float3(0.5), float3(0.0), _17891 - float3(1.0));
                int3 _17932 = int3(_17891);
                int3 _17939 = min(int3(_17930), max((_17932 - int3(2)), int3(0)));
                float3 _17943 = _17930 - float3(_17939);
                float _18298 = 0.48860299587249755859375 * _18211;
                float _18301 = 0.48860299587249755859375 * _18217;
                float _18304 = 0.48860299587249755859375 * _18205;
                float _18309 = 1.09254801273345947265625 * _18205;
                float _18312 = _18309 * _18211;
                float _18318 = (1.09254801273345947265625 * _18211) * _18217;
                float _18326 = 0.3153919875621795654296875 * (((3.0 * _18217) * _18217) - 1.0);
                float _18332 = _18309 * _18217;
                float _18346 = 0.546274006366729736328125 * ((_18205 * _18205) - (_18211 * _18211));
                int3 _18365 = _17932 - int3(1);
                int3 _18366 = min(_17939, _18365);
                int _18371 = _17932.x;
                int _18375 = _17932.y;
                int _18383 = _18195 + ((_18366.x + (_18371 * (_18366.y + (_18375 * _18366.z)))) * 4);
                float3 _18386 = float3(1.0) - _17943;
                float3 _18404 = (((((float3(_18366) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _18414 = dot(_18404 * rsqrt(fast::max(dot(_18404, _18404), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                float _18417 = _18386.x;
                float _18419 = _18386.y;
                float _18420 = _18417 * _18419;
                float _18422 = _18386.z;
                int _18446 = _18383 + 3;
                float _18432 = ((_18420 * _18422) * ((0.25 * (_18414 * _18414)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18446])[1u])).y > 0.5);
                int _18476 = _18383 + 1;
                int _18480 = _18383 + 2;
                float2 _18492 = float2(as_type<half2>(_1315._m0[_18383].y));
                float2 _18501 = float2(as_type<half2>(_1315._m0[_18476].x));
                float2 _18510 = float2(as_type<half2>(_1315._m0[_18476].w));
                float2 _18519 = float2(as_type<half2>(_1315._m0[_18480].z));
                float3 _18607 = (((((((float3(float2(as_type<half2>(_1315._m0[_18383].x)), _18492.x) * 0.2820949852466583251953125) + (float3(_18492.y, float2(as_type<half2>(_1315._m0[_18383].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_18383].w)), _18501.x) * _18301)) + (float3(_18501.y, float2(as_type<half2>(_1315._m0[_18476].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_18476].z)), _18510.x) * _18312)) + (float3(_18510.y, float2(as_type<half2>(_1315._m0[_18480].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_18480].y)), _18519.x) * _18326)) + (float3(_18519.y, float2(as_type<half2>(_1315._m0[_18480].w))) * _18332);
                int3 _18635 = min((_17939 + int3(1, 0, 0)), _18365);
                int _18652 = _18195 + ((_18635.x + (_18371 * (_18635.y + (_18375 * _18635.z)))) * 4);
                float3 _18673 = (((((float3(_18635) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _18683 = dot(_18673 * rsqrt(fast::max(dot(_18673, _18673), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                float _18689 = _17943.x * _18419;
                int _18715 = _18652 + 3;
                float _18701 = ((_18689 * _18422) * ((0.25 * (_18683 * _18683)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18715])[1u])).y > 0.5);
                int _18745 = _18652 + 1;
                int _18749 = _18652 + 2;
                float2 _18761 = float2(as_type<half2>(_1315._m0[_18652].y));
                float2 _18770 = float2(as_type<half2>(_1315._m0[_18745].x));
                float2 _18779 = float2(as_type<half2>(_1315._m0[_18745].w));
                float2 _18788 = float2(as_type<half2>(_1315._m0[_18749].z));
                float3 _18876 = (((((((float3(float2(as_type<half2>(_1315._m0[_18652].x)), _18761.x) * 0.2820949852466583251953125) + (float3(_18761.y, float2(as_type<half2>(_1315._m0[_18652].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_18652].w)), _18770.x) * _18301)) + (float3(_18770.y, float2(as_type<half2>(_1315._m0[_18745].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_18745].z)), _18779.x) * _18312)) + (float3(_18779.y, float2(as_type<half2>(_1315._m0[_18749].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_18749].y)), _18788.x) * _18326)) + (float3(_18788.y, float2(as_type<half2>(_1315._m0[_18749].w))) * _18332);
                int3 _18904 = min((_17939 + int3(0, 1, 0)), _18365);
                int _18921 = _18195 + ((_18904.x + (_18371 * (_18904.y + (_18375 * _18904.z)))) * 4);
                float3 _18942 = (((((float3(_18904) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _18952 = dot(_18942 * rsqrt(fast::max(dot(_18942, _18942), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                float _18958 = _18417 * _17943.y;
                int _18984 = _18921 + 3;
                float _18970 = ((_18958 * _18422) * ((0.25 * (_18952 * _18952)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18984])[1u])).y > 0.5);
                int _19014 = _18921 + 1;
                int _19018 = _18921 + 2;
                float2 _19030 = float2(as_type<half2>(_1315._m0[_18921].y));
                float2 _19039 = float2(as_type<half2>(_1315._m0[_19014].x));
                float2 _19048 = float2(as_type<half2>(_1315._m0[_19014].w));
                float2 _19057 = float2(as_type<half2>(_1315._m0[_19018].z));
                float3 _19145 = (((((((float3(float2(as_type<half2>(_1315._m0[_18921].x)), _19030.x) * 0.2820949852466583251953125) + (float3(_19030.y, float2(as_type<half2>(_1315._m0[_18921].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_18921].w)), _19039.x) * _18301)) + (float3(_19039.y, float2(as_type<half2>(_1315._m0[_19014].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_19014].z)), _19048.x) * _18312)) + (float3(_19048.y, float2(as_type<half2>(_1315._m0[_19018].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_19018].y)), _19057.x) * _18326)) + (float3(_19057.y, float2(as_type<half2>(_1315._m0[_19018].w))) * _18332);
                int3 _19173 = min((_17939 + int3(1, 1, 0)), _18365);
                int _19190 = _18195 + ((_19173.x + (_18371 * (_19173.y + (_18375 * _19173.z)))) * 4);
                float3 _19211 = (((((float3(_19173) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _19221 = dot(_19211 * rsqrt(fast::max(dot(_19211, _19211), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                float _19227 = _17943.x * _17943.y;
                int _19253 = _19190 + 3;
                float _19239 = ((_19227 * _18422) * ((0.25 * (_19221 * _19221)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19253])[1u])).y > 0.5);
                int _19283 = _19190 + 1;
                int _19287 = _19190 + 2;
                float2 _19299 = float2(as_type<half2>(_1315._m0[_19190].y));
                float2 _19308 = float2(as_type<half2>(_1315._m0[_19283].x));
                float2 _19317 = float2(as_type<half2>(_1315._m0[_19283].w));
                float2 _19326 = float2(as_type<half2>(_1315._m0[_19287].z));
                float3 _19414 = (((((((float3(float2(as_type<half2>(_1315._m0[_19190].x)), _19299.x) * 0.2820949852466583251953125) + (float3(_19299.y, float2(as_type<half2>(_1315._m0[_19190].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_19190].w)), _19308.x) * _18301)) + (float3(_19308.y, float2(as_type<half2>(_1315._m0[_19283].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_19283].z)), _19317.x) * _18312)) + (float3(_19317.y, float2(as_type<half2>(_1315._m0[_19287].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_19287].y)), _19326.x) * _18326)) + (float3(_19326.y, float2(as_type<half2>(_1315._m0[_19287].w))) * _18332);
                int3 _19442 = min((_17939 + int3(0, 0, 1)), _18365);
                int _19459 = _18195 + ((_19442.x + (_18371 * (_19442.y + (_18375 * _19442.z)))) * 4);
                float3 _19480 = (((((float3(_19442) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _19490 = dot(_19480 * rsqrt(fast::max(dot(_19480, _19480), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                int _19522 = _19459 + 3;
                float _19508 = ((_18420 * _17943.z) * ((0.25 * (_19490 * _19490)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19522])[1u])).y > 0.5);
                int _19552 = _19459 + 1;
                int _19556 = _19459 + 2;
                float2 _19568 = float2(as_type<half2>(_1315._m0[_19459].y));
                float2 _19577 = float2(as_type<half2>(_1315._m0[_19552].x));
                float2 _19586 = float2(as_type<half2>(_1315._m0[_19552].w));
                float2 _19595 = float2(as_type<half2>(_1315._m0[_19556].z));
                float3 _19683 = (((((((float3(float2(as_type<half2>(_1315._m0[_19459].x)), _19568.x) * 0.2820949852466583251953125) + (float3(_19568.y, float2(as_type<half2>(_1315._m0[_19459].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_19459].w)), _19577.x) * _18301)) + (float3(_19577.y, float2(as_type<half2>(_1315._m0[_19552].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_19552].z)), _19586.x) * _18312)) + (float3(_19586.y, float2(as_type<half2>(_1315._m0[_19556].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_19556].y)), _19595.x) * _18326)) + (float3(_19595.y, float2(as_type<half2>(_1315._m0[_19556].w))) * _18332);
                float4 _18010 = (((float4((_18607 + (float3(float2(as_type<half2>(_1315._m0[_18446].x)), float2(as_type<half2>(_1315._m0[_18446].y)).x) * _18346)) * _18432, _18432) + float4((_18876 + (float3(float2(as_type<half2>(_1315._m0[_18715].x)), float2(as_type<half2>(_1315._m0[_18715].y)).x) * _18346)) * _18701, _18701)) + float4((_19145 + (float3(float2(as_type<half2>(_1315._m0[_18984].x)), float2(as_type<half2>(_1315._m0[_18984].y)).x) * _18346)) * _18970, _18970)) + float4((_19414 + (float3(float2(as_type<half2>(_1315._m0[_19253].x)), float2(as_type<half2>(_1315._m0[_19253].y)).x) * _18346)) * _19239, _19239)) + float4((_19683 + (float3(float2(as_type<half2>(_1315._m0[_19522].x)), float2(as_type<half2>(_1315._m0[_19522].y)).x) * _18346)) * _19508, _19508);
                int3 _19711 = min((_17939 + int3(1, 0, 1)), _18365);
                int _19728 = _18195 + ((_19711.x + (_18371 * (_19711.y + (_18375 * _19711.z)))) * 4);
                float3 _19749 = (((((float3(_19711) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _19759 = dot(_19749 * rsqrt(fast::max(dot(_19749, _19749), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                int _19791 = _19728 + 3;
                float _19777 = ((_18689 * _17943.z) * ((0.25 * (_19759 * _19759)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19791])[1u])).y > 0.5);
                int _19821 = _19728 + 1;
                int _19825 = _19728 + 2;
                float2 _19837 = float2(as_type<half2>(_1315._m0[_19728].y));
                float2 _19846 = float2(as_type<half2>(_1315._m0[_19821].x));
                float2 _19855 = float2(as_type<half2>(_1315._m0[_19821].w));
                float2 _19864 = float2(as_type<half2>(_1315._m0[_19825].z));
                float3 _19952 = (((((((float3(float2(as_type<half2>(_1315._m0[_19728].x)), _19837.x) * 0.2820949852466583251953125) + (float3(_19837.y, float2(as_type<half2>(_1315._m0[_19728].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_19728].w)), _19846.x) * _18301)) + (float3(_19846.y, float2(as_type<half2>(_1315._m0[_19821].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_19821].z)), _19855.x) * _18312)) + (float3(_19855.y, float2(as_type<half2>(_1315._m0[_19825].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_19825].y)), _19864.x) * _18326)) + (float3(_19864.y, float2(as_type<half2>(_1315._m0[_19825].w))) * _18332);
                int3 _19980 = min((_17939 + int3(0, 1, 1)), _18365);
                int _19997 = _18195 + ((_19980.x + (_18371 * (_19980.y + (_18375 * _19980.z)))) * 4);
                float3 _20018 = (((((float3(_19980) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _20028 = dot(_20018 * rsqrt(fast::max(dot(_20018, _20018), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                int _20060 = _19997 + 3;
                float _20046 = ((_18958 * _17943.z) * ((0.25 * (_20028 * _20028)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20060])[1u])).y > 0.5);
                int _20090 = _19997 + 1;
                int _20094 = _19997 + 2;
                float2 _20106 = float2(as_type<half2>(_1315._m0[_19997].y));
                float2 _20115 = float2(as_type<half2>(_1315._m0[_20090].x));
                float2 _20124 = float2(as_type<half2>(_1315._m0[_20090].w));
                float2 _20133 = float2(as_type<half2>(_1315._m0[_20094].z));
                float3 _20221 = (((((((float3(float2(as_type<half2>(_1315._m0[_19997].x)), _20106.x) * 0.2820949852466583251953125) + (float3(_20106.y, float2(as_type<half2>(_1315._m0[_19997].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_19997].w)), _20115.x) * _18301)) + (float3(_20115.y, float2(as_type<half2>(_1315._m0[_20090].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_20090].z)), _20124.x) * _18312)) + (float3(_20124.y, float2(as_type<half2>(_1315._m0[_20094].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_20094].y)), _20133.x) * _18326)) + (float3(_20133.y, float2(as_type<half2>(_1315._m0[_20094].w))) * _18332);
                int3 _20249 = min((_17939 + int3(1)), _18365);
                int _20266 = _18195 + ((_20249.x + (_18371 * (_20249.y + (_18375 * _20249.z)))) * 4);
                float3 _20287 = (((((float3(_20249) + float3(0.5)) / _17891) * _17880) * 2.0) - _17880) - _18118;
                float _20297 = dot(_20287 * rsqrt(fast::max(dot(_20287, _20287), 1.0000000133514319600180897396058e-10)), _18218) + 1.0;
                int _20329 = _20266 + 3;
                float _20315 = ((_19227 * _17943.z) * ((0.25 * (_20297 * _20297)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20329])[1u])).y > 0.5);
                int _20359 = _20266 + 1;
                int _20363 = _20266 + 2;
                float2 _20375 = float2(as_type<half2>(_1315._m0[_20266].y));
                float2 _20384 = float2(as_type<half2>(_1315._m0[_20359].x));
                float2 _20393 = float2(as_type<half2>(_1315._m0[_20359].w));
                float2 _20402 = float2(as_type<half2>(_1315._m0[_20363].z));
                float3 _20490 = (((((((float3(float2(as_type<half2>(_1315._m0[_20266].x)), _20375.x) * 0.2820949852466583251953125) + (float3(_20375.y, float2(as_type<half2>(_1315._m0[_20266].z))) * _18298)) + (float3(float2(as_type<half2>(_1315._m0[_20266].w)), _20384.x) * _18301)) + (float3(_20384.y, float2(as_type<half2>(_1315._m0[_20359].y))) * _18304)) + (float3(float2(as_type<half2>(_1315._m0[_20359].z)), _20393.x) * _18312)) + (float3(_20393.y, float2(as_type<half2>(_1315._m0[_20363].x))) * _18318)) + (float3(float2(as_type<half2>(_1315._m0[_20363].y)), _20402.x) * _18326)) + (float3(_20402.y, float2(as_type<half2>(_1315._m0[_20363].w))) * _18332);
                float4 _18049 = ((_18010 + float4((_19952 + (float3(float2(as_type<half2>(_1315._m0[_19791].x)), float2(as_type<half2>(_1315._m0[_19791].y)).x) * _18346)) * _19777, _19777)) + float4((_20221 + (float3(float2(as_type<half2>(_1315._m0[_20060].x)), float2(as_type<half2>(_1315._m0[_20060].y)).x) * _18346)) * _20046, _20046)) + float4((_20490 + (float3(float2(as_type<half2>(_1315._m0[_20329].x)), float2(as_type<half2>(_1315._m0[_20329].y)).x) * _18346)) * _20315, _20315);
                float _18053 = _18049.w;
                float3 _24342;
                if (_18053 > 9.9999997473787516355514526367188e-06)
                {
                    _24342 = mix(_23994, (fast::max(_18049.xyz, float3(0.0)) / float3(_18053)) * _18189.z, float3(_24173));
                }
                else
                {
                    _24342 = _23994;
                }
                _24341 = _24342;
            }
            _23995 = _23994;
        }
        else
        {
            _23995 = _23990;
        }
        _24026 = _23995 * _23340;
    }
    else
    {
        _24026 = mix(mix(_23893, _23186, float3(_2910._m1.y)) + (((_2910._m5.xyz * _5023.xyz) * (float3(1.0) + in.m_4259.yzw)) * in.m_4526.z), _317._m7.xyz, float3(_23979));
    }
    float3 _24027;
    if (_317._m33.w > 0.5)
    {
        _24027 = _24026 / (float3(1.0) + _24026);
    }
    else
    {
        _24027 = _24026;
    }
    out.m_5168 = float4(_24027, in.m_4002.w * in.m_4035.w);
    float2 _24172;
    do
    {
        if (in.m_5178.w <= 0.0)
        {
            _24172 = float2(0.0);
            break;
        }
        _24172 = ((in.m_5178.xy / float2(in.m_5178.w)) - (in.m_5177.xy / float2(in.m_5177.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5176 = _24172;
    return out;
}

