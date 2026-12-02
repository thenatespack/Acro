// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 00840683fe1a4826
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

constant float3 _24001 = {};
constant float2 _24039 = {};
constant float4 _24054 = {};

constant spvUnsafeArray<float3, 4> _941 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1258 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1267 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1653 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2888 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5541 [[color(0)]];
    float2 m_5549 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3867 [[user(locn0)]];
    float3 m_3246 [[user(locn1)]];
    float2 m_4233 [[user(locn2)]];
    float4 m_4266 [[user(locn3)]];
    float3 m_3279 [[user(locn4)]];
    float4 m_4608 [[user(locn5)]];
    float4 m_5550 [[user(locn6)]];
    float4 m_5551 [[user(locn7)]];
    float4 m_3251 [[user(locn8)]];
    float4 m_4299 [[user(locn9)]];
    float4 m_4899 [[user(locn10)]];
    float3 m_3387 [[user(locn11)]];
    float3 m_3389 [[user(locn12)]];
    float3 m_3391 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3174& _3176 [[buffer(2)]], constant _3858& _3860 [[buffer(3)]], constant _3892& _3894 [[buffer(4)]], constant _3900& _3902 [[buffer(5)]], constant _3993& _3995 [[buffer(6)]], constant _4014& _4016 [[buffer(7)]], constant _344& _346 [[buffer(15)]], const device _1579& _1581 [[buffer(21)]], texture2d<float> _366 [[texture(0)]], texture2d<float> _4257 [[texture(1)]], texture2d<float> _4674 [[texture(2)]], texture2d<float> _3643 [[texture(3)]], texture2d<float> _4180 [[texture(4)]], texture2d<float> _5391 [[texture(5)]], texture2d<float> _2831 [[texture(6)]], texture2d<float> _2932 [[texture(7)]], sampler _366Smplr [[sampler(0)]], sampler _2833 [[sampler(1)]], sampler _2934 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4247 = float2(dot(_3176._m2.xy, in.m_4233) + _3176._m2.z, dot(_3176._m3.xy, in.m_4233) + _3176._m3.z);
    bool _4251 = _3176._m7.x > 0.0;
    float4 _23970;
    float3 _23988;
    float3 _24008;
    float2 _24027;
    float4 _24046;
    float2 _24071;
    float4 _24091;
    float2 _24118;
    float4 _24140;
    if (_4251)
    {
        float3 _5661 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * fast::normalize(in.m_3246));
        float3 _5667 = fast::max(abs(_5661) - float3(0.5), float3(0.0));
        float3 _5670 = _5667 * _5667;
        float3 _5682 = _5670 / float3(fast::max((_5670.x + _5670.y) + _5670.z, 9.9999999392252902907785028219223e-09));
        float3 _5685 = in.m_3279 * _3176._m7.x;
        float3 _5687 = dfdx(in.m_3279);
        float3 _5689 = _5687 * _3176._m7.x;
        float3 _5691 = dfdy(in.m_3279);
        float3 _5693 = _5691 * _3176._m7.x;
        bool _5752 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float2 _23958;
        if (_5752)
        {
            _23958 = _5685.yz;
        }
        else
        {
            _23958 = float2(_5685.z, -_5685.y);
        }
        float2 _5701 = _23958 + _3176._m7.zw;
        bool _5769 = _3176._m7.y > 1.5;
        float2 _23959;
        if (_5769)
        {
            _23959 = _5685.zx;
        }
        else
        {
            _23959 = _5685.xz;
        }
        float2 _5706 = _23959 + _3176._m7.zw;
        float2 _23960;
        if (_5752)
        {
            _23960 = _5685.yx;
        }
        else
        {
            _23960 = float2(_5685.x, -_5685.y);
        }
        float2 _5711 = _23960 + _3176._m7.zw;
        float2 _23961;
        if (_5752)
        {
            _23961 = _5689.yz;
        }
        else
        {
            _23961 = float2(_5689.z, -_5689.y);
        }
        float2 _23962;
        if (_5752)
        {
            _23962 = _5693.yz;
        }
        else
        {
            _23962 = float2(_5693.z, -_5693.y);
        }
        float4 _5722 = float4(_23961, _23962);
        float2 _23963;
        if (_5769)
        {
            _23963 = _5689.zx;
        }
        else
        {
            _23963 = _5689.xz;
        }
        float2 _23964;
        if (_5769)
        {
            _23964 = _5693.zx;
        }
        else
        {
            _23964 = _5693.xz;
        }
        float4 _5733 = float4(_23963, _23964);
        float2 _23965;
        if (_5752)
        {
            _23965 = _5689.yx;
        }
        else
        {
            _23965 = float2(_5689.x, -_5689.y);
        }
        float2 _23966;
        if (_5752)
        {
            _23966 = _5693.yx;
        }
        else
        {
            _23966 = float2(_5693.x, -_5693.y);
        }
        float4 _5744 = float4(_23965, _23966);
        float _5908 = _5682.x;
        float4 _23967;
        if (_5908 > 0.0)
        {
            _23967 = _4257.sample(_2833, _5701, gradient2d(_5722.xy, _5722.zw)) * _5908;
        }
        else
        {
            _23967 = float4(0.0);
        }
        float _5927 = _5682.y;
        float4 _23968;
        if (_5927 > 0.0)
        {
            _23968 = _23967 + (_4257.sample(_2833, _5706, gradient2d(_5733.xy, _5733.zw)) * _5927);
        }
        else
        {
            _23968 = _23967;
        }
        float _5946 = _5682.z;
        float4 _23969;
        if (_5946 > 0.0)
        {
            _23969 = _23968 + (_4257.sample(_2833, _5711, gradient2d(_5744.xy, _5744.zw)) * _5946);
        }
        else
        {
            _23969 = _23968;
        }
        _24140 = _5744;
        _24118 = _5711;
        _24091 = _5733;
        _24071 = _5706;
        _24046 = _5722;
        _24027 = _5701;
        _24008 = _5682;
        _23988 = _5661;
        _23970 = _23969;
    }
    else
    {
        _24140 = _24054;
        _24118 = _24039;
        _24091 = _24054;
        _24071 = _24039;
        _24046 = _24054;
        _24027 = _24039;
        _24008 = _24001;
        _23988 = _24001;
        _23970 = _4257.sample(_2833, _4247);
    }
    if ((_3176._m0.w * _23970.w) < _3176._m6.x)
    {
        discard_fragment();
    }
    float3 _4303 = ((in.m_4266.xyz * _3176._m0.xyz) * _23970.xyz) * in.m_4299.xyz;
    float3 _23973;
    if (_3176._m1.x > 0.5)
    {
        float2 _4318 = floor(in.m_3867.xz * float2(0.5));
        _23973 = _4303 * ((mod(abs(_4318.x + _4318.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23973 = _4303;
    }
    float3 _24283;
    float _24792;
    float2 _24857;
    if (_3176._m3.w > 0.5)
    {
        float3 _6023;
        float2 _6030;
        float _23971;
        do
        {
            float3 _5994 = float4(_3176._m2.w, _3176._m3.w, 0.0, 0.0).xyy;
            float3 _5997 = floor(_5994 * float3(1.52587890625e-05));
            float3 _6002 = _5994 - (_5997 * 65536.0);
            float3 _6005 = floor(_6002 * float3(0.00390625));
            float3 _6013 = _6002 - (_6005 * 256.0);
            _6023 = (float3(_6013.x, _6005.x, _5997.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6030 = float2(_6013.y, _6005.y) * float2(0.0039215688593685626983642578125);
            float _6033 = _5997.y - 128.0;
            float _6039 = floor(_6033 * 0.03125) * 0.3333333432674407958984375;
            float3 _6045 = fast::normalize(in.m_3246);
            float _6049 = dot(_6045, in.m_3251.xyz);
            float _6061 = (_6049 / fast::max(length(in.m_3251.xyz - (_6045 * _6049)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6061) < (-2.0))
            {
                _23971 = 0.0;
                break;
            }
            float3 _6069 = in.m_3279 * (4.0 * exp2(mod(_6033, 32.0) * 0.3333333432674407958984375));
            float3 _6113 = floor(_6069);
            float3 _6116 = _6069 - _6113;
            float3 _6124 = (_6116 * _6116) * (float3(3.0) - (_6116 * 2.0));
            uint3 _6191 = uint3(int3(_6113));
            uint _6204 = (((_6191.x * 1597334677u) ^ (_6191.y * 3812015801u)) ^ (_6191.z * 2798796415u)) * 1597334677u;
            uint3 _6219 = uint3(int3(_6113 + float3(1.0, 0.0, 0.0)));
            uint _6232 = (((_6219.x * 1597334677u) ^ (_6219.y * 3812015801u)) ^ (_6219.z * 2798796415u)) * 1597334677u;
            float _6133 = _6124.x;
            uint3 _6247 = uint3(int3(_6113 + float3(0.0, 1.0, 0.0)));
            uint _6260 = (((_6247.x * 1597334677u) ^ (_6247.y * 3812015801u)) ^ (_6247.z * 2798796415u)) * 1597334677u;
            uint3 _6275 = uint3(int3(_6113 + float3(1.0, 1.0, 0.0)));
            uint _6288 = (((_6275.x * 1597334677u) ^ (_6275.y * 3812015801u)) ^ (_6275.z * 2798796415u)) * 1597334677u;
            float _6149 = _6124.y;
            uint3 _6303 = uint3(int3(_6113 + float3(0.0, 0.0, 1.0)));
            uint _6316 = (((_6303.x * 1597334677u) ^ (_6303.y * 3812015801u)) ^ (_6303.z * 2798796415u)) * 1597334677u;
            uint3 _6331 = uint3(int3(_6113 + float3(1.0, 0.0, 1.0)));
            uint _6344 = (((_6331.x * 1597334677u) ^ (_6331.y * 3812015801u)) ^ (_6331.z * 2798796415u)) * 1597334677u;
            uint3 _6359 = uint3(int3(_6113 + float3(0.0, 1.0, 1.0)));
            uint _6372 = (((_6359.x * 1597334677u) ^ (_6359.y * 3812015801u)) ^ (_6359.z * 2798796415u)) * 1597334677u;
            uint3 _6387 = uint3(int3(_6113 + float3(1.0)));
            uint _6400 = (((_6387.x * 1597334677u) ^ (_6387.y * 3812015801u)) ^ (_6387.z * 2798796415u)) * 1597334677u;
            float3 _6075 = (_6069 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6426 = floor(_6075);
            float3 _6429 = _6075 - _6426;
            float3 _6437 = (_6429 * _6429) * (float3(3.0) - (_6429 * 2.0));
            uint3 _6504 = uint3(int3(_6426));
            uint _6517 = (((_6504.x * 1597334677u) ^ (_6504.y * 3812015801u)) ^ (_6504.z * 2798796415u)) * 1597334677u;
            uint3 _6532 = uint3(int3(_6426 + float3(1.0, 0.0, 0.0)));
            uint _6545 = (((_6532.x * 1597334677u) ^ (_6532.y * 3812015801u)) ^ (_6532.z * 2798796415u)) * 1597334677u;
            float _6446 = _6437.x;
            uint3 _6560 = uint3(int3(_6426 + float3(0.0, 1.0, 0.0)));
            uint _6573 = (((_6560.x * 1597334677u) ^ (_6560.y * 3812015801u)) ^ (_6560.z * 2798796415u)) * 1597334677u;
            uint3 _6588 = uint3(int3(_6426 + float3(1.0, 1.0, 0.0)));
            uint _6601 = (((_6588.x * 1597334677u) ^ (_6588.y * 3812015801u)) ^ (_6588.z * 2798796415u)) * 1597334677u;
            float _6462 = _6437.y;
            uint3 _6616 = uint3(int3(_6426 + float3(0.0, 0.0, 1.0)));
            uint _6629 = (((_6616.x * 1597334677u) ^ (_6616.y * 3812015801u)) ^ (_6616.z * 2798796415u)) * 1597334677u;
            uint3 _6644 = uint3(int3(_6426 + float3(1.0, 0.0, 1.0)));
            uint _6657 = (((_6644.x * 1597334677u) ^ (_6644.y * 3812015801u)) ^ (_6644.z * 2798796415u)) * 1597334677u;
            uint3 _6672 = uint3(int3(_6426 + float3(0.0, 1.0, 1.0)));
            uint _6685 = (((_6672.x * 1597334677u) ^ (_6672.y * 3812015801u)) ^ (_6672.z * 2798796415u)) * 1597334677u;
            uint3 _6700 = uint3(int3(_6426 + float3(1.0)));
            uint _6713 = (((_6700.x * 1597334677u) ^ (_6700.y * 3812015801u)) ^ (_6700.z * 2798796415u)) * 1597334677u;
            float _6080 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6039);
            float _6084 = ((mix(mix(mix(float((_6204 ^ (_6204 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6232 ^ (_6232 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6133), mix(float((_6260 ^ (_6260 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6288 ^ (_6288 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6133), _6149), mix(mix(float((_6316 ^ (_6316 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6344 ^ (_6344 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6133), mix(float((_6372 ^ (_6372 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6400 ^ (_6400 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6133), _6149), _6124.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6517 ^ (_6517 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6545 ^ (_6545 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6446), mix(float((_6573 ^ (_6573 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6601 ^ (_6601 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6446), _6462), mix(mix(float((_6629 ^ (_6629 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6657 ^ (_6657 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6446), mix(float((_6685 ^ (_6685 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6713 ^ (_6713 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6446), _6462), _6437.z) * 0.3499999940395355224609375)) - 0.5;
            _23971 = smoothstep(-_6080, _6080, (_6061 + (-24.450000762939453125)) + (_6084 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6039)));
            break;
        } while(false);
        _24857 = _6030;
        _24792 = _23971;
        _24283 = mix(_23973, (in.m_4266.xyz * _6023) * mix(float3(1.0), _23970.xyz * 2.0, float3(0.5)), float3(_23971));
    }
    else
    {
        _24857 = float2(0.0);
        _24792 = 0.0;
        _24283 = _23973;
    }
    float3 _4360 = fast::normalize(in.m_3246);
    bool _4364 = _3176._m6.w < (-0.5);
    float3 _23977;
    float3 _23985;
    float4 _24684;
    if (_4364)
    {
        float4 _4374 = _4180.sample(_2833, in.m_4233);
        float3 _4384 = in.m_3251.xyz - (_4360 * dot(_4360, in.m_3251.xyz));
        float3 _23976;
        if (dot(_4384, _4384) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4392 = fast::normalize(_4384);
            _23976 = fast::normalize(((_4392 * ((_4374.x * 2.0) - 1.0)) + ((cross(_4360, _4392) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * ((_4374.y * 2.0) - 1.0))) + (_4360 * ((_4374.z * 2.0) - 1.0)));
        }
        else
        {
            _23976 = _4360;
        }
        float3 _24003;
        if (_4251)
        {
            _24003 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * _23976);
        }
        else
        {
            _24003 = _23988;
        }
        _24684 = _4374;
        _23985 = _24003;
        _23977 = _23976;
    }
    else
    {
        _24684 = float4(0.5, 0.5, 1.0, 1.0);
        _23985 = _23988;
        _23977 = _4360;
    }
    bool _4448 = _3176._m6.y > 0.5;
    float3 _24163;
    if (_4448 && _4251)
    {
        bool _6760 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float3 _6763 = sign(_23985 + float3(9.9999999747524270787835121154785e-07));
        float3 _24109;
        if (_24008.x > 0.0)
        {
            bool3 _6769 = bool3(_6760);
            float3 _6770 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6769);
            float3 _6773 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6769);
            float3 _6778 = float3(_6763.x, 0.0, 0.0);
            float4 _6891 = _3643.sample(_2833, _24027, gradient2d(_24046.xy, _24046.zw));
            float3 _24059;
            if (_3176._m6.z > 0.5)
            {
                float2 _24058;
                if (_3176._m6.z > 1.5)
                {
                    _24058 = _6891.xw;
                }
                else
                {
                    _24058 = _6891.xy;
                }
                float2 _6953 = (_24058 * 2.0) - float2(1.0);
                _24059 = float3(_6953, sqrt(fast::clamp(1.0 - dot(_6953, _6953), 0.0, 1.0)));
            }
            else
            {
                _24059 = (_6891.xyz * 2.0) - float3(1.0);
            }
            float2 _6975 = _24059.xy * _3176._m4.z;
            float3 _22509 = _24059;
            _22509.x = _6975.x;
            _22509.y = _6975.y;
            float3 _6903 = float3(dot(_23985, _6770), dot(_23985, _6773), dot(_23985, _6778)) + float3(0.0, 0.0, 1.0);
            float3 _6905 = _22509 * float3(-1.0, -1.0, 1.0);
            float3 _6916 = ((_6903 * dot(_6903, _6905)) / float3(_6903.z)) - _6905;
            _24109 = (((_6770 * _6916.x) + (_6773 * _6916.y)) + (_6778 * _6916.z)) * _24008.x;
        }
        else
        {
            _24109 = float3(0.0);
        }
        float3 _24158;
        if (_24008.y > 0.0)
        {
            bool3 _6794 = bool3(_3176._m7.y > 1.5);
            float3 _6795 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6794);
            float3 _6799 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6794);
            float3 _6804 = float3(0.0, _6763.y, 0.0);
            float4 _6996 = _3643.sample(_2833, _24071, gradient2d(_24091.xy, _24091.zw));
            float3 _24103;
            if (_3176._m6.z > 0.5)
            {
                float2 _24102;
                if (_3176._m6.z > 1.5)
                {
                    _24102 = _6996.xw;
                }
                else
                {
                    _24102 = _6996.xy;
                }
                float2 _7058 = (_24102 * 2.0) - float2(1.0);
                _24103 = float3(_7058, sqrt(fast::clamp(1.0 - dot(_7058, _7058), 0.0, 1.0)));
            }
            else
            {
                _24103 = (_6996.xyz * 2.0) - float3(1.0);
            }
            float2 _7080 = _24103.xy * _3176._m4.z;
            float3 _22520 = _24103;
            _22520.x = _7080.x;
            _22520.y = _7080.y;
            float3 _7008 = float3(dot(_23985, _6795), dot(_23985, _6799), dot(_23985, _6804)) + float3(0.0, 0.0, 1.0);
            float3 _7010 = _22520 * float3(-1.0, -1.0, 1.0);
            float3 _7021 = ((_7008 * dot(_7008, _7010)) / float3(_7008.z)) - _7010;
            _24158 = _24109 + ((((_6795 * _7021.x) + (_6799 * _7021.y)) + (_6804 * _7021.z)) * _24008.y);
        }
        else
        {
            _24158 = _24109;
        }
        float3 _24159;
        if (_24008.z > 0.0)
        {
            bool3 _6819 = bool3(_6760);
            float3 _6820 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6819);
            float3 _6823 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6819);
            float3 _6828 = float3(0.0, 0.0, _6763.z);
            float4 _7101 = _3643.sample(_2833, _24118, gradient2d(_24140.xy, _24140.zw));
            float3 _24152;
            if (_3176._m6.z > 0.5)
            {
                float2 _24151;
                if (_3176._m6.z > 1.5)
                {
                    _24151 = _7101.xw;
                }
                else
                {
                    _24151 = _7101.xy;
                }
                float2 _7163 = (_24151 * 2.0) - float2(1.0);
                _24152 = float3(_7163, sqrt(fast::clamp(1.0 - dot(_7163, _7163), 0.0, 1.0)));
            }
            else
            {
                _24152 = (_7101.xyz * 2.0) - float3(1.0);
            }
            float2 _7185 = _24152.xy * _3176._m4.z;
            float3 _22531 = _24152;
            _22531.x = _7185.x;
            _22531.y = _7185.y;
            float3 _7113 = float3(dot(_23985, _6820), dot(_23985, _6823), dot(_23985, _6828)) + float3(0.0, 0.0, 1.0);
            float3 _7115 = _22531 * float3(-1.0, -1.0, 1.0);
            float3 _7126 = ((_7113 * dot(_7113, _7115)) / float3(_7113.z)) - _7115;
            _24159 = _24158 + ((((_6820 * _7126.x) + (_6823 * _7126.y)) + (_6828 * _7126.z)) * _24008.z);
        }
        else
        {
            _24159 = _24158;
        }
        float3 _6849 = cross(in.m_3387, in.m_3389);
        _24163 = fast::normalize((float3x3(cross(in.m_3389, in.m_3391), cross(in.m_3391, in.m_3387), _6849) * _24159) * ((dot(_6849, in.m_3391) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24164;
        if (_4448)
        {
            float3 _4469 = in.m_3251.xyz - (_23977 * dot(_23977, in.m_3251.xyz));
            float3 _24165;
            if (dot(_4469, _4469) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4477 = fast::normalize(_4469);
                float4 _4492 = _3643.sample(_2833, _4247);
                float3 _23980;
                if (_3176._m6.z > 0.5)
                {
                    float2 _23979;
                    if (_3176._m6.z > 1.5)
                    {
                        _23979 = _4492.xw;
                    }
                    else
                    {
                        _23979 = _4492.xy;
                    }
                    float2 _4513 = (_23979 * 2.0) - float2(1.0);
                    _23980 = float3(_4513, sqrt(fast::clamp(1.0 - dot(_4513, _4513), 0.0, 1.0)));
                }
                else
                {
                    _23980 = (_4492.xyz * 2.0) - float3(1.0);
                }
                float2 _4535 = _23980.xy * _3176._m4.z;
                _24165 = fast::normalize(((_4477 * _4535.x) + ((cross(_23977, _4477) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * _4535.y)) + (_23977 * _23980.z));
            }
            else
            {
                _24165 = _23977;
            }
            _24164 = _24165;
        }
        else
        {
            _24164 = _23977;
        }
        _24163 = _24164;
    }
    bool _4558 = _3176._m5.w > 0.5;
    float _24160;
    if (_4558)
    {
        _24160 = fast::clamp(_3176._m1.z, 0.0, 1.0);
    }
    else
    {
        _24160 = 0.0;
    }
    bool _4576;
    if (_4558)
    {
        _4576 = !gl_FrontFacing;
    }
    else
    {
        _4576 = _4558;
    }
    float3 _24934;
    if (_4576 && (_24160 <= 0.0))
    {
        _24934 = -_24163;
    }
    else
    {
        _24934 = _24163;
    }
    float3 _4588 = fast::normalize(_346._m4.xyz);
    float3 _4594 = _346._m6.xyz - in.m_3867;
    float3 _4595 = fast::normalize(_4594);
    float3 _4600 = fast::normalize(_4588 + _4595);
    float3 _4606 = _4360 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4611 = in.m_4608.x > 0.5;
    float3 _24915;
    float _24987;
    if ((_346._m5.w > 0.5) && _4611)
    {
        float _24243;
        float3 _24244;
        do
        {
            int _7219 = int(_346._m21.x);
            float _7227 = dot(_346._m20.xyz, in.m_3867) + _346._m20.w;
            int _24166;
            _24166 = 0;
            for (;;)
            {
                bool _7233 = _24166 < (_7219 - 1);
                bool _7241;
                if (_7233)
                {
                    _7241 = _7227 > _346._m16[_24166];
                }
                else
                {
                    _7241 = _7233;
                }
                if (_7241)
                {
                    _24166++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7227 > _346._m16[_24166])
            {
                _24244 = float3(1.0);
                _24243 = 1.0;
                break;
            }
            float _7362;
            bool _7363;
            float _7259 = dot(_4606, _4588);
            float _7265 = sqrt(fast::max(1.0 - (_7259 * _7259), 0.0));
            float _24168;
            do
            {
                _7362 = _346._m25.z;
                _7363 = _7362 <= 0.0;
                if (_7363)
                {
                    _24168 = _346._m22.z;
                    break;
                }
                _24168 = fast::max(_346._m25.w * (length(float3(_346._m14[_24166][0].x, _346._m14[_24166][1].x, _346._m14[_24166][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                break;
            } while(false);
            float _24186;
            do
            {
                float4 _7420 = _346._m14[_24166] * float4(in.m_3867 + (_4606 * (_346._m18[_24166] * (1.0 + (_24168 * _7265)))), 1.0);
                float _7423 = _7420.x;
                bool _7424 = _7423 < 0.0;
                bool _7431;
                if (!_7424)
                {
                    _7431 = _7423 > 1.0;
                }
                else
                {
                    _7431 = _7424;
                }
                bool _7438;
                if (!_7431)
                {
                    _7438 = _7420.y < 0.0;
                }
                else
                {
                    _7438 = _7431;
                }
                bool _7445;
                if (!_7438)
                {
                    _7445 = _7420.y > 1.0;
                }
                else
                {
                    _7445 = _7438;
                }
                if (_7445)
                {
                    _24186 = 1.0;
                    break;
                }
                float2 _7458 = float2(float(_24166 & 1), float(_24166 >> 1)) * _346._m23.xy;
                float _7465 = fast::min(_7420.z, 1.0) - _346._m19[_24166];
                float2 _7488 = _7458 + (_7420.xy * _346._m23.xy);
                float2 _7501 = _346._m22.xy * 0.5;
                float4 _7514 = float4(_7458 + _7501, (_7458 + _346._m23.xy) - _7501);
                float _24184;
                do
                {
                    int _7531 = int(_7362);
                    if (_7531 > 0)
                    {
                        float2 _7565 = _346._m22.xy * _24168;
                        float _7567 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7575 = 1.0 / float(_7531);
                        float _24182;
                        float _24183;
                        float2 _24185;
                        _24185 = float2(cos(_7567), sin(_7567));
                        _24183 = 0.0;
                        _24182 = 0.0;
                        for (int _24181 = 0; _24181 < _7531; )
                        {
                            float _7586 = (float(_24181) + 0.5) * _7575;
                            float _7593 = 1.0 - (0.5 * _7586);
                            float2 _7603 = fast::clamp(_7488 + ((_24185 * sqrt(_7586)) * _7565), _7514.xy, _7514.zw);
                            _24185 = float2((_24185.x * (-0.7373688220977783203125)) - (_24185.y * 0.675490319728851318359375), (_24185.x * 0.675490319728851318359375) + (_24185.y * (-0.7373688220977783203125)));
                            _24183 += _7593;
                            _24182 += (_7593 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7603, _7465).xy, _7465));
                            _24181++;
                            continue;
                        }
                        _24184 = _24182 / _24183;
                        break;
                    }
                    float _24180;
                    do
                    {
                        int _7672 = int(_346._m22.z);
                        if (_7672 <= 0)
                        {
                            _24180 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7488, _7514.xy, _7514.zw), _7465).xy, _7465);
                            break;
                        }
                        float2 _7695 = (_7488 / _346._m22.xy) + float2(0.5);
                        float2 _7696 = floor(_7695);
                        float2 _7701 = _7695 - _7696;
                        float2 _7704 = _7696 - float2(0.5);
                        bool _7708 = _7672 == 1;
                        spvUnsafeArray<float2, 3> _7656;
                        spvUnsafeArray<float2, 3> _7657;
                        if (_7708)
                        {
                            float2 _7711 = _7701 * 2.0;
                            _7656[0] = float2(3.0) - _7711;
                            _7656[1] = float2(1.0) + _7711;
                            _7657[0] = ((float2(2.0) - _7701) / _7656[0]) - float2(1.0);
                            _7657[1] = (_7701 / _7656[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7738 = _7701 * 3.0;
                            _7656[0] = float2(4.0) - _7738;
                            _7656[1] = float2(7.0);
                            _7656[2] = float2(1.0) + _7738;
                            _7657[0] = ((float2(3.0) - (_7701 * 2.0)) / _7656[0]) - float2(2.0);
                            _7657[1] = (float2(3.0) + _7701) / _7656[1];
                            _7657[2] = (_7701 / _7656[2]) + float2(2.0);
                        }
                        int _26304 = _7708 ? 2 : 3;
                        int _24170;
                        float _24173;
                        _24173 = 0.0;
                        _24170 = 0;
                        float _24179;
                        for (; _24170 < _26304; _24173 = _24179, _24170++)
                        {
                            _24179 = _24173;
                            for (int _24176 = 0; _24176 < _26304; )
                            {
                                float2 _7800 = fast::clamp(_346._m22.xy * (_7704 + float2(_7657[_24176].x, _7657[_24170].y)), _7514.xy, _7514.zw);
                                _24179 += ((_7656[_24176].x * _7656[_24170].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7800, _7465).xy, _7465));
                                _24176++;
                                continue;
                            }
                        }
                        _24180 = _24173 * (_7708 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24184 = _24180;
                    break;
                } while(false);
                _24186 = _24184;
                break;
            } while(false);
            float3 _24238;
            float _24241;
            if (_7227 > _346._m17[_24166])
            {
                float _7301 = (_7227 - _346._m17[_24166]) / (_346._m16[_24166] - _346._m17[_24166]);
                int _7303 = _24166 + 1;
                float3 _24239;
                float _24242;
                if (_7303 < _7219)
                {
                    float _24197;
                    do
                    {
                        if (_7363)
                        {
                            _24197 = _346._m22.z;
                            break;
                        }
                        _24197 = fast::max(_346._m25.w * (length(float3(_346._m14[_7303][0].x, _346._m14[_7303][1].x, _346._m14[_7303][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24216;
                    do
                    {
                        float4 _7899 = _346._m14[_7303] * float4(in.m_3867 + (_4606 * (_346._m18[_7303] * (1.0 + (_24197 * _7265)))), 1.0);
                        float _7902 = _7899.x;
                        bool _7903 = _7902 < 0.0;
                        bool _7910;
                        if (!_7903)
                        {
                            _7910 = _7902 > 1.0;
                        }
                        else
                        {
                            _7910 = _7903;
                        }
                        bool _7917;
                        if (!_7910)
                        {
                            _7917 = _7899.y < 0.0;
                        }
                        else
                        {
                            _7917 = _7910;
                        }
                        bool _7924;
                        if (!_7917)
                        {
                            _7924 = _7899.y > 1.0;
                        }
                        else
                        {
                            _7924 = _7917;
                        }
                        if (_7924)
                        {
                            _24216 = 1.0;
                            break;
                        }
                        float2 _7937 = float2(float(_7303 & 1), float(_7303 >> 1)) * _346._m23.xy;
                        float _7944 = fast::min(_7899.z, 1.0) - _346._m19[_7303];
                        float2 _7967 = _7937 + (_7899.xy * _346._m23.xy);
                        float2 _7980 = _346._m22.xy * 0.5;
                        float4 _7993 = float4(_7937 + _7980, (_7937 + _346._m23.xy) - _7980);
                        float _24214;
                        do
                        {
                            int _8010 = int(_7362);
                            if (_8010 > 0)
                            {
                                float2 _8044 = _346._m22.xy * _24197;
                                float _8046 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8054 = 1.0 / float(_8010);
                                float _24212;
                                float _24213;
                                float2 _24215;
                                _24215 = float2(cos(_8046), sin(_8046));
                                _24213 = 0.0;
                                _24212 = 0.0;
                                for (int _24211 = 0; _24211 < _8010; )
                                {
                                    float _8065 = (float(_24211) + 0.5) * _8054;
                                    float _8072 = 1.0 - (0.5 * _8065);
                                    float2 _8082 = fast::clamp(_7967 + ((_24215 * sqrt(_8065)) * _8044), _7993.xy, _7993.zw);
                                    _24215 = float2((_24215.x * (-0.7373688220977783203125)) - (_24215.y * 0.675490319728851318359375), (_24215.x * 0.675490319728851318359375) + (_24215.y * (-0.7373688220977783203125)));
                                    _24213 += _8072;
                                    _24212 += (_8072 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8082, _7944).xy, _7944));
                                    _24211++;
                                    continue;
                                }
                                _24214 = _24212 / _24213;
                                break;
                            }
                            float _24210;
                            do
                            {
                                int _8151 = int(_346._m22.z);
                                if (_8151 <= 0)
                                {
                                    _24210 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7967, _7993.xy, _7993.zw), _7944).xy, _7944);
                                    break;
                                }
                                float2 _8174 = (_7967 / _346._m22.xy) + float2(0.5);
                                float2 _8175 = floor(_8174);
                                float2 _8180 = _8174 - _8175;
                                float2 _8183 = _8175 - float2(0.5);
                                bool _8187 = _8151 == 1;
                                spvUnsafeArray<float2, 3> _8135;
                                spvUnsafeArray<float2, 3> _8136;
                                if (_8187)
                                {
                                    float2 _8190 = _8180 * 2.0;
                                    _8135[0] = float2(3.0) - _8190;
                                    _8135[1] = float2(1.0) + _8190;
                                    _8136[0] = ((float2(2.0) - _8180) / _8135[0]) - float2(1.0);
                                    _8136[1] = (_8180 / _8135[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8217 = _8180 * 3.0;
                                    _8135[0] = float2(4.0) - _8217;
                                    _8135[1] = float2(7.0);
                                    _8135[2] = float2(1.0) + _8217;
                                    _8136[0] = ((float2(3.0) - (_8180 * 2.0)) / _8135[0]) - float2(2.0);
                                    _8136[1] = (float2(3.0) + _8180) / _8135[1];
                                    _8136[2] = (_8180 / _8135[2]) + float2(2.0);
                                }
                                int _26306 = _8187 ? 2 : 3;
                                int _24200;
                                float _24203;
                                _24203 = 0.0;
                                _24200 = 0;
                                float _24209;
                                for (; _24200 < _26306; _24203 = _24209, _24200++)
                                {
                                    _24209 = _24203;
                                    for (int _24206 = 0; _24206 < _26306; )
                                    {
                                        float2 _8279 = fast::clamp(_346._m22.xy * (_8183 + float2(_8136[_24206].x, _8136[_24200].y)), _7993.xy, _7993.zw);
                                        _24209 += ((_8135[_24206].x * _8135[_24200].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8279, _7944).xy, _7944));
                                        _24206++;
                                        continue;
                                    }
                                }
                                _24210 = _24203 * (_8187 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24214 = _24210;
                            break;
                        } while(false);
                        _24216 = _24214;
                        break;
                    } while(false);
                    _24242 = mix(_24186, _24216, _7301);
                    _24239 = mix(_941[_24166], _941[_7303], float3(_7301));
                }
                else
                {
                    _24242 = mix(_24186, 1.0, _7301);
                    _24239 = _941[_24166];
                }
                _24241 = _24242;
                _24238 = _24239;
            }
            else
            {
                _24241 = _24186;
                _24238 = _941[_24166];
            }
            _24244 = select(float3(1.0), _24238, bool3(_346._m22.w > 0.5));
            _24243 = _24241;
            break;
        } while(false);
        _24987 = _24243;
        _24915 = _24283 * _24244;
    }
    else
    {
        _24987 = 1.0;
        _24915 = _24283;
    }
    float3 _4637 = _346._m5.xyz * _346._m4.w;
    bool _4641 = _3176._m6.w > 0.5;
    float _24631;
    if (_4641)
    {
        _24631 = 1.0;
    }
    else
    {
        float4 _24630;
        if (_4251)
        {
            float4 _24542;
            if (_24008.x > 0.0)
            {
                _24542 = _4180.sample(_2833, _24027, gradient2d(_24046.xy, _24046.zw)) * _24008.x;
            }
            else
            {
                _24542 = float4(0.0);
            }
            float4 _24628;
            if (_24008.y > 0.0)
            {
                _24628 = _24542 + (_4180.sample(_2833, _24071, gradient2d(_24091.xy, _24091.zw)) * _24008.y);
            }
            else
            {
                _24628 = _24542;
            }
            float4 _24629;
            if (_24008.z > 0.0)
            {
                _24629 = _24628 + (_4180.sample(_2833, _24118, gradient2d(_24140.xy, _24140.zw)) * _24008.z);
            }
            else
            {
                _24629 = _24628;
            }
            _24630 = _24629;
        }
        else
        {
            _24630 = _4180.sample(_2833, _4247);
        }
        _24631 = 1.0 + (_3176._m4.w * (_24630.x - 1.0));
    }
    float _24729;
    if (_4364)
    {
        float4 _24670;
        if (_4251)
        {
            float4 _24656;
            if (_24008.x > 0.0)
            {
                _24656 = _4674.sample(_2833, _24027, gradient2d(_24046.xy, _24046.zw)) * _24008.x;
            }
            else
            {
                _24656 = float4(0.0);
            }
            float4 _24668;
            if (_24008.y > 0.0)
            {
                _24668 = _24656 + (_4674.sample(_2833, _24071, gradient2d(_24091.xy, _24091.zw)) * _24008.y);
            }
            else
            {
                _24668 = _24656;
            }
            float4 _24669;
            if (_24008.z > 0.0)
            {
                _24669 = _24668 + (_4674.sample(_2833, _24118, gradient2d(_24140.xy, _24140.zw)) * _24008.z);
            }
            else
            {
                _24669 = _24668;
            }
            _24670 = _24669;
        }
        else
        {
            _24670 = _4674.sample(_2833, _4247);
        }
        _24729 = (1.0 + (_3176._m4.w * (_24670.x - 1.0))) * _24684.w;
    }
    else
    {
        _24729 = _24631;
    }
    float _4693 = abs(in.m_3251.w);
    float _25089;
    if (_4693 > 0.0)
    {
        _25089 = _24729 * fast::min(_4693, 1.0);
    }
    else
    {
        _25089 = _24729;
    }
    float3 _25672;
    if (!_4558)
    {
        float _4709 = dot(_24934, _4588);
        bool _4734 = _346._m29.x > 0.5;
        float3 _25647;
        if (_4734)
        {
            float _8490 = (_346._m29.z * _24934.x) - (_346._m29.w * _24934.z);
            float _8503 = (_346._m29.w * _24934.x) + (_346._m29.z * _24934.z);
            float _8521 = 1.09254801273345947265625 * _8490;
            spvUnsafeArray<float, 9> _22408 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24934.y, 0.48860299587249755859375 * _8503, 0.48860299587249755859375 * _8490, _8521 * _24934.y, (1.09254801273345947265625 * _24934.y) * _8503, 0.3153919875621795654296875 * (((3.0 * _8503) * _8503) - 1.0), _8521 * _8503, 0.546274006366729736328125 * ((_8490 * _8490) - (_24934.y * _24934.y)) });
            spvUnsafeArray<float, 9> _8435 = _22408;
            float3 _25646;
            _25646 = float3(0.0);
            for (int _25645 = 0; _25645 < 9; )
            {
                _25646 += (_2831.read(uint2((int2(496, 256) + int2(_25645, 0))), 0).xyz * _8435[_25645]);
                _25645++;
                continue;
            }
            _25647 = fast::max(_25646, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25647 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24934.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _4759 = (_24915 * ((_25647 * _25089) + ((_4637 * fast::max(_4709, 0.0)) * _24987))) + ((_4637 * ((powr(fast::max(dot(_24934, _4600), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4709))) * _24987);
        float3 _25674;
        if (_346._m34.y > 0.5)
        {
            float3 _25658;
            if (_4734)
            {
                float _8636 = (_346._m29.z * _24934.x) - (_346._m29.w * _24934.z);
                float _8649 = (_346._m29.w * _24934.x) + (_346._m29.z * _24934.z);
                float _8667 = 1.09254801273345947265625 * _8636;
                spvUnsafeArray<float, 9> _22389 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24934.y, 0.48860299587249755859375 * _8649, 0.48860299587249755859375 * _8636, _8667 * _24934.y, (1.09254801273345947265625 * _24934.y) * _8649, 0.3153919875621795654296875 * (((3.0 * _8649) * _8649) - 1.0), _8667 * _8649, 0.546274006366729736328125 * ((_8636 * _8636) - (_24934.y * _24934.y)) });
                spvUnsafeArray<float, 9> _8581 = _22389;
                float3 _25657;
                _25657 = float3(0.0);
                for (int _25656 = 0; _25656 < 9; )
                {
                    _25657 += (_2831.read(uint2((int2(496, 256) + int2(_25656, 0))), 0).xyz * _8581[_25656]);
                    _25656++;
                    continue;
                }
                _25658 = fast::max(_25657, float3(0.0)) * _346._m29.y;
            }
            else
            {
                _25658 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24934.y * 0.5) + 0.5)) * _346._m8.w;
            }
            int _8844 = int(_346._m34.y);
            int _8847 = int(_346._m34.x);
            float3 _25664;
            _25664 = _25658;
            float3 _26162;
            for (int _25663 = 0; _25663 < _8844; _25664 = _26162, _25663++)
            {
                int _8859 = 8 * (_8847 + _25663);
                float4 _9068 = as_type<float4>(_1581._m0[_8859 + 3]);
                float4 _9112 = as_type<float4>(_1581._m0[_8859]);
                float4 _9118 = as_type<float4>(_1581._m0[_8859 + 1]);
                float4 _9124 = as_type<float4>(_1581._m0[_8859 + 2]);
                float3 _9086 = _9112.xyz;
                float _9090 = _9112.w;
                float3 _9093 = _9118.xyz;
                float _9097 = _9118.w;
                float3 _9100 = _9124.xyz;
                float _9104 = _9124.w;
                float3 _9106 = float3(dot(_9086, in.m_3867) + _9090, dot(_9093, in.m_3867) + _9097, dot(_9100, in.m_3867) + _9104);
                float3 _8868 = _9068.xyz;
                float _8870 = _9068.w;
                float _26125;
                do
                {
                    float3 _9136 = _8868 - abs(_9106);
                    float _9144 = fast::min(_9136.x, fast::min(_9136.y, _9136.z));
                    if (_9144 <= 0.0)
                    {
                        _26125 = 0.0;
                        break;
                    }
                    if (_8870 <= 0.0)
                    {
                        _26125 = 1.0;
                        break;
                    }
                    float _9156 = fast::min(_9144 / _8870, 1.0);
                    _26125 = (_9156 * _9156) * (3.0 - (2.0 * _9156));
                    break;
                } while(false);
                if (_26125 <= 0.0)
                {
                    _26162 = _25664;
                    continue;
                }
                float3 _8879 = as_type<float4>(_1581._m0[_8859 + 4]).xyz;
                float4 _9177 = as_type<float4>(_1581._m0[_8859 + 5]);
                int _9183 = int(((device uint*)&_1581._m0[_8859 + 6])[0u]);
                float _9193 = dot(_9086, _24934);
                float _9199 = dot(_9093, _24934);
                float _9205 = dot(_9100, _24934);
                float3 _9206 = float3(_9193, _9199, _9205);
                float3 _8899 = (in.m_3867 + (_24934 * _9177.x)) + (_4595 * _9177.y);
                float3 _8918 = fast::clamp((((float3(dot(_9086, _8899) + _9090, dot(_9093, _8899) + _9097, dot(_9100, _8899) + _9104) + _8868) / fast::max(_8868 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8879) - float3(0.5), float3(0.0), _8879 - float3(1.0));
                int3 _8920 = int3(_8879);
                int3 _8927 = min(int3(_8918), max((_8920 - int3(2)), int3(0)));
                float3 _8931 = _8918 - float3(_8927);
                float _9286 = 0.48860299587249755859375 * _9199;
                float _9289 = 0.48860299587249755859375 * _9205;
                float _9292 = 0.48860299587249755859375 * _9193;
                float _9297 = 1.09254801273345947265625 * _9193;
                float _9300 = _9297 * _9199;
                float _9306 = (1.09254801273345947265625 * _9199) * _9205;
                float _9314 = 0.3153919875621795654296875 * (((3.0 * _9205) * _9205) - 1.0);
                float _9320 = _9297 * _9205;
                float _9334 = 0.546274006366729736328125 * ((_9193 * _9193) - (_9199 * _9199));
                int3 _9353 = _8920 - int3(1);
                int3 _9354 = min(_8927, _9353);
                int _9359 = _8920.x;
                int _9363 = _8920.y;
                int _9371 = _9183 + ((_9354.x + (_9359 * (_9354.y + (_9363 * _9354.z)))) * 4);
                float3 _9374 = float3(1.0) - _8931;
                float3 _9392 = (((((float3(_9354) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _9402 = dot(_9392 * rsqrt(fast::max(dot(_9392, _9392), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                float _9405 = _9374.x;
                float _9407 = _9374.y;
                float _9408 = _9405 * _9407;
                float _9410 = _9374.z;
                int _9434 = _9371 + 3;
                float _9420 = ((_9408 * _9410) * ((0.25 * (_9402 * _9402)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9434])[1u])).y > 0.5);
                int _9464 = _9371 + 1;
                int _9468 = _9371 + 2;
                float2 _9480 = float2(as_type<half2>(_1581._m0[_9371].y));
                float2 _9489 = float2(as_type<half2>(_1581._m0[_9464].x));
                float2 _9498 = float2(as_type<half2>(_1581._m0[_9464].w));
                float2 _9507 = float2(as_type<half2>(_1581._m0[_9468].z));
                float3 _9595 = (((((((float3(float2(as_type<half2>(_1581._m0[_9371].x)), _9480.x) * 0.2820949852466583251953125) + (float3(_9480.y, float2(as_type<half2>(_1581._m0[_9371].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_9371].w)), _9489.x) * _9289)) + (float3(_9489.y, float2(as_type<half2>(_1581._m0[_9464].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_9464].z)), _9498.x) * _9300)) + (float3(_9498.y, float2(as_type<half2>(_1581._m0[_9468].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_9468].y)), _9507.x) * _9314)) + (float3(_9507.y, float2(as_type<half2>(_1581._m0[_9468].w))) * _9320);
                int3 _9623 = min((_8927 + int3(1, 0, 0)), _9353);
                int _9640 = _9183 + ((_9623.x + (_9359 * (_9623.y + (_9363 * _9623.z)))) * 4);
                float3 _9661 = (((((float3(_9623) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _9671 = dot(_9661 * rsqrt(fast::max(dot(_9661, _9661), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                float _9677 = _8931.x * _9407;
                int _9703 = _9640 + 3;
                float _9689 = ((_9677 * _9410) * ((0.25 * (_9671 * _9671)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9703])[1u])).y > 0.5);
                int _9733 = _9640 + 1;
                int _9737 = _9640 + 2;
                float2 _9749 = float2(as_type<half2>(_1581._m0[_9640].y));
                float2 _9758 = float2(as_type<half2>(_1581._m0[_9733].x));
                float2 _9767 = float2(as_type<half2>(_1581._m0[_9733].w));
                float2 _9776 = float2(as_type<half2>(_1581._m0[_9737].z));
                float3 _9864 = (((((((float3(float2(as_type<half2>(_1581._m0[_9640].x)), _9749.x) * 0.2820949852466583251953125) + (float3(_9749.y, float2(as_type<half2>(_1581._m0[_9640].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_9640].w)), _9758.x) * _9289)) + (float3(_9758.y, float2(as_type<half2>(_1581._m0[_9733].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_9733].z)), _9767.x) * _9300)) + (float3(_9767.y, float2(as_type<half2>(_1581._m0[_9737].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_9737].y)), _9776.x) * _9314)) + (float3(_9776.y, float2(as_type<half2>(_1581._m0[_9737].w))) * _9320);
                int3 _9892 = min((_8927 + int3(0, 1, 0)), _9353);
                int _9909 = _9183 + ((_9892.x + (_9359 * (_9892.y + (_9363 * _9892.z)))) * 4);
                float3 _9930 = (((((float3(_9892) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _9940 = dot(_9930 * rsqrt(fast::max(dot(_9930, _9930), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                float _9946 = _9405 * _8931.y;
                int _9972 = _9909 + 3;
                float _9958 = ((_9946 * _9410) * ((0.25 * (_9940 * _9940)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9972])[1u])).y > 0.5);
                int _10002 = _9909 + 1;
                int _10006 = _9909 + 2;
                float2 _10018 = float2(as_type<half2>(_1581._m0[_9909].y));
                float2 _10027 = float2(as_type<half2>(_1581._m0[_10002].x));
                float2 _10036 = float2(as_type<half2>(_1581._m0[_10002].w));
                float2 _10045 = float2(as_type<half2>(_1581._m0[_10006].z));
                float3 _10133 = (((((((float3(float2(as_type<half2>(_1581._m0[_9909].x)), _10018.x) * 0.2820949852466583251953125) + (float3(_10018.y, float2(as_type<half2>(_1581._m0[_9909].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_9909].w)), _10027.x) * _9289)) + (float3(_10027.y, float2(as_type<half2>(_1581._m0[_10002].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_10002].z)), _10036.x) * _9300)) + (float3(_10036.y, float2(as_type<half2>(_1581._m0[_10006].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_10006].y)), _10045.x) * _9314)) + (float3(_10045.y, float2(as_type<half2>(_1581._m0[_10006].w))) * _9320);
                int3 _10161 = min((_8927 + int3(1, 1, 0)), _9353);
                int _10178 = _9183 + ((_10161.x + (_9359 * (_10161.y + (_9363 * _10161.z)))) * 4);
                float3 _10199 = (((((float3(_10161) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _10209 = dot(_10199 * rsqrt(fast::max(dot(_10199, _10199), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                float _10215 = _8931.x * _8931.y;
                int _10241 = _10178 + 3;
                float _10227 = ((_10215 * _9410) * ((0.25 * (_10209 * _10209)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10241])[1u])).y > 0.5);
                int _10271 = _10178 + 1;
                int _10275 = _10178 + 2;
                float2 _10287 = float2(as_type<half2>(_1581._m0[_10178].y));
                float2 _10296 = float2(as_type<half2>(_1581._m0[_10271].x));
                float2 _10305 = float2(as_type<half2>(_1581._m0[_10271].w));
                float2 _10314 = float2(as_type<half2>(_1581._m0[_10275].z));
                float3 _10402 = (((((((float3(float2(as_type<half2>(_1581._m0[_10178].x)), _10287.x) * 0.2820949852466583251953125) + (float3(_10287.y, float2(as_type<half2>(_1581._m0[_10178].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_10178].w)), _10296.x) * _9289)) + (float3(_10296.y, float2(as_type<half2>(_1581._m0[_10271].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_10271].z)), _10305.x) * _9300)) + (float3(_10305.y, float2(as_type<half2>(_1581._m0[_10275].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_10275].y)), _10314.x) * _9314)) + (float3(_10314.y, float2(as_type<half2>(_1581._m0[_10275].w))) * _9320);
                int3 _10430 = min((_8927 + int3(0, 0, 1)), _9353);
                int _10447 = _9183 + ((_10430.x + (_9359 * (_10430.y + (_9363 * _10430.z)))) * 4);
                float3 _10468 = (((((float3(_10430) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _10478 = dot(_10468 * rsqrt(fast::max(dot(_10468, _10468), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                int _10510 = _10447 + 3;
                float _10496 = ((_9408 * _8931.z) * ((0.25 * (_10478 * _10478)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10510])[1u])).y > 0.5);
                int _10540 = _10447 + 1;
                int _10544 = _10447 + 2;
                float2 _10556 = float2(as_type<half2>(_1581._m0[_10447].y));
                float2 _10565 = float2(as_type<half2>(_1581._m0[_10540].x));
                float2 _10574 = float2(as_type<half2>(_1581._m0[_10540].w));
                float2 _10583 = float2(as_type<half2>(_1581._m0[_10544].z));
                float3 _10671 = (((((((float3(float2(as_type<half2>(_1581._m0[_10447].x)), _10556.x) * 0.2820949852466583251953125) + (float3(_10556.y, float2(as_type<half2>(_1581._m0[_10447].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_10447].w)), _10565.x) * _9289)) + (float3(_10565.y, float2(as_type<half2>(_1581._m0[_10540].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_10540].z)), _10574.x) * _9300)) + (float3(_10574.y, float2(as_type<half2>(_1581._m0[_10544].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_10544].y)), _10583.x) * _9314)) + (float3(_10583.y, float2(as_type<half2>(_1581._m0[_10544].w))) * _9320);
                float4 _8998 = (((float4((_9595 + (float3(float2(as_type<half2>(_1581._m0[_9434].x)), float2(as_type<half2>(_1581._m0[_9434].y)).x) * _9334)) * _9420, _9420) + float4((_9864 + (float3(float2(as_type<half2>(_1581._m0[_9703].x)), float2(as_type<half2>(_1581._m0[_9703].y)).x) * _9334)) * _9689, _9689)) + float4((_10133 + (float3(float2(as_type<half2>(_1581._m0[_9972].x)), float2(as_type<half2>(_1581._m0[_9972].y)).x) * _9334)) * _9958, _9958)) + float4((_10402 + (float3(float2(as_type<half2>(_1581._m0[_10241].x)), float2(as_type<half2>(_1581._m0[_10241].y)).x) * _9334)) * _10227, _10227)) + float4((_10671 + (float3(float2(as_type<half2>(_1581._m0[_10510].x)), float2(as_type<half2>(_1581._m0[_10510].y)).x) * _9334)) * _10496, _10496);
                int3 _10699 = min((_8927 + int3(1, 0, 1)), _9353);
                int _10716 = _9183 + ((_10699.x + (_9359 * (_10699.y + (_9363 * _10699.z)))) * 4);
                float3 _10737 = (((((float3(_10699) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _10747 = dot(_10737 * rsqrt(fast::max(dot(_10737, _10737), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                int _10779 = _10716 + 3;
                float _10765 = ((_9677 * _8931.z) * ((0.25 * (_10747 * _10747)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10779])[1u])).y > 0.5);
                int _10809 = _10716 + 1;
                int _10813 = _10716 + 2;
                float2 _10825 = float2(as_type<half2>(_1581._m0[_10716].y));
                float2 _10834 = float2(as_type<half2>(_1581._m0[_10809].x));
                float2 _10843 = float2(as_type<half2>(_1581._m0[_10809].w));
                float2 _10852 = float2(as_type<half2>(_1581._m0[_10813].z));
                float3 _10940 = (((((((float3(float2(as_type<half2>(_1581._m0[_10716].x)), _10825.x) * 0.2820949852466583251953125) + (float3(_10825.y, float2(as_type<half2>(_1581._m0[_10716].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_10716].w)), _10834.x) * _9289)) + (float3(_10834.y, float2(as_type<half2>(_1581._m0[_10809].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_10809].z)), _10843.x) * _9300)) + (float3(_10843.y, float2(as_type<half2>(_1581._m0[_10813].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_10813].y)), _10852.x) * _9314)) + (float3(_10852.y, float2(as_type<half2>(_1581._m0[_10813].w))) * _9320);
                int3 _10968 = min((_8927 + int3(0, 1, 1)), _9353);
                int _10985 = _9183 + ((_10968.x + (_9359 * (_10968.y + (_9363 * _10968.z)))) * 4);
                float3 _11006 = (((((float3(_10968) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _11016 = dot(_11006 * rsqrt(fast::max(dot(_11006, _11006), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                int _11048 = _10985 + 3;
                float _11034 = ((_9946 * _8931.z) * ((0.25 * (_11016 * _11016)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11048])[1u])).y > 0.5);
                int _11078 = _10985 + 1;
                int _11082 = _10985 + 2;
                float2 _11094 = float2(as_type<half2>(_1581._m0[_10985].y));
                float2 _11103 = float2(as_type<half2>(_1581._m0[_11078].x));
                float2 _11112 = float2(as_type<half2>(_1581._m0[_11078].w));
                float2 _11121 = float2(as_type<half2>(_1581._m0[_11082].z));
                float3 _11209 = (((((((float3(float2(as_type<half2>(_1581._m0[_10985].x)), _11094.x) * 0.2820949852466583251953125) + (float3(_11094.y, float2(as_type<half2>(_1581._m0[_10985].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_10985].w)), _11103.x) * _9289)) + (float3(_11103.y, float2(as_type<half2>(_1581._m0[_11078].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_11078].z)), _11112.x) * _9300)) + (float3(_11112.y, float2(as_type<half2>(_1581._m0[_11082].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_11082].y)), _11121.x) * _9314)) + (float3(_11121.y, float2(as_type<half2>(_1581._m0[_11082].w))) * _9320);
                int3 _11237 = min((_8927 + int3(1)), _9353);
                int _11254 = _9183 + ((_11237.x + (_9359 * (_11237.y + (_9363 * _11237.z)))) * 4);
                float3 _11275 = (((((float3(_11237) + float3(0.5)) / _8879) * _8868) * 2.0) - _8868) - _9106;
                float _11285 = dot(_11275 * rsqrt(fast::max(dot(_11275, _11275), 1.0000000133514319600180897396058e-10)), _9206) + 1.0;
                int _11317 = _11254 + 3;
                float _11303 = ((_10215 * _8931.z) * ((0.25 * (_11285 * _11285)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11317])[1u])).y > 0.5);
                int _11347 = _11254 + 1;
                int _11351 = _11254 + 2;
                float2 _11363 = float2(as_type<half2>(_1581._m0[_11254].y));
                float2 _11372 = float2(as_type<half2>(_1581._m0[_11347].x));
                float2 _11381 = float2(as_type<half2>(_1581._m0[_11347].w));
                float2 _11390 = float2(as_type<half2>(_1581._m0[_11351].z));
                float3 _11478 = (((((((float3(float2(as_type<half2>(_1581._m0[_11254].x)), _11363.x) * 0.2820949852466583251953125) + (float3(_11363.y, float2(as_type<half2>(_1581._m0[_11254].z))) * _9286)) + (float3(float2(as_type<half2>(_1581._m0[_11254].w)), _11372.x) * _9289)) + (float3(_11372.y, float2(as_type<half2>(_1581._m0[_11347].y))) * _9292)) + (float3(float2(as_type<half2>(_1581._m0[_11347].z)), _11381.x) * _9300)) + (float3(_11381.y, float2(as_type<half2>(_1581._m0[_11351].x))) * _9306)) + (float3(float2(as_type<half2>(_1581._m0[_11351].y)), _11390.x) * _9314)) + (float3(_11390.y, float2(as_type<half2>(_1581._m0[_11351].w))) * _9320);
                float4 _9037 = ((_8998 + float4((_10940 + (float3(float2(as_type<half2>(_1581._m0[_10779].x)), float2(as_type<half2>(_1581._m0[_10779].y)).x) * _9334)) * _10765, _10765)) + float4((_11209 + (float3(float2(as_type<half2>(_1581._m0[_11048].x)), float2(as_type<half2>(_1581._m0[_11048].y)).x) * _9334)) * _11034, _11034)) + float4((_11478 + (float3(float2(as_type<half2>(_1581._m0[_11317].x)), float2(as_type<half2>(_1581._m0[_11317].y)).x) * _9334)) * _11303, _11303);
                float _9041 = _9037.w;
                float3 _26163;
                if (_9041 > 9.9999997473787516355514526367188e-06)
                {
                    _26163 = mix(_25664, (fast::max(_9037.xyz, float3(0.0)) / float3(_9041)) * _9177.z, float3(_26125));
                }
                else
                {
                    _26163 = _25664;
                }
                _26162 = _26163;
            }
            _25674 = _4759 + ((_24915 * (_25664 - _25658)) * _25089);
        }
        else
        {
            _25674 = _4759;
        }
        float3 _25673;
        if (_346._m13.w > 0.5)
        {
            float2 _11516 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _11544 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _11516.y) * _346._m13.x) + _11516.x);
            uint _11546 = _11544 >> uint(2);
            uint _11548 = _11544 & 3u;
            uint _11552 = _3995._m0[_11546][_11548] & 65535u;
            uint _11554 = _3995._m0[_11546][_11548] >> uint(16);
            float3 _25675;
            _25675 = _25674;
            float3 _4876;
            spvUnsafeArray<float2, 3> _12111;
            spvUnsafeArray<float2, 3> _12112;
            spvUnsafeArray<float2, 3> _12467;
            spvUnsafeArray<float2, 3> _12468;
            for (uint _25671 = _11552; _25671 < (_11552 + _11554); _25675 = _4876, _25671++)
            {
                uint _11560 = _25671 / 3u;
                uint _11573 = (_4016._m0[_11560 >> uint(2)][_11560 & 3u] >> ((_25671 - (_11560 * 3u)) * 10u)) & 1023u;
                float3 _11590 = _3860._m0[_11573].xyz - in.m_3867;
                float _11593 = dot(_11590, _11590);
                float _11597 = _11593 * _3860._m0[_11573].w;
                float _11602 = fast::clamp(1.0 - (_11597 * _11597), 0.0, 1.0);
                float3 _11607 = _11590 * rsqrt(fast::max(_11593, 9.9999999392252902907785028219223e-09));
                float _11625 = fast::clamp((dot(-_11607, _3902._m0[_11573].xyz) * _3894._m0[_11573].w) + _3902._m0[_11573].w, 0.0, 1.0);
                float3 _11638 = _3894._m0[_11573].xyz * ((((_11602 * _11602) * _11625) * _11625) / fast::max(_11593, 9.9999997473787516355514526367188e-05));
                float3 _26082;
                if (_4611)
                {
                    float _26019;
                    do
                    {
                        uint _11676 = uint(_346._m21.z);
                        if (_11573 < _11676)
                        {
                            float _11698 = _346._m26[_11573].z * fast::max((_346._m15[_11573] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _11722 = _346._m15[_11573] * float4((in.m_3867 + (_4606 * (_11698 * _346._m25.x))) + (_11607 * (_11698 * _346._m25.y)), 1.0);
                            float _11724 = _11722.w;
                            if (_11724 <= 0.0)
                            {
                                _26019 = 1.0;
                                break;
                            }
                            float3 _11733 = _11722.xyz / float3(_11724);
                            float _11735 = _11733.x;
                            bool _11736 = _11735 < 0.0;
                            bool _11743;
                            if (!_11736)
                            {
                                _11743 = _11735 > 1.0;
                            }
                            else
                            {
                                _11743 = _11736;
                            }
                            bool _11750;
                            if (!_11743)
                            {
                                _11750 = _11733.y < 0.0;
                            }
                            else
                            {
                                _11750 = _11743;
                            }
                            bool _11757;
                            if (!_11750)
                            {
                                _11757 = _11733.y > 1.0;
                            }
                            else
                            {
                                _11757 = _11750;
                            }
                            bool _11764;
                            if (!_11757)
                            {
                                _11764 = _11733.z > 1.0;
                            }
                            else
                            {
                                _11764 = _11757;
                            }
                            if (_11764)
                            {
                                _26019 = 1.0;
                                break;
                            }
                            float _11770 = _11733.z;
                            float2 _11943 = _346._m26[_11573].xy + (_11733.xy * _346._m23.zw);
                            float2 _11956 = _346._m22.xy * 0.5;
                            float4 _11969 = float4(_346._m26[_11573].xy + _11956, (_346._m26[_11573].xy + _346._m23.zw) - _11956);
                            float _26017;
                            do
                            {
                                int _11986 = int(_346._m25.z);
                                if (_11986 > 0)
                                {
                                    float2 _12020 = _346._m22.xy * _346._m25.w;
                                    float _12022 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12030 = 1.0 / float(_11986);
                                    float _26015;
                                    float _26016;
                                    float2 _26018;
                                    _26018 = float2(cos(_12022), sin(_12022));
                                    _26016 = 0.0;
                                    _26015 = 0.0;
                                    for (int _26014 = 0; _26014 < _11986; )
                                    {
                                        float _12041 = (float(_26014) + 0.5) * _12030;
                                        float2 _12045 = _26018 * sqrt(_12041);
                                        float _12048 = 1.0 - (0.5 * _12041);
                                        _26018 = float2((_26018.x * (-0.7373688220977783203125)) - (_26018.y * 0.675490319728851318359375), (_26018.x * 0.675490319728851318359375) + (_26018.y * (-0.7373688220977783203125)));
                                        _26016 += _12048;
                                        _26015 += (_12048 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_11943 + (_12045 * _12020), _11969.xy, _11969.zw), _11770).xy, _11770));
                                        _26014++;
                                        continue;
                                    }
                                    _26017 = _26015 / _26016;
                                    break;
                                }
                                float _26013;
                                do
                                {
                                    int _12127 = int(_346._m22.z);
                                    if (_12127 <= 0)
                                    {
                                        float2 _12137 = fast::clamp(_11943, _11969.xy, _11969.zw);
                                        _26013 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_12137, _11770).xy, _11770);
                                        break;
                                    }
                                    float2 _12150 = (_11943 / _346._m22.xy) + float2(0.5);
                                    float2 _12151 = floor(_12150);
                                    float2 _12156 = _12150 - _12151;
                                    float2 _12159 = _12151 - float2(0.5);
                                    bool _12163 = _12127 == 1;
                                    if (_12163)
                                    {
                                        float2 _12166 = _12156 * 2.0;
                                        _12111[0] = float2(3.0) - _12166;
                                        _12111[1] = float2(1.0) + _12166;
                                        _12112[0] = ((float2(2.0) - _12156) / _12111[0]) - float2(1.0);
                                        _12112[1] = (_12156 / _12111[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12193 = _12156 * 3.0;
                                        _12111[0] = float2(4.0) - _12193;
                                        _12111[1] = float2(7.0);
                                        _12111[2] = float2(1.0) + _12193;
                                        _12112[0] = ((float2(3.0) - (_12156 * 2.0)) / _12111[0]) - float2(2.0);
                                        _12112[1] = (float2(3.0) + _12156) / _12111[1];
                                        _12112[2] = (_12156 / _12111[2]) + float2(2.0);
                                    }
                                    int _26310 = _12163 ? 2 : 3;
                                    int _26003;
                                    float _26006;
                                    _26006 = 0.0;
                                    _26003 = 0;
                                    float _26012;
                                    for (; _26003 < _26310; _26006 = _26012, _26003++)
                                    {
                                        _26012 = _26006;
                                        for (int _26009 = 0; _26009 < _26310; )
                                        {
                                            _26012 += ((_12111[_26009].x * _12111[_26003].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12159 + float2(_12112[_26009].x, _12112[_26003].y)), _11969.xy, _11969.zw), _11770).xy, _11770));
                                            _26009++;
                                            continue;
                                        }
                                    }
                                    _26013 = _26006 * (_12163 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26017 = _26013;
                                break;
                            } while(false);
                            _26019 = _26017;
                            break;
                        }
                        uint _11782 = _11573 - _11676;
                        if (_11782 >= uint(_346._m21.w))
                        {
                            _26019 = 1.0;
                            break;
                        }
                        float _11803 = _346._m27[_11782].w * length(in.m_3867 - _346._m27[_11782].xyz);
                        float3 _11821 = ((in.m_3867 + (_4606 * (_11803 * _346._m25.x))) + (_11607 * (_11803 * _346._m25.y))) - _346._m27[_11782].xyz;
                        float3 _11823 = abs(_11821);
                        float _11825 = _11823.x;
                        float _11827 = _11823.y;
                        bool _11828 = _11825 >= _11827;
                        bool _11836;
                        if (_11828)
                        {
                            _11836 = _11825 >= _11823.z;
                        }
                        else
                        {
                            _11836 = _11828;
                        }
                        float _25983;
                        int _25985;
                        if (_11836)
                        {
                            _25985 = (_11821.x > 0.0) ? 0 : 1;
                            _25983 = _11825;
                        }
                        else
                        {
                            float _11848 = _11823.z;
                            bool _11849 = _11827 >= _11848;
                            int _25986;
                            if (_11849)
                            {
                                _25986 = (_11821.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25986 = (_11821.z > 0.0) ? 4 : 5;
                            }
                            _25985 = _25986;
                            _25983 = _11849 ? _11827 : _11848;
                        }
                        if (_25983 <= 0.0)
                        {
                            _26019 = 1.0;
                            break;
                        }
                        float2 _11886 = float2(dot(_11821, _1258[_25985]), dot(_11821, _1267[_25985])) / float2(_25983 * _346._m24.z);
                        float _11893 = _346._m28[_11782].z + (_346._m28[_11782].w / _25983);
                        if (_11893 > 1.0)
                        {
                            _26019 = 1.0;
                            break;
                        }
                        float2 _11911 = _346._m28[_11782].xy + (float2(float(spvSMod(_25985, 3)), float(_25985 / 3)) * _346._m24.xy);
                        float2 _12299 = _11911 + (float2(0.5 + (0.5 * _11886.x), 0.5 - (0.5 * _11886.y)) * _346._m24.xy);
                        float2 _12312 = _346._m22.xy * 0.5;
                        float4 _12325 = float4(_11911 + _12312, (_11911 + _346._m24.xy) - _12312);
                        float _26001;
                        do
                        {
                            int _12342 = int(_346._m25.z);
                            if (_12342 > 0)
                            {
                                float2 _12376 = _346._m22.xy * _346._m25.w;
                                float _12378 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12386 = 1.0 / float(_12342);
                                float _25999;
                                float _26000;
                                float2 _26002;
                                _26002 = float2(cos(_12378), sin(_12378));
                                _26000 = 0.0;
                                _25999 = 0.0;
                                for (int _25998 = 0; _25998 < _12342; )
                                {
                                    float _12397 = (float(_25998) + 0.5) * _12386;
                                    float2 _12401 = _26002 * sqrt(_12397);
                                    float _12404 = 1.0 - (0.5 * _12397);
                                    _26002 = float2((_26002.x * (-0.7373688220977783203125)) - (_26002.y * 0.675490319728851318359375), (_26002.x * 0.675490319728851318359375) + (_26002.y * (-0.7373688220977783203125)));
                                    _26000 += _12404;
                                    _25999 += (_12404 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12299 + (_12401 * _12376), _12325.xy, _12325.zw), _11893).xy, _11893));
                                    _25998++;
                                    continue;
                                }
                                _26001 = _25999 / _26000;
                                break;
                            }
                            float _25997;
                            do
                            {
                                int _12483 = int(_346._m22.z);
                                if (_12483 <= 0)
                                {
                                    _25997 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12299, _12325.xy, _12325.zw), _11893).xy, _11893);
                                    break;
                                }
                                float2 _12506 = (_12299 / _346._m22.xy) + float2(0.5);
                                float2 _12507 = floor(_12506);
                                float2 _12512 = _12506 - _12507;
                                float2 _12515 = _12507 - float2(0.5);
                                bool _12519 = _12483 == 1;
                                if (_12519)
                                {
                                    float2 _12522 = _12512 * 2.0;
                                    _12467[0] = float2(3.0) - _12522;
                                    _12467[1] = float2(1.0) + _12522;
                                    _12468[0] = ((float2(2.0) - _12512) / _12467[0]) - float2(1.0);
                                    _12468[1] = (_12512 / _12467[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12549 = _12512 * 3.0;
                                    _12467[0] = float2(4.0) - _12549;
                                    _12467[1] = float2(7.0);
                                    _12467[2] = float2(1.0) + _12549;
                                    _12468[0] = ((float2(3.0) - (_12512 * 2.0)) / _12467[0]) - float2(2.0);
                                    _12468[1] = (float2(3.0) + _12512) / _12467[1];
                                    _12468[2] = (_12512 / _12467[2]) + float2(2.0);
                                }
                                int _26313 = _12519 ? 2 : 3;
                                int _25987;
                                float _25990;
                                _25990 = 0.0;
                                _25987 = 0;
                                float _25996;
                                for (; _25987 < _26313; _25990 = _25996, _25987++)
                                {
                                    _25996 = _25990;
                                    for (int _25993 = 0; _25993 < _26313; )
                                    {
                                        _25996 += ((_12467[_25993].x * _12467[_25987].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12515 + float2(_12468[_25993].x, _12468[_25987].y)), _12325.xy, _12325.zw), _11893).xy, _11893));
                                        _25993++;
                                        continue;
                                    }
                                }
                                _25997 = _25990 * (_12519 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26001 = _25997;
                            break;
                        } while(false);
                        _26019 = _26001;
                        break;
                    } while(false);
                    _26082 = _11638 * _26019;
                }
                else
                {
                    _26082 = _11638;
                }
                float _4847 = dot(_24934, _11607);
                _4876 = _25675 + (((_24915 * fast::max(_4847, 0.0)) * _26082) + (_26082 * ((powr(fast::max(dot(_24934, fast::normalize(_11607 + _4595)), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4847))));
            }
            _25673 = _25675;
        }
        else
        {
            _25673 = _25674;
        }
        _25672 = _25673;
    }
    else
    {
        float4 _24775;
        if (_4251)
        {
            float4 _24759;
            if (_24008.x > 0.0)
            {
                _24759 = _4674.sample(_2833, _24027, gradient2d(_24046.xy, _24046.zw)) * _24008.x;
            }
            else
            {
                _24759 = float4(0.0);
            }
            float4 _24773;
            if (_24008.y > 0.0)
            {
                _24773 = _24759 + (_4674.sample(_2833, _24071, gradient2d(_24091.xy, _24091.zw)) * _24008.y);
            }
            else
            {
                _24773 = _24759;
            }
            float4 _24774;
            if (_24008.z > 0.0)
            {
                _24774 = _24773 + (_4674.sample(_2833, _24118, gradient2d(_24140.xy, _24140.zw)) * _24008.z);
            }
            else
            {
                _24774 = _24773;
            }
            _24775 = _24774;
        }
        else
        {
            _24775 = _4674.sample(_2833, _4247);
        }
        float _4903 = fast::clamp((_3176._m4.x * _24775.z) * in.m_4899.y, 0.0, 1.0);
        float _4914 = fast::clamp((_3176._m4.y * _24775.y) * in.m_4899.x, 0.04500000178813934326171875, 1.0);
        float _24906;
        float _24924;
        if (_24792 > 0.0)
        {
            _24924 = mix(_4903, _24857.y, _24792);
            _24906 = mix(_4914, fast::max(_24857.x, 0.04500000178813934326171875), _24792);
        }
        else
        {
            _24924 = _4903;
            _24906 = _4914;
        }
        float _4933 = _24906 * _24906;
        float3 _4938 = _24915 * (1.0 - _24924);
        float3 _4944 = mix(float3(0.039999999105930328369140625), _24915, float3(_24924));
        bool _4948 = _24160 > 0.0;
        float3 _24971;
        if (_4948)
        {
            float3 _4953 = dfdx(in.m_3867);
            float3 _4955 = dfdy(in.m_3867);
            float3 _4956 = cross(_4953, _4955);
            float3 _24972;
            if (dot(_4956, _4956) > 9.9999996826552253889678874634872e-21)
            {
                _24972 = fast::normalize((fast::normalize(_4956) * ((dot(_4956, _4595) < 0.0) ? (-1.0) : 1.0)) + (_24934 - _4360));
            }
            else
            {
                _24972 = _24934;
            }
            _24971 = _24972;
        }
        else
        {
            _24971 = _24934;
        }
        float _4982 = fast::max(dot(_24971, _4595), 9.9999997473787516355514526367188e-05);
        float _4991 = dot(_24971, _4588);
        float _4992 = fast::clamp(_4991, 0.0, 1.0);
        float _4997 = fast::clamp(dot(_24971, _4600), 0.0, 1.0);
        float _5002 = fast::clamp(dot(_4595, _4600), 0.0, 1.0);
        float _24975;
        float _24976;
        if (_4948)
        {
            _24976 = fast::max(_4982, 0.5);
            _24975 = fast::max(_5002, 0.5);
        }
        else
        {
            _24976 = _4982;
            _24975 = _5002;
        }
        float3 _12712 = float3(1.0) - _4944;
        float3 _12715 = _4944 + (_12712 * powr(1.0 - _24975, 5.0));
        float _12722 = _4933 * _4933;
        float _12727 = _12722 - 1.0;
        float _12729 = ((_4997 * _4997) * _12727) + 1.0;
        float _12749 = 1.0 - _12722;
        float _12753 = sqrt(((_24976 * _24976) * _12749) + _12722);
        float3 _5048 = (((((float3(1.0) - _12715) * _4938) * fast::clamp(dot(_24934, _4588), 0.0, 1.0)) + (((_12715 * ((_12722 / ((3.1415927410125732421875 * _12729) * _12729)) * (0.5 / fast::max((_4992 * _12753) + (_24976 * sqrt(((_4992 * _4992) * _12749) + _12722)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4992)) * _4637) * _24987;
        float3 _25103;
        if (_4948)
        {
            _25103 = _5048 + (((((_4938 * _4637) * _24987) * _24160) * fast::clamp(-_4991, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4595, _4588), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25103 = _5048;
        }
        bool _5083 = _346._m29.x > 0.5;
        float3 _25025;
        float2 _25049;
        float3 _25061;
        if (_5083)
        {
            float4 _12786 = _2932.sample(_2934, (((float2(_24976, _24906) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _12845 = (_346._m29.z * _24934.x) - (_346._m29.w * _24934.z);
            float _12858 = (_346._m29.w * _24934.x) + (_346._m29.z * _24934.z);
            float _12876 = 1.09254801273345947265625 * _12845;
            spvUnsafeArray<float, 9> _22251 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24934.y, 0.48860299587249755859375 * _12858, 0.48860299587249755859375 * _12845, _12876 * _24934.y, (1.09254801273345947265625 * _24934.y) * _12858, 0.3153919875621795654296875 * (((3.0 * _12858) * _12858) - 1.0), _12876 * _12858, 0.546274006366729736328125 * ((_12845 * _12845) - (_24934.y * _24934.y)) });
            spvUnsafeArray<float, 9> _12790 = _22251;
            float3 _25007;
            _25007 = float3(0.0);
            for (int _25006 = 0; _25006 < 9; )
            {
                _25007 += (_2831.read(uint2((int2(496, 256) + int2(_25006, 0))), 0).xyz * _12790[_25006]);
                _25006++;
                continue;
            }
            float3 _5100 = reflect(-_4595, _24971);
            float _12971 = _5100.x;
            float _12976 = _5100.z;
            float2 _13008 = float2((precise::atan2((_346._m29.z * _12971) - (_346._m29.w * _12976), -((_346._m29.w * _12971) + (_346._m29.z * _12976))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5100.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _12940 = _24906 * 5.0;
            int _12943 = min(int(_12940), 4);
            float2 _13029 = (_13008 * float2(_2888[_12943].zw)) - float2(0.5);
            float2 _13031 = floor(_13029);
            float2 _13034 = _13029 - _13031;
            int _13037 = int(_13031.x);
            int _13040 = int(_13031.y);
            int _25010;
            if (_13037 < 0)
            {
                _25010 = _13037 + _2888[_12943].z;
            }
            else
            {
                _25010 = _13037;
            }
            int _25011;
            if (_25010 >= _2888[_12943].z)
            {
                _25011 = _25010 - _2888[_12943].z;
            }
            else
            {
                _25011 = _25010;
            }
            int _13060 = _25011 + 1;
            int _26314 = (_13060 == _2888[_12943].z) ? 0 : _13060;
            int _13075 = min((_13040 + 1), (_2888[_12943].w - 1));
            int _13077 = max(_13040, 0);
            float3 _13130 = float3(_13034.x);
            int _12950 = _12943 + 1;
            float2 _13162 = (_13008 * float2(_2888[_12950].zw)) - float2(0.5);
            float2 _13164 = floor(_13162);
            float2 _13167 = _13162 - _13164;
            int _13170 = int(_13164.x);
            int _13173 = int(_13164.y);
            int _25017;
            if (_13170 < 0)
            {
                _25017 = _13170 + _2888[_12950].z;
            }
            else
            {
                _25017 = _13170;
            }
            int _25018;
            if (_25017 >= _2888[_12950].z)
            {
                _25018 = _25017 - _2888[_12950].z;
            }
            else
            {
                _25018 = _25017;
            }
            int _13193 = _25018 + 1;
            int _26315 = (_13193 == _2888[_12950].z) ? 0 : _13193;
            int _13208 = min((_13173 + 1), (_2888[_12950].w - 1));
            int _13210 = max(_13173, 0);
            float3 _13263 = float3(_13167.x);
            float3 _12965 = mix(mix(mix(_2831.read(uint2((_2888[_12943].xy + int2(_25011, _13077))), 0).xyz, _2831.read(uint2((_2888[_12943].xy + int2(_26314, _13077))), 0).xyz, _13130), mix(_2831.read(uint2((_2888[_12943].xy + int2(_25011, _13075))), 0).xyz, _2831.read(uint2((_2888[_12943].xy + int2(_26314, _13075))), 0).xyz, _13130), float3(_13034.y)), mix(mix(_2831.read(uint2((_2888[_12950].xy + int2(_25018, _13210))), 0).xyz, _2831.read(uint2((_2888[_12950].xy + int2(_26315, _13210))), 0).xyz, _13263), mix(_2831.read(uint2((_2888[_12950].xy + int2(_25018, _13208))), 0).xyz, _2831.read(uint2((_2888[_12950].xy + int2(_26315, _13208))), 0).xyz, _13263), float3(_13167.y)), float3(_12940 - float(_12943))) * _346._m29.y;
            _25061 = fast::max(_25007, float3(0.0)) * _346._m29.y;
            _25049 = _12786.xy;
            _25025 = _12965;
        }
        else
        {
            float4 _13281 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _24906) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13283 = _13281.x;
            float3 _13318 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24934.y * 0.5) + 0.5)) * _346._m8.w;
            _25061 = _13318;
            _25049 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13283 * _13283, exp2((-9.27999973297119140625) * _24976)) * _13283) + _13281.y)) + _13281.zw;
            _25025 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4595, _24971).y * 0.5) + 0.5)) * _346._m8.w, _13318, float3(_24906));
        }
        bool _5132;
        if (_4641)
        {
            _5132 = _346._m33.z > 0.5;
        }
        else
        {
            _5132 = _4641;
        }
        float3 _25070;
        if (_5132)
        {
            float3 _25046;
            do
            {
                float _13397 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4606, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24906));
                if (_13397 <= 0.0)
                {
                    _25046 = _25025;
                    break;
                }
                float4 _13422 = _346._m30 * float4(in.m_3867 + ((_24934 - (_346._m31.xyz * dot(_24934, _346._m31.xyz))) * _346._m32.w), 1.0);
                float2 _13435 = ((float2(_13422.x, -_13422.y) / float2(_13422.w)) * 0.5) + float2(0.5);
                float _13439 = _346._m32.z * _24906;
                float3 _25044;
                float _25045;
                _25045 = 0.0;
                _25044 = float3(0.0);
                for (int _25043 = 0; _25043 < 12; )
                {
                    float _13446 = float(_25043);
                    float _13454 = _13446 * 2.3999631404876708984375;
                    float2 _13466 = _13435 + (float2(cos(_13454) * _346._m33.y, sin(_13454)) * (sqrt((_13446 + 0.5) * 0.083333335816860198974609375) * _13439));
                    float2 _13471 = fast::min(_13466, float2(1.0) - _13466);
                    float _13477 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13471.x, _13471.y));
                    float4 _13485 = _4180.sample(_2833, fast::clamp(_13466, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13487 = _13485.xyz;
                    _25045 += (_13485.w * _13477);
                    _25044 += ((_13487 / (float3(1.0) - fast::min(_13487, float3(0.99500000476837158203125)))) * _13477);
                    _25043++;
                    continue;
                }
                _25046 = mix(_25025, (_25044 * float3(0.083333335816860198974609375)) + (_25025 * (1.0 - (_25045 * 0.083333335816860198974609375))), float3(_13397));
                break;
            } while(false);
            _25070 = _25046;
        }
        else
        {
            _25070 = _25025;
        }
        float3 _5152 = (_4944 * _25049.x) + float3(_25049.y);
        float3 _5157 = (float3(1.0) - _5152) * _4938;
        float3 _5168 = _25103 + (((_5157 * _25061) + (_5152 * _25070)) * _25089);
        float3 _25598;
        if ((_346._m34.x + _346._m34.y) > 0.5)
        {
            float3 _25111;
            if (_346._m34.y > 0.5)
            {
                int _13643 = int(_346._m34.y);
                int _13646 = int(_346._m34.x);
                float3 _25110;
                _25110 = _25061;
                float3 _26132;
                for (int _25109 = 0; _25109 < _13643; _25110 = _26132, _25109++)
                {
                    int _13658 = 8 * (_13646 + _25109);
                    float4 _13867 = as_type<float4>(_1581._m0[_13658 + 3]);
                    float4 _13911 = as_type<float4>(_1581._m0[_13658]);
                    float4 _13917 = as_type<float4>(_1581._m0[_13658 + 1]);
                    float4 _13923 = as_type<float4>(_1581._m0[_13658 + 2]);
                    float3 _13885 = _13911.xyz;
                    float _13889 = _13911.w;
                    float3 _13892 = _13917.xyz;
                    float _13896 = _13917.w;
                    float3 _13899 = _13923.xyz;
                    float _13903 = _13923.w;
                    float3 _13905 = float3(dot(_13885, in.m_3867) + _13889, dot(_13892, in.m_3867) + _13896, dot(_13899, in.m_3867) + _13903);
                    float3 _13667 = _13867.xyz;
                    float _13669 = _13867.w;
                    float _25640;
                    do
                    {
                        float3 _13935 = _13667 - abs(_13905);
                        float _13943 = fast::min(_13935.x, fast::min(_13935.y, _13935.z));
                        if (_13943 <= 0.0)
                        {
                            _25640 = 0.0;
                            break;
                        }
                        if (_13669 <= 0.0)
                        {
                            _25640 = 1.0;
                            break;
                        }
                        float _13955 = fast::min(_13943 / _13669, 1.0);
                        _25640 = (_13955 * _13955) * (3.0 - (2.0 * _13955));
                        break;
                    } while(false);
                    if (_25640 <= 0.0)
                    {
                        _26132 = _25110;
                        continue;
                    }
                    float3 _13678 = as_type<float4>(_1581._m0[_13658 + 4]).xyz;
                    float4 _13976 = as_type<float4>(_1581._m0[_13658 + 5]);
                    int _13982 = int(((device uint*)&_1581._m0[_13658 + 6])[0u]);
                    float _13992 = dot(_13885, _24934);
                    float _13998 = dot(_13892, _24934);
                    float _14004 = dot(_13899, _24934);
                    float3 _14005 = float3(_13992, _13998, _14004);
                    float3 _13698 = (in.m_3867 + (_24934 * _13976.x)) + (_4595 * _13976.y);
                    float3 _13717 = fast::clamp((((float3(dot(_13885, _13698) + _13889, dot(_13892, _13698) + _13896, dot(_13899, _13698) + _13903) + _13667) / fast::max(_13667 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _13678) - float3(0.5), float3(0.0), _13678 - float3(1.0));
                    int3 _13719 = int3(_13678);
                    int3 _13726 = min(int3(_13717), max((_13719 - int3(2)), int3(0)));
                    float3 _13730 = _13717 - float3(_13726);
                    float _14085 = 0.48860299587249755859375 * _13998;
                    float _14088 = 0.48860299587249755859375 * _14004;
                    float _14091 = 0.48860299587249755859375 * _13992;
                    float _14096 = 1.09254801273345947265625 * _13992;
                    float _14099 = _14096 * _13998;
                    float _14105 = (1.09254801273345947265625 * _13998) * _14004;
                    float _14113 = 0.3153919875621795654296875 * (((3.0 * _14004) * _14004) - 1.0);
                    float _14119 = _14096 * _14004;
                    float _14133 = 0.546274006366729736328125 * ((_13992 * _13992) - (_13998 * _13998));
                    int3 _14152 = _13719 - int3(1);
                    int3 _14153 = min(_13726, _14152);
                    int _14158 = _13719.x;
                    int _14162 = _13719.y;
                    int _14170 = _13982 + ((_14153.x + (_14158 * (_14153.y + (_14162 * _14153.z)))) * 4);
                    float3 _14173 = float3(1.0) - _13730;
                    float3 _14191 = (((((float3(_14153) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _14201 = dot(_14191 * rsqrt(fast::max(dot(_14191, _14191), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    float _14204 = _14173.x;
                    float _14206 = _14173.y;
                    float _14207 = _14204 * _14206;
                    float _14209 = _14173.z;
                    int _14233 = _14170 + 3;
                    float _14219 = ((_14207 * _14209) * ((0.25 * (_14201 * _14201)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14233])[1u])).y > 0.5);
                    int _14263 = _14170 + 1;
                    int _14267 = _14170 + 2;
                    float2 _14279 = float2(as_type<half2>(_1581._m0[_14170].y));
                    float2 _14288 = float2(as_type<half2>(_1581._m0[_14263].x));
                    float2 _14297 = float2(as_type<half2>(_1581._m0[_14263].w));
                    float2 _14306 = float2(as_type<half2>(_1581._m0[_14267].z));
                    float3 _14394 = (((((((float3(float2(as_type<half2>(_1581._m0[_14170].x)), _14279.x) * 0.2820949852466583251953125) + (float3(_14279.y, float2(as_type<half2>(_1581._m0[_14170].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_14170].w)), _14288.x) * _14088)) + (float3(_14288.y, float2(as_type<half2>(_1581._m0[_14263].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_14263].z)), _14297.x) * _14099)) + (float3(_14297.y, float2(as_type<half2>(_1581._m0[_14267].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_14267].y)), _14306.x) * _14113)) + (float3(_14306.y, float2(as_type<half2>(_1581._m0[_14267].w))) * _14119);
                    int3 _14422 = min((_13726 + int3(1, 0, 0)), _14152);
                    int _14439 = _13982 + ((_14422.x + (_14158 * (_14422.y + (_14162 * _14422.z)))) * 4);
                    float3 _14460 = (((((float3(_14422) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _14470 = dot(_14460 * rsqrt(fast::max(dot(_14460, _14460), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    float _14476 = _13730.x * _14206;
                    int _14502 = _14439 + 3;
                    float _14488 = ((_14476 * _14209) * ((0.25 * (_14470 * _14470)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14502])[1u])).y > 0.5);
                    int _14532 = _14439 + 1;
                    int _14536 = _14439 + 2;
                    float2 _14548 = float2(as_type<half2>(_1581._m0[_14439].y));
                    float2 _14557 = float2(as_type<half2>(_1581._m0[_14532].x));
                    float2 _14566 = float2(as_type<half2>(_1581._m0[_14532].w));
                    float2 _14575 = float2(as_type<half2>(_1581._m0[_14536].z));
                    float3 _14663 = (((((((float3(float2(as_type<half2>(_1581._m0[_14439].x)), _14548.x) * 0.2820949852466583251953125) + (float3(_14548.y, float2(as_type<half2>(_1581._m0[_14439].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_14439].w)), _14557.x) * _14088)) + (float3(_14557.y, float2(as_type<half2>(_1581._m0[_14532].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_14532].z)), _14566.x) * _14099)) + (float3(_14566.y, float2(as_type<half2>(_1581._m0[_14536].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_14536].y)), _14575.x) * _14113)) + (float3(_14575.y, float2(as_type<half2>(_1581._m0[_14536].w))) * _14119);
                    int3 _14691 = min((_13726 + int3(0, 1, 0)), _14152);
                    int _14708 = _13982 + ((_14691.x + (_14158 * (_14691.y + (_14162 * _14691.z)))) * 4);
                    float3 _14729 = (((((float3(_14691) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _14739 = dot(_14729 * rsqrt(fast::max(dot(_14729, _14729), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    float _14745 = _14204 * _13730.y;
                    int _14771 = _14708 + 3;
                    float _14757 = ((_14745 * _14209) * ((0.25 * (_14739 * _14739)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14771])[1u])).y > 0.5);
                    int _14801 = _14708 + 1;
                    int _14805 = _14708 + 2;
                    float2 _14817 = float2(as_type<half2>(_1581._m0[_14708].y));
                    float2 _14826 = float2(as_type<half2>(_1581._m0[_14801].x));
                    float2 _14835 = float2(as_type<half2>(_1581._m0[_14801].w));
                    float2 _14844 = float2(as_type<half2>(_1581._m0[_14805].z));
                    float3 _14932 = (((((((float3(float2(as_type<half2>(_1581._m0[_14708].x)), _14817.x) * 0.2820949852466583251953125) + (float3(_14817.y, float2(as_type<half2>(_1581._m0[_14708].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_14708].w)), _14826.x) * _14088)) + (float3(_14826.y, float2(as_type<half2>(_1581._m0[_14801].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_14801].z)), _14835.x) * _14099)) + (float3(_14835.y, float2(as_type<half2>(_1581._m0[_14805].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_14805].y)), _14844.x) * _14113)) + (float3(_14844.y, float2(as_type<half2>(_1581._m0[_14805].w))) * _14119);
                    int3 _14960 = min((_13726 + int3(1, 1, 0)), _14152);
                    int _14977 = _13982 + ((_14960.x + (_14158 * (_14960.y + (_14162 * _14960.z)))) * 4);
                    float3 _14998 = (((((float3(_14960) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _15008 = dot(_14998 * rsqrt(fast::max(dot(_14998, _14998), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    float _15014 = _13730.x * _13730.y;
                    int _15040 = _14977 + 3;
                    float _15026 = ((_15014 * _14209) * ((0.25 * (_15008 * _15008)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15040])[1u])).y > 0.5);
                    int _15070 = _14977 + 1;
                    int _15074 = _14977 + 2;
                    float2 _15086 = float2(as_type<half2>(_1581._m0[_14977].y));
                    float2 _15095 = float2(as_type<half2>(_1581._m0[_15070].x));
                    float2 _15104 = float2(as_type<half2>(_1581._m0[_15070].w));
                    float2 _15113 = float2(as_type<half2>(_1581._m0[_15074].z));
                    float3 _15201 = (((((((float3(float2(as_type<half2>(_1581._m0[_14977].x)), _15086.x) * 0.2820949852466583251953125) + (float3(_15086.y, float2(as_type<half2>(_1581._m0[_14977].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_14977].w)), _15095.x) * _14088)) + (float3(_15095.y, float2(as_type<half2>(_1581._m0[_15070].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_15070].z)), _15104.x) * _14099)) + (float3(_15104.y, float2(as_type<half2>(_1581._m0[_15074].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_15074].y)), _15113.x) * _14113)) + (float3(_15113.y, float2(as_type<half2>(_1581._m0[_15074].w))) * _14119);
                    int3 _15229 = min((_13726 + int3(0, 0, 1)), _14152);
                    int _15246 = _13982 + ((_15229.x + (_14158 * (_15229.y + (_14162 * _15229.z)))) * 4);
                    float3 _15267 = (((((float3(_15229) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _15277 = dot(_15267 * rsqrt(fast::max(dot(_15267, _15267), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    int _15309 = _15246 + 3;
                    float _15295 = ((_14207 * _13730.z) * ((0.25 * (_15277 * _15277)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15309])[1u])).y > 0.5);
                    int _15339 = _15246 + 1;
                    int _15343 = _15246 + 2;
                    float2 _15355 = float2(as_type<half2>(_1581._m0[_15246].y));
                    float2 _15364 = float2(as_type<half2>(_1581._m0[_15339].x));
                    float2 _15373 = float2(as_type<half2>(_1581._m0[_15339].w));
                    float2 _15382 = float2(as_type<half2>(_1581._m0[_15343].z));
                    float3 _15470 = (((((((float3(float2(as_type<half2>(_1581._m0[_15246].x)), _15355.x) * 0.2820949852466583251953125) + (float3(_15355.y, float2(as_type<half2>(_1581._m0[_15246].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_15246].w)), _15364.x) * _14088)) + (float3(_15364.y, float2(as_type<half2>(_1581._m0[_15339].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_15339].z)), _15373.x) * _14099)) + (float3(_15373.y, float2(as_type<half2>(_1581._m0[_15343].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_15343].y)), _15382.x) * _14113)) + (float3(_15382.y, float2(as_type<half2>(_1581._m0[_15343].w))) * _14119);
                    float4 _13797 = (((float4((_14394 + (float3(float2(as_type<half2>(_1581._m0[_14233].x)), float2(as_type<half2>(_1581._m0[_14233].y)).x) * _14133)) * _14219, _14219) + float4((_14663 + (float3(float2(as_type<half2>(_1581._m0[_14502].x)), float2(as_type<half2>(_1581._m0[_14502].y)).x) * _14133)) * _14488, _14488)) + float4((_14932 + (float3(float2(as_type<half2>(_1581._m0[_14771].x)), float2(as_type<half2>(_1581._m0[_14771].y)).x) * _14133)) * _14757, _14757)) + float4((_15201 + (float3(float2(as_type<half2>(_1581._m0[_15040].x)), float2(as_type<half2>(_1581._m0[_15040].y)).x) * _14133)) * _15026, _15026)) + float4((_15470 + (float3(float2(as_type<half2>(_1581._m0[_15309].x)), float2(as_type<half2>(_1581._m0[_15309].y)).x) * _14133)) * _15295, _15295);
                    int3 _15498 = min((_13726 + int3(1, 0, 1)), _14152);
                    int _15515 = _13982 + ((_15498.x + (_14158 * (_15498.y + (_14162 * _15498.z)))) * 4);
                    float3 _15536 = (((((float3(_15498) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _15546 = dot(_15536 * rsqrt(fast::max(dot(_15536, _15536), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    int _15578 = _15515 + 3;
                    float _15564 = ((_14476 * _13730.z) * ((0.25 * (_15546 * _15546)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15578])[1u])).y > 0.5);
                    int _15608 = _15515 + 1;
                    int _15612 = _15515 + 2;
                    float2 _15624 = float2(as_type<half2>(_1581._m0[_15515].y));
                    float2 _15633 = float2(as_type<half2>(_1581._m0[_15608].x));
                    float2 _15642 = float2(as_type<half2>(_1581._m0[_15608].w));
                    float2 _15651 = float2(as_type<half2>(_1581._m0[_15612].z));
                    float3 _15739 = (((((((float3(float2(as_type<half2>(_1581._m0[_15515].x)), _15624.x) * 0.2820949852466583251953125) + (float3(_15624.y, float2(as_type<half2>(_1581._m0[_15515].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_15515].w)), _15633.x) * _14088)) + (float3(_15633.y, float2(as_type<half2>(_1581._m0[_15608].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_15608].z)), _15642.x) * _14099)) + (float3(_15642.y, float2(as_type<half2>(_1581._m0[_15612].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_15612].y)), _15651.x) * _14113)) + (float3(_15651.y, float2(as_type<half2>(_1581._m0[_15612].w))) * _14119);
                    int3 _15767 = min((_13726 + int3(0, 1, 1)), _14152);
                    int _15784 = _13982 + ((_15767.x + (_14158 * (_15767.y + (_14162 * _15767.z)))) * 4);
                    float3 _15805 = (((((float3(_15767) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _15815 = dot(_15805 * rsqrt(fast::max(dot(_15805, _15805), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    int _15847 = _15784 + 3;
                    float _15833 = ((_14745 * _13730.z) * ((0.25 * (_15815 * _15815)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15847])[1u])).y > 0.5);
                    int _15877 = _15784 + 1;
                    int _15881 = _15784 + 2;
                    float2 _15893 = float2(as_type<half2>(_1581._m0[_15784].y));
                    float2 _15902 = float2(as_type<half2>(_1581._m0[_15877].x));
                    float2 _15911 = float2(as_type<half2>(_1581._m0[_15877].w));
                    float2 _15920 = float2(as_type<half2>(_1581._m0[_15881].z));
                    float3 _16008 = (((((((float3(float2(as_type<half2>(_1581._m0[_15784].x)), _15893.x) * 0.2820949852466583251953125) + (float3(_15893.y, float2(as_type<half2>(_1581._m0[_15784].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_15784].w)), _15902.x) * _14088)) + (float3(_15902.y, float2(as_type<half2>(_1581._m0[_15877].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_15877].z)), _15911.x) * _14099)) + (float3(_15911.y, float2(as_type<half2>(_1581._m0[_15881].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_15881].y)), _15920.x) * _14113)) + (float3(_15920.y, float2(as_type<half2>(_1581._m0[_15881].w))) * _14119);
                    int3 _16036 = min((_13726 + int3(1)), _14152);
                    int _16053 = _13982 + ((_16036.x + (_14158 * (_16036.y + (_14162 * _16036.z)))) * 4);
                    float3 _16074 = (((((float3(_16036) + float3(0.5)) / _13678) * _13667) * 2.0) - _13667) - _13905;
                    float _16084 = dot(_16074 * rsqrt(fast::max(dot(_16074, _16074), 1.0000000133514319600180897396058e-10)), _14005) + 1.0;
                    int _16116 = _16053 + 3;
                    float _16102 = ((_15014 * _13730.z) * ((0.25 * (_16084 * _16084)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_16116])[1u])).y > 0.5);
                    int _16146 = _16053 + 1;
                    int _16150 = _16053 + 2;
                    float2 _16162 = float2(as_type<half2>(_1581._m0[_16053].y));
                    float2 _16171 = float2(as_type<half2>(_1581._m0[_16146].x));
                    float2 _16180 = float2(as_type<half2>(_1581._m0[_16146].w));
                    float2 _16189 = float2(as_type<half2>(_1581._m0[_16150].z));
                    float3 _16277 = (((((((float3(float2(as_type<half2>(_1581._m0[_16053].x)), _16162.x) * 0.2820949852466583251953125) + (float3(_16162.y, float2(as_type<half2>(_1581._m0[_16053].z))) * _14085)) + (float3(float2(as_type<half2>(_1581._m0[_16053].w)), _16171.x) * _14088)) + (float3(_16171.y, float2(as_type<half2>(_1581._m0[_16146].y))) * _14091)) + (float3(float2(as_type<half2>(_1581._m0[_16146].z)), _16180.x) * _14099)) + (float3(_16180.y, float2(as_type<half2>(_1581._m0[_16150].x))) * _14105)) + (float3(float2(as_type<half2>(_1581._m0[_16150].y)), _16189.x) * _14113)) + (float3(_16189.y, float2(as_type<half2>(_1581._m0[_16150].w))) * _14119);
                    float4 _13836 = ((_13797 + float4((_15739 + (float3(float2(as_type<half2>(_1581._m0[_15578].x)), float2(as_type<half2>(_1581._m0[_15578].y)).x) * _14133)) * _15564, _15564)) + float4((_16008 + (float3(float2(as_type<half2>(_1581._m0[_15847].x)), float2(as_type<half2>(_1581._m0[_15847].y)).x) * _14133)) * _15833, _15833)) + float4((_16277 + (float3(float2(as_type<half2>(_1581._m0[_16116].x)), float2(as_type<half2>(_1581._m0[_16116].y)).x) * _14133)) * _16102, _16102);
                    float _13840 = _13836.w;
                    float3 _26133;
                    if (_13840 > 9.9999997473787516355514526367188e-06)
                    {
                        _26133 = mix(_25110, (fast::max(_13836.xyz, float3(0.0)) / float3(_13840)) * _13976.z, float3(_25640));
                    }
                    else
                    {
                        _26133 = _25110;
                    }
                    _26132 = _26133;
                }
                _25111 = _25110;
            }
            else
            {
                _25111 = _25061;
            }
            float3 _25339;
            if (_346._m34.x > 0.5)
            {
                float3 _25148;
                if (_5083)
                {
                    float3 _5213 = reflect(-_4595, _24971);
                    float _16342 = _5213.x;
                    float _16347 = _5213.z;
                    float2 _16379 = float2((precise::atan2((_346._m29.z * _16342) - (_346._m29.w * _16347), -((_346._m29.w * _16342) + (_346._m29.z * _16347))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5213.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16311 = _24906 * 5.0;
                    int _16314 = min(int(_16311), 4);
                    float2 _16400 = (_16379 * float2(_2888[_16314].zw)) - float2(0.5);
                    float2 _16402 = floor(_16400);
                    float2 _16405 = _16400 - _16402;
                    int _16408 = int(_16402.x);
                    int _16411 = int(_16402.y);
                    int _25134;
                    if (_16408 < 0)
                    {
                        _25134 = _16408 + _2888[_16314].z;
                    }
                    else
                    {
                        _25134 = _16408;
                    }
                    int _25135;
                    if (_25134 >= _2888[_16314].z)
                    {
                        _25135 = _25134 - _2888[_16314].z;
                    }
                    else
                    {
                        _25135 = _25134;
                    }
                    int _16431 = _25135 + 1;
                    int _26316 = (_16431 == _2888[_16314].z) ? 0 : _16431;
                    int _16446 = min((_16411 + 1), (_2888[_16314].w - 1));
                    int _16448 = max(_16411, 0);
                    float3 _16501 = float3(_16405.x);
                    int _16321 = _16314 + 1;
                    float2 _16533 = (_16379 * float2(_2888[_16321].zw)) - float2(0.5);
                    float2 _16535 = floor(_16533);
                    float2 _16538 = _16533 - _16535;
                    int _16541 = int(_16535.x);
                    int _16544 = int(_16535.y);
                    int _25141;
                    if (_16541 < 0)
                    {
                        _25141 = _16541 + _2888[_16321].z;
                    }
                    else
                    {
                        _25141 = _16541;
                    }
                    int _25142;
                    if (_25141 >= _2888[_16321].z)
                    {
                        _25142 = _25141 - _2888[_16321].z;
                    }
                    else
                    {
                        _25142 = _25141;
                    }
                    int _16564 = _25142 + 1;
                    int _26317 = (_16564 == _2888[_16321].z) ? 0 : _16564;
                    int _16579 = min((_16544 + 1), (_2888[_16321].w - 1));
                    int _16581 = max(_16544, 0);
                    float3 _16634 = float3(_16538.x);
                    float3 _16336 = mix(mix(mix(_2831.read(uint2((_2888[_16314].xy + int2(_25135, _16448))), 0).xyz, _2831.read(uint2((_2888[_16314].xy + int2(_26316, _16448))), 0).xyz, _16501), mix(_2831.read(uint2((_2888[_16314].xy + int2(_25135, _16446))), 0).xyz, _2831.read(uint2((_2888[_16314].xy + int2(_26316, _16446))), 0).xyz, _16501), float3(_16405.y)), mix(mix(_2831.read(uint2((_2888[_16321].xy + int2(_25142, _16581))), 0).xyz, _2831.read(uint2((_2888[_16321].xy + int2(_26317, _16581))), 0).xyz, _16634), mix(_2831.read(uint2((_2888[_16321].xy + int2(_25142, _16579))), 0).xyz, _2831.read(uint2((_2888[_16321].xy + int2(_26317, _16579))), 0).xyz, _16634), float3(_16538.y)), float3(_16311 - float(_16314))) * _346._m29.y;
                    _25148 = _16336;
                }
                else
                {
                    _25148 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4595, _24971).y * 0.5) + 0.5)) * _346._m8.w, _25061, float3(_24906));
                }
                float3 _5233 = reflect(-_4595, _24971);
                int _16700 = int(_346._m34.x);
                float _25164;
                float3 _25230;
                _25230 = float3(0.0);
                _25164 = 0.0;
                float _26146;
                float3 _26147;
                for (int _25163 = 0; _25163 < _16700; _25230 = _26147, _25164 = _26146, _25163++)
                {
                    if (_25164 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _16712 = _25163 * 8;
                    float4 _16827 = as_type<float4>(_1581._m0[_16712]);
                    float4 _16833 = as_type<float4>(_1581._m0[_16712 + 1]);
                    float4 _16839 = as_type<float4>(_1581._m0[_16712 + 2]);
                    float3 _16801 = _16827.xyz;
                    float3 _16808 = _16833.xyz;
                    float3 _16815 = _16839.xyz;
                    float3 _16821 = float3(dot(_16801, in.m_3867) + _16827.w, dot(_16808, in.m_3867) + _16833.w, dot(_16815, in.m_3867) + _16839.w);
                    float4 _16845 = as_type<float4>(_1581._m0[_16712 + 3]);
                    float _16723 = _16845.w;
                    float _25165;
                    do
                    {
                        float3 _16857 = _16845.xyz - abs(_16821);
                        float _16865 = fast::min(_16857.x, fast::min(_16857.y, _16857.z));
                        if (_16865 <= 0.0)
                        {
                            _25165 = 0.0;
                            break;
                        }
                        if (_16723 <= 0.0)
                        {
                            _25165 = 1.0;
                            break;
                        }
                        float _16877 = fast::min(_16865 / _16723, 1.0);
                        _25165 = (_16877 * _16877) * (3.0 - (2.0 * _16877));
                        break;
                    } while(false);
                    if (_25165 <= 0.0)
                    {
                        _26147 = _25230;
                        _26146 = _25164;
                        continue;
                    }
                    float4 _16892 = as_type<float4>(_1581._m0[_16712 + 4]);
                    float4 _16898 = as_type<float4>(_1581._m0[_16712 + 5]);
                    float3 _16921 = float3(dot(_16801, _5233), dot(_16808, _5233), dot(_16815, _5233));
                    float3 _25167;
                    if (_16892.w > 0.5)
                    {
                        float3 _16745 = _16892.xyz;
                        float3 _16951 = -_16745;
                        float3 _16953 = fast::clamp(_16821, _16951, _16745);
                        float3 _16963 = step(float3(9.9999999747524270787835121154785e-07), abs(_16921));
                        float3 _16973 = mix(float3(1000000015047466219876688855040.0), (mix(_16951, _16745, step(float3(0.0), _16921)) - _16953) / mix(float3(9.9999999747524270787835121154785e-07), _16921, _16963), _16963);
                        float3 _16989 = (_16953 + (_16921 * fast::max(fast::min(_16973.x, fast::min(_16973.y, _16973.z)), 0.0))) - _16898.xyz;
                        float3 _25166;
                        if (dot(_16989, _16989) > 9.9999999600419720025001879548654e-13)
                        {
                            _25166 = fast::normalize(_16989);
                        }
                        else
                        {
                            _25166 = _16921;
                        }
                        _25167 = _25166;
                    }
                    else
                    {
                        _25167 = _16921;
                    }
                    int _17006 = int(((device uint*)&_1581._m0[_16712 + 6])[0u]);
                    float2 _17056 = float2((precise::atan2(_25167.x, -_25167.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25167.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17022 = _24906 * 5.0;
                    int _17025 = min(int(_17022), 4);
                    int _17096 = _17006 + _1653[_17025].x;
                    float2 _17103 = (_17056 * float2(_1653[_17025].yz)) - float2(0.5);
                    float2 _17105 = floor(_17103);
                    float2 _17108 = _17103 - _17105;
                    int _17111 = int(_17105.x);
                    int _17114 = int(_17105.y);
                    int _25168;
                    if (_17111 < 0)
                    {
                        _25168 = _17111 + _1653[_17025].y;
                    }
                    else
                    {
                        _25168 = _17111;
                    }
                    int _25169;
                    if (_25168 >= _1653[_17025].y)
                    {
                        _25169 = _25168 - _1653[_17025].y;
                    }
                    else
                    {
                        _25169 = _25168;
                    }
                    int _17134 = _25169 + 1;
                    int _26318 = (_17134 == _1653[_17025].y) ? 0 : _17134;
                    int _17202 = _17096 + (max(_17114, 0) * _1653[_17025].y);
                    int _17204 = _17202 + _25169;
                    int _17206 = _17204 >> 1;
                    uint2 _25175;
                    if ((_17204 & 1) == 0)
                    {
                        _25175 = _1581._m0[_17206].xy;
                    }
                    else
                    {
                        _25175 = _1581._m0[_17206].zw;
                    }
                    int _17242 = _17202 + _26318;
                    int _17244 = _17242 >> 1;
                    uint2 _25177;
                    if ((_17242 & 1) == 0)
                    {
                        _25177 = _1581._m0[_17244].xy;
                    }
                    else
                    {
                        _25177 = _1581._m0[_17244].zw;
                    }
                    int _17278 = _17096 + (min((_17114 + 1), (_1653[_17025].z - 1)) * _1653[_17025].y);
                    int _17280 = _17278 + _25169;
                    int _17282 = _17280 >> 1;
                    uint2 _25180;
                    if ((_17280 & 1) == 0)
                    {
                        _25180 = _1581._m0[_17282].xy;
                    }
                    else
                    {
                        _25180 = _1581._m0[_17282].zw;
                    }
                    int _17318 = _17278 + _26318;
                    int _17320 = _17318 >> 1;
                    uint2 _25181;
                    if ((_17318 & 1) == 0)
                    {
                        _25181 = _1581._m0[_17320].xy;
                    }
                    else
                    {
                        _25181 = _1581._m0[_17320].zw;
                    }
                    float3 _17180 = float3(_17108.x);
                    int _17031 = _17025 + 1;
                    int _17383 = _17006 + _1653[_17031].x;
                    float2 _17390 = (_17056 * float2(_1653[_17031].yz)) - float2(0.5);
                    float2 _17392 = floor(_17390);
                    float2 _17395 = _17390 - _17392;
                    int _17398 = int(_17392.x);
                    int _17401 = int(_17392.y);
                    int _25182;
                    if (_17398 < 0)
                    {
                        _25182 = _17398 + _1653[_17031].y;
                    }
                    else
                    {
                        _25182 = _17398;
                    }
                    int _25183;
                    if (_25182 >= _1653[_17031].y)
                    {
                        _25183 = _25182 - _1653[_17031].y;
                    }
                    else
                    {
                        _25183 = _25182;
                    }
                    int _17421 = _25183 + 1;
                    int _26319 = (_17421 == _1653[_17031].y) ? 0 : _17421;
                    int _17489 = _17383 + (max(_17401, 0) * _1653[_17031].y);
                    int _17491 = _17489 + _25183;
                    int _17493 = _17491 >> 1;
                    uint2 _25189;
                    if ((_17491 & 1) == 0)
                    {
                        _25189 = _1581._m0[_17493].xy;
                    }
                    else
                    {
                        _25189 = _1581._m0[_17493].zw;
                    }
                    int _17529 = _17489 + _26319;
                    int _17531 = _17529 >> 1;
                    uint2 _25191;
                    if ((_17529 & 1) == 0)
                    {
                        _25191 = _1581._m0[_17531].xy;
                    }
                    else
                    {
                        _25191 = _1581._m0[_17531].zw;
                    }
                    int _17565 = _17383 + (min((_17401 + 1), (_1653[_17031].z - 1)) * _1653[_17031].y);
                    int _17567 = _17565 + _25183;
                    int _17569 = _17567 >> 1;
                    uint2 _25194;
                    if ((_17567 & 1) == 0)
                    {
                        _25194 = _1581._m0[_17569].xy;
                    }
                    else
                    {
                        _25194 = _1581._m0[_17569].zw;
                    }
                    int _17605 = _17565 + _26319;
                    int _17607 = _17605 >> 1;
                    uint2 _25195;
                    if ((_17605 & 1) == 0)
                    {
                        _25195 = _1581._m0[_17607].xy;
                    }
                    else
                    {
                        _25195 = _1581._m0[_17607].zw;
                    }
                    float3 _17467 = float3(_17395.x);
                    float3 _16761 = mix(mix(mix(float3(float2(as_type<half2>(_25175.x)), float2(as_type<half2>(_25175.y)).x), float3(float2(as_type<half2>(_25177.x)), float2(as_type<half2>(_25177.y)).x), _17180), mix(float3(float2(as_type<half2>(_25180.x)), float2(as_type<half2>(_25180.y)).x), float3(float2(as_type<half2>(_25181.x)), float2(as_type<half2>(_25181.y)).x), _17180), float3(_17108.y)), mix(mix(float3(float2(as_type<half2>(_25189.x)), float2(as_type<half2>(_25189.y)).x), float3(float2(as_type<half2>(_25191.x)), float2(as_type<half2>(_25191.y)).x), _17467), mix(float3(float2(as_type<half2>(_25194.x)), float2(as_type<half2>(_25194.y)).x), float3(float2(as_type<half2>(_25195.x)), float2(as_type<half2>(_25195.y)).x), _17467), float3(_17395.y)), float3(_17022 - float(_17025))) * _16898.w;
                    float _16765 = _25165 * (1.0 - _25164);
                    _26147 = _25230 + (_16761 * _16765);
                    _26146 = _25164 + _16765;
                }
                float3 _16783 = _25230 + (_25148 * (1.0 - _25164));
                bool _5250;
                if (_4641)
                {
                    _5250 = _346._m33.z > 0.5;
                }
                else
                {
                    _5250 = _4641;
                }
                float3 _25340;
                if (_5250)
                {
                    float3 _25306;
                    do
                    {
                        float _17692 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4606, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24906));
                        if (_17692 <= 0.0)
                        {
                            _25306 = _16783;
                            break;
                        }
                        float4 _17717 = _346._m30 * float4(in.m_3867 + ((_24934 - (_346._m31.xyz * dot(_24934, _346._m31.xyz))) * _346._m32.w), 1.0);
                        float2 _17730 = ((float2(_17717.x, -_17717.y) / float2(_17717.w)) * 0.5) + float2(0.5);
                        float _17734 = _346._m32.z * _24906;
                        float3 _25304;
                        float _25305;
                        _25305 = 0.0;
                        _25304 = float3(0.0);
                        for (int _25303 = 0; _25303 < 12; )
                        {
                            float _17741 = float(_25303);
                            float _17749 = _17741 * 2.3999631404876708984375;
                            float2 _17761 = _17730 + (float2(cos(_17749) * _346._m33.y, sin(_17749)) * (sqrt((_17741 + 0.5) * 0.083333335816860198974609375) * _17734));
                            float2 _17766 = fast::min(_17761, float2(1.0) - _17761);
                            float _17772 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_17766.x, _17766.y));
                            float4 _17780 = _4180.sample(_2833, fast::clamp(_17761, float2(0.0), float2(1.0)), level(0.0));
                            float3 _17782 = _17780.xyz;
                            _25305 += (_17780.w * _17772);
                            _25304 += ((_17782 / (float3(1.0) - fast::min(_17782, float3(0.99500000476837158203125)))) * _17772);
                            _25303++;
                            continue;
                        }
                        _25306 = mix(_16783, (_25304 * float3(0.083333335816860198974609375)) + (_16783 * (1.0 - (_25305 * 0.083333335816860198974609375))), float3(_17692));
                        break;
                    } while(false);
                    _25340 = _25306;
                }
                else
                {
                    _25340 = _16783;
                }
                _25339 = _25340;
            }
            else
            {
                _25339 = _25070;
            }
            _25598 = _5168 + (((_5157 * (_25111 - _25061)) + (_5152 * (_25339 - _25070))) * _25089);
        }
        else
        {
            _25598 = _5168;
        }
        float3 _25676;
        if (_346._m13.w > 0.5)
        {
            float2 _17846 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _17874 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _17846.y) * _346._m13.x) + _17846.x);
            uint _17876 = _17874 >> uint(2);
            uint _17878 = _17874 & 3u;
            uint _17882 = _3995._m0[_17876][_17878] & 65535u;
            uint _17884 = _3995._m0[_17876][_17878] >> uint(16);
            float3 _25597;
            _25597 = _25598;
            float3 _5379;
            spvUnsafeArray<float2, 3> _18441;
            spvUnsafeArray<float2, 3> _18442;
            spvUnsafeArray<float2, 3> _18797;
            spvUnsafeArray<float2, 3> _18798;
            for (uint _25441 = _17882; _25441 < (_17882 + _17884); _25597 = _5379, _25441++)
            {
                uint _17890 = _25441 / 3u;
                uint _17903 = (_4016._m0[_17890 >> uint(2)][_17890 & 3u] >> ((_25441 - (_17890 * 3u)) * 10u)) & 1023u;
                float3 _17920 = _3860._m0[_17903].xyz - in.m_3867;
                float _17923 = dot(_17920, _17920);
                float _17927 = _17923 * _3860._m0[_17903].w;
                float _17932 = fast::clamp(1.0 - (_17927 * _17927), 0.0, 1.0);
                float3 _17937 = _17920 * rsqrt(fast::max(_17923, 9.9999999392252902907785028219223e-09));
                float _17955 = fast::clamp((dot(-_17937, _3902._m0[_17903].xyz) * _3894._m0[_17903].w) + _3902._m0[_17903].w, 0.0, 1.0);
                float3 _17968 = _3894._m0[_17903].xyz * ((((_17932 * _17932) * _17955) * _17955) / fast::max(_17923, 9.9999997473787516355514526367188e-05));
                float3 _25595;
                if (_4611)
                {
                    float _25478;
                    do
                    {
                        uint _18006 = uint(_346._m21.z);
                        if (_17903 < _18006)
                        {
                            float _18028 = _346._m26[_17903].z * fast::max((_346._m15[_17903] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _18052 = _346._m15[_17903] * float4((in.m_3867 + (_4606 * (_18028 * _346._m25.x))) + (_17937 * (_18028 * _346._m25.y)), 1.0);
                            float _18054 = _18052.w;
                            if (_18054 <= 0.0)
                            {
                                _25478 = 1.0;
                                break;
                            }
                            float3 _18063 = _18052.xyz / float3(_18054);
                            float _18065 = _18063.x;
                            bool _18066 = _18065 < 0.0;
                            bool _18073;
                            if (!_18066)
                            {
                                _18073 = _18065 > 1.0;
                            }
                            else
                            {
                                _18073 = _18066;
                            }
                            bool _18080;
                            if (!_18073)
                            {
                                _18080 = _18063.y < 0.0;
                            }
                            else
                            {
                                _18080 = _18073;
                            }
                            bool _18087;
                            if (!_18080)
                            {
                                _18087 = _18063.y > 1.0;
                            }
                            else
                            {
                                _18087 = _18080;
                            }
                            bool _18094;
                            if (!_18087)
                            {
                                _18094 = _18063.z > 1.0;
                            }
                            else
                            {
                                _18094 = _18087;
                            }
                            if (_18094)
                            {
                                _25478 = 1.0;
                                break;
                            }
                            float _18100 = _18063.z;
                            float2 _18273 = _346._m26[_17903].xy + (_18063.xy * _346._m23.zw);
                            float2 _18286 = _346._m22.xy * 0.5;
                            float4 _18299 = float4(_346._m26[_17903].xy + _18286, (_346._m26[_17903].xy + _346._m23.zw) - _18286);
                            float _25476;
                            do
                            {
                                int _18316 = int(_346._m25.z);
                                if (_18316 > 0)
                                {
                                    float2 _18350 = _346._m22.xy * _346._m25.w;
                                    float _18352 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18360 = 1.0 / float(_18316);
                                    float _25474;
                                    float _25475;
                                    float2 _25477;
                                    _25477 = float2(cos(_18352), sin(_18352));
                                    _25475 = 0.0;
                                    _25474 = 0.0;
                                    for (int _25473 = 0; _25473 < _18316; )
                                    {
                                        float _18371 = (float(_25473) + 0.5) * _18360;
                                        float2 _18375 = _25477 * sqrt(_18371);
                                        float _18378 = 1.0 - (0.5 * _18371);
                                        _25477 = float2((_25477.x * (-0.7373688220977783203125)) - (_25477.y * 0.675490319728851318359375), (_25477.x * 0.675490319728851318359375) + (_25477.y * (-0.7373688220977783203125)));
                                        _25475 += _18378;
                                        _25474 += (_18378 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18273 + (_18375 * _18350), _18299.xy, _18299.zw), _18100).xy, _18100));
                                        _25473++;
                                        continue;
                                    }
                                    _25476 = _25474 / _25475;
                                    break;
                                }
                                float _25472;
                                do
                                {
                                    int _18457 = int(_346._m22.z);
                                    if (_18457 <= 0)
                                    {
                                        float2 _18467 = fast::clamp(_18273, _18299.xy, _18299.zw);
                                        _25472 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_18467, _18100).xy, _18100);
                                        break;
                                    }
                                    float2 _18480 = (_18273 / _346._m22.xy) + float2(0.5);
                                    float2 _18481 = floor(_18480);
                                    float2 _18486 = _18480 - _18481;
                                    float2 _18489 = _18481 - float2(0.5);
                                    bool _18493 = _18457 == 1;
                                    if (_18493)
                                    {
                                        float2 _18496 = _18486 * 2.0;
                                        _18441[0] = float2(3.0) - _18496;
                                        _18441[1] = float2(1.0) + _18496;
                                        _18442[0] = ((float2(2.0) - _18486) / _18441[0]) - float2(1.0);
                                        _18442[1] = (_18486 / _18441[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18523 = _18486 * 3.0;
                                        _18441[0] = float2(4.0) - _18523;
                                        _18441[1] = float2(7.0);
                                        _18441[2] = float2(1.0) + _18523;
                                        _18442[0] = ((float2(3.0) - (_18486 * 2.0)) / _18441[0]) - float2(2.0);
                                        _18442[1] = (float2(3.0) + _18486) / _18441[1];
                                        _18442[2] = (_18486 / _18441[2]) + float2(2.0);
                                    }
                                    int _26321 = _18493 ? 2 : 3;
                                    int _25462;
                                    float _25465;
                                    _25465 = 0.0;
                                    _25462 = 0;
                                    float _25471;
                                    for (; _25462 < _26321; _25465 = _25471, _25462++)
                                    {
                                        _25471 = _25465;
                                        for (int _25468 = 0; _25468 < _26321; )
                                        {
                                            _25471 += ((_18441[_25468].x * _18441[_25462].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18489 + float2(_18442[_25468].x, _18442[_25462].y)), _18299.xy, _18299.zw), _18100).xy, _18100));
                                            _25468++;
                                            continue;
                                        }
                                    }
                                    _25472 = _25465 * (_18493 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25476 = _25472;
                                break;
                            } while(false);
                            _25478 = _25476;
                            break;
                        }
                        uint _18112 = _17903 - _18006;
                        if (_18112 >= uint(_346._m21.w))
                        {
                            _25478 = 1.0;
                            break;
                        }
                        float _18133 = _346._m27[_18112].w * length(in.m_3867 - _346._m27[_18112].xyz);
                        float3 _18151 = ((in.m_3867 + (_4606 * (_18133 * _346._m25.x))) + (_17937 * (_18133 * _346._m25.y))) - _346._m27[_18112].xyz;
                        float3 _18153 = abs(_18151);
                        float _18155 = _18153.x;
                        float _18157 = _18153.y;
                        bool _18158 = _18155 >= _18157;
                        bool _18166;
                        if (_18158)
                        {
                            _18166 = _18155 >= _18153.z;
                        }
                        else
                        {
                            _18166 = _18158;
                        }
                        float _25442;
                        int _25444;
                        if (_18166)
                        {
                            _25444 = (_18151.x > 0.0) ? 0 : 1;
                            _25442 = _18155;
                        }
                        else
                        {
                            float _18178 = _18153.z;
                            bool _18179 = _18157 >= _18178;
                            int _25445;
                            if (_18179)
                            {
                                _25445 = (_18151.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25445 = (_18151.z > 0.0) ? 4 : 5;
                            }
                            _25444 = _25445;
                            _25442 = _18179 ? _18157 : _18178;
                        }
                        if (_25442 <= 0.0)
                        {
                            _25478 = 1.0;
                            break;
                        }
                        float2 _18216 = float2(dot(_18151, _1258[_25444]), dot(_18151, _1267[_25444])) / float2(_25442 * _346._m24.z);
                        float _18223 = _346._m28[_18112].z + (_346._m28[_18112].w / _25442);
                        if (_18223 > 1.0)
                        {
                            _25478 = 1.0;
                            break;
                        }
                        float2 _18241 = _346._m28[_18112].xy + (float2(float(spvSMod(_25444, 3)), float(_25444 / 3)) * _346._m24.xy);
                        float2 _18629 = _18241 + (float2(0.5 + (0.5 * _18216.x), 0.5 - (0.5 * _18216.y)) * _346._m24.xy);
                        float2 _18642 = _346._m22.xy * 0.5;
                        float4 _18655 = float4(_18241 + _18642, (_18241 + _346._m24.xy) - _18642);
                        float _25460;
                        do
                        {
                            int _18672 = int(_346._m25.z);
                            if (_18672 > 0)
                            {
                                float2 _18706 = _346._m22.xy * _346._m25.w;
                                float _18708 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _18716 = 1.0 / float(_18672);
                                float _25458;
                                float _25459;
                                float2 _25461;
                                _25461 = float2(cos(_18708), sin(_18708));
                                _25459 = 0.0;
                                _25458 = 0.0;
                                for (int _25457 = 0; _25457 < _18672; )
                                {
                                    float _18727 = (float(_25457) + 0.5) * _18716;
                                    float2 _18731 = _25461 * sqrt(_18727);
                                    float _18734 = 1.0 - (0.5 * _18727);
                                    _25461 = float2((_25461.x * (-0.7373688220977783203125)) - (_25461.y * 0.675490319728851318359375), (_25461.x * 0.675490319728851318359375) + (_25461.y * (-0.7373688220977783203125)));
                                    _25459 += _18734;
                                    _25458 += (_18734 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18629 + (_18731 * _18706), _18655.xy, _18655.zw), _18223).xy, _18223));
                                    _25457++;
                                    continue;
                                }
                                _25460 = _25458 / _25459;
                                break;
                            }
                            float _25456;
                            do
                            {
                                int _18813 = int(_346._m22.z);
                                if (_18813 <= 0)
                                {
                                    _25456 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18629, _18655.xy, _18655.zw), _18223).xy, _18223);
                                    break;
                                }
                                float2 _18836 = (_18629 / _346._m22.xy) + float2(0.5);
                                float2 _18837 = floor(_18836);
                                float2 _18842 = _18836 - _18837;
                                float2 _18845 = _18837 - float2(0.5);
                                bool _18849 = _18813 == 1;
                                if (_18849)
                                {
                                    float2 _18852 = _18842 * 2.0;
                                    _18797[0] = float2(3.0) - _18852;
                                    _18797[1] = float2(1.0) + _18852;
                                    _18798[0] = ((float2(2.0) - _18842) / _18797[0]) - float2(1.0);
                                    _18798[1] = (_18842 / _18797[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _18879 = _18842 * 3.0;
                                    _18797[0] = float2(4.0) - _18879;
                                    _18797[1] = float2(7.0);
                                    _18797[2] = float2(1.0) + _18879;
                                    _18798[0] = ((float2(3.0) - (_18842 * 2.0)) / _18797[0]) - float2(2.0);
                                    _18798[1] = (float2(3.0) + _18842) / _18797[1];
                                    _18798[2] = (_18842 / _18797[2]) + float2(2.0);
                                }
                                int _26324 = _18849 ? 2 : 3;
                                int _25446;
                                float _25449;
                                _25449 = 0.0;
                                _25446 = 0;
                                float _25455;
                                for (; _25446 < _26324; _25449 = _25455, _25446++)
                                {
                                    _25455 = _25449;
                                    for (int _25452 = 0; _25452 < _26324; )
                                    {
                                        _25455 += ((_18797[_25452].x * _18797[_25446].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18845 + float2(_18798[_25452].x, _18798[_25446].y)), _18655.xy, _18655.zw), _18223).xy, _18223));
                                        _25452++;
                                        continue;
                                    }
                                }
                                _25456 = _25449 * (_18849 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25460 = _25456;
                            break;
                        } while(false);
                        _25478 = _25460;
                        break;
                    } while(false);
                    _25595 = _17968 * _25478;
                }
                else
                {
                    _25595 = _17968;
                }
                float3 _5331 = fast::normalize(_17937 + _4595);
                float _5336 = fast::clamp(dot(_24934, _17937), 0.0, 1.0);
                float _5341 = fast::clamp(dot(_24934, _5331), 0.0, 1.0);
                float3 _18984 = _4944 + (_12712 * powr(1.0 - fast::clamp(dot(_4595, _5331), 0.0, 1.0), 5.0));
                float _18998 = ((_5341 * _5341) * _12727) + 1.0;
                _5379 = _25597 + (((((float3(1.0) - _18984) * _4938) + ((_18984 * ((_12722 / ((3.1415927410125732421875 * _18998) * _18998)) * (0.5 / fast::max((_5336 * _12753) + (_24976 * sqrt(((_5336 * _5336) * _12749) + _12722)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5336) * _25595);
            }
            _25676 = _25597;
        }
        else
        {
            _25676 = _25598;
        }
        _25672 = _25676;
    }
    float4 _5396 = _5391.sample(_2833, _4247);
    float _5417 = -length(_4594);
    float _25762;
    if (_346._m9.w != 0.0)
    {
        float _5441 = _346._m9.w * (in.m_3867 - _346._m6.xyz).y;
        float _25759;
        if (abs(_5441) < 9.9999997473787516355514526367188e-05)
        {
            _25759 = 1.0 - (0.5 * _5441);
        }
        else
        {
            _25759 = (1.0 - exp(fast::min(-_5441, 60.0))) / _5441;
        }
        _25762 = 1.0 - exp((_5417 * (_346._m7.w * exp(fast::min((-_346._m9.w) * (_346._m6.y - _346._m6.w), 30.0)))) * _25759);
    }
    else
    {
        _25762 = 1.0 - exp(_5417 * _346._m7.w);
    }
    float3 _25813;
    if (_346._m34.z > 0.5)
    {
        float3 _25773;
        if (_346._m29.x > 0.5)
        {
            float _19097 = (_346._m29.z * _24934.x) - (_346._m29.w * _24934.z);
            float _19110 = (_346._m29.w * _24934.x) + (_346._m29.z * _24934.z);
            float _19128 = 1.09254801273345947265625 * _19097;
            spvUnsafeArray<float, 9> _22113 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24934.y, 0.48860299587249755859375 * _19110, 0.48860299587249755859375 * _19097, _19128 * _24934.y, (1.09254801273345947265625 * _24934.y) * _19110, 0.3153919875621795654296875 * (((3.0 * _19110) * _19110) - 1.0), _19128 * _19110, 0.546274006366729736328125 * ((_19097 * _19097) - (_24934.y * _24934.y)) });
            spvUnsafeArray<float, 9> _19042 = _22113;
            float3 _25772;
            _25772 = float3(0.0);
            for (int _25771 = 0; _25771 < 9; )
            {
                _25772 += (_2831.read(uint2((int2(496, 256) + int2(_25771, 0))), 0).xyz * _19042[_25771]);
                _25771++;
                continue;
            }
            _25773 = fast::max(_25772, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25773 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24934.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _25778;
        if (_346._m34.y > 0.5)
        {
            int _19305 = int(_346._m34.y);
            int _19308 = int(_346._m34.x);
            float3 _25777;
            _25777 = _25773;
            float3 _26176;
            for (int _25776 = 0; _25776 < _19305; _25777 = _26176, _25776++)
            {
                int _19320 = 8 * (_19308 + _25776);
                float4 _19529 = as_type<float4>(_1581._m0[_19320 + 3]);
                float4 _19573 = as_type<float4>(_1581._m0[_19320]);
                float4 _19579 = as_type<float4>(_1581._m0[_19320 + 1]);
                float4 _19585 = as_type<float4>(_1581._m0[_19320 + 2]);
                float3 _19547 = _19573.xyz;
                float _19551 = _19573.w;
                float3 _19554 = _19579.xyz;
                float _19558 = _19579.w;
                float3 _19561 = _19585.xyz;
                float _19565 = _19585.w;
                float3 _19567 = float3(dot(_19547, in.m_3867) + _19551, dot(_19554, in.m_3867) + _19558, dot(_19561, in.m_3867) + _19565);
                float3 _19329 = _19529.xyz;
                float _19331 = _19529.w;
                float _25978;
                do
                {
                    float3 _19597 = _19329 - abs(_19567);
                    float _19605 = fast::min(_19597.x, fast::min(_19597.y, _19597.z));
                    if (_19605 <= 0.0)
                    {
                        _25978 = 0.0;
                        break;
                    }
                    if (_19331 <= 0.0)
                    {
                        _25978 = 1.0;
                        break;
                    }
                    float _19617 = fast::min(_19605 / _19331, 1.0);
                    _25978 = (_19617 * _19617) * (3.0 - (2.0 * _19617));
                    break;
                } while(false);
                if (_25978 <= 0.0)
                {
                    _26176 = _25777;
                    continue;
                }
                float3 _19340 = as_type<float4>(_1581._m0[_19320 + 4]).xyz;
                float4 _19638 = as_type<float4>(_1581._m0[_19320 + 5]);
                int _19644 = int(((device uint*)&_1581._m0[_19320 + 6])[0u]);
                float _19654 = dot(_19547, _24934);
                float _19660 = dot(_19554, _24934);
                float _19666 = dot(_19561, _24934);
                float3 _19667 = float3(_19654, _19660, _19666);
                float3 _19360 = (in.m_3867 + (_24934 * _19638.x)) + (_4595 * _19638.y);
                float3 _19379 = fast::clamp((((float3(dot(_19547, _19360) + _19551, dot(_19554, _19360) + _19558, dot(_19561, _19360) + _19565) + _19329) / fast::max(_19329 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19340) - float3(0.5), float3(0.0), _19340 - float3(1.0));
                int3 _19381 = int3(_19340);
                int3 _19388 = min(int3(_19379), max((_19381 - int3(2)), int3(0)));
                float3 _19392 = _19379 - float3(_19388);
                float _19747 = 0.48860299587249755859375 * _19660;
                float _19750 = 0.48860299587249755859375 * _19666;
                float _19753 = 0.48860299587249755859375 * _19654;
                float _19758 = 1.09254801273345947265625 * _19654;
                float _19761 = _19758 * _19660;
                float _19767 = (1.09254801273345947265625 * _19660) * _19666;
                float _19775 = 0.3153919875621795654296875 * (((3.0 * _19666) * _19666) - 1.0);
                float _19781 = _19758 * _19666;
                float _19795 = 0.546274006366729736328125 * ((_19654 * _19654) - (_19660 * _19660));
                int3 _19814 = _19381 - int3(1);
                int3 _19815 = min(_19388, _19814);
                int _19820 = _19381.x;
                int _19824 = _19381.y;
                int _19832 = _19644 + ((_19815.x + (_19820 * (_19815.y + (_19824 * _19815.z)))) * 4);
                float3 _19835 = float3(1.0) - _19392;
                float3 _19853 = (((((float3(_19815) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _19863 = dot(_19853 * rsqrt(fast::max(dot(_19853, _19853), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                float _19866 = _19835.x;
                float _19868 = _19835.y;
                float _19869 = _19866 * _19868;
                float _19871 = _19835.z;
                int _19895 = _19832 + 3;
                float _19881 = ((_19869 * _19871) * ((0.25 * (_19863 * _19863)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_19895])[1u])).y > 0.5);
                int _19925 = _19832 + 1;
                int _19929 = _19832 + 2;
                float2 _19941 = float2(as_type<half2>(_1581._m0[_19832].y));
                float2 _19950 = float2(as_type<half2>(_1581._m0[_19925].x));
                float2 _19959 = float2(as_type<half2>(_1581._m0[_19925].w));
                float2 _19968 = float2(as_type<half2>(_1581._m0[_19929].z));
                float3 _20056 = (((((((float3(float2(as_type<half2>(_1581._m0[_19832].x)), _19941.x) * 0.2820949852466583251953125) + (float3(_19941.y, float2(as_type<half2>(_1581._m0[_19832].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_19832].w)), _19950.x) * _19750)) + (float3(_19950.y, float2(as_type<half2>(_1581._m0[_19925].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_19925].z)), _19959.x) * _19761)) + (float3(_19959.y, float2(as_type<half2>(_1581._m0[_19929].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_19929].y)), _19968.x) * _19775)) + (float3(_19968.y, float2(as_type<half2>(_1581._m0[_19929].w))) * _19781);
                int3 _20084 = min((_19388 + int3(1, 0, 0)), _19814);
                int _20101 = _19644 + ((_20084.x + (_19820 * (_20084.y + (_19824 * _20084.z)))) * 4);
                float3 _20122 = (((((float3(_20084) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _20132 = dot(_20122 * rsqrt(fast::max(dot(_20122, _20122), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                float _20138 = _19392.x * _19868;
                int _20164 = _20101 + 3;
                float _20150 = ((_20138 * _19871) * ((0.25 * (_20132 * _20132)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20164])[1u])).y > 0.5);
                int _20194 = _20101 + 1;
                int _20198 = _20101 + 2;
                float2 _20210 = float2(as_type<half2>(_1581._m0[_20101].y));
                float2 _20219 = float2(as_type<half2>(_1581._m0[_20194].x));
                float2 _20228 = float2(as_type<half2>(_1581._m0[_20194].w));
                float2 _20237 = float2(as_type<half2>(_1581._m0[_20198].z));
                float3 _20325 = (((((((float3(float2(as_type<half2>(_1581._m0[_20101].x)), _20210.x) * 0.2820949852466583251953125) + (float3(_20210.y, float2(as_type<half2>(_1581._m0[_20101].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_20101].w)), _20219.x) * _19750)) + (float3(_20219.y, float2(as_type<half2>(_1581._m0[_20194].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_20194].z)), _20228.x) * _19761)) + (float3(_20228.y, float2(as_type<half2>(_1581._m0[_20198].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_20198].y)), _20237.x) * _19775)) + (float3(_20237.y, float2(as_type<half2>(_1581._m0[_20198].w))) * _19781);
                int3 _20353 = min((_19388 + int3(0, 1, 0)), _19814);
                int _20370 = _19644 + ((_20353.x + (_19820 * (_20353.y + (_19824 * _20353.z)))) * 4);
                float3 _20391 = (((((float3(_20353) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _20401 = dot(_20391 * rsqrt(fast::max(dot(_20391, _20391), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                float _20407 = _19866 * _19392.y;
                int _20433 = _20370 + 3;
                float _20419 = ((_20407 * _19871) * ((0.25 * (_20401 * _20401)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20433])[1u])).y > 0.5);
                int _20463 = _20370 + 1;
                int _20467 = _20370 + 2;
                float2 _20479 = float2(as_type<half2>(_1581._m0[_20370].y));
                float2 _20488 = float2(as_type<half2>(_1581._m0[_20463].x));
                float2 _20497 = float2(as_type<half2>(_1581._m0[_20463].w));
                float2 _20506 = float2(as_type<half2>(_1581._m0[_20467].z));
                float3 _20594 = (((((((float3(float2(as_type<half2>(_1581._m0[_20370].x)), _20479.x) * 0.2820949852466583251953125) + (float3(_20479.y, float2(as_type<half2>(_1581._m0[_20370].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_20370].w)), _20488.x) * _19750)) + (float3(_20488.y, float2(as_type<half2>(_1581._m0[_20463].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_20463].z)), _20497.x) * _19761)) + (float3(_20497.y, float2(as_type<half2>(_1581._m0[_20467].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_20467].y)), _20506.x) * _19775)) + (float3(_20506.y, float2(as_type<half2>(_1581._m0[_20467].w))) * _19781);
                int3 _20622 = min((_19388 + int3(1, 1, 0)), _19814);
                int _20639 = _19644 + ((_20622.x + (_19820 * (_20622.y + (_19824 * _20622.z)))) * 4);
                float3 _20660 = (((((float3(_20622) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _20670 = dot(_20660 * rsqrt(fast::max(dot(_20660, _20660), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                float _20676 = _19392.x * _19392.y;
                int _20702 = _20639 + 3;
                float _20688 = ((_20676 * _19871) * ((0.25 * (_20670 * _20670)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20702])[1u])).y > 0.5);
                int _20732 = _20639 + 1;
                int _20736 = _20639 + 2;
                float2 _20748 = float2(as_type<half2>(_1581._m0[_20639].y));
                float2 _20757 = float2(as_type<half2>(_1581._m0[_20732].x));
                float2 _20766 = float2(as_type<half2>(_1581._m0[_20732].w));
                float2 _20775 = float2(as_type<half2>(_1581._m0[_20736].z));
                float3 _20863 = (((((((float3(float2(as_type<half2>(_1581._m0[_20639].x)), _20748.x) * 0.2820949852466583251953125) + (float3(_20748.y, float2(as_type<half2>(_1581._m0[_20639].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_20639].w)), _20757.x) * _19750)) + (float3(_20757.y, float2(as_type<half2>(_1581._m0[_20732].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_20732].z)), _20766.x) * _19761)) + (float3(_20766.y, float2(as_type<half2>(_1581._m0[_20736].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_20736].y)), _20775.x) * _19775)) + (float3(_20775.y, float2(as_type<half2>(_1581._m0[_20736].w))) * _19781);
                int3 _20891 = min((_19388 + int3(0, 0, 1)), _19814);
                int _20908 = _19644 + ((_20891.x + (_19820 * (_20891.y + (_19824 * _20891.z)))) * 4);
                float3 _20929 = (((((float3(_20891) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _20939 = dot(_20929 * rsqrt(fast::max(dot(_20929, _20929), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                int _20971 = _20908 + 3;
                float _20957 = ((_19869 * _19392.z) * ((0.25 * (_20939 * _20939)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20971])[1u])).y > 0.5);
                int _21001 = _20908 + 1;
                int _21005 = _20908 + 2;
                float2 _21017 = float2(as_type<half2>(_1581._m0[_20908].y));
                float2 _21026 = float2(as_type<half2>(_1581._m0[_21001].x));
                float2 _21035 = float2(as_type<half2>(_1581._m0[_21001].w));
                float2 _21044 = float2(as_type<half2>(_1581._m0[_21005].z));
                float3 _21132 = (((((((float3(float2(as_type<half2>(_1581._m0[_20908].x)), _21017.x) * 0.2820949852466583251953125) + (float3(_21017.y, float2(as_type<half2>(_1581._m0[_20908].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_20908].w)), _21026.x) * _19750)) + (float3(_21026.y, float2(as_type<half2>(_1581._m0[_21001].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_21001].z)), _21035.x) * _19761)) + (float3(_21035.y, float2(as_type<half2>(_1581._m0[_21005].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_21005].y)), _21044.x) * _19775)) + (float3(_21044.y, float2(as_type<half2>(_1581._m0[_21005].w))) * _19781);
                float4 _19459 = (((float4((_20056 + (float3(float2(as_type<half2>(_1581._m0[_19895].x)), float2(as_type<half2>(_1581._m0[_19895].y)).x) * _19795)) * _19881, _19881) + float4((_20325 + (float3(float2(as_type<half2>(_1581._m0[_20164].x)), float2(as_type<half2>(_1581._m0[_20164].y)).x) * _19795)) * _20150, _20150)) + float4((_20594 + (float3(float2(as_type<half2>(_1581._m0[_20433].x)), float2(as_type<half2>(_1581._m0[_20433].y)).x) * _19795)) * _20419, _20419)) + float4((_20863 + (float3(float2(as_type<half2>(_1581._m0[_20702].x)), float2(as_type<half2>(_1581._m0[_20702].y)).x) * _19795)) * _20688, _20688)) + float4((_21132 + (float3(float2(as_type<half2>(_1581._m0[_20971].x)), float2(as_type<half2>(_1581._m0[_20971].y)).x) * _19795)) * _20957, _20957);
                int3 _21160 = min((_19388 + int3(1, 0, 1)), _19814);
                int _21177 = _19644 + ((_21160.x + (_19820 * (_21160.y + (_19824 * _21160.z)))) * 4);
                float3 _21198 = (((((float3(_21160) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _21208 = dot(_21198 * rsqrt(fast::max(dot(_21198, _21198), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                int _21240 = _21177 + 3;
                float _21226 = ((_20138 * _19392.z) * ((0.25 * (_21208 * _21208)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21240])[1u])).y > 0.5);
                int _21270 = _21177 + 1;
                int _21274 = _21177 + 2;
                float2 _21286 = float2(as_type<half2>(_1581._m0[_21177].y));
                float2 _21295 = float2(as_type<half2>(_1581._m0[_21270].x));
                float2 _21304 = float2(as_type<half2>(_1581._m0[_21270].w));
                float2 _21313 = float2(as_type<half2>(_1581._m0[_21274].z));
                float3 _21401 = (((((((float3(float2(as_type<half2>(_1581._m0[_21177].x)), _21286.x) * 0.2820949852466583251953125) + (float3(_21286.y, float2(as_type<half2>(_1581._m0[_21177].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_21177].w)), _21295.x) * _19750)) + (float3(_21295.y, float2(as_type<half2>(_1581._m0[_21270].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_21270].z)), _21304.x) * _19761)) + (float3(_21304.y, float2(as_type<half2>(_1581._m0[_21274].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_21274].y)), _21313.x) * _19775)) + (float3(_21313.y, float2(as_type<half2>(_1581._m0[_21274].w))) * _19781);
                int3 _21429 = min((_19388 + int3(0, 1, 1)), _19814);
                int _21446 = _19644 + ((_21429.x + (_19820 * (_21429.y + (_19824 * _21429.z)))) * 4);
                float3 _21467 = (((((float3(_21429) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _21477 = dot(_21467 * rsqrt(fast::max(dot(_21467, _21467), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                int _21509 = _21446 + 3;
                float _21495 = ((_20407 * _19392.z) * ((0.25 * (_21477 * _21477)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21509])[1u])).y > 0.5);
                int _21539 = _21446 + 1;
                int _21543 = _21446 + 2;
                float2 _21555 = float2(as_type<half2>(_1581._m0[_21446].y));
                float2 _21564 = float2(as_type<half2>(_1581._m0[_21539].x));
                float2 _21573 = float2(as_type<half2>(_1581._m0[_21539].w));
                float2 _21582 = float2(as_type<half2>(_1581._m0[_21543].z));
                float3 _21670 = (((((((float3(float2(as_type<half2>(_1581._m0[_21446].x)), _21555.x) * 0.2820949852466583251953125) + (float3(_21555.y, float2(as_type<half2>(_1581._m0[_21446].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_21446].w)), _21564.x) * _19750)) + (float3(_21564.y, float2(as_type<half2>(_1581._m0[_21539].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_21539].z)), _21573.x) * _19761)) + (float3(_21573.y, float2(as_type<half2>(_1581._m0[_21543].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_21543].y)), _21582.x) * _19775)) + (float3(_21582.y, float2(as_type<half2>(_1581._m0[_21543].w))) * _19781);
                int3 _21698 = min((_19388 + int3(1)), _19814);
                int _21715 = _19644 + ((_21698.x + (_19820 * (_21698.y + (_19824 * _21698.z)))) * 4);
                float3 _21736 = (((((float3(_21698) + float3(0.5)) / _19340) * _19329) * 2.0) - _19329) - _19567;
                float _21746 = dot(_21736 * rsqrt(fast::max(dot(_21736, _21736), 1.0000000133514319600180897396058e-10)), _19667) + 1.0;
                int _21778 = _21715 + 3;
                float _21764 = ((_20676 * _19392.z) * ((0.25 * (_21746 * _21746)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21778])[1u])).y > 0.5);
                int _21808 = _21715 + 1;
                int _21812 = _21715 + 2;
                float2 _21824 = float2(as_type<half2>(_1581._m0[_21715].y));
                float2 _21833 = float2(as_type<half2>(_1581._m0[_21808].x));
                float2 _21842 = float2(as_type<half2>(_1581._m0[_21808].w));
                float2 _21851 = float2(as_type<half2>(_1581._m0[_21812].z));
                float3 _21939 = (((((((float3(float2(as_type<half2>(_1581._m0[_21715].x)), _21824.x) * 0.2820949852466583251953125) + (float3(_21824.y, float2(as_type<half2>(_1581._m0[_21715].z))) * _19747)) + (float3(float2(as_type<half2>(_1581._m0[_21715].w)), _21833.x) * _19750)) + (float3(_21833.y, float2(as_type<half2>(_1581._m0[_21808].y))) * _19753)) + (float3(float2(as_type<half2>(_1581._m0[_21808].z)), _21842.x) * _19761)) + (float3(_21842.y, float2(as_type<half2>(_1581._m0[_21812].x))) * _19767)) + (float3(float2(as_type<half2>(_1581._m0[_21812].y)), _21851.x) * _19775)) + (float3(_21851.y, float2(as_type<half2>(_1581._m0[_21812].w))) * _19781);
                float4 _19498 = ((_19459 + float4((_21401 + (float3(float2(as_type<half2>(_1581._m0[_21240].x)), float2(as_type<half2>(_1581._m0[_21240].y)).x) * _19795)) * _21226, _21226)) + float4((_21670 + (float3(float2(as_type<half2>(_1581._m0[_21509].x)), float2(as_type<half2>(_1581._m0[_21509].y)).x) * _19795)) * _21495, _21495)) + float4((_21939 + (float3(float2(as_type<half2>(_1581._m0[_21778].x)), float2(as_type<half2>(_1581._m0[_21778].y)).x) * _19795)) * _21764, _21764);
                float _19502 = _19498.w;
                float3 _26177;
                if (_19502 > 9.9999997473787516355514526367188e-06)
                {
                    _26177 = mix(_25777, (fast::max(_19498.xyz, float3(0.0)) / float3(_19502)) * _19638.z, float3(_25978));
                }
                else
                {
                    _26177 = _25777;
                }
                _26176 = _26177;
            }
            _25778 = _25777;
        }
        else
        {
            _25778 = _25773;
        }
        _25813 = _25778 * _25089;
    }
    else
    {
        _25813 = mix(mix(_25672, _24915, float3(_3176._m1.y)) + (((_3176._m5.xyz * _5396.xyz) * (float3(1.0) + in.m_4608.yzw)) * in.m_4899.z), _346._m7.xyz, float3(_25762));
    }
    float3 _25814;
    if (_346._m33.w > 0.5)
    {
        _25814 = _25813 / (float3(1.0) + _25813);
    }
    else
    {
        _25814 = _25813;
    }
    out.m_5541 = float4(_25814, in.m_4266.w * in.m_4299.w);
    float2 _25977;
    do
    {
        if (in.m_5551.w <= 0.0)
        {
            _25977 = float2(0.0);
            break;
        }
        _25977 = ((in.m_5551.xy / float2(in.m_5551.w)) - (in.m_5550.xy / float2(in.m_5550.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5549 = _25977;
    return out;
}

