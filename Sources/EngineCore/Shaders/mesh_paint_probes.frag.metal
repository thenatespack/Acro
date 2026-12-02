// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 53cd4f3a4e698818
// glsl-fnv1a64: 8f48426acfe24a84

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

constant float3 _23987 = {};
constant float2 _24025 = {};
constant float4 _24040 = {};

constant spvUnsafeArray<float3, 4> _941 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1258 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1267 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1653 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2888 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5528 [[color(0)]];
    float2 m_5536 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3867 [[user(locn0)]];
    float3 m_3246 [[user(locn1)]];
    float2 m_4233 [[user(locn2)]];
    float4 m_4266 [[user(locn3)]];
    float3 m_3279 [[user(locn4)]];
    float4 m_4595 [[user(locn5)]];
    float4 m_5537 [[user(locn6)]];
    float4 m_5538 [[user(locn7)]];
    float4 m_3251 [[user(locn8)]];
    float4 m_4286 [[user(locn9)]];
    float4 m_4886 [[user(locn10)]];
    float3 m_3387 [[user(locn11)]];
    float3 m_3389 [[user(locn12)]];
    float3 m_3391 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3174& _3176 [[buffer(2)]], constant _3858& _3860 [[buffer(3)]], constant _3892& _3894 [[buffer(4)]], constant _3900& _3902 [[buffer(5)]], constant _3993& _3995 [[buffer(6)]], constant _4014& _4016 [[buffer(7)]], constant _344& _346 [[buffer(15)]], const device _1579& _1581 [[buffer(21)]], texture2d<float> _366 [[texture(0)]], texture2d<float> _4257 [[texture(1)]], texture2d<float> _4661 [[texture(2)]], texture2d<float> _3643 [[texture(3)]], texture2d<float> _4180 [[texture(4)]], texture2d<float> _5378 [[texture(5)]], texture2d<float> _2831 [[texture(6)]], texture2d<float> _2932 [[texture(7)]], sampler _366Smplr [[sampler(0)]], sampler _2833 [[sampler(1)]], sampler _2934 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4247 = float2(dot(_3176._m2.xy, in.m_4233) + _3176._m2.z, dot(_3176._m3.xy, in.m_4233) + _3176._m3.z);
    bool _4251 = _3176._m7.x > 0.0;
    float4 _23956;
    float3 _23974;
    float3 _23994;
    float2 _24013;
    float4 _24032;
    float2 _24057;
    float4 _24077;
    float2 _24104;
    float4 _24126;
    if (_4251)
    {
        float3 _5648 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * fast::normalize(in.m_3246));
        float3 _5654 = fast::max(abs(_5648) - float3(0.5), float3(0.0));
        float3 _5657 = _5654 * _5654;
        float3 _5669 = _5657 / float3(fast::max((_5657.x + _5657.y) + _5657.z, 9.9999999392252902907785028219223e-09));
        float3 _5672 = in.m_3279 * _3176._m7.x;
        float3 _5674 = dfdx(in.m_3279);
        float3 _5676 = _5674 * _3176._m7.x;
        float3 _5678 = dfdy(in.m_3279);
        float3 _5680 = _5678 * _3176._m7.x;
        bool _5739 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float2 _23944;
        if (_5739)
        {
            _23944 = _5672.yz;
        }
        else
        {
            _23944 = float2(_5672.z, -_5672.y);
        }
        float2 _5688 = _23944 + _3176._m7.zw;
        bool _5756 = _3176._m7.y > 1.5;
        float2 _23945;
        if (_5756)
        {
            _23945 = _5672.zx;
        }
        else
        {
            _23945 = _5672.xz;
        }
        float2 _5693 = _23945 + _3176._m7.zw;
        float2 _23946;
        if (_5739)
        {
            _23946 = _5672.yx;
        }
        else
        {
            _23946 = float2(_5672.x, -_5672.y);
        }
        float2 _5698 = _23946 + _3176._m7.zw;
        float2 _23947;
        if (_5739)
        {
            _23947 = _5676.yz;
        }
        else
        {
            _23947 = float2(_5676.z, -_5676.y);
        }
        float2 _23948;
        if (_5739)
        {
            _23948 = _5680.yz;
        }
        else
        {
            _23948 = float2(_5680.z, -_5680.y);
        }
        float4 _5709 = float4(_23947, _23948);
        float2 _23949;
        if (_5756)
        {
            _23949 = _5676.zx;
        }
        else
        {
            _23949 = _5676.xz;
        }
        float2 _23950;
        if (_5756)
        {
            _23950 = _5680.zx;
        }
        else
        {
            _23950 = _5680.xz;
        }
        float4 _5720 = float4(_23949, _23950);
        float2 _23951;
        if (_5739)
        {
            _23951 = _5676.yx;
        }
        else
        {
            _23951 = float2(_5676.x, -_5676.y);
        }
        float2 _23952;
        if (_5739)
        {
            _23952 = _5680.yx;
        }
        else
        {
            _23952 = float2(_5680.x, -_5680.y);
        }
        float4 _5731 = float4(_23951, _23952);
        float _5895 = _5669.x;
        float4 _23953;
        if (_5895 > 0.0)
        {
            _23953 = _4257.sample(_2833, _5688, gradient2d(_5709.xy, _5709.zw)) * _5895;
        }
        else
        {
            _23953 = float4(0.0);
        }
        float _5914 = _5669.y;
        float4 _23954;
        if (_5914 > 0.0)
        {
            _23954 = _23953 + (_4257.sample(_2833, _5693, gradient2d(_5720.xy, _5720.zw)) * _5914);
        }
        else
        {
            _23954 = _23953;
        }
        float _5933 = _5669.z;
        float4 _23955;
        if (_5933 > 0.0)
        {
            _23955 = _23954 + (_4257.sample(_2833, _5698, gradient2d(_5731.xy, _5731.zw)) * _5933);
        }
        else
        {
            _23955 = _23954;
        }
        _24126 = _5731;
        _24104 = _5698;
        _24077 = _5720;
        _24057 = _5693;
        _24032 = _5709;
        _24013 = _5688;
        _23994 = _5669;
        _23974 = _5648;
        _23956 = _23955;
    }
    else
    {
        _24126 = _24040;
        _24104 = _24025;
        _24077 = _24040;
        _24057 = _24025;
        _24032 = _24040;
        _24013 = _24025;
        _23994 = _23987;
        _23974 = _23987;
        _23956 = _4257.sample(_2833, _4247);
    }
    float3 _4290 = ((in.m_4266.xyz * _3176._m0.xyz) * _23956.xyz) * in.m_4286.xyz;
    float3 _23959;
    if (_3176._m1.x > 0.5)
    {
        float2 _4305 = floor(in.m_3867.xz * float2(0.5));
        _23959 = _4290 * ((mod(abs(_4305.x + _4305.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23959 = _4290;
    }
    float3 _24269;
    float _24778;
    float2 _24843;
    if (_3176._m3.w > 0.5)
    {
        float3 _6010;
        float2 _6017;
        float _23957;
        do
        {
            float3 _5981 = float4(_3176._m2.w, _3176._m3.w, 0.0, 0.0).xyy;
            float3 _5984 = floor(_5981 * float3(1.52587890625e-05));
            float3 _5989 = _5981 - (_5984 * 65536.0);
            float3 _5992 = floor(_5989 * float3(0.00390625));
            float3 _6000 = _5989 - (_5992 * 256.0);
            _6010 = (float3(_6000.x, _5992.x, _5984.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6017 = float2(_6000.y, _5992.y) * float2(0.0039215688593685626983642578125);
            float _6020 = _5984.y - 128.0;
            float _6026 = floor(_6020 * 0.03125) * 0.3333333432674407958984375;
            float3 _6032 = fast::normalize(in.m_3246);
            float _6036 = dot(_6032, in.m_3251.xyz);
            float _6048 = (_6036 / fast::max(length(in.m_3251.xyz - (_6032 * _6036)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6048) < (-2.0))
            {
                _23957 = 0.0;
                break;
            }
            float3 _6056 = in.m_3279 * (4.0 * exp2(mod(_6020, 32.0) * 0.3333333432674407958984375));
            float3 _6100 = floor(_6056);
            float3 _6103 = _6056 - _6100;
            float3 _6111 = (_6103 * _6103) * (float3(3.0) - (_6103 * 2.0));
            uint3 _6178 = uint3(int3(_6100));
            uint _6191 = (((_6178.x * 1597334677u) ^ (_6178.y * 3812015801u)) ^ (_6178.z * 2798796415u)) * 1597334677u;
            uint3 _6206 = uint3(int3(_6100 + float3(1.0, 0.0, 0.0)));
            uint _6219 = (((_6206.x * 1597334677u) ^ (_6206.y * 3812015801u)) ^ (_6206.z * 2798796415u)) * 1597334677u;
            float _6120 = _6111.x;
            uint3 _6234 = uint3(int3(_6100 + float3(0.0, 1.0, 0.0)));
            uint _6247 = (((_6234.x * 1597334677u) ^ (_6234.y * 3812015801u)) ^ (_6234.z * 2798796415u)) * 1597334677u;
            uint3 _6262 = uint3(int3(_6100 + float3(1.0, 1.0, 0.0)));
            uint _6275 = (((_6262.x * 1597334677u) ^ (_6262.y * 3812015801u)) ^ (_6262.z * 2798796415u)) * 1597334677u;
            float _6136 = _6111.y;
            uint3 _6290 = uint3(int3(_6100 + float3(0.0, 0.0, 1.0)));
            uint _6303 = (((_6290.x * 1597334677u) ^ (_6290.y * 3812015801u)) ^ (_6290.z * 2798796415u)) * 1597334677u;
            uint3 _6318 = uint3(int3(_6100 + float3(1.0, 0.0, 1.0)));
            uint _6331 = (((_6318.x * 1597334677u) ^ (_6318.y * 3812015801u)) ^ (_6318.z * 2798796415u)) * 1597334677u;
            uint3 _6346 = uint3(int3(_6100 + float3(0.0, 1.0, 1.0)));
            uint _6359 = (((_6346.x * 1597334677u) ^ (_6346.y * 3812015801u)) ^ (_6346.z * 2798796415u)) * 1597334677u;
            uint3 _6374 = uint3(int3(_6100 + float3(1.0)));
            uint _6387 = (((_6374.x * 1597334677u) ^ (_6374.y * 3812015801u)) ^ (_6374.z * 2798796415u)) * 1597334677u;
            float3 _6062 = (_6056 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6413 = floor(_6062);
            float3 _6416 = _6062 - _6413;
            float3 _6424 = (_6416 * _6416) * (float3(3.0) - (_6416 * 2.0));
            uint3 _6491 = uint3(int3(_6413));
            uint _6504 = (((_6491.x * 1597334677u) ^ (_6491.y * 3812015801u)) ^ (_6491.z * 2798796415u)) * 1597334677u;
            uint3 _6519 = uint3(int3(_6413 + float3(1.0, 0.0, 0.0)));
            uint _6532 = (((_6519.x * 1597334677u) ^ (_6519.y * 3812015801u)) ^ (_6519.z * 2798796415u)) * 1597334677u;
            float _6433 = _6424.x;
            uint3 _6547 = uint3(int3(_6413 + float3(0.0, 1.0, 0.0)));
            uint _6560 = (((_6547.x * 1597334677u) ^ (_6547.y * 3812015801u)) ^ (_6547.z * 2798796415u)) * 1597334677u;
            uint3 _6575 = uint3(int3(_6413 + float3(1.0, 1.0, 0.0)));
            uint _6588 = (((_6575.x * 1597334677u) ^ (_6575.y * 3812015801u)) ^ (_6575.z * 2798796415u)) * 1597334677u;
            float _6449 = _6424.y;
            uint3 _6603 = uint3(int3(_6413 + float3(0.0, 0.0, 1.0)));
            uint _6616 = (((_6603.x * 1597334677u) ^ (_6603.y * 3812015801u)) ^ (_6603.z * 2798796415u)) * 1597334677u;
            uint3 _6631 = uint3(int3(_6413 + float3(1.0, 0.0, 1.0)));
            uint _6644 = (((_6631.x * 1597334677u) ^ (_6631.y * 3812015801u)) ^ (_6631.z * 2798796415u)) * 1597334677u;
            uint3 _6659 = uint3(int3(_6413 + float3(0.0, 1.0, 1.0)));
            uint _6672 = (((_6659.x * 1597334677u) ^ (_6659.y * 3812015801u)) ^ (_6659.z * 2798796415u)) * 1597334677u;
            uint3 _6687 = uint3(int3(_6413 + float3(1.0)));
            uint _6700 = (((_6687.x * 1597334677u) ^ (_6687.y * 3812015801u)) ^ (_6687.z * 2798796415u)) * 1597334677u;
            float _6067 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6026);
            float _6071 = ((mix(mix(mix(float((_6191 ^ (_6191 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6219 ^ (_6219 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6120), mix(float((_6247 ^ (_6247 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6275 ^ (_6275 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6120), _6136), mix(mix(float((_6303 ^ (_6303 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6331 ^ (_6331 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6120), mix(float((_6359 ^ (_6359 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6387 ^ (_6387 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6120), _6136), _6111.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6504 ^ (_6504 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6532 ^ (_6532 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6433), mix(float((_6560 ^ (_6560 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6588 ^ (_6588 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6433), _6449), mix(mix(float((_6616 ^ (_6616 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6644 ^ (_6644 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6433), mix(float((_6672 ^ (_6672 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6700 ^ (_6700 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6433), _6449), _6424.z) * 0.3499999940395355224609375)) - 0.5;
            _23957 = smoothstep(-_6067, _6067, (_6048 + (-24.450000762939453125)) + (_6071 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6026)));
            break;
        } while(false);
        _24843 = _6017;
        _24778 = _23957;
        _24269 = mix(_23959, (in.m_4266.xyz * _6010) * mix(float3(1.0), _23956.xyz * 2.0, float3(0.5)), float3(_23957));
    }
    else
    {
        _24843 = float2(0.0);
        _24778 = 0.0;
        _24269 = _23959;
    }
    float3 _4347 = fast::normalize(in.m_3246);
    bool _4351 = _3176._m6.w < (-0.5);
    float3 _23963;
    float3 _23971;
    float4 _24670;
    if (_4351)
    {
        float4 _4361 = _4180.sample(_2833, in.m_4233);
        float3 _4371 = in.m_3251.xyz - (_4347 * dot(_4347, in.m_3251.xyz));
        float3 _23962;
        if (dot(_4371, _4371) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4379 = fast::normalize(_4371);
            _23962 = fast::normalize(((_4379 * ((_4361.x * 2.0) - 1.0)) + ((cross(_4347, _4379) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * ((_4361.y * 2.0) - 1.0))) + (_4347 * ((_4361.z * 2.0) - 1.0)));
        }
        else
        {
            _23962 = _4347;
        }
        float3 _23989;
        if (_4251)
        {
            _23989 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * _23962);
        }
        else
        {
            _23989 = _23974;
        }
        _24670 = _4361;
        _23971 = _23989;
        _23963 = _23962;
    }
    else
    {
        _24670 = float4(0.5, 0.5, 1.0, 1.0);
        _23971 = _23974;
        _23963 = _4347;
    }
    bool _4435 = _3176._m6.y > 0.5;
    float3 _24149;
    if (_4435 && _4251)
    {
        bool _6747 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float3 _6750 = sign(_23971 + float3(9.9999999747524270787835121154785e-07));
        float3 _24095;
        if (_23994.x > 0.0)
        {
            bool3 _6756 = bool3(_6747);
            float3 _6757 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6756);
            float3 _6760 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6756);
            float3 _6765 = float3(_6750.x, 0.0, 0.0);
            float4 _6878 = _3643.sample(_2833, _24013, gradient2d(_24032.xy, _24032.zw));
            float3 _24045;
            if (_3176._m6.z > 0.5)
            {
                float2 _24044;
                if (_3176._m6.z > 1.5)
                {
                    _24044 = _6878.xw;
                }
                else
                {
                    _24044 = _6878.xy;
                }
                float2 _6940 = (_24044 * 2.0) - float2(1.0);
                _24045 = float3(_6940, sqrt(fast::clamp(1.0 - dot(_6940, _6940), 0.0, 1.0)));
            }
            else
            {
                _24045 = (_6878.xyz * 2.0) - float3(1.0);
            }
            float2 _6962 = _24045.xy * _3176._m4.z;
            float3 _22495 = _24045;
            _22495.x = _6962.x;
            _22495.y = _6962.y;
            float3 _6890 = float3(dot(_23971, _6757), dot(_23971, _6760), dot(_23971, _6765)) + float3(0.0, 0.0, 1.0);
            float3 _6892 = _22495 * float3(-1.0, -1.0, 1.0);
            float3 _6903 = ((_6890 * dot(_6890, _6892)) / float3(_6890.z)) - _6892;
            _24095 = (((_6757 * _6903.x) + (_6760 * _6903.y)) + (_6765 * _6903.z)) * _23994.x;
        }
        else
        {
            _24095 = float3(0.0);
        }
        float3 _24144;
        if (_23994.y > 0.0)
        {
            bool3 _6781 = bool3(_3176._m7.y > 1.5);
            float3 _6782 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6781);
            float3 _6786 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6781);
            float3 _6791 = float3(0.0, _6750.y, 0.0);
            float4 _6983 = _3643.sample(_2833, _24057, gradient2d(_24077.xy, _24077.zw));
            float3 _24089;
            if (_3176._m6.z > 0.5)
            {
                float2 _24088;
                if (_3176._m6.z > 1.5)
                {
                    _24088 = _6983.xw;
                }
                else
                {
                    _24088 = _6983.xy;
                }
                float2 _7045 = (_24088 * 2.0) - float2(1.0);
                _24089 = float3(_7045, sqrt(fast::clamp(1.0 - dot(_7045, _7045), 0.0, 1.0)));
            }
            else
            {
                _24089 = (_6983.xyz * 2.0) - float3(1.0);
            }
            float2 _7067 = _24089.xy * _3176._m4.z;
            float3 _22506 = _24089;
            _22506.x = _7067.x;
            _22506.y = _7067.y;
            float3 _6995 = float3(dot(_23971, _6782), dot(_23971, _6786), dot(_23971, _6791)) + float3(0.0, 0.0, 1.0);
            float3 _6997 = _22506 * float3(-1.0, -1.0, 1.0);
            float3 _7008 = ((_6995 * dot(_6995, _6997)) / float3(_6995.z)) - _6997;
            _24144 = _24095 + ((((_6782 * _7008.x) + (_6786 * _7008.y)) + (_6791 * _7008.z)) * _23994.y);
        }
        else
        {
            _24144 = _24095;
        }
        float3 _24145;
        if (_23994.z > 0.0)
        {
            bool3 _6806 = bool3(_6747);
            float3 _6807 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6806);
            float3 _6810 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6806);
            float3 _6815 = float3(0.0, 0.0, _6750.z);
            float4 _7088 = _3643.sample(_2833, _24104, gradient2d(_24126.xy, _24126.zw));
            float3 _24138;
            if (_3176._m6.z > 0.5)
            {
                float2 _24137;
                if (_3176._m6.z > 1.5)
                {
                    _24137 = _7088.xw;
                }
                else
                {
                    _24137 = _7088.xy;
                }
                float2 _7150 = (_24137 * 2.0) - float2(1.0);
                _24138 = float3(_7150, sqrt(fast::clamp(1.0 - dot(_7150, _7150), 0.0, 1.0)));
            }
            else
            {
                _24138 = (_7088.xyz * 2.0) - float3(1.0);
            }
            float2 _7172 = _24138.xy * _3176._m4.z;
            float3 _22517 = _24138;
            _22517.x = _7172.x;
            _22517.y = _7172.y;
            float3 _7100 = float3(dot(_23971, _6807), dot(_23971, _6810), dot(_23971, _6815)) + float3(0.0, 0.0, 1.0);
            float3 _7102 = _22517 * float3(-1.0, -1.0, 1.0);
            float3 _7113 = ((_7100 * dot(_7100, _7102)) / float3(_7100.z)) - _7102;
            _24145 = _24144 + ((((_6807 * _7113.x) + (_6810 * _7113.y)) + (_6815 * _7113.z)) * _23994.z);
        }
        else
        {
            _24145 = _24144;
        }
        float3 _6836 = cross(in.m_3387, in.m_3389);
        _24149 = fast::normalize((float3x3(cross(in.m_3389, in.m_3391), cross(in.m_3391, in.m_3387), _6836) * _24145) * ((dot(_6836, in.m_3391) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24150;
        if (_4435)
        {
            float3 _4456 = in.m_3251.xyz - (_23963 * dot(_23963, in.m_3251.xyz));
            float3 _24151;
            if (dot(_4456, _4456) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4464 = fast::normalize(_4456);
                float4 _4479 = _3643.sample(_2833, _4247);
                float3 _23966;
                if (_3176._m6.z > 0.5)
                {
                    float2 _23965;
                    if (_3176._m6.z > 1.5)
                    {
                        _23965 = _4479.xw;
                    }
                    else
                    {
                        _23965 = _4479.xy;
                    }
                    float2 _4500 = (_23965 * 2.0) - float2(1.0);
                    _23966 = float3(_4500, sqrt(fast::clamp(1.0 - dot(_4500, _4500), 0.0, 1.0)));
                }
                else
                {
                    _23966 = (_4479.xyz * 2.0) - float3(1.0);
                }
                float2 _4522 = _23966.xy * _3176._m4.z;
                _24151 = fast::normalize(((_4464 * _4522.x) + ((cross(_23963, _4464) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * _4522.y)) + (_23963 * _23966.z));
            }
            else
            {
                _24151 = _23963;
            }
            _24150 = _24151;
        }
        else
        {
            _24150 = _23963;
        }
        _24149 = _24150;
    }
    bool _4545 = _3176._m5.w > 0.5;
    float _24146;
    if (_4545)
    {
        _24146 = fast::clamp(_3176._m1.z, 0.0, 1.0);
    }
    else
    {
        _24146 = 0.0;
    }
    bool _4563;
    if (_4545)
    {
        _4563 = !gl_FrontFacing;
    }
    else
    {
        _4563 = _4545;
    }
    float3 _24920;
    if (_4563 && (_24146 <= 0.0))
    {
        _24920 = -_24149;
    }
    else
    {
        _24920 = _24149;
    }
    float3 _4575 = fast::normalize(_346._m4.xyz);
    float3 _4581 = _346._m6.xyz - in.m_3867;
    float3 _4582 = fast::normalize(_4581);
    float3 _4587 = fast::normalize(_4575 + _4582);
    float3 _4593 = _4347 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4598 = in.m_4595.x > 0.5;
    float3 _24901;
    float _24973;
    if ((_346._m5.w > 0.5) && _4598)
    {
        float _24229;
        float3 _24230;
        do
        {
            int _7206 = int(_346._m21.x);
            float _7214 = dot(_346._m20.xyz, in.m_3867) + _346._m20.w;
            int _24152;
            _24152 = 0;
            for (;;)
            {
                bool _7220 = _24152 < (_7206 - 1);
                bool _7228;
                if (_7220)
                {
                    _7228 = _7214 > _346._m16[_24152];
                }
                else
                {
                    _7228 = _7220;
                }
                if (_7228)
                {
                    _24152++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7214 > _346._m16[_24152])
            {
                _24230 = float3(1.0);
                _24229 = 1.0;
                break;
            }
            float _7349;
            bool _7350;
            float _7246 = dot(_4593, _4575);
            float _7252 = sqrt(fast::max(1.0 - (_7246 * _7246), 0.0));
            float _24154;
            do
            {
                _7349 = _346._m25.z;
                _7350 = _7349 <= 0.0;
                if (_7350)
                {
                    _24154 = _346._m22.z;
                    break;
                }
                _24154 = fast::max(_346._m25.w * (length(float3(_346._m14[_24152][0].x, _346._m14[_24152][1].x, _346._m14[_24152][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                break;
            } while(false);
            float _24172;
            do
            {
                float4 _7407 = _346._m14[_24152] * float4(in.m_3867 + (_4593 * (_346._m18[_24152] * (1.0 + (_24154 * _7252)))), 1.0);
                float _7410 = _7407.x;
                bool _7411 = _7410 < 0.0;
                bool _7418;
                if (!_7411)
                {
                    _7418 = _7410 > 1.0;
                }
                else
                {
                    _7418 = _7411;
                }
                bool _7425;
                if (!_7418)
                {
                    _7425 = _7407.y < 0.0;
                }
                else
                {
                    _7425 = _7418;
                }
                bool _7432;
                if (!_7425)
                {
                    _7432 = _7407.y > 1.0;
                }
                else
                {
                    _7432 = _7425;
                }
                if (_7432)
                {
                    _24172 = 1.0;
                    break;
                }
                float2 _7445 = float2(float(_24152 & 1), float(_24152 >> 1)) * _346._m23.xy;
                float _7452 = fast::min(_7407.z, 1.0) - _346._m19[_24152];
                float2 _7475 = _7445 + (_7407.xy * _346._m23.xy);
                float2 _7488 = _346._m22.xy * 0.5;
                float4 _7501 = float4(_7445 + _7488, (_7445 + _346._m23.xy) - _7488);
                float _24170;
                do
                {
                    int _7518 = int(_7349);
                    if (_7518 > 0)
                    {
                        float2 _7552 = _346._m22.xy * _24154;
                        float _7554 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7562 = 1.0 / float(_7518);
                        float _24168;
                        float _24169;
                        float2 _24171;
                        _24171 = float2(cos(_7554), sin(_7554));
                        _24169 = 0.0;
                        _24168 = 0.0;
                        for (int _24167 = 0; _24167 < _7518; )
                        {
                            float _7573 = (float(_24167) + 0.5) * _7562;
                            float _7580 = 1.0 - (0.5 * _7573);
                            float2 _7590 = fast::clamp(_7475 + ((_24171 * sqrt(_7573)) * _7552), _7501.xy, _7501.zw);
                            _24171 = float2((_24171.x * (-0.7373688220977783203125)) - (_24171.y * 0.675490319728851318359375), (_24171.x * 0.675490319728851318359375) + (_24171.y * (-0.7373688220977783203125)));
                            _24169 += _7580;
                            _24168 += (_7580 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7590, _7452).xy, _7452));
                            _24167++;
                            continue;
                        }
                        _24170 = _24168 / _24169;
                        break;
                    }
                    float _24166;
                    do
                    {
                        int _7659 = int(_346._m22.z);
                        if (_7659 <= 0)
                        {
                            _24166 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7475, _7501.xy, _7501.zw), _7452).xy, _7452);
                            break;
                        }
                        float2 _7682 = (_7475 / _346._m22.xy) + float2(0.5);
                        float2 _7683 = floor(_7682);
                        float2 _7688 = _7682 - _7683;
                        float2 _7691 = _7683 - float2(0.5);
                        bool _7695 = _7659 == 1;
                        spvUnsafeArray<float2, 3> _7643;
                        spvUnsafeArray<float2, 3> _7644;
                        if (_7695)
                        {
                            float2 _7698 = _7688 * 2.0;
                            _7643[0] = float2(3.0) - _7698;
                            _7643[1] = float2(1.0) + _7698;
                            _7644[0] = ((float2(2.0) - _7688) / _7643[0]) - float2(1.0);
                            _7644[1] = (_7688 / _7643[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7725 = _7688 * 3.0;
                            _7643[0] = float2(4.0) - _7725;
                            _7643[1] = float2(7.0);
                            _7643[2] = float2(1.0) + _7725;
                            _7644[0] = ((float2(3.0) - (_7688 * 2.0)) / _7643[0]) - float2(2.0);
                            _7644[1] = (float2(3.0) + _7688) / _7643[1];
                            _7644[2] = (_7688 / _7643[2]) + float2(2.0);
                        }
                        int _26101 = _7695 ? 2 : 3;
                        int _24156;
                        float _24159;
                        _24159 = 0.0;
                        _24156 = 0;
                        float _24165;
                        for (; _24156 < _26101; _24159 = _24165, _24156++)
                        {
                            _24165 = _24159;
                            for (int _24162 = 0; _24162 < _26101; )
                            {
                                float2 _7787 = fast::clamp(_346._m22.xy * (_7691 + float2(_7644[_24162].x, _7644[_24156].y)), _7501.xy, _7501.zw);
                                _24165 += ((_7643[_24162].x * _7643[_24156].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7787, _7452).xy, _7452));
                                _24162++;
                                continue;
                            }
                        }
                        _24166 = _24159 * (_7695 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24170 = _24166;
                    break;
                } while(false);
                _24172 = _24170;
                break;
            } while(false);
            float3 _24224;
            float _24227;
            if (_7214 > _346._m17[_24152])
            {
                float _7288 = (_7214 - _346._m17[_24152]) / (_346._m16[_24152] - _346._m17[_24152]);
                int _7290 = _24152 + 1;
                float3 _24225;
                float _24228;
                if (_7290 < _7206)
                {
                    float _24183;
                    do
                    {
                        if (_7350)
                        {
                            _24183 = _346._m22.z;
                            break;
                        }
                        _24183 = fast::max(_346._m25.w * (length(float3(_346._m14[_7290][0].x, _346._m14[_7290][1].x, _346._m14[_7290][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24202;
                    do
                    {
                        float4 _7886 = _346._m14[_7290] * float4(in.m_3867 + (_4593 * (_346._m18[_7290] * (1.0 + (_24183 * _7252)))), 1.0);
                        float _7889 = _7886.x;
                        bool _7890 = _7889 < 0.0;
                        bool _7897;
                        if (!_7890)
                        {
                            _7897 = _7889 > 1.0;
                        }
                        else
                        {
                            _7897 = _7890;
                        }
                        bool _7904;
                        if (!_7897)
                        {
                            _7904 = _7886.y < 0.0;
                        }
                        else
                        {
                            _7904 = _7897;
                        }
                        bool _7911;
                        if (!_7904)
                        {
                            _7911 = _7886.y > 1.0;
                        }
                        else
                        {
                            _7911 = _7904;
                        }
                        if (_7911)
                        {
                            _24202 = 1.0;
                            break;
                        }
                        float2 _7924 = float2(float(_7290 & 1), float(_7290 >> 1)) * _346._m23.xy;
                        float _7931 = fast::min(_7886.z, 1.0) - _346._m19[_7290];
                        float2 _7954 = _7924 + (_7886.xy * _346._m23.xy);
                        float2 _7967 = _346._m22.xy * 0.5;
                        float4 _7980 = float4(_7924 + _7967, (_7924 + _346._m23.xy) - _7967);
                        float _24200;
                        do
                        {
                            int _7997 = int(_7349);
                            if (_7997 > 0)
                            {
                                float2 _8031 = _346._m22.xy * _24183;
                                float _8033 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8041 = 1.0 / float(_7997);
                                float _24198;
                                float _24199;
                                float2 _24201;
                                _24201 = float2(cos(_8033), sin(_8033));
                                _24199 = 0.0;
                                _24198 = 0.0;
                                for (int _24197 = 0; _24197 < _7997; )
                                {
                                    float _8052 = (float(_24197) + 0.5) * _8041;
                                    float _8059 = 1.0 - (0.5 * _8052);
                                    float2 _8069 = fast::clamp(_7954 + ((_24201 * sqrt(_8052)) * _8031), _7980.xy, _7980.zw);
                                    _24201 = float2((_24201.x * (-0.7373688220977783203125)) - (_24201.y * 0.675490319728851318359375), (_24201.x * 0.675490319728851318359375) + (_24201.y * (-0.7373688220977783203125)));
                                    _24199 += _8059;
                                    _24198 += (_8059 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8069, _7931).xy, _7931));
                                    _24197++;
                                    continue;
                                }
                                _24200 = _24198 / _24199;
                                break;
                            }
                            float _24196;
                            do
                            {
                                int _8138 = int(_346._m22.z);
                                if (_8138 <= 0)
                                {
                                    _24196 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7954, _7980.xy, _7980.zw), _7931).xy, _7931);
                                    break;
                                }
                                float2 _8161 = (_7954 / _346._m22.xy) + float2(0.5);
                                float2 _8162 = floor(_8161);
                                float2 _8167 = _8161 - _8162;
                                float2 _8170 = _8162 - float2(0.5);
                                bool _8174 = _8138 == 1;
                                spvUnsafeArray<float2, 3> _8122;
                                spvUnsafeArray<float2, 3> _8123;
                                if (_8174)
                                {
                                    float2 _8177 = _8167 * 2.0;
                                    _8122[0] = float2(3.0) - _8177;
                                    _8122[1] = float2(1.0) + _8177;
                                    _8123[0] = ((float2(2.0) - _8167) / _8122[0]) - float2(1.0);
                                    _8123[1] = (_8167 / _8122[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8204 = _8167 * 3.0;
                                    _8122[0] = float2(4.0) - _8204;
                                    _8122[1] = float2(7.0);
                                    _8122[2] = float2(1.0) + _8204;
                                    _8123[0] = ((float2(3.0) - (_8167 * 2.0)) / _8122[0]) - float2(2.0);
                                    _8123[1] = (float2(3.0) + _8167) / _8122[1];
                                    _8123[2] = (_8167 / _8122[2]) + float2(2.0);
                                }
                                int _26103 = _8174 ? 2 : 3;
                                int _24186;
                                float _24189;
                                _24189 = 0.0;
                                _24186 = 0;
                                float _24195;
                                for (; _24186 < _26103; _24189 = _24195, _24186++)
                                {
                                    _24195 = _24189;
                                    for (int _24192 = 0; _24192 < _26103; )
                                    {
                                        float2 _8266 = fast::clamp(_346._m22.xy * (_8170 + float2(_8123[_24192].x, _8123[_24186].y)), _7980.xy, _7980.zw);
                                        _24195 += ((_8122[_24192].x * _8122[_24186].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8266, _7931).xy, _7931));
                                        _24192++;
                                        continue;
                                    }
                                }
                                _24196 = _24189 * (_8174 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24200 = _24196;
                            break;
                        } while(false);
                        _24202 = _24200;
                        break;
                    } while(false);
                    _24228 = mix(_24172, _24202, _7288);
                    _24225 = mix(_941[_24152], _941[_7290], float3(_7288));
                }
                else
                {
                    _24228 = mix(_24172, 1.0, _7288);
                    _24225 = _941[_24152];
                }
                _24227 = _24228;
                _24224 = _24225;
            }
            else
            {
                _24227 = _24172;
                _24224 = _941[_24152];
            }
            _24230 = select(float3(1.0), _24224, bool3(_346._m22.w > 0.5));
            _24229 = _24227;
            break;
        } while(false);
        _24973 = _24229;
        _24901 = _24269 * _24230;
    }
    else
    {
        _24973 = 1.0;
        _24901 = _24269;
    }
    float3 _4624 = _346._m5.xyz * _346._m4.w;
    bool _4628 = _3176._m6.w > 0.5;
    float _24617;
    if (_4628)
    {
        _24617 = 1.0;
    }
    else
    {
        float4 _24616;
        if (_4251)
        {
            float4 _24528;
            if (_23994.x > 0.0)
            {
                _24528 = _4180.sample(_2833, _24013, gradient2d(_24032.xy, _24032.zw)) * _23994.x;
            }
            else
            {
                _24528 = float4(0.0);
            }
            float4 _24614;
            if (_23994.y > 0.0)
            {
                _24614 = _24528 + (_4180.sample(_2833, _24057, gradient2d(_24077.xy, _24077.zw)) * _23994.y);
            }
            else
            {
                _24614 = _24528;
            }
            float4 _24615;
            if (_23994.z > 0.0)
            {
                _24615 = _24614 + (_4180.sample(_2833, _24104, gradient2d(_24126.xy, _24126.zw)) * _23994.z);
            }
            else
            {
                _24615 = _24614;
            }
            _24616 = _24615;
        }
        else
        {
            _24616 = _4180.sample(_2833, _4247);
        }
        _24617 = 1.0 + (_3176._m4.w * (_24616.x - 1.0));
    }
    float _24715;
    if (_4351)
    {
        float4 _24656;
        if (_4251)
        {
            float4 _24642;
            if (_23994.x > 0.0)
            {
                _24642 = _4661.sample(_2833, _24013, gradient2d(_24032.xy, _24032.zw)) * _23994.x;
            }
            else
            {
                _24642 = float4(0.0);
            }
            float4 _24654;
            if (_23994.y > 0.0)
            {
                _24654 = _24642 + (_4661.sample(_2833, _24057, gradient2d(_24077.xy, _24077.zw)) * _23994.y);
            }
            else
            {
                _24654 = _24642;
            }
            float4 _24655;
            if (_23994.z > 0.0)
            {
                _24655 = _24654 + (_4661.sample(_2833, _24104, gradient2d(_24126.xy, _24126.zw)) * _23994.z);
            }
            else
            {
                _24655 = _24654;
            }
            _24656 = _24655;
        }
        else
        {
            _24656 = _4661.sample(_2833, _4247);
        }
        _24715 = (1.0 + (_3176._m4.w * (_24656.x - 1.0))) * _24670.w;
    }
    else
    {
        _24715 = _24617;
    }
    float _4680 = abs(in.m_3251.w);
    float _25075;
    if (_4680 > 0.0)
    {
        _25075 = _24715 * fast::min(_4680, 1.0);
    }
    else
    {
        _25075 = _24715;
    }
    float3 _25658;
    if (!_4545)
    {
        float _4696 = dot(_24920, _4575);
        bool _4721 = _346._m29.x > 0.5;
        float3 _25633;
        if (_4721)
        {
            float _8477 = (_346._m29.z * _24920.x) - (_346._m29.w * _24920.z);
            float _8490 = (_346._m29.w * _24920.x) + (_346._m29.z * _24920.z);
            float _8508 = 1.09254801273345947265625 * _8477;
            spvUnsafeArray<float, 9> _22395 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24920.y, 0.48860299587249755859375 * _8490, 0.48860299587249755859375 * _8477, _8508 * _24920.y, (1.09254801273345947265625 * _24920.y) * _8490, 0.3153919875621795654296875 * (((3.0 * _8490) * _8490) - 1.0), _8508 * _8490, 0.546274006366729736328125 * ((_8477 * _8477) - (_24920.y * _24920.y)) });
            spvUnsafeArray<float, 9> _8422 = _22395;
            float3 _25632;
            _25632 = float3(0.0);
            for (int _25631 = 0; _25631 < 9; )
            {
                _25632 += (_2831.read(uint2((int2(496, 256) + int2(_25631, 0))), 0).xyz * _8422[_25631]);
                _25631++;
                continue;
            }
            _25633 = fast::max(_25632, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25633 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24920.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _4746 = (_24901 * ((_25633 * _25075) + ((_4624 * fast::max(_4696, 0.0)) * _24973))) + ((_4624 * ((powr(fast::max(dot(_24920, _4587), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4696))) * _24973);
        float3 _25660;
        if (_346._m34.y > 0.5)
        {
            float3 _25644;
            if (_4721)
            {
                float _8623 = (_346._m29.z * _24920.x) - (_346._m29.w * _24920.z);
                float _8636 = (_346._m29.w * _24920.x) + (_346._m29.z * _24920.z);
                float _8654 = 1.09254801273345947265625 * _8623;
                spvUnsafeArray<float, 9> _22376 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24920.y, 0.48860299587249755859375 * _8636, 0.48860299587249755859375 * _8623, _8654 * _24920.y, (1.09254801273345947265625 * _24920.y) * _8636, 0.3153919875621795654296875 * (((3.0 * _8636) * _8636) - 1.0), _8654 * _8636, 0.546274006366729736328125 * ((_8623 * _8623) - (_24920.y * _24920.y)) });
                spvUnsafeArray<float, 9> _8568 = _22376;
                float3 _25643;
                _25643 = float3(0.0);
                for (int _25642 = 0; _25642 < 9; )
                {
                    _25643 += (_2831.read(uint2((int2(496, 256) + int2(_25642, 0))), 0).xyz * _8568[_25642]);
                    _25642++;
                    continue;
                }
                _25644 = fast::max(_25643, float3(0.0)) * _346._m29.y;
            }
            else
            {
                _25644 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24920.y * 0.5) + 0.5)) * _346._m8.w;
            }
            int _8831 = int(_346._m34.y);
            int _8834 = int(_346._m34.x);
            float3 _25650;
            _25650 = _25644;
            float3 _25986;
            for (int _25649 = 0; _25649 < _8831; _25650 = _25986, _25649++)
            {
                int _8846 = 8 * (_8834 + _25649);
                float4 _9055 = as_type<float4>(_1581._m0[_8846 + 3]);
                float4 _9099 = as_type<float4>(_1581._m0[_8846]);
                float4 _9105 = as_type<float4>(_1581._m0[_8846 + 1]);
                float4 _9111 = as_type<float4>(_1581._m0[_8846 + 2]);
                float3 _9073 = _9099.xyz;
                float _9077 = _9099.w;
                float3 _9080 = _9105.xyz;
                float _9084 = _9105.w;
                float3 _9087 = _9111.xyz;
                float _9091 = _9111.w;
                float3 _9093 = float3(dot(_9073, in.m_3867) + _9077, dot(_9080, in.m_3867) + _9084, dot(_9087, in.m_3867) + _9091);
                float3 _8855 = _9055.xyz;
                float _8857 = _9055.w;
                float _25949;
                do
                {
                    float3 _9123 = _8855 - abs(_9093);
                    float _9131 = fast::min(_9123.x, fast::min(_9123.y, _9123.z));
                    if (_9131 <= 0.0)
                    {
                        _25949 = 0.0;
                        break;
                    }
                    if (_8857 <= 0.0)
                    {
                        _25949 = 1.0;
                        break;
                    }
                    float _9143 = fast::min(_9131 / _8857, 1.0);
                    _25949 = (_9143 * _9143) * (3.0 - (2.0 * _9143));
                    break;
                } while(false);
                if (_25949 <= 0.0)
                {
                    _25986 = _25650;
                    continue;
                }
                float3 _8866 = as_type<float4>(_1581._m0[_8846 + 4]).xyz;
                float4 _9164 = as_type<float4>(_1581._m0[_8846 + 5]);
                int _9170 = int(((device uint*)&_1581._m0[_8846 + 6])[0u]);
                float _9180 = dot(_9073, _24920);
                float _9186 = dot(_9080, _24920);
                float _9192 = dot(_9087, _24920);
                float3 _9193 = float3(_9180, _9186, _9192);
                float3 _8886 = (in.m_3867 + (_24920 * _9164.x)) + (_4582 * _9164.y);
                float3 _8905 = fast::clamp((((float3(dot(_9073, _8886) + _9077, dot(_9080, _8886) + _9084, dot(_9087, _8886) + _9091) + _8855) / fast::max(_8855 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8866) - float3(0.5), float3(0.0), _8866 - float3(1.0));
                int3 _8907 = int3(_8866);
                int3 _8914 = min(int3(_8905), max((_8907 - int3(2)), int3(0)));
                float3 _8918 = _8905 - float3(_8914);
                float _9273 = 0.48860299587249755859375 * _9186;
                float _9276 = 0.48860299587249755859375 * _9192;
                float _9279 = 0.48860299587249755859375 * _9180;
                float _9284 = 1.09254801273345947265625 * _9180;
                float _9287 = _9284 * _9186;
                float _9293 = (1.09254801273345947265625 * _9186) * _9192;
                float _9301 = 0.3153919875621795654296875 * (((3.0 * _9192) * _9192) - 1.0);
                float _9307 = _9284 * _9192;
                float _9321 = 0.546274006366729736328125 * ((_9180 * _9180) - (_9186 * _9186));
                int3 _9340 = _8907 - int3(1);
                int3 _9341 = min(_8914, _9340);
                int _9346 = _8907.x;
                int _9350 = _8907.y;
                int _9358 = _9170 + ((_9341.x + (_9346 * (_9341.y + (_9350 * _9341.z)))) * 4);
                float3 _9361 = float3(1.0) - _8918;
                float3 _9379 = (((((float3(_9341) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _9389 = dot(_9379 * rsqrt(fast::max(dot(_9379, _9379), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                float _9392 = _9361.x;
                float _9394 = _9361.y;
                float _9395 = _9392 * _9394;
                float _9397 = _9361.z;
                int _9421 = _9358 + 3;
                float _9407 = ((_9395 * _9397) * ((0.25 * (_9389 * _9389)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9421])[1u])).y > 0.5);
                int _9451 = _9358 + 1;
                int _9455 = _9358 + 2;
                float2 _9467 = float2(as_type<half2>(_1581._m0[_9358].y));
                float2 _9476 = float2(as_type<half2>(_1581._m0[_9451].x));
                float2 _9485 = float2(as_type<half2>(_1581._m0[_9451].w));
                float2 _9494 = float2(as_type<half2>(_1581._m0[_9455].z));
                float3 _9582 = (((((((float3(float2(as_type<half2>(_1581._m0[_9358].x)), _9467.x) * 0.2820949852466583251953125) + (float3(_9467.y, float2(as_type<half2>(_1581._m0[_9358].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_9358].w)), _9476.x) * _9276)) + (float3(_9476.y, float2(as_type<half2>(_1581._m0[_9451].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_9451].z)), _9485.x) * _9287)) + (float3(_9485.y, float2(as_type<half2>(_1581._m0[_9455].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_9455].y)), _9494.x) * _9301)) + (float3(_9494.y, float2(as_type<half2>(_1581._m0[_9455].w))) * _9307);
                int3 _9610 = min((_8914 + int3(1, 0, 0)), _9340);
                int _9627 = _9170 + ((_9610.x + (_9346 * (_9610.y + (_9350 * _9610.z)))) * 4);
                float3 _9648 = (((((float3(_9610) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _9658 = dot(_9648 * rsqrt(fast::max(dot(_9648, _9648), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                float _9664 = _8918.x * _9394;
                int _9690 = _9627 + 3;
                float _9676 = ((_9664 * _9397) * ((0.25 * (_9658 * _9658)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9690])[1u])).y > 0.5);
                int _9720 = _9627 + 1;
                int _9724 = _9627 + 2;
                float2 _9736 = float2(as_type<half2>(_1581._m0[_9627].y));
                float2 _9745 = float2(as_type<half2>(_1581._m0[_9720].x));
                float2 _9754 = float2(as_type<half2>(_1581._m0[_9720].w));
                float2 _9763 = float2(as_type<half2>(_1581._m0[_9724].z));
                float3 _9851 = (((((((float3(float2(as_type<half2>(_1581._m0[_9627].x)), _9736.x) * 0.2820949852466583251953125) + (float3(_9736.y, float2(as_type<half2>(_1581._m0[_9627].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_9627].w)), _9745.x) * _9276)) + (float3(_9745.y, float2(as_type<half2>(_1581._m0[_9720].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_9720].z)), _9754.x) * _9287)) + (float3(_9754.y, float2(as_type<half2>(_1581._m0[_9724].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_9724].y)), _9763.x) * _9301)) + (float3(_9763.y, float2(as_type<half2>(_1581._m0[_9724].w))) * _9307);
                int3 _9879 = min((_8914 + int3(0, 1, 0)), _9340);
                int _9896 = _9170 + ((_9879.x + (_9346 * (_9879.y + (_9350 * _9879.z)))) * 4);
                float3 _9917 = (((((float3(_9879) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _9927 = dot(_9917 * rsqrt(fast::max(dot(_9917, _9917), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                float _9933 = _9392 * _8918.y;
                int _9959 = _9896 + 3;
                float _9945 = ((_9933 * _9397) * ((0.25 * (_9927 * _9927)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9959])[1u])).y > 0.5);
                int _9989 = _9896 + 1;
                int _9993 = _9896 + 2;
                float2 _10005 = float2(as_type<half2>(_1581._m0[_9896].y));
                float2 _10014 = float2(as_type<half2>(_1581._m0[_9989].x));
                float2 _10023 = float2(as_type<half2>(_1581._m0[_9989].w));
                float2 _10032 = float2(as_type<half2>(_1581._m0[_9993].z));
                float3 _10120 = (((((((float3(float2(as_type<half2>(_1581._m0[_9896].x)), _10005.x) * 0.2820949852466583251953125) + (float3(_10005.y, float2(as_type<half2>(_1581._m0[_9896].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_9896].w)), _10014.x) * _9276)) + (float3(_10014.y, float2(as_type<half2>(_1581._m0[_9989].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_9989].z)), _10023.x) * _9287)) + (float3(_10023.y, float2(as_type<half2>(_1581._m0[_9993].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_9993].y)), _10032.x) * _9301)) + (float3(_10032.y, float2(as_type<half2>(_1581._m0[_9993].w))) * _9307);
                int3 _10148 = min((_8914 + int3(1, 1, 0)), _9340);
                int _10165 = _9170 + ((_10148.x + (_9346 * (_10148.y + (_9350 * _10148.z)))) * 4);
                float3 _10186 = (((((float3(_10148) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _10196 = dot(_10186 * rsqrt(fast::max(dot(_10186, _10186), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                float _10202 = _8918.x * _8918.y;
                int _10228 = _10165 + 3;
                float _10214 = ((_10202 * _9397) * ((0.25 * (_10196 * _10196)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10228])[1u])).y > 0.5);
                int _10258 = _10165 + 1;
                int _10262 = _10165 + 2;
                float2 _10274 = float2(as_type<half2>(_1581._m0[_10165].y));
                float2 _10283 = float2(as_type<half2>(_1581._m0[_10258].x));
                float2 _10292 = float2(as_type<half2>(_1581._m0[_10258].w));
                float2 _10301 = float2(as_type<half2>(_1581._m0[_10262].z));
                float3 _10389 = (((((((float3(float2(as_type<half2>(_1581._m0[_10165].x)), _10274.x) * 0.2820949852466583251953125) + (float3(_10274.y, float2(as_type<half2>(_1581._m0[_10165].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10165].w)), _10283.x) * _9276)) + (float3(_10283.y, float2(as_type<half2>(_1581._m0[_10258].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_10258].z)), _10292.x) * _9287)) + (float3(_10292.y, float2(as_type<half2>(_1581._m0[_10262].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_10262].y)), _10301.x) * _9301)) + (float3(_10301.y, float2(as_type<half2>(_1581._m0[_10262].w))) * _9307);
                int3 _10417 = min((_8914 + int3(0, 0, 1)), _9340);
                int _10434 = _9170 + ((_10417.x + (_9346 * (_10417.y + (_9350 * _10417.z)))) * 4);
                float3 _10455 = (((((float3(_10417) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _10465 = dot(_10455 * rsqrt(fast::max(dot(_10455, _10455), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                int _10497 = _10434 + 3;
                float _10483 = ((_9395 * _8918.z) * ((0.25 * (_10465 * _10465)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10497])[1u])).y > 0.5);
                int _10527 = _10434 + 1;
                int _10531 = _10434 + 2;
                float2 _10543 = float2(as_type<half2>(_1581._m0[_10434].y));
                float2 _10552 = float2(as_type<half2>(_1581._m0[_10527].x));
                float2 _10561 = float2(as_type<half2>(_1581._m0[_10527].w));
                float2 _10570 = float2(as_type<half2>(_1581._m0[_10531].z));
                float3 _10658 = (((((((float3(float2(as_type<half2>(_1581._m0[_10434].x)), _10543.x) * 0.2820949852466583251953125) + (float3(_10543.y, float2(as_type<half2>(_1581._m0[_10434].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10434].w)), _10552.x) * _9276)) + (float3(_10552.y, float2(as_type<half2>(_1581._m0[_10527].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_10527].z)), _10561.x) * _9287)) + (float3(_10561.y, float2(as_type<half2>(_1581._m0[_10531].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_10531].y)), _10570.x) * _9301)) + (float3(_10570.y, float2(as_type<half2>(_1581._m0[_10531].w))) * _9307);
                float4 _8985 = (((float4((_9582 + (float3(float2(as_type<half2>(_1581._m0[_9421].x)), float2(as_type<half2>(_1581._m0[_9421].y)).x) * _9321)) * _9407, _9407) + float4((_9851 + (float3(float2(as_type<half2>(_1581._m0[_9690].x)), float2(as_type<half2>(_1581._m0[_9690].y)).x) * _9321)) * _9676, _9676)) + float4((_10120 + (float3(float2(as_type<half2>(_1581._m0[_9959].x)), float2(as_type<half2>(_1581._m0[_9959].y)).x) * _9321)) * _9945, _9945)) + float4((_10389 + (float3(float2(as_type<half2>(_1581._m0[_10228].x)), float2(as_type<half2>(_1581._m0[_10228].y)).x) * _9321)) * _10214, _10214)) + float4((_10658 + (float3(float2(as_type<half2>(_1581._m0[_10497].x)), float2(as_type<half2>(_1581._m0[_10497].y)).x) * _9321)) * _10483, _10483);
                int3 _10686 = min((_8914 + int3(1, 0, 1)), _9340);
                int _10703 = _9170 + ((_10686.x + (_9346 * (_10686.y + (_9350 * _10686.z)))) * 4);
                float3 _10724 = (((((float3(_10686) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _10734 = dot(_10724 * rsqrt(fast::max(dot(_10724, _10724), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                int _10766 = _10703 + 3;
                float _10752 = ((_9664 * _8918.z) * ((0.25 * (_10734 * _10734)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10766])[1u])).y > 0.5);
                int _10796 = _10703 + 1;
                int _10800 = _10703 + 2;
                float2 _10812 = float2(as_type<half2>(_1581._m0[_10703].y));
                float2 _10821 = float2(as_type<half2>(_1581._m0[_10796].x));
                float2 _10830 = float2(as_type<half2>(_1581._m0[_10796].w));
                float2 _10839 = float2(as_type<half2>(_1581._m0[_10800].z));
                float3 _10927 = (((((((float3(float2(as_type<half2>(_1581._m0[_10703].x)), _10812.x) * 0.2820949852466583251953125) + (float3(_10812.y, float2(as_type<half2>(_1581._m0[_10703].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10703].w)), _10821.x) * _9276)) + (float3(_10821.y, float2(as_type<half2>(_1581._m0[_10796].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_10796].z)), _10830.x) * _9287)) + (float3(_10830.y, float2(as_type<half2>(_1581._m0[_10800].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_10800].y)), _10839.x) * _9301)) + (float3(_10839.y, float2(as_type<half2>(_1581._m0[_10800].w))) * _9307);
                int3 _10955 = min((_8914 + int3(0, 1, 1)), _9340);
                int _10972 = _9170 + ((_10955.x + (_9346 * (_10955.y + (_9350 * _10955.z)))) * 4);
                float3 _10993 = (((((float3(_10955) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _11003 = dot(_10993 * rsqrt(fast::max(dot(_10993, _10993), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                int _11035 = _10972 + 3;
                float _11021 = ((_9933 * _8918.z) * ((0.25 * (_11003 * _11003)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11035])[1u])).y > 0.5);
                int _11065 = _10972 + 1;
                int _11069 = _10972 + 2;
                float2 _11081 = float2(as_type<half2>(_1581._m0[_10972].y));
                float2 _11090 = float2(as_type<half2>(_1581._m0[_11065].x));
                float2 _11099 = float2(as_type<half2>(_1581._m0[_11065].w));
                float2 _11108 = float2(as_type<half2>(_1581._m0[_11069].z));
                float3 _11196 = (((((((float3(float2(as_type<half2>(_1581._m0[_10972].x)), _11081.x) * 0.2820949852466583251953125) + (float3(_11081.y, float2(as_type<half2>(_1581._m0[_10972].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_10972].w)), _11090.x) * _9276)) + (float3(_11090.y, float2(as_type<half2>(_1581._m0[_11065].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_11065].z)), _11099.x) * _9287)) + (float3(_11099.y, float2(as_type<half2>(_1581._m0[_11069].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_11069].y)), _11108.x) * _9301)) + (float3(_11108.y, float2(as_type<half2>(_1581._m0[_11069].w))) * _9307);
                int3 _11224 = min((_8914 + int3(1)), _9340);
                int _11241 = _9170 + ((_11224.x + (_9346 * (_11224.y + (_9350 * _11224.z)))) * 4);
                float3 _11262 = (((((float3(_11224) + float3(0.5)) / _8866) * _8855) * 2.0) - _8855) - _9093;
                float _11272 = dot(_11262 * rsqrt(fast::max(dot(_11262, _11262), 1.0000000133514319600180897396058e-10)), _9193) + 1.0;
                int _11304 = _11241 + 3;
                float _11290 = ((_10202 * _8918.z) * ((0.25 * (_11272 * _11272)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11304])[1u])).y > 0.5);
                int _11334 = _11241 + 1;
                int _11338 = _11241 + 2;
                float2 _11350 = float2(as_type<half2>(_1581._m0[_11241].y));
                float2 _11359 = float2(as_type<half2>(_1581._m0[_11334].x));
                float2 _11368 = float2(as_type<half2>(_1581._m0[_11334].w));
                float2 _11377 = float2(as_type<half2>(_1581._m0[_11338].z));
                float3 _11465 = (((((((float3(float2(as_type<half2>(_1581._m0[_11241].x)), _11350.x) * 0.2820949852466583251953125) + (float3(_11350.y, float2(as_type<half2>(_1581._m0[_11241].z))) * _9273)) + (float3(float2(as_type<half2>(_1581._m0[_11241].w)), _11359.x) * _9276)) + (float3(_11359.y, float2(as_type<half2>(_1581._m0[_11334].y))) * _9279)) + (float3(float2(as_type<half2>(_1581._m0[_11334].z)), _11368.x) * _9287)) + (float3(_11368.y, float2(as_type<half2>(_1581._m0[_11338].x))) * _9293)) + (float3(float2(as_type<half2>(_1581._m0[_11338].y)), _11377.x) * _9301)) + (float3(_11377.y, float2(as_type<half2>(_1581._m0[_11338].w))) * _9307);
                float4 _9024 = ((_8985 + float4((_10927 + (float3(float2(as_type<half2>(_1581._m0[_10766].x)), float2(as_type<half2>(_1581._m0[_10766].y)).x) * _9321)) * _10752, _10752)) + float4((_11196 + (float3(float2(as_type<half2>(_1581._m0[_11035].x)), float2(as_type<half2>(_1581._m0[_11035].y)).x) * _9321)) * _11021, _11021)) + float4((_11465 + (float3(float2(as_type<half2>(_1581._m0[_11304].x)), float2(as_type<half2>(_1581._m0[_11304].y)).x) * _9321)) * _11290, _11290);
                float _9028 = _9024.w;
                float3 _25987;
                if (_9028 > 9.9999997473787516355514526367188e-06)
                {
                    _25987 = mix(_25650, (fast::max(_9024.xyz, float3(0.0)) / float3(_9028)) * _9164.z, float3(_25949));
                }
                else
                {
                    _25987 = _25650;
                }
                _25986 = _25987;
            }
            _25660 = _4746 + ((_24901 * (_25650 - _25644)) * _25075);
        }
        else
        {
            _25660 = _4746;
        }
        float3 _25659;
        if (_346._m13.w > 0.5)
        {
            float2 _11503 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _11531 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _11503.y) * _346._m13.x) + _11503.x);
            uint _11533 = _11531 >> uint(2);
            uint _11535 = _11531 & 3u;
            uint _11539 = _3995._m0[_11533][_11535] & 65535u;
            uint _11541 = _3995._m0[_11533][_11535] >> uint(16);
            float3 _25661;
            _25661 = _25660;
            float3 _4863;
            spvUnsafeArray<float2, 3> _12098;
            spvUnsafeArray<float2, 3> _12099;
            spvUnsafeArray<float2, 3> _12454;
            spvUnsafeArray<float2, 3> _12455;
            for (uint _25657 = _11539; _25657 < (_11539 + _11541); _25661 = _4863, _25657++)
            {
                uint _11547 = _25657 / 3u;
                uint _11560 = (_4016._m0[_11547 >> uint(2)][_11547 & 3u] >> ((_25657 - (_11547 * 3u)) * 10u)) & 1023u;
                float3 _11577 = _3860._m0[_11560].xyz - in.m_3867;
                float _11580 = dot(_11577, _11577);
                float _11584 = _11580 * _3860._m0[_11560].w;
                float _11589 = fast::clamp(1.0 - (_11584 * _11584), 0.0, 1.0);
                float3 _11594 = _11577 * rsqrt(fast::max(_11580, 9.9999999392252902907785028219223e-09));
                float _11612 = fast::clamp((dot(-_11594, _3902._m0[_11560].xyz) * _3894._m0[_11560].w) + _3902._m0[_11560].w, 0.0, 1.0);
                float3 _11625 = _3894._m0[_11560].xyz * ((((_11589 * _11589) * _11612) * _11612) / fast::max(_11580, 9.9999997473787516355514526367188e-05));
                float3 _25906;
                if (_4598)
                {
                    float _25843;
                    do
                    {
                        uint _11663 = uint(_346._m21.z);
                        if (_11560 < _11663)
                        {
                            float _11685 = _346._m26[_11560].z * fast::max((_346._m15[_11560] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _11709 = _346._m15[_11560] * float4((in.m_3867 + (_4593 * (_11685 * _346._m25.x))) + (_11594 * (_11685 * _346._m25.y)), 1.0);
                            float _11711 = _11709.w;
                            if (_11711 <= 0.0)
                            {
                                _25843 = 1.0;
                                break;
                            }
                            float3 _11720 = _11709.xyz / float3(_11711);
                            float _11722 = _11720.x;
                            bool _11723 = _11722 < 0.0;
                            bool _11730;
                            if (!_11723)
                            {
                                _11730 = _11722 > 1.0;
                            }
                            else
                            {
                                _11730 = _11723;
                            }
                            bool _11737;
                            if (!_11730)
                            {
                                _11737 = _11720.y < 0.0;
                            }
                            else
                            {
                                _11737 = _11730;
                            }
                            bool _11744;
                            if (!_11737)
                            {
                                _11744 = _11720.y > 1.0;
                            }
                            else
                            {
                                _11744 = _11737;
                            }
                            bool _11751;
                            if (!_11744)
                            {
                                _11751 = _11720.z > 1.0;
                            }
                            else
                            {
                                _11751 = _11744;
                            }
                            if (_11751)
                            {
                                _25843 = 1.0;
                                break;
                            }
                            float _11757 = _11720.z;
                            float2 _11930 = _346._m26[_11560].xy + (_11720.xy * _346._m23.zw);
                            float2 _11943 = _346._m22.xy * 0.5;
                            float4 _11956 = float4(_346._m26[_11560].xy + _11943, (_346._m26[_11560].xy + _346._m23.zw) - _11943);
                            float _25841;
                            do
                            {
                                int _11973 = int(_346._m25.z);
                                if (_11973 > 0)
                                {
                                    float2 _12007 = _346._m22.xy * _346._m25.w;
                                    float _12009 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12017 = 1.0 / float(_11973);
                                    float _25839;
                                    float _25840;
                                    float2 _25842;
                                    _25842 = float2(cos(_12009), sin(_12009));
                                    _25840 = 0.0;
                                    _25839 = 0.0;
                                    for (int _25838 = 0; _25838 < _11973; )
                                    {
                                        float _12028 = (float(_25838) + 0.5) * _12017;
                                        float2 _12032 = _25842 * sqrt(_12028);
                                        float _12035 = 1.0 - (0.5 * _12028);
                                        _25842 = float2((_25842.x * (-0.7373688220977783203125)) - (_25842.y * 0.675490319728851318359375), (_25842.x * 0.675490319728851318359375) + (_25842.y * (-0.7373688220977783203125)));
                                        _25840 += _12035;
                                        _25839 += (_12035 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_11930 + (_12032 * _12007), _11956.xy, _11956.zw), _11757).xy, _11757));
                                        _25838++;
                                        continue;
                                    }
                                    _25841 = _25839 / _25840;
                                    break;
                                }
                                float _25837;
                                do
                                {
                                    int _12114 = int(_346._m22.z);
                                    if (_12114 <= 0)
                                    {
                                        float2 _12124 = fast::clamp(_11930, _11956.xy, _11956.zw);
                                        _25837 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_12124, _11757).xy, _11757);
                                        break;
                                    }
                                    float2 _12137 = (_11930 / _346._m22.xy) + float2(0.5);
                                    float2 _12138 = floor(_12137);
                                    float2 _12143 = _12137 - _12138;
                                    float2 _12146 = _12138 - float2(0.5);
                                    bool _12150 = _12114 == 1;
                                    if (_12150)
                                    {
                                        float2 _12153 = _12143 * 2.0;
                                        _12098[0] = float2(3.0) - _12153;
                                        _12098[1] = float2(1.0) + _12153;
                                        _12099[0] = ((float2(2.0) - _12143) / _12098[0]) - float2(1.0);
                                        _12099[1] = (_12143 / _12098[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12180 = _12143 * 3.0;
                                        _12098[0] = float2(4.0) - _12180;
                                        _12098[1] = float2(7.0);
                                        _12098[2] = float2(1.0) + _12180;
                                        _12099[0] = ((float2(3.0) - (_12143 * 2.0)) / _12098[0]) - float2(2.0);
                                        _12099[1] = (float2(3.0) + _12143) / _12098[1];
                                        _12099[2] = (_12143 / _12098[2]) + float2(2.0);
                                    }
                                    int _26107 = _12150 ? 2 : 3;
                                    int _25827;
                                    float _25830;
                                    _25830 = 0.0;
                                    _25827 = 0;
                                    float _25836;
                                    for (; _25827 < _26107; _25830 = _25836, _25827++)
                                    {
                                        _25836 = _25830;
                                        for (int _25833 = 0; _25833 < _26107; )
                                        {
                                            _25836 += ((_12098[_25833].x * _12098[_25827].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12146 + float2(_12099[_25833].x, _12099[_25827].y)), _11956.xy, _11956.zw), _11757).xy, _11757));
                                            _25833++;
                                            continue;
                                        }
                                    }
                                    _25837 = _25830 * (_12150 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25841 = _25837;
                                break;
                            } while(false);
                            _25843 = _25841;
                            break;
                        }
                        uint _11769 = _11560 - _11663;
                        if (_11769 >= uint(_346._m21.w))
                        {
                            _25843 = 1.0;
                            break;
                        }
                        float _11790 = _346._m27[_11769].w * length(in.m_3867 - _346._m27[_11769].xyz);
                        float3 _11808 = ((in.m_3867 + (_4593 * (_11790 * _346._m25.x))) + (_11594 * (_11790 * _346._m25.y))) - _346._m27[_11769].xyz;
                        float3 _11810 = abs(_11808);
                        float _11812 = _11810.x;
                        float _11814 = _11810.y;
                        bool _11815 = _11812 >= _11814;
                        bool _11823;
                        if (_11815)
                        {
                            _11823 = _11812 >= _11810.z;
                        }
                        else
                        {
                            _11823 = _11815;
                        }
                        float _25807;
                        int _25809;
                        if (_11823)
                        {
                            _25809 = (_11808.x > 0.0) ? 0 : 1;
                            _25807 = _11812;
                        }
                        else
                        {
                            float _11835 = _11810.z;
                            bool _11836 = _11814 >= _11835;
                            int _25810;
                            if (_11836)
                            {
                                _25810 = (_11808.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25810 = (_11808.z > 0.0) ? 4 : 5;
                            }
                            _25809 = _25810;
                            _25807 = _11836 ? _11814 : _11835;
                        }
                        if (_25807 <= 0.0)
                        {
                            _25843 = 1.0;
                            break;
                        }
                        float2 _11873 = float2(dot(_11808, _1258[_25809]), dot(_11808, _1267[_25809])) / float2(_25807 * _346._m24.z);
                        float _11880 = _346._m28[_11769].z + (_346._m28[_11769].w / _25807);
                        if (_11880 > 1.0)
                        {
                            _25843 = 1.0;
                            break;
                        }
                        float2 _11898 = _346._m28[_11769].xy + (float2(float(spvSMod(_25809, 3)), float(_25809 / 3)) * _346._m24.xy);
                        float2 _12286 = _11898 + (float2(0.5 + (0.5 * _11873.x), 0.5 - (0.5 * _11873.y)) * _346._m24.xy);
                        float2 _12299 = _346._m22.xy * 0.5;
                        float4 _12312 = float4(_11898 + _12299, (_11898 + _346._m24.xy) - _12299);
                        float _25825;
                        do
                        {
                            int _12329 = int(_346._m25.z);
                            if (_12329 > 0)
                            {
                                float2 _12363 = _346._m22.xy * _346._m25.w;
                                float _12365 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12373 = 1.0 / float(_12329);
                                float _25823;
                                float _25824;
                                float2 _25826;
                                _25826 = float2(cos(_12365), sin(_12365));
                                _25824 = 0.0;
                                _25823 = 0.0;
                                for (int _25822 = 0; _25822 < _12329; )
                                {
                                    float _12384 = (float(_25822) + 0.5) * _12373;
                                    float2 _12388 = _25826 * sqrt(_12384);
                                    float _12391 = 1.0 - (0.5 * _12384);
                                    _25826 = float2((_25826.x * (-0.7373688220977783203125)) - (_25826.y * 0.675490319728851318359375), (_25826.x * 0.675490319728851318359375) + (_25826.y * (-0.7373688220977783203125)));
                                    _25824 += _12391;
                                    _25823 += (_12391 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12286 + (_12388 * _12363), _12312.xy, _12312.zw), _11880).xy, _11880));
                                    _25822++;
                                    continue;
                                }
                                _25825 = _25823 / _25824;
                                break;
                            }
                            float _25821;
                            do
                            {
                                int _12470 = int(_346._m22.z);
                                if (_12470 <= 0)
                                {
                                    _25821 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12286, _12312.xy, _12312.zw), _11880).xy, _11880);
                                    break;
                                }
                                float2 _12493 = (_12286 / _346._m22.xy) + float2(0.5);
                                float2 _12494 = floor(_12493);
                                float2 _12499 = _12493 - _12494;
                                float2 _12502 = _12494 - float2(0.5);
                                bool _12506 = _12470 == 1;
                                if (_12506)
                                {
                                    float2 _12509 = _12499 * 2.0;
                                    _12454[0] = float2(3.0) - _12509;
                                    _12454[1] = float2(1.0) + _12509;
                                    _12455[0] = ((float2(2.0) - _12499) / _12454[0]) - float2(1.0);
                                    _12455[1] = (_12499 / _12454[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12536 = _12499 * 3.0;
                                    _12454[0] = float2(4.0) - _12536;
                                    _12454[1] = float2(7.0);
                                    _12454[2] = float2(1.0) + _12536;
                                    _12455[0] = ((float2(3.0) - (_12499 * 2.0)) / _12454[0]) - float2(2.0);
                                    _12455[1] = (float2(3.0) + _12499) / _12454[1];
                                    _12455[2] = (_12499 / _12454[2]) + float2(2.0);
                                }
                                int _26110 = _12506 ? 2 : 3;
                                int _25811;
                                float _25814;
                                _25814 = 0.0;
                                _25811 = 0;
                                float _25820;
                                for (; _25811 < _26110; _25814 = _25820, _25811++)
                                {
                                    _25820 = _25814;
                                    for (int _25817 = 0; _25817 < _26110; )
                                    {
                                        _25820 += ((_12454[_25817].x * _12454[_25811].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12502 + float2(_12455[_25817].x, _12455[_25811].y)), _12312.xy, _12312.zw), _11880).xy, _11880));
                                        _25817++;
                                        continue;
                                    }
                                }
                                _25821 = _25814 * (_12506 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25825 = _25821;
                            break;
                        } while(false);
                        _25843 = _25825;
                        break;
                    } while(false);
                    _25906 = _11625 * _25843;
                }
                else
                {
                    _25906 = _11625;
                }
                float _4834 = dot(_24920, _11594);
                _4863 = _25661 + (((_24901 * fast::max(_4834, 0.0)) * _25906) + (_25906 * ((powr(fast::max(dot(_24920, fast::normalize(_11594 + _4582)), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4834))));
            }
            _25659 = _25661;
        }
        else
        {
            _25659 = _25660;
        }
        _25658 = _25659;
    }
    else
    {
        float4 _24761;
        if (_4251)
        {
            float4 _24745;
            if (_23994.x > 0.0)
            {
                _24745 = _4661.sample(_2833, _24013, gradient2d(_24032.xy, _24032.zw)) * _23994.x;
            }
            else
            {
                _24745 = float4(0.0);
            }
            float4 _24759;
            if (_23994.y > 0.0)
            {
                _24759 = _24745 + (_4661.sample(_2833, _24057, gradient2d(_24077.xy, _24077.zw)) * _23994.y);
            }
            else
            {
                _24759 = _24745;
            }
            float4 _24760;
            if (_23994.z > 0.0)
            {
                _24760 = _24759 + (_4661.sample(_2833, _24104, gradient2d(_24126.xy, _24126.zw)) * _23994.z);
            }
            else
            {
                _24760 = _24759;
            }
            _24761 = _24760;
        }
        else
        {
            _24761 = _4661.sample(_2833, _4247);
        }
        float _4890 = fast::clamp((_3176._m4.x * _24761.z) * in.m_4886.y, 0.0, 1.0);
        float _4901 = fast::clamp((_3176._m4.y * _24761.y) * in.m_4886.x, 0.04500000178813934326171875, 1.0);
        float _24892;
        float _24910;
        if (_24778 > 0.0)
        {
            _24910 = mix(_4890, _24843.y, _24778);
            _24892 = mix(_4901, fast::max(_24843.x, 0.04500000178813934326171875), _24778);
        }
        else
        {
            _24910 = _4890;
            _24892 = _4901;
        }
        float _4920 = _24892 * _24892;
        float3 _4925 = _24901 * (1.0 - _24910);
        float3 _4931 = mix(float3(0.039999999105930328369140625), _24901, float3(_24910));
        bool _4935 = _24146 > 0.0;
        float3 _24957;
        if (_4935)
        {
            float3 _4940 = dfdx(in.m_3867);
            float3 _4942 = dfdy(in.m_3867);
            float3 _4943 = cross(_4940, _4942);
            float3 _24958;
            if (dot(_4943, _4943) > 9.9999996826552253889678874634872e-21)
            {
                _24958 = fast::normalize((fast::normalize(_4943) * ((dot(_4943, _4582) < 0.0) ? (-1.0) : 1.0)) + (_24920 - _4347));
            }
            else
            {
                _24958 = _24920;
            }
            _24957 = _24958;
        }
        else
        {
            _24957 = _24920;
        }
        float _4969 = fast::max(dot(_24957, _4582), 9.9999997473787516355514526367188e-05);
        float _4978 = dot(_24957, _4575);
        float _4979 = fast::clamp(_4978, 0.0, 1.0);
        float _4984 = fast::clamp(dot(_24957, _4587), 0.0, 1.0);
        float _4989 = fast::clamp(dot(_4582, _4587), 0.0, 1.0);
        float _24961;
        float _24962;
        if (_4935)
        {
            _24962 = fast::max(_4969, 0.5);
            _24961 = fast::max(_4989, 0.5);
        }
        else
        {
            _24962 = _4969;
            _24961 = _4989;
        }
        float3 _12699 = float3(1.0) - _4931;
        float3 _12702 = _4931 + (_12699 * powr(1.0 - _24961, 5.0));
        float _12709 = _4920 * _4920;
        float _12714 = _12709 - 1.0;
        float _12716 = ((_4984 * _4984) * _12714) + 1.0;
        float _12736 = 1.0 - _12709;
        float _12740 = sqrt(((_24962 * _24962) * _12736) + _12709);
        float3 _5035 = (((((float3(1.0) - _12702) * _4925) * fast::clamp(dot(_24920, _4575), 0.0, 1.0)) + (((_12702 * ((_12709 / ((3.1415927410125732421875 * _12716) * _12716)) * (0.5 / fast::max((_4979 * _12740) + (_24962 * sqrt(((_4979 * _4979) * _12736) + _12709)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4979)) * _4624) * _24973;
        float3 _25089;
        if (_4935)
        {
            _25089 = _5035 + (((((_4925 * _4624) * _24973) * _24146) * fast::clamp(-_4978, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4582, _4575), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25089 = _5035;
        }
        bool _5070 = _346._m29.x > 0.5;
        float3 _25011;
        float2 _25035;
        float3 _25047;
        if (_5070)
        {
            float4 _12773 = _2932.sample(_2934, (((float2(_24962, _24892) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _12832 = (_346._m29.z * _24920.x) - (_346._m29.w * _24920.z);
            float _12845 = (_346._m29.w * _24920.x) + (_346._m29.z * _24920.z);
            float _12863 = 1.09254801273345947265625 * _12832;
            spvUnsafeArray<float, 9> _22238 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24920.y, 0.48860299587249755859375 * _12845, 0.48860299587249755859375 * _12832, _12863 * _24920.y, (1.09254801273345947265625 * _24920.y) * _12845, 0.3153919875621795654296875 * (((3.0 * _12845) * _12845) - 1.0), _12863 * _12845, 0.546274006366729736328125 * ((_12832 * _12832) - (_24920.y * _24920.y)) });
            spvUnsafeArray<float, 9> _12777 = _22238;
            float3 _24993;
            _24993 = float3(0.0);
            for (int _24992 = 0; _24992 < 9; )
            {
                _24993 += (_2831.read(uint2((int2(496, 256) + int2(_24992, 0))), 0).xyz * _12777[_24992]);
                _24992++;
                continue;
            }
            float3 _5087 = reflect(-_4582, _24957);
            float _12958 = _5087.x;
            float _12963 = _5087.z;
            float2 _12995 = float2((precise::atan2((_346._m29.z * _12958) - (_346._m29.w * _12963), -((_346._m29.w * _12958) + (_346._m29.z * _12963))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5087.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _12927 = _24892 * 5.0;
            int _12930 = min(int(_12927), 4);
            float2 _13016 = (_12995 * float2(_2888[_12930].zw)) - float2(0.5);
            float2 _13018 = floor(_13016);
            float2 _13021 = _13016 - _13018;
            int _13024 = int(_13018.x);
            int _13027 = int(_13018.y);
            int _24996;
            if (_13024 < 0)
            {
                _24996 = _13024 + _2888[_12930].z;
            }
            else
            {
                _24996 = _13024;
            }
            int _24997;
            if (_24996 >= _2888[_12930].z)
            {
                _24997 = _24996 - _2888[_12930].z;
            }
            else
            {
                _24997 = _24996;
            }
            int _13047 = _24997 + 1;
            int _26111 = (_13047 == _2888[_12930].z) ? 0 : _13047;
            int _13062 = min((_13027 + 1), (_2888[_12930].w - 1));
            int _13064 = max(_13027, 0);
            float3 _13117 = float3(_13021.x);
            int _12937 = _12930 + 1;
            float2 _13149 = (_12995 * float2(_2888[_12937].zw)) - float2(0.5);
            float2 _13151 = floor(_13149);
            float2 _13154 = _13149 - _13151;
            int _13157 = int(_13151.x);
            int _13160 = int(_13151.y);
            int _25003;
            if (_13157 < 0)
            {
                _25003 = _13157 + _2888[_12937].z;
            }
            else
            {
                _25003 = _13157;
            }
            int _25004;
            if (_25003 >= _2888[_12937].z)
            {
                _25004 = _25003 - _2888[_12937].z;
            }
            else
            {
                _25004 = _25003;
            }
            int _13180 = _25004 + 1;
            int _26112 = (_13180 == _2888[_12937].z) ? 0 : _13180;
            int _13195 = min((_13160 + 1), (_2888[_12937].w - 1));
            int _13197 = max(_13160, 0);
            float3 _13250 = float3(_13154.x);
            float3 _12952 = mix(mix(mix(_2831.read(uint2((_2888[_12930].xy + int2(_24997, _13064))), 0).xyz, _2831.read(uint2((_2888[_12930].xy + int2(_26111, _13064))), 0).xyz, _13117), mix(_2831.read(uint2((_2888[_12930].xy + int2(_24997, _13062))), 0).xyz, _2831.read(uint2((_2888[_12930].xy + int2(_26111, _13062))), 0).xyz, _13117), float3(_13021.y)), mix(mix(_2831.read(uint2((_2888[_12937].xy + int2(_25004, _13197))), 0).xyz, _2831.read(uint2((_2888[_12937].xy + int2(_26112, _13197))), 0).xyz, _13250), mix(_2831.read(uint2((_2888[_12937].xy + int2(_25004, _13195))), 0).xyz, _2831.read(uint2((_2888[_12937].xy + int2(_26112, _13195))), 0).xyz, _13250), float3(_13154.y)), float3(_12927 - float(_12930))) * _346._m29.y;
            _25047 = fast::max(_24993, float3(0.0)) * _346._m29.y;
            _25035 = _12773.xy;
            _25011 = _12952;
        }
        else
        {
            float4 _13268 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _24892) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13270 = _13268.x;
            float3 _13305 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24920.y * 0.5) + 0.5)) * _346._m8.w;
            _25047 = _13305;
            _25035 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13270 * _13270, exp2((-9.27999973297119140625) * _24962)) * _13270) + _13268.y)) + _13268.zw;
            _25011 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4582, _24957).y * 0.5) + 0.5)) * _346._m8.w, _13305, float3(_24892));
        }
        bool _5119;
        if (_4628)
        {
            _5119 = _346._m33.z > 0.5;
        }
        else
        {
            _5119 = _4628;
        }
        float3 _25056;
        if (_5119)
        {
            float3 _25032;
            do
            {
                float _13384 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4593, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24892));
                if (_13384 <= 0.0)
                {
                    _25032 = _25011;
                    break;
                }
                float4 _13409 = _346._m30 * float4(in.m_3867 + ((_24920 - (_346._m31.xyz * dot(_24920, _346._m31.xyz))) * _346._m32.w), 1.0);
                float2 _13422 = ((float2(_13409.x, -_13409.y) / float2(_13409.w)) * 0.5) + float2(0.5);
                float _13426 = _346._m32.z * _24892;
                float3 _25030;
                float _25031;
                _25031 = 0.0;
                _25030 = float3(0.0);
                for (int _25029 = 0; _25029 < 12; )
                {
                    float _13433 = float(_25029);
                    float _13441 = _13433 * 2.3999631404876708984375;
                    float2 _13453 = _13422 + (float2(cos(_13441) * _346._m33.y, sin(_13441)) * (sqrt((_13433 + 0.5) * 0.083333335816860198974609375) * _13426));
                    float2 _13458 = fast::min(_13453, float2(1.0) - _13453);
                    float _13464 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13458.x, _13458.y));
                    float4 _13472 = _4180.sample(_2833, fast::clamp(_13453, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13474 = _13472.xyz;
                    _25031 += (_13472.w * _13464);
                    _25030 += ((_13474 / (float3(1.0) - fast::min(_13474, float3(0.99500000476837158203125)))) * _13464);
                    _25029++;
                    continue;
                }
                _25032 = mix(_25011, (_25030 * float3(0.083333335816860198974609375)) + (_25011 * (1.0 - (_25031 * 0.083333335816860198974609375))), float3(_13384));
                break;
            } while(false);
            _25056 = _25032;
        }
        else
        {
            _25056 = _25011;
        }
        float3 _5139 = (_4931 * _25035.x) + float3(_25035.y);
        float3 _5144 = (float3(1.0) - _5139) * _4925;
        float3 _5155 = _25089 + (((_5144 * _25047) + (_5139 * _25056)) * _25075);
        float3 _25584;
        if ((_346._m34.x + _346._m34.y) > 0.5)
        {
            float3 _25097;
            if (_346._m34.y > 0.5)
            {
                int _13630 = int(_346._m34.y);
                int _13633 = int(_346._m34.x);
                float3 _25096;
                _25096 = _25047;
                float3 _25956;
                for (int _25095 = 0; _25095 < _13630; _25096 = _25956, _25095++)
                {
                    int _13645 = 8 * (_13633 + _25095);
                    float4 _13854 = as_type<float4>(_1581._m0[_13645 + 3]);
                    float4 _13898 = as_type<float4>(_1581._m0[_13645]);
                    float4 _13904 = as_type<float4>(_1581._m0[_13645 + 1]);
                    float4 _13910 = as_type<float4>(_1581._m0[_13645 + 2]);
                    float3 _13872 = _13898.xyz;
                    float _13876 = _13898.w;
                    float3 _13879 = _13904.xyz;
                    float _13883 = _13904.w;
                    float3 _13886 = _13910.xyz;
                    float _13890 = _13910.w;
                    float3 _13892 = float3(dot(_13872, in.m_3867) + _13876, dot(_13879, in.m_3867) + _13883, dot(_13886, in.m_3867) + _13890);
                    float3 _13654 = _13854.xyz;
                    float _13656 = _13854.w;
                    float _25626;
                    do
                    {
                        float3 _13922 = _13654 - abs(_13892);
                        float _13930 = fast::min(_13922.x, fast::min(_13922.y, _13922.z));
                        if (_13930 <= 0.0)
                        {
                            _25626 = 0.0;
                            break;
                        }
                        if (_13656 <= 0.0)
                        {
                            _25626 = 1.0;
                            break;
                        }
                        float _13942 = fast::min(_13930 / _13656, 1.0);
                        _25626 = (_13942 * _13942) * (3.0 - (2.0 * _13942));
                        break;
                    } while(false);
                    if (_25626 <= 0.0)
                    {
                        _25956 = _25096;
                        continue;
                    }
                    float3 _13665 = as_type<float4>(_1581._m0[_13645 + 4]).xyz;
                    float4 _13963 = as_type<float4>(_1581._m0[_13645 + 5]);
                    int _13969 = int(((device uint*)&_1581._m0[_13645 + 6])[0u]);
                    float _13979 = dot(_13872, _24920);
                    float _13985 = dot(_13879, _24920);
                    float _13991 = dot(_13886, _24920);
                    float3 _13992 = float3(_13979, _13985, _13991);
                    float3 _13685 = (in.m_3867 + (_24920 * _13963.x)) + (_4582 * _13963.y);
                    float3 _13704 = fast::clamp((((float3(dot(_13872, _13685) + _13876, dot(_13879, _13685) + _13883, dot(_13886, _13685) + _13890) + _13654) / fast::max(_13654 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _13665) - float3(0.5), float3(0.0), _13665 - float3(1.0));
                    int3 _13706 = int3(_13665);
                    int3 _13713 = min(int3(_13704), max((_13706 - int3(2)), int3(0)));
                    float3 _13717 = _13704 - float3(_13713);
                    float _14072 = 0.48860299587249755859375 * _13985;
                    float _14075 = 0.48860299587249755859375 * _13991;
                    float _14078 = 0.48860299587249755859375 * _13979;
                    float _14083 = 1.09254801273345947265625 * _13979;
                    float _14086 = _14083 * _13985;
                    float _14092 = (1.09254801273345947265625 * _13985) * _13991;
                    float _14100 = 0.3153919875621795654296875 * (((3.0 * _13991) * _13991) - 1.0);
                    float _14106 = _14083 * _13991;
                    float _14120 = 0.546274006366729736328125 * ((_13979 * _13979) - (_13985 * _13985));
                    int3 _14139 = _13706 - int3(1);
                    int3 _14140 = min(_13713, _14139);
                    int _14145 = _13706.x;
                    int _14149 = _13706.y;
                    int _14157 = _13969 + ((_14140.x + (_14145 * (_14140.y + (_14149 * _14140.z)))) * 4);
                    float3 _14160 = float3(1.0) - _13717;
                    float3 _14178 = (((((float3(_14140) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _14188 = dot(_14178 * rsqrt(fast::max(dot(_14178, _14178), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    float _14191 = _14160.x;
                    float _14193 = _14160.y;
                    float _14194 = _14191 * _14193;
                    float _14196 = _14160.z;
                    int _14220 = _14157 + 3;
                    float _14206 = ((_14194 * _14196) * ((0.25 * (_14188 * _14188)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14220])[1u])).y > 0.5);
                    int _14250 = _14157 + 1;
                    int _14254 = _14157 + 2;
                    float2 _14266 = float2(as_type<half2>(_1581._m0[_14157].y));
                    float2 _14275 = float2(as_type<half2>(_1581._m0[_14250].x));
                    float2 _14284 = float2(as_type<half2>(_1581._m0[_14250].w));
                    float2 _14293 = float2(as_type<half2>(_1581._m0[_14254].z));
                    float3 _14381 = (((((((float3(float2(as_type<half2>(_1581._m0[_14157].x)), _14266.x) * 0.2820949852466583251953125) + (float3(_14266.y, float2(as_type<half2>(_1581._m0[_14157].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14157].w)), _14275.x) * _14075)) + (float3(_14275.y, float2(as_type<half2>(_1581._m0[_14250].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_14250].z)), _14284.x) * _14086)) + (float3(_14284.y, float2(as_type<half2>(_1581._m0[_14254].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_14254].y)), _14293.x) * _14100)) + (float3(_14293.y, float2(as_type<half2>(_1581._m0[_14254].w))) * _14106);
                    int3 _14409 = min((_13713 + int3(1, 0, 0)), _14139);
                    int _14426 = _13969 + ((_14409.x + (_14145 * (_14409.y + (_14149 * _14409.z)))) * 4);
                    float3 _14447 = (((((float3(_14409) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _14457 = dot(_14447 * rsqrt(fast::max(dot(_14447, _14447), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    float _14463 = _13717.x * _14193;
                    int _14489 = _14426 + 3;
                    float _14475 = ((_14463 * _14196) * ((0.25 * (_14457 * _14457)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14489])[1u])).y > 0.5);
                    int _14519 = _14426 + 1;
                    int _14523 = _14426 + 2;
                    float2 _14535 = float2(as_type<half2>(_1581._m0[_14426].y));
                    float2 _14544 = float2(as_type<half2>(_1581._m0[_14519].x));
                    float2 _14553 = float2(as_type<half2>(_1581._m0[_14519].w));
                    float2 _14562 = float2(as_type<half2>(_1581._m0[_14523].z));
                    float3 _14650 = (((((((float3(float2(as_type<half2>(_1581._m0[_14426].x)), _14535.x) * 0.2820949852466583251953125) + (float3(_14535.y, float2(as_type<half2>(_1581._m0[_14426].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14426].w)), _14544.x) * _14075)) + (float3(_14544.y, float2(as_type<half2>(_1581._m0[_14519].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_14519].z)), _14553.x) * _14086)) + (float3(_14553.y, float2(as_type<half2>(_1581._m0[_14523].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_14523].y)), _14562.x) * _14100)) + (float3(_14562.y, float2(as_type<half2>(_1581._m0[_14523].w))) * _14106);
                    int3 _14678 = min((_13713 + int3(0, 1, 0)), _14139);
                    int _14695 = _13969 + ((_14678.x + (_14145 * (_14678.y + (_14149 * _14678.z)))) * 4);
                    float3 _14716 = (((((float3(_14678) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _14726 = dot(_14716 * rsqrt(fast::max(dot(_14716, _14716), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    float _14732 = _14191 * _13717.y;
                    int _14758 = _14695 + 3;
                    float _14744 = ((_14732 * _14196) * ((0.25 * (_14726 * _14726)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14758])[1u])).y > 0.5);
                    int _14788 = _14695 + 1;
                    int _14792 = _14695 + 2;
                    float2 _14804 = float2(as_type<half2>(_1581._m0[_14695].y));
                    float2 _14813 = float2(as_type<half2>(_1581._m0[_14788].x));
                    float2 _14822 = float2(as_type<half2>(_1581._m0[_14788].w));
                    float2 _14831 = float2(as_type<half2>(_1581._m0[_14792].z));
                    float3 _14919 = (((((((float3(float2(as_type<half2>(_1581._m0[_14695].x)), _14804.x) * 0.2820949852466583251953125) + (float3(_14804.y, float2(as_type<half2>(_1581._m0[_14695].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14695].w)), _14813.x) * _14075)) + (float3(_14813.y, float2(as_type<half2>(_1581._m0[_14788].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_14788].z)), _14822.x) * _14086)) + (float3(_14822.y, float2(as_type<half2>(_1581._m0[_14792].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_14792].y)), _14831.x) * _14100)) + (float3(_14831.y, float2(as_type<half2>(_1581._m0[_14792].w))) * _14106);
                    int3 _14947 = min((_13713 + int3(1, 1, 0)), _14139);
                    int _14964 = _13969 + ((_14947.x + (_14145 * (_14947.y + (_14149 * _14947.z)))) * 4);
                    float3 _14985 = (((((float3(_14947) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _14995 = dot(_14985 * rsqrt(fast::max(dot(_14985, _14985), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    float _15001 = _13717.x * _13717.y;
                    int _15027 = _14964 + 3;
                    float _15013 = ((_15001 * _14196) * ((0.25 * (_14995 * _14995)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15027])[1u])).y > 0.5);
                    int _15057 = _14964 + 1;
                    int _15061 = _14964 + 2;
                    float2 _15073 = float2(as_type<half2>(_1581._m0[_14964].y));
                    float2 _15082 = float2(as_type<half2>(_1581._m0[_15057].x));
                    float2 _15091 = float2(as_type<half2>(_1581._m0[_15057].w));
                    float2 _15100 = float2(as_type<half2>(_1581._m0[_15061].z));
                    float3 _15188 = (((((((float3(float2(as_type<half2>(_1581._m0[_14964].x)), _15073.x) * 0.2820949852466583251953125) + (float3(_15073.y, float2(as_type<half2>(_1581._m0[_14964].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_14964].w)), _15082.x) * _14075)) + (float3(_15082.y, float2(as_type<half2>(_1581._m0[_15057].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_15057].z)), _15091.x) * _14086)) + (float3(_15091.y, float2(as_type<half2>(_1581._m0[_15061].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_15061].y)), _15100.x) * _14100)) + (float3(_15100.y, float2(as_type<half2>(_1581._m0[_15061].w))) * _14106);
                    int3 _15216 = min((_13713 + int3(0, 0, 1)), _14139);
                    int _15233 = _13969 + ((_15216.x + (_14145 * (_15216.y + (_14149 * _15216.z)))) * 4);
                    float3 _15254 = (((((float3(_15216) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _15264 = dot(_15254 * rsqrt(fast::max(dot(_15254, _15254), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    int _15296 = _15233 + 3;
                    float _15282 = ((_14194 * _13717.z) * ((0.25 * (_15264 * _15264)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15296])[1u])).y > 0.5);
                    int _15326 = _15233 + 1;
                    int _15330 = _15233 + 2;
                    float2 _15342 = float2(as_type<half2>(_1581._m0[_15233].y));
                    float2 _15351 = float2(as_type<half2>(_1581._m0[_15326].x));
                    float2 _15360 = float2(as_type<half2>(_1581._m0[_15326].w));
                    float2 _15369 = float2(as_type<half2>(_1581._m0[_15330].z));
                    float3 _15457 = (((((((float3(float2(as_type<half2>(_1581._m0[_15233].x)), _15342.x) * 0.2820949852466583251953125) + (float3(_15342.y, float2(as_type<half2>(_1581._m0[_15233].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15233].w)), _15351.x) * _14075)) + (float3(_15351.y, float2(as_type<half2>(_1581._m0[_15326].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_15326].z)), _15360.x) * _14086)) + (float3(_15360.y, float2(as_type<half2>(_1581._m0[_15330].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_15330].y)), _15369.x) * _14100)) + (float3(_15369.y, float2(as_type<half2>(_1581._m0[_15330].w))) * _14106);
                    float4 _13784 = (((float4((_14381 + (float3(float2(as_type<half2>(_1581._m0[_14220].x)), float2(as_type<half2>(_1581._m0[_14220].y)).x) * _14120)) * _14206, _14206) + float4((_14650 + (float3(float2(as_type<half2>(_1581._m0[_14489].x)), float2(as_type<half2>(_1581._m0[_14489].y)).x) * _14120)) * _14475, _14475)) + float4((_14919 + (float3(float2(as_type<half2>(_1581._m0[_14758].x)), float2(as_type<half2>(_1581._m0[_14758].y)).x) * _14120)) * _14744, _14744)) + float4((_15188 + (float3(float2(as_type<half2>(_1581._m0[_15027].x)), float2(as_type<half2>(_1581._m0[_15027].y)).x) * _14120)) * _15013, _15013)) + float4((_15457 + (float3(float2(as_type<half2>(_1581._m0[_15296].x)), float2(as_type<half2>(_1581._m0[_15296].y)).x) * _14120)) * _15282, _15282);
                    int3 _15485 = min((_13713 + int3(1, 0, 1)), _14139);
                    int _15502 = _13969 + ((_15485.x + (_14145 * (_15485.y + (_14149 * _15485.z)))) * 4);
                    float3 _15523 = (((((float3(_15485) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _15533 = dot(_15523 * rsqrt(fast::max(dot(_15523, _15523), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    int _15565 = _15502 + 3;
                    float _15551 = ((_14463 * _13717.z) * ((0.25 * (_15533 * _15533)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15565])[1u])).y > 0.5);
                    int _15595 = _15502 + 1;
                    int _15599 = _15502 + 2;
                    float2 _15611 = float2(as_type<half2>(_1581._m0[_15502].y));
                    float2 _15620 = float2(as_type<half2>(_1581._m0[_15595].x));
                    float2 _15629 = float2(as_type<half2>(_1581._m0[_15595].w));
                    float2 _15638 = float2(as_type<half2>(_1581._m0[_15599].z));
                    float3 _15726 = (((((((float3(float2(as_type<half2>(_1581._m0[_15502].x)), _15611.x) * 0.2820949852466583251953125) + (float3(_15611.y, float2(as_type<half2>(_1581._m0[_15502].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15502].w)), _15620.x) * _14075)) + (float3(_15620.y, float2(as_type<half2>(_1581._m0[_15595].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_15595].z)), _15629.x) * _14086)) + (float3(_15629.y, float2(as_type<half2>(_1581._m0[_15599].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_15599].y)), _15638.x) * _14100)) + (float3(_15638.y, float2(as_type<half2>(_1581._m0[_15599].w))) * _14106);
                    int3 _15754 = min((_13713 + int3(0, 1, 1)), _14139);
                    int _15771 = _13969 + ((_15754.x + (_14145 * (_15754.y + (_14149 * _15754.z)))) * 4);
                    float3 _15792 = (((((float3(_15754) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _15802 = dot(_15792 * rsqrt(fast::max(dot(_15792, _15792), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    int _15834 = _15771 + 3;
                    float _15820 = ((_14732 * _13717.z) * ((0.25 * (_15802 * _15802)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15834])[1u])).y > 0.5);
                    int _15864 = _15771 + 1;
                    int _15868 = _15771 + 2;
                    float2 _15880 = float2(as_type<half2>(_1581._m0[_15771].y));
                    float2 _15889 = float2(as_type<half2>(_1581._m0[_15864].x));
                    float2 _15898 = float2(as_type<half2>(_1581._m0[_15864].w));
                    float2 _15907 = float2(as_type<half2>(_1581._m0[_15868].z));
                    float3 _15995 = (((((((float3(float2(as_type<half2>(_1581._m0[_15771].x)), _15880.x) * 0.2820949852466583251953125) + (float3(_15880.y, float2(as_type<half2>(_1581._m0[_15771].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_15771].w)), _15889.x) * _14075)) + (float3(_15889.y, float2(as_type<half2>(_1581._m0[_15864].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_15864].z)), _15898.x) * _14086)) + (float3(_15898.y, float2(as_type<half2>(_1581._m0[_15868].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_15868].y)), _15907.x) * _14100)) + (float3(_15907.y, float2(as_type<half2>(_1581._m0[_15868].w))) * _14106);
                    int3 _16023 = min((_13713 + int3(1)), _14139);
                    int _16040 = _13969 + ((_16023.x + (_14145 * (_16023.y + (_14149 * _16023.z)))) * 4);
                    float3 _16061 = (((((float3(_16023) + float3(0.5)) / _13665) * _13654) * 2.0) - _13654) - _13892;
                    float _16071 = dot(_16061 * rsqrt(fast::max(dot(_16061, _16061), 1.0000000133514319600180897396058e-10)), _13992) + 1.0;
                    int _16103 = _16040 + 3;
                    float _16089 = ((_15001 * _13717.z) * ((0.25 * (_16071 * _16071)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_16103])[1u])).y > 0.5);
                    int _16133 = _16040 + 1;
                    int _16137 = _16040 + 2;
                    float2 _16149 = float2(as_type<half2>(_1581._m0[_16040].y));
                    float2 _16158 = float2(as_type<half2>(_1581._m0[_16133].x));
                    float2 _16167 = float2(as_type<half2>(_1581._m0[_16133].w));
                    float2 _16176 = float2(as_type<half2>(_1581._m0[_16137].z));
                    float3 _16264 = (((((((float3(float2(as_type<half2>(_1581._m0[_16040].x)), _16149.x) * 0.2820949852466583251953125) + (float3(_16149.y, float2(as_type<half2>(_1581._m0[_16040].z))) * _14072)) + (float3(float2(as_type<half2>(_1581._m0[_16040].w)), _16158.x) * _14075)) + (float3(_16158.y, float2(as_type<half2>(_1581._m0[_16133].y))) * _14078)) + (float3(float2(as_type<half2>(_1581._m0[_16133].z)), _16167.x) * _14086)) + (float3(_16167.y, float2(as_type<half2>(_1581._m0[_16137].x))) * _14092)) + (float3(float2(as_type<half2>(_1581._m0[_16137].y)), _16176.x) * _14100)) + (float3(_16176.y, float2(as_type<half2>(_1581._m0[_16137].w))) * _14106);
                    float4 _13823 = ((_13784 + float4((_15726 + (float3(float2(as_type<half2>(_1581._m0[_15565].x)), float2(as_type<half2>(_1581._m0[_15565].y)).x) * _14120)) * _15551, _15551)) + float4((_15995 + (float3(float2(as_type<half2>(_1581._m0[_15834].x)), float2(as_type<half2>(_1581._m0[_15834].y)).x) * _14120)) * _15820, _15820)) + float4((_16264 + (float3(float2(as_type<half2>(_1581._m0[_16103].x)), float2(as_type<half2>(_1581._m0[_16103].y)).x) * _14120)) * _16089, _16089);
                    float _13827 = _13823.w;
                    float3 _25957;
                    if (_13827 > 9.9999997473787516355514526367188e-06)
                    {
                        _25957 = mix(_25096, (fast::max(_13823.xyz, float3(0.0)) / float3(_13827)) * _13963.z, float3(_25626));
                    }
                    else
                    {
                        _25957 = _25096;
                    }
                    _25956 = _25957;
                }
                _25097 = _25096;
            }
            else
            {
                _25097 = _25047;
            }
            float3 _25325;
            if (_346._m34.x > 0.5)
            {
                float3 _25134;
                if (_5070)
                {
                    float3 _5200 = reflect(-_4582, _24957);
                    float _16329 = _5200.x;
                    float _16334 = _5200.z;
                    float2 _16366 = float2((precise::atan2((_346._m29.z * _16329) - (_346._m29.w * _16334), -((_346._m29.w * _16329) + (_346._m29.z * _16334))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5200.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16298 = _24892 * 5.0;
                    int _16301 = min(int(_16298), 4);
                    float2 _16387 = (_16366 * float2(_2888[_16301].zw)) - float2(0.5);
                    float2 _16389 = floor(_16387);
                    float2 _16392 = _16387 - _16389;
                    int _16395 = int(_16389.x);
                    int _16398 = int(_16389.y);
                    int _25120;
                    if (_16395 < 0)
                    {
                        _25120 = _16395 + _2888[_16301].z;
                    }
                    else
                    {
                        _25120 = _16395;
                    }
                    int _25121;
                    if (_25120 >= _2888[_16301].z)
                    {
                        _25121 = _25120 - _2888[_16301].z;
                    }
                    else
                    {
                        _25121 = _25120;
                    }
                    int _16418 = _25121 + 1;
                    int _26113 = (_16418 == _2888[_16301].z) ? 0 : _16418;
                    int _16433 = min((_16398 + 1), (_2888[_16301].w - 1));
                    int _16435 = max(_16398, 0);
                    float3 _16488 = float3(_16392.x);
                    int _16308 = _16301 + 1;
                    float2 _16520 = (_16366 * float2(_2888[_16308].zw)) - float2(0.5);
                    float2 _16522 = floor(_16520);
                    float2 _16525 = _16520 - _16522;
                    int _16528 = int(_16522.x);
                    int _16531 = int(_16522.y);
                    int _25127;
                    if (_16528 < 0)
                    {
                        _25127 = _16528 + _2888[_16308].z;
                    }
                    else
                    {
                        _25127 = _16528;
                    }
                    int _25128;
                    if (_25127 >= _2888[_16308].z)
                    {
                        _25128 = _25127 - _2888[_16308].z;
                    }
                    else
                    {
                        _25128 = _25127;
                    }
                    int _16551 = _25128 + 1;
                    int _26114 = (_16551 == _2888[_16308].z) ? 0 : _16551;
                    int _16566 = min((_16531 + 1), (_2888[_16308].w - 1));
                    int _16568 = max(_16531, 0);
                    float3 _16621 = float3(_16525.x);
                    float3 _16323 = mix(mix(mix(_2831.read(uint2((_2888[_16301].xy + int2(_25121, _16435))), 0).xyz, _2831.read(uint2((_2888[_16301].xy + int2(_26113, _16435))), 0).xyz, _16488), mix(_2831.read(uint2((_2888[_16301].xy + int2(_25121, _16433))), 0).xyz, _2831.read(uint2((_2888[_16301].xy + int2(_26113, _16433))), 0).xyz, _16488), float3(_16392.y)), mix(mix(_2831.read(uint2((_2888[_16308].xy + int2(_25128, _16568))), 0).xyz, _2831.read(uint2((_2888[_16308].xy + int2(_26114, _16568))), 0).xyz, _16621), mix(_2831.read(uint2((_2888[_16308].xy + int2(_25128, _16566))), 0).xyz, _2831.read(uint2((_2888[_16308].xy + int2(_26114, _16566))), 0).xyz, _16621), float3(_16525.y)), float3(_16298 - float(_16301))) * _346._m29.y;
                    _25134 = _16323;
                }
                else
                {
                    _25134 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4582, _24957).y * 0.5) + 0.5)) * _346._m8.w, _25047, float3(_24892));
                }
                float3 _5220 = reflect(-_4582, _24957);
                int _16687 = int(_346._m34.x);
                float _25150;
                float3 _25216;
                _25216 = float3(0.0);
                _25150 = 0.0;
                float _25970;
                float3 _25971;
                for (int _25149 = 0; _25149 < _16687; _25216 = _25971, _25150 = _25970, _25149++)
                {
                    if (_25150 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _16699 = _25149 * 8;
                    float4 _16814 = as_type<float4>(_1581._m0[_16699]);
                    float4 _16820 = as_type<float4>(_1581._m0[_16699 + 1]);
                    float4 _16826 = as_type<float4>(_1581._m0[_16699 + 2]);
                    float3 _16788 = _16814.xyz;
                    float3 _16795 = _16820.xyz;
                    float3 _16802 = _16826.xyz;
                    float3 _16808 = float3(dot(_16788, in.m_3867) + _16814.w, dot(_16795, in.m_3867) + _16820.w, dot(_16802, in.m_3867) + _16826.w);
                    float4 _16832 = as_type<float4>(_1581._m0[_16699 + 3]);
                    float _16710 = _16832.w;
                    float _25151;
                    do
                    {
                        float3 _16844 = _16832.xyz - abs(_16808);
                        float _16852 = fast::min(_16844.x, fast::min(_16844.y, _16844.z));
                        if (_16852 <= 0.0)
                        {
                            _25151 = 0.0;
                            break;
                        }
                        if (_16710 <= 0.0)
                        {
                            _25151 = 1.0;
                            break;
                        }
                        float _16864 = fast::min(_16852 / _16710, 1.0);
                        _25151 = (_16864 * _16864) * (3.0 - (2.0 * _16864));
                        break;
                    } while(false);
                    if (_25151 <= 0.0)
                    {
                        _25971 = _25216;
                        _25970 = _25150;
                        continue;
                    }
                    float4 _16879 = as_type<float4>(_1581._m0[_16699 + 4]);
                    float4 _16885 = as_type<float4>(_1581._m0[_16699 + 5]);
                    float3 _16908 = float3(dot(_16788, _5220), dot(_16795, _5220), dot(_16802, _5220));
                    float3 _25153;
                    if (_16879.w > 0.5)
                    {
                        float3 _16732 = _16879.xyz;
                        float3 _16938 = -_16732;
                        float3 _16940 = fast::clamp(_16808, _16938, _16732);
                        float3 _16950 = step(float3(9.9999999747524270787835121154785e-07), abs(_16908));
                        float3 _16960 = mix(float3(1000000015047466219876688855040.0), (mix(_16938, _16732, step(float3(0.0), _16908)) - _16940) / mix(float3(9.9999999747524270787835121154785e-07), _16908, _16950), _16950);
                        float3 _16976 = (_16940 + (_16908 * fast::max(fast::min(_16960.x, fast::min(_16960.y, _16960.z)), 0.0))) - _16885.xyz;
                        float3 _25152;
                        if (dot(_16976, _16976) > 9.9999999600419720025001879548654e-13)
                        {
                            _25152 = fast::normalize(_16976);
                        }
                        else
                        {
                            _25152 = _16908;
                        }
                        _25153 = _25152;
                    }
                    else
                    {
                        _25153 = _16908;
                    }
                    int _16993 = int(((device uint*)&_1581._m0[_16699 + 6])[0u]);
                    float2 _17043 = float2((precise::atan2(_25153.x, -_25153.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25153.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17009 = _24892 * 5.0;
                    int _17012 = min(int(_17009), 4);
                    int _17083 = _16993 + _1653[_17012].x;
                    float2 _17090 = (_17043 * float2(_1653[_17012].yz)) - float2(0.5);
                    float2 _17092 = floor(_17090);
                    float2 _17095 = _17090 - _17092;
                    int _17098 = int(_17092.x);
                    int _17101 = int(_17092.y);
                    int _25154;
                    if (_17098 < 0)
                    {
                        _25154 = _17098 + _1653[_17012].y;
                    }
                    else
                    {
                        _25154 = _17098;
                    }
                    int _25155;
                    if (_25154 >= _1653[_17012].y)
                    {
                        _25155 = _25154 - _1653[_17012].y;
                    }
                    else
                    {
                        _25155 = _25154;
                    }
                    int _17121 = _25155 + 1;
                    int _26115 = (_17121 == _1653[_17012].y) ? 0 : _17121;
                    int _17189 = _17083 + (max(_17101, 0) * _1653[_17012].y);
                    int _17191 = _17189 + _25155;
                    int _17193 = _17191 >> 1;
                    uint2 _25161;
                    if ((_17191 & 1) == 0)
                    {
                        _25161 = _1581._m0[_17193].xy;
                    }
                    else
                    {
                        _25161 = _1581._m0[_17193].zw;
                    }
                    int _17229 = _17189 + _26115;
                    int _17231 = _17229 >> 1;
                    uint2 _25163;
                    if ((_17229 & 1) == 0)
                    {
                        _25163 = _1581._m0[_17231].xy;
                    }
                    else
                    {
                        _25163 = _1581._m0[_17231].zw;
                    }
                    int _17265 = _17083 + (min((_17101 + 1), (_1653[_17012].z - 1)) * _1653[_17012].y);
                    int _17267 = _17265 + _25155;
                    int _17269 = _17267 >> 1;
                    uint2 _25166;
                    if ((_17267 & 1) == 0)
                    {
                        _25166 = _1581._m0[_17269].xy;
                    }
                    else
                    {
                        _25166 = _1581._m0[_17269].zw;
                    }
                    int _17305 = _17265 + _26115;
                    int _17307 = _17305 >> 1;
                    uint2 _25167;
                    if ((_17305 & 1) == 0)
                    {
                        _25167 = _1581._m0[_17307].xy;
                    }
                    else
                    {
                        _25167 = _1581._m0[_17307].zw;
                    }
                    float3 _17167 = float3(_17095.x);
                    int _17018 = _17012 + 1;
                    int _17370 = _16993 + _1653[_17018].x;
                    float2 _17377 = (_17043 * float2(_1653[_17018].yz)) - float2(0.5);
                    float2 _17379 = floor(_17377);
                    float2 _17382 = _17377 - _17379;
                    int _17385 = int(_17379.x);
                    int _17388 = int(_17379.y);
                    int _25168;
                    if (_17385 < 0)
                    {
                        _25168 = _17385 + _1653[_17018].y;
                    }
                    else
                    {
                        _25168 = _17385;
                    }
                    int _25169;
                    if (_25168 >= _1653[_17018].y)
                    {
                        _25169 = _25168 - _1653[_17018].y;
                    }
                    else
                    {
                        _25169 = _25168;
                    }
                    int _17408 = _25169 + 1;
                    int _26116 = (_17408 == _1653[_17018].y) ? 0 : _17408;
                    int _17476 = _17370 + (max(_17388, 0) * _1653[_17018].y);
                    int _17478 = _17476 + _25169;
                    int _17480 = _17478 >> 1;
                    uint2 _25175;
                    if ((_17478 & 1) == 0)
                    {
                        _25175 = _1581._m0[_17480].xy;
                    }
                    else
                    {
                        _25175 = _1581._m0[_17480].zw;
                    }
                    int _17516 = _17476 + _26116;
                    int _17518 = _17516 >> 1;
                    uint2 _25177;
                    if ((_17516 & 1) == 0)
                    {
                        _25177 = _1581._m0[_17518].xy;
                    }
                    else
                    {
                        _25177 = _1581._m0[_17518].zw;
                    }
                    int _17552 = _17370 + (min((_17388 + 1), (_1653[_17018].z - 1)) * _1653[_17018].y);
                    int _17554 = _17552 + _25169;
                    int _17556 = _17554 >> 1;
                    uint2 _25180;
                    if ((_17554 & 1) == 0)
                    {
                        _25180 = _1581._m0[_17556].xy;
                    }
                    else
                    {
                        _25180 = _1581._m0[_17556].zw;
                    }
                    int _17592 = _17552 + _26116;
                    int _17594 = _17592 >> 1;
                    uint2 _25181;
                    if ((_17592 & 1) == 0)
                    {
                        _25181 = _1581._m0[_17594].xy;
                    }
                    else
                    {
                        _25181 = _1581._m0[_17594].zw;
                    }
                    float3 _17454 = float3(_17382.x);
                    float3 _16748 = mix(mix(mix(float3(float2(as_type<half2>(_25161.x)), float2(as_type<half2>(_25161.y)).x), float3(float2(as_type<half2>(_25163.x)), float2(as_type<half2>(_25163.y)).x), _17167), mix(float3(float2(as_type<half2>(_25166.x)), float2(as_type<half2>(_25166.y)).x), float3(float2(as_type<half2>(_25167.x)), float2(as_type<half2>(_25167.y)).x), _17167), float3(_17095.y)), mix(mix(float3(float2(as_type<half2>(_25175.x)), float2(as_type<half2>(_25175.y)).x), float3(float2(as_type<half2>(_25177.x)), float2(as_type<half2>(_25177.y)).x), _17454), mix(float3(float2(as_type<half2>(_25180.x)), float2(as_type<half2>(_25180.y)).x), float3(float2(as_type<half2>(_25181.x)), float2(as_type<half2>(_25181.y)).x), _17454), float3(_17382.y)), float3(_17009 - float(_17012))) * _16885.w;
                    float _16752 = _25151 * (1.0 - _25150);
                    _25971 = _25216 + (_16748 * _16752);
                    _25970 = _25150 + _16752;
                }
                float3 _16770 = _25216 + (_25134 * (1.0 - _25150));
                bool _5237;
                if (_4628)
                {
                    _5237 = _346._m33.z > 0.5;
                }
                else
                {
                    _5237 = _4628;
                }
                float3 _25326;
                if (_5237)
                {
                    float3 _25292;
                    do
                    {
                        float _17679 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4593, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24892));
                        if (_17679 <= 0.0)
                        {
                            _25292 = _16770;
                            break;
                        }
                        float4 _17704 = _346._m30 * float4(in.m_3867 + ((_24920 - (_346._m31.xyz * dot(_24920, _346._m31.xyz))) * _346._m32.w), 1.0);
                        float2 _17717 = ((float2(_17704.x, -_17704.y) / float2(_17704.w)) * 0.5) + float2(0.5);
                        float _17721 = _346._m32.z * _24892;
                        float3 _25290;
                        float _25291;
                        _25291 = 0.0;
                        _25290 = float3(0.0);
                        for (int _25289 = 0; _25289 < 12; )
                        {
                            float _17728 = float(_25289);
                            float _17736 = _17728 * 2.3999631404876708984375;
                            float2 _17748 = _17717 + (float2(cos(_17736) * _346._m33.y, sin(_17736)) * (sqrt((_17728 + 0.5) * 0.083333335816860198974609375) * _17721));
                            float2 _17753 = fast::min(_17748, float2(1.0) - _17748);
                            float _17759 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_17753.x, _17753.y));
                            float4 _17767 = _4180.sample(_2833, fast::clamp(_17748, float2(0.0), float2(1.0)), level(0.0));
                            float3 _17769 = _17767.xyz;
                            _25291 += (_17767.w * _17759);
                            _25290 += ((_17769 / (float3(1.0) - fast::min(_17769, float3(0.99500000476837158203125)))) * _17759);
                            _25289++;
                            continue;
                        }
                        _25292 = mix(_16770, (_25290 * float3(0.083333335816860198974609375)) + (_16770 * (1.0 - (_25291 * 0.083333335816860198974609375))), float3(_17679));
                        break;
                    } while(false);
                    _25326 = _25292;
                }
                else
                {
                    _25326 = _16770;
                }
                _25325 = _25326;
            }
            else
            {
                _25325 = _25056;
            }
            _25584 = _5155 + (((_5144 * (_25097 - _25047)) + (_5139 * (_25325 - _25056))) * _25075);
        }
        else
        {
            _25584 = _5155;
        }
        float3 _25662;
        if (_346._m13.w > 0.5)
        {
            float2 _17833 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _17861 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _17833.y) * _346._m13.x) + _17833.x);
            uint _17863 = _17861 >> uint(2);
            uint _17865 = _17861 & 3u;
            uint _17869 = _3995._m0[_17863][_17865] & 65535u;
            uint _17871 = _3995._m0[_17863][_17865] >> uint(16);
            float3 _25583;
            _25583 = _25584;
            float3 _5366;
            spvUnsafeArray<float2, 3> _18428;
            spvUnsafeArray<float2, 3> _18429;
            spvUnsafeArray<float2, 3> _18784;
            spvUnsafeArray<float2, 3> _18785;
            for (uint _25427 = _17869; _25427 < (_17869 + _17871); _25583 = _5366, _25427++)
            {
                uint _17877 = _25427 / 3u;
                uint _17890 = (_4016._m0[_17877 >> uint(2)][_17877 & 3u] >> ((_25427 - (_17877 * 3u)) * 10u)) & 1023u;
                float3 _17907 = _3860._m0[_17890].xyz - in.m_3867;
                float _17910 = dot(_17907, _17907);
                float _17914 = _17910 * _3860._m0[_17890].w;
                float _17919 = fast::clamp(1.0 - (_17914 * _17914), 0.0, 1.0);
                float3 _17924 = _17907 * rsqrt(fast::max(_17910, 9.9999999392252902907785028219223e-09));
                float _17942 = fast::clamp((dot(-_17924, _3902._m0[_17890].xyz) * _3894._m0[_17890].w) + _3902._m0[_17890].w, 0.0, 1.0);
                float3 _17955 = _3894._m0[_17890].xyz * ((((_17919 * _17919) * _17942) * _17942) / fast::max(_17910, 9.9999997473787516355514526367188e-05));
                float3 _25581;
                if (_4598)
                {
                    float _25464;
                    do
                    {
                        uint _17993 = uint(_346._m21.z);
                        if (_17890 < _17993)
                        {
                            float _18015 = _346._m26[_17890].z * fast::max((_346._m15[_17890] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _18039 = _346._m15[_17890] * float4((in.m_3867 + (_4593 * (_18015 * _346._m25.x))) + (_17924 * (_18015 * _346._m25.y)), 1.0);
                            float _18041 = _18039.w;
                            if (_18041 <= 0.0)
                            {
                                _25464 = 1.0;
                                break;
                            }
                            float3 _18050 = _18039.xyz / float3(_18041);
                            float _18052 = _18050.x;
                            bool _18053 = _18052 < 0.0;
                            bool _18060;
                            if (!_18053)
                            {
                                _18060 = _18052 > 1.0;
                            }
                            else
                            {
                                _18060 = _18053;
                            }
                            bool _18067;
                            if (!_18060)
                            {
                                _18067 = _18050.y < 0.0;
                            }
                            else
                            {
                                _18067 = _18060;
                            }
                            bool _18074;
                            if (!_18067)
                            {
                                _18074 = _18050.y > 1.0;
                            }
                            else
                            {
                                _18074 = _18067;
                            }
                            bool _18081;
                            if (!_18074)
                            {
                                _18081 = _18050.z > 1.0;
                            }
                            else
                            {
                                _18081 = _18074;
                            }
                            if (_18081)
                            {
                                _25464 = 1.0;
                                break;
                            }
                            float _18087 = _18050.z;
                            float2 _18260 = _346._m26[_17890].xy + (_18050.xy * _346._m23.zw);
                            float2 _18273 = _346._m22.xy * 0.5;
                            float4 _18286 = float4(_346._m26[_17890].xy + _18273, (_346._m26[_17890].xy + _346._m23.zw) - _18273);
                            float _25462;
                            do
                            {
                                int _18303 = int(_346._m25.z);
                                if (_18303 > 0)
                                {
                                    float2 _18337 = _346._m22.xy * _346._m25.w;
                                    float _18339 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18347 = 1.0 / float(_18303);
                                    float _25460;
                                    float _25461;
                                    float2 _25463;
                                    _25463 = float2(cos(_18339), sin(_18339));
                                    _25461 = 0.0;
                                    _25460 = 0.0;
                                    for (int _25459 = 0; _25459 < _18303; )
                                    {
                                        float _18358 = (float(_25459) + 0.5) * _18347;
                                        float2 _18362 = _25463 * sqrt(_18358);
                                        float _18365 = 1.0 - (0.5 * _18358);
                                        _25463 = float2((_25463.x * (-0.7373688220977783203125)) - (_25463.y * 0.675490319728851318359375), (_25463.x * 0.675490319728851318359375) + (_25463.y * (-0.7373688220977783203125)));
                                        _25461 += _18365;
                                        _25460 += (_18365 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18260 + (_18362 * _18337), _18286.xy, _18286.zw), _18087).xy, _18087));
                                        _25459++;
                                        continue;
                                    }
                                    _25462 = _25460 / _25461;
                                    break;
                                }
                                float _25458;
                                do
                                {
                                    int _18444 = int(_346._m22.z);
                                    if (_18444 <= 0)
                                    {
                                        float2 _18454 = fast::clamp(_18260, _18286.xy, _18286.zw);
                                        _25458 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_18454, _18087).xy, _18087);
                                        break;
                                    }
                                    float2 _18467 = (_18260 / _346._m22.xy) + float2(0.5);
                                    float2 _18468 = floor(_18467);
                                    float2 _18473 = _18467 - _18468;
                                    float2 _18476 = _18468 - float2(0.5);
                                    bool _18480 = _18444 == 1;
                                    if (_18480)
                                    {
                                        float2 _18483 = _18473 * 2.0;
                                        _18428[0] = float2(3.0) - _18483;
                                        _18428[1] = float2(1.0) + _18483;
                                        _18429[0] = ((float2(2.0) - _18473) / _18428[0]) - float2(1.0);
                                        _18429[1] = (_18473 / _18428[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18510 = _18473 * 3.0;
                                        _18428[0] = float2(4.0) - _18510;
                                        _18428[1] = float2(7.0);
                                        _18428[2] = float2(1.0) + _18510;
                                        _18429[0] = ((float2(3.0) - (_18473 * 2.0)) / _18428[0]) - float2(2.0);
                                        _18429[1] = (float2(3.0) + _18473) / _18428[1];
                                        _18429[2] = (_18473 / _18428[2]) + float2(2.0);
                                    }
                                    int _26118 = _18480 ? 2 : 3;
                                    int _25448;
                                    float _25451;
                                    _25451 = 0.0;
                                    _25448 = 0;
                                    float _25457;
                                    for (; _25448 < _26118; _25451 = _25457, _25448++)
                                    {
                                        _25457 = _25451;
                                        for (int _25454 = 0; _25454 < _26118; )
                                        {
                                            _25457 += ((_18428[_25454].x * _18428[_25448].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18476 + float2(_18429[_25454].x, _18429[_25448].y)), _18286.xy, _18286.zw), _18087).xy, _18087));
                                            _25454++;
                                            continue;
                                        }
                                    }
                                    _25458 = _25451 * (_18480 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25462 = _25458;
                                break;
                            } while(false);
                            _25464 = _25462;
                            break;
                        }
                        uint _18099 = _17890 - _17993;
                        if (_18099 >= uint(_346._m21.w))
                        {
                            _25464 = 1.0;
                            break;
                        }
                        float _18120 = _346._m27[_18099].w * length(in.m_3867 - _346._m27[_18099].xyz);
                        float3 _18138 = ((in.m_3867 + (_4593 * (_18120 * _346._m25.x))) + (_17924 * (_18120 * _346._m25.y))) - _346._m27[_18099].xyz;
                        float3 _18140 = abs(_18138);
                        float _18142 = _18140.x;
                        float _18144 = _18140.y;
                        bool _18145 = _18142 >= _18144;
                        bool _18153;
                        if (_18145)
                        {
                            _18153 = _18142 >= _18140.z;
                        }
                        else
                        {
                            _18153 = _18145;
                        }
                        float _25428;
                        int _25430;
                        if (_18153)
                        {
                            _25430 = (_18138.x > 0.0) ? 0 : 1;
                            _25428 = _18142;
                        }
                        else
                        {
                            float _18165 = _18140.z;
                            bool _18166 = _18144 >= _18165;
                            int _25431;
                            if (_18166)
                            {
                                _25431 = (_18138.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25431 = (_18138.z > 0.0) ? 4 : 5;
                            }
                            _25430 = _25431;
                            _25428 = _18166 ? _18144 : _18165;
                        }
                        if (_25428 <= 0.0)
                        {
                            _25464 = 1.0;
                            break;
                        }
                        float2 _18203 = float2(dot(_18138, _1258[_25430]), dot(_18138, _1267[_25430])) / float2(_25428 * _346._m24.z);
                        float _18210 = _346._m28[_18099].z + (_346._m28[_18099].w / _25428);
                        if (_18210 > 1.0)
                        {
                            _25464 = 1.0;
                            break;
                        }
                        float2 _18228 = _346._m28[_18099].xy + (float2(float(spvSMod(_25430, 3)), float(_25430 / 3)) * _346._m24.xy);
                        float2 _18616 = _18228 + (float2(0.5 + (0.5 * _18203.x), 0.5 - (0.5 * _18203.y)) * _346._m24.xy);
                        float2 _18629 = _346._m22.xy * 0.5;
                        float4 _18642 = float4(_18228 + _18629, (_18228 + _346._m24.xy) - _18629);
                        float _25446;
                        do
                        {
                            int _18659 = int(_346._m25.z);
                            if (_18659 > 0)
                            {
                                float2 _18693 = _346._m22.xy * _346._m25.w;
                                float _18695 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _18703 = 1.0 / float(_18659);
                                float _25444;
                                float _25445;
                                float2 _25447;
                                _25447 = float2(cos(_18695), sin(_18695));
                                _25445 = 0.0;
                                _25444 = 0.0;
                                for (int _25443 = 0; _25443 < _18659; )
                                {
                                    float _18714 = (float(_25443) + 0.5) * _18703;
                                    float2 _18718 = _25447 * sqrt(_18714);
                                    float _18721 = 1.0 - (0.5 * _18714);
                                    _25447 = float2((_25447.x * (-0.7373688220977783203125)) - (_25447.y * 0.675490319728851318359375), (_25447.x * 0.675490319728851318359375) + (_25447.y * (-0.7373688220977783203125)));
                                    _25445 += _18721;
                                    _25444 += (_18721 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18616 + (_18718 * _18693), _18642.xy, _18642.zw), _18210).xy, _18210));
                                    _25443++;
                                    continue;
                                }
                                _25446 = _25444 / _25445;
                                break;
                            }
                            float _25442;
                            do
                            {
                                int _18800 = int(_346._m22.z);
                                if (_18800 <= 0)
                                {
                                    _25442 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18616, _18642.xy, _18642.zw), _18210).xy, _18210);
                                    break;
                                }
                                float2 _18823 = (_18616 / _346._m22.xy) + float2(0.5);
                                float2 _18824 = floor(_18823);
                                float2 _18829 = _18823 - _18824;
                                float2 _18832 = _18824 - float2(0.5);
                                bool _18836 = _18800 == 1;
                                if (_18836)
                                {
                                    float2 _18839 = _18829 * 2.0;
                                    _18784[0] = float2(3.0) - _18839;
                                    _18784[1] = float2(1.0) + _18839;
                                    _18785[0] = ((float2(2.0) - _18829) / _18784[0]) - float2(1.0);
                                    _18785[1] = (_18829 / _18784[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _18866 = _18829 * 3.0;
                                    _18784[0] = float2(4.0) - _18866;
                                    _18784[1] = float2(7.0);
                                    _18784[2] = float2(1.0) + _18866;
                                    _18785[0] = ((float2(3.0) - (_18829 * 2.0)) / _18784[0]) - float2(2.0);
                                    _18785[1] = (float2(3.0) + _18829) / _18784[1];
                                    _18785[2] = (_18829 / _18784[2]) + float2(2.0);
                                }
                                int _26121 = _18836 ? 2 : 3;
                                int _25432;
                                float _25435;
                                _25435 = 0.0;
                                _25432 = 0;
                                float _25441;
                                for (; _25432 < _26121; _25435 = _25441, _25432++)
                                {
                                    _25441 = _25435;
                                    for (int _25438 = 0; _25438 < _26121; )
                                    {
                                        _25441 += ((_18784[_25438].x * _18784[_25432].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18832 + float2(_18785[_25438].x, _18785[_25432].y)), _18642.xy, _18642.zw), _18210).xy, _18210));
                                        _25438++;
                                        continue;
                                    }
                                }
                                _25442 = _25435 * (_18836 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25446 = _25442;
                            break;
                        } while(false);
                        _25464 = _25446;
                        break;
                    } while(false);
                    _25581 = _17955 * _25464;
                }
                else
                {
                    _25581 = _17955;
                }
                float3 _5318 = fast::normalize(_17924 + _4582);
                float _5323 = fast::clamp(dot(_24920, _17924), 0.0, 1.0);
                float _5328 = fast::clamp(dot(_24920, _5318), 0.0, 1.0);
                float3 _18971 = _4931 + (_12699 * powr(1.0 - fast::clamp(dot(_4582, _5318), 0.0, 1.0), 5.0));
                float _18985 = ((_5328 * _5328) * _12714) + 1.0;
                _5366 = _25583 + (((((float3(1.0) - _18971) * _4925) + ((_18971 * ((_12709 / ((3.1415927410125732421875 * _18985) * _18985)) * (0.5 / fast::max((_5323 * _12740) + (_24962 * sqrt(((_5323 * _5323) * _12736) + _12709)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5323) * _25581);
            }
            _25662 = _25583;
        }
        else
        {
            _25662 = _25584;
        }
        _25658 = _25662;
    }
    float4 _5383 = _5378.sample(_2833, _4247);
    float _5404 = -length(_4581);
    float _25748;
    if (_346._m9.w != 0.0)
    {
        float _5428 = _346._m9.w * (in.m_3867 - _346._m6.xyz).y;
        float _25745;
        if (abs(_5428) < 9.9999997473787516355514526367188e-05)
        {
            _25745 = 1.0 - (0.5 * _5428);
        }
        else
        {
            _25745 = (1.0 - exp(fast::min(-_5428, 60.0))) / _5428;
        }
        _25748 = 1.0 - exp((_5404 * (_346._m7.w * exp(fast::min((-_346._m9.w) * (_346._m6.y - _346._m6.w), 30.0)))) * _25745);
    }
    else
    {
        _25748 = 1.0 - exp(_5404 * _346._m7.w);
    }
    float3 _25799;
    if (_346._m34.z > 0.5)
    {
        float3 _25759;
        if (_346._m29.x > 0.5)
        {
            float _19084 = (_346._m29.z * _24920.x) - (_346._m29.w * _24920.z);
            float _19097 = (_346._m29.w * _24920.x) + (_346._m29.z * _24920.z);
            float _19115 = 1.09254801273345947265625 * _19084;
            spvUnsafeArray<float, 9> _22100 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24920.y, 0.48860299587249755859375 * _19097, 0.48860299587249755859375 * _19084, _19115 * _24920.y, (1.09254801273345947265625 * _24920.y) * _19097, 0.3153919875621795654296875 * (((3.0 * _19097) * _19097) - 1.0), _19115 * _19097, 0.546274006366729736328125 * ((_19084 * _19084) - (_24920.y * _24920.y)) });
            spvUnsafeArray<float, 9> _19029 = _22100;
            float3 _25758;
            _25758 = float3(0.0);
            for (int _25757 = 0; _25757 < 9; )
            {
                _25758 += (_2831.read(uint2((int2(496, 256) + int2(_25757, 0))), 0).xyz * _19029[_25757]);
                _25757++;
                continue;
            }
            _25759 = fast::max(_25758, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25759 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24920.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _25764;
        if (_346._m34.y > 0.5)
        {
            int _19292 = int(_346._m34.y);
            int _19295 = int(_346._m34.x);
            float3 _25763;
            _25763 = _25759;
            float3 _26000;
            for (int _25762 = 0; _25762 < _19292; _25763 = _26000, _25762++)
            {
                int _19307 = 8 * (_19295 + _25762);
                float4 _19516 = as_type<float4>(_1581._m0[_19307 + 3]);
                float4 _19560 = as_type<float4>(_1581._m0[_19307]);
                float4 _19566 = as_type<float4>(_1581._m0[_19307 + 1]);
                float4 _19572 = as_type<float4>(_1581._m0[_19307 + 2]);
                float3 _19534 = _19560.xyz;
                float _19538 = _19560.w;
                float3 _19541 = _19566.xyz;
                float _19545 = _19566.w;
                float3 _19548 = _19572.xyz;
                float _19552 = _19572.w;
                float3 _19554 = float3(dot(_19534, in.m_3867) + _19538, dot(_19541, in.m_3867) + _19545, dot(_19548, in.m_3867) + _19552);
                float3 _19316 = _19516.xyz;
                float _19318 = _19516.w;
                float _25802;
                do
                {
                    float3 _19584 = _19316 - abs(_19554);
                    float _19592 = fast::min(_19584.x, fast::min(_19584.y, _19584.z));
                    if (_19592 <= 0.0)
                    {
                        _25802 = 0.0;
                        break;
                    }
                    if (_19318 <= 0.0)
                    {
                        _25802 = 1.0;
                        break;
                    }
                    float _19604 = fast::min(_19592 / _19318, 1.0);
                    _25802 = (_19604 * _19604) * (3.0 - (2.0 * _19604));
                    break;
                } while(false);
                if (_25802 <= 0.0)
                {
                    _26000 = _25763;
                    continue;
                }
                float3 _19327 = as_type<float4>(_1581._m0[_19307 + 4]).xyz;
                float4 _19625 = as_type<float4>(_1581._m0[_19307 + 5]);
                int _19631 = int(((device uint*)&_1581._m0[_19307 + 6])[0u]);
                float _19641 = dot(_19534, _24920);
                float _19647 = dot(_19541, _24920);
                float _19653 = dot(_19548, _24920);
                float3 _19654 = float3(_19641, _19647, _19653);
                float3 _19347 = (in.m_3867 + (_24920 * _19625.x)) + (_4582 * _19625.y);
                float3 _19366 = fast::clamp((((float3(dot(_19534, _19347) + _19538, dot(_19541, _19347) + _19545, dot(_19548, _19347) + _19552) + _19316) / fast::max(_19316 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19327) - float3(0.5), float3(0.0), _19327 - float3(1.0));
                int3 _19368 = int3(_19327);
                int3 _19375 = min(int3(_19366), max((_19368 - int3(2)), int3(0)));
                float3 _19379 = _19366 - float3(_19375);
                float _19734 = 0.48860299587249755859375 * _19647;
                float _19737 = 0.48860299587249755859375 * _19653;
                float _19740 = 0.48860299587249755859375 * _19641;
                float _19745 = 1.09254801273345947265625 * _19641;
                float _19748 = _19745 * _19647;
                float _19754 = (1.09254801273345947265625 * _19647) * _19653;
                float _19762 = 0.3153919875621795654296875 * (((3.0 * _19653) * _19653) - 1.0);
                float _19768 = _19745 * _19653;
                float _19782 = 0.546274006366729736328125 * ((_19641 * _19641) - (_19647 * _19647));
                int3 _19801 = _19368 - int3(1);
                int3 _19802 = min(_19375, _19801);
                int _19807 = _19368.x;
                int _19811 = _19368.y;
                int _19819 = _19631 + ((_19802.x + (_19807 * (_19802.y + (_19811 * _19802.z)))) * 4);
                float3 _19822 = float3(1.0) - _19379;
                float3 _19840 = (((((float3(_19802) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _19850 = dot(_19840 * rsqrt(fast::max(dot(_19840, _19840), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                float _19853 = _19822.x;
                float _19855 = _19822.y;
                float _19856 = _19853 * _19855;
                float _19858 = _19822.z;
                int _19882 = _19819 + 3;
                float _19868 = ((_19856 * _19858) * ((0.25 * (_19850 * _19850)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_19882])[1u])).y > 0.5);
                int _19912 = _19819 + 1;
                int _19916 = _19819 + 2;
                float2 _19928 = float2(as_type<half2>(_1581._m0[_19819].y));
                float2 _19937 = float2(as_type<half2>(_1581._m0[_19912].x));
                float2 _19946 = float2(as_type<half2>(_1581._m0[_19912].w));
                float2 _19955 = float2(as_type<half2>(_1581._m0[_19916].z));
                float3 _20043 = (((((((float3(float2(as_type<half2>(_1581._m0[_19819].x)), _19928.x) * 0.2820949852466583251953125) + (float3(_19928.y, float2(as_type<half2>(_1581._m0[_19819].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_19819].w)), _19937.x) * _19737)) + (float3(_19937.y, float2(as_type<half2>(_1581._m0[_19912].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_19912].z)), _19946.x) * _19748)) + (float3(_19946.y, float2(as_type<half2>(_1581._m0[_19916].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_19916].y)), _19955.x) * _19762)) + (float3(_19955.y, float2(as_type<half2>(_1581._m0[_19916].w))) * _19768);
                int3 _20071 = min((_19375 + int3(1, 0, 0)), _19801);
                int _20088 = _19631 + ((_20071.x + (_19807 * (_20071.y + (_19811 * _20071.z)))) * 4);
                float3 _20109 = (((((float3(_20071) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _20119 = dot(_20109 * rsqrt(fast::max(dot(_20109, _20109), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                float _20125 = _19379.x * _19855;
                int _20151 = _20088 + 3;
                float _20137 = ((_20125 * _19858) * ((0.25 * (_20119 * _20119)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20151])[1u])).y > 0.5);
                int _20181 = _20088 + 1;
                int _20185 = _20088 + 2;
                float2 _20197 = float2(as_type<half2>(_1581._m0[_20088].y));
                float2 _20206 = float2(as_type<half2>(_1581._m0[_20181].x));
                float2 _20215 = float2(as_type<half2>(_1581._m0[_20181].w));
                float2 _20224 = float2(as_type<half2>(_1581._m0[_20185].z));
                float3 _20312 = (((((((float3(float2(as_type<half2>(_1581._m0[_20088].x)), _20197.x) * 0.2820949852466583251953125) + (float3(_20197.y, float2(as_type<half2>(_1581._m0[_20088].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20088].w)), _20206.x) * _19737)) + (float3(_20206.y, float2(as_type<half2>(_1581._m0[_20181].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_20181].z)), _20215.x) * _19748)) + (float3(_20215.y, float2(as_type<half2>(_1581._m0[_20185].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_20185].y)), _20224.x) * _19762)) + (float3(_20224.y, float2(as_type<half2>(_1581._m0[_20185].w))) * _19768);
                int3 _20340 = min((_19375 + int3(0, 1, 0)), _19801);
                int _20357 = _19631 + ((_20340.x + (_19807 * (_20340.y + (_19811 * _20340.z)))) * 4);
                float3 _20378 = (((((float3(_20340) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _20388 = dot(_20378 * rsqrt(fast::max(dot(_20378, _20378), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                float _20394 = _19853 * _19379.y;
                int _20420 = _20357 + 3;
                float _20406 = ((_20394 * _19858) * ((0.25 * (_20388 * _20388)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20420])[1u])).y > 0.5);
                int _20450 = _20357 + 1;
                int _20454 = _20357 + 2;
                float2 _20466 = float2(as_type<half2>(_1581._m0[_20357].y));
                float2 _20475 = float2(as_type<half2>(_1581._m0[_20450].x));
                float2 _20484 = float2(as_type<half2>(_1581._m0[_20450].w));
                float2 _20493 = float2(as_type<half2>(_1581._m0[_20454].z));
                float3 _20581 = (((((((float3(float2(as_type<half2>(_1581._m0[_20357].x)), _20466.x) * 0.2820949852466583251953125) + (float3(_20466.y, float2(as_type<half2>(_1581._m0[_20357].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20357].w)), _20475.x) * _19737)) + (float3(_20475.y, float2(as_type<half2>(_1581._m0[_20450].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_20450].z)), _20484.x) * _19748)) + (float3(_20484.y, float2(as_type<half2>(_1581._m0[_20454].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_20454].y)), _20493.x) * _19762)) + (float3(_20493.y, float2(as_type<half2>(_1581._m0[_20454].w))) * _19768);
                int3 _20609 = min((_19375 + int3(1, 1, 0)), _19801);
                int _20626 = _19631 + ((_20609.x + (_19807 * (_20609.y + (_19811 * _20609.z)))) * 4);
                float3 _20647 = (((((float3(_20609) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _20657 = dot(_20647 * rsqrt(fast::max(dot(_20647, _20647), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                float _20663 = _19379.x * _19379.y;
                int _20689 = _20626 + 3;
                float _20675 = ((_20663 * _19858) * ((0.25 * (_20657 * _20657)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20689])[1u])).y > 0.5);
                int _20719 = _20626 + 1;
                int _20723 = _20626 + 2;
                float2 _20735 = float2(as_type<half2>(_1581._m0[_20626].y));
                float2 _20744 = float2(as_type<half2>(_1581._m0[_20719].x));
                float2 _20753 = float2(as_type<half2>(_1581._m0[_20719].w));
                float2 _20762 = float2(as_type<half2>(_1581._m0[_20723].z));
                float3 _20850 = (((((((float3(float2(as_type<half2>(_1581._m0[_20626].x)), _20735.x) * 0.2820949852466583251953125) + (float3(_20735.y, float2(as_type<half2>(_1581._m0[_20626].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20626].w)), _20744.x) * _19737)) + (float3(_20744.y, float2(as_type<half2>(_1581._m0[_20719].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_20719].z)), _20753.x) * _19748)) + (float3(_20753.y, float2(as_type<half2>(_1581._m0[_20723].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_20723].y)), _20762.x) * _19762)) + (float3(_20762.y, float2(as_type<half2>(_1581._m0[_20723].w))) * _19768);
                int3 _20878 = min((_19375 + int3(0, 0, 1)), _19801);
                int _20895 = _19631 + ((_20878.x + (_19807 * (_20878.y + (_19811 * _20878.z)))) * 4);
                float3 _20916 = (((((float3(_20878) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _20926 = dot(_20916 * rsqrt(fast::max(dot(_20916, _20916), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                int _20958 = _20895 + 3;
                float _20944 = ((_19856 * _19379.z) * ((0.25 * (_20926 * _20926)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20958])[1u])).y > 0.5);
                int _20988 = _20895 + 1;
                int _20992 = _20895 + 2;
                float2 _21004 = float2(as_type<half2>(_1581._m0[_20895].y));
                float2 _21013 = float2(as_type<half2>(_1581._m0[_20988].x));
                float2 _21022 = float2(as_type<half2>(_1581._m0[_20988].w));
                float2 _21031 = float2(as_type<half2>(_1581._m0[_20992].z));
                float3 _21119 = (((((((float3(float2(as_type<half2>(_1581._m0[_20895].x)), _21004.x) * 0.2820949852466583251953125) + (float3(_21004.y, float2(as_type<half2>(_1581._m0[_20895].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_20895].w)), _21013.x) * _19737)) + (float3(_21013.y, float2(as_type<half2>(_1581._m0[_20988].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_20988].z)), _21022.x) * _19748)) + (float3(_21022.y, float2(as_type<half2>(_1581._m0[_20992].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_20992].y)), _21031.x) * _19762)) + (float3(_21031.y, float2(as_type<half2>(_1581._m0[_20992].w))) * _19768);
                float4 _19446 = (((float4((_20043 + (float3(float2(as_type<half2>(_1581._m0[_19882].x)), float2(as_type<half2>(_1581._m0[_19882].y)).x) * _19782)) * _19868, _19868) + float4((_20312 + (float3(float2(as_type<half2>(_1581._m0[_20151].x)), float2(as_type<half2>(_1581._m0[_20151].y)).x) * _19782)) * _20137, _20137)) + float4((_20581 + (float3(float2(as_type<half2>(_1581._m0[_20420].x)), float2(as_type<half2>(_1581._m0[_20420].y)).x) * _19782)) * _20406, _20406)) + float4((_20850 + (float3(float2(as_type<half2>(_1581._m0[_20689].x)), float2(as_type<half2>(_1581._m0[_20689].y)).x) * _19782)) * _20675, _20675)) + float4((_21119 + (float3(float2(as_type<half2>(_1581._m0[_20958].x)), float2(as_type<half2>(_1581._m0[_20958].y)).x) * _19782)) * _20944, _20944);
                int3 _21147 = min((_19375 + int3(1, 0, 1)), _19801);
                int _21164 = _19631 + ((_21147.x + (_19807 * (_21147.y + (_19811 * _21147.z)))) * 4);
                float3 _21185 = (((((float3(_21147) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _21195 = dot(_21185 * rsqrt(fast::max(dot(_21185, _21185), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                int _21227 = _21164 + 3;
                float _21213 = ((_20125 * _19379.z) * ((0.25 * (_21195 * _21195)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21227])[1u])).y > 0.5);
                int _21257 = _21164 + 1;
                int _21261 = _21164 + 2;
                float2 _21273 = float2(as_type<half2>(_1581._m0[_21164].y));
                float2 _21282 = float2(as_type<half2>(_1581._m0[_21257].x));
                float2 _21291 = float2(as_type<half2>(_1581._m0[_21257].w));
                float2 _21300 = float2(as_type<half2>(_1581._m0[_21261].z));
                float3 _21388 = (((((((float3(float2(as_type<half2>(_1581._m0[_21164].x)), _21273.x) * 0.2820949852466583251953125) + (float3(_21273.y, float2(as_type<half2>(_1581._m0[_21164].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_21164].w)), _21282.x) * _19737)) + (float3(_21282.y, float2(as_type<half2>(_1581._m0[_21257].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_21257].z)), _21291.x) * _19748)) + (float3(_21291.y, float2(as_type<half2>(_1581._m0[_21261].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_21261].y)), _21300.x) * _19762)) + (float3(_21300.y, float2(as_type<half2>(_1581._m0[_21261].w))) * _19768);
                int3 _21416 = min((_19375 + int3(0, 1, 1)), _19801);
                int _21433 = _19631 + ((_21416.x + (_19807 * (_21416.y + (_19811 * _21416.z)))) * 4);
                float3 _21454 = (((((float3(_21416) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _21464 = dot(_21454 * rsqrt(fast::max(dot(_21454, _21454), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                int _21496 = _21433 + 3;
                float _21482 = ((_20394 * _19379.z) * ((0.25 * (_21464 * _21464)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21496])[1u])).y > 0.5);
                int _21526 = _21433 + 1;
                int _21530 = _21433 + 2;
                float2 _21542 = float2(as_type<half2>(_1581._m0[_21433].y));
                float2 _21551 = float2(as_type<half2>(_1581._m0[_21526].x));
                float2 _21560 = float2(as_type<half2>(_1581._m0[_21526].w));
                float2 _21569 = float2(as_type<half2>(_1581._m0[_21530].z));
                float3 _21657 = (((((((float3(float2(as_type<half2>(_1581._m0[_21433].x)), _21542.x) * 0.2820949852466583251953125) + (float3(_21542.y, float2(as_type<half2>(_1581._m0[_21433].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_21433].w)), _21551.x) * _19737)) + (float3(_21551.y, float2(as_type<half2>(_1581._m0[_21526].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_21526].z)), _21560.x) * _19748)) + (float3(_21560.y, float2(as_type<half2>(_1581._m0[_21530].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_21530].y)), _21569.x) * _19762)) + (float3(_21569.y, float2(as_type<half2>(_1581._m0[_21530].w))) * _19768);
                int3 _21685 = min((_19375 + int3(1)), _19801);
                int _21702 = _19631 + ((_21685.x + (_19807 * (_21685.y + (_19811 * _21685.z)))) * 4);
                float3 _21723 = (((((float3(_21685) + float3(0.5)) / _19327) * _19316) * 2.0) - _19316) - _19554;
                float _21733 = dot(_21723 * rsqrt(fast::max(dot(_21723, _21723), 1.0000000133514319600180897396058e-10)), _19654) + 1.0;
                int _21765 = _21702 + 3;
                float _21751 = ((_20663 * _19379.z) * ((0.25 * (_21733 * _21733)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21765])[1u])).y > 0.5);
                int _21795 = _21702 + 1;
                int _21799 = _21702 + 2;
                float2 _21811 = float2(as_type<half2>(_1581._m0[_21702].y));
                float2 _21820 = float2(as_type<half2>(_1581._m0[_21795].x));
                float2 _21829 = float2(as_type<half2>(_1581._m0[_21795].w));
                float2 _21838 = float2(as_type<half2>(_1581._m0[_21799].z));
                float3 _21926 = (((((((float3(float2(as_type<half2>(_1581._m0[_21702].x)), _21811.x) * 0.2820949852466583251953125) + (float3(_21811.y, float2(as_type<half2>(_1581._m0[_21702].z))) * _19734)) + (float3(float2(as_type<half2>(_1581._m0[_21702].w)), _21820.x) * _19737)) + (float3(_21820.y, float2(as_type<half2>(_1581._m0[_21795].y))) * _19740)) + (float3(float2(as_type<half2>(_1581._m0[_21795].z)), _21829.x) * _19748)) + (float3(_21829.y, float2(as_type<half2>(_1581._m0[_21799].x))) * _19754)) + (float3(float2(as_type<half2>(_1581._m0[_21799].y)), _21838.x) * _19762)) + (float3(_21838.y, float2(as_type<half2>(_1581._m0[_21799].w))) * _19768);
                float4 _19485 = ((_19446 + float4((_21388 + (float3(float2(as_type<half2>(_1581._m0[_21227].x)), float2(as_type<half2>(_1581._m0[_21227].y)).x) * _19782)) * _21213, _21213)) + float4((_21657 + (float3(float2(as_type<half2>(_1581._m0[_21496].x)), float2(as_type<half2>(_1581._m0[_21496].y)).x) * _19782)) * _21482, _21482)) + float4((_21926 + (float3(float2(as_type<half2>(_1581._m0[_21765].x)), float2(as_type<half2>(_1581._m0[_21765].y)).x) * _19782)) * _21751, _21751);
                float _19489 = _19485.w;
                float3 _26001;
                if (_19489 > 9.9999997473787516355514526367188e-06)
                {
                    _26001 = mix(_25763, (fast::max(_19485.xyz, float3(0.0)) / float3(_19489)) * _19625.z, float3(_25802));
                }
                else
                {
                    _26001 = _25763;
                }
                _26000 = _26001;
            }
            _25764 = _25763;
        }
        else
        {
            _25764 = _25759;
        }
        _25799 = _25764 * _25075;
    }
    else
    {
        _25799 = mix(mix(_25658, _24901, float3(_3176._m1.y)) + (((_3176._m5.xyz * _5383.xyz) * (float3(1.0) + in.m_4595.yzw)) * in.m_4886.z), _346._m7.xyz, float3(_25748));
    }
    float3 _25800;
    if (_346._m33.w > 0.5)
    {
        _25800 = _25799 / (float3(1.0) + _25799);
    }
    else
    {
        _25800 = _25799;
    }
    out.m_5528 = float4(_25800, ((in.m_4266.w * _3176._m0.w) * _23956.w) * in.m_4286.w);
    float2 _25801;
    do
    {
        if (in.m_5538.w <= 0.0)
        {
            _25801 = float2(0.0);
            break;
        }
        _25801 = ((in.m_5538.xy / float2(in.m_5538.w)) - (in.m_5537.xy / float2(in.m_5537.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5536 = _25801;
    return out;
}

