// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 53ac2d2b510ab4c9
// glsl-fnv1a64: dc6b24bfa5314702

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

constant float3 _23968 = {};
constant float2 _24006 = {};
constant float4 _24021 = {};

constant spvUnsafeArray<float3, 4> _941 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1258 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1267 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1653 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2888 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5509 [[color(0)]];
    float2 m_5517 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3867 [[user(locn0)]];
    float3 m_3246 [[user(locn1)]];
    float2 m_4233 [[user(locn2)]];
    float4 m_4266 [[user(locn3)]];
    float3 m_3279 [[user(locn4)]];
    float4 m_4586 [[user(locn5)]];
    float4 m_5518 [[user(locn6)]];
    float4 m_5519 [[user(locn7)]];
    float4 m_3251 [[user(locn8)]];
    float3 m_3387 [[user(locn11)]];
    float3 m_3389 [[user(locn12)]];
    float3 m_3391 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3174& _3176 [[buffer(2)]], constant _3858& _3860 [[buffer(3)]], constant _3892& _3894 [[buffer(4)]], constant _3900& _3902 [[buffer(5)]], constant _3993& _3995 [[buffer(6)]], constant _4014& _4016 [[buffer(7)]], constant _344& _346 [[buffer(15)]], const device _1579& _1581 [[buffer(21)]], texture2d<float> _366 [[texture(0)]], texture2d<float> _4257 [[texture(1)]], texture2d<float> _4652 [[texture(2)]], texture2d<float> _3643 [[texture(3)]], texture2d<float> _4180 [[texture(4)]], texture2d<float> _5362 [[texture(5)]], texture2d<float> _2831 [[texture(6)]], texture2d<float> _2932 [[texture(7)]], sampler _366Smplr [[sampler(0)]], sampler _2833 [[sampler(1)]], sampler _2934 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4247 = float2(dot(_3176._m2.xy, in.m_4233) + _3176._m2.z, dot(_3176._m3.xy, in.m_4233) + _3176._m3.z);
    bool _4251 = _3176._m7.x > 0.0;
    float4 _23937;
    float3 _23955;
    float3 _23975;
    float2 _23994;
    float4 _24013;
    float2 _24038;
    float4 _24058;
    float2 _24085;
    float4 _24107;
    if (_4251)
    {
        float3 _5629 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * fast::normalize(in.m_3246));
        float3 _5635 = fast::max(abs(_5629) - float3(0.5), float3(0.0));
        float3 _5638 = _5635 * _5635;
        float3 _5650 = _5638 / float3(fast::max((_5638.x + _5638.y) + _5638.z, 9.9999999392252902907785028219223e-09));
        float3 _5653 = in.m_3279 * _3176._m7.x;
        float3 _5655 = dfdx(in.m_3279);
        float3 _5657 = _5655 * _3176._m7.x;
        float3 _5659 = dfdy(in.m_3279);
        float3 _5661 = _5659 * _3176._m7.x;
        bool _5720 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float2 _23925;
        if (_5720)
        {
            _23925 = _5653.yz;
        }
        else
        {
            _23925 = float2(_5653.z, -_5653.y);
        }
        float2 _5669 = _23925 + _3176._m7.zw;
        bool _5737 = _3176._m7.y > 1.5;
        float2 _23926;
        if (_5737)
        {
            _23926 = _5653.zx;
        }
        else
        {
            _23926 = _5653.xz;
        }
        float2 _5674 = _23926 + _3176._m7.zw;
        float2 _23927;
        if (_5720)
        {
            _23927 = _5653.yx;
        }
        else
        {
            _23927 = float2(_5653.x, -_5653.y);
        }
        float2 _5679 = _23927 + _3176._m7.zw;
        float2 _23928;
        if (_5720)
        {
            _23928 = _5657.yz;
        }
        else
        {
            _23928 = float2(_5657.z, -_5657.y);
        }
        float2 _23929;
        if (_5720)
        {
            _23929 = _5661.yz;
        }
        else
        {
            _23929 = float2(_5661.z, -_5661.y);
        }
        float4 _5690 = float4(_23928, _23929);
        float2 _23930;
        if (_5737)
        {
            _23930 = _5657.zx;
        }
        else
        {
            _23930 = _5657.xz;
        }
        float2 _23931;
        if (_5737)
        {
            _23931 = _5661.zx;
        }
        else
        {
            _23931 = _5661.xz;
        }
        float4 _5701 = float4(_23930, _23931);
        float2 _23932;
        if (_5720)
        {
            _23932 = _5657.yx;
        }
        else
        {
            _23932 = float2(_5657.x, -_5657.y);
        }
        float2 _23933;
        if (_5720)
        {
            _23933 = _5661.yx;
        }
        else
        {
            _23933 = float2(_5661.x, -_5661.y);
        }
        float4 _5712 = float4(_23932, _23933);
        float _5876 = _5650.x;
        float4 _23934;
        if (_5876 > 0.0)
        {
            _23934 = _4257.sample(_2833, _5669, gradient2d(_5690.xy, _5690.zw)) * _5876;
        }
        else
        {
            _23934 = float4(0.0);
        }
        float _5895 = _5650.y;
        float4 _23935;
        if (_5895 > 0.0)
        {
            _23935 = _23934 + (_4257.sample(_2833, _5674, gradient2d(_5701.xy, _5701.zw)) * _5895);
        }
        else
        {
            _23935 = _23934;
        }
        float _5914 = _5650.z;
        float4 _23936;
        if (_5914 > 0.0)
        {
            _23936 = _23935 + (_4257.sample(_2833, _5679, gradient2d(_5712.xy, _5712.zw)) * _5914);
        }
        else
        {
            _23936 = _23935;
        }
        _24107 = _5712;
        _24085 = _5679;
        _24058 = _5701;
        _24038 = _5674;
        _24013 = _5690;
        _23994 = _5669;
        _23975 = _5650;
        _23955 = _5629;
        _23937 = _23936;
    }
    else
    {
        _24107 = _24021;
        _24085 = _24006;
        _24058 = _24021;
        _24038 = _24006;
        _24013 = _24021;
        _23994 = _24006;
        _23975 = _23968;
        _23955 = _23968;
        _23937 = _4257.sample(_2833, _4247);
    }
    float3 _4275 = (in.m_4266.xyz * _3176._m0.xyz) * _23937.xyz;
    float3 _23940;
    if (_3176._m1.x > 0.5)
    {
        float2 _4296 = floor(in.m_3867.xz * float2(0.5));
        _23940 = _4275 * ((mod(abs(_4296.x + _4296.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23940 = _4275;
    }
    float3 _24250;
    float _24759;
    float2 _24824;
    if (_3176._m3.w > 0.5)
    {
        float3 _5991;
        float2 _5998;
        float _23938;
        do
        {
            float3 _5962 = float4(_3176._m2.w, _3176._m3.w, 0.0, 0.0).xyy;
            float3 _5965 = floor(_5962 * float3(1.52587890625e-05));
            float3 _5970 = _5962 - (_5965 * 65536.0);
            float3 _5973 = floor(_5970 * float3(0.00390625));
            float3 _5981 = _5970 - (_5973 * 256.0);
            _5991 = (float3(_5981.x, _5973.x, _5965.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5998 = float2(_5981.y, _5973.y) * float2(0.0039215688593685626983642578125);
            float _6001 = _5965.y - 128.0;
            float _6007 = floor(_6001 * 0.03125) * 0.3333333432674407958984375;
            float3 _6013 = fast::normalize(in.m_3246);
            float _6017 = dot(_6013, in.m_3251.xyz);
            float _6029 = (_6017 / fast::max(length(in.m_3251.xyz - (_6013 * _6017)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6029) < (-2.0))
            {
                _23938 = 0.0;
                break;
            }
            float3 _6037 = in.m_3279 * (4.0 * exp2(mod(_6001, 32.0) * 0.3333333432674407958984375));
            float3 _6081 = floor(_6037);
            float3 _6084 = _6037 - _6081;
            float3 _6092 = (_6084 * _6084) * (float3(3.0) - (_6084 * 2.0));
            uint3 _6159 = uint3(int3(_6081));
            uint _6172 = (((_6159.x * 1597334677u) ^ (_6159.y * 3812015801u)) ^ (_6159.z * 2798796415u)) * 1597334677u;
            uint3 _6187 = uint3(int3(_6081 + float3(1.0, 0.0, 0.0)));
            uint _6200 = (((_6187.x * 1597334677u) ^ (_6187.y * 3812015801u)) ^ (_6187.z * 2798796415u)) * 1597334677u;
            float _6101 = _6092.x;
            uint3 _6215 = uint3(int3(_6081 + float3(0.0, 1.0, 0.0)));
            uint _6228 = (((_6215.x * 1597334677u) ^ (_6215.y * 3812015801u)) ^ (_6215.z * 2798796415u)) * 1597334677u;
            uint3 _6243 = uint3(int3(_6081 + float3(1.0, 1.0, 0.0)));
            uint _6256 = (((_6243.x * 1597334677u) ^ (_6243.y * 3812015801u)) ^ (_6243.z * 2798796415u)) * 1597334677u;
            float _6117 = _6092.y;
            uint3 _6271 = uint3(int3(_6081 + float3(0.0, 0.0, 1.0)));
            uint _6284 = (((_6271.x * 1597334677u) ^ (_6271.y * 3812015801u)) ^ (_6271.z * 2798796415u)) * 1597334677u;
            uint3 _6299 = uint3(int3(_6081 + float3(1.0, 0.0, 1.0)));
            uint _6312 = (((_6299.x * 1597334677u) ^ (_6299.y * 3812015801u)) ^ (_6299.z * 2798796415u)) * 1597334677u;
            uint3 _6327 = uint3(int3(_6081 + float3(0.0, 1.0, 1.0)));
            uint _6340 = (((_6327.x * 1597334677u) ^ (_6327.y * 3812015801u)) ^ (_6327.z * 2798796415u)) * 1597334677u;
            uint3 _6355 = uint3(int3(_6081 + float3(1.0)));
            uint _6368 = (((_6355.x * 1597334677u) ^ (_6355.y * 3812015801u)) ^ (_6355.z * 2798796415u)) * 1597334677u;
            float3 _6043 = (_6037 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6394 = floor(_6043);
            float3 _6397 = _6043 - _6394;
            float3 _6405 = (_6397 * _6397) * (float3(3.0) - (_6397 * 2.0));
            uint3 _6472 = uint3(int3(_6394));
            uint _6485 = (((_6472.x * 1597334677u) ^ (_6472.y * 3812015801u)) ^ (_6472.z * 2798796415u)) * 1597334677u;
            uint3 _6500 = uint3(int3(_6394 + float3(1.0, 0.0, 0.0)));
            uint _6513 = (((_6500.x * 1597334677u) ^ (_6500.y * 3812015801u)) ^ (_6500.z * 2798796415u)) * 1597334677u;
            float _6414 = _6405.x;
            uint3 _6528 = uint3(int3(_6394 + float3(0.0, 1.0, 0.0)));
            uint _6541 = (((_6528.x * 1597334677u) ^ (_6528.y * 3812015801u)) ^ (_6528.z * 2798796415u)) * 1597334677u;
            uint3 _6556 = uint3(int3(_6394 + float3(1.0, 1.0, 0.0)));
            uint _6569 = (((_6556.x * 1597334677u) ^ (_6556.y * 3812015801u)) ^ (_6556.z * 2798796415u)) * 1597334677u;
            float _6430 = _6405.y;
            uint3 _6584 = uint3(int3(_6394 + float3(0.0, 0.0, 1.0)));
            uint _6597 = (((_6584.x * 1597334677u) ^ (_6584.y * 3812015801u)) ^ (_6584.z * 2798796415u)) * 1597334677u;
            uint3 _6612 = uint3(int3(_6394 + float3(1.0, 0.0, 1.0)));
            uint _6625 = (((_6612.x * 1597334677u) ^ (_6612.y * 3812015801u)) ^ (_6612.z * 2798796415u)) * 1597334677u;
            uint3 _6640 = uint3(int3(_6394 + float3(0.0, 1.0, 1.0)));
            uint _6653 = (((_6640.x * 1597334677u) ^ (_6640.y * 3812015801u)) ^ (_6640.z * 2798796415u)) * 1597334677u;
            uint3 _6668 = uint3(int3(_6394 + float3(1.0)));
            uint _6681 = (((_6668.x * 1597334677u) ^ (_6668.y * 3812015801u)) ^ (_6668.z * 2798796415u)) * 1597334677u;
            float _6048 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6007);
            float _6052 = ((mix(mix(mix(float((_6172 ^ (_6172 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6200 ^ (_6200 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6101), mix(float((_6228 ^ (_6228 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6256 ^ (_6256 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6101), _6117), mix(mix(float((_6284 ^ (_6284 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6312 ^ (_6312 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6101), mix(float((_6340 ^ (_6340 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6368 ^ (_6368 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6101), _6117), _6092.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6485 ^ (_6485 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6513 ^ (_6513 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6414), mix(float((_6541 ^ (_6541 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6569 ^ (_6569 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6414), _6430), mix(mix(float((_6597 ^ (_6597 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6625 ^ (_6625 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6414), mix(float((_6653 ^ (_6653 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6681 ^ (_6681 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6414), _6430), _6405.z) * 0.3499999940395355224609375)) - 0.5;
            _23938 = smoothstep(-_6048, _6048, (_6029 + (-24.450000762939453125)) + (_6052 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6007)));
            break;
        } while(false);
        _24824 = _5998;
        _24759 = _23938;
        _24250 = mix(_23940, (in.m_4266.xyz * _5991) * mix(float3(1.0), _23937.xyz * 2.0, float3(0.5)), float3(_23938));
    }
    else
    {
        _24824 = float2(0.0);
        _24759 = 0.0;
        _24250 = _23940;
    }
    float3 _4338 = fast::normalize(in.m_3246);
    bool _4342 = _3176._m6.w < (-0.5);
    float3 _23944;
    float3 _23952;
    float4 _24651;
    if (_4342)
    {
        float4 _4352 = _4180.sample(_2833, in.m_4233);
        float3 _4362 = in.m_3251.xyz - (_4338 * dot(_4338, in.m_3251.xyz));
        float3 _23943;
        if (dot(_4362, _4362) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4370 = fast::normalize(_4362);
            _23943 = fast::normalize(((_4370 * ((_4352.x * 2.0) - 1.0)) + ((cross(_4338, _4370) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * ((_4352.y * 2.0) - 1.0))) + (_4338 * ((_4352.z * 2.0) - 1.0)));
        }
        else
        {
            _23943 = _4338;
        }
        float3 _23970;
        if (_4251)
        {
            _23970 = fast::normalize(transpose(float3x3(in.m_3387, in.m_3389, in.m_3391)) * _23943);
        }
        else
        {
            _23970 = _23955;
        }
        _24651 = _4352;
        _23952 = _23970;
        _23944 = _23943;
    }
    else
    {
        _24651 = float4(0.5, 0.5, 1.0, 1.0);
        _23952 = _23955;
        _23944 = _4338;
    }
    bool _4426 = _3176._m6.y > 0.5;
    float3 _24130;
    if (_4426 && _4251)
    {
        bool _6728 = (_3176._m7.y > 0.5) && (_3176._m7.y < 1.5);
        float3 _6731 = sign(_23952 + float3(9.9999999747524270787835121154785e-07));
        float3 _24076;
        if (_23975.x > 0.0)
        {
            bool3 _6737 = bool3(_6728);
            float3 _6738 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6737);
            float3 _6741 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6737);
            float3 _6746 = float3(_6731.x, 0.0, 0.0);
            float4 _6859 = _3643.sample(_2833, _23994, gradient2d(_24013.xy, _24013.zw));
            float3 _24026;
            if (_3176._m6.z > 0.5)
            {
                float2 _24025;
                if (_3176._m6.z > 1.5)
                {
                    _24025 = _6859.xw;
                }
                else
                {
                    _24025 = _6859.xy;
                }
                float2 _6921 = (_24025 * 2.0) - float2(1.0);
                _24026 = float3(_6921, sqrt(fast::clamp(1.0 - dot(_6921, _6921), 0.0, 1.0)));
            }
            else
            {
                _24026 = (_6859.xyz * 2.0) - float3(1.0);
            }
            float2 _6943 = _24026.xy * _3176._m4.z;
            float3 _22476 = _24026;
            _22476.x = _6943.x;
            _22476.y = _6943.y;
            float3 _6871 = float3(dot(_23952, _6738), dot(_23952, _6741), dot(_23952, _6746)) + float3(0.0, 0.0, 1.0);
            float3 _6873 = _22476 * float3(-1.0, -1.0, 1.0);
            float3 _6884 = ((_6871 * dot(_6871, _6873)) / float3(_6871.z)) - _6873;
            _24076 = (((_6738 * _6884.x) + (_6741 * _6884.y)) + (_6746 * _6884.z)) * _23975.x;
        }
        else
        {
            _24076 = float3(0.0);
        }
        float3 _24125;
        if (_23975.y > 0.0)
        {
            bool3 _6762 = bool3(_3176._m7.y > 1.5);
            float3 _6763 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6762);
            float3 _6767 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6762);
            float3 _6772 = float3(0.0, _6731.y, 0.0);
            float4 _6964 = _3643.sample(_2833, _24038, gradient2d(_24058.xy, _24058.zw));
            float3 _24070;
            if (_3176._m6.z > 0.5)
            {
                float2 _24069;
                if (_3176._m6.z > 1.5)
                {
                    _24069 = _6964.xw;
                }
                else
                {
                    _24069 = _6964.xy;
                }
                float2 _7026 = (_24069 * 2.0) - float2(1.0);
                _24070 = float3(_7026, sqrt(fast::clamp(1.0 - dot(_7026, _7026), 0.0, 1.0)));
            }
            else
            {
                _24070 = (_6964.xyz * 2.0) - float3(1.0);
            }
            float2 _7048 = _24070.xy * _3176._m4.z;
            float3 _22487 = _24070;
            _22487.x = _7048.x;
            _22487.y = _7048.y;
            float3 _6976 = float3(dot(_23952, _6763), dot(_23952, _6767), dot(_23952, _6772)) + float3(0.0, 0.0, 1.0);
            float3 _6978 = _22487 * float3(-1.0, -1.0, 1.0);
            float3 _6989 = ((_6976 * dot(_6976, _6978)) / float3(_6976.z)) - _6978;
            _24125 = _24076 + ((((_6763 * _6989.x) + (_6767 * _6989.y)) + (_6772 * _6989.z)) * _23975.y);
        }
        else
        {
            _24125 = _24076;
        }
        float3 _24126;
        if (_23975.z > 0.0)
        {
            bool3 _6787 = bool3(_6728);
            float3 _6788 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6787);
            float3 _6791 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6787);
            float3 _6796 = float3(0.0, 0.0, _6731.z);
            float4 _7069 = _3643.sample(_2833, _24085, gradient2d(_24107.xy, _24107.zw));
            float3 _24119;
            if (_3176._m6.z > 0.5)
            {
                float2 _24118;
                if (_3176._m6.z > 1.5)
                {
                    _24118 = _7069.xw;
                }
                else
                {
                    _24118 = _7069.xy;
                }
                float2 _7131 = (_24118 * 2.0) - float2(1.0);
                _24119 = float3(_7131, sqrt(fast::clamp(1.0 - dot(_7131, _7131), 0.0, 1.0)));
            }
            else
            {
                _24119 = (_7069.xyz * 2.0) - float3(1.0);
            }
            float2 _7153 = _24119.xy * _3176._m4.z;
            float3 _22498 = _24119;
            _22498.x = _7153.x;
            _22498.y = _7153.y;
            float3 _7081 = float3(dot(_23952, _6788), dot(_23952, _6791), dot(_23952, _6796)) + float3(0.0, 0.0, 1.0);
            float3 _7083 = _22498 * float3(-1.0, -1.0, 1.0);
            float3 _7094 = ((_7081 * dot(_7081, _7083)) / float3(_7081.z)) - _7083;
            _24126 = _24125 + ((((_6788 * _7094.x) + (_6791 * _7094.y)) + (_6796 * _7094.z)) * _23975.z);
        }
        else
        {
            _24126 = _24125;
        }
        float3 _6817 = cross(in.m_3387, in.m_3389);
        _24130 = fast::normalize((float3x3(cross(in.m_3389, in.m_3391), cross(in.m_3391, in.m_3387), _6817) * _24126) * ((dot(_6817, in.m_3391) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24131;
        if (_4426)
        {
            float3 _4447 = in.m_3251.xyz - (_23944 * dot(_23944, in.m_3251.xyz));
            float3 _24132;
            if (dot(_4447, _4447) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4455 = fast::normalize(_4447);
                float4 _4470 = _3643.sample(_2833, _4247);
                float3 _23947;
                if (_3176._m6.z > 0.5)
                {
                    float2 _23946;
                    if (_3176._m6.z > 1.5)
                    {
                        _23946 = _4470.xw;
                    }
                    else
                    {
                        _23946 = _4470.xy;
                    }
                    float2 _4491 = (_23946 * 2.0) - float2(1.0);
                    _23947 = float3(_4491, sqrt(fast::clamp(1.0 - dot(_4491, _4491), 0.0, 1.0)));
                }
                else
                {
                    _23947 = (_4470.xyz * 2.0) - float3(1.0);
                }
                float2 _4513 = _23947.xy * _3176._m4.z;
                _24132 = fast::normalize(((_4455 * _4513.x) + ((cross(_23944, _4455) * ((in.m_3251.w < 0.0) ? (-1.0) : 1.0)) * _4513.y)) + (_23944 * _23947.z));
            }
            else
            {
                _24132 = _23944;
            }
            _24131 = _24132;
        }
        else
        {
            _24131 = _23944;
        }
        _24130 = _24131;
    }
    bool _4536 = _3176._m5.w > 0.5;
    float _24127;
    if (_4536)
    {
        _24127 = fast::clamp(_3176._m1.z, 0.0, 1.0);
    }
    else
    {
        _24127 = 0.0;
    }
    bool _4554;
    if (_4536)
    {
        _4554 = !gl_FrontFacing;
    }
    else
    {
        _4554 = _4536;
    }
    float3 _24901;
    if (_4554 && (_24127 <= 0.0))
    {
        _24901 = -_24130;
    }
    else
    {
        _24901 = _24130;
    }
    float3 _4566 = fast::normalize(_346._m4.xyz);
    float3 _4572 = _346._m6.xyz - in.m_3867;
    float3 _4573 = fast::normalize(_4572);
    float3 _4578 = fast::normalize(_4566 + _4573);
    float3 _4584 = _4338 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4589 = in.m_4586.x > 0.5;
    float3 _24882;
    float _24954;
    if ((_346._m5.w > 0.5) && _4589)
    {
        float _24210;
        float3 _24211;
        do
        {
            int _7187 = int(_346._m21.x);
            float _7195 = dot(_346._m20.xyz, in.m_3867) + _346._m20.w;
            int _24133;
            _24133 = 0;
            for (;;)
            {
                bool _7201 = _24133 < (_7187 - 1);
                bool _7209;
                if (_7201)
                {
                    _7209 = _7195 > _346._m16[_24133];
                }
                else
                {
                    _7209 = _7201;
                }
                if (_7209)
                {
                    _24133++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7195 > _346._m16[_24133])
            {
                _24211 = float3(1.0);
                _24210 = 1.0;
                break;
            }
            float _7330;
            bool _7331;
            float _7227 = dot(_4584, _4566);
            float _7233 = sqrt(fast::max(1.0 - (_7227 * _7227), 0.0));
            float _24135;
            do
            {
                _7330 = _346._m25.z;
                _7331 = _7330 <= 0.0;
                if (_7331)
                {
                    _24135 = _346._m22.z;
                    break;
                }
                _24135 = fast::max(_346._m25.w * (length(float3(_346._m14[_24133][0].x, _346._m14[_24133][1].x, _346._m14[_24133][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                break;
            } while(false);
            float _24153;
            do
            {
                float4 _7388 = _346._m14[_24133] * float4(in.m_3867 + (_4584 * (_346._m18[_24133] * (1.0 + (_24135 * _7233)))), 1.0);
                float _7391 = _7388.x;
                bool _7392 = _7391 < 0.0;
                bool _7399;
                if (!_7392)
                {
                    _7399 = _7391 > 1.0;
                }
                else
                {
                    _7399 = _7392;
                }
                bool _7406;
                if (!_7399)
                {
                    _7406 = _7388.y < 0.0;
                }
                else
                {
                    _7406 = _7399;
                }
                bool _7413;
                if (!_7406)
                {
                    _7413 = _7388.y > 1.0;
                }
                else
                {
                    _7413 = _7406;
                }
                if (_7413)
                {
                    _24153 = 1.0;
                    break;
                }
                float2 _7426 = float2(float(_24133 & 1), float(_24133 >> 1)) * _346._m23.xy;
                float _7433 = fast::min(_7388.z, 1.0) - _346._m19[_24133];
                float2 _7456 = _7426 + (_7388.xy * _346._m23.xy);
                float2 _7469 = _346._m22.xy * 0.5;
                float4 _7482 = float4(_7426 + _7469, (_7426 + _346._m23.xy) - _7469);
                float _24151;
                do
                {
                    int _7499 = int(_7330);
                    if (_7499 > 0)
                    {
                        float2 _7533 = _346._m22.xy * _24135;
                        float _7535 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7543 = 1.0 / float(_7499);
                        float _24149;
                        float _24150;
                        float2 _24152;
                        _24152 = float2(cos(_7535), sin(_7535));
                        _24150 = 0.0;
                        _24149 = 0.0;
                        for (int _24148 = 0; _24148 < _7499; )
                        {
                            float _7554 = (float(_24148) + 0.5) * _7543;
                            float _7561 = 1.0 - (0.5 * _7554);
                            float2 _7571 = fast::clamp(_7456 + ((_24152 * sqrt(_7554)) * _7533), _7482.xy, _7482.zw);
                            _24152 = float2((_24152.x * (-0.7373688220977783203125)) - (_24152.y * 0.675490319728851318359375), (_24152.x * 0.675490319728851318359375) + (_24152.y * (-0.7373688220977783203125)));
                            _24150 += _7561;
                            _24149 += (_7561 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7571, _7433).xy, _7433));
                            _24148++;
                            continue;
                        }
                        _24151 = _24149 / _24150;
                        break;
                    }
                    float _24147;
                    do
                    {
                        int _7640 = int(_346._m22.z);
                        if (_7640 <= 0)
                        {
                            _24147 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7456, _7482.xy, _7482.zw), _7433).xy, _7433);
                            break;
                        }
                        float2 _7663 = (_7456 / _346._m22.xy) + float2(0.5);
                        float2 _7664 = floor(_7663);
                        float2 _7669 = _7663 - _7664;
                        float2 _7672 = _7664 - float2(0.5);
                        bool _7676 = _7640 == 1;
                        spvUnsafeArray<float2, 3> _7624;
                        spvUnsafeArray<float2, 3> _7625;
                        if (_7676)
                        {
                            float2 _7679 = _7669 * 2.0;
                            _7624[0] = float2(3.0) - _7679;
                            _7624[1] = float2(1.0) + _7679;
                            _7625[0] = ((float2(2.0) - _7669) / _7624[0]) - float2(1.0);
                            _7625[1] = (_7669 / _7624[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7706 = _7669 * 3.0;
                            _7624[0] = float2(4.0) - _7706;
                            _7624[1] = float2(7.0);
                            _7624[2] = float2(1.0) + _7706;
                            _7625[0] = ((float2(3.0) - (_7669 * 2.0)) / _7624[0]) - float2(2.0);
                            _7625[1] = (float2(3.0) + _7669) / _7624[1];
                            _7625[2] = (_7669 / _7624[2]) + float2(2.0);
                        }
                        int _26082 = _7676 ? 2 : 3;
                        int _24137;
                        float _24140;
                        _24140 = 0.0;
                        _24137 = 0;
                        float _24146;
                        for (; _24137 < _26082; _24140 = _24146, _24137++)
                        {
                            _24146 = _24140;
                            for (int _24143 = 0; _24143 < _26082; )
                            {
                                float2 _7768 = fast::clamp(_346._m22.xy * (_7672 + float2(_7625[_24143].x, _7625[_24137].y)), _7482.xy, _7482.zw);
                                _24146 += ((_7624[_24143].x * _7624[_24137].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_7768, _7433).xy, _7433));
                                _24143++;
                                continue;
                            }
                        }
                        _24147 = _24140 * (_7676 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24151 = _24147;
                    break;
                } while(false);
                _24153 = _24151;
                break;
            } while(false);
            float3 _24205;
            float _24208;
            if (_7195 > _346._m17[_24133])
            {
                float _7269 = (_7195 - _346._m17[_24133]) / (_346._m16[_24133] - _346._m17[_24133]);
                int _7271 = _24133 + 1;
                float3 _24206;
                float _24209;
                if (_7271 < _7187)
                {
                    float _24164;
                    do
                    {
                        if (_7331)
                        {
                            _24164 = _346._m22.z;
                            break;
                        }
                        _24164 = fast::max(_346._m25.w * (length(float3(_346._m14[_7271][0].x, _346._m14[_7271][1].x, _346._m14[_7271][2].x)) / length(float3(_346._m14[0][0].x, _346._m14[0][1].x, _346._m14[0][2].x))), fast::min(_346._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24183;
                    do
                    {
                        float4 _7867 = _346._m14[_7271] * float4(in.m_3867 + (_4584 * (_346._m18[_7271] * (1.0 + (_24164 * _7233)))), 1.0);
                        float _7870 = _7867.x;
                        bool _7871 = _7870 < 0.0;
                        bool _7878;
                        if (!_7871)
                        {
                            _7878 = _7870 > 1.0;
                        }
                        else
                        {
                            _7878 = _7871;
                        }
                        bool _7885;
                        if (!_7878)
                        {
                            _7885 = _7867.y < 0.0;
                        }
                        else
                        {
                            _7885 = _7878;
                        }
                        bool _7892;
                        if (!_7885)
                        {
                            _7892 = _7867.y > 1.0;
                        }
                        else
                        {
                            _7892 = _7885;
                        }
                        if (_7892)
                        {
                            _24183 = 1.0;
                            break;
                        }
                        float2 _7905 = float2(float(_7271 & 1), float(_7271 >> 1)) * _346._m23.xy;
                        float _7912 = fast::min(_7867.z, 1.0) - _346._m19[_7271];
                        float2 _7935 = _7905 + (_7867.xy * _346._m23.xy);
                        float2 _7948 = _346._m22.xy * 0.5;
                        float4 _7961 = float4(_7905 + _7948, (_7905 + _346._m23.xy) - _7948);
                        float _24181;
                        do
                        {
                            int _7978 = int(_7330);
                            if (_7978 > 0)
                            {
                                float2 _8012 = _346._m22.xy * _24164;
                                float _8014 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8022 = 1.0 / float(_7978);
                                float _24179;
                                float _24180;
                                float2 _24182;
                                _24182 = float2(cos(_8014), sin(_8014));
                                _24180 = 0.0;
                                _24179 = 0.0;
                                for (int _24178 = 0; _24178 < _7978; )
                                {
                                    float _8033 = (float(_24178) + 0.5) * _8022;
                                    float _8040 = 1.0 - (0.5 * _8033);
                                    float2 _8050 = fast::clamp(_7935 + ((_24182 * sqrt(_8033)) * _8012), _7961.xy, _7961.zw);
                                    _24182 = float2((_24182.x * (-0.7373688220977783203125)) - (_24182.y * 0.675490319728851318359375), (_24182.x * 0.675490319728851318359375) + (_24182.y * (-0.7373688220977783203125)));
                                    _24180 += _8040;
                                    _24179 += (_8040 * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8050, _7912).xy, _7912));
                                    _24178++;
                                    continue;
                                }
                                _24181 = _24179 / _24180;
                                break;
                            }
                            float _24177;
                            do
                            {
                                int _8119 = int(_346._m22.z);
                                if (_8119 <= 0)
                                {
                                    _24177 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_7935, _7961.xy, _7961.zw), _7912).xy, _7912);
                                    break;
                                }
                                float2 _8142 = (_7935 / _346._m22.xy) + float2(0.5);
                                float2 _8143 = floor(_8142);
                                float2 _8148 = _8142 - _8143;
                                float2 _8151 = _8143 - float2(0.5);
                                bool _8155 = _8119 == 1;
                                spvUnsafeArray<float2, 3> _8103;
                                spvUnsafeArray<float2, 3> _8104;
                                if (_8155)
                                {
                                    float2 _8158 = _8148 * 2.0;
                                    _8103[0] = float2(3.0) - _8158;
                                    _8103[1] = float2(1.0) + _8158;
                                    _8104[0] = ((float2(2.0) - _8148) / _8103[0]) - float2(1.0);
                                    _8104[1] = (_8148 / _8103[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8185 = _8148 * 3.0;
                                    _8103[0] = float2(4.0) - _8185;
                                    _8103[1] = float2(7.0);
                                    _8103[2] = float2(1.0) + _8185;
                                    _8104[0] = ((float2(3.0) - (_8148 * 2.0)) / _8103[0]) - float2(2.0);
                                    _8104[1] = (float2(3.0) + _8148) / _8103[1];
                                    _8104[2] = (_8148 / _8103[2]) + float2(2.0);
                                }
                                int _26084 = _8155 ? 2 : 3;
                                int _24167;
                                float _24170;
                                _24170 = 0.0;
                                _24167 = 0;
                                float _24176;
                                for (; _24167 < _26084; _24170 = _24176, _24167++)
                                {
                                    _24176 = _24170;
                                    for (int _24173 = 0; _24173 < _26084; )
                                    {
                                        float2 _8247 = fast::clamp(_346._m22.xy * (_8151 + float2(_8104[_24173].x, _8104[_24167].y)), _7961.xy, _7961.zw);
                                        _24176 += ((_8103[_24173].x * _8103[_24167].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(_8247, _7912).xy, _7912));
                                        _24173++;
                                        continue;
                                    }
                                }
                                _24177 = _24170 * (_8155 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24181 = _24177;
                            break;
                        } while(false);
                        _24183 = _24181;
                        break;
                    } while(false);
                    _24209 = mix(_24153, _24183, _7269);
                    _24206 = mix(_941[_24133], _941[_7271], float3(_7269));
                }
                else
                {
                    _24209 = mix(_24153, 1.0, _7269);
                    _24206 = _941[_24133];
                }
                _24208 = _24209;
                _24205 = _24206;
            }
            else
            {
                _24208 = _24153;
                _24205 = _941[_24133];
            }
            _24211 = select(float3(1.0), _24205, bool3(_346._m22.w > 0.5));
            _24210 = _24208;
            break;
        } while(false);
        _24954 = _24210;
        _24882 = _24250 * _24211;
    }
    else
    {
        _24954 = 1.0;
        _24882 = _24250;
    }
    float3 _4615 = _346._m5.xyz * _346._m4.w;
    bool _4619 = _3176._m6.w > 0.5;
    float _24598;
    if (_4619)
    {
        _24598 = 1.0;
    }
    else
    {
        float4 _24597;
        if (_4251)
        {
            float4 _24509;
            if (_23975.x > 0.0)
            {
                _24509 = _4180.sample(_2833, _23994, gradient2d(_24013.xy, _24013.zw)) * _23975.x;
            }
            else
            {
                _24509 = float4(0.0);
            }
            float4 _24595;
            if (_23975.y > 0.0)
            {
                _24595 = _24509 + (_4180.sample(_2833, _24038, gradient2d(_24058.xy, _24058.zw)) * _23975.y);
            }
            else
            {
                _24595 = _24509;
            }
            float4 _24596;
            if (_23975.z > 0.0)
            {
                _24596 = _24595 + (_4180.sample(_2833, _24085, gradient2d(_24107.xy, _24107.zw)) * _23975.z);
            }
            else
            {
                _24596 = _24595;
            }
            _24597 = _24596;
        }
        else
        {
            _24597 = _4180.sample(_2833, _4247);
        }
        _24598 = 1.0 + (_3176._m4.w * (_24597.x - 1.0));
    }
    float _24696;
    if (_4342)
    {
        float4 _24637;
        if (_4251)
        {
            float4 _24623;
            if (_23975.x > 0.0)
            {
                _24623 = _4652.sample(_2833, _23994, gradient2d(_24013.xy, _24013.zw)) * _23975.x;
            }
            else
            {
                _24623 = float4(0.0);
            }
            float4 _24635;
            if (_23975.y > 0.0)
            {
                _24635 = _24623 + (_4652.sample(_2833, _24038, gradient2d(_24058.xy, _24058.zw)) * _23975.y);
            }
            else
            {
                _24635 = _24623;
            }
            float4 _24636;
            if (_23975.z > 0.0)
            {
                _24636 = _24635 + (_4652.sample(_2833, _24085, gradient2d(_24107.xy, _24107.zw)) * _23975.z);
            }
            else
            {
                _24636 = _24635;
            }
            _24637 = _24636;
        }
        else
        {
            _24637 = _4652.sample(_2833, _4247);
        }
        _24696 = (1.0 + (_3176._m4.w * (_24637.x - 1.0))) * _24651.w;
    }
    else
    {
        _24696 = _24598;
    }
    float _4671 = abs(in.m_3251.w);
    float _25056;
    if (_4671 > 0.0)
    {
        _25056 = _24696 * fast::min(_4671, 1.0);
    }
    else
    {
        _25056 = _24696;
    }
    float3 _25639;
    if (!_4536)
    {
        float _4687 = dot(_24901, _4566);
        bool _4712 = _346._m29.x > 0.5;
        float3 _25614;
        if (_4712)
        {
            float _8458 = (_346._m29.z * _24901.x) - (_346._m29.w * _24901.z);
            float _8471 = (_346._m29.w * _24901.x) + (_346._m29.z * _24901.z);
            float _8489 = 1.09254801273345947265625 * _8458;
            spvUnsafeArray<float, 9> _22376 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24901.y, 0.48860299587249755859375 * _8471, 0.48860299587249755859375 * _8458, _8489 * _24901.y, (1.09254801273345947265625 * _24901.y) * _8471, 0.3153919875621795654296875 * (((3.0 * _8471) * _8471) - 1.0), _8489 * _8471, 0.546274006366729736328125 * ((_8458 * _8458) - (_24901.y * _24901.y)) });
            spvUnsafeArray<float, 9> _8403 = _22376;
            float3 _25613;
            _25613 = float3(0.0);
            for (int _25612 = 0; _25612 < 9; )
            {
                _25613 += (_2831.read(uint2((int2(496, 256) + int2(_25612, 0))), 0).xyz * _8403[_25612]);
                _25612++;
                continue;
            }
            _25614 = fast::max(_25613, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25614 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24901.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _4737 = (_24882 * ((_25614 * _25056) + ((_4615 * fast::max(_4687, 0.0)) * _24954))) + ((_4615 * ((powr(fast::max(dot(_24901, _4578), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4687))) * _24954);
        float3 _25641;
        if (_346._m34.y > 0.5)
        {
            float3 _25625;
            if (_4712)
            {
                float _8604 = (_346._m29.z * _24901.x) - (_346._m29.w * _24901.z);
                float _8617 = (_346._m29.w * _24901.x) + (_346._m29.z * _24901.z);
                float _8635 = 1.09254801273345947265625 * _8604;
                spvUnsafeArray<float, 9> _22357 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24901.y, 0.48860299587249755859375 * _8617, 0.48860299587249755859375 * _8604, _8635 * _24901.y, (1.09254801273345947265625 * _24901.y) * _8617, 0.3153919875621795654296875 * (((3.0 * _8617) * _8617) - 1.0), _8635 * _8617, 0.546274006366729736328125 * ((_8604 * _8604) - (_24901.y * _24901.y)) });
                spvUnsafeArray<float, 9> _8549 = _22357;
                float3 _25624;
                _25624 = float3(0.0);
                for (int _25623 = 0; _25623 < 9; )
                {
                    _25624 += (_2831.read(uint2((int2(496, 256) + int2(_25623, 0))), 0).xyz * _8549[_25623]);
                    _25623++;
                    continue;
                }
                _25625 = fast::max(_25624, float3(0.0)) * _346._m29.y;
            }
            else
            {
                _25625 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24901.y * 0.5) + 0.5)) * _346._m8.w;
            }
            int _8812 = int(_346._m34.y);
            int _8815 = int(_346._m34.x);
            float3 _25631;
            _25631 = _25625;
            float3 _25967;
            for (int _25630 = 0; _25630 < _8812; _25631 = _25967, _25630++)
            {
                int _8827 = 8 * (_8815 + _25630);
                float4 _9036 = as_type<float4>(_1581._m0[_8827 + 3]);
                float4 _9080 = as_type<float4>(_1581._m0[_8827]);
                float4 _9086 = as_type<float4>(_1581._m0[_8827 + 1]);
                float4 _9092 = as_type<float4>(_1581._m0[_8827 + 2]);
                float3 _9054 = _9080.xyz;
                float _9058 = _9080.w;
                float3 _9061 = _9086.xyz;
                float _9065 = _9086.w;
                float3 _9068 = _9092.xyz;
                float _9072 = _9092.w;
                float3 _9074 = float3(dot(_9054, in.m_3867) + _9058, dot(_9061, in.m_3867) + _9065, dot(_9068, in.m_3867) + _9072);
                float3 _8836 = _9036.xyz;
                float _8838 = _9036.w;
                float _25930;
                do
                {
                    float3 _9104 = _8836 - abs(_9074);
                    float _9112 = fast::min(_9104.x, fast::min(_9104.y, _9104.z));
                    if (_9112 <= 0.0)
                    {
                        _25930 = 0.0;
                        break;
                    }
                    if (_8838 <= 0.0)
                    {
                        _25930 = 1.0;
                        break;
                    }
                    float _9124 = fast::min(_9112 / _8838, 1.0);
                    _25930 = (_9124 * _9124) * (3.0 - (2.0 * _9124));
                    break;
                } while(false);
                if (_25930 <= 0.0)
                {
                    _25967 = _25631;
                    continue;
                }
                float3 _8847 = as_type<float4>(_1581._m0[_8827 + 4]).xyz;
                float4 _9145 = as_type<float4>(_1581._m0[_8827 + 5]);
                int _9151 = int(((device uint*)&_1581._m0[_8827 + 6])[0u]);
                float _9161 = dot(_9054, _24901);
                float _9167 = dot(_9061, _24901);
                float _9173 = dot(_9068, _24901);
                float3 _9174 = float3(_9161, _9167, _9173);
                float3 _8867 = (in.m_3867 + (_24901 * _9145.x)) + (_4573 * _9145.y);
                float3 _8886 = fast::clamp((((float3(dot(_9054, _8867) + _9058, dot(_9061, _8867) + _9065, dot(_9068, _8867) + _9072) + _8836) / fast::max(_8836 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8847) - float3(0.5), float3(0.0), _8847 - float3(1.0));
                int3 _8888 = int3(_8847);
                int3 _8895 = min(int3(_8886), max((_8888 - int3(2)), int3(0)));
                float3 _8899 = _8886 - float3(_8895);
                float _9254 = 0.48860299587249755859375 * _9167;
                float _9257 = 0.48860299587249755859375 * _9173;
                float _9260 = 0.48860299587249755859375 * _9161;
                float _9265 = 1.09254801273345947265625 * _9161;
                float _9268 = _9265 * _9167;
                float _9274 = (1.09254801273345947265625 * _9167) * _9173;
                float _9282 = 0.3153919875621795654296875 * (((3.0 * _9173) * _9173) - 1.0);
                float _9288 = _9265 * _9173;
                float _9302 = 0.546274006366729736328125 * ((_9161 * _9161) - (_9167 * _9167));
                int3 _9321 = _8888 - int3(1);
                int3 _9322 = min(_8895, _9321);
                int _9327 = _8888.x;
                int _9331 = _8888.y;
                int _9339 = _9151 + ((_9322.x + (_9327 * (_9322.y + (_9331 * _9322.z)))) * 4);
                float3 _9342 = float3(1.0) - _8899;
                float3 _9360 = (((((float3(_9322) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _9370 = dot(_9360 * rsqrt(fast::max(dot(_9360, _9360), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                float _9373 = _9342.x;
                float _9375 = _9342.y;
                float _9376 = _9373 * _9375;
                float _9378 = _9342.z;
                int _9402 = _9339 + 3;
                float _9388 = ((_9376 * _9378) * ((0.25 * (_9370 * _9370)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9402])[1u])).y > 0.5);
                int _9432 = _9339 + 1;
                int _9436 = _9339 + 2;
                float2 _9448 = float2(as_type<half2>(_1581._m0[_9339].y));
                float2 _9457 = float2(as_type<half2>(_1581._m0[_9432].x));
                float2 _9466 = float2(as_type<half2>(_1581._m0[_9432].w));
                float2 _9475 = float2(as_type<half2>(_1581._m0[_9436].z));
                float3 _9563 = (((((((float3(float2(as_type<half2>(_1581._m0[_9339].x)), _9448.x) * 0.2820949852466583251953125) + (float3(_9448.y, float2(as_type<half2>(_1581._m0[_9339].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_9339].w)), _9457.x) * _9257)) + (float3(_9457.y, float2(as_type<half2>(_1581._m0[_9432].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_9432].z)), _9466.x) * _9268)) + (float3(_9466.y, float2(as_type<half2>(_1581._m0[_9436].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_9436].y)), _9475.x) * _9282)) + (float3(_9475.y, float2(as_type<half2>(_1581._m0[_9436].w))) * _9288);
                int3 _9591 = min((_8895 + int3(1, 0, 0)), _9321);
                int _9608 = _9151 + ((_9591.x + (_9327 * (_9591.y + (_9331 * _9591.z)))) * 4);
                float3 _9629 = (((((float3(_9591) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _9639 = dot(_9629 * rsqrt(fast::max(dot(_9629, _9629), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                float _9645 = _8899.x * _9375;
                int _9671 = _9608 + 3;
                float _9657 = ((_9645 * _9378) * ((0.25 * (_9639 * _9639)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9671])[1u])).y > 0.5);
                int _9701 = _9608 + 1;
                int _9705 = _9608 + 2;
                float2 _9717 = float2(as_type<half2>(_1581._m0[_9608].y));
                float2 _9726 = float2(as_type<half2>(_1581._m0[_9701].x));
                float2 _9735 = float2(as_type<half2>(_1581._m0[_9701].w));
                float2 _9744 = float2(as_type<half2>(_1581._m0[_9705].z));
                float3 _9832 = (((((((float3(float2(as_type<half2>(_1581._m0[_9608].x)), _9717.x) * 0.2820949852466583251953125) + (float3(_9717.y, float2(as_type<half2>(_1581._m0[_9608].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_9608].w)), _9726.x) * _9257)) + (float3(_9726.y, float2(as_type<half2>(_1581._m0[_9701].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_9701].z)), _9735.x) * _9268)) + (float3(_9735.y, float2(as_type<half2>(_1581._m0[_9705].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_9705].y)), _9744.x) * _9282)) + (float3(_9744.y, float2(as_type<half2>(_1581._m0[_9705].w))) * _9288);
                int3 _9860 = min((_8895 + int3(0, 1, 0)), _9321);
                int _9877 = _9151 + ((_9860.x + (_9327 * (_9860.y + (_9331 * _9860.z)))) * 4);
                float3 _9898 = (((((float3(_9860) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _9908 = dot(_9898 * rsqrt(fast::max(dot(_9898, _9898), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                float _9914 = _9373 * _8899.y;
                int _9940 = _9877 + 3;
                float _9926 = ((_9914 * _9378) * ((0.25 * (_9908 * _9908)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_9940])[1u])).y > 0.5);
                int _9970 = _9877 + 1;
                int _9974 = _9877 + 2;
                float2 _9986 = float2(as_type<half2>(_1581._m0[_9877].y));
                float2 _9995 = float2(as_type<half2>(_1581._m0[_9970].x));
                float2 _10004 = float2(as_type<half2>(_1581._m0[_9970].w));
                float2 _10013 = float2(as_type<half2>(_1581._m0[_9974].z));
                float3 _10101 = (((((((float3(float2(as_type<half2>(_1581._m0[_9877].x)), _9986.x) * 0.2820949852466583251953125) + (float3(_9986.y, float2(as_type<half2>(_1581._m0[_9877].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_9877].w)), _9995.x) * _9257)) + (float3(_9995.y, float2(as_type<half2>(_1581._m0[_9970].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_9970].z)), _10004.x) * _9268)) + (float3(_10004.y, float2(as_type<half2>(_1581._m0[_9974].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_9974].y)), _10013.x) * _9282)) + (float3(_10013.y, float2(as_type<half2>(_1581._m0[_9974].w))) * _9288);
                int3 _10129 = min((_8895 + int3(1, 1, 0)), _9321);
                int _10146 = _9151 + ((_10129.x + (_9327 * (_10129.y + (_9331 * _10129.z)))) * 4);
                float3 _10167 = (((((float3(_10129) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _10177 = dot(_10167 * rsqrt(fast::max(dot(_10167, _10167), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                float _10183 = _8899.x * _8899.y;
                int _10209 = _10146 + 3;
                float _10195 = ((_10183 * _9378) * ((0.25 * (_10177 * _10177)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10209])[1u])).y > 0.5);
                int _10239 = _10146 + 1;
                int _10243 = _10146 + 2;
                float2 _10255 = float2(as_type<half2>(_1581._m0[_10146].y));
                float2 _10264 = float2(as_type<half2>(_1581._m0[_10239].x));
                float2 _10273 = float2(as_type<half2>(_1581._m0[_10239].w));
                float2 _10282 = float2(as_type<half2>(_1581._m0[_10243].z));
                float3 _10370 = (((((((float3(float2(as_type<half2>(_1581._m0[_10146].x)), _10255.x) * 0.2820949852466583251953125) + (float3(_10255.y, float2(as_type<half2>(_1581._m0[_10146].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_10146].w)), _10264.x) * _9257)) + (float3(_10264.y, float2(as_type<half2>(_1581._m0[_10239].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_10239].z)), _10273.x) * _9268)) + (float3(_10273.y, float2(as_type<half2>(_1581._m0[_10243].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_10243].y)), _10282.x) * _9282)) + (float3(_10282.y, float2(as_type<half2>(_1581._m0[_10243].w))) * _9288);
                int3 _10398 = min((_8895 + int3(0, 0, 1)), _9321);
                int _10415 = _9151 + ((_10398.x + (_9327 * (_10398.y + (_9331 * _10398.z)))) * 4);
                float3 _10436 = (((((float3(_10398) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _10446 = dot(_10436 * rsqrt(fast::max(dot(_10436, _10436), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                int _10478 = _10415 + 3;
                float _10464 = ((_9376 * _8899.z) * ((0.25 * (_10446 * _10446)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10478])[1u])).y > 0.5);
                int _10508 = _10415 + 1;
                int _10512 = _10415 + 2;
                float2 _10524 = float2(as_type<half2>(_1581._m0[_10415].y));
                float2 _10533 = float2(as_type<half2>(_1581._m0[_10508].x));
                float2 _10542 = float2(as_type<half2>(_1581._m0[_10508].w));
                float2 _10551 = float2(as_type<half2>(_1581._m0[_10512].z));
                float3 _10639 = (((((((float3(float2(as_type<half2>(_1581._m0[_10415].x)), _10524.x) * 0.2820949852466583251953125) + (float3(_10524.y, float2(as_type<half2>(_1581._m0[_10415].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_10415].w)), _10533.x) * _9257)) + (float3(_10533.y, float2(as_type<half2>(_1581._m0[_10508].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_10508].z)), _10542.x) * _9268)) + (float3(_10542.y, float2(as_type<half2>(_1581._m0[_10512].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_10512].y)), _10551.x) * _9282)) + (float3(_10551.y, float2(as_type<half2>(_1581._m0[_10512].w))) * _9288);
                float4 _8966 = (((float4((_9563 + (float3(float2(as_type<half2>(_1581._m0[_9402].x)), float2(as_type<half2>(_1581._m0[_9402].y)).x) * _9302)) * _9388, _9388) + float4((_9832 + (float3(float2(as_type<half2>(_1581._m0[_9671].x)), float2(as_type<half2>(_1581._m0[_9671].y)).x) * _9302)) * _9657, _9657)) + float4((_10101 + (float3(float2(as_type<half2>(_1581._m0[_9940].x)), float2(as_type<half2>(_1581._m0[_9940].y)).x) * _9302)) * _9926, _9926)) + float4((_10370 + (float3(float2(as_type<half2>(_1581._m0[_10209].x)), float2(as_type<half2>(_1581._m0[_10209].y)).x) * _9302)) * _10195, _10195)) + float4((_10639 + (float3(float2(as_type<half2>(_1581._m0[_10478].x)), float2(as_type<half2>(_1581._m0[_10478].y)).x) * _9302)) * _10464, _10464);
                int3 _10667 = min((_8895 + int3(1, 0, 1)), _9321);
                int _10684 = _9151 + ((_10667.x + (_9327 * (_10667.y + (_9331 * _10667.z)))) * 4);
                float3 _10705 = (((((float3(_10667) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _10715 = dot(_10705 * rsqrt(fast::max(dot(_10705, _10705), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                int _10747 = _10684 + 3;
                float _10733 = ((_9645 * _8899.z) * ((0.25 * (_10715 * _10715)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_10747])[1u])).y > 0.5);
                int _10777 = _10684 + 1;
                int _10781 = _10684 + 2;
                float2 _10793 = float2(as_type<half2>(_1581._m0[_10684].y));
                float2 _10802 = float2(as_type<half2>(_1581._m0[_10777].x));
                float2 _10811 = float2(as_type<half2>(_1581._m0[_10777].w));
                float2 _10820 = float2(as_type<half2>(_1581._m0[_10781].z));
                float3 _10908 = (((((((float3(float2(as_type<half2>(_1581._m0[_10684].x)), _10793.x) * 0.2820949852466583251953125) + (float3(_10793.y, float2(as_type<half2>(_1581._m0[_10684].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_10684].w)), _10802.x) * _9257)) + (float3(_10802.y, float2(as_type<half2>(_1581._m0[_10777].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_10777].z)), _10811.x) * _9268)) + (float3(_10811.y, float2(as_type<half2>(_1581._m0[_10781].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_10781].y)), _10820.x) * _9282)) + (float3(_10820.y, float2(as_type<half2>(_1581._m0[_10781].w))) * _9288);
                int3 _10936 = min((_8895 + int3(0, 1, 1)), _9321);
                int _10953 = _9151 + ((_10936.x + (_9327 * (_10936.y + (_9331 * _10936.z)))) * 4);
                float3 _10974 = (((((float3(_10936) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _10984 = dot(_10974 * rsqrt(fast::max(dot(_10974, _10974), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                int _11016 = _10953 + 3;
                float _11002 = ((_9914 * _8899.z) * ((0.25 * (_10984 * _10984)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11016])[1u])).y > 0.5);
                int _11046 = _10953 + 1;
                int _11050 = _10953 + 2;
                float2 _11062 = float2(as_type<half2>(_1581._m0[_10953].y));
                float2 _11071 = float2(as_type<half2>(_1581._m0[_11046].x));
                float2 _11080 = float2(as_type<half2>(_1581._m0[_11046].w));
                float2 _11089 = float2(as_type<half2>(_1581._m0[_11050].z));
                float3 _11177 = (((((((float3(float2(as_type<half2>(_1581._m0[_10953].x)), _11062.x) * 0.2820949852466583251953125) + (float3(_11062.y, float2(as_type<half2>(_1581._m0[_10953].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_10953].w)), _11071.x) * _9257)) + (float3(_11071.y, float2(as_type<half2>(_1581._m0[_11046].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_11046].z)), _11080.x) * _9268)) + (float3(_11080.y, float2(as_type<half2>(_1581._m0[_11050].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_11050].y)), _11089.x) * _9282)) + (float3(_11089.y, float2(as_type<half2>(_1581._m0[_11050].w))) * _9288);
                int3 _11205 = min((_8895 + int3(1)), _9321);
                int _11222 = _9151 + ((_11205.x + (_9327 * (_11205.y + (_9331 * _11205.z)))) * 4);
                float3 _11243 = (((((float3(_11205) + float3(0.5)) / _8847) * _8836) * 2.0) - _8836) - _9074;
                float _11253 = dot(_11243 * rsqrt(fast::max(dot(_11243, _11243), 1.0000000133514319600180897396058e-10)), _9174) + 1.0;
                int _11285 = _11222 + 3;
                float _11271 = ((_10183 * _8899.z) * ((0.25 * (_11253 * _11253)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_11285])[1u])).y > 0.5);
                int _11315 = _11222 + 1;
                int _11319 = _11222 + 2;
                float2 _11331 = float2(as_type<half2>(_1581._m0[_11222].y));
                float2 _11340 = float2(as_type<half2>(_1581._m0[_11315].x));
                float2 _11349 = float2(as_type<half2>(_1581._m0[_11315].w));
                float2 _11358 = float2(as_type<half2>(_1581._m0[_11319].z));
                float3 _11446 = (((((((float3(float2(as_type<half2>(_1581._m0[_11222].x)), _11331.x) * 0.2820949852466583251953125) + (float3(_11331.y, float2(as_type<half2>(_1581._m0[_11222].z))) * _9254)) + (float3(float2(as_type<half2>(_1581._m0[_11222].w)), _11340.x) * _9257)) + (float3(_11340.y, float2(as_type<half2>(_1581._m0[_11315].y))) * _9260)) + (float3(float2(as_type<half2>(_1581._m0[_11315].z)), _11349.x) * _9268)) + (float3(_11349.y, float2(as_type<half2>(_1581._m0[_11319].x))) * _9274)) + (float3(float2(as_type<half2>(_1581._m0[_11319].y)), _11358.x) * _9282)) + (float3(_11358.y, float2(as_type<half2>(_1581._m0[_11319].w))) * _9288);
                float4 _9005 = ((_8966 + float4((_10908 + (float3(float2(as_type<half2>(_1581._m0[_10747].x)), float2(as_type<half2>(_1581._m0[_10747].y)).x) * _9302)) * _10733, _10733)) + float4((_11177 + (float3(float2(as_type<half2>(_1581._m0[_11016].x)), float2(as_type<half2>(_1581._m0[_11016].y)).x) * _9302)) * _11002, _11002)) + float4((_11446 + (float3(float2(as_type<half2>(_1581._m0[_11285].x)), float2(as_type<half2>(_1581._m0[_11285].y)).x) * _9302)) * _11271, _11271);
                float _9009 = _9005.w;
                float3 _25968;
                if (_9009 > 9.9999997473787516355514526367188e-06)
                {
                    _25968 = mix(_25631, (fast::max(_9005.xyz, float3(0.0)) / float3(_9009)) * _9145.z, float3(_25930));
                }
                else
                {
                    _25968 = _25631;
                }
                _25967 = _25968;
            }
            _25641 = _4737 + ((_24882 * (_25631 - _25625)) * _25056);
        }
        else
        {
            _25641 = _4737;
        }
        float3 _25640;
        if (_346._m13.w > 0.5)
        {
            float2 _11484 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _11512 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _11484.y) * _346._m13.x) + _11484.x);
            uint _11514 = _11512 >> uint(2);
            uint _11516 = _11512 & 3u;
            uint _11520 = _3995._m0[_11514][_11516] & 65535u;
            uint _11522 = _3995._m0[_11514][_11516] >> uint(16);
            float3 _25642;
            _25642 = _25641;
            float3 _4854;
            spvUnsafeArray<float2, 3> _12079;
            spvUnsafeArray<float2, 3> _12080;
            spvUnsafeArray<float2, 3> _12435;
            spvUnsafeArray<float2, 3> _12436;
            for (uint _25638 = _11520; _25638 < (_11520 + _11522); _25642 = _4854, _25638++)
            {
                uint _11528 = _25638 / 3u;
                uint _11541 = (_4016._m0[_11528 >> uint(2)][_11528 & 3u] >> ((_25638 - (_11528 * 3u)) * 10u)) & 1023u;
                float3 _11558 = _3860._m0[_11541].xyz - in.m_3867;
                float _11561 = dot(_11558, _11558);
                float _11565 = _11561 * _3860._m0[_11541].w;
                float _11570 = fast::clamp(1.0 - (_11565 * _11565), 0.0, 1.0);
                float3 _11575 = _11558 * rsqrt(fast::max(_11561, 9.9999999392252902907785028219223e-09));
                float _11593 = fast::clamp((dot(-_11575, _3902._m0[_11541].xyz) * _3894._m0[_11541].w) + _3902._m0[_11541].w, 0.0, 1.0);
                float3 _11606 = _3894._m0[_11541].xyz * ((((_11570 * _11570) * _11593) * _11593) / fast::max(_11561, 9.9999997473787516355514526367188e-05));
                float3 _25887;
                if (_4589)
                {
                    float _25824;
                    do
                    {
                        uint _11644 = uint(_346._m21.z);
                        if (_11541 < _11644)
                        {
                            float _11666 = _346._m26[_11541].z * fast::max((_346._m15[_11541] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _11690 = _346._m15[_11541] * float4((in.m_3867 + (_4584 * (_11666 * _346._m25.x))) + (_11575 * (_11666 * _346._m25.y)), 1.0);
                            float _11692 = _11690.w;
                            if (_11692 <= 0.0)
                            {
                                _25824 = 1.0;
                                break;
                            }
                            float3 _11701 = _11690.xyz / float3(_11692);
                            float _11703 = _11701.x;
                            bool _11704 = _11703 < 0.0;
                            bool _11711;
                            if (!_11704)
                            {
                                _11711 = _11703 > 1.0;
                            }
                            else
                            {
                                _11711 = _11704;
                            }
                            bool _11718;
                            if (!_11711)
                            {
                                _11718 = _11701.y < 0.0;
                            }
                            else
                            {
                                _11718 = _11711;
                            }
                            bool _11725;
                            if (!_11718)
                            {
                                _11725 = _11701.y > 1.0;
                            }
                            else
                            {
                                _11725 = _11718;
                            }
                            bool _11732;
                            if (!_11725)
                            {
                                _11732 = _11701.z > 1.0;
                            }
                            else
                            {
                                _11732 = _11725;
                            }
                            if (_11732)
                            {
                                _25824 = 1.0;
                                break;
                            }
                            float _11738 = _11701.z;
                            float2 _11911 = _346._m26[_11541].xy + (_11701.xy * _346._m23.zw);
                            float2 _11924 = _346._m22.xy * 0.5;
                            float4 _11937 = float4(_346._m26[_11541].xy + _11924, (_346._m26[_11541].xy + _346._m23.zw) - _11924);
                            float _25822;
                            do
                            {
                                int _11954 = int(_346._m25.z);
                                if (_11954 > 0)
                                {
                                    float2 _11988 = _346._m22.xy * _346._m25.w;
                                    float _11990 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _11998 = 1.0 / float(_11954);
                                    float _25820;
                                    float _25821;
                                    float2 _25823;
                                    _25823 = float2(cos(_11990), sin(_11990));
                                    _25821 = 0.0;
                                    _25820 = 0.0;
                                    for (int _25819 = 0; _25819 < _11954; )
                                    {
                                        float _12009 = (float(_25819) + 0.5) * _11998;
                                        float2 _12013 = _25823 * sqrt(_12009);
                                        float _12016 = 1.0 - (0.5 * _12009);
                                        _25823 = float2((_25823.x * (-0.7373688220977783203125)) - (_25823.y * 0.675490319728851318359375), (_25823.x * 0.675490319728851318359375) + (_25823.y * (-0.7373688220977783203125)));
                                        _25821 += _12016;
                                        _25820 += (_12016 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_11911 + (_12013 * _11988), _11937.xy, _11937.zw), _11738).xy, _11738));
                                        _25819++;
                                        continue;
                                    }
                                    _25822 = _25820 / _25821;
                                    break;
                                }
                                float _25818;
                                do
                                {
                                    int _12095 = int(_346._m22.z);
                                    if (_12095 <= 0)
                                    {
                                        float2 _12105 = fast::clamp(_11911, _11937.xy, _11937.zw);
                                        _25818 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_12105, _11738).xy, _11738);
                                        break;
                                    }
                                    float2 _12118 = (_11911 / _346._m22.xy) + float2(0.5);
                                    float2 _12119 = floor(_12118);
                                    float2 _12124 = _12118 - _12119;
                                    float2 _12127 = _12119 - float2(0.5);
                                    bool _12131 = _12095 == 1;
                                    if (_12131)
                                    {
                                        float2 _12134 = _12124 * 2.0;
                                        _12079[0] = float2(3.0) - _12134;
                                        _12079[1] = float2(1.0) + _12134;
                                        _12080[0] = ((float2(2.0) - _12124) / _12079[0]) - float2(1.0);
                                        _12080[1] = (_12124 / _12079[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12161 = _12124 * 3.0;
                                        _12079[0] = float2(4.0) - _12161;
                                        _12079[1] = float2(7.0);
                                        _12079[2] = float2(1.0) + _12161;
                                        _12080[0] = ((float2(3.0) - (_12124 * 2.0)) / _12079[0]) - float2(2.0);
                                        _12080[1] = (float2(3.0) + _12124) / _12079[1];
                                        _12080[2] = (_12124 / _12079[2]) + float2(2.0);
                                    }
                                    int _26088 = _12131 ? 2 : 3;
                                    int _25808;
                                    float _25811;
                                    _25811 = 0.0;
                                    _25808 = 0;
                                    float _25817;
                                    for (; _25808 < _26088; _25811 = _25817, _25808++)
                                    {
                                        _25817 = _25811;
                                        for (int _25814 = 0; _25814 < _26088; )
                                        {
                                            _25817 += ((_12079[_25814].x * _12079[_25808].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12127 + float2(_12080[_25814].x, _12080[_25808].y)), _11937.xy, _11937.zw), _11738).xy, _11738));
                                            _25814++;
                                            continue;
                                        }
                                    }
                                    _25818 = _25811 * (_12131 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25822 = _25818;
                                break;
                            } while(false);
                            _25824 = _25822;
                            break;
                        }
                        uint _11750 = _11541 - _11644;
                        if (_11750 >= uint(_346._m21.w))
                        {
                            _25824 = 1.0;
                            break;
                        }
                        float _11771 = _346._m27[_11750].w * length(in.m_3867 - _346._m27[_11750].xyz);
                        float3 _11789 = ((in.m_3867 + (_4584 * (_11771 * _346._m25.x))) + (_11575 * (_11771 * _346._m25.y))) - _346._m27[_11750].xyz;
                        float3 _11791 = abs(_11789);
                        float _11793 = _11791.x;
                        float _11795 = _11791.y;
                        bool _11796 = _11793 >= _11795;
                        bool _11804;
                        if (_11796)
                        {
                            _11804 = _11793 >= _11791.z;
                        }
                        else
                        {
                            _11804 = _11796;
                        }
                        float _25788;
                        int _25790;
                        if (_11804)
                        {
                            _25790 = (_11789.x > 0.0) ? 0 : 1;
                            _25788 = _11793;
                        }
                        else
                        {
                            float _11816 = _11791.z;
                            bool _11817 = _11795 >= _11816;
                            int _25791;
                            if (_11817)
                            {
                                _25791 = (_11789.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25791 = (_11789.z > 0.0) ? 4 : 5;
                            }
                            _25790 = _25791;
                            _25788 = _11817 ? _11795 : _11816;
                        }
                        if (_25788 <= 0.0)
                        {
                            _25824 = 1.0;
                            break;
                        }
                        float2 _11854 = float2(dot(_11789, _1258[_25790]), dot(_11789, _1267[_25790])) / float2(_25788 * _346._m24.z);
                        float _11861 = _346._m28[_11750].z + (_346._m28[_11750].w / _25788);
                        if (_11861 > 1.0)
                        {
                            _25824 = 1.0;
                            break;
                        }
                        float2 _11879 = _346._m28[_11750].xy + (float2(float(spvSMod(_25790, 3)), float(_25790 / 3)) * _346._m24.xy);
                        float2 _12267 = _11879 + (float2(0.5 + (0.5 * _11854.x), 0.5 - (0.5 * _11854.y)) * _346._m24.xy);
                        float2 _12280 = _346._m22.xy * 0.5;
                        float4 _12293 = float4(_11879 + _12280, (_11879 + _346._m24.xy) - _12280);
                        float _25806;
                        do
                        {
                            int _12310 = int(_346._m25.z);
                            if (_12310 > 0)
                            {
                                float2 _12344 = _346._m22.xy * _346._m25.w;
                                float _12346 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12354 = 1.0 / float(_12310);
                                float _25804;
                                float _25805;
                                float2 _25807;
                                _25807 = float2(cos(_12346), sin(_12346));
                                _25805 = 0.0;
                                _25804 = 0.0;
                                for (int _25803 = 0; _25803 < _12310; )
                                {
                                    float _12365 = (float(_25803) + 0.5) * _12354;
                                    float2 _12369 = _25807 * sqrt(_12365);
                                    float _12372 = 1.0 - (0.5 * _12365);
                                    _25807 = float2((_25807.x * (-0.7373688220977783203125)) - (_25807.y * 0.675490319728851318359375), (_25807.x * 0.675490319728851318359375) + (_25807.y * (-0.7373688220977783203125)));
                                    _25805 += _12372;
                                    _25804 += (_12372 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12267 + (_12369 * _12344), _12293.xy, _12293.zw), _11861).xy, _11861));
                                    _25803++;
                                    continue;
                                }
                                _25806 = _25804 / _25805;
                                break;
                            }
                            float _25802;
                            do
                            {
                                int _12451 = int(_346._m22.z);
                                if (_12451 <= 0)
                                {
                                    _25802 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_12267, _12293.xy, _12293.zw), _11861).xy, _11861);
                                    break;
                                }
                                float2 _12474 = (_12267 / _346._m22.xy) + float2(0.5);
                                float2 _12475 = floor(_12474);
                                float2 _12480 = _12474 - _12475;
                                float2 _12483 = _12475 - float2(0.5);
                                bool _12487 = _12451 == 1;
                                if (_12487)
                                {
                                    float2 _12490 = _12480 * 2.0;
                                    _12435[0] = float2(3.0) - _12490;
                                    _12435[1] = float2(1.0) + _12490;
                                    _12436[0] = ((float2(2.0) - _12480) / _12435[0]) - float2(1.0);
                                    _12436[1] = (_12480 / _12435[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12517 = _12480 * 3.0;
                                    _12435[0] = float2(4.0) - _12517;
                                    _12435[1] = float2(7.0);
                                    _12435[2] = float2(1.0) + _12517;
                                    _12436[0] = ((float2(3.0) - (_12480 * 2.0)) / _12435[0]) - float2(2.0);
                                    _12436[1] = (float2(3.0) + _12480) / _12435[1];
                                    _12436[2] = (_12480 / _12435[2]) + float2(2.0);
                                }
                                int _26091 = _12487 ? 2 : 3;
                                int _25792;
                                float _25795;
                                _25795 = 0.0;
                                _25792 = 0;
                                float _25801;
                                for (; _25792 < _26091; _25795 = _25801, _25792++)
                                {
                                    _25801 = _25795;
                                    for (int _25798 = 0; _25798 < _26091; )
                                    {
                                        _25801 += ((_12435[_25798].x * _12435[_25792].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_12483 + float2(_12436[_25798].x, _12436[_25792].y)), _12293.xy, _12293.zw), _11861).xy, _11861));
                                        _25798++;
                                        continue;
                                    }
                                }
                                _25802 = _25795 * (_12487 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25806 = _25802;
                            break;
                        } while(false);
                        _25824 = _25806;
                        break;
                    } while(false);
                    _25887 = _11606 * _25824;
                }
                else
                {
                    _25887 = _11606;
                }
                float _4825 = dot(_24901, _11575);
                _4854 = _25642 + (((_24882 * fast::max(_4825, 0.0)) * _25887) + (_25887 * ((powr(fast::max(dot(_24901, fast::normalize(_11575 + _4573)), 0.0), _3176._m1.w) * _3176._m1.z) * step(0.0, _4825))));
            }
            _25640 = _25642;
        }
        else
        {
            _25640 = _25641;
        }
        _25639 = _25640;
    }
    else
    {
        float4 _24742;
        if (_4251)
        {
            float4 _24726;
            if (_23975.x > 0.0)
            {
                _24726 = _4652.sample(_2833, _23994, gradient2d(_24013.xy, _24013.zw)) * _23975.x;
            }
            else
            {
                _24726 = float4(0.0);
            }
            float4 _24740;
            if (_23975.y > 0.0)
            {
                _24740 = _24726 + (_4652.sample(_2833, _24038, gradient2d(_24058.xy, _24058.zw)) * _23975.y);
            }
            else
            {
                _24740 = _24726;
            }
            float4 _24741;
            if (_23975.z > 0.0)
            {
                _24741 = _24740 + (_4652.sample(_2833, _24085, gradient2d(_24107.xy, _24107.zw)) * _23975.z);
            }
            else
            {
                _24741 = _24740;
            }
            _24742 = _24741;
        }
        else
        {
            _24742 = _4652.sample(_2833, _4247);
        }
        float _4877 = fast::clamp(_3176._m4.x * _24742.z, 0.0, 1.0);
        float _4885 = fast::clamp(_3176._m4.y * _24742.y, 0.04500000178813934326171875, 1.0);
        float _24873;
        float _24891;
        if (_24759 > 0.0)
        {
            _24891 = mix(_4877, _24824.y, _24759);
            _24873 = mix(_4885, fast::max(_24824.x, 0.04500000178813934326171875), _24759);
        }
        else
        {
            _24891 = _4877;
            _24873 = _4885;
        }
        float _4904 = _24873 * _24873;
        float3 _4909 = _24882 * (1.0 - _24891);
        float3 _4915 = mix(float3(0.039999999105930328369140625), _24882, float3(_24891));
        bool _4919 = _24127 > 0.0;
        float3 _24938;
        if (_4919)
        {
            float3 _4924 = dfdx(in.m_3867);
            float3 _4926 = dfdy(in.m_3867);
            float3 _4927 = cross(_4924, _4926);
            float3 _24939;
            if (dot(_4927, _4927) > 9.9999996826552253889678874634872e-21)
            {
                _24939 = fast::normalize((fast::normalize(_4927) * ((dot(_4927, _4573) < 0.0) ? (-1.0) : 1.0)) + (_24901 - _4338));
            }
            else
            {
                _24939 = _24901;
            }
            _24938 = _24939;
        }
        else
        {
            _24938 = _24901;
        }
        float _4953 = fast::max(dot(_24938, _4573), 9.9999997473787516355514526367188e-05);
        float _4962 = dot(_24938, _4566);
        float _4963 = fast::clamp(_4962, 0.0, 1.0);
        float _4968 = fast::clamp(dot(_24938, _4578), 0.0, 1.0);
        float _4973 = fast::clamp(dot(_4573, _4578), 0.0, 1.0);
        float _24942;
        float _24943;
        if (_4919)
        {
            _24943 = fast::max(_4953, 0.5);
            _24942 = fast::max(_4973, 0.5);
        }
        else
        {
            _24943 = _4953;
            _24942 = _4973;
        }
        float3 _12680 = float3(1.0) - _4915;
        float3 _12683 = _4915 + (_12680 * powr(1.0 - _24942, 5.0));
        float _12690 = _4904 * _4904;
        float _12695 = _12690 - 1.0;
        float _12697 = ((_4968 * _4968) * _12695) + 1.0;
        float _12717 = 1.0 - _12690;
        float _12721 = sqrt(((_24943 * _24943) * _12717) + _12690);
        float3 _5019 = (((((float3(1.0) - _12683) * _4909) * fast::clamp(dot(_24901, _4566), 0.0, 1.0)) + (((_12683 * ((_12690 / ((3.1415927410125732421875 * _12697) * _12697)) * (0.5 / fast::max((_4963 * _12721) + (_24943 * sqrt(((_4963 * _4963) * _12717) + _12690)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4963)) * _4615) * _24954;
        float3 _25070;
        if (_4919)
        {
            _25070 = _5019 + (((((_4909 * _4615) * _24954) * _24127) * fast::clamp(-_4962, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4573, _4566), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25070 = _5019;
        }
        bool _5054 = _346._m29.x > 0.5;
        float3 _24992;
        float2 _25016;
        float3 _25028;
        if (_5054)
        {
            float4 _12754 = _2932.sample(_2934, (((float2(_24943, _24873) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _12813 = (_346._m29.z * _24901.x) - (_346._m29.w * _24901.z);
            float _12826 = (_346._m29.w * _24901.x) + (_346._m29.z * _24901.z);
            float _12844 = 1.09254801273345947265625 * _12813;
            spvUnsafeArray<float, 9> _22219 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24901.y, 0.48860299587249755859375 * _12826, 0.48860299587249755859375 * _12813, _12844 * _24901.y, (1.09254801273345947265625 * _24901.y) * _12826, 0.3153919875621795654296875 * (((3.0 * _12826) * _12826) - 1.0), _12844 * _12826, 0.546274006366729736328125 * ((_12813 * _12813) - (_24901.y * _24901.y)) });
            spvUnsafeArray<float, 9> _12758 = _22219;
            float3 _24974;
            _24974 = float3(0.0);
            for (int _24973 = 0; _24973 < 9; )
            {
                _24974 += (_2831.read(uint2((int2(496, 256) + int2(_24973, 0))), 0).xyz * _12758[_24973]);
                _24973++;
                continue;
            }
            float3 _5071 = reflect(-_4573, _24938);
            float _12939 = _5071.x;
            float _12944 = _5071.z;
            float2 _12976 = float2((precise::atan2((_346._m29.z * _12939) - (_346._m29.w * _12944), -((_346._m29.w * _12939) + (_346._m29.z * _12944))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5071.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _12908 = _24873 * 5.0;
            int _12911 = min(int(_12908), 4);
            float2 _12997 = (_12976 * float2(_2888[_12911].zw)) - float2(0.5);
            float2 _12999 = floor(_12997);
            float2 _13002 = _12997 - _12999;
            int _13005 = int(_12999.x);
            int _13008 = int(_12999.y);
            int _24977;
            if (_13005 < 0)
            {
                _24977 = _13005 + _2888[_12911].z;
            }
            else
            {
                _24977 = _13005;
            }
            int _24978;
            if (_24977 >= _2888[_12911].z)
            {
                _24978 = _24977 - _2888[_12911].z;
            }
            else
            {
                _24978 = _24977;
            }
            int _13028 = _24978 + 1;
            int _26092 = (_13028 == _2888[_12911].z) ? 0 : _13028;
            int _13043 = min((_13008 + 1), (_2888[_12911].w - 1));
            int _13045 = max(_13008, 0);
            float3 _13098 = float3(_13002.x);
            int _12918 = _12911 + 1;
            float2 _13130 = (_12976 * float2(_2888[_12918].zw)) - float2(0.5);
            float2 _13132 = floor(_13130);
            float2 _13135 = _13130 - _13132;
            int _13138 = int(_13132.x);
            int _13141 = int(_13132.y);
            int _24984;
            if (_13138 < 0)
            {
                _24984 = _13138 + _2888[_12918].z;
            }
            else
            {
                _24984 = _13138;
            }
            int _24985;
            if (_24984 >= _2888[_12918].z)
            {
                _24985 = _24984 - _2888[_12918].z;
            }
            else
            {
                _24985 = _24984;
            }
            int _13161 = _24985 + 1;
            int _26093 = (_13161 == _2888[_12918].z) ? 0 : _13161;
            int _13176 = min((_13141 + 1), (_2888[_12918].w - 1));
            int _13178 = max(_13141, 0);
            float3 _13231 = float3(_13135.x);
            float3 _12933 = mix(mix(mix(_2831.read(uint2((_2888[_12911].xy + int2(_24978, _13045))), 0).xyz, _2831.read(uint2((_2888[_12911].xy + int2(_26092, _13045))), 0).xyz, _13098), mix(_2831.read(uint2((_2888[_12911].xy + int2(_24978, _13043))), 0).xyz, _2831.read(uint2((_2888[_12911].xy + int2(_26092, _13043))), 0).xyz, _13098), float3(_13002.y)), mix(mix(_2831.read(uint2((_2888[_12918].xy + int2(_24985, _13178))), 0).xyz, _2831.read(uint2((_2888[_12918].xy + int2(_26093, _13178))), 0).xyz, _13231), mix(_2831.read(uint2((_2888[_12918].xy + int2(_24985, _13176))), 0).xyz, _2831.read(uint2((_2888[_12918].xy + int2(_26093, _13176))), 0).xyz, _13231), float3(_13135.y)), float3(_12908 - float(_12911))) * _346._m29.y;
            _25028 = fast::max(_24974, float3(0.0)) * _346._m29.y;
            _25016 = _12754.xy;
            _24992 = _12933;
        }
        else
        {
            float4 _13249 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _24873) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13251 = _13249.x;
            float3 _13286 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24901.y * 0.5) + 0.5)) * _346._m8.w;
            _25028 = _13286;
            _25016 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13251 * _13251, exp2((-9.27999973297119140625) * _24943)) * _13251) + _13249.y)) + _13249.zw;
            _24992 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4573, _24938).y * 0.5) + 0.5)) * _346._m8.w, _13286, float3(_24873));
        }
        bool _5103;
        if (_4619)
        {
            _5103 = _346._m33.z > 0.5;
        }
        else
        {
            _5103 = _4619;
        }
        float3 _25037;
        if (_5103)
        {
            float3 _25013;
            do
            {
                float _13365 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4584, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24873));
                if (_13365 <= 0.0)
                {
                    _25013 = _24992;
                    break;
                }
                float4 _13390 = _346._m30 * float4(in.m_3867 + ((_24901 - (_346._m31.xyz * dot(_24901, _346._m31.xyz))) * _346._m32.w), 1.0);
                float2 _13403 = ((float2(_13390.x, -_13390.y) / float2(_13390.w)) * 0.5) + float2(0.5);
                float _13407 = _346._m32.z * _24873;
                float3 _25011;
                float _25012;
                _25012 = 0.0;
                _25011 = float3(0.0);
                for (int _25010 = 0; _25010 < 12; )
                {
                    float _13414 = float(_25010);
                    float _13422 = _13414 * 2.3999631404876708984375;
                    float2 _13434 = _13403 + (float2(cos(_13422) * _346._m33.y, sin(_13422)) * (sqrt((_13414 + 0.5) * 0.083333335816860198974609375) * _13407));
                    float2 _13439 = fast::min(_13434, float2(1.0) - _13434);
                    float _13445 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13439.x, _13439.y));
                    float4 _13453 = _4180.sample(_2833, fast::clamp(_13434, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13455 = _13453.xyz;
                    _25012 += (_13453.w * _13445);
                    _25011 += ((_13455 / (float3(1.0) - fast::min(_13455, float3(0.99500000476837158203125)))) * _13445);
                    _25010++;
                    continue;
                }
                _25013 = mix(_24992, (_25011 * float3(0.083333335816860198974609375)) + (_24992 * (1.0 - (_25012 * 0.083333335816860198974609375))), float3(_13365));
                break;
            } while(false);
            _25037 = _25013;
        }
        else
        {
            _25037 = _24992;
        }
        float3 _5123 = (_4915 * _25016.x) + float3(_25016.y);
        float3 _5128 = (float3(1.0) - _5123) * _4909;
        float3 _5139 = _25070 + (((_5128 * _25028) + (_5123 * _25037)) * _25056);
        float3 _25565;
        if ((_346._m34.x + _346._m34.y) > 0.5)
        {
            float3 _25078;
            if (_346._m34.y > 0.5)
            {
                int _13611 = int(_346._m34.y);
                int _13614 = int(_346._m34.x);
                float3 _25077;
                _25077 = _25028;
                float3 _25937;
                for (int _25076 = 0; _25076 < _13611; _25077 = _25937, _25076++)
                {
                    int _13626 = 8 * (_13614 + _25076);
                    float4 _13835 = as_type<float4>(_1581._m0[_13626 + 3]);
                    float4 _13879 = as_type<float4>(_1581._m0[_13626]);
                    float4 _13885 = as_type<float4>(_1581._m0[_13626 + 1]);
                    float4 _13891 = as_type<float4>(_1581._m0[_13626 + 2]);
                    float3 _13853 = _13879.xyz;
                    float _13857 = _13879.w;
                    float3 _13860 = _13885.xyz;
                    float _13864 = _13885.w;
                    float3 _13867 = _13891.xyz;
                    float _13871 = _13891.w;
                    float3 _13873 = float3(dot(_13853, in.m_3867) + _13857, dot(_13860, in.m_3867) + _13864, dot(_13867, in.m_3867) + _13871);
                    float3 _13635 = _13835.xyz;
                    float _13637 = _13835.w;
                    float _25607;
                    do
                    {
                        float3 _13903 = _13635 - abs(_13873);
                        float _13911 = fast::min(_13903.x, fast::min(_13903.y, _13903.z));
                        if (_13911 <= 0.0)
                        {
                            _25607 = 0.0;
                            break;
                        }
                        if (_13637 <= 0.0)
                        {
                            _25607 = 1.0;
                            break;
                        }
                        float _13923 = fast::min(_13911 / _13637, 1.0);
                        _25607 = (_13923 * _13923) * (3.0 - (2.0 * _13923));
                        break;
                    } while(false);
                    if (_25607 <= 0.0)
                    {
                        _25937 = _25077;
                        continue;
                    }
                    float3 _13646 = as_type<float4>(_1581._m0[_13626 + 4]).xyz;
                    float4 _13944 = as_type<float4>(_1581._m0[_13626 + 5]);
                    int _13950 = int(((device uint*)&_1581._m0[_13626 + 6])[0u]);
                    float _13960 = dot(_13853, _24901);
                    float _13966 = dot(_13860, _24901);
                    float _13972 = dot(_13867, _24901);
                    float3 _13973 = float3(_13960, _13966, _13972);
                    float3 _13666 = (in.m_3867 + (_24901 * _13944.x)) + (_4573 * _13944.y);
                    float3 _13685 = fast::clamp((((float3(dot(_13853, _13666) + _13857, dot(_13860, _13666) + _13864, dot(_13867, _13666) + _13871) + _13635) / fast::max(_13635 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _13646) - float3(0.5), float3(0.0), _13646 - float3(1.0));
                    int3 _13687 = int3(_13646);
                    int3 _13694 = min(int3(_13685), max((_13687 - int3(2)), int3(0)));
                    float3 _13698 = _13685 - float3(_13694);
                    float _14053 = 0.48860299587249755859375 * _13966;
                    float _14056 = 0.48860299587249755859375 * _13972;
                    float _14059 = 0.48860299587249755859375 * _13960;
                    float _14064 = 1.09254801273345947265625 * _13960;
                    float _14067 = _14064 * _13966;
                    float _14073 = (1.09254801273345947265625 * _13966) * _13972;
                    float _14081 = 0.3153919875621795654296875 * (((3.0 * _13972) * _13972) - 1.0);
                    float _14087 = _14064 * _13972;
                    float _14101 = 0.546274006366729736328125 * ((_13960 * _13960) - (_13966 * _13966));
                    int3 _14120 = _13687 - int3(1);
                    int3 _14121 = min(_13694, _14120);
                    int _14126 = _13687.x;
                    int _14130 = _13687.y;
                    int _14138 = _13950 + ((_14121.x + (_14126 * (_14121.y + (_14130 * _14121.z)))) * 4);
                    float3 _14141 = float3(1.0) - _13698;
                    float3 _14159 = (((((float3(_14121) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _14169 = dot(_14159 * rsqrt(fast::max(dot(_14159, _14159), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    float _14172 = _14141.x;
                    float _14174 = _14141.y;
                    float _14175 = _14172 * _14174;
                    float _14177 = _14141.z;
                    int _14201 = _14138 + 3;
                    float _14187 = ((_14175 * _14177) * ((0.25 * (_14169 * _14169)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14201])[1u])).y > 0.5);
                    int _14231 = _14138 + 1;
                    int _14235 = _14138 + 2;
                    float2 _14247 = float2(as_type<half2>(_1581._m0[_14138].y));
                    float2 _14256 = float2(as_type<half2>(_1581._m0[_14231].x));
                    float2 _14265 = float2(as_type<half2>(_1581._m0[_14231].w));
                    float2 _14274 = float2(as_type<half2>(_1581._m0[_14235].z));
                    float3 _14362 = (((((((float3(float2(as_type<half2>(_1581._m0[_14138].x)), _14247.x) * 0.2820949852466583251953125) + (float3(_14247.y, float2(as_type<half2>(_1581._m0[_14138].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_14138].w)), _14256.x) * _14056)) + (float3(_14256.y, float2(as_type<half2>(_1581._m0[_14231].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_14231].z)), _14265.x) * _14067)) + (float3(_14265.y, float2(as_type<half2>(_1581._m0[_14235].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_14235].y)), _14274.x) * _14081)) + (float3(_14274.y, float2(as_type<half2>(_1581._m0[_14235].w))) * _14087);
                    int3 _14390 = min((_13694 + int3(1, 0, 0)), _14120);
                    int _14407 = _13950 + ((_14390.x + (_14126 * (_14390.y + (_14130 * _14390.z)))) * 4);
                    float3 _14428 = (((((float3(_14390) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _14438 = dot(_14428 * rsqrt(fast::max(dot(_14428, _14428), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    float _14444 = _13698.x * _14174;
                    int _14470 = _14407 + 3;
                    float _14456 = ((_14444 * _14177) * ((0.25 * (_14438 * _14438)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14470])[1u])).y > 0.5);
                    int _14500 = _14407 + 1;
                    int _14504 = _14407 + 2;
                    float2 _14516 = float2(as_type<half2>(_1581._m0[_14407].y));
                    float2 _14525 = float2(as_type<half2>(_1581._m0[_14500].x));
                    float2 _14534 = float2(as_type<half2>(_1581._m0[_14500].w));
                    float2 _14543 = float2(as_type<half2>(_1581._m0[_14504].z));
                    float3 _14631 = (((((((float3(float2(as_type<half2>(_1581._m0[_14407].x)), _14516.x) * 0.2820949852466583251953125) + (float3(_14516.y, float2(as_type<half2>(_1581._m0[_14407].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_14407].w)), _14525.x) * _14056)) + (float3(_14525.y, float2(as_type<half2>(_1581._m0[_14500].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_14500].z)), _14534.x) * _14067)) + (float3(_14534.y, float2(as_type<half2>(_1581._m0[_14504].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_14504].y)), _14543.x) * _14081)) + (float3(_14543.y, float2(as_type<half2>(_1581._m0[_14504].w))) * _14087);
                    int3 _14659 = min((_13694 + int3(0, 1, 0)), _14120);
                    int _14676 = _13950 + ((_14659.x + (_14126 * (_14659.y + (_14130 * _14659.z)))) * 4);
                    float3 _14697 = (((((float3(_14659) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _14707 = dot(_14697 * rsqrt(fast::max(dot(_14697, _14697), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    float _14713 = _14172 * _13698.y;
                    int _14739 = _14676 + 3;
                    float _14725 = ((_14713 * _14177) * ((0.25 * (_14707 * _14707)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_14739])[1u])).y > 0.5);
                    int _14769 = _14676 + 1;
                    int _14773 = _14676 + 2;
                    float2 _14785 = float2(as_type<half2>(_1581._m0[_14676].y));
                    float2 _14794 = float2(as_type<half2>(_1581._m0[_14769].x));
                    float2 _14803 = float2(as_type<half2>(_1581._m0[_14769].w));
                    float2 _14812 = float2(as_type<half2>(_1581._m0[_14773].z));
                    float3 _14900 = (((((((float3(float2(as_type<half2>(_1581._m0[_14676].x)), _14785.x) * 0.2820949852466583251953125) + (float3(_14785.y, float2(as_type<half2>(_1581._m0[_14676].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_14676].w)), _14794.x) * _14056)) + (float3(_14794.y, float2(as_type<half2>(_1581._m0[_14769].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_14769].z)), _14803.x) * _14067)) + (float3(_14803.y, float2(as_type<half2>(_1581._m0[_14773].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_14773].y)), _14812.x) * _14081)) + (float3(_14812.y, float2(as_type<half2>(_1581._m0[_14773].w))) * _14087);
                    int3 _14928 = min((_13694 + int3(1, 1, 0)), _14120);
                    int _14945 = _13950 + ((_14928.x + (_14126 * (_14928.y + (_14130 * _14928.z)))) * 4);
                    float3 _14966 = (((((float3(_14928) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _14976 = dot(_14966 * rsqrt(fast::max(dot(_14966, _14966), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    float _14982 = _13698.x * _13698.y;
                    int _15008 = _14945 + 3;
                    float _14994 = ((_14982 * _14177) * ((0.25 * (_14976 * _14976)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15008])[1u])).y > 0.5);
                    int _15038 = _14945 + 1;
                    int _15042 = _14945 + 2;
                    float2 _15054 = float2(as_type<half2>(_1581._m0[_14945].y));
                    float2 _15063 = float2(as_type<half2>(_1581._m0[_15038].x));
                    float2 _15072 = float2(as_type<half2>(_1581._m0[_15038].w));
                    float2 _15081 = float2(as_type<half2>(_1581._m0[_15042].z));
                    float3 _15169 = (((((((float3(float2(as_type<half2>(_1581._m0[_14945].x)), _15054.x) * 0.2820949852466583251953125) + (float3(_15054.y, float2(as_type<half2>(_1581._m0[_14945].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_14945].w)), _15063.x) * _14056)) + (float3(_15063.y, float2(as_type<half2>(_1581._m0[_15038].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_15038].z)), _15072.x) * _14067)) + (float3(_15072.y, float2(as_type<half2>(_1581._m0[_15042].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_15042].y)), _15081.x) * _14081)) + (float3(_15081.y, float2(as_type<half2>(_1581._m0[_15042].w))) * _14087);
                    int3 _15197 = min((_13694 + int3(0, 0, 1)), _14120);
                    int _15214 = _13950 + ((_15197.x + (_14126 * (_15197.y + (_14130 * _15197.z)))) * 4);
                    float3 _15235 = (((((float3(_15197) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _15245 = dot(_15235 * rsqrt(fast::max(dot(_15235, _15235), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    int _15277 = _15214 + 3;
                    float _15263 = ((_14175 * _13698.z) * ((0.25 * (_15245 * _15245)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15277])[1u])).y > 0.5);
                    int _15307 = _15214 + 1;
                    int _15311 = _15214 + 2;
                    float2 _15323 = float2(as_type<half2>(_1581._m0[_15214].y));
                    float2 _15332 = float2(as_type<half2>(_1581._m0[_15307].x));
                    float2 _15341 = float2(as_type<half2>(_1581._m0[_15307].w));
                    float2 _15350 = float2(as_type<half2>(_1581._m0[_15311].z));
                    float3 _15438 = (((((((float3(float2(as_type<half2>(_1581._m0[_15214].x)), _15323.x) * 0.2820949852466583251953125) + (float3(_15323.y, float2(as_type<half2>(_1581._m0[_15214].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_15214].w)), _15332.x) * _14056)) + (float3(_15332.y, float2(as_type<half2>(_1581._m0[_15307].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_15307].z)), _15341.x) * _14067)) + (float3(_15341.y, float2(as_type<half2>(_1581._m0[_15311].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_15311].y)), _15350.x) * _14081)) + (float3(_15350.y, float2(as_type<half2>(_1581._m0[_15311].w))) * _14087);
                    float4 _13765 = (((float4((_14362 + (float3(float2(as_type<half2>(_1581._m0[_14201].x)), float2(as_type<half2>(_1581._m0[_14201].y)).x) * _14101)) * _14187, _14187) + float4((_14631 + (float3(float2(as_type<half2>(_1581._m0[_14470].x)), float2(as_type<half2>(_1581._m0[_14470].y)).x) * _14101)) * _14456, _14456)) + float4((_14900 + (float3(float2(as_type<half2>(_1581._m0[_14739].x)), float2(as_type<half2>(_1581._m0[_14739].y)).x) * _14101)) * _14725, _14725)) + float4((_15169 + (float3(float2(as_type<half2>(_1581._m0[_15008].x)), float2(as_type<half2>(_1581._m0[_15008].y)).x) * _14101)) * _14994, _14994)) + float4((_15438 + (float3(float2(as_type<half2>(_1581._m0[_15277].x)), float2(as_type<half2>(_1581._m0[_15277].y)).x) * _14101)) * _15263, _15263);
                    int3 _15466 = min((_13694 + int3(1, 0, 1)), _14120);
                    int _15483 = _13950 + ((_15466.x + (_14126 * (_15466.y + (_14130 * _15466.z)))) * 4);
                    float3 _15504 = (((((float3(_15466) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _15514 = dot(_15504 * rsqrt(fast::max(dot(_15504, _15504), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    int _15546 = _15483 + 3;
                    float _15532 = ((_14444 * _13698.z) * ((0.25 * (_15514 * _15514)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15546])[1u])).y > 0.5);
                    int _15576 = _15483 + 1;
                    int _15580 = _15483 + 2;
                    float2 _15592 = float2(as_type<half2>(_1581._m0[_15483].y));
                    float2 _15601 = float2(as_type<half2>(_1581._m0[_15576].x));
                    float2 _15610 = float2(as_type<half2>(_1581._m0[_15576].w));
                    float2 _15619 = float2(as_type<half2>(_1581._m0[_15580].z));
                    float3 _15707 = (((((((float3(float2(as_type<half2>(_1581._m0[_15483].x)), _15592.x) * 0.2820949852466583251953125) + (float3(_15592.y, float2(as_type<half2>(_1581._m0[_15483].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_15483].w)), _15601.x) * _14056)) + (float3(_15601.y, float2(as_type<half2>(_1581._m0[_15576].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_15576].z)), _15610.x) * _14067)) + (float3(_15610.y, float2(as_type<half2>(_1581._m0[_15580].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_15580].y)), _15619.x) * _14081)) + (float3(_15619.y, float2(as_type<half2>(_1581._m0[_15580].w))) * _14087);
                    int3 _15735 = min((_13694 + int3(0, 1, 1)), _14120);
                    int _15752 = _13950 + ((_15735.x + (_14126 * (_15735.y + (_14130 * _15735.z)))) * 4);
                    float3 _15773 = (((((float3(_15735) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _15783 = dot(_15773 * rsqrt(fast::max(dot(_15773, _15773), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    int _15815 = _15752 + 3;
                    float _15801 = ((_14713 * _13698.z) * ((0.25 * (_15783 * _15783)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_15815])[1u])).y > 0.5);
                    int _15845 = _15752 + 1;
                    int _15849 = _15752 + 2;
                    float2 _15861 = float2(as_type<half2>(_1581._m0[_15752].y));
                    float2 _15870 = float2(as_type<half2>(_1581._m0[_15845].x));
                    float2 _15879 = float2(as_type<half2>(_1581._m0[_15845].w));
                    float2 _15888 = float2(as_type<half2>(_1581._m0[_15849].z));
                    float3 _15976 = (((((((float3(float2(as_type<half2>(_1581._m0[_15752].x)), _15861.x) * 0.2820949852466583251953125) + (float3(_15861.y, float2(as_type<half2>(_1581._m0[_15752].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_15752].w)), _15870.x) * _14056)) + (float3(_15870.y, float2(as_type<half2>(_1581._m0[_15845].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_15845].z)), _15879.x) * _14067)) + (float3(_15879.y, float2(as_type<half2>(_1581._m0[_15849].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_15849].y)), _15888.x) * _14081)) + (float3(_15888.y, float2(as_type<half2>(_1581._m0[_15849].w))) * _14087);
                    int3 _16004 = min((_13694 + int3(1)), _14120);
                    int _16021 = _13950 + ((_16004.x + (_14126 * (_16004.y + (_14130 * _16004.z)))) * 4);
                    float3 _16042 = (((((float3(_16004) + float3(0.5)) / _13646) * _13635) * 2.0) - _13635) - _13873;
                    float _16052 = dot(_16042 * rsqrt(fast::max(dot(_16042, _16042), 1.0000000133514319600180897396058e-10)), _13973) + 1.0;
                    int _16084 = _16021 + 3;
                    float _16070 = ((_14982 * _13698.z) * ((0.25 * (_16052 * _16052)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_16084])[1u])).y > 0.5);
                    int _16114 = _16021 + 1;
                    int _16118 = _16021 + 2;
                    float2 _16130 = float2(as_type<half2>(_1581._m0[_16021].y));
                    float2 _16139 = float2(as_type<half2>(_1581._m0[_16114].x));
                    float2 _16148 = float2(as_type<half2>(_1581._m0[_16114].w));
                    float2 _16157 = float2(as_type<half2>(_1581._m0[_16118].z));
                    float3 _16245 = (((((((float3(float2(as_type<half2>(_1581._m0[_16021].x)), _16130.x) * 0.2820949852466583251953125) + (float3(_16130.y, float2(as_type<half2>(_1581._m0[_16021].z))) * _14053)) + (float3(float2(as_type<half2>(_1581._m0[_16021].w)), _16139.x) * _14056)) + (float3(_16139.y, float2(as_type<half2>(_1581._m0[_16114].y))) * _14059)) + (float3(float2(as_type<half2>(_1581._m0[_16114].z)), _16148.x) * _14067)) + (float3(_16148.y, float2(as_type<half2>(_1581._m0[_16118].x))) * _14073)) + (float3(float2(as_type<half2>(_1581._m0[_16118].y)), _16157.x) * _14081)) + (float3(_16157.y, float2(as_type<half2>(_1581._m0[_16118].w))) * _14087);
                    float4 _13804 = ((_13765 + float4((_15707 + (float3(float2(as_type<half2>(_1581._m0[_15546].x)), float2(as_type<half2>(_1581._m0[_15546].y)).x) * _14101)) * _15532, _15532)) + float4((_15976 + (float3(float2(as_type<half2>(_1581._m0[_15815].x)), float2(as_type<half2>(_1581._m0[_15815].y)).x) * _14101)) * _15801, _15801)) + float4((_16245 + (float3(float2(as_type<half2>(_1581._m0[_16084].x)), float2(as_type<half2>(_1581._m0[_16084].y)).x) * _14101)) * _16070, _16070);
                    float _13808 = _13804.w;
                    float3 _25938;
                    if (_13808 > 9.9999997473787516355514526367188e-06)
                    {
                        _25938 = mix(_25077, (fast::max(_13804.xyz, float3(0.0)) / float3(_13808)) * _13944.z, float3(_25607));
                    }
                    else
                    {
                        _25938 = _25077;
                    }
                    _25937 = _25938;
                }
                _25078 = _25077;
            }
            else
            {
                _25078 = _25028;
            }
            float3 _25306;
            if (_346._m34.x > 0.5)
            {
                float3 _25115;
                if (_5054)
                {
                    float3 _5184 = reflect(-_4573, _24938);
                    float _16310 = _5184.x;
                    float _16315 = _5184.z;
                    float2 _16347 = float2((precise::atan2((_346._m29.z * _16310) - (_346._m29.w * _16315), -((_346._m29.w * _16310) + (_346._m29.z * _16315))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5184.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16279 = _24873 * 5.0;
                    int _16282 = min(int(_16279), 4);
                    float2 _16368 = (_16347 * float2(_2888[_16282].zw)) - float2(0.5);
                    float2 _16370 = floor(_16368);
                    float2 _16373 = _16368 - _16370;
                    int _16376 = int(_16370.x);
                    int _16379 = int(_16370.y);
                    int _25101;
                    if (_16376 < 0)
                    {
                        _25101 = _16376 + _2888[_16282].z;
                    }
                    else
                    {
                        _25101 = _16376;
                    }
                    int _25102;
                    if (_25101 >= _2888[_16282].z)
                    {
                        _25102 = _25101 - _2888[_16282].z;
                    }
                    else
                    {
                        _25102 = _25101;
                    }
                    int _16399 = _25102 + 1;
                    int _26094 = (_16399 == _2888[_16282].z) ? 0 : _16399;
                    int _16414 = min((_16379 + 1), (_2888[_16282].w - 1));
                    int _16416 = max(_16379, 0);
                    float3 _16469 = float3(_16373.x);
                    int _16289 = _16282 + 1;
                    float2 _16501 = (_16347 * float2(_2888[_16289].zw)) - float2(0.5);
                    float2 _16503 = floor(_16501);
                    float2 _16506 = _16501 - _16503;
                    int _16509 = int(_16503.x);
                    int _16512 = int(_16503.y);
                    int _25108;
                    if (_16509 < 0)
                    {
                        _25108 = _16509 + _2888[_16289].z;
                    }
                    else
                    {
                        _25108 = _16509;
                    }
                    int _25109;
                    if (_25108 >= _2888[_16289].z)
                    {
                        _25109 = _25108 - _2888[_16289].z;
                    }
                    else
                    {
                        _25109 = _25108;
                    }
                    int _16532 = _25109 + 1;
                    int _26095 = (_16532 == _2888[_16289].z) ? 0 : _16532;
                    int _16547 = min((_16512 + 1), (_2888[_16289].w - 1));
                    int _16549 = max(_16512, 0);
                    float3 _16602 = float3(_16506.x);
                    float3 _16304 = mix(mix(mix(_2831.read(uint2((_2888[_16282].xy + int2(_25102, _16416))), 0).xyz, _2831.read(uint2((_2888[_16282].xy + int2(_26094, _16416))), 0).xyz, _16469), mix(_2831.read(uint2((_2888[_16282].xy + int2(_25102, _16414))), 0).xyz, _2831.read(uint2((_2888[_16282].xy + int2(_26094, _16414))), 0).xyz, _16469), float3(_16373.y)), mix(mix(_2831.read(uint2((_2888[_16289].xy + int2(_25109, _16549))), 0).xyz, _2831.read(uint2((_2888[_16289].xy + int2(_26095, _16549))), 0).xyz, _16602), mix(_2831.read(uint2((_2888[_16289].xy + int2(_25109, _16547))), 0).xyz, _2831.read(uint2((_2888[_16289].xy + int2(_26095, _16547))), 0).xyz, _16602), float3(_16506.y)), float3(_16279 - float(_16282))) * _346._m29.y;
                    _25115 = _16304;
                }
                else
                {
                    _25115 = mix(mix(_346._m9.xyz, _346._m8.xyz, float3((reflect(-_4573, _24938).y * 0.5) + 0.5)) * _346._m8.w, _25028, float3(_24873));
                }
                float3 _5204 = reflect(-_4573, _24938);
                int _16668 = int(_346._m34.x);
                float _25131;
                float3 _25197;
                _25197 = float3(0.0);
                _25131 = 0.0;
                float _25951;
                float3 _25952;
                for (int _25130 = 0; _25130 < _16668; _25197 = _25952, _25131 = _25951, _25130++)
                {
                    if (_25131 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _16680 = _25130 * 8;
                    float4 _16795 = as_type<float4>(_1581._m0[_16680]);
                    float4 _16801 = as_type<float4>(_1581._m0[_16680 + 1]);
                    float4 _16807 = as_type<float4>(_1581._m0[_16680 + 2]);
                    float3 _16769 = _16795.xyz;
                    float3 _16776 = _16801.xyz;
                    float3 _16783 = _16807.xyz;
                    float3 _16789 = float3(dot(_16769, in.m_3867) + _16795.w, dot(_16776, in.m_3867) + _16801.w, dot(_16783, in.m_3867) + _16807.w);
                    float4 _16813 = as_type<float4>(_1581._m0[_16680 + 3]);
                    float _16691 = _16813.w;
                    float _25132;
                    do
                    {
                        float3 _16825 = _16813.xyz - abs(_16789);
                        float _16833 = fast::min(_16825.x, fast::min(_16825.y, _16825.z));
                        if (_16833 <= 0.0)
                        {
                            _25132 = 0.0;
                            break;
                        }
                        if (_16691 <= 0.0)
                        {
                            _25132 = 1.0;
                            break;
                        }
                        float _16845 = fast::min(_16833 / _16691, 1.0);
                        _25132 = (_16845 * _16845) * (3.0 - (2.0 * _16845));
                        break;
                    } while(false);
                    if (_25132 <= 0.0)
                    {
                        _25952 = _25197;
                        _25951 = _25131;
                        continue;
                    }
                    float4 _16860 = as_type<float4>(_1581._m0[_16680 + 4]);
                    float4 _16866 = as_type<float4>(_1581._m0[_16680 + 5]);
                    float3 _16889 = float3(dot(_16769, _5204), dot(_16776, _5204), dot(_16783, _5204));
                    float3 _25134;
                    if (_16860.w > 0.5)
                    {
                        float3 _16713 = _16860.xyz;
                        float3 _16919 = -_16713;
                        float3 _16921 = fast::clamp(_16789, _16919, _16713);
                        float3 _16931 = step(float3(9.9999999747524270787835121154785e-07), abs(_16889));
                        float3 _16941 = mix(float3(1000000015047466219876688855040.0), (mix(_16919, _16713, step(float3(0.0), _16889)) - _16921) / mix(float3(9.9999999747524270787835121154785e-07), _16889, _16931), _16931);
                        float3 _16957 = (_16921 + (_16889 * fast::max(fast::min(_16941.x, fast::min(_16941.y, _16941.z)), 0.0))) - _16866.xyz;
                        float3 _25133;
                        if (dot(_16957, _16957) > 9.9999999600419720025001879548654e-13)
                        {
                            _25133 = fast::normalize(_16957);
                        }
                        else
                        {
                            _25133 = _16889;
                        }
                        _25134 = _25133;
                    }
                    else
                    {
                        _25134 = _16889;
                    }
                    int _16974 = int(((device uint*)&_1581._m0[_16680 + 6])[0u]);
                    float2 _17024 = float2((precise::atan2(_25134.x, -_25134.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25134.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16990 = _24873 * 5.0;
                    int _16993 = min(int(_16990), 4);
                    int _17064 = _16974 + _1653[_16993].x;
                    float2 _17071 = (_17024 * float2(_1653[_16993].yz)) - float2(0.5);
                    float2 _17073 = floor(_17071);
                    float2 _17076 = _17071 - _17073;
                    int _17079 = int(_17073.x);
                    int _17082 = int(_17073.y);
                    int _25135;
                    if (_17079 < 0)
                    {
                        _25135 = _17079 + _1653[_16993].y;
                    }
                    else
                    {
                        _25135 = _17079;
                    }
                    int _25136;
                    if (_25135 >= _1653[_16993].y)
                    {
                        _25136 = _25135 - _1653[_16993].y;
                    }
                    else
                    {
                        _25136 = _25135;
                    }
                    int _17102 = _25136 + 1;
                    int _26096 = (_17102 == _1653[_16993].y) ? 0 : _17102;
                    int _17170 = _17064 + (max(_17082, 0) * _1653[_16993].y);
                    int _17172 = _17170 + _25136;
                    int _17174 = _17172 >> 1;
                    uint2 _25142;
                    if ((_17172 & 1) == 0)
                    {
                        _25142 = _1581._m0[_17174].xy;
                    }
                    else
                    {
                        _25142 = _1581._m0[_17174].zw;
                    }
                    int _17210 = _17170 + _26096;
                    int _17212 = _17210 >> 1;
                    uint2 _25144;
                    if ((_17210 & 1) == 0)
                    {
                        _25144 = _1581._m0[_17212].xy;
                    }
                    else
                    {
                        _25144 = _1581._m0[_17212].zw;
                    }
                    int _17246 = _17064 + (min((_17082 + 1), (_1653[_16993].z - 1)) * _1653[_16993].y);
                    int _17248 = _17246 + _25136;
                    int _17250 = _17248 >> 1;
                    uint2 _25147;
                    if ((_17248 & 1) == 0)
                    {
                        _25147 = _1581._m0[_17250].xy;
                    }
                    else
                    {
                        _25147 = _1581._m0[_17250].zw;
                    }
                    int _17286 = _17246 + _26096;
                    int _17288 = _17286 >> 1;
                    uint2 _25148;
                    if ((_17286 & 1) == 0)
                    {
                        _25148 = _1581._m0[_17288].xy;
                    }
                    else
                    {
                        _25148 = _1581._m0[_17288].zw;
                    }
                    float3 _17148 = float3(_17076.x);
                    int _16999 = _16993 + 1;
                    int _17351 = _16974 + _1653[_16999].x;
                    float2 _17358 = (_17024 * float2(_1653[_16999].yz)) - float2(0.5);
                    float2 _17360 = floor(_17358);
                    float2 _17363 = _17358 - _17360;
                    int _17366 = int(_17360.x);
                    int _17369 = int(_17360.y);
                    int _25149;
                    if (_17366 < 0)
                    {
                        _25149 = _17366 + _1653[_16999].y;
                    }
                    else
                    {
                        _25149 = _17366;
                    }
                    int _25150;
                    if (_25149 >= _1653[_16999].y)
                    {
                        _25150 = _25149 - _1653[_16999].y;
                    }
                    else
                    {
                        _25150 = _25149;
                    }
                    int _17389 = _25150 + 1;
                    int _26097 = (_17389 == _1653[_16999].y) ? 0 : _17389;
                    int _17457 = _17351 + (max(_17369, 0) * _1653[_16999].y);
                    int _17459 = _17457 + _25150;
                    int _17461 = _17459 >> 1;
                    uint2 _25156;
                    if ((_17459 & 1) == 0)
                    {
                        _25156 = _1581._m0[_17461].xy;
                    }
                    else
                    {
                        _25156 = _1581._m0[_17461].zw;
                    }
                    int _17497 = _17457 + _26097;
                    int _17499 = _17497 >> 1;
                    uint2 _25158;
                    if ((_17497 & 1) == 0)
                    {
                        _25158 = _1581._m0[_17499].xy;
                    }
                    else
                    {
                        _25158 = _1581._m0[_17499].zw;
                    }
                    int _17533 = _17351 + (min((_17369 + 1), (_1653[_16999].z - 1)) * _1653[_16999].y);
                    int _17535 = _17533 + _25150;
                    int _17537 = _17535 >> 1;
                    uint2 _25161;
                    if ((_17535 & 1) == 0)
                    {
                        _25161 = _1581._m0[_17537].xy;
                    }
                    else
                    {
                        _25161 = _1581._m0[_17537].zw;
                    }
                    int _17573 = _17533 + _26097;
                    int _17575 = _17573 >> 1;
                    uint2 _25162;
                    if ((_17573 & 1) == 0)
                    {
                        _25162 = _1581._m0[_17575].xy;
                    }
                    else
                    {
                        _25162 = _1581._m0[_17575].zw;
                    }
                    float3 _17435 = float3(_17363.x);
                    float3 _16729 = mix(mix(mix(float3(float2(as_type<half2>(_25142.x)), float2(as_type<half2>(_25142.y)).x), float3(float2(as_type<half2>(_25144.x)), float2(as_type<half2>(_25144.y)).x), _17148), mix(float3(float2(as_type<half2>(_25147.x)), float2(as_type<half2>(_25147.y)).x), float3(float2(as_type<half2>(_25148.x)), float2(as_type<half2>(_25148.y)).x), _17148), float3(_17076.y)), mix(mix(float3(float2(as_type<half2>(_25156.x)), float2(as_type<half2>(_25156.y)).x), float3(float2(as_type<half2>(_25158.x)), float2(as_type<half2>(_25158.y)).x), _17435), mix(float3(float2(as_type<half2>(_25161.x)), float2(as_type<half2>(_25161.y)).x), float3(float2(as_type<half2>(_25162.x)), float2(as_type<half2>(_25162.y)).x), _17435), float3(_17363.y)), float3(_16990 - float(_16993))) * _16866.w;
                    float _16733 = _25132 * (1.0 - _25131);
                    _25952 = _25197 + (_16729 * _16733);
                    _25951 = _25131 + _16733;
                }
                float3 _16751 = _25197 + (_25115 * (1.0 - _25131));
                bool _5221;
                if (_4619)
                {
                    _5221 = _346._m33.z > 0.5;
                }
                else
                {
                    _5221 = _4619;
                }
                float3 _25307;
                if (_5221)
                {
                    float3 _25273;
                    do
                    {
                        float _17660 = ((_346._m32.x * (1.0 - smoothstep(_346._m33.x * 0.5, _346._m33.x, abs(dot(_346._m31.xyz, in.m_3867) - _346._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4584, _346._m31.xyz))) * (1.0 - smoothstep(_346._m32.y * 0.5, _346._m32.y, _24873));
                        if (_17660 <= 0.0)
                        {
                            _25273 = _16751;
                            break;
                        }
                        float4 _17685 = _346._m30 * float4(in.m_3867 + ((_24901 - (_346._m31.xyz * dot(_24901, _346._m31.xyz))) * _346._m32.w), 1.0);
                        float2 _17698 = ((float2(_17685.x, -_17685.y) / float2(_17685.w)) * 0.5) + float2(0.5);
                        float _17702 = _346._m32.z * _24873;
                        float3 _25271;
                        float _25272;
                        _25272 = 0.0;
                        _25271 = float3(0.0);
                        for (int _25270 = 0; _25270 < 12; )
                        {
                            float _17709 = float(_25270);
                            float _17717 = _17709 * 2.3999631404876708984375;
                            float2 _17729 = _17698 + (float2(cos(_17717) * _346._m33.y, sin(_17717)) * (sqrt((_17709 + 0.5) * 0.083333335816860198974609375) * _17702));
                            float2 _17734 = fast::min(_17729, float2(1.0) - _17729);
                            float _17740 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_17734.x, _17734.y));
                            float4 _17748 = _4180.sample(_2833, fast::clamp(_17729, float2(0.0), float2(1.0)), level(0.0));
                            float3 _17750 = _17748.xyz;
                            _25272 += (_17748.w * _17740);
                            _25271 += ((_17750 / (float3(1.0) - fast::min(_17750, float3(0.99500000476837158203125)))) * _17740);
                            _25270++;
                            continue;
                        }
                        _25273 = mix(_16751, (_25271 * float3(0.083333335816860198974609375)) + (_16751 * (1.0 - (_25272 * 0.083333335816860198974609375))), float3(_17660));
                        break;
                    } while(false);
                    _25307 = _25273;
                }
                else
                {
                    _25307 = _16751;
                }
                _25306 = _25307;
            }
            else
            {
                _25306 = _25037;
            }
            _25565 = _5139 + (((_5128 * (_25078 - _25028)) + (_5123 * (_25306 - _25037))) * _25056);
        }
        else
        {
            _25565 = _5139;
        }
        float3 _25643;
        if (_346._m13.w > 0.5)
        {
            float2 _17814 = fast::clamp(floor(gl_FragCoord.xy * _346._m12.xy), float2(0.0), _346._m13.xy - float2(1.0));
            uint _17842 = uint((((fast::clamp(floor((log2(fast::max(dot(_346._m11.xyz, in.m_3867) + _346._m11.w, 9.9999999747524270787835121154785e-07)) * _346._m12.z) + _346._m12.w), 0.0, _346._m13.z - 1.0) * _346._m13.y) + _17814.y) * _346._m13.x) + _17814.x);
            uint _17844 = _17842 >> uint(2);
            uint _17846 = _17842 & 3u;
            uint _17850 = _3995._m0[_17844][_17846] & 65535u;
            uint _17852 = _3995._m0[_17844][_17846] >> uint(16);
            float3 _25564;
            _25564 = _25565;
            float3 _5350;
            spvUnsafeArray<float2, 3> _18409;
            spvUnsafeArray<float2, 3> _18410;
            spvUnsafeArray<float2, 3> _18765;
            spvUnsafeArray<float2, 3> _18766;
            for (uint _25408 = _17850; _25408 < (_17850 + _17852); _25564 = _5350, _25408++)
            {
                uint _17858 = _25408 / 3u;
                uint _17871 = (_4016._m0[_17858 >> uint(2)][_17858 & 3u] >> ((_25408 - (_17858 * 3u)) * 10u)) & 1023u;
                float3 _17888 = _3860._m0[_17871].xyz - in.m_3867;
                float _17891 = dot(_17888, _17888);
                float _17895 = _17891 * _3860._m0[_17871].w;
                float _17900 = fast::clamp(1.0 - (_17895 * _17895), 0.0, 1.0);
                float3 _17905 = _17888 * rsqrt(fast::max(_17891, 9.9999999392252902907785028219223e-09));
                float _17923 = fast::clamp((dot(-_17905, _3902._m0[_17871].xyz) * _3894._m0[_17871].w) + _3902._m0[_17871].w, 0.0, 1.0);
                float3 _17936 = _3894._m0[_17871].xyz * ((((_17900 * _17900) * _17923) * _17923) / fast::max(_17891, 9.9999997473787516355514526367188e-05));
                float3 _25562;
                if (_4589)
                {
                    float _25445;
                    do
                    {
                        uint _17974 = uint(_346._m21.z);
                        if (_17871 < _17974)
                        {
                            float _17996 = _346._m26[_17871].z * fast::max((_346._m15[_17871] * float4(in.m_3867, 1.0)).w, 0.0);
                            float4 _18020 = _346._m15[_17871] * float4((in.m_3867 + (_4584 * (_17996 * _346._m25.x))) + (_17905 * (_17996 * _346._m25.y)), 1.0);
                            float _18022 = _18020.w;
                            if (_18022 <= 0.0)
                            {
                                _25445 = 1.0;
                                break;
                            }
                            float3 _18031 = _18020.xyz / float3(_18022);
                            float _18033 = _18031.x;
                            bool _18034 = _18033 < 0.0;
                            bool _18041;
                            if (!_18034)
                            {
                                _18041 = _18033 > 1.0;
                            }
                            else
                            {
                                _18041 = _18034;
                            }
                            bool _18048;
                            if (!_18041)
                            {
                                _18048 = _18031.y < 0.0;
                            }
                            else
                            {
                                _18048 = _18041;
                            }
                            bool _18055;
                            if (!_18048)
                            {
                                _18055 = _18031.y > 1.0;
                            }
                            else
                            {
                                _18055 = _18048;
                            }
                            bool _18062;
                            if (!_18055)
                            {
                                _18062 = _18031.z > 1.0;
                            }
                            else
                            {
                                _18062 = _18055;
                            }
                            if (_18062)
                            {
                                _25445 = 1.0;
                                break;
                            }
                            float _18068 = _18031.z;
                            float2 _18241 = _346._m26[_17871].xy + (_18031.xy * _346._m23.zw);
                            float2 _18254 = _346._m22.xy * 0.5;
                            float4 _18267 = float4(_346._m26[_17871].xy + _18254, (_346._m26[_17871].xy + _346._m23.zw) - _18254);
                            float _25443;
                            do
                            {
                                int _18284 = int(_346._m25.z);
                                if (_18284 > 0)
                                {
                                    float2 _18318 = _346._m22.xy * _346._m25.w;
                                    float _18320 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18328 = 1.0 / float(_18284);
                                    float _25441;
                                    float _25442;
                                    float2 _25444;
                                    _25444 = float2(cos(_18320), sin(_18320));
                                    _25442 = 0.0;
                                    _25441 = 0.0;
                                    for (int _25440 = 0; _25440 < _18284; )
                                    {
                                        float _18339 = (float(_25440) + 0.5) * _18328;
                                        float2 _18343 = _25444 * sqrt(_18339);
                                        float _18346 = 1.0 - (0.5 * _18339);
                                        _25444 = float2((_25444.x * (-0.7373688220977783203125)) - (_25444.y * 0.675490319728851318359375), (_25444.x * 0.675490319728851318359375) + (_25444.y * (-0.7373688220977783203125)));
                                        _25442 += _18346;
                                        _25441 += (_18346 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18241 + (_18343 * _18318), _18267.xy, _18267.zw), _18068).xy, _18068));
                                        _25440++;
                                        continue;
                                    }
                                    _25443 = _25441 / _25442;
                                    break;
                                }
                                float _25439;
                                do
                                {
                                    int _18425 = int(_346._m22.z);
                                    if (_18425 <= 0)
                                    {
                                        float2 _18435 = fast::clamp(_18241, _18267.xy, _18267.zw);
                                        _25439 = spvDepthCast(_366).sample_compare(_366Smplr, float3(_18435, _18068).xy, _18068);
                                        break;
                                    }
                                    float2 _18448 = (_18241 / _346._m22.xy) + float2(0.5);
                                    float2 _18449 = floor(_18448);
                                    float2 _18454 = _18448 - _18449;
                                    float2 _18457 = _18449 - float2(0.5);
                                    bool _18461 = _18425 == 1;
                                    if (_18461)
                                    {
                                        float2 _18464 = _18454 * 2.0;
                                        _18409[0] = float2(3.0) - _18464;
                                        _18409[1] = float2(1.0) + _18464;
                                        _18410[0] = ((float2(2.0) - _18454) / _18409[0]) - float2(1.0);
                                        _18410[1] = (_18454 / _18409[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18491 = _18454 * 3.0;
                                        _18409[0] = float2(4.0) - _18491;
                                        _18409[1] = float2(7.0);
                                        _18409[2] = float2(1.0) + _18491;
                                        _18410[0] = ((float2(3.0) - (_18454 * 2.0)) / _18409[0]) - float2(2.0);
                                        _18410[1] = (float2(3.0) + _18454) / _18409[1];
                                        _18410[2] = (_18454 / _18409[2]) + float2(2.0);
                                    }
                                    int _26099 = _18461 ? 2 : 3;
                                    int _25429;
                                    float _25432;
                                    _25432 = 0.0;
                                    _25429 = 0;
                                    float _25438;
                                    for (; _25429 < _26099; _25432 = _25438, _25429++)
                                    {
                                        _25438 = _25432;
                                        for (int _25435 = 0; _25435 < _26099; )
                                        {
                                            _25438 += ((_18409[_25435].x * _18409[_25429].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18457 + float2(_18410[_25435].x, _18410[_25429].y)), _18267.xy, _18267.zw), _18068).xy, _18068));
                                            _25435++;
                                            continue;
                                        }
                                    }
                                    _25439 = _25432 * (_18461 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25443 = _25439;
                                break;
                            } while(false);
                            _25445 = _25443;
                            break;
                        }
                        uint _18080 = _17871 - _17974;
                        if (_18080 >= uint(_346._m21.w))
                        {
                            _25445 = 1.0;
                            break;
                        }
                        float _18101 = _346._m27[_18080].w * length(in.m_3867 - _346._m27[_18080].xyz);
                        float3 _18119 = ((in.m_3867 + (_4584 * (_18101 * _346._m25.x))) + (_17905 * (_18101 * _346._m25.y))) - _346._m27[_18080].xyz;
                        float3 _18121 = abs(_18119);
                        float _18123 = _18121.x;
                        float _18125 = _18121.y;
                        bool _18126 = _18123 >= _18125;
                        bool _18134;
                        if (_18126)
                        {
                            _18134 = _18123 >= _18121.z;
                        }
                        else
                        {
                            _18134 = _18126;
                        }
                        float _25409;
                        int _25411;
                        if (_18134)
                        {
                            _25411 = (_18119.x > 0.0) ? 0 : 1;
                            _25409 = _18123;
                        }
                        else
                        {
                            float _18146 = _18121.z;
                            bool _18147 = _18125 >= _18146;
                            int _25412;
                            if (_18147)
                            {
                                _25412 = (_18119.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25412 = (_18119.z > 0.0) ? 4 : 5;
                            }
                            _25411 = _25412;
                            _25409 = _18147 ? _18125 : _18146;
                        }
                        if (_25409 <= 0.0)
                        {
                            _25445 = 1.0;
                            break;
                        }
                        float2 _18184 = float2(dot(_18119, _1258[_25411]), dot(_18119, _1267[_25411])) / float2(_25409 * _346._m24.z);
                        float _18191 = _346._m28[_18080].z + (_346._m28[_18080].w / _25409);
                        if (_18191 > 1.0)
                        {
                            _25445 = 1.0;
                            break;
                        }
                        float2 _18209 = _346._m28[_18080].xy + (float2(float(spvSMod(_25411, 3)), float(_25411 / 3)) * _346._m24.xy);
                        float2 _18597 = _18209 + (float2(0.5 + (0.5 * _18184.x), 0.5 - (0.5 * _18184.y)) * _346._m24.xy);
                        float2 _18610 = _346._m22.xy * 0.5;
                        float4 _18623 = float4(_18209 + _18610, (_18209 + _346._m24.xy) - _18610);
                        float _25427;
                        do
                        {
                            int _18640 = int(_346._m25.z);
                            if (_18640 > 0)
                            {
                                float2 _18674 = _346._m22.xy * _346._m25.w;
                                float _18676 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _18684 = 1.0 / float(_18640);
                                float _25425;
                                float _25426;
                                float2 _25428;
                                _25428 = float2(cos(_18676), sin(_18676));
                                _25426 = 0.0;
                                _25425 = 0.0;
                                for (int _25424 = 0; _25424 < _18640; )
                                {
                                    float _18695 = (float(_25424) + 0.5) * _18684;
                                    float2 _18699 = _25428 * sqrt(_18695);
                                    float _18702 = 1.0 - (0.5 * _18695);
                                    _25428 = float2((_25428.x * (-0.7373688220977783203125)) - (_25428.y * 0.675490319728851318359375), (_25428.x * 0.675490319728851318359375) + (_25428.y * (-0.7373688220977783203125)));
                                    _25426 += _18702;
                                    _25425 += (_18702 * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18597 + (_18699 * _18674), _18623.xy, _18623.zw), _18191).xy, _18191));
                                    _25424++;
                                    continue;
                                }
                                _25427 = _25425 / _25426;
                                break;
                            }
                            float _25423;
                            do
                            {
                                int _18781 = int(_346._m22.z);
                                if (_18781 <= 0)
                                {
                                    _25423 = spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_18597, _18623.xy, _18623.zw), _18191).xy, _18191);
                                    break;
                                }
                                float2 _18804 = (_18597 / _346._m22.xy) + float2(0.5);
                                float2 _18805 = floor(_18804);
                                float2 _18810 = _18804 - _18805;
                                float2 _18813 = _18805 - float2(0.5);
                                bool _18817 = _18781 == 1;
                                if (_18817)
                                {
                                    float2 _18820 = _18810 * 2.0;
                                    _18765[0] = float2(3.0) - _18820;
                                    _18765[1] = float2(1.0) + _18820;
                                    _18766[0] = ((float2(2.0) - _18810) / _18765[0]) - float2(1.0);
                                    _18766[1] = (_18810 / _18765[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _18847 = _18810 * 3.0;
                                    _18765[0] = float2(4.0) - _18847;
                                    _18765[1] = float2(7.0);
                                    _18765[2] = float2(1.0) + _18847;
                                    _18766[0] = ((float2(3.0) - (_18810 * 2.0)) / _18765[0]) - float2(2.0);
                                    _18766[1] = (float2(3.0) + _18810) / _18765[1];
                                    _18766[2] = (_18810 / _18765[2]) + float2(2.0);
                                }
                                int _26102 = _18817 ? 2 : 3;
                                int _25413;
                                float _25416;
                                _25416 = 0.0;
                                _25413 = 0;
                                float _25422;
                                for (; _25413 < _26102; _25416 = _25422, _25413++)
                                {
                                    _25422 = _25416;
                                    for (int _25419 = 0; _25419 < _26102; )
                                    {
                                        _25422 += ((_18765[_25419].x * _18765[_25413].y) * spvDepthCast(_366).sample_compare(_366Smplr, float3(fast::clamp(_346._m22.xy * (_18813 + float2(_18766[_25419].x, _18766[_25413].y)), _18623.xy, _18623.zw), _18191).xy, _18191));
                                        _25419++;
                                        continue;
                                    }
                                }
                                _25423 = _25416 * (_18817 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25427 = _25423;
                            break;
                        } while(false);
                        _25445 = _25427;
                        break;
                    } while(false);
                    _25562 = _17936 * _25445;
                }
                else
                {
                    _25562 = _17936;
                }
                float3 _5302 = fast::normalize(_17905 + _4573);
                float _5307 = fast::clamp(dot(_24901, _17905), 0.0, 1.0);
                float _5312 = fast::clamp(dot(_24901, _5302), 0.0, 1.0);
                float3 _18952 = _4915 + (_12680 * powr(1.0 - fast::clamp(dot(_4573, _5302), 0.0, 1.0), 5.0));
                float _18966 = ((_5312 * _5312) * _12695) + 1.0;
                _5350 = _25564 + (((((float3(1.0) - _18952) * _4909) + ((_18952 * ((_12690 / ((3.1415927410125732421875 * _18966) * _18966)) * (0.5 / fast::max((_5307 * _12721) + (_24943 * sqrt(((_5307 * _5307) * _12717) + _12690)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5307) * _25562);
            }
            _25643 = _25564;
        }
        else
        {
            _25643 = _25565;
        }
        _25639 = _25643;
    }
    float4 _5367 = _5362.sample(_2833, _4247);
    float _5385 = -length(_4572);
    float _25729;
    if (_346._m9.w != 0.0)
    {
        float _5409 = _346._m9.w * (in.m_3867 - _346._m6.xyz).y;
        float _25726;
        if (abs(_5409) < 9.9999997473787516355514526367188e-05)
        {
            _25726 = 1.0 - (0.5 * _5409);
        }
        else
        {
            _25726 = (1.0 - exp(fast::min(-_5409, 60.0))) / _5409;
        }
        _25729 = 1.0 - exp((_5385 * (_346._m7.w * exp(fast::min((-_346._m9.w) * (_346._m6.y - _346._m6.w), 30.0)))) * _25726);
    }
    else
    {
        _25729 = 1.0 - exp(_5385 * _346._m7.w);
    }
    float3 _25780;
    if (_346._m34.z > 0.5)
    {
        float3 _25740;
        if (_346._m29.x > 0.5)
        {
            float _19065 = (_346._m29.z * _24901.x) - (_346._m29.w * _24901.z);
            float _19078 = (_346._m29.w * _24901.x) + (_346._m29.z * _24901.z);
            float _19096 = 1.09254801273345947265625 * _19065;
            spvUnsafeArray<float, 9> _22081 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24901.y, 0.48860299587249755859375 * _19078, 0.48860299587249755859375 * _19065, _19096 * _24901.y, (1.09254801273345947265625 * _24901.y) * _19078, 0.3153919875621795654296875 * (((3.0 * _19078) * _19078) - 1.0), _19096 * _19078, 0.546274006366729736328125 * ((_19065 * _19065) - (_24901.y * _24901.y)) });
            spvUnsafeArray<float, 9> _19010 = _22081;
            float3 _25739;
            _25739 = float3(0.0);
            for (int _25738 = 0; _25738 < 9; )
            {
                _25739 += (_2831.read(uint2((int2(496, 256) + int2(_25738, 0))), 0).xyz * _19010[_25738]);
                _25738++;
                continue;
            }
            _25740 = fast::max(_25739, float3(0.0)) * _346._m29.y;
        }
        else
        {
            _25740 = mix(_346._m9.xyz, _346._m8.xyz, float3((_24901.y * 0.5) + 0.5)) * _346._m8.w;
        }
        float3 _25745;
        if (_346._m34.y > 0.5)
        {
            int _19273 = int(_346._m34.y);
            int _19276 = int(_346._m34.x);
            float3 _25744;
            _25744 = _25740;
            float3 _25981;
            for (int _25743 = 0; _25743 < _19273; _25744 = _25981, _25743++)
            {
                int _19288 = 8 * (_19276 + _25743);
                float4 _19497 = as_type<float4>(_1581._m0[_19288 + 3]);
                float4 _19541 = as_type<float4>(_1581._m0[_19288]);
                float4 _19547 = as_type<float4>(_1581._m0[_19288 + 1]);
                float4 _19553 = as_type<float4>(_1581._m0[_19288 + 2]);
                float3 _19515 = _19541.xyz;
                float _19519 = _19541.w;
                float3 _19522 = _19547.xyz;
                float _19526 = _19547.w;
                float3 _19529 = _19553.xyz;
                float _19533 = _19553.w;
                float3 _19535 = float3(dot(_19515, in.m_3867) + _19519, dot(_19522, in.m_3867) + _19526, dot(_19529, in.m_3867) + _19533);
                float3 _19297 = _19497.xyz;
                float _19299 = _19497.w;
                float _25783;
                do
                {
                    float3 _19565 = _19297 - abs(_19535);
                    float _19573 = fast::min(_19565.x, fast::min(_19565.y, _19565.z));
                    if (_19573 <= 0.0)
                    {
                        _25783 = 0.0;
                        break;
                    }
                    if (_19299 <= 0.0)
                    {
                        _25783 = 1.0;
                        break;
                    }
                    float _19585 = fast::min(_19573 / _19299, 1.0);
                    _25783 = (_19585 * _19585) * (3.0 - (2.0 * _19585));
                    break;
                } while(false);
                if (_25783 <= 0.0)
                {
                    _25981 = _25744;
                    continue;
                }
                float3 _19308 = as_type<float4>(_1581._m0[_19288 + 4]).xyz;
                float4 _19606 = as_type<float4>(_1581._m0[_19288 + 5]);
                int _19612 = int(((device uint*)&_1581._m0[_19288 + 6])[0u]);
                float _19622 = dot(_19515, _24901);
                float _19628 = dot(_19522, _24901);
                float _19634 = dot(_19529, _24901);
                float3 _19635 = float3(_19622, _19628, _19634);
                float3 _19328 = (in.m_3867 + (_24901 * _19606.x)) + (_4573 * _19606.y);
                float3 _19347 = fast::clamp((((float3(dot(_19515, _19328) + _19519, dot(_19522, _19328) + _19526, dot(_19529, _19328) + _19533) + _19297) / fast::max(_19297 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19308) - float3(0.5), float3(0.0), _19308 - float3(1.0));
                int3 _19349 = int3(_19308);
                int3 _19356 = min(int3(_19347), max((_19349 - int3(2)), int3(0)));
                float3 _19360 = _19347 - float3(_19356);
                float _19715 = 0.48860299587249755859375 * _19628;
                float _19718 = 0.48860299587249755859375 * _19634;
                float _19721 = 0.48860299587249755859375 * _19622;
                float _19726 = 1.09254801273345947265625 * _19622;
                float _19729 = _19726 * _19628;
                float _19735 = (1.09254801273345947265625 * _19628) * _19634;
                float _19743 = 0.3153919875621795654296875 * (((3.0 * _19634) * _19634) - 1.0);
                float _19749 = _19726 * _19634;
                float _19763 = 0.546274006366729736328125 * ((_19622 * _19622) - (_19628 * _19628));
                int3 _19782 = _19349 - int3(1);
                int3 _19783 = min(_19356, _19782);
                int _19788 = _19349.x;
                int _19792 = _19349.y;
                int _19800 = _19612 + ((_19783.x + (_19788 * (_19783.y + (_19792 * _19783.z)))) * 4);
                float3 _19803 = float3(1.0) - _19360;
                float3 _19821 = (((((float3(_19783) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _19831 = dot(_19821 * rsqrt(fast::max(dot(_19821, _19821), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                float _19834 = _19803.x;
                float _19836 = _19803.y;
                float _19837 = _19834 * _19836;
                float _19839 = _19803.z;
                int _19863 = _19800 + 3;
                float _19849 = ((_19837 * _19839) * ((0.25 * (_19831 * _19831)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_19863])[1u])).y > 0.5);
                int _19893 = _19800 + 1;
                int _19897 = _19800 + 2;
                float2 _19909 = float2(as_type<half2>(_1581._m0[_19800].y));
                float2 _19918 = float2(as_type<half2>(_1581._m0[_19893].x));
                float2 _19927 = float2(as_type<half2>(_1581._m0[_19893].w));
                float2 _19936 = float2(as_type<half2>(_1581._m0[_19897].z));
                float3 _20024 = (((((((float3(float2(as_type<half2>(_1581._m0[_19800].x)), _19909.x) * 0.2820949852466583251953125) + (float3(_19909.y, float2(as_type<half2>(_1581._m0[_19800].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_19800].w)), _19918.x) * _19718)) + (float3(_19918.y, float2(as_type<half2>(_1581._m0[_19893].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_19893].z)), _19927.x) * _19729)) + (float3(_19927.y, float2(as_type<half2>(_1581._m0[_19897].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_19897].y)), _19936.x) * _19743)) + (float3(_19936.y, float2(as_type<half2>(_1581._m0[_19897].w))) * _19749);
                int3 _20052 = min((_19356 + int3(1, 0, 0)), _19782);
                int _20069 = _19612 + ((_20052.x + (_19788 * (_20052.y + (_19792 * _20052.z)))) * 4);
                float3 _20090 = (((((float3(_20052) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _20100 = dot(_20090 * rsqrt(fast::max(dot(_20090, _20090), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                float _20106 = _19360.x * _19836;
                int _20132 = _20069 + 3;
                float _20118 = ((_20106 * _19839) * ((0.25 * (_20100 * _20100)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20132])[1u])).y > 0.5);
                int _20162 = _20069 + 1;
                int _20166 = _20069 + 2;
                float2 _20178 = float2(as_type<half2>(_1581._m0[_20069].y));
                float2 _20187 = float2(as_type<half2>(_1581._m0[_20162].x));
                float2 _20196 = float2(as_type<half2>(_1581._m0[_20162].w));
                float2 _20205 = float2(as_type<half2>(_1581._m0[_20166].z));
                float3 _20293 = (((((((float3(float2(as_type<half2>(_1581._m0[_20069].x)), _20178.x) * 0.2820949852466583251953125) + (float3(_20178.y, float2(as_type<half2>(_1581._m0[_20069].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_20069].w)), _20187.x) * _19718)) + (float3(_20187.y, float2(as_type<half2>(_1581._m0[_20162].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_20162].z)), _20196.x) * _19729)) + (float3(_20196.y, float2(as_type<half2>(_1581._m0[_20166].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_20166].y)), _20205.x) * _19743)) + (float3(_20205.y, float2(as_type<half2>(_1581._m0[_20166].w))) * _19749);
                int3 _20321 = min((_19356 + int3(0, 1, 0)), _19782);
                int _20338 = _19612 + ((_20321.x + (_19788 * (_20321.y + (_19792 * _20321.z)))) * 4);
                float3 _20359 = (((((float3(_20321) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _20369 = dot(_20359 * rsqrt(fast::max(dot(_20359, _20359), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                float _20375 = _19834 * _19360.y;
                int _20401 = _20338 + 3;
                float _20387 = ((_20375 * _19839) * ((0.25 * (_20369 * _20369)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20401])[1u])).y > 0.5);
                int _20431 = _20338 + 1;
                int _20435 = _20338 + 2;
                float2 _20447 = float2(as_type<half2>(_1581._m0[_20338].y));
                float2 _20456 = float2(as_type<half2>(_1581._m0[_20431].x));
                float2 _20465 = float2(as_type<half2>(_1581._m0[_20431].w));
                float2 _20474 = float2(as_type<half2>(_1581._m0[_20435].z));
                float3 _20562 = (((((((float3(float2(as_type<half2>(_1581._m0[_20338].x)), _20447.x) * 0.2820949852466583251953125) + (float3(_20447.y, float2(as_type<half2>(_1581._m0[_20338].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_20338].w)), _20456.x) * _19718)) + (float3(_20456.y, float2(as_type<half2>(_1581._m0[_20431].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_20431].z)), _20465.x) * _19729)) + (float3(_20465.y, float2(as_type<half2>(_1581._m0[_20435].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_20435].y)), _20474.x) * _19743)) + (float3(_20474.y, float2(as_type<half2>(_1581._m0[_20435].w))) * _19749);
                int3 _20590 = min((_19356 + int3(1, 1, 0)), _19782);
                int _20607 = _19612 + ((_20590.x + (_19788 * (_20590.y + (_19792 * _20590.z)))) * 4);
                float3 _20628 = (((((float3(_20590) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _20638 = dot(_20628 * rsqrt(fast::max(dot(_20628, _20628), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                float _20644 = _19360.x * _19360.y;
                int _20670 = _20607 + 3;
                float _20656 = ((_20644 * _19839) * ((0.25 * (_20638 * _20638)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20670])[1u])).y > 0.5);
                int _20700 = _20607 + 1;
                int _20704 = _20607 + 2;
                float2 _20716 = float2(as_type<half2>(_1581._m0[_20607].y));
                float2 _20725 = float2(as_type<half2>(_1581._m0[_20700].x));
                float2 _20734 = float2(as_type<half2>(_1581._m0[_20700].w));
                float2 _20743 = float2(as_type<half2>(_1581._m0[_20704].z));
                float3 _20831 = (((((((float3(float2(as_type<half2>(_1581._m0[_20607].x)), _20716.x) * 0.2820949852466583251953125) + (float3(_20716.y, float2(as_type<half2>(_1581._m0[_20607].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_20607].w)), _20725.x) * _19718)) + (float3(_20725.y, float2(as_type<half2>(_1581._m0[_20700].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_20700].z)), _20734.x) * _19729)) + (float3(_20734.y, float2(as_type<half2>(_1581._m0[_20704].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_20704].y)), _20743.x) * _19743)) + (float3(_20743.y, float2(as_type<half2>(_1581._m0[_20704].w))) * _19749);
                int3 _20859 = min((_19356 + int3(0, 0, 1)), _19782);
                int _20876 = _19612 + ((_20859.x + (_19788 * (_20859.y + (_19792 * _20859.z)))) * 4);
                float3 _20897 = (((((float3(_20859) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _20907 = dot(_20897 * rsqrt(fast::max(dot(_20897, _20897), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                int _20939 = _20876 + 3;
                float _20925 = ((_19837 * _19360.z) * ((0.25 * (_20907 * _20907)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_20939])[1u])).y > 0.5);
                int _20969 = _20876 + 1;
                int _20973 = _20876 + 2;
                float2 _20985 = float2(as_type<half2>(_1581._m0[_20876].y));
                float2 _20994 = float2(as_type<half2>(_1581._m0[_20969].x));
                float2 _21003 = float2(as_type<half2>(_1581._m0[_20969].w));
                float2 _21012 = float2(as_type<half2>(_1581._m0[_20973].z));
                float3 _21100 = (((((((float3(float2(as_type<half2>(_1581._m0[_20876].x)), _20985.x) * 0.2820949852466583251953125) + (float3(_20985.y, float2(as_type<half2>(_1581._m0[_20876].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_20876].w)), _20994.x) * _19718)) + (float3(_20994.y, float2(as_type<half2>(_1581._m0[_20969].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_20969].z)), _21003.x) * _19729)) + (float3(_21003.y, float2(as_type<half2>(_1581._m0[_20973].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_20973].y)), _21012.x) * _19743)) + (float3(_21012.y, float2(as_type<half2>(_1581._m0[_20973].w))) * _19749);
                float4 _19427 = (((float4((_20024 + (float3(float2(as_type<half2>(_1581._m0[_19863].x)), float2(as_type<half2>(_1581._m0[_19863].y)).x) * _19763)) * _19849, _19849) + float4((_20293 + (float3(float2(as_type<half2>(_1581._m0[_20132].x)), float2(as_type<half2>(_1581._m0[_20132].y)).x) * _19763)) * _20118, _20118)) + float4((_20562 + (float3(float2(as_type<half2>(_1581._m0[_20401].x)), float2(as_type<half2>(_1581._m0[_20401].y)).x) * _19763)) * _20387, _20387)) + float4((_20831 + (float3(float2(as_type<half2>(_1581._m0[_20670].x)), float2(as_type<half2>(_1581._m0[_20670].y)).x) * _19763)) * _20656, _20656)) + float4((_21100 + (float3(float2(as_type<half2>(_1581._m0[_20939].x)), float2(as_type<half2>(_1581._m0[_20939].y)).x) * _19763)) * _20925, _20925);
                int3 _21128 = min((_19356 + int3(1, 0, 1)), _19782);
                int _21145 = _19612 + ((_21128.x + (_19788 * (_21128.y + (_19792 * _21128.z)))) * 4);
                float3 _21166 = (((((float3(_21128) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _21176 = dot(_21166 * rsqrt(fast::max(dot(_21166, _21166), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                int _21208 = _21145 + 3;
                float _21194 = ((_20106 * _19360.z) * ((0.25 * (_21176 * _21176)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21208])[1u])).y > 0.5);
                int _21238 = _21145 + 1;
                int _21242 = _21145 + 2;
                float2 _21254 = float2(as_type<half2>(_1581._m0[_21145].y));
                float2 _21263 = float2(as_type<half2>(_1581._m0[_21238].x));
                float2 _21272 = float2(as_type<half2>(_1581._m0[_21238].w));
                float2 _21281 = float2(as_type<half2>(_1581._m0[_21242].z));
                float3 _21369 = (((((((float3(float2(as_type<half2>(_1581._m0[_21145].x)), _21254.x) * 0.2820949852466583251953125) + (float3(_21254.y, float2(as_type<half2>(_1581._m0[_21145].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_21145].w)), _21263.x) * _19718)) + (float3(_21263.y, float2(as_type<half2>(_1581._m0[_21238].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_21238].z)), _21272.x) * _19729)) + (float3(_21272.y, float2(as_type<half2>(_1581._m0[_21242].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_21242].y)), _21281.x) * _19743)) + (float3(_21281.y, float2(as_type<half2>(_1581._m0[_21242].w))) * _19749);
                int3 _21397 = min((_19356 + int3(0, 1, 1)), _19782);
                int _21414 = _19612 + ((_21397.x + (_19788 * (_21397.y + (_19792 * _21397.z)))) * 4);
                float3 _21435 = (((((float3(_21397) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _21445 = dot(_21435 * rsqrt(fast::max(dot(_21435, _21435), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                int _21477 = _21414 + 3;
                float _21463 = ((_20375 * _19360.z) * ((0.25 * (_21445 * _21445)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21477])[1u])).y > 0.5);
                int _21507 = _21414 + 1;
                int _21511 = _21414 + 2;
                float2 _21523 = float2(as_type<half2>(_1581._m0[_21414].y));
                float2 _21532 = float2(as_type<half2>(_1581._m0[_21507].x));
                float2 _21541 = float2(as_type<half2>(_1581._m0[_21507].w));
                float2 _21550 = float2(as_type<half2>(_1581._m0[_21511].z));
                float3 _21638 = (((((((float3(float2(as_type<half2>(_1581._m0[_21414].x)), _21523.x) * 0.2820949852466583251953125) + (float3(_21523.y, float2(as_type<half2>(_1581._m0[_21414].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_21414].w)), _21532.x) * _19718)) + (float3(_21532.y, float2(as_type<half2>(_1581._m0[_21507].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_21507].z)), _21541.x) * _19729)) + (float3(_21541.y, float2(as_type<half2>(_1581._m0[_21511].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_21511].y)), _21550.x) * _19743)) + (float3(_21550.y, float2(as_type<half2>(_1581._m0[_21511].w))) * _19749);
                int3 _21666 = min((_19356 + int3(1)), _19782);
                int _21683 = _19612 + ((_21666.x + (_19788 * (_21666.y + (_19792 * _21666.z)))) * 4);
                float3 _21704 = (((((float3(_21666) + float3(0.5)) / _19308) * _19297) * 2.0) - _19297) - _19535;
                float _21714 = dot(_21704 * rsqrt(fast::max(dot(_21704, _21704), 1.0000000133514319600180897396058e-10)), _19635) + 1.0;
                int _21746 = _21683 + 3;
                float _21732 = ((_20644 * _19360.z) * ((0.25 * (_21714 * _21714)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1581._m0[_21746])[1u])).y > 0.5);
                int _21776 = _21683 + 1;
                int _21780 = _21683 + 2;
                float2 _21792 = float2(as_type<half2>(_1581._m0[_21683].y));
                float2 _21801 = float2(as_type<half2>(_1581._m0[_21776].x));
                float2 _21810 = float2(as_type<half2>(_1581._m0[_21776].w));
                float2 _21819 = float2(as_type<half2>(_1581._m0[_21780].z));
                float3 _21907 = (((((((float3(float2(as_type<half2>(_1581._m0[_21683].x)), _21792.x) * 0.2820949852466583251953125) + (float3(_21792.y, float2(as_type<half2>(_1581._m0[_21683].z))) * _19715)) + (float3(float2(as_type<half2>(_1581._m0[_21683].w)), _21801.x) * _19718)) + (float3(_21801.y, float2(as_type<half2>(_1581._m0[_21776].y))) * _19721)) + (float3(float2(as_type<half2>(_1581._m0[_21776].z)), _21810.x) * _19729)) + (float3(_21810.y, float2(as_type<half2>(_1581._m0[_21780].x))) * _19735)) + (float3(float2(as_type<half2>(_1581._m0[_21780].y)), _21819.x) * _19743)) + (float3(_21819.y, float2(as_type<half2>(_1581._m0[_21780].w))) * _19749);
                float4 _19466 = ((_19427 + float4((_21369 + (float3(float2(as_type<half2>(_1581._m0[_21208].x)), float2(as_type<half2>(_1581._m0[_21208].y)).x) * _19763)) * _21194, _21194)) + float4((_21638 + (float3(float2(as_type<half2>(_1581._m0[_21477].x)), float2(as_type<half2>(_1581._m0[_21477].y)).x) * _19763)) * _21463, _21463)) + float4((_21907 + (float3(float2(as_type<half2>(_1581._m0[_21746].x)), float2(as_type<half2>(_1581._m0[_21746].y)).x) * _19763)) * _21732, _21732);
                float _19470 = _19466.w;
                float3 _25982;
                if (_19470 > 9.9999997473787516355514526367188e-06)
                {
                    _25982 = mix(_25744, (fast::max(_19466.xyz, float3(0.0)) / float3(_19470)) * _19606.z, float3(_25783));
                }
                else
                {
                    _25982 = _25744;
                }
                _25981 = _25982;
            }
            _25745 = _25744;
        }
        else
        {
            _25745 = _25740;
        }
        _25780 = _25745 * _25056;
    }
    else
    {
        _25780 = mix(mix(_25639, _24882, float3(_3176._m1.y)) + ((_3176._m5.xyz * _5367.xyz) * (float3(1.0) + in.m_4586.yzw)), _346._m7.xyz, float3(_25729));
    }
    float3 _25781;
    if (_346._m33.w > 0.5)
    {
        _25781 = _25780 / (float3(1.0) + _25780);
    }
    else
    {
        _25781 = _25780;
    }
    out.m_5509 = float4(_25781, (in.m_4266.w * _3176._m0.w) * _23937.w);
    float2 _25782;
    do
    {
        if (in.m_5519.w <= 0.0)
        {
            _25782 = float2(0.0);
            break;
        }
        _25782 = ((in.m_5519.xy / float2(in.m_5519.w)) - (in.m_5518.xy / float2(in.m_5518.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5517 = _25782;
    return out;
}

