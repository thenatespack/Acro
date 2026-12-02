// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: cde349f57b7ec41c
// glsl-fnv1a64: a46ad71f169736b6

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

struct _224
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

struct _1611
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

struct _2299
{
    float4 _m0[1024];
};

struct _2333
{
    float4 _m0[1024];
};

struct _2341
{
    float4 _m0[1024];
};

struct _2436
{
    uint4 _m0[1024];
};

struct _2457
{
    uint4 _m0[1024];
};

constant float3 _9525 = {};
constant float2 _9563 = {};
constant float4 _9578 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3788 [[color(0)]];
    float2 m_3796 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_3039 [[user(locn5)]];
    float4 m_3797 [[user(locn6)]];
    float4 m_3798 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float4 m_2729 [[user(locn9)]];
    float4 m_3294 [[user(locn10)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3105 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3675 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9494;
    float3 _9512;
    float3 _9532;
    float2 _9551;
    float4 _9570;
    float2 _9595;
    float4 _9615;
    float2 _9642;
    float4 _9664;
    if (_2694)
    {
        float3 _3910 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3916 = fast::max(abs(_3910) - float3(0.5), float3(0.0));
        float3 _3919 = _3916 * _3916;
        float3 _3931 = _3919 / float3(fast::max((_3919.x + _3919.y) + _3919.z, 9.9999999392252902907785028219223e-09));
        float3 _3934 = in.m_1718 * _1613._m7.x;
        float3 _3936 = dfdx(in.m_1718);
        float3 _3938 = _3936 * _1613._m7.x;
        float3 _3940 = dfdy(in.m_1718);
        float3 _3942 = _3940 * _1613._m7.x;
        bool _4001 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9482;
        if (_4001)
        {
            _9482 = _3934.yz;
        }
        else
        {
            _9482 = float2(_3934.z, -_3934.y);
        }
        float2 _3950 = _9482 + _1613._m7.zw;
        bool _4018 = _1613._m7.y > 1.5;
        float2 _9483;
        if (_4018)
        {
            _9483 = _3934.zx;
        }
        else
        {
            _9483 = _3934.xz;
        }
        float2 _3955 = _9483 + _1613._m7.zw;
        float2 _9484;
        if (_4001)
        {
            _9484 = _3934.yx;
        }
        else
        {
            _9484 = float2(_3934.x, -_3934.y);
        }
        float2 _3960 = _9484 + _1613._m7.zw;
        float2 _9485;
        if (_4001)
        {
            _9485 = _3938.yz;
        }
        else
        {
            _9485 = float2(_3938.z, -_3938.y);
        }
        float2 _9486;
        if (_4001)
        {
            _9486 = _3942.yz;
        }
        else
        {
            _9486 = float2(_3942.z, -_3942.y);
        }
        float4 _3971 = float4(_9485, _9486);
        float2 _9487;
        if (_4018)
        {
            _9487 = _3938.zx;
        }
        else
        {
            _9487 = _3938.xz;
        }
        float2 _9488;
        if (_4018)
        {
            _9488 = _3942.zx;
        }
        else
        {
            _9488 = _3942.xz;
        }
        float4 _3982 = float4(_9487, _9488);
        float2 _9489;
        if (_4001)
        {
            _9489 = _3938.yx;
        }
        else
        {
            _9489 = float2(_3938.x, -_3938.y);
        }
        float2 _9490;
        if (_4001)
        {
            _9490 = _3942.yx;
        }
        else
        {
            _9490 = float2(_3942.x, -_3942.y);
        }
        float4 _3993 = float4(_9489, _9490);
        float _4157 = _3931.x;
        float4 _9491;
        if (_4157 > 0.0)
        {
            _9491 = _2700.sample(_1263, _3950, gradient2d(_3971.xy, _3971.zw)) * _4157;
        }
        else
        {
            _9491 = float4(0.0);
        }
        float _4176 = _3931.y;
        float4 _9492;
        if (_4176 > 0.0)
        {
            _9492 = _9491 + (_2700.sample(_1263, _3955, gradient2d(_3982.xy, _3982.zw)) * _4176);
        }
        else
        {
            _9492 = _9491;
        }
        float _4195 = _3931.z;
        float4 _9493;
        if (_4195 > 0.0)
        {
            _9493 = _9492 + (_2700.sample(_1263, _3960, gradient2d(_3993.xy, _3993.zw)) * _4195);
        }
        else
        {
            _9493 = _9492;
        }
        _9664 = _3993;
        _9642 = _3960;
        _9615 = _3982;
        _9595 = _3955;
        _9570 = _3971;
        _9551 = _3950;
        _9532 = _3931;
        _9512 = _3910;
        _9494 = _9493;
    }
    else
    {
        _9664 = _9578;
        _9642 = _9563;
        _9615 = _9578;
        _9595 = _9563;
        _9570 = _9578;
        _9551 = _9563;
        _9532 = _9525;
        _9512 = _9525;
        _9494 = _2700.sample(_1263, _2690);
    }
    float3 _2733 = ((in.m_2709.xyz * _1613._m0.xyz) * _9494.xyz) * in.m_2729.xyz;
    float3 _9497;
    if (_1613._m1.x > 0.5)
    {
        float2 _2748 = floor(in.m_2308.xz * float2(0.5));
        _9497 = _2733 * ((mod(abs(_2748.x + _2748.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9497 = _2733;
    }
    float3 _9779;
    float _10234;
    float2 _10293;
    if (_1613._m3.w > 0.5)
    {
        float3 _4272;
        float2 _4279;
        float _9495;
        do
        {
            float3 _4243 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4246 = floor(_4243 * float3(1.52587890625e-05));
            float3 _4251 = _4243 - (_4246 * 65536.0);
            float3 _4254 = floor(_4251 * float3(0.00390625));
            float3 _4262 = _4251 - (_4254 * 256.0);
            _4272 = (float3(_4262.x, _4254.x, _4246.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4279 = float2(_4262.y, _4254.y) * float2(0.0039215688593685626983642578125);
            float _4282 = _4246.y - 128.0;
            float _4288 = floor(_4282 * 0.03125) * 0.3333333432674407958984375;
            float3 _4294 = fast::normalize(in.m_1683);
            float _4298 = dot(_4294, in.m_1689.xyz);
            float _4310 = (_4298 / fast::max(length(in.m_1689.xyz - (_4294 * _4298)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4310) < (-2.0))
            {
                _9495 = 0.0;
                break;
            }
            float3 _4318 = in.m_1718 * (4.0 * exp2(mod(_4282, 32.0) * 0.3333333432674407958984375));
            float3 _4362 = floor(_4318);
            float3 _4365 = _4318 - _4362;
            float3 _4373 = (_4365 * _4365) * (float3(3.0) - (_4365 * 2.0));
            uint3 _4440 = uint3(int3(_4362));
            uint _4453 = (((_4440.x * 1597334677u) ^ (_4440.y * 3812015801u)) ^ (_4440.z * 2798796415u)) * 1597334677u;
            uint3 _4468 = uint3(int3(_4362 + float3(1.0, 0.0, 0.0)));
            uint _4481 = (((_4468.x * 1597334677u) ^ (_4468.y * 3812015801u)) ^ (_4468.z * 2798796415u)) * 1597334677u;
            float _4382 = _4373.x;
            uint3 _4496 = uint3(int3(_4362 + float3(0.0, 1.0, 0.0)));
            uint _4509 = (((_4496.x * 1597334677u) ^ (_4496.y * 3812015801u)) ^ (_4496.z * 2798796415u)) * 1597334677u;
            uint3 _4524 = uint3(int3(_4362 + float3(1.0, 1.0, 0.0)));
            uint _4537 = (((_4524.x * 1597334677u) ^ (_4524.y * 3812015801u)) ^ (_4524.z * 2798796415u)) * 1597334677u;
            float _4398 = _4373.y;
            uint3 _4552 = uint3(int3(_4362 + float3(0.0, 0.0, 1.0)));
            uint _4565 = (((_4552.x * 1597334677u) ^ (_4552.y * 3812015801u)) ^ (_4552.z * 2798796415u)) * 1597334677u;
            uint3 _4580 = uint3(int3(_4362 + float3(1.0, 0.0, 1.0)));
            uint _4593 = (((_4580.x * 1597334677u) ^ (_4580.y * 3812015801u)) ^ (_4580.z * 2798796415u)) * 1597334677u;
            uint3 _4608 = uint3(int3(_4362 + float3(0.0, 1.0, 1.0)));
            uint _4621 = (((_4608.x * 1597334677u) ^ (_4608.y * 3812015801u)) ^ (_4608.z * 2798796415u)) * 1597334677u;
            uint3 _4636 = uint3(int3(_4362 + float3(1.0)));
            uint _4649 = (((_4636.x * 1597334677u) ^ (_4636.y * 3812015801u)) ^ (_4636.z * 2798796415u)) * 1597334677u;
            float3 _4324 = (_4318 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4675 = floor(_4324);
            float3 _4678 = _4324 - _4675;
            float3 _4686 = (_4678 * _4678) * (float3(3.0) - (_4678 * 2.0));
            uint3 _4753 = uint3(int3(_4675));
            uint _4766 = (((_4753.x * 1597334677u) ^ (_4753.y * 3812015801u)) ^ (_4753.z * 2798796415u)) * 1597334677u;
            uint3 _4781 = uint3(int3(_4675 + float3(1.0, 0.0, 0.0)));
            uint _4794 = (((_4781.x * 1597334677u) ^ (_4781.y * 3812015801u)) ^ (_4781.z * 2798796415u)) * 1597334677u;
            float _4695 = _4686.x;
            uint3 _4809 = uint3(int3(_4675 + float3(0.0, 1.0, 0.0)));
            uint _4822 = (((_4809.x * 1597334677u) ^ (_4809.y * 3812015801u)) ^ (_4809.z * 2798796415u)) * 1597334677u;
            uint3 _4837 = uint3(int3(_4675 + float3(1.0, 1.0, 0.0)));
            uint _4850 = (((_4837.x * 1597334677u) ^ (_4837.y * 3812015801u)) ^ (_4837.z * 2798796415u)) * 1597334677u;
            float _4711 = _4686.y;
            uint3 _4865 = uint3(int3(_4675 + float3(0.0, 0.0, 1.0)));
            uint _4878 = (((_4865.x * 1597334677u) ^ (_4865.y * 3812015801u)) ^ (_4865.z * 2798796415u)) * 1597334677u;
            uint3 _4893 = uint3(int3(_4675 + float3(1.0, 0.0, 1.0)));
            uint _4906 = (((_4893.x * 1597334677u) ^ (_4893.y * 3812015801u)) ^ (_4893.z * 2798796415u)) * 1597334677u;
            uint3 _4921 = uint3(int3(_4675 + float3(0.0, 1.0, 1.0)));
            uint _4934 = (((_4921.x * 1597334677u) ^ (_4921.y * 3812015801u)) ^ (_4921.z * 2798796415u)) * 1597334677u;
            uint3 _4949 = uint3(int3(_4675 + float3(1.0)));
            uint _4962 = (((_4949.x * 1597334677u) ^ (_4949.y * 3812015801u)) ^ (_4949.z * 2798796415u)) * 1597334677u;
            float _4329 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4288);
            float _4333 = ((mix(mix(mix(float((_4453 ^ (_4453 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4481 ^ (_4481 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4382), mix(float((_4509 ^ (_4509 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4537 ^ (_4537 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4382), _4398), mix(mix(float((_4565 ^ (_4565 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4593 ^ (_4593 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4382), mix(float((_4621 ^ (_4621 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4649 ^ (_4649 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4382), _4398), _4373.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4766 ^ (_4766 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4794 ^ (_4794 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4695), mix(float((_4822 ^ (_4822 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4850 ^ (_4850 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4695), _4711), mix(mix(float((_4878 ^ (_4878 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4906 ^ (_4906 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4695), mix(float((_4934 ^ (_4934 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4962 ^ (_4962 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4695), _4711), _4686.z) * 0.3499999940395355224609375)) - 0.5;
            _9495 = smoothstep(-_4329, _4329, (_4310 + (-24.450000762939453125)) + (_4333 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4288)));
            break;
        } while(false);
        _10293 = _4279;
        _10234 = _9495;
        _9779 = mix(_9497, (in.m_2709.xyz * _4272) * mix(float3(1.0), _9494.xyz * 2.0, float3(0.5)), float3(_9495));
    }
    else
    {
        _10293 = float2(0.0);
        _10234 = 0.0;
        _9779 = _9497;
    }
    float3 _2790 = fast::normalize(in.m_1683);
    bool _2794 = _1613._m6.w < (-0.5);
    float3 _9501;
    float3 _9509;
    float4 _10132;
    if (_2794)
    {
        float4 _2804 = _2623.sample(_1263, in.m_2676);
        float3 _2814 = in.m_1689.xyz - (_2790 * dot(_2790, in.m_1689.xyz));
        float3 _9500;
        if (dot(_2814, _2814) > 9.9999999600419720025001879548654e-13)
        {
            float3 _2823 = fast::normalize(_2814);
            _9500 = fast::normalize(((_2823 * ((_2804.x * 2.0) - 1.0)) + ((cross(_2790, _2823) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * ((_2804.y * 2.0) - 1.0))) + (_2790 * ((_2804.z * 2.0) - 1.0)));
        }
        else
        {
            _9500 = _2790;
        }
        float3 _9527;
        if (_2694)
        {
            _9527 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * _9500);
        }
        else
        {
            _9527 = _9512;
        }
        _10132 = _2804;
        _9509 = _9527;
        _9501 = _9500;
    }
    else
    {
        _10132 = float4(0.5, 0.5, 1.0, 1.0);
        _9509 = _9512;
        _9501 = _2790;
    }
    bool _2879 = _1613._m6.y > 0.5;
    float3 _9687;
    if (_2879 && _2694)
    {
        bool _5009 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _5012 = sign(_9509 + float3(9.9999999747524270787835121154785e-07));
        float3 _9633;
        if (_9532.x > 0.0)
        {
            bool3 _5018 = bool3(_5009);
            float3 _5019 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5018);
            float3 _5022 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5018);
            float3 _5027 = float3(_5012.x, 0.0, 0.0);
            float4 _5140 = _2083.sample(_1263, _9551, gradient2d(_9570.xy, _9570.zw));
            float3 _9583;
            if (_1613._m6.z > 0.5)
            {
                float2 _9582;
                if (_1613._m6.z > 1.5)
                {
                    _9582 = _5140.xw;
                }
                else
                {
                    _9582 = _5140.xy;
                }
                float2 _5202 = (_9582 * 2.0) - float2(1.0);
                _9583 = float3(_5202, sqrt(fast::clamp(1.0 - dot(_5202, _5202), 0.0, 1.0)));
            }
            else
            {
                _9583 = (_5140.xyz * 2.0) - float3(1.0);
            }
            float2 _5224 = _9583.xy * _1613._m4.z;
            float3 _9242 = _9583;
            _9242.x = _5224.x;
            _9242.y = _5224.y;
            float3 _5152 = float3(dot(_9509, _5019), dot(_9509, _5022), dot(_9509, _5027)) + float3(0.0, 0.0, 1.0);
            float3 _5154 = _9242 * float3(-1.0, -1.0, 1.0);
            float3 _5165 = ((_5152 * dot(_5152, _5154)) / float3(_5152.z)) - _5154;
            _9633 = (((_5019 * _5165.x) + (_5022 * _5165.y)) + (_5027 * _5165.z)) * _9532.x;
        }
        else
        {
            _9633 = float3(0.0);
        }
        float3 _9682;
        if (_9532.y > 0.0)
        {
            bool3 _5043 = bool3(_1613._m7.y > 1.5);
            float3 _5044 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5043);
            float3 _5048 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5043);
            float3 _5053 = float3(0.0, _5012.y, 0.0);
            float4 _5245 = _2083.sample(_1263, _9595, gradient2d(_9615.xy, _9615.zw));
            float3 _9627;
            if (_1613._m6.z > 0.5)
            {
                float2 _9626;
                if (_1613._m6.z > 1.5)
                {
                    _9626 = _5245.xw;
                }
                else
                {
                    _9626 = _5245.xy;
                }
                float2 _5307 = (_9626 * 2.0) - float2(1.0);
                _9627 = float3(_5307, sqrt(fast::clamp(1.0 - dot(_5307, _5307), 0.0, 1.0)));
            }
            else
            {
                _9627 = (_5245.xyz * 2.0) - float3(1.0);
            }
            float2 _5329 = _9627.xy * _1613._m4.z;
            float3 _9253 = _9627;
            _9253.x = _5329.x;
            _9253.y = _5329.y;
            float3 _5257 = float3(dot(_9509, _5044), dot(_9509, _5048), dot(_9509, _5053)) + float3(0.0, 0.0, 1.0);
            float3 _5259 = _9253 * float3(-1.0, -1.0, 1.0);
            float3 _5270 = ((_5257 * dot(_5257, _5259)) / float3(_5257.z)) - _5259;
            _9682 = _9633 + ((((_5044 * _5270.x) + (_5048 * _5270.y)) + (_5053 * _5270.z)) * _9532.y);
        }
        else
        {
            _9682 = _9633;
        }
        float3 _9683;
        if (_9532.z > 0.0)
        {
            bool3 _5068 = bool3(_5009);
            float3 _5069 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5068);
            float3 _5072 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5068);
            float3 _5077 = float3(0.0, 0.0, _5012.z);
            float4 _5350 = _2083.sample(_1263, _9642, gradient2d(_9664.xy, _9664.zw));
            float3 _9676;
            if (_1613._m6.z > 0.5)
            {
                float2 _9675;
                if (_1613._m6.z > 1.5)
                {
                    _9675 = _5350.xw;
                }
                else
                {
                    _9675 = _5350.xy;
                }
                float2 _5412 = (_9675 * 2.0) - float2(1.0);
                _9676 = float3(_5412, sqrt(fast::clamp(1.0 - dot(_5412, _5412), 0.0, 1.0)));
            }
            else
            {
                _9676 = (_5350.xyz * 2.0) - float3(1.0);
            }
            float2 _5434 = _9676.xy * _1613._m4.z;
            float3 _9264 = _9676;
            _9264.x = _5434.x;
            _9264.y = _5434.y;
            float3 _5362 = float3(dot(_9509, _5069), dot(_9509, _5072), dot(_9509, _5077)) + float3(0.0, 0.0, 1.0);
            float3 _5364 = _9264 * float3(-1.0, -1.0, 1.0);
            float3 _5375 = ((_5362 * dot(_5362, _5364)) / float3(_5362.z)) - _5364;
            _9683 = _9682 + ((((_5069 * _5375.x) + (_5072 * _5375.y)) + (_5077 * _5375.z)) * _9532.z);
        }
        else
        {
            _9683 = _9682;
        }
        float3 _5098 = cross(in.m_1826, in.m_1828);
        _9687 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _5098) * _9683) * ((dot(_5098, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9688;
        if (_2879)
        {
            float3 _2900 = in.m_1689.xyz - (_9501 * dot(_9501, in.m_1689.xyz));
            float3 _9689;
            if (dot(_2900, _2900) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2908 = fast::normalize(_2900);
                float4 _2923 = _2083.sample(_1263, _2690);
                float3 _9504;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9503;
                    if (_1613._m6.z > 1.5)
                    {
                        _9503 = _2923.xw;
                    }
                    else
                    {
                        _9503 = _2923.xy;
                    }
                    float2 _2944 = (_9503 * 2.0) - float2(1.0);
                    _9504 = float3(_2944, sqrt(fast::clamp(1.0 - dot(_2944, _2944), 0.0, 1.0)));
                }
                else
                {
                    _9504 = (_2923.xyz * 2.0) - float3(1.0);
                }
                float2 _2966 = _9504.xy * _1613._m4.z;
                _9689 = fast::normalize(((_2908 * _2966.x) + ((cross(_9501, _2908) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2966.y)) + (_9501 * _9504.z));
            }
            else
            {
                _9689 = _9501;
            }
            _9688 = _9689;
        }
        else
        {
            _9688 = _9501;
        }
        _9687 = _9688;
    }
    bool _2989 = _1613._m5.w > 0.5;
    float _9684;
    if (_2989)
    {
        _9684 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9684 = 0.0;
    }
    bool _3007;
    if (_2989)
    {
        _3007 = !gl_FrontFacing;
    }
    else
    {
        _3007 = _2989;
    }
    float3 _10364;
    if (_3007 && (_9684 <= 0.0))
    {
        _10364 = -_9687;
    }
    else
    {
        _10364 = _9687;
    }
    float3 _3019 = fast::normalize(_226._m4.xyz);
    float3 _3025 = _226._m6.xyz - in.m_2308;
    float3 _3026 = fast::normalize(_3025);
    float3 _3031 = fast::normalize(_3019 + _3026);
    float3 _3037 = _2790 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3042 = in.m_3039.x > 0.5;
    float3 _10345;
    float _10411;
    if ((_226._m5.w > 0.5) && _3042)
    {
        float _9745;
        float3 _9746;
        do
        {
            int _5460 = int(_226._m21.x);
            float _5468 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9690;
            _9690 = 0;
            for (;;)
            {
                bool _5474 = _9690 < (_5460 - 1);
                bool _5482;
                if (_5474)
                {
                    _5482 = _5468 > _226._m16[_9690];
                }
                else
                {
                    _5482 = _5474;
                }
                if (_5482)
                {
                    _9690++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5468 > _226._m16[_9690])
            {
                _9746 = float3(1.0);
                _9745 = 1.0;
                break;
            }
            float _9703;
            do
            {
                float4 _5584 = _226._m14[_9690] * float4(in.m_2308 + (_3037 * _226._m18[_9690]), 1.0);
                float _5587 = _5584.x;
                bool _5588 = _5587 < 0.0;
                bool _5595;
                if (!_5588)
                {
                    _5595 = _5587 > 1.0;
                }
                else
                {
                    _5595 = _5588;
                }
                bool _5602;
                if (!_5595)
                {
                    _5602 = _5584.y < 0.0;
                }
                else
                {
                    _5602 = _5595;
                }
                bool _5609;
                if (!_5602)
                {
                    _5609 = _5584.y > 1.0;
                }
                else
                {
                    _5609 = _5602;
                }
                if (_5609)
                {
                    _9703 = 1.0;
                    break;
                }
                float2 _5622 = float2(float(_9690 & 1), float(_9690 >> 1)) * _226._m23.xy;
                float _5629 = fast::min(_5584.z, 1.0) - _226._m19[_9690];
                float2 _5648 = _226._m22.xy * 0.5;
                float2 _5653 = _5622 + (_5584.xy * _226._m23.xy);
                float4 _5666 = float4(_5622 + _5648, (_5622 + _226._m23.xy) - _5648);
                float _9702;
                do
                {
                    int _5692 = int(_226._m22.z);
                    if (_5692 <= 0)
                    {
                        _9702 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5653, _5666.xy, _5666.zw), _5629).xy, _5629);
                        break;
                    }
                    float2 _5715 = (_5653 / _226._m22.xy) + float2(0.5);
                    float2 _5716 = floor(_5715);
                    float2 _5721 = _5715 - _5716;
                    float2 _5724 = _5716 - float2(0.5);
                    bool _5728 = _5692 == 1;
                    spvUnsafeArray<float2, 3> _5676;
                    spvUnsafeArray<float2, 3> _5677;
                    if (_5728)
                    {
                        float2 _5731 = _5721 * 2.0;
                        _5676[0] = float2(3.0) - _5731;
                        _5676[1] = float2(1.0) + _5731;
                        _5677[0] = ((float2(2.0) - _5721) / _5676[0]) - float2(1.0);
                        _5677[1] = (_5721 / _5676[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5758 = _5721 * 3.0;
                        _5676[0] = float2(4.0) - _5758;
                        _5676[1] = float2(7.0);
                        _5676[2] = float2(1.0) + _5758;
                        _5677[0] = ((float2(3.0) - (_5721 * 2.0)) / _5676[0]) - float2(2.0);
                        _5677[1] = (float2(3.0) + _5721) / _5676[1];
                        _5677[2] = (_5721 / _5676[2]) + float2(2.0);
                    }
                    int _10882 = _5728 ? 2 : 3;
                    int _9692;
                    float _9695;
                    _9695 = 0.0;
                    _9692 = 0;
                    float _9701;
                    for (; _9692 < _10882; _9695 = _9701, _9692++)
                    {
                        _9701 = _9695;
                        for (int _9698 = 0; _9698 < _10882; )
                        {
                            _9701 += ((_5676[_9698].x * _5676[_9692].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5724 + float2(_5677[_9698].x, _5677[_9692].y)), _5666.xy, _5666.zw), _5629).xy, _5629));
                            _9698++;
                            continue;
                        }
                    }
                    _9702 = _9695 * (_5728 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9703 = _9702;
                break;
            } while(false);
            float3 _9740;
            float _9743;
            if (_5468 > _226._m17[_9690])
            {
                float _5522 = (_5468 - _226._m17[_9690]) / (_226._m16[_9690] - _226._m17[_9690]);
                int _5524 = _9690 + 1;
                float3 _9741;
                float _9744;
                if (_5524 < _5460)
                {
                    float _9723;
                    do
                    {
                        float4 _5871 = _226._m14[_5524] * float4(in.m_2308 + (_3037 * _226._m18[_5524]), 1.0);
                        float _5874 = _5871.x;
                        bool _5875 = _5874 < 0.0;
                        bool _5882;
                        if (!_5875)
                        {
                            _5882 = _5874 > 1.0;
                        }
                        else
                        {
                            _5882 = _5875;
                        }
                        bool _5889;
                        if (!_5882)
                        {
                            _5889 = _5871.y < 0.0;
                        }
                        else
                        {
                            _5889 = _5882;
                        }
                        bool _5896;
                        if (!_5889)
                        {
                            _5896 = _5871.y > 1.0;
                        }
                        else
                        {
                            _5896 = _5889;
                        }
                        if (_5896)
                        {
                            _9723 = 1.0;
                            break;
                        }
                        float2 _5909 = float2(float(_5524 & 1), float(_5524 >> 1)) * _226._m23.xy;
                        float _5916 = fast::min(_5871.z, 1.0) - _226._m19[_5524];
                        float2 _5935 = _226._m22.xy * 0.5;
                        float2 _5940 = _5909 + (_5871.xy * _226._m23.xy);
                        float4 _5953 = float4(_5909 + _5935, (_5909 + _226._m23.xy) - _5935);
                        float _9722;
                        do
                        {
                            int _5979 = int(_226._m22.z);
                            if (_5979 <= 0)
                            {
                                _9722 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5940, _5953.xy, _5953.zw), _5916).xy, _5916);
                                break;
                            }
                            float2 _6002 = (_5940 / _226._m22.xy) + float2(0.5);
                            float2 _6003 = floor(_6002);
                            float2 _6008 = _6002 - _6003;
                            float2 _6011 = _6003 - float2(0.5);
                            bool _6015 = _5979 == 1;
                            spvUnsafeArray<float2, 3> _5963;
                            spvUnsafeArray<float2, 3> _5964;
                            if (_6015)
                            {
                                float2 _6018 = _6008 * 2.0;
                                _5963[0] = float2(3.0) - _6018;
                                _5963[1] = float2(1.0) + _6018;
                                _5964[0] = ((float2(2.0) - _6008) / _5963[0]) - float2(1.0);
                                _5964[1] = (_6008 / _5963[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _6045 = _6008 * 3.0;
                                _5963[0] = float2(4.0) - _6045;
                                _5963[1] = float2(7.0);
                                _5963[2] = float2(1.0) + _6045;
                                _5964[0] = ((float2(3.0) - (_6008 * 2.0)) / _5963[0]) - float2(2.0);
                                _5964[1] = (float2(3.0) + _6008) / _5963[1];
                                _5964[2] = (_6008 / _5963[2]) + float2(2.0);
                            }
                            int _10884 = _6015 ? 2 : 3;
                            int _9712;
                            float _9715;
                            _9715 = 0.0;
                            _9712 = 0;
                            float _9721;
                            for (; _9712 < _10884; _9715 = _9721, _9712++)
                            {
                                _9721 = _9715;
                                for (int _9718 = 0; _9718 < _10884; )
                                {
                                    _9721 += ((_5963[_9718].x * _5963[_9712].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6011 + float2(_5964[_9718].x, _5964[_9712].y)), _5953.xy, _5953.zw), _5916).xy, _5916));
                                    _9718++;
                                    continue;
                                }
                            }
                            _9722 = _9715 * (_6015 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9723 = _9722;
                        break;
                    } while(false);
                    _9744 = mix(_9703, _9723, _5522);
                    _9741 = mix(_600[_9690], _600[_5524], float3(_5522));
                }
                else
                {
                    _9744 = mix(_9703, 1.0, _5522);
                    _9741 = _600[_9690];
                }
                _9743 = _9744;
                _9740 = _9741;
            }
            else
            {
                _9743 = _9703;
                _9740 = _600[_9690];
            }
            _9746 = select(float3(1.0), _9740, bool3(_226._m22.w > 0.5));
            _9745 = _9743;
            break;
        } while(false);
        _10411 = _9745;
        _10345 = _9779 * _9746;
    }
    else
    {
        _10411 = 1.0;
        _10345 = _9779;
    }
    float3 _3068 = _226._m5.xyz * _226._m4.w;
    bool _3072 = _1613._m6.w > 0.5;
    float _10079;
    if (_3072)
    {
        _10079 = 1.0;
    }
    else
    {
        float4 _10078;
        if (_2694)
        {
            float4 _10002;
            if (_9532.x > 0.0)
            {
                _10002 = _2623.sample(_1263, _9551, gradient2d(_9570.xy, _9570.zw)) * _9532.x;
            }
            else
            {
                _10002 = float4(0.0);
            }
            float4 _10076;
            if (_9532.y > 0.0)
            {
                _10076 = _10002 + (_2623.sample(_1263, _9595, gradient2d(_9615.xy, _9615.zw)) * _9532.y);
            }
            else
            {
                _10076 = _10002;
            }
            float4 _10077;
            if (_9532.z > 0.0)
            {
                _10077 = _10076 + (_2623.sample(_1263, _9642, gradient2d(_9664.xy, _9664.zw)) * _9532.z);
            }
            else
            {
                _10077 = _10076;
            }
            _10078 = _10077;
        }
        else
        {
            _10078 = _2623.sample(_1263, _2690);
        }
        _10079 = 1.0 + (_1613._m4.w * (_10078.x - 1.0));
    }
    float _10171;
    if (_2794)
    {
        float4 _10118;
        if (_2694)
        {
            float4 _10104;
            if (_9532.x > 0.0)
            {
                _10104 = _3105.sample(_1263, _9551, gradient2d(_9570.xy, _9570.zw)) * _9532.x;
            }
            else
            {
                _10104 = float4(0.0);
            }
            float4 _10116;
            if (_9532.y > 0.0)
            {
                _10116 = _10104 + (_3105.sample(_1263, _9595, gradient2d(_9615.xy, _9615.zw)) * _9532.y);
            }
            else
            {
                _10116 = _10104;
            }
            float4 _10117;
            if (_9532.z > 0.0)
            {
                _10117 = _10116 + (_3105.sample(_1263, _9642, gradient2d(_9664.xy, _9664.zw)) * _9532.z);
            }
            else
            {
                _10117 = _10116;
            }
            _10118 = _10117;
        }
        else
        {
            _10118 = _3105.sample(_1263, _2690);
        }
        _10171 = (1.0 + (_1613._m4.w * (_10118.x - 1.0))) * _10132.w;
    }
    else
    {
        _10171 = _10079;
    }
    float _3124 = abs(in.m_1689.w);
    float _10513;
    if (_3124 > 0.0)
    {
        _10513 = _10171 * fast::min(_3124, 1.0);
    }
    else
    {
        _10513 = _10171;
    }
    float3 _10671;
    if (!_2989)
    {
        float _3140 = dot(_10364, _3019);
        float3 _10663;
        if (_226._m29.x > 0.5)
        {
            float _6318 = (_226._m29.z * _10364.x) - (_226._m29.w * _10364.z);
            float _6331 = (_226._m29.w * _10364.x) + (_226._m29.z * _10364.z);
            float _6349 = 1.09254801273345947265625 * _6318;
            spvUnsafeArray<float, 9> _9142 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10364.y, 0.48860299587249755859375 * _6331, 0.48860299587249755859375 * _6318, _6349 * _10364.y, (1.09254801273345947265625 * _10364.y) * _6331, 0.3153919875621795654296875 * (((3.0 * _6331) * _6331) - 1.0), _6349 * _6331, 0.546274006366729736328125 * ((_6318 * _6318) - (_10364.y * _10364.y)) });
            spvUnsafeArray<float, 9> _6263 = _9142;
            float3 _10662;
            _10662 = float3(0.0);
            for (int _10661 = 0; _10661 < 9; )
            {
                _10662 += (_1261.read(uint2((int2(496, 256) + int2(_10661, 0))), 0).xyz * _6263[_10661]);
                _10661++;
                continue;
            }
            _10663 = fast::max(_10662, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10663 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10364.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3190 = (_10345 * ((_10663 * _10513) + ((_3068 * fast::max(_3140, 0.0)) * _10411))) + ((_3068 * ((powr(fast::max(dot(_10364, _3031), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3140))) * _10411);
        float3 _10672;
        if (_226._m13.w > 0.5)
        {
            float2 _6434 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6462 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6434.y) * _226._m13.x) + _6434.x);
            uint _6464 = _6462 >> uint(2);
            uint _6466 = _6462 & 3u;
            uint _6470 = _2438._m0[_6464][_6466] & 65535u;
            uint _6472 = _2438._m0[_6464][_6466] >> uint(16);
            float3 _10673;
            _10673 = _3190;
            float3 _3271;
            spvUnsafeArray<float2, 3> _6880;
            spvUnsafeArray<float2, 3> _6881;
            spvUnsafeArray<float2, 3> _7093;
            spvUnsafeArray<float2, 3> _7094;
            for (uint _10670 = _6470; _10670 < (_6470 + _6472); _10673 = _3271, _10670++)
            {
                uint _6478 = _10670 / 3u;
                uint _6491 = (_2459._m0[_6478 >> uint(2)][_6478 & 3u] >> ((_10670 - (_6478 * 3u)) * 10u)) & 1023u;
                float3 _6508 = _2301._m0[_6491].xyz - in.m_2308;
                float _6511 = dot(_6508, _6508);
                float _6515 = _6511 * _2301._m0[_6491].w;
                float _6520 = fast::clamp(1.0 - (_6515 * _6515), 0.0, 1.0);
                float3 _6525 = _6508 * rsqrt(fast::max(_6511, 9.9999999392252902907785028219223e-09));
                float _6543 = fast::clamp((dot(-_6525, _2343._m0[_6491].xyz) * _2335._m0[_6491].w) + _2343._m0[_6491].w, 0.0, 1.0);
                float3 _6556 = _2335._m0[_6491].xyz * ((((_6520 * _6520) * _6543) * _6543) / fast::max(_6511, 9.9999997473787516355514526367188e-05));
                float3 _10799;
                if (_3042)
                {
                    float _10745;
                    do
                    {
                        uint _6592 = uint(_226._m21.z);
                        if (_6491 < _6592)
                        {
                            float _6614 = _226._m26[_6491].z * fast::max((_226._m15[_6491] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6638 = _226._m15[_6491] * float4((in.m_2308 + (_3037 * (_6614 * _226._m25.x))) + (_6525 * (_6614 * _226._m25.y)), 1.0);
                            float _6640 = _6638.w;
                            if (_6640 <= 0.0)
                            {
                                _10745 = 1.0;
                                break;
                            }
                            float3 _6649 = _6638.xyz / float3(_6640);
                            float _6651 = _6649.x;
                            bool _6652 = _6651 < 0.0;
                            bool _6659;
                            if (!_6652)
                            {
                                _6659 = _6651 > 1.0;
                            }
                            else
                            {
                                _6659 = _6652;
                            }
                            bool _6666;
                            if (!_6659)
                            {
                                _6666 = _6649.y < 0.0;
                            }
                            else
                            {
                                _6666 = _6659;
                            }
                            bool _6673;
                            if (!_6666)
                            {
                                _6673 = _6649.y > 1.0;
                            }
                            else
                            {
                                _6673 = _6666;
                            }
                            bool _6680;
                            if (!_6673)
                            {
                                _6680 = _6649.z > 1.0;
                            }
                            else
                            {
                                _6680 = _6673;
                            }
                            if (_6680)
                            {
                                _10745 = 1.0;
                                break;
                            }
                            float _6686 = _6649.z;
                            float2 _6852 = _226._m22.xy * 0.5;
                            float2 _6857 = _226._m26[_6491].xy + (_6649.xy * _226._m23.zw);
                            float4 _6870 = float4(_226._m26[_6491].xy + _6852, (_226._m26[_6491].xy + _226._m23.zw) - _6852);
                            float _10744;
                            do
                            {
                                int _6896 = int(_226._m22.z);
                                if (_6896 <= 0)
                                {
                                    float2 _6906 = fast::clamp(_6857, _6870.xy, _6870.zw);
                                    _10744 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6906, _6686).xy, _6686);
                                    break;
                                }
                                float2 _6919 = (_6857 / _226._m22.xy) + float2(0.5);
                                float2 _6920 = floor(_6919);
                                float2 _6925 = _6919 - _6920;
                                float2 _6928 = _6920 - float2(0.5);
                                bool _6932 = _6896 == 1;
                                if (_6932)
                                {
                                    float2 _6935 = _6925 * 2.0;
                                    _6880[0] = float2(3.0) - _6935;
                                    _6880[1] = float2(1.0) + _6935;
                                    _6881[0] = ((float2(2.0) - _6925) / _6880[0]) - float2(1.0);
                                    _6881[1] = (_6925 / _6880[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6962 = _6925 * 3.0;
                                    _6880[0] = float2(4.0) - _6962;
                                    _6880[1] = float2(7.0);
                                    _6880[2] = float2(1.0) + _6962;
                                    _6881[0] = ((float2(3.0) - (_6925 * 2.0)) / _6880[0]) - float2(2.0);
                                    _6881[1] = (float2(3.0) + _6925) / _6880[1];
                                    _6881[2] = (_6925 / _6880[2]) + float2(2.0);
                                }
                                int _10888 = _6932 ? 2 : 3;
                                int _10734;
                                float _10737;
                                _10737 = 0.0;
                                _10734 = 0;
                                float _10743;
                                for (; _10734 < _10888; _10737 = _10743, _10734++)
                                {
                                    _10743 = _10737;
                                    for (int _10740 = 0; _10740 < _10888; )
                                    {
                                        _10743 += ((_6880[_10740].x * _6880[_10734].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6928 + float2(_6881[_10740].x, _6881[_10734].y)), _6870.xy, _6870.zw), _6686).xy, _6686));
                                        _10740++;
                                        continue;
                                    }
                                }
                                _10744 = _10737 * (_6932 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10745 = _10744;
                            break;
                        }
                        uint _6696 = _6491 - _6592;
                        if (_6696 >= uint(_226._m21.w))
                        {
                            _10745 = 1.0;
                            break;
                        }
                        float _6717 = _226._m27[_6696].w * length(in.m_2308 - _226._m27[_6696].xyz);
                        float3 _6735 = ((in.m_2308 + (_3037 * (_6717 * _226._m25.x))) + (_6525 * (_6717 * _226._m25.y))) - _226._m27[_6696].xyz;
                        float3 _6737 = abs(_6735);
                        float _6739 = _6737.x;
                        float _6741 = _6737.y;
                        bool _6742 = _6739 >= _6741;
                        bool _6750;
                        if (_6742)
                        {
                            _6750 = _6739 >= _6737.z;
                        }
                        else
                        {
                            _6750 = _6742;
                        }
                        float _10719;
                        int _10721;
                        if (_6750)
                        {
                            _10721 = (_6735.x > 0.0) ? 0 : 1;
                            _10719 = _6739;
                        }
                        else
                        {
                            float _6762 = _6737.z;
                            bool _6763 = _6741 >= _6762;
                            int _10722;
                            if (_6763)
                            {
                                _10722 = (_6735.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10722 = (_6735.z > 0.0) ? 4 : 5;
                            }
                            _10721 = _10722;
                            _10719 = _6763 ? _6741 : _6762;
                        }
                        if (_10719 <= 0.0)
                        {
                            _10745 = 1.0;
                            break;
                        }
                        float2 _6800 = float2(dot(_6735, _904[_10721]), dot(_6735, _913[_10721])) / float2(_10719 * _226._m24.z);
                        float _6807 = _226._m28[_6696].z + (_226._m28[_6696].w / _10719);
                        if (_6807 > 1.0)
                        {
                            _10745 = 1.0;
                            break;
                        }
                        float2 _6825 = _226._m28[_6696].xy + (float2(float(spvSMod(_10721, 3)), float(_10721 / 3)) * _226._m24.xy);
                        float2 _7065 = _226._m22.xy * 0.5;
                        float2 _7070 = _6825 + (float2(0.5 + (0.5 * _6800.x), 0.5 - (0.5 * _6800.y)) * _226._m24.xy);
                        float4 _7083 = float4(_6825 + _7065, (_6825 + _226._m24.xy) - _7065);
                        float _10733;
                        do
                        {
                            int _7109 = int(_226._m22.z);
                            if (_7109 <= 0)
                            {
                                _10733 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_7070, _7083.xy, _7083.zw), _6807).xy, _6807);
                                break;
                            }
                            float2 _7132 = (_7070 / _226._m22.xy) + float2(0.5);
                            float2 _7133 = floor(_7132);
                            float2 _7138 = _7132 - _7133;
                            float2 _7141 = _7133 - float2(0.5);
                            bool _7145 = _7109 == 1;
                            if (_7145)
                            {
                                float2 _7148 = _7138 * 2.0;
                                _7093[0] = float2(3.0) - _7148;
                                _7093[1] = float2(1.0) + _7148;
                                _7094[0] = ((float2(2.0) - _7138) / _7093[0]) - float2(1.0);
                                _7094[1] = (_7138 / _7093[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7175 = _7138 * 3.0;
                                _7093[0] = float2(4.0) - _7175;
                                _7093[1] = float2(7.0);
                                _7093[2] = float2(1.0) + _7175;
                                _7094[0] = ((float2(3.0) - (_7138 * 2.0)) / _7093[0]) - float2(2.0);
                                _7094[1] = (float2(3.0) + _7138) / _7093[1];
                                _7094[2] = (_7138 / _7093[2]) + float2(2.0);
                            }
                            int _10891 = _7145 ? 2 : 3;
                            int _10723;
                            float _10726;
                            _10726 = 0.0;
                            _10723 = 0;
                            float _10732;
                            for (; _10723 < _10891; _10726 = _10732, _10723++)
                            {
                                _10732 = _10726;
                                for (int _10729 = 0; _10729 < _10891; )
                                {
                                    _10732 += ((_7093[_10729].x * _7093[_10723].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_7141 + float2(_7094[_10729].x, _7094[_10723].y)), _7083.xy, _7083.zw), _6807).xy, _6807));
                                    _10729++;
                                    continue;
                                }
                            }
                            _10733 = _10726 * (_7145 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10745 = _10733;
                        break;
                    } while(false);
                    _10799 = _6556 * _10745;
                }
                else
                {
                    _10799 = _6556;
                }
                float _3242 = dot(_10364, _6525);
                _3271 = _10673 + (((_10345 * fast::max(_3242, 0.0)) * _10799) + (_10799 * ((powr(fast::max(dot(_10364, fast::normalize(_6525 + _3026)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3242))));
            }
            _10672 = _10673;
        }
        else
        {
            _10672 = _3190;
        }
        _10671 = _10672;
    }
    else
    {
        float4 _10217;
        if (_2694)
        {
            float4 _10201;
            if (_9532.x > 0.0)
            {
                _10201 = _3105.sample(_1263, _9551, gradient2d(_9570.xy, _9570.zw)) * _9532.x;
            }
            else
            {
                _10201 = float4(0.0);
            }
            float4 _10215;
            if (_9532.y > 0.0)
            {
                _10215 = _10201 + (_3105.sample(_1263, _9595, gradient2d(_9615.xy, _9615.zw)) * _9532.y);
            }
            else
            {
                _10215 = _10201;
            }
            float4 _10216;
            if (_9532.z > 0.0)
            {
                _10216 = _10215 + (_3105.sample(_1263, _9642, gradient2d(_9664.xy, _9664.zw)) * _9532.z);
            }
            else
            {
                _10216 = _10215;
            }
            _10217 = _10216;
        }
        else
        {
            _10217 = _3105.sample(_1263, _2690);
        }
        float _3298 = fast::clamp((_1613._m4.x * _10217.z) * in.m_3294.y, 0.0, 1.0);
        float _3309 = fast::clamp((_1613._m4.y * _10217.y) * in.m_3294.x, 0.04500000178813934326171875, 1.0);
        float _10336;
        float _10354;
        if (_10234 > 0.0)
        {
            _10354 = mix(_3298, _10293.y, _10234);
            _10336 = mix(_3309, fast::max(_10293.x, 0.04500000178813934326171875), _10234);
        }
        else
        {
            _10354 = _3298;
            _10336 = _3309;
        }
        float _3328 = _10336 * _10336;
        float3 _3333 = _10345 * (1.0 - _10354);
        float3 _3339 = mix(float3(0.039999999105930328369140625), _10345, float3(_10354));
        bool _3343 = _9684 > 0.0;
        float3 _10395;
        if (_3343)
        {
            float3 _3348 = dfdx(in.m_2308);
            float3 _3350 = dfdy(in.m_2308);
            float3 _3351 = cross(_3348, _3350);
            float3 _10396;
            if (dot(_3351, _3351) > 9.9999996826552253889678874634872e-21)
            {
                _10396 = fast::normalize((fast::normalize(_3351) * ((dot(_3351, _3026) < 0.0) ? (-1.0) : 1.0)) + (_10364 - _2790));
            }
            else
            {
                _10396 = _10364;
            }
            _10395 = _10396;
        }
        else
        {
            _10395 = _10364;
        }
        float _3377 = fast::max(dot(_10395, _3026), 9.9999997473787516355514526367188e-05);
        float _3386 = dot(_10395, _3019);
        float _3387 = fast::clamp(_3386, 0.0, 1.0);
        float _3392 = fast::clamp(dot(_10395, _3031), 0.0, 1.0);
        float _3397 = fast::clamp(dot(_3026, _3031), 0.0, 1.0);
        float _10399;
        float _10400;
        if (_3343)
        {
            _10400 = fast::max(_3377, 0.5);
            _10399 = fast::max(_3397, 0.5);
        }
        else
        {
            _10400 = _3377;
            _10399 = _3397;
        }
        float3 _7338 = float3(1.0) - _3339;
        float3 _7341 = _3339 + (_7338 * powr(1.0 - _10399, 5.0));
        float _7348 = _3328 * _3328;
        float _7353 = _7348 - 1.0;
        float _7355 = ((_3392 * _3392) * _7353) + 1.0;
        float _7375 = 1.0 - _7348;
        float _7379 = sqrt(((_10400 * _10400) * _7375) + _7348);
        float3 _3443 = (((((float3(1.0) - _7341) * _3333) * fast::clamp(dot(_10364, _3019), 0.0, 1.0)) + (((_7341 * ((_7348 / ((3.1415927410125732421875 * _7355) * _7355)) * (0.5 / fast::max((_3387 * _7379) + (_10400 * sqrt(((_3387 * _3387) * _7375) + _7348)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3387)) * _3068) * _10411;
        float3 _10527;
        if (_3343)
        {
            _10527 = _3443 + (((((_3333 * _3068) * _10411) * _9684) * fast::clamp(-_3386, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3026, _3019), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10527 = _3443;
        }
        float3 _10449;
        float2 _10473;
        float3 _10485;
        if (_226._m29.x > 0.5)
        {
            float4 _7412 = _1367.sample(_1369, (((float2(_10400, _10336) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7471 = (_226._m29.z * _10364.x) - (_226._m29.w * _10364.z);
            float _7484 = (_226._m29.w * _10364.x) + (_226._m29.z * _10364.z);
            float _7502 = 1.09254801273345947265625 * _7471;
            spvUnsafeArray<float, 9> _9123 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10364.y, 0.48860299587249755859375 * _7484, 0.48860299587249755859375 * _7471, _7502 * _10364.y, (1.09254801273345947265625 * _10364.y) * _7484, 0.3153919875621795654296875 * (((3.0 * _7484) * _7484) - 1.0), _7502 * _7484, 0.546274006366729736328125 * ((_7471 * _7471) - (_10364.y * _10364.y)) });
            spvUnsafeArray<float, 9> _7416 = _9123;
            float3 _10431;
            _10431 = float3(0.0);
            for (int _10430 = 0; _10430 < 9; )
            {
                _10431 += (_1261.read(uint2((int2(496, 256) + int2(_10430, 0))), 0).xyz * _7416[_10430]);
                _10430++;
                continue;
            }
            float3 _3495 = reflect(-_3026, _10395);
            float _7597 = _3495.x;
            float _7602 = _3495.z;
            float2 _7634 = float2((precise::atan2((_226._m29.z * _7597) - (_226._m29.w * _7602), -((_226._m29.w * _7597) + (_226._m29.z * _7602))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3495.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7566 = _10336 * 5.0;
            int _7569 = min(int(_7566), 4);
            float2 _7655 = (_7634 * float2(_1323[_7569].zw)) - float2(0.5);
            float2 _7657 = floor(_7655);
            float2 _7660 = _7655 - _7657;
            int _7663 = int(_7657.x);
            int _7666 = int(_7657.y);
            int _10434;
            if (_7663 < 0)
            {
                _10434 = _7663 + _1323[_7569].z;
            }
            else
            {
                _10434 = _7663;
            }
            int _10435;
            if (_10434 >= _1323[_7569].z)
            {
                _10435 = _10434 - _1323[_7569].z;
            }
            else
            {
                _10435 = _10434;
            }
            int _7686 = _10435 + 1;
            int _10892 = (_7686 == _1323[_7569].z) ? 0 : _7686;
            int _7701 = min((_7666 + 1), (_1323[_7569].w - 1));
            int _7703 = max(_7666, 0);
            float3 _7756 = float3(_7660.x);
            int _7576 = _7569 + 1;
            float2 _7788 = (_7634 * float2(_1323[_7576].zw)) - float2(0.5);
            float2 _7790 = floor(_7788);
            float2 _7793 = _7788 - _7790;
            int _7796 = int(_7790.x);
            int _7799 = int(_7790.y);
            int _10441;
            if (_7796 < 0)
            {
                _10441 = _7796 + _1323[_7576].z;
            }
            else
            {
                _10441 = _7796;
            }
            int _10442;
            if (_10441 >= _1323[_7576].z)
            {
                _10442 = _10441 - _1323[_7576].z;
            }
            else
            {
                _10442 = _10441;
            }
            int _7819 = _10442 + 1;
            int _10893 = (_7819 == _1323[_7576].z) ? 0 : _7819;
            int _7834 = min((_7799 + 1), (_1323[_7576].w - 1));
            int _7836 = max(_7799, 0);
            float3 _7889 = float3(_7793.x);
            float3 _7591 = mix(mix(mix(_1261.read(uint2((_1323[_7569].xy + int2(_10435, _7703))), 0).xyz, _1261.read(uint2((_1323[_7569].xy + int2(_10892, _7703))), 0).xyz, _7756), mix(_1261.read(uint2((_1323[_7569].xy + int2(_10435, _7701))), 0).xyz, _1261.read(uint2((_1323[_7569].xy + int2(_10892, _7701))), 0).xyz, _7756), float3(_7660.y)), mix(mix(_1261.read(uint2((_1323[_7576].xy + int2(_10442, _7836))), 0).xyz, _1261.read(uint2((_1323[_7576].xy + int2(_10893, _7836))), 0).xyz, _7889), mix(_1261.read(uint2((_1323[_7576].xy + int2(_10442, _7834))), 0).xyz, _1261.read(uint2((_1323[_7576].xy + int2(_10893, _7834))), 0).xyz, _7889), float3(_7793.y)), float3(_7566 - float(_7569))) * _226._m29.y;
            _10485 = fast::max(_10431, float3(0.0)) * _226._m29.y;
            _10473 = _7412.xy;
            _10449 = _7591;
        }
        else
        {
            float4 _7907 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10336) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7909 = _7907.x;
            float3 _7944 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10364.y * 0.5) + 0.5)) * _226._m8.w;
            _10485 = _7944;
            _10473 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7909 * _7909, exp2((-9.27999973297119140625) * _10400)) * _7909) + _7907.y)) + _7907.zw;
            _10449 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_3026, _10395).y * 0.5) + 0.5)) * _226._m8.w, _7944, float3(_10336));
        }
        bool _3527;
        if (_3072)
        {
            _3527 = _226._m33.z > 0.5;
        }
        else
        {
            _3527 = _3072;
        }
        float3 _10494;
        if (_3527)
        {
            float3 _10470;
            do
            {
                float _8023 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3037, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10336));
                if (_8023 <= 0.0)
                {
                    _10470 = _10449;
                    break;
                }
                float4 _8048 = _226._m30 * float4(in.m_2308 + ((_10364 - (_226._m31.xyz * dot(_10364, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _8061 = ((float2(_8048.x, -_8048.y) / float2(_8048.w)) * 0.5) + float2(0.5);
                float _8065 = _226._m32.z * _10336;
                float3 _10468;
                float _10469;
                _10469 = 0.0;
                _10468 = float3(0.0);
                for (int _10467 = 0; _10467 < 12; )
                {
                    float _8072 = float(_10467);
                    float _8080 = _8072 * 2.3999631404876708984375;
                    float2 _8092 = _8061 + (float2(cos(_8080) * _226._m33.y, sin(_8080)) * (sqrt((_8072 + 0.5) * 0.083333335816860198974609375) * _8065));
                    float2 _8097 = fast::min(_8092, float2(1.0) - _8092);
                    float _8103 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_8097.x, _8097.y));
                    float4 _8111 = _2623.sample(_1263, fast::clamp(_8092, float2(0.0), float2(1.0)), level(0.0));
                    float3 _8113 = _8111.xyz;
                    _10469 += (_8111.w * _8103);
                    _10468 += ((_8113 / (float3(1.0) - fast::min(_8113, float3(0.99500000476837158203125)))) * _8103);
                    _10467++;
                    continue;
                }
                _10470 = mix(_10449, (_10468 * float3(0.083333335816860198974609375)) + (_10449 * (1.0 - (_10469 * 0.083333335816860198974609375))), float3(_8023));
                break;
            } while(false);
            _10494 = _10470;
        }
        else
        {
            _10494 = _10449;
        }
        float3 _3547 = (_3339 * _10473.x) + float3(_10473.y);
        float3 _3563 = _10527 + (((((float3(1.0) - _3547) * _3333) * _10485) + (_3547 * _10494)) * _10513);
        float3 _10674;
        if (_226._m13.w > 0.5)
        {
            float2 _8177 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8205 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8177.y) * _226._m13.x) + _8177.x);
            uint _8207 = _8205 >> uint(2);
            uint _8209 = _8205 & 3u;
            uint _8213 = _2438._m0[_8207][_8209] & 65535u;
            uint _8215 = _2438._m0[_8207][_8209] >> uint(16);
            float3 _10627;
            _10627 = _3563;
            float3 _3663;
            spvUnsafeArray<float2, 3> _8623;
            spvUnsafeArray<float2, 3> _8624;
            spvUnsafeArray<float2, 3> _8836;
            spvUnsafeArray<float2, 3> _8837;
            for (uint _10530 = _8213; _10530 < (_8213 + _8215); _10627 = _3663, _10530++)
            {
                uint _8221 = _10530 / 3u;
                uint _8234 = (_2459._m0[_8221 >> uint(2)][_8221 & 3u] >> ((_10530 - (_8221 * 3u)) * 10u)) & 1023u;
                float3 _8251 = _2301._m0[_8234].xyz - in.m_2308;
                float _8254 = dot(_8251, _8251);
                float _8258 = _8254 * _2301._m0[_8234].w;
                float _8263 = fast::clamp(1.0 - (_8258 * _8258), 0.0, 1.0);
                float3 _8268 = _8251 * rsqrt(fast::max(_8254, 9.9999999392252902907785028219223e-09));
                float _8286 = fast::clamp((dot(-_8268, _2343._m0[_8234].xyz) * _2335._m0[_8234].w) + _2343._m0[_8234].w, 0.0, 1.0);
                float3 _8299 = _2335._m0[_8234].xyz * ((((_8263 * _8263) * _8286) * _8286) / fast::max(_8254, 9.9999997473787516355514526367188e-05));
                float3 _10625;
                if (_3042)
                {
                    float _10557;
                    do
                    {
                        uint _8335 = uint(_226._m21.z);
                        if (_8234 < _8335)
                        {
                            float _8357 = _226._m26[_8234].z * fast::max((_226._m15[_8234] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8381 = _226._m15[_8234] * float4((in.m_2308 + (_3037 * (_8357 * _226._m25.x))) + (_8268 * (_8357 * _226._m25.y)), 1.0);
                            float _8383 = _8381.w;
                            if (_8383 <= 0.0)
                            {
                                _10557 = 1.0;
                                break;
                            }
                            float3 _8392 = _8381.xyz / float3(_8383);
                            float _8394 = _8392.x;
                            bool _8395 = _8394 < 0.0;
                            bool _8402;
                            if (!_8395)
                            {
                                _8402 = _8394 > 1.0;
                            }
                            else
                            {
                                _8402 = _8395;
                            }
                            bool _8409;
                            if (!_8402)
                            {
                                _8409 = _8392.y < 0.0;
                            }
                            else
                            {
                                _8409 = _8402;
                            }
                            bool _8416;
                            if (!_8409)
                            {
                                _8416 = _8392.y > 1.0;
                            }
                            else
                            {
                                _8416 = _8409;
                            }
                            bool _8423;
                            if (!_8416)
                            {
                                _8423 = _8392.z > 1.0;
                            }
                            else
                            {
                                _8423 = _8416;
                            }
                            if (_8423)
                            {
                                _10557 = 1.0;
                                break;
                            }
                            float _8429 = _8392.z;
                            float2 _8595 = _226._m22.xy * 0.5;
                            float2 _8600 = _226._m26[_8234].xy + (_8392.xy * _226._m23.zw);
                            float4 _8613 = float4(_226._m26[_8234].xy + _8595, (_226._m26[_8234].xy + _226._m23.zw) - _8595);
                            float _10556;
                            do
                            {
                                int _8639 = int(_226._m22.z);
                                if (_8639 <= 0)
                                {
                                    float2 _8649 = fast::clamp(_8600, _8613.xy, _8613.zw);
                                    _10556 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8649, _8429).xy, _8429);
                                    break;
                                }
                                float2 _8662 = (_8600 / _226._m22.xy) + float2(0.5);
                                float2 _8663 = floor(_8662);
                                float2 _8668 = _8662 - _8663;
                                float2 _8671 = _8663 - float2(0.5);
                                bool _8675 = _8639 == 1;
                                if (_8675)
                                {
                                    float2 _8678 = _8668 * 2.0;
                                    _8623[0] = float2(3.0) - _8678;
                                    _8623[1] = float2(1.0) + _8678;
                                    _8624[0] = ((float2(2.0) - _8668) / _8623[0]) - float2(1.0);
                                    _8624[1] = (_8668 / _8623[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8705 = _8668 * 3.0;
                                    _8623[0] = float2(4.0) - _8705;
                                    _8623[1] = float2(7.0);
                                    _8623[2] = float2(1.0) + _8705;
                                    _8624[0] = ((float2(3.0) - (_8668 * 2.0)) / _8623[0]) - float2(2.0);
                                    _8624[1] = (float2(3.0) + _8668) / _8623[1];
                                    _8624[2] = (_8668 / _8623[2]) + float2(2.0);
                                }
                                int _10895 = _8675 ? 2 : 3;
                                int _10546;
                                float _10549;
                                _10549 = 0.0;
                                _10546 = 0;
                                float _10555;
                                for (; _10546 < _10895; _10549 = _10555, _10546++)
                                {
                                    _10555 = _10549;
                                    for (int _10552 = 0; _10552 < _10895; )
                                    {
                                        _10555 += ((_8623[_10552].x * _8623[_10546].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8671 + float2(_8624[_10552].x, _8624[_10546].y)), _8613.xy, _8613.zw), _8429).xy, _8429));
                                        _10552++;
                                        continue;
                                    }
                                }
                                _10556 = _10549 * (_8675 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10557 = _10556;
                            break;
                        }
                        uint _8439 = _8234 - _8335;
                        if (_8439 >= uint(_226._m21.w))
                        {
                            _10557 = 1.0;
                            break;
                        }
                        float _8460 = _226._m27[_8439].w * length(in.m_2308 - _226._m27[_8439].xyz);
                        float3 _8478 = ((in.m_2308 + (_3037 * (_8460 * _226._m25.x))) + (_8268 * (_8460 * _226._m25.y))) - _226._m27[_8439].xyz;
                        float3 _8480 = abs(_8478);
                        float _8482 = _8480.x;
                        float _8484 = _8480.y;
                        bool _8485 = _8482 >= _8484;
                        bool _8493;
                        if (_8485)
                        {
                            _8493 = _8482 >= _8480.z;
                        }
                        else
                        {
                            _8493 = _8485;
                        }
                        float _10531;
                        int _10533;
                        if (_8493)
                        {
                            _10533 = (_8478.x > 0.0) ? 0 : 1;
                            _10531 = _8482;
                        }
                        else
                        {
                            float _8505 = _8480.z;
                            bool _8506 = _8484 >= _8505;
                            int _10534;
                            if (_8506)
                            {
                                _10534 = (_8478.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10534 = (_8478.z > 0.0) ? 4 : 5;
                            }
                            _10533 = _10534;
                            _10531 = _8506 ? _8484 : _8505;
                        }
                        if (_10531 <= 0.0)
                        {
                            _10557 = 1.0;
                            break;
                        }
                        float2 _8543 = float2(dot(_8478, _904[_10533]), dot(_8478, _913[_10533])) / float2(_10531 * _226._m24.z);
                        float _8550 = _226._m28[_8439].z + (_226._m28[_8439].w / _10531);
                        if (_8550 > 1.0)
                        {
                            _10557 = 1.0;
                            break;
                        }
                        float2 _8568 = _226._m28[_8439].xy + (float2(float(spvSMod(_10533, 3)), float(_10533 / 3)) * _226._m24.xy);
                        float2 _8808 = _226._m22.xy * 0.5;
                        float2 _8813 = _8568 + (float2(0.5 + (0.5 * _8543.x), 0.5 - (0.5 * _8543.y)) * _226._m24.xy);
                        float4 _8826 = float4(_8568 + _8808, (_8568 + _226._m24.xy) - _8808);
                        float _10545;
                        do
                        {
                            int _8852 = int(_226._m22.z);
                            if (_8852 <= 0)
                            {
                                _10545 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8813, _8826.xy, _8826.zw), _8550).xy, _8550);
                                break;
                            }
                            float2 _8875 = (_8813 / _226._m22.xy) + float2(0.5);
                            float2 _8876 = floor(_8875);
                            float2 _8881 = _8875 - _8876;
                            float2 _8884 = _8876 - float2(0.5);
                            bool _8888 = _8852 == 1;
                            if (_8888)
                            {
                                float2 _8891 = _8881 * 2.0;
                                _8836[0] = float2(3.0) - _8891;
                                _8836[1] = float2(1.0) + _8891;
                                _8837[0] = ((float2(2.0) - _8881) / _8836[0]) - float2(1.0);
                                _8837[1] = (_8881 / _8836[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8918 = _8881 * 3.0;
                                _8836[0] = float2(4.0) - _8918;
                                _8836[1] = float2(7.0);
                                _8836[2] = float2(1.0) + _8918;
                                _8837[0] = ((float2(3.0) - (_8881 * 2.0)) / _8836[0]) - float2(2.0);
                                _8837[1] = (float2(3.0) + _8881) / _8836[1];
                                _8837[2] = (_8881 / _8836[2]) + float2(2.0);
                            }
                            int _10898 = _8888 ? 2 : 3;
                            int _10535;
                            float _10538;
                            _10538 = 0.0;
                            _10535 = 0;
                            float _10544;
                            for (; _10535 < _10898; _10538 = _10544, _10535++)
                            {
                                _10544 = _10538;
                                for (int _10541 = 0; _10541 < _10898; )
                                {
                                    _10544 += ((_8836[_10541].x * _8836[_10535].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8884 + float2(_8837[_10541].x, _8837[_10535].y)), _8826.xy, _8826.zw), _8550).xy, _8550));
                                    _10541++;
                                    continue;
                                }
                            }
                            _10545 = _10538 * (_8888 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10557 = _10545;
                        break;
                    } while(false);
                    _10625 = _8299 * _10557;
                }
                else
                {
                    _10625 = _8299;
                }
                float3 _3615 = fast::normalize(_8268 + _3026);
                float _3620 = fast::clamp(dot(_10364, _8268), 0.0, 1.0);
                float _3625 = fast::clamp(dot(_10364, _3615), 0.0, 1.0);
                float3 _9023 = _3339 + (_7338 * powr(1.0 - fast::clamp(dot(_3026, _3615), 0.0, 1.0), 5.0));
                float _9037 = ((_3625 * _3625) * _7353) + 1.0;
                _3663 = _10627 + (((((float3(1.0) - _9023) * _3333) + ((_9023 * ((_7348 / ((3.1415927410125732421875 * _9037) * _9037)) * (0.5 / fast::max((_3620 * _7379) + (_10400 * sqrt(((_3620 * _3620) * _7375) + _7348)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3620) * _10625);
            }
            _10674 = _10627;
        }
        else
        {
            _10674 = _3563;
        }
        _10671 = _10674;
    }
    float4 _3680 = _3675.sample(_1263, _2690);
    float _3701 = -length(_3025);
    float _10716;
    if (_226._m9.w != 0.0)
    {
        float _3725 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10713;
        if (abs(_3725) < 9.9999997473787516355514526367188e-05)
        {
            _10713 = 1.0 - (0.5 * _3725);
        }
        else
        {
            _10713 = (1.0 - exp(fast::min(-_3725, 60.0))) / _3725;
        }
        _10716 = 1.0 - exp((_3701 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10713);
    }
    else
    {
        _10716 = 1.0 - exp(_3701 * _226._m7.w);
    }
    float3 _3776 = mix(mix(_10671, _10345, float3(_1613._m1.y)) + (((_1613._m5.xyz * _3680.xyz) * (float3(1.0) + in.m_3039.yzw)) * in.m_3294.z), _226._m7.xyz, float3(_10716));
    float3 _10717;
    if (_226._m33.w > 0.5)
    {
        _10717 = _3776 / (float3(1.0) + _3776);
    }
    else
    {
        _10717 = _3776;
    }
    out.m_3788 = float4(_10717, ((in.m_2709.w * _1613._m0.w) * _9494.w) * in.m_2729.w);
    float2 _10718;
    do
    {
        if (in.m_3798.w <= 0.0)
        {
            _10718 = float2(0.0);
            break;
        }
        _10718 = ((in.m_3798.xy / float2(in.m_3798.w)) - (in.m_3797.xy / float2(in.m_3797.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3796 = _10718;
    return out;
}

