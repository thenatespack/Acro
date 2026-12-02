// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 22dbb4b83c2d1d6b
// glsl-fnv1a64: 8ca1a5e24f97303a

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

constant float3 _9506 = {};
constant float2 _9544 = {};
constant float4 _9559 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3769 [[color(0)]];
    float2 m_3777 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_3030 [[user(locn5)]];
    float4 m_3778 [[user(locn6)]];
    float4 m_3779 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3096 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3659 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9475;
    float3 _9493;
    float3 _9513;
    float2 _9532;
    float4 _9551;
    float2 _9576;
    float4 _9596;
    float2 _9623;
    float4 _9645;
    if (_2694)
    {
        float3 _3891 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3897 = fast::max(abs(_3891) - float3(0.5), float3(0.0));
        float3 _3900 = _3897 * _3897;
        float3 _3912 = _3900 / float3(fast::max((_3900.x + _3900.y) + _3900.z, 9.9999999392252902907785028219223e-09));
        float3 _3915 = in.m_1718 * _1613._m7.x;
        float3 _3917 = dfdx(in.m_1718);
        float3 _3919 = _3917 * _1613._m7.x;
        float3 _3921 = dfdy(in.m_1718);
        float3 _3923 = _3921 * _1613._m7.x;
        bool _3982 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9463;
        if (_3982)
        {
            _9463 = _3915.yz;
        }
        else
        {
            _9463 = float2(_3915.z, -_3915.y);
        }
        float2 _3931 = _9463 + _1613._m7.zw;
        bool _3999 = _1613._m7.y > 1.5;
        float2 _9464;
        if (_3999)
        {
            _9464 = _3915.zx;
        }
        else
        {
            _9464 = _3915.xz;
        }
        float2 _3936 = _9464 + _1613._m7.zw;
        float2 _9465;
        if (_3982)
        {
            _9465 = _3915.yx;
        }
        else
        {
            _9465 = float2(_3915.x, -_3915.y);
        }
        float2 _3941 = _9465 + _1613._m7.zw;
        float2 _9466;
        if (_3982)
        {
            _9466 = _3919.yz;
        }
        else
        {
            _9466 = float2(_3919.z, -_3919.y);
        }
        float2 _9467;
        if (_3982)
        {
            _9467 = _3923.yz;
        }
        else
        {
            _9467 = float2(_3923.z, -_3923.y);
        }
        float4 _3952 = float4(_9466, _9467);
        float2 _9468;
        if (_3999)
        {
            _9468 = _3919.zx;
        }
        else
        {
            _9468 = _3919.xz;
        }
        float2 _9469;
        if (_3999)
        {
            _9469 = _3923.zx;
        }
        else
        {
            _9469 = _3923.xz;
        }
        float4 _3963 = float4(_9468, _9469);
        float2 _9470;
        if (_3982)
        {
            _9470 = _3919.yx;
        }
        else
        {
            _9470 = float2(_3919.x, -_3919.y);
        }
        float2 _9471;
        if (_3982)
        {
            _9471 = _3923.yx;
        }
        else
        {
            _9471 = float2(_3923.x, -_3923.y);
        }
        float4 _3974 = float4(_9470, _9471);
        float _4138 = _3912.x;
        float4 _9472;
        if (_4138 > 0.0)
        {
            _9472 = _2700.sample(_1263, _3931, gradient2d(_3952.xy, _3952.zw)) * _4138;
        }
        else
        {
            _9472 = float4(0.0);
        }
        float _4157 = _3912.y;
        float4 _9473;
        if (_4157 > 0.0)
        {
            _9473 = _9472 + (_2700.sample(_1263, _3936, gradient2d(_3963.xy, _3963.zw)) * _4157);
        }
        else
        {
            _9473 = _9472;
        }
        float _4176 = _3912.z;
        float4 _9474;
        if (_4176 > 0.0)
        {
            _9474 = _9473 + (_2700.sample(_1263, _3941, gradient2d(_3974.xy, _3974.zw)) * _4176);
        }
        else
        {
            _9474 = _9473;
        }
        _9645 = _3974;
        _9623 = _3941;
        _9596 = _3963;
        _9576 = _3936;
        _9551 = _3952;
        _9532 = _3931;
        _9513 = _3912;
        _9493 = _3891;
        _9475 = _9474;
    }
    else
    {
        _9645 = _9559;
        _9623 = _9544;
        _9596 = _9559;
        _9576 = _9544;
        _9551 = _9559;
        _9532 = _9544;
        _9513 = _9506;
        _9493 = _9506;
        _9475 = _2700.sample(_1263, _2690);
    }
    float3 _2718 = (in.m_2709.xyz * _1613._m0.xyz) * _9475.xyz;
    float3 _9478;
    if (_1613._m1.x > 0.5)
    {
        float2 _2739 = floor(in.m_2308.xz * float2(0.5));
        _9478 = _2718 * ((mod(abs(_2739.x + _2739.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9478 = _2718;
    }
    float3 _9760;
    float _10215;
    float2 _10274;
    if (_1613._m3.w > 0.5)
    {
        float3 _4253;
        float2 _4260;
        float _9476;
        do
        {
            float3 _4224 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4227 = floor(_4224 * float3(1.52587890625e-05));
            float3 _4232 = _4224 - (_4227 * 65536.0);
            float3 _4235 = floor(_4232 * float3(0.00390625));
            float3 _4243 = _4232 - (_4235 * 256.0);
            _4253 = (float3(_4243.x, _4235.x, _4227.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4260 = float2(_4243.y, _4235.y) * float2(0.0039215688593685626983642578125);
            float _4263 = _4227.y - 128.0;
            float _4269 = floor(_4263 * 0.03125) * 0.3333333432674407958984375;
            float3 _4275 = fast::normalize(in.m_1683);
            float _4279 = dot(_4275, in.m_1689.xyz);
            float _4291 = (_4279 / fast::max(length(in.m_1689.xyz - (_4275 * _4279)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4291) < (-2.0))
            {
                _9476 = 0.0;
                break;
            }
            float3 _4299 = in.m_1718 * (4.0 * exp2(mod(_4263, 32.0) * 0.3333333432674407958984375));
            float3 _4343 = floor(_4299);
            float3 _4346 = _4299 - _4343;
            float3 _4354 = (_4346 * _4346) * (float3(3.0) - (_4346 * 2.0));
            uint3 _4421 = uint3(int3(_4343));
            uint _4434 = (((_4421.x * 1597334677u) ^ (_4421.y * 3812015801u)) ^ (_4421.z * 2798796415u)) * 1597334677u;
            uint3 _4449 = uint3(int3(_4343 + float3(1.0, 0.0, 0.0)));
            uint _4462 = (((_4449.x * 1597334677u) ^ (_4449.y * 3812015801u)) ^ (_4449.z * 2798796415u)) * 1597334677u;
            float _4363 = _4354.x;
            uint3 _4477 = uint3(int3(_4343 + float3(0.0, 1.0, 0.0)));
            uint _4490 = (((_4477.x * 1597334677u) ^ (_4477.y * 3812015801u)) ^ (_4477.z * 2798796415u)) * 1597334677u;
            uint3 _4505 = uint3(int3(_4343 + float3(1.0, 1.0, 0.0)));
            uint _4518 = (((_4505.x * 1597334677u) ^ (_4505.y * 3812015801u)) ^ (_4505.z * 2798796415u)) * 1597334677u;
            float _4379 = _4354.y;
            uint3 _4533 = uint3(int3(_4343 + float3(0.0, 0.0, 1.0)));
            uint _4546 = (((_4533.x * 1597334677u) ^ (_4533.y * 3812015801u)) ^ (_4533.z * 2798796415u)) * 1597334677u;
            uint3 _4561 = uint3(int3(_4343 + float3(1.0, 0.0, 1.0)));
            uint _4574 = (((_4561.x * 1597334677u) ^ (_4561.y * 3812015801u)) ^ (_4561.z * 2798796415u)) * 1597334677u;
            uint3 _4589 = uint3(int3(_4343 + float3(0.0, 1.0, 1.0)));
            uint _4602 = (((_4589.x * 1597334677u) ^ (_4589.y * 3812015801u)) ^ (_4589.z * 2798796415u)) * 1597334677u;
            uint3 _4617 = uint3(int3(_4343 + float3(1.0)));
            uint _4630 = (((_4617.x * 1597334677u) ^ (_4617.y * 3812015801u)) ^ (_4617.z * 2798796415u)) * 1597334677u;
            float3 _4305 = (_4299 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4656 = floor(_4305);
            float3 _4659 = _4305 - _4656;
            float3 _4667 = (_4659 * _4659) * (float3(3.0) - (_4659 * 2.0));
            uint3 _4734 = uint3(int3(_4656));
            uint _4747 = (((_4734.x * 1597334677u) ^ (_4734.y * 3812015801u)) ^ (_4734.z * 2798796415u)) * 1597334677u;
            uint3 _4762 = uint3(int3(_4656 + float3(1.0, 0.0, 0.0)));
            uint _4775 = (((_4762.x * 1597334677u) ^ (_4762.y * 3812015801u)) ^ (_4762.z * 2798796415u)) * 1597334677u;
            float _4676 = _4667.x;
            uint3 _4790 = uint3(int3(_4656 + float3(0.0, 1.0, 0.0)));
            uint _4803 = (((_4790.x * 1597334677u) ^ (_4790.y * 3812015801u)) ^ (_4790.z * 2798796415u)) * 1597334677u;
            uint3 _4818 = uint3(int3(_4656 + float3(1.0, 1.0, 0.0)));
            uint _4831 = (((_4818.x * 1597334677u) ^ (_4818.y * 3812015801u)) ^ (_4818.z * 2798796415u)) * 1597334677u;
            float _4692 = _4667.y;
            uint3 _4846 = uint3(int3(_4656 + float3(0.0, 0.0, 1.0)));
            uint _4859 = (((_4846.x * 1597334677u) ^ (_4846.y * 3812015801u)) ^ (_4846.z * 2798796415u)) * 1597334677u;
            uint3 _4874 = uint3(int3(_4656 + float3(1.0, 0.0, 1.0)));
            uint _4887 = (((_4874.x * 1597334677u) ^ (_4874.y * 3812015801u)) ^ (_4874.z * 2798796415u)) * 1597334677u;
            uint3 _4902 = uint3(int3(_4656 + float3(0.0, 1.0, 1.0)));
            uint _4915 = (((_4902.x * 1597334677u) ^ (_4902.y * 3812015801u)) ^ (_4902.z * 2798796415u)) * 1597334677u;
            uint3 _4930 = uint3(int3(_4656 + float3(1.0)));
            uint _4943 = (((_4930.x * 1597334677u) ^ (_4930.y * 3812015801u)) ^ (_4930.z * 2798796415u)) * 1597334677u;
            float _4310 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4269);
            float _4314 = ((mix(mix(mix(float((_4434 ^ (_4434 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4462 ^ (_4462 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4363), mix(float((_4490 ^ (_4490 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4518 ^ (_4518 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4363), _4379), mix(mix(float((_4546 ^ (_4546 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4574 ^ (_4574 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4363), mix(float((_4602 ^ (_4602 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4630 ^ (_4630 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4363), _4379), _4354.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4747 ^ (_4747 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4775 ^ (_4775 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4676), mix(float((_4803 ^ (_4803 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4831 ^ (_4831 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4676), _4692), mix(mix(float((_4859 ^ (_4859 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4887 ^ (_4887 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4676), mix(float((_4915 ^ (_4915 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4943 ^ (_4943 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4676), _4692), _4667.z) * 0.3499999940395355224609375)) - 0.5;
            _9476 = smoothstep(-_4310, _4310, (_4291 + (-24.450000762939453125)) + (_4314 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4269)));
            break;
        } while(false);
        _10274 = _4260;
        _10215 = _9476;
        _9760 = mix(_9478, (in.m_2709.xyz * _4253) * mix(float3(1.0), _9475.xyz * 2.0, float3(0.5)), float3(_9476));
    }
    else
    {
        _10274 = float2(0.0);
        _10215 = 0.0;
        _9760 = _9478;
    }
    float3 _2781 = fast::normalize(in.m_1683);
    bool _2785 = _1613._m6.w < (-0.5);
    float3 _9482;
    float3 _9490;
    float4 _10113;
    if (_2785)
    {
        float4 _2795 = _2623.sample(_1263, in.m_2676);
        float3 _2805 = in.m_1689.xyz - (_2781 * dot(_2781, in.m_1689.xyz));
        float3 _9481;
        if (dot(_2805, _2805) > 9.9999999600419720025001879548654e-13)
        {
            float3 _2814 = fast::normalize(_2805);
            _9481 = fast::normalize(((_2814 * ((_2795.x * 2.0) - 1.0)) + ((cross(_2781, _2814) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * ((_2795.y * 2.0) - 1.0))) + (_2781 * ((_2795.z * 2.0) - 1.0)));
        }
        else
        {
            _9481 = _2781;
        }
        float3 _9508;
        if (_2694)
        {
            _9508 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * _9481);
        }
        else
        {
            _9508 = _9493;
        }
        _10113 = _2795;
        _9490 = _9508;
        _9482 = _9481;
    }
    else
    {
        _10113 = float4(0.5, 0.5, 1.0, 1.0);
        _9490 = _9493;
        _9482 = _2781;
    }
    bool _2870 = _1613._m6.y > 0.5;
    float3 _9668;
    if (_2870 && _2694)
    {
        bool _4990 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _4993 = sign(_9490 + float3(9.9999999747524270787835121154785e-07));
        float3 _9614;
        if (_9513.x > 0.0)
        {
            bool3 _4999 = bool3(_4990);
            float3 _5000 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _4999);
            float3 _5003 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _4999);
            float3 _5008 = float3(_4993.x, 0.0, 0.0);
            float4 _5121 = _2083.sample(_1263, _9532, gradient2d(_9551.xy, _9551.zw));
            float3 _9564;
            if (_1613._m6.z > 0.5)
            {
                float2 _9563;
                if (_1613._m6.z > 1.5)
                {
                    _9563 = _5121.xw;
                }
                else
                {
                    _9563 = _5121.xy;
                }
                float2 _5183 = (_9563 * 2.0) - float2(1.0);
                _9564 = float3(_5183, sqrt(fast::clamp(1.0 - dot(_5183, _5183), 0.0, 1.0)));
            }
            else
            {
                _9564 = (_5121.xyz * 2.0) - float3(1.0);
            }
            float2 _5205 = _9564.xy * _1613._m4.z;
            float3 _9223 = _9564;
            _9223.x = _5205.x;
            _9223.y = _5205.y;
            float3 _5133 = float3(dot(_9490, _5000), dot(_9490, _5003), dot(_9490, _5008)) + float3(0.0, 0.0, 1.0);
            float3 _5135 = _9223 * float3(-1.0, -1.0, 1.0);
            float3 _5146 = ((_5133 * dot(_5133, _5135)) / float3(_5133.z)) - _5135;
            _9614 = (((_5000 * _5146.x) + (_5003 * _5146.y)) + (_5008 * _5146.z)) * _9513.x;
        }
        else
        {
            _9614 = float3(0.0);
        }
        float3 _9663;
        if (_9513.y > 0.0)
        {
            bool3 _5024 = bool3(_1613._m7.y > 1.5);
            float3 _5025 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5024);
            float3 _5029 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5024);
            float3 _5034 = float3(0.0, _4993.y, 0.0);
            float4 _5226 = _2083.sample(_1263, _9576, gradient2d(_9596.xy, _9596.zw));
            float3 _9608;
            if (_1613._m6.z > 0.5)
            {
                float2 _9607;
                if (_1613._m6.z > 1.5)
                {
                    _9607 = _5226.xw;
                }
                else
                {
                    _9607 = _5226.xy;
                }
                float2 _5288 = (_9607 * 2.0) - float2(1.0);
                _9608 = float3(_5288, sqrt(fast::clamp(1.0 - dot(_5288, _5288), 0.0, 1.0)));
            }
            else
            {
                _9608 = (_5226.xyz * 2.0) - float3(1.0);
            }
            float2 _5310 = _9608.xy * _1613._m4.z;
            float3 _9234 = _9608;
            _9234.x = _5310.x;
            _9234.y = _5310.y;
            float3 _5238 = float3(dot(_9490, _5025), dot(_9490, _5029), dot(_9490, _5034)) + float3(0.0, 0.0, 1.0);
            float3 _5240 = _9234 * float3(-1.0, -1.0, 1.0);
            float3 _5251 = ((_5238 * dot(_5238, _5240)) / float3(_5238.z)) - _5240;
            _9663 = _9614 + ((((_5025 * _5251.x) + (_5029 * _5251.y)) + (_5034 * _5251.z)) * _9513.y);
        }
        else
        {
            _9663 = _9614;
        }
        float3 _9664;
        if (_9513.z > 0.0)
        {
            bool3 _5049 = bool3(_4990);
            float3 _5050 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5049);
            float3 _5053 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5049);
            float3 _5058 = float3(0.0, 0.0, _4993.z);
            float4 _5331 = _2083.sample(_1263, _9623, gradient2d(_9645.xy, _9645.zw));
            float3 _9657;
            if (_1613._m6.z > 0.5)
            {
                float2 _9656;
                if (_1613._m6.z > 1.5)
                {
                    _9656 = _5331.xw;
                }
                else
                {
                    _9656 = _5331.xy;
                }
                float2 _5393 = (_9656 * 2.0) - float2(1.0);
                _9657 = float3(_5393, sqrt(fast::clamp(1.0 - dot(_5393, _5393), 0.0, 1.0)));
            }
            else
            {
                _9657 = (_5331.xyz * 2.0) - float3(1.0);
            }
            float2 _5415 = _9657.xy * _1613._m4.z;
            float3 _9245 = _9657;
            _9245.x = _5415.x;
            _9245.y = _5415.y;
            float3 _5343 = float3(dot(_9490, _5050), dot(_9490, _5053), dot(_9490, _5058)) + float3(0.0, 0.0, 1.0);
            float3 _5345 = _9245 * float3(-1.0, -1.0, 1.0);
            float3 _5356 = ((_5343 * dot(_5343, _5345)) / float3(_5343.z)) - _5345;
            _9664 = _9663 + ((((_5050 * _5356.x) + (_5053 * _5356.y)) + (_5058 * _5356.z)) * _9513.z);
        }
        else
        {
            _9664 = _9663;
        }
        float3 _5079 = cross(in.m_1826, in.m_1828);
        _9668 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _5079) * _9664) * ((dot(_5079, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9669;
        if (_2870)
        {
            float3 _2891 = in.m_1689.xyz - (_9482 * dot(_9482, in.m_1689.xyz));
            float3 _9670;
            if (dot(_2891, _2891) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2899 = fast::normalize(_2891);
                float4 _2914 = _2083.sample(_1263, _2690);
                float3 _9485;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9484;
                    if (_1613._m6.z > 1.5)
                    {
                        _9484 = _2914.xw;
                    }
                    else
                    {
                        _9484 = _2914.xy;
                    }
                    float2 _2935 = (_9484 * 2.0) - float2(1.0);
                    _9485 = float3(_2935, sqrt(fast::clamp(1.0 - dot(_2935, _2935), 0.0, 1.0)));
                }
                else
                {
                    _9485 = (_2914.xyz * 2.0) - float3(1.0);
                }
                float2 _2957 = _9485.xy * _1613._m4.z;
                _9670 = fast::normalize(((_2899 * _2957.x) + ((cross(_9482, _2899) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2957.y)) + (_9482 * _9485.z));
            }
            else
            {
                _9670 = _9482;
            }
            _9669 = _9670;
        }
        else
        {
            _9669 = _9482;
        }
        _9668 = _9669;
    }
    bool _2980 = _1613._m5.w > 0.5;
    float _9665;
    if (_2980)
    {
        _9665 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9665 = 0.0;
    }
    bool _2998;
    if (_2980)
    {
        _2998 = !gl_FrontFacing;
    }
    else
    {
        _2998 = _2980;
    }
    float3 _10345;
    if (_2998 && (_9665 <= 0.0))
    {
        _10345 = -_9668;
    }
    else
    {
        _10345 = _9668;
    }
    float3 _3010 = fast::normalize(_226._m4.xyz);
    float3 _3016 = _226._m6.xyz - in.m_2308;
    float3 _3017 = fast::normalize(_3016);
    float3 _3022 = fast::normalize(_3010 + _3017);
    float3 _3028 = _2781 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3033 = in.m_3030.x > 0.5;
    float3 _10326;
    float _10392;
    if ((_226._m5.w > 0.5) && _3033)
    {
        float _9726;
        float3 _9727;
        do
        {
            int _5441 = int(_226._m21.x);
            float _5449 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9671;
            _9671 = 0;
            for (;;)
            {
                bool _5455 = _9671 < (_5441 - 1);
                bool _5463;
                if (_5455)
                {
                    _5463 = _5449 > _226._m16[_9671];
                }
                else
                {
                    _5463 = _5455;
                }
                if (_5463)
                {
                    _9671++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5449 > _226._m16[_9671])
            {
                _9727 = float3(1.0);
                _9726 = 1.0;
                break;
            }
            float _9684;
            do
            {
                float4 _5565 = _226._m14[_9671] * float4(in.m_2308 + (_3028 * _226._m18[_9671]), 1.0);
                float _5568 = _5565.x;
                bool _5569 = _5568 < 0.0;
                bool _5576;
                if (!_5569)
                {
                    _5576 = _5568 > 1.0;
                }
                else
                {
                    _5576 = _5569;
                }
                bool _5583;
                if (!_5576)
                {
                    _5583 = _5565.y < 0.0;
                }
                else
                {
                    _5583 = _5576;
                }
                bool _5590;
                if (!_5583)
                {
                    _5590 = _5565.y > 1.0;
                }
                else
                {
                    _5590 = _5583;
                }
                if (_5590)
                {
                    _9684 = 1.0;
                    break;
                }
                float2 _5603 = float2(float(_9671 & 1), float(_9671 >> 1)) * _226._m23.xy;
                float _5610 = fast::min(_5565.z, 1.0) - _226._m19[_9671];
                float2 _5629 = _226._m22.xy * 0.5;
                float2 _5634 = _5603 + (_5565.xy * _226._m23.xy);
                float4 _5647 = float4(_5603 + _5629, (_5603 + _226._m23.xy) - _5629);
                float _9683;
                do
                {
                    int _5673 = int(_226._m22.z);
                    if (_5673 <= 0)
                    {
                        _9683 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5634, _5647.xy, _5647.zw), _5610).xy, _5610);
                        break;
                    }
                    float2 _5696 = (_5634 / _226._m22.xy) + float2(0.5);
                    float2 _5697 = floor(_5696);
                    float2 _5702 = _5696 - _5697;
                    float2 _5705 = _5697 - float2(0.5);
                    bool _5709 = _5673 == 1;
                    spvUnsafeArray<float2, 3> _5657;
                    spvUnsafeArray<float2, 3> _5658;
                    if (_5709)
                    {
                        float2 _5712 = _5702 * 2.0;
                        _5657[0] = float2(3.0) - _5712;
                        _5657[1] = float2(1.0) + _5712;
                        _5658[0] = ((float2(2.0) - _5702) / _5657[0]) - float2(1.0);
                        _5658[1] = (_5702 / _5657[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5739 = _5702 * 3.0;
                        _5657[0] = float2(4.0) - _5739;
                        _5657[1] = float2(7.0);
                        _5657[2] = float2(1.0) + _5739;
                        _5658[0] = ((float2(3.0) - (_5702 * 2.0)) / _5657[0]) - float2(2.0);
                        _5658[1] = (float2(3.0) + _5702) / _5657[1];
                        _5658[2] = (_5702 / _5657[2]) + float2(2.0);
                    }
                    int _10863 = _5709 ? 2 : 3;
                    int _9673;
                    float _9676;
                    _9676 = 0.0;
                    _9673 = 0;
                    float _9682;
                    for (; _9673 < _10863; _9676 = _9682, _9673++)
                    {
                        _9682 = _9676;
                        for (int _9679 = 0; _9679 < _10863; )
                        {
                            _9682 += ((_5657[_9679].x * _5657[_9673].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5705 + float2(_5658[_9679].x, _5658[_9673].y)), _5647.xy, _5647.zw), _5610).xy, _5610));
                            _9679++;
                            continue;
                        }
                    }
                    _9683 = _9676 * (_5709 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9684 = _9683;
                break;
            } while(false);
            float3 _9721;
            float _9724;
            if (_5449 > _226._m17[_9671])
            {
                float _5503 = (_5449 - _226._m17[_9671]) / (_226._m16[_9671] - _226._m17[_9671]);
                int _5505 = _9671 + 1;
                float3 _9722;
                float _9725;
                if (_5505 < _5441)
                {
                    float _9704;
                    do
                    {
                        float4 _5852 = _226._m14[_5505] * float4(in.m_2308 + (_3028 * _226._m18[_5505]), 1.0);
                        float _5855 = _5852.x;
                        bool _5856 = _5855 < 0.0;
                        bool _5863;
                        if (!_5856)
                        {
                            _5863 = _5855 > 1.0;
                        }
                        else
                        {
                            _5863 = _5856;
                        }
                        bool _5870;
                        if (!_5863)
                        {
                            _5870 = _5852.y < 0.0;
                        }
                        else
                        {
                            _5870 = _5863;
                        }
                        bool _5877;
                        if (!_5870)
                        {
                            _5877 = _5852.y > 1.0;
                        }
                        else
                        {
                            _5877 = _5870;
                        }
                        if (_5877)
                        {
                            _9704 = 1.0;
                            break;
                        }
                        float2 _5890 = float2(float(_5505 & 1), float(_5505 >> 1)) * _226._m23.xy;
                        float _5897 = fast::min(_5852.z, 1.0) - _226._m19[_5505];
                        float2 _5916 = _226._m22.xy * 0.5;
                        float2 _5921 = _5890 + (_5852.xy * _226._m23.xy);
                        float4 _5934 = float4(_5890 + _5916, (_5890 + _226._m23.xy) - _5916);
                        float _9703;
                        do
                        {
                            int _5960 = int(_226._m22.z);
                            if (_5960 <= 0)
                            {
                                _9703 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5921, _5934.xy, _5934.zw), _5897).xy, _5897);
                                break;
                            }
                            float2 _5983 = (_5921 / _226._m22.xy) + float2(0.5);
                            float2 _5984 = floor(_5983);
                            float2 _5989 = _5983 - _5984;
                            float2 _5992 = _5984 - float2(0.5);
                            bool _5996 = _5960 == 1;
                            spvUnsafeArray<float2, 3> _5944;
                            spvUnsafeArray<float2, 3> _5945;
                            if (_5996)
                            {
                                float2 _5999 = _5989 * 2.0;
                                _5944[0] = float2(3.0) - _5999;
                                _5944[1] = float2(1.0) + _5999;
                                _5945[0] = ((float2(2.0) - _5989) / _5944[0]) - float2(1.0);
                                _5945[1] = (_5989 / _5944[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _6026 = _5989 * 3.0;
                                _5944[0] = float2(4.0) - _6026;
                                _5944[1] = float2(7.0);
                                _5944[2] = float2(1.0) + _6026;
                                _5945[0] = ((float2(3.0) - (_5989 * 2.0)) / _5944[0]) - float2(2.0);
                                _5945[1] = (float2(3.0) + _5989) / _5944[1];
                                _5945[2] = (_5989 / _5944[2]) + float2(2.0);
                            }
                            int _10865 = _5996 ? 2 : 3;
                            int _9693;
                            float _9696;
                            _9696 = 0.0;
                            _9693 = 0;
                            float _9702;
                            for (; _9693 < _10865; _9696 = _9702, _9693++)
                            {
                                _9702 = _9696;
                                for (int _9699 = 0; _9699 < _10865; )
                                {
                                    _9702 += ((_5944[_9699].x * _5944[_9693].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5992 + float2(_5945[_9699].x, _5945[_9693].y)), _5934.xy, _5934.zw), _5897).xy, _5897));
                                    _9699++;
                                    continue;
                                }
                            }
                            _9703 = _9696 * (_5996 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9704 = _9703;
                        break;
                    } while(false);
                    _9725 = mix(_9684, _9704, _5503);
                    _9722 = mix(_600[_9671], _600[_5505], float3(_5503));
                }
                else
                {
                    _9725 = mix(_9684, 1.0, _5503);
                    _9722 = _600[_9671];
                }
                _9724 = _9725;
                _9721 = _9722;
            }
            else
            {
                _9724 = _9684;
                _9721 = _600[_9671];
            }
            _9727 = select(float3(1.0), _9721, bool3(_226._m22.w > 0.5));
            _9726 = _9724;
            break;
        } while(false);
        _10392 = _9726;
        _10326 = _9760 * _9727;
    }
    else
    {
        _10392 = 1.0;
        _10326 = _9760;
    }
    float3 _3059 = _226._m5.xyz * _226._m4.w;
    bool _3063 = _1613._m6.w > 0.5;
    float _10060;
    if (_3063)
    {
        _10060 = 1.0;
    }
    else
    {
        float4 _10059;
        if (_2694)
        {
            float4 _9983;
            if (_9513.x > 0.0)
            {
                _9983 = _2623.sample(_1263, _9532, gradient2d(_9551.xy, _9551.zw)) * _9513.x;
            }
            else
            {
                _9983 = float4(0.0);
            }
            float4 _10057;
            if (_9513.y > 0.0)
            {
                _10057 = _9983 + (_2623.sample(_1263, _9576, gradient2d(_9596.xy, _9596.zw)) * _9513.y);
            }
            else
            {
                _10057 = _9983;
            }
            float4 _10058;
            if (_9513.z > 0.0)
            {
                _10058 = _10057 + (_2623.sample(_1263, _9623, gradient2d(_9645.xy, _9645.zw)) * _9513.z);
            }
            else
            {
                _10058 = _10057;
            }
            _10059 = _10058;
        }
        else
        {
            _10059 = _2623.sample(_1263, _2690);
        }
        _10060 = 1.0 + (_1613._m4.w * (_10059.x - 1.0));
    }
    float _10152;
    if (_2785)
    {
        float4 _10099;
        if (_2694)
        {
            float4 _10085;
            if (_9513.x > 0.0)
            {
                _10085 = _3096.sample(_1263, _9532, gradient2d(_9551.xy, _9551.zw)) * _9513.x;
            }
            else
            {
                _10085 = float4(0.0);
            }
            float4 _10097;
            if (_9513.y > 0.0)
            {
                _10097 = _10085 + (_3096.sample(_1263, _9576, gradient2d(_9596.xy, _9596.zw)) * _9513.y);
            }
            else
            {
                _10097 = _10085;
            }
            float4 _10098;
            if (_9513.z > 0.0)
            {
                _10098 = _10097 + (_3096.sample(_1263, _9623, gradient2d(_9645.xy, _9645.zw)) * _9513.z);
            }
            else
            {
                _10098 = _10097;
            }
            _10099 = _10098;
        }
        else
        {
            _10099 = _3096.sample(_1263, _2690);
        }
        _10152 = (1.0 + (_1613._m4.w * (_10099.x - 1.0))) * _10113.w;
    }
    else
    {
        _10152 = _10060;
    }
    float _3115 = abs(in.m_1689.w);
    float _10494;
    if (_3115 > 0.0)
    {
        _10494 = _10152 * fast::min(_3115, 1.0);
    }
    else
    {
        _10494 = _10152;
    }
    float3 _10652;
    if (!_2980)
    {
        float _3131 = dot(_10345, _3010);
        float3 _10644;
        if (_226._m29.x > 0.5)
        {
            float _6299 = (_226._m29.z * _10345.x) - (_226._m29.w * _10345.z);
            float _6312 = (_226._m29.w * _10345.x) + (_226._m29.z * _10345.z);
            float _6330 = 1.09254801273345947265625 * _6299;
            spvUnsafeArray<float, 9> _9123 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10345.y, 0.48860299587249755859375 * _6312, 0.48860299587249755859375 * _6299, _6330 * _10345.y, (1.09254801273345947265625 * _10345.y) * _6312, 0.3153919875621795654296875 * (((3.0 * _6312) * _6312) - 1.0), _6330 * _6312, 0.546274006366729736328125 * ((_6299 * _6299) - (_10345.y * _10345.y)) });
            spvUnsafeArray<float, 9> _6244 = _9123;
            float3 _10643;
            _10643 = float3(0.0);
            for (int _10642 = 0; _10642 < 9; )
            {
                _10643 += (_1261.read(uint2((int2(496, 256) + int2(_10642, 0))), 0).xyz * _6244[_10642]);
                _10642++;
                continue;
            }
            _10644 = fast::max(_10643, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10644 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10345.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3181 = (_10326 * ((_10644 * _10494) + ((_3059 * fast::max(_3131, 0.0)) * _10392))) + ((_3059 * ((powr(fast::max(dot(_10345, _3022), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3131))) * _10392);
        float3 _10653;
        if (_226._m13.w > 0.5)
        {
            float2 _6415 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6443 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6415.y) * _226._m13.x) + _6415.x);
            uint _6445 = _6443 >> uint(2);
            uint _6447 = _6443 & 3u;
            uint _6451 = _2438._m0[_6445][_6447] & 65535u;
            uint _6453 = _2438._m0[_6445][_6447] >> uint(16);
            float3 _10654;
            _10654 = _3181;
            float3 _3262;
            spvUnsafeArray<float2, 3> _6861;
            spvUnsafeArray<float2, 3> _6862;
            spvUnsafeArray<float2, 3> _7074;
            spvUnsafeArray<float2, 3> _7075;
            for (uint _10651 = _6451; _10651 < (_6451 + _6453); _10654 = _3262, _10651++)
            {
                uint _6459 = _10651 / 3u;
                uint _6472 = (_2459._m0[_6459 >> uint(2)][_6459 & 3u] >> ((_10651 - (_6459 * 3u)) * 10u)) & 1023u;
                float3 _6489 = _2301._m0[_6472].xyz - in.m_2308;
                float _6492 = dot(_6489, _6489);
                float _6496 = _6492 * _2301._m0[_6472].w;
                float _6501 = fast::clamp(1.0 - (_6496 * _6496), 0.0, 1.0);
                float3 _6506 = _6489 * rsqrt(fast::max(_6492, 9.9999999392252902907785028219223e-09));
                float _6524 = fast::clamp((dot(-_6506, _2343._m0[_6472].xyz) * _2335._m0[_6472].w) + _2343._m0[_6472].w, 0.0, 1.0);
                float3 _6537 = _2335._m0[_6472].xyz * ((((_6501 * _6501) * _6524) * _6524) / fast::max(_6492, 9.9999997473787516355514526367188e-05));
                float3 _10780;
                if (_3033)
                {
                    float _10726;
                    do
                    {
                        uint _6573 = uint(_226._m21.z);
                        if (_6472 < _6573)
                        {
                            float _6595 = _226._m26[_6472].z * fast::max((_226._m15[_6472] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6619 = _226._m15[_6472] * float4((in.m_2308 + (_3028 * (_6595 * _226._m25.x))) + (_6506 * (_6595 * _226._m25.y)), 1.0);
                            float _6621 = _6619.w;
                            if (_6621 <= 0.0)
                            {
                                _10726 = 1.0;
                                break;
                            }
                            float3 _6630 = _6619.xyz / float3(_6621);
                            float _6632 = _6630.x;
                            bool _6633 = _6632 < 0.0;
                            bool _6640;
                            if (!_6633)
                            {
                                _6640 = _6632 > 1.0;
                            }
                            else
                            {
                                _6640 = _6633;
                            }
                            bool _6647;
                            if (!_6640)
                            {
                                _6647 = _6630.y < 0.0;
                            }
                            else
                            {
                                _6647 = _6640;
                            }
                            bool _6654;
                            if (!_6647)
                            {
                                _6654 = _6630.y > 1.0;
                            }
                            else
                            {
                                _6654 = _6647;
                            }
                            bool _6661;
                            if (!_6654)
                            {
                                _6661 = _6630.z > 1.0;
                            }
                            else
                            {
                                _6661 = _6654;
                            }
                            if (_6661)
                            {
                                _10726 = 1.0;
                                break;
                            }
                            float _6667 = _6630.z;
                            float2 _6833 = _226._m22.xy * 0.5;
                            float2 _6838 = _226._m26[_6472].xy + (_6630.xy * _226._m23.zw);
                            float4 _6851 = float4(_226._m26[_6472].xy + _6833, (_226._m26[_6472].xy + _226._m23.zw) - _6833);
                            float _10725;
                            do
                            {
                                int _6877 = int(_226._m22.z);
                                if (_6877 <= 0)
                                {
                                    float2 _6887 = fast::clamp(_6838, _6851.xy, _6851.zw);
                                    _10725 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6887, _6667).xy, _6667);
                                    break;
                                }
                                float2 _6900 = (_6838 / _226._m22.xy) + float2(0.5);
                                float2 _6901 = floor(_6900);
                                float2 _6906 = _6900 - _6901;
                                float2 _6909 = _6901 - float2(0.5);
                                bool _6913 = _6877 == 1;
                                if (_6913)
                                {
                                    float2 _6916 = _6906 * 2.0;
                                    _6861[0] = float2(3.0) - _6916;
                                    _6861[1] = float2(1.0) + _6916;
                                    _6862[0] = ((float2(2.0) - _6906) / _6861[0]) - float2(1.0);
                                    _6862[1] = (_6906 / _6861[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6943 = _6906 * 3.0;
                                    _6861[0] = float2(4.0) - _6943;
                                    _6861[1] = float2(7.0);
                                    _6861[2] = float2(1.0) + _6943;
                                    _6862[0] = ((float2(3.0) - (_6906 * 2.0)) / _6861[0]) - float2(2.0);
                                    _6862[1] = (float2(3.0) + _6906) / _6861[1];
                                    _6862[2] = (_6906 / _6861[2]) + float2(2.0);
                                }
                                int _10869 = _6913 ? 2 : 3;
                                int _10715;
                                float _10718;
                                _10718 = 0.0;
                                _10715 = 0;
                                float _10724;
                                for (; _10715 < _10869; _10718 = _10724, _10715++)
                                {
                                    _10724 = _10718;
                                    for (int _10721 = 0; _10721 < _10869; )
                                    {
                                        _10724 += ((_6861[_10721].x * _6861[_10715].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6909 + float2(_6862[_10721].x, _6862[_10715].y)), _6851.xy, _6851.zw), _6667).xy, _6667));
                                        _10721++;
                                        continue;
                                    }
                                }
                                _10725 = _10718 * (_6913 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10726 = _10725;
                            break;
                        }
                        uint _6677 = _6472 - _6573;
                        if (_6677 >= uint(_226._m21.w))
                        {
                            _10726 = 1.0;
                            break;
                        }
                        float _6698 = _226._m27[_6677].w * length(in.m_2308 - _226._m27[_6677].xyz);
                        float3 _6716 = ((in.m_2308 + (_3028 * (_6698 * _226._m25.x))) + (_6506 * (_6698 * _226._m25.y))) - _226._m27[_6677].xyz;
                        float3 _6718 = abs(_6716);
                        float _6720 = _6718.x;
                        float _6722 = _6718.y;
                        bool _6723 = _6720 >= _6722;
                        bool _6731;
                        if (_6723)
                        {
                            _6731 = _6720 >= _6718.z;
                        }
                        else
                        {
                            _6731 = _6723;
                        }
                        float _10700;
                        int _10702;
                        if (_6731)
                        {
                            _10702 = (_6716.x > 0.0) ? 0 : 1;
                            _10700 = _6720;
                        }
                        else
                        {
                            float _6743 = _6718.z;
                            bool _6744 = _6722 >= _6743;
                            int _10703;
                            if (_6744)
                            {
                                _10703 = (_6716.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10703 = (_6716.z > 0.0) ? 4 : 5;
                            }
                            _10702 = _10703;
                            _10700 = _6744 ? _6722 : _6743;
                        }
                        if (_10700 <= 0.0)
                        {
                            _10726 = 1.0;
                            break;
                        }
                        float2 _6781 = float2(dot(_6716, _904[_10702]), dot(_6716, _913[_10702])) / float2(_10700 * _226._m24.z);
                        float _6788 = _226._m28[_6677].z + (_226._m28[_6677].w / _10700);
                        if (_6788 > 1.0)
                        {
                            _10726 = 1.0;
                            break;
                        }
                        float2 _6806 = _226._m28[_6677].xy + (float2(float(spvSMod(_10702, 3)), float(_10702 / 3)) * _226._m24.xy);
                        float2 _7046 = _226._m22.xy * 0.5;
                        float2 _7051 = _6806 + (float2(0.5 + (0.5 * _6781.x), 0.5 - (0.5 * _6781.y)) * _226._m24.xy);
                        float4 _7064 = float4(_6806 + _7046, (_6806 + _226._m24.xy) - _7046);
                        float _10714;
                        do
                        {
                            int _7090 = int(_226._m22.z);
                            if (_7090 <= 0)
                            {
                                _10714 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_7051, _7064.xy, _7064.zw), _6788).xy, _6788);
                                break;
                            }
                            float2 _7113 = (_7051 / _226._m22.xy) + float2(0.5);
                            float2 _7114 = floor(_7113);
                            float2 _7119 = _7113 - _7114;
                            float2 _7122 = _7114 - float2(0.5);
                            bool _7126 = _7090 == 1;
                            if (_7126)
                            {
                                float2 _7129 = _7119 * 2.0;
                                _7074[0] = float2(3.0) - _7129;
                                _7074[1] = float2(1.0) + _7129;
                                _7075[0] = ((float2(2.0) - _7119) / _7074[0]) - float2(1.0);
                                _7075[1] = (_7119 / _7074[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7156 = _7119 * 3.0;
                                _7074[0] = float2(4.0) - _7156;
                                _7074[1] = float2(7.0);
                                _7074[2] = float2(1.0) + _7156;
                                _7075[0] = ((float2(3.0) - (_7119 * 2.0)) / _7074[0]) - float2(2.0);
                                _7075[1] = (float2(3.0) + _7119) / _7074[1];
                                _7075[2] = (_7119 / _7074[2]) + float2(2.0);
                            }
                            int _10872 = _7126 ? 2 : 3;
                            int _10704;
                            float _10707;
                            _10707 = 0.0;
                            _10704 = 0;
                            float _10713;
                            for (; _10704 < _10872; _10707 = _10713, _10704++)
                            {
                                _10713 = _10707;
                                for (int _10710 = 0; _10710 < _10872; )
                                {
                                    _10713 += ((_7074[_10710].x * _7074[_10704].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_7122 + float2(_7075[_10710].x, _7075[_10704].y)), _7064.xy, _7064.zw), _6788).xy, _6788));
                                    _10710++;
                                    continue;
                                }
                            }
                            _10714 = _10707 * (_7126 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10726 = _10714;
                        break;
                    } while(false);
                    _10780 = _6537 * _10726;
                }
                else
                {
                    _10780 = _6537;
                }
                float _3233 = dot(_10345, _6506);
                _3262 = _10654 + (((_10326 * fast::max(_3233, 0.0)) * _10780) + (_10780 * ((powr(fast::max(dot(_10345, fast::normalize(_6506 + _3017)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3233))));
            }
            _10653 = _10654;
        }
        else
        {
            _10653 = _3181;
        }
        _10652 = _10653;
    }
    else
    {
        float4 _10198;
        if (_2694)
        {
            float4 _10182;
            if (_9513.x > 0.0)
            {
                _10182 = _3096.sample(_1263, _9532, gradient2d(_9551.xy, _9551.zw)) * _9513.x;
            }
            else
            {
                _10182 = float4(0.0);
            }
            float4 _10196;
            if (_9513.y > 0.0)
            {
                _10196 = _10182 + (_3096.sample(_1263, _9576, gradient2d(_9596.xy, _9596.zw)) * _9513.y);
            }
            else
            {
                _10196 = _10182;
            }
            float4 _10197;
            if (_9513.z > 0.0)
            {
                _10197 = _10196 + (_3096.sample(_1263, _9623, gradient2d(_9645.xy, _9645.zw)) * _9513.z);
            }
            else
            {
                _10197 = _10196;
            }
            _10198 = _10197;
        }
        else
        {
            _10198 = _3096.sample(_1263, _2690);
        }
        float _3285 = fast::clamp(_1613._m4.x * _10198.z, 0.0, 1.0);
        float _3293 = fast::clamp(_1613._m4.y * _10198.y, 0.04500000178813934326171875, 1.0);
        float _10317;
        float _10335;
        if (_10215 > 0.0)
        {
            _10335 = mix(_3285, _10274.y, _10215);
            _10317 = mix(_3293, fast::max(_10274.x, 0.04500000178813934326171875), _10215);
        }
        else
        {
            _10335 = _3285;
            _10317 = _3293;
        }
        float _3312 = _10317 * _10317;
        float3 _3317 = _10326 * (1.0 - _10335);
        float3 _3323 = mix(float3(0.039999999105930328369140625), _10326, float3(_10335));
        bool _3327 = _9665 > 0.0;
        float3 _10376;
        if (_3327)
        {
            float3 _3332 = dfdx(in.m_2308);
            float3 _3334 = dfdy(in.m_2308);
            float3 _3335 = cross(_3332, _3334);
            float3 _10377;
            if (dot(_3335, _3335) > 9.9999996826552253889678874634872e-21)
            {
                _10377 = fast::normalize((fast::normalize(_3335) * ((dot(_3335, _3017) < 0.0) ? (-1.0) : 1.0)) + (_10345 - _2781));
            }
            else
            {
                _10377 = _10345;
            }
            _10376 = _10377;
        }
        else
        {
            _10376 = _10345;
        }
        float _3361 = fast::max(dot(_10376, _3017), 9.9999997473787516355514526367188e-05);
        float _3370 = dot(_10376, _3010);
        float _3371 = fast::clamp(_3370, 0.0, 1.0);
        float _3376 = fast::clamp(dot(_10376, _3022), 0.0, 1.0);
        float _3381 = fast::clamp(dot(_3017, _3022), 0.0, 1.0);
        float _10380;
        float _10381;
        if (_3327)
        {
            _10381 = fast::max(_3361, 0.5);
            _10380 = fast::max(_3381, 0.5);
        }
        else
        {
            _10381 = _3361;
            _10380 = _3381;
        }
        float3 _7319 = float3(1.0) - _3323;
        float3 _7322 = _3323 + (_7319 * powr(1.0 - _10380, 5.0));
        float _7329 = _3312 * _3312;
        float _7334 = _7329 - 1.0;
        float _7336 = ((_3376 * _3376) * _7334) + 1.0;
        float _7356 = 1.0 - _7329;
        float _7360 = sqrt(((_10381 * _10381) * _7356) + _7329);
        float3 _3427 = (((((float3(1.0) - _7322) * _3317) * fast::clamp(dot(_10345, _3010), 0.0, 1.0)) + (((_7322 * ((_7329 / ((3.1415927410125732421875 * _7336) * _7336)) * (0.5 / fast::max((_3371 * _7360) + (_10381 * sqrt(((_3371 * _3371) * _7356) + _7329)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3371)) * _3059) * _10392;
        float3 _10508;
        if (_3327)
        {
            _10508 = _3427 + (((((_3317 * _3059) * _10392) * _9665) * fast::clamp(-_3370, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3017, _3010), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10508 = _3427;
        }
        float3 _10430;
        float2 _10454;
        float3 _10466;
        if (_226._m29.x > 0.5)
        {
            float4 _7393 = _1367.sample(_1369, (((float2(_10381, _10317) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7452 = (_226._m29.z * _10345.x) - (_226._m29.w * _10345.z);
            float _7465 = (_226._m29.w * _10345.x) + (_226._m29.z * _10345.z);
            float _7483 = 1.09254801273345947265625 * _7452;
            spvUnsafeArray<float, 9> _9104 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10345.y, 0.48860299587249755859375 * _7465, 0.48860299587249755859375 * _7452, _7483 * _10345.y, (1.09254801273345947265625 * _10345.y) * _7465, 0.3153919875621795654296875 * (((3.0 * _7465) * _7465) - 1.0), _7483 * _7465, 0.546274006366729736328125 * ((_7452 * _7452) - (_10345.y * _10345.y)) });
            spvUnsafeArray<float, 9> _7397 = _9104;
            float3 _10412;
            _10412 = float3(0.0);
            for (int _10411 = 0; _10411 < 9; )
            {
                _10412 += (_1261.read(uint2((int2(496, 256) + int2(_10411, 0))), 0).xyz * _7397[_10411]);
                _10411++;
                continue;
            }
            float3 _3479 = reflect(-_3017, _10376);
            float _7578 = _3479.x;
            float _7583 = _3479.z;
            float2 _7615 = float2((precise::atan2((_226._m29.z * _7578) - (_226._m29.w * _7583), -((_226._m29.w * _7578) + (_226._m29.z * _7583))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3479.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7547 = _10317 * 5.0;
            int _7550 = min(int(_7547), 4);
            float2 _7636 = (_7615 * float2(_1323[_7550].zw)) - float2(0.5);
            float2 _7638 = floor(_7636);
            float2 _7641 = _7636 - _7638;
            int _7644 = int(_7638.x);
            int _7647 = int(_7638.y);
            int _10415;
            if (_7644 < 0)
            {
                _10415 = _7644 + _1323[_7550].z;
            }
            else
            {
                _10415 = _7644;
            }
            int _10416;
            if (_10415 >= _1323[_7550].z)
            {
                _10416 = _10415 - _1323[_7550].z;
            }
            else
            {
                _10416 = _10415;
            }
            int _7667 = _10416 + 1;
            int _10873 = (_7667 == _1323[_7550].z) ? 0 : _7667;
            int _7682 = min((_7647 + 1), (_1323[_7550].w - 1));
            int _7684 = max(_7647, 0);
            float3 _7737 = float3(_7641.x);
            int _7557 = _7550 + 1;
            float2 _7769 = (_7615 * float2(_1323[_7557].zw)) - float2(0.5);
            float2 _7771 = floor(_7769);
            float2 _7774 = _7769 - _7771;
            int _7777 = int(_7771.x);
            int _7780 = int(_7771.y);
            int _10422;
            if (_7777 < 0)
            {
                _10422 = _7777 + _1323[_7557].z;
            }
            else
            {
                _10422 = _7777;
            }
            int _10423;
            if (_10422 >= _1323[_7557].z)
            {
                _10423 = _10422 - _1323[_7557].z;
            }
            else
            {
                _10423 = _10422;
            }
            int _7800 = _10423 + 1;
            int _10874 = (_7800 == _1323[_7557].z) ? 0 : _7800;
            int _7815 = min((_7780 + 1), (_1323[_7557].w - 1));
            int _7817 = max(_7780, 0);
            float3 _7870 = float3(_7774.x);
            float3 _7572 = mix(mix(mix(_1261.read(uint2((_1323[_7550].xy + int2(_10416, _7684))), 0).xyz, _1261.read(uint2((_1323[_7550].xy + int2(_10873, _7684))), 0).xyz, _7737), mix(_1261.read(uint2((_1323[_7550].xy + int2(_10416, _7682))), 0).xyz, _1261.read(uint2((_1323[_7550].xy + int2(_10873, _7682))), 0).xyz, _7737), float3(_7641.y)), mix(mix(_1261.read(uint2((_1323[_7557].xy + int2(_10423, _7817))), 0).xyz, _1261.read(uint2((_1323[_7557].xy + int2(_10874, _7817))), 0).xyz, _7870), mix(_1261.read(uint2((_1323[_7557].xy + int2(_10423, _7815))), 0).xyz, _1261.read(uint2((_1323[_7557].xy + int2(_10874, _7815))), 0).xyz, _7870), float3(_7774.y)), float3(_7547 - float(_7550))) * _226._m29.y;
            _10466 = fast::max(_10412, float3(0.0)) * _226._m29.y;
            _10454 = _7393.xy;
            _10430 = _7572;
        }
        else
        {
            float4 _7888 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10317) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7890 = _7888.x;
            float3 _7925 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10345.y * 0.5) + 0.5)) * _226._m8.w;
            _10466 = _7925;
            _10454 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7890 * _7890, exp2((-9.27999973297119140625) * _10381)) * _7890) + _7888.y)) + _7888.zw;
            _10430 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_3017, _10376).y * 0.5) + 0.5)) * _226._m8.w, _7925, float3(_10317));
        }
        bool _3511;
        if (_3063)
        {
            _3511 = _226._m33.z > 0.5;
        }
        else
        {
            _3511 = _3063;
        }
        float3 _10475;
        if (_3511)
        {
            float3 _10451;
            do
            {
                float _8004 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3028, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10317));
                if (_8004 <= 0.0)
                {
                    _10451 = _10430;
                    break;
                }
                float4 _8029 = _226._m30 * float4(in.m_2308 + ((_10345 - (_226._m31.xyz * dot(_10345, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _8042 = ((float2(_8029.x, -_8029.y) / float2(_8029.w)) * 0.5) + float2(0.5);
                float _8046 = _226._m32.z * _10317;
                float3 _10449;
                float _10450;
                _10450 = 0.0;
                _10449 = float3(0.0);
                for (int _10448 = 0; _10448 < 12; )
                {
                    float _8053 = float(_10448);
                    float _8061 = _8053 * 2.3999631404876708984375;
                    float2 _8073 = _8042 + (float2(cos(_8061) * _226._m33.y, sin(_8061)) * (sqrt((_8053 + 0.5) * 0.083333335816860198974609375) * _8046));
                    float2 _8078 = fast::min(_8073, float2(1.0) - _8073);
                    float _8084 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_8078.x, _8078.y));
                    float4 _8092 = _2623.sample(_1263, fast::clamp(_8073, float2(0.0), float2(1.0)), level(0.0));
                    float3 _8094 = _8092.xyz;
                    _10450 += (_8092.w * _8084);
                    _10449 += ((_8094 / (float3(1.0) - fast::min(_8094, float3(0.99500000476837158203125)))) * _8084);
                    _10448++;
                    continue;
                }
                _10451 = mix(_10430, (_10449 * float3(0.083333335816860198974609375)) + (_10430 * (1.0 - (_10450 * 0.083333335816860198974609375))), float3(_8004));
                break;
            } while(false);
            _10475 = _10451;
        }
        else
        {
            _10475 = _10430;
        }
        float3 _3531 = (_3323 * _10454.x) + float3(_10454.y);
        float3 _3547 = _10508 + (((((float3(1.0) - _3531) * _3317) * _10466) + (_3531 * _10475)) * _10494);
        float3 _10655;
        if (_226._m13.w > 0.5)
        {
            float2 _8158 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8186 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8158.y) * _226._m13.x) + _8158.x);
            uint _8188 = _8186 >> uint(2);
            uint _8190 = _8186 & 3u;
            uint _8194 = _2438._m0[_8188][_8190] & 65535u;
            uint _8196 = _2438._m0[_8188][_8190] >> uint(16);
            float3 _10608;
            _10608 = _3547;
            float3 _3647;
            spvUnsafeArray<float2, 3> _8604;
            spvUnsafeArray<float2, 3> _8605;
            spvUnsafeArray<float2, 3> _8817;
            spvUnsafeArray<float2, 3> _8818;
            for (uint _10511 = _8194; _10511 < (_8194 + _8196); _10608 = _3647, _10511++)
            {
                uint _8202 = _10511 / 3u;
                uint _8215 = (_2459._m0[_8202 >> uint(2)][_8202 & 3u] >> ((_10511 - (_8202 * 3u)) * 10u)) & 1023u;
                float3 _8232 = _2301._m0[_8215].xyz - in.m_2308;
                float _8235 = dot(_8232, _8232);
                float _8239 = _8235 * _2301._m0[_8215].w;
                float _8244 = fast::clamp(1.0 - (_8239 * _8239), 0.0, 1.0);
                float3 _8249 = _8232 * rsqrt(fast::max(_8235, 9.9999999392252902907785028219223e-09));
                float _8267 = fast::clamp((dot(-_8249, _2343._m0[_8215].xyz) * _2335._m0[_8215].w) + _2343._m0[_8215].w, 0.0, 1.0);
                float3 _8280 = _2335._m0[_8215].xyz * ((((_8244 * _8244) * _8267) * _8267) / fast::max(_8235, 9.9999997473787516355514526367188e-05));
                float3 _10606;
                if (_3033)
                {
                    float _10538;
                    do
                    {
                        uint _8316 = uint(_226._m21.z);
                        if (_8215 < _8316)
                        {
                            float _8338 = _226._m26[_8215].z * fast::max((_226._m15[_8215] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8362 = _226._m15[_8215] * float4((in.m_2308 + (_3028 * (_8338 * _226._m25.x))) + (_8249 * (_8338 * _226._m25.y)), 1.0);
                            float _8364 = _8362.w;
                            if (_8364 <= 0.0)
                            {
                                _10538 = 1.0;
                                break;
                            }
                            float3 _8373 = _8362.xyz / float3(_8364);
                            float _8375 = _8373.x;
                            bool _8376 = _8375 < 0.0;
                            bool _8383;
                            if (!_8376)
                            {
                                _8383 = _8375 > 1.0;
                            }
                            else
                            {
                                _8383 = _8376;
                            }
                            bool _8390;
                            if (!_8383)
                            {
                                _8390 = _8373.y < 0.0;
                            }
                            else
                            {
                                _8390 = _8383;
                            }
                            bool _8397;
                            if (!_8390)
                            {
                                _8397 = _8373.y > 1.0;
                            }
                            else
                            {
                                _8397 = _8390;
                            }
                            bool _8404;
                            if (!_8397)
                            {
                                _8404 = _8373.z > 1.0;
                            }
                            else
                            {
                                _8404 = _8397;
                            }
                            if (_8404)
                            {
                                _10538 = 1.0;
                                break;
                            }
                            float _8410 = _8373.z;
                            float2 _8576 = _226._m22.xy * 0.5;
                            float2 _8581 = _226._m26[_8215].xy + (_8373.xy * _226._m23.zw);
                            float4 _8594 = float4(_226._m26[_8215].xy + _8576, (_226._m26[_8215].xy + _226._m23.zw) - _8576);
                            float _10537;
                            do
                            {
                                int _8620 = int(_226._m22.z);
                                if (_8620 <= 0)
                                {
                                    float2 _8630 = fast::clamp(_8581, _8594.xy, _8594.zw);
                                    _10537 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8630, _8410).xy, _8410);
                                    break;
                                }
                                float2 _8643 = (_8581 / _226._m22.xy) + float2(0.5);
                                float2 _8644 = floor(_8643);
                                float2 _8649 = _8643 - _8644;
                                float2 _8652 = _8644 - float2(0.5);
                                bool _8656 = _8620 == 1;
                                if (_8656)
                                {
                                    float2 _8659 = _8649 * 2.0;
                                    _8604[0] = float2(3.0) - _8659;
                                    _8604[1] = float2(1.0) + _8659;
                                    _8605[0] = ((float2(2.0) - _8649) / _8604[0]) - float2(1.0);
                                    _8605[1] = (_8649 / _8604[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8686 = _8649 * 3.0;
                                    _8604[0] = float2(4.0) - _8686;
                                    _8604[1] = float2(7.0);
                                    _8604[2] = float2(1.0) + _8686;
                                    _8605[0] = ((float2(3.0) - (_8649 * 2.0)) / _8604[0]) - float2(2.0);
                                    _8605[1] = (float2(3.0) + _8649) / _8604[1];
                                    _8605[2] = (_8649 / _8604[2]) + float2(2.0);
                                }
                                int _10876 = _8656 ? 2 : 3;
                                int _10527;
                                float _10530;
                                _10530 = 0.0;
                                _10527 = 0;
                                float _10536;
                                for (; _10527 < _10876; _10530 = _10536, _10527++)
                                {
                                    _10536 = _10530;
                                    for (int _10533 = 0; _10533 < _10876; )
                                    {
                                        _10536 += ((_8604[_10533].x * _8604[_10527].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8652 + float2(_8605[_10533].x, _8605[_10527].y)), _8594.xy, _8594.zw), _8410).xy, _8410));
                                        _10533++;
                                        continue;
                                    }
                                }
                                _10537 = _10530 * (_8656 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10538 = _10537;
                            break;
                        }
                        uint _8420 = _8215 - _8316;
                        if (_8420 >= uint(_226._m21.w))
                        {
                            _10538 = 1.0;
                            break;
                        }
                        float _8441 = _226._m27[_8420].w * length(in.m_2308 - _226._m27[_8420].xyz);
                        float3 _8459 = ((in.m_2308 + (_3028 * (_8441 * _226._m25.x))) + (_8249 * (_8441 * _226._m25.y))) - _226._m27[_8420].xyz;
                        float3 _8461 = abs(_8459);
                        float _8463 = _8461.x;
                        float _8465 = _8461.y;
                        bool _8466 = _8463 >= _8465;
                        bool _8474;
                        if (_8466)
                        {
                            _8474 = _8463 >= _8461.z;
                        }
                        else
                        {
                            _8474 = _8466;
                        }
                        float _10512;
                        int _10514;
                        if (_8474)
                        {
                            _10514 = (_8459.x > 0.0) ? 0 : 1;
                            _10512 = _8463;
                        }
                        else
                        {
                            float _8486 = _8461.z;
                            bool _8487 = _8465 >= _8486;
                            int _10515;
                            if (_8487)
                            {
                                _10515 = (_8459.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10515 = (_8459.z > 0.0) ? 4 : 5;
                            }
                            _10514 = _10515;
                            _10512 = _8487 ? _8465 : _8486;
                        }
                        if (_10512 <= 0.0)
                        {
                            _10538 = 1.0;
                            break;
                        }
                        float2 _8524 = float2(dot(_8459, _904[_10514]), dot(_8459, _913[_10514])) / float2(_10512 * _226._m24.z);
                        float _8531 = _226._m28[_8420].z + (_226._m28[_8420].w / _10512);
                        if (_8531 > 1.0)
                        {
                            _10538 = 1.0;
                            break;
                        }
                        float2 _8549 = _226._m28[_8420].xy + (float2(float(spvSMod(_10514, 3)), float(_10514 / 3)) * _226._m24.xy);
                        float2 _8789 = _226._m22.xy * 0.5;
                        float2 _8794 = _8549 + (float2(0.5 + (0.5 * _8524.x), 0.5 - (0.5 * _8524.y)) * _226._m24.xy);
                        float4 _8807 = float4(_8549 + _8789, (_8549 + _226._m24.xy) - _8789);
                        float _10526;
                        do
                        {
                            int _8833 = int(_226._m22.z);
                            if (_8833 <= 0)
                            {
                                _10526 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8794, _8807.xy, _8807.zw), _8531).xy, _8531);
                                break;
                            }
                            float2 _8856 = (_8794 / _226._m22.xy) + float2(0.5);
                            float2 _8857 = floor(_8856);
                            float2 _8862 = _8856 - _8857;
                            float2 _8865 = _8857 - float2(0.5);
                            bool _8869 = _8833 == 1;
                            if (_8869)
                            {
                                float2 _8872 = _8862 * 2.0;
                                _8817[0] = float2(3.0) - _8872;
                                _8817[1] = float2(1.0) + _8872;
                                _8818[0] = ((float2(2.0) - _8862) / _8817[0]) - float2(1.0);
                                _8818[1] = (_8862 / _8817[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8899 = _8862 * 3.0;
                                _8817[0] = float2(4.0) - _8899;
                                _8817[1] = float2(7.0);
                                _8817[2] = float2(1.0) + _8899;
                                _8818[0] = ((float2(3.0) - (_8862 * 2.0)) / _8817[0]) - float2(2.0);
                                _8818[1] = (float2(3.0) + _8862) / _8817[1];
                                _8818[2] = (_8862 / _8817[2]) + float2(2.0);
                            }
                            int _10879 = _8869 ? 2 : 3;
                            int _10516;
                            float _10519;
                            _10519 = 0.0;
                            _10516 = 0;
                            float _10525;
                            for (; _10516 < _10879; _10519 = _10525, _10516++)
                            {
                                _10525 = _10519;
                                for (int _10522 = 0; _10522 < _10879; )
                                {
                                    _10525 += ((_8817[_10522].x * _8817[_10516].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8865 + float2(_8818[_10522].x, _8818[_10516].y)), _8807.xy, _8807.zw), _8531).xy, _8531));
                                    _10522++;
                                    continue;
                                }
                            }
                            _10526 = _10519 * (_8869 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10538 = _10526;
                        break;
                    } while(false);
                    _10606 = _8280 * _10538;
                }
                else
                {
                    _10606 = _8280;
                }
                float3 _3599 = fast::normalize(_8249 + _3017);
                float _3604 = fast::clamp(dot(_10345, _8249), 0.0, 1.0);
                float _3609 = fast::clamp(dot(_10345, _3599), 0.0, 1.0);
                float3 _9004 = _3323 + (_7319 * powr(1.0 - fast::clamp(dot(_3017, _3599), 0.0, 1.0), 5.0));
                float _9018 = ((_3609 * _3609) * _7334) + 1.0;
                _3647 = _10608 + (((((float3(1.0) - _9004) * _3317) + ((_9004 * ((_7329 / ((3.1415927410125732421875 * _9018) * _9018)) * (0.5 / fast::max((_3604 * _7360) + (_10381 * sqrt(((_3604 * _3604) * _7356) + _7329)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3604) * _10606);
            }
            _10655 = _10608;
        }
        else
        {
            _10655 = _3547;
        }
        _10652 = _10655;
    }
    float4 _3664 = _3659.sample(_1263, _2690);
    float _3682 = -length(_3016);
    float _10697;
    if (_226._m9.w != 0.0)
    {
        float _3706 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10694;
        if (abs(_3706) < 9.9999997473787516355514526367188e-05)
        {
            _10694 = 1.0 - (0.5 * _3706);
        }
        else
        {
            _10694 = (1.0 - exp(fast::min(-_3706, 60.0))) / _3706;
        }
        _10697 = 1.0 - exp((_3682 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10694);
    }
    else
    {
        _10697 = 1.0 - exp(_3682 * _226._m7.w);
    }
    float3 _3757 = mix(mix(_10652, _10326, float3(_1613._m1.y)) + ((_1613._m5.xyz * _3664.xyz) * (float3(1.0) + in.m_3030.yzw)), _226._m7.xyz, float3(_10697));
    float3 _10698;
    if (_226._m33.w > 0.5)
    {
        _10698 = _3757 / (float3(1.0) + _3757);
    }
    else
    {
        _10698 = _3757;
    }
    out.m_3769 = float4(_10698, (in.m_2709.w * _1613._m0.w) * _9475.w);
    float2 _10699;
    do
    {
        if (in.m_3779.w <= 0.0)
        {
            _10699 = float2(0.0);
            break;
        }
        _10699 = ((in.m_3779.xy / float2(in.m_3779.w)) - (in.m_3778.xy / float2(in.m_3778.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3777 = _10699;
    return out;
}

