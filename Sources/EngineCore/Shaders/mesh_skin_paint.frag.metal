// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: e75583fd69a5603c
// glsl-fnv1a64: 9c11c4f7a825546e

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

constant float3 _22854 = {};
constant float2 _22892 = {};
constant float4 _22907 = {};
constant float _25330 = {};

constant spvUnsafeArray<float3, 4> _1027 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1344 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1353 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1766 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3101 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6095 [[color(0)]];
    float2 m_6103 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2749 [[user(locn0)]];
    float3 m_2126 [[user(locn1)]];
    float2 m_4694 [[user(locn2)]];
    float4 m_5290 [[user(locn3)]];
    float3 m_2160 [[user(locn4)]];
    float4 m_5618 [[user(locn5)]];
    float4 m_6104 [[user(locn6)]];
    float4 m_6105 [[user(locn7)]];
    float4 m_2131 [[user(locn8)]];
    float4 m_5310 [[user(locn9)]];
    float4 m_5873 [[user(locn10)]];
    float3 m_2268 [[user(locn11)]];
    float3 m_2270 [[user(locn12)]];
    float3 m_2272 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2054& _2056 [[buffer(2)]], constant _2740& _2742 [[buffer(3)]], constant _2774& _2776 [[buffer(4)]], constant _2782& _2784 [[buffer(5)]], constant _2876& _2878 [[buffer(6)]], constant _2897& _2899 [[buffer(7)]], constant _360& _362 [[buffer(15)]], constant _2992& _2994 [[buffer(16)]], texture2d<float> _382 [[texture(0)]], texture2d<float> _5281 [[texture(1)]], texture2d<float> _5684 [[texture(2)]], texture2d<float> _2525 [[texture(3)]], texture2d<float> _5381 [[texture(4)]], texture2d<float> _5958 [[texture(5)]], texture2d<float> _1704 [[texture(6)]], texture2d<float> _1810 [[texture(7)]], sampler _382Smplr [[sampler(0)]], sampler _1706 [[sampler(1)]], sampler _1812 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5271 = float2(dot(_2056._m2.xy, in.m_4694) + _2056._m2.z, dot(_2056._m3.xy, in.m_4694) + _2056._m3.z);
    bool _5275 = _2056._m7.x > 0.0;
    float4 _22823;
    float3 _22841;
    float3 _22861;
    float2 _22880;
    float4 _22899;
    float2 _22924;
    float4 _22944;
    float2 _22971;
    float4 _22993;
    if (_5275)
    {
        float3 _6252 = fast::normalize(transpose(float3x3(in.m_2268, in.m_2270, in.m_2272)) * fast::normalize(in.m_2126));
        float3 _6258 = fast::max(abs(_6252) - float3(0.5), float3(0.0));
        float3 _6261 = _6258 * _6258;
        float3 _6273 = _6261 / float3(fast::max((_6261.x + _6261.y) + _6261.z, 9.9999999392252902907785028219223e-09));
        float3 _6276 = in.m_2160 * _2056._m7.x;
        float3 _6278 = dfdx(in.m_2160);
        float3 _6280 = _6278 * _2056._m7.x;
        float3 _6282 = dfdy(in.m_2160);
        float3 _6284 = _6282 * _2056._m7.x;
        bool _6343 = (_2056._m7.y > 0.5) && (_2056._m7.y < 1.5);
        float2 _22811;
        if (_6343)
        {
            _22811 = _6276.yz;
        }
        else
        {
            _22811 = float2(_6276.z, -_6276.y);
        }
        float2 _6292 = _22811 + _2056._m7.zw;
        bool _6360 = _2056._m7.y > 1.5;
        float2 _22812;
        if (_6360)
        {
            _22812 = _6276.zx;
        }
        else
        {
            _22812 = _6276.xz;
        }
        float2 _6297 = _22812 + _2056._m7.zw;
        float2 _22813;
        if (_6343)
        {
            _22813 = _6276.yx;
        }
        else
        {
            _22813 = float2(_6276.x, -_6276.y);
        }
        float2 _6302 = _22813 + _2056._m7.zw;
        float2 _22814;
        if (_6343)
        {
            _22814 = _6280.yz;
        }
        else
        {
            _22814 = float2(_6280.z, -_6280.y);
        }
        float2 _22815;
        if (_6343)
        {
            _22815 = _6284.yz;
        }
        else
        {
            _22815 = float2(_6284.z, -_6284.y);
        }
        float4 _6313 = float4(_22814, _22815);
        float2 _22816;
        if (_6360)
        {
            _22816 = _6280.zx;
        }
        else
        {
            _22816 = _6280.xz;
        }
        float2 _22817;
        if (_6360)
        {
            _22817 = _6284.zx;
        }
        else
        {
            _22817 = _6284.xz;
        }
        float4 _6324 = float4(_22816, _22817);
        float2 _22818;
        if (_6343)
        {
            _22818 = _6280.yx;
        }
        else
        {
            _22818 = float2(_6280.x, -_6280.y);
        }
        float2 _22819;
        if (_6343)
        {
            _22819 = _6284.yx;
        }
        else
        {
            _22819 = float2(_6284.x, -_6284.y);
        }
        float4 _6335 = float4(_22818, _22819);
        float _6499 = _6273.x;
        float4 _22820;
        if (_6499 > 0.0)
        {
            _22820 = _5281.sample(_1706, _6292, gradient2d(_6313.xy, _6313.zw)) * _6499;
        }
        else
        {
            _22820 = float4(0.0);
        }
        float _6518 = _6273.y;
        float4 _22821;
        if (_6518 > 0.0)
        {
            _22821 = _22820 + (_5281.sample(_1706, _6297, gradient2d(_6324.xy, _6324.zw)) * _6518);
        }
        else
        {
            _22821 = _22820;
        }
        float _6537 = _6273.z;
        float4 _22822;
        if (_6537 > 0.0)
        {
            _22822 = _22821 + (_5281.sample(_1706, _6302, gradient2d(_6335.xy, _6335.zw)) * _6537);
        }
        else
        {
            _22822 = _22821;
        }
        _22993 = _6335;
        _22971 = _6302;
        _22944 = _6324;
        _22924 = _6297;
        _22899 = _6313;
        _22880 = _6292;
        _22861 = _6273;
        _22841 = _6252;
        _22823 = _22822;
    }
    else
    {
        _22993 = _22907;
        _22971 = _22892;
        _22944 = _22907;
        _22924 = _22892;
        _22899 = _22907;
        _22880 = _22892;
        _22861 = _22854;
        _22841 = _22854;
        _22823 = _5281.sample(_1706, _5271);
    }
    float3 _5314 = ((in.m_5290.xyz * _2056._m0.xyz) * _22823.xyz) * in.m_5310.xyz;
    float3 _22826;
    if (_2056._m1.x > 0.5)
    {
        float2 _5329 = floor(in.m_2749.xz * float2(0.5));
        _22826 = _5314 * ((mod(abs(_5329.x + _5329.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22826 = _5314;
    }
    float3 _23136;
    float _23645;
    float2 _23710;
    if (_2056._m3.w > 0.5)
    {
        float3 _6614;
        float2 _6621;
        float _22824;
        do
        {
            float3 _6585 = float4(_2056._m2.w, _2056._m3.w, 0.0, 0.0).xyy;
            float3 _6588 = floor(_6585 * float3(1.52587890625e-05));
            float3 _6593 = _6585 - (_6588 * 65536.0);
            float3 _6596 = floor(_6593 * float3(0.00390625));
            float3 _6604 = _6593 - (_6596 * 256.0);
            _6614 = (float3(_6604.x, _6596.x, _6588.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6621 = float2(_6604.y, _6596.y) * float2(0.0039215688593685626983642578125);
            float _6624 = _6588.y - 128.0;
            float _6630 = floor(_6624 * 0.03125) * 0.3333333432674407958984375;
            float3 _6636 = fast::normalize(in.m_2126);
            float _6640 = dot(_6636, in.m_2131.xyz);
            float _6652 = (_6640 / fast::max(length(in.m_2131.xyz - (_6636 * _6640)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6652) < (-2.0))
            {
                _22824 = 0.0;
                break;
            }
            float3 _6660 = in.m_2160 * (4.0 * exp2(mod(_6624, 32.0) * 0.3333333432674407958984375));
            float3 _6704 = floor(_6660);
            float3 _6707 = _6660 - _6704;
            float3 _6715 = (_6707 * _6707) * (float3(3.0) - (_6707 * 2.0));
            uint3 _6782 = uint3(int3(_6704));
            uint _6795 = (((_6782.x * 1597334677u) ^ (_6782.y * 3812015801u)) ^ (_6782.z * 2798796415u)) * 1597334677u;
            uint3 _6810 = uint3(int3(_6704 + float3(1.0, 0.0, 0.0)));
            uint _6823 = (((_6810.x * 1597334677u) ^ (_6810.y * 3812015801u)) ^ (_6810.z * 2798796415u)) * 1597334677u;
            float _6724 = _6715.x;
            uint3 _6838 = uint3(int3(_6704 + float3(0.0, 1.0, 0.0)));
            uint _6851 = (((_6838.x * 1597334677u) ^ (_6838.y * 3812015801u)) ^ (_6838.z * 2798796415u)) * 1597334677u;
            uint3 _6866 = uint3(int3(_6704 + float3(1.0, 1.0, 0.0)));
            uint _6879 = (((_6866.x * 1597334677u) ^ (_6866.y * 3812015801u)) ^ (_6866.z * 2798796415u)) * 1597334677u;
            float _6740 = _6715.y;
            uint3 _6894 = uint3(int3(_6704 + float3(0.0, 0.0, 1.0)));
            uint _6907 = (((_6894.x * 1597334677u) ^ (_6894.y * 3812015801u)) ^ (_6894.z * 2798796415u)) * 1597334677u;
            uint3 _6922 = uint3(int3(_6704 + float3(1.0, 0.0, 1.0)));
            uint _6935 = (((_6922.x * 1597334677u) ^ (_6922.y * 3812015801u)) ^ (_6922.z * 2798796415u)) * 1597334677u;
            uint3 _6950 = uint3(int3(_6704 + float3(0.0, 1.0, 1.0)));
            uint _6963 = (((_6950.x * 1597334677u) ^ (_6950.y * 3812015801u)) ^ (_6950.z * 2798796415u)) * 1597334677u;
            uint3 _6978 = uint3(int3(_6704 + float3(1.0)));
            uint _6991 = (((_6978.x * 1597334677u) ^ (_6978.y * 3812015801u)) ^ (_6978.z * 2798796415u)) * 1597334677u;
            float3 _6666 = (_6660 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7017 = floor(_6666);
            float3 _7020 = _6666 - _7017;
            float3 _7028 = (_7020 * _7020) * (float3(3.0) - (_7020 * 2.0));
            uint3 _7095 = uint3(int3(_7017));
            uint _7108 = (((_7095.x * 1597334677u) ^ (_7095.y * 3812015801u)) ^ (_7095.z * 2798796415u)) * 1597334677u;
            uint3 _7123 = uint3(int3(_7017 + float3(1.0, 0.0, 0.0)));
            uint _7136 = (((_7123.x * 1597334677u) ^ (_7123.y * 3812015801u)) ^ (_7123.z * 2798796415u)) * 1597334677u;
            float _7037 = _7028.x;
            uint3 _7151 = uint3(int3(_7017 + float3(0.0, 1.0, 0.0)));
            uint _7164 = (((_7151.x * 1597334677u) ^ (_7151.y * 3812015801u)) ^ (_7151.z * 2798796415u)) * 1597334677u;
            uint3 _7179 = uint3(int3(_7017 + float3(1.0, 1.0, 0.0)));
            uint _7192 = (((_7179.x * 1597334677u) ^ (_7179.y * 3812015801u)) ^ (_7179.z * 2798796415u)) * 1597334677u;
            float _7053 = _7028.y;
            uint3 _7207 = uint3(int3(_7017 + float3(0.0, 0.0, 1.0)));
            uint _7220 = (((_7207.x * 1597334677u) ^ (_7207.y * 3812015801u)) ^ (_7207.z * 2798796415u)) * 1597334677u;
            uint3 _7235 = uint3(int3(_7017 + float3(1.0, 0.0, 1.0)));
            uint _7248 = (((_7235.x * 1597334677u) ^ (_7235.y * 3812015801u)) ^ (_7235.z * 2798796415u)) * 1597334677u;
            uint3 _7263 = uint3(int3(_7017 + float3(0.0, 1.0, 1.0)));
            uint _7276 = (((_7263.x * 1597334677u) ^ (_7263.y * 3812015801u)) ^ (_7263.z * 2798796415u)) * 1597334677u;
            uint3 _7291 = uint3(int3(_7017 + float3(1.0)));
            uint _7304 = (((_7291.x * 1597334677u) ^ (_7291.y * 3812015801u)) ^ (_7291.z * 2798796415u)) * 1597334677u;
            float _6671 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6630);
            float _6675 = ((mix(mix(mix(float((_6795 ^ (_6795 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6823 ^ (_6823 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6724), mix(float((_6851 ^ (_6851 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6879 ^ (_6879 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6724), _6740), mix(mix(float((_6907 ^ (_6907 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6935 ^ (_6935 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6724), mix(float((_6963 ^ (_6963 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6991 ^ (_6991 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6724), _6740), _6715.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7108 ^ (_7108 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7136 ^ (_7136 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7037), mix(float((_7164 ^ (_7164 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7192 ^ (_7192 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7037), _7053), mix(mix(float((_7220 ^ (_7220 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7248 ^ (_7248 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7037), mix(float((_7276 ^ (_7276 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7304 ^ (_7304 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7037), _7053), _7028.z) * 0.3499999940395355224609375)) - 0.5;
            _22824 = smoothstep(-_6671, _6671, (_6652 + (-24.450000762939453125)) + (_6675 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6630)));
            break;
        } while(false);
        _23710 = _6621;
        _23645 = _22824;
        _23136 = mix(_22826, (in.m_5290.xyz * _6614) * mix(float3(1.0), _22823.xyz * 2.0, float3(0.5)), float3(_22824));
    }
    else
    {
        _23710 = float2(0.0);
        _23645 = 0.0;
        _23136 = _22826;
    }
    float3 _5371 = fast::normalize(in.m_2126);
    bool _5375 = _2056._m6.w < (-0.5);
    float3 _22830;
    float3 _22838;
    float4 _23537;
    if (_5375)
    {
        float4 _5386 = _5381.sample(_1706, in.m_4694);
        float3 _5396 = in.m_2131.xyz - (_5371 * dot(_5371, in.m_2131.xyz));
        float3 _22829;
        if (dot(_5396, _5396) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5404 = fast::normalize(_5396);
            _22829 = fast::normalize(((_5404 * ((_5386.x * 2.0) - 1.0)) + ((cross(_5371, _5404) * ((in.m_2131.w < 0.0) ? (-1.0) : 1.0)) * ((_5386.y * 2.0) - 1.0))) + (_5371 * ((_5386.z * 2.0) - 1.0)));
        }
        else
        {
            _22829 = _5371;
        }
        float3 _22856;
        if (_5275)
        {
            _22856 = fast::normalize(transpose(float3x3(in.m_2268, in.m_2270, in.m_2272)) * _22829);
        }
        else
        {
            _22856 = _22841;
        }
        _23537 = _5386;
        _22838 = _22856;
        _22830 = _22829;
    }
    else
    {
        _23537 = float4(0.5, 0.5, 1.0, 1.0);
        _22838 = _22841;
        _22830 = _5371;
    }
    bool _5460 = _2056._m6.y > 0.5;
    float3 _23016;
    if (_5460 && _5275)
    {
        bool _7351 = (_2056._m7.y > 0.5) && (_2056._m7.y < 1.5);
        float3 _7354 = sign(_22838 + float3(9.9999999747524270787835121154785e-07));
        float3 _22962;
        if (_22861.x > 0.0)
        {
            bool3 _7360 = bool3(_7351);
            float3 _7361 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7360);
            float3 _7364 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7360);
            float3 _7369 = float3(_7354.x, 0.0, 0.0);
            float4 _7482 = _2525.sample(_1706, _22880, gradient2d(_22899.xy, _22899.zw));
            float3 _22912;
            if (_2056._m6.z > 0.5)
            {
                float2 _22911;
                if (_2056._m6.z > 1.5)
                {
                    _22911 = _7482.xw;
                }
                else
                {
                    _22911 = _7482.xy;
                }
                float2 _7544 = (_22911 * 2.0) - float2(1.0);
                _22912 = float3(_7544, sqrt(fast::clamp(1.0 - dot(_7544, _7544), 0.0, 1.0)));
            }
            else
            {
                _22912 = (_7482.xyz * 2.0) - float3(1.0);
            }
            float2 _7566 = _22912.xy * _2056._m4.z;
            float3 _22033 = _22912;
            _22033.x = _7566.x;
            _22033.y = _7566.y;
            float3 _7494 = float3(dot(_22838, _7361), dot(_22838, _7364), dot(_22838, _7369)) + float3(0.0, 0.0, 1.0);
            float3 _7496 = _22033 * float3(-1.0, -1.0, 1.0);
            float3 _7507 = ((_7494 * dot(_7494, _7496)) / float3(_7494.z)) - _7496;
            _22962 = (((_7361 * _7507.x) + (_7364 * _7507.y)) + (_7369 * _7507.z)) * _22861.x;
        }
        else
        {
            _22962 = float3(0.0);
        }
        float3 _23011;
        if (_22861.y > 0.0)
        {
            bool3 _7385 = bool3(_2056._m7.y > 1.5);
            float3 _7386 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7385);
            float3 _7390 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7385);
            float3 _7395 = float3(0.0, _7354.y, 0.0);
            float4 _7587 = _2525.sample(_1706, _22924, gradient2d(_22944.xy, _22944.zw));
            float3 _22956;
            if (_2056._m6.z > 0.5)
            {
                float2 _22955;
                if (_2056._m6.z > 1.5)
                {
                    _22955 = _7587.xw;
                }
                else
                {
                    _22955 = _7587.xy;
                }
                float2 _7649 = (_22955 * 2.0) - float2(1.0);
                _22956 = float3(_7649, sqrt(fast::clamp(1.0 - dot(_7649, _7649), 0.0, 1.0)));
            }
            else
            {
                _22956 = (_7587.xyz * 2.0) - float3(1.0);
            }
            float2 _7671 = _22956.xy * _2056._m4.z;
            float3 _22044 = _22956;
            _22044.x = _7671.x;
            _22044.y = _7671.y;
            float3 _7599 = float3(dot(_22838, _7386), dot(_22838, _7390), dot(_22838, _7395)) + float3(0.0, 0.0, 1.0);
            float3 _7601 = _22044 * float3(-1.0, -1.0, 1.0);
            float3 _7612 = ((_7599 * dot(_7599, _7601)) / float3(_7599.z)) - _7601;
            _23011 = _22962 + ((((_7386 * _7612.x) + (_7390 * _7612.y)) + (_7395 * _7612.z)) * _22861.y);
        }
        else
        {
            _23011 = _22962;
        }
        float3 _23012;
        if (_22861.z > 0.0)
        {
            bool3 _7410 = bool3(_7351);
            float3 _7411 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7410);
            float3 _7414 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7410);
            float3 _7419 = float3(0.0, 0.0, _7354.z);
            float4 _7692 = _2525.sample(_1706, _22971, gradient2d(_22993.xy, _22993.zw));
            float3 _23005;
            if (_2056._m6.z > 0.5)
            {
                float2 _23004;
                if (_2056._m6.z > 1.5)
                {
                    _23004 = _7692.xw;
                }
                else
                {
                    _23004 = _7692.xy;
                }
                float2 _7754 = (_23004 * 2.0) - float2(1.0);
                _23005 = float3(_7754, sqrt(fast::clamp(1.0 - dot(_7754, _7754), 0.0, 1.0)));
            }
            else
            {
                _23005 = (_7692.xyz * 2.0) - float3(1.0);
            }
            float2 _7776 = _23005.xy * _2056._m4.z;
            float3 _22055 = _23005;
            _22055.x = _7776.x;
            _22055.y = _7776.y;
            float3 _7704 = float3(dot(_22838, _7411), dot(_22838, _7414), dot(_22838, _7419)) + float3(0.0, 0.0, 1.0);
            float3 _7706 = _22055 * float3(-1.0, -1.0, 1.0);
            float3 _7717 = ((_7704 * dot(_7704, _7706)) / float3(_7704.z)) - _7706;
            _23012 = _23011 + ((((_7411 * _7717.x) + (_7414 * _7717.y)) + (_7419 * _7717.z)) * _22861.z);
        }
        else
        {
            _23012 = _23011;
        }
        float3 _7440 = cross(in.m_2268, in.m_2270);
        _23016 = fast::normalize((float3x3(cross(in.m_2270, in.m_2272), cross(in.m_2272, in.m_2268), _7440) * _23012) * ((dot(_7440, in.m_2272) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _23017;
        if (_5460)
        {
            float3 _5481 = in.m_2131.xyz - (_22830 * dot(_22830, in.m_2131.xyz));
            float3 _23018;
            if (dot(_5481, _5481) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5489 = fast::normalize(_5481);
                float4 _5504 = _2525.sample(_1706, _5271);
                float3 _22833;
                if (_2056._m6.z > 0.5)
                {
                    float2 _22832;
                    if (_2056._m6.z > 1.5)
                    {
                        _22832 = _5504.xw;
                    }
                    else
                    {
                        _22832 = _5504.xy;
                    }
                    float2 _5525 = (_22832 * 2.0) - float2(1.0);
                    _22833 = float3(_5525, sqrt(fast::clamp(1.0 - dot(_5525, _5525), 0.0, 1.0)));
                }
                else
                {
                    _22833 = (_5504.xyz * 2.0) - float3(1.0);
                }
                float2 _5547 = _22833.xy * _2056._m4.z;
                _23018 = fast::normalize(((_5489 * _5547.x) + ((cross(_22830, _5489) * ((in.m_2131.w < 0.0) ? (-1.0) : 1.0)) * _5547.y)) + (_22830 * _22833.z));
            }
            else
            {
                _23018 = _22830;
            }
            _23017 = _23018;
        }
        else
        {
            _23017 = _22830;
        }
        _23016 = _23017;
    }
    bool _5570 = _2056._m5.w > 0.5;
    float _23013;
    if (_5570)
    {
        _23013 = fast::clamp(_2056._m1.z, 0.0, 1.0);
    }
    else
    {
        _23013 = 0.0;
    }
    bool _5586;
    if (_5570)
    {
        _5586 = !gl_FrontFacing;
    }
    else
    {
        _5586 = _5570;
    }
    float3 _23785;
    if (_5586 && (_23013 <= 0.0))
    {
        _23785 = -_23016;
    }
    else
    {
        _23785 = _23016;
    }
    float3 _5598 = fast::normalize(_362._m4.xyz);
    float3 _5604 = _362._m6.xyz - in.m_2749;
    float3 _5605 = fast::normalize(_5604);
    float3 _5610 = fast::normalize(_5598 + _5605);
    float3 _5616 = _5371 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5621 = in.m_5618.x > 0.5;
    float3 _23767;
    float _23830;
    if ((_362._m5.w > 0.5) && _5621)
    {
        float _23096;
        float3 _23097;
        do
        {
            int _7810 = int(_362._m21.x);
            float _7818 = dot(_362._m20.xyz, in.m_2749) + _362._m20.w;
            int _23019;
            _23019 = 0;
            for (;;)
            {
                bool _7824 = _23019 < (_7810 - 1);
                bool _7832;
                if (_7824)
                {
                    _7832 = _7818 > _362._m16[_23019];
                }
                else
                {
                    _7832 = _7824;
                }
                if (_7832)
                {
                    _23019++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7818 > _362._m16[_23019])
            {
                _23097 = float3(1.0);
                _23096 = 1.0;
                break;
            }
            float _7953;
            bool _7954;
            float _7850 = dot(_5616, _5598);
            float _7856 = sqrt(fast::max(1.0 - (_7850 * _7850), 0.0));
            float _23021;
            do
            {
                _7953 = _362._m25.z;
                _7954 = _7953 <= 0.0;
                if (_7954)
                {
                    _23021 = _362._m22.z;
                    break;
                }
                _23021 = fast::max(_362._m25.w * (length(float3(_362._m14[_23019][0].x, _362._m14[_23019][1].x, _362._m14[_23019][2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                break;
            } while(false);
            float _23039;
            do
            {
                float4 _8011 = _362._m14[_23019] * float4(in.m_2749 + (_5616 * (_362._m18[_23019] * (1.0 + (_23021 * _7856)))), 1.0);
                float _8014 = _8011.x;
                bool _8015 = _8014 < 0.0;
                bool _8022;
                if (!_8015)
                {
                    _8022 = _8014 > 1.0;
                }
                else
                {
                    _8022 = _8015;
                }
                bool _8029;
                if (!_8022)
                {
                    _8029 = _8011.y < 0.0;
                }
                else
                {
                    _8029 = _8022;
                }
                bool _8036;
                if (!_8029)
                {
                    _8036 = _8011.y > 1.0;
                }
                else
                {
                    _8036 = _8029;
                }
                if (_8036)
                {
                    _23039 = 1.0;
                    break;
                }
                float2 _8049 = float2(float(_23019 & 1), float(_23019 >> 1)) * _362._m23.xy;
                float _8056 = fast::min(_8011.z, 1.0) - _362._m19[_23019];
                float2 _8079 = _8049 + (_8011.xy * _362._m23.xy);
                float2 _8092 = _362._m22.xy * 0.5;
                float4 _8105 = float4(_8049 + _8092, (_8049 + _362._m23.xy) - _8092);
                float _23037;
                do
                {
                    int _8122 = int(_7953);
                    if (_8122 > 0)
                    {
                        float2 _8156 = _362._m22.xy * _23021;
                        float _8158 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8166 = 1.0 / float(_8122);
                        float _23035;
                        float _23036;
                        float2 _23038;
                        _23038 = float2(cos(_8158), sin(_8158));
                        _23036 = 0.0;
                        _23035 = 0.0;
                        for (int _23034 = 0; _23034 < _8122; )
                        {
                            float _8177 = (float(_23034) + 0.5) * _8166;
                            float _8184 = 1.0 - (0.5 * _8177);
                            float2 _8194 = fast::clamp(_8079 + ((_23038 * sqrt(_8177)) * _8156), _8105.xy, _8105.zw);
                            _23038 = float2((_23038.x * (-0.7373688220977783203125)) - (_23038.y * 0.675490319728851318359375), (_23038.x * 0.675490319728851318359375) + (_23038.y * (-0.7373688220977783203125)));
                            _23036 += _8184;
                            _23035 += (_8184 * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8194, _8056).xy, _8056));
                            _23034++;
                            continue;
                        }
                        _23037 = _23035 / _23036;
                        break;
                    }
                    float _23033;
                    do
                    {
                        int _8263 = int(_362._m22.z);
                        if (_8263 <= 0)
                        {
                            _23033 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_8079, _8105.xy, _8105.zw), _8056).xy, _8056);
                            break;
                        }
                        float2 _8286 = (_8079 / _362._m22.xy) + float2(0.5);
                        float2 _8287 = floor(_8286);
                        float2 _8292 = _8286 - _8287;
                        float2 _8295 = _8287 - float2(0.5);
                        bool _8299 = _8263 == 1;
                        spvUnsafeArray<float2, 3> _8247;
                        spvUnsafeArray<float2, 3> _8248;
                        if (_8299)
                        {
                            float2 _8302 = _8292 * 2.0;
                            _8247[0] = float2(3.0) - _8302;
                            _8247[1] = float2(1.0) + _8302;
                            _8248[0] = ((float2(2.0) - _8292) / _8247[0]) - float2(1.0);
                            _8248[1] = (_8292 / _8247[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8329 = _8292 * 3.0;
                            _8247[0] = float2(4.0) - _8329;
                            _8247[1] = float2(7.0);
                            _8247[2] = float2(1.0) + _8329;
                            _8248[0] = ((float2(3.0) - (_8292 * 2.0)) / _8247[0]) - float2(2.0);
                            _8248[1] = (float2(3.0) + _8292) / _8247[1];
                            _8248[2] = (_8292 / _8247[2]) + float2(2.0);
                        }
                        int _25341 = _8299 ? 2 : 3;
                        int _23023;
                        float _23026;
                        _23026 = 0.0;
                        _23023 = 0;
                        float _23032;
                        for (; _23023 < _25341; _23026 = _23032, _23023++)
                        {
                            _23032 = _23026;
                            for (int _23029 = 0; _23029 < _25341; )
                            {
                                float2 _8391 = fast::clamp(_362._m22.xy * (_8295 + float2(_8248[_23029].x, _8248[_23023].y)), _8105.xy, _8105.zw);
                                _23032 += ((_8247[_23029].x * _8247[_23023].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8391, _8056).xy, _8056));
                                _23029++;
                                continue;
                            }
                        }
                        _23033 = _23026 * (_8299 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _23037 = _23033;
                    break;
                } while(false);
                _23039 = _23037;
                break;
            } while(false);
            float3 _23091;
            float _23094;
            if (_7818 > _362._m17[_23019])
            {
                float _7892 = (_7818 - _362._m17[_23019]) / (_362._m16[_23019] - _362._m17[_23019]);
                int _7894 = _23019 + 1;
                float3 _23092;
                float _23095;
                if (_7894 < _7810)
                {
                    float _23050;
                    do
                    {
                        if (_7954)
                        {
                            _23050 = _362._m22.z;
                            break;
                        }
                        _23050 = fast::max(_362._m25.w * (length(float3(_362._m14[_7894][0].x, _362._m14[_7894][1].x, _362._m14[_7894][2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                        break;
                    } while(false);
                    float _23069;
                    do
                    {
                        float4 _8490 = _362._m14[_7894] * float4(in.m_2749 + (_5616 * (_362._m18[_7894] * (1.0 + (_23050 * _7856)))), 1.0);
                        float _8493 = _8490.x;
                        bool _8494 = _8493 < 0.0;
                        bool _8501;
                        if (!_8494)
                        {
                            _8501 = _8493 > 1.0;
                        }
                        else
                        {
                            _8501 = _8494;
                        }
                        bool _8508;
                        if (!_8501)
                        {
                            _8508 = _8490.y < 0.0;
                        }
                        else
                        {
                            _8508 = _8501;
                        }
                        bool _8515;
                        if (!_8508)
                        {
                            _8515 = _8490.y > 1.0;
                        }
                        else
                        {
                            _8515 = _8508;
                        }
                        if (_8515)
                        {
                            _23069 = 1.0;
                            break;
                        }
                        float2 _8528 = float2(float(_7894 & 1), float(_7894 >> 1)) * _362._m23.xy;
                        float _8535 = fast::min(_8490.z, 1.0) - _362._m19[_7894];
                        float2 _8558 = _8528 + (_8490.xy * _362._m23.xy);
                        float2 _8571 = _362._m22.xy * 0.5;
                        float4 _8584 = float4(_8528 + _8571, (_8528 + _362._m23.xy) - _8571);
                        float _23067;
                        do
                        {
                            int _8601 = int(_7953);
                            if (_8601 > 0)
                            {
                                float2 _8635 = _362._m22.xy * _23050;
                                float _8637 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8645 = 1.0 / float(_8601);
                                float _23065;
                                float _23066;
                                float2 _23068;
                                _23068 = float2(cos(_8637), sin(_8637));
                                _23066 = 0.0;
                                _23065 = 0.0;
                                for (int _23064 = 0; _23064 < _8601; )
                                {
                                    float _8656 = (float(_23064) + 0.5) * _8645;
                                    float _8663 = 1.0 - (0.5 * _8656);
                                    float2 _8673 = fast::clamp(_8558 + ((_23068 * sqrt(_8656)) * _8635), _8584.xy, _8584.zw);
                                    _23068 = float2((_23068.x * (-0.7373688220977783203125)) - (_23068.y * 0.675490319728851318359375), (_23068.x * 0.675490319728851318359375) + (_23068.y * (-0.7373688220977783203125)));
                                    _23066 += _8663;
                                    _23065 += (_8663 * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8673, _8535).xy, _8535));
                                    _23064++;
                                    continue;
                                }
                                _23067 = _23065 / _23066;
                                break;
                            }
                            float _23063;
                            do
                            {
                                int _8742 = int(_362._m22.z);
                                if (_8742 <= 0)
                                {
                                    _23063 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_8558, _8584.xy, _8584.zw), _8535).xy, _8535);
                                    break;
                                }
                                float2 _8765 = (_8558 / _362._m22.xy) + float2(0.5);
                                float2 _8766 = floor(_8765);
                                float2 _8771 = _8765 - _8766;
                                float2 _8774 = _8766 - float2(0.5);
                                bool _8778 = _8742 == 1;
                                spvUnsafeArray<float2, 3> _8726;
                                spvUnsafeArray<float2, 3> _8727;
                                if (_8778)
                                {
                                    float2 _8781 = _8771 * 2.0;
                                    _8726[0] = float2(3.0) - _8781;
                                    _8726[1] = float2(1.0) + _8781;
                                    _8727[0] = ((float2(2.0) - _8771) / _8726[0]) - float2(1.0);
                                    _8727[1] = (_8771 / _8726[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8808 = _8771 * 3.0;
                                    _8726[0] = float2(4.0) - _8808;
                                    _8726[1] = float2(7.0);
                                    _8726[2] = float2(1.0) + _8808;
                                    _8727[0] = ((float2(3.0) - (_8771 * 2.0)) / _8726[0]) - float2(2.0);
                                    _8727[1] = (float2(3.0) + _8771) / _8726[1];
                                    _8727[2] = (_8771 / _8726[2]) + float2(2.0);
                                }
                                int _25343 = _8778 ? 2 : 3;
                                int _23053;
                                float _23056;
                                _23056 = 0.0;
                                _23053 = 0;
                                float _23062;
                                for (; _23053 < _25343; _23056 = _23062, _23053++)
                                {
                                    _23062 = _23056;
                                    for (int _23059 = 0; _23059 < _25343; )
                                    {
                                        float2 _8870 = fast::clamp(_362._m22.xy * (_8774 + float2(_8727[_23059].x, _8727[_23053].y)), _8584.xy, _8584.zw);
                                        _23062 += ((_8726[_23059].x * _8726[_23053].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(_8870, _8535).xy, _8535));
                                        _23059++;
                                        continue;
                                    }
                                }
                                _23063 = _23056 * (_8778 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23067 = _23063;
                            break;
                        } while(false);
                        _23069 = _23067;
                        break;
                    } while(false);
                    _23095 = mix(_23039, _23069, _7892);
                    _23092 = mix(_1027[_23019], _1027[_7894], float3(_7892));
                }
                else
                {
                    _23095 = mix(_23039, 1.0, _7892);
                    _23092 = _1027[_23019];
                }
                _23094 = _23095;
                _23091 = _23092;
            }
            else
            {
                _23094 = _23039;
                _23091 = _1027[_23019];
            }
            _23097 = select(float3(1.0), _23091, bool3(_362._m22.w > 0.5));
            _23096 = _23094;
            break;
        } while(false);
        _23830 = _23096;
        _23767 = _23136 * _23097;
    }
    else
    {
        _23830 = 1.0;
        _23767 = _23136;
    }
    float3 _5647 = _362._m5.xyz * _362._m4.w;
    float _23484;
    if (_2056._m6.w > 0.5)
    {
        _23484 = 1.0;
    }
    else
    {
        float4 _23483;
        if (_5275)
        {
            float4 _23395;
            if (_22861.x > 0.0)
            {
                _23395 = _5381.sample(_1706, _22880, gradient2d(_22899.xy, _22899.zw)) * _22861.x;
            }
            else
            {
                _23395 = float4(0.0);
            }
            float4 _23481;
            if (_22861.y > 0.0)
            {
                _23481 = _23395 + (_5381.sample(_1706, _22924, gradient2d(_22944.xy, _22944.zw)) * _22861.y);
            }
            else
            {
                _23481 = _23395;
            }
            float4 _23482;
            if (_22861.z > 0.0)
            {
                _23482 = _23481 + (_5381.sample(_1706, _22971, gradient2d(_22993.xy, _22993.zw)) * _22861.z);
            }
            else
            {
                _23482 = _23481;
            }
            _23483 = _23482;
        }
        else
        {
            _23483 = _5381.sample(_1706, _5271);
        }
        _23484 = 1.0 + (_2056._m4.w * (_23483.x - 1.0));
    }
    float _23582;
    if (_5375)
    {
        float4 _23523;
        if (_5275)
        {
            float4 _23509;
            if (_22861.x > 0.0)
            {
                _23509 = _5684.sample(_1706, _22880, gradient2d(_22899.xy, _22899.zw)) * _22861.x;
            }
            else
            {
                _23509 = float4(0.0);
            }
            float4 _23521;
            if (_22861.y > 0.0)
            {
                _23521 = _23509 + (_5684.sample(_1706, _22924, gradient2d(_22944.xy, _22944.zw)) * _22861.y);
            }
            else
            {
                _23521 = _23509;
            }
            float4 _23522;
            if (_22861.z > 0.0)
            {
                _23522 = _23521 + (_5684.sample(_1706, _22971, gradient2d(_22993.xy, _22993.zw)) * _22861.z);
            }
            else
            {
                _23522 = _23521;
            }
            _23523 = _23522;
        }
        else
        {
            _23523 = _5684.sample(_1706, _5271);
        }
        _23582 = (1.0 + (_2056._m4.w * (_23523.x - 1.0))) * _23537.w;
    }
    else
    {
        _23582 = _23484;
    }
    float _5703 = abs(in.m_2131.w);
    float _23844;
    if (_5703 > 0.0)
    {
        _23844 = _23582 * fast::min(_5703, 1.0);
    }
    else
    {
        _23844 = _23582;
    }
    float3 _24553;
    float3 _24711;
    if (!_5570)
    {
        float _5720 = dot(_23785, _5598);
        float3 _24545;
        if (_362._m29.x > 0.5)
        {
            float _9081 = (_362._m29.z * _23785.x) - (_362._m29.w * _23785.z);
            float _9094 = (_362._m29.w * _23785.x) + (_362._m29.z * _23785.z);
            float _9112 = 1.09254801273345947265625 * _9081;
            spvUnsafeArray<float, 9> _21933 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23785.y, 0.48860299587249755859375 * _9094, 0.48860299587249755859375 * _9081, _9112 * _23785.y, (1.09254801273345947265625 * _23785.y) * _9094, 0.3153919875621795654296875 * (((3.0 * _9094) * _9094) - 1.0), _9112 * _9094, 0.546274006366729736328125 * ((_9081 * _9081) - (_23785.y * _23785.y)) });
            spvUnsafeArray<float, 9> _9026 = _21933;
            float3 _24544;
            _24544 = float3(0.0);
            for (int _24543 = 0; _24543 < 9; )
            {
                _24544 += (_1704.read(uint2((int2(496, 256) + int2(_24543, 0))), 0).xyz * _9026[_24543]);
                _24543++;
                continue;
            }
            _24545 = fast::max(_24544, float3(0.0)) * _362._m29.y;
        }
        else
        {
            _24545 = mix(_362._m9.xyz, _362._m8.xyz, float3((_23785.y * 0.5) + 0.5)) * _362._m8.w;
        }
        float3 _5770 = (_23767 * ((_24545 * _23844) + ((_5647 * fast::max(_5720, 0.0)) * _23830))) + ((_5647 * ((powr(fast::max(dot(_23785, _5610), 0.0), _2056._m1.w) * _2056._m1.z) * step(0.0, _5720))) * _23830);
        float3 _24554;
        if (_362._m13.w > 0.5)
        {
            float2 _9197 = fast::clamp(floor(gl_FragCoord.xy * _362._m12.xy), float2(0.0), _362._m13.xy - float2(1.0));
            uint _9225 = uint((((fast::clamp(floor((log2(fast::max(dot(_362._m11.xyz, in.m_2749) + _362._m11.w, 9.9999999747524270787835121154785e-07)) * _362._m12.z) + _362._m12.w), 0.0, _362._m13.z - 1.0) * _362._m13.y) + _9197.y) * _362._m13.x) + _9197.x);
            uint _9227 = _9225 >> uint(2);
            uint _9229 = _9225 & 3u;
            uint _9233 = _2878._m0[_9227][_9229] & 65535u;
            uint _9235 = _2878._m0[_9227][_9229] >> uint(16);
            float3 _24555;
            _24555 = _5770;
            float3 _5850;
            spvUnsafeArray<float2, 3> _9792;
            spvUnsafeArray<float2, 3> _9793;
            spvUnsafeArray<float2, 3> _10148;
            spvUnsafeArray<float2, 3> _10149;
            for (uint _24552 = _9233; _24552 < (_9233 + _9235); _24555 = _5850, _24552++)
            {
                uint _9241 = _24552 / 3u;
                uint _9254 = (_2899._m0[_9241 >> uint(2)][_9241 & 3u] >> ((_24552 - (_9241 * 3u)) * 10u)) & 1023u;
                float3 _9271 = _2742._m0[_9254].xyz - in.m_2749;
                float _9274 = dot(_9271, _9271);
                float _9278 = _9274 * _2742._m0[_9254].w;
                float _9283 = fast::clamp(1.0 - (_9278 * _9278), 0.0, 1.0);
                float3 _9288 = _9271 * rsqrt(fast::max(_9274, 9.9999999392252902907785028219223e-09));
                float _9306 = fast::clamp((dot(-_9288, _2784._m0[_9254].xyz) * _2776._m0[_9254].w) + _2784._m0[_9254].w, 0.0, 1.0);
                float3 _9319 = _2776._m0[_9254].xyz * ((((_9283 * _9283) * _9306) * _9306) / fast::max(_9274, 9.9999997473787516355514526367188e-05));
                float3 _25048;
                if (_5621)
                {
                    float _24982;
                    do
                    {
                        uint _9357 = uint(_362._m21.z);
                        if (_9254 < _9357)
                        {
                            float _9379 = _362._m26[_9254].z * fast::max((_362._m15[_9254] * float4(in.m_2749, 1.0)).w, 0.0);
                            float4 _9403 = _362._m15[_9254] * float4((in.m_2749 + (_5616 * (_9379 * _362._m25.x))) + (_9288 * (_9379 * _362._m25.y)), 1.0);
                            float _9405 = _9403.w;
                            if (_9405 <= 0.0)
                            {
                                _24982 = 1.0;
                                break;
                            }
                            float3 _9414 = _9403.xyz / float3(_9405);
                            float _9416 = _9414.x;
                            bool _9417 = _9416 < 0.0;
                            bool _9424;
                            if (!_9417)
                            {
                                _9424 = _9416 > 1.0;
                            }
                            else
                            {
                                _9424 = _9417;
                            }
                            bool _9431;
                            if (!_9424)
                            {
                                _9431 = _9414.y < 0.0;
                            }
                            else
                            {
                                _9431 = _9424;
                            }
                            bool _9438;
                            if (!_9431)
                            {
                                _9438 = _9414.y > 1.0;
                            }
                            else
                            {
                                _9438 = _9431;
                            }
                            bool _9445;
                            if (!_9438)
                            {
                                _9445 = _9414.z > 1.0;
                            }
                            else
                            {
                                _9445 = _9438;
                            }
                            if (_9445)
                            {
                                _24982 = 1.0;
                                break;
                            }
                            float _9451 = _9414.z;
                            float2 _9624 = _362._m26[_9254].xy + (_9414.xy * _362._m23.zw);
                            float2 _9637 = _362._m22.xy * 0.5;
                            float4 _9650 = float4(_362._m26[_9254].xy + _9637, (_362._m26[_9254].xy + _362._m23.zw) - _9637);
                            float _24980;
                            do
                            {
                                int _9667 = int(_362._m25.z);
                                if (_9667 > 0)
                                {
                                    float2 _9701 = _362._m22.xy * _362._m25.w;
                                    float _9703 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9711 = 1.0 / float(_9667);
                                    float _24978;
                                    float _24979;
                                    float2 _24981;
                                    _24981 = float2(cos(_9703), sin(_9703));
                                    _24979 = 0.0;
                                    _24978 = 0.0;
                                    for (int _24977 = 0; _24977 < _9667; )
                                    {
                                        float _9722 = (float(_24977) + 0.5) * _9711;
                                        float2 _9726 = _24981 * sqrt(_9722);
                                        float _9729 = 1.0 - (0.5 * _9722);
                                        _24981 = float2((_24981.x * (-0.7373688220977783203125)) - (_24981.y * 0.675490319728851318359375), (_24981.x * 0.675490319728851318359375) + (_24981.y * (-0.7373688220977783203125)));
                                        _24979 += _9729;
                                        _24978 += (_9729 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_9624 + (_9726 * _9701), _9650.xy, _9650.zw), _9451).xy, _9451));
                                        _24977++;
                                        continue;
                                    }
                                    _24980 = _24978 / _24979;
                                    break;
                                }
                                float _24976;
                                do
                                {
                                    int _9808 = int(_362._m22.z);
                                    if (_9808 <= 0)
                                    {
                                        float2 _9818 = fast::clamp(_9624, _9650.xy, _9650.zw);
                                        _24976 = spvDepthCast(_382).sample_compare(_382Smplr, float3(_9818, _9451).xy, _9451);
                                        break;
                                    }
                                    float2 _9831 = (_9624 / _362._m22.xy) + float2(0.5);
                                    float2 _9832 = floor(_9831);
                                    float2 _9837 = _9831 - _9832;
                                    float2 _9840 = _9832 - float2(0.5);
                                    bool _9844 = _9808 == 1;
                                    if (_9844)
                                    {
                                        float2 _9847 = _9837 * 2.0;
                                        _9792[0] = float2(3.0) - _9847;
                                        _9792[1] = float2(1.0) + _9847;
                                        _9793[0] = ((float2(2.0) - _9837) / _9792[0]) - float2(1.0);
                                        _9793[1] = (_9837 / _9792[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9874 = _9837 * 3.0;
                                        _9792[0] = float2(4.0) - _9874;
                                        _9792[1] = float2(7.0);
                                        _9792[2] = float2(1.0) + _9874;
                                        _9793[0] = ((float2(3.0) - (_9837 * 2.0)) / _9792[0]) - float2(2.0);
                                        _9793[1] = (float2(3.0) + _9837) / _9792[1];
                                        _9793[2] = (_9837 / _9792[2]) + float2(2.0);
                                    }
                                    int _25347 = _9844 ? 2 : 3;
                                    int _24966;
                                    float _24969;
                                    _24969 = 0.0;
                                    _24966 = 0;
                                    float _24975;
                                    for (; _24966 < _25347; _24969 = _24975, _24966++)
                                    {
                                        _24975 = _24969;
                                        for (int _24972 = 0; _24972 < _25347; )
                                        {
                                            _24975 += ((_9792[_24972].x * _9792[_24966].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_9840 + float2(_9793[_24972].x, _9793[_24966].y)), _9650.xy, _9650.zw), _9451).xy, _9451));
                                            _24972++;
                                            continue;
                                        }
                                    }
                                    _24976 = _24969 * (_9844 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24980 = _24976;
                                break;
                            } while(false);
                            _24982 = _24980;
                            break;
                        }
                        uint _9463 = _9254 - _9357;
                        if (_9463 >= uint(_362._m21.w))
                        {
                            _24982 = 1.0;
                            break;
                        }
                        float _9484 = _362._m27[_9463].w * length(in.m_2749 - _362._m27[_9463].xyz);
                        float3 _9502 = ((in.m_2749 + (_5616 * (_9484 * _362._m25.x))) + (_9288 * (_9484 * _362._m25.y))) - _362._m27[_9463].xyz;
                        float3 _9504 = abs(_9502);
                        float _9506 = _9504.x;
                        float _9508 = _9504.y;
                        bool _9509 = _9506 >= _9508;
                        bool _9517;
                        if (_9509)
                        {
                            _9517 = _9506 >= _9504.z;
                        }
                        else
                        {
                            _9517 = _9509;
                        }
                        float _24946;
                        int _24948;
                        if (_9517)
                        {
                            _24948 = (_9502.x > 0.0) ? 0 : 1;
                            _24946 = _9506;
                        }
                        else
                        {
                            float _9529 = _9504.z;
                            bool _9530 = _9508 >= _9529;
                            int _24949;
                            if (_9530)
                            {
                                _24949 = (_9502.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24949 = (_9502.z > 0.0) ? 4 : 5;
                            }
                            _24948 = _24949;
                            _24946 = _9530 ? _9508 : _9529;
                        }
                        if (_24946 <= 0.0)
                        {
                            _24982 = 1.0;
                            break;
                        }
                        float2 _9567 = float2(dot(_9502, _1344[_24948]), dot(_9502, _1353[_24948])) / float2(_24946 * _362._m24.z);
                        float _9574 = _362._m28[_9463].z + (_362._m28[_9463].w / _24946);
                        if (_9574 > 1.0)
                        {
                            _24982 = 1.0;
                            break;
                        }
                        float2 _9592 = _362._m28[_9463].xy + (float2(float(spvSMod(_24948, 3)), float(_24948 / 3)) * _362._m24.xy);
                        float2 _9980 = _9592 + (float2(0.5 + (0.5 * _9567.x), 0.5 - (0.5 * _9567.y)) * _362._m24.xy);
                        float2 _9993 = _362._m22.xy * 0.5;
                        float4 _10006 = float4(_9592 + _9993, (_9592 + _362._m24.xy) - _9993);
                        float _24964;
                        do
                        {
                            int _10023 = int(_362._m25.z);
                            if (_10023 > 0)
                            {
                                float2 _10057 = _362._m22.xy * _362._m25.w;
                                float _10059 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10067 = 1.0 / float(_10023);
                                float _24962;
                                float _24963;
                                float2 _24965;
                                _24965 = float2(cos(_10059), sin(_10059));
                                _24963 = 0.0;
                                _24962 = 0.0;
                                for (int _24961 = 0; _24961 < _10023; )
                                {
                                    float _10078 = (float(_24961) + 0.5) * _10067;
                                    float2 _10082 = _24965 * sqrt(_10078);
                                    float _10085 = 1.0 - (0.5 * _10078);
                                    _24965 = float2((_24965.x * (-0.7373688220977783203125)) - (_24965.y * 0.675490319728851318359375), (_24965.x * 0.675490319728851318359375) + (_24965.y * (-0.7373688220977783203125)));
                                    _24963 += _10085;
                                    _24962 += (_10085 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_9980 + (_10082 * _10057), _10006.xy, _10006.zw), _9574).xy, _9574));
                                    _24961++;
                                    continue;
                                }
                                _24964 = _24962 / _24963;
                                break;
                            }
                            float _24960;
                            do
                            {
                                int _10164 = int(_362._m22.z);
                                if (_10164 <= 0)
                                {
                                    _24960 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_9980, _10006.xy, _10006.zw), _9574).xy, _9574);
                                    break;
                                }
                                float2 _10187 = (_9980 / _362._m22.xy) + float2(0.5);
                                float2 _10188 = floor(_10187);
                                float2 _10193 = _10187 - _10188;
                                float2 _10196 = _10188 - float2(0.5);
                                bool _10200 = _10164 == 1;
                                if (_10200)
                                {
                                    float2 _10203 = _10193 * 2.0;
                                    _10148[0] = float2(3.0) - _10203;
                                    _10148[1] = float2(1.0) + _10203;
                                    _10149[0] = ((float2(2.0) - _10193) / _10148[0]) - float2(1.0);
                                    _10149[1] = (_10193 / _10148[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10230 = _10193 * 3.0;
                                    _10148[0] = float2(4.0) - _10230;
                                    _10148[1] = float2(7.0);
                                    _10148[2] = float2(1.0) + _10230;
                                    _10149[0] = ((float2(3.0) - (_10193 * 2.0)) / _10148[0]) - float2(2.0);
                                    _10149[1] = (float2(3.0) + _10193) / _10148[1];
                                    _10149[2] = (_10193 / _10148[2]) + float2(2.0);
                                }
                                int _25350 = _10200 ? 2 : 3;
                                int _24950;
                                float _24953;
                                _24953 = 0.0;
                                _24950 = 0;
                                float _24959;
                                for (; _24950 < _25350; _24953 = _24959, _24950++)
                                {
                                    _24959 = _24953;
                                    for (int _24956 = 0; _24956 < _25350; )
                                    {
                                        _24959 += ((_10148[_24956].x * _10148[_24950].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_10196 + float2(_10149[_24956].x, _10149[_24950].y)), _10006.xy, _10006.zw), _9574).xy, _9574));
                                        _24956++;
                                        continue;
                                    }
                                }
                                _24960 = _24953 * (_10200 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24964 = _24960;
                            break;
                        } while(false);
                        _24982 = _24964;
                        break;
                    } while(false);
                    _25048 = _9319 * _24982;
                }
                else
                {
                    _25048 = _9319;
                }
                float _5821 = dot(_23785, _9288);
                _5850 = _24555 + (((_23767 * fast::max(_5821, 0.0)) * _25048) + (_25048 * ((powr(fast::max(dot(_23785, fast::normalize(_9288 + _5605)), 0.0), _2056._m1.w) * _2056._m1.z) * step(0.0, _5821))));
            }
            _24554 = _24555;
        }
        else
        {
            _24554 = _5770;
        }
        _24711 = float3(0.0);
        _24553 = _24554;
    }
    else
    {
        float4 _23628;
        if (_5275)
        {
            float4 _23612;
            if (_22861.x > 0.0)
            {
                _23612 = _5684.sample(_1706, _22880, gradient2d(_22899.xy, _22899.zw)) * _22861.x;
            }
            else
            {
                _23612 = float4(0.0);
            }
            float4 _23626;
            if (_22861.y > 0.0)
            {
                _23626 = _23612 + (_5684.sample(_1706, _22924, gradient2d(_22944.xy, _22944.zw)) * _22861.y);
            }
            else
            {
                _23626 = _23612;
            }
            float4 _23627;
            if (_22861.z > 0.0)
            {
                _23627 = _23626 + (_5684.sample(_1706, _22971, gradient2d(_22993.xy, _22993.zw)) * _22861.z);
            }
            else
            {
                _23627 = _23626;
            }
            _23628 = _23627;
        }
        else
        {
            _23628 = _5684.sample(_1706, _5271);
        }
        float _5877 = fast::clamp((_2056._m4.x * _23628.z) * in.m_5873.y, 0.0, 1.0);
        float _5887 = fast::clamp((_2056._m4.y * _23628.y) * in.m_5873.x, 0.04500000178813934326171875, 1.0);
        float _23845;
        float _23846;
        if (_23645 > 0.0)
        {
            _23846 = mix(_5877, _23710.y, _23645);
            _23845 = mix(_5887, fast::max(_23710.x, 0.04500000178813934326171875), _23645);
        }
        else
        {
            _23846 = _5877;
            _23845 = _5887;
        }
        float3 _24556;
        float3 _24716;
        if (_2994._m1.z > 0.5)
        {
            float2 _10494 = (in.m_4694 - float2(0.5)) * 2.0;
            float _10496 = length(_10494);
            bool _10502 = _10496 > 1.0;
            float2 _24445;
            if (_10502)
            {
                _24445 = _10494 / float2(_10496);
            }
            else
            {
                _24445 = _10494;
            }
            float3 _11001;
            float3 _24446;
            do
            {
                float _10961 = asin(fast::min(length(_24445), 1.0));
                float _10964 = asin(fast::clamp(_2994._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _10968 = fast::min(_10961 / _10964, 1.0);
                float _10972 = 1.0 - (_10968 * _10968);
                float _10984 = precise::atan2(_24445.y, _24445.x + 9.999999717180685365747194737196e-10);
                float _10986 = sin(_10961);
                float _10988 = cos(_10984);
                float _10993 = sin(_10984);
                float _10996 = cos(_10961);
                float3 _10997 = float3(_10986 * _10988, _10986 * _10993, _10996);
                float _11000 = 1.0 + ((0.07999999821186065673828125 * _10972) * _10972);
                _11001 = _10997 * _11000;
                if (_10961 >= _10964)
                {
                    _24446 = _10997;
                    break;
                }
                _24446 = fast::normalize(_10997 + ((float3(_10996 * _10988, _10996 * _10993, -_10986) * (((0.319999992847442626953125 * _10968) * _10972) / _10964)) / float3(_11000)));
                break;
            } while(false);
            float3 _24447;
            if (_10502)
            {
                _24447 = float3(_24446.xy, -_24446.z);
            }
            else
            {
                _24447 = _24446;
            }
            float3 _24450;
            float3 _24451;
            float3 _24452;
            if (dot(in.m_2131.xyz, in.m_2131.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _10538 = fast::normalize(cross(_5616, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _24452 = _5616;
                _24451 = _10538;
                _24450 = cross(_10538, _5616);
            }
            else
            {
                float3 _10544 = fast::normalize(in.m_2131.xyz);
                float3 _10550 = _5616 - (_10544 * _24447.x);
                float _10552 = length(_10550);
                float2 _10560 = _24447.yz / float2(fast::max(length(_24447.yz), 9.9999999747524270787835121154785e-07));
                float3 _24448;
                if (_10552 > 9.9999999747524270787835121154785e-07)
                {
                    _24448 = _10550 / float3(_10552);
                }
                else
                {
                    _24448 = _5616;
                }
                float3 _10574 = cross(_10544, _24448);
                float _10576 = _10560.x;
                float _10580 = _10560.y;
                _24452 = (_24448 * _10580) + (_10574 * _10576);
                _24451 = (_24448 * _10576) - (_10574 * _10580);
                _24450 = _10544;
            }
            float _10606 = 1.08000004291534423828125 - _2994._m6.z;
            bool _10608 = _10496 < 1.0;
            bool _10615;
            if (_10608)
            {
                _10615 = _11001.z > _10606;
            }
            else
            {
                _10615 = _10608;
            }
            float3 _24457;
            float _24461;
            float _24463;
            if (_10615)
            {
                float3 _10620 = refract(-float3(dot(_5605, _24450), dot(_5605, _24451), dot(_5605, _24452)), _24447, 0.7485029697418212890625);
                float _10623 = _10620.z;
                float2 _24456;
                if (_10623 < (-0.001000000047497451305389404296875))
                {
                    _24456 = _11001.xy + (_10620.xy * ((_10606 - _11001.z) / _10623));
                }
                else
                {
                    _24456 = _10494;
                }
                float _10645 = length(_24456);
                float _10646 = smoothstep(_2994._m4.w - 0.0350000001490116119384765625, _2994._m4.w + 0.014999999664723873138427734375, _10645);
                float _11058 = _10645 / _2994._m4.w;
                float _11064 = precise::atan2(_24456.y, _24456.x + 9.999999717180685365747194737196e-10);
                float2 _11069 = float2(cos(_11064), sin(_11064));
                float3 _11076 = float3(_11069 * 26.0, _11058 * 2.2000000476837158203125);
                float3 _11161 = floor(_11076);
                float3 _11164 = _11076 - _11161;
                float3 _11172 = (_11164 * _11164) * (float3(3.0) - (_11164 * 2.0));
                uint3 _11239 = uint3(int3(_11161));
                uint _11252 = (((_11239.x * 1597334677u) ^ (_11239.y * 3812015801u)) ^ (_11239.z * 2798796415u)) * 1597334677u;
                uint3 _11267 = uint3(int3(_11161 + float3(1.0, 0.0, 0.0)));
                uint _11280 = (((_11267.x * 1597334677u) ^ (_11267.y * 3812015801u)) ^ (_11267.z * 2798796415u)) * 1597334677u;
                float _11181 = _11172.x;
                uint3 _11295 = uint3(int3(_11161 + float3(0.0, 1.0, 0.0)));
                uint _11308 = (((_11295.x * 1597334677u) ^ (_11295.y * 3812015801u)) ^ (_11295.z * 2798796415u)) * 1597334677u;
                uint3 _11323 = uint3(int3(_11161 + float3(1.0, 1.0, 0.0)));
                uint _11336 = (((_11323.x * 1597334677u) ^ (_11323.y * 3812015801u)) ^ (_11323.z * 2798796415u)) * 1597334677u;
                float _11197 = _11172.y;
                uint3 _11351 = uint3(int3(_11161 + float3(0.0, 0.0, 1.0)));
                uint _11364 = (((_11351.x * 1597334677u) ^ (_11351.y * 3812015801u)) ^ (_11351.z * 2798796415u)) * 1597334677u;
                uint3 _11379 = uint3(int3(_11161 + float3(1.0, 0.0, 1.0)));
                uint _11392 = (((_11379.x * 1597334677u) ^ (_11379.y * 3812015801u)) ^ (_11379.z * 2798796415u)) * 1597334677u;
                uint3 _11407 = uint3(int3(_11161 + float3(0.0, 1.0, 1.0)));
                uint _11420 = (((_11407.x * 1597334677u) ^ (_11407.y * 3812015801u)) ^ (_11407.z * 2798796415u)) * 1597334677u;
                uint3 _11435 = uint3(int3(_11161 + float3(1.0)));
                uint _11448 = (((_11435.x * 1597334677u) ^ (_11435.y * 3812015801u)) ^ (_11435.z * 2798796415u)) * 1597334677u;
                float3 _11086 = float3(_11069 * 61.0, (_11058 * 4.0) + 7.0);
                float3 _11474 = floor(_11086);
                float3 _11477 = _11086 - _11474;
                float3 _11485 = (_11477 * _11477) * (float3(3.0) - (_11477 * 2.0));
                uint3 _11552 = uint3(int3(_11474));
                uint _11565 = (((_11552.x * 1597334677u) ^ (_11552.y * 3812015801u)) ^ (_11552.z * 2798796415u)) * 1597334677u;
                uint3 _11580 = uint3(int3(_11474 + float3(1.0, 0.0, 0.0)));
                uint _11593 = (((_11580.x * 1597334677u) ^ (_11580.y * 3812015801u)) ^ (_11580.z * 2798796415u)) * 1597334677u;
                float _11494 = _11485.x;
                uint3 _11608 = uint3(int3(_11474 + float3(0.0, 1.0, 0.0)));
                uint _11621 = (((_11608.x * 1597334677u) ^ (_11608.y * 3812015801u)) ^ (_11608.z * 2798796415u)) * 1597334677u;
                uint3 _11636 = uint3(int3(_11474 + float3(1.0, 1.0, 0.0)));
                uint _11649 = (((_11636.x * 1597334677u) ^ (_11636.y * 3812015801u)) ^ (_11636.z * 2798796415u)) * 1597334677u;
                float _11510 = _11485.y;
                uint3 _11664 = uint3(int3(_11474 + float3(0.0, 0.0, 1.0)));
                uint _11677 = (((_11664.x * 1597334677u) ^ (_11664.y * 3812015801u)) ^ (_11664.z * 2798796415u)) * 1597334677u;
                uint3 _11692 = uint3(int3(_11474 + float3(1.0, 0.0, 1.0)));
                uint _11705 = (((_11692.x * 1597334677u) ^ (_11692.y * 3812015801u)) ^ (_11692.z * 2798796415u)) * 1597334677u;
                uint3 _11720 = uint3(int3(_11474 + float3(0.0, 1.0, 1.0)));
                uint _11733 = (((_11720.x * 1597334677u) ^ (_11720.y * 3812015801u)) ^ (_11720.z * 2798796415u)) * 1597334677u;
                uint3 _11748 = uint3(int3(_11474 + float3(1.0)));
                uint _11761 = (((_11748.x * 1597334677u) ^ (_11748.y * 3812015801u)) ^ (_11748.z * 2798796415u)) * 1597334677u;
                float3 _11097 = float3(_11069 * 9.0, (_11058 * 7.0) + 3.0);
                float3 _11787 = floor(_11097);
                float3 _11790 = _11097 - _11787;
                float3 _11798 = (_11790 * _11790) * (float3(3.0) - (_11790 * 2.0));
                uint3 _11865 = uint3(int3(_11787));
                uint _11878 = (((_11865.x * 1597334677u) ^ (_11865.y * 3812015801u)) ^ (_11865.z * 2798796415u)) * 1597334677u;
                uint3 _11893 = uint3(int3(_11787 + float3(1.0, 0.0, 0.0)));
                uint _11906 = (((_11893.x * 1597334677u) ^ (_11893.y * 3812015801u)) ^ (_11893.z * 2798796415u)) * 1597334677u;
                float _11807 = _11798.x;
                uint3 _11921 = uint3(int3(_11787 + float3(0.0, 1.0, 0.0)));
                uint _11934 = (((_11921.x * 1597334677u) ^ (_11921.y * 3812015801u)) ^ (_11921.z * 2798796415u)) * 1597334677u;
                uint3 _11949 = uint3(int3(_11787 + float3(1.0, 1.0, 0.0)));
                uint _11962 = (((_11949.x * 1597334677u) ^ (_11949.y * 3812015801u)) ^ (_11949.z * 2798796415u)) * 1597334677u;
                float _11823 = _11798.y;
                uint3 _11977 = uint3(int3(_11787 + float3(0.0, 0.0, 1.0)));
                uint _11990 = (((_11977.x * 1597334677u) ^ (_11977.y * 3812015801u)) ^ (_11977.z * 2798796415u)) * 1597334677u;
                uint3 _12005 = uint3(int3(_11787 + float3(1.0, 0.0, 1.0)));
                uint _12018 = (((_12005.x * 1597334677u) ^ (_12005.y * 3812015801u)) ^ (_12005.z * 2798796415u)) * 1597334677u;
                uint3 _12033 = uint3(int3(_11787 + float3(0.0, 1.0, 1.0)));
                uint _12046 = (((_12033.x * 1597334677u) ^ (_12033.y * 3812015801u)) ^ (_12033.z * 2798796415u)) * 1597334677u;
                uint3 _12061 = uint3(int3(_11787 + float3(1.0)));
                uint _12074 = (((_12061.x * 1597334677u) ^ (_12061.y * 3812015801u)) ^ (_12061.z * 2798796415u)) * 1597334677u;
                float _11101 = 1.10000002384185791015625 * ((mix(mix(mix(float((_11252 ^ (_11252 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11280 ^ (_11280 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11181), mix(float((_11308 ^ (_11308 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11336 ^ (_11336 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11181), _11197), mix(mix(float((_11364 ^ (_11364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11392 ^ (_11392 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11181), mix(float((_11420 ^ (_11420 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11448 ^ (_11448 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11181), _11197), _11172.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_11565 ^ (_11565 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11593 ^ (_11593 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11494), mix(float((_11621 ^ (_11621 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11649 ^ (_11649 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11494), _11510), mix(mix(float((_11677 ^ (_11677 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11705 ^ (_11705 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11494), mix(float((_11733 ^ (_11733 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11761 ^ (_11761 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11494), _11510), _11485.z) * 0.3499999940395355224609375));
                float3 _11124 = mix((_2994._m4.xyz * (0.449999988079071044921875 + _11101)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_11878 ^ (_11878 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11906 ^ (_11906 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11807), mix(float((_11934 ^ (_11934 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11962 ^ (_11962 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11807), _11823), mix(mix(float((_11990 ^ (_11990 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12018 ^ (_12018 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11807), mix(float((_12046 ^ (_12046 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12074 ^ (_12074 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11807), _11823), _11798.z))), (_2994._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_11058 - (_2994._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _12104 = _10494 / float2(fast::max(_10496, 9.9999997473787516355514526367188e-05));
                float3 _12112 = float3(_12104 * 6.0, (_10496 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12173 = floor(_12112);
                float3 _12176 = _12112 - _12173;
                float3 _12184 = (_12176 * _12176) * (float3(3.0) - (_12176 * 2.0));
                uint3 _12251 = uint3(int3(_12173));
                uint _12264 = (((_12251.x * 1597334677u) ^ (_12251.y * 3812015801u)) ^ (_12251.z * 2798796415u)) * 1597334677u;
                uint3 _12279 = uint3(int3(_12173 + float3(1.0, 0.0, 0.0)));
                uint _12292 = (((_12279.x * 1597334677u) ^ (_12279.y * 3812015801u)) ^ (_12279.z * 2798796415u)) * 1597334677u;
                float _12193 = _12184.x;
                uint3 _12307 = uint3(int3(_12173 + float3(0.0, 1.0, 0.0)));
                uint _12320 = (((_12307.x * 1597334677u) ^ (_12307.y * 3812015801u)) ^ (_12307.z * 2798796415u)) * 1597334677u;
                uint3 _12335 = uint3(int3(_12173 + float3(1.0, 1.0, 0.0)));
                uint _12348 = (((_12335.x * 1597334677u) ^ (_12335.y * 3812015801u)) ^ (_12335.z * 2798796415u)) * 1597334677u;
                float _12209 = _12184.y;
                uint3 _12363 = uint3(int3(_12173 + float3(0.0, 0.0, 1.0)));
                uint _12376 = (((_12363.x * 1597334677u) ^ (_12363.y * 3812015801u)) ^ (_12363.z * 2798796415u)) * 1597334677u;
                uint3 _12391 = uint3(int3(_12173 + float3(1.0, 0.0, 1.0)));
                uint _12404 = (((_12391.x * 1597334677u) ^ (_12391.y * 3812015801u)) ^ (_12391.z * 2798796415u)) * 1597334677u;
                uint3 _12419 = uint3(int3(_12173 + float3(0.0, 1.0, 1.0)));
                uint _12432 = (((_12419.x * 1597334677u) ^ (_12419.y * 3812015801u)) ^ (_12419.z * 2798796415u)) * 1597334677u;
                uint3 _12447 = uint3(int3(_12173 + float3(1.0)));
                uint _12460 = (((_12447.x * 1597334677u) ^ (_12447.y * 3812015801u)) ^ (_12447.z * 2798796415u)) * 1597334677u;
                float3 _12121 = float3(_12104 * 15.0, (_10496 * 5.0) + 9.30000019073486328125);
                float3 _12486 = floor(_12121);
                float3 _12489 = _12121 - _12486;
                float3 _12497 = (_12489 * _12489) * (float3(3.0) - (_12489 * 2.0));
                uint3 _12564 = uint3(int3(_12486));
                uint _12577 = (((_12564.x * 1597334677u) ^ (_12564.y * 3812015801u)) ^ (_12564.z * 2798796415u)) * 1597334677u;
                uint3 _12592 = uint3(int3(_12486 + float3(1.0, 0.0, 0.0)));
                uint _12605 = (((_12592.x * 1597334677u) ^ (_12592.y * 3812015801u)) ^ (_12592.z * 2798796415u)) * 1597334677u;
                float _12506 = _12497.x;
                uint3 _12620 = uint3(int3(_12486 + float3(0.0, 1.0, 0.0)));
                uint _12633 = (((_12620.x * 1597334677u) ^ (_12620.y * 3812015801u)) ^ (_12620.z * 2798796415u)) * 1597334677u;
                uint3 _12648 = uint3(int3(_12486 + float3(1.0, 1.0, 0.0)));
                uint _12661 = (((_12648.x * 1597334677u) ^ (_12648.y * 3812015801u)) ^ (_12648.z * 2798796415u)) * 1597334677u;
                float _12522 = _12497.y;
                uint3 _12676 = uint3(int3(_12486 + float3(0.0, 0.0, 1.0)));
                uint _12689 = (((_12676.x * 1597334677u) ^ (_12676.y * 3812015801u)) ^ (_12676.z * 2798796415u)) * 1597334677u;
                uint3 _12704 = uint3(int3(_12486 + float3(1.0, 0.0, 1.0)));
                uint _12717 = (((_12704.x * 1597334677u) ^ (_12704.y * 3812015801u)) ^ (_12704.z * 2798796415u)) * 1597334677u;
                uint3 _12732 = uint3(int3(_12486 + float3(0.0, 1.0, 1.0)));
                uint _12745 = (((_12732.x * 1597334677u) ^ (_12732.y * 3812015801u)) ^ (_12732.z * 2798796415u)) * 1597334677u;
                uint3 _12760 = uint3(int3(_12486 + float3(1.0)));
                uint _12773 = (((_12760.x * 1597334677u) ^ (_12760.y * 3812015801u)) ^ (_12760.z * 2798796415u)) * 1597334677u;
                float _12138 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12577 ^ (_12577 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12605 ^ (_12605 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12506), mix(float((_12633 ^ (_12633 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12661 ^ (_12661 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12506), _12522), mix(mix(float((_12689 ^ (_12689 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12717 ^ (_12717 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12506), mix(float((_12745 ^ (_12745 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12773 ^ (_12773 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12506), _12522), _12497.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10496);
                float _12147 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12264 ^ (_12264 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12292 ^ (_12292 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), mix(float((_12320 ^ (_12320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12348 ^ (_12348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), _12209), mix(mix(float((_12376 ^ (_12376 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12404 ^ (_12404 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), mix(float((_12432 ^ (_12432 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12460 ^ (_12460 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12193), _12209), _12184.z)) - 1.0), 24.0) + _12138) * smoothstep(_2994._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10496);
                _24463 = _10646;
                _24461 = 1.0 - _10646;
                _24457 = mix(mix(float3(0.0040000001899898052215576171875), _11124 * (1.0 - ((_2994._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _11058))), float3(smoothstep(_2994._m5.w - 0.02500000037252902984619140625, _2994._m5.w + 0.02500000037252902984619140625, _11058))), mix(_2994._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10496))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12147 * _2994._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _2994._m6.x)), float3(_10646));
            }
            else
            {
                float2 _12803 = _10494 / float2(fast::max(_10496, 9.9999997473787516355514526367188e-05));
                float3 _12811 = float3(_12803 * 6.0, (_10496 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12872 = floor(_12811);
                float3 _12875 = _12811 - _12872;
                float3 _12883 = (_12875 * _12875) * (float3(3.0) - (_12875 * 2.0));
                uint3 _12950 = uint3(int3(_12872));
                uint _12963 = (((_12950.x * 1597334677u) ^ (_12950.y * 3812015801u)) ^ (_12950.z * 2798796415u)) * 1597334677u;
                uint3 _12978 = uint3(int3(_12872 + float3(1.0, 0.0, 0.0)));
                uint _12991 = (((_12978.x * 1597334677u) ^ (_12978.y * 3812015801u)) ^ (_12978.z * 2798796415u)) * 1597334677u;
                float _12892 = _12883.x;
                uint3 _13006 = uint3(int3(_12872 + float3(0.0, 1.0, 0.0)));
                uint _13019 = (((_13006.x * 1597334677u) ^ (_13006.y * 3812015801u)) ^ (_13006.z * 2798796415u)) * 1597334677u;
                uint3 _13034 = uint3(int3(_12872 + float3(1.0, 1.0, 0.0)));
                uint _13047 = (((_13034.x * 1597334677u) ^ (_13034.y * 3812015801u)) ^ (_13034.z * 2798796415u)) * 1597334677u;
                float _12908 = _12883.y;
                uint3 _13062 = uint3(int3(_12872 + float3(0.0, 0.0, 1.0)));
                uint _13075 = (((_13062.x * 1597334677u) ^ (_13062.y * 3812015801u)) ^ (_13062.z * 2798796415u)) * 1597334677u;
                uint3 _13090 = uint3(int3(_12872 + float3(1.0, 0.0, 1.0)));
                uint _13103 = (((_13090.x * 1597334677u) ^ (_13090.y * 3812015801u)) ^ (_13090.z * 2798796415u)) * 1597334677u;
                uint3 _13118 = uint3(int3(_12872 + float3(0.0, 1.0, 1.0)));
                uint _13131 = (((_13118.x * 1597334677u) ^ (_13118.y * 3812015801u)) ^ (_13118.z * 2798796415u)) * 1597334677u;
                uint3 _13146 = uint3(int3(_12872 + float3(1.0)));
                uint _13159 = (((_13146.x * 1597334677u) ^ (_13146.y * 3812015801u)) ^ (_13146.z * 2798796415u)) * 1597334677u;
                float3 _12820 = float3(_12803 * 15.0, (_10496 * 5.0) + 9.30000019073486328125);
                float3 _13185 = floor(_12820);
                float3 _13188 = _12820 - _13185;
                float3 _13196 = (_13188 * _13188) * (float3(3.0) - (_13188 * 2.0));
                uint3 _13263 = uint3(int3(_13185));
                uint _13276 = (((_13263.x * 1597334677u) ^ (_13263.y * 3812015801u)) ^ (_13263.z * 2798796415u)) * 1597334677u;
                uint3 _13291 = uint3(int3(_13185 + float3(1.0, 0.0, 0.0)));
                uint _13304 = (((_13291.x * 1597334677u) ^ (_13291.y * 3812015801u)) ^ (_13291.z * 2798796415u)) * 1597334677u;
                float _13205 = _13196.x;
                uint3 _13319 = uint3(int3(_13185 + float3(0.0, 1.0, 0.0)));
                uint _13332 = (((_13319.x * 1597334677u) ^ (_13319.y * 3812015801u)) ^ (_13319.z * 2798796415u)) * 1597334677u;
                uint3 _13347 = uint3(int3(_13185 + float3(1.0, 1.0, 0.0)));
                uint _13360 = (((_13347.x * 1597334677u) ^ (_13347.y * 3812015801u)) ^ (_13347.z * 2798796415u)) * 1597334677u;
                float _13221 = _13196.y;
                uint3 _13375 = uint3(int3(_13185 + float3(0.0, 0.0, 1.0)));
                uint _13388 = (((_13375.x * 1597334677u) ^ (_13375.y * 3812015801u)) ^ (_13375.z * 2798796415u)) * 1597334677u;
                uint3 _13403 = uint3(int3(_13185 + float3(1.0, 0.0, 1.0)));
                uint _13416 = (((_13403.x * 1597334677u) ^ (_13403.y * 3812015801u)) ^ (_13403.z * 2798796415u)) * 1597334677u;
                uint3 _13431 = uint3(int3(_13185 + float3(0.0, 1.0, 1.0)));
                uint _13444 = (((_13431.x * 1597334677u) ^ (_13431.y * 3812015801u)) ^ (_13431.z * 2798796415u)) * 1597334677u;
                uint3 _13459 = uint3(int3(_13185 + float3(1.0)));
                uint _13472 = (((_13459.x * 1597334677u) ^ (_13459.y * 3812015801u)) ^ (_13459.z * 2798796415u)) * 1597334677u;
                float _12837 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13276 ^ (_13276 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13304 ^ (_13304 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13205), mix(float((_13332 ^ (_13332 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13360 ^ (_13360 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13205), _13221), mix(mix(float((_13388 ^ (_13388 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13416 ^ (_13416 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13205), mix(float((_13444 ^ (_13444 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13472 ^ (_13472 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13205), _13221), _13196.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10496);
                float _12846 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12963 ^ (_12963 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12991 ^ (_12991 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), mix(float((_13019 ^ (_13019 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13047 ^ (_13047 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), _12908), mix(mix(float((_13075 ^ (_13075 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13103 ^ (_13103 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), mix(float((_13131 ^ (_13131 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13159 ^ (_13159 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12892), _12908), _12883.z)) - 1.0), 24.0) + _12837) * smoothstep(_2994._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10496);
                _24463 = 1.0;
                _24461 = 0.0;
                _24457 = mix(_2994._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10496))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12846 * _2994._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_2994._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_2994._m4.w, _2994._m4.w + 0.070000000298023223876953125, _10496))));
            }
            float _10706 = _10494.y;
            float _10721 = _10502 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_10494.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _10706)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_10706))));
            float _10723 = mix(1.0, _10721, 0.60000002384185791015625);
            float _10726 = dot(_5616, _5598);
            float3 _10760 = mix(_5616, _24452, float3(_24461));
            float3 _10764 = reflect(-_5605, _5616);
            bool _13489 = _362._m29.x > 0.5;
            float3 _24481;
            float3 _24488;
            if (_13489)
            {
                float _13556 = _10760.x;
                float _13561 = _10760.z;
                float _13563 = (_362._m29.z * _13556) - (_362._m29.w * _13561);
                float _13565 = _10760.y;
                float _13576 = (_362._m29.w * _13556) + (_362._m29.z * _13561);
                float _13594 = 1.09254801273345947265625 * _13563;
                spvUnsafeArray<float, 9> _21914 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13565, 0.48860299587249755859375 * _13576, 0.48860299587249755859375 * _13563, _13594 * _13565, (1.09254801273345947265625 * _13565) * _13576, 0.3153919875621795654296875 * (((3.0 * _13576) * _13576) - 1.0), _13594 * _13576, 0.546274006366729736328125 * ((_13563 * _13563) - (_13565 * _13565)) });
                spvUnsafeArray<float, 9> _13508 = _21914;
                float3 _24466;
                _24466 = float3(0.0);
                for (int _24465 = 0; _24465 < 9; )
                {
                    _24466 += (_1704.read(uint2((int2(496, 256) + int2(_24465, 0))), 0).xyz * _13508[_24465]);
                    _24465++;
                    continue;
                }
                float _13689 = _10764.x;
                float _13694 = _10764.z;
                float2 _13726 = float2((precise::atan2((_362._m29.z * _13689) - (_362._m29.w * _13694), -((_362._m29.w * _13689) + (_362._m29.z * _13694))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_10764.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _13747 = (_13726 * float2(512.0, 256.0)) - float2(0.5);
                float2 _13749 = floor(_13747);
                float2 _13752 = _13747 - _13749;
                int _13755 = int(_13749.x);
                int _13758 = int(_13749.y);
                int _24467;
                if (_13755 < 0)
                {
                    _24467 = _13755 + 512;
                }
                else
                {
                    _24467 = _13755;
                }
                int _24468;
                if (_24467 >= 512)
                {
                    _24468 = _24467 - 512;
                }
                else
                {
                    _24468 = _24467;
                }
                int _13778 = _24468 + 1;
                int _25351 = (_13778 == 512) ? 0 : _13778;
                int _13793 = min((_13758 + 1), 255);
                int _13795 = max(_13758, 0);
                float3 _13848 = float3(_13752.x);
                float2 _13880 = (_13726 * float2(256.0, 128.0)) - float2(0.5);
                float2 _13882 = floor(_13880);
                float2 _13885 = _13880 - _13882;
                int _13888 = int(_13882.x);
                int _13891 = int(_13882.y);
                int _24474;
                if (_13888 < 0)
                {
                    _24474 = _13888 + 256;
                }
                else
                {
                    _24474 = _13888;
                }
                int _24475;
                if (_24474 >= 256)
                {
                    _24475 = _24474 - 256;
                }
                else
                {
                    _24475 = _24474;
                }
                int _13911 = _24475 + 1;
                int _25352 = (_13911 == 256) ? 0 : _13911;
                int _13926 = min((_13891 + 1), 127);
                int _13928 = max(_13891, 0);
                float3 _13981 = float3(_13885.x);
                _24488 = mix(mix(mix(_1704.read(uint2(int2(_24468, _13795)), 0).xyz, _1704.read(uint2(int2(_25351, _13795)), 0).xyz, _13848), mix(_1704.read(uint2(int2(_24468, _13793)), 0).xyz, _1704.read(uint2(int2(_25351, _13793)), 0).xyz, _13848), float3(_13752.y)), mix(mix(_1704.read(uint2((int2(0, 256) + int2(_24475, _13928))), 0).xyz, _1704.read(uint2((int2(0, 256) + int2(_25352, _13928))), 0).xyz, _13981), mix(_1704.read(uint2((int2(0, 256) + int2(_24475, _13926))), 0).xyz, _1704.read(uint2((int2(0, 256) + int2(_25352, _13926))), 0).xyz, _13981), float3(_13885.y)), float3(0.3499999940395355224609375)) * _362._m29.y;
                _24481 = fast::max(_24466, float3(0.0)) * _362._m29.y;
            }
            else
            {
                float3 _14009 = mix(_362._m9.xyz, _362._m8.xyz, float3((_10760.y * 0.5) + 0.5)) * _362._m8.w;
                _24488 = mix(mix(_362._m9.xyz, _362._m8.xyz, float3((_10764.y * 0.5) + 0.5)) * _362._m8.w, _14009, float3(0.070000000298023223876953125));
                _24481 = _14009;
            }
            float3 _10776 = (((float3((fast::max((dot(_24452, _5598) * 0.64999997615814208984375) + (_10726 * 0.3499999940395355224609375), 0.0) * _24461) + (fast::max((_10726 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _24463)) * _5647) * _23830) * _10723) + ((_24481 * _23844) * _10721);
            float _10780 = fast::max(dot(_5616, _5605), 9.9999997473787516355514526367188e-05);
            float _10786 = fast::clamp(_10726, 0.0, 1.0);
            float _10799 = fast::clamp(dot(_5616, _5610), 0.0, 1.0);
            float _14052 = ((_10799 * _10799) * (-0.999975979328155517578125)) + 1.0;
            float _14076 = sqrt(((_10780 * _10780) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _10817 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5605, _5610), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14052) * _14052) * fast::max((_10786 * _14076) + (_10780 * sqrt(((_10786 * _10786) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _10786) * _5647) * _23830) * _10723;
            float3 _24500;
            float3 _24514;
            if (_362._m13.w > 0.5)
            {
                float2 _14121 = fast::clamp(floor(gl_FragCoord.xy * _362._m12.xy), float2(0.0), _362._m13.xy - float2(1.0));
                uint _14149 = uint((((fast::clamp(floor((log2(fast::max(dot(_362._m11.xyz, in.m_2749) + _362._m11.w, 9.9999999747524270787835121154785e-07)) * _362._m12.z) + _362._m12.w), 0.0, _362._m13.z - 1.0) * _362._m13.y) + _14121.y) * _362._m13.x) + _14121.x);
                uint _14151 = _14149 >> uint(2);
                uint _14153 = _14149 & 3u;
                uint _14157 = _2878._m0[_14151][_14153] & 65535u;
                uint _14159 = _2878._m0[_14151][_14153] >> uint(16);
                float3 _24501;
                float3 _24515;
                _24515 = _10776;
                _24501 = _10817;
                for (uint _24497 = _14157; _24497 < (_14157 + _14159); )
                {
                    uint _14165 = _24497 / 3u;
                    uint _14178 = (_2899._m0[_14165 >> uint(2)][_14165 & 3u] >> ((_24497 - (_14165 * 3u)) * 10u)) & 1023u;
                    float3 _14195 = _2742._m0[_14178].xyz - in.m_2749;
                    float _14198 = dot(_14195, _14195);
                    float _14202 = _14198 * _2742._m0[_14178].w;
                    float _14207 = fast::clamp(1.0 - (_14202 * _14202), 0.0, 1.0);
                    float3 _14212 = _14195 * rsqrt(fast::max(_14198, 9.9999999392252902907785028219223e-09));
                    float _14230 = fast::clamp((dot(-_14212, _2784._m0[_14178].xyz) * _2776._m0[_14178].w) + _2784._m0[_14178].w, 0.0, 1.0);
                    float3 _10843 = (_2776._m0[_14178].xyz * ((((_14207 * _14207) * _14230) * _14230) / fast::max(_14198, 9.9999997473787516355514526367188e-05))) * _10723;
                    float _10847 = dot(_5616, _14212);
                    float3 _10878 = fast::normalize(_14212 + _5605);
                    float _10880 = fast::clamp(_10847, 0.0, 1.0);
                    float _10893 = fast::clamp(dot(_5616, _10878), 0.0, 1.0);
                    float _14269 = ((_10893 * _10893) * (-0.999975979328155517578125)) + 1.0;
                    _24515 += (float3((fast::max((dot(_24452, _14212) * 0.64999997615814208984375) + (_10847 * 0.3499999940395355224609375), 0.0) * _24461) + (fast::max((_10847 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _24463)) * _10843);
                    _24501 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5605, _10878), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14269) * _14269) * fast::max((_10880 * _14076) + (_10780 * sqrt(((_10880 * _10880) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _10880) * _10843);
                    _24497++;
                    continue;
                }
                _24514 = _24515;
                _24500 = _24501;
            }
            else
            {
                _24514 = _10776;
                _24500 = _10817;
            }
            float2 _24498;
            if (_13489)
            {
                _24498 = _1810.sample(_1812, (((float2(_10780, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _24498 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _10780)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _10925 = (float3(0.02500000037252902984619140625) * _24498.x) + float3(_24498.y);
            float3 _10933 = _24500 + ((_10925 * _24488) * mix(1.0, _10721, 0.699999988079071044921875));
            _24716 = _10933;
            _24556 = (((_24457 * _23767) * _24514) * (float3(1.0) - _10925)) + _10933;
        }
        else
        {
            float3 _23847;
            do
            {
                if ((_2994._m3.x <= 0.0) || (_2994._m3.y <= 0.0))
                {
                    _23847 = _23785;
                    break;
                }
                float3 _14879 = dfdx(in.m_2160);
                float3 _14881 = dfdy(in.m_2160);
                float _14888 = fast::max(length(_14879), length(_14881)) * _2994._m3.y;
                float _14891 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _14888);
                if (_14891 <= 0.0)
                {
                    _23847 = _23785;
                    break;
                }
                float3 _14899 = in.m_2160 * _2994._m3.y;
                float3 _15010 = floor(_14899);
                float3 _15013 = _14899 - _15010;
                float3 _15021 = (_15013 * _15013) * (float3(3.0) - (_15013 * 2.0));
                uint3 _15220 = uint3(int3(_15010));
                uint _15233 = (((_15220.x * 1597334677u) ^ (_15220.y * 3812015801u)) ^ (_15220.z * 2798796415u)) * 1597334677u;
                float _15240 = float((_15233 ^ (_15233 >> uint(16))) & 65535u);
                float _15241 = _15240 * 1.525902189314365386962890625e-05;
                uint3 _15248 = uint3(int3(_15010 + float3(1.0, 0.0, 0.0)));
                uint _15261 = (((_15248.x * 1597334677u) ^ (_15248.y * 3812015801u)) ^ (_15248.z * 2798796415u)) * 1597334677u;
                float _15269 = float((_15261 ^ (_15261 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15276 = uint3(int3(_15010 + float3(0.0, 1.0, 0.0)));
                uint _15289 = (((_15276.x * 1597334677u) ^ (_15276.y * 3812015801u)) ^ (_15276.z * 2798796415u)) * 1597334677u;
                float _15297 = float((_15289 ^ (_15289 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15304 = uint3(int3(_15010 + float3(1.0, 1.0, 0.0)));
                uint _15317 = (((_15304.x * 1597334677u) ^ (_15304.y * 3812015801u)) ^ (_15304.z * 2798796415u)) * 1597334677u;
                float _15325 = float((_15317 ^ (_15317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15332 = uint3(int3(_15010 + float3(0.0, 0.0, 1.0)));
                uint _15345 = (((_15332.x * 1597334677u) ^ (_15332.y * 3812015801u)) ^ (_15332.z * 2798796415u)) * 1597334677u;
                float _15353 = float((_15345 ^ (_15345 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15360 = uint3(int3(_15010 + float3(1.0, 0.0, 1.0)));
                uint _15373 = (((_15360.x * 1597334677u) ^ (_15360.y * 3812015801u)) ^ (_15360.z * 2798796415u)) * 1597334677u;
                float _15381 = float((_15373 ^ (_15373 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15388 = uint3(int3(_15010 + float3(0.0, 1.0, 1.0)));
                uint _15401 = (((_15388.x * 1597334677u) ^ (_15388.y * 3812015801u)) ^ (_15388.z * 2798796415u)) * 1597334677u;
                float _15409 = float((_15401 ^ (_15401 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15416 = uint3(int3(_15010 + float3(1.0)));
                uint _15429 = (((_15416.x * 1597334677u) ^ (_15416.y * 3812015801u)) ^ (_15416.z * 2798796415u)) * 1597334677u;
                float _15053 = _15269 - _15241;
                float _15056 = _15297 - _15241;
                float _15059 = _15353 - _15241;
                float _15062 = _15241 - _15269;
                float _15066 = (_15062 - _15297) + _15325;
                float _15073 = ((_15241 - _15297) - _15353) + _15409;
                float _15080 = (_15062 - _15353) + _15381;
                float _15096 = (((((((_15240 * (-1.525902189314365386962890625e-05)) + _15269) + _15297) - _15325) + _15353) - _15381) - _15409) + (float((_15429 ^ (_15429 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15100 = _15021.x;
                float _15105 = _15021.y;
                float _15110 = _15021.z;
                float _15116 = _15066 * _15100;
                float _15124 = _15073 * _15105;
                float _15132 = _15080 * _15110;
                float _15143 = (_15096 * _15100) * _15105;
                float _15147 = ((((((_15241 + (_15053 * _15100)) + (_15056 * _15105)) + (_15059 * _15110)) + (_15116 * _15105)) + (_15124 * _15110)) + (_15132 * _15100)) + (_15143 * _15110);
                float _14904 = 1.0 - _15147;
                float3 _14916 = (_14899 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _15470 = floor(_14916);
                float3 _15473 = _14916 - _15470;
                float3 _15481 = (_15473 * _15473) * (float3(3.0) - (_15473 * 2.0));
                uint3 _15680 = uint3(int3(_15470));
                uint _15693 = (((_15680.x * 1597334677u) ^ (_15680.y * 3812015801u)) ^ (_15680.z * 2798796415u)) * 1597334677u;
                float _15700 = float((_15693 ^ (_15693 >> uint(16))) & 65535u);
                float _15701 = _15700 * 1.525902189314365386962890625e-05;
                uint3 _15708 = uint3(int3(_15470 + float3(1.0, 0.0, 0.0)));
                uint _15721 = (((_15708.x * 1597334677u) ^ (_15708.y * 3812015801u)) ^ (_15708.z * 2798796415u)) * 1597334677u;
                float _15729 = float((_15721 ^ (_15721 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15736 = uint3(int3(_15470 + float3(0.0, 1.0, 0.0)));
                uint _15749 = (((_15736.x * 1597334677u) ^ (_15736.y * 3812015801u)) ^ (_15736.z * 2798796415u)) * 1597334677u;
                float _15757 = float((_15749 ^ (_15749 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15764 = uint3(int3(_15470 + float3(1.0, 1.0, 0.0)));
                uint _15777 = (((_15764.x * 1597334677u) ^ (_15764.y * 3812015801u)) ^ (_15764.z * 2798796415u)) * 1597334677u;
                float _15785 = float((_15777 ^ (_15777 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15792 = uint3(int3(_15470 + float3(0.0, 0.0, 1.0)));
                uint _15805 = (((_15792.x * 1597334677u) ^ (_15792.y * 3812015801u)) ^ (_15792.z * 2798796415u)) * 1597334677u;
                float _15813 = float((_15805 ^ (_15805 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15820 = uint3(int3(_15470 + float3(1.0, 0.0, 1.0)));
                uint _15833 = (((_15820.x * 1597334677u) ^ (_15820.y * 3812015801u)) ^ (_15820.z * 2798796415u)) * 1597334677u;
                float _15841 = float((_15833 ^ (_15833 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15848 = uint3(int3(_15470 + float3(0.0, 1.0, 1.0)));
                uint _15861 = (((_15848.x * 1597334677u) ^ (_15848.y * 3812015801u)) ^ (_15848.z * 2798796415u)) * 1597334677u;
                float _15869 = float((_15861 ^ (_15861 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15876 = uint3(int3(_15470 + float3(1.0)));
                uint _15889 = (((_15876.x * 1597334677u) ^ (_15876.y * 3812015801u)) ^ (_15876.z * 2798796415u)) * 1597334677u;
                float _15522 = _15701 - _15729;
                float _15526 = (_15522 - _15757) + _15785;
                float _15533 = ((_15701 - _15757) - _15813) + _15869;
                float _15540 = (_15522 - _15813) + _15841;
                float _15556 = (((((((_15700 * (-1.525902189314365386962890625e-05)) + _15729) + _15757) - _15785) + _15813) - _15841) - _15869) + (float((_15889 ^ (_15889 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15560 = _15481.x;
                float _15565 = _15481.y;
                float _15570 = _15481.z;
                float3 _14933 = ((float4(_15147, ((_15013 * 6.0) * (float3(1.0) - _15013)) * float3(((_15053 + (_15066 * _15105)) + _15132) + ((_15096 * _15105) * _15110), ((_15056 + (_15073 * _15110)) + _15116) + ((_15096 * _15110) * _15100), ((_15059 + (_15080 * _15100)) + _15124) + _15143)).yzw * (((4.0 * _14904) * _14904) * _14904)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_25330, ((_15473 * 6.0) * (float3(1.0) - _15473)) * float3((((_15729 - _15701) + (_15526 * _15565)) + (_15540 * _15570)) + ((_15556 * _15565) * _15570), (((_15757 - _15701) + (_15533 * _15570)) + (_15526 * _15560)) + ((_15556 * _15570) * _15560), (((_15813 - _15701) + (_15540 * _15560)) + (_15533 * _15565)) + ((_15556 * _15560) * _15565))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _14888 * 2.900000095367431640625)))) * ((0.25 * _2994._m3.x) * _14891);
                float3 _14941 = dfdx(in.m_2749);
                float3 _14943 = dfdy(in.m_2749);
                float3 _14946 = cross(_14943, _23785);
                float _14952 = dot(_14941, _14946);
                float _14954 = abs(_14952);
                if (_14954 < 9.9999996826552253889678874634872e-21)
                {
                    _23847 = _23785;
                    break;
                }
                _23847 = fast::normalize((_23785 * _14954) - (((_14946 * dot(_14933, _14879)) + (cross(_23785, _14941) * dot(_14933, _14881))) * sign(_14952)));
                break;
            } while(false);
            float _14479 = fast::max(dot(_23847, _5605), 9.9999997473787516355514526367188e-05);
            float3 _14487 = mix(float3(0.0280000008642673492431640625), _23767, float3(_23846));
            float3 _14493 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _2994._m0.w, float3(0.0), float3(1.0));
            bool _14496 = _2994._m0.w > 0.0;
            bool _14502;
            if (_14496)
            {
                _14502 = _2994._m1.x > 0.0;
            }
            else
            {
                _14502 = _14496;
            }
            bool _14509 = _14502 && (isunordered(_2994._m1.w, 0.5) || _2994._m1.w <= 0.5);
            float _23848;
            if (_14502)
            {
                _23848 = _2994._m1.y;
            }
            else
            {
                _23848 = 0.0;
            }
            bool _14519 = _23848 > 0.0;
            float _23849;
            if (_14509 || _14519)
            {
                _23849 = fast::clamp(length(fwidth(_5616)) / fast::max(length(fwidth(in.m_2749)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _23849 = 0.0;
            }
            float _14533 = fast::max(_23849, 2.0);
            spvUnsafeArray<float3, 2> _3248;
            spvUnsafeArray<float3, 2> _3255;
            spvUnsafeArray<float3, 2> _3261;
            spvUnsafeArray<float3, 2> _3268;
            if (_14509)
            {
                float3 _15910 = (_2994._m0.xyz * (_2994._m1.x * 0.5)) * _23849;
                for (int _23850 = 0; _23850 < 2; )
                {
                    float3 _15920 = _15910 * ((_23850 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _15923 = _15920 * 1.35562622547149658203125;
                    _3248[_23850] = cos(_15923);
                    _3255[_23850] = sin(_15923);
                    float3 _15933 = _15920 * 2.8569700717926025390625;
                    _3261[_23850] = cos(_15933);
                    _3268[_23850] = sin(_15933);
                    _23850++;
                    continue;
                }
            }
            float3 _23856;
            if (_14509)
            {
                _23856 = fast::normalize(mix(_23847, _5616, float3(_14493.x)));
            }
            else
            {
                _23856 = _23847;
            }
            float3 _23858;
            if (_14509)
            {
                _23858 = fast::normalize(mix(_23847, _5616, float3(_14493.y * 0.60000002384185791015625)));
            }
            else
            {
                _23858 = _23847;
            }
            float3 _23860;
            if (_14509)
            {
                _23860 = fast::normalize(mix(_23847, _5616, float3(_14493.z * 0.4000000059604644775390625)));
            }
            else
            {
                _23860 = _23847;
            }
            float _14586 = dot(_23858, _5598);
            float3 _14590 = float3(dot(_23856, _5598), _14586, dot(_23860, _5598));
            float3 _23863;
            if (_14509)
            {
                float3 _15955 = fast::clamp(_14590, float3(-1.0), float3(1.0));
                float3 _15962 = sqrt(fast::max(float3(1.0) - (_15955 * _15955), float3(0.0)));
                float3 _23862;
                _23862 = float3(0.0);
                for (int _23861 = 0; _23861 < 2; )
                {
                    _23862 += ((((fast::max(_15955, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_15955 * _3248[_23861]) - (_15962 * _3255[_23861]), float3(0.0)) + fast::max((_15955 * _3248[_23861]) + (_15962 * _3255[_23861]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_15955 * _3261[_23861]) - (_15962 * _3268[_23861]), float3(0.0)) + fast::max((_15955 * _3261[_23861]) + (_15962 * _3268[_23861]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_23861 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _23861++;
                    continue;
                }
                _23863 = mix(fast::max(_14590, float3(0.0)), _23862, _14493);
            }
            else
            {
                _23863 = float3(fast::max(_14586, 0.0));
            }
            float3 _14607 = (_23863 * _5647) * _23830;
            float3 _23870;
            do
            {
                float _16076 = fast::clamp(dot(_23847, _5598), 0.0, 1.0);
                if (_16076 <= 0.0)
                {
                    _23870 = float3(0.0);
                    break;
                }
                float _16084 = fast::clamp(dot(_23847, _5610), 0.0, 1.0);
                float _16095 = fast::clamp(_23845 * _2994._m2.x, 0.04500000178813934326171875, 1.0);
                float _16098 = _16095 * _16095;
                float _16158 = _16098 * _16098;
                float _16161 = _16084 * _16084;
                float _16165 = (_16161 * (_16158 - 1.0)) + 1.0;
                float _16183 = _14479 * _14479;
                float _16185 = 1.0 - _16158;
                float _16194 = _16076 * _16076;
                float _16106 = (_16158 / ((3.1415927410125732421875 * _16165) * _16165)) * (0.5 / fast::max((_16076 * sqrt((_16183 * _16185) + _16158)) + (_14479 * sqrt((_16194 * _16185) + _16158)), 9.9999997473787516355514526367188e-06));
                float _23869;
                if (_2994._m2.w > 0.5)
                {
                    float _16115 = fast::clamp(_23845 * _2994._m2.y, 0.04500000178813934326171875, 1.0);
                    float _16118 = _16115 * _16115;
                    float _16213 = _16118 * _16118;
                    float _16220 = (_16161 * (_16213 - 1.0)) + 1.0;
                    float _16240 = 1.0 - _16213;
                    _23869 = mix(_16106, (_16213 / ((3.1415927410125732421875 * _16220) * _16220)) * (0.5 / fast::max((_16076 * sqrt((_16183 * _16240) + _16213)) + (_14479 * sqrt((_16194 * _16240) + _16213)), 9.9999997473787516355514526367188e-06)), _2994._m2.z);
                }
                else
                {
                    _23869 = _16106;
                }
                _23870 = (_14487 + ((float3(1.0) - _14487) * powr(1.0 - fast::clamp(dot(_5605, _5610), 0.0, 1.0), 5.0))) * ((_23869 * 3.1415927410125732421875) * _16076);
                break;
            } while(false);
            float3 _14620 = (_23870 * _5647) * _23830;
            bool _14631;
            if (_14519)
            {
                _14631 = dot(_5616, _5598) < 0.100000001490116119384765625;
            }
            else
            {
                _14631 = _14519;
            }
            bool _14637;
            if (_14631)
            {
                _14637 = _362._m4.w > 0.0;
            }
            else
            {
                _14637 = _14631;
            }
            float3 _24053;
            if (_14637)
            {
                float3 _23951;
                if (_5621)
                {
                    float3 _23950;
                    do
                    {
                        int _16289 = int(_362._m21.x);
                        if ((_362._m5.w < 0.5) || (_16289 == 0))
                        {
                            float _16397 = (1200.0 / _14533) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _16404 = (-_16397) * _16397;
                            _23950 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16404 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16404 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16404 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16404 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16404 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16404 * 0.13495276868343353271484375));
                            break;
                        }
                        float _16308 = dot(_362._m20.xyz, in.m_2749) + _362._m20.w;
                        int _23875;
                        _23875 = 0;
                        for (;;)
                        {
                            bool _16314 = _23875 < (_16289 - 1);
                            bool _16322;
                            if (_16314)
                            {
                                _16322 = _16308 > _362._m16[_23875];
                            }
                            else
                            {
                                _16322 = _16314;
                            }
                            if (_16322)
                            {
                                _23875++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_16308 > _362._m16[_23875])
                        {
                            float _16442 = (1200.0 / _14533) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _16449 = (-_16442) * _16442;
                            _23950 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16449 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16449 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16449 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16449 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16449 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16449 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _16494;
                        float3 _16346 = in.m_2749 - (_5616 * fast::max(_362._m18[_23875] * 2.0, 0.0040000001899898052215576171875));
                        float _23894;
                        do
                        {
                            _16494 = _362._m14[_23875];
                            float4 _16500 = _16494 * float4(_16346 + (_5598 * 0.0199999995529651641845703125), 1.0);
                            float _16503 = _16500.x;
                            bool _16504 = _16503 < 0.0;
                            bool _16511;
                            if (!_16504)
                            {
                                _16511 = _16503 > 1.0;
                            }
                            else
                            {
                                _16511 = _16504;
                            }
                            bool _16518;
                            if (!_16511)
                            {
                                _16518 = _16500.y < 0.0;
                            }
                            else
                            {
                                _16518 = _16511;
                            }
                            bool _16525;
                            if (!_16518)
                            {
                                _16525 = _16500.y > 1.0;
                            }
                            else
                            {
                                _16525 = _16518;
                            }
                            if (_16525)
                            {
                                _23894 = 1.0;
                                break;
                            }
                            float _16562;
                            float2 _16538 = float2(float(_23875 & 1), float(_23875 >> 1)) * _362._m23.xy;
                            float _16541 = fast::min(_16500.z, 1.0);
                            float _23877;
                            do
                            {
                                _16562 = _362._m25.z;
                                if (_16562 <= 0.0)
                                {
                                    _23877 = _362._m22.z;
                                    break;
                                }
                                _23877 = fast::max(_362._m25.w * (length(float3(_16494[0].x, _16494[1].x, _16494[2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _16612 = _16538 + (_16500.xy * _362._m23.xy);
                            float2 _16625 = _362._m22.xy * 0.5;
                            float4 _16638 = float4(_16538 + _16625, (_16538 + _362._m23.xy) - _16625);
                            float _23892;
                            do
                            {
                                int _16655 = int(_16562);
                                if (_16655 > 0)
                                {
                                    float2 _16689 = _362._m22.xy * _23877;
                                    float _16691 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _16699 = 1.0 / float(_16655);
                                    float _23890;
                                    float _23891;
                                    float2 _23893;
                                    _23893 = float2(cos(_16691), sin(_16691));
                                    _23891 = 0.0;
                                    _23890 = 0.0;
                                    for (int _23889 = 0; _23889 < _16655; )
                                    {
                                        float _16710 = (float(_23889) + 0.5) * _16699;
                                        float2 _16714 = _23893 * sqrt(_16710);
                                        float _16717 = 1.0 - (0.5 * _16710);
                                        _23893 = float2((_23893.x * (-0.7373688220977783203125)) - (_23893.y * 0.675490319728851318359375), (_23893.x * 0.675490319728851318359375) + (_23893.y * (-0.7373688220977783203125)));
                                        _23891 += _16717;
                                        _23890 += (_16717 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_16612 + (_16714 * _16689), _16638.xy, _16638.zw), _16541).xy, _16541));
                                        _23889++;
                                        continue;
                                    }
                                    _23892 = _23890 / _23891;
                                    break;
                                }
                                float _23888;
                                do
                                {
                                    int _16796 = int(_362._m22.z);
                                    if (_16796 <= 0)
                                    {
                                        _23888 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_16612, _16638.xy, _16638.zw), _16541).xy, _16541);
                                        break;
                                    }
                                    float2 _16819 = (_16612 / _362._m22.xy) + float2(0.5);
                                    float2 _16820 = floor(_16819);
                                    float2 _16825 = _16819 - _16820;
                                    float2 _16828 = _16820 - float2(0.5);
                                    bool _16832 = _16796 == 1;
                                    spvUnsafeArray<float2, 3> _16780;
                                    spvUnsafeArray<float2, 3> _16781;
                                    if (_16832)
                                    {
                                        float2 _16835 = _16825 * 2.0;
                                        _16780[0] = float2(3.0) - _16835;
                                        _16780[1] = float2(1.0) + _16835;
                                        _16781[0] = ((float2(2.0) - _16825) / _16780[0]) - float2(1.0);
                                        _16781[1] = (_16825 / _16780[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _16862 = _16825 * 3.0;
                                        _16780[0] = float2(4.0) - _16862;
                                        _16780[1] = float2(7.0);
                                        _16780[2] = float2(1.0) + _16862;
                                        _16781[0] = ((float2(3.0) - (_16825 * 2.0)) / _16780[0]) - float2(2.0);
                                        _16781[1] = (float2(3.0) + _16825) / _16780[1];
                                        _16781[2] = (_16825 / _16780[2]) + float2(2.0);
                                    }
                                    int _25354 = _16832 ? 2 : 3;
                                    int _23878;
                                    float _23881;
                                    _23881 = 0.0;
                                    _23878 = 0;
                                    float _23887;
                                    for (; _23878 < _25354; _23881 = _23887, _23878++)
                                    {
                                        _23887 = _23881;
                                        for (int _23884 = 0; _23884 < _25354; )
                                        {
                                            _23887 += ((_16780[_23884].x * _16780[_23878].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_16828 + float2(_16781[_23884].x, _16781[_23878].y)), _16638.xy, _16638.zw), _16541).xy, _16541));
                                            _23884++;
                                            continue;
                                        }
                                    }
                                    _23888 = _23881 * (_16832 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _23892 = _23888;
                                break;
                            } while(false);
                            _23894 = _23892;
                            break;
                        } while(false);
                        if (_23894 <= 0.0)
                        {
                            _23950 = float3(0.0);
                            break;
                        }
                        float3 _23896;
                        float3 _23897;
                        _23897 = float3(1.0);
                        _23896 = float3(0.0);
                        float3 _16380;
                        float3 _17000;
                        spvUnsafeArray<float2, 3> _17302;
                        spvUnsafeArray<float2, 3> _17303;
                        for (int _23895 = 0; _23895 < 4; _23897 = _17000, _23896 = _16380, _23895++)
                        {
                            float _16964 = (_3101[_23895] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _16971 = (-_16964) * _16964;
                            _17000 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16971 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16971 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16971 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16971 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16971 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16971 * 0.13495276868343353271484375));
                            float _23927;
                            do
                            {
                                float4 _17022 = _16494 * float4(_16346 + (_5598 * _3101[_23895]), 1.0);
                                float _17025 = _17022.x;
                                bool _17026 = _17025 < 0.0;
                                bool _17033;
                                if (!_17026)
                                {
                                    _17033 = _17025 > 1.0;
                                }
                                else
                                {
                                    _17033 = _17026;
                                }
                                bool _17040;
                                if (!_17033)
                                {
                                    _17040 = _17022.y < 0.0;
                                }
                                else
                                {
                                    _17040 = _17033;
                                }
                                bool _17047;
                                if (!_17040)
                                {
                                    _17047 = _17022.y > 1.0;
                                }
                                else
                                {
                                    _17047 = _17040;
                                }
                                if (_17047)
                                {
                                    _23927 = 1.0;
                                    break;
                                }
                                float _17084;
                                float2 _17060 = float2(float(_23875 & 1), float(_23875 >> 1)) * _362._m23.xy;
                                float _17063 = fast::min(_17022.z, 1.0);
                                float _23910;
                                do
                                {
                                    _17084 = _362._m25.z;
                                    if (_17084 <= 0.0)
                                    {
                                        _23910 = _362._m22.z;
                                        break;
                                    }
                                    _23910 = fast::max(_362._m25.w * (length(float3(_16494[0].x, _16494[1].x, _16494[2].x)) / length(float3(_362._m14[0][0].x, _362._m14[0][1].x, _362._m14[0][2].x))), fast::min(_362._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _17134 = _17060 + (_17022.xy * _362._m23.xy);
                                float2 _17147 = _362._m22.xy * 0.5;
                                float4 _17160 = float4(_17060 + _17147, (_17060 + _362._m23.xy) - _17147);
                                float _23925;
                                do
                                {
                                    int _17177 = int(_17084);
                                    if (_17177 > 0)
                                    {
                                        float2 _17211 = _362._m22.xy * _23910;
                                        float _17213 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _17221 = 1.0 / float(_17177);
                                        float _23923;
                                        float _23924;
                                        float2 _23926;
                                        _23926 = float2(cos(_17213), sin(_17213));
                                        _23924 = 0.0;
                                        _23923 = 0.0;
                                        for (int _23922 = 0; _23922 < _17177; )
                                        {
                                            float _17232 = (float(_23922) + 0.5) * _17221;
                                            float _17239 = 1.0 - (0.5 * _17232);
                                            float2 _17249 = fast::clamp(_17134 + ((_23926 * sqrt(_17232)) * _17211), _17160.xy, _17160.zw);
                                            _23926 = float2((_23926.x * (-0.7373688220977783203125)) - (_23926.y * 0.675490319728851318359375), (_23926.x * 0.675490319728851318359375) + (_23926.y * (-0.7373688220977783203125)));
                                            _23924 += _17239;
                                            _23923 += (_17239 * spvDepthCast(_382).sample_compare(_382Smplr, float3(_17249, _17063).xy, _17063));
                                            _23922++;
                                            continue;
                                        }
                                        _23925 = _23923 / _23924;
                                        break;
                                    }
                                    float _23921;
                                    do
                                    {
                                        int _17318 = int(_362._m22.z);
                                        if (_17318 <= 0)
                                        {
                                            _23921 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_17134, _17160.xy, _17160.zw), _17063).xy, _17063);
                                            break;
                                        }
                                        float2 _17341 = (_17134 / _362._m22.xy) + float2(0.5);
                                        float2 _17342 = floor(_17341);
                                        float2 _17347 = _17341 - _17342;
                                        float2 _17350 = _17342 - float2(0.5);
                                        bool _17354 = _17318 == 1;
                                        if (_17354)
                                        {
                                            float2 _17357 = _17347 * 2.0;
                                            _17302[0] = float2(3.0) - _17357;
                                            _17302[1] = float2(1.0) + _17357;
                                            _17303[0] = ((float2(2.0) - _17347) / _17302[0]) - float2(1.0);
                                            _17303[1] = (_17347 / _17302[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17384 = _17347 * 3.0;
                                            _17302[0] = float2(4.0) - _17384;
                                            _17302[1] = float2(7.0);
                                            _17302[2] = float2(1.0) + _17384;
                                            _17303[0] = ((float2(3.0) - (_17347 * 2.0)) / _17302[0]) - float2(2.0);
                                            _17303[1] = (float2(3.0) + _17347) / _17302[1];
                                            _17303[2] = (_17347 / _17302[2]) + float2(2.0);
                                        }
                                        int _25356 = _17354 ? 2 : 3;
                                        int _23911;
                                        float _23914;
                                        _23914 = 0.0;
                                        _23911 = 0;
                                        float _23920;
                                        for (; _23911 < _25356; _23914 = _23920, _23911++)
                                        {
                                            _23920 = _23914;
                                            for (int _23917 = 0; _23917 < _25356; )
                                            {
                                                _23920 += ((_17302[_23917].x * _17302[_23911].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_17350 + float2(_17303[_23917].x, _17303[_23911].y)), _17160.xy, _17160.zw), _17063).xy, _17063));
                                                _23917++;
                                                continue;
                                            }
                                        }
                                        _23921 = _23914 * (_17354 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _23925 = _23921;
                                    break;
                                } while(false);
                                _23927 = _23925;
                                break;
                            } while(false);
                            _16380 = _23896 + ((_23897 - _17000) * _23927);
                        }
                        _23950 = _23896;
                        break;
                    } while(false);
                    _23951 = _23950;
                }
                else
                {
                    float _17486 = (1200.0 / _14533) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                    float _17493 = (-_17486) * _17486;
                    _23951 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17493 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17493 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17493 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17493 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17493 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17493 * 0.13495276868343353271484375));
                }
                float _14654 = dot(_5616, _5598);
                _24053 = _14607 + ((_23951 * _5647) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _14654) * fast::clamp(0.300000011920928955078125 - _14654, 0.0, 1.0)) * _23848) * 2.0));
            }
            else
            {
                _24053 = _14607;
            }
            float3 _24052;
            float3 _24064;
            if (_362._m13.w > 0.5)
            {
                float2 _17558 = fast::clamp(floor(gl_FragCoord.xy * _362._m12.xy), float2(0.0), _362._m13.xy - float2(1.0));
                uint _17586 = uint((((fast::clamp(floor((log2(fast::max(dot(_362._m11.xyz, in.m_2749) + _362._m11.w, 9.9999999747524270787835121154785e-07)) * _362._m12.z) + _362._m12.w), 0.0, _362._m13.z - 1.0) * _362._m13.y) + _17558.y) * _362._m13.x) + _17558.x);
                uint _17588 = _17586 >> uint(2);
                uint _17590 = _17586 & 3u;
                uint _17594 = _2878._m0[_17588][_17590] & 65535u;
                uint _17596 = _2878._m0[_17588][_17590] >> uint(16);
                float3 _24054;
                float3 _24095;
                _24095 = _14620;
                _24054 = _24053;
                float3 _14740;
                spvUnsafeArray<float2, 3> _18153;
                spvUnsafeArray<float2, 3> _18154;
                spvUnsafeArray<float2, 3> _18509;
                spvUnsafeArray<float2, 3> _18510;
                spvUnsafeArray<float2, 3> _19606;
                spvUnsafeArray<float2, 3> _19607;
                spvUnsafeArray<float2, 3> _19962;
                spvUnsafeArray<float2, 3> _19963;
                spvUnsafeArray<float2, 3> _20655;
                spvUnsafeArray<float2, 3> _20656;
                spvUnsafeArray<float2, 3> _21011;
                spvUnsafeArray<float2, 3> _21012;
                float3 _25153;
                for (uint _23983 = _17594; _23983 < (_17594 + _17596); _24095 = _14740, _24054 = _25153, _23983++)
                {
                    uint _17602 = _23983 / 3u;
                    uint _17615 = (_2899._m0[_17602 >> uint(2)][_17602 & 3u] >> ((_23983 - (_17602 * 3u)) * 10u)) & 1023u;
                    float3 _17632 = _2742._m0[_17615].xyz - in.m_2749;
                    float _17635 = dot(_17632, _17632);
                    float _17639 = _17635 * _2742._m0[_17615].w;
                    float _17644 = fast::clamp(1.0 - (_17639 * _17639), 0.0, 1.0);
                    float3 _17649 = _17632 * rsqrt(fast::max(_17635, 9.9999999392252902907785028219223e-09));
                    float _17667 = fast::clamp((dot(-_17649, _2784._m0[_17615].xyz) * _2776._m0[_17615].w) + _2784._m0[_17615].w, 0.0, 1.0);
                    float3 _17680 = _2776._m0[_17615].xyz * ((((_17644 * _17644) * _17667) * _17667) / fast::max(_17635, 9.9999997473787516355514526367188e-05));
                    float _24133;
                    if (_5621)
                    {
                        float _24132;
                        do
                        {
                            uint _17718 = uint(_362._m21.z);
                            if (_17615 < _17718)
                            {
                                float _17740 = _362._m26[_17615].z * fast::max((_362._m15[_17615] * float4(in.m_2749, 1.0)).w, 0.0);
                                float4 _17764 = _362._m15[_17615] * float4((in.m_2749 + (_5616 * (_17740 * _362._m25.x))) + (_17649 * (_17740 * _362._m25.y)), 1.0);
                                float _17766 = _17764.w;
                                if (_17766 <= 0.0)
                                {
                                    _24132 = 1.0;
                                    break;
                                }
                                float3 _17775 = _17764.xyz / float3(_17766);
                                float _17777 = _17775.x;
                                bool _17778 = _17777 < 0.0;
                                bool _17785;
                                if (!_17778)
                                {
                                    _17785 = _17777 > 1.0;
                                }
                                else
                                {
                                    _17785 = _17778;
                                }
                                bool _17792;
                                if (!_17785)
                                {
                                    _17792 = _17775.y < 0.0;
                                }
                                else
                                {
                                    _17792 = _17785;
                                }
                                bool _17799;
                                if (!_17792)
                                {
                                    _17799 = _17775.y > 1.0;
                                }
                                else
                                {
                                    _17799 = _17792;
                                }
                                bool _17806;
                                if (!_17799)
                                {
                                    _17806 = _17775.z > 1.0;
                                }
                                else
                                {
                                    _17806 = _17799;
                                }
                                if (_17806)
                                {
                                    _24132 = 1.0;
                                    break;
                                }
                                float _17812 = _17775.z;
                                float2 _17985 = _362._m26[_17615].xy + (_17775.xy * _362._m23.zw);
                                float2 _17998 = _362._m22.xy * 0.5;
                                float4 _18011 = float4(_362._m26[_17615].xy + _17998, (_362._m26[_17615].xy + _362._m23.zw) - _17998);
                                float _24130;
                                do
                                {
                                    int _18028 = int(_362._m25.z);
                                    if (_18028 > 0)
                                    {
                                        float2 _18062 = _362._m22.xy * _362._m25.w;
                                        float _18064 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18072 = 1.0 / float(_18028);
                                        float _24128;
                                        float _24129;
                                        float2 _24131;
                                        _24131 = float2(cos(_18064), sin(_18064));
                                        _24129 = 0.0;
                                        _24128 = 0.0;
                                        for (int _24127 = 0; _24127 < _18028; )
                                        {
                                            float _18083 = (float(_24127) + 0.5) * _18072;
                                            float2 _18087 = _24131 * sqrt(_18083);
                                            float _18090 = 1.0 - (0.5 * _18083);
                                            _24131 = float2((_24131.x * (-0.7373688220977783203125)) - (_24131.y * 0.675490319728851318359375), (_24131.x * 0.675490319728851318359375) + (_24131.y * (-0.7373688220977783203125)));
                                            _24129 += _18090;
                                            _24128 += (_18090 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_17985 + (_18087 * _18062), _18011.xy, _18011.zw), _17812).xy, _17812));
                                            _24127++;
                                            continue;
                                        }
                                        _24130 = _24128 / _24129;
                                        break;
                                    }
                                    float _24126;
                                    do
                                    {
                                        int _18169 = int(_362._m22.z);
                                        if (_18169 <= 0)
                                        {
                                            float2 _18179 = fast::clamp(_17985, _18011.xy, _18011.zw);
                                            _24126 = spvDepthCast(_382).sample_compare(_382Smplr, float3(_18179, _17812).xy, _17812);
                                            break;
                                        }
                                        float2 _18192 = (_17985 / _362._m22.xy) + float2(0.5);
                                        float2 _18193 = floor(_18192);
                                        float2 _18198 = _18192 - _18193;
                                        float2 _18201 = _18193 - float2(0.5);
                                        bool _18205 = _18169 == 1;
                                        if (_18205)
                                        {
                                            float2 _18208 = _18198 * 2.0;
                                            _18153[0] = float2(3.0) - _18208;
                                            _18153[1] = float2(1.0) + _18208;
                                            _18154[0] = ((float2(2.0) - _18198) / _18153[0]) - float2(1.0);
                                            _18154[1] = (_18198 / _18153[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18235 = _18198 * 3.0;
                                            _18153[0] = float2(4.0) - _18235;
                                            _18153[1] = float2(7.0);
                                            _18153[2] = float2(1.0) + _18235;
                                            _18154[0] = ((float2(3.0) - (_18198 * 2.0)) / _18153[0]) - float2(2.0);
                                            _18154[1] = (float2(3.0) + _18198) / _18153[1];
                                            _18154[2] = (_18198 / _18153[2]) + float2(2.0);
                                        }
                                        int _25358 = _18205 ? 2 : 3;
                                        int _24116;
                                        float _24119;
                                        _24119 = 0.0;
                                        _24116 = 0;
                                        float _24125;
                                        for (; _24116 < _25358; _24119 = _24125, _24116++)
                                        {
                                            _24125 = _24119;
                                            for (int _24122 = 0; _24122 < _25358; )
                                            {
                                                _24125 += ((_18153[_24122].x * _18153[_24116].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_18201 + float2(_18154[_24122].x, _18154[_24116].y)), _18011.xy, _18011.zw), _17812).xy, _17812));
                                                _24122++;
                                                continue;
                                            }
                                        }
                                        _24126 = _24119 * (_18205 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24130 = _24126;
                                    break;
                                } while(false);
                                _24132 = _24130;
                                break;
                            }
                            uint _17824 = _17615 - _17718;
                            if (_17824 >= uint(_362._m21.w))
                            {
                                _24132 = 1.0;
                                break;
                            }
                            float _17845 = _362._m27[_17824].w * length(in.m_2749 - _362._m27[_17824].xyz);
                            float3 _17863 = ((in.m_2749 + (_5616 * (_17845 * _362._m25.x))) + (_17649 * (_17845 * _362._m25.y))) - _362._m27[_17824].xyz;
                            float3 _17865 = abs(_17863);
                            float _17867 = _17865.x;
                            float _17869 = _17865.y;
                            bool _17870 = _17867 >= _17869;
                            bool _17878;
                            if (_17870)
                            {
                                _17878 = _17867 >= _17865.z;
                            }
                            else
                            {
                                _17878 = _17870;
                            }
                            float _24096;
                            int _24098;
                            if (_17878)
                            {
                                _24098 = (_17863.x > 0.0) ? 0 : 1;
                                _24096 = _17867;
                            }
                            else
                            {
                                float _17890 = _17865.z;
                                bool _17891 = _17869 >= _17890;
                                int _24099;
                                if (_17891)
                                {
                                    _24099 = (_17863.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _24099 = (_17863.z > 0.0) ? 4 : 5;
                                }
                                _24098 = _24099;
                                _24096 = _17891 ? _17869 : _17890;
                            }
                            if (_24096 <= 0.0)
                            {
                                _24132 = 1.0;
                                break;
                            }
                            float2 _17928 = float2(dot(_17863, _1344[_24098]), dot(_17863, _1353[_24098])) / float2(_24096 * _362._m24.z);
                            float _17935 = _362._m28[_17824].z + (_362._m28[_17824].w / _24096);
                            if (_17935 > 1.0)
                            {
                                _24132 = 1.0;
                                break;
                            }
                            float2 _17953 = _362._m28[_17824].xy + (float2(float(spvSMod(_24098, 3)), float(_24098 / 3)) * _362._m24.xy);
                            float2 _18341 = _17953 + (float2(0.5 + (0.5 * _17928.x), 0.5 - (0.5 * _17928.y)) * _362._m24.xy);
                            float2 _18354 = _362._m22.xy * 0.5;
                            float4 _18367 = float4(_17953 + _18354, (_17953 + _362._m24.xy) - _18354);
                            float _24114;
                            do
                            {
                                int _18384 = int(_362._m25.z);
                                if (_18384 > 0)
                                {
                                    float2 _18418 = _362._m22.xy * _362._m25.w;
                                    float _18420 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18428 = 1.0 / float(_18384);
                                    float _24112;
                                    float _24113;
                                    float2 _24115;
                                    _24115 = float2(cos(_18420), sin(_18420));
                                    _24113 = 0.0;
                                    _24112 = 0.0;
                                    for (int _24111 = 0; _24111 < _18384; )
                                    {
                                        float _18439 = (float(_24111) + 0.5) * _18428;
                                        float2 _18443 = _24115 * sqrt(_18439);
                                        float _18446 = 1.0 - (0.5 * _18439);
                                        _24115 = float2((_24115.x * (-0.7373688220977783203125)) - (_24115.y * 0.675490319728851318359375), (_24115.x * 0.675490319728851318359375) + (_24115.y * (-0.7373688220977783203125)));
                                        _24113 += _18446;
                                        _24112 += (_18446 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_18341 + (_18443 * _18418), _18367.xy, _18367.zw), _17935).xy, _17935));
                                        _24111++;
                                        continue;
                                    }
                                    _24114 = _24112 / _24113;
                                    break;
                                }
                                float _24110;
                                do
                                {
                                    int _18525 = int(_362._m22.z);
                                    if (_18525 <= 0)
                                    {
                                        _24110 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_18341, _18367.xy, _18367.zw), _17935).xy, _17935);
                                        break;
                                    }
                                    float2 _18548 = (_18341 / _362._m22.xy) + float2(0.5);
                                    float2 _18549 = floor(_18548);
                                    float2 _18554 = _18548 - _18549;
                                    float2 _18557 = _18549 - float2(0.5);
                                    bool _18561 = _18525 == 1;
                                    if (_18561)
                                    {
                                        float2 _18564 = _18554 * 2.0;
                                        _18509[0] = float2(3.0) - _18564;
                                        _18509[1] = float2(1.0) + _18564;
                                        _18510[0] = ((float2(2.0) - _18554) / _18509[0]) - float2(1.0);
                                        _18510[1] = (_18554 / _18509[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18591 = _18554 * 3.0;
                                        _18509[0] = float2(4.0) - _18591;
                                        _18509[1] = float2(7.0);
                                        _18509[2] = float2(1.0) + _18591;
                                        _18510[0] = ((float2(3.0) - (_18554 * 2.0)) / _18509[0]) - float2(2.0);
                                        _18510[1] = (float2(3.0) + _18554) / _18509[1];
                                        _18510[2] = (_18554 / _18509[2]) + float2(2.0);
                                    }
                                    int _25361 = _18561 ? 2 : 3;
                                    int _24100;
                                    float _24103;
                                    _24103 = 0.0;
                                    _24100 = 0;
                                    float _24109;
                                    for (; _24100 < _25361; _24103 = _24109, _24100++)
                                    {
                                        _24109 = _24103;
                                        for (int _24106 = 0; _24106 < _25361; )
                                        {
                                            _24109 += ((_18509[_24106].x * _18509[_24100].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_18557 + float2(_18510[_24106].x, _18510[_24100].y)), _18367.xy, _18367.zw), _17935).xy, _17935));
                                            _24106++;
                                            continue;
                                        }
                                    }
                                    _24110 = _24103 * (_18561 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24114 = _24110;
                                break;
                            } while(false);
                            _24132 = _24114;
                            break;
                        } while(false);
                        _24133 = _24132;
                    }
                    else
                    {
                        _24133 = 1.0;
                    }
                    float _14704 = dot(_23858, _17649);
                    float3 _14708 = float3(dot(_23856, _17649), _14704, dot(_23860, _17649));
                    float3 _24136;
                    if (_14509)
                    {
                        float3 _18695 = fast::clamp(_14708, float3(-1.0), float3(1.0));
                        float3 _18702 = sqrt(fast::max(float3(1.0) - (_18695 * _18695), float3(0.0)));
                        float3 _24135;
                        _24135 = float3(0.0);
                        for (int _24134 = 0; _24134 < 2; )
                        {
                            _24135 += ((((fast::max(_18695, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_18695 * _3248[_24134]) - (_18702 * _3255[_24134]), float3(0.0)) + fast::max((_18695 * _3248[_24134]) + (_18702 * _3255[_24134]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_18695 * _3261[_24134]) - (_18702 * _3268[_24134]), float3(0.0)) + fast::max((_18695 * _3261[_24134]) + (_18702 * _3268[_24134]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24134 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _24134++;
                            continue;
                        }
                        _24136 = mix(fast::max(_14708, float3(0.0)), _24135, _14493);
                    }
                    else
                    {
                        _24136 = float3(fast::max(_14704, 0.0));
                    }
                    float3 _14727 = _24054 + ((_24136 * _17680) * _24133);
                    float3 _24184;
                    do
                    {
                        float3 _18812 = fast::normalize(_17649 + _5605);
                        float _18816 = fast::clamp(dot(_23847, _17649), 0.0, 1.0);
                        if (_18816 <= 0.0)
                        {
                            _24184 = float3(0.0);
                            break;
                        }
                        float _18824 = fast::clamp(dot(_23847, _18812), 0.0, 1.0);
                        float _18835 = fast::clamp(_23845 * _2994._m2.x, 0.04500000178813934326171875, 1.0);
                        float _18838 = _18835 * _18835;
                        float _18898 = _18838 * _18838;
                        float _18901 = _18824 * _18824;
                        float _18905 = (_18901 * (_18898 - 1.0)) + 1.0;
                        float _18923 = _14479 * _14479;
                        float _18925 = 1.0 - _18898;
                        float _18934 = _18816 * _18816;
                        float _18846 = (_18898 / ((3.1415927410125732421875 * _18905) * _18905)) * (0.5 / fast::max((_18816 * sqrt((_18923 * _18925) + _18898)) + (_14479 * sqrt((_18934 * _18925) + _18898)), 9.9999997473787516355514526367188e-06));
                        float _24183;
                        if (_2994._m2.w > 0.5)
                        {
                            float _18855 = fast::clamp(_23845 * _2994._m2.y, 0.04500000178813934326171875, 1.0);
                            float _18858 = _18855 * _18855;
                            float _18953 = _18858 * _18858;
                            float _18960 = (_18901 * (_18953 - 1.0)) + 1.0;
                            float _18980 = 1.0 - _18953;
                            _24183 = mix(_18846, (_18953 / ((3.1415927410125732421875 * _18960) * _18960)) * (0.5 / fast::max((_18816 * sqrt((_18923 * _18980) + _18953)) + (_14479 * sqrt((_18934 * _18980) + _18953)), 9.9999997473787516355514526367188e-06)), _2994._m2.z);
                        }
                        else
                        {
                            _24183 = _18846;
                        }
                        _24184 = (_14487 + ((float3(1.0) - _14487) * powr(1.0 - fast::clamp(dot(_5605, _18812), 0.0, 1.0), 5.0))) * ((_24183 * 3.1415927410125732421875) * _18816);
                        break;
                    } while(false);
                    _14740 = _24095 + ((_24184 * _17680) * _24133);
                    bool _14749;
                    if (_14519)
                    {
                        _14749 = dot(_5616, _17649) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _14749 = _14519;
                    }
                    if (_14749)
                    {
                        float3 _24328;
                        if (_5621)
                        {
                            float3 _24327;
                            do
                            {
                                if (_17615 >= uint(_362._m21.z + _362._m21.w))
                                {
                                    float _19097 = (1200.0 / _14533) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                                    float _19104 = (-_19097) * _19097;
                                    _24327 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_19104 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_19104 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_19104 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_19104 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_19104 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_19104 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _19171;
                                bool _19174;
                                float3 _19042 = in.m_2749 - (_5616 * 0.0040000001899898052215576171875);
                                float3 _19046 = _19042 + (_17649 * 0.0199999995529651641845703125);
                                float _24246;
                                do
                                {
                                    _19171 = uint(_362._m21.z);
                                    _19174 = _17615 < _19171;
                                    if (_19174)
                                    {
                                        float _19193 = _362._m26[_17615].z * fast::max((_362._m15[_17615] * float4(_19046, 1.0)).w, 0.0);
                                        float4 _19217 = _362._m15[_17615] * float4((_19046 + (_5616 * (_19193 * _362._m25.x))) + (_17649 * (_19193 * _362._m25.y)), 1.0);
                                        float _19219 = _19217.w;
                                        if (_19219 <= 0.0)
                                        {
                                            _24246 = 1.0;
                                            break;
                                        }
                                        float3 _19228 = _19217.xyz / float3(_19219);
                                        float _19230 = _19228.x;
                                        bool _19231 = _19230 < 0.0;
                                        bool _19238;
                                        if (!_19231)
                                        {
                                            _19238 = _19230 > 1.0;
                                        }
                                        else
                                        {
                                            _19238 = _19231;
                                        }
                                        bool _19245;
                                        if (!_19238)
                                        {
                                            _19245 = _19228.y < 0.0;
                                        }
                                        else
                                        {
                                            _19245 = _19238;
                                        }
                                        bool _19252;
                                        if (!_19245)
                                        {
                                            _19252 = _19228.y > 1.0;
                                        }
                                        else
                                        {
                                            _19252 = _19245;
                                        }
                                        bool _19259;
                                        if (!_19252)
                                        {
                                            _19259 = _19228.z > 1.0;
                                        }
                                        else
                                        {
                                            _19259 = _19252;
                                        }
                                        if (_19259)
                                        {
                                            _24246 = 1.0;
                                            break;
                                        }
                                        float _19265 = _19228.z;
                                        float2 _19438 = _362._m26[_17615].xy + (_19228.xy * _362._m23.zw);
                                        float2 _19451 = _362._m22.xy * 0.5;
                                        float4 _19464 = float4(_362._m26[_17615].xy + _19451, (_362._m26[_17615].xy + _362._m23.zw) - _19451);
                                        float _24244;
                                        do
                                        {
                                            int _19481 = int(_362._m25.z);
                                            if (_19481 > 0)
                                            {
                                                float2 _19515 = _362._m22.xy * _362._m25.w;
                                                float _19517 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _19525 = 1.0 / float(_19481);
                                                float _24242;
                                                float _24243;
                                                float2 _24245;
                                                _24245 = float2(cos(_19517), sin(_19517));
                                                _24243 = 0.0;
                                                _24242 = 0.0;
                                                for (int _24241 = 0; _24241 < _19481; )
                                                {
                                                    float _19536 = (float(_24241) + 0.5) * _19525;
                                                    float2 _19540 = _24245 * sqrt(_19536);
                                                    float _19543 = 1.0 - (0.5 * _19536);
                                                    _24245 = float2((_24245.x * (-0.7373688220977783203125)) - (_24245.y * 0.675490319728851318359375), (_24245.x * 0.675490319728851318359375) + (_24245.y * (-0.7373688220977783203125)));
                                                    _24243 += _19543;
                                                    _24242 += (_19543 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19438 + (_19540 * _19515), _19464.xy, _19464.zw), _19265).xy, _19265));
                                                    _24241++;
                                                    continue;
                                                }
                                                _24244 = _24242 / _24243;
                                                break;
                                            }
                                            float _24240;
                                            do
                                            {
                                                int _19622 = int(_362._m22.z);
                                                if (_19622 <= 0)
                                                {
                                                    _24240 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19438, _19464.xy, _19464.zw), _19265).xy, _19265);
                                                    break;
                                                }
                                                float2 _19645 = (_19438 / _362._m22.xy) + float2(0.5);
                                                float2 _19646 = floor(_19645);
                                                float2 _19651 = _19645 - _19646;
                                                float2 _19654 = _19646 - float2(0.5);
                                                bool _19658 = _19622 == 1;
                                                if (_19658)
                                                {
                                                    float2 _19661 = _19651 * 2.0;
                                                    _19606[0] = float2(3.0) - _19661;
                                                    _19606[1] = float2(1.0) + _19661;
                                                    _19607[0] = ((float2(2.0) - _19651) / _19606[0]) - float2(1.0);
                                                    _19607[1] = (_19651 / _19606[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _19688 = _19651 * 3.0;
                                                    _19606[0] = float2(4.0) - _19688;
                                                    _19606[1] = float2(7.0);
                                                    _19606[2] = float2(1.0) + _19688;
                                                    _19607[0] = ((float2(3.0) - (_19651 * 2.0)) / _19606[0]) - float2(2.0);
                                                    _19607[1] = (float2(3.0) + _19651) / _19606[1];
                                                    _19607[2] = (_19651 / _19606[2]) + float2(2.0);
                                                }
                                                int _25363 = _19658 ? 2 : 3;
                                                int _24230;
                                                float _24233;
                                                _24233 = 0.0;
                                                _24230 = 0;
                                                float _24239;
                                                for (; _24230 < _25363; _24233 = _24239, _24230++)
                                                {
                                                    _24239 = _24233;
                                                    for (int _24236 = 0; _24236 < _25363; )
                                                    {
                                                        _24239 += ((_19606[_24236].x * _19606[_24230].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_19654 + float2(_19607[_24236].x, _19607[_24230].y)), _19464.xy, _19464.zw), _19265).xy, _19265));
                                                        _24236++;
                                                        continue;
                                                    }
                                                }
                                                _24240 = _24233 * (_19658 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24244 = _24240;
                                            break;
                                        } while(false);
                                        _24246 = _24244;
                                        break;
                                    }
                                    uint _19277 = _17615 - _19171;
                                    if (_19277 >= uint(_362._m21.w))
                                    {
                                        _24246 = 1.0;
                                        break;
                                    }
                                    float _19298 = _362._m27[_19277].w * length(_19046 - _362._m27[_19277].xyz);
                                    float3 _19316 = ((_19046 + (_5616 * (_19298 * _362._m25.x))) + (_17649 * (_19298 * _362._m25.y))) - _362._m27[_19277].xyz;
                                    float3 _19318 = abs(_19316);
                                    float _19320 = _19318.x;
                                    float _19322 = _19318.y;
                                    bool _19323 = _19320 >= _19322;
                                    bool _19331;
                                    if (_19323)
                                    {
                                        _19331 = _19320 >= _19318.z;
                                    }
                                    else
                                    {
                                        _19331 = _19323;
                                    }
                                    float _24210;
                                    int _24212;
                                    if (_19331)
                                    {
                                        _24212 = (_19316.x > 0.0) ? 0 : 1;
                                        _24210 = _19320;
                                    }
                                    else
                                    {
                                        float _19343 = _19318.z;
                                        bool _19344 = _19322 >= _19343;
                                        int _24213;
                                        if (_19344)
                                        {
                                            _24213 = (_19316.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _24213 = (_19316.z > 0.0) ? 4 : 5;
                                        }
                                        _24212 = _24213;
                                        _24210 = _19344 ? _19322 : _19343;
                                    }
                                    if (_24210 <= 0.0)
                                    {
                                        _24246 = 1.0;
                                        break;
                                    }
                                    float2 _19381 = float2(dot(_19316, _1344[_24212]), dot(_19316, _1353[_24212])) / float2(_24210 * _362._m24.z);
                                    float _19388 = _362._m28[_19277].z + (_362._m28[_19277].w / _24210);
                                    if (_19388 > 1.0)
                                    {
                                        _24246 = 1.0;
                                        break;
                                    }
                                    float2 _19406 = _362._m28[_19277].xy + (float2(float(spvSMod(_24212, 3)), float(_24212 / 3)) * _362._m24.xy);
                                    float2 _19794 = _19406 + (float2(0.5 + (0.5 * _19381.x), 0.5 - (0.5 * _19381.y)) * _362._m24.xy);
                                    float2 _19807 = _362._m22.xy * 0.5;
                                    float4 _19820 = float4(_19406 + _19807, (_19406 + _362._m24.xy) - _19807);
                                    float _24228;
                                    do
                                    {
                                        int _19837 = int(_362._m25.z);
                                        if (_19837 > 0)
                                        {
                                            float2 _19871 = _362._m22.xy * _362._m25.w;
                                            float _19873 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _19881 = 1.0 / float(_19837);
                                            float _24226;
                                            float _24227;
                                            float2 _24229;
                                            _24229 = float2(cos(_19873), sin(_19873));
                                            _24227 = 0.0;
                                            _24226 = 0.0;
                                            for (int _24225 = 0; _24225 < _19837; )
                                            {
                                                float _19892 = (float(_24225) + 0.5) * _19881;
                                                float2 _19896 = _24229 * sqrt(_19892);
                                                float _19899 = 1.0 - (0.5 * _19892);
                                                _24229 = float2((_24229.x * (-0.7373688220977783203125)) - (_24229.y * 0.675490319728851318359375), (_24229.x * 0.675490319728851318359375) + (_24229.y * (-0.7373688220977783203125)));
                                                _24227 += _19899;
                                                _24226 += (_19899 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19794 + (_19896 * _19871), _19820.xy, _19820.zw), _19388).xy, _19388));
                                                _24225++;
                                                continue;
                                            }
                                            _24228 = _24226 / _24227;
                                            break;
                                        }
                                        float _24224;
                                        do
                                        {
                                            int _19978 = int(_362._m22.z);
                                            if (_19978 <= 0)
                                            {
                                                _24224 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_19794, _19820.xy, _19820.zw), _19388).xy, _19388);
                                                break;
                                            }
                                            float2 _20001 = (_19794 / _362._m22.xy) + float2(0.5);
                                            float2 _20002 = floor(_20001);
                                            float2 _20007 = _20001 - _20002;
                                            float2 _20010 = _20002 - float2(0.5);
                                            bool _20014 = _19978 == 1;
                                            if (_20014)
                                            {
                                                float2 _20017 = _20007 * 2.0;
                                                _19962[0] = float2(3.0) - _20017;
                                                _19962[1] = float2(1.0) + _20017;
                                                _19963[0] = ((float2(2.0) - _20007) / _19962[0]) - float2(1.0);
                                                _19963[1] = (_20007 / _19962[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _20044 = _20007 * 3.0;
                                                _19962[0] = float2(4.0) - _20044;
                                                _19962[1] = float2(7.0);
                                                _19962[2] = float2(1.0) + _20044;
                                                _19963[0] = ((float2(3.0) - (_20007 * 2.0)) / _19962[0]) - float2(2.0);
                                                _19963[1] = (float2(3.0) + _20007) / _19962[1];
                                                _19963[2] = (_20007 / _19962[2]) + float2(2.0);
                                            }
                                            int _25366 = _20014 ? 2 : 3;
                                            int _24214;
                                            float _24217;
                                            _24217 = 0.0;
                                            _24214 = 0;
                                            float _24223;
                                            for (; _24214 < _25366; _24217 = _24223, _24214++)
                                            {
                                                _24223 = _24217;
                                                for (int _24220 = 0; _24220 < _25366; )
                                                {
                                                    _24223 += ((_19962[_24220].x * _19962[_24214].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_20010 + float2(_19963[_24220].x, _19963[_24214].y)), _19820.xy, _19820.zw), _19388).xy, _19388));
                                                    _24220++;
                                                    continue;
                                                }
                                            }
                                            _24224 = _24217 * (_20014 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _24228 = _24224;
                                        break;
                                    } while(false);
                                    _24246 = _24228;
                                    break;
                                } while(false);
                                if (_24246 <= 0.0)
                                {
                                    _24327 = float3(0.0);
                                    break;
                                }
                                float3 _24248;
                                float3 _24249;
                                _24249 = float3(1.0);
                                _24248 = float3(0.0);
                                float3 _19080;
                                float3 _20182;
                                for (int _24247 = 0; _24247 < 4; _24249 = _20182, _24248 = _19080, _24247++)
                                {
                                    float _20146 = (_3101[_24247] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                                    float _20153 = (-_20146) * _20146;
                                    _20182 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20153 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20153 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20153 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20153 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20153 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20153 * 0.13495276868343353271484375));
                                    float3 _19073 = _19042 + (_17649 * _3101[_24247]);
                                    float _24286;
                                    do
                                    {
                                        if (_19174)
                                        {
                                            float _20242 = _362._m26[_17615].z * fast::max((_362._m15[_17615] * float4(_19073, 1.0)).w, 0.0);
                                            float4 _20266 = _362._m15[_17615] * float4((_19073 + (_5616 * (_20242 * _362._m25.x))) + (_17649 * (_20242 * _362._m25.y)), 1.0);
                                            float _20268 = _20266.w;
                                            if (_20268 <= 0.0)
                                            {
                                                _24286 = 1.0;
                                                break;
                                            }
                                            float3 _20277 = _20266.xyz / float3(_20268);
                                            float _20279 = _20277.x;
                                            bool _20280 = _20279 < 0.0;
                                            bool _20287;
                                            if (!_20280)
                                            {
                                                _20287 = _20279 > 1.0;
                                            }
                                            else
                                            {
                                                _20287 = _20280;
                                            }
                                            bool _20294;
                                            if (!_20287)
                                            {
                                                _20294 = _20277.y < 0.0;
                                            }
                                            else
                                            {
                                                _20294 = _20287;
                                            }
                                            bool _20301;
                                            if (!_20294)
                                            {
                                                _20301 = _20277.y > 1.0;
                                            }
                                            else
                                            {
                                                _20301 = _20294;
                                            }
                                            bool _20308;
                                            if (!_20301)
                                            {
                                                _20308 = _20277.z > 1.0;
                                            }
                                            else
                                            {
                                                _20308 = _20301;
                                            }
                                            if (_20308)
                                            {
                                                _24286 = 1.0;
                                                break;
                                            }
                                            float _20314 = _20277.z;
                                            float2 _20487 = _362._m26[_17615].xy + (_20277.xy * _362._m23.zw);
                                            float2 _20500 = _362._m22.xy * 0.5;
                                            float4 _20513 = float4(_362._m26[_17615].xy + _20500, (_362._m26[_17615].xy + _362._m23.zw) - _20500);
                                            float _24284;
                                            do
                                            {
                                                int _20530 = int(_362._m25.z);
                                                if (_20530 > 0)
                                                {
                                                    float2 _20564 = _362._m22.xy * _362._m25.w;
                                                    float _20566 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _20574 = 1.0 / float(_20530);
                                                    float _24282;
                                                    float _24283;
                                                    float2 _24285;
                                                    _24285 = float2(cos(_20566), sin(_20566));
                                                    _24283 = 0.0;
                                                    _24282 = 0.0;
                                                    for (int _24281 = 0; _24281 < _20530; )
                                                    {
                                                        float _20585 = (float(_24281) + 0.5) * _20574;
                                                        float2 _20589 = _24285 * sqrt(_20585);
                                                        float _20592 = 1.0 - (0.5 * _20585);
                                                        _24285 = float2((_24285.x * (-0.7373688220977783203125)) - (_24285.y * 0.675490319728851318359375), (_24285.x * 0.675490319728851318359375) + (_24285.y * (-0.7373688220977783203125)));
                                                        _24283 += _20592;
                                                        _24282 += (_20592 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20487 + (_20589 * _20564), _20513.xy, _20513.zw), _20314).xy, _20314));
                                                        _24281++;
                                                        continue;
                                                    }
                                                    _24284 = _24282 / _24283;
                                                    break;
                                                }
                                                float _24280;
                                                do
                                                {
                                                    int _20671 = int(_362._m22.z);
                                                    if (_20671 <= 0)
                                                    {
                                                        _24280 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20487, _20513.xy, _20513.zw), _20314).xy, _20314);
                                                        break;
                                                    }
                                                    float2 _20694 = (_20487 / _362._m22.xy) + float2(0.5);
                                                    float2 _20695 = floor(_20694);
                                                    float2 _20700 = _20694 - _20695;
                                                    float2 _20703 = _20695 - float2(0.5);
                                                    bool _20707 = _20671 == 1;
                                                    if (_20707)
                                                    {
                                                        float2 _20710 = _20700 * 2.0;
                                                        _20655[0] = float2(3.0) - _20710;
                                                        _20655[1] = float2(1.0) + _20710;
                                                        _20656[0] = ((float2(2.0) - _20700) / _20655[0]) - float2(1.0);
                                                        _20656[1] = (_20700 / _20655[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _20737 = _20700 * 3.0;
                                                        _20655[0] = float2(4.0) - _20737;
                                                        _20655[1] = float2(7.0);
                                                        _20655[2] = float2(1.0) + _20737;
                                                        _20656[0] = ((float2(3.0) - (_20700 * 2.0)) / _20655[0]) - float2(2.0);
                                                        _20656[1] = (float2(3.0) + _20700) / _20655[1];
                                                        _20656[2] = (_20700 / _20655[2]) + float2(2.0);
                                                    }
                                                    int _25368 = _20707 ? 2 : 3;
                                                    int _24270;
                                                    float _24273;
                                                    _24273 = 0.0;
                                                    _24270 = 0;
                                                    float _24279;
                                                    for (; _24270 < _25368; _24273 = _24279, _24270++)
                                                    {
                                                        _24279 = _24273;
                                                        for (int _24276 = 0; _24276 < _25368; )
                                                        {
                                                            _24279 += ((_20655[_24276].x * _20655[_24270].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_20703 + float2(_20656[_24276].x, _20656[_24270].y)), _20513.xy, _20513.zw), _20314).xy, _20314));
                                                            _24276++;
                                                            continue;
                                                        }
                                                    }
                                                    _24280 = _24273 * (_20707 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _24284 = _24280;
                                                break;
                                            } while(false);
                                            _24286 = _24284;
                                            break;
                                        }
                                        uint _20326 = _17615 - _19171;
                                        if (_20326 >= uint(_362._m21.w))
                                        {
                                            _24286 = 1.0;
                                            break;
                                        }
                                        float _20347 = _362._m27[_20326].w * length(_19073 - _362._m27[_20326].xyz);
                                        float3 _20365 = ((_19073 + (_5616 * (_20347 * _362._m25.x))) + (_17649 * (_20347 * _362._m25.y))) - _362._m27[_20326].xyz;
                                        float3 _20367 = abs(_20365);
                                        float _20369 = _20367.x;
                                        float _20371 = _20367.y;
                                        bool _20372 = _20369 >= _20371;
                                        bool _20380;
                                        if (_20372)
                                        {
                                            _20380 = _20369 >= _20367.z;
                                        }
                                        else
                                        {
                                            _20380 = _20372;
                                        }
                                        float _24250;
                                        int _24252;
                                        if (_20380)
                                        {
                                            _24252 = (_20365.x > 0.0) ? 0 : 1;
                                            _24250 = _20369;
                                        }
                                        else
                                        {
                                            float _20392 = _20367.z;
                                            bool _20393 = _20371 >= _20392;
                                            int _24253;
                                            if (_20393)
                                            {
                                                _24253 = (_20365.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _24253 = (_20365.z > 0.0) ? 4 : 5;
                                            }
                                            _24252 = _24253;
                                            _24250 = _20393 ? _20371 : _20392;
                                        }
                                        if (_24250 <= 0.0)
                                        {
                                            _24286 = 1.0;
                                            break;
                                        }
                                        float2 _20430 = float2(dot(_20365, _1344[_24252]), dot(_20365, _1353[_24252])) / float2(_24250 * _362._m24.z);
                                        float _20437 = _362._m28[_20326].z + (_362._m28[_20326].w / _24250);
                                        if (_20437 > 1.0)
                                        {
                                            _24286 = 1.0;
                                            break;
                                        }
                                        float2 _20455 = _362._m28[_20326].xy + (float2(float(spvSMod(_24252, 3)), float(_24252 / 3)) * _362._m24.xy);
                                        float2 _20843 = _20455 + (float2(0.5 + (0.5 * _20430.x), 0.5 - (0.5 * _20430.y)) * _362._m24.xy);
                                        float2 _20856 = _362._m22.xy * 0.5;
                                        float4 _20869 = float4(_20455 + _20856, (_20455 + _362._m24.xy) - _20856);
                                        float _24268;
                                        do
                                        {
                                            int _20886 = int(_362._m25.z);
                                            if (_20886 > 0)
                                            {
                                                float2 _20920 = _362._m22.xy * _362._m25.w;
                                                float _20922 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _20930 = 1.0 / float(_20886);
                                                float _24266;
                                                float _24267;
                                                float2 _24269;
                                                _24269 = float2(cos(_20922), sin(_20922));
                                                _24267 = 0.0;
                                                _24266 = 0.0;
                                                for (int _24265 = 0; _24265 < _20886; )
                                                {
                                                    float _20941 = (float(_24265) + 0.5) * _20930;
                                                    float2 _20945 = _24269 * sqrt(_20941);
                                                    float _20948 = 1.0 - (0.5 * _20941);
                                                    _24269 = float2((_24269.x * (-0.7373688220977783203125)) - (_24269.y * 0.675490319728851318359375), (_24269.x * 0.675490319728851318359375) + (_24269.y * (-0.7373688220977783203125)));
                                                    _24267 += _20948;
                                                    _24266 += (_20948 * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20843 + (_20945 * _20920), _20869.xy, _20869.zw), _20437).xy, _20437));
                                                    _24265++;
                                                    continue;
                                                }
                                                _24268 = _24266 / _24267;
                                                break;
                                            }
                                            float _24264;
                                            do
                                            {
                                                int _21027 = int(_362._m22.z);
                                                if (_21027 <= 0)
                                                {
                                                    _24264 = spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_20843, _20869.xy, _20869.zw), _20437).xy, _20437);
                                                    break;
                                                }
                                                float2 _21050 = (_20843 / _362._m22.xy) + float2(0.5);
                                                float2 _21051 = floor(_21050);
                                                float2 _21056 = _21050 - _21051;
                                                float2 _21059 = _21051 - float2(0.5);
                                                bool _21063 = _21027 == 1;
                                                if (_21063)
                                                {
                                                    float2 _21066 = _21056 * 2.0;
                                                    _21011[0] = float2(3.0) - _21066;
                                                    _21011[1] = float2(1.0) + _21066;
                                                    _21012[0] = ((float2(2.0) - _21056) / _21011[0]) - float2(1.0);
                                                    _21012[1] = (_21056 / _21011[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21093 = _21056 * 3.0;
                                                    _21011[0] = float2(4.0) - _21093;
                                                    _21011[1] = float2(7.0);
                                                    _21011[2] = float2(1.0) + _21093;
                                                    _21012[0] = ((float2(3.0) - (_21056 * 2.0)) / _21011[0]) - float2(2.0);
                                                    _21012[1] = (float2(3.0) + _21056) / _21011[1];
                                                    _21012[2] = (_21056 / _21011[2]) + float2(2.0);
                                                }
                                                int _25371 = _21063 ? 2 : 3;
                                                int _24254;
                                                float _24257;
                                                _24257 = 0.0;
                                                _24254 = 0;
                                                float _24263;
                                                for (; _24254 < _25371; _24257 = _24263, _24254++)
                                                {
                                                    _24263 = _24257;
                                                    for (int _24260 = 0; _24260 < _25371; )
                                                    {
                                                        _24263 += ((_21011[_24260].x * _21011[_24254].y) * spvDepthCast(_382).sample_compare(_382Smplr, float3(fast::clamp(_362._m22.xy * (_21059 + float2(_21012[_24260].x, _21012[_24254].y)), _20869.xy, _20869.zw), _20437).xy, _20437));
                                                        _24260++;
                                                        continue;
                                                    }
                                                }
                                                _24264 = _24257 * (_21063 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24268 = _24264;
                                            break;
                                        } while(false);
                                        _24286 = _24268;
                                        break;
                                    } while(false);
                                    _19080 = _24248 + ((_24249 - _20182) * _24286);
                                }
                                _24327 = _24248;
                                break;
                            } while(false);
                            _24328 = _24327;
                        }
                        else
                        {
                            float _21195 = (1200.0 / _14533) / (0.60000002384185791015625 + (6.0 * _2994._m1.y));
                            float _21202 = (-_21195) * _21195;
                            _24328 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21202 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21202 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21202 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21202 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21202 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21202 * 0.13495276868343353271484375));
                        }
                        float _14767 = dot(_5616, _17649);
                        _25153 = _14727 + ((_24328 * _17680) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _14767) * fast::clamp(0.300000011920928955078125 - _14767, 0.0, 1.0)) * _23848) * 2.0));
                    }
                    else
                    {
                        _25153 = _14727;
                    }
                }
                _24064 = _24095;
                _24052 = _24054;
            }
            else
            {
                _24064 = _14620;
                _24052 = _24053;
            }
            float _14794 = fast::clamp(_23845 * mix(_2994._m2.x, _2994._m2.y, _2994._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _14798 = reflect(-_5605, _23847);
            bool _21248 = _362._m29.x > 0.5;
            float3 _24034;
            float3 _24041;
            if (_21248)
            {
                float _21322 = (_362._m29.z * _23847.x) - (_362._m29.w * _23847.z);
                float _21335 = (_362._m29.w * _23847.x) + (_362._m29.z * _23847.z);
                float _21353 = 1.09254801273345947265625 * _21322;
                spvUnsafeArray<float, 9> _21895 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23847.y, 0.48860299587249755859375 * _21335, 0.48860299587249755859375 * _21322, _21353 * _23847.y, (1.09254801273345947265625 * _23847.y) * _21335, 0.3153919875621795654296875 * (((3.0 * _21335) * _21335) - 1.0), _21353 * _21335, 0.546274006366729736328125 * ((_21322 * _21322) - (_23847.y * _23847.y)) });
                spvUnsafeArray<float, 9> _21267 = _21895;
                float3 _24019;
                _24019 = float3(0.0);
                for (int _24018 = 0; _24018 < 9; )
                {
                    _24019 += (_1704.read(uint2((int2(496, 256) + int2(_24018, 0))), 0).xyz * _21267[_24018]);
                    _24018++;
                    continue;
                }
                float _21448 = _14798.x;
                float _21453 = _14798.z;
                float2 _21485 = float2((precise::atan2((_362._m29.z * _21448) - (_362._m29.w * _21453), -((_362._m29.w * _21448) + (_362._m29.z * _21453))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_14798.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _21417 = _14794 * 5.0;
                int _21420 = min(int(_21417), 4);
                float2 _21506 = (_21485 * float2(_1766[_21420].zw)) - float2(0.5);
                float2 _21508 = floor(_21506);
                float2 _21511 = _21506 - _21508;
                int _21514 = int(_21508.x);
                int _21517 = int(_21508.y);
                int _24020;
                if (_21514 < 0)
                {
                    _24020 = _21514 + _1766[_21420].z;
                }
                else
                {
                    _24020 = _21514;
                }
                int _24021;
                if (_24020 >= _1766[_21420].z)
                {
                    _24021 = _24020 - _1766[_21420].z;
                }
                else
                {
                    _24021 = _24020;
                }
                int _21537 = _24021 + 1;
                int _25372 = (_21537 == _1766[_21420].z) ? 0 : _21537;
                int _21552 = min((_21517 + 1), (_1766[_21420].w - 1));
                int _21554 = max(_21517, 0);
                float3 _21607 = float3(_21511.x);
                int _21427 = _21420 + 1;
                float2 _21639 = (_21485 * float2(_1766[_21427].zw)) - float2(0.5);
                float2 _21641 = floor(_21639);
                float2 _21644 = _21639 - _21641;
                int _21647 = int(_21641.x);
                int _21650 = int(_21641.y);
                int _24027;
                if (_21647 < 0)
                {
                    _24027 = _21647 + _1766[_21427].z;
                }
                else
                {
                    _24027 = _21647;
                }
                int _24028;
                if (_24027 >= _1766[_21427].z)
                {
                    _24028 = _24027 - _1766[_21427].z;
                }
                else
                {
                    _24028 = _24027;
                }
                int _21670 = _24028 + 1;
                int _25373 = (_21670 == _1766[_21427].z) ? 0 : _21670;
                int _21685 = min((_21650 + 1), (_1766[_21427].w - 1));
                int _21687 = max(_21650, 0);
                float3 _21740 = float3(_21644.x);
                float3 _21442 = mix(mix(mix(_1704.read(uint2((_1766[_21420].xy + int2(_24021, _21554))), 0).xyz, _1704.read(uint2((_1766[_21420].xy + int2(_25372, _21554))), 0).xyz, _21607), mix(_1704.read(uint2((_1766[_21420].xy + int2(_24021, _21552))), 0).xyz, _1704.read(uint2((_1766[_21420].xy + int2(_25372, _21552))), 0).xyz, _21607), float3(_21511.y)), mix(mix(_1704.read(uint2((_1766[_21427].xy + int2(_24028, _21687))), 0).xyz, _1704.read(uint2((_1766[_21427].xy + int2(_25373, _21687))), 0).xyz, _21740), mix(_1704.read(uint2((_1766[_21427].xy + int2(_24028, _21685))), 0).xyz, _1704.read(uint2((_1766[_21427].xy + int2(_25373, _21685))), 0).xyz, _21740), float3(_21644.y)), float3(_21417 - float(_21420))) * _362._m29.y;
                _24041 = _21442;
                _24034 = fast::max(_24019, float3(0.0)) * _362._m29.y;
            }
            else
            {
                float3 _21768 = mix(_362._m9.xyz, _362._m8.xyz, float3((_23847.y * 0.5) + 0.5)) * _362._m8.w;
                _24041 = mix(mix(_362._m9.xyz, _362._m8.xyz, float3((_14798.y * 0.5) + 0.5)) * _362._m8.w, _21768, float3(_14794));
                _24034 = _21768;
            }
            float2 _24042;
            if (_21248)
            {
                _24042 = _1810.sample(_1812, (((float2(_14479, _14794) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _21829 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _14794) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _21831 = _21829.x;
                _24042 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_21831 * _21831, exp2((-9.27999973297119140625) * _14479)) * _21831) + _21829.y)) + _21829.zw;
            }
            float3 _14815 = (_14487 * _24042.x) + float3(_24042.y);
            float3 _14833 = _24064 + ((_14815 * _24041) * _23844);
            _24716 = _14833;
            _24556 = ((_23767 * (1.0 - _23846)) * ((_24052 * (float3(1.0) - _14487)) + (((float3(1.0) - _14815) * _24034) * _23844))) + _14833;
        }
        _24711 = _24716;
        _24553 = _24556;
    }
    float4 _5963 = _5958.sample(_1706, _5271);
    float _5984 = -length(_5604);
    float _24707;
    if (_362._m9.w != 0.0)
    {
        float _6008 = _362._m9.w * (in.m_2749 - _362._m6.xyz).y;
        float _24704;
        if (abs(_6008) < 9.9999997473787516355514526367188e-05)
        {
            _24704 = 1.0 - (0.5 * _6008);
        }
        else
        {
            _24704 = (1.0 - exp(fast::min(-_6008, 60.0))) / _6008;
        }
        _24707 = 1.0 - exp((_5984 * (_362._m7.w * exp(fast::min((-_362._m9.w) * (_362._m6.y - _362._m6.w), 30.0)))) * _24704);
    }
    else
    {
        _24707 = 1.0 - exp(_5984 * _362._m7.w);
    }
    float3 _6058 = mix(mix(_24553, _23767, float3(_2056._m1.y)) + (((_2056._m5.xyz * _5963.xyz) * (float3(1.0) + in.m_5618.yzw)) * in.m_5873.z), _362._m7.xyz, float3(_24707));
    float3 _24722;
    if (_362._m33.w > 0.5)
    {
        _24722 = _6058 / (float3(1.0) + _6058);
    }
    else
    {
        _24722 = _6058;
    }
    bool _6072 = _2994._m1.w > 0.5;
    bool _6078;
    if (_6072)
    {
        _6078 = _362._m33.w < 0.5;
    }
    else
    {
        _6078 = _6072;
    }
    float _24723;
    if (_6078)
    {
        _24723 = (-1.0) - fast::max(dot(_24711 * (1.0 - _24707), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _24723 = ((in.m_5290.w * _2056._m0.w) * _22823.w) * in.m_5310.w;
    }
    out.m_6095 = float4(_24722, _24723);
    float2 _24945;
    do
    {
        if (in.m_6105.w <= 0.0)
        {
            _24945 = float2(0.0);
            break;
        }
        _24945 = ((in.m_6105.xy / float2(in.m_6105.w)) - (in.m_6104.xy / float2(in.m_6104.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6103 = _24945;
    return out;
}

