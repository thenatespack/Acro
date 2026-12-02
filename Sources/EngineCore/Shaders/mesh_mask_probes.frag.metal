// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 33d5c91b34e2e364
// glsl-fnv1a64: 5c6be677d8a5c6fa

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

constant float3 _22667 = {};
constant float2 _22705 = {};
constant float4 _22720 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5258 [[color(0)]];
    float2 m_5266 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4335 [[user(locn5)]];
    float4 m_5267 [[user(locn6)]];
    float4 m_5268 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4401 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5111 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22636;
    float3 _22654;
    float3 _22674;
    float2 _22693;
    float4 _22712;
    float2 _22737;
    float4 _22757;
    float2 _22784;
    float4 _22806;
    if (_3987)
    {
        float3 _5368 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5374 = fast::max(abs(_5368) - float3(0.5), float3(0.0));
        float3 _5377 = _5374 * _5374;
        float3 _5389 = _5377 / float3(fast::max((_5377.x + _5377.y) + _5377.z, 9.9999999392252902907785028219223e-09));
        float3 _5392 = in.m_3014 * _2910._m7.x;
        float3 _5394 = dfdx(in.m_3014);
        float3 _5396 = _5394 * _2910._m7.x;
        float3 _5398 = dfdy(in.m_3014);
        float3 _5400 = _5398 * _2910._m7.x;
        bool _5459 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22624;
        if (_5459)
        {
            _22624 = _5392.yz;
        }
        else
        {
            _22624 = float2(_5392.z, -_5392.y);
        }
        float2 _5408 = _22624 + _2910._m7.zw;
        bool _5476 = _2910._m7.y > 1.5;
        float2 _22625;
        if (_5476)
        {
            _22625 = _5392.zx;
        }
        else
        {
            _22625 = _5392.xz;
        }
        float2 _5413 = _22625 + _2910._m7.zw;
        float2 _22626;
        if (_5459)
        {
            _22626 = _5392.yx;
        }
        else
        {
            _22626 = float2(_5392.x, -_5392.y);
        }
        float2 _5418 = _22626 + _2910._m7.zw;
        float2 _22627;
        if (_5459)
        {
            _22627 = _5396.yz;
        }
        else
        {
            _22627 = float2(_5396.z, -_5396.y);
        }
        float2 _22628;
        if (_5459)
        {
            _22628 = _5400.yz;
        }
        else
        {
            _22628 = float2(_5400.z, -_5400.y);
        }
        float4 _5429 = float4(_22627, _22628);
        float2 _22629;
        if (_5476)
        {
            _22629 = _5396.zx;
        }
        else
        {
            _22629 = _5396.xz;
        }
        float2 _22630;
        if (_5476)
        {
            _22630 = _5400.zx;
        }
        else
        {
            _22630 = _5400.xz;
        }
        float4 _5440 = float4(_22629, _22630);
        float2 _22631;
        if (_5459)
        {
            _22631 = _5396.yx;
        }
        else
        {
            _22631 = float2(_5396.x, -_5396.y);
        }
        float2 _22632;
        if (_5459)
        {
            _22632 = _5400.yx;
        }
        else
        {
            _22632 = float2(_5400.x, -_5400.y);
        }
        float4 _5451 = float4(_22631, _22632);
        float _5615 = _5389.x;
        float4 _22633;
        if (_5615 > 0.0)
        {
            _22633 = _3993.sample(_2567, _5408, gradient2d(_5429.xy, _5429.zw)) * _5615;
        }
        else
        {
            _22633 = float4(0.0);
        }
        float _5634 = _5389.y;
        float4 _22634;
        if (_5634 > 0.0)
        {
            _22634 = _22633 + (_3993.sample(_2567, _5413, gradient2d(_5440.xy, _5440.zw)) * _5634);
        }
        else
        {
            _22634 = _22633;
        }
        float _5653 = _5389.z;
        float4 _22635;
        if (_5653 > 0.0)
        {
            _22635 = _22634 + (_3993.sample(_2567, _5418, gradient2d(_5451.xy, _5451.zw)) * _5653);
        }
        else
        {
            _22635 = _22634;
        }
        _22806 = _5451;
        _22784 = _5418;
        _22757 = _5440;
        _22737 = _5413;
        _22712 = _5429;
        _22693 = _5408;
        _22674 = _5389;
        _22654 = _5368;
        _22636 = _22635;
    }
    else
    {
        _22806 = _22720;
        _22784 = _22705;
        _22757 = _22720;
        _22737 = _22705;
        _22712 = _22720;
        _22693 = _22705;
        _22674 = _22667;
        _22654 = _22667;
        _22636 = _3993.sample(_2567, _3983);
    }
    float3 _4011 = (in.m_4002.xyz * _2910._m0.xyz) * _22636.xyz;
    if ((_2910._m0.w * _22636.w) < _2910._m6.x)
    {
        discard_fragment();
    }
    float3 _22639;
    if (_2910._m1.x > 0.5)
    {
        float2 _4045 = floor(in.m_3602.xz * float2(0.5));
        _22639 = _4011 * ((mod(abs(_4045.x + _4045.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22639 = _4011;
    }
    float3 _22921;
    float _23376;
    float2 _23435;
    if (_2910._m3.w > 0.5)
    {
        float3 _5730;
        float2 _5737;
        float _22637;
        do
        {
            float3 _5701 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5704 = floor(_5701 * float3(1.52587890625e-05));
            float3 _5709 = _5701 - (_5704 * 65536.0);
            float3 _5712 = floor(_5709 * float3(0.00390625));
            float3 _5720 = _5709 - (_5712 * 256.0);
            _5730 = (float3(_5720.x, _5712.x, _5704.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5737 = float2(_5720.y, _5712.y) * float2(0.0039215688593685626983642578125);
            float _5740 = _5704.y - 128.0;
            float _5746 = floor(_5740 * 0.03125) * 0.3333333432674407958984375;
            float3 _5752 = fast::normalize(in.m_2980);
            float _5756 = dot(_5752, in.m_2986.xyz);
            float _5768 = (_5756 / fast::max(length(in.m_2986.xyz - (_5752 * _5756)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5768) < (-2.0))
            {
                _22637 = 0.0;
                break;
            }
            float3 _5776 = in.m_3014 * (4.0 * exp2(mod(_5740, 32.0) * 0.3333333432674407958984375));
            float3 _5820 = floor(_5776);
            float3 _5823 = _5776 - _5820;
            float3 _5831 = (_5823 * _5823) * (float3(3.0) - (_5823 * 2.0));
            uint3 _5898 = uint3(int3(_5820));
            uint _5911 = (((_5898.x * 1597334677u) ^ (_5898.y * 3812015801u)) ^ (_5898.z * 2798796415u)) * 1597334677u;
            uint3 _5926 = uint3(int3(_5820 + float3(1.0, 0.0, 0.0)));
            uint _5939 = (((_5926.x * 1597334677u) ^ (_5926.y * 3812015801u)) ^ (_5926.z * 2798796415u)) * 1597334677u;
            float _5840 = _5831.x;
            uint3 _5954 = uint3(int3(_5820 + float3(0.0, 1.0, 0.0)));
            uint _5967 = (((_5954.x * 1597334677u) ^ (_5954.y * 3812015801u)) ^ (_5954.z * 2798796415u)) * 1597334677u;
            uint3 _5982 = uint3(int3(_5820 + float3(1.0, 1.0, 0.0)));
            uint _5995 = (((_5982.x * 1597334677u) ^ (_5982.y * 3812015801u)) ^ (_5982.z * 2798796415u)) * 1597334677u;
            float _5856 = _5831.y;
            uint3 _6010 = uint3(int3(_5820 + float3(0.0, 0.0, 1.0)));
            uint _6023 = (((_6010.x * 1597334677u) ^ (_6010.y * 3812015801u)) ^ (_6010.z * 2798796415u)) * 1597334677u;
            uint3 _6038 = uint3(int3(_5820 + float3(1.0, 0.0, 1.0)));
            uint _6051 = (((_6038.x * 1597334677u) ^ (_6038.y * 3812015801u)) ^ (_6038.z * 2798796415u)) * 1597334677u;
            uint3 _6066 = uint3(int3(_5820 + float3(0.0, 1.0, 1.0)));
            uint _6079 = (((_6066.x * 1597334677u) ^ (_6066.y * 3812015801u)) ^ (_6066.z * 2798796415u)) * 1597334677u;
            uint3 _6094 = uint3(int3(_5820 + float3(1.0)));
            uint _6107 = (((_6094.x * 1597334677u) ^ (_6094.y * 3812015801u)) ^ (_6094.z * 2798796415u)) * 1597334677u;
            float3 _5782 = (_5776 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6133 = floor(_5782);
            float3 _6136 = _5782 - _6133;
            float3 _6144 = (_6136 * _6136) * (float3(3.0) - (_6136 * 2.0));
            uint3 _6211 = uint3(int3(_6133));
            uint _6224 = (((_6211.x * 1597334677u) ^ (_6211.y * 3812015801u)) ^ (_6211.z * 2798796415u)) * 1597334677u;
            uint3 _6239 = uint3(int3(_6133 + float3(1.0, 0.0, 0.0)));
            uint _6252 = (((_6239.x * 1597334677u) ^ (_6239.y * 3812015801u)) ^ (_6239.z * 2798796415u)) * 1597334677u;
            float _6153 = _6144.x;
            uint3 _6267 = uint3(int3(_6133 + float3(0.0, 1.0, 0.0)));
            uint _6280 = (((_6267.x * 1597334677u) ^ (_6267.y * 3812015801u)) ^ (_6267.z * 2798796415u)) * 1597334677u;
            uint3 _6295 = uint3(int3(_6133 + float3(1.0, 1.0, 0.0)));
            uint _6308 = (((_6295.x * 1597334677u) ^ (_6295.y * 3812015801u)) ^ (_6295.z * 2798796415u)) * 1597334677u;
            float _6169 = _6144.y;
            uint3 _6323 = uint3(int3(_6133 + float3(0.0, 0.0, 1.0)));
            uint _6336 = (((_6323.x * 1597334677u) ^ (_6323.y * 3812015801u)) ^ (_6323.z * 2798796415u)) * 1597334677u;
            uint3 _6351 = uint3(int3(_6133 + float3(1.0, 0.0, 1.0)));
            uint _6364 = (((_6351.x * 1597334677u) ^ (_6351.y * 3812015801u)) ^ (_6351.z * 2798796415u)) * 1597334677u;
            uint3 _6379 = uint3(int3(_6133 + float3(0.0, 1.0, 1.0)));
            uint _6392 = (((_6379.x * 1597334677u) ^ (_6379.y * 3812015801u)) ^ (_6379.z * 2798796415u)) * 1597334677u;
            uint3 _6407 = uint3(int3(_6133 + float3(1.0)));
            uint _6420 = (((_6407.x * 1597334677u) ^ (_6407.y * 3812015801u)) ^ (_6407.z * 2798796415u)) * 1597334677u;
            float _5787 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5746);
            float _5791 = ((mix(mix(mix(float((_5911 ^ (_5911 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5939 ^ (_5939 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5840), mix(float((_5967 ^ (_5967 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5995 ^ (_5995 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5840), _5856), mix(mix(float((_6023 ^ (_6023 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6051 ^ (_6051 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5840), mix(float((_6079 ^ (_6079 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6107 ^ (_6107 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5840), _5856), _5831.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6224 ^ (_6224 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6252 ^ (_6252 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6153), mix(float((_6280 ^ (_6280 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6308 ^ (_6308 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6153), _6169), mix(mix(float((_6336 ^ (_6336 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6364 ^ (_6364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6153), mix(float((_6392 ^ (_6392 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6420 ^ (_6420 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6153), _6169), _6144.z) * 0.3499999940395355224609375)) - 0.5;
            _22637 = smoothstep(-_5787, _5787, (_5768 + (-24.450000762939453125)) + (_5791 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5746)));
            break;
        } while(false);
        _23435 = _5737;
        _23376 = _22637;
        _22921 = mix(_22639, (in.m_4002.xyz * _5730) * mix(float3(1.0), _22636.xyz * 2.0, float3(0.5)), float3(_22637));
    }
    else
    {
        _23435 = float2(0.0);
        _23376 = 0.0;
        _22921 = _22639;
    }
    float3 _4087 = fast::normalize(in.m_2980);
    bool _4091 = _2910._m6.w < (-0.5);
    float3 _22643;
    float3 _22651;
    float4 _23274;
    if (_4091)
    {
        float4 _4101 = _3916.sample(_2567, in.m_3969);
        float3 _4111 = in.m_2986.xyz - (_4087 * dot(_4087, in.m_2986.xyz));
        float3 _22642;
        if (dot(_4111, _4111) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4119 = fast::normalize(_4111);
            _22642 = fast::normalize(((_4119 * ((_4101.x * 2.0) - 1.0)) + ((cross(_4087, _4119) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * ((_4101.y * 2.0) - 1.0))) + (_4087 * ((_4101.z * 2.0) - 1.0)));
        }
        else
        {
            _22642 = _4087;
        }
        float3 _22669;
        if (_3987)
        {
            _22669 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * _22642);
        }
        else
        {
            _22669 = _22654;
        }
        _23274 = _4101;
        _22651 = _22669;
        _22643 = _22642;
    }
    else
    {
        _23274 = float4(0.5, 0.5, 1.0, 1.0);
        _22651 = _22654;
        _22643 = _4087;
    }
    bool _4175 = _2910._m6.y > 0.5;
    float3 _22829;
    if (_4175 && _3987)
    {
        bool _6467 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6470 = sign(_22651 + float3(9.9999999747524270787835121154785e-07));
        float3 _22775;
        if (_22674.x > 0.0)
        {
            bool3 _6476 = bool3(_6467);
            float3 _6477 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6476);
            float3 _6480 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6476);
            float3 _6485 = float3(_6470.x, 0.0, 0.0);
            float4 _6598 = _3378.sample(_2567, _22693, gradient2d(_22712.xy, _22712.zw));
            float3 _22725;
            if (_2910._m6.z > 0.5)
            {
                float2 _22724;
                if (_2910._m6.z > 1.5)
                {
                    _22724 = _6598.xw;
                }
                else
                {
                    _22724 = _6598.xy;
                }
                float2 _6660 = (_22724 * 2.0) - float2(1.0);
                _22725 = float3(_6660, sqrt(fast::clamp(1.0 - dot(_6660, _6660), 0.0, 1.0)));
            }
            else
            {
                _22725 = (_6598.xyz * 2.0) - float3(1.0);
            }
            float2 _6682 = _22725.xy * _2910._m4.z;
            float3 _21211 = _22725;
            _21211.x = _6682.x;
            _21211.y = _6682.y;
            float3 _6610 = float3(dot(_22651, _6477), dot(_22651, _6480), dot(_22651, _6485)) + float3(0.0, 0.0, 1.0);
            float3 _6612 = _21211 * float3(-1.0, -1.0, 1.0);
            float3 _6623 = ((_6610 * dot(_6610, _6612)) / float3(_6610.z)) - _6612;
            _22775 = (((_6477 * _6623.x) + (_6480 * _6623.y)) + (_6485 * _6623.z)) * _22674.x;
        }
        else
        {
            _22775 = float3(0.0);
        }
        float3 _22824;
        if (_22674.y > 0.0)
        {
            bool3 _6501 = bool3(_2910._m7.y > 1.5);
            float3 _6502 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6501);
            float3 _6506 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6501);
            float3 _6511 = float3(0.0, _6470.y, 0.0);
            float4 _6703 = _3378.sample(_2567, _22737, gradient2d(_22757.xy, _22757.zw));
            float3 _22769;
            if (_2910._m6.z > 0.5)
            {
                float2 _22768;
                if (_2910._m6.z > 1.5)
                {
                    _22768 = _6703.xw;
                }
                else
                {
                    _22768 = _6703.xy;
                }
                float2 _6765 = (_22768 * 2.0) - float2(1.0);
                _22769 = float3(_6765, sqrt(fast::clamp(1.0 - dot(_6765, _6765), 0.0, 1.0)));
            }
            else
            {
                _22769 = (_6703.xyz * 2.0) - float3(1.0);
            }
            float2 _6787 = _22769.xy * _2910._m4.z;
            float3 _21222 = _22769;
            _21222.x = _6787.x;
            _21222.y = _6787.y;
            float3 _6715 = float3(dot(_22651, _6502), dot(_22651, _6506), dot(_22651, _6511)) + float3(0.0, 0.0, 1.0);
            float3 _6717 = _21222 * float3(-1.0, -1.0, 1.0);
            float3 _6728 = ((_6715 * dot(_6715, _6717)) / float3(_6715.z)) - _6717;
            _22824 = _22775 + ((((_6502 * _6728.x) + (_6506 * _6728.y)) + (_6511 * _6728.z)) * _22674.y);
        }
        else
        {
            _22824 = _22775;
        }
        float3 _22825;
        if (_22674.z > 0.0)
        {
            bool3 _6526 = bool3(_6467);
            float3 _6527 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6526);
            float3 _6530 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6526);
            float3 _6535 = float3(0.0, 0.0, _6470.z);
            float4 _6808 = _3378.sample(_2567, _22784, gradient2d(_22806.xy, _22806.zw));
            float3 _22818;
            if (_2910._m6.z > 0.5)
            {
                float2 _22817;
                if (_2910._m6.z > 1.5)
                {
                    _22817 = _6808.xw;
                }
                else
                {
                    _22817 = _6808.xy;
                }
                float2 _6870 = (_22817 * 2.0) - float2(1.0);
                _22818 = float3(_6870, sqrt(fast::clamp(1.0 - dot(_6870, _6870), 0.0, 1.0)));
            }
            else
            {
                _22818 = (_6808.xyz * 2.0) - float3(1.0);
            }
            float2 _6892 = _22818.xy * _2910._m4.z;
            float3 _21233 = _22818;
            _21233.x = _6892.x;
            _21233.y = _6892.y;
            float3 _6820 = float3(dot(_22651, _6527), dot(_22651, _6530), dot(_22651, _6535)) + float3(0.0, 0.0, 1.0);
            float3 _6822 = _21233 * float3(-1.0, -1.0, 1.0);
            float3 _6833 = ((_6820 * dot(_6820, _6822)) / float3(_6820.z)) - _6822;
            _22825 = _22824 + ((((_6527 * _6833.x) + (_6530 * _6833.y)) + (_6535 * _6833.z)) * _22674.z);
        }
        else
        {
            _22825 = _22824;
        }
        float3 _6556 = cross(in.m_3122, in.m_3124);
        _22829 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6556) * _22825) * ((dot(_6556, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22830;
        if (_4175)
        {
            float3 _4196 = in.m_2986.xyz - (_22643 * dot(_22643, in.m_2986.xyz));
            float3 _22831;
            if (dot(_4196, _4196) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4204 = fast::normalize(_4196);
                float4 _4219 = _3378.sample(_2567, _3983);
                float3 _22646;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22645;
                    if (_2910._m6.z > 1.5)
                    {
                        _22645 = _4219.xw;
                    }
                    else
                    {
                        _22645 = _4219.xy;
                    }
                    float2 _4240 = (_22645 * 2.0) - float2(1.0);
                    _22646 = float3(_4240, sqrt(fast::clamp(1.0 - dot(_4240, _4240), 0.0, 1.0)));
                }
                else
                {
                    _22646 = (_4219.xyz * 2.0) - float3(1.0);
                }
                float2 _4262 = _22646.xy * _2910._m4.z;
                _22831 = fast::normalize(((_4204 * _4262.x) + ((cross(_22643, _4204) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4262.y)) + (_22643 * _22646.z));
            }
            else
            {
                _22831 = _22643;
            }
            _22830 = _22831;
        }
        else
        {
            _22830 = _22643;
        }
        _22829 = _22830;
    }
    bool _4285 = _2910._m5.w > 0.5;
    float _22826;
    if (_4285)
    {
        _22826 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22826 = 0.0;
    }
    bool _4303;
    if (_4285)
    {
        _4303 = !gl_FrontFacing;
    }
    else
    {
        _4303 = _4285;
    }
    float3 _23506;
    if (_4303 && (_22826 <= 0.0))
    {
        _23506 = -_22829;
    }
    else
    {
        _23506 = _22829;
    }
    float3 _4315 = fast::normalize(_317._m4.xyz);
    float3 _4321 = _317._m6.xyz - in.m_3602;
    float3 _4322 = fast::normalize(_4321);
    float3 _4327 = fast::normalize(_4315 + _4322);
    float3 _4333 = _4087 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4338 = in.m_4335.x > 0.5;
    float3 _23487;
    float _23553;
    if ((_317._m5.w > 0.5) && _4338)
    {
        float _22887;
        float3 _22888;
        do
        {
            int _6918 = int(_317._m21.x);
            float _6926 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22832;
            _22832 = 0;
            for (;;)
            {
                bool _6932 = _22832 < (_6918 - 1);
                bool _6940;
                if (_6932)
                {
                    _6940 = _6926 > _317._m16[_22832];
                }
                else
                {
                    _6940 = _6932;
                }
                if (_6940)
                {
                    _22832++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6926 > _317._m16[_22832])
            {
                _22888 = float3(1.0);
                _22887 = 1.0;
                break;
            }
            float _22845;
            do
            {
                float4 _7042 = _317._m14[_22832] * float4(in.m_3602 + (_4333 * _317._m18[_22832]), 1.0);
                float _7045 = _7042.x;
                bool _7046 = _7045 < 0.0;
                bool _7053;
                if (!_7046)
                {
                    _7053 = _7045 > 1.0;
                }
                else
                {
                    _7053 = _7046;
                }
                bool _7060;
                if (!_7053)
                {
                    _7060 = _7042.y < 0.0;
                }
                else
                {
                    _7060 = _7053;
                }
                bool _7067;
                if (!_7060)
                {
                    _7067 = _7042.y > 1.0;
                }
                else
                {
                    _7067 = _7060;
                }
                if (_7067)
                {
                    _22845 = 1.0;
                    break;
                }
                float2 _7080 = float2(float(_22832 & 1), float(_22832 >> 1)) * _317._m23.xy;
                float _7087 = fast::min(_7042.z, 1.0) - _317._m19[_22832];
                float2 _7106 = _317._m22.xy * 0.5;
                float2 _7111 = _7080 + (_7042.xy * _317._m23.xy);
                float4 _7124 = float4(_7080 + _7106, (_7080 + _317._m23.xy) - _7106);
                float _22844;
                do
                {
                    int _7150 = int(_317._m22.z);
                    if (_7150 <= 0)
                    {
                        _22844 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7111, _7124.xy, _7124.zw), _7087).xy, _7087);
                        break;
                    }
                    float2 _7173 = (_7111 / _317._m22.xy) + float2(0.5);
                    float2 _7174 = floor(_7173);
                    float2 _7179 = _7173 - _7174;
                    float2 _7182 = _7174 - float2(0.5);
                    bool _7186 = _7150 == 1;
                    spvUnsafeArray<float2, 3> _7134;
                    spvUnsafeArray<float2, 3> _7135;
                    if (_7186)
                    {
                        float2 _7189 = _7179 * 2.0;
                        _7134[0] = float2(3.0) - _7189;
                        _7134[1] = float2(1.0) + _7189;
                        _7135[0] = ((float2(2.0) - _7179) / _7134[0]) - float2(1.0);
                        _7135[1] = (_7179 / _7134[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7216 = _7179 * 3.0;
                        _7134[0] = float2(4.0) - _7216;
                        _7134[1] = float2(7.0);
                        _7134[2] = float2(1.0) + _7216;
                        _7135[0] = ((float2(3.0) - (_7179 * 2.0)) / _7134[0]) - float2(2.0);
                        _7135[1] = (float2(3.0) + _7179) / _7134[1];
                        _7135[2] = (_7179 / _7134[2]) + float2(2.0);
                    }
                    int _24783 = _7186 ? 2 : 3;
                    int _22834;
                    float _22837;
                    _22837 = 0.0;
                    _22834 = 0;
                    float _22843;
                    for (; _22834 < _24783; _22837 = _22843, _22834++)
                    {
                        _22843 = _22837;
                        for (int _22840 = 0; _22840 < _24783; )
                        {
                            _22843 += ((_7134[_22840].x * _7134[_22834].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7182 + float2(_7135[_22840].x, _7135[_22834].y)), _7124.xy, _7124.zw), _7087).xy, _7087));
                            _22840++;
                            continue;
                        }
                    }
                    _22844 = _22837 * (_7186 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22845 = _22844;
                break;
            } while(false);
            float3 _22882;
            float _22885;
            if (_6926 > _317._m17[_22832])
            {
                float _6980 = (_6926 - _317._m17[_22832]) / (_317._m16[_22832] - _317._m17[_22832]);
                int _6982 = _22832 + 1;
                float3 _22883;
                float _22886;
                if (_6982 < _6918)
                {
                    float _22865;
                    do
                    {
                        float4 _7329 = _317._m14[_6982] * float4(in.m_3602 + (_4333 * _317._m18[_6982]), 1.0);
                        float _7332 = _7329.x;
                        bool _7333 = _7332 < 0.0;
                        bool _7340;
                        if (!_7333)
                        {
                            _7340 = _7332 > 1.0;
                        }
                        else
                        {
                            _7340 = _7333;
                        }
                        bool _7347;
                        if (!_7340)
                        {
                            _7347 = _7329.y < 0.0;
                        }
                        else
                        {
                            _7347 = _7340;
                        }
                        bool _7354;
                        if (!_7347)
                        {
                            _7354 = _7329.y > 1.0;
                        }
                        else
                        {
                            _7354 = _7347;
                        }
                        if (_7354)
                        {
                            _22865 = 1.0;
                            break;
                        }
                        float2 _7367 = float2(float(_6982 & 1), float(_6982 >> 1)) * _317._m23.xy;
                        float _7374 = fast::min(_7329.z, 1.0) - _317._m19[_6982];
                        float2 _7393 = _317._m22.xy * 0.5;
                        float2 _7398 = _7367 + (_7329.xy * _317._m23.xy);
                        float4 _7411 = float4(_7367 + _7393, (_7367 + _317._m23.xy) - _7393);
                        float _22864;
                        do
                        {
                            int _7437 = int(_317._m22.z);
                            if (_7437 <= 0)
                            {
                                _22864 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7398, _7411.xy, _7411.zw), _7374).xy, _7374);
                                break;
                            }
                            float2 _7460 = (_7398 / _317._m22.xy) + float2(0.5);
                            float2 _7461 = floor(_7460);
                            float2 _7466 = _7460 - _7461;
                            float2 _7469 = _7461 - float2(0.5);
                            bool _7473 = _7437 == 1;
                            spvUnsafeArray<float2, 3> _7421;
                            spvUnsafeArray<float2, 3> _7422;
                            if (_7473)
                            {
                                float2 _7476 = _7466 * 2.0;
                                _7421[0] = float2(3.0) - _7476;
                                _7421[1] = float2(1.0) + _7476;
                                _7422[0] = ((float2(2.0) - _7466) / _7421[0]) - float2(1.0);
                                _7422[1] = (_7466 / _7421[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7503 = _7466 * 3.0;
                                _7421[0] = float2(4.0) - _7503;
                                _7421[1] = float2(7.0);
                                _7421[2] = float2(1.0) + _7503;
                                _7422[0] = ((float2(3.0) - (_7466 * 2.0)) / _7421[0]) - float2(2.0);
                                _7422[1] = (float2(3.0) + _7466) / _7421[1];
                                _7422[2] = (_7466 / _7421[2]) + float2(2.0);
                            }
                            int _24785 = _7473 ? 2 : 3;
                            int _22854;
                            float _22857;
                            _22857 = 0.0;
                            _22854 = 0;
                            float _22863;
                            for (; _22854 < _24785; _22857 = _22863, _22854++)
                            {
                                _22863 = _22857;
                                for (int _22860 = 0; _22860 < _24785; )
                                {
                                    _22863 += ((_7421[_22860].x * _7421[_22854].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7469 + float2(_7422[_22860].x, _7422[_22854].y)), _7411.xy, _7411.zw), _7374).xy, _7374));
                                    _22860++;
                                    continue;
                                }
                            }
                            _22864 = _22857 * (_7473 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22865 = _22864;
                        break;
                    } while(false);
                    _22886 = mix(_22845, _22865, _6980);
                    _22883 = mix(_691[_22832], _691[_6982], float3(_6980));
                }
                else
                {
                    _22886 = mix(_22845, 1.0, _6980);
                    _22883 = _691[_22832];
                }
                _22885 = _22886;
                _22882 = _22883;
            }
            else
            {
                _22885 = _22845;
                _22882 = _691[_22832];
            }
            _22888 = select(float3(1.0), _22882, bool3(_317._m22.w > 0.5));
            _22887 = _22885;
            break;
        } while(false);
        _23553 = _22887;
        _23487 = _22921 * _22888;
    }
    else
    {
        _23553 = 1.0;
        _23487 = _22921;
    }
    float3 _4364 = _317._m5.xyz * _317._m4.w;
    bool _4368 = _2910._m6.w > 0.5;
    float _23221;
    if (_4368)
    {
        _23221 = 1.0;
    }
    else
    {
        float4 _23220;
        if (_3987)
        {
            float4 _23144;
            if (_22674.x > 0.0)
            {
                _23144 = _3916.sample(_2567, _22693, gradient2d(_22712.xy, _22712.zw)) * _22674.x;
            }
            else
            {
                _23144 = float4(0.0);
            }
            float4 _23218;
            if (_22674.y > 0.0)
            {
                _23218 = _23144 + (_3916.sample(_2567, _22737, gradient2d(_22757.xy, _22757.zw)) * _22674.y);
            }
            else
            {
                _23218 = _23144;
            }
            float4 _23219;
            if (_22674.z > 0.0)
            {
                _23219 = _23218 + (_3916.sample(_2567, _22784, gradient2d(_22806.xy, _22806.zw)) * _22674.z);
            }
            else
            {
                _23219 = _23218;
            }
            _23220 = _23219;
        }
        else
        {
            _23220 = _3916.sample(_2567, _3983);
        }
        _23221 = 1.0 + (_2910._m4.w * (_23220.x - 1.0));
    }
    float _23313;
    if (_4091)
    {
        float4 _23260;
        if (_3987)
        {
            float4 _23246;
            if (_22674.x > 0.0)
            {
                _23246 = _4401.sample(_2567, _22693, gradient2d(_22712.xy, _22712.zw)) * _22674.x;
            }
            else
            {
                _23246 = float4(0.0);
            }
            float4 _23258;
            if (_22674.y > 0.0)
            {
                _23258 = _23246 + (_4401.sample(_2567, _22737, gradient2d(_22757.xy, _22757.zw)) * _22674.y);
            }
            else
            {
                _23258 = _23246;
            }
            float4 _23259;
            if (_22674.z > 0.0)
            {
                _23259 = _23258 + (_4401.sample(_2567, _22784, gradient2d(_22806.xy, _22806.zw)) * _22674.z);
            }
            else
            {
                _23259 = _23258;
            }
            _23260 = _23259;
        }
        else
        {
            _23260 = _4401.sample(_2567, _3983);
        }
        _23313 = (1.0 + (_2910._m4.w * (_23260.x - 1.0))) * _23274.w;
    }
    else
    {
        _23313 = _23221;
    }
    float _4420 = abs(in.m_2986.w);
    float _23655;
    if (_4420 > 0.0)
    {
        _23655 = _23313 * fast::min(_4420, 1.0);
    }
    else
    {
        _23655 = _23313;
    }
    float3 _24208;
    if (!_4285)
    {
        float _4436 = dot(_23506, _4315);
        bool _4461 = _317._m29.x > 0.5;
        float3 _24183;
        if (_4461)
        {
            float _7776 = (_317._m29.z * _23506.x) - (_317._m29.w * _23506.z);
            float _7789 = (_317._m29.w * _23506.x) + (_317._m29.z * _23506.z);
            float _7807 = 1.09254801273345947265625 * _7776;
            spvUnsafeArray<float, 9> _21110 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23506.y, 0.48860299587249755859375 * _7789, 0.48860299587249755859375 * _7776, _7807 * _23506.y, (1.09254801273345947265625 * _23506.y) * _7789, 0.3153919875621795654296875 * (((3.0 * _7789) * _7789) - 1.0), _7807 * _7789, 0.546274006366729736328125 * ((_7776 * _7776) - (_23506.y * _23506.y)) });
            spvUnsafeArray<float, 9> _7721 = _21110;
            float3 _24182;
            _24182 = float3(0.0);
            for (int _24181 = 0; _24181 < 9; )
            {
                _24182 += (_2565.read(uint2((int2(496, 256) + int2(_24181, 0))), 0).xyz * _7721[_24181]);
                _24181++;
                continue;
            }
            _24183 = fast::max(_24182, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24183 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23506.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4486 = (_23487 * ((_24183 * _23655) + ((_4364 * fast::max(_4436, 0.0)) * _23553))) + ((_4364 * ((powr(fast::max(dot(_23506, _4327), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4436))) * _23553);
        float3 _24210;
        if (_317._m34.y > 0.5)
        {
            float3 _24194;
            if (_4461)
            {
                float _7922 = (_317._m29.z * _23506.x) - (_317._m29.w * _23506.z);
                float _7935 = (_317._m29.w * _23506.x) + (_317._m29.z * _23506.z);
                float _7953 = 1.09254801273345947265625 * _7922;
                spvUnsafeArray<float, 9> _21091 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23506.y, 0.48860299587249755859375 * _7935, 0.48860299587249755859375 * _7922, _7953 * _23506.y, (1.09254801273345947265625 * _23506.y) * _7935, 0.3153919875621795654296875 * (((3.0 * _7935) * _7935) - 1.0), _7953 * _7935, 0.546274006366729736328125 * ((_7922 * _7922) - (_23506.y * _23506.y)) });
                spvUnsafeArray<float, 9> _7867 = _21091;
                float3 _24193;
                _24193 = float3(0.0);
                for (int _24192 = 0; _24192 < 9; )
                {
                    _24193 += (_2565.read(uint2((int2(496, 256) + int2(_24192, 0))), 0).xyz * _7867[_24192]);
                    _24192++;
                    continue;
                }
                _24194 = fast::max(_24193, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _24194 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23506.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _8130 = int(_317._m34.y);
            int _8133 = int(_317._m34.x);
            float3 _24200;
            _24200 = _24194;
            float3 _24650;
            for (int _24199 = 0; _24199 < _8130; _24200 = _24650, _24199++)
            {
                int _8145 = 8 * (_8133 + _24199);
                float4 _8354 = as_type<float4>(_1315._m0[_8145 + 3]);
                float4 _8398 = as_type<float4>(_1315._m0[_8145]);
                float4 _8404 = as_type<float4>(_1315._m0[_8145 + 1]);
                float4 _8410 = as_type<float4>(_1315._m0[_8145 + 2]);
                float3 _8372 = _8398.xyz;
                float _8376 = _8398.w;
                float3 _8379 = _8404.xyz;
                float _8383 = _8404.w;
                float3 _8386 = _8410.xyz;
                float _8390 = _8410.w;
                float3 _8392 = float3(dot(_8372, in.m_3602) + _8376, dot(_8379, in.m_3602) + _8383, dot(_8386, in.m_3602) + _8390);
                float3 _8154 = _8354.xyz;
                float _8156 = _8354.w;
                float _24613;
                do
                {
                    float3 _8422 = _8154 - abs(_8392);
                    float _8430 = fast::min(_8422.x, fast::min(_8422.y, _8422.z));
                    if (_8430 <= 0.0)
                    {
                        _24613 = 0.0;
                        break;
                    }
                    if (_8156 <= 0.0)
                    {
                        _24613 = 1.0;
                        break;
                    }
                    float _8442 = fast::min(_8430 / _8156, 1.0);
                    _24613 = (_8442 * _8442) * (3.0 - (2.0 * _8442));
                    break;
                } while(false);
                if (_24613 <= 0.0)
                {
                    _24650 = _24200;
                    continue;
                }
                float3 _8165 = as_type<float4>(_1315._m0[_8145 + 4]).xyz;
                float4 _8463 = as_type<float4>(_1315._m0[_8145 + 5]);
                int _8469 = int(((device uint*)&_1315._m0[_8145 + 6])[0u]);
                float _8479 = dot(_8372, _23506);
                float _8485 = dot(_8379, _23506);
                float _8491 = dot(_8386, _23506);
                float3 _8492 = float3(_8479, _8485, _8491);
                float3 _8185 = (in.m_3602 + (_23506 * _8463.x)) + (_4322 * _8463.y);
                float3 _8204 = fast::clamp((((float3(dot(_8372, _8185) + _8376, dot(_8379, _8185) + _8383, dot(_8386, _8185) + _8390) + _8154) / fast::max(_8154 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8165) - float3(0.5), float3(0.0), _8165 - float3(1.0));
                int3 _8206 = int3(_8165);
                int3 _8213 = min(int3(_8204), max((_8206 - int3(2)), int3(0)));
                float3 _8217 = _8204 - float3(_8213);
                float _8572 = 0.48860299587249755859375 * _8485;
                float _8575 = 0.48860299587249755859375 * _8491;
                float _8578 = 0.48860299587249755859375 * _8479;
                float _8583 = 1.09254801273345947265625 * _8479;
                float _8586 = _8583 * _8485;
                float _8592 = (1.09254801273345947265625 * _8485) * _8491;
                float _8600 = 0.3153919875621795654296875 * (((3.0 * _8491) * _8491) - 1.0);
                float _8606 = _8583 * _8491;
                float _8620 = 0.546274006366729736328125 * ((_8479 * _8479) - (_8485 * _8485));
                int3 _8639 = _8206 - int3(1);
                int3 _8640 = min(_8213, _8639);
                int _8645 = _8206.x;
                int _8649 = _8206.y;
                int _8657 = _8469 + ((_8640.x + (_8645 * (_8640.y + (_8649 * _8640.z)))) * 4);
                float3 _8660 = float3(1.0) - _8217;
                float3 _8678 = (((((float3(_8640) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _8688 = dot(_8678 * rsqrt(fast::max(dot(_8678, _8678), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                float _8691 = _8660.x;
                float _8693 = _8660.y;
                float _8694 = _8691 * _8693;
                float _8696 = _8660.z;
                int _8720 = _8657 + 3;
                float _8706 = ((_8694 * _8696) * ((0.25 * (_8688 * _8688)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8720])[1u])).y > 0.5);
                int _8750 = _8657 + 1;
                int _8754 = _8657 + 2;
                float2 _8766 = float2(as_type<half2>(_1315._m0[_8657].y));
                float2 _8775 = float2(as_type<half2>(_1315._m0[_8750].x));
                float2 _8784 = float2(as_type<half2>(_1315._m0[_8750].w));
                float2 _8793 = float2(as_type<half2>(_1315._m0[_8754].z));
                float3 _8881 = (((((((float3(float2(as_type<half2>(_1315._m0[_8657].x)), _8766.x) * 0.2820949852466583251953125) + (float3(_8766.y, float2(as_type<half2>(_1315._m0[_8657].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_8657].w)), _8775.x) * _8575)) + (float3(_8775.y, float2(as_type<half2>(_1315._m0[_8750].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_8750].z)), _8784.x) * _8586)) + (float3(_8784.y, float2(as_type<half2>(_1315._m0[_8754].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_8754].y)), _8793.x) * _8600)) + (float3(_8793.y, float2(as_type<half2>(_1315._m0[_8754].w))) * _8606);
                int3 _8909 = min((_8213 + int3(1, 0, 0)), _8639);
                int _8926 = _8469 + ((_8909.x + (_8645 * (_8909.y + (_8649 * _8909.z)))) * 4);
                float3 _8947 = (((((float3(_8909) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _8957 = dot(_8947 * rsqrt(fast::max(dot(_8947, _8947), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                float _8963 = _8217.x * _8693;
                int _8989 = _8926 + 3;
                float _8975 = ((_8963 * _8696) * ((0.25 * (_8957 * _8957)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8989])[1u])).y > 0.5);
                int _9019 = _8926 + 1;
                int _9023 = _8926 + 2;
                float2 _9035 = float2(as_type<half2>(_1315._m0[_8926].y));
                float2 _9044 = float2(as_type<half2>(_1315._m0[_9019].x));
                float2 _9053 = float2(as_type<half2>(_1315._m0[_9019].w));
                float2 _9062 = float2(as_type<half2>(_1315._m0[_9023].z));
                float3 _9150 = (((((((float3(float2(as_type<half2>(_1315._m0[_8926].x)), _9035.x) * 0.2820949852466583251953125) + (float3(_9035.y, float2(as_type<half2>(_1315._m0[_8926].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_8926].w)), _9044.x) * _8575)) + (float3(_9044.y, float2(as_type<half2>(_1315._m0[_9019].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9019].z)), _9053.x) * _8586)) + (float3(_9053.y, float2(as_type<half2>(_1315._m0[_9023].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_9023].y)), _9062.x) * _8600)) + (float3(_9062.y, float2(as_type<half2>(_1315._m0[_9023].w))) * _8606);
                int3 _9178 = min((_8213 + int3(0, 1, 0)), _8639);
                int _9195 = _8469 + ((_9178.x + (_8645 * (_9178.y + (_8649 * _9178.z)))) * 4);
                float3 _9216 = (((((float3(_9178) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _9226 = dot(_9216 * rsqrt(fast::max(dot(_9216, _9216), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                float _9232 = _8691 * _8217.y;
                int _9258 = _9195 + 3;
                float _9244 = ((_9232 * _8696) * ((0.25 * (_9226 * _9226)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9258])[1u])).y > 0.5);
                int _9288 = _9195 + 1;
                int _9292 = _9195 + 2;
                float2 _9304 = float2(as_type<half2>(_1315._m0[_9195].y));
                float2 _9313 = float2(as_type<half2>(_1315._m0[_9288].x));
                float2 _9322 = float2(as_type<half2>(_1315._m0[_9288].w));
                float2 _9331 = float2(as_type<half2>(_1315._m0[_9292].z));
                float3 _9419 = (((((((float3(float2(as_type<half2>(_1315._m0[_9195].x)), _9304.x) * 0.2820949852466583251953125) + (float3(_9304.y, float2(as_type<half2>(_1315._m0[_9195].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_9195].w)), _9313.x) * _8575)) + (float3(_9313.y, float2(as_type<half2>(_1315._m0[_9288].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9288].z)), _9322.x) * _8586)) + (float3(_9322.y, float2(as_type<half2>(_1315._m0[_9292].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_9292].y)), _9331.x) * _8600)) + (float3(_9331.y, float2(as_type<half2>(_1315._m0[_9292].w))) * _8606);
                int3 _9447 = min((_8213 + int3(1, 1, 0)), _8639);
                int _9464 = _8469 + ((_9447.x + (_8645 * (_9447.y + (_8649 * _9447.z)))) * 4);
                float3 _9485 = (((((float3(_9447) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _9495 = dot(_9485 * rsqrt(fast::max(dot(_9485, _9485), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                float _9501 = _8217.x * _8217.y;
                int _9527 = _9464 + 3;
                float _9513 = ((_9501 * _8696) * ((0.25 * (_9495 * _9495)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9527])[1u])).y > 0.5);
                int _9557 = _9464 + 1;
                int _9561 = _9464 + 2;
                float2 _9573 = float2(as_type<half2>(_1315._m0[_9464].y));
                float2 _9582 = float2(as_type<half2>(_1315._m0[_9557].x));
                float2 _9591 = float2(as_type<half2>(_1315._m0[_9557].w));
                float2 _9600 = float2(as_type<half2>(_1315._m0[_9561].z));
                float3 _9688 = (((((((float3(float2(as_type<half2>(_1315._m0[_9464].x)), _9573.x) * 0.2820949852466583251953125) + (float3(_9573.y, float2(as_type<half2>(_1315._m0[_9464].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_9464].w)), _9582.x) * _8575)) + (float3(_9582.y, float2(as_type<half2>(_1315._m0[_9557].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9557].z)), _9591.x) * _8586)) + (float3(_9591.y, float2(as_type<half2>(_1315._m0[_9561].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_9561].y)), _9600.x) * _8600)) + (float3(_9600.y, float2(as_type<half2>(_1315._m0[_9561].w))) * _8606);
                int3 _9716 = min((_8213 + int3(0, 0, 1)), _8639);
                int _9733 = _8469 + ((_9716.x + (_8645 * (_9716.y + (_8649 * _9716.z)))) * 4);
                float3 _9754 = (((((float3(_9716) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _9764 = dot(_9754 * rsqrt(fast::max(dot(_9754, _9754), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                int _9796 = _9733 + 3;
                float _9782 = ((_8694 * _8217.z) * ((0.25 * (_9764 * _9764)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9796])[1u])).y > 0.5);
                int _9826 = _9733 + 1;
                int _9830 = _9733 + 2;
                float2 _9842 = float2(as_type<half2>(_1315._m0[_9733].y));
                float2 _9851 = float2(as_type<half2>(_1315._m0[_9826].x));
                float2 _9860 = float2(as_type<half2>(_1315._m0[_9826].w));
                float2 _9869 = float2(as_type<half2>(_1315._m0[_9830].z));
                float3 _9957 = (((((((float3(float2(as_type<half2>(_1315._m0[_9733].x)), _9842.x) * 0.2820949852466583251953125) + (float3(_9842.y, float2(as_type<half2>(_1315._m0[_9733].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_9733].w)), _9851.x) * _8575)) + (float3(_9851.y, float2(as_type<half2>(_1315._m0[_9826].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9826].z)), _9860.x) * _8586)) + (float3(_9860.y, float2(as_type<half2>(_1315._m0[_9830].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_9830].y)), _9869.x) * _8600)) + (float3(_9869.y, float2(as_type<half2>(_1315._m0[_9830].w))) * _8606);
                float4 _8284 = (((float4((_8881 + (float3(float2(as_type<half2>(_1315._m0[_8720].x)), float2(as_type<half2>(_1315._m0[_8720].y)).x) * _8620)) * _8706, _8706) + float4((_9150 + (float3(float2(as_type<half2>(_1315._m0[_8989].x)), float2(as_type<half2>(_1315._m0[_8989].y)).x) * _8620)) * _8975, _8975)) + float4((_9419 + (float3(float2(as_type<half2>(_1315._m0[_9258].x)), float2(as_type<half2>(_1315._m0[_9258].y)).x) * _8620)) * _9244, _9244)) + float4((_9688 + (float3(float2(as_type<half2>(_1315._m0[_9527].x)), float2(as_type<half2>(_1315._m0[_9527].y)).x) * _8620)) * _9513, _9513)) + float4((_9957 + (float3(float2(as_type<half2>(_1315._m0[_9796].x)), float2(as_type<half2>(_1315._m0[_9796].y)).x) * _8620)) * _9782, _9782);
                int3 _9985 = min((_8213 + int3(1, 0, 1)), _8639);
                int _10002 = _8469 + ((_9985.x + (_8645 * (_9985.y + (_8649 * _9985.z)))) * 4);
                float3 _10023 = (((((float3(_9985) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _10033 = dot(_10023 * rsqrt(fast::max(dot(_10023, _10023), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                int _10065 = _10002 + 3;
                float _10051 = ((_8963 * _8217.z) * ((0.25 * (_10033 * _10033)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10065])[1u])).y > 0.5);
                int _10095 = _10002 + 1;
                int _10099 = _10002 + 2;
                float2 _10111 = float2(as_type<half2>(_1315._m0[_10002].y));
                float2 _10120 = float2(as_type<half2>(_1315._m0[_10095].x));
                float2 _10129 = float2(as_type<half2>(_1315._m0[_10095].w));
                float2 _10138 = float2(as_type<half2>(_1315._m0[_10099].z));
                float3 _10226 = (((((((float3(float2(as_type<half2>(_1315._m0[_10002].x)), _10111.x) * 0.2820949852466583251953125) + (float3(_10111.y, float2(as_type<half2>(_1315._m0[_10002].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_10002].w)), _10120.x) * _8575)) + (float3(_10120.y, float2(as_type<half2>(_1315._m0[_10095].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_10095].z)), _10129.x) * _8586)) + (float3(_10129.y, float2(as_type<half2>(_1315._m0[_10099].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_10099].y)), _10138.x) * _8600)) + (float3(_10138.y, float2(as_type<half2>(_1315._m0[_10099].w))) * _8606);
                int3 _10254 = min((_8213 + int3(0, 1, 1)), _8639);
                int _10271 = _8469 + ((_10254.x + (_8645 * (_10254.y + (_8649 * _10254.z)))) * 4);
                float3 _10292 = (((((float3(_10254) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _10302 = dot(_10292 * rsqrt(fast::max(dot(_10292, _10292), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                int _10334 = _10271 + 3;
                float _10320 = ((_9232 * _8217.z) * ((0.25 * (_10302 * _10302)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10334])[1u])).y > 0.5);
                int _10364 = _10271 + 1;
                int _10368 = _10271 + 2;
                float2 _10380 = float2(as_type<half2>(_1315._m0[_10271].y));
                float2 _10389 = float2(as_type<half2>(_1315._m0[_10364].x));
                float2 _10398 = float2(as_type<half2>(_1315._m0[_10364].w));
                float2 _10407 = float2(as_type<half2>(_1315._m0[_10368].z));
                float3 _10495 = (((((((float3(float2(as_type<half2>(_1315._m0[_10271].x)), _10380.x) * 0.2820949852466583251953125) + (float3(_10380.y, float2(as_type<half2>(_1315._m0[_10271].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_10271].w)), _10389.x) * _8575)) + (float3(_10389.y, float2(as_type<half2>(_1315._m0[_10364].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_10364].z)), _10398.x) * _8586)) + (float3(_10398.y, float2(as_type<half2>(_1315._m0[_10368].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_10368].y)), _10407.x) * _8600)) + (float3(_10407.y, float2(as_type<half2>(_1315._m0[_10368].w))) * _8606);
                int3 _10523 = min((_8213 + int3(1)), _8639);
                int _10540 = _8469 + ((_10523.x + (_8645 * (_10523.y + (_8649 * _10523.z)))) * 4);
                float3 _10561 = (((((float3(_10523) + float3(0.5)) / _8165) * _8154) * 2.0) - _8154) - _8392;
                float _10571 = dot(_10561 * rsqrt(fast::max(dot(_10561, _10561), 1.0000000133514319600180897396058e-10)), _8492) + 1.0;
                int _10603 = _10540 + 3;
                float _10589 = ((_9501 * _8217.z) * ((0.25 * (_10571 * _10571)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10603])[1u])).y > 0.5);
                int _10633 = _10540 + 1;
                int _10637 = _10540 + 2;
                float2 _10649 = float2(as_type<half2>(_1315._m0[_10540].y));
                float2 _10658 = float2(as_type<half2>(_1315._m0[_10633].x));
                float2 _10667 = float2(as_type<half2>(_1315._m0[_10633].w));
                float2 _10676 = float2(as_type<half2>(_1315._m0[_10637].z));
                float3 _10764 = (((((((float3(float2(as_type<half2>(_1315._m0[_10540].x)), _10649.x) * 0.2820949852466583251953125) + (float3(_10649.y, float2(as_type<half2>(_1315._m0[_10540].z))) * _8572)) + (float3(float2(as_type<half2>(_1315._m0[_10540].w)), _10658.x) * _8575)) + (float3(_10658.y, float2(as_type<half2>(_1315._m0[_10633].y))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_10633].z)), _10667.x) * _8586)) + (float3(_10667.y, float2(as_type<half2>(_1315._m0[_10637].x))) * _8592)) + (float3(float2(as_type<half2>(_1315._m0[_10637].y)), _10676.x) * _8600)) + (float3(_10676.y, float2(as_type<half2>(_1315._m0[_10637].w))) * _8606);
                float4 _8323 = ((_8284 + float4((_10226 + (float3(float2(as_type<half2>(_1315._m0[_10065].x)), float2(as_type<half2>(_1315._m0[_10065].y)).x) * _8620)) * _10051, _10051)) + float4((_10495 + (float3(float2(as_type<half2>(_1315._m0[_10334].x)), float2(as_type<half2>(_1315._m0[_10334].y)).x) * _8620)) * _10320, _10320)) + float4((_10764 + (float3(float2(as_type<half2>(_1315._m0[_10603].x)), float2(as_type<half2>(_1315._m0[_10603].y)).x) * _8620)) * _10589, _10589);
                float _8327 = _8323.w;
                float3 _24651;
                if (_8327 > 9.9999997473787516355514526367188e-06)
                {
                    _24651 = mix(_24200, (fast::max(_8323.xyz, float3(0.0)) / float3(_8327)) * _8463.z, float3(_24613));
                }
                else
                {
                    _24651 = _24200;
                }
                _24650 = _24651;
            }
            _24210 = _4486 + ((_23487 * (_24200 - _24194)) * _23655);
        }
        else
        {
            _24210 = _4486;
        }
        float3 _24209;
        if (_317._m13.w > 0.5)
        {
            float2 _10802 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10830 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10802.y) * _317._m13.x) + _10802.x);
            uint _10832 = _10830 >> uint(2);
            uint _10834 = _10830 & 3u;
            uint _10838 = _3731._m0[_10832][_10834] & 65535u;
            uint _10840 = _3731._m0[_10832][_10834] >> uint(16);
            float3 _24211;
            _24211 = _24210;
            float3 _4603;
            spvUnsafeArray<float2, 3> _11248;
            spvUnsafeArray<float2, 3> _11249;
            spvUnsafeArray<float2, 3> _11461;
            spvUnsafeArray<float2, 3> _11462;
            for (uint _24207 = _10838; _24207 < (_10838 + _10840); _24211 = _4603, _24207++)
            {
                uint _10846 = _24207 / 3u;
                uint _10859 = (_3752._m0[_10846 >> uint(2)][_10846 & 3u] >> ((_24207 - (_10846 * 3u)) * 10u)) & 1023u;
                float3 _10876 = _3595._m0[_10859].xyz - in.m_3602;
                float _10879 = dot(_10876, _10876);
                float _10883 = _10879 * _3595._m0[_10859].w;
                float _10888 = fast::clamp(1.0 - (_10883 * _10883), 0.0, 1.0);
                float3 _10893 = _10876 * rsqrt(fast::max(_10879, 9.9999999392252902907785028219223e-09));
                float _10911 = fast::clamp((dot(-_10893, _3637._m0[_10859].xyz) * _3629._m0[_10859].w) + _3637._m0[_10859].w, 0.0, 1.0);
                float3 _10924 = _3629._m0[_10859].xyz * ((((_10888 * _10888) * _10911) * _10911) / fast::max(_10879, 9.9999997473787516355514526367188e-05));
                float3 _24578;
                if (_4338)
                {
                    float _24527;
                    do
                    {
                        uint _10960 = uint(_317._m21.z);
                        if (_10859 < _10960)
                        {
                            float _10982 = _317._m26[_10859].z * fast::max((_317._m15[_10859] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _11006 = _317._m15[_10859] * float4((in.m_3602 + (_4333 * (_10982 * _317._m25.x))) + (_10893 * (_10982 * _317._m25.y)), 1.0);
                            float _11008 = _11006.w;
                            if (_11008 <= 0.0)
                            {
                                _24527 = 1.0;
                                break;
                            }
                            float3 _11017 = _11006.xyz / float3(_11008);
                            float _11019 = _11017.x;
                            bool _11020 = _11019 < 0.0;
                            bool _11027;
                            if (!_11020)
                            {
                                _11027 = _11019 > 1.0;
                            }
                            else
                            {
                                _11027 = _11020;
                            }
                            bool _11034;
                            if (!_11027)
                            {
                                _11034 = _11017.y < 0.0;
                            }
                            else
                            {
                                _11034 = _11027;
                            }
                            bool _11041;
                            if (!_11034)
                            {
                                _11041 = _11017.y > 1.0;
                            }
                            else
                            {
                                _11041 = _11034;
                            }
                            bool _11048;
                            if (!_11041)
                            {
                                _11048 = _11017.z > 1.0;
                            }
                            else
                            {
                                _11048 = _11041;
                            }
                            if (_11048)
                            {
                                _24527 = 1.0;
                                break;
                            }
                            float _11054 = _11017.z;
                            float2 _11220 = _317._m22.xy * 0.5;
                            float2 _11225 = _317._m26[_10859].xy + (_11017.xy * _317._m23.zw);
                            float4 _11238 = float4(_317._m26[_10859].xy + _11220, (_317._m26[_10859].xy + _317._m23.zw) - _11220);
                            float _24526;
                            do
                            {
                                int _11264 = int(_317._m22.z);
                                if (_11264 <= 0)
                                {
                                    float2 _11274 = fast::clamp(_11225, _11238.xy, _11238.zw);
                                    _24526 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11274, _11054).xy, _11054);
                                    break;
                                }
                                float2 _11287 = (_11225 / _317._m22.xy) + float2(0.5);
                                float2 _11288 = floor(_11287);
                                float2 _11293 = _11287 - _11288;
                                float2 _11296 = _11288 - float2(0.5);
                                bool _11300 = _11264 == 1;
                                if (_11300)
                                {
                                    float2 _11303 = _11293 * 2.0;
                                    _11248[0] = float2(3.0) - _11303;
                                    _11248[1] = float2(1.0) + _11303;
                                    _11249[0] = ((float2(2.0) - _11293) / _11248[0]) - float2(1.0);
                                    _11249[1] = (_11293 / _11248[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11330 = _11293 * 3.0;
                                    _11248[0] = float2(4.0) - _11330;
                                    _11248[1] = float2(7.0);
                                    _11248[2] = float2(1.0) + _11330;
                                    _11249[0] = ((float2(3.0) - (_11293 * 2.0)) / _11248[0]) - float2(2.0);
                                    _11249[1] = (float2(3.0) + _11293) / _11248[1];
                                    _11249[2] = (_11293 / _11248[2]) + float2(2.0);
                                }
                                int _24789 = _11300 ? 2 : 3;
                                int _24516;
                                float _24519;
                                _24519 = 0.0;
                                _24516 = 0;
                                float _24525;
                                for (; _24516 < _24789; _24519 = _24525, _24516++)
                                {
                                    _24525 = _24519;
                                    for (int _24522 = 0; _24522 < _24789; )
                                    {
                                        _24525 += ((_11248[_24522].x * _11248[_24516].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11296 + float2(_11249[_24522].x, _11249[_24516].y)), _11238.xy, _11238.zw), _11054).xy, _11054));
                                        _24522++;
                                        continue;
                                    }
                                }
                                _24526 = _24519 * (_11300 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24527 = _24526;
                            break;
                        }
                        uint _11064 = _10859 - _10960;
                        if (_11064 >= uint(_317._m21.w))
                        {
                            _24527 = 1.0;
                            break;
                        }
                        float _11085 = _317._m27[_11064].w * length(in.m_3602 - _317._m27[_11064].xyz);
                        float3 _11103 = ((in.m_3602 + (_4333 * (_11085 * _317._m25.x))) + (_10893 * (_11085 * _317._m25.y))) - _317._m27[_11064].xyz;
                        float3 _11105 = abs(_11103);
                        float _11107 = _11105.x;
                        float _11109 = _11105.y;
                        bool _11110 = _11107 >= _11109;
                        bool _11118;
                        if (_11110)
                        {
                            _11118 = _11107 >= _11105.z;
                        }
                        else
                        {
                            _11118 = _11110;
                        }
                        float _24501;
                        int _24503;
                        if (_11118)
                        {
                            _24503 = (_11103.x > 0.0) ? 0 : 1;
                            _24501 = _11107;
                        }
                        else
                        {
                            float _11130 = _11105.z;
                            bool _11131 = _11109 >= _11130;
                            int _24504;
                            if (_11131)
                            {
                                _24504 = (_11103.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24504 = (_11103.z > 0.0) ? 4 : 5;
                            }
                            _24503 = _24504;
                            _24501 = _11131 ? _11109 : _11130;
                        }
                        if (_24501 <= 0.0)
                        {
                            _24527 = 1.0;
                            break;
                        }
                        float2 _11168 = float2(dot(_11103, _995[_24503]), dot(_11103, _1004[_24503])) / float2(_24501 * _317._m24.z);
                        float _11175 = _317._m28[_11064].z + (_317._m28[_11064].w / _24501);
                        if (_11175 > 1.0)
                        {
                            _24527 = 1.0;
                            break;
                        }
                        float2 _11193 = _317._m28[_11064].xy + (float2(float(spvSMod(_24503, 3)), float(_24503 / 3)) * _317._m24.xy);
                        float2 _11433 = _317._m22.xy * 0.5;
                        float2 _11438 = _11193 + (float2(0.5 + (0.5 * _11168.x), 0.5 - (0.5 * _11168.y)) * _317._m24.xy);
                        float4 _11451 = float4(_11193 + _11433, (_11193 + _317._m24.xy) - _11433);
                        float _24515;
                        do
                        {
                            int _11477 = int(_317._m22.z);
                            if (_11477 <= 0)
                            {
                                _24515 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11438, _11451.xy, _11451.zw), _11175).xy, _11175);
                                break;
                            }
                            float2 _11500 = (_11438 / _317._m22.xy) + float2(0.5);
                            float2 _11501 = floor(_11500);
                            float2 _11506 = _11500 - _11501;
                            float2 _11509 = _11501 - float2(0.5);
                            bool _11513 = _11477 == 1;
                            if (_11513)
                            {
                                float2 _11516 = _11506 * 2.0;
                                _11461[0] = float2(3.0) - _11516;
                                _11461[1] = float2(1.0) + _11516;
                                _11462[0] = ((float2(2.0) - _11506) / _11461[0]) - float2(1.0);
                                _11462[1] = (_11506 / _11461[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11543 = _11506 * 3.0;
                                _11461[0] = float2(4.0) - _11543;
                                _11461[1] = float2(7.0);
                                _11461[2] = float2(1.0) + _11543;
                                _11462[0] = ((float2(3.0) - (_11506 * 2.0)) / _11461[0]) - float2(2.0);
                                _11462[1] = (float2(3.0) + _11506) / _11461[1];
                                _11462[2] = (_11506 / _11461[2]) + float2(2.0);
                            }
                            int _24792 = _11513 ? 2 : 3;
                            int _24505;
                            float _24508;
                            _24508 = 0.0;
                            _24505 = 0;
                            float _24514;
                            for (; _24505 < _24792; _24508 = _24514, _24505++)
                            {
                                _24514 = _24508;
                                for (int _24511 = 0; _24511 < _24792; )
                                {
                                    _24514 += ((_11461[_24511].x * _11461[_24505].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11509 + float2(_11462[_24511].x, _11462[_24505].y)), _11451.xy, _11451.zw), _11175).xy, _11175));
                                    _24511++;
                                    continue;
                                }
                            }
                            _24515 = _24508 * (_11513 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24527 = _24515;
                        break;
                    } while(false);
                    _24578 = _10924 * _24527;
                }
                else
                {
                    _24578 = _10924;
                }
                float _4574 = dot(_23506, _10893);
                _4603 = _24211 + (((_23487 * fast::max(_4574, 0.0)) * _24578) + (_24578 * ((powr(fast::max(dot(_23506, fast::normalize(_10893 + _4322)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4574))));
            }
            _24209 = _24211;
        }
        else
        {
            _24209 = _24210;
        }
        _24208 = _24209;
    }
    else
    {
        float4 _23359;
        if (_3987)
        {
            float4 _23343;
            if (_22674.x > 0.0)
            {
                _23343 = _4401.sample(_2567, _22693, gradient2d(_22712.xy, _22712.zw)) * _22674.x;
            }
            else
            {
                _23343 = float4(0.0);
            }
            float4 _23357;
            if (_22674.y > 0.0)
            {
                _23357 = _23343 + (_4401.sample(_2567, _22737, gradient2d(_22757.xy, _22757.zw)) * _22674.y);
            }
            else
            {
                _23357 = _23343;
            }
            float4 _23358;
            if (_22674.z > 0.0)
            {
                _23358 = _23357 + (_4401.sample(_2567, _22784, gradient2d(_22806.xy, _22806.zw)) * _22674.z);
            }
            else
            {
                _23358 = _23357;
            }
            _23359 = _23358;
        }
        else
        {
            _23359 = _4401.sample(_2567, _3983);
        }
        float _4626 = fast::clamp(_2910._m4.x * _23359.z, 0.0, 1.0);
        float _4634 = fast::clamp(_2910._m4.y * _23359.y, 0.04500000178813934326171875, 1.0);
        float _23478;
        float _23496;
        if (_23376 > 0.0)
        {
            _23496 = mix(_4626, _23435.y, _23376);
            _23478 = mix(_4634, fast::max(_23435.x, 0.04500000178813934326171875), _23376);
        }
        else
        {
            _23496 = _4626;
            _23478 = _4634;
        }
        float _4653 = _23478 * _23478;
        float3 _4658 = _23487 * (1.0 - _23496);
        float3 _4664 = mix(float3(0.039999999105930328369140625), _23487, float3(_23496));
        bool _4668 = _22826 > 0.0;
        float3 _23537;
        if (_4668)
        {
            float3 _4673 = dfdx(in.m_3602);
            float3 _4675 = dfdy(in.m_3602);
            float3 _4676 = cross(_4673, _4675);
            float3 _23538;
            if (dot(_4676, _4676) > 9.9999996826552253889678874634872e-21)
            {
                _23538 = fast::normalize((fast::normalize(_4676) * ((dot(_4676, _4322) < 0.0) ? (-1.0) : 1.0)) + (_23506 - _4087));
            }
            else
            {
                _23538 = _23506;
            }
            _23537 = _23538;
        }
        else
        {
            _23537 = _23506;
        }
        float _4702 = fast::max(dot(_23537, _4322), 9.9999997473787516355514526367188e-05);
        float _4711 = dot(_23537, _4315);
        float _4712 = fast::clamp(_4711, 0.0, 1.0);
        float _4717 = fast::clamp(dot(_23537, _4327), 0.0, 1.0);
        float _4722 = fast::clamp(dot(_4322, _4327), 0.0, 1.0);
        float _23541;
        float _23542;
        if (_4668)
        {
            _23542 = fast::max(_4702, 0.5);
            _23541 = fast::max(_4722, 0.5);
        }
        else
        {
            _23542 = _4702;
            _23541 = _4722;
        }
        float3 _11706 = float3(1.0) - _4664;
        float3 _11709 = _4664 + (_11706 * powr(1.0 - _23541, 5.0));
        float _11716 = _4653 * _4653;
        float _11721 = _11716 - 1.0;
        float _11723 = ((_4717 * _4717) * _11721) + 1.0;
        float _11743 = 1.0 - _11716;
        float _11747 = sqrt(((_23542 * _23542) * _11743) + _11716);
        float3 _4768 = (((((float3(1.0) - _11709) * _4658) * fast::clamp(dot(_23506, _4315), 0.0, 1.0)) + (((_11709 * ((_11716 / ((3.1415927410125732421875 * _11723) * _11723)) * (0.5 / fast::max((_4712 * _11747) + (_23542 * sqrt(((_4712 * _4712) * _11743) + _11716)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4712)) * _4364) * _23553;
        float3 _23669;
        if (_4668)
        {
            _23669 = _4768 + (((((_4658 * _4364) * _23553) * _22826) * fast::clamp(-_4711, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4322, _4315), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23669 = _4768;
        }
        bool _4803 = _317._m29.x > 0.5;
        float3 _23591;
        float2 _23615;
        float3 _23627;
        if (_4803)
        {
            float4 _11780 = _2666.sample(_2668, (((float2(_23542, _23478) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11839 = (_317._m29.z * _23506.x) - (_317._m29.w * _23506.z);
            float _11852 = (_317._m29.w * _23506.x) + (_317._m29.z * _23506.z);
            float _11870 = 1.09254801273345947265625 * _11839;
            spvUnsafeArray<float, 9> _20953 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23506.y, 0.48860299587249755859375 * _11852, 0.48860299587249755859375 * _11839, _11870 * _23506.y, (1.09254801273345947265625 * _23506.y) * _11852, 0.3153919875621795654296875 * (((3.0 * _11852) * _11852) - 1.0), _11870 * _11852, 0.546274006366729736328125 * ((_11839 * _11839) - (_23506.y * _23506.y)) });
            spvUnsafeArray<float, 9> _11784 = _20953;
            float3 _23573;
            _23573 = float3(0.0);
            for (int _23572 = 0; _23572 < 9; )
            {
                _23573 += (_2565.read(uint2((int2(496, 256) + int2(_23572, 0))), 0).xyz * _11784[_23572]);
                _23572++;
                continue;
            }
            float3 _4820 = reflect(-_4322, _23537);
            float _11965 = _4820.x;
            float _11970 = _4820.z;
            float2 _12002 = float2((precise::atan2((_317._m29.z * _11965) - (_317._m29.w * _11970), -((_317._m29.w * _11965) + (_317._m29.z * _11970))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4820.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11934 = _23478 * 5.0;
            int _11937 = min(int(_11934), 4);
            float2 _12023 = (_12002 * float2(_2622[_11937].zw)) - float2(0.5);
            float2 _12025 = floor(_12023);
            float2 _12028 = _12023 - _12025;
            int _12031 = int(_12025.x);
            int _12034 = int(_12025.y);
            int _23576;
            if (_12031 < 0)
            {
                _23576 = _12031 + _2622[_11937].z;
            }
            else
            {
                _23576 = _12031;
            }
            int _23577;
            if (_23576 >= _2622[_11937].z)
            {
                _23577 = _23576 - _2622[_11937].z;
            }
            else
            {
                _23577 = _23576;
            }
            int _12054 = _23577 + 1;
            int _24793 = (_12054 == _2622[_11937].z) ? 0 : _12054;
            int _12069 = min((_12034 + 1), (_2622[_11937].w - 1));
            int _12071 = max(_12034, 0);
            float3 _12124 = float3(_12028.x);
            int _11944 = _11937 + 1;
            float2 _12156 = (_12002 * float2(_2622[_11944].zw)) - float2(0.5);
            float2 _12158 = floor(_12156);
            float2 _12161 = _12156 - _12158;
            int _12164 = int(_12158.x);
            int _12167 = int(_12158.y);
            int _23583;
            if (_12164 < 0)
            {
                _23583 = _12164 + _2622[_11944].z;
            }
            else
            {
                _23583 = _12164;
            }
            int _23584;
            if (_23583 >= _2622[_11944].z)
            {
                _23584 = _23583 - _2622[_11944].z;
            }
            else
            {
                _23584 = _23583;
            }
            int _12187 = _23584 + 1;
            int _24794 = (_12187 == _2622[_11944].z) ? 0 : _12187;
            int _12202 = min((_12167 + 1), (_2622[_11944].w - 1));
            int _12204 = max(_12167, 0);
            float3 _12257 = float3(_12161.x);
            float3 _11959 = mix(mix(mix(_2565.read(uint2((_2622[_11937].xy + int2(_23577, _12071))), 0).xyz, _2565.read(uint2((_2622[_11937].xy + int2(_24793, _12071))), 0).xyz, _12124), mix(_2565.read(uint2((_2622[_11937].xy + int2(_23577, _12069))), 0).xyz, _2565.read(uint2((_2622[_11937].xy + int2(_24793, _12069))), 0).xyz, _12124), float3(_12028.y)), mix(mix(_2565.read(uint2((_2622[_11944].xy + int2(_23584, _12204))), 0).xyz, _2565.read(uint2((_2622[_11944].xy + int2(_24794, _12204))), 0).xyz, _12257), mix(_2565.read(uint2((_2622[_11944].xy + int2(_23584, _12202))), 0).xyz, _2565.read(uint2((_2622[_11944].xy + int2(_24794, _12202))), 0).xyz, _12257), float3(_12161.y)), float3(_11934 - float(_11937))) * _317._m29.y;
            _23627 = fast::max(_23573, float3(0.0)) * _317._m29.y;
            _23615 = _11780.xy;
            _23591 = _11959;
        }
        else
        {
            float4 _12275 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23478) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12277 = _12275.x;
            float3 _12312 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23506.y * 0.5) + 0.5)) * _317._m8.w;
            _23627 = _12312;
            _23615 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12277 * _12277, exp2((-9.27999973297119140625) * _23542)) * _12277) + _12275.y)) + _12275.zw;
            _23591 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4322, _23537).y * 0.5) + 0.5)) * _317._m8.w, _12312, float3(_23478));
        }
        bool _4852;
        if (_4368)
        {
            _4852 = _317._m33.z > 0.5;
        }
        else
        {
            _4852 = _4368;
        }
        float3 _23636;
        if (_4852)
        {
            float3 _23612;
            do
            {
                float _12391 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4333, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23478));
                if (_12391 <= 0.0)
                {
                    _23612 = _23591;
                    break;
                }
                float4 _12416 = _317._m30 * float4(in.m_3602 + ((_23506 - (_317._m31.xyz * dot(_23506, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12429 = ((float2(_12416.x, -_12416.y) / float2(_12416.w)) * 0.5) + float2(0.5);
                float _12433 = _317._m32.z * _23478;
                float3 _23610;
                float _23611;
                _23611 = 0.0;
                _23610 = float3(0.0);
                for (int _23609 = 0; _23609 < 12; )
                {
                    float _12440 = float(_23609);
                    float _12448 = _12440 * 2.3999631404876708984375;
                    float2 _12460 = _12429 + (float2(cos(_12448) * _317._m33.y, sin(_12448)) * (sqrt((_12440 + 0.5) * 0.083333335816860198974609375) * _12433));
                    float2 _12465 = fast::min(_12460, float2(1.0) - _12460);
                    float _12471 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12465.x, _12465.y));
                    float4 _12479 = _3916.sample(_2567, fast::clamp(_12460, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12481 = _12479.xyz;
                    _23611 += (_12479.w * _12471);
                    _23610 += ((_12481 / (float3(1.0) - fast::min(_12481, float3(0.99500000476837158203125)))) * _12471);
                    _23609++;
                    continue;
                }
                _23612 = mix(_23591, (_23610 * float3(0.083333335816860198974609375)) + (_23591 * (1.0 - (_23611 * 0.083333335816860198974609375))), float3(_12391));
                break;
            } while(false);
            _23636 = _23612;
        }
        else
        {
            _23636 = _23591;
        }
        float3 _4872 = (_4664 * _23615.x) + float3(_23615.y);
        float3 _4877 = (float3(1.0) - _4872) * _4658;
        float3 _4888 = _23669 + (((_4877 * _23627) + (_4872 * _23636)) * _23655);
        float3 _24142;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23677;
            if (_317._m34.y > 0.5)
            {
                int _12637 = int(_317._m34.y);
                int _12640 = int(_317._m34.x);
                float3 _23676;
                _23676 = _23627;
                float3 _24620;
                for (int _23675 = 0; _23675 < _12637; _23676 = _24620, _23675++)
                {
                    int _12652 = 8 * (_12640 + _23675);
                    float4 _12861 = as_type<float4>(_1315._m0[_12652 + 3]);
                    float4 _12905 = as_type<float4>(_1315._m0[_12652]);
                    float4 _12911 = as_type<float4>(_1315._m0[_12652 + 1]);
                    float4 _12917 = as_type<float4>(_1315._m0[_12652 + 2]);
                    float3 _12879 = _12905.xyz;
                    float _12883 = _12905.w;
                    float3 _12886 = _12911.xyz;
                    float _12890 = _12911.w;
                    float3 _12893 = _12917.xyz;
                    float _12897 = _12917.w;
                    float3 _12899 = float3(dot(_12879, in.m_3602) + _12883, dot(_12886, in.m_3602) + _12890, dot(_12893, in.m_3602) + _12897);
                    float3 _12661 = _12861.xyz;
                    float _12663 = _12861.w;
                    float _24176;
                    do
                    {
                        float3 _12929 = _12661 - abs(_12899);
                        float _12937 = fast::min(_12929.x, fast::min(_12929.y, _12929.z));
                        if (_12937 <= 0.0)
                        {
                            _24176 = 0.0;
                            break;
                        }
                        if (_12663 <= 0.0)
                        {
                            _24176 = 1.0;
                            break;
                        }
                        float _12949 = fast::min(_12937 / _12663, 1.0);
                        _24176 = (_12949 * _12949) * (3.0 - (2.0 * _12949));
                        break;
                    } while(false);
                    if (_24176 <= 0.0)
                    {
                        _24620 = _23676;
                        continue;
                    }
                    float3 _12672 = as_type<float4>(_1315._m0[_12652 + 4]).xyz;
                    float4 _12970 = as_type<float4>(_1315._m0[_12652 + 5]);
                    int _12976 = int(((device uint*)&_1315._m0[_12652 + 6])[0u]);
                    float _12986 = dot(_12879, _23506);
                    float _12992 = dot(_12886, _23506);
                    float _12998 = dot(_12893, _23506);
                    float3 _12999 = float3(_12986, _12992, _12998);
                    float3 _12692 = (in.m_3602 + (_23506 * _12970.x)) + (_4322 * _12970.y);
                    float3 _12711 = fast::clamp((((float3(dot(_12879, _12692) + _12883, dot(_12886, _12692) + _12890, dot(_12893, _12692) + _12897) + _12661) / fast::max(_12661 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12672) - float3(0.5), float3(0.0), _12672 - float3(1.0));
                    int3 _12713 = int3(_12672);
                    int3 _12720 = min(int3(_12711), max((_12713 - int3(2)), int3(0)));
                    float3 _12724 = _12711 - float3(_12720);
                    float _13079 = 0.48860299587249755859375 * _12992;
                    float _13082 = 0.48860299587249755859375 * _12998;
                    float _13085 = 0.48860299587249755859375 * _12986;
                    float _13090 = 1.09254801273345947265625 * _12986;
                    float _13093 = _13090 * _12992;
                    float _13099 = (1.09254801273345947265625 * _12992) * _12998;
                    float _13107 = 0.3153919875621795654296875 * (((3.0 * _12998) * _12998) - 1.0);
                    float _13113 = _13090 * _12998;
                    float _13127 = 0.546274006366729736328125 * ((_12986 * _12986) - (_12992 * _12992));
                    int3 _13146 = _12713 - int3(1);
                    int3 _13147 = min(_12720, _13146);
                    int _13152 = _12713.x;
                    int _13156 = _12713.y;
                    int _13164 = _12976 + ((_13147.x + (_13152 * (_13147.y + (_13156 * _13147.z)))) * 4);
                    float3 _13167 = float3(1.0) - _12724;
                    float3 _13185 = (((((float3(_13147) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _13195 = dot(_13185 * rsqrt(fast::max(dot(_13185, _13185), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    float _13198 = _13167.x;
                    float _13200 = _13167.y;
                    float _13201 = _13198 * _13200;
                    float _13203 = _13167.z;
                    int _13227 = _13164 + 3;
                    float _13213 = ((_13201 * _13203) * ((0.25 * (_13195 * _13195)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13227])[1u])).y > 0.5);
                    int _13257 = _13164 + 1;
                    int _13261 = _13164 + 2;
                    float2 _13273 = float2(as_type<half2>(_1315._m0[_13164].y));
                    float2 _13282 = float2(as_type<half2>(_1315._m0[_13257].x));
                    float2 _13291 = float2(as_type<half2>(_1315._m0[_13257].w));
                    float2 _13300 = float2(as_type<half2>(_1315._m0[_13261].z));
                    float3 _13388 = (((((((float3(float2(as_type<half2>(_1315._m0[_13164].x)), _13273.x) * 0.2820949852466583251953125) + (float3(_13273.y, float2(as_type<half2>(_1315._m0[_13164].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_13164].w)), _13282.x) * _13082)) + (float3(_13282.y, float2(as_type<half2>(_1315._m0[_13257].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13257].z)), _13291.x) * _13093)) + (float3(_13291.y, float2(as_type<half2>(_1315._m0[_13261].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_13261].y)), _13300.x) * _13107)) + (float3(_13300.y, float2(as_type<half2>(_1315._m0[_13261].w))) * _13113);
                    int3 _13416 = min((_12720 + int3(1, 0, 0)), _13146);
                    int _13433 = _12976 + ((_13416.x + (_13152 * (_13416.y + (_13156 * _13416.z)))) * 4);
                    float3 _13454 = (((((float3(_13416) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _13464 = dot(_13454 * rsqrt(fast::max(dot(_13454, _13454), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    float _13470 = _12724.x * _13200;
                    int _13496 = _13433 + 3;
                    float _13482 = ((_13470 * _13203) * ((0.25 * (_13464 * _13464)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13496])[1u])).y > 0.5);
                    int _13526 = _13433 + 1;
                    int _13530 = _13433 + 2;
                    float2 _13542 = float2(as_type<half2>(_1315._m0[_13433].y));
                    float2 _13551 = float2(as_type<half2>(_1315._m0[_13526].x));
                    float2 _13560 = float2(as_type<half2>(_1315._m0[_13526].w));
                    float2 _13569 = float2(as_type<half2>(_1315._m0[_13530].z));
                    float3 _13657 = (((((((float3(float2(as_type<half2>(_1315._m0[_13433].x)), _13542.x) * 0.2820949852466583251953125) + (float3(_13542.y, float2(as_type<half2>(_1315._m0[_13433].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_13433].w)), _13551.x) * _13082)) + (float3(_13551.y, float2(as_type<half2>(_1315._m0[_13526].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13526].z)), _13560.x) * _13093)) + (float3(_13560.y, float2(as_type<half2>(_1315._m0[_13530].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_13530].y)), _13569.x) * _13107)) + (float3(_13569.y, float2(as_type<half2>(_1315._m0[_13530].w))) * _13113);
                    int3 _13685 = min((_12720 + int3(0, 1, 0)), _13146);
                    int _13702 = _12976 + ((_13685.x + (_13152 * (_13685.y + (_13156 * _13685.z)))) * 4);
                    float3 _13723 = (((((float3(_13685) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _13733 = dot(_13723 * rsqrt(fast::max(dot(_13723, _13723), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    float _13739 = _13198 * _12724.y;
                    int _13765 = _13702 + 3;
                    float _13751 = ((_13739 * _13203) * ((0.25 * (_13733 * _13733)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13765])[1u])).y > 0.5);
                    int _13795 = _13702 + 1;
                    int _13799 = _13702 + 2;
                    float2 _13811 = float2(as_type<half2>(_1315._m0[_13702].y));
                    float2 _13820 = float2(as_type<half2>(_1315._m0[_13795].x));
                    float2 _13829 = float2(as_type<half2>(_1315._m0[_13795].w));
                    float2 _13838 = float2(as_type<half2>(_1315._m0[_13799].z));
                    float3 _13926 = (((((((float3(float2(as_type<half2>(_1315._m0[_13702].x)), _13811.x) * 0.2820949852466583251953125) + (float3(_13811.y, float2(as_type<half2>(_1315._m0[_13702].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_13702].w)), _13820.x) * _13082)) + (float3(_13820.y, float2(as_type<half2>(_1315._m0[_13795].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13795].z)), _13829.x) * _13093)) + (float3(_13829.y, float2(as_type<half2>(_1315._m0[_13799].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_13799].y)), _13838.x) * _13107)) + (float3(_13838.y, float2(as_type<half2>(_1315._m0[_13799].w))) * _13113);
                    int3 _13954 = min((_12720 + int3(1, 1, 0)), _13146);
                    int _13971 = _12976 + ((_13954.x + (_13152 * (_13954.y + (_13156 * _13954.z)))) * 4);
                    float3 _13992 = (((((float3(_13954) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _14002 = dot(_13992 * rsqrt(fast::max(dot(_13992, _13992), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    float _14008 = _12724.x * _12724.y;
                    int _14034 = _13971 + 3;
                    float _14020 = ((_14008 * _13203) * ((0.25 * (_14002 * _14002)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14034])[1u])).y > 0.5);
                    int _14064 = _13971 + 1;
                    int _14068 = _13971 + 2;
                    float2 _14080 = float2(as_type<half2>(_1315._m0[_13971].y));
                    float2 _14089 = float2(as_type<half2>(_1315._m0[_14064].x));
                    float2 _14098 = float2(as_type<half2>(_1315._m0[_14064].w));
                    float2 _14107 = float2(as_type<half2>(_1315._m0[_14068].z));
                    float3 _14195 = (((((((float3(float2(as_type<half2>(_1315._m0[_13971].x)), _14080.x) * 0.2820949852466583251953125) + (float3(_14080.y, float2(as_type<half2>(_1315._m0[_13971].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_13971].w)), _14089.x) * _13082)) + (float3(_14089.y, float2(as_type<half2>(_1315._m0[_14064].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14064].z)), _14098.x) * _13093)) + (float3(_14098.y, float2(as_type<half2>(_1315._m0[_14068].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_14068].y)), _14107.x) * _13107)) + (float3(_14107.y, float2(as_type<half2>(_1315._m0[_14068].w))) * _13113);
                    int3 _14223 = min((_12720 + int3(0, 0, 1)), _13146);
                    int _14240 = _12976 + ((_14223.x + (_13152 * (_14223.y + (_13156 * _14223.z)))) * 4);
                    float3 _14261 = (((((float3(_14223) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _14271 = dot(_14261 * rsqrt(fast::max(dot(_14261, _14261), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    int _14303 = _14240 + 3;
                    float _14289 = ((_13201 * _12724.z) * ((0.25 * (_14271 * _14271)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14303])[1u])).y > 0.5);
                    int _14333 = _14240 + 1;
                    int _14337 = _14240 + 2;
                    float2 _14349 = float2(as_type<half2>(_1315._m0[_14240].y));
                    float2 _14358 = float2(as_type<half2>(_1315._m0[_14333].x));
                    float2 _14367 = float2(as_type<half2>(_1315._m0[_14333].w));
                    float2 _14376 = float2(as_type<half2>(_1315._m0[_14337].z));
                    float3 _14464 = (((((((float3(float2(as_type<half2>(_1315._m0[_14240].x)), _14349.x) * 0.2820949852466583251953125) + (float3(_14349.y, float2(as_type<half2>(_1315._m0[_14240].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_14240].w)), _14358.x) * _13082)) + (float3(_14358.y, float2(as_type<half2>(_1315._m0[_14333].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14333].z)), _14367.x) * _13093)) + (float3(_14367.y, float2(as_type<half2>(_1315._m0[_14337].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_14337].y)), _14376.x) * _13107)) + (float3(_14376.y, float2(as_type<half2>(_1315._m0[_14337].w))) * _13113);
                    float4 _12791 = (((float4((_13388 + (float3(float2(as_type<half2>(_1315._m0[_13227].x)), float2(as_type<half2>(_1315._m0[_13227].y)).x) * _13127)) * _13213, _13213) + float4((_13657 + (float3(float2(as_type<half2>(_1315._m0[_13496].x)), float2(as_type<half2>(_1315._m0[_13496].y)).x) * _13127)) * _13482, _13482)) + float4((_13926 + (float3(float2(as_type<half2>(_1315._m0[_13765].x)), float2(as_type<half2>(_1315._m0[_13765].y)).x) * _13127)) * _13751, _13751)) + float4((_14195 + (float3(float2(as_type<half2>(_1315._m0[_14034].x)), float2(as_type<half2>(_1315._m0[_14034].y)).x) * _13127)) * _14020, _14020)) + float4((_14464 + (float3(float2(as_type<half2>(_1315._m0[_14303].x)), float2(as_type<half2>(_1315._m0[_14303].y)).x) * _13127)) * _14289, _14289);
                    int3 _14492 = min((_12720 + int3(1, 0, 1)), _13146);
                    int _14509 = _12976 + ((_14492.x + (_13152 * (_14492.y + (_13156 * _14492.z)))) * 4);
                    float3 _14530 = (((((float3(_14492) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _14540 = dot(_14530 * rsqrt(fast::max(dot(_14530, _14530), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    int _14572 = _14509 + 3;
                    float _14558 = ((_13470 * _12724.z) * ((0.25 * (_14540 * _14540)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14572])[1u])).y > 0.5);
                    int _14602 = _14509 + 1;
                    int _14606 = _14509 + 2;
                    float2 _14618 = float2(as_type<half2>(_1315._m0[_14509].y));
                    float2 _14627 = float2(as_type<half2>(_1315._m0[_14602].x));
                    float2 _14636 = float2(as_type<half2>(_1315._m0[_14602].w));
                    float2 _14645 = float2(as_type<half2>(_1315._m0[_14606].z));
                    float3 _14733 = (((((((float3(float2(as_type<half2>(_1315._m0[_14509].x)), _14618.x) * 0.2820949852466583251953125) + (float3(_14618.y, float2(as_type<half2>(_1315._m0[_14509].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_14509].w)), _14627.x) * _13082)) + (float3(_14627.y, float2(as_type<half2>(_1315._m0[_14602].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14602].z)), _14636.x) * _13093)) + (float3(_14636.y, float2(as_type<half2>(_1315._m0[_14606].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_14606].y)), _14645.x) * _13107)) + (float3(_14645.y, float2(as_type<half2>(_1315._m0[_14606].w))) * _13113);
                    int3 _14761 = min((_12720 + int3(0, 1, 1)), _13146);
                    int _14778 = _12976 + ((_14761.x + (_13152 * (_14761.y + (_13156 * _14761.z)))) * 4);
                    float3 _14799 = (((((float3(_14761) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _14809 = dot(_14799 * rsqrt(fast::max(dot(_14799, _14799), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    int _14841 = _14778 + 3;
                    float _14827 = ((_13739 * _12724.z) * ((0.25 * (_14809 * _14809)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14841])[1u])).y > 0.5);
                    int _14871 = _14778 + 1;
                    int _14875 = _14778 + 2;
                    float2 _14887 = float2(as_type<half2>(_1315._m0[_14778].y));
                    float2 _14896 = float2(as_type<half2>(_1315._m0[_14871].x));
                    float2 _14905 = float2(as_type<half2>(_1315._m0[_14871].w));
                    float2 _14914 = float2(as_type<half2>(_1315._m0[_14875].z));
                    float3 _15002 = (((((((float3(float2(as_type<half2>(_1315._m0[_14778].x)), _14887.x) * 0.2820949852466583251953125) + (float3(_14887.y, float2(as_type<half2>(_1315._m0[_14778].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_14778].w)), _14896.x) * _13082)) + (float3(_14896.y, float2(as_type<half2>(_1315._m0[_14871].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14871].z)), _14905.x) * _13093)) + (float3(_14905.y, float2(as_type<half2>(_1315._m0[_14875].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_14875].y)), _14914.x) * _13107)) + (float3(_14914.y, float2(as_type<half2>(_1315._m0[_14875].w))) * _13113);
                    int3 _15030 = min((_12720 + int3(1)), _13146);
                    int _15047 = _12976 + ((_15030.x + (_13152 * (_15030.y + (_13156 * _15030.z)))) * 4);
                    float3 _15068 = (((((float3(_15030) + float3(0.5)) / _12672) * _12661) * 2.0) - _12661) - _12899;
                    float _15078 = dot(_15068 * rsqrt(fast::max(dot(_15068, _15068), 1.0000000133514319600180897396058e-10)), _12999) + 1.0;
                    int _15110 = _15047 + 3;
                    float _15096 = ((_14008 * _12724.z) * ((0.25 * (_15078 * _15078)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_15110])[1u])).y > 0.5);
                    int _15140 = _15047 + 1;
                    int _15144 = _15047 + 2;
                    float2 _15156 = float2(as_type<half2>(_1315._m0[_15047].y));
                    float2 _15165 = float2(as_type<half2>(_1315._m0[_15140].x));
                    float2 _15174 = float2(as_type<half2>(_1315._m0[_15140].w));
                    float2 _15183 = float2(as_type<half2>(_1315._m0[_15144].z));
                    float3 _15271 = (((((((float3(float2(as_type<half2>(_1315._m0[_15047].x)), _15156.x) * 0.2820949852466583251953125) + (float3(_15156.y, float2(as_type<half2>(_1315._m0[_15047].z))) * _13079)) + (float3(float2(as_type<half2>(_1315._m0[_15047].w)), _15165.x) * _13082)) + (float3(_15165.y, float2(as_type<half2>(_1315._m0[_15140].y))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_15140].z)), _15174.x) * _13093)) + (float3(_15174.y, float2(as_type<half2>(_1315._m0[_15144].x))) * _13099)) + (float3(float2(as_type<half2>(_1315._m0[_15144].y)), _15183.x) * _13107)) + (float3(_15183.y, float2(as_type<half2>(_1315._m0[_15144].w))) * _13113);
                    float4 _12830 = ((_12791 + float4((_14733 + (float3(float2(as_type<half2>(_1315._m0[_14572].x)), float2(as_type<half2>(_1315._m0[_14572].y)).x) * _13127)) * _14558, _14558)) + float4((_15002 + (float3(float2(as_type<half2>(_1315._m0[_14841].x)), float2(as_type<half2>(_1315._m0[_14841].y)).x) * _13127)) * _14827, _14827)) + float4((_15271 + (float3(float2(as_type<half2>(_1315._m0[_15110].x)), float2(as_type<half2>(_1315._m0[_15110].y)).x) * _13127)) * _15096, _15096);
                    float _12834 = _12830.w;
                    float3 _24621;
                    if (_12834 > 9.9999997473787516355514526367188e-06)
                    {
                        _24621 = mix(_23676, (fast::max(_12830.xyz, float3(0.0)) / float3(_12834)) * _12970.z, float3(_24176));
                    }
                    else
                    {
                        _24621 = _23676;
                    }
                    _24620 = _24621;
                }
                _23677 = _23676;
            }
            else
            {
                _23677 = _23627;
            }
            float3 _23905;
            if (_317._m34.x > 0.5)
            {
                float3 _23714;
                if (_4803)
                {
                    float3 _4933 = reflect(-_4322, _23537);
                    float _15336 = _4933.x;
                    float _15341 = _4933.z;
                    float2 _15373 = float2((precise::atan2((_317._m29.z * _15336) - (_317._m29.w * _15341), -((_317._m29.w * _15336) + (_317._m29.z * _15341))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4933.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15305 = _23478 * 5.0;
                    int _15308 = min(int(_15305), 4);
                    float2 _15394 = (_15373 * float2(_2622[_15308].zw)) - float2(0.5);
                    float2 _15396 = floor(_15394);
                    float2 _15399 = _15394 - _15396;
                    int _15402 = int(_15396.x);
                    int _15405 = int(_15396.y);
                    int _23700;
                    if (_15402 < 0)
                    {
                        _23700 = _15402 + _2622[_15308].z;
                    }
                    else
                    {
                        _23700 = _15402;
                    }
                    int _23701;
                    if (_23700 >= _2622[_15308].z)
                    {
                        _23701 = _23700 - _2622[_15308].z;
                    }
                    else
                    {
                        _23701 = _23700;
                    }
                    int _15425 = _23701 + 1;
                    int _24795 = (_15425 == _2622[_15308].z) ? 0 : _15425;
                    int _15440 = min((_15405 + 1), (_2622[_15308].w - 1));
                    int _15442 = max(_15405, 0);
                    float3 _15495 = float3(_15399.x);
                    int _15315 = _15308 + 1;
                    float2 _15527 = (_15373 * float2(_2622[_15315].zw)) - float2(0.5);
                    float2 _15529 = floor(_15527);
                    float2 _15532 = _15527 - _15529;
                    int _15535 = int(_15529.x);
                    int _15538 = int(_15529.y);
                    int _23707;
                    if (_15535 < 0)
                    {
                        _23707 = _15535 + _2622[_15315].z;
                    }
                    else
                    {
                        _23707 = _15535;
                    }
                    int _23708;
                    if (_23707 >= _2622[_15315].z)
                    {
                        _23708 = _23707 - _2622[_15315].z;
                    }
                    else
                    {
                        _23708 = _23707;
                    }
                    int _15558 = _23708 + 1;
                    int _24796 = (_15558 == _2622[_15315].z) ? 0 : _15558;
                    int _15573 = min((_15538 + 1), (_2622[_15315].w - 1));
                    int _15575 = max(_15538, 0);
                    float3 _15628 = float3(_15532.x);
                    float3 _15330 = mix(mix(mix(_2565.read(uint2((_2622[_15308].xy + int2(_23701, _15442))), 0).xyz, _2565.read(uint2((_2622[_15308].xy + int2(_24795, _15442))), 0).xyz, _15495), mix(_2565.read(uint2((_2622[_15308].xy + int2(_23701, _15440))), 0).xyz, _2565.read(uint2((_2622[_15308].xy + int2(_24795, _15440))), 0).xyz, _15495), float3(_15399.y)), mix(mix(_2565.read(uint2((_2622[_15315].xy + int2(_23708, _15575))), 0).xyz, _2565.read(uint2((_2622[_15315].xy + int2(_24796, _15575))), 0).xyz, _15628), mix(_2565.read(uint2((_2622[_15315].xy + int2(_23708, _15573))), 0).xyz, _2565.read(uint2((_2622[_15315].xy + int2(_24796, _15573))), 0).xyz, _15628), float3(_15532.y)), float3(_15305 - float(_15308))) * _317._m29.y;
                    _23714 = _15330;
                }
                else
                {
                    _23714 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4322, _23537).y * 0.5) + 0.5)) * _317._m8.w, _23627, float3(_23478));
                }
                float3 _4953 = reflect(-_4322, _23537);
                int _15694 = int(_317._m34.x);
                float _23730;
                float3 _23796;
                _23796 = float3(0.0);
                _23730 = 0.0;
                float _24634;
                float3 _24635;
                for (int _23729 = 0; _23729 < _15694; _23796 = _24635, _23730 = _24634, _23729++)
                {
                    if (_23730 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15706 = _23729 * 8;
                    float4 _15821 = as_type<float4>(_1315._m0[_15706]);
                    float4 _15827 = as_type<float4>(_1315._m0[_15706 + 1]);
                    float4 _15833 = as_type<float4>(_1315._m0[_15706 + 2]);
                    float3 _15795 = _15821.xyz;
                    float3 _15802 = _15827.xyz;
                    float3 _15809 = _15833.xyz;
                    float3 _15815 = float3(dot(_15795, in.m_3602) + _15821.w, dot(_15802, in.m_3602) + _15827.w, dot(_15809, in.m_3602) + _15833.w);
                    float4 _15839 = as_type<float4>(_1315._m0[_15706 + 3]);
                    float _15717 = _15839.w;
                    float _23731;
                    do
                    {
                        float3 _15851 = _15839.xyz - abs(_15815);
                        float _15859 = fast::min(_15851.x, fast::min(_15851.y, _15851.z));
                        if (_15859 <= 0.0)
                        {
                            _23731 = 0.0;
                            break;
                        }
                        if (_15717 <= 0.0)
                        {
                            _23731 = 1.0;
                            break;
                        }
                        float _15871 = fast::min(_15859 / _15717, 1.0);
                        _23731 = (_15871 * _15871) * (3.0 - (2.0 * _15871));
                        break;
                    } while(false);
                    if (_23731 <= 0.0)
                    {
                        _24635 = _23796;
                        _24634 = _23730;
                        continue;
                    }
                    float4 _15886 = as_type<float4>(_1315._m0[_15706 + 4]);
                    float4 _15892 = as_type<float4>(_1315._m0[_15706 + 5]);
                    float3 _15915 = float3(dot(_15795, _4953), dot(_15802, _4953), dot(_15809, _4953));
                    float3 _23733;
                    if (_15886.w > 0.5)
                    {
                        float3 _15739 = _15886.xyz;
                        float3 _15945 = -_15739;
                        float3 _15947 = fast::clamp(_15815, _15945, _15739);
                        float3 _15957 = step(float3(9.9999999747524270787835121154785e-07), abs(_15915));
                        float3 _15967 = mix(float3(1000000015047466219876688855040.0), (mix(_15945, _15739, step(float3(0.0), _15915)) - _15947) / mix(float3(9.9999999747524270787835121154785e-07), _15915, _15957), _15957);
                        float3 _15983 = (_15947 + (_15915 * fast::max(fast::min(_15967.x, fast::min(_15967.y, _15967.z)), 0.0))) - _15892.xyz;
                        float3 _23732;
                        if (dot(_15983, _15983) > 9.9999999600419720025001879548654e-13)
                        {
                            _23732 = fast::normalize(_15983);
                        }
                        else
                        {
                            _23732 = _15915;
                        }
                        _23733 = _23732;
                    }
                    else
                    {
                        _23733 = _15915;
                    }
                    int _16000 = int(((device uint*)&_1315._m0[_15706 + 6])[0u]);
                    float2 _16050 = float2((precise::atan2(_23733.x, -_23733.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23733.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16016 = _23478 * 5.0;
                    int _16019 = min(int(_16016), 4);
                    int _16090 = _16000 + _1387[_16019].x;
                    float2 _16097 = (_16050 * float2(_1387[_16019].yz)) - float2(0.5);
                    float2 _16099 = floor(_16097);
                    float2 _16102 = _16097 - _16099;
                    int _16105 = int(_16099.x);
                    int _16108 = int(_16099.y);
                    int _23734;
                    if (_16105 < 0)
                    {
                        _23734 = _16105 + _1387[_16019].y;
                    }
                    else
                    {
                        _23734 = _16105;
                    }
                    int _23735;
                    if (_23734 >= _1387[_16019].y)
                    {
                        _23735 = _23734 - _1387[_16019].y;
                    }
                    else
                    {
                        _23735 = _23734;
                    }
                    int _16128 = _23735 + 1;
                    int _24797 = (_16128 == _1387[_16019].y) ? 0 : _16128;
                    int _16196 = _16090 + (max(_16108, 0) * _1387[_16019].y);
                    int _16198 = _16196 + _23735;
                    int _16200 = _16198 >> 1;
                    uint2 _23741;
                    if ((_16198 & 1) == 0)
                    {
                        _23741 = _1315._m0[_16200].xy;
                    }
                    else
                    {
                        _23741 = _1315._m0[_16200].zw;
                    }
                    int _16236 = _16196 + _24797;
                    int _16238 = _16236 >> 1;
                    uint2 _23743;
                    if ((_16236 & 1) == 0)
                    {
                        _23743 = _1315._m0[_16238].xy;
                    }
                    else
                    {
                        _23743 = _1315._m0[_16238].zw;
                    }
                    int _16272 = _16090 + (min((_16108 + 1), (_1387[_16019].z - 1)) * _1387[_16019].y);
                    int _16274 = _16272 + _23735;
                    int _16276 = _16274 >> 1;
                    uint2 _23746;
                    if ((_16274 & 1) == 0)
                    {
                        _23746 = _1315._m0[_16276].xy;
                    }
                    else
                    {
                        _23746 = _1315._m0[_16276].zw;
                    }
                    int _16312 = _16272 + _24797;
                    int _16314 = _16312 >> 1;
                    uint2 _23747;
                    if ((_16312 & 1) == 0)
                    {
                        _23747 = _1315._m0[_16314].xy;
                    }
                    else
                    {
                        _23747 = _1315._m0[_16314].zw;
                    }
                    float3 _16174 = float3(_16102.x);
                    int _16025 = _16019 + 1;
                    int _16377 = _16000 + _1387[_16025].x;
                    float2 _16384 = (_16050 * float2(_1387[_16025].yz)) - float2(0.5);
                    float2 _16386 = floor(_16384);
                    float2 _16389 = _16384 - _16386;
                    int _16392 = int(_16386.x);
                    int _16395 = int(_16386.y);
                    int _23748;
                    if (_16392 < 0)
                    {
                        _23748 = _16392 + _1387[_16025].y;
                    }
                    else
                    {
                        _23748 = _16392;
                    }
                    int _23749;
                    if (_23748 >= _1387[_16025].y)
                    {
                        _23749 = _23748 - _1387[_16025].y;
                    }
                    else
                    {
                        _23749 = _23748;
                    }
                    int _16415 = _23749 + 1;
                    int _24798 = (_16415 == _1387[_16025].y) ? 0 : _16415;
                    int _16483 = _16377 + (max(_16395, 0) * _1387[_16025].y);
                    int _16485 = _16483 + _23749;
                    int _16487 = _16485 >> 1;
                    uint2 _23755;
                    if ((_16485 & 1) == 0)
                    {
                        _23755 = _1315._m0[_16487].xy;
                    }
                    else
                    {
                        _23755 = _1315._m0[_16487].zw;
                    }
                    int _16523 = _16483 + _24798;
                    int _16525 = _16523 >> 1;
                    uint2 _23757;
                    if ((_16523 & 1) == 0)
                    {
                        _23757 = _1315._m0[_16525].xy;
                    }
                    else
                    {
                        _23757 = _1315._m0[_16525].zw;
                    }
                    int _16559 = _16377 + (min((_16395 + 1), (_1387[_16025].z - 1)) * _1387[_16025].y);
                    int _16561 = _16559 + _23749;
                    int _16563 = _16561 >> 1;
                    uint2 _23760;
                    if ((_16561 & 1) == 0)
                    {
                        _23760 = _1315._m0[_16563].xy;
                    }
                    else
                    {
                        _23760 = _1315._m0[_16563].zw;
                    }
                    int _16599 = _16559 + _24798;
                    int _16601 = _16599 >> 1;
                    uint2 _23761;
                    if ((_16599 & 1) == 0)
                    {
                        _23761 = _1315._m0[_16601].xy;
                    }
                    else
                    {
                        _23761 = _1315._m0[_16601].zw;
                    }
                    float3 _16461 = float3(_16389.x);
                    float3 _15755 = mix(mix(mix(float3(float2(as_type<half2>(_23741.x)), float2(as_type<half2>(_23741.y)).x), float3(float2(as_type<half2>(_23743.x)), float2(as_type<half2>(_23743.y)).x), _16174), mix(float3(float2(as_type<half2>(_23746.x)), float2(as_type<half2>(_23746.y)).x), float3(float2(as_type<half2>(_23747.x)), float2(as_type<half2>(_23747.y)).x), _16174), float3(_16102.y)), mix(mix(float3(float2(as_type<half2>(_23755.x)), float2(as_type<half2>(_23755.y)).x), float3(float2(as_type<half2>(_23757.x)), float2(as_type<half2>(_23757.y)).x), _16461), mix(float3(float2(as_type<half2>(_23760.x)), float2(as_type<half2>(_23760.y)).x), float3(float2(as_type<half2>(_23761.x)), float2(as_type<half2>(_23761.y)).x), _16461), float3(_16389.y)), float3(_16016 - float(_16019))) * _15892.w;
                    float _15759 = _23731 * (1.0 - _23730);
                    _24635 = _23796 + (_15755 * _15759);
                    _24634 = _23730 + _15759;
                }
                float3 _15777 = _23796 + (_23714 * (1.0 - _23730));
                bool _4970;
                if (_4368)
                {
                    _4970 = _317._m33.z > 0.5;
                }
                else
                {
                    _4970 = _4368;
                }
                float3 _23906;
                if (_4970)
                {
                    float3 _23872;
                    do
                    {
                        float _16686 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4333, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23478));
                        if (_16686 <= 0.0)
                        {
                            _23872 = _15777;
                            break;
                        }
                        float4 _16711 = _317._m30 * float4(in.m_3602 + ((_23506 - (_317._m31.xyz * dot(_23506, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16724 = ((float2(_16711.x, -_16711.y) / float2(_16711.w)) * 0.5) + float2(0.5);
                        float _16728 = _317._m32.z * _23478;
                        float3 _23870;
                        float _23871;
                        _23871 = 0.0;
                        _23870 = float3(0.0);
                        for (int _23869 = 0; _23869 < 12; )
                        {
                            float _16735 = float(_23869);
                            float _16743 = _16735 * 2.3999631404876708984375;
                            float2 _16755 = _16724 + (float2(cos(_16743) * _317._m33.y, sin(_16743)) * (sqrt((_16735 + 0.5) * 0.083333335816860198974609375) * _16728));
                            float2 _16760 = fast::min(_16755, float2(1.0) - _16755);
                            float _16766 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16760.x, _16760.y));
                            float4 _16774 = _3916.sample(_2567, fast::clamp(_16755, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16776 = _16774.xyz;
                            _23871 += (_16774.w * _16766);
                            _23870 += ((_16776 / (float3(1.0) - fast::min(_16776, float3(0.99500000476837158203125)))) * _16766);
                            _23869++;
                            continue;
                        }
                        _23872 = mix(_15777, (_23870 * float3(0.083333335816860198974609375)) + (_15777 * (1.0 - (_23871 * 0.083333335816860198974609375))), float3(_16686));
                        break;
                    } while(false);
                    _23906 = _23872;
                }
                else
                {
                    _23906 = _15777;
                }
                _23905 = _23906;
            }
            else
            {
                _23905 = _23636;
            }
            _24142 = _4888 + (((_4877 * (_23677 - _23627)) + (_4872 * (_23905 - _23636))) * _23655);
        }
        else
        {
            _24142 = _4888;
        }
        float3 _24212;
        if (_317._m13.w > 0.5)
        {
            float2 _16840 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16868 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16840.y) * _317._m13.x) + _16840.x);
            uint _16870 = _16868 >> uint(2);
            uint _16872 = _16868 & 3u;
            uint _16876 = _3731._m0[_16870][_16872] & 65535u;
            uint _16878 = _3731._m0[_16870][_16872] >> uint(16);
            float3 _24141;
            _24141 = _24142;
            float3 _5099;
            spvUnsafeArray<float2, 3> _17286;
            spvUnsafeArray<float2, 3> _17287;
            spvUnsafeArray<float2, 3> _17499;
            spvUnsafeArray<float2, 3> _17500;
            for (uint _24007 = _16876; _24007 < (_16876 + _16878); _24141 = _5099, _24007++)
            {
                uint _16884 = _24007 / 3u;
                uint _16897 = (_3752._m0[_16884 >> uint(2)][_16884 & 3u] >> ((_24007 - (_16884 * 3u)) * 10u)) & 1023u;
                float3 _16914 = _3595._m0[_16897].xyz - in.m_3602;
                float _16917 = dot(_16914, _16914);
                float _16921 = _16917 * _3595._m0[_16897].w;
                float _16926 = fast::clamp(1.0 - (_16921 * _16921), 0.0, 1.0);
                float3 _16931 = _16914 * rsqrt(fast::max(_16917, 9.9999999392252902907785028219223e-09));
                float _16949 = fast::clamp((dot(-_16931, _3637._m0[_16897].xyz) * _3629._m0[_16897].w) + _3637._m0[_16897].w, 0.0, 1.0);
                float3 _16962 = _3629._m0[_16897].xyz * ((((_16926 * _16926) * _16949) * _16949) / fast::max(_16917, 9.9999997473787516355514526367188e-05));
                float3 _24139;
                if (_4338)
                {
                    float _24034;
                    do
                    {
                        uint _16998 = uint(_317._m21.z);
                        if (_16897 < _16998)
                        {
                            float _17020 = _317._m26[_16897].z * fast::max((_317._m15[_16897] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _17044 = _317._m15[_16897] * float4((in.m_3602 + (_4333 * (_17020 * _317._m25.x))) + (_16931 * (_17020 * _317._m25.y)), 1.0);
                            float _17046 = _17044.w;
                            if (_17046 <= 0.0)
                            {
                                _24034 = 1.0;
                                break;
                            }
                            float3 _17055 = _17044.xyz / float3(_17046);
                            float _17057 = _17055.x;
                            bool _17058 = _17057 < 0.0;
                            bool _17065;
                            if (!_17058)
                            {
                                _17065 = _17057 > 1.0;
                            }
                            else
                            {
                                _17065 = _17058;
                            }
                            bool _17072;
                            if (!_17065)
                            {
                                _17072 = _17055.y < 0.0;
                            }
                            else
                            {
                                _17072 = _17065;
                            }
                            bool _17079;
                            if (!_17072)
                            {
                                _17079 = _17055.y > 1.0;
                            }
                            else
                            {
                                _17079 = _17072;
                            }
                            bool _17086;
                            if (!_17079)
                            {
                                _17086 = _17055.z > 1.0;
                            }
                            else
                            {
                                _17086 = _17079;
                            }
                            if (_17086)
                            {
                                _24034 = 1.0;
                                break;
                            }
                            float _17092 = _17055.z;
                            float2 _17258 = _317._m22.xy * 0.5;
                            float2 _17263 = _317._m26[_16897].xy + (_17055.xy * _317._m23.zw);
                            float4 _17276 = float4(_317._m26[_16897].xy + _17258, (_317._m26[_16897].xy + _317._m23.zw) - _17258);
                            float _24033;
                            do
                            {
                                int _17302 = int(_317._m22.z);
                                if (_17302 <= 0)
                                {
                                    float2 _17312 = fast::clamp(_17263, _17276.xy, _17276.zw);
                                    _24033 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17312, _17092).xy, _17092);
                                    break;
                                }
                                float2 _17325 = (_17263 / _317._m22.xy) + float2(0.5);
                                float2 _17326 = floor(_17325);
                                float2 _17331 = _17325 - _17326;
                                float2 _17334 = _17326 - float2(0.5);
                                bool _17338 = _17302 == 1;
                                if (_17338)
                                {
                                    float2 _17341 = _17331 * 2.0;
                                    _17286[0] = float2(3.0) - _17341;
                                    _17286[1] = float2(1.0) + _17341;
                                    _17287[0] = ((float2(2.0) - _17331) / _17286[0]) - float2(1.0);
                                    _17287[1] = (_17331 / _17286[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17368 = _17331 * 3.0;
                                    _17286[0] = float2(4.0) - _17368;
                                    _17286[1] = float2(7.0);
                                    _17286[2] = float2(1.0) + _17368;
                                    _17287[0] = ((float2(3.0) - (_17331 * 2.0)) / _17286[0]) - float2(2.0);
                                    _17287[1] = (float2(3.0) + _17331) / _17286[1];
                                    _17287[2] = (_17331 / _17286[2]) + float2(2.0);
                                }
                                int _24800 = _17338 ? 2 : 3;
                                int _24023;
                                float _24026;
                                _24026 = 0.0;
                                _24023 = 0;
                                float _24032;
                                for (; _24023 < _24800; _24026 = _24032, _24023++)
                                {
                                    _24032 = _24026;
                                    for (int _24029 = 0; _24029 < _24800; )
                                    {
                                        _24032 += ((_17286[_24029].x * _17286[_24023].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17334 + float2(_17287[_24029].x, _17287[_24023].y)), _17276.xy, _17276.zw), _17092).xy, _17092));
                                        _24029++;
                                        continue;
                                    }
                                }
                                _24033 = _24026 * (_17338 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24034 = _24033;
                            break;
                        }
                        uint _17102 = _16897 - _16998;
                        if (_17102 >= uint(_317._m21.w))
                        {
                            _24034 = 1.0;
                            break;
                        }
                        float _17123 = _317._m27[_17102].w * length(in.m_3602 - _317._m27[_17102].xyz);
                        float3 _17141 = ((in.m_3602 + (_4333 * (_17123 * _317._m25.x))) + (_16931 * (_17123 * _317._m25.y))) - _317._m27[_17102].xyz;
                        float3 _17143 = abs(_17141);
                        float _17145 = _17143.x;
                        float _17147 = _17143.y;
                        bool _17148 = _17145 >= _17147;
                        bool _17156;
                        if (_17148)
                        {
                            _17156 = _17145 >= _17143.z;
                        }
                        else
                        {
                            _17156 = _17148;
                        }
                        float _24008;
                        int _24010;
                        if (_17156)
                        {
                            _24010 = (_17141.x > 0.0) ? 0 : 1;
                            _24008 = _17145;
                        }
                        else
                        {
                            float _17168 = _17143.z;
                            bool _17169 = _17147 >= _17168;
                            int _24011;
                            if (_17169)
                            {
                                _24011 = (_17141.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24011 = (_17141.z > 0.0) ? 4 : 5;
                            }
                            _24010 = _24011;
                            _24008 = _17169 ? _17147 : _17168;
                        }
                        if (_24008 <= 0.0)
                        {
                            _24034 = 1.0;
                            break;
                        }
                        float2 _17206 = float2(dot(_17141, _995[_24010]), dot(_17141, _1004[_24010])) / float2(_24008 * _317._m24.z);
                        float _17213 = _317._m28[_17102].z + (_317._m28[_17102].w / _24008);
                        if (_17213 > 1.0)
                        {
                            _24034 = 1.0;
                            break;
                        }
                        float2 _17231 = _317._m28[_17102].xy + (float2(float(spvSMod(_24010, 3)), float(_24010 / 3)) * _317._m24.xy);
                        float2 _17471 = _317._m22.xy * 0.5;
                        float2 _17476 = _17231 + (float2(0.5 + (0.5 * _17206.x), 0.5 - (0.5 * _17206.y)) * _317._m24.xy);
                        float4 _17489 = float4(_17231 + _17471, (_17231 + _317._m24.xy) - _17471);
                        float _24022;
                        do
                        {
                            int _17515 = int(_317._m22.z);
                            if (_17515 <= 0)
                            {
                                _24022 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17476, _17489.xy, _17489.zw), _17213).xy, _17213);
                                break;
                            }
                            float2 _17538 = (_17476 / _317._m22.xy) + float2(0.5);
                            float2 _17539 = floor(_17538);
                            float2 _17544 = _17538 - _17539;
                            float2 _17547 = _17539 - float2(0.5);
                            bool _17551 = _17515 == 1;
                            if (_17551)
                            {
                                float2 _17554 = _17544 * 2.0;
                                _17499[0] = float2(3.0) - _17554;
                                _17499[1] = float2(1.0) + _17554;
                                _17500[0] = ((float2(2.0) - _17544) / _17499[0]) - float2(1.0);
                                _17500[1] = (_17544 / _17499[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17581 = _17544 * 3.0;
                                _17499[0] = float2(4.0) - _17581;
                                _17499[1] = float2(7.0);
                                _17499[2] = float2(1.0) + _17581;
                                _17500[0] = ((float2(3.0) - (_17544 * 2.0)) / _17499[0]) - float2(2.0);
                                _17500[1] = (float2(3.0) + _17544) / _17499[1];
                                _17500[2] = (_17544 / _17499[2]) + float2(2.0);
                            }
                            int _24803 = _17551 ? 2 : 3;
                            int _24012;
                            float _24015;
                            _24015 = 0.0;
                            _24012 = 0;
                            float _24021;
                            for (; _24012 < _24803; _24015 = _24021, _24012++)
                            {
                                _24021 = _24015;
                                for (int _24018 = 0; _24018 < _24803; )
                                {
                                    _24021 += ((_17499[_24018].x * _17499[_24012].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17547 + float2(_17500[_24018].x, _17500[_24012].y)), _17489.xy, _17489.zw), _17213).xy, _17213));
                                    _24018++;
                                    continue;
                                }
                            }
                            _24022 = _24015 * (_17551 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24034 = _24022;
                        break;
                    } while(false);
                    _24139 = _16962 * _24034;
                }
                else
                {
                    _24139 = _16962;
                }
                float3 _5051 = fast::normalize(_16931 + _4322);
                float _5056 = fast::clamp(dot(_23506, _16931), 0.0, 1.0);
                float _5061 = fast::clamp(dot(_23506, _5051), 0.0, 1.0);
                float3 _17686 = _4664 + (_11706 * powr(1.0 - fast::clamp(dot(_4322, _5051), 0.0, 1.0), 5.0));
                float _17700 = ((_5061 * _5061) * _11721) + 1.0;
                _5099 = _24141 + (((((float3(1.0) - _17686) * _4658) + ((_17686 * ((_11716 / ((3.1415927410125732421875 * _17700) * _17700)) * (0.5 / fast::max((_5056 * _11747) + (_23542 * sqrt(((_5056 * _5056) * _11743) + _11716)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5056) * _24139);
            }
            _24212 = _24141;
        }
        else
        {
            _24212 = _24142;
        }
        _24208 = _24212;
    }
    float4 _5116 = _5111.sample(_2567, _3983);
    float _5134 = -length(_4321);
    float _24294;
    if (_317._m9.w != 0.0)
    {
        float _5158 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _24291;
        if (abs(_5158) < 9.9999997473787516355514526367188e-05)
        {
            _24291 = 1.0 - (0.5 * _5158);
        }
        else
        {
            _24291 = (1.0 - exp(fast::min(-_5158, 60.0))) / _5158;
        }
        _24294 = 1.0 - exp((_5134 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _24291);
    }
    else
    {
        _24294 = 1.0 - exp(_5134 * _317._m7.w);
    }
    float3 _24341;
    if (_317._m34.z > 0.5)
    {
        float3 _24305;
        if (_317._m29.x > 0.5)
        {
            float _17799 = (_317._m29.z * _23506.x) - (_317._m29.w * _23506.z);
            float _17812 = (_317._m29.w * _23506.x) + (_317._m29.z * _23506.z);
            float _17830 = 1.09254801273345947265625 * _17799;
            spvUnsafeArray<float, 9> _20815 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23506.y, 0.48860299587249755859375 * _17812, 0.48860299587249755859375 * _17799, _17830 * _23506.y, (1.09254801273345947265625 * _23506.y) * _17812, 0.3153919875621795654296875 * (((3.0 * _17812) * _17812) - 1.0), _17830 * _17812, 0.546274006366729736328125 * ((_17799 * _17799) - (_23506.y * _23506.y)) });
            spvUnsafeArray<float, 9> _17744 = _20815;
            float3 _24304;
            _24304 = float3(0.0);
            for (int _24303 = 0; _24303 < 9; )
            {
                _24304 += (_2565.read(uint2((int2(496, 256) + int2(_24303, 0))), 0).xyz * _17744[_24303]);
                _24303++;
                continue;
            }
            _24305 = fast::max(_24304, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24305 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23506.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _24310;
        if (_317._m34.y > 0.5)
        {
            int _18007 = int(_317._m34.y);
            int _18010 = int(_317._m34.x);
            float3 _24309;
            _24309 = _24305;
            float3 _24664;
            for (int _24308 = 0; _24308 < _18007; _24309 = _24664, _24308++)
            {
                int _18022 = 8 * (_18010 + _24308);
                float4 _18231 = as_type<float4>(_1315._m0[_18022 + 3]);
                float4 _18275 = as_type<float4>(_1315._m0[_18022]);
                float4 _18281 = as_type<float4>(_1315._m0[_18022 + 1]);
                float4 _18287 = as_type<float4>(_1315._m0[_18022 + 2]);
                float3 _18249 = _18275.xyz;
                float _18253 = _18275.w;
                float3 _18256 = _18281.xyz;
                float _18260 = _18281.w;
                float3 _18263 = _18287.xyz;
                float _18267 = _18287.w;
                float3 _18269 = float3(dot(_18249, in.m_3602) + _18253, dot(_18256, in.m_3602) + _18260, dot(_18263, in.m_3602) + _18267);
                float3 _18031 = _18231.xyz;
                float _18033 = _18231.w;
                float _24496;
                do
                {
                    float3 _18299 = _18031 - abs(_18269);
                    float _18307 = fast::min(_18299.x, fast::min(_18299.y, _18299.z));
                    if (_18307 <= 0.0)
                    {
                        _24496 = 0.0;
                        break;
                    }
                    if (_18033 <= 0.0)
                    {
                        _24496 = 1.0;
                        break;
                    }
                    float _18319 = fast::min(_18307 / _18033, 1.0);
                    _24496 = (_18319 * _18319) * (3.0 - (2.0 * _18319));
                    break;
                } while(false);
                if (_24496 <= 0.0)
                {
                    _24664 = _24309;
                    continue;
                }
                float3 _18042 = as_type<float4>(_1315._m0[_18022 + 4]).xyz;
                float4 _18340 = as_type<float4>(_1315._m0[_18022 + 5]);
                int _18346 = int(((device uint*)&_1315._m0[_18022 + 6])[0u]);
                float _18356 = dot(_18249, _23506);
                float _18362 = dot(_18256, _23506);
                float _18368 = dot(_18263, _23506);
                float3 _18369 = float3(_18356, _18362, _18368);
                float3 _18062 = (in.m_3602 + (_23506 * _18340.x)) + (_4322 * _18340.y);
                float3 _18081 = fast::clamp((((float3(dot(_18249, _18062) + _18253, dot(_18256, _18062) + _18260, dot(_18263, _18062) + _18267) + _18031) / fast::max(_18031 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18042) - float3(0.5), float3(0.0), _18042 - float3(1.0));
                int3 _18083 = int3(_18042);
                int3 _18090 = min(int3(_18081), max((_18083 - int3(2)), int3(0)));
                float3 _18094 = _18081 - float3(_18090);
                float _18449 = 0.48860299587249755859375 * _18362;
                float _18452 = 0.48860299587249755859375 * _18368;
                float _18455 = 0.48860299587249755859375 * _18356;
                float _18460 = 1.09254801273345947265625 * _18356;
                float _18463 = _18460 * _18362;
                float _18469 = (1.09254801273345947265625 * _18362) * _18368;
                float _18477 = 0.3153919875621795654296875 * (((3.0 * _18368) * _18368) - 1.0);
                float _18483 = _18460 * _18368;
                float _18497 = 0.546274006366729736328125 * ((_18356 * _18356) - (_18362 * _18362));
                int3 _18516 = _18083 - int3(1);
                int3 _18517 = min(_18090, _18516);
                int _18522 = _18083.x;
                int _18526 = _18083.y;
                int _18534 = _18346 + ((_18517.x + (_18522 * (_18517.y + (_18526 * _18517.z)))) * 4);
                float3 _18537 = float3(1.0) - _18094;
                float3 _18555 = (((((float3(_18517) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _18565 = dot(_18555 * rsqrt(fast::max(dot(_18555, _18555), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                float _18568 = _18537.x;
                float _18570 = _18537.y;
                float _18571 = _18568 * _18570;
                float _18573 = _18537.z;
                int _18597 = _18534 + 3;
                float _18583 = ((_18571 * _18573) * ((0.25 * (_18565 * _18565)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18597])[1u])).y > 0.5);
                int _18627 = _18534 + 1;
                int _18631 = _18534 + 2;
                float2 _18643 = float2(as_type<half2>(_1315._m0[_18534].y));
                float2 _18652 = float2(as_type<half2>(_1315._m0[_18627].x));
                float2 _18661 = float2(as_type<half2>(_1315._m0[_18627].w));
                float2 _18670 = float2(as_type<half2>(_1315._m0[_18631].z));
                float3 _18758 = (((((((float3(float2(as_type<half2>(_1315._m0[_18534].x)), _18643.x) * 0.2820949852466583251953125) + (float3(_18643.y, float2(as_type<half2>(_1315._m0[_18534].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_18534].w)), _18652.x) * _18452)) + (float3(_18652.y, float2(as_type<half2>(_1315._m0[_18627].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_18627].z)), _18661.x) * _18463)) + (float3(_18661.y, float2(as_type<half2>(_1315._m0[_18631].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_18631].y)), _18670.x) * _18477)) + (float3(_18670.y, float2(as_type<half2>(_1315._m0[_18631].w))) * _18483);
                int3 _18786 = min((_18090 + int3(1, 0, 0)), _18516);
                int _18803 = _18346 + ((_18786.x + (_18522 * (_18786.y + (_18526 * _18786.z)))) * 4);
                float3 _18824 = (((((float3(_18786) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _18834 = dot(_18824 * rsqrt(fast::max(dot(_18824, _18824), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                float _18840 = _18094.x * _18570;
                int _18866 = _18803 + 3;
                float _18852 = ((_18840 * _18573) * ((0.25 * (_18834 * _18834)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18866])[1u])).y > 0.5);
                int _18896 = _18803 + 1;
                int _18900 = _18803 + 2;
                float2 _18912 = float2(as_type<half2>(_1315._m0[_18803].y));
                float2 _18921 = float2(as_type<half2>(_1315._m0[_18896].x));
                float2 _18930 = float2(as_type<half2>(_1315._m0[_18896].w));
                float2 _18939 = float2(as_type<half2>(_1315._m0[_18900].z));
                float3 _19027 = (((((((float3(float2(as_type<half2>(_1315._m0[_18803].x)), _18912.x) * 0.2820949852466583251953125) + (float3(_18912.y, float2(as_type<half2>(_1315._m0[_18803].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_18803].w)), _18921.x) * _18452)) + (float3(_18921.y, float2(as_type<half2>(_1315._m0[_18896].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_18896].z)), _18930.x) * _18463)) + (float3(_18930.y, float2(as_type<half2>(_1315._m0[_18900].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_18900].y)), _18939.x) * _18477)) + (float3(_18939.y, float2(as_type<half2>(_1315._m0[_18900].w))) * _18483);
                int3 _19055 = min((_18090 + int3(0, 1, 0)), _18516);
                int _19072 = _18346 + ((_19055.x + (_18522 * (_19055.y + (_18526 * _19055.z)))) * 4);
                float3 _19093 = (((((float3(_19055) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _19103 = dot(_19093 * rsqrt(fast::max(dot(_19093, _19093), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                float _19109 = _18568 * _18094.y;
                int _19135 = _19072 + 3;
                float _19121 = ((_19109 * _18573) * ((0.25 * (_19103 * _19103)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19135])[1u])).y > 0.5);
                int _19165 = _19072 + 1;
                int _19169 = _19072 + 2;
                float2 _19181 = float2(as_type<half2>(_1315._m0[_19072].y));
                float2 _19190 = float2(as_type<half2>(_1315._m0[_19165].x));
                float2 _19199 = float2(as_type<half2>(_1315._m0[_19165].w));
                float2 _19208 = float2(as_type<half2>(_1315._m0[_19169].z));
                float3 _19296 = (((((((float3(float2(as_type<half2>(_1315._m0[_19072].x)), _19181.x) * 0.2820949852466583251953125) + (float3(_19181.y, float2(as_type<half2>(_1315._m0[_19072].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_19072].w)), _19190.x) * _18452)) + (float3(_19190.y, float2(as_type<half2>(_1315._m0[_19165].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19165].z)), _19199.x) * _18463)) + (float3(_19199.y, float2(as_type<half2>(_1315._m0[_19169].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_19169].y)), _19208.x) * _18477)) + (float3(_19208.y, float2(as_type<half2>(_1315._m0[_19169].w))) * _18483);
                int3 _19324 = min((_18090 + int3(1, 1, 0)), _18516);
                int _19341 = _18346 + ((_19324.x + (_18522 * (_19324.y + (_18526 * _19324.z)))) * 4);
                float3 _19362 = (((((float3(_19324) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _19372 = dot(_19362 * rsqrt(fast::max(dot(_19362, _19362), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                float _19378 = _18094.x * _18094.y;
                int _19404 = _19341 + 3;
                float _19390 = ((_19378 * _18573) * ((0.25 * (_19372 * _19372)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19404])[1u])).y > 0.5);
                int _19434 = _19341 + 1;
                int _19438 = _19341 + 2;
                float2 _19450 = float2(as_type<half2>(_1315._m0[_19341].y));
                float2 _19459 = float2(as_type<half2>(_1315._m0[_19434].x));
                float2 _19468 = float2(as_type<half2>(_1315._m0[_19434].w));
                float2 _19477 = float2(as_type<half2>(_1315._m0[_19438].z));
                float3 _19565 = (((((((float3(float2(as_type<half2>(_1315._m0[_19341].x)), _19450.x) * 0.2820949852466583251953125) + (float3(_19450.y, float2(as_type<half2>(_1315._m0[_19341].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_19341].w)), _19459.x) * _18452)) + (float3(_19459.y, float2(as_type<half2>(_1315._m0[_19434].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19434].z)), _19468.x) * _18463)) + (float3(_19468.y, float2(as_type<half2>(_1315._m0[_19438].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_19438].y)), _19477.x) * _18477)) + (float3(_19477.y, float2(as_type<half2>(_1315._m0[_19438].w))) * _18483);
                int3 _19593 = min((_18090 + int3(0, 0, 1)), _18516);
                int _19610 = _18346 + ((_19593.x + (_18522 * (_19593.y + (_18526 * _19593.z)))) * 4);
                float3 _19631 = (((((float3(_19593) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _19641 = dot(_19631 * rsqrt(fast::max(dot(_19631, _19631), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                int _19673 = _19610 + 3;
                float _19659 = ((_18571 * _18094.z) * ((0.25 * (_19641 * _19641)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19673])[1u])).y > 0.5);
                int _19703 = _19610 + 1;
                int _19707 = _19610 + 2;
                float2 _19719 = float2(as_type<half2>(_1315._m0[_19610].y));
                float2 _19728 = float2(as_type<half2>(_1315._m0[_19703].x));
                float2 _19737 = float2(as_type<half2>(_1315._m0[_19703].w));
                float2 _19746 = float2(as_type<half2>(_1315._m0[_19707].z));
                float3 _19834 = (((((((float3(float2(as_type<half2>(_1315._m0[_19610].x)), _19719.x) * 0.2820949852466583251953125) + (float3(_19719.y, float2(as_type<half2>(_1315._m0[_19610].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_19610].w)), _19728.x) * _18452)) + (float3(_19728.y, float2(as_type<half2>(_1315._m0[_19703].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19703].z)), _19737.x) * _18463)) + (float3(_19737.y, float2(as_type<half2>(_1315._m0[_19707].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_19707].y)), _19746.x) * _18477)) + (float3(_19746.y, float2(as_type<half2>(_1315._m0[_19707].w))) * _18483);
                float4 _18161 = (((float4((_18758 + (float3(float2(as_type<half2>(_1315._m0[_18597].x)), float2(as_type<half2>(_1315._m0[_18597].y)).x) * _18497)) * _18583, _18583) + float4((_19027 + (float3(float2(as_type<half2>(_1315._m0[_18866].x)), float2(as_type<half2>(_1315._m0[_18866].y)).x) * _18497)) * _18852, _18852)) + float4((_19296 + (float3(float2(as_type<half2>(_1315._m0[_19135].x)), float2(as_type<half2>(_1315._m0[_19135].y)).x) * _18497)) * _19121, _19121)) + float4((_19565 + (float3(float2(as_type<half2>(_1315._m0[_19404].x)), float2(as_type<half2>(_1315._m0[_19404].y)).x) * _18497)) * _19390, _19390)) + float4((_19834 + (float3(float2(as_type<half2>(_1315._m0[_19673].x)), float2(as_type<half2>(_1315._m0[_19673].y)).x) * _18497)) * _19659, _19659);
                int3 _19862 = min((_18090 + int3(1, 0, 1)), _18516);
                int _19879 = _18346 + ((_19862.x + (_18522 * (_19862.y + (_18526 * _19862.z)))) * 4);
                float3 _19900 = (((((float3(_19862) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _19910 = dot(_19900 * rsqrt(fast::max(dot(_19900, _19900), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                int _19942 = _19879 + 3;
                float _19928 = ((_18840 * _18094.z) * ((0.25 * (_19910 * _19910)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19942])[1u])).y > 0.5);
                int _19972 = _19879 + 1;
                int _19976 = _19879 + 2;
                float2 _19988 = float2(as_type<half2>(_1315._m0[_19879].y));
                float2 _19997 = float2(as_type<half2>(_1315._m0[_19972].x));
                float2 _20006 = float2(as_type<half2>(_1315._m0[_19972].w));
                float2 _20015 = float2(as_type<half2>(_1315._m0[_19976].z));
                float3 _20103 = (((((((float3(float2(as_type<half2>(_1315._m0[_19879].x)), _19988.x) * 0.2820949852466583251953125) + (float3(_19988.y, float2(as_type<half2>(_1315._m0[_19879].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_19879].w)), _19997.x) * _18452)) + (float3(_19997.y, float2(as_type<half2>(_1315._m0[_19972].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19972].z)), _20006.x) * _18463)) + (float3(_20006.y, float2(as_type<half2>(_1315._m0[_19976].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_19976].y)), _20015.x) * _18477)) + (float3(_20015.y, float2(as_type<half2>(_1315._m0[_19976].w))) * _18483);
                int3 _20131 = min((_18090 + int3(0, 1, 1)), _18516);
                int _20148 = _18346 + ((_20131.x + (_18522 * (_20131.y + (_18526 * _20131.z)))) * 4);
                float3 _20169 = (((((float3(_20131) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _20179 = dot(_20169 * rsqrt(fast::max(dot(_20169, _20169), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                int _20211 = _20148 + 3;
                float _20197 = ((_19109 * _18094.z) * ((0.25 * (_20179 * _20179)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20211])[1u])).y > 0.5);
                int _20241 = _20148 + 1;
                int _20245 = _20148 + 2;
                float2 _20257 = float2(as_type<half2>(_1315._m0[_20148].y));
                float2 _20266 = float2(as_type<half2>(_1315._m0[_20241].x));
                float2 _20275 = float2(as_type<half2>(_1315._m0[_20241].w));
                float2 _20284 = float2(as_type<half2>(_1315._m0[_20245].z));
                float3 _20372 = (((((((float3(float2(as_type<half2>(_1315._m0[_20148].x)), _20257.x) * 0.2820949852466583251953125) + (float3(_20257.y, float2(as_type<half2>(_1315._m0[_20148].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_20148].w)), _20266.x) * _18452)) + (float3(_20266.y, float2(as_type<half2>(_1315._m0[_20241].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_20241].z)), _20275.x) * _18463)) + (float3(_20275.y, float2(as_type<half2>(_1315._m0[_20245].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_20245].y)), _20284.x) * _18477)) + (float3(_20284.y, float2(as_type<half2>(_1315._m0[_20245].w))) * _18483);
                int3 _20400 = min((_18090 + int3(1)), _18516);
                int _20417 = _18346 + ((_20400.x + (_18522 * (_20400.y + (_18526 * _20400.z)))) * 4);
                float3 _20438 = (((((float3(_20400) + float3(0.5)) / _18042) * _18031) * 2.0) - _18031) - _18269;
                float _20448 = dot(_20438 * rsqrt(fast::max(dot(_20438, _20438), 1.0000000133514319600180897396058e-10)), _18369) + 1.0;
                int _20480 = _20417 + 3;
                float _20466 = ((_19378 * _18094.z) * ((0.25 * (_20448 * _20448)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20480])[1u])).y > 0.5);
                int _20510 = _20417 + 1;
                int _20514 = _20417 + 2;
                float2 _20526 = float2(as_type<half2>(_1315._m0[_20417].y));
                float2 _20535 = float2(as_type<half2>(_1315._m0[_20510].x));
                float2 _20544 = float2(as_type<half2>(_1315._m0[_20510].w));
                float2 _20553 = float2(as_type<half2>(_1315._m0[_20514].z));
                float3 _20641 = (((((((float3(float2(as_type<half2>(_1315._m0[_20417].x)), _20526.x) * 0.2820949852466583251953125) + (float3(_20526.y, float2(as_type<half2>(_1315._m0[_20417].z))) * _18449)) + (float3(float2(as_type<half2>(_1315._m0[_20417].w)), _20535.x) * _18452)) + (float3(_20535.y, float2(as_type<half2>(_1315._m0[_20510].y))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_20510].z)), _20544.x) * _18463)) + (float3(_20544.y, float2(as_type<half2>(_1315._m0[_20514].x))) * _18469)) + (float3(float2(as_type<half2>(_1315._m0[_20514].y)), _20553.x) * _18477)) + (float3(_20553.y, float2(as_type<half2>(_1315._m0[_20514].w))) * _18483);
                float4 _18200 = ((_18161 + float4((_20103 + (float3(float2(as_type<half2>(_1315._m0[_19942].x)), float2(as_type<half2>(_1315._m0[_19942].y)).x) * _18497)) * _19928, _19928)) + float4((_20372 + (float3(float2(as_type<half2>(_1315._m0[_20211].x)), float2(as_type<half2>(_1315._m0[_20211].y)).x) * _18497)) * _20197, _20197)) + float4((_20641 + (float3(float2(as_type<half2>(_1315._m0[_20480].x)), float2(as_type<half2>(_1315._m0[_20480].y)).x) * _18497)) * _20466, _20466);
                float _18204 = _18200.w;
                float3 _24665;
                if (_18204 > 9.9999997473787516355514526367188e-06)
                {
                    _24665 = mix(_24309, (fast::max(_18200.xyz, float3(0.0)) / float3(_18204)) * _18340.z, float3(_24496));
                }
                else
                {
                    _24665 = _24309;
                }
                _24664 = _24665;
            }
            _24310 = _24309;
        }
        else
        {
            _24310 = _24305;
        }
        _24341 = _24310 * _23655;
    }
    else
    {
        _24341 = mix(mix(_24208, _23487, float3(_2910._m1.y)) + ((_2910._m5.xyz * _5116.xyz) * (float3(1.0) + in.m_4335.yzw)), _317._m7.xyz, float3(_24294));
    }
    float3 _24342;
    if (_317._m33.w > 0.5)
    {
        _24342 = _24341 / (float3(1.0) + _24341);
    }
    else
    {
        _24342 = _24341;
    }
    out.m_5258 = float4(_24342, in.m_4002.w);
    float2 _24495;
    do
    {
        if (in.m_5268.w <= 0.0)
        {
            _24495 = float2(0.0);
            break;
        }
        _24495 = ((in.m_5268.xy / float2(in.m_5268.w)) - (in.m_5267.xy / float2(in.m_5267.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5266 = _24495;
    return out;
}

