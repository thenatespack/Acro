// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 63627ec04ebdc516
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

struct _344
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

struct _1579
{
    uint4 _m0[1];
};

struct _3174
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

struct _3858
{
    float4 _m0[1024];
};

struct _3892
{
    float4 _m0[1024];
};

struct _3900
{
    float4 _m0[1024];
};

struct _3993
{
    uint4 _m0[1024];
};

struct _4014
{
    uint4 _m0[1024];
};

constant float3 _23982 = {};
constant float2 _24020 = {};
constant float4 _24035 = {};

constant spvUnsafeArray<float3, 4> _941 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1258 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1267 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1653 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2888 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5522 [[color(0)]];
    float2 m_5530 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3867 [[user(locn0)]];
    float3 m_3246 [[user(locn1)]];
    float2 m_4233 [[user(locn2)]];
    float4 m_4266 [[user(locn3)]];
    float3 m_3279 [[user(locn4)]];
    float4 m_4599 [[user(locn5)]];
    float4 m_5531 [[user(locn6)]];
    float4 m_5532 [[user(locn7)]];
    float4 m_3251 [[user(locn8)]];
    float3 m_3387 [[user(locn11)]];
    float3 m_3389 [[user(locn12)]];
    float3 m_3391 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3174& _3176 [[buffer(2)]], constant _3858& _3860 [[buffer(3)]], constant _3892& _3894 [[buffer(4)]], constant _3900& _3902 [[buffer(5)]], constant _3993& _3995 [[buffer(6)]], constant _4014& _4016 [[buffer(7)]], constant _344& _346 [[buffer(15)]], const device _1579& _1581 [[buffer(21)]], texture2d<float> _366 [[texture(0)]], texture2d<float> _4257 [[texture(1)]], texture2d<float> _4665 [[texture(2)]], texture2d<float> _3643 [[texture(3)]], texture2d<float> _4180 [[texture(4)]], texture2d<float> _5375 [[texture(5)]], texture2d<float> _2831 [[texture(6)]], texture2d<float> _2932 [[texture(7)]], sampler _366Smplr [[sampler(0)]], sampler _2833 [[sampler(1)]], sampler _2934 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4247 = float2(dot(_3176._m2.xy, in.m_4233) + _3176._m2.z, dot(_3176._m3.xy, in.m_4233) + _3176._m3.z);
    bool _4251 = _3176._m7.x > 0.0;
    float4 _23951;
    float3 _23969;
    float3 _23989;
    float2 _24008;
    float4 _24027;
    float2 _24052;
    float4 _24072;
    float2 _24099;
    float4 _24121;
    if (_4251)
    {
        float3 _5642 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * fast::normalize(in.m_3246));
        float3 _5648 = fast::max(abs(_5642) - float3(0.5), float3(0.0));
        float3 _5651 = _5648 * _5648;
        float3 _5663 = _5651 / float3(fast::max((_5651.x + _5651.y) + _5651.z, 9.9999999392252902907785028219223e-09));
        float3 _5666 = in.m_3279 * _3176._m7.x;
        float3 _5668 = dfdx(in.m_3279);
        float3 _5670 = _5668 * _3176._m7.x;
        float3 _5672 = dfdy(in.m_3279);
        float3 _5674 = _5672 * _3176._m7.x;
        bool _5733 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float2 _23939;
        if (_5733)
        {
            _23939 = _5666.yz;
        }
        else
        {
            _23939 = float2(_5666.z, -_5666.y);
        }
        float2 _5682 = _23939 + _3176._m7.zw;
        bool _5750 = _3176._m7.y > 1.5;
        float2 _23940;
        if (_5750)
        {
            _23940 = _5666.zx;
        }
        else
        {
            _23940 = _5666.xz;
        }
        float2 _5687 = _23940 + _3176._m7.zw;
        float2 _23941;
        if (_5733)
        {
            _23941 = _5666.yx;
        }
        else
        {
            _23941 = float2(_5666.x, -_5666.y);
        }
        float2 _5692 = _23941 + _3176._m7.zw;
        float2 _23942;
        if (_5733)
        {
            _23942 = _5670.yz;
        }
        else
        {
            _23942 = float2(_5670.z, -_5670.y);
        }
        float2 _23943;
        if (_5733)
        {
            _23943 = _5674.yz;
        }
        else
        {
            _23943 = float2(_5674.z, -_5674.y);
        }
        float4 _5703 = float4(_23942, _23943);
        float2 _23944;
        if (_5750)
        {
            _23944 = _5670.zx;
        }
        else
        {
            _23944 = _5670.xz;
        }
        float2 _23945;
        if (_5750)
        {
            _23945 = _5674.zx;
        }
        else
        {
            _23945 = _5674.xz;
        }
        float4 _5714 = float4(_23944, _23945);
        float2 _23946;
        if (_5733)
        {
            _23946 = _5670.yx;
        }
        else
        {
            _23946 = float2(_5670.x, -_5670.y);
        }
        float2 _23947;
        if (_5733)
        {
            _23947 = _5674.yx;
        }
        else
        {
            _23947 = float2(_5674.x, -_5674.y);
        }
        float4 _5725 = float4(_23946, _23947);
        float _5889 = _5663.x;
        float4 _23948;
        if (_5889 > 0.0)
        {
            _23948 = _4257.sample(_2833, _5682, gradient2d(_5703.xy, _5703.zw)) * _5889;
        }
        else
        {
            _23948 = float4(0.0);
        }
        float _5908 = _5663.y;
        float4 _23949;
        if (_5908 > 0.0)
        {
            _23949 = _23948 + (_4257.sample(_2833, _5687, gradient2d(_5714.xy, _5714.zw)) * _5908);
        }
        else
        {
            _23949 = _23948;
        }
        float _5927 = _5663.z;
        float4 _23950;
        if (_5927 > 0.0)
        {
            _23950 = _23949 + (_4257.sample(_2833, _5692, gradient2d(_5725.xy, _5725.zw)) * _5927);
        }
        else
        {
            _23950 = _23949;
        }
        _24121 = _5725;
        _24099 = _5692;
        _24072 = _5714;
        _24052 = _5687;
        _24027 = _5703;
        _24008 = _5682;
        _23989 = _5663;
        _23969 = _5642;
        _23951 = _23950;
    }
    else
    {
        _24121 = _24035;
        _24099 = _24020;
        _24072 = _24035;
        _24052 = _24020;
        _24027 = _24035;
        _24008 = _24020;
        _23989 = _23982;
        _23969 = _23982;
        _23951 = _4257.sample(_2833, _4247);
    }
    float3 _4275 = (in.m_4266.xyz * _3176._m0.xyz) * _23951.xyz;
    if ((_3176._m0.w * _23951.w) < _3176._m6.x)
    {
        discard_fragment();
    }
    float3 _23954;
    if (_3176._m1.x > 0.5)
    {
        float2 _4309 = floor(in.m_3867.xz * float2(0.5));
        _23954 = _4275 * ((mod(abs(_4309.x + _4309.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23954 = _4275;
    }
    float3 _24264;
    float _24773;
    float2 _24838;
    if (_3176._m3.w > 0.5)
    {
        float3 _6004;
        float2 _6011;
        float _23952;
        do
        {
            float3 _5975 = float4(_3176._m2.w, _3176._m3.w, 0.0, 0.0).xyy;
            float3 _5978 = floor(_5975 * float3(1.52587890625e-05));
            float3 _5983 = _5975 - (_5978 * 65536.0);
            float3 _5986 = floor(_5983 * float3(0.00390625));
            float3 _5994 = _5983 - (_5986 * 256.0);
            _6004 = (float3(_5994.x, _5986.x, _5978.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6011 = float2(_5994.y, _5986.y) * float2(0.0039215688593685626983642578125);
            float _6014 = _5978.y - 128.0;
            float _6020 = floor(_6014 * 0.03125) * 0.3333333432674407958984375;
            float3 _6026 = fast::normalize(in.m_3246);
            float _6030 = dot(_6026, in.m_3251.xyz);
            float _6042 = (_6030 / fast::max(length(in.m_3251.xyz - (_6026 * _6030)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6042) < (-2.0))
            {
                _23952 = 0.0;
                break;
            }
            float3 _6050 = in.m_3279 * (4.0 * exp2(mod(_6014, 32.0) * 0.3333333432674407958984375));
            float3 _6094 = floor(_6050);
            float3 _6097 = _6050 - _6094;
            float3 _6105 = (_6097 * _6097) * (float3(3.0) - (_6097 * 2.0));
            uint3 _6172 = uint3(int3(_6094));
            uint _6185 = (((_6172.x * 1597334677u) ^ (_6172.y * 3812015801u)) ^ (_6172.z * 2798796415u)) * 1597334677u;
            uint3 _6200 = uint3(int3(_6094 + float3(1.0, 0.0, 0.0)));
            uint _6213 = (((_6200.x * 1597334677u) ^ (_6200.y * 3812015801u)) ^ (_6200.z * 2798796415u)) * 1597334677u;
            float _6114 = _6105.x;
            uint3 _6228 = uint3(int3(_6094 + float3(0.0, 1.0, 0.0)));
            uint _6241 = (((_6228.x * 1597334677u) ^ (_6228.y * 3812015801u)) ^ (_6228.z * 2798796415u)) * 1597334677u;
            uint3 _6256 = uint3(int3(_6094 + float3(1.0, 1.0, 0.0)));
            uint _6269 = (((_6256.x * 1597334677u) ^ (_6256.y * 3812015801u)) ^ (_6256.z * 2798796415u)) * 1597334677u;
            float _6130 = _6105.y;
            uint3 _6284 = uint3(int3(_6094 + float3(0.0, 0.0, 1.0)));
            uint _6297 = (((_6284.x * 1597334677u) ^ (_6284.y * 3812015801u)) ^ (_6284.z * 2798796415u)) * 1597334677u;
            uint3 _6312 = uint3(int3(_6094 + float3(1.0, 0.0, 1.0)));
            uint _6325 = (((_6312.x * 1597334677u) ^ (_6312.y * 3812015801u)) ^ (_6312.z * 2798796415u)) * 1597334677u;
            uint3 _6340 = uint3(int3(_6094 + float3(0.0, 1.0, 1.0)));
            uint _6353 = (((_6340.x * 1597334677u) ^ (_6340.y * 3812015801u)) ^ (_6340.z * 2798796415u)) * 1597334677u;
            uint3 _6368 = uint3(int3(_6094 + float3(1.0)));
            uint _6381 = (((_6368.x * 1597334677u) ^ (_6368.y * 3812015801u)) ^ (_6368.z * 2798796415u)) * 1597334677u;
            float3 _6056 = (_6050 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6407 = floor(_6056);
            float3 _6410 = _6056 - _6407;
            float3 _6418 = (_6410 * _6410) * (float3(3.0) - (_6410 * 2.0));
            uint3 _6485 = uint3(int3(_6407));
            uint _6498 = (((_6485.x * 1597334677u) ^ (_6485.y * 3812015801u)) ^ (_6485.z * 2798796415u)) * 1597334677u;
            uint3 _6513 = uint3(int3(_6407 + float3(1.0, 0.0, 0.0)));
            uint _6526 = (((_6513.x * 1597334677u) ^ (_6513.y * 3812015801u)) ^ (_6513.z * 2798796415u)) * 1597334677u;
            float _6427 = _6418.x;
            uint3 _6541 = uint3(int3(_6407 + float3(0.0, 1.0, 0.0)));
            uint _6554 = (((_6541.x * 1597334677u) ^ (_6541.y * 3812015801u)) ^ (_6541.z * 2798796415u)) * 1597334677u;
            uint3 _6569 = uint3(int3(_6407 + float3(1.0, 1.0, 0.0)));
            uint _6582 = (((_6569.x * 1597334677u) ^ (_6569.y * 3812015801u)) ^ (_6569.z * 2798796415u)) * 1597334677u;
            float _6443 = _6418.y;
            uint3 _6597 = uint3(int3(_6407 + float3(0.0, 0.0, 1.0)));
            uint _6610 = (((_6597.x * 1597334677u) ^ (_6597.y * 3812015801u)) ^ (_6597.z * 2798796415u)) * 1597334677u;
            uint3 _6625 = uint3(int3(_6407 + float3(1.0, 0.0, 1.0)));
            uint _6638 = (((_6625.x * 1597334677u) ^ (_6625.y * 3812015801u)) ^ (_6625.z * 2798796415u)) * 1597334677u;
            uint3 _6653 = uint3(int3(_6407 + float3(0.0, 1.0, 1.0)));
            uint _6666 = (((_6653.x * 1597334677u) ^ (_6653.y * 3812015801u)) ^ (_6653.z * 2798796415u)) * 1597334677u;
            uint3 _6681 = uint3(int3(_6407 + float3(1.0)));
            uint _6694 = (((_6681.x * 1597334677u) ^ (_6681.y * 3812015801u)) ^ (_6681.z * 2798796415u)) * 1597334677u;
            float _6061 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6020);
            float _6065 = ((mix(mix(mix(float((_6185 ^ (_6185 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6213 ^ (_6213 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6114), mix(float((_6241 ^ (_6241 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6269 ^ (_6269 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6114), _6130), mix(mix(float((_6297 ^ (_6297 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6325 ^ (_6325 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6114), mix(float((_6353 ^ (_6353 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6381 ^ (_6381 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6114), _6130), _6105.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6498 ^ (_6498 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6526 ^ (_6526 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6427), mix(float((_6554 ^ (_6554 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6582 ^ (_6582 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6427), _6443), mix(mix(float((_6610 ^ (_6610 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6638 ^ (_6638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6427), mix(float((_6666 ^ (_6666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6694 ^ (_6694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6427), _6443), _6418.z) * 0.3499999940395355224609375)) - 0.5;
            _23952 = smoothstep(-_6061, _6061, (_6042 + (-24.450000762939453125)) + (_6065 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6020)));
            break;
        } while(false);
        _24838 = _6011;
        _24773 = _23952;
        _24264 = mix(_23954, (in.m_4266.xyz * _6004) * mix(float3(1.0), _23951.xyz * 2.0, float3(0.5)), float3(_23952));
    }
    else
    {
        _24838 = float2(0.0);
        _24773 = 0.0;
        _24264 = _23954;
    }
    float3 _4351 = fast::normalize(in.m_3246);
    bool _4355 = _3176._m6.w < (-0.5);
    float3 _23958;
    float3 _23966;
    float4 _24665;
    if (_4355)
    {
        float4 _4365 = _4180.sample(_2833, in.m_4233);
        float3 _4375 = in.m_3251.xyz - (_4351 * dot(_4351, in.m_3251.xyz));
        float3 _23957;
        if (dot(_4375, _4375) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4383 = fast::normalize(_4375);
            _23957 = fast::normalize(((_4383 * ((_4365.x * 2.0) - 1.0)) + ((cross(_4351, _4383) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * ((_4365.y * 2.0) - 1.0))) + (_4351 * ((_4365.z * 2.0) - 1.0)));
        }
        else
        {
            _23957 = _4351;
        }
        float3 _23984;
        if (_4251)
        {
            _23984 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * _23957);
        }
        else
        {
            _23984 = _23969;
        }
        _24665 = _4365;
        _23966 = _23984;
        _23958 = _23957;
    }
    else
    {
        _24665 = float4(0.5, 0.5, 1.0, 1.0);
        _23966 = _23969;
        _23958 = _4351;
    }
    bool _4439 = _3176._m6.y > 0.5;
    float3 _24144;
    if (_4439 && _4251)
    {
        bool _6741 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float3 _6744 = sign(_23966 + float3(9.9999999747524270787835121154785e-07));
        float3 _24090;
        if (_23989.x > 0.0)
        {
            bool3 _6750 = bool3(_6741);
            float3 _6751 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6750);
            float3 _6754 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6750);
            float3 _6759 = float3(_6744.x, 0.0, 0.0);
            float4 _6872 = _3643.sample(_2833, _24008, gradient2d(_24027.xy, _24027.zw));
            float3 _24040;
            if (_3176._m6.z > 0.5)
            {
                float2 _24039;
                if (_3176._m6.z > 1.5)
                {
                    _24039 = _6872.xw;
                }
                else
                {
                    _24039 = _6872.xy;
                }
                float2 _6934 = (_24039 * 2.0) - float2(1.0);
                _24040 = float3(_6934, sqrt(fast::clamp(1.0 - dot(_6934, _6934), 0.0, 1.0)));
            }
            else
            {
                _24040 = (_6872.xyz * 2.0) - float3(1.0);
            }
            float2 _6956 = _24040.xy * _3176._m4.z;
            float3 _22490 = _24040;
            _22490.x = _6956.x;
            _22490.y = _6956.y;
            float3 _6884 = float3(dot(_23966, _6751), dot(_23966, _6754), dot(_23966, _6759)) + float3(0.0, 0.0, 1.0);
            float3 _6886 = _22490 * float3(-1.0, -1.0, 1.0);
            float3 _6897 = ((_6884 * dot(_6884, _6886)) / float3(_6884.z)) - _6886;
            _24090 = (((_6751 * _6897.x) + (_6754 * _6897.y)) + (_6759 * _6897.z)) * _23989.x;
        }
        else
        {
            _24090 = float3(0.0);
        }
        float3 _24139;
        if (_23989.y > 0.0)
        {
            bool3 _6775 = bool3(_3176._m7.y > 1.5);
            float3 _6776 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6775);
            float3 _6780 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6775);
            float3 _6785 = float3(0.0, _6744.y, 0.0);
            float4 _6977 = _3643.sample(_2833, _24052, gradient2d(_24072.xy, _24072.zw));
            float3 _24084;
            if (_3176._m6.z > 0.5)
            {
                float2 _24083;
                if (_3176._m6.z > 1.5)
                {
                    _24083 = _6977.xw;
                }
                else
                {
                    _24083 = _6977.xy;
                }
                float2 _7039 = (_24083 * 2.0) - float2(1.0);
                _24084 = float3(_7039, sqrt(fast::clamp(1.0 - dot(_7039, _7039), 0.0, 1.0)));
            }
            else
            {
                _24084 = (_6977.xyz * 2.0) - float3(1.0);
            }
            float2 _7061 = _24084.xy * _3176._m4.z;
            float3 _22501 = _24084;
            _22501.x = _7061.x;
            _22501.y = _7061.y;
            float3 _6989 = float3(dot(_23966, _6776), dot(_23966, _6780), dot(_23966, _6785)) + float3(0.0, 0.0, 1.0);
            float3 _6991 = _22501 * float3(-1.0, -1.0, 1.0);
            float3 _7002 = ((_6989 * dot(_6989, _6991)) / float3(_6989.z)) - _6991;
            _24139 = _24090 + ((((_6776 * _7002.x) + (_6780 * _7002.y)) + (_6785 * _7002.z)) * _23989.y);
        }
        else
        {
            _24139 = _24090;
        }
        float3 _24140;
        if (_23989.z > 0.0)
        {
            bool3 _6800 = bool3(_6741);
            float3 _6801 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6800);
            float3 _6804 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6800);
            float3 _6809 = float3(0.0, 0.0, _6744.z);
            float4 _7082 = _3643.sample(_2833, _24099, gradient2d(_24121.xy, _24121.zw));
            float3 _24133;
            if (_3176._m6.z > 0.5)
            {
                float2 _24132;
                if (_3176._m6.z > 1.5)
                {
                    _24132 = _7082.xw;
                }
                else
                {
                    _24132 = _7082.xy;
                }
                float2 _7144 = (_24132 * 2.0) - float2(1.0);
                _24133 = float3(_7144, sqrt(fast::clamp(1.0 - dot(_7144, _7144), 0.0, 1.0)));
            }
            else
            {
                _24133 = (_7082.xyz * 2.0) - float3(1.0);
            }
            float2 _7166 = _24133.xy * _3176._m4.z;
            float3 _22512 = _24133;
            _22512.x = _7166.x;
            _22512.y = _7166.y;
            float3 _7094 = float3(dot(_23966, _6801), dot(_23966, _6804), dot(_23966, _6809)) + float3(0.0, 0.0, 1.0);
            float3 _7096 = _22512 * float3(-1.0, -1.0, 1.0);
            float3 _7107 = ((_7094 * dot(_7094, _7096)) / float3(_7094.z)) - _7096;
            _24140 = _24139 + ((((_6801 * _7107.x) + (_6804 * _7107.y)) + (_6809 * _7107.z)) * _23989.z);
        }
        else
        {
            _24140 = _24139;
        }
        float3 _6830 = cross(in.m_3387, in.m_3389);
        _24144 = fast::normalize((float3x3(cross(in.m_3389, in.m_3391), cross(in.m_3391, in.m_3387), _6830) * _24140) * ((dot(_6830, in.m_3391) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24145;
        if (_4439)
        {
            float3 _4460 = in.m_3251.xyz - (_23958 * dot(_23958, in.m_3251.xyz));
            float3 _24146;
            if (dot(_4460, _4460) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4468 = fast::normalize(_4460);
                float4 _4483 = _3643.sample(_2833, _4247);
                float3 _23961;
                if (_3176._m6.z > 0.5)
                {
                    float2 _23960;
                    if (_3176._m6.z > 1.5)
                    {
                        _23960 = _4483.xw;
                    }
                    else
                    {
                        _23960 = _4483.xy;
                    }
                    float2 _4504 = (_23960 * 2.0) - float2(1.0);
                    _23961 = float3(_4504, sqrt(fast::clamp(1.0 - dot(_4504, _4504), 0.0, 1.0)));
                }
                else
                {
                    _23961 = (_4483.xyz * 2.0) - float3(1.0);
                }
                float2 _4526 = _23961.xy * _3176._m4.z;
                _24146 = fast::normalize(((_4468 * _4526.x) + ((cross(_23958, _4468) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * _4526.y)) + (_23958 * _23961.z));
            }
            else
            {
                _24146 = _23958;
            }
            _24145 = _24146;
        }
        else
        {
            _24145 = _23958;
        }
        _24144 = _24145;
    }
    bool _4549 = _3176._m5.w > 0.5;
    float _24141;
    if (_4549)
    {
        _24141 = fast::clamp(_3176._m1.z, 0.0, 1.0);
    }
    else
    {
        _24141 = 0.0;
    }
    bool _4567;
    if (_4549)
    {
        _4567 = !gl_FrontFacing;
    }
    else
    {
        _4567 = _4549;
    }
    float3 _24915;
    if (_4567 && (_24141 <= 0.0))
    {
        _24915 = -_24144;
    }
    else
    {
        _24915 = _24144;
    }
    float3 _4579 = fast::normalize(_346._m4.xyz);
    float3 _4585 = _346._m6.xyz - in.m_3867;
    float3 _4586 = fast::normalize(_4585);
    float3 _4591 = fast::normalize(_4579 + _4586);
    float3 _4597 = _4351 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4602 = in.m_4599.x > 0.5;
    float3 _24896;
    float _24968;
    if ((_346._m5.w > 0.5) && _4602)
    {
        float _24224;
        float3 _24225;
        do
        {
            int _7200 = int(_346._m21.x);
            float _7208 = dot(_346._m20.xyz, in.m_3867) + _346._m20.w;
            int _24147;
            _24147 = 0;
            for (;;)
            {
                bool _7214 = _24147 < (_7200 - 1);
                bool _7222;
                if (_7214)
                {
                    _7222 = _7208 > _346._m16[_24147];
                }
                else
                {
                    _7222 = _7214;
                }
                if (_7222)
                {
                    _24147++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7208 > _346._m16[_24147])
            {
                _24225 = float3(1.0);
                _24224 = 1.0;
                break;
            }
            float _7343;
            bool _7344;
            float _7240 = dot(_4597, _4579);
            float _7246 = sqrt(fast::max(1.0 - (_7240 * _7240), 0.0));
            float _24149;
            do
            {
                _7343 = _346._m25.z;
                _7344 = _7343 <= 0.0;
                if (_7344)
                {
                    _24149 = _346._m22.z;
                    break;
                }
                _24149 = fast::max(_346._m25.w * (length(float3(_346._m14[_24147][0].x, _346._m14[_24147][1].x, _346._m14[_24147][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                break;
            } while(false);
            float _24167;
            do
            {
                float4 _7401 = _346._m14[_24147] * float4(in.m_3867 + (_4597 * (_346._m18[_24147] * (1.0 + (_24149 * _7246)))), 1.0);
                float _7404 = _7401.x;
                bool _7405 = _7404 < 0.0;
                bool _7412;
                if (!_7405)
                {
                    _7412 = _7404 > 1.0;
                }
                else
                {
                    _7412 = _7405;
                }
                bool _7419;
                if (!_7412)
                {
                    _7419 = _7401.y < 0.0;
                }
                else
                {
                    _7419 = _7412;
                }
                bool _7426;
                if (!_7419)
                {
                    _7426 = _7401.y > 1.0;
                }
                else
                {
                    _7426 = _7419;
                }
                if (_7426)
                {
                    _24167 = 1.0;
                    break;
                }
                float2 _7439 = float2(float(_24147 & 1), float(_24147 >> 1)) * _346._m23.xy;
                float _7446 = fast::min(_7401.z, 1.0) - _346._m19[_24147];
                float2 _7469 = _7439 + (_7401.xy * _346._m23.xy);
                float2 _7482 = _346._m22.xy * 0.5;
                float4 _7495 = float4(_7439 + _7482, (_7439 + _346._m23.xy) - _7482);
                float _24165;
                do
                {
                    int _7512 = int(_7343);
                    if (_7512 > 0)
                    {
                        float2 _7546 = _346._m22.xy * _24149;
                        float _7548 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7556 = 1.0 / float(_7512);
                        float _24163;
                        float _24164;
                        float2 _24166;
                        _24166 = float2(cos(_7548), sin(_7548));
                        _24164 = 0.0;
                        _24163 = 0.0;
                        for (int _24162 = 0; _24162 < _7512; )
                        {
                            float _7567 = (float(_24162) + 0.5) * _7556;
                            float _7574 = 1.0 - (0.5 * _7567);
                            float2 _7584 = fast::clamp(_7469 + ((_24166 * sqrt(_7567)) * _7546), _7495.xy, _7495.zw);
                            _24166 = float2((_24166.x * (-0.7373688220977783203125)) - (_24166.y * 0.675490319728851318359375), (_24166.x * 0.675490319728851318359375) + (_24166.y * (-0.7373688220977783203125)));
                            _24164 += _7574;
                            _24163 += (_7574 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7584, _7446).xy, _7446));
                            _24162++;
                            continue;
                        }
                        _24165 = _24163 / _24164;
                        break;
                    }
                    float _24161;
                    do
                    {
                        int _7653 = int(_346._m22.z);
                        if (_7653 <= 0)
                        {
                            _24161 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7469, _7495.xy, _7495.zw), _7446).xy, _7446);
                            break;
                        }
                        float2 _7676 = (_7469 / _346._m22.xy) + float2(0.5);
                        float2 _7677 = floor(_7676);
                        float2 _7682 = _7676 - _7677;
                        float2 _7685 = _7677 - float2(0.5);
                        bool _7689 = _7653 == 1;
                        spvUnsafeArray<float2, 3> _7637;
                        spvUnsafeArray<float2, 3> _7638;
                        if (_7689)
                        {
                            float2 _7692 = _7682 * 2.0;
                            _7637[0] = float2(3.0) - _7692;
                            _7637[1] = float2(1.0) + _7692;
                            _7638[0] = ((float2(2.0) - _7682) / _7637[0]) - float2(1.0);
                            _7638[1] = (_7682 / _7637[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7719 = _7682 * 3.0;
                            _7637[0] = float2(4.0) - _7719;
                            _7637[1] = float2(7.0);
                            _7637[2] = float2(1.0) + _7719;
                            _7638[0] = ((float2(3.0) - (_7682 * 2.0)) / _7637[0]) - float2(2.0);
                            _7638[1] = (float2(3.0) + _7682) / _7637[1];
                            _7638[2] = (_7682 / _7637[2]) + float2(2.0);
                        }
                        int _26285 = _7689 ? 2 : 3;
                        int _24151;
                        float _24154;
                        _24154 = 0.0;
                        _24151 = 0;
                        float _24160;
                        for (; _24151 < _26285; _24154 = _24160, _24151++)
                        {
                            _24160 = _24154;
                            for (int _24157 = 0; _24157 < _26285; )
                            {
                                float2 _7781 = fast::clamp(_346._m22.xy * (_7685 + float2(_7638[_24157].x, _7638[_24151].y)), _7495.xy, _7495.zw);
                                _24160 += ((_7637[_24157].x * _7637[_24151].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7781, _7446).xy, _7446));
                                _24157++;
                                continue;
                            }
                        }
                        _24161 = _24154 * (_7689 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24165 = _24161;
                    break;
                } while(false);
                _24167 = _24165;
                break;
            } while(false);
            float3 _24219;
            float _24222;
            if (_7208 > _346._m17[_24147])
            {
                float _7282 = (_7208 - _346._m17[_24147]) / (_346._m16[_24147] - _346._m17[_24147]);
                int _7284 = _24147 + 1;
                float3 _24220;
                float _24223;
                if (_7284 < _7200)
                {
                    float _24178;
                    do
                    {
                        if (_7344)
                        {
                            _24178 = _346._m22.z;
                            break;
                        }
                        _24178 = fast::max(_346._m25.w * (length(float3(_346._m14[_7284][0].x, _346._m14[_7284][1].x, _346._m14[_7284][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24197;
                    do
                    {
                        float4 _7880 = _346._m14[_7284] * float4(in.m_3867 + (_4597 * (_346._m18[_7284] * (1.0 + (_24178 * _7246)))), 1.0);
                        float _7883 = _7880.x;
                        bool _7884 = _7883 < 0.0;
                        bool _7891;
                        if (!_7884)
                        {
                            _7891 = _7883 > 1.0;
                        }
                        else
                        {
                            _7891 = _7884;
                        }
                        bool _7898;
                        if (!_7891)
                        {
                            _7898 = _7880.y < 0.0;
                        }
                        else
                        {
                            _7898 = _7891;
                        }
                        bool _7905;
                        if (!_7898)
                        {
                            _7905 = _7880.y > 1.0;
                        }
                        else
                        {
                            _7905 = _7898;
                        }
                        if (_7905)
                        {
                            _24197 = 1.0;
                            break;
                        }
                        float2 _7918 = float2(float(_7284 & 1), float(_7284 >> 1)) * _346._m23.xy;
                        float _7925 = fast::min(_7880.z, 1.0) - _346._m19[_7284];
                        float2 _7948 = _7918 + (_7880.xy * _346._m23.xy);
                        float2 _7961 = _346._m22.xy * 0.5;
                        float4 _7974 = float4(_7918 + _7961, (_7918 + _346._m23.xy) - _7961);
                        float _24195;
                        do
                        {
                            int _7991 = int(_7343);
                            if (_7991 > 0)
                            {
                                float2 _8025 = _346._m22.xy * _24178;
                                float _8027 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8035 = 1.0 / float(_7991);
                                float _24193;
                                float _24194;
                                float2 _24196;
                                _24196 = float2(cos(_8027), sin(_8027));
                                _24194 = 0.0;
                                _24193 = 0.0;
                                for (int _24192 = 0; _24192 < _7991; )
                                {
                                    float _8046 = (float(_24192) + 0.5) * _8035;
                                    float _8053 = 1.0 - (0.5 * _8046);
                                    float2 _8063 = fast::clamp(_7948 + ((_24196 * sqrt(_8046)) * _8025), _7974.xy, _7974.zw);
                                    _24196 = float2((_24196.x * (-0.7373688220977783203125)) - (_24196.y * 0.675490319728851318359375), (_24196.x * 0.675490319728851318359375) + (_24196.y * (-0.7373688220977783203125)));
                                    _24194 += _8053;
                                    _24193 += (_8053 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8063, _7925).xy, _7925));
                                    _24192++;
                                    continue;
                                }
                                _24195 = _24193 / _24194;
                                break;
                            }
                            float _24191;
                            do
                            {
                                int _8132 = int(_346._m22.z);
                                if (_8132 <= 0)
                                {
                                    _24191 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7948, _7974.xy, _7974.zw), _7925).xy, _7925);
                                    break;
                                }
                                float2 _8155 = (_7948 / _346._m22.xy) + float2(0.5);
                                float2 _8156 = floor(_8155);
                                float2 _8161 = _8155 - _8156;
                                float2 _8164 = _8156 - float2(0.5);
                                bool _8168 = _8132 == 1;
                                spvUnsafeArray<float2, 3> _8116;
                                spvUnsafeArray<float2, 3> _8117;
                                if (_8168)
                                {
                                    float2 _8171 = _8161 * 2.0;
                                    _8116[0] = float2(3.0) - _8171;
                                    _8116[1] = float2(1.0) + _8171;
                                    _8117[0] = ((float2(2.0) - _8161) / _8116[0]) - float2(1.0);
                                    _8117[1] = (_8161 / _8116[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8198 = _8161 * 3.0;
                                    _8116[0] = float2(4.0) - _8198;
                                    _8116[1] = float2(7.0);
                                    _8116[2] = float2(1.0) + _8198;
                                    _8117[0] = ((float2(3.0) - (_8161 * 2.0)) / _8116[0]) - float2(2.0);
                                    _8117[1] = (float2(3.0) + _8161) / _8116[1];
                                    _8117[2] = (_8161 / _8116[2]) + float2(2.0);
                                }
                                int _26287 = _8168 ? 2 : 3;
                                int _24181;
                                float _24184;
                                _24184 = 0.0;
                                _24181 = 0;
                                float _24190;
                                for (; _24181 < _26287; _24184 = _24190, _24181++)
                                {
                                    _24190 = _24184;
                                    for (int _24187 = 0; _24187 < _26287; )
                                    {
                                        float2 _8260 = fast::clamp(_346._m22.xy * (_8164 + float2(_8117[_24187].x, _8117[_24181].y)), _7974.xy, _7974.zw);
                                        _24190 += ((_8116[_24187].x * _8116[_24181].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8260, _7925).xy, _7925));
                                        _24187++;
                                        continue;
                                    }
                                }
                                _24191 = _24184 * (_8168 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24195 = _24191;
                            break;
                        } while(false);
                        _24197 = _24195;
                        break;
                    } while(false);
                    _24223 = mix(_24167, _24197, _7282);
                    _24220 = mix(_941[_24147], _941[_7284], float3(_7282));
                }
                else
                {
                    _24223 = mix(_24167, 1.0, _7282);
                    _24220 = _941[_24147];
                }
                _24222 = _24223;
                _24219 = _24220;
            }
            else
            {
                _24222 = _24167;
                _24219 = _941[_24147];
            }
            _24225 = select(float3(1.0), _24219, bool3(_346._m22.w > 0.5));
            _24224 = _24222;
            break;
        } while(false);
        _24968 = _24224;
        _24896 = _24264 * _24225;
    }
    else
    {
        _24968 = 1.0;
        _24896 = _24264;
    }
    float3 _4628 = _346._m5.xyz * _346._m4.w;
    bool _4632 = _3176._m6.w > 0.5;
    float _24612;
    if (_4632)
    {
        _24612 = 1.0;
    }
    else
    {
        float4 _24611;
        if (_4251)
        {
            float4 _24523;
            if (_23989.x > 0.0)
            {
                _24523 = _4180.sample(_2833, _24008, gradient2d(_24027.xy, _24027.zw)) * _23989.x;
            }
            else
            {
                _24523 = float4(0.0);
            }
            float4 _24609;
            if (_23989.y > 0.0)
            {
                _24609 = _24523 + (_4180.sample(_2833, _24052, gradient2d(_24072.xy, _24072.zw)) * _23989.y);
            }
            else
            {
                _24609 = _24523;
            }
            float4 _24610;
            if (_23989.z > 0.0)
            {
                _24610 = _24609 + (_4180.sample(_2833, _24099, gradient2d(_24121.xy, _24121.zw)) * _23989.z);
            }
            else
            {
                _24610 = _24609;
            }
            _24611 = _24610;
        }
        else
        {
            _24611 = _4180.sample(_2833, _4247);
        }
        _24612 = 1.0 + (_3176._m4.w * (_24611.x - 1.0));
    }
    float _24710;
    if (_4355)
    {
        float4 _24651;
        if (_4251)
        {
            float4 _24637;
            if (_23989.x > 0.0)
            {
                _24637 = _4665.sample(_2833, _24008, gradient2d(_24027.xy, _24027.zw)) * _23989.x;
            }
            else
            {
                _24637 = float4(0.0);
            }
            float4 _24649;
            if (_23989.y > 0.0)
            {
                _24649 = _24637 + (_4665.sample(_2833, _24052, gradient2d(_24072.xy, _24072.zw)) * _23989.y);
            }
            else
            {
                _24649 = _24637;
            }
            float4 _24650;
            if (_23989.z > 0.0)
            {
                _24650 = _24649 + (_4665.sample(_2833, _24099, gradient2d(_24121.xy, _24121.zw)) * _23989.z);
            }
            else
            {
                _24650 = _24649;
            }
            _24651 = _24650;
        }
        else
        {
            _24651 = _4665.sample(_2833, _4247);
        }
        _24710 = (1.0 + (_3176._m4.w * (_24651.x - 1.0))) * _24665.w;
    }
    else
    {
        _24710 = _24612;
    }
    float _4684 = abs(in.m_3251.w);
    float _25070;
    if (_4684 > 0.0)
    {
        _25070 = _24710 * fast::min(_4684, 1.0);
    }
    else
    {
        _25070 = _24710;
    }
    float3 _25653;
    if (!_4549)
    {
        float _4700 = dot(_24915, _4579);
        bool _4725 = _346._m29.x > 0.5;
        float3 _25628;
        if (_4725)
        {
            float _8471 = (_346._m29.z * _24915.x) - (_346._m29.w * _24915.z);
            float _8484 = (_346._m29.w * _24915.x) + (_346._m29.z * _24915.z);
            float _8502 = 1.09254801273345947265625 * _8471;
            spvUnsafeArray<float, 9> _22389 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24915.y, 0.48860299587249755859375 * _8484, 0.48860299587249755859375 * _8471, _8502 * _24915.y, (1.09254801273345947265625 * _24915.y) * _8484, 0.3153919875621795654296875 * (((3.0 * _8484) * _8484) - 1.0), _8502 * _8484, 0.546274006366729736328125 * ((_8471 * _8471) - (_24915.y * _24915.y)) });
            spvUnsafeArray<float, 9> _8416 = _22389;
            float3 _25627;
            _25627 = float3(0.0);
            for (int _25626 = 0; _25626 < 9; )
            {
                _25627 += (_2831.read(uint2((int2(496, 256) + int2(_25626, 0))), 0).xyz * _8416[_25626]);
                _25626++;
                continue;
            }
            _25628 = fast::max(_25627, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25628 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24915.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _4750 = (_24896 * ((_25628 * _25070) + ((_4628 * fast::max(_4700, 0.0)) * _24968))) + ((_4628 * ((powr(fast::max(dot(_24915, _4591), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4700))) * _24968);
        float3 _25655;
        if (_346._m34.y > 0.5)
        {
            float3 _25639;
            if (_4725)
            {
                float _8617 = (_346._m29.z * _24915.x) - (_346._m29.w * _24915.z);
                float _8630 = (_346._m29.w * _24915.x) + (_346._m29.z * _24915.z);
                float _8648 = 1.09254801273345947265625 * _8617;
                spvUnsafeArray<float, 9> _22370 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24915.y, 0.48860299587249755859375 * _8630, 0.48860299587249755859375 * _8617, _8648 * _24915.y, (1.09254801273345947265625 * _24915.y) * _8630, 0.3153919875621795654296875 * (((3.0 * _8630) * _8630) - 1.0), _8648 * _8630, 0.546274006366729736328125 * ((_8617 * _8617) - (_24915.y * _24915.y)) });
                spvUnsafeArray<float, 9> _8562 = _22370;
                float3 _25638;
                _25638 = float3(0.0);
                for (int _25637 = 0; _25637 < 9; )
                {
                    _25638 += (_2831.read(uint2((int2(496, 256) + int2(_25637, 0))), 0).xyz * _8562[_25637]);
                    _25637++;
                    continue;
                }
                _25639 = fast::max(_25638, float3(0.0)) * _346._m29.y;
            }
            else
            {
                _25639 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24915.y * 0.5) + 0.5)) * _346._m8.w;
            }
            int _8825 = int(_346._m34.y);
            int _8828 = int(_346._m34.x);
            float3 _25645;
            _25645 = _25639;
            float3 _26143;
            for (int _25644 = 0; _25644 < _8825; _25645 = _26143, _25644++)
            {
                int _8840 = 8 * (_8828 + _25644);
                float4 _9049 = as_type<float4>(_1581._m0[_8840 + 3]);
                float4 _9093 = as_type<float4>(_1581._m0[_8840]);
                float4 _9099 = as_type<float4>(_1581._m0[_8840 + 1]);
                float4 _9105 = as_type<float4>(_1581._m0[_8840 + 2]);
                float3 _9067 = _9093.xyz;
                float _9071 = _9093.w;
                float3 _9074 = _9099.xyz;
                float _9078 = _9099.w;
                float3 _9081 = _9105.xyz;
                float _9085 = _9105.w;
                float3 _9087 = float3(dot(_9067, in.m_3867) + _9071, dot(_9074, in.m_3867) + _9078, dot(_9081, in.m_3867) + _9085);
                float3 _8849 = _9049.xyz;
                float _8851 = _9049.w;
                float _26106;
                do
                {
                    float3 _9117 = _8849 - abs(_9087);
                    float _9125 = fast::min(_9117.x, fast::min(_9117.y, _9117.z));
                    if (_9125 <= 0.0)
                    {
                        _26106 = 0.0;
                        break;
                    }
                    if (_8851 <= 0.0)
                    {
                        _26106 = 1.0;
                        break;
                    }
                    float _9137 = fast::min(_9125 / _8851, 1.0);
                    _26106 = (_9137 * _9137) * (3.0 - (2.0 * _9137));
                    break;
                } while(false);
                if (_26106 <= 0.0)
                {
                    _26143 = _25645;
                    continue;
                }
                float3 _8860 = as_type<float4>(_1581._m0[_8840 + 4]).xyz;
                float4 _9158 = as_type<float4>(_1581._m0[_8840 + 5]);
                int _9164 = int(((device uint*)&_1581._m0[_8840 + 6])[0u]);
                float _9174 = dot(_9067, _24915);
                float _9180 = dot(_9074, _24915);
                float _9186 = dot(_9081, _24915);
                float3 _9187 = float3(_9174, _9180, _9186);
                float3 _8880 = (in.m_3867 + (_24915 * _9158.x)) + (_4586 * _9158.y);
                float3 _8899 = fast::clamp((((float3(dot(_9067, _8880) + _9071, dot(_9074, _8880) + _9078, dot(_9081, _8880) + _9085) + _8849) / fast::max(_8849 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8860) - float3(0.5), float3(0.0), _8860 - float3(1.0));
                int3 _8901 = int3(_8860);
                int3 _8908 = min(int3(_8899), max((_8901 - int3(2)), int3(0)));
                float3 _8912 = _8899 - float3(_8908);
                float _9267 = 0.48860299587249755859375 * _9180;
                float _9270 = 0.48860299587249755859375 * _9186;
                float _9273 = 0.48860299587249755859375 * _9174;
                float _9278 = 1.09254801273345947265625 * _9174;
                float _9281 = _9278 * _9180;
                float _9287 = (1.09254801273345947265625 * _9180) * _9186;
                float _9295 = 0.3153919875621795654296875 * (((3.0 * _9186) * _9186) - 1.0);
                float _9301 = _9278 * _9186;
                float _9315 = 0.546274006366729736328125 * ((_9174 * _9174) - (_9180 * _9180));
                int3 _9334 = _8901 - int3(1);
                int3 _9335 = min(_8908, _9334);
                int _9340 = _8901.x;
                int _9344 = _8901.y;
                int _9352 = _9164 + ((_9335.x + (_9340 * (_9335.y + (_9344 * _9335.z)))) * 4);
                float3 _9355 = float3(1.0) - _8912;
                float3 _9373 = (((((float3(_9335) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _9383 = dot(_9373 * rsqrt(fast::max(dot(_9373, _9373), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                float _9386 = _9355.x;
                float _9388 = _9355.y;
                float _9389 = _9386 * _9388;
                float _9391 = _9355.z;
                int _9415 = _9352 + 3;
                float _9401 = ((_9389 * _9391) * ((0.25 * (_9383 * _9383)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9415])[1u])).y > 0.5);
                int _9445 = _9352 + 1;
                int _9449 = _9352 + 2;
                float2 _9461 = float2(as_type<half2>(_1581._m0[_9352].y));
                float2 _9470 = float2(as_type<half2>(_1581._m0[_9445].x));
                float2 _9479 = float2(as_type<half2>(_1581._m0[_9445].w));
                float2 _9488 = float2(as_type<half2>(_1581._m0[_9449].z));
                float3 _9576 = (((((((float3(float2(as_type<half2>(_1581._m0[_9352].x)), _9461.x) * 0.2820949852466583251953125) + (float3(_9461.y, float2(as_type<half2>(_1581._m0[_9352].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_9352].w)), _9470.x) * _9270)) + (float3(_9470.y, float2(as_type<half2>(_1581._m0[_9445].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_9445].z)), _9479.x) * _9281)) + (float3(_9479.y, float2(as_type<half2>(_1581._m0[_9449].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_9449].y)), _9488.x) * _9295)) + (float3(_9488.y, float2(as_type<half2>(_1581._m0[_9449].w))) * _9301);
                int3 _9604 = min((_8908 + int3(1, 0, 0)), _9334);
                int _9621 = _9164 + ((_9604.x + (_9340 * (_9604.y + (_9344 * _9604.z)))) * 4);
                float3 _9642 = (((((float3(_9604) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _9652 = dot(_9642 * rsqrt(fast::max(dot(_9642, _9642), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                float _9658 = _8912.x * _9388;
                int _9684 = _9621 + 3;
                float _9670 = ((_9658 * _9391) * ((0.25 * (_9652 * _9652)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9684])[1u])).y > 0.5);
                int _9714 = _9621 + 1;
                int _9718 = _9621 + 2;
                float2 _9730 = float2(as_type<half2>(_1581._m0[_9621].y));
                float2 _9739 = float2(as_type<half2>(_1581._m0[_9714].x));
                float2 _9748 = float2(as_type<half2>(_1581._m0[_9714].w));
                float2 _9757 = float2(as_type<half2>(_1581._m0[_9718].z));
                float3 _9845 = (((((((float3(float2(as_type<half2>(_1581._m0[_9621].x)), _9730.x) * 0.2820949852466583251953125) + (float3(_9730.y, float2(as_type<half2>(_1581._m0[_9621].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_9621].w)), _9739.x) * _9270)) + (float3(_9739.y, float2(as_type<half2>(_1581._m0[_9714].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_9714].z)), _9748.x) * _9281)) + (float3(_9748.y, float2(as_type<half2>(_1581._m0[_9718].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_9718].y)), _9757.x) * _9295)) + (float3(_9757.y, float2(as_type<half2>(_1581._m0[_9718].w))) * _9301);
                int3 _9873 = min((_8908 + int3(0, 1, 0)), _9334);
                int _9890 = _9164 + ((_9873.x + (_9340 * (_9873.y + (_9344 * _9873.z)))) * 4);
                float3 _9911 = (((((float3(_9873) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _9921 = dot(_9911 * rsqrt(fast::max(dot(_9911, _9911), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                float _9927 = _9386 * _8912.y;
                int _9953 = _9890 + 3;
                float _9939 = ((_9927 * _9391) * ((0.25 * (_9921 * _9921)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9953])[1u])).y > 0.5);
                int _9983 = _9890 + 1;
                int _9987 = _9890 + 2;
                float2 _9999 = float2(as_type<half2>(_1581._m0[_9890].y));
                float2 _10008 = float2(as_type<half2>(_1581._m0[_9983].x));
                float2 _10017 = float2(as_type<half2>(_1581._m0[_9983].w));
                float2 _10026 = float2(as_type<half2>(_1581._m0[_9987].z));
                float3 _10114 = (((((((float3(float2(as_type<half2>(_1581._m0[_9890].x)), _9999.x) * 0.2820949852466583251953125) + (float3(_9999.y, float2(as_type<half2>(_1581._m0[_9890].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_9890].w)), _10008.x) * _9270)) + (float3(_10008.y, float2(as_type<half2>(_1581._m0[_9983].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_9983].z)), _10017.x) * _9281)) + (float3(_10017.y, float2(as_type<half2>(_1581._m0[_9987].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_9987].y)), _10026.x) * _9295)) + (float3(_10026.y, float2(as_type<half2>(_1581._m0[_9987].w))) * _9301);
                int3 _10142 = min((_8908 + int3(1, 1, 0)), _9334);
                int _10159 = _9164 + ((_10142.x + (_9340 * (_10142.y + (_9344 * _10142.z)))) * 4);
                float3 _10180 = (((((float3(_10142) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _10190 = dot(_10180 * rsqrt(fast::max(dot(_10180, _10180), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                float _10196 = _8912.x * _8912.y;
                int _10222 = _10159 + 3;
                float _10208 = ((_10196 * _9391) * ((0.25 * (_10190 * _10190)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10222])[1u])).y > 0.5);
                int _10252 = _10159 + 1;
                int _10256 = _10159 + 2;
                float2 _10268 = float2(as_type<half2>(_1581._m0[_10159].y));
                float2 _10277 = float2(as_type<half2>(_1581._m0[_10252].x));
                float2 _10286 = float2(as_type<half2>(_1581._m0[_10252].w));
                float2 _10295 = float2(as_type<half2>(_1581._m0[_10256].z));
                float3 _10383 = (((((((float3(float2(as_type<half2>(_1581._m0[_10159].x)), _10268.x) * 0.2820949852466583251953125) + (float3(_10268.y, float2(as_type<half2>(_1581._m0[_10159].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_10159].w)), _10277.x) * _9270)) + (float3(_10277.y, float2(as_type<half2>(_1581._m0[_10252].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10252].z)), _10286.x) * _9281)) + (float3(_10286.y, float2(as_type<half2>(_1581._m0[_10256].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_10256].y)), _10295.x) * _9295)) + (float3(_10295.y, float2(as_type<half2>(_1581._m0[_10256].w))) * _9301);
                int3 _10411 = min((_8908 + int3(0, 0, 1)), _9334);
                int _10428 = _9164 + ((_10411.x + (_9340 * (_10411.y + (_9344 * _10411.z)))) * 4);
                float3 _10449 = (((((float3(_10411) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _10459 = dot(_10449 * rsqrt(fast::max(dot(_10449, _10449), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                int _10491 = _10428 + 3;
                float _10477 = ((_9389 * _8912.z) * ((0.25 * (_10459 * _10459)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10491])[1u])).y > 0.5);
                int _10521 = _10428 + 1;
                int _10525 = _10428 + 2;
                float2 _10537 = float2(as_type<half2>(_1581._m0[_10428].y));
                float2 _10546 = float2(as_type<half2>(_1581._m0[_10521].x));
                float2 _10555 = float2(as_type<half2>(_1581._m0[_10521].w));
                float2 _10564 = float2(as_type<half2>(_1581._m0[_10525].z));
                float3 _10652 = (((((((float3(float2(as_type<half2>(_1581._m0[_10428].x)), _10537.x) * 0.2820949852466583251953125) + (float3(_10537.y, float2(as_type<half2>(_1581._m0[_10428].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_10428].w)), _10546.x) * _9270)) + (float3(_10546.y, float2(as_type<half2>(_1581._m0[_10521].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10521].z)), _10555.x) * _9281)) + (float3(_10555.y, float2(as_type<half2>(_1581._m0[_10525].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_10525].y)), _10564.x) * _9295)) + (float3(_10564.y, float2(as_type<half2>(_1581._m0[_10525].w))) * _9301);
                float4 _8979 = (((float4((_9576 + (float3(float2(as_type<half2>(_1581._m0[_9415].x)), float2(as_type<half2>(_1581._m0[_9415].y)).x) * _9315)) * _9401, _9401) + float4((_9845 + (float3(float2(as_type<half2>(_1581._m0[_9684].x)), float2(as_type<half2>(_1581._m0[_9684].y)).x) * _9315)) * _9670, _9670)) + float4((_10114 + (float3(float2(as_type<half2>(_1581._m0[_9953].x)), float2(as_type<half2>(_1581._m0[_9953].y)).x) * _9315)) * _9939, _9939)) + float4((_10383 + (float3(float2(as_type<half2>(_1581._m0[_10222].x)), float2(as_type<half2>(_1581._m0[_10222].y)).x) * _9315)) * _10208, _10208)) + float4((_10652 + (float3(float2(as_type<half2>(_1581._m0[_10491].x)), float2(as_type<half2>(_1581._m0[_10491].y)).x) * _9315)) * _10477, _10477);
                int3 _10680 = min((_8908 + int3(1, 0, 1)), _9334);
                int _10697 = _9164 + ((_10680.x + (_9340 * (_10680.y + (_9344 * _10680.z)))) * 4);
                float3 _10718 = (((((float3(_10680) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _10728 = dot(_10718 * rsqrt(fast::max(dot(_10718, _10718), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                int _10760 = _10697 + 3;
                float _10746 = ((_9658 * _8912.z) * ((0.25 * (_10728 * _10728)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10760])[1u])).y > 0.5);
                int _10790 = _10697 + 1;
                int _10794 = _10697 + 2;
                float2 _10806 = float2(as_type<half2>(_1581._m0[_10697].y));
                float2 _10815 = float2(as_type<half2>(_1581._m0[_10790].x));
                float2 _10824 = float2(as_type<half2>(_1581._m0[_10790].w));
                float2 _10833 = float2(as_type<half2>(_1581._m0[_10794].z));
                float3 _10921 = (((((((float3(float2(as_type<half2>(_1581._m0[_10697].x)), _10806.x) * 0.2820949852466583251953125) + (float3(_10806.y, float2(as_type<half2>(_1581._m0[_10697].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_10697].w)), _10815.x) * _9270)) + (float3(_10815.y, float2(as_type<half2>(_1581._m0[_10790].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10790].z)), _10824.x) * _9281)) + (float3(_10824.y, float2(as_type<half2>(_1581._m0[_10794].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_10794].y)), _10833.x) * _9295)) + (float3(_10833.y, float2(as_type<half2>(_1581._m0[_10794].w))) * _9301);
                int3 _10949 = min((_8908 + int3(0, 1, 1)), _9334);
                int _10966 = _9164 + ((_10949.x + (_9340 * (_10949.y + (_9344 * _10949.z)))) * 4);
                float3 _10987 = (((((float3(_10949) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _10997 = dot(_10987 * rsqrt(fast::max(dot(_10987, _10987), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                int _11029 = _10966 + 3;
                float _11015 = ((_9927 * _8912.z) * ((0.25 * (_10997 * _10997)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11029])[1u])).y > 0.5);
                int _11059 = _10966 + 1;
                int _11063 = _10966 + 2;
                float2 _11075 = float2(as_type<half2>(_1581._m0[_10966].y));
                float2 _11084 = float2(as_type<half2>(_1581._m0[_11059].x));
                float2 _11093 = float2(as_type<half2>(_1581._m0[_11059].w));
                float2 _11102 = float2(as_type<half2>(_1581._m0[_11063].z));
                float3 _11190 = (((((((float3(float2(as_type<half2>(_1581._m0[_10966].x)), _11075.x) * 0.2820949852466583251953125) + (float3(_11075.y, float2(as_type<half2>(_1581._m0[_10966].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_10966].w)), _11084.x) * _9270)) + (float3(_11084.y, float2(as_type<half2>(_1581._m0[_11059].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_11059].z)), _11093.x) * _9281)) + (float3(_11093.y, float2(as_type<half2>(_1581._m0[_11063].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_11063].y)), _11102.x) * _9295)) + (float3(_11102.y, float2(as_type<half2>(_1581._m0[_11063].w))) * _9301);
                int3 _11218 = min((_8908 + int3(1)), _9334);
                int _11235 = _9164 + ((_11218.x + (_9340 * (_11218.y + (_9344 * _11218.z)))) * 4);
                float3 _11256 = (((((float3(_11218) + float3(0.5)) / _8860) * _8849) * 2.0) - _8849) - _9087;
                float _11266 = dot(_11256 * rsqrt(fast::max(dot(_11256, _11256), 1.0000000133514319600180897396058e-10)), _9187) + 1.0;
                int _11298 = _11235 + 3;
                float _11284 = ((_10196 * _8912.z) * ((0.25 * (_11266 * _11266)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11298])[1u])).y > 0.5);
                int _11328 = _11235 + 1;
                int _11332 = _11235 + 2;
                float2 _11344 = float2(as_type<half2>(_1581._m0[_11235].y));
                float2 _11353 = float2(as_type<half2>(_1581._m0[_11328].x));
                float2 _11362 = float2(as_type<half2>(_1581._m0[_11328].w));
                float2 _11371 = float2(as_type<half2>(_1581._m0[_11332].z));
                float3 _11459 = (((((((float3(float2(as_type<half2>(_1581._m0[_11235].x)), _11344.x) * 0.2820949852466583251953125) + (float3(_11344.y, float2(as_type<half2>(_1581._m0[_11235].z))) * _9267)) + (float3(float2(as_type<half2>(_1581._m0[_11235].w)), _11353.x) * _9270)) + (float3(_11353.y, float2(as_type<half2>(_1581._m0[_11328].y))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_11328].z)), _11362.x) * _9281)) + (float3(_11362.y, float2(as_type<half2>(_1581._m0[_11332].x))) * _9287)) + (float3(float2(as_type<half2>(_1581._m0[_11332].y)), _11371.x) * _9295)) + (float3(_11371.y, float2(as_type<half2>(_1581._m0[_11332].w))) * _9301);
                float4 _9018 = ((_8979 + float4((_10921 + (float3(float2(as_type<half2>(_1581._m0[_10760].x)), float2(as_type<half2>(_1581._m0[_10760].y)).x) * _9315)) * _10746, _10746)) + float4((_11190 + (float3(float2(as_type<half2>(_1581._m0[_11029].x)), float2(as_type<half2>(_1581._m0[_11029].y)).x) * _9315)) * _11015, _11015)) + float4((_11459 + (float3(float2(as_type<half2>(_1581._m0[_11298].x)), float2(as_type<half2>(_1581._m0[_11298].y)).x) * _9315)) * _11284, _11284);
                float _9022 = _9018.w;
                float3 _26144;
                if (_9022 > 9.9999997473787516355514526367188e-06)
                {
                    _26144 = mix(_25645, (fast::max(_9018.xyz, float3(0.0)) / float3(_9022)) * _9158.z, float3(_26106));
                }
                else
                {
                    _26144 = _25645;
                }
                _26143 = _26144;
            }
            _25655 = _4750 + ((_24896 * (_25645 - _25639)) * _25070);
        }
        else
        {
            _25655 = _4750;
        }
        float3 _25654;
        if (_346._m13.w > 0.5)
        {
            float2 _11497 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _11525 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _11497.y) * _346._m13.x) + _11497.x);
            uint _11527 = _11525 >> uint(2);
            uint _11529 = _11525 & 3u;
            uint _11533 = _3995._m0[_11527][_11529] & 65535u;
            uint _11535 = _3995._m0[_11527][_11529] >> uint(16);
            float3 _25656;
            _25656 = _25655;
            float3 _4867;
            spvUnsafeArray<float2, 3> _12092;
            spvUnsafeArray<float2, 3> _12093;
            spvUnsafeArray<float2, 3> _12448;
            spvUnsafeArray<float2, 3> _12449;
            for (uint _25652 = _11533; _25652 < (_11533 + _11535); _25656 = _4867, _25652++)
            {
                uint _11541 = _25652 / 3u;
                uint _11554 = (_4016._m0[_11541 >> uint(2)][_11541 & 3u] >> ((_25652 - (_11541 * 3u)) * 10u)) & 1023u;
                float3 _11571 = _3860._m0[_11554].xyz - in.m_3867;
                float _11574 = dot(_11571, _11571);
                float _11578 = _11574 * _3860._m0[_11554].w;
                float _11583 = fast::clamp(1.0 - (_11578 * _11578), 0.0, 1.0);
                float3 _11588 = _11571 * rsqrt(fast::max(_11574, 9.9999999392252902907785028219223e-09));
                float _11606 = fast::clamp((dot(-_11588, _3902._m0[_11554].xyz) * _3894._m0[_11554].w) + _3902._m0[_11554].w, 0.0, 1.0);
                float3 _11619 = _3894._m0[_11554].xyz * ((((_11583 * _11583) * _11606) * _11606) / fast::max(_11574, 9.9999997473787516355514526367188e-05));
                float3 _26063;
                if (_4602)
                {
                    float _26000;
                    do
                    {
                        uint _11657 = uint(_346._m21.z);
                        if (_11554 < _11657)
                        {
                            float _11679 = _346._m26[_11554].z * fast::max((_346._m15[_11554] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _11703 = _346._m15[_11554] * float4((in.m_3867 + (_4597 * (_11679 * _346._m25.x))) + (_11588 * (_11679 * _346._m25.y)), 1.0);
                            float _11705 = _11703.w;
                            if (_11705 <= 0.0)
                            {
                                _26000 = 1.0;
                                break;
                            }
                            float3 _11714 = _11703.xyz / float3(_11705);
                            float _11716 = _11714.x;
                            bool _11717 = _11716 < 0.0;
                            bool _11724;
                            if (!_11717)
                            {
                                _11724 = _11716 > 1.0;
                            }
                            else
                            {
                                _11724 = _11717;
                            }
                            bool _11731;
                            if (!_11724)
                            {
                                _11731 = _11714.y < 0.0;
                            }
                            else
                            {
                                _11731 = _11724;
                            }
                            bool _11738;
                            if (!_11731)
                            {
                                _11738 = _11714.y > 1.0;
                            }
                            else
                            {
                                _11738 = _11731;
                            }
                            bool _11745;
                            if (!_11738)
                            {
                                _11745 = _11714.z > 1.0;
                            }
                            else
                            {
                                _11745 = _11738;
                            }
                            if (_11745)
                            {
                                _26000 = 1.0;
                                break;
                            }
                            float _11751 = _11714.z;
                            float2 _11924 = _346._m26[_11554].xy + (_11714.xy * _346._m23.zw);
                            float2 _11937 = _346._m22.xy * 0.5;
                            float4 _11950 = float4(_346._m26[_11554].xy + _11937, (_346._m26[_11554].xy + _346._m23.zw) - _11937);
                            float _25998;
                            do
                            {
                                int _11967 = int(_346._m25.z);
                                if (_11967 > 0)
                                {
                                    float2 _12001 = _346._m22.xy * _346._m25.w;
                                    float _12003 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12011 = 1.0 / float(_11967);
                                    float _25996;
                                    float _25997;
                                    float2 _25999;
                                    _25999 = float2(cos(_12003), sin(_12003));
                                    _25997 = 0.0;
                                    _25996 = 0.0;
                                    for (int _25995 = 0; _25995 < _11967; )
                                    {
                                        float _12022 = (float(_25995) + 0.5) * _12011;
                                        float2 _12026 = _25999 * sqrt(_12022);
                                        float _12029 = 1.0 - (0.5 * _12022);
                                        _25999 = float2((_25999.x * (-0.7373688220977783203125)) - (_25999.y * 0.675490319728851318359375), (_25999.x * 0.675490319728851318359375) + (_25999.y * (-0.7373688220977783203125)));
                                        _25997 += _12029;
                                        _25996 += (_12029 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_11924 + (_12026 * _12001), _11950.xy, _11950.zw), _11751).xy, _11751));
                                        _25995++;
                                        continue;
                                    }
                                    _25998 = _25996 / _25997;
                                    break;
                                }
                                float _25994;
                                do
                                {
                                    int _12108 = int(_346._m22.z);
                                    if (_12108 <= 0)
                                    {
                                        float2 _12118 = fast::clamp(_11924, _11950.xy, _11950.zw);
                                        _25994 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_12118, _11751).xy, _11751);
                                        break;
                                    }
                                    float2 _12131 = (_11924 / _346._m22.xy) + float2(0.5);
                                    float2 _12132 = floor(_12131);
                                    float2 _12137 = _12131 - _12132;
                                    float2 _12140 = _12132 - float2(0.5);
                                    bool _12144 = _12108 == 1;
                                    if (_12144)
                                    {
                                        float2 _12147 = _12137 * 2.0;
                                        _12092[0] = float2(3.0) - _12147;
                                        _12092[1] = float2(1.0) + _12147;
                                        _12093[0] = ((float2(2.0) - _12137) / _12092[0]) - float2(1.0);
                                        _12093[1] = (_12137 / _12092[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12174 = _12137 * 3.0;
                                        _12092[0] = float2(4.0) - _12174;
                                        _12092[1] = float2(7.0);
                                        _12092[2] = float2(1.0) + _12174;
                                        _12093[0] = ((float2(3.0) - (_12137 * 2.0)) / _12092[0]) - float2(2.0);
                                        _12093[1] = (float2(3.0) + _12137) / _12092[1];
                                        _12093[2] = (_12137 / _12092[2]) + float2(2.0);
                                    }
                                    int _26291 = _12144 ? 2 : 3;
                                    int _25984;
                                    float _25987;
                                    _25987 = 0.0;
                                    _25984 = 0;
                                    float _25993;
                                    for (; _25984 < _26291; _25987 = _25993, _25984++)
                                    {
                                        _25993 = _25987;
                                        for (int _25990 = 0; _25990 < _26291; )
                                        {
                                            _25993 += ((_12092[_25990].x * _12092[_25984].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12140 + float2(_12093[_25990].x, _12093[_25984].y)), _11950.xy, _11950.zw), _11751).xy, _11751));
                                            _25990++;
                                            continue;
                                        }
                                    }
                                    _25994 = _25987 * (_12144 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25998 = _25994;
                                break;
                            } while(false);
                            _26000 = _25998;
                            break;
                        }
                        uint _11763 = _11554 - _11657;
                        if (_11763 >= uint(_346._m21.w))
                        {
                            _26000 = 1.0;
                            break;
                        }
                        float _11784 = _346._m27[_11763].w * length(in.m_3867 - _346._m27[_11763].xyz);
                        float3 _11802 = ((in.m_3867 + (_4597 * (_11784 * _346._m25.x))) + (_11588 * (_11784 * _346._m25.y))) - _346._m27[_11763].xyz;
                        float3 _11804 = abs(_11802);
                        float _11806 = _11804.x;
                        float _11808 = _11804.y;
                        bool _11809 = _11806 >= _11808;
                        bool _11817;
                        if (_11809)
                        {
                            _11817 = _11806 >= _11804.z;
                        }
                        else
                        {
                            _11817 = _11809;
                        }
                        float _25964;
                        int _25966;
                        if (_11817)
                        {
                            _25966 = (_11802.x > 0.0) ? 0 : 1;
                            _25964 = _11806;
                        }
                        else
                        {
                            float _11829 = _11804.z;
                            bool _11830 = _11808 >= _11829;
                            int _25967;
                            if (_11830)
                            {
                                _25967 = (_11802.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25967 = (_11802.z > 0.0) ? 4 : 5;
                            }
                            _25966 = _25967;
                            _25964 = _11830 ? _11808 : _11829;
                        }
                        if (_25964 <= 0.0)
                        {
                            _26000 = 1.0;
                            break;
                        }
                        float2 _11867 = float2(dot(_11802, _1258[_25966]), dot(_11802, _1267[_25966])) / float2(_25964 * _346._m24.z);
                        float _11874 = _346._m28[_11763].z + (_346._m28[_11763].w / _25964);
                        if (_11874 > 1.0)
                        {
                            _26000 = 1.0;
                            break;
                        }
                        float2 _11892 = _346._m28[_11763].xy + (float2(float(spvSMod(_25966, 3)), float(_25966 / 3)) * _346._m24.xy);
                        float2 _12280 = _11892 + (float2(0.5 + (0.5 * _11867.x), 0.5 - (0.5 * _11867.y)) * _346._m24.xy);
                        float2 _12293 = _346._m22.xy * 0.5;
                        float4 _12306 = float4(_11892 + _12293, (_11892 + _346._m24.xy) - _12293);
                        float _25982;
                        do
                        {
                            int _12323 = int(_346._m25.z);
                            if (_12323 > 0)
                            {
                                float2 _12357 = _346._m22.xy * _346._m25.w;
                                float _12359 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12367 = 1.0 / float(_12323);
                                float _25980;
                                float _25981;
                                float2 _25983;
                                _25983 = float2(cos(_12359), sin(_12359));
                                _25981 = 0.0;
                                _25980 = 0.0;
                                for (int _25979 = 0; _25979 < _12323; )
                                {
                                    float _12378 = (float(_25979) + 0.5) * _12367;
                                    float2 _12382 = _25983 * sqrt(_12378);
                                    float _12385 = 1.0 - (0.5 * _12378);
                                    _25983 = float2((_25983.x * (-0.7373688220977783203125)) - (_25983.y * 0.675490319728851318359375), (_25983.x * 0.675490319728851318359375) + (_25983.y * (-0.7373688220977783203125)));
                                    _25981 += _12385;
                                    _25980 += (_12385 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12280 + (_12382 * _12357), _12306.xy, _12306.zw), _11874).xy, _11874));
                                    _25979++;
                                    continue;
                                }
                                _25982 = _25980 / _25981;
                                break;
                            }
                            float _25978;
                            do
                            {
                                int _12464 = int(_346._m22.z);
                                if (_12464 <= 0)
                                {
                                    _25978 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12280, _12306.xy, _12306.zw), _11874).xy, _11874);
                                    break;
                                }
                                float2 _12487 = (_12280 / _346._m22.xy) + float2(0.5);
                                float2 _12488 = floor(_12487);
                                float2 _12493 = _12487 - _12488;
                                float2 _12496 = _12488 - float2(0.5);
                                bool _12500 = _12464 == 1;
                                if (_12500)
                                {
                                    float2 _12503 = _12493 * 2.0;
                                    _12448[0] = float2(3.0) - _12503;
                                    _12448[1] = float2(1.0) + _12503;
                                    _12449[0] = ((float2(2.0) - _12493) / _12448[0]) - float2(1.0);
                                    _12449[1] = (_12493 / _12448[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12530 = _12493 * 3.0;
                                    _12448[0] = float2(4.0) - _12530;
                                    _12448[1] = float2(7.0);
                                    _12448[2] = float2(1.0) + _12530;
                                    _12449[0] = ((float2(3.0) - (_12493 * 2.0)) / _12448[0]) - float2(2.0);
                                    _12449[1] = (float2(3.0) + _12493) / _12448[1];
                                    _12449[2] = (_12493 / _12448[2]) + float2(2.0);
                                }
                                int _26294 = _12500 ? 2 : 3;
                                int _25968;
                                float _25971;
                                _25971 = 0.0;
                                _25968 = 0;
                                float _25977;
                                for (; _25968 < _26294; _25971 = _25977, _25968++)
                                {
                                    _25977 = _25971;
                                    for (int _25974 = 0; _25974 < _26294; )
                                    {
                                        _25977 += ((_12448[_25974].x * _12448[_25968].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12496 + float2(_12449[_25974].x, _12449[_25968].y)), _12306.xy, _12306.zw), _11874).xy, _11874));
                                        _25974++;
                                        continue;
                                    }
                                }
                                _25978 = _25971 * (_12500 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25982 = _25978;
                            break;
                        } while(false);
                        _26000 = _25982;
                        break;
                    } while(false);
                    _26063 = _11619 * _26000;
                }
                else
                {
                    _26063 = _11619;
                }
                float _4838 = dot(_24915, _11588);
                _4867 = _25656 + (((_24896 * fast::max(_4838, 0.0)) * _26063) + (_26063 * ((powr(fast::max(dot(_24915, fast::normalize(_11588 + _4586)), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4838))));
            }
            _25654 = _25656;
        }
        else
        {
            _25654 = _25655;
        }
        _25653 = _25654;
    }
    else
    {
        float4 _24756;
        if (_4251)
        {
            float4 _24740;
            if (_23989.x > 0.0)
            {
                _24740 = _4665.sample(_2833, _24008, gradient2d(_24027.xy, _24027.zw)) * _23989.x;
            }
            else
            {
                _24740 = float4(0.0);
            }
            float4 _24754;
            if (_23989.y > 0.0)
            {
                _24754 = _24740 + (_4665.sample(_2833, _24052, gradient2d(_24072.xy, _24072.zw)) * _23989.y);
            }
            else
            {
                _24754 = _24740;
            }
            float4 _24755;
            if (_23989.z > 0.0)
            {
                _24755 = _24754 + (_4665.sample(_2833, _24099, gradient2d(_24121.xy, _24121.zw)) * _23989.z);
            }
            else
            {
                _24755 = _24754;
            }
            _24756 = _24755;
        }
        else
        {
            _24756 = _4665.sample(_2833, _4247);
        }
        float _4890 = fast::clamp(_3176._m4.x * _24756.z, 0.0, 1.0);
        float _4898 = fast::clamp(_3176._m4.y * _24756.y, 0.04500000178813934326171875, 1.0);
        float _24887;
        float _24905;
        if (_24773 > 0.0)
        {
            _24905 = mix(_4890, _24838.y, _24773);
            _24887 = mix(_4898, fast::max(_24838.x, 0.04500000178813934326171875), _24773);
        }
        else
        {
            _24905 = _4890;
            _24887 = _4898;
        }
        float _4917 = _24887 * _24887;
        float3 _4922 = _24896 * (1.0 - _24905);
        float3 _4928 = mix(float3(0.039999999105930328369140625), _24896, float3(_24905));
        bool _4932 = _24141 > 0.0;
        float3 _24952;
        if (_4932)
        {
            float3 _4937 = dfdx(in.m_3867);
            float3 _4939 = dfdy(in.m_3867);
            float3 _4940 = cross(_4937, _4939);
            float3 _24953;
            if (dot(_4940, _4940) > 9.9999996826552253889678874634872e-21)
            {
                _24953 = fast::normalize((fast::normalize(_4940) * ((dot(_4940, _4586) < 0.0) ? (-1.0) : 1.0)) + (_24915 - _4351));
            }
            else
            {
                _24953 = _24915;
            }
            _24952 = _24953;
        }
        else
        {
            _24952 = _24915;
        }
        float _4966 = fast::max(dot(_24952, _4586), 9.9999997473787516355514526367188e-05);
        float _4975 = dot(_24952, _4579);
        float _4976 = fast::clamp(_4975, 0.0, 1.0);
        float _4981 = fast::clamp(dot(_24952, _4591), 0.0, 1.0);
        float _4986 = fast::clamp(dot(_4586, _4591), 0.0, 1.0);
        float _24956;
        float _24957;
        if (_4932)
        {
            _24957 = fast::max(_4966, 0.5);
            _24956 = fast::max(_4986, 0.5);
        }
        else
        {
            _24957 = _4966;
            _24956 = _4986;
        }
        float3 _12693 = float3(1.0) - _4928;
        float3 _12696 = _4928 + (_12693 * powr(1.0 - _24956, 5.0));
        float _12703 = _4917 * _4917;
        float _12708 = _12703 - 1.0;
        float _12710 = ((_4981 * _4981) * _12708) + 1.0;
        float _12730 = 1.0 - _12703;
        float _12734 = sqrt(((_24957 * _24957) * _12730) + _12703);
        float3 _5032 = (((((float3(1.0) - _12696) * _4922) * fast::clamp(dot(_24915, _4579), 0.0, 1.0)) + (((_12696 * ((_12703 / ((3.1415927410125732421875 * _12710) * _12710)) * (0.5 / fast::max((_4976 * _12734) + (_24957 * sqrt(((_4976 * _4976) * _12730) + _12703)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4976)) * _4628) * _24968;
        float3 _25084;
        if (_4932)
        {
            _25084 = _5032 + (((((_4922 * _4628) * _24968) * _24141) * fast::clamp(-_4975, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4586, _4579), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25084 = _5032;
        }
        bool _5067 = _346._m29.x > 0.5;
        float3 _25006;
        float2 _25030;
        float3 _25042;
        if (_5067)
        {
            float4 _12767 = _2932.sample(_2934, (((float2(_24957, _24887) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _12826 = (_346._m29.z * _24915.x) - (_346._m29.w * _24915.z);
            float _12839 = (_346._m29.w * _24915.x) + (_346._m29.z * _24915.z);
            float _12857 = 1.09254801273345947265625 * _12826;
            spvUnsafeArray<float, 9> _22232 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24915.y, 0.48860299587249755859375 * _12839, 0.48860299587249755859375 * _12826, _12857 * _24915.y, (1.09254801273345947265625 * _24915.y) * _12839, 0.3153919875621795654296875 * (((3.0 * _12839) * _12839) - 1.0), _12857 * _12839, 0.546274006366729736328125 * ((_12826 * _12826) - (_24915.y * _24915.y)) });
            spvUnsafeArray<float, 9> _12771 = _22232;
            float3 _24988;
            _24988 = float3(0.0);
            for (int _24987 = 0; _24987 < 9; )
            {
                _24988 += (_2831.read(uint2((int2(496, 256) + int2(_24987, 0))), 0).xyz * _12771[_24987]);
                _24987++;
                continue;
            }
            float3 _5084 = reflect(-_4586, _24952);
            float _12952 = _5084.x;
            float _12957 = _5084.z;
            float2 _12989 = float2((precise::atan2((_346._m29.z * _12952) - (_346._m29.w * _12957), -((_346._m29.w * _12952) + (_346._m29.z * _12957))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5084.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _12921 = _24887 * 5.0;
            int _12924 = min(int(_12921), 4);
            float2 _13010 = (_12989 * float2(_2888[_12924].zw)) - float2(0.5);
            float2 _13012 = floor(_13010);
            float2 _13015 = _13010 - _13012;
            int _13018 = int(_13012.x);
            int _13021 = int(_13012.y);
            int _24991;
            if (_13018 < 0)
            {
                _24991 = _13018 + _2888[_12924].z;
            }
            else
            {
                _24991 = _13018;
            }
            int _24992;
            if (_24991 >= _2888[_12924].z)
            {
                _24992 = _24991 - _2888[_12924].z;
            }
            else
            {
                _24992 = _24991;
            }
            int _13041 = _24992 + 1;
            int _26295 = (_13041 == _2888[_12924].z) ? 0 : _13041;
            int _13056 = min((_13021 + 1), (_2888[_12924].w - 1));
            int _13058 = max(_13021, 0);
            float3 _13111 = float3(_13015.x);
            int _12931 = _12924 + 1;
            float2 _13143 = (_12989 * float2(_2888[_12931].zw)) - float2(0.5);
            float2 _13145 = floor(_13143);
            float2 _13148 = _13143 - _13145;
            int _13151 = int(_13145.x);
            int _13154 = int(_13145.y);
            int _24998;
            if (_13151 < 0)
            {
                _24998 = _13151 + _2888[_12931].z;
            }
            else
            {
                _24998 = _13151;
            }
            int _24999;
            if (_24998 >= _2888[_12931].z)
            {
                _24999 = _24998 - _2888[_12931].z;
            }
            else
            {
                _24999 = _24998;
            }
            int _13174 = _24999 + 1;
            int _26296 = (_13174 == _2888[_12931].z) ? 0 : _13174;
            int _13189 = min((_13154 + 1), (_2888[_12931].w - 1));
            int _13191 = max(_13154, 0);
            float3 _13244 = float3(_13148.x);
            float3 _12946 = mix(mix(mix(_2831.read(uint2((_2888[_12924].xy + int2(_24992, _13058))), 0).xyz, _2831.read(uint2((_2888[_12924].xy + int2(_26295, _13058))), 0).xyz, _13111), mix(_2831.read(uint2((_2888[_12924].xy + int2(_24992, _13056))), 0).xyz, _2831.read(uint2((_2888[_12924].xy + int2(_26295, _13056))), 0).xyz, _13111), float3(_13015.y)), mix(mix(_2831.read(uint2((_2888[_12931].xy + int2(_24999, _13191))), 0).xyz, _2831.read(uint2((_2888[_12931].xy + int2(_26296, _13191))), 0).xyz, _13244), mix(_2831.read(uint2((_2888[_12931].xy + int2(_24999, _13189))), 0).xyz, _2831.read(uint2((_2888[_12931].xy + int2(_26296, _13189))), 0).xyz, _13244), float3(_13148.y)), float3(_12921 - float(_12924))) * _346._m29.y;
            _25042 = fast::max(_24988, float3(0.0)) * _346._m29.y;
            _25030 = _12767.xy;
            _25006 = _12946;
        }
        else
        {
            float4 _13262 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _24887) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13264 = _13262.x;
            float3 _13299 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24915.y * 0.5) + 0.5)) * _346._m8.w;
            _25042 = _13299;
            _25030 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13264 * _13264, exp2((-9.27999973297119140625) * _24957)) * _13264) + _13262.y)) + _13262.zw;
            _25006 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4586, _24952).y * 0.5) + 0.5)) * _346._m8.w, _13299, float3(_24887));
        }
        bool _5116;
        if (_4632)
        {
            _5116 = _346._m33.z > 0.5;
        }
        else
        {
            _5116 = _4632;
        }
        float3 _25051;
        if (_5116)
        {
            float3 _25027;
            do
            {
                float _13378 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4597, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24887));
                if (_13378 <= 0.0)
                {
                    _25027 = _25006;
                    break;
                }
                float4 _13403 = _346._m30 * float4(in.m_3867 + ((_24915 - (_346._m31.xyz * dot(_24915, _346._m31.xyz))) * _346._m32.w), 1.0);
                float2 _13416 = ((float2(_13403.x, -_13403.y) / float2(_13403.w)) * 0.5) + float2(0.5);
                float _13420 = _346._m32.z * _24887;
                float3 _25025;
                float _25026;
                _25026 = 0.0;
                _25025 = float3(0.0);
                for (int _25024 = 0; _25024 < 12; )
                {
                    float _13427 = float(_25024);
                    float _13435 = _13427 * 2.3999631404876708984375;
                    float2 _13447 = _13416 + (float2(cos(_13435) * _346._m33.y, sin(_13435)) * (sqrt((_13427 + 0.5) * 0.083333335816860198974609375) * _13420));
                    float2 _13452 = fast::min(_13447, float2(1.0) - _13447);
                    float _13458 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13452.x, _13452.y));
                    float4 _13466 = _4180.sample(_2833, fast::clamp(_13447, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13468 = _13466.xyz;
                    _25026 += (_13466.w * _13458);
                    _25025 += ((_13468 / (float3(1.0) - fast::min(_13468, float3(0.99500000476837158203125)))) * _13458);
                    _25024++;
                    continue;
                }
                _25027 = mix(_25006, (_25025 * float3(0.083333335816860198974609375)) + (_25006 * (1.0 - (_25026 * 0.083333335816860198974609375))), float3(_13378));
                break;
            } while(false);
            _25051 = _25027;
        }
        else
        {
            _25051 = _25006;
        }
        float3 _5136 = (_4928 * _25030.x) + float3(_25030.y);
        float3 _5141 = (float3(1.0) - _5136) * _4922;
        float3 _5152 = _25084 + (((_5141 * _25042) + (_5136 * _25051)) * _25070);
        float3 _25579;
        if ((_346._m34.x + _346._m34.y) > 0.5)
        {
            float3 _25092;
            if (_346._m34.y > 0.5)
            {
                int _13624 = int(_346._m34.y);
                int _13627 = int(_346._m34.x);
                float3 _25091;
                _25091 = _25042;
                float3 _26113;
                for (int _25090 = 0; _25090 < _13624; _25091 = _26113, _25090++)
                {
                    int _13639 = 8 * (_13627 + _25090);
                    float4 _13848 = as_type<float4>(_1581._m0[_13639 + 3]);
                    float4 _13892 = as_type<float4>(_1581._m0[_13639]);
                    float4 _13898 = as_type<float4>(_1581._m0[_13639 + 1]);
                    float4 _13904 = as_type<float4>(_1581._m0[_13639 + 2]);
                    float3 _13866 = _13892.xyz;
                    float _13870 = _13892.w;
                    float3 _13873 = _13898.xyz;
                    float _13877 = _13898.w;
                    float3 _13880 = _13904.xyz;
                    float _13884 = _13904.w;
                    float3 _13886 = float3(dot(_13866, in.m_3867) + _13870, dot(_13873, in.m_3867) + _13877, dot(_13880, in.m_3867) + _13884);
                    float3 _13648 = _13848.xyz;
                    float _13650 = _13848.w;
                    float _25621;
                    do
                    {
                        float3 _13916 = _13648 - abs(_13886);
                        float _13924 = fast::min(_13916.x, fast::min(_13916.y, _13916.z));
                        if (_13924 <= 0.0)
                        {
                            _25621 = 0.0;
                            break;
                        }
                        if (_13650 <= 0.0)
                        {
                            _25621 = 1.0;
                            break;
                        }
                        float _13936 = fast::min(_13924 / _13650, 1.0);
                        _25621 = (_13936 * _13936) * (3.0 - (2.0 * _13936));
                        break;
                    } while(false);
                    if (_25621 <= 0.0)
                    {
                        _26113 = _25091;
                        continue;
                    }
                    float3 _13659 = as_type<float4>(_1581._m0[_13639 + 4]).xyz;
                    float4 _13957 = as_type<float4>(_1581._m0[_13639 + 5]);
                    int _13963 = int(((device uint*)&_1581._m0[_13639 + 6])[0u]);
                    float _13973 = dot(_13866, _24915);
                    float _13979 = dot(_13873, _24915);
                    float _13985 = dot(_13880, _24915);
                    float3 _13986 = float3(_13973, _13979, _13985);
                    float3 _13679 = (in.m_3867 + (_24915 * _13957.x)) + (_4586 * _13957.y);
                    float3 _13698 = fast::clamp((((float3(dot(_13866, _13679) + _13870, dot(_13873, _13679) + _13877, dot(_13880, _13679) + _13884) + _13648) / fast::max(_13648 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _13659) - float3(0.5), float3(0.0), _13659 - float3(1.0));
                    int3 _13700 = int3(_13659);
                    int3 _13707 = min(int3(_13698), max((_13700 - int3(2)), int3(0)));
                    float3 _13711 = _13698 - float3(_13707);
                    float _14066 = 0.48860299587249755859375 * _13979;
                    float _14069 = 0.48860299587249755859375 * _13985;
                    float _14072 = 0.48860299587249755859375 * _13973;
                    float _14077 = 1.09254801273345947265625 * _13973;
                    float _14080 = _14077 * _13979;
                    float _14086 = (1.09254801273345947265625 * _13979) * _13985;
                    float _14094 = 0.3153919875621795654296875 * (((3.0 * _13985) * _13985) - 1.0);
                    float _14100 = _14077 * _13985;
                    float _14114 = 0.546274006366729736328125 * ((_13973 * _13973) - (_13979 * _13979));
                    int3 _14133 = _13700 - int3(1);
                    int3 _14134 = min(_13707, _14133);
                    int _14139 = _13700.x;
                    int _14143 = _13700.y;
                    int _14151 = _13963 + ((_14134.x + (_14139 * (_14134.y + (_14143 * _14134.z)))) * 4);
                    float3 _14154 = float3(1.0) - _13711;
                    float3 _14172 = (((((float3(_14134) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _14182 = dot(_14172 * rsqrt(fast::max(dot(_14172, _14172), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    float _14185 = _14154.x;
                    float _14187 = _14154.y;
                    float _14188 = _14185 * _14187;
                    float _14190 = _14154.z;
                    int _14214 = _14151 + 3;
                    float _14200 = ((_14188 * _14190) * ((0.25 * (_14182 * _14182)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14214])[1u])).y > 0.5);
                    int _14244 = _14151 + 1;
                    int _14248 = _14151 + 2;
                    float2 _14260 = float2(as_type<half2>(_1581._m0[_14151].y));
                    float2 _14269 = float2(as_type<half2>(_1581._m0[_14244].x));
                    float2 _14278 = float2(as_type<half2>(_1581._m0[_14244].w));
                    float2 _14287 = float2(as_type<half2>(_1581._m0[_14248].z));
                    float3 _14375 = (((((((float3(float2(as_type<half2>(_1581._m0[_14151].x)), _14260.x) * 0.2820949852466583251953125) + (float3(_14260.y, float2(as_type<half2>(_1581._m0[_14151].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_14151].w)), _14269.x) * _14069)) + (float3(_14269.y, float2(as_type<half2>(_1581._m0[_14244].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14244].z)), _14278.x) * _14080)) + (float3(_14278.y, float2(as_type<half2>(_1581._m0[_14248].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_14248].y)), _14287.x) * _14094)) + (float3(_14287.y, float2(as_type<half2>(_1581._m0[_14248].w))) * _14100);
                    int3 _14403 = min((_13707 + int3(1, 0, 0)), _14133);
                    int _14420 = _13963 + ((_14403.x + (_14139 * (_14403.y + (_14143 * _14403.z)))) * 4);
                    float3 _14441 = (((((float3(_14403) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _14451 = dot(_14441 * rsqrt(fast::max(dot(_14441, _14441), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    float _14457 = _13711.x * _14187;
                    int _14483 = _14420 + 3;
                    float _14469 = ((_14457 * _14190) * ((0.25 * (_14451 * _14451)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14483])[1u])).y > 0.5);
                    int _14513 = _14420 + 1;
                    int _14517 = _14420 + 2;
                    float2 _14529 = float2(as_type<half2>(_1581._m0[_14420].y));
                    float2 _14538 = float2(as_type<half2>(_1581._m0[_14513].x));
                    float2 _14547 = float2(as_type<half2>(_1581._m0[_14513].w));
                    float2 _14556 = float2(as_type<half2>(_1581._m0[_14517].z));
                    float3 _14644 = (((((((float3(float2(as_type<half2>(_1581._m0[_14420].x)), _14529.x) * 0.2820949852466583251953125) + (float3(_14529.y, float2(as_type<half2>(_1581._m0[_14420].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_14420].w)), _14538.x) * _14069)) + (float3(_14538.y, float2(as_type<half2>(_1581._m0[_14513].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14513].z)), _14547.x) * _14080)) + (float3(_14547.y, float2(as_type<half2>(_1581._m0[_14517].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_14517].y)), _14556.x) * _14094)) + (float3(_14556.y, float2(as_type<half2>(_1581._m0[_14517].w))) * _14100);
                    int3 _14672 = min((_13707 + int3(0, 1, 0)), _14133);
                    int _14689 = _13963 + ((_14672.x + (_14139 * (_14672.y + (_14143 * _14672.z)))) * 4);
                    float3 _14710 = (((((float3(_14672) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _14720 = dot(_14710 * rsqrt(fast::max(dot(_14710, _14710), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    float _14726 = _14185 * _13711.y;
                    int _14752 = _14689 + 3;
                    float _14738 = ((_14726 * _14190) * ((0.25 * (_14720 * _14720)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14752])[1u])).y > 0.5);
                    int _14782 = _14689 + 1;
                    int _14786 = _14689 + 2;
                    float2 _14798 = float2(as_type<half2>(_1581._m0[_14689].y));
                    float2 _14807 = float2(as_type<half2>(_1581._m0[_14782].x));
                    float2 _14816 = float2(as_type<half2>(_1581._m0[_14782].w));
                    float2 _14825 = float2(as_type<half2>(_1581._m0[_14786].z));
                    float3 _14913 = (((((((float3(float2(as_type<half2>(_1581._m0[_14689].x)), _14798.x) * 0.2820949852466583251953125) + (float3(_14798.y, float2(as_type<half2>(_1581._m0[_14689].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_14689].w)), _14807.x) * _14069)) + (float3(_14807.y, float2(as_type<half2>(_1581._m0[_14782].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14782].z)), _14816.x) * _14080)) + (float3(_14816.y, float2(as_type<half2>(_1581._m0[_14786].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_14786].y)), _14825.x) * _14094)) + (float3(_14825.y, float2(as_type<half2>(_1581._m0[_14786].w))) * _14100);
                    int3 _14941 = min((_13707 + int3(1, 1, 0)), _14133);
                    int _14958 = _13963 + ((_14941.x + (_14139 * (_14941.y + (_14143 * _14941.z)))) * 4);
                    float3 _14979 = (((((float3(_14941) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _14989 = dot(_14979 * rsqrt(fast::max(dot(_14979, _14979), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    float _14995 = _13711.x * _13711.y;
                    int _15021 = _14958 + 3;
                    float _15007 = ((_14995 * _14190) * ((0.25 * (_14989 * _14989)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15021])[1u])).y > 0.5);
                    int _15051 = _14958 + 1;
                    int _15055 = _14958 + 2;
                    float2 _15067 = float2(as_type<half2>(_1581._m0[_14958].y));
                    float2 _15076 = float2(as_type<half2>(_1581._m0[_15051].x));
                    float2 _15085 = float2(as_type<half2>(_1581._m0[_15051].w));
                    float2 _15094 = float2(as_type<half2>(_1581._m0[_15055].z));
                    float3 _15182 = (((((((float3(float2(as_type<half2>(_1581._m0[_14958].x)), _15067.x) * 0.2820949852466583251953125) + (float3(_15067.y, float2(as_type<half2>(_1581._m0[_14958].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_14958].w)), _15076.x) * _14069)) + (float3(_15076.y, float2(as_type<half2>(_1581._m0[_15051].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15051].z)), _15085.x) * _14080)) + (float3(_15085.y, float2(as_type<half2>(_1581._m0[_15055].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_15055].y)), _15094.x) * _14094)) + (float3(_15094.y, float2(as_type<half2>(_1581._m0[_15055].w))) * _14100);
                    int3 _15210 = min((_13707 + int3(0, 0, 1)), _14133);
                    int _15227 = _13963 + ((_15210.x + (_14139 * (_15210.y + (_14143 * _15210.z)))) * 4);
                    float3 _15248 = (((((float3(_15210) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _15258 = dot(_15248 * rsqrt(fast::max(dot(_15248, _15248), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    int _15290 = _15227 + 3;
                    float _15276 = ((_14188 * _13711.z) * ((0.25 * (_15258 * _15258)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15290])[1u])).y > 0.5);
                    int _15320 = _15227 + 1;
                    int _15324 = _15227 + 2;
                    float2 _15336 = float2(as_type<half2>(_1581._m0[_15227].y));
                    float2 _15345 = float2(as_type<half2>(_1581._m0[_15320].x));
                    float2 _15354 = float2(as_type<half2>(_1581._m0[_15320].w));
                    float2 _15363 = float2(as_type<half2>(_1581._m0[_15324].z));
                    float3 _15451 = (((((((float3(float2(as_type<half2>(_1581._m0[_15227].x)), _15336.x) * 0.2820949852466583251953125) + (float3(_15336.y, float2(as_type<half2>(_1581._m0[_15227].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_15227].w)), _15345.x) * _14069)) + (float3(_15345.y, float2(as_type<half2>(_1581._m0[_15320].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15320].z)), _15354.x) * _14080)) + (float3(_15354.y, float2(as_type<half2>(_1581._m0[_15324].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_15324].y)), _15363.x) * _14094)) + (float3(_15363.y, float2(as_type<half2>(_1581._m0[_15324].w))) * _14100);
                    float4 _13778 = (((float4((_14375 + (float3(float2(as_type<half2>(_1581._m0[_14214].x)), float2(as_type<half2>(_1581._m0[_14214].y)).x) * _14114)) * _14200, _14200) + float4((_14644 + (float3(float2(as_type<half2>(_1581._m0[_14483].x)), float2(as_type<half2>(_1581._m0[_14483].y)).x) * _14114)) * _14469, _14469)) + float4((_14913 + (float3(float2(as_type<half2>(_1581._m0[_14752].x)), float2(as_type<half2>(_1581._m0[_14752].y)).x) * _14114)) * _14738, _14738)) + float4((_15182 + (float3(float2(as_type<half2>(_1581._m0[_15021].x)), float2(as_type<half2>(_1581._m0[_15021].y)).x) * _14114)) * _15007, _15007)) + float4((_15451 + (float3(float2(as_type<half2>(_1581._m0[_15290].x)), float2(as_type<half2>(_1581._m0[_15290].y)).x) * _14114)) * _15276, _15276);
                    int3 _15479 = min((_13707 + int3(1, 0, 1)), _14133);
                    int _15496 = _13963 + ((_15479.x + (_14139 * (_15479.y + (_14143 * _15479.z)))) * 4);
                    float3 _15517 = (((((float3(_15479) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _15527 = dot(_15517 * rsqrt(fast::max(dot(_15517, _15517), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    int _15559 = _15496 + 3;
                    float _15545 = ((_14457 * _13711.z) * ((0.25 * (_15527 * _15527)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15559])[1u])).y > 0.5);
                    int _15589 = _15496 + 1;
                    int _15593 = _15496 + 2;
                    float2 _15605 = float2(as_type<half2>(_1581._m0[_15496].y));
                    float2 _15614 = float2(as_type<half2>(_1581._m0[_15589].x));
                    float2 _15623 = float2(as_type<half2>(_1581._m0[_15589].w));
                    float2 _15632 = float2(as_type<half2>(_1581._m0[_15593].z));
                    float3 _15720 = (((((((float3(float2(as_type<half2>(_1581._m0[_15496].x)), _15605.x) * 0.2820949852466583251953125) + (float3(_15605.y, float2(as_type<half2>(_1581._m0[_15496].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_15496].w)), _15614.x) * _14069)) + (float3(_15614.y, float2(as_type<half2>(_1581._m0[_15589].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15589].z)), _15623.x) * _14080)) + (float3(_15623.y, float2(as_type<half2>(_1581._m0[_15593].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_15593].y)), _15632.x) * _14094)) + (float3(_15632.y, float2(as_type<half2>(_1581._m0[_15593].w))) * _14100);
                    int3 _15748 = min((_13707 + int3(0, 1, 1)), _14133);
                    int _15765 = _13963 + ((_15748.x + (_14139 * (_15748.y + (_14143 * _15748.z)))) * 4);
                    float3 _15786 = (((((float3(_15748) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _15796 = dot(_15786 * rsqrt(fast::max(dot(_15786, _15786), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    int _15828 = _15765 + 3;
                    float _15814 = ((_14726 * _13711.z) * ((0.25 * (_15796 * _15796)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15828])[1u])).y > 0.5);
                    int _15858 = _15765 + 1;
                    int _15862 = _15765 + 2;
                    float2 _15874 = float2(as_type<half2>(_1581._m0[_15765].y));
                    float2 _15883 = float2(as_type<half2>(_1581._m0[_15858].x));
                    float2 _15892 = float2(as_type<half2>(_1581._m0[_15858].w));
                    float2 _15901 = float2(as_type<half2>(_1581._m0[_15862].z));
                    float3 _15989 = (((((((float3(float2(as_type<half2>(_1581._m0[_15765].x)), _15874.x) * 0.2820949852466583251953125) + (float3(_15874.y, float2(as_type<half2>(_1581._m0[_15765].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_15765].w)), _15883.x) * _14069)) + (float3(_15883.y, float2(as_type<half2>(_1581._m0[_15858].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15858].z)), _15892.x) * _14080)) + (float3(_15892.y, float2(as_type<half2>(_1581._m0[_15862].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_15862].y)), _15901.x) * _14094)) + (float3(_15901.y, float2(as_type<half2>(_1581._m0[_15862].w))) * _14100);
                    int3 _16017 = min((_13707 + int3(1)), _14133);
                    int _16034 = _13963 + ((_16017.x + (_14139 * (_16017.y + (_14143 * _16017.z)))) * 4);
                    float3 _16055 = (((((float3(_16017) + float3(0.5)) / _13659) * _13648) * 2.0) - _13648) - _13886;
                    float _16065 = dot(_16055 * rsqrt(fast::max(dot(_16055, _16055), 1.0000000133514319600180897396058e-10)), _13986) + 1.0;
                    int _16097 = _16034 + 3;
                    float _16083 = ((_14995 * _13711.z) * ((0.25 * (_16065 * _16065)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_16097])[1u])).y > 0.5);
                    int _16127 = _16034 + 1;
                    int _16131 = _16034 + 2;
                    float2 _16143 = float2(as_type<half2>(_1581._m0[_16034].y));
                    float2 _16152 = float2(as_type<half2>(_1581._m0[_16127].x));
                    float2 _16161 = float2(as_type<half2>(_1581._m0[_16127].w));
                    float2 _16170 = float2(as_type<half2>(_1581._m0[_16131].z));
                    float3 _16258 = (((((((float3(float2(as_type<half2>(_1581._m0[_16034].x)), _16143.x) * 0.2820949852466583251953125) + (float3(_16143.y, float2(as_type<half2>(_1581._m0[_16034].z))) * _14066)) + (float3(float2(as_type<half2>(_1581._m0[_16034].w)), _16152.x) * _14069)) + (float3(_16152.y, float2(as_type<half2>(_1581._m0[_16127].y))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_16127].z)), _16161.x) * _14080)) + (float3(_16161.y, float2(as_type<half2>(_1581._m0[_16131].x))) * _14086)) + (float3(float2(as_type<half2>(_1581._m0[_16131].y)), _16170.x) * _14094)) + (float3(_16170.y, float2(as_type<half2>(_1581._m0[_16131].w))) * _14100);
                    float4 _13817 = ((_13778 + float4((_15720 + (float3(float2(as_type<half2>(_1581._m0[_15559].x)), float2(as_type<half2>(_1581._m0[_15559].y)).x) * _14114)) * _15545, _15545)) + float4((_15989 + (float3(float2(as_type<half2>(_1581._m0[_15828].x)), float2(as_type<half2>(_1581._m0[_15828].y)).x) * _14114)) * _15814, _15814)) + float4((_16258 + (float3(float2(as_type<half2>(_1581._m0[_16097].x)), float2(as_type<half2>(_1581._m0[_16097].y)).x) * _14114)) * _16083, _16083);
                    float _13821 = _13817.w;
                    float3 _26114;
                    if (_13821 > 9.9999997473787516355514526367188e-06)
                    {
                        _26114 = mix(_25091, (fast::max(_13817.xyz, float3(0.0)) / float3(_13821)) * _13957.z, float3(_25621));
                    }
                    else
                    {
                        _26114 = _25091;
                    }
                    _26113 = _26114;
                }
                _25092 = _25091;
            }
            else
            {
                _25092 = _25042;
            }
            float3 _25320;
            if (_346._m34.x > 0.5)
            {
                float3 _25129;
                if (_5067)
                {
                    float3 _5197 = reflect(-_4586, _24952);
                    float _16323 = _5197.x;
                    float _16328 = _5197.z;
                    float2 _16360 = float2((precise::atan2((_346._m29.z * _16323) - (_346._m29.w * _16328), -((_346._m29.w * _16323) + (_346._m29.z * _16328))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5197.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16292 = _24887 * 5.0;
                    int _16295 = min(int(_16292), 4);
                    float2 _16381 = (_16360 * float2(_2888[_16295].zw)) - float2(0.5);
                    float2 _16383 = floor(_16381);
                    float2 _16386 = _16381 - _16383;
                    int _16389 = int(_16383.x);
                    int _16392 = int(_16383.y);
                    int _25115;
                    if (_16389 < 0)
                    {
                        _25115 = _16389 + _2888[_16295].z;
                    }
                    else
                    {
                        _25115 = _16389;
                    }
                    int _25116;
                    if (_25115 >= _2888[_16295].z)
                    {
                        _25116 = _25115 - _2888[_16295].z;
                    }
                    else
                    {
                        _25116 = _25115;
                    }
                    int _16412 = _25116 + 1;
                    int _26297 = (_16412 == _2888[_16295].z) ? 0 : _16412;
                    int _16427 = min((_16392 + 1), (_2888[_16295].w - 1));
                    int _16429 = max(_16392, 0);
                    float3 _16482 = float3(_16386.x);
                    int _16302 = _16295 + 1;
                    float2 _16514 = (_16360 * float2(_2888[_16302].zw)) - float2(0.5);
                    float2 _16516 = floor(_16514);
                    float2 _16519 = _16514 - _16516;
                    int _16522 = int(_16516.x);
                    int _16525 = int(_16516.y);
                    int _25122;
                    if (_16522 < 0)
                    {
                        _25122 = _16522 + _2888[_16302].z;
                    }
                    else
                    {
                        _25122 = _16522;
                    }
                    int _25123;
                    if (_25122 >= _2888[_16302].z)
                    {
                        _25123 = _25122 - _2888[_16302].z;
                    }
                    else
                    {
                        _25123 = _25122;
                    }
                    int _16545 = _25123 + 1;
                    int _26298 = (_16545 == _2888[_16302].z) ? 0 : _16545;
                    int _16560 = min((_16525 + 1), (_2888[_16302].w - 1));
                    int _16562 = max(_16525, 0);
                    float3 _16615 = float3(_16519.x);
                    float3 _16317 = mix(mix(mix(_2831.read(uint2((_2888[_16295].xy + int2(_25116, _16429))), 0).xyz, _2831.read(uint2((_2888[_16295].xy + int2(_26297, _16429))), 0).xyz, _16482), mix(_2831.read(uint2((_2888[_16295].xy + int2(_25116, _16427))), 0).xyz, _2831.read(uint2((_2888[_16295].xy + int2(_26297, _16427))), 0).xyz, _16482), float3(_16386.y)), mix(mix(_2831.read(uint2((_2888[_16302].xy + int2(_25123, _16562))), 0).xyz, _2831.read(uint2((_2888[_16302].xy + int2(_26298, _16562))), 0).xyz, _16615), mix(_2831.read(uint2((_2888[_16302].xy + int2(_25123, _16560))), 0).xyz, _2831.read(uint2((_2888[_16302].xy + int2(_26298, _16560))), 0).xyz, _16615), float3(_16519.y)), float3(_16292 - float(_16295))) * _346._m29.y;
                    _25129 = _16317;
                }
                else
                {
                    _25129 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4586, _24952).y * 0.5) + 0.5)) * _346._m8.w, _25042, float3(_24887));
                }
                float3 _5217 = reflect(-_4586, _24952);
                int _16681 = int(_346._m34.x);
                float _25145;
                float3 _25211;
                _25211 = float3(0.0);
                _25145 = 0.0;
                float _26127;
                float3 _26128;
                for (int _25144 = 0; _25144 < _16681; _25211 = _26128, _25145 = _26127, _25144++)
                {
                    if (_25145 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _16693 = _25144 * 8;
                    float4 _16808 = as_type<float4>(_1581._m0[_16693]);
                    float4 _16814 = as_type<float4>(_1581._m0[_16693 + 1]);
                    float4 _16820 = as_type<float4>(_1581._m0[_16693 + 2]);
                    float3 _16782 = _16808.xyz;
                    float3 _16789 = _16814.xyz;
                    float3 _16796 = _16820.xyz;
                    float3 _16802 = float3(dot(_16782, in.m_3867) + _16808.w, dot(_16789, in.m_3867) + _16814.w, dot(_16796, in.m_3867) + _16820.w);
                    float4 _16826 = as_type<float4>(_1581._m0[_16693 + 3]);
                    float _16704 = _16826.w;
                    float _25146;
                    do
                    {
                        float3 _16838 = _16826.xyz - abs(_16802);
                        float _16846 = fast::min(_16838.x, fast::min(_16838.y, _16838.z));
                        if (_16846 <= 0.0)
                        {
                            _25146 = 0.0;
                            break;
                        }
                        if (_16704 <= 0.0)
                        {
                            _25146 = 1.0;
                            break;
                        }
                        float _16858 = fast::min(_16846 / _16704, 1.0);
                        _25146 = (_16858 * _16858) * (3.0 - (2.0 * _16858));
                        break;
                    } while(false);
                    if (_25146 <= 0.0)
                    {
                        _26128 = _25211;
                        _26127 = _25145;
                        continue;
                    }
                    float4 _16873 = as_type<float4>(_1581._m0[_16693 + 4]);
                    float4 _16879 = as_type<float4>(_1581._m0[_16693 + 5]);
                    float3 _16902 = float3(dot(_16782, _5217), dot(_16789, _5217), dot(_16796, _5217));
                    float3 _25148;
                    if (_16873.w > 0.5)
                    {
                        float3 _16726 = _16873.xyz;
                        float3 _16932 = -_16726;
                        float3 _16934 = fast::clamp(_16802, _16932, _16726);
                        float3 _16944 = step(float3(9.9999999747524270787835121154785e-07), abs(_16902));
                        float3 _16954 = mix(float3(1000000015047466219876688855040.0), (mix(_16932, _16726, step(float3(0.0), _16902)) - _16934) / mix(float3(9.9999999747524270787835121154785e-07), _16902, _16944), _16944);
                        float3 _16970 = (_16934 + (_16902 * fast::max(fast::min(_16954.x, fast::min(_16954.y, _16954.z)), 0.0))) - _16879.xyz;
                        float3 _25147;
                        if (dot(_16970, _16970) > 9.9999999600419720025001879548654e-13)
                        {
                            _25147 = fast::normalize(_16970);
                        }
                        else
                        {
                            _25147 = _16902;
                        }
                        _25148 = _25147;
                    }
                    else
                    {
                        _25148 = _16902;
                    }
                    int _16987 = int(((device uint*)&_1581._m0[_16693 + 6])[0u]);
                    float2 _17037 = float2((precise::atan2(_25148.x, -_25148.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25148.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17003 = _24887 * 5.0;
                    int _17006 = min(int(_17003), 4);
                    int _17077 = _16987 + _1653[_17006].x;
                    float2 _17084 = (_17037 * float2(_1653[_17006].yz)) - float2(0.5);
                    float2 _17086 = floor(_17084);
                    float2 _17089 = _17084 - _17086;
                    int _17092 = int(_17086.x);
                    int _17095 = int(_17086.y);
                    int _25149;
                    if (_17092 < 0)
                    {
                        _25149 = _17092 + _1653[_17006].y;
                    }
                    else
                    {
                        _25149 = _17092;
                    }
                    int _25150;
                    if (_25149 >= _1653[_17006].y)
                    {
                        _25150 = _25149 - _1653[_17006].y;
                    }
                    else
                    {
                        _25150 = _25149;
                    }
                    int _17115 = _25150 + 1;
                    int _26299 = (_17115 == _1653[_17006].y) ? 0 : _17115;
                    int _17183 = _17077 + (max(_17095, 0) * _1653[_17006].y);
                    int _17185 = _17183 + _25150;
                    int _17187 = _17185 >> 1;
                    uint2 _25156;
                    if ((_17185 & 1) == 0)
                    {
                        _25156 = _1581._m0[_17187].xy;
                    }
                    else
                    {
                        _25156 = _1581._m0[_17187].zw;
                    }
                    int _17223 = _17183 + _26299;
                    int _17225 = _17223 >> 1;
                    uint2 _25158;
                    if ((_17223 & 1) == 0)
                    {
                        _25158 = _1581._m0[_17225].xy;
                    }
                    else
                    {
                        _25158 = _1581._m0[_17225].zw;
                    }
                    int _17259 = _17077 + (min((_17095 + 1), (_1653[_17006].z - 1)) * _1653[_17006].y);
                    int _17261 = _17259 + _25150;
                    int _17263 = _17261 >> 1;
                    uint2 _25161;
                    if ((_17261 & 1) == 0)
                    {
                        _25161 = _1581._m0[_17263].xy;
                    }
                    else
                    {
                        _25161 = _1581._m0[_17263].zw;
                    }
                    int _17299 = _17259 + _26299;
                    int _17301 = _17299 >> 1;
                    uint2 _25162;
                    if ((_17299 & 1) == 0)
                    {
                        _25162 = _1581._m0[_17301].xy;
                    }
                    else
                    {
                        _25162 = _1581._m0[_17301].zw;
                    }
                    float3 _17161 = float3(_17089.x);
                    int _17012 = _17006 + 1;
                    int _17364 = _16987 + _1653[_17012].x;
                    float2 _17371 = (_17037 * float2(_1653[_17012].yz)) - float2(0.5);
                    float2 _17373 = floor(_17371);
                    float2 _17376 = _17371 - _17373;
                    int _17379 = int(_17373.x);
                    int _17382 = int(_17373.y);
                    int _25163;
                    if (_17379 < 0)
                    {
                        _25163 = _17379 + _1653[_17012].y;
                    }
                    else
                    {
                        _25163 = _17379;
                    }
                    int _25164;
                    if (_25163 >= _1653[_17012].y)
                    {
                        _25164 = _25163 - _1653[_17012].y;
                    }
                    else
                    {
                        _25164 = _25163;
                    }
                    int _17402 = _25164 + 1;
                    int _26300 = (_17402 == _1653[_17012].y) ? 0 : _17402;
                    int _17470 = _17364 + (max(_17382, 0) * _1653[_17012].y);
                    int _17472 = _17470 + _25164;
                    int _17474 = _17472 >> 1;
                    uint2 _25170;
                    if ((_17472 & 1) == 0)
                    {
                        _25170 = _1581._m0[_17474].xy;
                    }
                    else
                    {
                        _25170 = _1581._m0[_17474].zw;
                    }
                    int _17510 = _17470 + _26300;
                    int _17512 = _17510 >> 1;
                    uint2 _25172;
                    if ((_17510 & 1) == 0)
                    {
                        _25172 = _1581._m0[_17512].xy;
                    }
                    else
                    {
                        _25172 = _1581._m0[_17512].zw;
                    }
                    int _17546 = _17364 + (min((_17382 + 1), (_1653[_17012].z - 1)) * _1653[_17012].y);
                    int _17548 = _17546 + _25164;
                    int _17550 = _17548 >> 1;
                    uint2 _25175;
                    if ((_17548 & 1) == 0)
                    {
                        _25175 = _1581._m0[_17550].xy;
                    }
                    else
                    {
                        _25175 = _1581._m0[_17550].zw;
                    }
                    int _17586 = _17546 + _26300;
                    int _17588 = _17586 >> 1;
                    uint2 _25176;
                    if ((_17586 & 1) == 0)
                    {
                        _25176 = _1581._m0[_17588].xy;
                    }
                    else
                    {
                        _25176 = _1581._m0[_17588].zw;
                    }
                    float3 _17448 = float3(_17376.x);
                    float3 _16742 = mix(mix(mix(float3(float2(as_type<half2>(_25156.x)), float2(as_type<half2>(_25156.y)).x), float3(float2(as_type<half2>(_25158.x)), float2(as_type<half2>(_25158.y)).x), _17161), mix(float3(float2(as_type<half2>(_25161.x)), float2(as_type<half2>(_25161.y)).x), float3(float2(as_type<half2>(_25162.x)), float2(as_type<half2>(_25162.y)).x), _17161), float3(_17089.y)), mix(mix(float3(float2(as_type<half2>(_25170.x)), float2(as_type<half2>(_25170.y)).x), float3(float2(as_type<half2>(_25172.x)), float2(as_type<half2>(_25172.y)).x), _17448), mix(float3(float2(as_type<half2>(_25175.x)), float2(as_type<half2>(_25175.y)).x), float3(float2(as_type<half2>(_25176.x)), float2(as_type<half2>(_25176.y)).x), _17448), float3(_17376.y)), float3(_17003 - float(_17006))) * _16879.w;
                    float _16746 = _25146 * (1.0 - _25145);
                    _26128 = _25211 + (_16742 * _16746);
                    _26127 = _25145 + _16746;
                }
                float3 _16764 = _25211 + (_25129 * (1.0 - _25145));
                bool _5234;
                if (_4632)
                {
                    _5234 = _346._m33.z > 0.5;
                }
                else
                {
                    _5234 = _4632;
                }
                float3 _25321;
                if (_5234)
                {
                    float3 _25287;
                    do
                    {
                        float _17673 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4597, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24887));
                        if (_17673 <= 0.0)
                        {
                            _25287 = _16764;
                            break;
                        }
                        float4 _17698 = _346._m30 * float4(in.m_3867 + ((_24915 - (_346._m31.xyz * dot(_24915, _346._m31.xyz))) * _346._m32.w), 1.0);
                        float2 _17711 = ((float2(_17698.x, -_17698.y) / float2(_17698.w)) * 0.5) + float2(0.5);
                        float _17715 = _346._m32.z * _24887;
                        float3 _25285;
                        float _25286;
                        _25286 = 0.0;
                        _25285 = float3(0.0);
                        for (int _25284 = 0; _25284 < 12; )
                        {
                            float _17722 = float(_25284);
                            float _17730 = _17722 * 2.3999631404876708984375;
                            float2 _17742 = _17711 + (float2(cos(_17730) * _346._m33.y, sin(_17730)) * (sqrt((_17722 + 0.5) * 0.083333335816860198974609375) * _17715));
                            float2 _17747 = fast::min(_17742, float2(1.0) - _17742);
                            float _17753 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_17747.x, _17747.y));
                            float4 _17761 = _4180.sample(_2833, fast::clamp(_17742, float2(0.0), float2(1.0)), level(0.0));
                            float3 _17763 = _17761.xyz;
                            _25286 += (_17761.w * _17753);
                            _25285 += ((_17763 / (float3(1.0) - fast::min(_17763, float3(0.99500000476837158203125)))) * _17753);
                            _25284++;
                            continue;
                        }
                        _25287 = mix(_16764, (_25285 * float3(0.083333335816860198974609375)) + (_16764 * (1.0 - (_25286 * 0.083333335816860198974609375))), float3(_17673));
                        break;
                    } while(false);
                    _25321 = _25287;
                }
                else
                {
                    _25321 = _16764;
                }
                _25320 = _25321;
            }
            else
            {
                _25320 = _25051;
            }
            _25579 = _5152 + (((_5141 * (_25092 - _25042)) + (_5136 * (_25320 - _25051))) * _25070);
        }
        else
        {
            _25579 = _5152;
        }
        float3 _25657;
        if (_346._m13.w > 0.5)
        {
            float2 _17827 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _17855 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _17827.y) * _346._m13.x) + _17827.x);
            uint _17857 = _17855 >> uint(2);
            uint _17859 = _17855 & 3u;
            uint _17863 = _3995._m0[_17857][_17859] & 65535u;
            uint _17865 = _3995._m0[_17857][_17859] >> uint(16);
            float3 _25578;
            _25578 = _25579;
            float3 _5363;
            spvUnsafeArray<float2, 3> _18422;
            spvUnsafeArray<float2, 3> _18423;
            spvUnsafeArray<float2, 3> _18778;
            spvUnsafeArray<float2, 3> _18779;
            for (uint _25422 = _17863; _25422 < (_17863 + _17865); _25578 = _5363, _25422++)
            {
                uint _17871 = _25422 / 3u;
                uint _17884 = (_4016._m0[_17871 >> uint(2)][_17871 & 3u] >> ((_25422 - (_17871 * 3u)) * 10u)) & 1023u;
                float3 _17901 = _3860._m0[_17884].xyz - in.m_3867;
                float _17904 = dot(_17901, _17901);
                float _17908 = _17904 * _3860._m0[_17884].w;
                float _17913 = fast::clamp(1.0 - (_17908 * _17908), 0.0, 1.0);
                float3 _17918 = _17901 * rsqrt(fast::max(_17904, 9.9999999392252902907785028219223e-09));
                float _17936 = fast::clamp((dot(-_17918, _3902._m0[_17884].xyz) * _3894._m0[_17884].w) + _3902._m0[_17884].w, 0.0, 1.0);
                float3 _17949 = _3894._m0[_17884].xyz * ((((_17913 * _17913) * _17936) * _17936) / fast::max(_17904, 9.9999997473787516355514526367188e-05));
                float3 _25576;
                if (_4602)
                {
                    float _25459;
                    do
                    {
                        uint _17987 = uint(_346._m21.z);
                        if (_17884 < _17987)
                        {
                            float _18009 = _346._m26[_17884].z * fast::max((_346._m15[_17884] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _18033 = _346._m15[_17884] * float4((in.m_3867 + (_4597 * (_18009 * _346._m25.x))) + (_17918 * (_18009 * _346._m25.y)), 1.0);
                            float _18035 = _18033.w;
                            if (_18035 <= 0.0)
                            {
                                _25459 = 1.0;
                                break;
                            }
                            float3 _18044 = _18033.xyz / float3(_18035);
                            float _18046 = _18044.x;
                            bool _18047 = _18046 < 0.0;
                            bool _18054;
                            if (!_18047)
                            {
                                _18054 = _18046 > 1.0;
                            }
                            else
                            {
                                _18054 = _18047;
                            }
                            bool _18061;
                            if (!_18054)
                            {
                                _18061 = _18044.y < 0.0;
                            }
                            else
                            {
                                _18061 = _18054;
                            }
                            bool _18068;
                            if (!_18061)
                            {
                                _18068 = _18044.y > 1.0;
                            }
                            else
                            {
                                _18068 = _18061;
                            }
                            bool _18075;
                            if (!_18068)
                            {
                                _18075 = _18044.z > 1.0;
                            }
                            else
                            {
                                _18075 = _18068;
                            }
                            if (_18075)
                            {
                                _25459 = 1.0;
                                break;
                            }
                            float _18081 = _18044.z;
                            float2 _18254 = _346._m26[_17884].xy + (_18044.xy * _346._m23.zw);
                            float2 _18267 = _346._m22.xy * 0.5;
                            float4 _18280 = float4(_346._m26[_17884].xy + _18267, (_346._m26[_17884].xy + _346._m23.zw) - _18267);
                            float _25457;
                            do
                            {
                                int _18297 = int(_346._m25.z);
                                if (_18297 > 0)
                                {
                                    float2 _18331 = _346._m22.xy * _346._m25.w;
                                    float _18333 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18341 = 1.0 / float(_18297);
                                    float _25455;
                                    float _25456;
                                    float2 _25458;
                                    _25458 = float2(cos(_18333), sin(_18333));
                                    _25456 = 0.0;
                                    _25455 = 0.0;
                                    for (int _25454 = 0; _25454 < _18297; )
                                    {
                                        float _18352 = (float(_25454) + 0.5) * _18341;
                                        float2 _18356 = _25458 * sqrt(_18352);
                                        float _18359 = 1.0 - (0.5 * _18352);
                                        _25458 = float2((_25458.x * (-0.7373688220977783203125)) - (_25458.y * 0.675490319728851318359375), (_25458.x * 0.675490319728851318359375) + (_25458.y * (-0.7373688220977783203125)));
                                        _25456 += _18359;
                                        _25455 += (_18359 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18254 + (_18356 * _18331), _18280.xy, _18280.zw), _18081).xy, _18081));
                                        _25454++;
                                        continue;
                                    }
                                    _25457 = _25455 / _25456;
                                    break;
                                }
                                float _25453;
                                do
                                {
                                    int _18438 = int(_346._m22.z);
                                    if (_18438 <= 0)
                                    {
                                        float2 _18448 = fast::clamp(_18254, _18280.xy, _18280.zw);
                                        _25453 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_18448, _18081).xy, _18081);
                                        break;
                                    }
                                    float2 _18461 = (_18254 / _346._m22.xy) + float2(0.5);
                                    float2 _18462 = floor(_18461);
                                    float2 _18467 = _18461 - _18462;
                                    float2 _18470 = _18462 - float2(0.5);
                                    bool _18474 = _18438 == 1;
                                    if (_18474)
                                    {
                                        float2 _18477 = _18467 * 2.0;
                                        _18422[0] = float2(3.0) - _18477;
                                        _18422[1] = float2(1.0) + _18477;
                                        _18423[0] = ((float2(2.0) - _18467) / _18422[0]) - float2(1.0);
                                        _18423[1] = (_18467 / _18422[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18504 = _18467 * 3.0;
                                        _18422[0] = float2(4.0) - _18504;
                                        _18422[1] = float2(7.0);
                                        _18422[2] = float2(1.0) + _18504;
                                        _18423[0] = ((float2(3.0) - (_18467 * 2.0)) / _18422[0]) - float2(2.0);
                                        _18423[1] = (float2(3.0) + _18467) / _18422[1];
                                        _18423[2] = (_18467 / _18422[2]) + float2(2.0);
                                    }
                                    int _26302 = _18474 ? 2 : 3;
                                    int _25443;
                                    float _25446;
                                    _25446 = 0.0;
                                    _25443 = 0;
                                    float _25452;
                                    for (; _25443 < _26302; _25446 = _25452, _25443++)
                                    {
                                        _25452 = _25446;
                                        for (int _25449 = 0; _25449 < _26302; )
                                        {
                                            _25452 += ((_18422[_25449].x * _18422[_25443].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18470 + float2(_18423[_25449].x, _18423[_25443].y)), _18280.xy, _18280.zw), _18081).xy, _18081));
                                            _25449++;
                                            continue;
                                        }
                                    }
                                    _25453 = _25446 * (_18474 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25457 = _25453;
                                break;
                            } while(false);
                            _25459 = _25457;
                            break;
                        }
                        uint _18093 = _17884 - _17987;
                        if (_18093 >= uint(_346._m21.w))
                        {
                            _25459 = 1.0;
                            break;
                        }
                        float _18114 = _346._m27[_18093].w * length(in.m_3867 - _346._m27[_18093].xyz);
                        float3 _18132 = ((in.m_3867 + (_4597 * (_18114 * _346._m25.x))) + (_17918 * (_18114 * _346._m25.y))) - _346._m27[_18093].xyz;
                        float3 _18134 = abs(_18132);
                        float _18136 = _18134.x;
                        float _18138 = _18134.y;
                        bool _18139 = _18136 >= _18138;
                        bool _18147;
                        if (_18139)
                        {
                            _18147 = _18136 >= _18134.z;
                        }
                        else
                        {
                            _18147 = _18139;
                        }
                        float _25423;
                        int _25425;
                        if (_18147)
                        {
                            _25425 = (_18132.x > 0.0) ? 0 : 1;
                            _25423 = _18136;
                        }
                        else
                        {
                            float _18159 = _18134.z;
                            bool _18160 = _18138 >= _18159;
                            int _25426;
                            if (_18160)
                            {
                                _25426 = (_18132.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25426 = (_18132.z > 0.0) ? 4 : 5;
                            }
                            _25425 = _25426;
                            _25423 = _18160 ? _18138 : _18159;
                        }
                        if (_25423 <= 0.0)
                        {
                            _25459 = 1.0;
                            break;
                        }
                        float2 _18197 = float2(dot(_18132, _1258[_25425]), dot(_18132, _1267[_25425])) / float2(_25423 * _346._m24.z);
                        float _18204 = _346._m28[_18093].z + (_346._m28[_18093].w / _25423);
                        if (_18204 > 1.0)
                        {
                            _25459 = 1.0;
                            break;
                        }
                        float2 _18222 = _346._m28[_18093].xy + (float2(float(spvSMod(_25425, 3)), float(_25425 / 3)) * _346._m24.xy);
                        float2 _18610 = _18222 + (float2(0.5 + (0.5 * _18197.x), 0.5 - (0.5 * _18197.y)) * _346._m24.xy);
                        float2 _18623 = _346._m22.xy * 0.5;
                        float4 _18636 = float4(_18222 + _18623, (_18222 + _346._m24.xy) - _18623);
                        float _25441;
                        do
                        {
                            int _18653 = int(_346._m25.z);
                            if (_18653 > 0)
                            {
                                float2 _18687 = _346._m22.xy * _346._m25.w;
                                float _18689 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _18697 = 1.0 / float(_18653);
                                float _25439;
                                float _25440;
                                float2 _25442;
                                _25442 = float2(cos(_18689), sin(_18689));
                                _25440 = 0.0;
                                _25439 = 0.0;
                                for (int _25438 = 0; _25438 < _18653; )
                                {
                                    float _18708 = (float(_25438) + 0.5) * _18697;
                                    float2 _18712 = _25442 * sqrt(_18708);
                                    float _18715 = 1.0 - (0.5 * _18708);
                                    _25442 = float2((_25442.x * (-0.7373688220977783203125)) - (_25442.y * 0.675490319728851318359375), (_25442.x * 0.675490319728851318359375) + (_25442.y * (-0.7373688220977783203125)));
                                    _25440 += _18715;
                                    _25439 += (_18715 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18610 + (_18712 * _18687), _18636.xy, _18636.zw), _18204).xy, _18204));
                                    _25438++;
                                    continue;
                                }
                                _25441 = _25439 / _25440;
                                break;
                            }
                            float _25437;
                            do
                            {
                                int _18794 = int(_346._m22.z);
                                if (_18794 <= 0)
                                {
                                    _25437 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18610, _18636.xy, _18636.zw), _18204).xy, _18204);
                                    break;
                                }
                                float2 _18817 = (_18610 / _346._m22.xy) + float2(0.5);
                                float2 _18818 = floor(_18817);
                                float2 _18823 = _18817 - _18818;
                                float2 _18826 = _18818 - float2(0.5);
                                bool _18830 = _18794 == 1;
                                if (_18830)
                                {
                                    float2 _18833 = _18823 * 2.0;
                                    _18778[0] = float2(3.0) - _18833;
                                    _18778[1] = float2(1.0) + _18833;
                                    _18779[0] = ((float2(2.0) - _18823) / _18778[0]) - float2(1.0);
                                    _18779[1] = (_18823 / _18778[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _18860 = _18823 * 3.0;
                                    _18778[0] = float2(4.0) - _18860;
                                    _18778[1] = float2(7.0);
                                    _18778[2] = float2(1.0) + _18860;
                                    _18779[0] = ((float2(3.0) - (_18823 * 2.0)) / _18778[0]) - float2(2.0);
                                    _18779[1] = (float2(3.0) + _18823) / _18778[1];
                                    _18779[2] = (_18823 / _18778[2]) + float2(2.0);
                                }
                                int _26305 = _18830 ? 2 : 3;
                                int _25427;
                                float _25430;
                                _25430 = 0.0;
                                _25427 = 0;
                                float _25436;
                                for (; _25427 < _26305; _25430 = _25436, _25427++)
                                {
                                    _25436 = _25430;
                                    for (int _25433 = 0; _25433 < _26305; )
                                    {
                                        _25436 += ((_18778[_25433].x * _18778[_25427].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18826 + float2(_18779[_25433].x, _18779[_25427].y)), _18636.xy, _18636.zw), _18204).xy, _18204));
                                        _25433++;
                                        continue;
                                    }
                                }
                                _25437 = _25430 * (_18830 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25441 = _25437;
                            break;
                        } while(false);
                        _25459 = _25441;
                        break;
                    } while(false);
                    _25576 = _17949 * _25459;
                }
                else
                {
                    _25576 = _17949;
                }
                float3 _5315 = fast::normalize(_17918 + _4586);
                float _5320 = fast::clamp(dot(_24915, _17918), 0.0, 1.0);
                float _5325 = fast::clamp(dot(_24915, _5315), 0.0, 1.0);
                float3 _18965 = _4928 + (_12693 * powr(1.0 - fast::clamp(dot(_4586, _5315), 0.0, 1.0), 5.0));
                float _18979 = ((_5325 * _5325) * _12708) + 1.0;
                _5363 = _25578 + (((((float3(1.0) - _18965) * _4922) + ((_18965 * ((_12703 / ((3.1415927410125732421875 * _18979) * _18979)) * (0.5 / fast::max((_5320 * _12734) + (_24957 * sqrt(((_5320 * _5320) * _12730) + _12703)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5320) * _25576);
            }
            _25657 = _25578;
        }
        else
        {
            _25657 = _25579;
        }
        _25653 = _25657;
    }
    float4 _5380 = _5375.sample(_2833, _4247);
    float _5398 = -length(_4585);
    float _25743;
    if (_346._m9.w != 0.0)
    {
        float _5422 = _346._m9.w * (in.m_3867 - _346._m6.xyz).y;
        float _25740;
        if (abs(_5422) < 9.9999997473787516355514526367188e-05)
        {
            _25740 = 1.0 - (0.5 * _5422);
        }
        else
        {
            _25740 = (1.0 - exp(fast::min(-_5422, 60.0))) / _5422;
        }
        _25743 = 1.0 - exp((_5398 * (_346._m7.w * exp(fast::min((-_346._m9.w) * (_346._m6.y - _346._m6.w), 30.0)))) * _25740);
    }
    else
    {
        _25743 = 1.0 - exp(_5398 * _346._m7.w);
    }
    float3 _25794;
    if (_346._m34.z > 0.5)
    {
        float3 _25754;
        if (_346._m29.x > 0.5)
        {
            float _19078 = (_346._m29.z * _24915.x) - (_346._m29.w * _24915.z);
            float _19091 = (_346._m29.w * _24915.x) + (_346._m29.z * _24915.z);
            float _19109 = 1.09254801273345947265625 * _19078;
            spvUnsafeArray<float, 9> _22094 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24915.y, 0.48860299587249755859375 * _19091, 0.48860299587249755859375 * _19078, _19109 * _24915.y, (1.09254801273345947265625 * _24915.y) * _19091, 0.3153919875621795654296875 * (((3.0 * _19091) * _19091) - 1.0), _19109 * _19091, 0.546274006366729736328125 * ((_19078 * _19078) - (_24915.y * _24915.y)) });
            spvUnsafeArray<float, 9> _19023 = _22094;
            float3 _25753;
            _25753 = float3(0.0);
            for (int _25752 = 0; _25752 < 9; )
            {
                _25753 += (_2831.read(uint2((int2(496, 256) + int2(_25752, 0))), 0).xyz * _19023[_25752]);
                _25752++;
                continue;
            }
            _25754 = fast::max(_25753, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25754 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24915.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _25759;
        if (_346._m34.y > 0.5)
        {
            int _19286 = int(_346._m34.y);
            int _19289 = int(_346._m34.x);
            float3 _25758;
            _25758 = _25754;
            float3 _26157;
            for (int _25757 = 0; _25757 < _19286; _25758 = _26157, _25757++)
            {
                int _19301 = 8 * (_19289 + _25757);
                float4 _19510 = as_type<float4>(_1581._m0[_19301 + 3]);
                float4 _19554 = as_type<float4>(_1581._m0[_19301]);
                float4 _19560 = as_type<float4>(_1581._m0[_19301 + 1]);
                float4 _19566 = as_type<float4>(_1581._m0[_19301 + 2]);
                float3 _19528 = _19554.xyz;
                float _19532 = _19554.w;
                float3 _19535 = _19560.xyz;
                float _19539 = _19560.w;
                float3 _19542 = _19566.xyz;
                float _19546 = _19566.w;
                float3 _19548 = float3(dot(_19528, in.m_3867) + _19532, dot(_19535, in.m_3867) + _19539, dot(_19542, in.m_3867) + _19546);
                float3 _19310 = _19510.xyz;
                float _19312 = _19510.w;
                float _25959;
                do
                {
                    float3 _19578 = _19310 - abs(_19548);
                    float _19586 = fast::min(_19578.x, fast::min(_19578.y, _19578.z));
                    if (_19586 <= 0.0)
                    {
                        _25959 = 0.0;
                        break;
                    }
                    if (_19312 <= 0.0)
                    {
                        _25959 = 1.0;
                        break;
                    }
                    float _19598 = fast::min(_19586 / _19312, 1.0);
                    _25959 = (_19598 * _19598) * (3.0 - (2.0 * _19598));
                    break;
                } while(false);
                if (_25959 <= 0.0)
                {
                    _26157 = _25758;
                    continue;
                }
                float3 _19321 = as_type<float4>(_1581._m0[_19301 + 4]).xyz;
                float4 _19619 = as_type<float4>(_1581._m0[_19301 + 5]);
                int _19625 = int(((device uint*)&_1581._m0[_19301 + 6])[0u]);
                float _19635 = dot(_19528, _24915);
                float _19641 = dot(_19535, _24915);
                float _19647 = dot(_19542, _24915);
                float3 _19648 = float3(_19635, _19641, _19647);
                float3 _19341 = (in.m_3867 + (_24915 * _19619.x)) + (_4586 * _19619.y);
                float3 _19360 = fast::clamp((((float3(dot(_19528, _19341) + _19532, dot(_19535, _19341) + _19539, dot(_19542, _19341) + _19546) + _19310) / fast::max(_19310 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19321) - float3(0.5), float3(0.0), _19321 - float3(1.0));
                int3 _19362 = int3(_19321);
                int3 _19369 = min(int3(_19360), max((_19362 - int3(2)), int3(0)));
                float3 _19373 = _19360 - float3(_19369);
                float _19728 = 0.48860299587249755859375 * _19641;
                float _19731 = 0.48860299587249755859375 * _19647;
                float _19734 = 0.48860299587249755859375 * _19635;
                float _19739 = 1.09254801273345947265625 * _19635;
                float _19742 = _19739 * _19641;
                float _19748 = (1.09254801273345947265625 * _19641) * _19647;
                float _19756 = 0.3153919875621795654296875 * (((3.0 * _19647) * _19647) - 1.0);
                float _19762 = _19739 * _19647;
                float _19776 = 0.546274006366729736328125 * ((_19635 * _19635) - (_19641 * _19641));
                int3 _19795 = _19362 - int3(1);
                int3 _19796 = min(_19369, _19795);
                int _19801 = _19362.x;
                int _19805 = _19362.y;
                int _19813 = _19625 + ((_19796.x + (_19801 * (_19796.y + (_19805 * _19796.z)))) * 4);
                float3 _19816 = float3(1.0) - _19373;
                float3 _19834 = (((((float3(_19796) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _19844 = dot(_19834 * rsqrt(fast::max(dot(_19834, _19834), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                float _19847 = _19816.x;
                float _19849 = _19816.y;
                float _19850 = _19847 * _19849;
                float _19852 = _19816.z;
                int _19876 = _19813 + 3;
                float _19862 = ((_19850 * _19852) * ((0.25 * (_19844 * _19844)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_19876])[1u])).y > 0.5);
                int _19906 = _19813 + 1;
                int _19910 = _19813 + 2;
                float2 _19922 = float2(as_type<half2>(_1581._m0[_19813].y));
                float2 _19931 = float2(as_type<half2>(_1581._m0[_19906].x));
                float2 _19940 = float2(as_type<half2>(_1581._m0[_19906].w));
                float2 _19949 = float2(as_type<half2>(_1581._m0[_19910].z));
                float3 _20037 = (((((((float3(float2(as_type<half2>(_1581._m0[_19813].x)), _19922.x) * 0.2820949852466583251953125) + (float3(_19922.y, float2(as_type<half2>(_1581._m0[_19813].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_19813].w)), _19931.x) * _19731)) + (float3(_19931.y, float2(as_type<half2>(_1581._m0[_19906].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_19906].z)), _19940.x) * _19742)) + (float3(_19940.y, float2(as_type<half2>(_1581._m0[_19910].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_19910].y)), _19949.x) * _19756)) + (float3(_19949.y, float2(as_type<half2>(_1581._m0[_19910].w))) * _19762);
                int3 _20065 = min((_19369 + int3(1, 0, 0)), _19795);
                int _20082 = _19625 + ((_20065.x + (_19801 * (_20065.y + (_19805 * _20065.z)))) * 4);
                float3 _20103 = (((((float3(_20065) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _20113 = dot(_20103 * rsqrt(fast::max(dot(_20103, _20103), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                float _20119 = _19373.x * _19849;
                int _20145 = _20082 + 3;
                float _20131 = ((_20119 * _19852) * ((0.25 * (_20113 * _20113)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20145])[1u])).y > 0.5);
                int _20175 = _20082 + 1;
                int _20179 = _20082 + 2;
                float2 _20191 = float2(as_type<half2>(_1581._m0[_20082].y));
                float2 _20200 = float2(as_type<half2>(_1581._m0[_20175].x));
                float2 _20209 = float2(as_type<half2>(_1581._m0[_20175].w));
                float2 _20218 = float2(as_type<half2>(_1581._m0[_20179].z));
                float3 _20306 = (((((((float3(float2(as_type<half2>(_1581._m0[_20082].x)), _20191.x) * 0.2820949852466583251953125) + (float3(_20191.y, float2(as_type<half2>(_1581._m0[_20082].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_20082].w)), _20200.x) * _19731)) + (float3(_20200.y, float2(as_type<half2>(_1581._m0[_20175].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20175].z)), _20209.x) * _19742)) + (float3(_20209.y, float2(as_type<half2>(_1581._m0[_20179].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_20179].y)), _20218.x) * _19756)) + (float3(_20218.y, float2(as_type<half2>(_1581._m0[_20179].w))) * _19762);
                int3 _20334 = min((_19369 + int3(0, 1, 0)), _19795);
                int _20351 = _19625 + ((_20334.x + (_19801 * (_20334.y + (_19805 * _20334.z)))) * 4);
                float3 _20372 = (((((float3(_20334) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _20382 = dot(_20372 * rsqrt(fast::max(dot(_20372, _20372), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                float _20388 = _19847 * _19373.y;
                int _20414 = _20351 + 3;
                float _20400 = ((_20388 * _19852) * ((0.25 * (_20382 * _20382)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20414])[1u])).y > 0.5);
                int _20444 = _20351 + 1;
                int _20448 = _20351 + 2;
                float2 _20460 = float2(as_type<half2>(_1581._m0[_20351].y));
                float2 _20469 = float2(as_type<half2>(_1581._m0[_20444].x));
                float2 _20478 = float2(as_type<half2>(_1581._m0[_20444].w));
                float2 _20487 = float2(as_type<half2>(_1581._m0[_20448].z));
                float3 _20575 = (((((((float3(float2(as_type<half2>(_1581._m0[_20351].x)), _20460.x) * 0.2820949852466583251953125) + (float3(_20460.y, float2(as_type<half2>(_1581._m0[_20351].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_20351].w)), _20469.x) * _19731)) + (float3(_20469.y, float2(as_type<half2>(_1581._m0[_20444].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20444].z)), _20478.x) * _19742)) + (float3(_20478.y, float2(as_type<half2>(_1581._m0[_20448].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_20448].y)), _20487.x) * _19756)) + (float3(_20487.y, float2(as_type<half2>(_1581._m0[_20448].w))) * _19762);
                int3 _20603 = min((_19369 + int3(1, 1, 0)), _19795);
                int _20620 = _19625 + ((_20603.x + (_19801 * (_20603.y + (_19805 * _20603.z)))) * 4);
                float3 _20641 = (((((float3(_20603) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _20651 = dot(_20641 * rsqrt(fast::max(dot(_20641, _20641), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                float _20657 = _19373.x * _19373.y;
                int _20683 = _20620 + 3;
                float _20669 = ((_20657 * _19852) * ((0.25 * (_20651 * _20651)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20683])[1u])).y > 0.5);
                int _20713 = _20620 + 1;
                int _20717 = _20620 + 2;
                float2 _20729 = float2(as_type<half2>(_1581._m0[_20620].y));
                float2 _20738 = float2(as_type<half2>(_1581._m0[_20713].x));
                float2 _20747 = float2(as_type<half2>(_1581._m0[_20713].w));
                float2 _20756 = float2(as_type<half2>(_1581._m0[_20717].z));
                float3 _20844 = (((((((float3(float2(as_type<half2>(_1581._m0[_20620].x)), _20729.x) * 0.2820949852466583251953125) + (float3(_20729.y, float2(as_type<half2>(_1581._m0[_20620].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_20620].w)), _20738.x) * _19731)) + (float3(_20738.y, float2(as_type<half2>(_1581._m0[_20713].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20713].z)), _20747.x) * _19742)) + (float3(_20747.y, float2(as_type<half2>(_1581._m0[_20717].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_20717].y)), _20756.x) * _19756)) + (float3(_20756.y, float2(as_type<half2>(_1581._m0[_20717].w))) * _19762);
                int3 _20872 = min((_19369 + int3(0, 0, 1)), _19795);
                int _20889 = _19625 + ((_20872.x + (_19801 * (_20872.y + (_19805 * _20872.z)))) * 4);
                float3 _20910 = (((((float3(_20872) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _20920 = dot(_20910 * rsqrt(fast::max(dot(_20910, _20910), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                int _20952 = _20889 + 3;
                float _20938 = ((_19850 * _19373.z) * ((0.25 * (_20920 * _20920)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20952])[1u])).y > 0.5);
                int _20982 = _20889 + 1;
                int _20986 = _20889 + 2;
                float2 _20998 = float2(as_type<half2>(_1581._m0[_20889].y));
                float2 _21007 = float2(as_type<half2>(_1581._m0[_20982].x));
                float2 _21016 = float2(as_type<half2>(_1581._m0[_20982].w));
                float2 _21025 = float2(as_type<half2>(_1581._m0[_20986].z));
                float3 _21113 = (((((((float3(float2(as_type<half2>(_1581._m0[_20889].x)), _20998.x) * 0.2820949852466583251953125) + (float3(_20998.y, float2(as_type<half2>(_1581._m0[_20889].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_20889].w)), _21007.x) * _19731)) + (float3(_21007.y, float2(as_type<half2>(_1581._m0[_20982].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20982].z)), _21016.x) * _19742)) + (float3(_21016.y, float2(as_type<half2>(_1581._m0[_20986].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_20986].y)), _21025.x) * _19756)) + (float3(_21025.y, float2(as_type<half2>(_1581._m0[_20986].w))) * _19762);
                float4 _19440 = (((float4((_20037 + (float3(float2(as_type<half2>(_1581._m0[_19876].x)), float2(as_type<half2>(_1581._m0[_19876].y)).x) * _19776)) * _19862, _19862) + float4((_20306 + (float3(float2(as_type<half2>(_1581._m0[_20145].x)), float2(as_type<half2>(_1581._m0[_20145].y)).x) * _19776)) * _20131, _20131)) + float4((_20575 + (float3(float2(as_type<half2>(_1581._m0[_20414].x)), float2(as_type<half2>(_1581._m0[_20414].y)).x) * _19776)) * _20400, _20400)) + float4((_20844 + (float3(float2(as_type<half2>(_1581._m0[_20683].x)), float2(as_type<half2>(_1581._m0[_20683].y)).x) * _19776)) * _20669, _20669)) + float4((_21113 + (float3(float2(as_type<half2>(_1581._m0[_20952].x)), float2(as_type<half2>(_1581._m0[_20952].y)).x) * _19776)) * _20938, _20938);
                int3 _21141 = min((_19369 + int3(1, 0, 1)), _19795);
                int _21158 = _19625 + ((_21141.x + (_19801 * (_21141.y + (_19805 * _21141.z)))) * 4);
                float3 _21179 = (((((float3(_21141) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _21189 = dot(_21179 * rsqrt(fast::max(dot(_21179, _21179), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                int _21221 = _21158 + 3;
                float _21207 = ((_20119 * _19373.z) * ((0.25 * (_21189 * _21189)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21221])[1u])).y > 0.5);
                int _21251 = _21158 + 1;
                int _21255 = _21158 + 2;
                float2 _21267 = float2(as_type<half2>(_1581._m0[_21158].y));
                float2 _21276 = float2(as_type<half2>(_1581._m0[_21251].x));
                float2 _21285 = float2(as_type<half2>(_1581._m0[_21251].w));
                float2 _21294 = float2(as_type<half2>(_1581._m0[_21255].z));
                float3 _21382 = (((((((float3(float2(as_type<half2>(_1581._m0[_21158].x)), _21267.x) * 0.2820949852466583251953125) + (float3(_21267.y, float2(as_type<half2>(_1581._m0[_21158].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_21158].w)), _21276.x) * _19731)) + (float3(_21276.y, float2(as_type<half2>(_1581._m0[_21251].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_21251].z)), _21285.x) * _19742)) + (float3(_21285.y, float2(as_type<half2>(_1581._m0[_21255].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_21255].y)), _21294.x) * _19756)) + (float3(_21294.y, float2(as_type<half2>(_1581._m0[_21255].w))) * _19762);
                int3 _21410 = min((_19369 + int3(0, 1, 1)), _19795);
                int _21427 = _19625 + ((_21410.x + (_19801 * (_21410.y + (_19805 * _21410.z)))) * 4);
                float3 _21448 = (((((float3(_21410) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _21458 = dot(_21448 * rsqrt(fast::max(dot(_21448, _21448), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                int _21490 = _21427 + 3;
                float _21476 = ((_20388 * _19373.z) * ((0.25 * (_21458 * _21458)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21490])[1u])).y > 0.5);
                int _21520 = _21427 + 1;
                int _21524 = _21427 + 2;
                float2 _21536 = float2(as_type<half2>(_1581._m0[_21427].y));
                float2 _21545 = float2(as_type<half2>(_1581._m0[_21520].x));
                float2 _21554 = float2(as_type<half2>(_1581._m0[_21520].w));
                float2 _21563 = float2(as_type<half2>(_1581._m0[_21524].z));
                float3 _21651 = (((((((float3(float2(as_type<half2>(_1581._m0[_21427].x)), _21536.x) * 0.2820949852466583251953125) + (float3(_21536.y, float2(as_type<half2>(_1581._m0[_21427].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_21427].w)), _21545.x) * _19731)) + (float3(_21545.y, float2(as_type<half2>(_1581._m0[_21520].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_21520].z)), _21554.x) * _19742)) + (float3(_21554.y, float2(as_type<half2>(_1581._m0[_21524].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_21524].y)), _21563.x) * _19756)) + (float3(_21563.y, float2(as_type<half2>(_1581._m0[_21524].w))) * _19762);
                int3 _21679 = min((_19369 + int3(1)), _19795);
                int _21696 = _19625 + ((_21679.x + (_19801 * (_21679.y + (_19805 * _21679.z)))) * 4);
                float3 _21717 = (((((float3(_21679) + float3(0.5)) / _19321) * _19310) * 2.0) - _19310) - _19548;
                float _21727 = dot(_21717 * rsqrt(fast::max(dot(_21717, _21717), 1.0000000133514319600180897396058e-10)), _19648) + 1.0;
                int _21759 = _21696 + 3;
                float _21745 = ((_20657 * _19373.z) * ((0.25 * (_21727 * _21727)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21759])[1u])).y > 0.5);
                int _21789 = _21696 + 1;
                int _21793 = _21696 + 2;
                float2 _21805 = float2(as_type<half2>(_1581._m0[_21696].y));
                float2 _21814 = float2(as_type<half2>(_1581._m0[_21789].x));
                float2 _21823 = float2(as_type<half2>(_1581._m0[_21789].w));
                float2 _21832 = float2(as_type<half2>(_1581._m0[_21793].z));
                float3 _21920 = (((((((float3(float2(as_type<half2>(_1581._m0[_21696].x)), _21805.x) * 0.2820949852466583251953125) + (float3(_21805.y, float2(as_type<half2>(_1581._m0[_21696].z))) * _19728)) + (float3(float2(as_type<half2>(_1581._m0[_21696].w)), _21814.x) * _19731)) + (float3(_21814.y, float2(as_type<half2>(_1581._m0[_21789].y))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_21789].z)), _21823.x) * _19742)) + (float3(_21823.y, float2(as_type<half2>(_1581._m0[_21793].x))) * _19748)) + (float3(float2(as_type<half2>(_1581._m0[_21793].y)), _21832.x) * _19756)) + (float3(_21832.y, float2(as_type<half2>(_1581._m0[_21793].w))) * _19762);
                float4 _19479 = ((_19440 + float4((_21382 + (float3(float2(as_type<half2>(_1581._m0[_21221].x)), float2(as_type<half2>(_1581._m0[_21221].y)).x) * _19776)) * _21207, _21207)) + float4((_21651 + (float3(float2(as_type<half2>(_1581._m0[_21490].x)), float2(as_type<half2>(_1581._m0[_21490].y)).x) * _19776)) * _21476, _21476)) + float4((_21920 + (float3(float2(as_type<half2>(_1581._m0[_21759].x)), float2(as_type<half2>(_1581._m0[_21759].y)).x) * _19776)) * _21745, _21745);
                float _19483 = _19479.w;
                float3 _26158;
                if (_19483 > 9.9999997473787516355514526367188e-06)
                {
                    _26158 = mix(_25758, (fast::max(_19479.xyz, float3(0.0)) / float3(_19483)) * _19619.z, float3(_25959));
                }
                else
                {
                    _26158 = _25758;
                }
                _26157 = _26158;
            }
            _25759 = _25758;
        }
        else
        {
            _25759 = _25754;
        }
        _25794 = _25759 * _25070;
    }
    else
    {
        _25794 = mix(mix(_25653, _24896, float3(_3176._m1.y)) + ((_3176._m5.xyz * _5380.xyz) * (float3(1.0) + in.m_4599.yzw)), _346._m7.xyz, float3(_25743));
    }
    float3 _25795;
    if (_346._m33.w > 0.5)
    {
        _25795 = _25794 / (float3(1.0) + _25794);
    }
    else
    {
        _25795 = _25794;
    }
    out.m_5522 = float4(_25795, in.m_4266.w);
    float2 _25958;
    do
    {
        if (in.m_5532.w <= 0.0)
        {
            _25958 = float2(0.0);
            break;
        }
        _25958 = ((in.m_5532.xy / float2(in.m_5532.w)) - (in.m_5531.xy / float2(in.m_5531.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5530 = _25958;
    return out;
}

