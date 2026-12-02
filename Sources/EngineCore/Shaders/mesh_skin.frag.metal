// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d21968a5d3125906
// glsl-fnv1a64: 5f2e617ff78cfba5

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

struct _360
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

struct _2054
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

struct _2740
{
    float4 _m0[1024];
};

struct _2774
{
    float4 _m0[1024];
};

struct _2782
{
    float4 _m0[1024];
};

struct _2876
{
    uint4 _m0[1024];
};

struct _2897
{
    uint4 _m0[1024];
};

struct _2992
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _22835 = {};
constant float2 _22873 = {};
constant float4 _22888 = {};
constant float _25311 = {};

constant spvUnsafeArray<float3, 4> _1027 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1344 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1353 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1766 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3101 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6076 [[color(0)]];
    float2 m_6084 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2749 [[user(locn0)]];
    float3 m_2126 [[user(locn1)]];
    float2 m_4694 [[user(locn2)]];
    float4 m_5290 [[user(locn3)]];
    float3 m_2160 [[user(locn4)]];
    float4 m_5609 [[user(locn5)]];
    float4 m_6085 [[user(locn6)]];
    float4 m_6086 [[user(locn7)]];
    float4 m_2131 [[user(locn8)]];
    float3 m_2268 [[user(locn11)]];
    float3 m_2270 [[user(locn12)]];
    float3 m_2272 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2054& _2056 [[buffer(2)]], constant _2740& _2742 [[buffer(3)]], constant _2774& _2776 [[buffer(4)]], constant _2782& _2784 [[buffer(5)]], constant _2876& _2878 [[buffer(6)]], constant _2897& _2899 [[buffer(7)]], constant _360& _362 [[buffer(15)]], constant _2992& _2994 [[buffer(16)]], texture2d<float> _382 [[texture(0)]], texture2d<float> _5281 [[texture(1)]], texture2d<float> _5675 [[texture(2)]], texture2d<float> _2525 [[texture(3)]], texture2d<float> _5372 [[texture(4)]], texture2d<float> _5942 [[texture(5)]], texture2d<float> _1704 [[texture(6)]], texture2d<float> _1810 [[texture(7)]], sampler _382Smplr [[sampler(0)]], sampler _1706 [[sampler(1)]], sampler _1812 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5271 = float2(dot(_2056._m2.xy, in.m_4694) + _2056._m2.z, dot(_2056._m3.xy, in.m_4694) + _2056._m3.z);
    bool _5275 = _2056._m7.x > 0.0;
    float4 _22804;
    float3 _22822;
    float3 _22842;
    float2 _22861;
    float4 _22880;
    float2 _22905;
    float4 _22925;
    float2 _22952;
    float4 _22974;
    if (_5275)
    {
        float3 _6233 = fast::normalize(transpose(float3x3(in.m_2268, in.m_2270, in.m_2272)) * fast::normalize(in.m_2126));
        float3 _6239 = fast::max(abs(_6233) - float3(0.5), float3(0.0));
        float3 _6242 = _6239 * _6239;
        float3 _6254 = _6242 / float3(fast::max((_6242.x + _6242.y) + _6242.z, 9.9999999392252902907785028219223e-09));
        float3 _6257 = in.m_2160 * _2056._m7.x;
        float3 _6259 = dfdx(in.m_2160);
        float3 _6261 = _6259 * _2056._m7.x;
        float3 _6263 = dfdy(in.m_2160);
        float3 _6265 = _6263 * _2056._m7.x;
        bool _6324 = (_2056._m7.y > 0.5) && (_2056._m7.y < 1.5);
        float2 _22792;
        if (_6324)
        {
            _22792 = _6257.yz;
        }
        else
        {
            _22792 = float2(_6257.z, -_6257.y);
        }
        float2 _6273 = _22792 + _2056._m7.zw;
        bool _6341 = _2056._m7.y > 1.5;
        float2 _22793;
        if (_6341)
        {
            _22793 = _6257.zx;
        }
        else
        {
            _22793 = _6257.xz;
        }
        float2 _6278 = _22793 + _2056._m7.zw;
        float2 _22794;
        if (_6324)
        {
            _22794 = _6257.yx;
        }
        else
        {
            _22794 = float2(_6257.x, -_6257.y);
        }
        float2 _6283 = _22794 + _2056._m7.zw;
        float2 _22795;
        if (_6324)
        {
            _22795 = _6261.yz;
        }
        else
        {
            _22795 = float2(_6261.z, -_6261.y);
        }
        float2 _22796;
        if (_6324)
        {
            _22796 = _6265.yz;
        }
        else
        {
            _22796 = float2(_6265.z, -_6265.y);
        }
        float4 _6294 = float4(_22795, _22796);
        float2 _22797;
        if (_6341)
        {
            _22797 = _6261.zx;
        }
        else
        {
            _22797 = _6261.xz;
        }
        float2 _22798;
        if (_6341)
        {
            _22798 = _6265.zx;
        }
        else
        {
            _22798 = _6265.xz;
        }
        float4 _6305 = float4(_22797, _22798);
        float2 _22799;
        if (_6324)
        {
            _22799 = _6261.yx;
        }
        else
        {
            _22799 = float2(_6261.x, -_6261.y);
        }
        float2 _22800;
        if (_6324)
        {
            _22800 = _6265.yx;
        }
        else
        {
            _22800 = float2(_6265.x, -_6265.y);
        }
        float4 _6316 = float4(_22799, _22800);
        float _6480 = _6254.x;
        float4 _22801;
        if (_6480 > 0.0)
        {
            _22801 = _5281.sample(_1706, _6273, gradient2d(_6294.xy, _6294.zw)) * _6480;
        }
        else
        {
            _22801 = float4(0.0);
        }
        float _6499 = _6254.y;
        float4 _22802;
        if (_6499 > 0.0)
        {
            _22802 = _22801 + (_5281.sample(_1706, _6278, gradient2d(_6305.xy, _6305.zw)) * _6499);
        }
        else
        {
            _22802 = _22801;
        }
        float _6518 = _6254.z;
        float4 _22803;
        if (_6518 > 0.0)
        {
            _22803 = _22802 + (_5281.sample(_1706, _6283, gradient2d(_6316.xy, _6316.zw)) * _6518);
        }
        else
        {
            _22803 = _22802;
        }
        _22974 = _6316;
        _22952 = _6283;
        _22925 = _6305;
        _22905 = _6278;
        _22880 = _6294;
        _22861 = _6273;
        _22842 = _6254;
        _22822 = _6233;
        _22804 = _22803;
    }
    else
    {
        _22974 = _22888;
        _22952 = _22873;
        _22925 = _22888;
        _22905 = _22873;
        _22880 = _22888;
        _22861 = _22873;
        _22842 = _22835;
        _22822 = _22835;
        _22804 = _5281.sample(_1706, _5271);
    }
    float3 _5299 = (in.m_5290.xyz * _2056._m0.xyz) * _22804.xyz;
    float3 _22807;
    if (_2056._m1.x > 0.5)
    {
        float2 _5320 = floor(in.m_2749.xz * float2(0.5));
        _22807 = _5299 * ((mod(abs(_5320.x + _5320.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22807 = _5299;
    }
    float3 _23117;
    float _23626;
    float2 _23691;
    if (_2056._m3.w > 0.5)
    {
        float3 _6595;
        float2 _6602;
        float _22805;
        do
        {
            float3 _6566 = float4(_2056._m2.w, _2056._m3.w, 0.0, 0.0).xyy;
            float3 _6569 = floor(_6566 * float3(1.52587890625e-05));
            float3 _6574 = _6566 - (_6569 * 65536.0);
            float3 _6577 = floor(_6574 * float3(0.00390625));
            float3 _6585 = _6574 - (_6577 * 256.0);
            _6595 = (float3(_6585.x, _6577.x, _6569.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6602 = float2(_6585.y, _6577.y) * float2(0.0039215688593685626983642578125);
            float _6605 = _6569.y - 128.0;
            float _6611 = floor(_6605 * 0.03125) * 0.3333333432674407958984375;
            float3 _6617 = fast::normalize(in.m_2126);
            float _6621 = dot(_6617, in.m_2131.xyz);
            float _6633 = (_6621 / fast::max(length(in.m_2131.xyz - (_6617 * _6621)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6633) < (-2.0))
            {
                _22805 = 0.0;
                break;
            }
            float3 _6641 = in.m_2160 * (4.0 * exp2(mod(_6605, 32.0) * 0.3333333432674407958984375));
            float3 _6685 = floor(_6641);
            float3 _6688 = _6641 - _6685;
            float3 _6696 = (_6688 * _6688) * (float3(3.0) - (_6688 * 2.0));
            uint3 _6763 = uint3(int3(_6685));
            uint _6776 = (((_6763.x * 1597334677u) ^ (_6763.y * 3812015801u)) ^ (_6763.z * 2798796415u)) * 1597334677u;
            uint3 _6791 = uint3(int3(_6685 + float3(1.0, 0.0, 0.0)));
            uint _6804 = (((_6791.x * 1597334677u) ^ (_6791.y * 3812015801u)) ^ (_6791.z * 2798796415u)) * 1597334677u;
            float _6705 = _6696.x;
            uint3 _6819 = uint3(int3(_6685 + float3(0.0, 1.0, 0.0)));
            uint _6832 = (((_6819.x * 1597334677u) ^ (_6819.y * 3812015801u)) ^ (_6819.z * 2798796415u)) * 1597334677u;
            uint3 _6847 = uint3(int3(_6685 + float3(1.0, 1.0, 0.0)));
            uint _6860 = (((_6847.x * 1597334677u) ^ (_6847.y * 3812015801u)) ^ (_6847.z * 2798796415u)) * 1597334677u;
            float _6721 = _6696.y;
            uint3 _6875 = uint3(int3(_6685 + float3(0.0, 0.0, 1.0)));
            uint _6888 = (((_6875.x * 1597334677u) ^ (_6875.y * 3812015801u)) ^ (_6875.z * 2798796415u)) * 1597334677u;
            uint3 _6903 = uint3(int3(_6685 + float3(1.0, 0.0, 1.0)));
            uint _6916 = (((_6903.x * 1597334677u) ^ (_6903.y * 3812015801u)) ^ (_6903.z * 2798796415u)) * 1597334677u;
            uint3 _6931 = uint3(int3(_6685 + float3(0.0, 1.0, 1.0)));
            uint _6944 = (((_6931.x * 1597334677u) ^ (_6931.y * 3812015801u)) ^ (_6931.z * 2798796415u)) * 1597334677u;
            uint3 _6959 = uint3(int3(_6685 + float3(1.0)));
            uint _6972 = (((_6959.x * 1597334677u) ^ (_6959.y * 3812015801u)) ^ (_6959.z * 2798796415u)) * 1597334677u;
            float3 _6647 = (_6641 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6998 = floor(_6647);
            float3 _7001 = _6647 - _6998;
            float3 _7009 = (_7001 * _7001) * (float3(3.0) - (_7001 * 2.0));
            uint3 _7076 = uint3(int3(_6998));
            uint _7089 = (((_7076.x * 1597334677u) ^ (_7076.y * 3812015801u)) ^ (_7076.z * 2798796415u)) * 1597334677u;
            uint3 _7104 = uint3(int3(_6998 + float3(1.0, 0.0, 0.0)));
            uint _7117 = (((_7104.x * 1597334677u) ^ (_7104.y * 3812015801u)) ^ (_7104.z * 2798796415u)) * 1597334677u;
            float _7018 = _7009.x;
            uint3 _7132 = uint3(int3(_6998 + float3(0.0, 1.0, 0.0)));
            uint _7145 = (((_7132.x * 1597334677u) ^ (_7132.y * 3812015801u)) ^ (_7132.z * 2798796415u)) * 1597334677u;
            uint3 _7160 = uint3(int3(_6998 + float3(1.0, 1.0, 0.0)));
            uint _7173 = (((_7160.x * 1597334677u) ^ (_7160.y * 3812015801u)) ^ (_7160.z * 2798796415u)) * 1597334677u;
            float _7034 = _7009.y;
            uint3 _7188 = uint3(int3(_6998 + float3(0.0, 0.0, 1.0)));
            uint _7201 = (((_7188.x * 1597334677u) ^ (_7188.y * 3812015801u)) ^ (_7188.z * 2798796415u)) * 1597334677u;
            uint3 _7216 = uint3(int3(_6998 + float3(1.0, 0.0, 1.0)));
            uint _7229 = (((_7216.x * 1597334677u) ^ (_7216.y * 3812015801u)) ^ (_7216.z * 2798796415u)) * 1597334677u;
            uint3 _7244 = uint3(int3(_6998 + float3(0.0, 1.0, 1.0)));
            uint _7257 = (((_7244.x * 1597334677u) ^ (_7244.y * 3812015801u)) ^ (_7244.z * 2798796415u)) * 1597334677u;
            uint3 _7272 = uint3(int3(_6998 + float3(1.0)));
            uint _7285 = (((_7272.x * 1597334677u) ^ (_7272.y * 3812015801u)) ^ (_7272.z * 2798796415u)) * 1597334677u;
            float _6652 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6611);
            float _6656 = ((mix(mix(mix(float((_6776 ^ (_6776 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6804 ^ (_6804 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6705), mix(float((_6832 ^ (_6832 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6860 ^ (_6860 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6705), _6721), mix(mix(float((_6888 ^ (_6888 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6916 ^ (_6916 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6705), mix(float((_6944 ^ (_6944 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6972 ^ (_6972 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6705), _6721), _6696.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7089 ^ (_7089 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7117 ^ (_7117 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7018), mix(float((_7145 ^ (_7145 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7173 ^ (_7173 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7018), _7034), mix(mix(float((_7201 ^ (_7201 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7229 ^ (_7229 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7018), mix(float((_7257 ^ (_7257 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7285 ^ (_7285 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7018), _7034), _7009.z) * 0.3499999940395355224609375)) - 0.5;
            _22805 = smoothstep(-_6652, _6652, (_6633 + (-24.450000762939453125)) + (_6656 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6611)));
            break;
        } while(false);
        _23691 = _6602;
        _23626 = _22805;
        _23117 = mix(_22807, (in.m_5290.xyz * _6595) * mix(float3(1.0), _22804.xyz * 2.0, float3(0.5)), float3(_22805));
    }
    else
    {
        _23691 = float2(0.0);
        _23626 = 0.0;
        _23117 = _22807;
    }
    float3 _5362 = fast::normalize(in.m_2126);
    bool _5366 = _2056._m6.w < (-0.5);
    float3 _22811;
    float3 _22819;
    float4 _23518;
    if (_5366)
    {
        float4 _5377 = _5372.sample(_1706, in.m_4694);
        float3 _5387 = in.m_2131.xyz - (_5362 * dot(_5362, in.m_2131.xyz));
        float3 _22810;
        if (dot(_5387, _5387) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5395 = fast::normalize(_5387);
            _22810 = fast::normalize(((_5395 * ((_5377.x * 2.0) - 1.0)) + ((cross(_5362, _5395) * ((in.m_2131.w < 0.0) ? (-1.0) : 1.0)) * ((_5377.y * 2.0) - 1.0))) + (_5362 * ((_5377.z * 2.0) - 1.0)));
        }
        else
        {
            _22810 = _5362;
        }
        float3 _22837;
        if (_5275)
        {
            _22837 = fast::normalize(transpose(float3x3(in.m_2268, in.m_2270, in.m_2272)) * _22810);
        }
        else
        {
            _22837 = _22822;
        }
        _23518 = _5377;
        _22819 = _22837;
        _22811 = _22810;
    }
    else
    {
        _23518 = float4(0.5, 0.5, 1.0, 1.0);
        _22819 = _22822;
        _22811 = _5362;
    }
    bool _5451 = _2056._m6.y > 0.5;
    float3 _22997;
    if (_5451 && _5275)
    {
        bool _7332 = (_2056._m7.y > 0.5) && (_2056._m7.y < 1.5);
        float3 _7335 = sign(_22819 + float3(9.9999999747524270787835121154785e-07));
        float3 _22943;
        if (_22842.x > 0.0)
        {
            bool3 _7341 = bool3(_7332);
            float3 _7342 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7341);
            float3 _7345 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7341);
            float3 _7350 = float3(_7335.x, 0.0, 0.0);
            float4 _7463 = _2525.sample(_1706, _22861, gradient2d(_22880.xy, _22880.zw));
            float3 _22893;
            if (_2056._m6.z > 0.5)
            {
                float2 _22892;
                if (_2056._m6.z > 1.5)
                {
                    _22892 = _7463.xw;
                }
                else
                {
                    _22892 = _7463.xy;
                }
                float2 _7525 = (_22892 * 2.0) - float2(1.0);
                _22893 = float3(_7525, sqrt(fast::clamp(1.0 - dot(_7525, _7525), 0.0, 1.0)));
            }
            else
            {
                _22893 = (_7463.xyz * 2.0) - float3(1.0);
            }
            float2 _7547 = _22893.xy * _2056._m4.z;
            float3 _22014 = _22893;
            _22014.x = _7547.x;
            _22014.y = _7547.y;
            float3 _7475 = float3(dot(_22819, _7342), dot(_22819, _7345), dot(_22819, _7350)) + float3(0.0, 0.0, 1.0);
            float3 _7477 = _22014 * float3(-1.0, -1.0, 1.0);
            float3 _7488 = ((_7475 * dot(_7475, _7477)) / float3(_7475.z)) - _7477;
            _22943 = (((_7342 * _7488.x) + (_7345 * _7488.y)) + (_7350 * _7488.z)) * _22842.x;
        }
        else
        {
            _22943 = float3(0.0);
        }
        float3 _22992;
        if (_22842.y > 0.0)
        {
            bool3 _7366 = bool3(_2056._m7.y > 1.5);
            float3 _7367 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7366);
            float3 _7371 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7366);
            float3 _7376 = float3(0.0, _7335.y, 0.0);
            float4 _7568 = _2525.sample(_1706, _22905, gradient2d(_22925.xy, _22925.zw));
            float3 _22937;
            if (_2056._m6.z > 0.5)
            {
                float2 _22936;
                if (_2056._m6.z > 1.5)
                {
                    _22936 = _7568.xw;
                }
                else
                {
                    _22936 = _7568.xy;
                }
                float2 _7630 = (_22936 * 2.0) - float2(1.0);
                _22937 = float3(_7630, sqrt(fast::clamp(1.0 - dot(_7630, _7630), 0.0, 1.0)));
            }
            else
            {
                _22937 = (_7568.xyz * 2.0) - float3(1.0);
            }
            float2 _7652 = _22937.xy * _2056._m4.z;
            float3 _22025 = _22937;
            _22025.x = _7652.x;
            _22025.y = _7652.y;
            float3 _7580 = float3(dot(_22819, _7367), dot(_22819, _7371), dot(_22819, _7376)) + float3(0.0, 0.0, 1.0);
            float3 _7582 = _22025 * float3(-1.0, -1.0, 1.0);
            float3 _7593 = ((_7580 * dot(_7580, _7582)) / float3(_7580.z)) - _7582;
            _22992 = _22943 + ((((_7367 * _7593.x) + (_7371 * _7593.y)) + (_7376 * _7593.z)) * _22842.y);
        }
        else
        {
            _22992 = _22943;
        }
        float3 _22993;
        if (_22842.z > 0.0)
        {
            bool3 _7391 = bool3(_7332);
            float3 _7392 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7391);
            float3 _7395 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7391);
            float3 _7400 = float3(0.0, 0.0, _7335.z);
            float4 _7673 = _2525.sample(_1706, _22952, gradient2d(_22974.xy, _22974.zw));
            float3 _22986;
            if (_2056._m6.z > 0.5)
            {
                float2 _22985;
                if (_2056._m6.z > 1.5)
                {
                    _22985 = _7673.xw;
                }
                else
                {
                    _22985 = _7673.xy;
                }
                float2 _7735 = (_22985 * 2.0) - float2(1.0);
                _22986 = float3(_7735, sqrt(fast::clamp(1.0 - dot(_7735, _7735), 0.0, 1.0)));
            }
            else
            {
                _22986 = (_7673.xyz * 2.0) - float3(1.0);
            }
            float2 _7757 = _22986.xy * _2056._m4.z;
            float3 _22036 = _22986;
            _22036.x = _7757.x;
            _22036.y = _7757.y;
            float3 _7685 = float3(dot(_22819, _7392), dot(_22819, _7395), dot(_22819, _7400)) + float3(0.0, 0.0, 1.0);
            float3 _7687 = _22036 * float3(-1.0, -1.0, 1.0);
            float3 _7698 = ((_7685 * dot(_7685, _7687)) / float3(_7685.z)) - _7687;
            _22993 = _22992 + ((((_7392 * _7698.x) + (_7395 * _7698.y)) + (_7400 * _7698.z)) * _22842.z);
        }
        else
        {
            _22993 = _22992;
        }
        float3 _7421 = cross(in.m_2268, in.m_2270);
        _22997 = fast::normalize((float3x3(cross(in.m_2270, in.m_2272), cross(in.m_2272, in.m_2268), _7421) * _22993) * ((dot(_7421, in.m_2272) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22998;
        if (_5451)
        {
            float3 _5472 = in.m_2131.xyz - (_22811 * dot(_22811, in.m_2131.xyz));
            float3 _22999;
            if (dot(_5472, _5472) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5480 = fast::normalize(_5472);
                float4 _5495 = _2525.sample(_1706, _5271);
                float3 _22814;
                if (_2056._m6.z > 0.5)
                {
                    float2 _22813;
                    if (_2056._m6.z > 1.5)
                    {
                        _22813 = _5495.xw;
                    }
                    else
                    {
                        _22813 = _5495.xy;
                    }
                    float2 _5516 = (_22813 * 2.0) - float2(1.0);
                    _22814 = float3(_5516, sqrt(fast::clamp(1.0 - dot(_5516, _5516), 0.0, 1.0)));
                }
                else
                {
                    _22814 = (_5495.xyz * 2.0) - float3(1.0);
                }
                float2 _5538 = _22814.xy * _2056._m4.z;
                _22999 = fast::normalize(((_5480 * _5538.x) + ((cross(_22811, _5480) * ((in.m_2131.w < 0.0) ? (-1.0) : 1.0)) * _5538.y)) + (_22811 * _22814.z));
            }
            else
            {
                _22999 = _22811;
            }
            _22998 = _22999;
        }
        else
        {
            _22998 = _22811;
        }
        _22997 = _22998;
    }
    bool _5561 = _2056._m5.w > 0.5;
    float _22994;
    if (_5561)
    {
        _22994 = fast::clamp(_2056._m1.z, 0.0, 1.0);
    }
    else
    {
        _22994 = 0.0;
    }
    bool _5577;
    if (_5561)
    {
        _5577 = !gl_FrontFacing;
    }
    else
    {
        _5577 = _5561;
    }
    float3 _23766;
    if (_5577 && (_22994 <= 0.0))
    {
        _23766 = -_22997;
    }
    else
    {
        _23766 = _22997;
    }
    float3 _5589 = fast::normalize(_362._m4.xyz);
    float3 _5595 = _362._m6.xyz - in.m_2749;
    float3 _5596 = fast::normalize(_5595);
    float3 _5601 = fast::normalize(_5589 + _5596);
    float3 _5607 = _5362 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5612 = in.m_5609.x > 0.5;
    float3 _23748;
    float _23811;
    if ((_362._m5.w > 0.5) && _5612)
    {
        float _23077;
        float3 _23078;
        do
        {
            int _7791 = int(_362._m21.x);
            float _7799 = dot(_362._m20.xyz, in.m_2749) + _362._m20.w;
            int _23000;
            _23000 = 0;
            for (;;)
            {
                bool _7805 = _23000 < (_7791 - 1);
                bool _7813;
                if (_7805)
                {
                    _7813 = _7799 > _362._m16[_23000];
                }
                else
                {
                    _7813 = _7805;
                }
                if (_7813)
                {
                    _23000++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7799 > _362._m16[_23000])
            {
                _23078 = float3(1.0);
                _23077 = 1.0;
                break;
            }
            float _7934;
            bool _7935;
            float _7831 = dot(_5607, _5589);
            float _7837 = sqrt(fast::max(1.0 - (_7831 * _7831), 0.0));
            float _23002;
            do
            {
                _7934 = _362._m25.z;
                _7935 = _7934 <= 0.0;
                if (_7935)
                {
                    _23002 = _362._m22.z;
                    break;
                }
                _23002 = fast::max(_362._m25.w * (length(float3(_362._m14[_23000][0].x, _362._m14[_23000][1].x, _362._m14[_23000][2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                break;
            } while(false);
            float _23020;
            do
            {
                float4 _7992 = _362._m14[_23000] * float4(in.m_2749 + (_5607 * (_362._m18[_23000] * (1.0 + (_23002 * _7837)))), 1.0);
                float _7995 = _7992.x;
                bool _7996 = _7995 < 0.0;
                bool _8003;
                if (!_7996)
                {
                    _8003 = _7995 > 1.0;
                }
                else
                {
                    _8003 = _7996;
                }
                bool _8010;
                if (!_8003)
                {
                    _8010 = _7992.y < 0.0;
                }
                else
                {
                    _8010 = _8003;
                }
                bool _8017;
                if (!_8010)
                {
                    _8017 = _7992.y > 1.0;
                }
                else
                {
                    _8017 = _8010;
                }
                if (_8017)
                {
                    _23020 = 1.0;
                    break;
                }
                float2 _8030 = float2(float(_23000 & 1), float(_23000 >> 1)) * _362._m23.xy;
                float _8037 = fast::min(_7992.z, 1.0) - _362._m19[_23000];
                float2 _8060 = _8030 + (_7992.xy * _362._m23.xy);
                float2 _8073 = _362._m22.xy * 0.5;
                float4 _8086 = float4(_8030 + _8073, (_8030 + _362._m23.xy) - _8073);
                float _23018;
                do
                {
                    int _8103 = int(_7934);
                    if (_8103 > 0)
                    {
                        float2 _8137 = _362._m22.xy * _23002;
                        float _8139 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8147 = 1.0 / float(_8103);
                        float _23016;
                        float _23017;
                        float2 _23019;
                        _23019 = float2(cos(_8139), sin(_8139));
                        _23017 = 0.0;
                        _23016 = 0.0;
                        for (int _23015 = 0; _23015 < _8103; )
                        {
                            float _8158 = (float(_23015) + 0.5) * _8147;
                            float _8165 = 1.0 - (0.5 * _8158);
                            float2 _8175 = fast::clamp(_8060 + ((_23019 * sqrt(_8158)) * _8137), _8086.xy, _8086.zw);
                            _23019 = float2((_23019.x * (-0.7373688220977783203125)) - (_23019.y * 0.675490319728851318359375), (_23019.x * 0.675490319728851318359375) + (_23019.y * (-0.7373688220977783203125)));
                            _23017 += _8165;
                            _23016 += (_8165 * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8175, _8037).xy, _8037));
                            _23015++;
                            continue;
                        }
                        _23018 = _23016 / _23017;
                        break;
                    }
                    float _23014;
                    do
                    {
                        int _8244 = int(_362._m22.z);
                        if (_8244 <= 0)
                        {
                            _23014 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_8060, _8086.xy, _8086.zw), _8037).xy, _8037);
                            break;
                        }
                        float2 _8267 = (_8060 / _362._m22.xy) + float2(0.5);
                        float2 _8268 = floor(_8267);
                        float2 _8273 = _8267 - _8268;
                        float2 _8276 = _8268 - float2(0.5);
                        bool _8280 = _8244 == 1;
                        spvUnsafeArray<float2, 3> _8228;
                        spvUnsafeArray<float2, 3> _8229;
                        if (_8280)
                        {
                            float2 _8283 = _8273 * 2.0;
                            _8228[0] = float2(3.0) - _8283;
                            _8228[1] = float2(1.0) + _8283;
                            _8229[0] = ((float2(2.0) - _8273) / _8228[0]) - float2(1.0);
                            _8229[1] = (_8273 / _8228[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8310 = _8273 * 3.0;
                            _8228[0] = float2(4.0) - _8310;
                            _8228[1] = float2(7.0);
                            _8228[2] = float2(1.0) + _8310;
                            _8229[0] = ((float2(3.0) - (_8273 * 2.0)) / _8228[0]) - float2(2.0);
                            _8229[1] = (float2(3.0) + _8273) / _8228[1];
                            _8229[2] = (_8273 / _8228[2]) + float2(2.0);
                        }
                        int _25322 = _8280 ? 2 : 3;
                        int _23004;
                        float _23007;
                        _23007 = 0.0;
                        _23004 = 0;
                        float _23013;
                        for (; _23004 < _25322; _23007 = _23013, _23004++)
                        {
                            _23013 = _23007;
                            for (int _23010 = 0; _23010 < _25322; )
                            {
                                float2 _8372 = fast::clamp(_362._m22.xy * (_8276 + float2(_8229[_23010].x, _8229[_23004].y)), _8086.xy, _8086.zw);
                                _23013 += ((_8228[_23010].x * _8228[_23004].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8372, _8037).xy, _8037));
                                _23010++;
                                continue;
                            }
                        }
                        _23014 = _23007 * (_8280 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _23018 = _23014;
                    break;
                } while(false);
                _23020 = _23018;
                break;
            } while(false);
            float3 _23072;
            float _23075;
            if (_7799 > _362._m17[_23000])
            {
                float _7873 = (_7799 - _362._m17[_23000]) / (_362._m16[_23000] - _362._m17[_23000]);
                int _7875 = _23000 + 1;
                float3 _23073;
                float _23076;
                if (_7875 < _7791)
                {
                    float _23031;
                    do
                    {
                        if (_7935)
                        {
                            _23031 = _362._m22.z;
                            break;
                        }
                        _23031 = fast::max(_362._m25.w * (length(float3(_362._m14[_7875][0].x, _362._m14[_7875][1].x, _362._m14[_7875][2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                        break;
                    } while(false);
                    float _23050;
                    do
                    {
                        float4 _8471 = _362._m14[_7875] * float4(in.m_2749 + (_5607 * (_362._m18[_7875] * (1.0 + (_23031 * _7837)))), 1.0);
                        float _8474 = _8471.x;
                        bool _8475 = _8474 < 0.0;
                        bool _8482;
                        if (!_8475)
                        {
                            _8482 = _8474 > 1.0;
                        }
                        else
                        {
                            _8482 = _8475;
                        }
                        bool _8489;
                        if (!_8482)
                        {
                            _8489 = _8471.y < 0.0;
                        }
                        else
                        {
                            _8489 = _8482;
                        }
                        bool _8496;
                        if (!_8489)
                        {
                            _8496 = _8471.y > 1.0;
                        }
                        else
                        {
                            _8496 = _8489;
                        }
                        if (_8496)
                        {
                            _23050 = 1.0;
                            break;
                        }
                        float2 _8509 = float2(float(_7875 & 1), float(_7875 >> 1)) * _362._m23.xy;
                        float _8516 = fast::min(_8471.z, 1.0) - _362._m19[_7875];
                        float2 _8539 = _8509 + (_8471.xy * _362._m23.xy);
                        float2 _8552 = _362._m22.xy * 0.5;
                        float4 _8565 = float4(_8509 + _8552, (_8509 + _362._m23.xy) - _8552);
                        float _23048;
                        do
                        {
                            int _8582 = int(_7934);
                            if (_8582 > 0)
                            {
                                float2 _8616 = _362._m22.xy * _23031;
                                float _8618 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8626 = 1.0 / float(_8582);
                                float _23046;
                                float _23047;
                                float2 _23049;
                                _23049 = float2(cos(_8618), sin(_8618));
                                _23047 = 0.0;
                                _23046 = 0.0;
                                for (int _23045 = 0; _23045 < _8582; )
                                {
                                    float _8637 = (float(_23045) + 0.5) * _8626;
                                    float _8644 = 1.0 - (0.5 * _8637);
                                    float2 _8654 = fast::clamp(_8539 + ((_23049 * sqrt(_8637)) * _8616), _8565.xy, _8565.zw);
                                    _23049 = float2((_23049.x * (-0.7373688220977783203125)) - (_23049.y * 0.675490319728851318359375), (_23049.x * 0.675490319728851318359375) + (_23049.y * (-0.7373688220977783203125)));
                                    _23047 += _8644;
                                    _23046 += (_8644 * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8654, _8516).xy, _8516));
                                    _23045++;
                                    continue;
                                }
                                _23048 = _23046 / _23047;
                                break;
                            }
                            float _23044;
                            do
                            {
                                int _8723 = int(_362._m22.z);
                                if (_8723 <= 0)
                                {
                                    _23044 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_8539, _8565.xy, _8565.zw), _8516).xy, _8516);
                                    break;
                                }
                                float2 _8746 = (_8539 / _362._m22.xy) + float2(0.5);
                                float2 _8747 = floor(_8746);
                                float2 _8752 = _8746 - _8747;
                                float2 _8755 = _8747 - float2(0.5);
                                bool _8759 = _8723 == 1;
                                spvUnsafeArray<float2, 3> _8707;
                                spvUnsafeArray<float2, 3> _8708;
                                if (_8759)
                                {
                                    float2 _8762 = _8752 * 2.0;
                                    _8707[0] = float2(3.0) - _8762;
                                    _8707[1] = float2(1.0) + _8762;
                                    _8708[0] = ((float2(2.0) - _8752) / _8707[0]) - float2(1.0);
                                    _8708[1] = (_8752 / _8707[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8789 = _8752 * 3.0;
                                    _8707[0] = float2(4.0) - _8789;
                                    _8707[1] = float2(7.0);
                                    _8707[2] = float2(1.0) + _8789;
                                    _8708[0] = ((float2(3.0) - (_8752 * 2.0)) / _8707[0]) - float2(2.0);
                                    _8708[1] = (float2(3.0) + _8752) / _8707[1];
                                    _8708[2] = (_8752 / _8707[2]) + float2(2.0);
                                }
                                int _25324 = _8759 ? 2 : 3;
                                int _23034;
                                float _23037;
                                _23037 = 0.0;
                                _23034 = 0;
                                float _23043;
                                for (; _23034 < _25324; _23037 = _23043, _23034++)
                                {
                                    _23043 = _23037;
                                    for (int _23040 = 0; _23040 < _25324; )
                                    {
                                        float2 _8851 = fast::clamp(_362._m22.xy * (_8755 + float2(_8708[_23040].x, _8708[_23034].y)), _8565.xy, _8565.zw);
                                        _23043 += ((_8707[_23040].x * _8707[_23034].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8851, _8516).xy, _8516));
                                        _23040++;
                                        continue;
                                    }
                                }
                                _23044 = _23037 * (_8759 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23048 = _23044;
                            break;
                        } while(false);
                        _23050 = _23048;
                        break;
                    } while(false);
                    _23076 = mix(_23020, _23050, _7873);
                    _23073 = mix(_1027[_23000], _1027[_7875], float3(_7873));
                }
                else
                {
                    _23076 = mix(_23020, 1.0, _7873);
                    _23073 = _1027[_23000];
                }
                _23075 = _23076;
                _23072 = _23073;
            }
            else
            {
                _23075 = _23020;
                _23072 = _1027[_23000];
            }
            _23078 = select(float3(1.0), _23072, bool3(_362._m22.w > 0.5));
            _23077 = _23075;
            break;
        } while(false);
        _23811 = _23077;
        _23748 = _23117 * _23078;
    }
    else
    {
        _23811 = 1.0;
        _23748 = _23117;
    }
    float3 _5638 = _362._m5.xyz * _362._m4.w;
    float _23465;
    if (_2056._m6.w > 0.5)
    {
        _23465 = 1.0;
    }
    else
    {
        float4 _23464;
        if (_5275)
        {
            float4 _23376;
            if (_22842.x > 0.0)
            {
                _23376 = _5372.sample(_1706, _22861, gradient2d(_22880.xy, _22880.zw)) * _22842.x;
            }
            else
            {
                _23376 = float4(0.0);
            }
            float4 _23462;
            if (_22842.y > 0.0)
            {
                _23462 = _23376 + (_5372.sample(_1706, _22905, gradient2d(_22925.xy, _22925.zw)) * _22842.y);
            }
            else
            {
                _23462 = _23376;
            }
            float4 _23463;
            if (_22842.z > 0.0)
            {
                _23463 = _23462 + (_5372.sample(_1706, _22952, gradient2d(_22974.xy, _22974.zw)) * _22842.z);
            }
            else
            {
                _23463 = _23462;
            }
            _23464 = _23463;
        }
        else
        {
            _23464 = _5372.sample(_1706, _5271);
        }
        _23465 = 1.0 + (_2056._m4.w * (_23464.x - 1.0));
    }
    float _23563;
    if (_5366)
    {
        float4 _23504;
        if (_5275)
        {
            float4 _23490;
            if (_22842.x > 0.0)
            {
                _23490 = _5675.sample(_1706, _22861, gradient2d(_22880.xy, _22880.zw)) * _22842.x;
            }
            else
            {
                _23490 = float4(0.0);
            }
            float4 _23502;
            if (_22842.y > 0.0)
            {
                _23502 = _23490 + (_5675.sample(_1706, _22905, gradient2d(_22925.xy, _22925.zw)) * _22842.y);
            }
            else
            {
                _23502 = _23490;
            }
            float4 _23503;
            if (_22842.z > 0.0)
            {
                _23503 = _23502 + (_5675.sample(_1706, _22952, gradient2d(_22974.xy, _22974.zw)) * _22842.z);
            }
            else
            {
                _23503 = _23502;
            }
            _23504 = _23503;
        }
        else
        {
            _23504 = _5675.sample(_1706, _5271);
        }
        _23563 = (1.0 + (_2056._m4.w * (_23504.x - 1.0))) * _23518.w;
    }
    else
    {
        _23563 = _23465;
    }
    float _5694 = abs(in.m_2131.w);
    float _23825;
    if (_5694 > 0.0)
    {
        _23825 = _23563 * fast::min(_5694, 1.0);
    }
    else
    {
        _23825 = _23563;
    }
    float3 _24534;
    float3 _24692;
    if (!_5561)
    {
        float _5711 = dot(_23766, _5589);
        float3 _24526;
        if (_362._m29.x > 0.5)
        {
            float _9062 = (_362._m29.z * _23766.x) - (_362._m29.w * _23766.z);
            float _9075 = (_362._m29.w * _23766.x) + (_362._m29.z * _23766.z);
            float _9093 = 1.09254801273345947265625 * _9062;
            spvUnsafeArray<float, 9> _21914 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23766.y, 0.48860299587249755859375 * _9075, 0.48860299587249755859375 * _9062, _9093 * _23766.y, (1.09254801273345947265625 * _23766.y) * _9075, 0.3153919875621795654296875 * (((3.0 * _9075) * _9075) - 1.0), _9093 * _9075, 0.546274006366729736328125 * ((_9062 * _9062) - (_23766.y * _23766.y)) });
            spvUnsafeArray<float, 9> _9007 = _21914;
            float3 _24525;
            _24525 = float3(0.0);
            for (int _24524 = 0; _24524 < 9; )
            {
                _24525 += (_1704.read(uint2((int2(496, 256) + int2(_24524, 0))), 0).xyz * _9007[_24524]);
                _24524++;
                continue;
            }
            _24526 = fast::max(_24525, float3(0.0)) * _362._m29.y;
        }
        else
        {
            _24526 = mix(_362._m9.xyz, _362._m8.xyz, float3((_23766.y * 0.5) + 0.5)) * _362._m8.w;
        }
        float3 _5761 = (_23748 * ((_24526 * _23825) + ((_5638 * fast::max(_5711, 0.0)) * _23811))) + ((_5638 * ((powr(fast::max(dot(_23766, _5601), 0.0), _2056._m1.w) * _2056._m1.z) * step(0.0, _5711))) * _23811);
        float3 _24535;
        if (_362._m13.w > 0.5)
        {
            float2 _9178 = fast::clamp(floor(gl_FragCoord.xy * _362._m12.xy), float2(0.0), _362._m13.xy - float2(1.0));
            uint _9206 = uint((((fast::clamp(floor((log2(fast::max(dot(_362._m11.xyz, in.m_2749) + _362._m11.w, 9.9999999747524270787835121154785e-07)) * _362._m12.z) + _362._m12.w), 0.0, _362._m13.z - 1.0) * _362._m13.y) + _9178.y) * _362._m13.x) + _9178.x);
            uint _9208 = _9206 >> uint(2);
            uint _9210 = _9206 & 3u;
            uint _9214 = _2878._m0[_9208][_9210] & 65535u;
            uint _9216 = _2878._m0[_9208][_9210] >> uint(16);
            float3 _24536;
            _24536 = _5761;
            float3 _5841;
            spvUnsafeArray<float2, 3> _9773;
            spvUnsafeArray<float2, 3> _9774;
            spvUnsafeArray<float2, 3> _10129;
            spvUnsafeArray<float2, 3> _10130;
            for (uint _24533 = _9214; _24533 < (_9214 + _9216); _24536 = _5841, _24533++)
            {
                uint _9222 = _24533 / 3u;
                uint _9235 = (_2899._m0[_9222 >> uint(2)][_9222 & 3u] >> ((_24533 - (_9222 * 3u)) * 10u)) & 1023u;
                float3 _9252 = _2742._m0[_9235].xyz - in.m_2749;
                float _9255 = dot(_9252, _9252);
                float _9259 = _9255 * _2742._m0[_9235].w;
                float _9264 = fast::clamp(1.0 - (_9259 * _9259), 0.0, 1.0);
                float3 _9269 = _9252 * rsqrt(fast::max(_9255, 9.9999999392252902907785028219223e-09));
                float _9287 = fast::clamp((dot(-_9269, _2784._m0[_9235].xyz) * _2776._m0[_9235].w) + _2784._m0[_9235].w, 0.0, 1.0);
                float3 _9300 = _2776._m0[_9235].xyz * ((((_9264 * _9264) * _9287) * _9287) / fast::max(_9255, 9.9999997473787516355514526367188e-05));
                float3 _25029;
                if (_5612)
                {
                    float _24963;
                    do
                    {
                        uint _9338 = uint(_362._m21.z);
                        if (_9235 < _9338)
                        {
                            float _9360 = _362._m26[_9235].z * fast::max((_362._m15[_9235] * float4(in.m_2749, 1.0)).w, 0.0);
                            float4 _9384 = _362._m15[_9235] * float4((in.m_2749 + (_5607 * (_9360 * _362._m25.x))) + (_9269 * (_9360 * _362._m25.y)), 1.0);
                            float _9386 = _9384.w;
                            if (_9386 <= 0.0)
                            {
                                _24963 = 1.0;
                                break;
                            }
                            float3 _9395 = _9384.xyz / float3(_9386);
                            float _9397 = _9395.x;
                            bool _9398 = _9397 < 0.0;
                            bool _9405;
                            if (!_9398)
                            {
                                _9405 = _9397 > 1.0;
                            }
                            else
                            {
                                _9405 = _9398;
                            }
                            bool _9412;
                            if (!_9405)
                            {
                                _9412 = _9395.y < 0.0;
                            }
                            else
                            {
                                _9412 = _9405;
                            }
                            bool _9419;
                            if (!_9412)
                            {
                                _9419 = _9395.y > 1.0;
                            }
                            else
                            {
                                _9419 = _9412;
                            }
                            bool _9426;
                            if (!_9419)
                            {
                                _9426 = _9395.z > 1.0;
                            }
                            else
                            {
                                _9426 = _9419;
                            }
                            if (_9426)
                            {
                                _24963 = 1.0;
                                break;
                            }
                            float _9432 = _9395.z;
                            float2 _9605 = _362._m26[_9235].xy + (_9395.xy * _362._m23.zw);
                            float2 _9618 = _362._m22.xy * 0.5;
                            float4 _9631 = float4(_362._m26[_9235].xy + _9618, (_362._m26[_9235].xy + _362._m23.zw) - _9618);
                            float _24961;
                            do
                            {
                                int _9648 = int(_362._m25.z);
                                if (_9648 > 0)
                                {
                                    float2 _9682 = _362._m22.xy * _362._m25.w;
                                    float _9684 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9692 = 1.0 / float(_9648);
                                    float _24959;
                                    float _24960;
                                    float2 _24962;
                                    _24962 = float2(cos(_9684), sin(_9684));
                                    _24960 = 0.0;
                                    _24959 = 0.0;
                                    for (int _24958 = 0; _24958 < _9648; )
                                    {
                                        float _9703 = (float(_24958) + 0.5) * _9692;
                                        float2 _9707 = _24962 * sqrt(_9703);
                                        float _9710 = 1.0 - (0.5 * _9703);
                                        _24962 = float2((_24962.x * (-0.7373688220977783203125)) - (_24962.y * 0.675490319728851318359375), (_24962.x * 0.675490319728851318359375) + (_24962.y * (-0.7373688220977783203125)));
                                        _24960 += _9710;
                                        _24959 += (_9710 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_9605 + (_9707 * _9682), _9631.xy, _9631.zw), _9432).xy, _9432));
                                        _24958++;
                                        continue;
                                    }
                                    _24961 = _24959 / _24960;
                                    break;
                                }
                                float _24957;
                                do
                                {
                                    int _9789 = int(_362._m22.z);
                                    if (_9789 <= 0)
                                    {
                                        float2 _9799 = fast::clamp(_9605, _9631.xy, _9631.zw);
                                        _24957 = spvDepthCast(_382).sample_compare(_382Smplr, float3(_9799, _9432).xy, _9432);
                                        break;
                                    }
                                    float2 _9812 = (_9605 / _362._m22.xy) + float2(0.5);
                                    float2 _9813 = floor(_9812);
                                    float2 _9818 = _9812 - _9813;
                                    float2 _9821 = _9813 - float2(0.5);
                                    bool _9825 = _9789 == 1;
                                    if (_9825)
                                    {
                                        float2 _9828 = _9818 * 2.0;
                                        _9773[0] = float2(3.0) - _9828;
                                        _9773[1] = float2(1.0) + _9828;
                                        _9774[0] = ((float2(2.0) - _9818) / _9773[0]) - float2(1.0);
                                        _9774[1] = (_9818 / _9773[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9855 = _9818 * 3.0;
                                        _9773[0] = float2(4.0) - _9855;
                                        _9773[1] = float2(7.0);
                                        _9773[2] = float2(1.0) + _9855;
                                        _9774[0] = ((float2(3.0) - (_9818 * 2.0)) / _9773[0]) - float2(2.0);
                                        _9774[1] = (float2(3.0) + _9818) / _9773[1];
                                        _9774[2] = (_9818 / _9773[2]) + float2(2.0);
                                    }
                                    int _25328 = _9825 ? 2 : 3;
                                    int _24947;
                                    float _24950;
                                    _24950 = 0.0;
                                    _24947 = 0;
                                    float _24956;
                                    for (; _24947 < _25328; _24950 = _24956, _24947++)
                                    {
                                        _24956 = _24950;
                                        for (int _24953 = 0; _24953 < _25328; )
                                        {
                                            _24956 += ((_9773[_24953].x * _9773[_24947].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_9821 + float2(_9774[_24953].x, _9774[_24947].y)), _9631.xy, _9631.zw), _9432).xy, _9432));
                                            _24953++;
                                            continue;
                                        }
                                    }
                                    _24957 = _24950 * (_9825 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24961 = _24957;
                                break;
                            } while(false);
                            _24963 = _24961;
                            break;
                        }
                        uint _9444 = _9235 - _9338;
                        if (_9444 >= uint(_362._m21.w))
                        {
                            _24963 = 1.0;
                            break;
                        }
                        float _9465 = _362._m27[_9444].w * length(in.m_2749 - _362._m27[_9444].xyz);
                        float3 _9483 = ((in.m_2749 + (_5607 * (_9465 * _362._m25.x))) + (_9269 * (_9465 * _362._m25.y))) - _362._m27[_9444].xyz;
                        float3 _9485 = abs(_9483);
                        float _9487 = _9485.x;
                        float _9489 = _9485.y;
                        bool _9490 = _9487 >= _9489;
                        bool _9498;
                        if (_9490)
                        {
                            _9498 = _9487 >= _9485.z;
                        }
                        else
                        {
                            _9498 = _9490;
                        }
                        float _24927;
                        int _24929;
                        if (_9498)
                        {
                            _24929 = (_9483.x > 0.0) ? 0 : 1;
                            _24927 = _9487;
                        }
                        else
                        {
                            float _9510 = _9485.z;
                            bool _9511 = _9489 >= _9510;
                            int _24930;
                            if (_9511)
                            {
                                _24930 = (_9483.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24930 = (_9483.z > 0.0) ? 4 : 5;
                            }
                            _24929 = _24930;
                            _24927 = _9511 ? _9489 : _9510;
                        }
                        if (_24927 <= 0.0)
                        {
                            _24963 = 1.0;
                            break;
                        }
                        float2 _9548 = float2(dot(_9483, _1344[_24929]), dot(_9483, _1353[_24929])) / float2(_24927 * _362._m24.z);
                        float _9555 = _362._m28[_9444].z + (_362._m28[_9444].w / _24927);
                        if (_9555 > 1.0)
                        {
                            _24963 = 1.0;
                            break;
                        }
                        float2 _9573 = _362._m28[_9444].xy + (float2(float(spvSMod(_24929, 3)), float(_24929 / 3)) * _362._m24.xy);
                        float2 _9961 = _9573 + (float2(0.5 + (0.5 * _9548.x), 0.5 - (0.5 * _9548.y)) * _362._m24.xy);
                        float2 _9974 = _362._m22.xy * 0.5;
                        float4 _9987 = float4(_9573 + _9974, (_9573 + _362._m24.xy) - _9974);
                        float _24945;
                        do
                        {
                            int _10004 = int(_362._m25.z);
                            if (_10004 > 0)
                            {
                                float2 _10038 = _362._m22.xy * _362._m25.w;
                                float _10040 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10048 = 1.0 / float(_10004);
                                float _24943;
                                float _24944;
                                float2 _24946;
                                _24946 = float2(cos(_10040), sin(_10040));
                                _24944 = 0.0;
                                _24943 = 0.0;
                                for (int _24942 = 0; _24942 < _10004; )
                                {
                                    float _10059 = (float(_24942) + 0.5) * _10048;
                                    float2 _10063 = _24946 * sqrt(_10059);
                                    float _10066 = 1.0 - (0.5 * _10059);
                                    _24946 = float2((_24946.x * (-0.7373688220977783203125)) - (_24946.y * 0.675490319728851318359375), (_24946.x * 0.675490319728851318359375) + (_24946.y * (-0.7373688220977783203125)));
                                    _24944 += _10066;
                                    _24943 += (_10066 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_9961 + (_10063 * _10038), _9987.xy, _9987.zw), _9555).xy, _9555));
                                    _24942++;
                                    continue;
                                }
                                _24945 = _24943 / _24944;
                                break;
                            }
                            float _24941;
                            do
                            {
                                int _10145 = int(_362._m22.z);
                                if (_10145 <= 0)
                                {
                                    _24941 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_9961, _9987.xy, _9987.zw), _9555).xy, _9555);
                                    break;
                                }
                                float2 _10168 = (_9961 / _362._m22.xy) + float2(0.5);
                                float2 _10169 = floor(_10168);
                                float2 _10174 = _10168 - _10169;
                                float2 _10177 = _10169 - float2(0.5);
                                bool _10181 = _10145 == 1;
                                if (_10181)
                                {
                                    float2 _10184 = _10174 * 2.0;
                                    _10129[0] = float2(3.0) - _10184;
                                    _10129[1] = float2(1.0) + _10184;
                                    _10130[0] = ((float2(2.0) - _10174) / _10129[0]) - float2(1.0);
                                    _10130[1] = (_10174 / _10129[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10211 = _10174 * 3.0;
                                    _10129[0] = float2(4.0) - _10211;
                                    _10129[1] = float2(7.0);
                                    _10129[2] = float2(1.0) + _10211;
                                    _10130[0] = ((float2(3.0) - (_10174 * 2.0)) / _10129[0]) - float2(2.0);
                                    _10130[1] = (float2(3.0) + _10174) / _10129[1];
                                    _10130[2] = (_10174 / _10129[2]) + float2(2.0);
                                }
                                int _25331 = _10181 ? 2 : 3;
                                int _24931;
                                float _24934;
                                _24934 = 0.0;
                                _24931 = 0;
                                float _24940;
                                for (; _24931 < _25331; _24934 = _24940, _24931++)
                                {
                                    _24940 = _24934;
                                    for (int _24937 = 0; _24937 < _25331; )
                                    {
                                        _24940 += ((_10129[_24937].x * _10129[_24931].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_10177 + float2(_10130[_24937].x, _10130[_24931].y)), _9987.xy, _9987.zw), _9555).xy, _9555));
                                        _24937++;
                                        continue;
                                    }
                                }
                                _24941 = _24934 * (_10181 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24945 = _24941;
                            break;
                        } while(false);
                        _24963 = _24945;
                        break;
                    } while(false);
                    _25029 = _9300 * _24963;
                }
                else
                {
                    _25029 = _9300;
                }
                float _5812 = dot(_23766, _9269);
                _5841 = _24536 + (((_23748 * fast::max(_5812, 0.0)) * _25029) + (_25029 * ((powr(fast::max(dot(_23766, fast::normalize(_9269 + _5596)), 0.0), _2056._m1.w) * _2056._m1.z) * step(0.0, _5812))));
            }
            _24535 = _24536;
        }
        else
        {
            _24535 = _5761;
        }
        _24692 = float3(0.0);
        _24534 = _24535;
    }
    else
    {
        float4 _23609;
        if (_5275)
        {
            float4 _23593;
            if (_22842.x > 0.0)
            {
                _23593 = _5675.sample(_1706, _22861, gradient2d(_22880.xy, _22880.zw)) * _22842.x;
            }
            else
            {
                _23593 = float4(0.0);
            }
            float4 _23607;
            if (_22842.y > 0.0)
            {
                _23607 = _23593 + (_5675.sample(_1706, _22905, gradient2d(_22925.xy, _22925.zw)) * _22842.y);
            }
            else
            {
                _23607 = _23593;
            }
            float4 _23608;
            if (_22842.z > 0.0)
            {
                _23608 = _23607 + (_5675.sample(_1706, _22952, gradient2d(_22974.xy, _22974.zw)) * _22842.z);
            }
            else
            {
                _23608 = _23607;
            }
            _23609 = _23608;
        }
        else
        {
            _23609 = _5675.sample(_1706, _5271);
        }
        float _5864 = fast::clamp(_2056._m4.x * _23609.z, 0.0, 1.0);
        float _5871 = fast::clamp(_2056._m4.y * _23609.y, 0.04500000178813934326171875, 1.0);
        float _23826;
        float _23827;
        if (_23626 > 0.0)
        {
            _23827 = mix(_5864, _23691.y, _23626);
            _23826 = mix(_5871, fast::max(_23691.x, 0.04500000178813934326171875), _23626);
        }
        else
        {
            _23827 = _5864;
            _23826 = _5871;
        }
        float3 _24537;
        float3 _24697;
        if (_2994._m1.z > 0.5)
        {
            float2 _10475 = (in.m_4694 - float2(0.5)) * 2.0;
            float _10477 = length(_10475);
            bool _10483 = _10477 > 1.0;
            float2 _24426;
            if (_10483)
            {
                _24426 = _10475 / float2(_10477);
            }
            else
            {
                _24426 = _10475;
            }
            float3 _10982;
            float3 _24427;
            do
            {
                float _10942 = asin(fast::min(length(_24426), 1.0));
                float _10945 = asin(fast::clamp(_2994._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _10949 = fast::min(_10942 / _10945, 1.0);
                float _10953 = 1.0 - (_10949 * _10949);
                float _10965 = precise::atan2(_24426.y, _24426.x + 9.999999717180685365747194737196e-10);
                float _10967 = sin(_10942);
                float _10969 = cos(_10965);
                float _10974 = sin(_10965);
                float _10977 = cos(_10942);
                float3 _10978 = float3(_10967 * _10969, _10967 * _10974, _10977);
                float _10981 = 1.0 + ((0.07999999821186065673828125 * _10953) * _10953);
                _10982 = _10978 * _10981;
                if (_10942 >= _10945)
                {
                    _24427 = _10978;
                    break;
                }
                _24427 = fast::normalize(_10978 + ((float3(_10977 * _10969, _10977 * _10974, -_10967) * (((0.319999992847442626953125 * _10949) * _10953) / _10945)) / float3(_10981)));
                break;
            } while(false);
            float3 _24428;
            if (_10483)
            {
                _24428 = float3(_24427.xy, -_24427.z);
            }
            else
            {
                _24428 = _24427;
            }
            float3 _24431;
            float3 _24432;
            float3 _24433;
            if (dot(in.m_2131.xyz, in.m_2131.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _10519 = fast::normalize(cross(_5607, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _24433 = _5607;
                _24432 = _10519;
                _24431 = cross(_10519, _5607);
            }
            else
            {
                float3 _10525 = fast::normalize(in.m_2131.xyz);
                float3 _10531 = _5607 - (_10525 * _24428.x);
                float _10533 = length(_10531);
                float2 _10541 = _24428.yz / float2(fast::max(length(_24428.yz), 9.9999999747524270787835121154785e-07));
                float3 _24429;
                if (_10533 > 9.9999999747524270787835121154785e-07)
                {
                    _24429 = _10531 / float3(_10533);
                }
                else
                {
                    _24429 = _5607;
                }
                float3 _10555 = cross(_10525, _24429);
                float _10557 = _10541.x;
                float _10561 = _10541.y;
                _24433 = (_24429 * _10561) + (_10555 * _10557);
                _24432 = (_24429 * _10557) - (_10555 * _10561);
                _24431 = _10525;
            }
            float _10587 = 1.08000004291534423828125 - _2994._m6.z;
            bool _10589 = _10477 < 1.0;
            bool _10596;
            if (_10589)
            {
                _10596 = _10982.z > _10587;
            }
            else
            {
                _10596 = _10589;
            }
            float3 _24438;
            float _24442;
            float _24444;
            if (_10596)
            {
                float3 _10601 = refract(-float3(dot(_5596, _24431), dot(_5596, _24432), dot(_5596, _24433)), _24428, 0.7485029697418212890625);
                float _10604 = _10601.z;
                float2 _24437;
                if (_10604 < (-0.001000000047497451305389404296875))
                {
                    _24437 = _10982.xy + (_10601.xy * ((_10587 - _10982.z) / _10604));
                }
                else
                {
                    _24437 = _10475;
                }
                float _10626 = length(_24437);
                float _10627 = smoothstep(_2994._m4.w - 0.0350000001490116119384765625, _2994._m4.w + 0.014999999664723873138427734375, _10626);
                float _11039 = _10626 / _2994._m4.w;
                float _11045 = precise::atan2(_24437.y, _24437.x + 9.999999717180685365747194737196e-10);
                float2 _11050 = float2(cos(_11045), sin(_11045));
                float3 _11057 = float3(_11050 * 26.0, _11039 * 2.2000000476837158203125);
                float3 _11142 = floor(_11057);
                float3 _11145 = _11057 - _11142;
                float3 _11153 = (_11145 * _11145) * (float3(3.0) - (_11145 * 2.0));
                uint3 _11220 = uint3(int3(_11142));
                uint _11233 = (((_11220.x * 1597334677u) ^ (_11220.y * 3812015801u)) ^ (_11220.z * 2798796415u)) * 1597334677u;
                uint3 _11248 = uint3(int3(_11142 + float3(1.0, 0.0, 0.0)));
                uint _11261 = (((_11248.x * 1597334677u) ^ (_11248.y * 3812015801u)) ^ (_11248.z * 2798796415u)) * 1597334677u;
                float _11162 = _11153.x;
                uint3 _11276 = uint3(int3(_11142 + float3(0.0, 1.0, 0.0)));
                uint _11289 = (((_11276.x * 1597334677u) ^ (_11276.y * 3812015801u)) ^ (_11276.z * 2798796415u)) * 1597334677u;
                uint3 _11304 = uint3(int3(_11142 + float3(1.0, 1.0, 0.0)));
                uint _11317 = (((_11304.x * 1597334677u) ^ (_11304.y * 3812015801u)) ^ (_11304.z * 2798796415u)) * 1597334677u;
                float _11178 = _11153.y;
                uint3 _11332 = uint3(int3(_11142 + float3(0.0, 0.0, 1.0)));
                uint _11345 = (((_11332.x * 1597334677u) ^ (_11332.y * 3812015801u)) ^ (_11332.z * 2798796415u)) * 1597334677u;
                uint3 _11360 = uint3(int3(_11142 + float3(1.0, 0.0, 1.0)));
                uint _11373 = (((_11360.x * 1597334677u) ^ (_11360.y * 3812015801u)) ^ (_11360.z * 2798796415u)) * 1597334677u;
                uint3 _11388 = uint3(int3(_11142 + float3(0.0, 1.0, 1.0)));
                uint _11401 = (((_11388.x * 1597334677u) ^ (_11388.y * 3812015801u)) ^ (_11388.z * 2798796415u)) * 1597334677u;
                uint3 _11416 = uint3(int3(_11142 + float3(1.0)));
                uint _11429 = (((_11416.x * 1597334677u) ^ (_11416.y * 3812015801u)) ^ (_11416.z * 2798796415u)) * 1597334677u;
                float3 _11067 = float3(_11050 * 61.0, (_11039 * 4.0) + 7.0);
                float3 _11455 = floor(_11067);
                float3 _11458 = _11067 - _11455;
                float3 _11466 = (_11458 * _11458) * (float3(3.0) - (_11458 * 2.0));
                uint3 _11533 = uint3(int3(_11455));
                uint _11546 = (((_11533.x * 1597334677u) ^ (_11533.y * 3812015801u)) ^ (_11533.z * 2798796415u)) * 1597334677u;
                uint3 _11561 = uint3(int3(_11455 + float3(1.0, 0.0, 0.0)));
                uint _11574 = (((_11561.x * 1597334677u) ^ (_11561.y * 3812015801u)) ^ (_11561.z * 2798796415u)) * 1597334677u;
                float _11475 = _11466.x;
                uint3 _11589 = uint3(int3(_11455 + float3(0.0, 1.0, 0.0)));
                uint _11602 = (((_11589.x * 1597334677u) ^ (_11589.y * 3812015801u)) ^ (_11589.z * 2798796415u)) * 1597334677u;
                uint3 _11617 = uint3(int3(_11455 + float3(1.0, 1.0, 0.0)));
                uint _11630 = (((_11617.x * 1597334677u) ^ (_11617.y * 3812015801u)) ^ (_11617.z * 2798796415u)) * 1597334677u;
                float _11491 = _11466.y;
                uint3 _11645 = uint3(int3(_11455 + float3(0.0, 0.0, 1.0)));
                uint _11658 = (((_11645.x * 1597334677u) ^ (_11645.y * 3812015801u)) ^ (_11645.z * 2798796415u)) * 1597334677u;
                uint3 _11673 = uint3(int3(_11455 + float3(1.0, 0.0, 1.0)));
                uint _11686 = (((_11673.x * 1597334677u) ^ (_11673.y * 3812015801u)) ^ (_11673.z * 2798796415u)) * 1597334677u;
                uint3 _11701 = uint3(int3(_11455 + float3(0.0, 1.0, 1.0)));
                uint _11714 = (((_11701.x * 1597334677u) ^ (_11701.y * 3812015801u)) ^ (_11701.z * 2798796415u)) * 1597334677u;
                uint3 _11729 = uint3(int3(_11455 + float3(1.0)));
                uint _11742 = (((_11729.x * 1597334677u) ^ (_11729.y * 3812015801u)) ^ (_11729.z * 2798796415u)) * 1597334677u;
                float3 _11078 = float3(_11050 * 9.0, (_11039 * 7.0) + 3.0);
                float3 _11768 = floor(_11078);
                float3 _11771 = _11078 - _11768;
                float3 _11779 = (_11771 * _11771) * (float3(3.0) - (_11771 * 2.0));
                uint3 _11846 = uint3(int3(_11768));
                uint _11859 = (((_11846.x * 1597334677u) ^ (_11846.y * 3812015801u)) ^ (_11846.z * 2798796415u)) * 1597334677u;
                uint3 _11874 = uint3(int3(_11768 + float3(1.0, 0.0, 0.0)));
                uint _11887 = (((_11874.x * 1597334677u) ^ (_11874.y * 3812015801u)) ^ (_11874.z * 2798796415u)) * 1597334677u;
                float _11788 = _11779.x;
                uint3 _11902 = uint3(int3(_11768 + float3(0.0, 1.0, 0.0)));
                uint _11915 = (((_11902.x * 1597334677u) ^ (_11902.y * 3812015801u)) ^ (_11902.z * 2798796415u)) * 1597334677u;
                uint3 _11930 = uint3(int3(_11768 + float3(1.0, 1.0, 0.0)));
                uint _11943 = (((_11930.x * 1597334677u) ^ (_11930.y * 3812015801u)) ^ (_11930.z * 2798796415u)) * 1597334677u;
                float _11804 = _11779.y;
                uint3 _11958 = uint3(int3(_11768 + float3(0.0, 0.0, 1.0)));
                uint _11971 = (((_11958.x * 1597334677u) ^ (_11958.y * 3812015801u)) ^ (_11958.z * 2798796415u)) * 1597334677u;
                uint3 _11986 = uint3(int3(_11768 + float3(1.0, 0.0, 1.0)));
                uint _11999 = (((_11986.x * 1597334677u) ^ (_11986.y * 3812015801u)) ^ (_11986.z * 2798796415u)) * 1597334677u;
                uint3 _12014 = uint3(int3(_11768 + float3(0.0, 1.0, 1.0)));
                uint _12027 = (((_12014.x * 1597334677u) ^ (_12014.y * 3812015801u)) ^ (_12014.z * 2798796415u)) * 1597334677u;
                uint3 _12042 = uint3(int3(_11768 + float3(1.0)));
                uint _12055 = (((_12042.x * 1597334677u) ^ (_12042.y * 3812015801u)) ^ (_12042.z * 2798796415u)) * 1597334677u;
                float _11082 = 1.10000002384185791015625 * ((mix(mix(mix(float((_11233 ^ (_11233 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11261 ^ (_11261 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11162), mix(float((_11289 ^ (_11289 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11317 ^ (_11317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11162), _11178), mix(mix(float((_11345 ^ (_11345 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11373 ^ (_11373 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11162), mix(float((_11401 ^ (_11401 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11429 ^ (_11429 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11162), _11178), _11153.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_11546 ^ (_11546 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11574 ^ (_11574 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11475), mix(float((_11602 ^ (_11602 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11630 ^ (_11630 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11475), _11491), mix(mix(float((_11658 ^ (_11658 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11686 ^ (_11686 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11475), mix(float((_11714 ^ (_11714 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11742 ^ (_11742 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11475), _11491), _11466.z) * 0.3499999940395355224609375));
                float3 _11105 = mix((_2994._m4.xyz * (0.449999988079071044921875 + _11082)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_11859 ^ (_11859 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11887 ^ (_11887 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11788), mix(float((_11915 ^ (_11915 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11943 ^ (_11943 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11788), _11804), mix(mix(float((_11971 ^ (_11971 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11999 ^ (_11999 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11788), mix(float((_12027 ^ (_12027 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12055 ^ (_12055 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11788), _11804), _11779.z))), (_2994._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_11039 - (_2994._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _12085 = _10475 / float2(fast::max(_10477, 9.9999997473787516355514526367188e-05));
                float3 _12093 = float3(_12085 * 6.0, (_10477 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12154 = floor(_12093);
                float3 _12157 = _12093 - _12154;
                float3 _12165 = (_12157 * _12157) * (float3(3.0) - (_12157 * 2.0));
                uint3 _12232 = uint3(int3(_12154));
                uint _12245 = (((_12232.x * 1597334677u) ^ (_12232.y * 3812015801u)) ^ (_12232.z * 2798796415u)) * 1597334677u;
                uint3 _12260 = uint3(int3(_12154 + float3(1.0, 0.0, 0.0)));
                uint _12273 = (((_12260.x * 1597334677u) ^ (_12260.y * 3812015801u)) ^ (_12260.z * 2798796415u)) * 1597334677u;
                float _12174 = _12165.x;
                uint3 _12288 = uint3(int3(_12154 + float3(0.0, 1.0, 0.0)));
                uint _12301 = (((_12288.x * 1597334677u) ^ (_12288.y * 3812015801u)) ^ (_12288.z * 2798796415u)) * 1597334677u;
                uint3 _12316 = uint3(int3(_12154 + float3(1.0, 1.0, 0.0)));
                uint _12329 = (((_12316.x * 1597334677u) ^ (_12316.y * 3812015801u)) ^ (_12316.z * 2798796415u)) * 1597334677u;
                float _12190 = _12165.y;
                uint3 _12344 = uint3(int3(_12154 + float3(0.0, 0.0, 1.0)));
                uint _12357 = (((_12344.x * 1597334677u) ^ (_12344.y * 3812015801u)) ^ (_12344.z * 2798796415u)) * 1597334677u;
                uint3 _12372 = uint3(int3(_12154 + float3(1.0, 0.0, 1.0)));
                uint _12385 = (((_12372.x * 1597334677u) ^ (_12372.y * 3812015801u)) ^ (_12372.z * 2798796415u)) * 1597334677u;
                uint3 _12400 = uint3(int3(_12154 + float3(0.0, 1.0, 1.0)));
                uint _12413 = (((_12400.x * 1597334677u) ^ (_12400.y * 3812015801u)) ^ (_12400.z * 2798796415u)) * 1597334677u;
                uint3 _12428 = uint3(int3(_12154 + float3(1.0)));
                uint _12441 = (((_12428.x * 1597334677u) ^ (_12428.y * 3812015801u)) ^ (_12428.z * 2798796415u)) * 1597334677u;
                float3 _12102 = float3(_12085 * 15.0, (_10477 * 5.0) + 9.30000019073486328125);
                float3 _12467 = floor(_12102);
                float3 _12470 = _12102 - _12467;
                float3 _12478 = (_12470 * _12470) * (float3(3.0) - (_12470 * 2.0));
                uint3 _12545 = uint3(int3(_12467));
                uint _12558 = (((_12545.x * 1597334677u) ^ (_12545.y * 3812015801u)) ^ (_12545.z * 2798796415u)) * 1597334677u;
                uint3 _12573 = uint3(int3(_12467 + float3(1.0, 0.0, 0.0)));
                uint _12586 = (((_12573.x * 1597334677u) ^ (_12573.y * 3812015801u)) ^ (_12573.z * 2798796415u)) * 1597334677u;
                float _12487 = _12478.x;
                uint3 _12601 = uint3(int3(_12467 + float3(0.0, 1.0, 0.0)));
                uint _12614 = (((_12601.x * 1597334677u) ^ (_12601.y * 3812015801u)) ^ (_12601.z * 2798796415u)) * 1597334677u;
                uint3 _12629 = uint3(int3(_12467 + float3(1.0, 1.0, 0.0)));
                uint _12642 = (((_12629.x * 1597334677u) ^ (_12629.y * 3812015801u)) ^ (_12629.z * 2798796415u)) * 1597334677u;
                float _12503 = _12478.y;
                uint3 _12657 = uint3(int3(_12467 + float3(0.0, 0.0, 1.0)));
                uint _12670 = (((_12657.x * 1597334677u) ^ (_12657.y * 3812015801u)) ^ (_12657.z * 2798796415u)) * 1597334677u;
                uint3 _12685 = uint3(int3(_12467 + float3(1.0, 0.0, 1.0)));
                uint _12698 = (((_12685.x * 1597334677u) ^ (_12685.y * 3812015801u)) ^ (_12685.z * 2798796415u)) * 1597334677u;
                uint3 _12713 = uint3(int3(_12467 + float3(0.0, 1.0, 1.0)));
                uint _12726 = (((_12713.x * 1597334677u) ^ (_12713.y * 3812015801u)) ^ (_12713.z * 2798796415u)) * 1597334677u;
                uint3 _12741 = uint3(int3(_12467 + float3(1.0)));
                uint _12754 = (((_12741.x * 1597334677u) ^ (_12741.y * 3812015801u)) ^ (_12741.z * 2798796415u)) * 1597334677u;
                float _12119 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12558 ^ (_12558 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12586 ^ (_12586 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12487), mix(float((_12614 ^ (_12614 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12642 ^ (_12642 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12487), _12503), mix(mix(float((_12670 ^ (_12670 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12698 ^ (_12698 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12487), mix(float((_12726 ^ (_12726 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12754 ^ (_12754 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12487), _12503), _12478.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10477);
                float _12128 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12245 ^ (_12245 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12273 ^ (_12273 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12174), mix(float((_12301 ^ (_12301 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12329 ^ (_12329 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12174), _12190), mix(mix(float((_12357 ^ (_12357 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12385 ^ (_12385 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12174), mix(float((_12413 ^ (_12413 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12441 ^ (_12441 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12174), _12190), _12165.z)) - 1.0), 24.0) + _12119) * smoothstep(_2994._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10477);
                _24444 = _10627;
                _24442 = 1.0 - _10627;
                _24438 = mix(mix(float3(0.0040000001899898052215576171875), _11105 * (1.0 - ((_2994._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _11039))), float3(smoothstep(_2994._m5.w - 0.02500000037252902984619140625, _2994._m5.w + 0.02500000037252902984619140625, _11039))), mix(_2994._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10477))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12128 * _2994._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _2994._m6.x)), float3(_10627));
            }
            else
            {
                float2 _12784 = _10475 / float2(fast::max(_10477, 9.9999997473787516355514526367188e-05));
                float3 _12792 = float3(_12784 * 6.0, (_10477 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12853 = floor(_12792);
                float3 _12856 = _12792 - _12853;
                float3 _12864 = (_12856 * _12856) * (float3(3.0) - (_12856 * 2.0));
                uint3 _12931 = uint3(int3(_12853));
                uint _12944 = (((_12931.x * 1597334677u) ^ (_12931.y * 3812015801u)) ^ (_12931.z * 2798796415u)) * 1597334677u;
                uint3 _12959 = uint3(int3(_12853 + float3(1.0, 0.0, 0.0)));
                uint _12972 = (((_12959.x * 1597334677u) ^ (_12959.y * 3812015801u)) ^ (_12959.z * 2798796415u)) * 1597334677u;
                float _12873 = _12864.x;
                uint3 _12987 = uint3(int3(_12853 + float3(0.0, 1.0, 0.0)));
                uint _13000 = (((_12987.x * 1597334677u) ^ (_12987.y * 3812015801u)) ^ (_12987.z * 2798796415u)) * 1597334677u;
                uint3 _13015 = uint3(int3(_12853 + float3(1.0, 1.0, 0.0)));
                uint _13028 = (((_13015.x * 1597334677u) ^ (_13015.y * 3812015801u)) ^ (_13015.z * 2798796415u)) * 1597334677u;
                float _12889 = _12864.y;
                uint3 _13043 = uint3(int3(_12853 + float3(0.0, 0.0, 1.0)));
                uint _13056 = (((_13043.x * 1597334677u) ^ (_13043.y * 3812015801u)) ^ (_13043.z * 2798796415u)) * 1597334677u;
                uint3 _13071 = uint3(int3(_12853 + float3(1.0, 0.0, 1.0)));
                uint _13084 = (((_13071.x * 1597334677u) ^ (_13071.y * 3812015801u)) ^ (_13071.z * 2798796415u)) * 1597334677u;
                uint3 _13099 = uint3(int3(_12853 + float3(0.0, 1.0, 1.0)));
                uint _13112 = (((_13099.x * 1597334677u) ^ (_13099.y * 3812015801u)) ^ (_13099.z * 2798796415u)) * 1597334677u;
                uint3 _13127 = uint3(int3(_12853 + float3(1.0)));
                uint _13140 = (((_13127.x * 1597334677u) ^ (_13127.y * 3812015801u)) ^ (_13127.z * 2798796415u)) * 1597334677u;
                float3 _12801 = float3(_12784 * 15.0, (_10477 * 5.0) + 9.30000019073486328125);
                float3 _13166 = floor(_12801);
                float3 _13169 = _12801 - _13166;
                float3 _13177 = (_13169 * _13169) * (float3(3.0) - (_13169 * 2.0));
                uint3 _13244 = uint3(int3(_13166));
                uint _13257 = (((_13244.x * 1597334677u) ^ (_13244.y * 3812015801u)) ^ (_13244.z * 2798796415u)) * 1597334677u;
                uint3 _13272 = uint3(int3(_13166 + float3(1.0, 0.0, 0.0)));
                uint _13285 = (((_13272.x * 1597334677u) ^ (_13272.y * 3812015801u)) ^ (_13272.z * 2798796415u)) * 1597334677u;
                float _13186 = _13177.x;
                uint3 _13300 = uint3(int3(_13166 + float3(0.0, 1.0, 0.0)));
                uint _13313 = (((_13300.x * 1597334677u) ^ (_13300.y * 3812015801u)) ^ (_13300.z * 2798796415u)) * 1597334677u;
                uint3 _13328 = uint3(int3(_13166 + float3(1.0, 1.0, 0.0)));
                uint _13341 = (((_13328.x * 1597334677u) ^ (_13328.y * 3812015801u)) ^ (_13328.z * 2798796415u)) * 1597334677u;
                float _13202 = _13177.y;
                uint3 _13356 = uint3(int3(_13166 + float3(0.0, 0.0, 1.0)));
                uint _13369 = (((_13356.x * 1597334677u) ^ (_13356.y * 3812015801u)) ^ (_13356.z * 2798796415u)) * 1597334677u;
                uint3 _13384 = uint3(int3(_13166 + float3(1.0, 0.0, 1.0)));
                uint _13397 = (((_13384.x * 1597334677u) ^ (_13384.y * 3812015801u)) ^ (_13384.z * 2798796415u)) * 1597334677u;
                uint3 _13412 = uint3(int3(_13166 + float3(0.0, 1.0, 1.0)));
                uint _13425 = (((_13412.x * 1597334677u) ^ (_13412.y * 3812015801u)) ^ (_13412.z * 2798796415u)) * 1597334677u;
                uint3 _13440 = uint3(int3(_13166 + float3(1.0)));
                uint _13453 = (((_13440.x * 1597334677u) ^ (_13440.y * 3812015801u)) ^ (_13440.z * 2798796415u)) * 1597334677u;
                float _12818 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13257 ^ (_13257 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13285 ^ (_13285 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13186), mix(float((_13313 ^ (_13313 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13341 ^ (_13341 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13186), _13202), mix(mix(float((_13369 ^ (_13369 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13397 ^ (_13397 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13186), mix(float((_13425 ^ (_13425 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13453 ^ (_13453 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13186), _13202), _13177.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10477);
                float _12827 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12944 ^ (_12944 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12972 ^ (_12972 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12873), mix(float((_13000 ^ (_13000 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13028 ^ (_13028 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12873), _12889), mix(mix(float((_13056 ^ (_13056 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13084 ^ (_13084 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12873), mix(float((_13112 ^ (_13112 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13140 ^ (_13140 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12873), _12889), _12864.z)) - 1.0), 24.0) + _12818) * smoothstep(_2994._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10477);
                _24444 = 1.0;
                _24442 = 0.0;
                _24438 = mix(_2994._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10477))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12827 * _2994._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_2994._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_2994._m4.w, _2994._m4.w + 0.070000000298023223876953125, _10477))));
            }
            float _10687 = _10475.y;
            float _10702 = _10483 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_10475.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _10687)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_10687))));
            float _10704 = mix(1.0, _10702, 0.60000002384185791015625);
            float _10707 = dot(_5607, _5589);
            float3 _10741 = mix(_5607, _24433, float3(_24442));
            float3 _10745 = reflect(-_5596, _5607);
            bool _13470 = _362._m29.x > 0.5;
            float3 _24462;
            float3 _24469;
            if (_13470)
            {
                float _13537 = _10741.x;
                float _13542 = _10741.z;
                float _13544 = (_362._m29.z * _13537) - (_362._m29.w * _13542);
                float _13546 = _10741.y;
                float _13557 = (_362._m29.w * _13537) + (_362._m29.z * _13542);
                float _13575 = 1.09254801273345947265625 * _13544;
                spvUnsafeArray<float, 9> _21895 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13546, 0.48860299587249755859375 * _13557, 0.48860299587249755859375 * _13544, _13575 * _13546, (1.09254801273345947265625 * _13546) * _13557, 0.3153919875621795654296875 * (((3.0 * _13557) * _13557) - 1.0), _13575 * _13557, 0.546274006366729736328125 * ((_13544 * _13544) - (_13546 * _13546)) });
                spvUnsafeArray<float, 9> _13489 = _21895;
                float3 _24447;
                _24447 = float3(0.0);
                for (int _24446 = 0; _24446 < 9; )
                {
                    _24447 += (_1704.read(uint2((int2(496, 256) + int2(_24446, 0))), 0).xyz * _13489[_24446]);
                    _24446++;
                    continue;
                }
                float _13670 = _10745.x;
                float _13675 = _10745.z;
                float2 _13707 = float2((precise::atan2((_362._m29.z * _13670) - (_362._m29.w * _13675), -((_362._m29.w * _13670) + (_362._m29.z * _13675))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_10745.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _13728 = (_13707 * float2(512.0, 256.0)) - float2(0.5);
                float2 _13730 = floor(_13728);
                float2 _13733 = _13728 - _13730;
                int _13736 = int(_13730.x);
                int _13739 = int(_13730.y);
                int _24448;
                if (_13736 < 0)
                {
                    _24448 = _13736 + 512;
                }
                else
                {
                    _24448 = _13736;
                }
                int _24449;
                if (_24448 >= 512)
                {
                    _24449 = _24448 - 512;
                }
                else
                {
                    _24449 = _24448;
                }
                int _13759 = _24449 + 1;
                int _25332 = (_13759 == 512) ? 0 : _13759;
                int _13774 = min((_13739 + 1), 255);
                int _13776 = max(_13739, 0);
                float3 _13829 = float3(_13733.x);
                float2 _13861 = (_13707 * float2(256.0, 128.0)) - float2(0.5);
                float2 _13863 = floor(_13861);
                float2 _13866 = _13861 - _13863;
                int _13869 = int(_13863.x);
                int _13872 = int(_13863.y);
                int _24455;
                if (_13869 < 0)
                {
                    _24455 = _13869 + 256;
                }
                else
                {
                    _24455 = _13869;
                }
                int _24456;
                if (_24455 >= 256)
                {
                    _24456 = _24455 - 256;
                }
                else
                {
                    _24456 = _24455;
                }
                int _13892 = _24456 + 1;
                int _25333 = (_13892 == 256) ? 0 : _13892;
                int _13907 = min((_13872 + 1), 127);
                int _13909 = max(_13872, 0);
                float3 _13962 = float3(_13866.x);
                _24469 = mix(mix(mix(_1704.read(uint2(int2(_24449, _13776)), 0).xyz, _1704.read(uint2(int2(_25332, _13776)), 0).xyz, _13829), mix(_1704.read(uint2(int2(_24449, _13774)), 0).xyz, _1704.read(uint2(int2(_25332, _13774)), 0).xyz, _13829), float3(_13733.y)), mix(mix(_1704.read(uint2((int2(0, 256) + int2(_24456, _13909))), 0).xyz, _1704.read(uint2((int2(0, 256) + int2(_25333, _13909))), 0).xyz, _13962), mix(_1704.read(uint2((int2(0, 256) + int2(_24456, _13907))), 0).xyz, _1704.read(uint2((int2(0, 256) + int2(_25333, _13907))), 0).xyz, _13962), float3(_13866.y)), float3(0.3499999940395355224609375)) * _362._m29.y;
                _24462 = fast::max(_24447, float3(0.0)) * _362._m29.y;
            }
            else
            {
                float3 _13990 = mix(_362._m9.xyz, _362._m8.xyz, float3((_10741.y * 0.5) + 0.5)) * _362._m8.w;
                _24469 = mix(mix(_362._m9.xyz, _362._m8.xyz, float3((_10745.y * 0.5) + 0.5)) * _362._m8.w, _13990, float3(0.070000000298023223876953125));
                _24462 = _13990;
            }
            float3 _10757 = (((float3((fast::max((dot(_24433, _5589) * 0.64999997615814208984375) + (_10707 * 0.3499999940395355224609375), 0.0) * _24442) + (fast::max((_10707 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _24444)) * _5638) * _23811) * _10704) + ((_24462 * _23825) * _10702);
            float _10761 = fast::max(dot(_5607, _5596), 9.9999997473787516355514526367188e-05);
            float _10767 = fast::clamp(_10707, 0.0, 1.0);
            float _10780 = fast::clamp(dot(_5607, _5601), 0.0, 1.0);
            float _14033 = ((_10780 * _10780) * (-0.999975979328155517578125)) + 1.0;
            float _14057 = sqrt(((_10761 * _10761) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _10798 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5596, _5601), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14033) * _14033) * fast::max((_10767 * _14057) + (_10761 * sqrt(((_10767 * _10767) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _10767) * _5638) * _23811) * _10704;
            float3 _24481;
            float3 _24495;
            if (_362._m13.w > 0.5)
            {
                float2 _14102 = fast::clamp(floor(gl_FragCoord.xy * _362._m12.xy), float2(0.0), _362._m13.xy - float2(1.0));
                uint _14130 = uint((((fast::clamp(floor((log2(fast::max(dot(_362._m11.xyz, in.m_2749) + _362._m11.w, 9.9999999747524270787835121154785e-07)) * _362._m12.z) + _362._m12.w), 0.0, _362._m13.z - 1.0) * _362._m13.y) + _14102.y) * _362._m13.x) + _14102.x);
                uint _14132 = _14130 >> uint(2);
                uint _14134 = _14130 & 3u;
                uint _14138 = _2878._m0[_14132][_14134] & 65535u;
                uint _14140 = _2878._m0[_14132][_14134] >> uint(16);
                float3 _24482;
                float3 _24496;
                _24496 = _10757;
                _24482 = _10798;
                for (uint _24478 = _14138; _24478 < (_14138 + _14140); )
                {
                    uint _14146 = _24478 / 3u;
                    uint _14159 = (_2899._m0[_14146 >> uint(2)][_14146 & 3u] >> ((_24478 - (_14146 * 3u)) * 10u)) & 1023u;
                    float3 _14176 = _2742._m0[_14159].xyz - in.m_2749;
                    float _14179 = dot(_14176, _14176);
                    float _14183 = _14179 * _2742._m0[_14159].w;
                    float _14188 = fast::clamp(1.0 - (_14183 * _14183), 0.0, 1.0);
                    float3 _14193 = _14176 * rsqrt(fast::max(_14179, 9.9999999392252902907785028219223e-09));
                    float _14211 = fast::clamp((dot(-_14193, _2784._m0[_14159].xyz) * _2776._m0[_14159].w) + _2784._m0[_14159].w, 0.0, 1.0);
                    float3 _10824 = (_2776._m0[_14159].xyz * ((((_14188 * _14188) * _14211) * _14211) / fast::max(_14179, 9.9999997473787516355514526367188e-05))) * _10704;
                    float _10828 = dot(_5607, _14193);
                    float3 _10859 = fast::normalize(_14193 + _5596);
                    float _10861 = fast::clamp(_10828, 0.0, 1.0);
                    float _10874 = fast::clamp(dot(_5607, _10859), 0.0, 1.0);
                    float _14250 = ((_10874 * _10874) * (-0.999975979328155517578125)) + 1.0;
                    _24496 += (float3((fast::max((dot(_24433, _14193) * 0.64999997615814208984375) + (_10828 * 0.3499999940395355224609375), 0.0) * _24442) + (fast::max((_10828 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _24444)) * _10824);
                    _24482 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5596, _10859), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14250) * _14250) * fast::max((_10861 * _14057) + (_10761 * sqrt(((_10861 * _10861) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _10861) * _10824);
                    _24478++;
                    continue;
                }
                _24495 = _24496;
                _24481 = _24482;
            }
            else
            {
                _24495 = _10757;
                _24481 = _10798;
            }
            float2 _24479;
            if (_13470)
            {
                _24479 = _1810.sample(_1812, (((float2(_10761, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _24479 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _10761)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _10906 = (float3(0.02500000037252902984619140625) * _24479.x) + float3(_24479.y);
            float3 _10914 = _24481 + ((_10906 * _24469) * mix(1.0, _10702, 0.699999988079071044921875));
            _24697 = _10914;
            _24537 = (((_24438 * _23748) * _24495) * (float3(1.0) - _10906)) + _10914;
        }
        else
        {
            float3 _23828;
            do
            {
                if ((_2994._m3.x <= 0.0) || (_2994._m3.y <= 0.0))
                {
                    _23828 = _23766;
                    break;
                }
                float3 _14860 = dfdx(in.m_2160);
                float3 _14862 = dfdy(in.m_2160);
                float _14869 = fast::max(length(_14860), length(_14862)) * _2994._m3.y;
                float _14872 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _14869);
                if (_14872 <= 0.0)
                {
                    _23828 = _23766;
                    break;
                }
                float3 _14880 = in.m_2160 * _2994._m3.y;
                float3 _14991 = floor(_14880);
                float3 _14994 = _14880 - _14991;
                float3 _15002 = (_14994 * _14994) * (float3(3.0) - (_14994 * 2.0));
                uint3 _15201 = uint3(int3(_14991));
                uint _15214 = (((_15201.x * 1597334677u) ^ (_15201.y * 3812015801u)) ^ (_15201.z * 2798796415u)) * 1597334677u;
                float _15221 = float((_15214 ^ (_15214 >> uint(16))) & 65535u);
                float _15222 = _15221 * 1.525902189314365386962890625e-05;
                uint3 _15229 = uint3(int3(_14991 + float3(1.0, 0.0, 0.0)));
                uint _15242 = (((_15229.x * 1597334677u) ^ (_15229.y * 3812015801u)) ^ (_15229.z * 2798796415u)) * 1597334677u;
                float _15250 = float((_15242 ^ (_15242 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15257 = uint3(int3(_14991 + float3(0.0, 1.0, 0.0)));
                uint _15270 = (((_15257.x * 1597334677u) ^ (_15257.y * 3812015801u)) ^ (_15257.z * 2798796415u)) * 1597334677u;
                float _15278 = float((_15270 ^ (_15270 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15285 = uint3(int3(_14991 + float3(1.0, 1.0, 0.0)));
                uint _15298 = (((_15285.x * 1597334677u) ^ (_15285.y * 3812015801u)) ^ (_15285.z * 2798796415u)) * 1597334677u;
                float _15306 = float((_15298 ^ (_15298 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15313 = uint3(int3(_14991 + float3(0.0, 0.0, 1.0)));
                uint _15326 = (((_15313.x * 1597334677u) ^ (_15313.y * 3812015801u)) ^ (_15313.z * 2798796415u)) * 1597334677u;
                float _15334 = float((_15326 ^ (_15326 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15341 = uint3(int3(_14991 + float3(1.0, 0.0, 1.0)));
                uint _15354 = (((_15341.x * 1597334677u) ^ (_15341.y * 3812015801u)) ^ (_15341.z * 2798796415u)) * 1597334677u;
                float _15362 = float((_15354 ^ (_15354 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15369 = uint3(int3(_14991 + float3(0.0, 1.0, 1.0)));
                uint _15382 = (((_15369.x * 1597334677u) ^ (_15369.y * 3812015801u)) ^ (_15369.z * 2798796415u)) * 1597334677u;
                float _15390 = float((_15382 ^ (_15382 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15397 = uint3(int3(_14991 + float3(1.0)));
                uint _15410 = (((_15397.x * 1597334677u) ^ (_15397.y * 3812015801u)) ^ (_15397.z * 2798796415u)) * 1597334677u;
                float _15034 = _15250 - _15222;
                float _15037 = _15278 - _15222;
                float _15040 = _15334 - _15222;
                float _15043 = _15222 - _15250;
                float _15047 = (_15043 - _15278) + _15306;
                float _15054 = ((_15222 - _15278) - _15334) + _15390;
                float _15061 = (_15043 - _15334) + _15362;
                float _15077 = (((((((_15221 * (-1.525902189314365386962890625e-05)) + _15250) + _15278) - _15306) + _15334) - _15362) - _15390) + (float((_15410 ^ (_15410 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15081 = _15002.x;
                float _15086 = _15002.y;
                float _15091 = _15002.z;
                float _15097 = _15047 * _15081;
                float _15105 = _15054 * _15086;
                float _15113 = _15061 * _15091;
                float _15124 = (_15077 * _15081) * _15086;
                float _15128 = ((((((_15222 + (_15034 * _15081)) + (_15037 * _15086)) + (_15040 * _15091)) + (_15097 * _15086)) + (_15105 * _15091)) + (_15113 * _15081)) + (_15124 * _15091);
                float _14885 = 1.0 - _15128;
                float3 _14897 = (_14880 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _15451 = floor(_14897);
                float3 _15454 = _14897 - _15451;
                float3 _15462 = (_15454 * _15454) * (float3(3.0) - (_15454 * 2.0));
                uint3 _15661 = uint3(int3(_15451));
                uint _15674 = (((_15661.x * 1597334677u) ^ (_15661.y * 3812015801u)) ^ (_15661.z * 2798796415u)) * 1597334677u;
                float _15681 = float((_15674 ^ (_15674 >> uint(16))) & 65535u);
                float _15682 = _15681 * 1.525902189314365386962890625e-05;
                uint3 _15689 = uint3(int3(_15451 + float3(1.0, 0.0, 0.0)));
                uint _15702 = (((_15689.x * 1597334677u) ^ (_15689.y * 3812015801u)) ^ (_15689.z * 2798796415u)) * 1597334677u;
                float _15710 = float((_15702 ^ (_15702 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15717 = uint3(int3(_15451 + float3(0.0, 1.0, 0.0)));
                uint _15730 = (((_15717.x * 1597334677u) ^ (_15717.y * 3812015801u)) ^ (_15717.z * 2798796415u)) * 1597334677u;
                float _15738 = float((_15730 ^ (_15730 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15745 = uint3(int3(_15451 + float3(1.0, 1.0, 0.0)));
                uint _15758 = (((_15745.x * 1597334677u) ^ (_15745.y * 3812015801u)) ^ (_15745.z * 2798796415u)) * 1597334677u;
                float _15766 = float((_15758 ^ (_15758 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15773 = uint3(int3(_15451 + float3(0.0, 0.0, 1.0)));
                uint _15786 = (((_15773.x * 1597334677u) ^ (_15773.y * 3812015801u)) ^ (_15773.z * 2798796415u)) * 1597334677u;
                float _15794 = float((_15786 ^ (_15786 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15801 = uint3(int3(_15451 + float3(1.0, 0.0, 1.0)));
                uint _15814 = (((_15801.x * 1597334677u) ^ (_15801.y * 3812015801u)) ^ (_15801.z * 2798796415u)) * 1597334677u;
                float _15822 = float((_15814 ^ (_15814 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15829 = uint3(int3(_15451 + float3(0.0, 1.0, 1.0)));
                uint _15842 = (((_15829.x * 1597334677u) ^ (_15829.y * 3812015801u)) ^ (_15829.z * 2798796415u)) * 1597334677u;
                float _15850 = float((_15842 ^ (_15842 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15857 = uint3(int3(_15451 + float3(1.0)));
                uint _15870 = (((_15857.x * 1597334677u) ^ (_15857.y * 3812015801u)) ^ (_15857.z * 2798796415u)) * 1597334677u;
                float _15503 = _15682 - _15710;
                float _15507 = (_15503 - _15738) + _15766;
                float _15514 = ((_15682 - _15738) - _15794) + _15850;
                float _15521 = (_15503 - _15794) + _15822;
                float _15537 = (((((((_15681 * (-1.525902189314365386962890625e-05)) + _15710) + _15738) - _15766) + _15794) - _15822) - _15850) + (float((_15870 ^ (_15870 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15541 = _15462.x;
                float _15546 = _15462.y;
                float _15551 = _15462.z;
                float3 _14914 = ((float4(_15128, ((_14994 * 6.0) * (float3(1.0) - _14994)) * float3(((_15034 + (_15047 * _15086)) + _15113) + ((_15077 * _15086) * _15091), ((_15037 + (_15054 * _15091)) + _15097) + ((_15077 * _15091) * _15081), ((_15040 + (_15061 * _15081)) + _15105) + _15124)).yzw * (((4.0 * _14885) * _14885) * _14885)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_25311, ((_15454 * 6.0) * (float3(1.0) - _15454)) * float3((((_15710 - _15682) + (_15507 * _15546)) + (_15521 * _15551)) + ((_15537 * _15546) * _15551), (((_15738 - _15682) + (_15514 * _15551)) + (_15507 * _15541)) + ((_15537 * _15551) * _15541), (((_15794 - _15682) + (_15521 * _15541)) + (_15514 * _15546)) + ((_15537 * _15541) * _15546))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _14869 * 2.900000095367431640625)))) * ((0.25 * _2994._m3.x) * _14872);
                float3 _14922 = dfdx(in.m_2749);
                float3 _14924 = dfdy(in.m_2749);
                float3 _14927 = cross(_14924, _23766);
                float _14933 = dot(_14922, _14927);
                float _14935 = abs(_14933);
                if (_14935 < 9.9999996826552253889678874634872e-21)
                {
                    _23828 = _23766;
                    break;
                }
                _23828 = fast::normalize((_23766 * _14935) - (((_14927 * dot(_14914, _14860)) + (cross(_23766, _14922) * dot(_14914, _14862))) * sign(_14933)));
                break;
            } while(false);
            float _14460 = fast::max(dot(_23828, _5596), 9.9999997473787516355514526367188e-05);
            float3 _14468 = mix(float3(0.0280000008642673492431640625), _23748, float3(_23827));
            float3 _14474 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _2994._m0.w, float3(0.0), float3(1.0));
            bool _14477 = _2994._m0.w > 0.0;
            bool _14483;
            if (_14477)
            {
                _14483 = _2994._m1.x > 0.0;
            }
            else
            {
                _14483 = _14477;
            }
            bool _14490 = _14483 && (isunordered(_2994._m1.w, 0.5) || _2994._m1.w <= 0.5);
            float _23829;
            if (_14483)
            {
                _23829 = _2994._m1.y;
            }
            else
            {
                _23829 = 0.0;
            }
            bool _14500 = _23829 > 0.0;
            float _23830;
            if (_14490 || _14500)
            {
                _23830 = fast::clamp(length(fwidth(_5607)) / fast::max(length(fwidth(in.m_2749)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _23830 = 0.0;
            }
            float _14514 = fast::max(_23830, 2.0);
            spvUnsafeArray<float3, 2> _3248;
            spvUnsafeArray<float3, 2> _3255;
            spvUnsafeArray<float3, 2> _3261;
            spvUnsafeArray<float3, 2> _3268;
            if (_14490)
            {
                float3 _15891 = (_2994._m0.xyz * (_2994._m1.x * 0.5)) * _23830;
                for (int _23831 = 0; _23831 < 2; )
                {
                    float3 _15901 = _15891 * ((_23831 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _15904 = _15901 * 1.35562622547149658203125;
                    _3248[_23831] = cos(_15904);
                    _3255[_23831] = sin(_15904);
                    float3 _15914 = _15901 * 2.8569700717926025390625;
                    _3261[_23831] = cos(_15914);
                    _3268[_23831] = sin(_15914);
                    _23831++;
                    continue;
                }
            }
            float3 _23837;
            if (_14490)
            {
                _23837 = fast::normalize(mix(_23828, _5607, float3(_14474.x)));
            }
            else
            {
                _23837 = _23828;
            }
            float3 _23839;
            if (_14490)
            {
                _23839 = fast::normalize(mix(_23828, _5607, float3(_14474.y * 0.60000002384185791015625)));
            }
            else
            {
                _23839 = _23828;
            }
            float3 _23841;
            if (_14490)
            {
                _23841 = fast::normalize(mix(_23828, _5607, float3(_14474.z * 0.4000000059604644775390625)));
            }
            else
            {
                _23841 = _23828;
            }
            float _14567 = dot(_23839, _5589);
            float3 _14571 = float3(dot(_23837, _5589), _14567, dot(_23841, _5589));
            float3 _23844;
            if (_14490)
            {
                float3 _15936 = fast::clamp(_14571, float3(-1.0), float3(1.0));
                float3 _15943 = sqrt(fast::max(float3(1.0) - (_15936 * _15936), float3(0.0)));
                float3 _23843;
                _23843 = float3(0.0);
                for (int _23842 = 0; _23842 < 2; )
                {
                    _23843 += ((((fast::max(_15936, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_15936 * _3248[_23842]) - (_15943 * _3255[_23842]), float3(0.0)) + fast::max((_15936 * _3248[_23842]) + (_15943 * _3255[_23842]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_15936 * _3261[_23842]) - (_15943 * _3268[_23842]), float3(0.0)) + fast::max((_15936 * _3261[_23842]) + (_15943 * _3268[_23842]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_23842 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _23842++;
                    continue;
                }
                _23844 = mix(fast::max(_14571, float3(0.0)), _23843, _14474);
            }
            else
            {
                _23844 = float3(fast::max(_14567, 0.0));
            }
            float3 _14588 = (_23844 * _5638) * _23811;
            float3 _23851;
            do
            {
                float _16057 = fast::clamp(dot(_23828, _5589), 0.0, 1.0);
                if (_16057 <= 0.0)
                {
                    _23851 = float3(0.0);
                    break;
                }
                float _16065 = fast::clamp(dot(_23828, _5601), 0.0, 1.0);
                float _16076 = fast::clamp(_23826 * _2994._m2.x, 0.04500000178813934326171875, 1.0);
                float _16079 = _16076 * _16076;
                float _16139 = _16079 * _16079;
                float _16142 = _16065 * _16065;
                float _16146 = (_16142 * (_16139 - 1.0)) + 1.0;
                float _16164 = _14460 * _14460;
                float _16166 = 1.0 - _16139;
                float _16175 = _16057 * _16057;
                float _16087 = (_16139 / ((3.1415927410125732421875 * _16146) * _16146)) * (0.5 / fast::max((_16057 * sqrt((_16164 * _16166) + _16139)) + (_14460 * sqrt((_16175 * _16166) + _16139)), 9.9999997473787516355514526367188e-06));
                float _23850;
                if (_2994._m2.w > 0.5)
                {
                    float _16096 = fast::clamp(_23826 * _2994._m2.y, 0.04500000178813934326171875, 1.0);
                    float _16099 = _16096 * _16096;
                    float _16194 = _16099 * _16099;
                    float _16201 = (_16142 * (_16194 - 1.0)) + 1.0;
                    float _16221 = 1.0 - _16194;
                    _23850 = mix(_16087, (_16194 / ((3.1415927410125732421875 * _16201) * _16201)) * (0.5 / fast::max((_16057 * sqrt((_16164 * _16221) + _16194)) + (_14460 * sqrt((_16175 * _16221) + _16194)), 9.9999997473787516355514526367188e-06)), _2994._m2.z);
                }
                else
                {
                    _23850 = _16087;
                }
                _23851 = (_14468 + ((float3(1.0) - _14468) * powr(1.0 - fast::clamp(dot(_5596, _5601), 0.0, 1.0), 5.0))) * ((_23850 * 3.1415927410125732421875) * _16057);
                break;
            } while(false);
            float3 _14601 = (_23851 * _5638) * _23811;
            bool _14612;
            if (_14500)
            {
                _14612 = dot(_5607, _5589) < 0.100000001490116119384765625;
            }
            else
            {
                _14612 = _14500;
            }
            bool _14618;
            if (_14612)
            {
                _14618 = _362._m4.w > 0.0;
            }
            else
            {
                _14618 = _14612;
            }
            float3 _24034;
            if (_14618)
            {
                float3 _23932;
                if (_5612)
                {
                    float3 _23931;
                    do
                    {
                        int _16270 = int(_362._m21.x);
                        if ((_362._m5.w < 0.5) || (_16270 == 0))
                        {
                            float _16378 = (1200.0 / _14514) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _16385 = (-_16378) * _16378;
                            _23931 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16385 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16385 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16385 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16385 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16385 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16385 * 0.13495276868343353271484375));
                            break;
                        }
                        float _16289 = dot(_362._m20.xyz, in.m_2749) + _362._m20.w;
                        int _23856;
                        _23856 = 0;
                        for (;;)
                        {
                            bool _16295 = _23856 < (_16270 - 1);
                            bool _16303;
                            if (_16295)
                            {
                                _16303 = _16289 > _362._m16[_23856];
                            }
                            else
                            {
                                _16303 = _16295;
                            }
                            if (_16303)
                            {
                                _23856++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_16289 > _362._m16[_23856])
                        {
                            float _16423 = (1200.0 / _14514) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _16430 = (-_16423) * _16423;
                            _23931 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16430 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16430 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16430 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16430 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16430 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16430 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _16475;
                        float3 _16327 = in.m_2749 - (_5607 * fast::max(_362._m18[_23856] * 2.0, 0.0040000001899898052215576171875));
                        float _23875;
                        do
                        {
                            _16475 = _362._m14[_23856];
                            float4 _16481 = _16475 * float4(_16327 + (_5589 * 0.0199999995529651641845703125), 1.0);
                            float _16484 = _16481.x;
                            bool _16485 = _16484 < 0.0;
                            bool _16492;
                            if (!_16485)
                            {
                                _16492 = _16484 > 1.0;
                            }
                            else
                            {
                                _16492 = _16485;
                            }
                            bool _16499;
                            if (!_16492)
                            {
                                _16499 = _16481.y < 0.0;
                            }
                            else
                            {
                                _16499 = _16492;
                            }
                            bool _16506;
                            if (!_16499)
                            {
                                _16506 = _16481.y > 1.0;
                            }
                            else
                            {
                                _16506 = _16499;
                            }
                            if (_16506)
                            {
                                _23875 = 1.0;
                                break;
                            }
                            float _16543;
                            float2 _16519 = float2(float(_23856 & 1), float(_23856 >> 1)) * _362._m23.xy;
                            float _16522 = fast::min(_16481.z, 1.0);
                            float _23858;
                            do
                            {
                                _16543 = _362._m25.z;
                                if (_16543 <= 0.0)
                                {
                                    _23858 = _362._m22.z;
                                    break;
                                }
                                _23858 = fast::max(_362._m25.w * (length(float3(_16475[0].x, _16475[1].x, _16475[2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _16593 = _16519 + (_16481.xy * _362._m23.xy);
                            float2 _16606 = _362._m22.xy * 0.5;
                            float4 _16619 = float4(_16519 + _16606, (_16519 + _362._m23.xy) - _16606);
                            float _23873;
                            do
                            {
                                int _16636 = int(_16543);
                                if (_16636 > 0)
                                {
                                    float2 _16670 = _362._m22.xy * _23858;
                                    float _16672 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _16680 = 1.0 / float(_16636);
                                    float _23871;
                                    float _23872;
                                    float2 _23874;
                                    _23874 = float2(cos(_16672), sin(_16672));
                                    _23872 = 0.0;
                                    _23871 = 0.0;
                                    for (int _23870 = 0; _23870 < _16636; )
                                    {
                                        float _16691 = (float(_23870) + 0.5) * _16680;
                                        float2 _16695 = _23874 * sqrt(_16691);
                                        float _16698 = 1.0 - (0.5 * _16691);
                                        _23874 = float2((_23874.x * (-0.7373688220977783203125)) - (_23874.y * 0.675490319728851318359375), (_23874.x * 0.675490319728851318359375) + (_23874.y * (-0.7373688220977783203125)));
                                        _23872 += _16698;
                                        _23871 += (_16698 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_16593 + (_16695 * _16670), _16619.xy, _16619.zw), _16522).xy, _16522));
                                        _23870++;
                                        continue;
                                    }
                                    _23873 = _23871 / _23872;
                                    break;
                                }
                                float _23869;
                                do
                                {
                                    int _16777 = int(_362._m22.z);
                                    if (_16777 <= 0)
                                    {
                                        _23869 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_16593, _16619.xy, _16619.zw), _16522).xy, _16522);
                                        break;
                                    }
                                    float2 _16800 = (_16593 / _362._m22.xy) + float2(0.5);
                                    float2 _16801 = floor(_16800);
                                    float2 _16806 = _16800 - _16801;
                                    float2 _16809 = _16801 - float2(0.5);
                                    bool _16813 = _16777 == 1;
                                    spvUnsafeArray<float2, 3> _16761;
                                    spvUnsafeArray<float2, 3> _16762;
                                    if (_16813)
                                    {
                                        float2 _16816 = _16806 * 2.0;
                                        _16761[0] = float2(3.0) - _16816;
                                        _16761[1] = float2(1.0) + _16816;
                                        _16762[0] = ((float2(2.0) - _16806) / _16761[0]) - float2(1.0);
                                        _16762[1] = (_16806 / _16761[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _16843 = _16806 * 3.0;
                                        _16761[0] = float2(4.0) - _16843;
                                        _16761[1] = float2(7.0);
                                        _16761[2] = float2(1.0) + _16843;
                                        _16762[0] = ((float2(3.0) - (_16806 * 2.0)) / _16761[0]) - float2(2.0);
                                        _16762[1] = (float2(3.0) + _16806) / _16761[1];
                                        _16762[2] = (_16806 / _16761[2]) + float2(2.0);
                                    }
                                    int _25335 = _16813 ? 2 : 3;
                                    int _23859;
                                    float _23862;
                                    _23862 = 0.0;
                                    _23859 = 0;
                                    float _23868;
                                    for (; _23859 < _25335; _23862 = _23868, _23859++)
                                    {
                                        _23868 = _23862;
                                        for (int _23865 = 0; _23865 < _25335; )
                                        {
                                            _23868 += ((_16761[_23865].x * _16761[_23859].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_16809 + float2(_16762[_23865].x, _16762[_23859].y)), _16619.xy, _16619.zw), _16522).xy, _16522));
                                            _23865++;
                                            continue;
                                        }
                                    }
                                    _23869 = _23862 * (_16813 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _23873 = _23869;
                                break;
                            } while(false);
                            _23875 = _23873;
                            break;
                        } while(false);
                        if (_23875 <= 0.0)
                        {
                            _23931 = float3(0.0);
                            break;
                        }
                        float3 _23877;
                        float3 _23878;
                        _23878 = float3(1.0);
                        _23877 = float3(0.0);
                        float3 _16361;
                        float3 _16981;
                        spvUnsafeArray<float2, 3> _17283;
                        spvUnsafeArray<float2, 3> _17284;
                        for (int _23876 = 0; _23876 < 4; _23878 = _16981, _23877 = _16361, _23876++)
                        {
                            float _16945 = (_3101[_23876] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _16952 = (-_16945) * _16945;
                            _16981 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16952 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16952 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16952 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16952 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16952 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16952 * 0.13495276868343353271484375));
                            float _23908;
                            do
                            {
                                float4 _17003 = _16475 * float4(_16327 + (_5589 * _3101[_23876]), 1.0);
                                float _17006 = _17003.x;
                                bool _17007 = _17006 < 0.0;
                                bool _17014;
                                if (!_17007)
                                {
                                    _17014 = _17006 > 1.0;
                                }
                                else
                                {
                                    _17014 = _17007;
                                }
                                bool _17021;
                                if (!_17014)
                                {
                                    _17021 = _17003.y < 0.0;
                                }
                                else
                                {
                                    _17021 = _17014;
                                }
                                bool _17028;
                                if (!_17021)
                                {
                                    _17028 = _17003.y > 1.0;
                                }
                                else
                                {
                                    _17028 = _17021;
                                }
                                if (_17028)
                                {
                                    _23908 = 1.0;
                                    break;
                                }
                                float _17065;
                                float2 _17041 = float2(float(_23856 & 1), float(_23856 >> 1)) * _362._m23.xy;
                                float _17044 = fast::min(_17003.z, 1.0);
                                float _23891;
                                do
                                {
                                    _17065 = _362._m25.z;
                                    if (_17065 <= 0.0)
                                    {
                                        _23891 = _362._m22.z;
                                        break;
                                    }
                                    _23891 = fast::max(_362._m25.w * (length(float3(_16475[0].x, _16475[1].x, _16475[2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _17115 = _17041 + (_17003.xy * _362._m23.xy);
                                float2 _17128 = _362._m22.xy * 0.5;
                                float4 _17141 = float4(_17041 + _17128, (_17041 + _362._m23.xy) - _17128);
                                float _23906;
                                do
                                {
                                    int _17158 = int(_17065);
                                    if (_17158 > 0)
                                    {
                                        float2 _17192 = _362._m22.xy * _23891;
                                        float _17194 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _17202 = 1.0 / float(_17158);
                                        float _23904;
                                        float _23905;
                                        float2 _23907;
                                        _23907 = float2(cos(_17194), sin(_17194));
                                        _23905 = 0.0;
                                        _23904 = 0.0;
                                        for (int _23903 = 0; _23903 < _17158; )
                                        {
                                            float _17213 = (float(_23903) + 0.5) * _17202;
                                            float _17220 = 1.0 - (0.5 * _17213);
                                            float2 _17230 = fast::clamp(_17115 + ((_23907 * sqrt(_17213)) * _17192), _17141.xy, _17141.zw);
                                            _23907 = float2((_23907.x * (-0.7373688220977783203125)) - (_23907.y * 0.675490319728851318359375), (_23907.x * 0.675490319728851318359375) + (_23907.y * (-0.7373688220977783203125)));
                                            _23905 += _17220;
                                            _23904 += (_17220 * spvDepthCast(_382).sample_compare(_382Smplr, float3(_17230, _17044).xy, _17044));
                                            _23903++;
                                            continue;
                                        }
                                        _23906 = _23904 / _23905;
                                        break;
                                    }
                                    float _23902;
                                    do
                                    {
                                        int _17299 = int(_362._m22.z);
                                        if (_17299 <= 0)
                                        {
                                            _23902 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_17115, _17141.xy, _17141.zw), _17044).xy, _17044);
                                            break;
                                        }
                                        float2 _17322 = (_17115 / _362._m22.xy) + float2(0.5);
                                        float2 _17323 = floor(_17322);
                                        float2 _17328 = _17322 - _17323;
                                        float2 _17331 = _17323 - float2(0.5);
                                        bool _17335 = _17299 == 1;
                                        if (_17335)
                                        {
                                            float2 _17338 = _17328 * 2.0;
                                            _17283[0] = float2(3.0) - _17338;
                                            _17283[1] = float2(1.0) + _17338;
                                            _17284[0] = ((float2(2.0) - _17328) / _17283[0]) - float2(1.0);
                                            _17284[1] = (_17328 / _17283[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17365 = _17328 * 3.0;
                                            _17283[0] = float2(4.0) - _17365;
                                            _17283[1] = float2(7.0);
                                            _17283[2] = float2(1.0) + _17365;
                                            _17284[0] = ((float2(3.0) - (_17328 * 2.0)) / _17283[0]) - float2(2.0);
                                            _17284[1] = (float2(3.0) + _17328) / _17283[1];
                                            _17284[2] = (_17328 / _17283[2]) + float2(2.0);
                                        }
                                        int _25337 = _17335 ? 2 : 3;
                                        int _23892;
                                        float _23895;
                                        _23895 = 0.0;
                                        _23892 = 0;
                                        float _23901;
                                        for (; _23892 < _25337; _23895 = _23901, _23892++)
                                        {
                                            _23901 = _23895;
                                            for (int _23898 = 0; _23898 < _25337; )
                                            {
                                                _23901 += ((_17283[_23898].x * _17283[_23892].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_17331 + float2(_17284[_23898].x, _17284[_23892].y)), _17141.xy, _17141.zw), _17044).xy, _17044));
                                                _23898++;
                                                continue;
                                            }
                                        }
                                        _23902 = _23895 * (_17335 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _23906 = _23902;
                                    break;
                                } while(false);
                                _23908 = _23906;
                                break;
                            } while(false);
                            _16361 = _23877 + ((_23878 - _16981) * _23908);
                        }
                        _23931 = _23877;
                        break;
                    } while(false);
                    _23932 = _23931;
                }
                else
                {
                    float _17467 = (1200.0 / _14514) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                    float _17474 = (-_17467) * _17467;
                    _23932 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17474 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17474 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17474 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17474 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17474 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17474 * 0.13495276868343353271484375));
                }
                float _14635 = dot(_5607, _5589);
                _24034 = _14588 + ((_23932 * _5638) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _14635) * fast::clamp(0.300000011920928955078125 - _14635, 0.0, 1.0)) * _23829) * 2.0));
            }
            else
            {
                _24034 = _14588;
            }
            float3 _24033;
            float3 _24045;
            if (_362._m13.w > 0.5)
            {
                float2 _17539 = fast::clamp(floor(gl_FragCoord.xy * _362._m12.xy), float2(0.0), _362._m13.xy - float2(1.0));
                uint _17567 = uint((((fast::clamp(floor((log2(fast::max(dot(_362._m11.xyz, in.m_2749) + _362._m11.w, 9.9999999747524270787835121154785e-07)) * _362._m12.z) + _362._m12.w), 0.0, _362._m13.z - 1.0) * _362._m13.y) + _17539.y) * _362._m13.x) + _17539.x);
                uint _17569 = _17567 >> uint(2);
                uint _17571 = _17567 & 3u;
                uint _17575 = _2878._m0[_17569][_17571] & 65535u;
                uint _17577 = _2878._m0[_17569][_17571] >> uint(16);
                float3 _24035;
                float3 _24076;
                _24076 = _14601;
                _24035 = _24034;
                float3 _14721;
                spvUnsafeArray<float2, 3> _18134;
                spvUnsafeArray<float2, 3> _18135;
                spvUnsafeArray<float2, 3> _18490;
                spvUnsafeArray<float2, 3> _18491;
                spvUnsafeArray<float2, 3> _19587;
                spvUnsafeArray<float2, 3> _19588;
                spvUnsafeArray<float2, 3> _19943;
                spvUnsafeArray<float2, 3> _19944;
                spvUnsafeArray<float2, 3> _20636;
                spvUnsafeArray<float2, 3> _20637;
                spvUnsafeArray<float2, 3> _20992;
                spvUnsafeArray<float2, 3> _20993;
                float3 _25134;
                for (uint _23964 = _17575; _23964 < (_17575 + _17577); _24076 = _14721, _24035 = _25134, _23964++)
                {
                    uint _17583 = _23964 / 3u;
                    uint _17596 = (_2899._m0[_17583 >> uint(2)][_17583 & 3u] >> ((_23964 - (_17583 * 3u)) * 10u)) & 1023u;
                    float3 _17613 = _2742._m0[_17596].xyz - in.m_2749;
                    float _17616 = dot(_17613, _17613);
                    float _17620 = _17616 * _2742._m0[_17596].w;
                    float _17625 = fast::clamp(1.0 - (_17620 * _17620), 0.0, 1.0);
                    float3 _17630 = _17613 * rsqrt(fast::max(_17616, 9.9999999392252902907785028219223e-09));
                    float _17648 = fast::clamp((dot(-_17630, _2784._m0[_17596].xyz) * _2776._m0[_17596].w) + _2784._m0[_17596].w, 0.0, 1.0);
                    float3 _17661 = _2776._m0[_17596].xyz * ((((_17625 * _17625) * _17648) * _17648) / fast::max(_17616, 9.9999997473787516355514526367188e-05));
                    float _24114;
                    if (_5612)
                    {
                        float _24113;
                        do
                        {
                            uint _17699 = uint(_362._m21.z);
                            if (_17596 < _17699)
                            {
                                float _17721 = _362._m26[_17596].z * fast::max((_362._m15[_17596] * float4(in.m_2749, 1.0)).w, 0.0);
                                float4 _17745 = _362._m15[_17596] * float4((in.m_2749 + (_5607 * (_17721 * _362._m25.x))) + (_17630 * (_17721 * _362._m25.y)), 1.0);
                                float _17747 = _17745.w;
                                if (_17747 <= 0.0)
                                {
                                    _24113 = 1.0;
                                    break;
                                }
                                float3 _17756 = _17745.xyz / float3(_17747);
                                float _17758 = _17756.x;
                                bool _17759 = _17758 < 0.0;
                                bool _17766;
                                if (!_17759)
                                {
                                    _17766 = _17758 > 1.0;
                                }
                                else
                                {
                                    _17766 = _17759;
                                }
                                bool _17773;
                                if (!_17766)
                                {
                                    _17773 = _17756.y < 0.0;
                                }
                                else
                                {
                                    _17773 = _17766;
                                }
                                bool _17780;
                                if (!_17773)
                                {
                                    _17780 = _17756.y > 1.0;
                                }
                                else
                                {
                                    _17780 = _17773;
                                }
                                bool _17787;
                                if (!_17780)
                                {
                                    _17787 = _17756.z > 1.0;
                                }
                                else
                                {
                                    _17787 = _17780;
                                }
                                if (_17787)
                                {
                                    _24113 = 1.0;
                                    break;
                                }
                                float _17793 = _17756.z;
                                float2 _17966 = _362._m26[_17596].xy + (_17756.xy * _362._m23.zw);
                                float2 _17979 = _362._m22.xy * 0.5;
                                float4 _17992 = float4(_362._m26[_17596].xy + _17979, (_362._m26[_17596].xy + _362._m23.zw) - _17979);
                                float _24111;
                                do
                                {
                                    int _18009 = int(_362._m25.z);
                                    if (_18009 > 0)
                                    {
                                        float2 _18043 = _362._m22.xy * _362._m25.w;
                                        float _18045 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18053 = 1.0 / float(_18009);
                                        float _24109;
                                        float _24110;
                                        float2 _24112;
                                        _24112 = float2(cos(_18045), sin(_18045));
                                        _24110 = 0.0;
                                        _24109 = 0.0;
                                        for (int _24108 = 0; _24108 < _18009; )
                                        {
                                            float _18064 = (float(_24108) + 0.5) * _18053;
                                            float2 _18068 = _24112 * sqrt(_18064);
                                            float _18071 = 1.0 - (0.5 * _18064);
                                            _24112 = float2((_24112.x * (-0.7373688220977783203125)) - (_24112.y * 0.675490319728851318359375), (_24112.x * 0.675490319728851318359375) + (_24112.y * (-0.7373688220977783203125)));
                                            _24110 += _18071;
                                            _24109 += (_18071 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_17966 + (_18068 * _18043), _17992.xy, _17992.zw), _17793).xy, _17793));
                                            _24108++;
                                            continue;
                                        }
                                        _24111 = _24109 / _24110;
                                        break;
                                    }
                                    float _24107;
                                    do
                                    {
                                        int _18150 = int(_362._m22.z);
                                        if (_18150 <= 0)
                                        {
                                            float2 _18160 = fast::clamp(_17966, _17992.xy, _17992.zw);
                                            _24107 = spvDepthCast(_382).sample_compare(_382Smplr, float3(_18160, _17793).xy, _17793);
                                            break;
                                        }
                                        float2 _18173 = (_17966 / _362._m22.xy) + float2(0.5);
                                        float2 _18174 = floor(_18173);
                                        float2 _18179 = _18173 - _18174;
                                        float2 _18182 = _18174 - float2(0.5);
                                        bool _18186 = _18150 == 1;
                                        if (_18186)
                                        {
                                            float2 _18189 = _18179 * 2.0;
                                            _18134[0] = float2(3.0) - _18189;
                                            _18134[1] = float2(1.0) + _18189;
                                            _18135[0] = ((float2(2.0) - _18179) / _18134[0]) - float2(1.0);
                                            _18135[1] = (_18179 / _18134[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18216 = _18179 * 3.0;
                                            _18134[0] = float2(4.0) - _18216;
                                            _18134[1] = float2(7.0);
                                            _18134[2] = float2(1.0) + _18216;
                                            _18135[0] = ((float2(3.0) - (_18179 * 2.0)) / _18134[0]) - float2(2.0);
                                            _18135[1] = (float2(3.0) + _18179) / _18134[1];
                                            _18135[2] = (_18179 / _18134[2]) + float2(2.0);
                                        }
                                        int _25339 = _18186 ? 2 : 3;
                                        int _24097;
                                        float _24100;
                                        _24100 = 0.0;
                                        _24097 = 0;
                                        float _24106;
                                        for (; _24097 < _25339; _24100 = _24106, _24097++)
                                        {
                                            _24106 = _24100;
                                            for (int _24103 = 0; _24103 < _25339; )
                                            {
                                                _24106 += ((_18134[_24103].x * _18134[_24097].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_18182 + float2(_18135[_24103].x, _18135[_24097].y)), _17992.xy, _17992.zw), _17793).xy, _17793));
                                                _24103++;
                                                continue;
                                            }
                                        }
                                        _24107 = _24100 * (_18186 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24111 = _24107;
                                    break;
                                } while(false);
                                _24113 = _24111;
                                break;
                            }
                            uint _17805 = _17596 - _17699;
                            if (_17805 >= uint(_362._m21.w))
                            {
                                _24113 = 1.0;
                                break;
                            }
                            float _17826 = _362._m27[_17805].w * length(in.m_2749 - _362._m27[_17805].xyz);
                            float3 _17844 = ((in.m_2749 + (_5607 * (_17826 * _362._m25.x))) + (_17630 * (_17826 * _362._m25.y))) - _362._m27[_17805].xyz;
                            float3 _17846 = abs(_17844);
                            float _17848 = _17846.x;
                            float _17850 = _17846.y;
                            bool _17851 = _17848 >= _17850;
                            bool _17859;
                            if (_17851)
                            {
                                _17859 = _17848 >= _17846.z;
                            }
                            else
                            {
                                _17859 = _17851;
                            }
                            float _24077;
                            int _24079;
                            if (_17859)
                            {
                                _24079 = (_17844.x > 0.0) ? 0 : 1;
                                _24077 = _17848;
                            }
                            else
                            {
                                float _17871 = _17846.z;
                                bool _17872 = _17850 >= _17871;
                                int _24080;
                                if (_17872)
                                {
                                    _24080 = (_17844.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _24080 = (_17844.z > 0.0) ? 4 : 5;
                                }
                                _24079 = _24080;
                                _24077 = _17872 ? _17850 : _17871;
                            }
                            if (_24077 <= 0.0)
                            {
                                _24113 = 1.0;
                                break;
                            }
                            float2 _17909 = float2(dot(_17844, _1344[_24079]), dot(_17844, _1353[_24079])) / float2(_24077 * _362._m24.z);
                            float _17916 = _362._m28[_17805].z + (_362._m28[_17805].w / _24077);
                            if (_17916 > 1.0)
                            {
                                _24113 = 1.0;
                                break;
                            }
                            float2 _17934 = _362._m28[_17805].xy + (float2(float(spvSMod(_24079, 3)), float(_24079 / 3)) * _362._m24.xy);
                            float2 _18322 = _17934 + (float2(0.5 + (0.5 * _17909.x), 0.5 - (0.5 * _17909.y)) * _362._m24.xy);
                            float2 _18335 = _362._m22.xy * 0.5;
                            float4 _18348 = float4(_17934 + _18335, (_17934 + _362._m24.xy) - _18335);
                            float _24095;
                            do
                            {
                                int _18365 = int(_362._m25.z);
                                if (_18365 > 0)
                                {
                                    float2 _18399 = _362._m22.xy * _362._m25.w;
                                    float _18401 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18409 = 1.0 / float(_18365);
                                    float _24093;
                                    float _24094;
                                    float2 _24096;
                                    _24096 = float2(cos(_18401), sin(_18401));
                                    _24094 = 0.0;
                                    _24093 = 0.0;
                                    for (int _24092 = 0; _24092 < _18365; )
                                    {
                                        float _18420 = (float(_24092) + 0.5) * _18409;
                                        float2 _18424 = _24096 * sqrt(_18420);
                                        float _18427 = 1.0 - (0.5 * _18420);
                                        _24096 = float2((_24096.x * (-0.7373688220977783203125)) - (_24096.y * 0.675490319728851318359375), (_24096.x * 0.675490319728851318359375) + (_24096.y * (-0.7373688220977783203125)));
                                        _24094 += _18427;
                                        _24093 += (_18427 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_18322 + (_18424 * _18399), _18348.xy, _18348.zw), _17916).xy, _17916));
                                        _24092++;
                                        continue;
                                    }
                                    _24095 = _24093 / _24094;
                                    break;
                                }
                                float _24091;
                                do
                                {
                                    int _18506 = int(_362._m22.z);
                                    if (_18506 <= 0)
                                    {
                                        _24091 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_18322, _18348.xy, _18348.zw), _17916).xy, _17916);
                                        break;
                                    }
                                    float2 _18529 = (_18322 / _362._m22.xy) + float2(0.5);
                                    float2 _18530 = floor(_18529);
                                    float2 _18535 = _18529 - _18530;
                                    float2 _18538 = _18530 - float2(0.5);
                                    bool _18542 = _18506 == 1;
                                    if (_18542)
                                    {
                                        float2 _18545 = _18535 * 2.0;
                                        _18490[0] = float2(3.0) - _18545;
                                        _18490[1] = float2(1.0) + _18545;
                                        _18491[0] = ((float2(2.0) - _18535) / _18490[0]) - float2(1.0);
                                        _18491[1] = (_18535 / _18490[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18572 = _18535 * 3.0;
                                        _18490[0] = float2(4.0) - _18572;
                                        _18490[1] = float2(7.0);
                                        _18490[2] = float2(1.0) + _18572;
                                        _18491[0] = ((float2(3.0) - (_18535 * 2.0)) / _18490[0]) - float2(2.0);
                                        _18491[1] = (float2(3.0) + _18535) / _18490[1];
                                        _18491[2] = (_18535 / _18490[2]) + float2(2.0);
                                    }
                                    int _25342 = _18542 ? 2 : 3;
                                    int _24081;
                                    float _24084;
                                    _24084 = 0.0;
                                    _24081 = 0;
                                    float _24090;
                                    for (; _24081 < _25342; _24084 = _24090, _24081++)
                                    {
                                        _24090 = _24084;
                                        for (int _24087 = 0; _24087 < _25342; )
                                        {
                                            _24090 += ((_18490[_24087].x * _18490[_24081].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_18538 + float2(_18491[_24087].x, _18491[_24081].y)), _18348.xy, _18348.zw), _17916).xy, _17916));
                                            _24087++;
                                            continue;
                                        }
                                    }
                                    _24091 = _24084 * (_18542 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24095 = _24091;
                                break;
                            } while(false);
                            _24113 = _24095;
                            break;
                        } while(false);
                        _24114 = _24113;
                    }
                    else
                    {
                        _24114 = 1.0;
                    }
                    float _14685 = dot(_23839, _17630);
                    float3 _14689 = float3(dot(_23837, _17630), _14685, dot(_23841, _17630));
                    float3 _24117;
                    if (_14490)
                    {
                        float3 _18676 = fast::clamp(_14689, float3(-1.0), float3(1.0));
                        float3 _18683 = sqrt(fast::max(float3(1.0) - (_18676 * _18676), float3(0.0)));
                        float3 _24116;
                        _24116 = float3(0.0);
                        for (int _24115 = 0; _24115 < 2; )
                        {
                            _24116 += ((((fast::max(_18676, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_18676 * _3248[_24115]) - (_18683 * _3255[_24115]), float3(0.0)) + fast::max((_18676 * _3248[_24115]) + (_18683 * _3255[_24115]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_18676 * _3261[_24115]) - (_18683 * _3268[_24115]), float3(0.0)) + fast::max((_18676 * _3261[_24115]) + (_18683 * _3268[_24115]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24115 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _24115++;
                            continue;
                        }
                        _24117 = mix(fast::max(_14689, float3(0.0)), _24116, _14474);
                    }
                    else
                    {
                        _24117 = float3(fast::max(_14685, 0.0));
                    }
                    float3 _14708 = _24035 + ((_24117 * _17661) * _24114);
                    float3 _24165;
                    do
                    {
                        float3 _18793 = fast::normalize(_17630 + _5596);
                        float _18797 = fast::clamp(dot(_23828, _17630), 0.0, 1.0);
                        if (_18797 <= 0.0)
                        {
                            _24165 = float3(0.0);
                            break;
                        }
                        float _18805 = fast::clamp(dot(_23828, _18793), 0.0, 1.0);
                        float _18816 = fast::clamp(_23826 * _2994._m2.x, 0.04500000178813934326171875, 1.0);
                        float _18819 = _18816 * _18816;
                        float _18879 = _18819 * _18819;
                        float _18882 = _18805 * _18805;
                        float _18886 = (_18882 * (_18879 - 1.0)) + 1.0;
                        float _18904 = _14460 * _14460;
                        float _18906 = 1.0 - _18879;
                        float _18915 = _18797 * _18797;
                        float _18827 = (_18879 / ((3.1415927410125732421875 * _18886) * _18886)) * (0.5 / fast::max((_18797 * sqrt((_18904 * _18906) + _18879)) + (_14460 * sqrt((_18915 * _18906) + _18879)), 9.9999997473787516355514526367188e-06));
                        float _24164;
                        if (_2994._m2.w > 0.5)
                        {
                            float _18836 = fast::clamp(_23826 * _2994._m2.y, 0.04500000178813934326171875, 1.0);
                            float _18839 = _18836 * _18836;
                            float _18934 = _18839 * _18839;
                            float _18941 = (_18882 * (_18934 - 1.0)) + 1.0;
                            float _18961 = 1.0 - _18934;
                            _24164 = mix(_18827, (_18934 / ((3.1415927410125732421875 * _18941) * _18941)) * (0.5 / fast::max((_18797 * sqrt((_18904 * _18961) + _18934)) + (_14460 * sqrt((_18915 * _18961) + _18934)), 9.9999997473787516355514526367188e-06)), _2994._m2.z);
                        }
                        else
                        {
                            _24164 = _18827;
                        }
                        _24165 = (_14468 + ((float3(1.0) - _14468) * powr(1.0 - fast::clamp(dot(_5596, _18793), 0.0, 1.0), 5.0))) * ((_24164 * 3.1415927410125732421875) * _18797);
                        break;
                    } while(false);
                    _14721 = _24076 + ((_24165 * _17661) * _24114);
                    bool _14730;
                    if (_14500)
                    {
                        _14730 = dot(_5607, _17630) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _14730 = _14500;
                    }
                    if (_14730)
                    {
                        float3 _24309;
                        if (_5612)
                        {
                            float3 _24308;
                            do
                            {
                                if (_17596 >= uint(_362._m21.z + _362._m21.w))
                                {
                                    float _19078 = (1200.0 / _14514) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                                    float _19085 = (-_19078) * _19078;
                                    _24308 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_19085 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_19085 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_19085 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_19085 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_19085 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_19085 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _19152;
                                bool _19155;
                                float3 _19023 = in.m_2749 - (_5607 * 0.0040000001899898052215576171875);
                                float3 _19027 = _19023 + (_17630 * 0.0199999995529651641845703125);
                                float _24227;
                                do
                                {
                                    _19152 = uint(_362._m21.z);
                                    _19155 = _17596 < _19152;
                                    if (_19155)
                                    {
                                        float _19174 = _362._m26[_17596].z * fast::max((_362._m15[_17596] * float4(_19027, 1.0)).w, 0.0);
                                        float4 _19198 = _362._m15[_17596] * float4((_19027 + (_5607 * (_19174 * _362._m25.x))) + (_17630 * (_19174 * _362._m25.y)), 1.0);
                                        float _19200 = _19198.w;
                                        if (_19200 <= 0.0)
                                        {
                                            _24227 = 1.0;
                                            break;
                                        }
                                        float3 _19209 = _19198.xyz / float3(_19200);
                                        float _19211 = _19209.x;
                                        bool _19212 = _19211 < 0.0;
                                        bool _19219;
                                        if (!_19212)
                                        {
                                            _19219 = _19211 > 1.0;
                                        }
                                        else
                                        {
                                            _19219 = _19212;
                                        }
                                        bool _19226;
                                        if (!_19219)
                                        {
                                            _19226 = _19209.y < 0.0;
                                        }
                                        else
                                        {
                                            _19226 = _19219;
                                        }
                                        bool _19233;
                                        if (!_19226)
                                        {
                                            _19233 = _19209.y > 1.0;
                                        }
                                        else
                                        {
                                            _19233 = _19226;
                                        }
                                        bool _19240;
                                        if (!_19233)
                                        {
                                            _19240 = _19209.z > 1.0;
                                        }
                                        else
                                        {
                                            _19240 = _19233;
                                        }
                                        if (_19240)
                                        {
                                            _24227 = 1.0;
                                            break;
                                        }
                                        float _19246 = _19209.z;
                                        float2 _19419 = _362._m26[_17596].xy + (_19209.xy * _362._m23.zw);
                                        float2 _19432 = _362._m22.xy * 0.5;
                                        float4 _19445 = float4(_362._m26[_17596].xy + _19432, (_362._m26[_17596].xy + _362._m23.zw) - _19432);
                                        float _24225;
                                        do
                                        {
                                            int _19462 = int(_362._m25.z);
                                            if (_19462 > 0)
                                            {
                                                float2 _19496 = _362._m22.xy * _362._m25.w;
                                                float _19498 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _19506 = 1.0 / float(_19462);
                                                float _24223;
                                                float _24224;
                                                float2 _24226;
                                                _24226 = float2(cos(_19498), sin(_19498));
                                                _24224 = 0.0;
                                                _24223 = 0.0;
                                                for (int _24222 = 0; _24222 < _19462; )
                                                {
                                                    float _19517 = (float(_24222) + 0.5) * _19506;
                                                    float2 _19521 = _24226 * sqrt(_19517);
                                                    float _19524 = 1.0 - (0.5 * _19517);
                                                    _24226 = float2((_24226.x * (-0.7373688220977783203125)) - (_24226.y * 0.675490319728851318359375), (_24226.x * 0.675490319728851318359375) + (_24226.y * (-0.7373688220977783203125)));
                                                    _24224 += _19524;
                                                    _24223 += (_19524 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19419 + (_19521 * _19496), _19445.xy, _19445.zw), _19246).xy, _19246));
                                                    _24222++;
                                                    continue;
                                                }
                                                _24225 = _24223 / _24224;
                                                break;
                                            }
                                            float _24221;
                                            do
                                            {
                                                int _19603 = int(_362._m22.z);
                                                if (_19603 <= 0)
                                                {
                                                    _24221 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19419, _19445.xy, _19445.zw), _19246).xy, _19246);
                                                    break;
                                                }
                                                float2 _19626 = (_19419 / _362._m22.xy) + float2(0.5);
                                                float2 _19627 = floor(_19626);
                                                float2 _19632 = _19626 - _19627;
                                                float2 _19635 = _19627 - float2(0.5);
                                                bool _19639 = _19603 == 1;
                                                if (_19639)
                                                {
                                                    float2 _19642 = _19632 * 2.0;
                                                    _19587[0] = float2(3.0) - _19642;
                                                    _19587[1] = float2(1.0) + _19642;
                                                    _19588[0] = ((float2(2.0) - _19632) / _19587[0]) - float2(1.0);
                                                    _19588[1] = (_19632 / _19587[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _19669 = _19632 * 3.0;
                                                    _19587[0] = float2(4.0) - _19669;
                                                    _19587[1] = float2(7.0);
                                                    _19587[2] = float2(1.0) + _19669;
                                                    _19588[0] = ((float2(3.0) - (_19632 * 2.0)) / _19587[0]) - float2(2.0);
                                                    _19588[1] = (float2(3.0) + _19632) / _19587[1];
                                                    _19588[2] = (_19632 / _19587[2]) + float2(2.0);
                                                }
                                                int _25344 = _19639 ? 2 : 3;
                                                int _24211;
                                                float _24214;
                                                _24214 = 0.0;
                                                _24211 = 0;
                                                float _24220;
                                                for (; _24211 < _25344; _24214 = _24220, _24211++)
                                                {
                                                    _24220 = _24214;
                                                    for (int _24217 = 0; _24217 < _25344; )
                                                    {
                                                        _24220 += ((_19587[_24217].x * _19587[_24211].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_19635 + float2(_19588[_24217].x, _19588[_24211].y)), _19445.xy, _19445.zw), _19246).xy, _19246));
                                                        _24217++;
                                                        continue;
                                                    }
                                                }
                                                _24221 = _24214 * (_19639 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24225 = _24221;
                                            break;
                                        } while(false);
                                        _24227 = _24225;
                                        break;
                                    }
                                    uint _19258 = _17596 - _19152;
                                    if (_19258 >= uint(_362._m21.w))
                                    {
                                        _24227 = 1.0;
                                        break;
                                    }
                                    float _19279 = _362._m27[_19258].w * length(_19027 - _362._m27[_19258].xyz);
                                    float3 _19297 = ((_19027 + (_5607 * (_19279 * _362._m25.x))) + (_17630 * (_19279 * _362._m25.y))) - _362._m27[_19258].xyz;
                                    float3 _19299 = abs(_19297);
                                    float _19301 = _19299.x;
                                    float _19303 = _19299.y;
                                    bool _19304 = _19301 >= _19303;
                                    bool _19312;
                                    if (_19304)
                                    {
                                        _19312 = _19301 >= _19299.z;
                                    }
                                    else
                                    {
                                        _19312 = _19304;
                                    }
                                    float _24191;
                                    int _24193;
                                    if (_19312)
                                    {
                                        _24193 = (_19297.x > 0.0) ? 0 : 1;
                                        _24191 = _19301;
                                    }
                                    else
                                    {
                                        float _19324 = _19299.z;
                                        bool _19325 = _19303 >= _19324;
                                        int _24194;
                                        if (_19325)
                                        {
                                            _24194 = (_19297.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _24194 = (_19297.z > 0.0) ? 4 : 5;
                                        }
                                        _24193 = _24194;
                                        _24191 = _19325 ? _19303 : _19324;
                                    }
                                    if (_24191 <= 0.0)
                                    {
                                        _24227 = 1.0;
                                        break;
                                    }
                                    float2 _19362 = float2(dot(_19297, _1344[_24193]), dot(_19297, _1353[_24193])) / float2(_24191 * _362._m24.z);
                                    float _19369 = _362._m28[_19258].z + (_362._m28[_19258].w / _24191);
                                    if (_19369 > 1.0)
                                    {
                                        _24227 = 1.0;
                                        break;
                                    }
                                    float2 _19387 = _362._m28[_19258].xy + (float2(float(spvSMod(_24193, 3)), float(_24193 / 3)) * _362._m24.xy);
                                    float2 _19775 = _19387 + (float2(0.5 + (0.5 * _19362.x), 0.5 - (0.5 * _19362.y)) * _362._m24.xy);
                                    float2 _19788 = _362._m22.xy * 0.5;
                                    float4 _19801 = float4(_19387 + _19788, (_19387 + _362._m24.xy) - _19788);
                                    float _24209;
                                    do
                                    {
                                        int _19818 = int(_362._m25.z);
                                        if (_19818 > 0)
                                        {
                                            float2 _19852 = _362._m22.xy * _362._m25.w;
                                            float _19854 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _19862 = 1.0 / float(_19818);
                                            float _24207;
                                            float _24208;
                                            float2 _24210;
                                            _24210 = float2(cos(_19854), sin(_19854));
                                            _24208 = 0.0;
                                            _24207 = 0.0;
                                            for (int _24206 = 0; _24206 < _19818; )
                                            {
                                                float _19873 = (float(_24206) + 0.5) * _19862;
                                                float2 _19877 = _24210 * sqrt(_19873);
                                                float _19880 = 1.0 - (0.5 * _19873);
                                                _24210 = float2((_24210.x * (-0.7373688220977783203125)) - (_24210.y * 0.675490319728851318359375), (_24210.x * 0.675490319728851318359375) + (_24210.y * (-0.7373688220977783203125)));
                                                _24208 += _19880;
                                                _24207 += (_19880 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19775 + (_19877 * _19852), _19801.xy, _19801.zw), _19369).xy, _19369));
                                                _24206++;
                                                continue;
                                            }
                                            _24209 = _24207 / _24208;
                                            break;
                                        }
                                        float _24205;
                                        do
                                        {
                                            int _19959 = int(_362._m22.z);
                                            if (_19959 <= 0)
                                            {
                                                _24205 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19775, _19801.xy, _19801.zw), _19369).xy, _19369);
                                                break;
                                            }
                                            float2 _19982 = (_19775 / _362._m22.xy) + float2(0.5);
                                            float2 _19983 = floor(_19982);
                                            float2 _19988 = _19982 - _19983;
                                            float2 _19991 = _19983 - float2(0.5);
                                            bool _19995 = _19959 == 1;
                                            if (_19995)
                                            {
                                                float2 _19998 = _19988 * 2.0;
                                                _19943[0] = float2(3.0) - _19998;
                                                _19943[1] = float2(1.0) + _19998;
                                                _19944[0] = ((float2(2.0) - _19988) / _19943[0]) - float2(1.0);
                                                _19944[1] = (_19988 / _19943[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _20025 = _19988 * 3.0;
                                                _19943[0] = float2(4.0) - _20025;
                                                _19943[1] = float2(7.0);
                                                _19943[2] = float2(1.0) + _20025;
                                                _19944[0] = ((float2(3.0) - (_19988 * 2.0)) / _19943[0]) - float2(2.0);
                                                _19944[1] = (float2(3.0) + _19988) / _19943[1];
                                                _19944[2] = (_19988 / _19943[2]) + float2(2.0);
                                            }
                                            int _25347 = _19995 ? 2 : 3;
                                            int _24195;
                                            float _24198;
                                            _24198 = 0.0;
                                            _24195 = 0;
                                            float _24204;
                                            for (; _24195 < _25347; _24198 = _24204, _24195++)
                                            {
                                                _24204 = _24198;
                                                for (int _24201 = 0; _24201 < _25347; )
                                                {
                                                    _24204 += ((_19943[_24201].x * _19943[_24195].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_19991 + float2(_19944[_24201].x, _19944[_24195].y)), _19801.xy, _19801.zw), _19369).xy, _19369));
                                                    _24201++;
                                                    continue;
                                                }
                                            }
                                            _24205 = _24198 * (_19995 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _24209 = _24205;
                                        break;
                                    } while(false);
                                    _24227 = _24209;
                                    break;
                                } while(false);
                                if (_24227 <= 0.0)
                                {
                                    _24308 = float3(0.0);
                                    break;
                                }
                                float3 _24229;
                                float3 _24230;
                                _24230 = float3(1.0);
                                _24229 = float3(0.0);
                                float3 _19061;
                                float3 _20163;
                                for (int _24228 = 0; _24228 < 4; _24230 = _20163, _24229 = _19061, _24228++)
                                {
                                    float _20127 = (_3101[_24228] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                                    float _20134 = (-_20127) * _20127;
                                    _20163 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20134 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20134 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20134 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20134 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20134 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20134 * 0.13495276868343353271484375));
                                    float3 _19054 = _19023 + (_17630 * _3101[_24228]);
                                    float _24267;
                                    do
                                    {
                                        if (_19155)
                                        {
                                            float _20223 = _362._m26[_17596].z * fast::max((_362._m15[_17596] * float4(_19054, 1.0)).w, 0.0);
                                            float4 _20247 = _362._m15[_17596] * float4((_19054 + (_5607 * (_20223 * _362._m25.x))) + (_17630 * (_20223 * _362._m25.y)), 1.0);
                                            float _20249 = _20247.w;
                                            if (_20249 <= 0.0)
                                            {
                                                _24267 = 1.0;
                                                break;
                                            }
                                            float3 _20258 = _20247.xyz / float3(_20249);
                                            float _20260 = _20258.x;
                                            bool _20261 = _20260 < 0.0;
                                            bool _20268;
                                            if (!_20261)
                                            {
                                                _20268 = _20260 > 1.0;
                                            }
                                            else
                                            {
                                                _20268 = _20261;
                                            }
                                            bool _20275;
                                            if (!_20268)
                                            {
                                                _20275 = _20258.y < 0.0;
                                            }
                                            else
                                            {
                                                _20275 = _20268;
                                            }
                                            bool _20282;
                                            if (!_20275)
                                            {
                                                _20282 = _20258.y > 1.0;
                                            }
                                            else
                                            {
                                                _20282 = _20275;
                                            }
                                            bool _20289;
                                            if (!_20282)
                                            {
                                                _20289 = _20258.z > 1.0;
                                            }
                                            else
                                            {
                                                _20289 = _20282;
                                            }
                                            if (_20289)
                                            {
                                                _24267 = 1.0;
                                                break;
                                            }
                                            float _20295 = _20258.z;
                                            float2 _20468 = _362._m26[_17596].xy + (_20258.xy * _362._m23.zw);
                                            float2 _20481 = _362._m22.xy * 0.5;
                                            float4 _20494 = float4(_362._m26[_17596].xy + _20481, (_362._m26[_17596].xy + _362._m23.zw) - _20481);
                                            float _24265;
                                            do
                                            {
                                                int _20511 = int(_362._m25.z);
                                                if (_20511 > 0)
                                                {
                                                    float2 _20545 = _362._m22.xy * _362._m25.w;
                                                    float _20547 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _20555 = 1.0 / float(_20511);
                                                    float _24263;
                                                    float _24264;
                                                    float2 _24266;
                                                    _24266 = float2(cos(_20547), sin(_20547));
                                                    _24264 = 0.0;
                                                    _24263 = 0.0;
                                                    for (int _24262 = 0; _24262 < _20511; )
                                                    {
                                                        float _20566 = (float(_24262) + 0.5) * _20555;
                                                        float2 _20570 = _24266 * sqrt(_20566);
                                                        float _20573 = 1.0 - (0.5 * _20566);
                                                        _24266 = float2((_24266.x * (-0.7373688220977783203125)) - (_24266.y * 0.675490319728851318359375), (_24266.x * 0.675490319728851318359375) + (_24266.y * (-0.7373688220977783203125)));
                                                        _24264 += _20573;
                                                        _24263 += (_20573 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20468 + (_20570 * _20545), _20494.xy, _20494.zw), _20295).xy, _20295));
                                                        _24262++;
                                                        continue;
                                                    }
                                                    _24265 = _24263 / _24264;
                                                    break;
                                                }
                                                float _24261;
                                                do
                                                {
                                                    int _20652 = int(_362._m22.z);
                                                    if (_20652 <= 0)
                                                    {
                                                        _24261 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20468, _20494.xy, _20494.zw), _20295).xy, _20295);
                                                        break;
                                                    }
                                                    float2 _20675 = (_20468 / _362._m22.xy) + float2(0.5);
                                                    float2 _20676 = floor(_20675);
                                                    float2 _20681 = _20675 - _20676;
                                                    float2 _20684 = _20676 - float2(0.5);
                                                    bool _20688 = _20652 == 1;
                                                    if (_20688)
                                                    {
                                                        float2 _20691 = _20681 * 2.0;
                                                        _20636[0] = float2(3.0) - _20691;
                                                        _20636[1] = float2(1.0) + _20691;
                                                        _20637[0] = ((float2(2.0) - _20681) / _20636[0]) - float2(1.0);
                                                        _20637[1] = (_20681 / _20636[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _20718 = _20681 * 3.0;
                                                        _20636[0] = float2(4.0) - _20718;
                                                        _20636[1] = float2(7.0);
                                                        _20636[2] = float2(1.0) + _20718;
                                                        _20637[0] = ((float2(3.0) - (_20681 * 2.0)) / _20636[0]) - float2(2.0);
                                                        _20637[1] = (float2(3.0) + _20681) / _20636[1];
                                                        _20637[2] = (_20681 / _20636[2]) + float2(2.0);
                                                    }
                                                    int _25349 = _20688 ? 2 : 3;
                                                    int _24251;
                                                    float _24254;
                                                    _24254 = 0.0;
                                                    _24251 = 0;
                                                    float _24260;
                                                    for (; _24251 < _25349; _24254 = _24260, _24251++)
                                                    {
                                                        _24260 = _24254;
                                                        for (int _24257 = 0; _24257 < _25349; )
                                                        {
                                                            _24260 += ((_20636[_24257].x * _20636[_24251].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_20684 + float2(_20637[_24257].x, _20637[_24251].y)), _20494.xy, _20494.zw), _20295).xy, _20295));
                                                            _24257++;
                                                            continue;
                                                        }
                                                    }
                                                    _24261 = _24254 * (_20688 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _24265 = _24261;
                                                break;
                                            } while(false);
                                            _24267 = _24265;
                                            break;
                                        }
                                        uint _20307 = _17596 - _19152;
                                        if (_20307 >= uint(_362._m21.w))
                                        {
                                            _24267 = 1.0;
                                            break;
                                        }
                                        float _20328 = _362._m27[_20307].w * length(_19054 - _362._m27[_20307].xyz);
                                        float3 _20346 = ((_19054 + (_5607 * (_20328 * _362._m25.x))) + (_17630 * (_20328 * _362._m25.y))) - _362._m27[_20307].xyz;
                                        float3 _20348 = abs(_20346);
                                        float _20350 = _20348.x;
                                        float _20352 = _20348.y;
                                        bool _20353 = _20350 >= _20352;
                                        bool _20361;
                                        if (_20353)
                                        {
                                            _20361 = _20350 >= _20348.z;
                                        }
                                        else
                                        {
                                            _20361 = _20353;
                                        }
                                        float _24231;
                                        int _24233;
                                        if (_20361)
                                        {
                                            _24233 = (_20346.x > 0.0) ? 0 : 1;
                                            _24231 = _20350;
                                        }
                                        else
                                        {
                                            float _20373 = _20348.z;
                                            bool _20374 = _20352 >= _20373;
                                            int _24234;
                                            if (_20374)
                                            {
                                                _24234 = (_20346.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _24234 = (_20346.z > 0.0) ? 4 : 5;
                                            }
                                            _24233 = _24234;
                                            _24231 = _20374 ? _20352 : _20373;
                                        }
                                        if (_24231 <= 0.0)
                                        {
                                            _24267 = 1.0;
                                            break;
                                        }
                                        float2 _20411 = float2(dot(_20346, _1344[_24233]), dot(_20346, _1353[_24233])) / float2(_24231 * _362._m24.z);
                                        float _20418 = _362._m28[_20307].z + (_362._m28[_20307].w / _24231);
                                        if (_20418 > 1.0)
                                        {
                                            _24267 = 1.0;
                                            break;
                                        }
                                        float2 _20436 = _362._m28[_20307].xy + (float2(float(spvSMod(_24233, 3)), float(_24233 / 3)) * _362._m24.xy);
                                        float2 _20824 = _20436 + (float2(0.5 + (0.5 * _20411.x), 0.5 - (0.5 * _20411.y)) * _362._m24.xy);
                                        float2 _20837 = _362._m22.xy * 0.5;
                                        float4 _20850 = float4(_20436 + _20837, (_20436 + _362._m24.xy) - _20837);
                                        float _24249;
                                        do
                                        {
                                            int _20867 = int(_362._m25.z);
                                            if (_20867 > 0)
                                            {
                                                float2 _20901 = _362._m22.xy * _362._m25.w;
                                                float _20903 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _20911 = 1.0 / float(_20867);
                                                float _24247;
                                                float _24248;
                                                float2 _24250;
                                                _24250 = float2(cos(_20903), sin(_20903));
                                                _24248 = 0.0;
                                                _24247 = 0.0;
                                                for (int _24246 = 0; _24246 < _20867; )
                                                {
                                                    float _20922 = (float(_24246) + 0.5) * _20911;
                                                    float2 _20926 = _24250 * sqrt(_20922);
                                                    float _20929 = 1.0 - (0.5 * _20922);
                                                    _24250 = float2((_24250.x * (-0.7373688220977783203125)) - (_24250.y * 0.675490319728851318359375), (_24250.x * 0.675490319728851318359375) + (_24250.y * (-0.7373688220977783203125)));
                                                    _24248 += _20929;
                                                    _24247 += (_20929 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20824 + (_20926 * _20901), _20850.xy, _20850.zw), _20418).xy, _20418));
                                                    _24246++;
                                                    continue;
                                                }
                                                _24249 = _24247 / _24248;
                                                break;
                                            }
                                            float _24245;
                                            do
                                            {
                                                int _21008 = int(_362._m22.z);
                                                if (_21008 <= 0)
                                                {
                                                    _24245 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20824, _20850.xy, _20850.zw), _20418).xy, _20418);
                                                    break;
                                                }
                                                float2 _21031 = (_20824 / _362._m22.xy) + float2(0.5);
                                                float2 _21032 = floor(_21031);
                                                float2 _21037 = _21031 - _21032;
                                                float2 _21040 = _21032 - float2(0.5);
                                                bool _21044 = _21008 == 1;
                                                if (_21044)
                                                {
                                                    float2 _21047 = _21037 * 2.0;
                                                    _20992[0] = float2(3.0) - _21047;
                                                    _20992[1] = float2(1.0) + _21047;
                                                    _20993[0] = ((float2(2.0) - _21037) / _20992[0]) - float2(1.0);
                                                    _20993[1] = (_21037 / _20992[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21074 = _21037 * 3.0;
                                                    _20992[0] = float2(4.0) - _21074;
                                                    _20992[1] = float2(7.0);
                                                    _20992[2] = float2(1.0) + _21074;
                                                    _20993[0] = ((float2(3.0) - (_21037 * 2.0)) / _20992[0]) - float2(2.0);
                                                    _20993[1] = (float2(3.0) + _21037) / _20992[1];
                                                    _20993[2] = (_21037 / _20992[2]) + float2(2.0);
                                                }
                                                int _25352 = _21044 ? 2 : 3;
                                                int _24235;
                                                float _24238;
                                                _24238 = 0.0;
                                                _24235 = 0;
                                                float _24244;
                                                for (; _24235 < _25352; _24238 = _24244, _24235++)
                                                {
                                                    _24244 = _24238;
                                                    for (int _24241 = 0; _24241 < _25352; )
                                                    {
                                                        _24244 += ((_20992[_24241].x * _20992[_24235].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_21040 + float2(_20993[_24241].x, _20993[_24235].y)), _20850.xy, _20850.zw), _20418).xy, _20418));
                                                        _24241++;
                                                        continue;
                                                    }
                                                }
                                                _24245 = _24238 * (_21044 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24249 = _24245;
                                            break;
                                        } while(false);
                                        _24267 = _24249;
                                        break;
                                    } while(false);
                                    _19061 = _24229 + ((_24230 - _20163) * _24267);
                                }
                                _24308 = _24229;
                                break;
                            } while(false);
                            _24309 = _24308;
                        }
                        else
                        {
                            float _21176 = (1200.0 / _14514) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _21183 = (-_21176) * _21176;
                            _24309 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21183 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21183 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21183 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21183 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21183 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21183 * 0.13495276868343353271484375));
                        }
                        float _14748 = dot(_5607, _17630);
                        _25134 = _14708 + ((_24309 * _17661) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _14748) * fast::clamp(0.300000011920928955078125 - _14748, 0.0, 1.0)) * _23829) * 2.0));
                    }
                    else
                    {
                        _25134 = _14708;
                    }
                }
                _24045 = _24076;
                _24033 = _24035;
            }
            else
            {
                _24045 = _14601;
                _24033 = _24034;
            }
            float _14775 = fast::clamp(_23826 * mix(_2994._m2.x, _2994._m2.y, _2994._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _14779 = reflect(-_5596, _23828);
            bool _21229 = _362._m29.x > 0.5;
            float3 _24015;
            float3 _24022;
            if (_21229)
            {
                float _21303 = (_362._m29.z * _23828.x) - (_362._m29.w * _23828.z);
                float _21316 = (_362._m29.w * _23828.x) + (_362._m29.z * _23828.z);
                float _21334 = 1.09254801273345947265625 * _21303;
                spvUnsafeArray<float, 9> _21876 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23828.y, 0.48860299587249755859375 * _21316, 0.48860299587249755859375 * _21303, _21334 * _23828.y, (1.09254801273345947265625 * _23828.y) * _21316, 0.3153919875621795654296875 * (((3.0 * _21316) * _21316) - 1.0), _21334 * _21316, 0.546274006366729736328125 * ((_21303 * _21303) - (_23828.y * _23828.y)) });
                spvUnsafeArray<float, 9> _21248 = _21876;
                float3 _24000;
                _24000 = float3(0.0);
                for (int _23999 = 0; _23999 < 9; )
                {
                    _24000 += (_1704.read(uint2((int2(496, 256) + int2(_23999, 0))), 0).xyz * _21248[_23999]);
                    _23999++;
                    continue;
                }
                float _21429 = _14779.x;
                float _21434 = _14779.z;
                float2 _21466 = float2((precise::atan2((_362._m29.z * _21429) - (_362._m29.w * _21434), -((_362._m29.w * _21429) + (_362._m29.z * _21434))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_14779.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _21398 = _14775 * 5.0;
                int _21401 = min(int(_21398), 4);
                float2 _21487 = (_21466 * float2(_1766[_21401].zw)) - float2(0.5);
                float2 _21489 = floor(_21487);
                float2 _21492 = _21487 - _21489;
                int _21495 = int(_21489.x);
                int _21498 = int(_21489.y);
                int _24001;
                if (_21495 < 0)
                {
                    _24001 = _21495 + _1766[_21401].z;
                }
                else
                {
                    _24001 = _21495;
                }
                int _24002;
                if (_24001 >= _1766[_21401].z)
                {
                    _24002 = _24001 - _1766[_21401].z;
                }
                else
                {
                    _24002 = _24001;
                }
                int _21518 = _24002 + 1;
                int _25353 = (_21518 == _1766[_21401].z) ? 0 : _21518;
                int _21533 = min((_21498 + 1), (_1766[_21401].w - 1));
                int _21535 = max(_21498, 0);
                float3 _21588 = float3(_21492.x);
                int _21408 = _21401 + 1;
                float2 _21620 = (_21466 * float2(_1766[_21408].zw)) - float2(0.5);
                float2 _21622 = floor(_21620);
                float2 _21625 = _21620 - _21622;
                int _21628 = int(_21622.x);
                int _21631 = int(_21622.y);
                int _24008;
                if (_21628 < 0)
                {
                    _24008 = _21628 + _1766[_21408].z;
                }
                else
                {
                    _24008 = _21628;
                }
                int _24009;
                if (_24008 >= _1766[_21408].z)
                {
                    _24009 = _24008 - _1766[_21408].z;
                }
                else
                {
                    _24009 = _24008;
                }
                int _21651 = _24009 + 1;
                int _25354 = (_21651 == _1766[_21408].z) ? 0 : _21651;
                int _21666 = min((_21631 + 1), (_1766[_21408].w - 1));
                int _21668 = max(_21631, 0);
                float3 _21721 = float3(_21625.x);
                float3 _21423 = mix(mix(mix(_1704.read(uint2((_1766[_21401].xy + int2(_24002, _21535))), 0).xyz, _1704.read(uint2((_1766[_21401].xy + int2(_25353, _21535))), 0).xyz, _21588), mix(_1704.read(uint2((_1766[_21401].xy + int2(_24002, _21533))), 0).xyz, _1704.read(uint2((_1766[_21401].xy + int2(_25353, _21533))), 0).xyz, _21588), float3(_21492.y)), mix(mix(_1704.read(uint2((_1766[_21408].xy + int2(_24009, _21668))), 0).xyz, _1704.read(uint2((_1766[_21408].xy + int2(_25354, _21668))), 0).xyz, _21721), mix(_1704.read(uint2((_1766[_21408].xy + int2(_24009, _21666))), 0).xyz, _1704.read(uint2((_1766[_21408].xy + int2(_25354, _21666))), 0).xyz, _21721), float3(_21625.y)), float3(_21398 - float(_21401))) * _362._m29.y;
                _24022 = _21423;
                _24015 = fast::max(_24000, float3(0.0)) * _362._m29.y;
            }
            else
            {
                float3 _21749 = mix(_362._m9.xyz, _362._m8.xyz, float3((_23828.y * 0.5) + 0.5)) * _362._m8.w;
                _24022 = mix(mix(_362._m9.xyz, _362._m8.xyz, float3((_14779.y * 0.5) + 0.5)) * _362._m8.w, _21749, float3(_14775));
                _24015 = _21749;
            }
            float2 _24023;
            if (_21229)
            {
                _24023 = _1810.sample(_1812, (((float2(_14460, _14775) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _21810 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14775) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _21812 = _21810.x;
                _24023 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_21812 * _21812, exp2((-9.27999973297119140625) * _14460)) * _21812) + _21810.y)) + _21810.zw;
            }
            float3 _14796 = (_14468 * _24023.x) + float3(_24023.y);
            float3 _14814 = _24045 + ((_14796 * _24022) * _23825);
            _24697 = _14814;
            _24537 = ((_23748 * (1.0 - _23827)) * ((_24033 * (float3(1.0) - _14468)) + (((float3(1.0) - _14796) * _24015) * _23825))) + _14814;
        }
        _24692 = _24697;
        _24534 = _24537;
    }
    float4 _5947 = _5942.sample(_1706, _5271);
    float _5965 = -length(_5595);
    float _24688;
    if (_362._m9.w != 0.0)
    {
        float _5989 = _362._m9.w * (in.m_2749 - _362._m6.xyz).y;
        float _24685;
        if (abs(_5989) < 9.9999997473787516355514526367188e-05)
        {
            _24685 = 1.0 - (0.5 * _5989);
        }
        else
        {
            _24685 = (1.0 - exp(fast::min(-_5989, 60.0))) / _5989;
        }
        _24688 = 1.0 - exp((_5965 * (_362._m7.w * exp(fast::min((-_362._m9.w) * (_362._m6.y - _362._m6.w), 30.0)))) * _24685);
    }
    else
    {
        _24688 = 1.0 - exp(_5965 * _362._m7.w);
    }
    float3 _6039 = mix(mix(_24534, _23748, float3(_2056._m1.y)) + ((_2056._m5.xyz * _5947.xyz) * (float3(1.0) + in.m_5609.yzw)), _362._m7.xyz, float3(_24688));
    float3 _24703;
    if (_362._m33.w > 0.5)
    {
        _24703 = _6039 / (float3(1.0) + _6039);
    }
    else
    {
        _24703 = _6039;
    }
    bool _6053 = _2994._m1.w > 0.5;
    bool _6059;
    if (_6053)
    {
        _6059 = _362._m33.w < 0.5;
    }
    else
    {
        _6059 = _6053;
    }
    float _24704;
    if (_6059)
    {
        _24704 = (-1.0) - fast::max(dot(_24692 * (1.0 - _24688), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _24704 = (in.m_5290.w * _2056._m0.w) * _22804.w;
    }
    out.m_6076 = float4(_24703, _24704);
    float2 _24926;
    do
    {
        if (in.m_6086.w <= 0.0)
        {
            _24926 = float2(0.0);
            break;
        }
        _24926 = ((in.m_6086.xy / float2(in.m_6086.w)) - (in.m_6085.xy / float2(in.m_6085.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6084 = _24926;
    return out;
}

