// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 507e97cde271f224
// glsl-fnv1a64: 4f56061c7a0a3fa1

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

struct _253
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

struct _1877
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

struct _2564
{
    float4 _m0[1024];
};

struct _2598
{
    float4 _m0[1024];
};

struct _2606
{
    float4 _m0[1024];
};

struct _2700
{
    uint4 _m0[1024];
};

struct _2721
{
    uint4 _m0[1024];
};

constant float3 _10835 = {};
constant float2 _10873 = {};
constant float4 _10888 = {};

constant spvUnsafeArray<float3, 4> _850 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1167 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1176 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1589 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4046 [[color(0)]];
    float2 m_4054 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2573 [[user(locn0)]];
    float3 m_1949 [[user(locn1)]];
    float2 m_2940 [[user(locn2)]];
    float4 m_2973 [[user(locn3)]];
    float3 m_1983 [[user(locn4)]];
    float4 m_3307 [[user(locn5)]];
    float4 m_4055 [[user(locn6)]];
    float4 m_4056 [[user(locn7)]];
    float4 m_1954 [[user(locn8)]];
    float3 m_2091 [[user(locn11)]];
    float3 m_2093 [[user(locn12)]];
    float3 m_2095 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1877& _1879 [[buffer(2)]], constant _2564& _2566 [[buffer(3)]], constant _2598& _2600 [[buffer(4)]], constant _2606& _2608 [[buffer(5)]], constant _2700& _2702 [[buffer(6)]], constant _2721& _2723 [[buffer(7)]], constant _253& _255 [[buffer(15)]], texture2d<float> _275 [[texture(0)]], texture2d<float> _2964 [[texture(1)]], texture2d<float> _3373 [[texture(2)]], texture2d<float> _2348 [[texture(3)]], texture2d<float> _2887 [[texture(4)]], texture2d<float> _3936 [[texture(5)]], texture2d<float> _1527 [[texture(6)]], texture2d<float> _1633 [[texture(7)]], sampler _275Smplr [[sampler(0)]], sampler _1529 [[sampler(1)]], sampler _1635 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2954 = float2(dot(_1879._m2.xy, in.m_2940) + _1879._m2.z, dot(_1879._m3.xy, in.m_2940) + _1879._m3.z);
    bool _2958 = _1879._m7.x > 0.0;
    float4 _10804;
    float3 _10822;
    float3 _10842;
    float2 _10861;
    float4 _10880;
    float2 _10905;
    float4 _10925;
    float2 _10952;
    float4 _10974;
    if (_2958)
    {
        float3 _4178 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * fast::normalize(in.m_1949));
        float3 _4184 = fast::max(abs(_4178) - float3(0.5), float3(0.0));
        float3 _4187 = _4184 * _4184;
        float3 _4199 = _4187 / float3(fast::max((_4187.x + _4187.y) + _4187.z, 9.9999999392252902907785028219223e-09));
        float3 _4202 = in.m_1983 * _1879._m7.x;
        float3 _4204 = dfdx(in.m_1983);
        float3 _4206 = _4204 * _1879._m7.x;
        float3 _4208 = dfdy(in.m_1983);
        float3 _4210 = _4208 * _1879._m7.x;
        bool _4269 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float2 _10792;
        if (_4269)
        {
            _10792 = _4202.yz;
        }
        else
        {
            _10792 = float2(_4202.z, -_4202.y);
        }
        float2 _4218 = _10792 + _1879._m7.zw;
        bool _4286 = _1879._m7.y > 1.5;
        float2 _10793;
        if (_4286)
        {
            _10793 = _4202.zx;
        }
        else
        {
            _10793 = _4202.xz;
        }
        float2 _4223 = _10793 + _1879._m7.zw;
        float2 _10794;
        if (_4269)
        {
            _10794 = _4202.yx;
        }
        else
        {
            _10794 = float2(_4202.x, -_4202.y);
        }
        float2 _4228 = _10794 + _1879._m7.zw;
        float2 _10795;
        if (_4269)
        {
            _10795 = _4206.yz;
        }
        else
        {
            _10795 = float2(_4206.z, -_4206.y);
        }
        float2 _10796;
        if (_4269)
        {
            _10796 = _4210.yz;
        }
        else
        {
            _10796 = float2(_4210.z, -_4210.y);
        }
        float4 _4239 = float4(_10795, _10796);
        float2 _10797;
        if (_4286)
        {
            _10797 = _4206.zx;
        }
        else
        {
            _10797 = _4206.xz;
        }
        float2 _10798;
        if (_4286)
        {
            _10798 = _4210.zx;
        }
        else
        {
            _10798 = _4210.xz;
        }
        float4 _4250 = float4(_10797, _10798);
        float2 _10799;
        if (_4269)
        {
            _10799 = _4206.yx;
        }
        else
        {
            _10799 = float2(_4206.x, -_4206.y);
        }
        float2 _10800;
        if (_4269)
        {
            _10800 = _4210.yx;
        }
        else
        {
            _10800 = float2(_4210.x, -_4210.y);
        }
        float4 _4261 = float4(_10799, _10800);
        float _4425 = _4199.x;
        float4 _10801;
        if (_4425 > 0.0)
        {
            _10801 = _2964.sample(_1529, _4218, gradient2d(_4239.xy, _4239.zw)) * _4425;
        }
        else
        {
            _10801 = float4(0.0);
        }
        float _4444 = _4199.y;
        float4 _10802;
        if (_4444 > 0.0)
        {
            _10802 = _10801 + (_2964.sample(_1529, _4223, gradient2d(_4250.xy, _4250.zw)) * _4444);
        }
        else
        {
            _10802 = _10801;
        }
        float _4463 = _4199.z;
        float4 _10803;
        if (_4463 > 0.0)
        {
            _10803 = _10802 + (_2964.sample(_1529, _4228, gradient2d(_4261.xy, _4261.zw)) * _4463);
        }
        else
        {
            _10803 = _10802;
        }
        _10974 = _4261;
        _10952 = _4228;
        _10925 = _4250;
        _10905 = _4223;
        _10880 = _4239;
        _10861 = _4218;
        _10842 = _4199;
        _10822 = _4178;
        _10804 = _10803;
    }
    else
    {
        _10974 = _10888;
        _10952 = _10873;
        _10925 = _10888;
        _10905 = _10873;
        _10880 = _10888;
        _10861 = _10873;
        _10842 = _10835;
        _10822 = _10835;
        _10804 = _2964.sample(_1529, _2954);
    }
    float3 _2982 = (in.m_2973.xyz * _1879._m0.xyz) * _10804.xyz;
    if ((_1879._m0.w * _10804.w) < _1879._m6.x)
    {
        discard_fragment();
    }
    float3 _10807;
    if (_1879._m1.x > 0.5)
    {
        float2 _3016 = floor(in.m_2573.xz * float2(0.5));
        _10807 = _2982 * ((mod(abs(_3016.x + _3016.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _10807 = _2982;
    }
    float3 _11117;
    float _11626;
    float2 _11691;
    if (_1879._m3.w > 0.5)
    {
        float3 _4540;
        float2 _4547;
        float _10805;
        do
        {
            float3 _4511 = float4(_1879._m2.w, _1879._m3.w, 0.0, 0.0).xyy;
            float3 _4514 = floor(_4511 * float3(1.52587890625e-05));
            float3 _4519 = _4511 - (_4514 * 65536.0);
            float3 _4522 = floor(_4519 * float3(0.00390625));
            float3 _4530 = _4519 - (_4522 * 256.0);
            _4540 = (float3(_4530.x, _4522.x, _4514.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4547 = float2(_4530.y, _4522.y) * float2(0.0039215688593685626983642578125);
            float _4550 = _4514.y - 128.0;
            float _4556 = floor(_4550 * 0.03125) * 0.3333333432674407958984375;
            float3 _4562 = fast::normalize(in.m_1949);
            float _4566 = dot(_4562, in.m_1954.xyz);
            float _4578 = (_4566 / fast::max(length(in.m_1954.xyz - (_4562 * _4566)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4578) < (-2.0))
            {
                _10805 = 0.0;
                break;
            }
            float3 _4586 = in.m_1983 * (4.0 * exp2(mod(_4550, 32.0) * 0.3333333432674407958984375));
            float3 _4630 = floor(_4586);
            float3 _4633 = _4586 - _4630;
            float3 _4641 = (_4633 * _4633) * (float3(3.0) - (_4633 * 2.0));
            uint3 _4708 = uint3(int3(_4630));
            uint _4721 = (((_4708.x * 1597334677u) ^ (_4708.y * 3812015801u)) ^ (_4708.z * 2798796415u)) * 1597334677u;
            uint3 _4736 = uint3(int3(_4630 + float3(1.0, 0.0, 0.0)));
            uint _4749 = (((_4736.x * 1597334677u) ^ (_4736.y * 3812015801u)) ^ (_4736.z * 2798796415u)) * 1597334677u;
            float _4650 = _4641.x;
            uint3 _4764 = uint3(int3(_4630 + float3(0.0, 1.0, 0.0)));
            uint _4777 = (((_4764.x * 1597334677u) ^ (_4764.y * 3812015801u)) ^ (_4764.z * 2798796415u)) * 1597334677u;
            uint3 _4792 = uint3(int3(_4630 + float3(1.0, 1.0, 0.0)));
            uint _4805 = (((_4792.x * 1597334677u) ^ (_4792.y * 3812015801u)) ^ (_4792.z * 2798796415u)) * 1597334677u;
            float _4666 = _4641.y;
            uint3 _4820 = uint3(int3(_4630 + float3(0.0, 0.0, 1.0)));
            uint _4833 = (((_4820.x * 1597334677u) ^ (_4820.y * 3812015801u)) ^ (_4820.z * 2798796415u)) * 1597334677u;
            uint3 _4848 = uint3(int3(_4630 + float3(1.0, 0.0, 1.0)));
            uint _4861 = (((_4848.x * 1597334677u) ^ (_4848.y * 3812015801u)) ^ (_4848.z * 2798796415u)) * 1597334677u;
            uint3 _4876 = uint3(int3(_4630 + float3(0.0, 1.0, 1.0)));
            uint _4889 = (((_4876.x * 1597334677u) ^ (_4876.y * 3812015801u)) ^ (_4876.z * 2798796415u)) * 1597334677u;
            uint3 _4904 = uint3(int3(_4630 + float3(1.0)));
            uint _4917 = (((_4904.x * 1597334677u) ^ (_4904.y * 3812015801u)) ^ (_4904.z * 2798796415u)) * 1597334677u;
            float3 _4592 = (_4586 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4943 = floor(_4592);
            float3 _4946 = _4592 - _4943;
            float3 _4954 = (_4946 * _4946) * (float3(3.0) - (_4946 * 2.0));
            uint3 _5021 = uint3(int3(_4943));
            uint _5034 = (((_5021.x * 1597334677u) ^ (_5021.y * 3812015801u)) ^ (_5021.z * 2798796415u)) * 1597334677u;
            uint3 _5049 = uint3(int3(_4943 + float3(1.0, 0.0, 0.0)));
            uint _5062 = (((_5049.x * 1597334677u) ^ (_5049.y * 3812015801u)) ^ (_5049.z * 2798796415u)) * 1597334677u;
            float _4963 = _4954.x;
            uint3 _5077 = uint3(int3(_4943 + float3(0.0, 1.0, 0.0)));
            uint _5090 = (((_5077.x * 1597334677u) ^ (_5077.y * 3812015801u)) ^ (_5077.z * 2798796415u)) * 1597334677u;
            uint3 _5105 = uint3(int3(_4943 + float3(1.0, 1.0, 0.0)));
            uint _5118 = (((_5105.x * 1597334677u) ^ (_5105.y * 3812015801u)) ^ (_5105.z * 2798796415u)) * 1597334677u;
            float _4979 = _4954.y;
            uint3 _5133 = uint3(int3(_4943 + float3(0.0, 0.0, 1.0)));
            uint _5146 = (((_5133.x * 1597334677u) ^ (_5133.y * 3812015801u)) ^ (_5133.z * 2798796415u)) * 1597334677u;
            uint3 _5161 = uint3(int3(_4943 + float3(1.0, 0.0, 1.0)));
            uint _5174 = (((_5161.x * 1597334677u) ^ (_5161.y * 3812015801u)) ^ (_5161.z * 2798796415u)) * 1597334677u;
            uint3 _5189 = uint3(int3(_4943 + float3(0.0, 1.0, 1.0)));
            uint _5202 = (((_5189.x * 1597334677u) ^ (_5189.y * 3812015801u)) ^ (_5189.z * 2798796415u)) * 1597334677u;
            uint3 _5217 = uint3(int3(_4943 + float3(1.0)));
            uint _5230 = (((_5217.x * 1597334677u) ^ (_5217.y * 3812015801u)) ^ (_5217.z * 2798796415u)) * 1597334677u;
            float _4597 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4556);
            float _4601 = ((mix(mix(mix(float((_4721 ^ (_4721 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4749 ^ (_4749 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4650), mix(float((_4777 ^ (_4777 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4805 ^ (_4805 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4650), _4666), mix(mix(float((_4833 ^ (_4833 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4861 ^ (_4861 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4650), mix(float((_4889 ^ (_4889 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4917 ^ (_4917 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4650), _4666), _4641.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5034 ^ (_5034 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5062 ^ (_5062 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4963), mix(float((_5090 ^ (_5090 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5118 ^ (_5118 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4963), _4979), mix(mix(float((_5146 ^ (_5146 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5174 ^ (_5174 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4963), mix(float((_5202 ^ (_5202 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5230 ^ (_5230 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4963), _4979), _4954.z) * 0.3499999940395355224609375)) - 0.5;
            _10805 = smoothstep(-_4597, _4597, (_4578 + (-24.450000762939453125)) + (_4601 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4556)));
            break;
        } while(false);
        _11691 = _4547;
        _11626 = _10805;
        _11117 = mix(_10807, (in.m_2973.xyz * _4540) * mix(float3(1.0), _10804.xyz * 2.0, float3(0.5)), float3(_10805));
    }
    else
    {
        _11691 = float2(0.0);
        _11626 = 0.0;
        _11117 = _10807;
    }
    float3 _3058 = fast::normalize(in.m_1949);
    bool _3062 = _1879._m6.w < (-0.5);
    float3 _10811;
    float3 _10819;
    float4 _11518;
    if (_3062)
    {
        float4 _3072 = _2887.sample(_1529, in.m_2940);
        float3 _3082 = in.m_1954.xyz - (_3058 * dot(_3058, in.m_1954.xyz));
        float3 _10810;
        if (dot(_3082, _3082) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3091 = fast::normalize(_3082);
            _10810 = fast::normalize(((_3091 * ((_3072.x * 2.0) - 1.0)) + ((cross(_3058, _3091) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * ((_3072.y * 2.0) - 1.0))) + (_3058 * ((_3072.z * 2.0) - 1.0)));
        }
        else
        {
            _10810 = _3058;
        }
        float3 _10837;
        if (_2958)
        {
            _10837 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * _10810);
        }
        else
        {
            _10837 = _10822;
        }
        _11518 = _3072;
        _10819 = _10837;
        _10811 = _10810;
    }
    else
    {
        _11518 = float4(0.5, 0.5, 1.0, 1.0);
        _10819 = _10822;
        _10811 = _3058;
    }
    bool _3147 = _1879._m6.y > 0.5;
    float3 _10997;
    if (_3147 && _2958)
    {
        bool _5277 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float3 _5280 = sign(_10819 + float3(9.9999999747524270787835121154785e-07));
        float3 _10943;
        if (_10842.x > 0.0)
        {
            bool3 _5286 = bool3(_5277);
            float3 _5287 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5286);
            float3 _5290 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5286);
            float3 _5295 = float3(_5280.x, 0.0, 0.0);
            float4 _5408 = _2348.sample(_1529, _10861, gradient2d(_10880.xy, _10880.zw));
            float3 _10893;
            if (_1879._m6.z > 0.5)
            {
                float2 _10892;
                if (_1879._m6.z > 1.5)
                {
                    _10892 = _5408.xw;
                }
                else
                {
                    _10892 = _5408.xy;
                }
                float2 _5470 = (_10892 * 2.0) - float2(1.0);
                _10893 = float3(_5470, sqrt(fast::clamp(1.0 - dot(_5470, _5470), 0.0, 1.0)));
            }
            else
            {
                _10893 = (_5408.xyz * 2.0) - float3(1.0);
            }
            float2 _5492 = _10893.xy * _1879._m4.z;
            float3 _10516 = _10893;
            _10516.x = _5492.x;
            _10516.y = _5492.y;
            float3 _5420 = float3(dot(_10819, _5287), dot(_10819, _5290), dot(_10819, _5295)) + float3(0.0, 0.0, 1.0);
            float3 _5422 = _10516 * float3(-1.0, -1.0, 1.0);
            float3 _5433 = ((_5420 * dot(_5420, _5422)) / float3(_5420.z)) - _5422;
            _10943 = (((_5287 * _5433.x) + (_5290 * _5433.y)) + (_5295 * _5433.z)) * _10842.x;
        }
        else
        {
            _10943 = float3(0.0);
        }
        float3 _10992;
        if (_10842.y > 0.0)
        {
            bool3 _5311 = bool3(_1879._m7.y > 1.5);
            float3 _5312 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5311);
            float3 _5316 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5311);
            float3 _5321 = float3(0.0, _5280.y, 0.0);
            float4 _5513 = _2348.sample(_1529, _10905, gradient2d(_10925.xy, _10925.zw));
            float3 _10937;
            if (_1879._m6.z > 0.5)
            {
                float2 _10936;
                if (_1879._m6.z > 1.5)
                {
                    _10936 = _5513.xw;
                }
                else
                {
                    _10936 = _5513.xy;
                }
                float2 _5575 = (_10936 * 2.0) - float2(1.0);
                _10937 = float3(_5575, sqrt(fast::clamp(1.0 - dot(_5575, _5575), 0.0, 1.0)));
            }
            else
            {
                _10937 = (_5513.xyz * 2.0) - float3(1.0);
            }
            float2 _5597 = _10937.xy * _1879._m4.z;
            float3 _10527 = _10937;
            _10527.x = _5597.x;
            _10527.y = _5597.y;
            float3 _5525 = float3(dot(_10819, _5312), dot(_10819, _5316), dot(_10819, _5321)) + float3(0.0, 0.0, 1.0);
            float3 _5527 = _10527 * float3(-1.0, -1.0, 1.0);
            float3 _5538 = ((_5525 * dot(_5525, _5527)) / float3(_5525.z)) - _5527;
            _10992 = _10943 + ((((_5312 * _5538.x) + (_5316 * _5538.y)) + (_5321 * _5538.z)) * _10842.y);
        }
        else
        {
            _10992 = _10943;
        }
        float3 _10993;
        if (_10842.z > 0.0)
        {
            bool3 _5336 = bool3(_5277);
            float3 _5337 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5336);
            float3 _5340 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5336);
            float3 _5345 = float3(0.0, 0.0, _5280.z);
            float4 _5618 = _2348.sample(_1529, _10952, gradient2d(_10974.xy, _10974.zw));
            float3 _10986;
            if (_1879._m6.z > 0.5)
            {
                float2 _10985;
                if (_1879._m6.z > 1.5)
                {
                    _10985 = _5618.xw;
                }
                else
                {
                    _10985 = _5618.xy;
                }
                float2 _5680 = (_10985 * 2.0) - float2(1.0);
                _10986 = float3(_5680, sqrt(fast::clamp(1.0 - dot(_5680, _5680), 0.0, 1.0)));
            }
            else
            {
                _10986 = (_5618.xyz * 2.0) - float3(1.0);
            }
            float2 _5702 = _10986.xy * _1879._m4.z;
            float3 _10538 = _10986;
            _10538.x = _5702.x;
            _10538.y = _5702.y;
            float3 _5630 = float3(dot(_10819, _5337), dot(_10819, _5340), dot(_10819, _5345)) + float3(0.0, 0.0, 1.0);
            float3 _5632 = _10538 * float3(-1.0, -1.0, 1.0);
            float3 _5643 = ((_5630 * dot(_5630, _5632)) / float3(_5630.z)) - _5632;
            _10993 = _10992 + ((((_5337 * _5643.x) + (_5340 * _5643.y)) + (_5345 * _5643.z)) * _10842.z);
        }
        else
        {
            _10993 = _10992;
        }
        float3 _5366 = cross(in.m_2091, in.m_2093);
        _10997 = fast::normalize((float3x3(cross(in.m_2093, in.m_2095), cross(in.m_2095, in.m_2091), _5366) * _10993) * ((dot(_5366, in.m_2095) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _10998;
        if (_3147)
        {
            float3 _3168 = in.m_1954.xyz - (_10811 * dot(_10811, in.m_1954.xyz));
            float3 _10999;
            if (dot(_3168, _3168) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3176 = fast::normalize(_3168);
                float4 _3191 = _2348.sample(_1529, _2954);
                float3 _10814;
                if (_1879._m6.z > 0.5)
                {
                    float2 _10813;
                    if (_1879._m6.z > 1.5)
                    {
                        _10813 = _3191.xw;
                    }
                    else
                    {
                        _10813 = _3191.xy;
                    }
                    float2 _3212 = (_10813 * 2.0) - float2(1.0);
                    _10814 = float3(_3212, sqrt(fast::clamp(1.0 - dot(_3212, _3212), 0.0, 1.0)));
                }
                else
                {
                    _10814 = (_3191.xyz * 2.0) - float3(1.0);
                }
                float2 _3234 = _10814.xy * _1879._m4.z;
                _10999 = fast::normalize(((_3176 * _3234.x) + ((cross(_10811, _3176) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * _3234.y)) + (_10811 * _10814.z));
            }
            else
            {
                _10999 = _10811;
            }
            _10998 = _10999;
        }
        else
        {
            _10998 = _10811;
        }
        _10997 = _10998;
    }
    bool _3257 = _1879._m5.w > 0.5;
    float _10994;
    if (_3257)
    {
        _10994 = fast::clamp(_1879._m1.z, 0.0, 1.0);
    }
    else
    {
        _10994 = 0.0;
    }
    bool _3275;
    if (_3257)
    {
        _3275 = !gl_FrontFacing;
    }
    else
    {
        _3275 = _3257;
    }
    float3 _11768;
    if (_3275 && (_10994 <= 0.0))
    {
        _11768 = -_10997;
    }
    else
    {
        _11768 = _10997;
    }
    float3 _3287 = fast::normalize(_255._m4.xyz);
    float3 _3293 = _255._m6.xyz - in.m_2573;
    float3 _3294 = fast::normalize(_3293);
    float3 _3299 = fast::normalize(_3287 + _3294);
    float3 _3305 = _3058 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3310 = in.m_3307.x > 0.5;
    float3 _11749;
    float _11821;
    if ((_255._m5.w > 0.5) && _3310)
    {
        float _11077;
        float3 _11078;
        do
        {
            int _5736 = int(_255._m21.x);
            float _5744 = dot(_255._m20.xyz, in.m_2573) + _255._m20.w;
            int _11000;
            _11000 = 0;
            for (;;)
            {
                bool _5750 = _11000 < (_5736 - 1);
                bool _5758;
                if (_5750)
                {
                    _5758 = _5744 > _255._m16[_11000];
                }
                else
                {
                    _5758 = _5750;
                }
                if (_5758)
                {
                    _11000++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5744 > _255._m16[_11000])
            {
                _11078 = float3(1.0);
                _11077 = 1.0;
                break;
            }
            float _5879;
            bool _5880;
            float _5776 = dot(_3305, _3287);
            float _5782 = sqrt(fast::max(1.0 - (_5776 * _5776), 0.0));
            float _11002;
            do
            {
                _5879 = _255._m25.z;
                _5880 = _5879 <= 0.0;
                if (_5880)
                {
                    _11002 = _255._m22.z;
                    break;
                }
                _11002 = fast::max(_255._m25.w * (length(float3(_255._m14[_11000][0].x, _255._m14[_11000][1].x, _255._m14[_11000][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                break;
            } while(false);
            float _11020;
            do
            {
                float4 _5937 = _255._m14[_11000] * float4(in.m_2573 + (_3305 * (_255._m18[_11000] * (1.0 + (_11002 * _5782)))), 1.0);
                float _5940 = _5937.x;
                bool _5941 = _5940 < 0.0;
                bool _5948;
                if (!_5941)
                {
                    _5948 = _5940 > 1.0;
                }
                else
                {
                    _5948 = _5941;
                }
                bool _5955;
                if (!_5948)
                {
                    _5955 = _5937.y < 0.0;
                }
                else
                {
                    _5955 = _5948;
                }
                bool _5962;
                if (!_5955)
                {
                    _5962 = _5937.y > 1.0;
                }
                else
                {
                    _5962 = _5955;
                }
                if (_5962)
                {
                    _11020 = 1.0;
                    break;
                }
                float2 _5975 = float2(float(_11000 & 1), float(_11000 >> 1)) * _255._m23.xy;
                float _5982 = fast::min(_5937.z, 1.0) - _255._m19[_11000];
                float2 _6005 = _5975 + (_5937.xy * _255._m23.xy);
                float2 _6018 = _255._m22.xy * 0.5;
                float4 _6031 = float4(_5975 + _6018, (_5975 + _255._m23.xy) - _6018);
                float _11018;
                do
                {
                    int _6048 = int(_5879);
                    if (_6048 > 0)
                    {
                        float2 _6082 = _255._m22.xy * _11002;
                        float _6084 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6092 = 1.0 / float(_6048);
                        float _11016;
                        float _11017;
                        float2 _11019;
                        _11019 = float2(cos(_6084), sin(_6084));
                        _11017 = 0.0;
                        _11016 = 0.0;
                        for (int _11015 = 0; _11015 < _6048; )
                        {
                            float _6103 = (float(_11015) + 0.5) * _6092;
                            float _6110 = 1.0 - (0.5 * _6103);
                            float2 _6120 = fast::clamp(_6005 + ((_11019 * sqrt(_6103)) * _6082), _6031.xy, _6031.zw);
                            _11019 = float2((_11019.x * (-0.7373688220977783203125)) - (_11019.y * 0.675490319728851318359375), (_11019.x * 0.675490319728851318359375) + (_11019.y * (-0.7373688220977783203125)));
                            _11017 += _6110;
                            _11016 += (_6110 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6120, _5982).xy, _5982));
                            _11015++;
                            continue;
                        }
                        _11018 = _11016 / _11017;
                        break;
                    }
                    float _11014;
                    do
                    {
                        int _6189 = int(_255._m22.z);
                        if (_6189 <= 0)
                        {
                            _11014 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6005, _6031.xy, _6031.zw), _5982).xy, _5982);
                            break;
                        }
                        float2 _6212 = (_6005 / _255._m22.xy) + float2(0.5);
                        float2 _6213 = floor(_6212);
                        float2 _6218 = _6212 - _6213;
                        float2 _6221 = _6213 - float2(0.5);
                        bool _6225 = _6189 == 1;
                        spvUnsafeArray<float2, 3> _6173;
                        spvUnsafeArray<float2, 3> _6174;
                        if (_6225)
                        {
                            float2 _6228 = _6218 * 2.0;
                            _6173[0] = float2(3.0) - _6228;
                            _6173[1] = float2(1.0) + _6228;
                            _6174[0] = ((float2(2.0) - _6218) / _6173[0]) - float2(1.0);
                            _6174[1] = (_6218 / _6173[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6255 = _6218 * 3.0;
                            _6173[0] = float2(4.0) - _6255;
                            _6173[1] = float2(7.0);
                            _6173[2] = float2(1.0) + _6255;
                            _6174[0] = ((float2(3.0) - (_6218 * 2.0)) / _6173[0]) - float2(2.0);
                            _6174[1] = (float2(3.0) + _6218) / _6173[1];
                            _6174[2] = (_6218 / _6173[2]) + float2(2.0);
                        }
                        int _12493 = _6225 ? 2 : 3;
                        int _11004;
                        float _11007;
                        _11007 = 0.0;
                        _11004 = 0;
                        float _11013;
                        for (; _11004 < _12493; _11007 = _11013, _11004++)
                        {
                            _11013 = _11007;
                            for (int _11010 = 0; _11010 < _12493; )
                            {
                                float2 _6317 = fast::clamp(_255._m22.xy * (_6221 + float2(_6174[_11010].x, _6174[_11004].y)), _6031.xy, _6031.zw);
                                _11013 += ((_6173[_11010].x * _6173[_11004].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6317, _5982).xy, _5982));
                                _11010++;
                                continue;
                            }
                        }
                        _11014 = _11007 * (_6225 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11018 = _11014;
                    break;
                } while(false);
                _11020 = _11018;
                break;
            } while(false);
            float3 _11072;
            float _11075;
            if (_5744 > _255._m17[_11000])
            {
                float _5818 = (_5744 - _255._m17[_11000]) / (_255._m16[_11000] - _255._m17[_11000]);
                int _5820 = _11000 + 1;
                float3 _11073;
                float _11076;
                if (_5820 < _5736)
                {
                    float _11031;
                    do
                    {
                        if (_5880)
                        {
                            _11031 = _255._m22.z;
                            break;
                        }
                        _11031 = fast::max(_255._m25.w * (length(float3(_255._m14[_5820][0].x, _255._m14[_5820][1].x, _255._m14[_5820][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11050;
                    do
                    {
                        float4 _6416 = _255._m14[_5820] * float4(in.m_2573 + (_3305 * (_255._m18[_5820] * (1.0 + (_11031 * _5782)))), 1.0);
                        float _6419 = _6416.x;
                        bool _6420 = _6419 < 0.0;
                        bool _6427;
                        if (!_6420)
                        {
                            _6427 = _6419 > 1.0;
                        }
                        else
                        {
                            _6427 = _6420;
                        }
                        bool _6434;
                        if (!_6427)
                        {
                            _6434 = _6416.y < 0.0;
                        }
                        else
                        {
                            _6434 = _6427;
                        }
                        bool _6441;
                        if (!_6434)
                        {
                            _6441 = _6416.y > 1.0;
                        }
                        else
                        {
                            _6441 = _6434;
                        }
                        if (_6441)
                        {
                            _11050 = 1.0;
                            break;
                        }
                        float2 _6454 = float2(float(_5820 & 1), float(_5820 >> 1)) * _255._m23.xy;
                        float _6461 = fast::min(_6416.z, 1.0) - _255._m19[_5820];
                        float2 _6484 = _6454 + (_6416.xy * _255._m23.xy);
                        float2 _6497 = _255._m22.xy * 0.5;
                        float4 _6510 = float4(_6454 + _6497, (_6454 + _255._m23.xy) - _6497);
                        float _11048;
                        do
                        {
                            int _6527 = int(_5879);
                            if (_6527 > 0)
                            {
                                float2 _6561 = _255._m22.xy * _11031;
                                float _6563 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6571 = 1.0 / float(_6527);
                                float _11046;
                                float _11047;
                                float2 _11049;
                                _11049 = float2(cos(_6563), sin(_6563));
                                _11047 = 0.0;
                                _11046 = 0.0;
                                for (int _11045 = 0; _11045 < _6527; )
                                {
                                    float _6582 = (float(_11045) + 0.5) * _6571;
                                    float _6589 = 1.0 - (0.5 * _6582);
                                    float2 _6599 = fast::clamp(_6484 + ((_11049 * sqrt(_6582)) * _6561), _6510.xy, _6510.zw);
                                    _11049 = float2((_11049.x * (-0.7373688220977783203125)) - (_11049.y * 0.675490319728851318359375), (_11049.x * 0.675490319728851318359375) + (_11049.y * (-0.7373688220977783203125)));
                                    _11047 += _6589;
                                    _11046 += (_6589 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6599, _6461).xy, _6461));
                                    _11045++;
                                    continue;
                                }
                                _11048 = _11046 / _11047;
                                break;
                            }
                            float _11044;
                            do
                            {
                                int _6668 = int(_255._m22.z);
                                if (_6668 <= 0)
                                {
                                    _11044 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6484, _6510.xy, _6510.zw), _6461).xy, _6461);
                                    break;
                                }
                                float2 _6691 = (_6484 / _255._m22.xy) + float2(0.5);
                                float2 _6692 = floor(_6691);
                                float2 _6697 = _6691 - _6692;
                                float2 _6700 = _6692 - float2(0.5);
                                bool _6704 = _6668 == 1;
                                spvUnsafeArray<float2, 3> _6652;
                                spvUnsafeArray<float2, 3> _6653;
                                if (_6704)
                                {
                                    float2 _6707 = _6697 * 2.0;
                                    _6652[0] = float2(3.0) - _6707;
                                    _6652[1] = float2(1.0) + _6707;
                                    _6653[0] = ((float2(2.0) - _6697) / _6652[0]) - float2(1.0);
                                    _6653[1] = (_6697 / _6652[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6734 = _6697 * 3.0;
                                    _6652[0] = float2(4.0) - _6734;
                                    _6652[1] = float2(7.0);
                                    _6652[2] = float2(1.0) + _6734;
                                    _6653[0] = ((float2(3.0) - (_6697 * 2.0)) / _6652[0]) - float2(2.0);
                                    _6653[1] = (float2(3.0) + _6697) / _6652[1];
                                    _6653[2] = (_6697 / _6652[2]) + float2(2.0);
                                }
                                int _12495 = _6704 ? 2 : 3;
                                int _11034;
                                float _11037;
                                _11037 = 0.0;
                                _11034 = 0;
                                float _11043;
                                for (; _11034 < _12495; _11037 = _11043, _11034++)
                                {
                                    _11043 = _11037;
                                    for (int _11040 = 0; _11040 < _12495; )
                                    {
                                        float2 _6796 = fast::clamp(_255._m22.xy * (_6700 + float2(_6653[_11040].x, _6653[_11034].y)), _6510.xy, _6510.zw);
                                        _11043 += ((_6652[_11040].x * _6652[_11034].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6796, _6461).xy, _6461));
                                        _11040++;
                                        continue;
                                    }
                                }
                                _11044 = _11037 * (_6704 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11048 = _11044;
                            break;
                        } while(false);
                        _11050 = _11048;
                        break;
                    } while(false);
                    _11076 = mix(_11020, _11050, _5818);
                    _11073 = mix(_850[_11000], _850[_5820], float3(_5818));
                }
                else
                {
                    _11076 = mix(_11020, 1.0, _5818);
                    _11073 = _850[_11000];
                }
                _11075 = _11076;
                _11072 = _11073;
            }
            else
            {
                _11075 = _11020;
                _11072 = _850[_11000];
            }
            _11078 = select(float3(1.0), _11072, bool3(_255._m22.w > 0.5));
            _11077 = _11075;
            break;
        } while(false);
        _11821 = _11077;
        _11749 = _11117 * _11078;
    }
    else
    {
        _11821 = 1.0;
        _11749 = _11117;
    }
    float3 _3336 = _255._m5.xyz * _255._m4.w;
    bool _3340 = _1879._m6.w > 0.5;
    float _11465;
    if (_3340)
    {
        _11465 = 1.0;
    }
    else
    {
        float4 _11464;
        if (_2958)
        {
            float4 _11376;
            if (_10842.x > 0.0)
            {
                _11376 = _2887.sample(_1529, _10861, gradient2d(_10880.xy, _10880.zw)) * _10842.x;
            }
            else
            {
                _11376 = float4(0.0);
            }
            float4 _11462;
            if (_10842.y > 0.0)
            {
                _11462 = _11376 + (_2887.sample(_1529, _10905, gradient2d(_10925.xy, _10925.zw)) * _10842.y);
            }
            else
            {
                _11462 = _11376;
            }
            float4 _11463;
            if (_10842.z > 0.0)
            {
                _11463 = _11462 + (_2887.sample(_1529, _10952, gradient2d(_10974.xy, _10974.zw)) * _10842.z);
            }
            else
            {
                _11463 = _11462;
            }
            _11464 = _11463;
        }
        else
        {
            _11464 = _2887.sample(_1529, _2954);
        }
        _11465 = 1.0 + (_1879._m4.w * (_11464.x - 1.0));
    }
    float _11563;
    if (_3062)
    {
        float4 _11504;
        if (_2958)
        {
            float4 _11490;
            if (_10842.x > 0.0)
            {
                _11490 = _3373.sample(_1529, _10861, gradient2d(_10880.xy, _10880.zw)) * _10842.x;
            }
            else
            {
                _11490 = float4(0.0);
            }
            float4 _11502;
            if (_10842.y > 0.0)
            {
                _11502 = _11490 + (_3373.sample(_1529, _10905, gradient2d(_10925.xy, _10925.zw)) * _10842.y);
            }
            else
            {
                _11502 = _11490;
            }
            float4 _11503;
            if (_10842.z > 0.0)
            {
                _11503 = _11502 + (_3373.sample(_1529, _10952, gradient2d(_10974.xy, _10974.zw)) * _10842.z);
            }
            else
            {
                _11503 = _11502;
            }
            _11504 = _11503;
        }
        else
        {
            _11504 = _3373.sample(_1529, _2954);
        }
        _11563 = (1.0 + (_1879._m4.w * (_11504.x - 1.0))) * _11518.w;
    }
    else
    {
        _11563 = _11465;
    }
    float _3392 = abs(in.m_1954.w);
    float _11923;
    if (_3392 > 0.0)
    {
        _11923 = _11563 * fast::min(_3392, 1.0);
    }
    else
    {
        _11923 = _11563;
    }
    float3 _12111;
    if (!_3257)
    {
        float _3408 = dot(_11768, _3287);
        float3 _12103;
        if (_255._m29.x > 0.5)
        {
            float _7007 = (_255._m29.z * _11768.x) - (_255._m29.w * _11768.z);
            float _7020 = (_255._m29.w * _11768.x) + (_255._m29.z * _11768.z);
            float _7038 = 1.09254801273345947265625 * _7007;
            spvUnsafeArray<float, 9> _10415 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11768.y, 0.48860299587249755859375 * _7020, 0.48860299587249755859375 * _7007, _7038 * _11768.y, (1.09254801273345947265625 * _11768.y) * _7020, 0.3153919875621795654296875 * (((3.0 * _7020) * _7020) - 1.0), _7038 * _7020, 0.546274006366729736328125 * ((_7007 * _7007) - (_11768.y * _11768.y)) });
            spvUnsafeArray<float, 9> _6952 = _10415;
            float3 _12102;
            _12102 = float3(0.0);
            for (int _12101 = 0; _12101 < 9; )
            {
                _12102 += (_1527.read(uint2((int2(496, 256) + int2(_12101, 0))), 0).xyz * _6952[_12101]);
                _12101++;
                continue;
            }
            _12103 = fast::max(_12102, float3(0.0)) * _255._m29.y;
        }
        else
        {
            _12103 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11768.y * 0.5) + 0.5)) * _255._m8.w;
        }
        float3 _3458 = (_11749 * ((_12103 * _11923) + ((_3336 * fast::max(_3408, 0.0)) * _11821))) + ((_3336 * ((powr(fast::max(dot(_11768, _3299), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3408))) * _11821);
        float3 _12112;
        if (_255._m13.w > 0.5)
        {
            float2 _7123 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _7151 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _7123.y) * _255._m13.x) + _7123.x);
            uint _7153 = _7151 >> uint(2);
            uint _7155 = _7151 & 3u;
            uint _7159 = _2702._m0[_7153][_7155] & 65535u;
            uint _7161 = _2702._m0[_7153][_7155] >> uint(16);
            float3 _12113;
            _12113 = _3458;
            float3 _3539;
            spvUnsafeArray<float2, 3> _7718;
            spvUnsafeArray<float2, 3> _7719;
            spvUnsafeArray<float2, 3> _8074;
            spvUnsafeArray<float2, 3> _8075;
            for (uint _12110 = _7159; _12110 < (_7159 + _7161); _12113 = _3539, _12110++)
            {
                uint _7167 = _12110 / 3u;
                uint _7180 = (_2723._m0[_7167 >> uint(2)][_7167 & 3u] >> ((_12110 - (_7167 * 3u)) * 10u)) & 1023u;
                float3 _7197 = _2566._m0[_7180].xyz - in.m_2573;
                float _7200 = dot(_7197, _7197);
                float _7204 = _7200 * _2566._m0[_7180].w;
                float _7209 = fast::clamp(1.0 - (_7204 * _7204), 0.0, 1.0);
                float3 _7214 = _7197 * rsqrt(fast::max(_7200, 9.9999999392252902907785028219223e-09));
                float _7232 = fast::clamp((dot(-_7214, _2608._m0[_7180].xyz) * _2600._m0[_7180].w) + _2608._m0[_7180].w, 0.0, 1.0);
                float3 _7245 = _2600._m0[_7180].xyz * ((((_7209 * _7209) * _7232) * _7232) / fast::max(_7200, 9.9999997473787516355514526367188e-05));
                float3 _12380;
                if (_3310)
                {
                    float _12314;
                    do
                    {
                        uint _7283 = uint(_255._m21.z);
                        if (_7180 < _7283)
                        {
                            float _7305 = _255._m26[_7180].z * fast::max((_255._m15[_7180] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _7329 = _255._m15[_7180] * float4((in.m_2573 + (_3305 * (_7305 * _255._m25.x))) + (_7214 * (_7305 * _255._m25.y)), 1.0);
                            float _7331 = _7329.w;
                            if (_7331 <= 0.0)
                            {
                                _12314 = 1.0;
                                break;
                            }
                            float3 _7340 = _7329.xyz / float3(_7331);
                            float _7342 = _7340.x;
                            bool _7343 = _7342 < 0.0;
                            bool _7350;
                            if (!_7343)
                            {
                                _7350 = _7342 > 1.0;
                            }
                            else
                            {
                                _7350 = _7343;
                            }
                            bool _7357;
                            if (!_7350)
                            {
                                _7357 = _7340.y < 0.0;
                            }
                            else
                            {
                                _7357 = _7350;
                            }
                            bool _7364;
                            if (!_7357)
                            {
                                _7364 = _7340.y > 1.0;
                            }
                            else
                            {
                                _7364 = _7357;
                            }
                            bool _7371;
                            if (!_7364)
                            {
                                _7371 = _7340.z > 1.0;
                            }
                            else
                            {
                                _7371 = _7364;
                            }
                            if (_7371)
                            {
                                _12314 = 1.0;
                                break;
                            }
                            float _7377 = _7340.z;
                            float2 _7550 = _255._m26[_7180].xy + (_7340.xy * _255._m23.zw);
                            float2 _7563 = _255._m22.xy * 0.5;
                            float4 _7576 = float4(_255._m26[_7180].xy + _7563, (_255._m26[_7180].xy + _255._m23.zw) - _7563);
                            float _12312;
                            do
                            {
                                int _7593 = int(_255._m25.z);
                                if (_7593 > 0)
                                {
                                    float2 _7627 = _255._m22.xy * _255._m25.w;
                                    float _7629 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7637 = 1.0 / float(_7593);
                                    float _12310;
                                    float _12311;
                                    float2 _12313;
                                    _12313 = float2(cos(_7629), sin(_7629));
                                    _12311 = 0.0;
                                    _12310 = 0.0;
                                    for (int _12309 = 0; _12309 < _7593; )
                                    {
                                        float _7648 = (float(_12309) + 0.5) * _7637;
                                        float2 _7652 = _12313 * sqrt(_7648);
                                        float _7655 = 1.0 - (0.5 * _7648);
                                        _12313 = float2((_12313.x * (-0.7373688220977783203125)) - (_12313.y * 0.675490319728851318359375), (_12313.x * 0.675490319728851318359375) + (_12313.y * (-0.7373688220977783203125)));
                                        _12311 += _7655;
                                        _12310 += (_7655 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7550 + (_7652 * _7627), _7576.xy, _7576.zw), _7377).xy, _7377));
                                        _12309++;
                                        continue;
                                    }
                                    _12312 = _12310 / _12311;
                                    break;
                                }
                                float _12308;
                                do
                                {
                                    int _7734 = int(_255._m22.z);
                                    if (_7734 <= 0)
                                    {
                                        float2 _7744 = fast::clamp(_7550, _7576.xy, _7576.zw);
                                        _12308 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_7744, _7377).xy, _7377);
                                        break;
                                    }
                                    float2 _7757 = (_7550 / _255._m22.xy) + float2(0.5);
                                    float2 _7758 = floor(_7757);
                                    float2 _7763 = _7757 - _7758;
                                    float2 _7766 = _7758 - float2(0.5);
                                    bool _7770 = _7734 == 1;
                                    if (_7770)
                                    {
                                        float2 _7773 = _7763 * 2.0;
                                        _7718[0] = float2(3.0) - _7773;
                                        _7718[1] = float2(1.0) + _7773;
                                        _7719[0] = ((float2(2.0) - _7763) / _7718[0]) - float2(1.0);
                                        _7719[1] = (_7763 / _7718[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7800 = _7763 * 3.0;
                                        _7718[0] = float2(4.0) - _7800;
                                        _7718[1] = float2(7.0);
                                        _7718[2] = float2(1.0) + _7800;
                                        _7719[0] = ((float2(3.0) - (_7763 * 2.0)) / _7718[0]) - float2(2.0);
                                        _7719[1] = (float2(3.0) + _7763) / _7718[1];
                                        _7719[2] = (_7763 / _7718[2]) + float2(2.0);
                                    }
                                    int _12499 = _7770 ? 2 : 3;
                                    int _12298;
                                    float _12301;
                                    _12301 = 0.0;
                                    _12298 = 0;
                                    float _12307;
                                    for (; _12298 < _12499; _12301 = _12307, _12298++)
                                    {
                                        _12307 = _12301;
                                        for (int _12304 = 0; _12304 < _12499; )
                                        {
                                            _12307 += ((_7718[_12304].x * _7718[_12298].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_7766 + float2(_7719[_12304].x, _7719[_12298].y)), _7576.xy, _7576.zw), _7377).xy, _7377));
                                            _12304++;
                                            continue;
                                        }
                                    }
                                    _12308 = _12301 * (_7770 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12312 = _12308;
                                break;
                            } while(false);
                            _12314 = _12312;
                            break;
                        }
                        uint _7389 = _7180 - _7283;
                        if (_7389 >= uint(_255._m21.w))
                        {
                            _12314 = 1.0;
                            break;
                        }
                        float _7410 = _255._m27[_7389].w * length(in.m_2573 - _255._m27[_7389].xyz);
                        float3 _7428 = ((in.m_2573 + (_3305 * (_7410 * _255._m25.x))) + (_7214 * (_7410 * _255._m25.y))) - _255._m27[_7389].xyz;
                        float3 _7430 = abs(_7428);
                        float _7432 = _7430.x;
                        float _7434 = _7430.y;
                        bool _7435 = _7432 >= _7434;
                        bool _7443;
                        if (_7435)
                        {
                            _7443 = _7432 >= _7430.z;
                        }
                        else
                        {
                            _7443 = _7435;
                        }
                        float _12278;
                        int _12280;
                        if (_7443)
                        {
                            _12280 = (_7428.x > 0.0) ? 0 : 1;
                            _12278 = _7432;
                        }
                        else
                        {
                            float _7455 = _7430.z;
                            bool _7456 = _7434 >= _7455;
                            int _12281;
                            if (_7456)
                            {
                                _12281 = (_7428.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12281 = (_7428.z > 0.0) ? 4 : 5;
                            }
                            _12280 = _12281;
                            _12278 = _7456 ? _7434 : _7455;
                        }
                        if (_12278 <= 0.0)
                        {
                            _12314 = 1.0;
                            break;
                        }
                        float2 _7493 = float2(dot(_7428, _1167[_12280]), dot(_7428, _1176[_12280])) / float2(_12278 * _255._m24.z);
                        float _7500 = _255._m28[_7389].z + (_255._m28[_7389].w / _12278);
                        if (_7500 > 1.0)
                        {
                            _12314 = 1.0;
                            break;
                        }
                        float2 _7518 = _255._m28[_7389].xy + (float2(float(spvSMod(_12280, 3)), float(_12280 / 3)) * _255._m24.xy);
                        float2 _7906 = _7518 + (float2(0.5 + (0.5 * _7493.x), 0.5 - (0.5 * _7493.y)) * _255._m24.xy);
                        float2 _7919 = _255._m22.xy * 0.5;
                        float4 _7932 = float4(_7518 + _7919, (_7518 + _255._m24.xy) - _7919);
                        float _12296;
                        do
                        {
                            int _7949 = int(_255._m25.z);
                            if (_7949 > 0)
                            {
                                float2 _7983 = _255._m22.xy * _255._m25.w;
                                float _7985 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7993 = 1.0 / float(_7949);
                                float _12294;
                                float _12295;
                                float2 _12297;
                                _12297 = float2(cos(_7985), sin(_7985));
                                _12295 = 0.0;
                                _12294 = 0.0;
                                for (int _12293 = 0; _12293 < _7949; )
                                {
                                    float _8004 = (float(_12293) + 0.5) * _7993;
                                    float2 _8008 = _12297 * sqrt(_8004);
                                    float _8011 = 1.0 - (0.5 * _8004);
                                    _12297 = float2((_12297.x * (-0.7373688220977783203125)) - (_12297.y * 0.675490319728851318359375), (_12297.x * 0.675490319728851318359375) + (_12297.y * (-0.7373688220977783203125)));
                                    _12295 += _8011;
                                    _12294 += (_8011 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7906 + (_8008 * _7983), _7932.xy, _7932.zw), _7500).xy, _7500));
                                    _12293++;
                                    continue;
                                }
                                _12296 = _12294 / _12295;
                                break;
                            }
                            float _12292;
                            do
                            {
                                int _8090 = int(_255._m22.z);
                                if (_8090 <= 0)
                                {
                                    _12292 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7906, _7932.xy, _7932.zw), _7500).xy, _7500);
                                    break;
                                }
                                float2 _8113 = (_7906 / _255._m22.xy) + float2(0.5);
                                float2 _8114 = floor(_8113);
                                float2 _8119 = _8113 - _8114;
                                float2 _8122 = _8114 - float2(0.5);
                                bool _8126 = _8090 == 1;
                                if (_8126)
                                {
                                    float2 _8129 = _8119 * 2.0;
                                    _8074[0] = float2(3.0) - _8129;
                                    _8074[1] = float2(1.0) + _8129;
                                    _8075[0] = ((float2(2.0) - _8119) / _8074[0]) - float2(1.0);
                                    _8075[1] = (_8119 / _8074[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8156 = _8119 * 3.0;
                                    _8074[0] = float2(4.0) - _8156;
                                    _8074[1] = float2(7.0);
                                    _8074[2] = float2(1.0) + _8156;
                                    _8075[0] = ((float2(3.0) - (_8119 * 2.0)) / _8074[0]) - float2(2.0);
                                    _8075[1] = (float2(3.0) + _8119) / _8074[1];
                                    _8075[2] = (_8119 / _8074[2]) + float2(2.0);
                                }
                                int _12502 = _8126 ? 2 : 3;
                                int _12282;
                                float _12285;
                                _12285 = 0.0;
                                _12282 = 0;
                                float _12291;
                                for (; _12282 < _12502; _12285 = _12291, _12282++)
                                {
                                    _12291 = _12285;
                                    for (int _12288 = 0; _12288 < _12502; )
                                    {
                                        _12291 += ((_8074[_12288].x * _8074[_12282].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_8122 + float2(_8075[_12288].x, _8075[_12282].y)), _7932.xy, _7932.zw), _7500).xy, _7500));
                                        _12288++;
                                        continue;
                                    }
                                }
                                _12292 = _12285 * (_8126 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12296 = _12292;
                            break;
                        } while(false);
                        _12314 = _12296;
                        break;
                    } while(false);
                    _12380 = _7245 * _12314;
                }
                else
                {
                    _12380 = _7245;
                }
                float _3510 = dot(_11768, _7214);
                _3539 = _12113 + (((_11749 * fast::max(_3510, 0.0)) * _12380) + (_12380 * ((powr(fast::max(dot(_11768, fast::normalize(_7214 + _3294)), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3510))));
            }
            _12112 = _12113;
        }
        else
        {
            _12112 = _3458;
        }
        _12111 = _12112;
    }
    else
    {
        float4 _11609;
        if (_2958)
        {
            float4 _11593;
            if (_10842.x > 0.0)
            {
                _11593 = _3373.sample(_1529, _10861, gradient2d(_10880.xy, _10880.zw)) * _10842.x;
            }
            else
            {
                _11593 = float4(0.0);
            }
            float4 _11607;
            if (_10842.y > 0.0)
            {
                _11607 = _11593 + (_3373.sample(_1529, _10905, gradient2d(_10925.xy, _10925.zw)) * _10842.y);
            }
            else
            {
                _11607 = _11593;
            }
            float4 _11608;
            if (_10842.z > 0.0)
            {
                _11608 = _11607 + (_3373.sample(_1529, _10952, gradient2d(_10974.xy, _10974.zw)) * _10842.z);
            }
            else
            {
                _11608 = _11607;
            }
            _11609 = _11608;
        }
        else
        {
            _11609 = _3373.sample(_1529, _2954);
        }
        float _3562 = fast::clamp(_1879._m4.x * _11609.z, 0.0, 1.0);
        float _3570 = fast::clamp(_1879._m4.y * _11609.y, 0.04500000178813934326171875, 1.0);
        float _11740;
        float _11758;
        if (_11626 > 0.0)
        {
            _11758 = mix(_3562, _11691.y, _11626);
            _11740 = mix(_3570, fast::max(_11691.x, 0.04500000178813934326171875), _11626);
        }
        else
        {
            _11758 = _3562;
            _11740 = _3570;
        }
        float _3589 = _11740 * _11740;
        float3 _3594 = _11749 * (1.0 - _11758);
        float3 _3600 = mix(float3(0.039999999105930328369140625), _11749, float3(_11758));
        bool _3604 = _10994 > 0.0;
        float3 _11805;
        if (_3604)
        {
            float3 _3609 = dfdx(in.m_2573);
            float3 _3611 = dfdy(in.m_2573);
            float3 _3612 = cross(_3609, _3611);
            float3 _11806;
            if (dot(_3612, _3612) > 9.9999996826552253889678874634872e-21)
            {
                _11806 = fast::normalize((fast::normalize(_3612) * ((dot(_3612, _3294) < 0.0) ? (-1.0) : 1.0)) + (_11768 - _3058));
            }
            else
            {
                _11806 = _11768;
            }
            _11805 = _11806;
        }
        else
        {
            _11805 = _11768;
        }
        float _3638 = fast::max(dot(_11805, _3294), 9.9999997473787516355514526367188e-05);
        float _3647 = dot(_11805, _3287);
        float _3648 = fast::clamp(_3647, 0.0, 1.0);
        float _3653 = fast::clamp(dot(_11805, _3299), 0.0, 1.0);
        float _3658 = fast::clamp(dot(_3294, _3299), 0.0, 1.0);
        float _11809;
        float _11810;
        if (_3604)
        {
            _11810 = fast::max(_3638, 0.5);
            _11809 = fast::max(_3658, 0.5);
        }
        else
        {
            _11810 = _3638;
            _11809 = _3658;
        }
        float3 _8319 = float3(1.0) - _3600;
        float3 _8322 = _3600 + (_8319 * powr(1.0 - _11809, 5.0));
        float _8329 = _3589 * _3589;
        float _8334 = _8329 - 1.0;
        float _8336 = ((_3653 * _3653) * _8334) + 1.0;
        float _8356 = 1.0 - _8329;
        float _8360 = sqrt(((_11810 * _11810) * _8356) + _8329);
        float3 _3704 = (((((float3(1.0) - _8322) * _3594) * fast::clamp(dot(_11768, _3287), 0.0, 1.0)) + (((_8322 * ((_8329 / ((3.1415927410125732421875 * _8336) * _8336)) * (0.5 / fast::max((_3648 * _8360) + (_11810 * sqrt(((_3648 * _3648) * _8356) + _8329)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3648)) * _3336) * _11821;
        float3 _11937;
        if (_3604)
        {
            _11937 = _3704 + (((((_3594 * _3336) * _11821) * _10994) * fast::clamp(-_3647, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3294, _3287), 0.0, 1.0), 3.0))));
        }
        else
        {
            _11937 = _3704;
        }
        float3 _11859;
        float2 _11883;
        float3 _11895;
        if (_255._m29.x > 0.5)
        {
            float4 _8393 = _1633.sample(_1635, (((float2(_11810, _11740) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8452 = (_255._m29.z * _11768.x) - (_255._m29.w * _11768.z);
            float _8465 = (_255._m29.w * _11768.x) + (_255._m29.z * _11768.z);
            float _8483 = 1.09254801273345947265625 * _8452;
            spvUnsafeArray<float, 9> _10396 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11768.y, 0.48860299587249755859375 * _8465, 0.48860299587249755859375 * _8452, _8483 * _11768.y, (1.09254801273345947265625 * _11768.y) * _8465, 0.3153919875621795654296875 * (((3.0 * _8465) * _8465) - 1.0), _8483 * _8465, 0.546274006366729736328125 * ((_8452 * _8452) - (_11768.y * _11768.y)) });
            spvUnsafeArray<float, 9> _8397 = _10396;
            float3 _11841;
            _11841 = float3(0.0);
            for (int _11840 = 0; _11840 < 9; )
            {
                _11841 += (_1527.read(uint2((int2(496, 256) + int2(_11840, 0))), 0).xyz * _8397[_11840]);
                _11840++;
                continue;
            }
            float3 _3756 = reflect(-_3294, _11805);
            float _8578 = _3756.x;
            float _8583 = _3756.z;
            float2 _8615 = float2((precise::atan2((_255._m29.z * _8578) - (_255._m29.w * _8583), -((_255._m29.w * _8578) + (_255._m29.z * _8583))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3756.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8547 = _11740 * 5.0;
            int _8550 = min(int(_8547), 4);
            float2 _8636 = (_8615 * float2(_1589[_8550].zw)) - float2(0.5);
            float2 _8638 = floor(_8636);
            float2 _8641 = _8636 - _8638;
            int _8644 = int(_8638.x);
            int _8647 = int(_8638.y);
            int _11844;
            if (_8644 < 0)
            {
                _11844 = _8644 + _1589[_8550].z;
            }
            else
            {
                _11844 = _8644;
            }
            int _11845;
            if (_11844 >= _1589[_8550].z)
            {
                _11845 = _11844 - _1589[_8550].z;
            }
            else
            {
                _11845 = _11844;
            }
            int _8667 = _11845 + 1;
            int _12503 = (_8667 == _1589[_8550].z) ? 0 : _8667;
            int _8682 = min((_8647 + 1), (_1589[_8550].w - 1));
            int _8684 = max(_8647, 0);
            float3 _8737 = float3(_8641.x);
            int _8557 = _8550 + 1;
            float2 _8769 = (_8615 * float2(_1589[_8557].zw)) - float2(0.5);
            float2 _8771 = floor(_8769);
            float2 _8774 = _8769 - _8771;
            int _8777 = int(_8771.x);
            int _8780 = int(_8771.y);
            int _11851;
            if (_8777 < 0)
            {
                _11851 = _8777 + _1589[_8557].z;
            }
            else
            {
                _11851 = _8777;
            }
            int _11852;
            if (_11851 >= _1589[_8557].z)
            {
                _11852 = _11851 - _1589[_8557].z;
            }
            else
            {
                _11852 = _11851;
            }
            int _8800 = _11852 + 1;
            int _12504 = (_8800 == _1589[_8557].z) ? 0 : _8800;
            int _8815 = min((_8780 + 1), (_1589[_8557].w - 1));
            int _8817 = max(_8780, 0);
            float3 _8870 = float3(_8774.x);
            float3 _8572 = mix(mix(mix(_1527.read(uint2((_1589[_8550].xy + int2(_11845, _8684))), 0).xyz, _1527.read(uint2((_1589[_8550].xy + int2(_12503, _8684))), 0).xyz, _8737), mix(_1527.read(uint2((_1589[_8550].xy + int2(_11845, _8682))), 0).xyz, _1527.read(uint2((_1589[_8550].xy + int2(_12503, _8682))), 0).xyz, _8737), float3(_8641.y)), mix(mix(_1527.read(uint2((_1589[_8557].xy + int2(_11852, _8817))), 0).xyz, _1527.read(uint2((_1589[_8557].xy + int2(_12504, _8817))), 0).xyz, _8870), mix(_1527.read(uint2((_1589[_8557].xy + int2(_11852, _8815))), 0).xyz, _1527.read(uint2((_1589[_8557].xy + int2(_12504, _8815))), 0).xyz, _8870), float3(_8774.y)), float3(_8547 - float(_8550))) * _255._m29.y;
            _11895 = fast::max(_11841, float3(0.0)) * _255._m29.y;
            _11883 = _8393.xy;
            _11859 = _8572;
        }
        else
        {
            float4 _8888 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _11740) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _8890 = _8888.x;
            float3 _8925 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11768.y * 0.5) + 0.5)) * _255._m8.w;
            _11895 = _8925;
            _11883 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_8890 * _8890, exp2((-9.27999973297119140625) * _11810)) * _8890) + _8888.y)) + _8888.zw;
            _11859 = mix(mix(_255._m9.xyz, _255._m8.xyz, float3((reflect(-_3294, _11805).y * 0.5) + 0.5)) * _255._m8.w, _8925, float3(_11740));
        }
        bool _3788;
        if (_3340)
        {
            _3788 = _255._m33.z > 0.5;
        }
        else
        {
            _3788 = _3340;
        }
        float3 _11904;
        if (_3788)
        {
            float3 _11880;
            do
            {
                float _9004 = ((_255._m32.x * (1.0 - smoothstep(_255._m33.x * 0.5, _255._m33.x, abs(dot(_255._m31.xyz, in.m_2573) - _255._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3305, _255._m31.xyz))) * (1.0 - smoothstep(_255._m32.y * 0.5, _255._m32.y, _11740));
                if (_9004 <= 0.0)
                {
                    _11880 = _11859;
                    break;
                }
                float4 _9029 = _255._m30 * float4(in.m_2573 + ((_11768 - (_255._m31.xyz * dot(_11768, _255._m31.xyz))) * _255._m32.w), 1.0);
                float2 _9042 = ((float2(_9029.x, -_9029.y) / float2(_9029.w)) * 0.5) + float2(0.5);
                float _9046 = _255._m32.z * _11740;
                float3 _11878;
                float _11879;
                _11879 = 0.0;
                _11878 = float3(0.0);
                for (int _11877 = 0; _11877 < 12; )
                {
                    float _9053 = float(_11877);
                    float _9061 = _9053 * 2.3999631404876708984375;
                    float2 _9073 = _9042 + (float2(cos(_9061) * _255._m33.y, sin(_9061)) * (sqrt((_9053 + 0.5) * 0.083333335816860198974609375) * _9046));
                    float2 _9078 = fast::min(_9073, float2(1.0) - _9073);
                    float _9084 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9078.x, _9078.y));
                    float4 _9092 = _2887.sample(_1529, fast::clamp(_9073, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9094 = _9092.xyz;
                    _11879 += (_9092.w * _9084);
                    _11878 += ((_9094 / (float3(1.0) - fast::min(_9094, float3(0.99500000476837158203125)))) * _9084);
                    _11877++;
                    continue;
                }
                _11880 = mix(_11859, (_11878 * float3(0.083333335816860198974609375)) + (_11859 * (1.0 - (_11879 * 0.083333335816860198974609375))), float3(_9004));
                break;
            } while(false);
            _11904 = _11880;
        }
        else
        {
            _11904 = _11859;
        }
        float3 _3808 = (_3600 * _11883.x) + float3(_11883.y);
        float3 _3824 = _11937 + (((((float3(1.0) - _3808) * _3594) * _11895) + (_3808 * _11904)) * _11923);
        float3 _12114;
        if (_255._m13.w > 0.5)
        {
            float2 _9158 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _9186 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _9158.y) * _255._m13.x) + _9158.x);
            uint _9188 = _9186 >> uint(2);
            uint _9190 = _9186 & 3u;
            uint _9194 = _2702._m0[_9188][_9190] & 65535u;
            uint _9196 = _2702._m0[_9188][_9190] >> uint(16);
            float3 _12059;
            _12059 = _3824;
            float3 _3924;
            spvUnsafeArray<float2, 3> _9753;
            spvUnsafeArray<float2, 3> _9754;
            spvUnsafeArray<float2, 3> _10109;
            spvUnsafeArray<float2, 3> _10110;
            for (uint _11940 = _9194; _11940 < (_9194 + _9196); _12059 = _3924, _11940++)
            {
                uint _9202 = _11940 / 3u;
                uint _9215 = (_2723._m0[_9202 >> uint(2)][_9202 & 3u] >> ((_11940 - (_9202 * 3u)) * 10u)) & 1023u;
                float3 _9232 = _2566._m0[_9215].xyz - in.m_2573;
                float _9235 = dot(_9232, _9232);
                float _9239 = _9235 * _2566._m0[_9215].w;
                float _9244 = fast::clamp(1.0 - (_9239 * _9239), 0.0, 1.0);
                float3 _9249 = _9232 * rsqrt(fast::max(_9235, 9.9999999392252902907785028219223e-09));
                float _9267 = fast::clamp((dot(-_9249, _2608._m0[_9215].xyz) * _2600._m0[_9215].w) + _2608._m0[_9215].w, 0.0, 1.0);
                float3 _9280 = _2600._m0[_9215].xyz * ((((_9244 * _9244) * _9267) * _9267) / fast::max(_9235, 9.9999997473787516355514526367188e-05));
                float3 _12057;
                if (_3310)
                {
                    float _11977;
                    do
                    {
                        uint _9318 = uint(_255._m21.z);
                        if (_9215 < _9318)
                        {
                            float _9340 = _255._m26[_9215].z * fast::max((_255._m15[_9215] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _9364 = _255._m15[_9215] * float4((in.m_2573 + (_3305 * (_9340 * _255._m25.x))) + (_9249 * (_9340 * _255._m25.y)), 1.0);
                            float _9366 = _9364.w;
                            if (_9366 <= 0.0)
                            {
                                _11977 = 1.0;
                                break;
                            }
                            float3 _9375 = _9364.xyz / float3(_9366);
                            float _9377 = _9375.x;
                            bool _9378 = _9377 < 0.0;
                            bool _9385;
                            if (!_9378)
                            {
                                _9385 = _9377 > 1.0;
                            }
                            else
                            {
                                _9385 = _9378;
                            }
                            bool _9392;
                            if (!_9385)
                            {
                                _9392 = _9375.y < 0.0;
                            }
                            else
                            {
                                _9392 = _9385;
                            }
                            bool _9399;
                            if (!_9392)
                            {
                                _9399 = _9375.y > 1.0;
                            }
                            else
                            {
                                _9399 = _9392;
                            }
                            bool _9406;
                            if (!_9399)
                            {
                                _9406 = _9375.z > 1.0;
                            }
                            else
                            {
                                _9406 = _9399;
                            }
                            if (_9406)
                            {
                                _11977 = 1.0;
                                break;
                            }
                            float _9412 = _9375.z;
                            float2 _9585 = _255._m26[_9215].xy + (_9375.xy * _255._m23.zw);
                            float2 _9598 = _255._m22.xy * 0.5;
                            float4 _9611 = float4(_255._m26[_9215].xy + _9598, (_255._m26[_9215].xy + _255._m23.zw) - _9598);
                            float _11975;
                            do
                            {
                                int _9628 = int(_255._m25.z);
                                if (_9628 > 0)
                                {
                                    float2 _9662 = _255._m22.xy * _255._m25.w;
                                    float _9664 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9672 = 1.0 / float(_9628);
                                    float _11973;
                                    float _11974;
                                    float2 _11976;
                                    _11976 = float2(cos(_9664), sin(_9664));
                                    _11974 = 0.0;
                                    _11973 = 0.0;
                                    for (int _11972 = 0; _11972 < _9628; )
                                    {
                                        float _9683 = (float(_11972) + 0.5) * _9672;
                                        float2 _9687 = _11976 * sqrt(_9683);
                                        float _9690 = 1.0 - (0.5 * _9683);
                                        _11976 = float2((_11976.x * (-0.7373688220977783203125)) - (_11976.y * 0.675490319728851318359375), (_11976.x * 0.675490319728851318359375) + (_11976.y * (-0.7373688220977783203125)));
                                        _11974 += _9690;
                                        _11973 += (_9690 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9585 + (_9687 * _9662), _9611.xy, _9611.zw), _9412).xy, _9412));
                                        _11972++;
                                        continue;
                                    }
                                    _11975 = _11973 / _11974;
                                    break;
                                }
                                float _11971;
                                do
                                {
                                    int _9769 = int(_255._m22.z);
                                    if (_9769 <= 0)
                                    {
                                        float2 _9779 = fast::clamp(_9585, _9611.xy, _9611.zw);
                                        _11971 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_9779, _9412).xy, _9412);
                                        break;
                                    }
                                    float2 _9792 = (_9585 / _255._m22.xy) + float2(0.5);
                                    float2 _9793 = floor(_9792);
                                    float2 _9798 = _9792 - _9793;
                                    float2 _9801 = _9793 - float2(0.5);
                                    bool _9805 = _9769 == 1;
                                    if (_9805)
                                    {
                                        float2 _9808 = _9798 * 2.0;
                                        _9753[0] = float2(3.0) - _9808;
                                        _9753[1] = float2(1.0) + _9808;
                                        _9754[0] = ((float2(2.0) - _9798) / _9753[0]) - float2(1.0);
                                        _9754[1] = (_9798 / _9753[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9835 = _9798 * 3.0;
                                        _9753[0] = float2(4.0) - _9835;
                                        _9753[1] = float2(7.0);
                                        _9753[2] = float2(1.0) + _9835;
                                        _9754[0] = ((float2(3.0) - (_9798 * 2.0)) / _9753[0]) - float2(2.0);
                                        _9754[1] = (float2(3.0) + _9798) / _9753[1];
                                        _9754[2] = (_9798 / _9753[2]) + float2(2.0);
                                    }
                                    int _12506 = _9805 ? 2 : 3;
                                    int _11961;
                                    float _11964;
                                    _11964 = 0.0;
                                    _11961 = 0;
                                    float _11970;
                                    for (; _11961 < _12506; _11964 = _11970, _11961++)
                                    {
                                        _11970 = _11964;
                                        for (int _11967 = 0; _11967 < _12506; )
                                        {
                                            _11970 += ((_9753[_11967].x * _9753[_11961].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_9801 + float2(_9754[_11967].x, _9754[_11961].y)), _9611.xy, _9611.zw), _9412).xy, _9412));
                                            _11967++;
                                            continue;
                                        }
                                    }
                                    _11971 = _11964 * (_9805 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11975 = _11971;
                                break;
                            } while(false);
                            _11977 = _11975;
                            break;
                        }
                        uint _9424 = _9215 - _9318;
                        if (_9424 >= uint(_255._m21.w))
                        {
                            _11977 = 1.0;
                            break;
                        }
                        float _9445 = _255._m27[_9424].w * length(in.m_2573 - _255._m27[_9424].xyz);
                        float3 _9463 = ((in.m_2573 + (_3305 * (_9445 * _255._m25.x))) + (_9249 * (_9445 * _255._m25.y))) - _255._m27[_9424].xyz;
                        float3 _9465 = abs(_9463);
                        float _9467 = _9465.x;
                        float _9469 = _9465.y;
                        bool _9470 = _9467 >= _9469;
                        bool _9478;
                        if (_9470)
                        {
                            _9478 = _9467 >= _9465.z;
                        }
                        else
                        {
                            _9478 = _9470;
                        }
                        float _11941;
                        int _11943;
                        if (_9478)
                        {
                            _11943 = (_9463.x > 0.0) ? 0 : 1;
                            _11941 = _9467;
                        }
                        else
                        {
                            float _9490 = _9465.z;
                            bool _9491 = _9469 >= _9490;
                            int _11944;
                            if (_9491)
                            {
                                _11944 = (_9463.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11944 = (_9463.z > 0.0) ? 4 : 5;
                            }
                            _11943 = _11944;
                            _11941 = _9491 ? _9469 : _9490;
                        }
                        if (_11941 <= 0.0)
                        {
                            _11977 = 1.0;
                            break;
                        }
                        float2 _9528 = float2(dot(_9463, _1167[_11943]), dot(_9463, _1176[_11943])) / float2(_11941 * _255._m24.z);
                        float _9535 = _255._m28[_9424].z + (_255._m28[_9424].w / _11941);
                        if (_9535 > 1.0)
                        {
                            _11977 = 1.0;
                            break;
                        }
                        float2 _9553 = _255._m28[_9424].xy + (float2(float(spvSMod(_11943, 3)), float(_11943 / 3)) * _255._m24.xy);
                        float2 _9941 = _9553 + (float2(0.5 + (0.5 * _9528.x), 0.5 - (0.5 * _9528.y)) * _255._m24.xy);
                        float2 _9954 = _255._m22.xy * 0.5;
                        float4 _9967 = float4(_9553 + _9954, (_9553 + _255._m24.xy) - _9954);
                        float _11959;
                        do
                        {
                            int _9984 = int(_255._m25.z);
                            if (_9984 > 0)
                            {
                                float2 _10018 = _255._m22.xy * _255._m25.w;
                                float _10020 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10028 = 1.0 / float(_9984);
                                float _11957;
                                float _11958;
                                float2 _11960;
                                _11960 = float2(cos(_10020), sin(_10020));
                                _11958 = 0.0;
                                _11957 = 0.0;
                                for (int _11956 = 0; _11956 < _9984; )
                                {
                                    float _10039 = (float(_11956) + 0.5) * _10028;
                                    float2 _10043 = _11960 * sqrt(_10039);
                                    float _10046 = 1.0 - (0.5 * _10039);
                                    _11960 = float2((_11960.x * (-0.7373688220977783203125)) - (_11960.y * 0.675490319728851318359375), (_11960.x * 0.675490319728851318359375) + (_11960.y * (-0.7373688220977783203125)));
                                    _11958 += _10046;
                                    _11957 += (_10046 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9941 + (_10043 * _10018), _9967.xy, _9967.zw), _9535).xy, _9535));
                                    _11956++;
                                    continue;
                                }
                                _11959 = _11957 / _11958;
                                break;
                            }
                            float _11955;
                            do
                            {
                                int _10125 = int(_255._m22.z);
                                if (_10125 <= 0)
                                {
                                    _11955 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9941, _9967.xy, _9967.zw), _9535).xy, _9535);
                                    break;
                                }
                                float2 _10148 = (_9941 / _255._m22.xy) + float2(0.5);
                                float2 _10149 = floor(_10148);
                                float2 _10154 = _10148 - _10149;
                                float2 _10157 = _10149 - float2(0.5);
                                bool _10161 = _10125 == 1;
                                if (_10161)
                                {
                                    float2 _10164 = _10154 * 2.0;
                                    _10109[0] = float2(3.0) - _10164;
                                    _10109[1] = float2(1.0) + _10164;
                                    _10110[0] = ((float2(2.0) - _10154) / _10109[0]) - float2(1.0);
                                    _10110[1] = (_10154 / _10109[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10191 = _10154 * 3.0;
                                    _10109[0] = float2(4.0) - _10191;
                                    _10109[1] = float2(7.0);
                                    _10109[2] = float2(1.0) + _10191;
                                    _10110[0] = ((float2(3.0) - (_10154 * 2.0)) / _10109[0]) - float2(2.0);
                                    _10110[1] = (float2(3.0) + _10154) / _10109[1];
                                    _10110[2] = (_10154 / _10109[2]) + float2(2.0);
                                }
                                int _12509 = _10161 ? 2 : 3;
                                int _11945;
                                float _11948;
                                _11948 = 0.0;
                                _11945 = 0;
                                float _11954;
                                for (; _11945 < _12509; _11948 = _11954, _11945++)
                                {
                                    _11954 = _11948;
                                    for (int _11951 = 0; _11951 < _12509; )
                                    {
                                        _11954 += ((_10109[_11951].x * _10109[_11945].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_10157 + float2(_10110[_11951].x, _10110[_11945].y)), _9967.xy, _9967.zw), _9535).xy, _9535));
                                        _11951++;
                                        continue;
                                    }
                                }
                                _11955 = _11948 * (_10161 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11959 = _11955;
                            break;
                        } while(false);
                        _11977 = _11959;
                        break;
                    } while(false);
                    _12057 = _9280 * _11977;
                }
                else
                {
                    _12057 = _9280;
                }
                float3 _3876 = fast::normalize(_9249 + _3294);
                float _3881 = fast::clamp(dot(_11768, _9249), 0.0, 1.0);
                float _3886 = fast::clamp(dot(_11768, _3876), 0.0, 1.0);
                float3 _10296 = _3600 + (_8319 * powr(1.0 - fast::clamp(dot(_3294, _3876), 0.0, 1.0), 5.0));
                float _10310 = ((_3886 * _3886) * _8334) + 1.0;
                _3924 = _12059 + (((((float3(1.0) - _10296) * _3594) + ((_10296 * ((_8329 / ((3.1415927410125732421875 * _10310) * _10310)) * (0.5 / fast::max((_3881 * _8360) + (_11810 * sqrt(((_3881 * _3881) * _8356) + _8329)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3881) * _12057);
            }
            _12114 = _12059;
        }
        else
        {
            _12114 = _3824;
        }
        _12111 = _12114;
    }
    float4 _3941 = _3936.sample(_1529, _2954);
    float _3959 = -length(_3293);
    float _12160;
    if (_255._m9.w != 0.0)
    {
        float _3983 = _255._m9.w * (in.m_2573 - _255._m6.xyz).y;
        float _12157;
        if (abs(_3983) < 9.9999997473787516355514526367188e-05)
        {
            _12157 = 1.0 - (0.5 * _3983);
        }
        else
        {
            _12157 = (1.0 - exp(fast::min(-_3983, 60.0))) / _3983;
        }
        _12160 = 1.0 - exp((_3959 * (_255._m7.w * exp(fast::min((-_255._m9.w) * (_255._m6.y - _255._m6.w), 30.0)))) * _12157);
    }
    else
    {
        _12160 = 1.0 - exp(_3959 * _255._m7.w);
    }
    float3 _4034 = mix(mix(_12111, _11749, float3(_1879._m1.y)) + ((_1879._m5.xyz * _3941.xyz) * (float3(1.0) + in.m_3307.yzw)), _255._m7.xyz, float3(_12160));
    float3 _12161;
    if (_255._m33.w > 0.5)
    {
        _12161 = _4034 / (float3(1.0) + _4034);
    }
    else
    {
        _12161 = _4034;
    }
    out.m_4046 = float4(_12161, in.m_2973.w);
    float2 _12277;
    do
    {
        if (in.m_4056.w <= 0.0)
        {
            _12277 = float2(0.0);
            break;
        }
        _12277 = ((in.m_4056.xy / float2(in.m_4056.w)) - (in.m_4055.xy / float2(in.m_4055.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4054 = _12277;
    return out;
}

