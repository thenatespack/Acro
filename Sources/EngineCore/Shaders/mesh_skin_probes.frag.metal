// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ffab8688a9673aeb
// glsl-fnv1a64: 2de752fba45c2c26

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

struct _414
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

struct _1412
{
    uint4 _m0[1];
};

struct _3007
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

struct _3691
{
    float4 _m0[1024];
};

struct _3725
{
    float4 _m0[1024];
};

struct _3733
{
    float4 _m0[1024];
};

struct _3827
{
    uint4 _m0[1024];
};

struct _3848
{
    uint4 _m0[1024];
};

struct _3933
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _37182 = {};
constant float2 _37220 = {};
constant float4 _37235 = {};
constant float _40414 = {};

constant spvUnsafeArray<float3, 4> _790 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1094 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1103 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1486 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2721 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4042 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7117 [[color(0)]];
    float2 m_7125 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3700 [[user(locn0)]];
    float3 m_3079 [[user(locn1)]];
    float2 m_5662 [[user(locn2)]];
    float4 m_6257 [[user(locn3)]];
    float3 m_3113 [[user(locn4)]];
    float4 m_6576 [[user(locn5)]];
    float4 m_7126 [[user(locn6)]];
    float4 m_7127 [[user(locn7)]];
    float4 m_3085 [[user(locn8)]];
    float3 m_3221 [[user(locn11)]];
    float3 m_3223 [[user(locn12)]];
    float3 m_3225 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3007& _3009 [[buffer(2)]], constant _3691& _3693 [[buffer(3)]], constant _3725& _3727 [[buffer(4)]], constant _3733& _3735 [[buffer(5)]], constant _3827& _3829 [[buffer(6)]], constant _3848& _3850 [[buffer(7)]], constant _414& _416 [[buffer(15)]], constant _3933& _3935 [[buffer(16)]], const device _1412& _1414 [[buffer(21)]], texture2d<float> _436 [[texture(0)]], texture2d<float> _6248 [[texture(1)]], texture2d<float> _6642 [[texture(2)]], texture2d<float> _3477 [[texture(3)]], texture2d<float> _6339 [[texture(4)]], texture2d<float> _6946 [[texture(5)]], texture2d<float> _2664 [[texture(6)]], texture2d<float> _2765 [[texture(7)]], sampler _436Smplr [[sampler(0)]], sampler _2666 [[sampler(1)]], sampler _2767 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6238 = float2(dot(_3009._m2.xy, in.m_5662) + _3009._m2.z, dot(_3009._m3.xy, in.m_5662) + _3009._m3.z);
    bool _6242 = _3009._m7.x > 0.0;
    float4 _37151;
    float3 _37169;
    float3 _37189;
    float2 _37208;
    float4 _37227;
    float2 _37252;
    float4 _37272;
    float2 _37299;
    float4 _37321;
    if (_6242)
    {
        float3 _7247 = fast::normalize(transpose(float3x3(in.m_3221, in.m_3223, in.m_3225)) * fast::normalize(in.m_3079));
        float3 _7253 = fast::max(abs(_7247) - float3(0.5), float3(0.0));
        float3 _7256 = _7253 * _7253;
        float3 _7268 = _7256 / float3(fast::max((_7256.x + _7256.y) + _7256.z, 9.9999999392252902907785028219223e-09));
        float3 _7271 = in.m_3113 * _3009._m7.x;
        float3 _7273 = dfdx(in.m_3113);
        float3 _7275 = _7273 * _3009._m7.x;
        float3 _7277 = dfdy(in.m_3113);
        float3 _7279 = _7277 * _3009._m7.x;
        bool _7338 = (_3009._m7.y > 0.5) && (_3009._m7.y < 1.5);
        float2 _37139;
        if (_7338)
        {
            _37139 = _7271.yz;
        }
        else
        {
            _37139 = float2(_7271.z, -_7271.y);
        }
        float2 _7287 = _37139 + _3009._m7.zw;
        bool _7355 = _3009._m7.y > 1.5;
        float2 _37140;
        if (_7355)
        {
            _37140 = _7271.zx;
        }
        else
        {
            _37140 = _7271.xz;
        }
        float2 _7292 = _37140 + _3009._m7.zw;
        float2 _37141;
        if (_7338)
        {
            _37141 = _7271.yx;
        }
        else
        {
            _37141 = float2(_7271.x, -_7271.y);
        }
        float2 _7297 = _37141 + _3009._m7.zw;
        float2 _37142;
        if (_7338)
        {
            _37142 = _7275.yz;
        }
        else
        {
            _37142 = float2(_7275.z, -_7275.y);
        }
        float2 _37143;
        if (_7338)
        {
            _37143 = _7279.yz;
        }
        else
        {
            _37143 = float2(_7279.z, -_7279.y);
        }
        float4 _7308 = float4(_37142, _37143);
        float2 _37144;
        if (_7355)
        {
            _37144 = _7275.zx;
        }
        else
        {
            _37144 = _7275.xz;
        }
        float2 _37145;
        if (_7355)
        {
            _37145 = _7279.zx;
        }
        else
        {
            _37145 = _7279.xz;
        }
        float4 _7319 = float4(_37144, _37145);
        float2 _37146;
        if (_7338)
        {
            _37146 = _7275.yx;
        }
        else
        {
            _37146 = float2(_7275.x, -_7275.y);
        }
        float2 _37147;
        if (_7338)
        {
            _37147 = _7279.yx;
        }
        else
        {
            _37147 = float2(_7279.x, -_7279.y);
        }
        float4 _7330 = float4(_37146, _37147);
        float _7494 = _7268.x;
        float4 _37148;
        if (_7494 > 0.0)
        {
            _37148 = _6248.sample(_2666, _7287, gradient2d(_7308.xy, _7308.zw)) * _7494;
        }
        else
        {
            _37148 = float4(0.0);
        }
        float _7513 = _7268.y;
        float4 _37149;
        if (_7513 > 0.0)
        {
            _37149 = _37148 + (_6248.sample(_2666, _7292, gradient2d(_7319.xy, _7319.zw)) * _7513);
        }
        else
        {
            _37149 = _37148;
        }
        float _7532 = _7268.z;
        float4 _37150;
        if (_7532 > 0.0)
        {
            _37150 = _37149 + (_6248.sample(_2666, _7297, gradient2d(_7330.xy, _7330.zw)) * _7532);
        }
        else
        {
            _37150 = _37149;
        }
        _37321 = _7330;
        _37299 = _7297;
        _37272 = _7319;
        _37252 = _7292;
        _37227 = _7308;
        _37208 = _7287;
        _37189 = _7268;
        _37169 = _7247;
        _37151 = _37150;
    }
    else
    {
        _37321 = _37235;
        _37299 = _37220;
        _37272 = _37235;
        _37252 = _37220;
        _37227 = _37235;
        _37208 = _37220;
        _37189 = _37182;
        _37169 = _37182;
        _37151 = _6248.sample(_2666, _6238);
    }
    float3 _6266 = (in.m_6257.xyz * _3009._m0.xyz) * _37151.xyz;
    float3 _37154;
    if (_3009._m1.x > 0.5)
    {
        float2 _6287 = floor(in.m_3700.xz * float2(0.5));
        _37154 = _6266 * ((mod(abs(_6287.x + _6287.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _37154 = _6266;
    }
    float3 _37436;
    float _37891;
    float2 _37950;
    if (_3009._m3.w > 0.5)
    {
        float3 _7609;
        float2 _7616;
        float _37152;
        do
        {
            float3 _7580 = float4(_3009._m2.w, _3009._m3.w, 0.0, 0.0).xyy;
            float3 _7583 = floor(_7580 * float3(1.52587890625e-05));
            float3 _7588 = _7580 - (_7583 * 65536.0);
            float3 _7591 = floor(_7588 * float3(0.00390625));
            float3 _7599 = _7588 - (_7591 * 256.0);
            _7609 = (float3(_7599.x, _7591.x, _7583.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _7616 = float2(_7599.y, _7591.y) * float2(0.0039215688593685626983642578125);
            float _7619 = _7583.y - 128.0;
            float _7625 = floor(_7619 * 0.03125) * 0.3333333432674407958984375;
            float3 _7631 = fast::normalize(in.m_3079);
            float _7635 = dot(_7631, in.m_3085.xyz);
            float _7647 = (_7635 / fast::max(length(in.m_3085.xyz - (_7631 * _7635)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _7647) < (-2.0))
            {
                _37152 = 0.0;
                break;
            }
            float3 _7655 = in.m_3113 * (4.0 * exp2(mod(_7619, 32.0) * 0.3333333432674407958984375));
            float3 _7699 = floor(_7655);
            float3 _7702 = _7655 - _7699;
            float3 _7710 = (_7702 * _7702) * (float3(3.0) - (_7702 * 2.0));
            uint3 _7777 = uint3(int3(_7699));
            uint _7790 = (((_7777.x * 1597334677u) ^ (_7777.y * 3812015801u)) ^ (_7777.z * 2798796415u)) * 1597334677u;
            uint3 _7805 = uint3(int3(_7699 + float3(1.0, 0.0, 0.0)));
            uint _7818 = (((_7805.x * 1597334677u) ^ (_7805.y * 3812015801u)) ^ (_7805.z * 2798796415u)) * 1597334677u;
            float _7719 = _7710.x;
            uint3 _7833 = uint3(int3(_7699 + float3(0.0, 1.0, 0.0)));
            uint _7846 = (((_7833.x * 1597334677u) ^ (_7833.y * 3812015801u)) ^ (_7833.z * 2798796415u)) * 1597334677u;
            uint3 _7861 = uint3(int3(_7699 + float3(1.0, 1.0, 0.0)));
            uint _7874 = (((_7861.x * 1597334677u) ^ (_7861.y * 3812015801u)) ^ (_7861.z * 2798796415u)) * 1597334677u;
            float _7735 = _7710.y;
            uint3 _7889 = uint3(int3(_7699 + float3(0.0, 0.0, 1.0)));
            uint _7902 = (((_7889.x * 1597334677u) ^ (_7889.y * 3812015801u)) ^ (_7889.z * 2798796415u)) * 1597334677u;
            uint3 _7917 = uint3(int3(_7699 + float3(1.0, 0.0, 1.0)));
            uint _7930 = (((_7917.x * 1597334677u) ^ (_7917.y * 3812015801u)) ^ (_7917.z * 2798796415u)) * 1597334677u;
            uint3 _7945 = uint3(int3(_7699 + float3(0.0, 1.0, 1.0)));
            uint _7958 = (((_7945.x * 1597334677u) ^ (_7945.y * 3812015801u)) ^ (_7945.z * 2798796415u)) * 1597334677u;
            uint3 _7973 = uint3(int3(_7699 + float3(1.0)));
            uint _7986 = (((_7973.x * 1597334677u) ^ (_7973.y * 3812015801u)) ^ (_7973.z * 2798796415u)) * 1597334677u;
            float3 _7661 = (_7655 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8012 = floor(_7661);
            float3 _8015 = _7661 - _8012;
            float3 _8023 = (_8015 * _8015) * (float3(3.0) - (_8015 * 2.0));
            uint3 _8090 = uint3(int3(_8012));
            uint _8103 = (((_8090.x * 1597334677u) ^ (_8090.y * 3812015801u)) ^ (_8090.z * 2798796415u)) * 1597334677u;
            uint3 _8118 = uint3(int3(_8012 + float3(1.0, 0.0, 0.0)));
            uint _8131 = (((_8118.x * 1597334677u) ^ (_8118.y * 3812015801u)) ^ (_8118.z * 2798796415u)) * 1597334677u;
            float _8032 = _8023.x;
            uint3 _8146 = uint3(int3(_8012 + float3(0.0, 1.0, 0.0)));
            uint _8159 = (((_8146.x * 1597334677u) ^ (_8146.y * 3812015801u)) ^ (_8146.z * 2798796415u)) * 1597334677u;
            uint3 _8174 = uint3(int3(_8012 + float3(1.0, 1.0, 0.0)));
            uint _8187 = (((_8174.x * 1597334677u) ^ (_8174.y * 3812015801u)) ^ (_8174.z * 2798796415u)) * 1597334677u;
            float _8048 = _8023.y;
            uint3 _8202 = uint3(int3(_8012 + float3(0.0, 0.0, 1.0)));
            uint _8215 = (((_8202.x * 1597334677u) ^ (_8202.y * 3812015801u)) ^ (_8202.z * 2798796415u)) * 1597334677u;
            uint3 _8230 = uint3(int3(_8012 + float3(1.0, 0.0, 1.0)));
            uint _8243 = (((_8230.x * 1597334677u) ^ (_8230.y * 3812015801u)) ^ (_8230.z * 2798796415u)) * 1597334677u;
            uint3 _8258 = uint3(int3(_8012 + float3(0.0, 1.0, 1.0)));
            uint _8271 = (((_8258.x * 1597334677u) ^ (_8258.y * 3812015801u)) ^ (_8258.z * 2798796415u)) * 1597334677u;
            uint3 _8286 = uint3(int3(_8012 + float3(1.0)));
            uint _8299 = (((_8286.x * 1597334677u) ^ (_8286.y * 3812015801u)) ^ (_8286.z * 2798796415u)) * 1597334677u;
            float _7666 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _7625);
            float _7670 = ((mix(mix(mix(float((_7790 ^ (_7790 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7818 ^ (_7818 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7719), mix(float((_7846 ^ (_7846 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7874 ^ (_7874 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7719), _7735), mix(mix(float((_7902 ^ (_7902 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7930 ^ (_7930 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7719), mix(float((_7958 ^ (_7958 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7986 ^ (_7986 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7719), _7735), _7710.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8103 ^ (_8103 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8131 ^ (_8131 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8032), mix(float((_8159 ^ (_8159 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8187 ^ (_8187 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8032), _8048), mix(mix(float((_8215 ^ (_8215 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8243 ^ (_8243 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8032), mix(float((_8271 ^ (_8271 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8299 ^ (_8299 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8032), _8048), _8023.z) * 0.3499999940395355224609375)) - 0.5;
            _37152 = smoothstep(-_7666, _7666, (_7647 + (-24.450000762939453125)) + (_7670 * mix(0.800000011920928955078125, 2.2000000476837158203125, _7625)));
            break;
        } while(false);
        _37950 = _7616;
        _37891 = _37152;
        _37436 = mix(_37154, (in.m_6257.xyz * _7609) * mix(float3(1.0), _37151.xyz * 2.0, float3(0.5)), float3(_37152));
    }
    else
    {
        _37950 = float2(0.0);
        _37891 = 0.0;
        _37436 = _37154;
    }
    float3 _6329 = fast::normalize(in.m_3079);
    bool _6333 = _3009._m6.w < (-0.5);
    float3 _37158;
    float3 _37166;
    float4 _37789;
    if (_6333)
    {
        float4 _6344 = _6339.sample(_2666, in.m_5662);
        float3 _6354 = in.m_3085.xyz - (_6329 * dot(_6329, in.m_3085.xyz));
        float3 _37157;
        if (dot(_6354, _6354) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6362 = fast::normalize(_6354);
            _37157 = fast::normalize(((_6362 * ((_6344.x * 2.0) - 1.0)) + ((cross(_6329, _6362) * ((in.m_3085.w < 0.0) ? (-1.0) : 1.0)) * ((_6344.y * 2.0) - 1.0))) + (_6329 * ((_6344.z * 2.0) - 1.0)));
        }
        else
        {
            _37157 = _6329;
        }
        float3 _37184;
        if (_6242)
        {
            _37184 = fast::normalize(transpose(float3x3(in.m_3221, in.m_3223, in.m_3225)) * _37157);
        }
        else
        {
            _37184 = _37169;
        }
        _37789 = _6344;
        _37166 = _37184;
        _37158 = _37157;
    }
    else
    {
        _37789 = float4(0.5, 0.5, 1.0, 1.0);
        _37166 = _37169;
        _37158 = _6329;
    }
    bool _6418 = _3009._m6.y > 0.5;
    float3 _37344;
    if (_6418 && _6242)
    {
        bool _8346 = (_3009._m7.y > 0.5) && (_3009._m7.y < 1.5);
        float3 _8349 = sign(_37166 + float3(9.9999999747524270787835121154785e-07));
        float3 _37290;
        if (_37189.x > 0.0)
        {
            bool3 _8355 = bool3(_8346);
            float3 _8356 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8355);
            float3 _8359 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8355);
            float3 _8364 = float3(_8349.x, 0.0, 0.0);
            float4 _8477 = _3477.sample(_2666, _37208, gradient2d(_37227.xy, _37227.zw));
            float3 _37240;
            if (_3009._m6.z > 0.5)
            {
                float2 _37239;
                if (_3009._m6.z > 1.5)
                {
                    _37239 = _8477.xw;
                }
                else
                {
                    _37239 = _8477.xy;
                }
                float2 _8539 = (_37239 * 2.0) - float2(1.0);
                _37240 = float3(_8539, sqrt(fast::clamp(1.0 - dot(_8539, _8539), 0.0, 1.0)));
            }
            else
            {
                _37240 = (_8477.xyz * 2.0) - float3(1.0);
            }
            float2 _8561 = _37240.xy * _3009._m4.z;
            float3 _34897 = _37240;
            _34897.x = _8561.x;
            _34897.y = _8561.y;
            float3 _8489 = float3(dot(_37166, _8356), dot(_37166, _8359), dot(_37166, _8364)) + float3(0.0, 0.0, 1.0);
            float3 _8491 = _34897 * float3(-1.0, -1.0, 1.0);
            float3 _8502 = ((_8489 * dot(_8489, _8491)) / float3(_8489.z)) - _8491;
            _37290 = (((_8356 * _8502.x) + (_8359 * _8502.y)) + (_8364 * _8502.z)) * _37189.x;
        }
        else
        {
            _37290 = float3(0.0);
        }
        float3 _37339;
        if (_37189.y > 0.0)
        {
            bool3 _8380 = bool3(_3009._m7.y > 1.5);
            float3 _8381 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8380);
            float3 _8385 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8380);
            float3 _8390 = float3(0.0, _8349.y, 0.0);
            float4 _8582 = _3477.sample(_2666, _37252, gradient2d(_37272.xy, _37272.zw));
            float3 _37284;
            if (_3009._m6.z > 0.5)
            {
                float2 _37283;
                if (_3009._m6.z > 1.5)
                {
                    _37283 = _8582.xw;
                }
                else
                {
                    _37283 = _8582.xy;
                }
                float2 _8644 = (_37283 * 2.0) - float2(1.0);
                _37284 = float3(_8644, sqrt(fast::clamp(1.0 - dot(_8644, _8644), 0.0, 1.0)));
            }
            else
            {
                _37284 = (_8582.xyz * 2.0) - float3(1.0);
            }
            float2 _8666 = _37284.xy * _3009._m4.z;
            float3 _34908 = _37284;
            _34908.x = _8666.x;
            _34908.y = _8666.y;
            float3 _8594 = float3(dot(_37166, _8381), dot(_37166, _8385), dot(_37166, _8390)) + float3(0.0, 0.0, 1.0);
            float3 _8596 = _34908 * float3(-1.0, -1.0, 1.0);
            float3 _8607 = ((_8594 * dot(_8594, _8596)) / float3(_8594.z)) - _8596;
            _37339 = _37290 + ((((_8381 * _8607.x) + (_8385 * _8607.y)) + (_8390 * _8607.z)) * _37189.y);
        }
        else
        {
            _37339 = _37290;
        }
        float3 _37340;
        if (_37189.z > 0.0)
        {
            bool3 _8405 = bool3(_8346);
            float3 _8406 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8405);
            float3 _8409 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8405);
            float3 _8414 = float3(0.0, 0.0, _8349.z);
            float4 _8687 = _3477.sample(_2666, _37299, gradient2d(_37321.xy, _37321.zw));
            float3 _37333;
            if (_3009._m6.z > 0.5)
            {
                float2 _37332;
                if (_3009._m6.z > 1.5)
                {
                    _37332 = _8687.xw;
                }
                else
                {
                    _37332 = _8687.xy;
                }
                float2 _8749 = (_37332 * 2.0) - float2(1.0);
                _37333 = float3(_8749, sqrt(fast::clamp(1.0 - dot(_8749, _8749), 0.0, 1.0)));
            }
            else
            {
                _37333 = (_8687.xyz * 2.0) - float3(1.0);
            }
            float2 _8771 = _37333.xy * _3009._m4.z;
            float3 _34919 = _37333;
            _34919.x = _8771.x;
            _34919.y = _8771.y;
            float3 _8699 = float3(dot(_37166, _8406), dot(_37166, _8409), dot(_37166, _8414)) + float3(0.0, 0.0, 1.0);
            float3 _8701 = _34919 * float3(-1.0, -1.0, 1.0);
            float3 _8712 = ((_8699 * dot(_8699, _8701)) / float3(_8699.z)) - _8701;
            _37340 = _37339 + ((((_8406 * _8712.x) + (_8409 * _8712.y)) + (_8414 * _8712.z)) * _37189.z);
        }
        else
        {
            _37340 = _37339;
        }
        float3 _8435 = cross(in.m_3221, in.m_3223);
        _37344 = fast::normalize((float3x3(cross(in.m_3223, in.m_3225), cross(in.m_3225, in.m_3221), _8435) * _37340) * ((dot(_8435, in.m_3225) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _37345;
        if (_6418)
        {
            float3 _6439 = in.m_3085.xyz - (_37158 * dot(_37158, in.m_3085.xyz));
            float3 _37346;
            if (dot(_6439, _6439) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6447 = fast::normalize(_6439);
                float4 _6462 = _3477.sample(_2666, _6238);
                float3 _37161;
                if (_3009._m6.z > 0.5)
                {
                    float2 _37160;
                    if (_3009._m6.z > 1.5)
                    {
                        _37160 = _6462.xw;
                    }
                    else
                    {
                        _37160 = _6462.xy;
                    }
                    float2 _6483 = (_37160 * 2.0) - float2(1.0);
                    _37161 = float3(_6483, sqrt(fast::clamp(1.0 - dot(_6483, _6483), 0.0, 1.0)));
                }
                else
                {
                    _37161 = (_6462.xyz * 2.0) - float3(1.0);
                }
                float2 _6505 = _37161.xy * _3009._m4.z;
                _37346 = fast::normalize(((_6447 * _6505.x) + ((cross(_37158, _6447) * ((in.m_3085.w < 0.0) ? (-1.0) : 1.0)) * _6505.y)) + (_37158 * _37161.z));
            }
            else
            {
                _37346 = _37158;
            }
            _37345 = _37346;
        }
        else
        {
            _37345 = _37158;
        }
        _37344 = _37345;
    }
    bool _6528 = _3009._m5.w > 0.5;
    float _37341;
    if (_6528)
    {
        _37341 = fast::clamp(_3009._m1.z, 0.0, 1.0);
    }
    else
    {
        _37341 = 0.0;
    }
    bool _6544;
    if (_6528)
    {
        _6544 = !gl_FrontFacing;
    }
    else
    {
        _6544 = _6528;
    }
    float3 _38019;
    if (_6544 && (_37341 <= 0.0))
    {
        _38019 = -_37344;
    }
    else
    {
        _38019 = _37344;
    }
    float3 _6556 = fast::normalize(_416._m4.xyz);
    float3 _6562 = _416._m6.xyz - in.m_3700;
    float3 _6563 = fast::normalize(_6562);
    float3 _6568 = fast::normalize(_6556 + _6563);
    float3 _6574 = _6329 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _6579 = in.m_6576.x > 0.5;
    float3 _38001;
    float _38058;
    if ((_416._m5.w > 0.5) && _6579)
    {
        float _37402;
        float3 _37403;
        do
        {
            int _8797 = int(_416._m21.x);
            float _8805 = dot(_416._m20.xyz, in.m_3700) + _416._m20.w;
            int _37347;
            _37347 = 0;
            for (;;)
            {
                bool _8811 = _37347 < (_8797 - 1);
                bool _8819;
                if (_8811)
                {
                    _8819 = _8805 > _416._m16[_37347];
                }
                else
                {
                    _8819 = _8811;
                }
                if (_8819)
                {
                    _37347++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8805 > _416._m16[_37347])
            {
                _37403 = float3(1.0);
                _37402 = 1.0;
                break;
            }
            float _37360;
            do
            {
                float4 _8921 = _416._m14[_37347] * float4(in.m_3700 + (_6574 * _416._m18[_37347]), 1.0);
                float _8924 = _8921.x;
                bool _8925 = _8924 < 0.0;
                bool _8932;
                if (!_8925)
                {
                    _8932 = _8924 > 1.0;
                }
                else
                {
                    _8932 = _8925;
                }
                bool _8939;
                if (!_8932)
                {
                    _8939 = _8921.y < 0.0;
                }
                else
                {
                    _8939 = _8932;
                }
                bool _8946;
                if (!_8939)
                {
                    _8946 = _8921.y > 1.0;
                }
                else
                {
                    _8946 = _8939;
                }
                if (_8946)
                {
                    _37360 = 1.0;
                    break;
                }
                float2 _8959 = float2(float(_37347 & 1), float(_37347 >> 1)) * _416._m23.xy;
                float _8966 = fast::min(_8921.z, 1.0) - _416._m19[_37347];
                float2 _8985 = _416._m22.xy * 0.5;
                float2 _8990 = _8959 + (_8921.xy * _416._m23.xy);
                float4 _9003 = float4(_8959 + _8985, (_8959 + _416._m23.xy) - _8985);
                float _37359;
                do
                {
                    int _9029 = int(_416._m22.z);
                    if (_9029 <= 0)
                    {
                        _37359 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_8990, _9003.xy, _9003.zw), _8966).xy, _8966);
                        break;
                    }
                    float2 _9052 = (_8990 / _416._m22.xy) + float2(0.5);
                    float2 _9053 = floor(_9052);
                    float2 _9058 = _9052 - _9053;
                    float2 _9061 = _9053 - float2(0.5);
                    bool _9065 = _9029 == 1;
                    spvUnsafeArray<float2, 3> _9013;
                    spvUnsafeArray<float2, 3> _9014;
                    if (_9065)
                    {
                        float2 _9068 = _9058 * 2.0;
                        _9013[0] = float2(3.0) - _9068;
                        _9013[1] = float2(1.0) + _9068;
                        _9014[0] = ((float2(2.0) - _9058) / _9013[0]) - float2(1.0);
                        _9014[1] = (_9058 / _9013[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _9095 = _9058 * 3.0;
                        _9013[0] = float2(4.0) - _9095;
                        _9013[1] = float2(7.0);
                        _9013[2] = float2(1.0) + _9095;
                        _9014[0] = ((float2(3.0) - (_9058 * 2.0)) / _9013[0]) - float2(2.0);
                        _9014[1] = (float2(3.0) + _9058) / _9013[1];
                        _9014[2] = (_9058 / _9013[2]) + float2(2.0);
                    }
                    int _40429 = _9065 ? 2 : 3;
                    int _37349;
                    float _37352;
                    _37352 = 0.0;
                    _37349 = 0;
                    float _37358;
                    for (; _37349 < _40429; _37352 = _37358, _37349++)
                    {
                        _37358 = _37352;
                        for (int _37355 = 0; _37355 < _40429; )
                        {
                            _37358 += ((_9013[_37355].x * _9013[_37349].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_9061 + float2(_9014[_37355].x, _9014[_37349].y)), _9003.xy, _9003.zw), _8966).xy, _8966));
                            _37355++;
                            continue;
                        }
                    }
                    _37359 = _37352 * (_9065 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _37360 = _37359;
                break;
            } while(false);
            float3 _37397;
            float _37400;
            if (_8805 > _416._m17[_37347])
            {
                float _8859 = (_8805 - _416._m17[_37347]) / (_416._m16[_37347] - _416._m17[_37347]);
                int _8861 = _37347 + 1;
                float3 _37398;
                float _37401;
                if (_8861 < _8797)
                {
                    float _37380;
                    do
                    {
                        float4 _9208 = _416._m14[_8861] * float4(in.m_3700 + (_6574 * _416._m18[_8861]), 1.0);
                        float _9211 = _9208.x;
                        bool _9212 = _9211 < 0.0;
                        bool _9219;
                        if (!_9212)
                        {
                            _9219 = _9211 > 1.0;
                        }
                        else
                        {
                            _9219 = _9212;
                        }
                        bool _9226;
                        if (!_9219)
                        {
                            _9226 = _9208.y < 0.0;
                        }
                        else
                        {
                            _9226 = _9219;
                        }
                        bool _9233;
                        if (!_9226)
                        {
                            _9233 = _9208.y > 1.0;
                        }
                        else
                        {
                            _9233 = _9226;
                        }
                        if (_9233)
                        {
                            _37380 = 1.0;
                            break;
                        }
                        float2 _9246 = float2(float(_8861 & 1), float(_8861 >> 1)) * _416._m23.xy;
                        float _9253 = fast::min(_9208.z, 1.0) - _416._m19[_8861];
                        float2 _9272 = _416._m22.xy * 0.5;
                        float2 _9277 = _9246 + (_9208.xy * _416._m23.xy);
                        float4 _9290 = float4(_9246 + _9272, (_9246 + _416._m23.xy) - _9272);
                        float _37379;
                        do
                        {
                            int _9316 = int(_416._m22.z);
                            if (_9316 <= 0)
                            {
                                _37379 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_9277, _9290.xy, _9290.zw), _9253).xy, _9253);
                                break;
                            }
                            float2 _9339 = (_9277 / _416._m22.xy) + float2(0.5);
                            float2 _9340 = floor(_9339);
                            float2 _9345 = _9339 - _9340;
                            float2 _9348 = _9340 - float2(0.5);
                            bool _9352 = _9316 == 1;
                            spvUnsafeArray<float2, 3> _9300;
                            spvUnsafeArray<float2, 3> _9301;
                            if (_9352)
                            {
                                float2 _9355 = _9345 * 2.0;
                                _9300[0] = float2(3.0) - _9355;
                                _9300[1] = float2(1.0) + _9355;
                                _9301[0] = ((float2(2.0) - _9345) / _9300[0]) - float2(1.0);
                                _9301[1] = (_9345 / _9300[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _9382 = _9345 * 3.0;
                                _9300[0] = float2(4.0) - _9382;
                                _9300[1] = float2(7.0);
                                _9300[2] = float2(1.0) + _9382;
                                _9301[0] = ((float2(3.0) - (_9345 * 2.0)) / _9300[0]) - float2(2.0);
                                _9301[1] = (float2(3.0) + _9345) / _9300[1];
                                _9301[2] = (_9345 / _9300[2]) + float2(2.0);
                            }
                            int _40431 = _9352 ? 2 : 3;
                            int _37369;
                            float _37372;
                            _37372 = 0.0;
                            _37369 = 0;
                            float _37378;
                            for (; _37369 < _40431; _37372 = _37378, _37369++)
                            {
                                _37378 = _37372;
                                for (int _37375 = 0; _37375 < _40431; )
                                {
                                    _37378 += ((_9300[_37375].x * _9300[_37369].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_9348 + float2(_9301[_37375].x, _9301[_37369].y)), _9290.xy, _9290.zw), _9253).xy, _9253));
                                    _37375++;
                                    continue;
                                }
                            }
                            _37379 = _37372 * (_9352 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _37380 = _37379;
                        break;
                    } while(false);
                    _37401 = mix(_37360, _37380, _8859);
                    _37398 = mix(_790[_37347], _790[_8861], float3(_8859));
                }
                else
                {
                    _37401 = mix(_37360, 1.0, _8859);
                    _37398 = _790[_37347];
                }
                _37400 = _37401;
                _37397 = _37398;
            }
            else
            {
                _37400 = _37360;
                _37397 = _790[_37347];
            }
            _37403 = select(float3(1.0), _37397, bool3(_416._m22.w > 0.5));
            _37402 = _37400;
            break;
        } while(false);
        _38058 = _37402;
        _38001 = _37436 * _37403;
    }
    else
    {
        _38058 = 1.0;
        _38001 = _37436;
    }
    float3 _6605 = _416._m5.xyz * _416._m4.w;
    float _37736;
    if (_3009._m6.w > 0.5)
    {
        _37736 = 1.0;
    }
    else
    {
        float4 _37735;
        if (_6242)
        {
            float4 _37659;
            if (_37189.x > 0.0)
            {
                _37659 = _6339.sample(_2666, _37208, gradient2d(_37227.xy, _37227.zw)) * _37189.x;
            }
            else
            {
                _37659 = float4(0.0);
            }
            float4 _37733;
            if (_37189.y > 0.0)
            {
                _37733 = _37659 + (_6339.sample(_2666, _37252, gradient2d(_37272.xy, _37272.zw)) * _37189.y);
            }
            else
            {
                _37733 = _37659;
            }
            float4 _37734;
            if (_37189.z > 0.0)
            {
                _37734 = _37733 + (_6339.sample(_2666, _37299, gradient2d(_37321.xy, _37321.zw)) * _37189.z);
            }
            else
            {
                _37734 = _37733;
            }
            _37735 = _37734;
        }
        else
        {
            _37735 = _6339.sample(_2666, _6238);
        }
        _37736 = 1.0 + (_3009._m4.w * (_37735.x - 1.0));
    }
    float _37828;
    if (_6333)
    {
        float4 _37775;
        if (_6242)
        {
            float4 _37761;
            if (_37189.x > 0.0)
            {
                _37761 = _6642.sample(_2666, _37208, gradient2d(_37227.xy, _37227.zw)) * _37189.x;
            }
            else
            {
                _37761 = float4(0.0);
            }
            float4 _37773;
            if (_37189.y > 0.0)
            {
                _37773 = _37761 + (_6642.sample(_2666, _37252, gradient2d(_37272.xy, _37272.zw)) * _37189.y);
            }
            else
            {
                _37773 = _37761;
            }
            float4 _37774;
            if (_37189.z > 0.0)
            {
                _37774 = _37773 + (_6642.sample(_2666, _37299, gradient2d(_37321.xy, _37321.zw)) * _37189.z);
            }
            else
            {
                _37774 = _37773;
            }
            _37775 = _37774;
        }
        else
        {
            _37775 = _6642.sample(_2666, _6238);
        }
        _37828 = (1.0 + (_3009._m4.w * (_37775.x - 1.0))) * _37789.w;
    }
    else
    {
        _37828 = _37736;
    }
    float _6661 = abs(in.m_3085.w);
    float _38072;
    if (_6661 > 0.0)
    {
        _38072 = _37828 * fast::min(_6661, 1.0);
    }
    else
    {
        _38072 = _37828;
    }
    float3 _39090;
    float3 _39668;
    if (!_6528)
    {
        float _6678 = dot(_38019, _6556);
        bool _6703 = _416._m29.x > 0.5;
        float3 _39065;
        if (_6703)
        {
            float _9655 = (_416._m29.z * _38019.x) - (_416._m29.w * _38019.z);
            float _9668 = (_416._m29.w * _38019.x) + (_416._m29.z * _38019.z);
            float _9686 = 1.09254801273345947265625 * _9655;
            spvUnsafeArray<float, 9> _34797 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _38019.y, 0.48860299587249755859375 * _9668, 0.48860299587249755859375 * _9655, _9686 * _38019.y, (1.09254801273345947265625 * _38019.y) * _9668, 0.3153919875621795654296875 * (((3.0 * _9668) * _9668) - 1.0), _9686 * _9668, 0.546274006366729736328125 * ((_9655 * _9655) - (_38019.y * _38019.y)) });
            spvUnsafeArray<float, 9> _9600 = _34797;
            float3 _39064;
            _39064 = float3(0.0);
            for (int _39063 = 0; _39063 < 9; )
            {
                _39064 += (_2664.read(uint2((int2(496, 256) + int2(_39063, 0))), 0).xyz * _9600[_39063]);
                _39063++;
                continue;
            }
            _39065 = fast::max(_39064, float3(0.0)) * _416._m29.y;
        }
        else
        {
            _39065 = mix(_416._m9.xyz, _416._m8.xyz, float3((_38019.y * 0.5) + 0.5)) * _416._m8.w;
        }
        float3 _6728 = (_38001 * ((_39065 * _38072) + ((_6605 * fast::max(_6678, 0.0)) * _38058))) + ((_6605 * ((powr(fast::max(dot(_38019, _6568), 0.0), _3009._m1.w) * _3009._m1.z) * step(0.0, _6678))) * _38058);
        float3 _39092;
        if (_416._m34.y > 0.5)
        {
            float3 _39076;
            if (_6703)
            {
                float _9801 = (_416._m29.z * _38019.x) - (_416._m29.w * _38019.z);
                float _9814 = (_416._m29.w * _38019.x) + (_416._m29.z * _38019.z);
                float _9832 = 1.09254801273345947265625 * _9801;
                spvUnsafeArray<float, 9> _34778 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _38019.y, 0.48860299587249755859375 * _9814, 0.48860299587249755859375 * _9801, _9832 * _38019.y, (1.09254801273345947265625 * _38019.y) * _9814, 0.3153919875621795654296875 * (((3.0 * _9814) * _9814) - 1.0), _9832 * _9814, 0.546274006366729736328125 * ((_9801 * _9801) - (_38019.y * _38019.y)) });
                spvUnsafeArray<float, 9> _9746 = _34778;
                float3 _39075;
                _39075 = float3(0.0);
                for (int _39074 = 0; _39074 < 9; )
                {
                    _39075 += (_2664.read(uint2((int2(496, 256) + int2(_39074, 0))), 0).xyz * _9746[_39074]);
                    _39074++;
                    continue;
                }
                _39076 = fast::max(_39075, float3(0.0)) * _416._m29.y;
            }
            else
            {
                _39076 = mix(_416._m9.xyz, _416._m8.xyz, float3((_38019.y * 0.5) + 0.5)) * _416._m8.w;
            }
            int _10009 = int(_416._m34.y);
            int _10012 = int(_416._m34.x);
            float3 _39082;
            _39082 = _39076;
            float3 _40205;
            for (int _39081 = 0; _39081 < _10009; _39082 = _40205, _39081++)
            {
                int _10024 = 8 * (_10012 + _39081);
                float4 _10233 = as_type<float4>(_1414._m0[_10024 + 3]);
                float4 _10277 = as_type<float4>(_1414._m0[_10024]);
                float4 _10283 = as_type<float4>(_1414._m0[_10024 + 1]);
                float4 _10289 = as_type<float4>(_1414._m0[_10024 + 2]);
                float3 _10251 = _10277.xyz;
                float _10255 = _10277.w;
                float3 _10258 = _10283.xyz;
                float _10262 = _10283.w;
                float3 _10265 = _10289.xyz;
                float _10269 = _10289.w;
                float3 _10271 = float3(dot(_10251, in.m_3700) + _10255, dot(_10258, in.m_3700) + _10262, dot(_10265, in.m_3700) + _10269);
                float3 _10033 = _10233.xyz;
                float _10035 = _10233.w;
                float _40070;
                do
                {
                    float3 _10301 = _10033 - abs(_10271);
                    float _10309 = fast::min(_10301.x, fast::min(_10301.y, _10301.z));
                    if (_10309 <= 0.0)
                    {
                        _40070 = 0.0;
                        break;
                    }
                    if (_10035 <= 0.0)
                    {
                        _40070 = 1.0;
                        break;
                    }
                    float _10321 = fast::min(_10309 / _10035, 1.0);
                    _40070 = (_10321 * _10321) * (3.0 - (2.0 * _10321));
                    break;
                } while(false);
                if (_40070 <= 0.0)
                {
                    _40205 = _39082;
                    continue;
                }
                float3 _10044 = as_type<float4>(_1414._m0[_10024 + 4]).xyz;
                float4 _10342 = as_type<float4>(_1414._m0[_10024 + 5]);
                int _10348 = int(((device uint*)&_1414._m0[_10024 + 6])[0u]);
                float _10358 = dot(_10251, _38019);
                float _10364 = dot(_10258, _38019);
                float _10370 = dot(_10265, _38019);
                float3 _10371 = float3(_10358, _10364, _10370);
                float3 _10064 = (in.m_3700 + (_38019 * _10342.x)) + (_6563 * _10342.y);
                float3 _10083 = fast::clamp((((float3(dot(_10251, _10064) + _10255, dot(_10258, _10064) + _10262, dot(_10265, _10064) + _10269) + _10033) / fast::max(_10033 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _10044) - float3(0.5), float3(0.0), _10044 - float3(1.0));
                int3 _10085 = int3(_10044);
                int3 _10092 = min(int3(_10083), max((_10085 - int3(2)), int3(0)));
                float3 _10096 = _10083 - float3(_10092);
                float _10451 = 0.48860299587249755859375 * _10364;
                float _10454 = 0.48860299587249755859375 * _10370;
                float _10457 = 0.48860299587249755859375 * _10358;
                float _10462 = 1.09254801273345947265625 * _10358;
                float _10465 = _10462 * _10364;
                float _10471 = (1.09254801273345947265625 * _10364) * _10370;
                float _10479 = 0.3153919875621795654296875 * (((3.0 * _10370) * _10370) - 1.0);
                float _10485 = _10462 * _10370;
                float _10499 = 0.546274006366729736328125 * ((_10358 * _10358) - (_10364 * _10364));
                int3 _10518 = _10085 - int3(1);
                int3 _10519 = min(_10092, _10518);
                int _10524 = _10085.x;
                int _10528 = _10085.y;
                int _10536 = _10348 + ((_10519.x + (_10524 * (_10519.y + (_10528 * _10519.z)))) * 4);
                float3 _10539 = float3(1.0) - _10096;
                float3 _10557 = (((((float3(_10519) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _10567 = dot(_10557 * rsqrt(fast::max(dot(_10557, _10557), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                float _10570 = _10539.x;
                float _10572 = _10539.y;
                float _10573 = _10570 * _10572;
                float _10575 = _10539.z;
                int _10599 = _10536 + 3;
                float _10585 = ((_10573 * _10575) * ((0.25 * (_10567 * _10567)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_10599])[1u])).y > 0.5);
                int _10629 = _10536 + 1;
                int _10633 = _10536 + 2;
                float2 _10645 = float2(as_type<half2>(_1414._m0[_10536].y));
                float2 _10654 = float2(as_type<half2>(_1414._m0[_10629].x));
                float2 _10663 = float2(as_type<half2>(_1414._m0[_10629].w));
                float2 _10672 = float2(as_type<half2>(_1414._m0[_10633].z));
                float3 _10760 = (((((((float3(float2(as_type<half2>(_1414._m0[_10536].x)), _10645.x) * 0.2820949852466583251953125) + (float3(_10645.y, float2(as_type<half2>(_1414._m0[_10536].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_10536].w)), _10654.x) * _10454)) + (float3(_10654.y, float2(as_type<half2>(_1414._m0[_10629].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_10629].z)), _10663.x) * _10465)) + (float3(_10663.y, float2(as_type<half2>(_1414._m0[_10633].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_10633].y)), _10672.x) * _10479)) + (float3(_10672.y, float2(as_type<half2>(_1414._m0[_10633].w))) * _10485);
                int3 _10788 = min((_10092 + int3(1, 0, 0)), _10518);
                int _10805 = _10348 + ((_10788.x + (_10524 * (_10788.y + (_10528 * _10788.z)))) * 4);
                float3 _10826 = (((((float3(_10788) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _10836 = dot(_10826 * rsqrt(fast::max(dot(_10826, _10826), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                float _10842 = _10096.x * _10572;
                int _10868 = _10805 + 3;
                float _10854 = ((_10842 * _10575) * ((0.25 * (_10836 * _10836)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_10868])[1u])).y > 0.5);
                int _10898 = _10805 + 1;
                int _10902 = _10805 + 2;
                float2 _10914 = float2(as_type<half2>(_1414._m0[_10805].y));
                float2 _10923 = float2(as_type<half2>(_1414._m0[_10898].x));
                float2 _10932 = float2(as_type<half2>(_1414._m0[_10898].w));
                float2 _10941 = float2(as_type<half2>(_1414._m0[_10902].z));
                float3 _11029 = (((((((float3(float2(as_type<half2>(_1414._m0[_10805].x)), _10914.x) * 0.2820949852466583251953125) + (float3(_10914.y, float2(as_type<half2>(_1414._m0[_10805].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_10805].w)), _10923.x) * _10454)) + (float3(_10923.y, float2(as_type<half2>(_1414._m0[_10898].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_10898].z)), _10932.x) * _10465)) + (float3(_10932.y, float2(as_type<half2>(_1414._m0[_10902].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_10902].y)), _10941.x) * _10479)) + (float3(_10941.y, float2(as_type<half2>(_1414._m0[_10902].w))) * _10485);
                int3 _11057 = min((_10092 + int3(0, 1, 0)), _10518);
                int _11074 = _10348 + ((_11057.x + (_10524 * (_11057.y + (_10528 * _11057.z)))) * 4);
                float3 _11095 = (((((float3(_11057) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _11105 = dot(_11095 * rsqrt(fast::max(dot(_11095, _11095), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                float _11111 = _10570 * _10096.y;
                int _11137 = _11074 + 3;
                float _11123 = ((_11111 * _10575) * ((0.25 * (_11105 * _11105)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11137])[1u])).y > 0.5);
                int _11167 = _11074 + 1;
                int _11171 = _11074 + 2;
                float2 _11183 = float2(as_type<half2>(_1414._m0[_11074].y));
                float2 _11192 = float2(as_type<half2>(_1414._m0[_11167].x));
                float2 _11201 = float2(as_type<half2>(_1414._m0[_11167].w));
                float2 _11210 = float2(as_type<half2>(_1414._m0[_11171].z));
                float3 _11298 = (((((((float3(float2(as_type<half2>(_1414._m0[_11074].x)), _11183.x) * 0.2820949852466583251953125) + (float3(_11183.y, float2(as_type<half2>(_1414._m0[_11074].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_11074].w)), _11192.x) * _10454)) + (float3(_11192.y, float2(as_type<half2>(_1414._m0[_11167].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_11167].z)), _11201.x) * _10465)) + (float3(_11201.y, float2(as_type<half2>(_1414._m0[_11171].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_11171].y)), _11210.x) * _10479)) + (float3(_11210.y, float2(as_type<half2>(_1414._m0[_11171].w))) * _10485);
                int3 _11326 = min((_10092 + int3(1, 1, 0)), _10518);
                int _11343 = _10348 + ((_11326.x + (_10524 * (_11326.y + (_10528 * _11326.z)))) * 4);
                float3 _11364 = (((((float3(_11326) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _11374 = dot(_11364 * rsqrt(fast::max(dot(_11364, _11364), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                float _11380 = _10096.x * _10096.y;
                int _11406 = _11343 + 3;
                float _11392 = ((_11380 * _10575) * ((0.25 * (_11374 * _11374)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11406])[1u])).y > 0.5);
                int _11436 = _11343 + 1;
                int _11440 = _11343 + 2;
                float2 _11452 = float2(as_type<half2>(_1414._m0[_11343].y));
                float2 _11461 = float2(as_type<half2>(_1414._m0[_11436].x));
                float2 _11470 = float2(as_type<half2>(_1414._m0[_11436].w));
                float2 _11479 = float2(as_type<half2>(_1414._m0[_11440].z));
                float3 _11567 = (((((((float3(float2(as_type<half2>(_1414._m0[_11343].x)), _11452.x) * 0.2820949852466583251953125) + (float3(_11452.y, float2(as_type<half2>(_1414._m0[_11343].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_11343].w)), _11461.x) * _10454)) + (float3(_11461.y, float2(as_type<half2>(_1414._m0[_11436].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_11436].z)), _11470.x) * _10465)) + (float3(_11470.y, float2(as_type<half2>(_1414._m0[_11440].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_11440].y)), _11479.x) * _10479)) + (float3(_11479.y, float2(as_type<half2>(_1414._m0[_11440].w))) * _10485);
                int3 _11595 = min((_10092 + int3(0, 0, 1)), _10518);
                int _11612 = _10348 + ((_11595.x + (_10524 * (_11595.y + (_10528 * _11595.z)))) * 4);
                float3 _11633 = (((((float3(_11595) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _11643 = dot(_11633 * rsqrt(fast::max(dot(_11633, _11633), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                int _11675 = _11612 + 3;
                float _11661 = ((_10573 * _10096.z) * ((0.25 * (_11643 * _11643)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11675])[1u])).y > 0.5);
                int _11705 = _11612 + 1;
                int _11709 = _11612 + 2;
                float2 _11721 = float2(as_type<half2>(_1414._m0[_11612].y));
                float2 _11730 = float2(as_type<half2>(_1414._m0[_11705].x));
                float2 _11739 = float2(as_type<half2>(_1414._m0[_11705].w));
                float2 _11748 = float2(as_type<half2>(_1414._m0[_11709].z));
                float3 _11836 = (((((((float3(float2(as_type<half2>(_1414._m0[_11612].x)), _11721.x) * 0.2820949852466583251953125) + (float3(_11721.y, float2(as_type<half2>(_1414._m0[_11612].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_11612].w)), _11730.x) * _10454)) + (float3(_11730.y, float2(as_type<half2>(_1414._m0[_11705].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_11705].z)), _11739.x) * _10465)) + (float3(_11739.y, float2(as_type<half2>(_1414._m0[_11709].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_11709].y)), _11748.x) * _10479)) + (float3(_11748.y, float2(as_type<half2>(_1414._m0[_11709].w))) * _10485);
                float4 _10163 = (((float4((_10760 + (float3(float2(as_type<half2>(_1414._m0[_10599].x)), float2(as_type<half2>(_1414._m0[_10599].y)).x) * _10499)) * _10585, _10585) + float4((_11029 + (float3(float2(as_type<half2>(_1414._m0[_10868].x)), float2(as_type<half2>(_1414._m0[_10868].y)).x) * _10499)) * _10854, _10854)) + float4((_11298 + (float3(float2(as_type<half2>(_1414._m0[_11137].x)), float2(as_type<half2>(_1414._m0[_11137].y)).x) * _10499)) * _11123, _11123)) + float4((_11567 + (float3(float2(as_type<half2>(_1414._m0[_11406].x)), float2(as_type<half2>(_1414._m0[_11406].y)).x) * _10499)) * _11392, _11392)) + float4((_11836 + (float3(float2(as_type<half2>(_1414._m0[_11675].x)), float2(as_type<half2>(_1414._m0[_11675].y)).x) * _10499)) * _11661, _11661);
                int3 _11864 = min((_10092 + int3(1, 0, 1)), _10518);
                int _11881 = _10348 + ((_11864.x + (_10524 * (_11864.y + (_10528 * _11864.z)))) * 4);
                float3 _11902 = (((((float3(_11864) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _11912 = dot(_11902 * rsqrt(fast::max(dot(_11902, _11902), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                int _11944 = _11881 + 3;
                float _11930 = ((_10842 * _10096.z) * ((0.25 * (_11912 * _11912)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11944])[1u])).y > 0.5);
                int _11974 = _11881 + 1;
                int _11978 = _11881 + 2;
                float2 _11990 = float2(as_type<half2>(_1414._m0[_11881].y));
                float2 _11999 = float2(as_type<half2>(_1414._m0[_11974].x));
                float2 _12008 = float2(as_type<half2>(_1414._m0[_11974].w));
                float2 _12017 = float2(as_type<half2>(_1414._m0[_11978].z));
                float3 _12105 = (((((((float3(float2(as_type<half2>(_1414._m0[_11881].x)), _11990.x) * 0.2820949852466583251953125) + (float3(_11990.y, float2(as_type<half2>(_1414._m0[_11881].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_11881].w)), _11999.x) * _10454)) + (float3(_11999.y, float2(as_type<half2>(_1414._m0[_11974].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_11974].z)), _12008.x) * _10465)) + (float3(_12008.y, float2(as_type<half2>(_1414._m0[_11978].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_11978].y)), _12017.x) * _10479)) + (float3(_12017.y, float2(as_type<half2>(_1414._m0[_11978].w))) * _10485);
                int3 _12133 = min((_10092 + int3(0, 1, 1)), _10518);
                int _12150 = _10348 + ((_12133.x + (_10524 * (_12133.y + (_10528 * _12133.z)))) * 4);
                float3 _12171 = (((((float3(_12133) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _12181 = dot(_12171 * rsqrt(fast::max(dot(_12171, _12171), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                int _12213 = _12150 + 3;
                float _12199 = ((_11111 * _10096.z) * ((0.25 * (_12181 * _12181)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_12213])[1u])).y > 0.5);
                int _12243 = _12150 + 1;
                int _12247 = _12150 + 2;
                float2 _12259 = float2(as_type<half2>(_1414._m0[_12150].y));
                float2 _12268 = float2(as_type<half2>(_1414._m0[_12243].x));
                float2 _12277 = float2(as_type<half2>(_1414._m0[_12243].w));
                float2 _12286 = float2(as_type<half2>(_1414._m0[_12247].z));
                float3 _12374 = (((((((float3(float2(as_type<half2>(_1414._m0[_12150].x)), _12259.x) * 0.2820949852466583251953125) + (float3(_12259.y, float2(as_type<half2>(_1414._m0[_12150].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_12150].w)), _12268.x) * _10454)) + (float3(_12268.y, float2(as_type<half2>(_1414._m0[_12243].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_12243].z)), _12277.x) * _10465)) + (float3(_12277.y, float2(as_type<half2>(_1414._m0[_12247].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_12247].y)), _12286.x) * _10479)) + (float3(_12286.y, float2(as_type<half2>(_1414._m0[_12247].w))) * _10485);
                int3 _12402 = min((_10092 + int3(1)), _10518);
                int _12419 = _10348 + ((_12402.x + (_10524 * (_12402.y + (_10528 * _12402.z)))) * 4);
                float3 _12440 = (((((float3(_12402) + float3(0.5)) / _10044) * _10033) * 2.0) - _10033) - _10271;
                float _12450 = dot(_12440 * rsqrt(fast::max(dot(_12440, _12440), 1.0000000133514319600180897396058e-10)), _10371) + 1.0;
                int _12482 = _12419 + 3;
                float _12468 = ((_11380 * _10096.z) * ((0.25 * (_12450 * _12450)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_12482])[1u])).y > 0.5);
                int _12512 = _12419 + 1;
                int _12516 = _12419 + 2;
                float2 _12528 = float2(as_type<half2>(_1414._m0[_12419].y));
                float2 _12537 = float2(as_type<half2>(_1414._m0[_12512].x));
                float2 _12546 = float2(as_type<half2>(_1414._m0[_12512].w));
                float2 _12555 = float2(as_type<half2>(_1414._m0[_12516].z));
                float3 _12643 = (((((((float3(float2(as_type<half2>(_1414._m0[_12419].x)), _12528.x) * 0.2820949852466583251953125) + (float3(_12528.y, float2(as_type<half2>(_1414._m0[_12419].z))) * _10451)) + (float3(float2(as_type<half2>(_1414._m0[_12419].w)), _12537.x) * _10454)) + (float3(_12537.y, float2(as_type<half2>(_1414._m0[_12512].y))) * _10457)) + (float3(float2(as_type<half2>(_1414._m0[_12512].z)), _12546.x) * _10465)) + (float3(_12546.y, float2(as_type<half2>(_1414._m0[_12516].x))) * _10471)) + (float3(float2(as_type<half2>(_1414._m0[_12516].y)), _12555.x) * _10479)) + (float3(_12555.y, float2(as_type<half2>(_1414._m0[_12516].w))) * _10485);
                float4 _10202 = ((_10163 + float4((_12105 + (float3(float2(as_type<half2>(_1414._m0[_11944].x)), float2(as_type<half2>(_1414._m0[_11944].y)).x) * _10499)) * _11930, _11930)) + float4((_12374 + (float3(float2(as_type<half2>(_1414._m0[_12213].x)), float2(as_type<half2>(_1414._m0[_12213].y)).x) * _10499)) * _12199, _12199)) + float4((_12643 + (float3(float2(as_type<half2>(_1414._m0[_12482].x)), float2(as_type<half2>(_1414._m0[_12482].y)).x) * _10499)) * _12468, _12468);
                float _10206 = _10202.w;
                float3 _40206;
                if (_10206 > 9.9999997473787516355514526367188e-06)
                {
                    _40206 = mix(_39082, (fast::max(_10202.xyz, float3(0.0)) / float3(_10206)) * _10342.z, float3(_40070));
                }
                else
                {
                    _40206 = _39082;
                }
                _40205 = _40206;
            }
            _39092 = _6728 + ((_38001 * (_39082 - _39076)) * _38072);
        }
        else
        {
            _39092 = _6728;
        }
        float3 _39091;
        if (_416._m13.w > 0.5)
        {
            float2 _12681 = fast::clamp(floor(gl_FragCoord.xy * _416._m12.xy), float2(0.0), _416._m13.xy - float2(1.0));
            uint _12709 = uint((((fast::clamp(floor((log2(fast::max(dot(_416._m11.xyz, in.m_3700) + _416._m11.w, 9.9999999747524270787835121154785e-07)) * _416._m12.z) + _416._m12.w), 0.0, _416._m13.z - 1.0) * _416._m13.y) + _12681.y) * _416._m13.x) + _12681.x);
            uint _12711 = _12709 >> uint(2);
            uint _12713 = _12709 & 3u;
            uint _12717 = _3829._m0[_12711][_12713] & 65535u;
            uint _12719 = _3829._m0[_12711][_12713] >> uint(16);
            float3 _39093;
            _39093 = _39092;
            float3 _6845;
            spvUnsafeArray<float2, 3> _13127;
            spvUnsafeArray<float2, 3> _13128;
            spvUnsafeArray<float2, 3> _13340;
            spvUnsafeArray<float2, 3> _13341;
            for (uint _39089 = _12717; _39089 < (_12717 + _12719); _39093 = _6845, _39089++)
            {
                uint _12725 = _39089 / 3u;
                uint _12738 = (_3850._m0[_12725 >> uint(2)][_12725 & 3u] >> ((_39089 - (_12725 * 3u)) * 10u)) & 1023u;
                float3 _12755 = _3693._m0[_12738].xyz - in.m_3700;
                float _12758 = dot(_12755, _12755);
                float _12762 = _12758 * _3693._m0[_12738].w;
                float _12767 = fast::clamp(1.0 - (_12762 * _12762), 0.0, 1.0);
                float3 _12772 = _12755 * rsqrt(fast::max(_12758, 9.9999999392252902907785028219223e-09));
                float _12790 = fast::clamp((dot(-_12772, _3735._m0[_12738].xyz) * _3727._m0[_12738].w) + _3735._m0[_12738].w, 0.0, 1.0);
                float3 _12803 = _3727._m0[_12738].xyz * ((((_12767 * _12767) * _12790) * _12790) / fast::max(_12758, 9.9999997473787516355514526367188e-05));
                float3 _40035;
                if (_6579)
                {
                    float _39984;
                    do
                    {
                        uint _12839 = uint(_416._m21.z);
                        if (_12738 < _12839)
                        {
                            float _12861 = _416._m26[_12738].z * fast::max((_416._m15[_12738] * float4(in.m_3700, 1.0)).w, 0.0);
                            float4 _12885 = _416._m15[_12738] * float4((in.m_3700 + (_6574 * (_12861 * _416._m25.x))) + (_12772 * (_12861 * _416._m25.y)), 1.0);
                            float _12887 = _12885.w;
                            if (_12887 <= 0.0)
                            {
                                _39984 = 1.0;
                                break;
                            }
                            float3 _12896 = _12885.xyz / float3(_12887);
                            float _12898 = _12896.x;
                            bool _12899 = _12898 < 0.0;
                            bool _12906;
                            if (!_12899)
                            {
                                _12906 = _12898 > 1.0;
                            }
                            else
                            {
                                _12906 = _12899;
                            }
                            bool _12913;
                            if (!_12906)
                            {
                                _12913 = _12896.y < 0.0;
                            }
                            else
                            {
                                _12913 = _12906;
                            }
                            bool _12920;
                            if (!_12913)
                            {
                                _12920 = _12896.y > 1.0;
                            }
                            else
                            {
                                _12920 = _12913;
                            }
                            bool _12927;
                            if (!_12920)
                            {
                                _12927 = _12896.z > 1.0;
                            }
                            else
                            {
                                _12927 = _12920;
                            }
                            if (_12927)
                            {
                                _39984 = 1.0;
                                break;
                            }
                            float _12933 = _12896.z;
                            float2 _13099 = _416._m22.xy * 0.5;
                            float2 _13104 = _416._m26[_12738].xy + (_12896.xy * _416._m23.zw);
                            float4 _13117 = float4(_416._m26[_12738].xy + _13099, (_416._m26[_12738].xy + _416._m23.zw) - _13099);
                            float _39983;
                            do
                            {
                                int _13143 = int(_416._m22.z);
                                if (_13143 <= 0)
                                {
                                    float2 _13153 = fast::clamp(_13104, _13117.xy, _13117.zw);
                                    _39983 = spvDepthCast(_436).sample_compare(_436Smplr, float3(_13153, _12933).xy, _12933);
                                    break;
                                }
                                float2 _13166 = (_13104 / _416._m22.xy) + float2(0.5);
                                float2 _13167 = floor(_13166);
                                float2 _13172 = _13166 - _13167;
                                float2 _13175 = _13167 - float2(0.5);
                                bool _13179 = _13143 == 1;
                                if (_13179)
                                {
                                    float2 _13182 = _13172 * 2.0;
                                    _13127[0] = float2(3.0) - _13182;
                                    _13127[1] = float2(1.0) + _13182;
                                    _13128[0] = ((float2(2.0) - _13172) / _13127[0]) - float2(1.0);
                                    _13128[1] = (_13172 / _13127[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _13209 = _13172 * 3.0;
                                    _13127[0] = float2(4.0) - _13209;
                                    _13127[1] = float2(7.0);
                                    _13127[2] = float2(1.0) + _13209;
                                    _13128[0] = ((float2(3.0) - (_13172 * 2.0)) / _13127[0]) - float2(2.0);
                                    _13128[1] = (float2(3.0) + _13172) / _13127[1];
                                    _13128[2] = (_13172 / _13127[2]) + float2(2.0);
                                }
                                int _40435 = _13179 ? 2 : 3;
                                int _39973;
                                float _39976;
                                _39976 = 0.0;
                                _39973 = 0;
                                float _39982;
                                for (; _39973 < _40435; _39976 = _39982, _39973++)
                                {
                                    _39982 = _39976;
                                    for (int _39979 = 0; _39979 < _40435; )
                                    {
                                        _39982 += ((_13127[_39979].x * _13127[_39973].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_13175 + float2(_13128[_39979].x, _13128[_39973].y)), _13117.xy, _13117.zw), _12933).xy, _12933));
                                        _39979++;
                                        continue;
                                    }
                                }
                                _39983 = _39976 * (_13179 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _39984 = _39983;
                            break;
                        }
                        uint _12943 = _12738 - _12839;
                        if (_12943 >= uint(_416._m21.w))
                        {
                            _39984 = 1.0;
                            break;
                        }
                        float _12964 = _416._m27[_12943].w * length(in.m_3700 - _416._m27[_12943].xyz);
                        float3 _12982 = ((in.m_3700 + (_6574 * (_12964 * _416._m25.x))) + (_12772 * (_12964 * _416._m25.y))) - _416._m27[_12943].xyz;
                        float3 _12984 = abs(_12982);
                        float _12986 = _12984.x;
                        float _12988 = _12984.y;
                        bool _12989 = _12986 >= _12988;
                        bool _12997;
                        if (_12989)
                        {
                            _12997 = _12986 >= _12984.z;
                        }
                        else
                        {
                            _12997 = _12989;
                        }
                        float _39958;
                        int _39960;
                        if (_12997)
                        {
                            _39960 = (_12982.x > 0.0) ? 0 : 1;
                            _39958 = _12986;
                        }
                        else
                        {
                            float _13009 = _12984.z;
                            bool _13010 = _12988 >= _13009;
                            int _39961;
                            if (_13010)
                            {
                                _39961 = (_12982.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _39961 = (_12982.z > 0.0) ? 4 : 5;
                            }
                            _39960 = _39961;
                            _39958 = _13010 ? _12988 : _13009;
                        }
                        if (_39958 <= 0.0)
                        {
                            _39984 = 1.0;
                            break;
                        }
                        float2 _13047 = float2(dot(_12982, _1094[_39960]), dot(_12982, _1103[_39960])) / float2(_39958 * _416._m24.z);
                        float _13054 = _416._m28[_12943].z + (_416._m28[_12943].w / _39958);
                        if (_13054 > 1.0)
                        {
                            _39984 = 1.0;
                            break;
                        }
                        float2 _13072 = _416._m28[_12943].xy + (float2(float(spvSMod(_39960, 3)), float(_39960 / 3)) * _416._m24.xy);
                        float2 _13312 = _416._m22.xy * 0.5;
                        float2 _13317 = _13072 + (float2(0.5 + (0.5 * _13047.x), 0.5 - (0.5 * _13047.y)) * _416._m24.xy);
                        float4 _13330 = float4(_13072 + _13312, (_13072 + _416._m24.xy) - _13312);
                        float _39972;
                        do
                        {
                            int _13356 = int(_416._m22.z);
                            if (_13356 <= 0)
                            {
                                _39972 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_13317, _13330.xy, _13330.zw), _13054).xy, _13054);
                                break;
                            }
                            float2 _13379 = (_13317 / _416._m22.xy) + float2(0.5);
                            float2 _13380 = floor(_13379);
                            float2 _13385 = _13379 - _13380;
                            float2 _13388 = _13380 - float2(0.5);
                            bool _13392 = _13356 == 1;
                            if (_13392)
                            {
                                float2 _13395 = _13385 * 2.0;
                                _13340[0] = float2(3.0) - _13395;
                                _13340[1] = float2(1.0) + _13395;
                                _13341[0] = ((float2(2.0) - _13385) / _13340[0]) - float2(1.0);
                                _13341[1] = (_13385 / _13340[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _13422 = _13385 * 3.0;
                                _13340[0] = float2(4.0) - _13422;
                                _13340[1] = float2(7.0);
                                _13340[2] = float2(1.0) + _13422;
                                _13341[0] = ((float2(3.0) - (_13385 * 2.0)) / _13340[0]) - float2(2.0);
                                _13341[1] = (float2(3.0) + _13385) / _13340[1];
                                _13341[2] = (_13385 / _13340[2]) + float2(2.0);
                            }
                            int _40438 = _13392 ? 2 : 3;
                            int _39962;
                            float _39965;
                            _39965 = 0.0;
                            _39962 = 0;
                            float _39971;
                            for (; _39962 < _40438; _39965 = _39971, _39962++)
                            {
                                _39971 = _39965;
                                for (int _39968 = 0; _39968 < _40438; )
                                {
                                    _39971 += ((_13340[_39968].x * _13340[_39962].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_13388 + float2(_13341[_39968].x, _13341[_39962].y)), _13330.xy, _13330.zw), _13054).xy, _13054));
                                    _39968++;
                                    continue;
                                }
                            }
                            _39972 = _39965 * (_13392 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _39984 = _39972;
                        break;
                    } while(false);
                    _40035 = _12803 * _39984;
                }
                else
                {
                    _40035 = _12803;
                }
                float _6816 = dot(_38019, _12772);
                _6845 = _39093 + (((_38001 * fast::max(_6816, 0.0)) * _40035) + (_40035 * ((powr(fast::max(dot(_38019, fast::normalize(_12772 + _6563)), 0.0), _3009._m1.w) * _3009._m1.z) * step(0.0, _6816))));
            }
            _39091 = _39093;
        }
        else
        {
            _39091 = _39092;
        }
        _39668 = float3(0.0);
        _39090 = _39091;
    }
    else
    {
        float4 _37874;
        if (_6242)
        {
            float4 _37858;
            if (_37189.x > 0.0)
            {
                _37858 = _6642.sample(_2666, _37208, gradient2d(_37227.xy, _37227.zw)) * _37189.x;
            }
            else
            {
                _37858 = float4(0.0);
            }
            float4 _37872;
            if (_37189.y > 0.0)
            {
                _37872 = _37858 + (_6642.sample(_2666, _37252, gradient2d(_37272.xy, _37272.zw)) * _37189.y);
            }
            else
            {
                _37872 = _37858;
            }
            float4 _37873;
            if (_37189.z > 0.0)
            {
                _37873 = _37872 + (_6642.sample(_2666, _37299, gradient2d(_37321.xy, _37321.zw)) * _37189.z);
            }
            else
            {
                _37873 = _37872;
            }
            _37874 = _37873;
        }
        else
        {
            _37874 = _6642.sample(_2666, _6238);
        }
        float _6868 = fast::clamp(_3009._m4.x * _37874.z, 0.0, 1.0);
        float _6875 = fast::clamp(_3009._m4.y * _37874.y, 0.04500000178813934326171875, 1.0);
        float _38073;
        float _38074;
        if (_37891 > 0.0)
        {
            _38074 = mix(_6868, _37950.y, _37891);
            _38073 = mix(_6875, fast::max(_37950.x, 0.04500000178813934326171875), _37891);
        }
        else
        {
            _38074 = _6868;
            _38073 = _6875;
        }
        float3 _39094;
        float3 _39677;
        if (_3935._m1.z > 0.5)
        {
            float2 _13686 = (in.m_5662 - float2(0.5)) * 2.0;
            float _13688 = length(_13686);
            bool _13694 = _13688 > 1.0;
            float2 _38730;
            if (_13694)
            {
                _38730 = _13686 / float2(_13688);
            }
            else
            {
                _38730 = _13686;
            }
            float3 _14193;
            float3 _38731;
            do
            {
                float _14153 = asin(fast::min(length(_38730), 1.0));
                float _14156 = asin(fast::clamp(_3935._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _14160 = fast::min(_14153 / _14156, 1.0);
                float _14164 = 1.0 - (_14160 * _14160);
                float _14176 = precise::atan2(_38730.y, _38730.x + 9.999999717180685365747194737196e-10);
                float _14178 = sin(_14153);
                float _14180 = cos(_14176);
                float _14185 = sin(_14176);
                float _14188 = cos(_14153);
                float3 _14189 = float3(_14178 * _14180, _14178 * _14185, _14188);
                float _14192 = 1.0 + ((0.07999999821186065673828125 * _14164) * _14164);
                _14193 = _14189 * _14192;
                if (_14153 >= _14156)
                {
                    _38731 = _14189;
                    break;
                }
                _38731 = fast::normalize(_14189 + ((float3(_14188 * _14180, _14188 * _14185, -_14178) * (((0.319999992847442626953125 * _14160) * _14164) / _14156)) / float3(_14192)));
                break;
            } while(false);
            float3 _38732;
            if (_13694)
            {
                _38732 = float3(_38731.xy, -_38731.z);
            }
            else
            {
                _38732 = _38731;
            }
            float3 _38735;
            float3 _38736;
            float3 _38737;
            if (dot(in.m_3085.xyz, in.m_3085.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _13730 = fast::normalize(cross(_6574, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _38737 = _6574;
                _38736 = _13730;
                _38735 = cross(_13730, _6574);
            }
            else
            {
                float3 _13736 = fast::normalize(in.m_3085.xyz);
                float3 _13742 = _6574 - (_13736 * _38732.x);
                float _13744 = length(_13742);
                float2 _13752 = _38732.yz / float2(fast::max(length(_38732.yz), 9.9999999747524270787835121154785e-07));
                float3 _38733;
                if (_13744 > 9.9999999747524270787835121154785e-07)
                {
                    _38733 = _13742 / float3(_13744);
                }
                else
                {
                    _38733 = _6574;
                }
                float3 _13766 = cross(_13736, _38733);
                float _13768 = _13752.x;
                float _13772 = _13752.y;
                _38737 = (_38733 * _13772) + (_13766 * _13768);
                _38736 = (_38733 * _13768) - (_13766 * _13772);
                _38735 = _13736;
            }
            float _13798 = 1.08000004291534423828125 - _3935._m6.z;
            bool _13800 = _13688 < 1.0;
            bool _13807;
            if (_13800)
            {
                _13807 = _14193.z > _13798;
            }
            else
            {
                _13807 = _13800;
            }
            float3 _38742;
            float _38746;
            float _38748;
            if (_13807)
            {
                float3 _13812 = refract(-float3(dot(_6563, _38735), dot(_6563, _38736), dot(_6563, _38737)), _38732, 0.7485029697418212890625);
                float _13815 = _13812.z;
                float2 _38741;
                if (_13815 < (-0.001000000047497451305389404296875))
                {
                    _38741 = _14193.xy + (_13812.xy * ((_13798 - _14193.z) / _13815));
                }
                else
                {
                    _38741 = _13686;
                }
                float _13837 = length(_38741);
                float _13838 = smoothstep(_3935._m4.w - 0.0350000001490116119384765625, _3935._m4.w + 0.014999999664723873138427734375, _13837);
                float _14250 = _13837 / _3935._m4.w;
                float _14256 = precise::atan2(_38741.y, _38741.x + 9.999999717180685365747194737196e-10);
                float2 _14261 = float2(cos(_14256), sin(_14256));
                float3 _14268 = float3(_14261 * 26.0, _14250 * 2.2000000476837158203125);
                float3 _14353 = floor(_14268);
                float3 _14356 = _14268 - _14353;
                float3 _14364 = (_14356 * _14356) * (float3(3.0) - (_14356 * 2.0));
                uint3 _14431 = uint3(int3(_14353));
                uint _14444 = (((_14431.x * 1597334677u) ^ (_14431.y * 3812015801u)) ^ (_14431.z * 2798796415u)) * 1597334677u;
                uint3 _14459 = uint3(int3(_14353 + float3(1.0, 0.0, 0.0)));
                uint _14472 = (((_14459.x * 1597334677u) ^ (_14459.y * 3812015801u)) ^ (_14459.z * 2798796415u)) * 1597334677u;
                float _14373 = _14364.x;
                uint3 _14487 = uint3(int3(_14353 + float3(0.0, 1.0, 0.0)));
                uint _14500 = (((_14487.x * 1597334677u) ^ (_14487.y * 3812015801u)) ^ (_14487.z * 2798796415u)) * 1597334677u;
                uint3 _14515 = uint3(int3(_14353 + float3(1.0, 1.0, 0.0)));
                uint _14528 = (((_14515.x * 1597334677u) ^ (_14515.y * 3812015801u)) ^ (_14515.z * 2798796415u)) * 1597334677u;
                float _14389 = _14364.y;
                uint3 _14543 = uint3(int3(_14353 + float3(0.0, 0.0, 1.0)));
                uint _14556 = (((_14543.x * 1597334677u) ^ (_14543.y * 3812015801u)) ^ (_14543.z * 2798796415u)) * 1597334677u;
                uint3 _14571 = uint3(int3(_14353 + float3(1.0, 0.0, 1.0)));
                uint _14584 = (((_14571.x * 1597334677u) ^ (_14571.y * 3812015801u)) ^ (_14571.z * 2798796415u)) * 1597334677u;
                uint3 _14599 = uint3(int3(_14353 + float3(0.0, 1.0, 1.0)));
                uint _14612 = (((_14599.x * 1597334677u) ^ (_14599.y * 3812015801u)) ^ (_14599.z * 2798796415u)) * 1597334677u;
                uint3 _14627 = uint3(int3(_14353 + float3(1.0)));
                uint _14640 = (((_14627.x * 1597334677u) ^ (_14627.y * 3812015801u)) ^ (_14627.z * 2798796415u)) * 1597334677u;
                float3 _14278 = float3(_14261 * 61.0, (_14250 * 4.0) + 7.0);
                float3 _14666 = floor(_14278);
                float3 _14669 = _14278 - _14666;
                float3 _14677 = (_14669 * _14669) * (float3(3.0) - (_14669 * 2.0));
                uint3 _14744 = uint3(int3(_14666));
                uint _14757 = (((_14744.x * 1597334677u) ^ (_14744.y * 3812015801u)) ^ (_14744.z * 2798796415u)) * 1597334677u;
                uint3 _14772 = uint3(int3(_14666 + float3(1.0, 0.0, 0.0)));
                uint _14785 = (((_14772.x * 1597334677u) ^ (_14772.y * 3812015801u)) ^ (_14772.z * 2798796415u)) * 1597334677u;
                float _14686 = _14677.x;
                uint3 _14800 = uint3(int3(_14666 + float3(0.0, 1.0, 0.0)));
                uint _14813 = (((_14800.x * 1597334677u) ^ (_14800.y * 3812015801u)) ^ (_14800.z * 2798796415u)) * 1597334677u;
                uint3 _14828 = uint3(int3(_14666 + float3(1.0, 1.0, 0.0)));
                uint _14841 = (((_14828.x * 1597334677u) ^ (_14828.y * 3812015801u)) ^ (_14828.z * 2798796415u)) * 1597334677u;
                float _14702 = _14677.y;
                uint3 _14856 = uint3(int3(_14666 + float3(0.0, 0.0, 1.0)));
                uint _14869 = (((_14856.x * 1597334677u) ^ (_14856.y * 3812015801u)) ^ (_14856.z * 2798796415u)) * 1597334677u;
                uint3 _14884 = uint3(int3(_14666 + float3(1.0, 0.0, 1.0)));
                uint _14897 = (((_14884.x * 1597334677u) ^ (_14884.y * 3812015801u)) ^ (_14884.z * 2798796415u)) * 1597334677u;
                uint3 _14912 = uint3(int3(_14666 + float3(0.0, 1.0, 1.0)));
                uint _14925 = (((_14912.x * 1597334677u) ^ (_14912.y * 3812015801u)) ^ (_14912.z * 2798796415u)) * 1597334677u;
                uint3 _14940 = uint3(int3(_14666 + float3(1.0)));
                uint _14953 = (((_14940.x * 1597334677u) ^ (_14940.y * 3812015801u)) ^ (_14940.z * 2798796415u)) * 1597334677u;
                float3 _14289 = float3(_14261 * 9.0, (_14250 * 7.0) + 3.0);
                float3 _14979 = floor(_14289);
                float3 _14982 = _14289 - _14979;
                float3 _14990 = (_14982 * _14982) * (float3(3.0) - (_14982 * 2.0));
                uint3 _15057 = uint3(int3(_14979));
                uint _15070 = (((_15057.x * 1597334677u) ^ (_15057.y * 3812015801u)) ^ (_15057.z * 2798796415u)) * 1597334677u;
                uint3 _15085 = uint3(int3(_14979 + float3(1.0, 0.0, 0.0)));
                uint _15098 = (((_15085.x * 1597334677u) ^ (_15085.y * 3812015801u)) ^ (_15085.z * 2798796415u)) * 1597334677u;
                float _14999 = _14990.x;
                uint3 _15113 = uint3(int3(_14979 + float3(0.0, 1.0, 0.0)));
                uint _15126 = (((_15113.x * 1597334677u) ^ (_15113.y * 3812015801u)) ^ (_15113.z * 2798796415u)) * 1597334677u;
                uint3 _15141 = uint3(int3(_14979 + float3(1.0, 1.0, 0.0)));
                uint _15154 = (((_15141.x * 1597334677u) ^ (_15141.y * 3812015801u)) ^ (_15141.z * 2798796415u)) * 1597334677u;
                float _15015 = _14990.y;
                uint3 _15169 = uint3(int3(_14979 + float3(0.0, 0.0, 1.0)));
                uint _15182 = (((_15169.x * 1597334677u) ^ (_15169.y * 3812015801u)) ^ (_15169.z * 2798796415u)) * 1597334677u;
                uint3 _15197 = uint3(int3(_14979 + float3(1.0, 0.0, 1.0)));
                uint _15210 = (((_15197.x * 1597334677u) ^ (_15197.y * 3812015801u)) ^ (_15197.z * 2798796415u)) * 1597334677u;
                uint3 _15225 = uint3(int3(_14979 + float3(0.0, 1.0, 1.0)));
                uint _15238 = (((_15225.x * 1597334677u) ^ (_15225.y * 3812015801u)) ^ (_15225.z * 2798796415u)) * 1597334677u;
                uint3 _15253 = uint3(int3(_14979 + float3(1.0)));
                uint _15266 = (((_15253.x * 1597334677u) ^ (_15253.y * 3812015801u)) ^ (_15253.z * 2798796415u)) * 1597334677u;
                float _14293 = 1.10000002384185791015625 * ((mix(mix(mix(float((_14444 ^ (_14444 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14472 ^ (_14472 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14373), mix(float((_14500 ^ (_14500 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14528 ^ (_14528 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14373), _14389), mix(mix(float((_14556 ^ (_14556 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14584 ^ (_14584 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14373), mix(float((_14612 ^ (_14612 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14640 ^ (_14640 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14373), _14389), _14364.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_14757 ^ (_14757 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14785 ^ (_14785 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14686), mix(float((_14813 ^ (_14813 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14841 ^ (_14841 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14686), _14702), mix(mix(float((_14869 ^ (_14869 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14897 ^ (_14897 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14686), mix(float((_14925 ^ (_14925 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14953 ^ (_14953 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14686), _14702), _14677.z) * 0.3499999940395355224609375));
                float3 _14316 = mix((_3935._m4.xyz * (0.449999988079071044921875 + _14293)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_15070 ^ (_15070 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15098 ^ (_15098 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14999), mix(float((_15126 ^ (_15126 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15154 ^ (_15154 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14999), _15015), mix(mix(float((_15182 ^ (_15182 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15210 ^ (_15210 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14999), mix(float((_15238 ^ (_15238 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15266 ^ (_15266 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14999), _15015), _14990.z))), (_3935._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_14250 - (_3935._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _15296 = _13686 / float2(fast::max(_13688, 9.9999997473787516355514526367188e-05));
                float3 _15304 = float3(_15296 * 6.0, (_13688 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _15365 = floor(_15304);
                float3 _15368 = _15304 - _15365;
                float3 _15376 = (_15368 * _15368) * (float3(3.0) - (_15368 * 2.0));
                uint3 _15443 = uint3(int3(_15365));
                uint _15456 = (((_15443.x * 1597334677u) ^ (_15443.y * 3812015801u)) ^ (_15443.z * 2798796415u)) * 1597334677u;
                uint3 _15471 = uint3(int3(_15365 + float3(1.0, 0.0, 0.0)));
                uint _15484 = (((_15471.x * 1597334677u) ^ (_15471.y * 3812015801u)) ^ (_15471.z * 2798796415u)) * 1597334677u;
                float _15385 = _15376.x;
                uint3 _15499 = uint3(int3(_15365 + float3(0.0, 1.0, 0.0)));
                uint _15512 = (((_15499.x * 1597334677u) ^ (_15499.y * 3812015801u)) ^ (_15499.z * 2798796415u)) * 1597334677u;
                uint3 _15527 = uint3(int3(_15365 + float3(1.0, 1.0, 0.0)));
                uint _15540 = (((_15527.x * 1597334677u) ^ (_15527.y * 3812015801u)) ^ (_15527.z * 2798796415u)) * 1597334677u;
                float _15401 = _15376.y;
                uint3 _15555 = uint3(int3(_15365 + float3(0.0, 0.0, 1.0)));
                uint _15568 = (((_15555.x * 1597334677u) ^ (_15555.y * 3812015801u)) ^ (_15555.z * 2798796415u)) * 1597334677u;
                uint3 _15583 = uint3(int3(_15365 + float3(1.0, 0.0, 1.0)));
                uint _15596 = (((_15583.x * 1597334677u) ^ (_15583.y * 3812015801u)) ^ (_15583.z * 2798796415u)) * 1597334677u;
                uint3 _15611 = uint3(int3(_15365 + float3(0.0, 1.0, 1.0)));
                uint _15624 = (((_15611.x * 1597334677u) ^ (_15611.y * 3812015801u)) ^ (_15611.z * 2798796415u)) * 1597334677u;
                uint3 _15639 = uint3(int3(_15365 + float3(1.0)));
                uint _15652 = (((_15639.x * 1597334677u) ^ (_15639.y * 3812015801u)) ^ (_15639.z * 2798796415u)) * 1597334677u;
                float3 _15313 = float3(_15296 * 15.0, (_13688 * 5.0) + 9.30000019073486328125);
                float3 _15678 = floor(_15313);
                float3 _15681 = _15313 - _15678;
                float3 _15689 = (_15681 * _15681) * (float3(3.0) - (_15681 * 2.0));
                uint3 _15756 = uint3(int3(_15678));
                uint _15769 = (((_15756.x * 1597334677u) ^ (_15756.y * 3812015801u)) ^ (_15756.z * 2798796415u)) * 1597334677u;
                uint3 _15784 = uint3(int3(_15678 + float3(1.0, 0.0, 0.0)));
                uint _15797 = (((_15784.x * 1597334677u) ^ (_15784.y * 3812015801u)) ^ (_15784.z * 2798796415u)) * 1597334677u;
                float _15698 = _15689.x;
                uint3 _15812 = uint3(int3(_15678 + float3(0.0, 1.0, 0.0)));
                uint _15825 = (((_15812.x * 1597334677u) ^ (_15812.y * 3812015801u)) ^ (_15812.z * 2798796415u)) * 1597334677u;
                uint3 _15840 = uint3(int3(_15678 + float3(1.0, 1.0, 0.0)));
                uint _15853 = (((_15840.x * 1597334677u) ^ (_15840.y * 3812015801u)) ^ (_15840.z * 2798796415u)) * 1597334677u;
                float _15714 = _15689.y;
                uint3 _15868 = uint3(int3(_15678 + float3(0.0, 0.0, 1.0)));
                uint _15881 = (((_15868.x * 1597334677u) ^ (_15868.y * 3812015801u)) ^ (_15868.z * 2798796415u)) * 1597334677u;
                uint3 _15896 = uint3(int3(_15678 + float3(1.0, 0.0, 1.0)));
                uint _15909 = (((_15896.x * 1597334677u) ^ (_15896.y * 3812015801u)) ^ (_15896.z * 2798796415u)) * 1597334677u;
                uint3 _15924 = uint3(int3(_15678 + float3(0.0, 1.0, 1.0)));
                uint _15937 = (((_15924.x * 1597334677u) ^ (_15924.y * 3812015801u)) ^ (_15924.z * 2798796415u)) * 1597334677u;
                uint3 _15952 = uint3(int3(_15678 + float3(1.0)));
                uint _15965 = (((_15952.x * 1597334677u) ^ (_15952.y * 3812015801u)) ^ (_15952.z * 2798796415u)) * 1597334677u;
                float _15330 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_15769 ^ (_15769 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15797 ^ (_15797 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15698), mix(float((_15825 ^ (_15825 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15853 ^ (_15853 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15698), _15714), mix(mix(float((_15881 ^ (_15881 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15909 ^ (_15909 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15698), mix(float((_15937 ^ (_15937 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15965 ^ (_15965 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15698), _15714), _15689.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _13688);
                float _15339 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_15456 ^ (_15456 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15484 ^ (_15484 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15385), mix(float((_15512 ^ (_15512 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15540 ^ (_15540 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15385), _15401), mix(mix(float((_15568 ^ (_15568 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15596 ^ (_15596 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15385), mix(float((_15624 ^ (_15624 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15652 ^ (_15652 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15385), _15401), _15376.z)) - 1.0), 24.0) + _15330) * smoothstep(_3935._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _13688);
                _38748 = _13838;
                _38746 = 1.0 - _13838;
                _38742 = mix(mix(float3(0.0040000001899898052215576171875), _14316 * (1.0 - ((_3935._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _14250))), float3(smoothstep(_3935._m5.w - 0.02500000037252902984619140625, _3935._m5.w + 0.02500000037252902984619140625, _14250))), mix(_3935._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _13688))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_15339 * _3935._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3935._m6.x)), float3(_13838));
            }
            else
            {
                float2 _15995 = _13686 / float2(fast::max(_13688, 9.9999997473787516355514526367188e-05));
                float3 _16003 = float3(_15995 * 6.0, (_13688 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16064 = floor(_16003);
                float3 _16067 = _16003 - _16064;
                float3 _16075 = (_16067 * _16067) * (float3(3.0) - (_16067 * 2.0));
                uint3 _16142 = uint3(int3(_16064));
                uint _16155 = (((_16142.x * 1597334677u) ^ (_16142.y * 3812015801u)) ^ (_16142.z * 2798796415u)) * 1597334677u;
                uint3 _16170 = uint3(int3(_16064 + float3(1.0, 0.0, 0.0)));
                uint _16183 = (((_16170.x * 1597334677u) ^ (_16170.y * 3812015801u)) ^ (_16170.z * 2798796415u)) * 1597334677u;
                float _16084 = _16075.x;
                uint3 _16198 = uint3(int3(_16064 + float3(0.0, 1.0, 0.0)));
                uint _16211 = (((_16198.x * 1597334677u) ^ (_16198.y * 3812015801u)) ^ (_16198.z * 2798796415u)) * 1597334677u;
                uint3 _16226 = uint3(int3(_16064 + float3(1.0, 1.0, 0.0)));
                uint _16239 = (((_16226.x * 1597334677u) ^ (_16226.y * 3812015801u)) ^ (_16226.z * 2798796415u)) * 1597334677u;
                float _16100 = _16075.y;
                uint3 _16254 = uint3(int3(_16064 + float3(0.0, 0.0, 1.0)));
                uint _16267 = (((_16254.x * 1597334677u) ^ (_16254.y * 3812015801u)) ^ (_16254.z * 2798796415u)) * 1597334677u;
                uint3 _16282 = uint3(int3(_16064 + float3(1.0, 0.0, 1.0)));
                uint _16295 = (((_16282.x * 1597334677u) ^ (_16282.y * 3812015801u)) ^ (_16282.z * 2798796415u)) * 1597334677u;
                uint3 _16310 = uint3(int3(_16064 + float3(0.0, 1.0, 1.0)));
                uint _16323 = (((_16310.x * 1597334677u) ^ (_16310.y * 3812015801u)) ^ (_16310.z * 2798796415u)) * 1597334677u;
                uint3 _16338 = uint3(int3(_16064 + float3(1.0)));
                uint _16351 = (((_16338.x * 1597334677u) ^ (_16338.y * 3812015801u)) ^ (_16338.z * 2798796415u)) * 1597334677u;
                float3 _16012 = float3(_15995 * 15.0, (_13688 * 5.0) + 9.30000019073486328125);
                float3 _16377 = floor(_16012);
                float3 _16380 = _16012 - _16377;
                float3 _16388 = (_16380 * _16380) * (float3(3.0) - (_16380 * 2.0));
                uint3 _16455 = uint3(int3(_16377));
                uint _16468 = (((_16455.x * 1597334677u) ^ (_16455.y * 3812015801u)) ^ (_16455.z * 2798796415u)) * 1597334677u;
                uint3 _16483 = uint3(int3(_16377 + float3(1.0, 0.0, 0.0)));
                uint _16496 = (((_16483.x * 1597334677u) ^ (_16483.y * 3812015801u)) ^ (_16483.z * 2798796415u)) * 1597334677u;
                float _16397 = _16388.x;
                uint3 _16511 = uint3(int3(_16377 + float3(0.0, 1.0, 0.0)));
                uint _16524 = (((_16511.x * 1597334677u) ^ (_16511.y * 3812015801u)) ^ (_16511.z * 2798796415u)) * 1597334677u;
                uint3 _16539 = uint3(int3(_16377 + float3(1.0, 1.0, 0.0)));
                uint _16552 = (((_16539.x * 1597334677u) ^ (_16539.y * 3812015801u)) ^ (_16539.z * 2798796415u)) * 1597334677u;
                float _16413 = _16388.y;
                uint3 _16567 = uint3(int3(_16377 + float3(0.0, 0.0, 1.0)));
                uint _16580 = (((_16567.x * 1597334677u) ^ (_16567.y * 3812015801u)) ^ (_16567.z * 2798796415u)) * 1597334677u;
                uint3 _16595 = uint3(int3(_16377 + float3(1.0, 0.0, 1.0)));
                uint _16608 = (((_16595.x * 1597334677u) ^ (_16595.y * 3812015801u)) ^ (_16595.z * 2798796415u)) * 1597334677u;
                uint3 _16623 = uint3(int3(_16377 + float3(0.0, 1.0, 1.0)));
                uint _16636 = (((_16623.x * 1597334677u) ^ (_16623.y * 3812015801u)) ^ (_16623.z * 2798796415u)) * 1597334677u;
                uint3 _16651 = uint3(int3(_16377 + float3(1.0)));
                uint _16664 = (((_16651.x * 1597334677u) ^ (_16651.y * 3812015801u)) ^ (_16651.z * 2798796415u)) * 1597334677u;
                float _16029 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_16468 ^ (_16468 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16496 ^ (_16496 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16397), mix(float((_16524 ^ (_16524 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16552 ^ (_16552 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16397), _16413), mix(mix(float((_16580 ^ (_16580 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16608 ^ (_16608 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16397), mix(float((_16636 ^ (_16636 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16664 ^ (_16664 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16397), _16413), _16388.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _13688);
                float _16038 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16155 ^ (_16155 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16183 ^ (_16183 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16084), mix(float((_16211 ^ (_16211 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16239 ^ (_16239 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16084), _16100), mix(mix(float((_16267 ^ (_16267 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16295 ^ (_16295 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16084), mix(float((_16323 ^ (_16323 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16351 ^ (_16351 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16084), _16100), _16075.z)) - 1.0), 24.0) + _16029) * smoothstep(_3935._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _13688);
                _38748 = 1.0;
                _38746 = 0.0;
                _38742 = mix(_3935._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _13688))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16038 * _3935._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3935._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3935._m4.w, _3935._m4.w + 0.070000000298023223876953125, _13688))));
            }
            float _13898 = _13686.y;
            float _13913 = _13694 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_13686.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _13898)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_13898))));
            float _13915 = mix(1.0, _13913, 0.60000002384185791015625);
            float _13918 = dot(_6574, _6556);
            float3 _13952 = mix(_6574, _38737, float3(_38746));
            float3 _13956 = reflect(-_6563, _6574);
            bool _16689 = _416._m29.x > 0.5;
            float3 _38766;
            float3 _38776;
            if (_16689)
            {
                float _16776 = _13952.x;
                float _16781 = _13952.z;
                float _16783 = (_416._m29.z * _16776) - (_416._m29.w * _16781);
                float _16785 = _13952.y;
                float _16796 = (_416._m29.w * _16776) + (_416._m29.z * _16781);
                float _16814 = 1.09254801273345947265625 * _16783;
                spvUnsafeArray<float, 9> _34640 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _16785, 0.48860299587249755859375 * _16796, 0.48860299587249755859375 * _16783, _16814 * _16785, (1.09254801273345947265625 * _16785) * _16796, 0.3153919875621795654296875 * (((3.0 * _16796) * _16796) - 1.0), _16814 * _16796, 0.546274006366729736328125 * ((_16783 * _16783) - (_16785 * _16785)) });
                spvUnsafeArray<float, 9> _16728 = _34640;
                float3 _38751;
                _38751 = float3(0.0);
                for (int _38750 = 0; _38750 < 9; )
                {
                    _38751 += (_2664.read(uint2((int2(496, 256) + int2(_38750, 0))), 0).xyz * _16728[_38750]);
                    _38750++;
                    continue;
                }
                float _16909 = _13956.x;
                float _16914 = _13956.z;
                float2 _16946 = float2((precise::atan2((_416._m29.z * _16909) - (_416._m29.w * _16914), -((_416._m29.w * _16909) + (_416._m29.z * _16914))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_13956.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _16967 = (_16946 * float2(512.0, 256.0)) - float2(0.5);
                float2 _16969 = floor(_16967);
                float2 _16972 = _16967 - _16969;
                int _16975 = int(_16969.x);
                int _16978 = int(_16969.y);
                int _38752;
                if (_16975 < 0)
                {
                    _38752 = _16975 + 512;
                }
                else
                {
                    _38752 = _16975;
                }
                int _38753;
                if (_38752 >= 512)
                {
                    _38753 = _38752 - 512;
                }
                else
                {
                    _38753 = _38752;
                }
                int _16998 = _38753 + 1;
                int _40439 = (_16998 == 512) ? 0 : _16998;
                int _17013 = min((_16978 + 1), 255);
                int _17015 = max(_16978, 0);
                float3 _17068 = float3(_16972.x);
                float2 _17100 = (_16946 * float2(256.0, 128.0)) - float2(0.5);
                float2 _17102 = floor(_17100);
                float2 _17105 = _17100 - _17102;
                int _17108 = int(_17102.x);
                int _17111 = int(_17102.y);
                int _38759;
                if (_17108 < 0)
                {
                    _38759 = _17108 + 256;
                }
                else
                {
                    _38759 = _17108;
                }
                int _38760;
                if (_38759 >= 256)
                {
                    _38760 = _38759 - 256;
                }
                else
                {
                    _38760 = _38759;
                }
                int _17131 = _38760 + 1;
                int _40440 = (_17131 == 256) ? 0 : _17131;
                int _17146 = min((_17111 + 1), 127);
                int _17148 = max(_17111, 0);
                float3 _17201 = float3(_17105.x);
                _38776 = mix(mix(mix(_2664.read(uint2(int2(_38753, _17015)), 0).xyz, _2664.read(uint2(int2(_40439, _17015)), 0).xyz, _17068), mix(_2664.read(uint2(int2(_38753, _17013)), 0).xyz, _2664.read(uint2(int2(_40439, _17013)), 0).xyz, _17068), float3(_16972.y)), mix(mix(_2664.read(uint2((int2(0, 256) + int2(_38760, _17148))), 0).xyz, _2664.read(uint2((int2(0, 256) + int2(_40440, _17148))), 0).xyz, _17201), mix(_2664.read(uint2((int2(0, 256) + int2(_38760, _17146))), 0).xyz, _2664.read(uint2((int2(0, 256) + int2(_40440, _17146))), 0).xyz, _17201), float3(_17105.y)), float3(0.3499999940395355224609375)) * _416._m29.y;
                _38766 = fast::max(_38751, float3(0.0)) * _416._m29.y;
            }
            else
            {
                float3 _17229 = mix(_416._m9.xyz, _416._m8.xyz, float3((_13952.y * 0.5) + 0.5)) * _416._m8.w;
                _38776 = mix(mix(_416._m9.xyz, _416._m8.xyz, float3((_13956.y * 0.5) + 0.5)) * _416._m8.w, _17229, float3(0.070000000298023223876953125));
                _38766 = _17229;
            }
            float3 _38867;
            if (_416._m34.y > 0.5)
            {
                int _17366 = int(_416._m34.y);
                int _17369 = int(_416._m34.x);
                float3 _38774;
                _38774 = _38766;
                float3 _40183;
                for (int _38773 = 0; _38773 < _17366; _38774 = _40183, _38773++)
                {
                    int _17381 = 8 * (_17369 + _38773);
                    float4 _17590 = as_type<float4>(_1414._m0[_17381 + 3]);
                    float4 _17634 = as_type<float4>(_1414._m0[_17381]);
                    float4 _17640 = as_type<float4>(_1414._m0[_17381 + 1]);
                    float4 _17646 = as_type<float4>(_1414._m0[_17381 + 2]);
                    float3 _17608 = _17634.xyz;
                    float _17612 = _17634.w;
                    float3 _17615 = _17640.xyz;
                    float _17619 = _17640.w;
                    float3 _17622 = _17646.xyz;
                    float _17626 = _17646.w;
                    float3 _17628 = float3(dot(_17608, in.m_3700) + _17612, dot(_17615, in.m_3700) + _17619, dot(_17622, in.m_3700) + _17626);
                    float3 _17390 = _17590.xyz;
                    float _17392 = _17590.w;
                    float _39058;
                    do
                    {
                        float3 _17658 = _17390 - abs(_17628);
                        float _17666 = fast::min(_17658.x, fast::min(_17658.y, _17658.z));
                        if (_17666 <= 0.0)
                        {
                            _39058 = 0.0;
                            break;
                        }
                        if (_17392 <= 0.0)
                        {
                            _39058 = 1.0;
                            break;
                        }
                        float _17678 = fast::min(_17666 / _17392, 1.0);
                        _39058 = (_17678 * _17678) * (3.0 - (2.0 * _17678));
                        break;
                    } while(false);
                    if (_39058 <= 0.0)
                    {
                        _40183 = _38774;
                        continue;
                    }
                    float3 _17401 = as_type<float4>(_1414._m0[_17381 + 4]).xyz;
                    float4 _17699 = as_type<float4>(_1414._m0[_17381 + 5]);
                    int _17705 = int(((device uint*)&_1414._m0[_17381 + 6])[0u]);
                    float _17715 = dot(_17608, _13952);
                    float _17721 = dot(_17615, _13952);
                    float _17727 = dot(_17622, _13952);
                    float3 _17728 = float3(_17715, _17721, _17727);
                    float3 _17421 = (in.m_3700 + (_13952 * _17699.x)) + (_6563 * _17699.y);
                    float3 _17440 = fast::clamp((((float3(dot(_17608, _17421) + _17612, dot(_17615, _17421) + _17619, dot(_17622, _17421) + _17626) + _17390) / fast::max(_17390 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _17401) - float3(0.5), float3(0.0), _17401 - float3(1.0));
                    int3 _17442 = int3(_17401);
                    int3 _17449 = min(int3(_17440), max((_17442 - int3(2)), int3(0)));
                    float3 _17453 = _17440 - float3(_17449);
                    float _17808 = 0.48860299587249755859375 * _17721;
                    float _17811 = 0.48860299587249755859375 * _17727;
                    float _17814 = 0.48860299587249755859375 * _17715;
                    float _17819 = 1.09254801273345947265625 * _17715;
                    float _17822 = _17819 * _17721;
                    float _17828 = (1.09254801273345947265625 * _17721) * _17727;
                    float _17836 = 0.3153919875621795654296875 * (((3.0 * _17727) * _17727) - 1.0);
                    float _17842 = _17819 * _17727;
                    float _17856 = 0.546274006366729736328125 * ((_17715 * _17715) - (_17721 * _17721));
                    int3 _17875 = _17442 - int3(1);
                    int3 _17876 = min(_17449, _17875);
                    int _17881 = _17442.x;
                    int _17885 = _17442.y;
                    int _17893 = _17705 + ((_17876.x + (_17881 * (_17876.y + (_17885 * _17876.z)))) * 4);
                    float3 _17896 = float3(1.0) - _17453;
                    float3 _17914 = (((((float3(_17876) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _17924 = dot(_17914 * rsqrt(fast::max(dot(_17914, _17914), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    float _17927 = _17896.x;
                    float _17929 = _17896.y;
                    float _17930 = _17927 * _17929;
                    float _17932 = _17896.z;
                    int _17956 = _17893 + 3;
                    float _17942 = ((_17930 * _17932) * ((0.25 * (_17924 * _17924)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_17956])[1u])).y > 0.5);
                    int _17986 = _17893 + 1;
                    int _17990 = _17893 + 2;
                    float2 _18002 = float2(as_type<half2>(_1414._m0[_17893].y));
                    float2 _18011 = float2(as_type<half2>(_1414._m0[_17986].x));
                    float2 _18020 = float2(as_type<half2>(_1414._m0[_17986].w));
                    float2 _18029 = float2(as_type<half2>(_1414._m0[_17990].z));
                    float3 _18117 = (((((((float3(float2(as_type<half2>(_1414._m0[_17893].x)), _18002.x) * 0.2820949852466583251953125) + (float3(_18002.y, float2(as_type<half2>(_1414._m0[_17893].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_17893].w)), _18011.x) * _17811)) + (float3(_18011.y, float2(as_type<half2>(_1414._m0[_17986].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_17986].z)), _18020.x) * _17822)) + (float3(_18020.y, float2(as_type<half2>(_1414._m0[_17990].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_17990].y)), _18029.x) * _17836)) + (float3(_18029.y, float2(as_type<half2>(_1414._m0[_17990].w))) * _17842);
                    int3 _18145 = min((_17449 + int3(1, 0, 0)), _17875);
                    int _18162 = _17705 + ((_18145.x + (_17881 * (_18145.y + (_17885 * _18145.z)))) * 4);
                    float3 _18183 = (((((float3(_18145) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _18193 = dot(_18183 * rsqrt(fast::max(dot(_18183, _18183), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    float _18196 = _17453.x;
                    float _18199 = _18196 * _17929;
                    int _18225 = _18162 + 3;
                    float _18211 = ((_18199 * _17932) * ((0.25 * (_18193 * _18193)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18225])[1u])).y > 0.5);
                    int _18255 = _18162 + 1;
                    int _18259 = _18162 + 2;
                    float2 _18271 = float2(as_type<half2>(_1414._m0[_18162].y));
                    float2 _18280 = float2(as_type<half2>(_1414._m0[_18255].x));
                    float2 _18289 = float2(as_type<half2>(_1414._m0[_18255].w));
                    float2 _18298 = float2(as_type<half2>(_1414._m0[_18259].z));
                    float3 _18386 = (((((((float3(float2(as_type<half2>(_1414._m0[_18162].x)), _18271.x) * 0.2820949852466583251953125) + (float3(_18271.y, float2(as_type<half2>(_1414._m0[_18162].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_18162].w)), _18280.x) * _17811)) + (float3(_18280.y, float2(as_type<half2>(_1414._m0[_18255].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_18255].z)), _18289.x) * _17822)) + (float3(_18289.y, float2(as_type<half2>(_1414._m0[_18259].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_18259].y)), _18298.x) * _17836)) + (float3(_18298.y, float2(as_type<half2>(_1414._m0[_18259].w))) * _17842);
                    int3 _18414 = min((_17449 + int3(0, 1, 0)), _17875);
                    int _18431 = _17705 + ((_18414.x + (_17881 * (_18414.y + (_17885 * _18414.z)))) * 4);
                    float3 _18452 = (((((float3(_18414) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _18462 = dot(_18452 * rsqrt(fast::max(dot(_18452, _18452), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    float _18467 = _17453.y;
                    float _18468 = _17927 * _18467;
                    int _18494 = _18431 + 3;
                    float _18480 = ((_18468 * _17932) * ((0.25 * (_18462 * _18462)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18494])[1u])).y > 0.5);
                    int _18524 = _18431 + 1;
                    int _18528 = _18431 + 2;
                    float2 _18540 = float2(as_type<half2>(_1414._m0[_18431].y));
                    float2 _18549 = float2(as_type<half2>(_1414._m0[_18524].x));
                    float2 _18558 = float2(as_type<half2>(_1414._m0[_18524].w));
                    float2 _18567 = float2(as_type<half2>(_1414._m0[_18528].z));
                    float3 _18655 = (((((((float3(float2(as_type<half2>(_1414._m0[_18431].x)), _18540.x) * 0.2820949852466583251953125) + (float3(_18540.y, float2(as_type<half2>(_1414._m0[_18431].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_18431].w)), _18549.x) * _17811)) + (float3(_18549.y, float2(as_type<half2>(_1414._m0[_18524].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_18524].z)), _18558.x) * _17822)) + (float3(_18558.y, float2(as_type<half2>(_1414._m0[_18528].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_18528].y)), _18567.x) * _17836)) + (float3(_18567.y, float2(as_type<half2>(_1414._m0[_18528].w))) * _17842);
                    int3 _18683 = min((_17449 + int3(1, 1, 0)), _17875);
                    int _18700 = _17705 + ((_18683.x + (_17881 * (_18683.y + (_17885 * _18683.z)))) * 4);
                    float3 _18721 = (((((float3(_18683) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _18731 = dot(_18721 * rsqrt(fast::max(dot(_18721, _18721), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    float _18737 = _18196 * _18467;
                    int _18763 = _18700 + 3;
                    float _18749 = ((_18737 * _17932) * ((0.25 * (_18731 * _18731)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18763])[1u])).y > 0.5);
                    int _18793 = _18700 + 1;
                    int _18797 = _18700 + 2;
                    float2 _18809 = float2(as_type<half2>(_1414._m0[_18700].y));
                    float2 _18818 = float2(as_type<half2>(_1414._m0[_18793].x));
                    float2 _18827 = float2(as_type<half2>(_1414._m0[_18793].w));
                    float2 _18836 = float2(as_type<half2>(_1414._m0[_18797].z));
                    float3 _18924 = (((((((float3(float2(as_type<half2>(_1414._m0[_18700].x)), _18809.x) * 0.2820949852466583251953125) + (float3(_18809.y, float2(as_type<half2>(_1414._m0[_18700].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_18700].w)), _18818.x) * _17811)) + (float3(_18818.y, float2(as_type<half2>(_1414._m0[_18793].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_18793].z)), _18827.x) * _17822)) + (float3(_18827.y, float2(as_type<half2>(_1414._m0[_18797].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_18797].y)), _18836.x) * _17836)) + (float3(_18836.y, float2(as_type<half2>(_1414._m0[_18797].w))) * _17842);
                    int3 _18952 = min((_17449 + int3(0, 0, 1)), _17875);
                    int _18969 = _17705 + ((_18952.x + (_17881 * (_18952.y + (_17885 * _18952.z)))) * 4);
                    float3 _18990 = (((((float3(_18952) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _19000 = dot(_18990 * rsqrt(fast::max(dot(_18990, _18990), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    float _19008 = _17453.z;
                    int _19032 = _18969 + 3;
                    float _19018 = ((_17930 * _19008) * ((0.25 * (_19000 * _19000)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19032])[1u])).y > 0.5);
                    int _19062 = _18969 + 1;
                    int _19066 = _18969 + 2;
                    float2 _19078 = float2(as_type<half2>(_1414._m0[_18969].y));
                    float2 _19087 = float2(as_type<half2>(_1414._m0[_19062].x));
                    float2 _19096 = float2(as_type<half2>(_1414._m0[_19062].w));
                    float2 _19105 = float2(as_type<half2>(_1414._m0[_19066].z));
                    float3 _19193 = (((((((float3(float2(as_type<half2>(_1414._m0[_18969].x)), _19078.x) * 0.2820949852466583251953125) + (float3(_19078.y, float2(as_type<half2>(_1414._m0[_18969].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_18969].w)), _19087.x) * _17811)) + (float3(_19087.y, float2(as_type<half2>(_1414._m0[_19062].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_19062].z)), _19096.x) * _17822)) + (float3(_19096.y, float2(as_type<half2>(_1414._m0[_19066].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_19066].y)), _19105.x) * _17836)) + (float3(_19105.y, float2(as_type<half2>(_1414._m0[_19066].w))) * _17842);
                    float4 _17520 = (((float4((_18117 + (float3(float2(as_type<half2>(_1414._m0[_17956].x)), float2(as_type<half2>(_1414._m0[_17956].y)).x) * _17856)) * _17942, _17942) + float4((_18386 + (float3(float2(as_type<half2>(_1414._m0[_18225].x)), float2(as_type<half2>(_1414._m0[_18225].y)).x) * _17856)) * _18211, _18211)) + float4((_18655 + (float3(float2(as_type<half2>(_1414._m0[_18494].x)), float2(as_type<half2>(_1414._m0[_18494].y)).x) * _17856)) * _18480, _18480)) + float4((_18924 + (float3(float2(as_type<half2>(_1414._m0[_18763].x)), float2(as_type<half2>(_1414._m0[_18763].y)).x) * _17856)) * _18749, _18749)) + float4((_19193 + (float3(float2(as_type<half2>(_1414._m0[_19032].x)), float2(as_type<half2>(_1414._m0[_19032].y)).x) * _17856)) * _19018, _19018);
                    int3 _19221 = min((_17449 + int3(1, 0, 1)), _17875);
                    int _19238 = _17705 + ((_19221.x + (_17881 * (_19221.y + (_17885 * _19221.z)))) * 4);
                    float3 _19259 = (((((float3(_19221) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _19269 = dot(_19259 * rsqrt(fast::max(dot(_19259, _19259), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    int _19301 = _19238 + 3;
                    float _19287 = ((_18199 * _19008) * ((0.25 * (_19269 * _19269)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19301])[1u])).y > 0.5);
                    int _19331 = _19238 + 1;
                    int _19335 = _19238 + 2;
                    float2 _19347 = float2(as_type<half2>(_1414._m0[_19238].y));
                    float2 _19356 = float2(as_type<half2>(_1414._m0[_19331].x));
                    float2 _19365 = float2(as_type<half2>(_1414._m0[_19331].w));
                    float2 _19374 = float2(as_type<half2>(_1414._m0[_19335].z));
                    float3 _19462 = (((((((float3(float2(as_type<half2>(_1414._m0[_19238].x)), _19347.x) * 0.2820949852466583251953125) + (float3(_19347.y, float2(as_type<half2>(_1414._m0[_19238].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_19238].w)), _19356.x) * _17811)) + (float3(_19356.y, float2(as_type<half2>(_1414._m0[_19331].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_19331].z)), _19365.x) * _17822)) + (float3(_19365.y, float2(as_type<half2>(_1414._m0[_19335].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_19335].y)), _19374.x) * _17836)) + (float3(_19374.y, float2(as_type<half2>(_1414._m0[_19335].w))) * _17842);
                    int3 _19490 = min((_17449 + int3(0, 1, 1)), _17875);
                    int _19507 = _17705 + ((_19490.x + (_17881 * (_19490.y + (_17885 * _19490.z)))) * 4);
                    float3 _19528 = (((((float3(_19490) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _19538 = dot(_19528 * rsqrt(fast::max(dot(_19528, _19528), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    int _19570 = _19507 + 3;
                    float _19556 = ((_18468 * _19008) * ((0.25 * (_19538 * _19538)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19570])[1u])).y > 0.5);
                    int _19600 = _19507 + 1;
                    int _19604 = _19507 + 2;
                    float2 _19616 = float2(as_type<half2>(_1414._m0[_19507].y));
                    float2 _19625 = float2(as_type<half2>(_1414._m0[_19600].x));
                    float2 _19634 = float2(as_type<half2>(_1414._m0[_19600].w));
                    float2 _19643 = float2(as_type<half2>(_1414._m0[_19604].z));
                    float3 _19731 = (((((((float3(float2(as_type<half2>(_1414._m0[_19507].x)), _19616.x) * 0.2820949852466583251953125) + (float3(_19616.y, float2(as_type<half2>(_1414._m0[_19507].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_19507].w)), _19625.x) * _17811)) + (float3(_19625.y, float2(as_type<half2>(_1414._m0[_19600].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_19600].z)), _19634.x) * _17822)) + (float3(_19634.y, float2(as_type<half2>(_1414._m0[_19604].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_19604].y)), _19643.x) * _17836)) + (float3(_19643.y, float2(as_type<half2>(_1414._m0[_19604].w))) * _17842);
                    int3 _19759 = min((_17449 + int3(1)), _17875);
                    int _19776 = _17705 + ((_19759.x + (_17881 * (_19759.y + (_17885 * _19759.z)))) * 4);
                    float3 _19797 = (((((float3(_19759) + float3(0.5)) / _17401) * _17390) * 2.0) - _17390) - _17628;
                    float _19807 = dot(_19797 * rsqrt(fast::max(dot(_19797, _19797), 1.0000000133514319600180897396058e-10)), _17728) + 1.0;
                    int _19839 = _19776 + 3;
                    float _19825 = ((_18737 * _19008) * ((0.25 * (_19807 * _19807)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19839])[1u])).y > 0.5);
                    int _19869 = _19776 + 1;
                    int _19873 = _19776 + 2;
                    float2 _19885 = float2(as_type<half2>(_1414._m0[_19776].y));
                    float2 _19894 = float2(as_type<half2>(_1414._m0[_19869].x));
                    float2 _19903 = float2(as_type<half2>(_1414._m0[_19869].w));
                    float2 _19912 = float2(as_type<half2>(_1414._m0[_19873].z));
                    float3 _20000 = (((((((float3(float2(as_type<half2>(_1414._m0[_19776].x)), _19885.x) * 0.2820949852466583251953125) + (float3(_19885.y, float2(as_type<half2>(_1414._m0[_19776].z))) * _17808)) + (float3(float2(as_type<half2>(_1414._m0[_19776].w)), _19894.x) * _17811)) + (float3(_19894.y, float2(as_type<half2>(_1414._m0[_19869].y))) * _17814)) + (float3(float2(as_type<half2>(_1414._m0[_19869].z)), _19903.x) * _17822)) + (float3(_19903.y, float2(as_type<half2>(_1414._m0[_19873].x))) * _17828)) + (float3(float2(as_type<half2>(_1414._m0[_19873].y)), _19912.x) * _17836)) + (float3(_19912.y, float2(as_type<half2>(_1414._m0[_19873].w))) * _17842);
                    float4 _17559 = ((_17520 + float4((_19462 + (float3(float2(as_type<half2>(_1414._m0[_19301].x)), float2(as_type<half2>(_1414._m0[_19301].y)).x) * _17856)) * _19287, _19287)) + float4((_19731 + (float3(float2(as_type<half2>(_1414._m0[_19570].x)), float2(as_type<half2>(_1414._m0[_19570].y)).x) * _17856)) * _19556, _19556)) + float4((_20000 + (float3(float2(as_type<half2>(_1414._m0[_19839].x)), float2(as_type<half2>(_1414._m0[_19839].y)).x) * _17856)) * _19825, _19825);
                    float _17563 = _17559.w;
                    float3 _40184;
                    if (_17563 > 9.9999997473787516355514526367188e-06)
                    {
                        _40184 = mix(_38774, (fast::max(_17559.xyz, float3(0.0)) / float3(_17563)) * _17699.z, float3(_39058));
                    }
                    else
                    {
                        _40184 = _38774;
                    }
                    _40183 = _40184;
                }
                _38867 = _38774;
            }
            else
            {
                _38867 = _38766;
            }
            float3 _38888;
            if (_416._m34.x > 0.5)
            {
                int _20048 = int(_416._m34.x);
                float _38779;
                float3 _38845;
                _38845 = float3(0.0);
                _38779 = 0.0;
                float _40188;
                float3 _40189;
                for (int _38778 = 0; _38778 < _20048; _38845 = _40189, _38779 = _40188, _38778++)
                {
                    if (_38779 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _20060 = _38778 * 8;
                    float4 _20175 = as_type<float4>(_1414._m0[_20060]);
                    float4 _20181 = as_type<float4>(_1414._m0[_20060 + 1]);
                    float4 _20187 = as_type<float4>(_1414._m0[_20060 + 2]);
                    float3 _20149 = _20175.xyz;
                    float3 _20156 = _20181.xyz;
                    float3 _20163 = _20187.xyz;
                    float3 _20169 = float3(dot(_20149, in.m_3700) + _20175.w, dot(_20156, in.m_3700) + _20181.w, dot(_20163, in.m_3700) + _20187.w);
                    float4 _20193 = as_type<float4>(_1414._m0[_20060 + 3]);
                    float _20071 = _20193.w;
                    float _38780;
                    do
                    {
                        float3 _20205 = _20193.xyz - abs(_20169);
                        float _20213 = fast::min(_20205.x, fast::min(_20205.y, _20205.z));
                        if (_20213 <= 0.0)
                        {
                            _38780 = 0.0;
                            break;
                        }
                        if (_20071 <= 0.0)
                        {
                            _38780 = 1.0;
                            break;
                        }
                        float _20225 = fast::min(_20213 / _20071, 1.0);
                        _38780 = (_20225 * _20225) * (3.0 - (2.0 * _20225));
                        break;
                    } while(false);
                    if (_38780 <= 0.0)
                    {
                        _40189 = _38845;
                        _40188 = _38779;
                        continue;
                    }
                    float4 _20240 = as_type<float4>(_1414._m0[_20060 + 4]);
                    float4 _20246 = as_type<float4>(_1414._m0[_20060 + 5]);
                    float3 _20269 = float3(dot(_20149, _13956), dot(_20156, _13956), dot(_20163, _13956));
                    float3 _38782;
                    if (_20240.w > 0.5)
                    {
                        float3 _20093 = _20240.xyz;
                        float3 _20299 = -_20093;
                        float3 _20301 = fast::clamp(_20169, _20299, _20093);
                        float3 _20311 = step(float3(9.9999999747524270787835121154785e-07), abs(_20269));
                        float3 _20321 = mix(float3(1000000015047466219876688855040.0), (mix(_20299, _20093, step(float3(0.0), _20269)) - _20301) / mix(float3(9.9999999747524270787835121154785e-07), _20269, _20311), _20311);
                        float3 _20337 = (_20301 + (_20269 * fast::max(fast::min(_20321.x, fast::min(_20321.y, _20321.z)), 0.0))) - _20246.xyz;
                        float3 _38781;
                        if (dot(_20337, _20337) > 9.9999999600419720025001879548654e-13)
                        {
                            _38781 = fast::normalize(_20337);
                        }
                        else
                        {
                            _38781 = _20269;
                        }
                        _38782 = _38781;
                    }
                    else
                    {
                        _38782 = _20269;
                    }
                    int _20354 = int(((device uint*)&_1414._m0[_20060 + 6])[0u]);
                    float2 _20404 = float2((precise::atan2(_38782.x, -_38782.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_38782.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _20451 = (_20404 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _20453 = floor(_20451);
                    float2 _20456 = _20451 - _20453;
                    int _20459 = int(_20453.x);
                    int _20462 = int(_20453.y);
                    int _38783;
                    if (_20459 < 0)
                    {
                        _38783 = _20459 + 256;
                    }
                    else
                    {
                        _38783 = _20459;
                    }
                    int _38784;
                    if (_38783 >= 256)
                    {
                        _38784 = _38783 - 256;
                    }
                    else
                    {
                        _38784 = _38783;
                    }
                    int _20482 = _38784 + 1;
                    int _40441 = (_20482 == 256) ? 0 : _20482;
                    int _20550 = _20354 + (max(_20462, 0) * 256);
                    int _20552 = _20550 + _38784;
                    int _20554 = _20552 >> 1;
                    uint2 _38790;
                    if ((_20552 & 1) == 0)
                    {
                        _38790 = _1414._m0[_20554].xy;
                    }
                    else
                    {
                        _38790 = _1414._m0[_20554].zw;
                    }
                    int _20590 = _20550 + _40441;
                    int _20592 = _20590 >> 1;
                    uint2 _38792;
                    if ((_20590 & 1) == 0)
                    {
                        _38792 = _1414._m0[_20592].xy;
                    }
                    else
                    {
                        _38792 = _1414._m0[_20592].zw;
                    }
                    int _20626 = _20354 + (min((_20462 + 1), 127) * 256);
                    int _20628 = _20626 + _38784;
                    int _20630 = _20628 >> 1;
                    uint2 _38795;
                    if ((_20628 & 1) == 0)
                    {
                        _38795 = _1414._m0[_20630].xy;
                    }
                    else
                    {
                        _38795 = _1414._m0[_20630].zw;
                    }
                    int _20666 = _20626 + _40441;
                    int _20668 = _20666 >> 1;
                    uint2 _38796;
                    if ((_20666 & 1) == 0)
                    {
                        _38796 = _1414._m0[_20668].xy;
                    }
                    else
                    {
                        _38796 = _1414._m0[_20668].zw;
                    }
                    float3 _20528 = float3(_20456.x);
                    int _20731 = _20354 + 32768;
                    float2 _20738 = (_20404 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _20740 = floor(_20738);
                    float2 _20743 = _20738 - _20740;
                    int _20746 = int(_20740.x);
                    int _20749 = int(_20740.y);
                    int _38797;
                    if (_20746 < 0)
                    {
                        _38797 = _20746 + 128;
                    }
                    else
                    {
                        _38797 = _20746;
                    }
                    int _38798;
                    if (_38797 >= 128)
                    {
                        _38798 = _38797 - 128;
                    }
                    else
                    {
                        _38798 = _38797;
                    }
                    int _20769 = _38798 + 1;
                    int _40442 = (_20769 == 128) ? 0 : _20769;
                    int _20837 = _20731 + (max(_20749, 0) * 128);
                    int _20839 = _20837 + _38798;
                    int _20841 = _20839 >> 1;
                    uint2 _38804;
                    if ((_20839 & 1) == 0)
                    {
                        _38804 = _1414._m0[_20841].xy;
                    }
                    else
                    {
                        _38804 = _1414._m0[_20841].zw;
                    }
                    int _20877 = _20837 + _40442;
                    int _20879 = _20877 >> 1;
                    uint2 _38806;
                    if ((_20877 & 1) == 0)
                    {
                        _38806 = _1414._m0[_20879].xy;
                    }
                    else
                    {
                        _38806 = _1414._m0[_20879].zw;
                    }
                    int _20913 = _20731 + (min((_20749 + 1), 63) * 128);
                    int _20915 = _20913 + _38798;
                    int _20917 = _20915 >> 1;
                    uint2 _38809;
                    if ((_20915 & 1) == 0)
                    {
                        _38809 = _1414._m0[_20917].xy;
                    }
                    else
                    {
                        _38809 = _1414._m0[_20917].zw;
                    }
                    int _20953 = _20913 + _40442;
                    int _20955 = _20953 >> 1;
                    uint2 _38810;
                    if ((_20953 & 1) == 0)
                    {
                        _38810 = _1414._m0[_20955].xy;
                    }
                    else
                    {
                        _38810 = _1414._m0[_20955].zw;
                    }
                    float3 _20815 = float3(_20743.x);
                    float3 _20109 = mix(mix(mix(float3(float2(as_type<half2>(_38790.x)), float2(as_type<half2>(_38790.y)).x), float3(float2(as_type<half2>(_38792.x)), float2(as_type<half2>(_38792.y)).x), _20528), mix(float3(float2(as_type<half2>(_38795.x)), float2(as_type<half2>(_38795.y)).x), float3(float2(as_type<half2>(_38796.x)), float2(as_type<half2>(_38796.y)).x), _20528), float3(_20456.y)), mix(mix(float3(float2(as_type<half2>(_38804.x)), float2(as_type<half2>(_38804.y)).x), float3(float2(as_type<half2>(_38806.x)), float2(as_type<half2>(_38806.y)).x), _20815), mix(float3(float2(as_type<half2>(_38809.x)), float2(as_type<half2>(_38809.y)).x), float3(float2(as_type<half2>(_38810.x)), float2(as_type<half2>(_38810.y)).x), _20815), float3(_20743.y)), float3(0.3499999940395355224609375)) * _20246.w;
                    float _20113 = _38780 * (1.0 - _38779);
                    _40189 = _38845 + (_20109 * _20113);
                    _40188 = _38779 + _20113;
                }
                _38888 = _38845 + (_38776 * (1.0 - _38779));
            }
            else
            {
                _38888 = _38776;
            }
            float3 _13968 = (((float3((fast::max((dot(_38737, _6556) * 0.64999997615814208984375) + (_13918 * 0.3499999940395355224609375), 0.0) * _38746) + (fast::max((_13918 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _38748)) * _6605) * _38058) * _13915) + ((_38867 * _38072) * _13913);
            float _13972 = fast::max(dot(_6574, _6563), 9.9999997473787516355514526367188e-05);
            float _13978 = fast::clamp(_13918, 0.0, 1.0);
            float _13991 = fast::clamp(dot(_6574, _6568), 0.0, 1.0);
            float _21004 = ((_13991 * _13991) * (-0.999975979328155517578125)) + 1.0;
            float _21028 = sqrt(((_13972 * _13972) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _14009 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6563, _6568), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _21004) * _21004) * fast::max((_13978 * _21028) + (_13972 * sqrt(((_13978 * _13978) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _13978) * _6605) * _38058) * _13915;
            float3 _38923;
            float3 _38960;
            if (_416._m13.w > 0.5)
            {
                float2 _21073 = fast::clamp(floor(gl_FragCoord.xy * _416._m12.xy), float2(0.0), _416._m13.xy - float2(1.0));
                uint _21101 = uint((((fast::clamp(floor((log2(fast::max(dot(_416._m11.xyz, in.m_3700) + _416._m11.w, 9.9999999747524270787835121154785e-07)) * _416._m12.z) + _416._m12.w), 0.0, _416._m13.z - 1.0) * _416._m13.y) + _21073.y) * _416._m13.x) + _21073.x);
                uint _21103 = _21101 >> uint(2);
                uint _21105 = _21101 & 3u;
                uint _21109 = _3829._m0[_21103][_21105] & 65535u;
                uint _21111 = _3829._m0[_21103][_21105] >> uint(16);
                float3 _38924;
                float3 _38961;
                _38961 = _13968;
                _38924 = _14009;
                for (uint _38920 = _21109; _38920 < (_21109 + _21111); )
                {
                    uint _21117 = _38920 / 3u;
                    uint _21130 = (_3850._m0[_21117 >> uint(2)][_21117 & 3u] >> ((_38920 - (_21117 * 3u)) * 10u)) & 1023u;
                    float3 _21147 = _3693._m0[_21130].xyz - in.m_3700;
                    float _21150 = dot(_21147, _21147);
                    float _21154 = _21150 * _3693._m0[_21130].w;
                    float _21159 = fast::clamp(1.0 - (_21154 * _21154), 0.0, 1.0);
                    float3 _21164 = _21147 * rsqrt(fast::max(_21150, 9.9999999392252902907785028219223e-09));
                    float _21182 = fast::clamp((dot(-_21164, _3735._m0[_21130].xyz) * _3727._m0[_21130].w) + _3735._m0[_21130].w, 0.0, 1.0);
                    float3 _14035 = (_3727._m0[_21130].xyz * ((((_21159 * _21159) * _21182) * _21182) / fast::max(_21150, 9.9999997473787516355514526367188e-05))) * _13915;
                    float _14039 = dot(_6574, _21164);
                    float3 _14070 = fast::normalize(_21164 + _6563);
                    float _14072 = fast::clamp(_14039, 0.0, 1.0);
                    float _14085 = fast::clamp(dot(_6574, _14070), 0.0, 1.0);
                    float _21221 = ((_14085 * _14085) * (-0.999975979328155517578125)) + 1.0;
                    _38961 += (float3((fast::max((dot(_38737, _21164) * 0.64999997615814208984375) + (_14039 * 0.3499999940395355224609375), 0.0) * _38746) + (fast::max((_14039 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _38748)) * _14035);
                    _38924 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6563, _14070), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _21221) * _21221) * fast::max((_14072 * _21028) + (_13972 * sqrt(((_14072 * _14072) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _14072) * _14035);
                    _38920++;
                    continue;
                }
                _38960 = _38961;
                _38923 = _38924;
            }
            else
            {
                _38960 = _13968;
                _38923 = _14009;
            }
            float2 _38921;
            if (_16689)
            {
                _38921 = _2765.sample(_2767, (((float2(_13972, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _38921 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _13972)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _14117 = (float3(0.02500000037252902984619140625) * _38921.x) + float3(_38921.y);
            float3 _14125 = _38923 + ((_14117 * _38888) * mix(1.0, _13913, 0.699999988079071044921875));
            _39677 = _14125;
            _39094 = (((_38742 * _38001) * _38960) * (float3(1.0) - _14117)) + _14125;
        }
        else
        {
            float3 _38075;
            do
            {
                if ((_3935._m3.x <= 0.0) || (_3935._m3.y <= 0.0))
                {
                    _38075 = _38019;
                    break;
                }
                float3 _21831 = dfdx(in.m_3113);
                float3 _21833 = dfdy(in.m_3113);
                float _21840 = fast::max(length(_21831), length(_21833)) * _3935._m3.y;
                float _21843 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _21840);
                if (_21843 <= 0.0)
                {
                    _38075 = _38019;
                    break;
                }
                float3 _21851 = in.m_3113 * _3935._m3.y;
                float3 _21962 = floor(_21851);
                float3 _21965 = _21851 - _21962;
                float3 _21973 = (_21965 * _21965) * (float3(3.0) - (_21965 * 2.0));
                uint3 _22172 = uint3(int3(_21962));
                uint _22185 = (((_22172.x * 1597334677u) ^ (_22172.y * 3812015801u)) ^ (_22172.z * 2798796415u)) * 1597334677u;
                float _22192 = float((_22185 ^ (_22185 >> uint(16))) & 65535u);
                float _22193 = _22192 * 1.525902189314365386962890625e-05;
                uint3 _22200 = uint3(int3(_21962 + float3(1.0, 0.0, 0.0)));
                uint _22213 = (((_22200.x * 1597334677u) ^ (_22200.y * 3812015801u)) ^ (_22200.z * 2798796415u)) * 1597334677u;
                float _22221 = float((_22213 ^ (_22213 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22228 = uint3(int3(_21962 + float3(0.0, 1.0, 0.0)));
                uint _22241 = (((_22228.x * 1597334677u) ^ (_22228.y * 3812015801u)) ^ (_22228.z * 2798796415u)) * 1597334677u;
                float _22249 = float((_22241 ^ (_22241 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22256 = uint3(int3(_21962 + float3(1.0, 1.0, 0.0)));
                uint _22269 = (((_22256.x * 1597334677u) ^ (_22256.y * 3812015801u)) ^ (_22256.z * 2798796415u)) * 1597334677u;
                float _22277 = float((_22269 ^ (_22269 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22284 = uint3(int3(_21962 + float3(0.0, 0.0, 1.0)));
                uint _22297 = (((_22284.x * 1597334677u) ^ (_22284.y * 3812015801u)) ^ (_22284.z * 2798796415u)) * 1597334677u;
                float _22305 = float((_22297 ^ (_22297 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22312 = uint3(int3(_21962 + float3(1.0, 0.0, 1.0)));
                uint _22325 = (((_22312.x * 1597334677u) ^ (_22312.y * 3812015801u)) ^ (_22312.z * 2798796415u)) * 1597334677u;
                float _22333 = float((_22325 ^ (_22325 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22340 = uint3(int3(_21962 + float3(0.0, 1.0, 1.0)));
                uint _22353 = (((_22340.x * 1597334677u) ^ (_22340.y * 3812015801u)) ^ (_22340.z * 2798796415u)) * 1597334677u;
                float _22361 = float((_22353 ^ (_22353 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22368 = uint3(int3(_21962 + float3(1.0)));
                uint _22381 = (((_22368.x * 1597334677u) ^ (_22368.y * 3812015801u)) ^ (_22368.z * 2798796415u)) * 1597334677u;
                float _22005 = _22221 - _22193;
                float _22008 = _22249 - _22193;
                float _22011 = _22305 - _22193;
                float _22014 = _22193 - _22221;
                float _22018 = (_22014 - _22249) + _22277;
                float _22025 = ((_22193 - _22249) - _22305) + _22361;
                float _22032 = (_22014 - _22305) + _22333;
                float _22048 = (((((((_22192 * (-1.525902189314365386962890625e-05)) + _22221) + _22249) - _22277) + _22305) - _22333) - _22361) + (float((_22381 ^ (_22381 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _22052 = _21973.x;
                float _22057 = _21973.y;
                float _22062 = _21973.z;
                float _22068 = _22018 * _22052;
                float _22076 = _22025 * _22057;
                float _22084 = _22032 * _22062;
                float _22095 = (_22048 * _22052) * _22057;
                float _22099 = ((((((_22193 + (_22005 * _22052)) + (_22008 * _22057)) + (_22011 * _22062)) + (_22068 * _22057)) + (_22076 * _22062)) + (_22084 * _22052)) + (_22095 * _22062);
                float _21856 = 1.0 - _22099;
                float3 _21868 = (_21851 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _22422 = floor(_21868);
                float3 _22425 = _21868 - _22422;
                float3 _22433 = (_22425 * _22425) * (float3(3.0) - (_22425 * 2.0));
                uint3 _22632 = uint3(int3(_22422));
                uint _22645 = (((_22632.x * 1597334677u) ^ (_22632.y * 3812015801u)) ^ (_22632.z * 2798796415u)) * 1597334677u;
                float _22652 = float((_22645 ^ (_22645 >> uint(16))) & 65535u);
                float _22653 = _22652 * 1.525902189314365386962890625e-05;
                uint3 _22660 = uint3(int3(_22422 + float3(1.0, 0.0, 0.0)));
                uint _22673 = (((_22660.x * 1597334677u) ^ (_22660.y * 3812015801u)) ^ (_22660.z * 2798796415u)) * 1597334677u;
                float _22681 = float((_22673 ^ (_22673 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22688 = uint3(int3(_22422 + float3(0.0, 1.0, 0.0)));
                uint _22701 = (((_22688.x * 1597334677u) ^ (_22688.y * 3812015801u)) ^ (_22688.z * 2798796415u)) * 1597334677u;
                float _22709 = float((_22701 ^ (_22701 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22716 = uint3(int3(_22422 + float3(1.0, 1.0, 0.0)));
                uint _22729 = (((_22716.x * 1597334677u) ^ (_22716.y * 3812015801u)) ^ (_22716.z * 2798796415u)) * 1597334677u;
                float _22737 = float((_22729 ^ (_22729 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22744 = uint3(int3(_22422 + float3(0.0, 0.0, 1.0)));
                uint _22757 = (((_22744.x * 1597334677u) ^ (_22744.y * 3812015801u)) ^ (_22744.z * 2798796415u)) * 1597334677u;
                float _22765 = float((_22757 ^ (_22757 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22772 = uint3(int3(_22422 + float3(1.0, 0.0, 1.0)));
                uint _22785 = (((_22772.x * 1597334677u) ^ (_22772.y * 3812015801u)) ^ (_22772.z * 2798796415u)) * 1597334677u;
                float _22793 = float((_22785 ^ (_22785 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22800 = uint3(int3(_22422 + float3(0.0, 1.0, 1.0)));
                uint _22813 = (((_22800.x * 1597334677u) ^ (_22800.y * 3812015801u)) ^ (_22800.z * 2798796415u)) * 1597334677u;
                float _22821 = float((_22813 ^ (_22813 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22828 = uint3(int3(_22422 + float3(1.0)));
                uint _22841 = (((_22828.x * 1597334677u) ^ (_22828.y * 3812015801u)) ^ (_22828.z * 2798796415u)) * 1597334677u;
                float _22474 = _22653 - _22681;
                float _22478 = (_22474 - _22709) + _22737;
                float _22485 = ((_22653 - _22709) - _22765) + _22821;
                float _22492 = (_22474 - _22765) + _22793;
                float _22508 = (((((((_22652 * (-1.525902189314365386962890625e-05)) + _22681) + _22709) - _22737) + _22765) - _22793) - _22821) + (float((_22841 ^ (_22841 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _22512 = _22433.x;
                float _22517 = _22433.y;
                float _22522 = _22433.z;
                float3 _21885 = ((float4(_22099, ((_21965 * 6.0) * (float3(1.0) - _21965)) * float3(((_22005 + (_22018 * _22057)) + _22084) + ((_22048 * _22057) * _22062), ((_22008 + (_22025 * _22062)) + _22068) + ((_22048 * _22062) * _22052), ((_22011 + (_22032 * _22052)) + _22076) + _22095)).yzw * (((4.0 * _21856) * _21856) * _21856)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_40414, ((_22425 * 6.0) * (float3(1.0) - _22425)) * float3((((_22681 - _22653) + (_22478 * _22517)) + (_22492 * _22522)) + ((_22508 * _22517) * _22522), (((_22709 - _22653) + (_22485 * _22522)) + (_22478 * _22512)) + ((_22508 * _22522) * _22512), (((_22765 - _22653) + (_22492 * _22512)) + (_22485 * _22517)) + ((_22508 * _22512) * _22517))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _21840 * 2.900000095367431640625)))) * ((0.25 * _3935._m3.x) * _21843);
                float3 _21893 = dfdx(in.m_3700);
                float3 _21895 = dfdy(in.m_3700);
                float3 _21898 = cross(_21895, _38019);
                float _21904 = dot(_21893, _21898);
                float _21906 = abs(_21904);
                if (_21906 < 9.9999996826552253889678874634872e-21)
                {
                    _38075 = _38019;
                    break;
                }
                _38075 = fast::normalize((_38019 * _21906) - (((_21898 * dot(_21885, _21831)) + (cross(_38019, _21893) * dot(_21885, _21833))) * sign(_21904)));
                break;
            } while(false);
            float _21429 = fast::max(dot(_38075, _6563), 9.9999997473787516355514526367188e-05);
            float3 _21437 = mix(float3(0.0280000008642673492431640625), _38001, float3(_38074));
            float3 _21443 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3935._m0.w, float3(0.0), float3(1.0));
            bool _21446 = _3935._m0.w > 0.0;
            bool _21452;
            if (_21446)
            {
                _21452 = _3935._m1.x > 0.0;
            }
            else
            {
                _21452 = _21446;
            }
            bool _21459 = _21452 && (isunordered(_3935._m1.w, 0.5) || _3935._m1.w <= 0.5);
            float _38076;
            if (_21452)
            {
                _38076 = _3935._m1.y;
            }
            else
            {
                _38076 = 0.0;
            }
            bool _21469 = _38076 > 0.0;
            float _38077;
            if (_21459 || _21469)
            {
                _38077 = fast::clamp(length(fwidth(_6574)) / fast::max(length(fwidth(in.m_3700)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _38077 = 0.0;
            }
            float _21483 = fast::max(_38077, 2.0);
            spvUnsafeArray<float3, 2> _4189;
            spvUnsafeArray<float3, 2> _4196;
            spvUnsafeArray<float3, 2> _4202;
            spvUnsafeArray<float3, 2> _4209;
            if (_21459)
            {
                float3 _22862 = (_3935._m0.xyz * (_3935._m1.x * 0.5)) * _38077;
                for (int _38078 = 0; _38078 < 2; )
                {
                    float3 _22872 = _22862 * ((_38078 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _22875 = _22872 * 1.35562622547149658203125;
                    _4189[_38078] = cos(_22875);
                    _4196[_38078] = sin(_22875);
                    float3 _22885 = _22872 * 2.8569700717926025390625;
                    _4202[_38078] = cos(_22885);
                    _4209[_38078] = sin(_22885);
                    _38078++;
                    continue;
                }
            }
            float3 _38084;
            if (_21459)
            {
                _38084 = fast::normalize(mix(_38075, _6574, float3(_21443.x)));
            }
            else
            {
                _38084 = _38075;
            }
            float3 _38086;
            if (_21459)
            {
                _38086 = fast::normalize(mix(_38075, _6574, float3(_21443.y * 0.60000002384185791015625)));
            }
            else
            {
                _38086 = _38075;
            }
            float3 _38088;
            if (_21459)
            {
                _38088 = fast::normalize(mix(_38075, _6574, float3(_21443.z * 0.4000000059604644775390625)));
            }
            else
            {
                _38088 = _38075;
            }
            float _21536 = dot(_38086, _6556);
            float3 _21540 = float3(dot(_38084, _6556), _21536, dot(_38088, _6556));
            float3 _38091;
            if (_21459)
            {
                float3 _22907 = fast::clamp(_21540, float3(-1.0), float3(1.0));
                float3 _22914 = sqrt(fast::max(float3(1.0) - (_22907 * _22907), float3(0.0)));
                float3 _38090;
                _38090 = float3(0.0);
                for (int _38089 = 0; _38089 < 2; )
                {
                    _38090 += ((((fast::max(_22907, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_22907 * _4189[_38089]) - (_22914 * _4196[_38089]), float3(0.0)) + fast::max((_22907 * _4189[_38089]) + (_22914 * _4196[_38089]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_22907 * _4202[_38089]) - (_22914 * _4209[_38089]), float3(0.0)) + fast::max((_22907 * _4202[_38089]) + (_22914 * _4209[_38089]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_38089 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _38089++;
                    continue;
                }
                _38091 = mix(fast::max(_21540, float3(0.0)), _38090, _21443);
            }
            else
            {
                _38091 = float3(fast::max(_21536, 0.0));
            }
            float3 _21557 = (_38091 * _6605) * _38058;
            float3 _38098;
            do
            {
                float _23028 = fast::clamp(dot(_38075, _6556), 0.0, 1.0);
                if (_23028 <= 0.0)
                {
                    _38098 = float3(0.0);
                    break;
                }
                float _23036 = fast::clamp(dot(_38075, _6568), 0.0, 1.0);
                float _23047 = fast::clamp(_38073 * _3935._m2.x, 0.04500000178813934326171875, 1.0);
                float _23050 = _23047 * _23047;
                float _23110 = _23050 * _23050;
                float _23113 = _23036 * _23036;
                float _23117 = (_23113 * (_23110 - 1.0)) + 1.0;
                float _23135 = _21429 * _21429;
                float _23137 = 1.0 - _23110;
                float _23146 = _23028 * _23028;
                float _23058 = (_23110 / ((3.1415927410125732421875 * _23117) * _23117)) * (0.5 / fast::max((_23028 * sqrt((_23135 * _23137) + _23110)) + (_21429 * sqrt((_23146 * _23137) + _23110)), 9.9999997473787516355514526367188e-06));
                float _38097;
                if (_3935._m2.w > 0.5)
                {
                    float _23067 = fast::clamp(_38073 * _3935._m2.y, 0.04500000178813934326171875, 1.0);
                    float _23070 = _23067 * _23067;
                    float _23165 = _23070 * _23070;
                    float _23172 = (_23113 * (_23165 - 1.0)) + 1.0;
                    float _23192 = 1.0 - _23165;
                    _38097 = mix(_23058, (_23165 / ((3.1415927410125732421875 * _23172) * _23172)) * (0.5 / fast::max((_23028 * sqrt((_23135 * _23192) + _23165)) + (_21429 * sqrt((_23146 * _23192) + _23165)), 9.9999997473787516355514526367188e-06)), _3935._m2.z);
                }
                else
                {
                    _38097 = _23058;
                }
                _38098 = (_21437 + ((float3(1.0) - _21437) * powr(1.0 - fast::clamp(dot(_6563, _6568), 0.0, 1.0), 5.0))) * ((_38097 * 3.1415927410125732421875) * _23028);
                break;
            } while(false);
            float3 _21570 = (_38098 * _6605) * _38058;
            bool _21581;
            if (_21469)
            {
                _21581 = dot(_6574, _6556) < 0.3499999940395355224609375;
            }
            else
            {
                _21581 = _21469;
            }
            bool _21587;
            if (_21581)
            {
                _21587 = _416._m4.w > 0.0;
            }
            else
            {
                _21587 = _21581;
            }
            float3 _38365;
            if (_21587)
            {
                float3 _38158;
                if (_6579)
                {
                    float3 _38157;
                    do
                    {
                        int _23241 = int(_416._m21.x);
                        if ((_416._m5.w < 0.5) || (_23241 == 0))
                        {
                            float _23349 = (1200.0 / _21483) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _23356 = (-_23349) * _23349;
                            _38157 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23356 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23356 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23356 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23356 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23356 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23356 * 0.13495276868343353271484375));
                            break;
                        }
                        float _23260 = dot(_416._m20.xyz, in.m_3700) + _416._m20.w;
                        int _38103;
                        _38103 = 0;
                        for (;;)
                        {
                            bool _23266 = _38103 < (_23241 - 1);
                            bool _23274;
                            if (_23266)
                            {
                                _23274 = _23260 > _416._m16[_38103];
                            }
                            else
                            {
                                _23274 = _23266;
                            }
                            if (_23274)
                            {
                                _38103++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_23260 > _416._m16[_38103])
                        {
                            float _23394 = (1200.0 / _21483) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _23401 = (-_23394) * _23394;
                            _38157 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23401 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23401 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23401 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23401 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23401 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23401 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _23444;
                        float3 _23298 = in.m_3700 - (_6574 * fast::max(_416._m18[_38103] * 2.0, 0.0040000001899898052215576171875));
                        float _38116;
                        do
                        {
                            _23444 = _416._m14[_38103];
                            float4 _23450 = _23444 * float4(_23298 + (_6556 * 0.0199999995529651641845703125), 1.0);
                            float _23453 = _23450.x;
                            bool _23454 = _23453 < 0.0;
                            bool _23461;
                            if (!_23454)
                            {
                                _23461 = _23453 > 1.0;
                            }
                            else
                            {
                                _23461 = _23454;
                            }
                            bool _23468;
                            if (!_23461)
                            {
                                _23468 = _23450.y < 0.0;
                            }
                            else
                            {
                                _23468 = _23461;
                            }
                            bool _23475;
                            if (!_23468)
                            {
                                _23475 = _23450.y > 1.0;
                            }
                            else
                            {
                                _23475 = _23468;
                            }
                            if (_23475)
                            {
                                _38116 = 1.0;
                                break;
                            }
                            float2 _23488 = float2(float(_38103 & 1), float(_38103 >> 1)) * _416._m23.xy;
                            float _23495 = fast::min(_23450.z, 1.0) - _416._m19[_38103];
                            float2 _23514 = _416._m22.xy * 0.5;
                            float2 _23519 = _23488 + (_23450.xy * _416._m23.xy);
                            float4 _23532 = float4(_23488 + _23514, (_23488 + _416._m23.xy) - _23514);
                            float _38115;
                            do
                            {
                                int _23558 = int(_416._m22.z);
                                if (_23558 <= 0)
                                {
                                    _38115 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_23519, _23532.xy, _23532.zw), _23495).xy, _23495);
                                    break;
                                }
                                float2 _23581 = (_23519 / _416._m22.xy) + float2(0.5);
                                float2 _23582 = floor(_23581);
                                float2 _23587 = _23581 - _23582;
                                float2 _23590 = _23582 - float2(0.5);
                                bool _23594 = _23558 == 1;
                                spvUnsafeArray<float2, 3> _23542;
                                spvUnsafeArray<float2, 3> _23543;
                                if (_23594)
                                {
                                    float2 _23597 = _23587 * 2.0;
                                    _23542[0] = float2(3.0) - _23597;
                                    _23542[1] = float2(1.0) + _23597;
                                    _23543[0] = ((float2(2.0) - _23587) / _23542[0]) - float2(1.0);
                                    _23543[1] = (_23587 / _23542[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _23624 = _23587 * 3.0;
                                    _23542[0] = float2(4.0) - _23624;
                                    _23542[1] = float2(7.0);
                                    _23542[2] = float2(1.0) + _23624;
                                    _23543[0] = ((float2(3.0) - (_23587 * 2.0)) / _23542[0]) - float2(2.0);
                                    _23543[1] = (float2(3.0) + _23587) / _23542[1];
                                    _23543[2] = (_23587 / _23542[2]) + float2(2.0);
                                }
                                int _40444 = _23594 ? 2 : 3;
                                int _38105;
                                float _38108;
                                _38108 = 0.0;
                                _38105 = 0;
                                float _38114;
                                for (; _38105 < _40444; _38108 = _38114, _38105++)
                                {
                                    _38114 = _38108;
                                    for (int _38111 = 0; _38111 < _40444; )
                                    {
                                        _38114 += ((_23542[_38111].x * _23542[_38105].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_23590 + float2(_23543[_38111].x, _23543[_38105].y)), _23532.xy, _23532.zw), _23495).xy, _23495));
                                        _38111++;
                                        continue;
                                    }
                                }
                                _38115 = _38108 * (_23594 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _38116 = _38115;
                            break;
                        } while(false);
                        if (_38116 <= 0.0)
                        {
                            _38157 = float3(0.0);
                            break;
                        }
                        float3 _38118;
                        float3 _38119;
                        _38119 = float3(1.0);
                        _38118 = float3(0.0);
                        float3 _23332;
                        float3 _23762;
                        spvUnsafeArray<float2, 3> _23874;
                        spvUnsafeArray<float2, 3> _23875;
                        for (int _38117 = 0; _38117 < 4; _38119 = _23762, _38118 = _23332, _38117++)
                        {
                            float _23726 = (_4042[_38117] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _23733 = (-_23726) * _23726;
                            _23762 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23733 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23733 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23733 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23733 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23733 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23733 * 0.13495276868343353271484375));
                            float _38140;
                            do
                            {
                                float4 _23782 = _23444 * float4(_23298 + (_6556 * _4042[_38117]), 1.0);
                                float _23785 = _23782.x;
                                bool _23786 = _23785 < 0.0;
                                bool _23793;
                                if (!_23786)
                                {
                                    _23793 = _23785 > 1.0;
                                }
                                else
                                {
                                    _23793 = _23786;
                                }
                                bool _23800;
                                if (!_23793)
                                {
                                    _23800 = _23782.y < 0.0;
                                }
                                else
                                {
                                    _23800 = _23793;
                                }
                                bool _23807;
                                if (!_23800)
                                {
                                    _23807 = _23782.y > 1.0;
                                }
                                else
                                {
                                    _23807 = _23800;
                                }
                                if (_23807)
                                {
                                    _38140 = 1.0;
                                    break;
                                }
                                float2 _23820 = float2(float(_38103 & 1), float(_38103 >> 1)) * _416._m23.xy;
                                float _23827 = fast::min(_23782.z, 1.0) - _416._m19[_38103];
                                float2 _23846 = _416._m22.xy * 0.5;
                                float2 _23851 = _23820 + (_23782.xy * _416._m23.xy);
                                float4 _23864 = float4(_23820 + _23846, (_23820 + _416._m23.xy) - _23846);
                                float _38139;
                                do
                                {
                                    int _23890 = int(_416._m22.z);
                                    if (_23890 <= 0)
                                    {
                                        _38139 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_23851, _23864.xy, _23864.zw), _23827).xy, _23827);
                                        break;
                                    }
                                    float2 _23913 = (_23851 / _416._m22.xy) + float2(0.5);
                                    float2 _23914 = floor(_23913);
                                    float2 _23919 = _23913 - _23914;
                                    float2 _23922 = _23914 - float2(0.5);
                                    bool _23926 = _23890 == 1;
                                    if (_23926)
                                    {
                                        float2 _23929 = _23919 * 2.0;
                                        _23874[0] = float2(3.0) - _23929;
                                        _23874[1] = float2(1.0) + _23929;
                                        _23875[0] = ((float2(2.0) - _23919) / _23874[0]) - float2(1.0);
                                        _23875[1] = (_23919 / _23874[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _23956 = _23919 * 3.0;
                                        _23874[0] = float2(4.0) - _23956;
                                        _23874[1] = float2(7.0);
                                        _23874[2] = float2(1.0) + _23956;
                                        _23875[0] = ((float2(3.0) - (_23919 * 2.0)) / _23874[0]) - float2(2.0);
                                        _23875[1] = (float2(3.0) + _23919) / _23874[1];
                                        _23875[2] = (_23919 / _23874[2]) + float2(2.0);
                                    }
                                    int _40446 = _23926 ? 2 : 3;
                                    int _38129;
                                    float _38132;
                                    _38132 = 0.0;
                                    _38129 = 0;
                                    float _38138;
                                    for (; _38129 < _40446; _38132 = _38138, _38129++)
                                    {
                                        _38138 = _38132;
                                        for (int _38135 = 0; _38135 < _40446; )
                                        {
                                            _38138 += ((_23874[_38135].x * _23874[_38129].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_23922 + float2(_23875[_38135].x, _23875[_38129].y)), _23864.xy, _23864.zw), _23827).xy, _23827));
                                            _38135++;
                                            continue;
                                        }
                                    }
                                    _38139 = _38132 * (_23926 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _38140 = _38139;
                                break;
                            } while(false);
                            _23332 = _38118 + ((_38119 - _23762) * _38140);
                        }
                        _38157 = _38118;
                        break;
                    } while(false);
                    _38158 = _38157;
                }
                else
                {
                    float _24058 = (1200.0 / _21483) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                    float _24065 = (-_24058) * _24058;
                    _38158 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24065 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24065 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24065 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24065 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24065 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24065 * 0.13495276868343353271484375));
                }
                _38365 = _21557 + ((_38158 * _6605) * ((fast::clamp(0.300000011920928955078125 - dot(_6574, _6556), 0.0, 1.0) * _38076) * 2.0));
            }
            else
            {
                _38365 = _21557;
            }
            float3 _38364;
            float3 _38399;
            if (_416._m13.w > 0.5)
            {
                float2 _24122 = fast::clamp(floor(gl_FragCoord.xy * _416._m12.xy), float2(0.0), _416._m13.xy - float2(1.0));
                uint _24150 = uint((((fast::clamp(floor((log2(fast::max(dot(_416._m11.xyz, in.m_3700) + _416._m11.w, 9.9999999747524270787835121154785e-07)) * _416._m12.z) + _416._m12.w), 0.0, _416._m13.z - 1.0) * _416._m13.y) + _24122.y) * _416._m13.x) + _24122.x);
                uint _24152 = _24150 >> uint(2);
                uint _24154 = _24150 & 3u;
                uint _24158 = _3829._m0[_24152][_24154] & 65535u;
                uint _24160 = _3829._m0[_24152][_24154] >> uint(16);
                float3 _38366;
                float3 _38424;
                _38424 = _21570;
                _38366 = _38365;
                float3 _21691;
                spvUnsafeArray<float2, 3> _24568;
                spvUnsafeArray<float2, 3> _24569;
                spvUnsafeArray<float2, 3> _24781;
                spvUnsafeArray<float2, 3> _24782;
                spvUnsafeArray<float2, 3> _25729;
                spvUnsafeArray<float2, 3> _25730;
                spvUnsafeArray<float2, 3> _25942;
                spvUnsafeArray<float2, 3> _25943;
                spvUnsafeArray<float2, 3> _26486;
                spvUnsafeArray<float2, 3> _26487;
                spvUnsafeArray<float2, 3> _26699;
                spvUnsafeArray<float2, 3> _26700;
                float3 _40133;
                for (uint _38184 = _24158; _38184 < (_24158 + _24160); _38424 = _21691, _38366 = _40133, _38184++)
                {
                    uint _24166 = _38184 / 3u;
                    uint _24179 = (_3850._m0[_24166 >> uint(2)][_24166 & 3u] >> ((_38184 - (_24166 * 3u)) * 10u)) & 1023u;
                    float3 _24196 = _3693._m0[_24179].xyz - in.m_3700;
                    float _24199 = dot(_24196, _24196);
                    float _24203 = _24199 * _3693._m0[_24179].w;
                    float _24208 = fast::clamp(1.0 - (_24203 * _24203), 0.0, 1.0);
                    float3 _24213 = _24196 * rsqrt(fast::max(_24199, 9.9999999392252902907785028219223e-09));
                    float _24231 = fast::clamp((dot(-_24213, _3735._m0[_24179].xyz) * _3727._m0[_24179].w) + _3735._m0[_24179].w, 0.0, 1.0);
                    float3 _24244 = _3727._m0[_24179].xyz * ((((_24208 * _24208) * _24231) * _24231) / fast::max(_24199, 9.9999997473787516355514526367188e-05));
                    float _38478;
                    if (_6579)
                    {
                        float _38477;
                        do
                        {
                            uint _24280 = uint(_416._m21.z);
                            if (_24179 < _24280)
                            {
                                float _24302 = _416._m26[_24179].z * fast::max((_416._m15[_24179] * float4(in.m_3700, 1.0)).w, 0.0);
                                float4 _24326 = _416._m15[_24179] * float4((in.m_3700 + (_6574 * (_24302 * _416._m25.x))) + (_24213 * (_24302 * _416._m25.y)), 1.0);
                                float _24328 = _24326.w;
                                if (_24328 <= 0.0)
                                {
                                    _38477 = 1.0;
                                    break;
                                }
                                float3 _24337 = _24326.xyz / float3(_24328);
                                float _24339 = _24337.x;
                                bool _24340 = _24339 < 0.0;
                                bool _24347;
                                if (!_24340)
                                {
                                    _24347 = _24339 > 1.0;
                                }
                                else
                                {
                                    _24347 = _24340;
                                }
                                bool _24354;
                                if (!_24347)
                                {
                                    _24354 = _24337.y < 0.0;
                                }
                                else
                                {
                                    _24354 = _24347;
                                }
                                bool _24361;
                                if (!_24354)
                                {
                                    _24361 = _24337.y > 1.0;
                                }
                                else
                                {
                                    _24361 = _24354;
                                }
                                bool _24368;
                                if (!_24361)
                                {
                                    _24368 = _24337.z > 1.0;
                                }
                                else
                                {
                                    _24368 = _24361;
                                }
                                if (_24368)
                                {
                                    _38477 = 1.0;
                                    break;
                                }
                                float _24374 = _24337.z;
                                float2 _24540 = _416._m22.xy * 0.5;
                                float2 _24545 = _416._m26[_24179].xy + (_24337.xy * _416._m23.zw);
                                float4 _24558 = float4(_416._m26[_24179].xy + _24540, (_416._m26[_24179].xy + _416._m23.zw) - _24540);
                                float _38476;
                                do
                                {
                                    int _24584 = int(_416._m22.z);
                                    if (_24584 <= 0)
                                    {
                                        float2 _24594 = fast::clamp(_24545, _24558.xy, _24558.zw);
                                        _38476 = spvDepthCast(_436).sample_compare(_436Smplr, float3(_24594, _24374).xy, _24374);
                                        break;
                                    }
                                    float2 _24607 = (_24545 / _416._m22.xy) + float2(0.5);
                                    float2 _24608 = floor(_24607);
                                    float2 _24613 = _24607 - _24608;
                                    float2 _24616 = _24608 - float2(0.5);
                                    bool _24620 = _24584 == 1;
                                    if (_24620)
                                    {
                                        float2 _24623 = _24613 * 2.0;
                                        _24568[0] = float2(3.0) - _24623;
                                        _24568[1] = float2(1.0) + _24623;
                                        _24569[0] = ((float2(2.0) - _24613) / _24568[0]) - float2(1.0);
                                        _24569[1] = (_24613 / _24568[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _24650 = _24613 * 3.0;
                                        _24568[0] = float2(4.0) - _24650;
                                        _24568[1] = float2(7.0);
                                        _24568[2] = float2(1.0) + _24650;
                                        _24569[0] = ((float2(3.0) - (_24613 * 2.0)) / _24568[0]) - float2(2.0);
                                        _24569[1] = (float2(3.0) + _24613) / _24568[1];
                                        _24569[2] = (_24613 / _24568[2]) + float2(2.0);
                                    }
                                    int _40448 = _24620 ? 2 : 3;
                                    int _38466;
                                    float _38469;
                                    _38469 = 0.0;
                                    _38466 = 0;
                                    float _38475;
                                    for (; _38466 < _40448; _38469 = _38475, _38466++)
                                    {
                                        _38475 = _38469;
                                        for (int _38472 = 0; _38472 < _40448; )
                                        {
                                            _38475 += ((_24568[_38472].x * _24568[_38466].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_24616 + float2(_24569[_38472].x, _24569[_38466].y)), _24558.xy, _24558.zw), _24374).xy, _24374));
                                            _38472++;
                                            continue;
                                        }
                                    }
                                    _38476 = _38469 * (_24620 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _38477 = _38476;
                                break;
                            }
                            uint _24384 = _24179 - _24280;
                            if (_24384 >= uint(_416._m21.w))
                            {
                                _38477 = 1.0;
                                break;
                            }
                            float _24405 = _416._m27[_24384].w * length(in.m_3700 - _416._m27[_24384].xyz);
                            float3 _24423 = ((in.m_3700 + (_6574 * (_24405 * _416._m25.x))) + (_24213 * (_24405 * _416._m25.y))) - _416._m27[_24384].xyz;
                            float3 _24425 = abs(_24423);
                            float _24427 = _24425.x;
                            float _24429 = _24425.y;
                            bool _24430 = _24427 >= _24429;
                            bool _24438;
                            if (_24430)
                            {
                                _24438 = _24427 >= _24425.z;
                            }
                            else
                            {
                                _24438 = _24430;
                            }
                            float _38451;
                            int _38453;
                            if (_24438)
                            {
                                _38453 = (_24423.x > 0.0) ? 0 : 1;
                                _38451 = _24427;
                            }
                            else
                            {
                                float _24450 = _24425.z;
                                bool _24451 = _24429 >= _24450;
                                int _38454;
                                if (_24451)
                                {
                                    _38454 = (_24423.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _38454 = (_24423.z > 0.0) ? 4 : 5;
                                }
                                _38453 = _38454;
                                _38451 = _24451 ? _24429 : _24450;
                            }
                            if (_38451 <= 0.0)
                            {
                                _38477 = 1.0;
                                break;
                            }
                            float2 _24488 = float2(dot(_24423, _1094[_38453]), dot(_24423, _1103[_38453])) / float2(_38451 * _416._m24.z);
                            float _24495 = _416._m28[_24384].z + (_416._m28[_24384].w / _38451);
                            if (_24495 > 1.0)
                            {
                                _38477 = 1.0;
                                break;
                            }
                            float2 _24513 = _416._m28[_24384].xy + (float2(float(spvSMod(_38453, 3)), float(_38453 / 3)) * _416._m24.xy);
                            float2 _24753 = _416._m22.xy * 0.5;
                            float2 _24758 = _24513 + (float2(0.5 + (0.5 * _24488.x), 0.5 - (0.5 * _24488.y)) * _416._m24.xy);
                            float4 _24771 = float4(_24513 + _24753, (_24513 + _416._m24.xy) - _24753);
                            float _38465;
                            do
                            {
                                int _24797 = int(_416._m22.z);
                                if (_24797 <= 0)
                                {
                                    _38465 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_24758, _24771.xy, _24771.zw), _24495).xy, _24495);
                                    break;
                                }
                                float2 _24820 = (_24758 / _416._m22.xy) + float2(0.5);
                                float2 _24821 = floor(_24820);
                                float2 _24826 = _24820 - _24821;
                                float2 _24829 = _24821 - float2(0.5);
                                bool _24833 = _24797 == 1;
                                if (_24833)
                                {
                                    float2 _24836 = _24826 * 2.0;
                                    _24781[0] = float2(3.0) - _24836;
                                    _24781[1] = float2(1.0) + _24836;
                                    _24782[0] = ((float2(2.0) - _24826) / _24781[0]) - float2(1.0);
                                    _24782[1] = (_24826 / _24781[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _24863 = _24826 * 3.0;
                                    _24781[0] = float2(4.0) - _24863;
                                    _24781[1] = float2(7.0);
                                    _24781[2] = float2(1.0) + _24863;
                                    _24782[0] = ((float2(3.0) - (_24826 * 2.0)) / _24781[0]) - float2(2.0);
                                    _24782[1] = (float2(3.0) + _24826) / _24781[1];
                                    _24782[2] = (_24826 / _24781[2]) + float2(2.0);
                                }
                                int _40451 = _24833 ? 2 : 3;
                                int _38455;
                                float _38458;
                                _38458 = 0.0;
                                _38455 = 0;
                                float _38464;
                                for (; _38455 < _40451; _38458 = _38464, _38455++)
                                {
                                    _38464 = _38458;
                                    for (int _38461 = 0; _38461 < _40451; )
                                    {
                                        _38464 += ((_24781[_38461].x * _24781[_38455].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_24829 + float2(_24782[_38461].x, _24782[_38455].y)), _24771.xy, _24771.zw), _24495).xy, _24495));
                                        _38461++;
                                        continue;
                                    }
                                }
                                _38465 = _38458 * (_24833 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _38477 = _38465;
                            break;
                        } while(false);
                        _38478 = _38477;
                    }
                    else
                    {
                        _38478 = 1.0;
                    }
                    float _21655 = dot(_38086, _24213);
                    float3 _21659 = float3(dot(_38084, _24213), _21655, dot(_38088, _24213));
                    float3 _38481;
                    if (_21459)
                    {
                        float3 _24967 = fast::clamp(_21659, float3(-1.0), float3(1.0));
                        float3 _24974 = sqrt(fast::max(float3(1.0) - (_24967 * _24967), float3(0.0)));
                        float3 _38480;
                        _38480 = float3(0.0);
                        for (int _38479 = 0; _38479 < 2; )
                        {
                            _38480 += ((((fast::max(_24967, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24967 * _4189[_38479]) - (_24974 * _4196[_38479]), float3(0.0)) + fast::max((_24967 * _4189[_38479]) + (_24974 * _4196[_38479]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24967 * _4202[_38479]) - (_24974 * _4209[_38479]), float3(0.0)) + fast::max((_24967 * _4202[_38479]) + (_24974 * _4209[_38479]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_38479 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _38479++;
                            continue;
                        }
                        _38481 = mix(fast::max(_21659, float3(0.0)), _38480, _21443);
                    }
                    else
                    {
                        _38481 = float3(fast::max(_21655, 0.0));
                    }
                    float3 _21678 = _38366 + ((_38481 * _24244) * _38478);
                    float3 _38521;
                    do
                    {
                        float3 _25084 = fast::normalize(_24213 + _6563);
                        float _25088 = fast::clamp(dot(_38075, _24213), 0.0, 1.0);
                        if (_25088 <= 0.0)
                        {
                            _38521 = float3(0.0);
                            break;
                        }
                        float _25096 = fast::clamp(dot(_38075, _25084), 0.0, 1.0);
                        float _25107 = fast::clamp(_38073 * _3935._m2.x, 0.04500000178813934326171875, 1.0);
                        float _25110 = _25107 * _25107;
                        float _25170 = _25110 * _25110;
                        float _25173 = _25096 * _25096;
                        float _25177 = (_25173 * (_25170 - 1.0)) + 1.0;
                        float _25195 = _21429 * _21429;
                        float _25197 = 1.0 - _25170;
                        float _25206 = _25088 * _25088;
                        float _25118 = (_25170 / ((3.1415927410125732421875 * _25177) * _25177)) * (0.5 / fast::max((_25088 * sqrt((_25195 * _25197) + _25170)) + (_21429 * sqrt((_25206 * _25197) + _25170)), 9.9999997473787516355514526367188e-06));
                        float _38520;
                        if (_3935._m2.w > 0.5)
                        {
                            float _25127 = fast::clamp(_38073 * _3935._m2.y, 0.04500000178813934326171875, 1.0);
                            float _25130 = _25127 * _25127;
                            float _25225 = _25130 * _25130;
                            float _25232 = (_25173 * (_25225 - 1.0)) + 1.0;
                            float _25252 = 1.0 - _25225;
                            _38520 = mix(_25118, (_25225 / ((3.1415927410125732421875 * _25232) * _25232)) * (0.5 / fast::max((_25088 * sqrt((_25195 * _25252) + _25225)) + (_21429 * sqrt((_25206 * _25252) + _25225)), 9.9999997473787516355514526367188e-06)), _3935._m2.z);
                        }
                        else
                        {
                            _38520 = _25118;
                        }
                        _38521 = (_21437 + ((float3(1.0) - _21437) * powr(1.0 - fast::clamp(dot(_6563, _25084), 0.0, 1.0), 5.0))) * ((_38520 * 3.1415927410125732421875) * _25088);
                        break;
                    } while(false);
                    _21691 = _38424 + ((_38521 * _24244) * _38478);
                    bool _21700;
                    if (_21469)
                    {
                        _21700 = dot(_6574, _24213) < 0.3499999940395355224609375;
                    }
                    else
                    {
                        _21700 = _21469;
                    }
                    if (_21700)
                    {
                        float3 _38633;
                        if (_6579)
                        {
                            float3 _38632;
                            do
                            {
                                if (_24179 >= uint(_416._m21.z + _416._m21.w))
                                {
                                    float _25369 = (1200.0 / _21483) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                                    float _25376 = (-_25369) * _25369;
                                    _38632 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25376 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25376 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25376 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25376 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25376 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25376 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _25441;
                                bool _25444;
                                float3 _25314 = in.m_3700 - (_6574 * 0.0040000001899898052215576171875);
                                float3 _25318 = _25314 + (_24213 * 0.0199999995529651641845703125);
                                float _38569;
                                do
                                {
                                    _25441 = uint(_416._m21.z);
                                    _25444 = _24179 < _25441;
                                    if (_25444)
                                    {
                                        float _25463 = _416._m26[_24179].z * fast::max((_416._m15[_24179] * float4(_25318, 1.0)).w, 0.0);
                                        float4 _25487 = _416._m15[_24179] * float4((_25318 + (_6574 * (_25463 * _416._m25.x))) + (_24213 * (_25463 * _416._m25.y)), 1.0);
                                        float _25489 = _25487.w;
                                        if (_25489 <= 0.0)
                                        {
                                            _38569 = 1.0;
                                            break;
                                        }
                                        float3 _25498 = _25487.xyz / float3(_25489);
                                        float _25500 = _25498.x;
                                        bool _25501 = _25500 < 0.0;
                                        bool _25508;
                                        if (!_25501)
                                        {
                                            _25508 = _25500 > 1.0;
                                        }
                                        else
                                        {
                                            _25508 = _25501;
                                        }
                                        bool _25515;
                                        if (!_25508)
                                        {
                                            _25515 = _25498.y < 0.0;
                                        }
                                        else
                                        {
                                            _25515 = _25508;
                                        }
                                        bool _25522;
                                        if (!_25515)
                                        {
                                            _25522 = _25498.y > 1.0;
                                        }
                                        else
                                        {
                                            _25522 = _25515;
                                        }
                                        bool _25529;
                                        if (!_25522)
                                        {
                                            _25529 = _25498.z > 1.0;
                                        }
                                        else
                                        {
                                            _25529 = _25522;
                                        }
                                        if (_25529)
                                        {
                                            _38569 = 1.0;
                                            break;
                                        }
                                        float _25535 = _25498.z;
                                        float2 _25701 = _416._m22.xy * 0.5;
                                        float2 _25706 = _416._m26[_24179].xy + (_25498.xy * _416._m23.zw);
                                        float4 _25719 = float4(_416._m26[_24179].xy + _25701, (_416._m26[_24179].xy + _416._m23.zw) - _25701);
                                        float _38568;
                                        do
                                        {
                                            int _25745 = int(_416._m22.z);
                                            if (_25745 <= 0)
                                            {
                                                _38568 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_25706, _25719.xy, _25719.zw), _25535).xy, _25535);
                                                break;
                                            }
                                            float2 _25768 = (_25706 / _416._m22.xy) + float2(0.5);
                                            float2 _25769 = floor(_25768);
                                            float2 _25774 = _25768 - _25769;
                                            float2 _25777 = _25769 - float2(0.5);
                                            bool _25781 = _25745 == 1;
                                            if (_25781)
                                            {
                                                float2 _25784 = _25774 * 2.0;
                                                _25729[0] = float2(3.0) - _25784;
                                                _25729[1] = float2(1.0) + _25784;
                                                _25730[0] = ((float2(2.0) - _25774) / _25729[0]) - float2(1.0);
                                                _25730[1] = (_25774 / _25729[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _25811 = _25774 * 3.0;
                                                _25729[0] = float2(4.0) - _25811;
                                                _25729[1] = float2(7.0);
                                                _25729[2] = float2(1.0) + _25811;
                                                _25730[0] = ((float2(3.0) - (_25774 * 2.0)) / _25729[0]) - float2(2.0);
                                                _25730[1] = (float2(3.0) + _25774) / _25729[1];
                                                _25730[2] = (_25774 / _25729[2]) + float2(2.0);
                                            }
                                            int _40453 = _25781 ? 2 : 3;
                                            int _38558;
                                            float _38561;
                                            _38561 = 0.0;
                                            _38558 = 0;
                                            float _38567;
                                            for (; _38558 < _40453; _38561 = _38567, _38558++)
                                            {
                                                _38567 = _38561;
                                                for (int _38564 = 0; _38564 < _40453; )
                                                {
                                                    _38567 += ((_25729[_38564].x * _25729[_38558].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_25777 + float2(_25730[_38564].x, _25730[_38558].y)), _25719.xy, _25719.zw), _25535).xy, _25535));
                                                    _38564++;
                                                    continue;
                                                }
                                            }
                                            _38568 = _38561 * (_25781 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _38569 = _38568;
                                        break;
                                    }
                                    uint _25545 = _24179 - _25441;
                                    if (_25545 >= uint(_416._m21.w))
                                    {
                                        _38569 = 1.0;
                                        break;
                                    }
                                    float _25566 = _416._m27[_25545].w * length(_25318 - _416._m27[_25545].xyz);
                                    float3 _25584 = ((_25318 + (_6574 * (_25566 * _416._m25.x))) + (_24213 * (_25566 * _416._m25.y))) - _416._m27[_25545].xyz;
                                    float3 _25586 = abs(_25584);
                                    float _25588 = _25586.x;
                                    float _25590 = _25586.y;
                                    bool _25591 = _25588 >= _25590;
                                    bool _25599;
                                    if (_25591)
                                    {
                                        _25599 = _25588 >= _25586.z;
                                    }
                                    else
                                    {
                                        _25599 = _25591;
                                    }
                                    float _38543;
                                    int _38545;
                                    if (_25599)
                                    {
                                        _38545 = (_25584.x > 0.0) ? 0 : 1;
                                        _38543 = _25588;
                                    }
                                    else
                                    {
                                        float _25611 = _25586.z;
                                        bool _25612 = _25590 >= _25611;
                                        int _38546;
                                        if (_25612)
                                        {
                                            _38546 = (_25584.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38546 = (_25584.z > 0.0) ? 4 : 5;
                                        }
                                        _38545 = _38546;
                                        _38543 = _25612 ? _25590 : _25611;
                                    }
                                    if (_38543 <= 0.0)
                                    {
                                        _38569 = 1.0;
                                        break;
                                    }
                                    float2 _25649 = float2(dot(_25584, _1094[_38545]), dot(_25584, _1103[_38545])) / float2(_38543 * _416._m24.z);
                                    float _25656 = _416._m28[_25545].z + (_416._m28[_25545].w / _38543);
                                    if (_25656 > 1.0)
                                    {
                                        _38569 = 1.0;
                                        break;
                                    }
                                    float2 _25674 = _416._m28[_25545].xy + (float2(float(spvSMod(_38545, 3)), float(_38545 / 3)) * _416._m24.xy);
                                    float2 _25914 = _416._m22.xy * 0.5;
                                    float2 _25919 = _25674 + (float2(0.5 + (0.5 * _25649.x), 0.5 - (0.5 * _25649.y)) * _416._m24.xy);
                                    float4 _25932 = float4(_25674 + _25914, (_25674 + _416._m24.xy) - _25914);
                                    float _38557;
                                    do
                                    {
                                        int _25958 = int(_416._m22.z);
                                        if (_25958 <= 0)
                                        {
                                            _38557 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_25919, _25932.xy, _25932.zw), _25656).xy, _25656);
                                            break;
                                        }
                                        float2 _25981 = (_25919 / _416._m22.xy) + float2(0.5);
                                        float2 _25982 = floor(_25981);
                                        float2 _25987 = _25981 - _25982;
                                        float2 _25990 = _25982 - float2(0.5);
                                        bool _25994 = _25958 == 1;
                                        if (_25994)
                                        {
                                            float2 _25997 = _25987 * 2.0;
                                            _25942[0] = float2(3.0) - _25997;
                                            _25942[1] = float2(1.0) + _25997;
                                            _25943[0] = ((float2(2.0) - _25987) / _25942[0]) - float2(1.0);
                                            _25943[1] = (_25987 / _25942[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26024 = _25987 * 3.0;
                                            _25942[0] = float2(4.0) - _26024;
                                            _25942[1] = float2(7.0);
                                            _25942[2] = float2(1.0) + _26024;
                                            _25943[0] = ((float2(3.0) - (_25987 * 2.0)) / _25942[0]) - float2(2.0);
                                            _25943[1] = (float2(3.0) + _25987) / _25942[1];
                                            _25943[2] = (_25987 / _25942[2]) + float2(2.0);
                                        }
                                        int _40456 = _25994 ? 2 : 3;
                                        int _38547;
                                        float _38550;
                                        _38550 = 0.0;
                                        _38547 = 0;
                                        float _38556;
                                        for (; _38547 < _40456; _38550 = _38556, _38547++)
                                        {
                                            _38556 = _38550;
                                            for (int _38553 = 0; _38553 < _40456; )
                                            {
                                                _38556 += ((_25942[_38553].x * _25942[_38547].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_25990 + float2(_25943[_38553].x, _25943[_38547].y)), _25932.xy, _25932.zw), _25656).xy, _25656));
                                                _38553++;
                                                continue;
                                            }
                                        }
                                        _38557 = _38550 * (_25994 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _38569 = _38557;
                                    break;
                                } while(false);
                                if (_38569 <= 0.0)
                                {
                                    _38632 = float3(0.0);
                                    break;
                                }
                                float3 _38571;
                                float3 _38572;
                                _38572 = float3(1.0);
                                _38571 = float3(0.0);
                                float3 _25352;
                                float3 _26162;
                                for (int _38570 = 0; _38570 < 4; _38572 = _26162, _38571 = _25352, _38570++)
                                {
                                    float _26126 = (_4042[_38570] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                                    float _26133 = (-_26126) * _26126;
                                    _26162 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26133 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26133 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26133 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26133 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26133 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26133 * 0.13495276868343353271484375));
                                    float3 _25345 = _25314 + (_24213 * _4042[_38570]);
                                    float _38599;
                                    do
                                    {
                                        if (_25444)
                                        {
                                            float _26220 = _416._m26[_24179].z * fast::max((_416._m15[_24179] * float4(_25345, 1.0)).w, 0.0);
                                            float4 _26244 = _416._m15[_24179] * float4((_25345 + (_6574 * (_26220 * _416._m25.x))) + (_24213 * (_26220 * _416._m25.y)), 1.0);
                                            float _26246 = _26244.w;
                                            if (_26246 <= 0.0)
                                            {
                                                _38599 = 1.0;
                                                break;
                                            }
                                            float3 _26255 = _26244.xyz / float3(_26246);
                                            float _26257 = _26255.x;
                                            bool _26258 = _26257 < 0.0;
                                            bool _26265;
                                            if (!_26258)
                                            {
                                                _26265 = _26257 > 1.0;
                                            }
                                            else
                                            {
                                                _26265 = _26258;
                                            }
                                            bool _26272;
                                            if (!_26265)
                                            {
                                                _26272 = _26255.y < 0.0;
                                            }
                                            else
                                            {
                                                _26272 = _26265;
                                            }
                                            bool _26279;
                                            if (!_26272)
                                            {
                                                _26279 = _26255.y > 1.0;
                                            }
                                            else
                                            {
                                                _26279 = _26272;
                                            }
                                            bool _26286;
                                            if (!_26279)
                                            {
                                                _26286 = _26255.z > 1.0;
                                            }
                                            else
                                            {
                                                _26286 = _26279;
                                            }
                                            if (_26286)
                                            {
                                                _38599 = 1.0;
                                                break;
                                            }
                                            float _26292 = _26255.z;
                                            float2 _26458 = _416._m22.xy * 0.5;
                                            float2 _26463 = _416._m26[_24179].xy + (_26255.xy * _416._m23.zw);
                                            float4 _26476 = float4(_416._m26[_24179].xy + _26458, (_416._m26[_24179].xy + _416._m23.zw) - _26458);
                                            float _38598;
                                            do
                                            {
                                                int _26502 = int(_416._m22.z);
                                                if (_26502 <= 0)
                                                {
                                                    _38598 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_26463, _26476.xy, _26476.zw), _26292).xy, _26292);
                                                    break;
                                                }
                                                float2 _26525 = (_26463 / _416._m22.xy) + float2(0.5);
                                                float2 _26526 = floor(_26525);
                                                float2 _26531 = _26525 - _26526;
                                                float2 _26534 = _26526 - float2(0.5);
                                                bool _26538 = _26502 == 1;
                                                if (_26538)
                                                {
                                                    float2 _26541 = _26531 * 2.0;
                                                    _26486[0] = float2(3.0) - _26541;
                                                    _26486[1] = float2(1.0) + _26541;
                                                    _26487[0] = ((float2(2.0) - _26531) / _26486[0]) - float2(1.0);
                                                    _26487[1] = (_26531 / _26486[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _26568 = _26531 * 3.0;
                                                    _26486[0] = float2(4.0) - _26568;
                                                    _26486[1] = float2(7.0);
                                                    _26486[2] = float2(1.0) + _26568;
                                                    _26487[0] = ((float2(3.0) - (_26531 * 2.0)) / _26486[0]) - float2(2.0);
                                                    _26487[1] = (float2(3.0) + _26531) / _26486[1];
                                                    _26487[2] = (_26531 / _26486[2]) + float2(2.0);
                                                }
                                                int _40458 = _26538 ? 2 : 3;
                                                int _38588;
                                                float _38591;
                                                _38591 = 0.0;
                                                _38588 = 0;
                                                float _38597;
                                                for (; _38588 < _40458; _38591 = _38597, _38588++)
                                                {
                                                    _38597 = _38591;
                                                    for (int _38594 = 0; _38594 < _40458; )
                                                    {
                                                        _38597 += ((_26486[_38594].x * _26486[_38588].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_26534 + float2(_26487[_38594].x, _26487[_38588].y)), _26476.xy, _26476.zw), _26292).xy, _26292));
                                                        _38594++;
                                                        continue;
                                                    }
                                                }
                                                _38598 = _38591 * (_26538 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _38599 = _38598;
                                            break;
                                        }
                                        uint _26302 = _24179 - _25441;
                                        if (_26302 >= uint(_416._m21.w))
                                        {
                                            _38599 = 1.0;
                                            break;
                                        }
                                        float _26323 = _416._m27[_26302].w * length(_25345 - _416._m27[_26302].xyz);
                                        float3 _26341 = ((_25345 + (_6574 * (_26323 * _416._m25.x))) + (_24213 * (_26323 * _416._m25.y))) - _416._m27[_26302].xyz;
                                        float3 _26343 = abs(_26341);
                                        float _26345 = _26343.x;
                                        float _26347 = _26343.y;
                                        bool _26348 = _26345 >= _26347;
                                        bool _26356;
                                        if (_26348)
                                        {
                                            _26356 = _26345 >= _26343.z;
                                        }
                                        else
                                        {
                                            _26356 = _26348;
                                        }
                                        float _38573;
                                        int _38575;
                                        if (_26356)
                                        {
                                            _38575 = (_26341.x > 0.0) ? 0 : 1;
                                            _38573 = _26345;
                                        }
                                        else
                                        {
                                            float _26368 = _26343.z;
                                            bool _26369 = _26347 >= _26368;
                                            int _38576;
                                            if (_26369)
                                            {
                                                _38576 = (_26341.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _38576 = (_26341.z > 0.0) ? 4 : 5;
                                            }
                                            _38575 = _38576;
                                            _38573 = _26369 ? _26347 : _26368;
                                        }
                                        if (_38573 <= 0.0)
                                        {
                                            _38599 = 1.0;
                                            break;
                                        }
                                        float2 _26406 = float2(dot(_26341, _1094[_38575]), dot(_26341, _1103[_38575])) / float2(_38573 * _416._m24.z);
                                        float _26413 = _416._m28[_26302].z + (_416._m28[_26302].w / _38573);
                                        if (_26413 > 1.0)
                                        {
                                            _38599 = 1.0;
                                            break;
                                        }
                                        float2 _26431 = _416._m28[_26302].xy + (float2(float(spvSMod(_38575, 3)), float(_38575 / 3)) * _416._m24.xy);
                                        float2 _26671 = _416._m22.xy * 0.5;
                                        float2 _26676 = _26431 + (float2(0.5 + (0.5 * _26406.x), 0.5 - (0.5 * _26406.y)) * _416._m24.xy);
                                        float4 _26689 = float4(_26431 + _26671, (_26431 + _416._m24.xy) - _26671);
                                        float _38587;
                                        do
                                        {
                                            int _26715 = int(_416._m22.z);
                                            if (_26715 <= 0)
                                            {
                                                _38587 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_26676, _26689.xy, _26689.zw), _26413).xy, _26413);
                                                break;
                                            }
                                            float2 _26738 = (_26676 / _416._m22.xy) + float2(0.5);
                                            float2 _26739 = floor(_26738);
                                            float2 _26744 = _26738 - _26739;
                                            float2 _26747 = _26739 - float2(0.5);
                                            bool _26751 = _26715 == 1;
                                            if (_26751)
                                            {
                                                float2 _26754 = _26744 * 2.0;
                                                _26699[0] = float2(3.0) - _26754;
                                                _26699[1] = float2(1.0) + _26754;
                                                _26700[0] = ((float2(2.0) - _26744) / _26699[0]) - float2(1.0);
                                                _26700[1] = (_26744 / _26699[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _26781 = _26744 * 3.0;
                                                _26699[0] = float2(4.0) - _26781;
                                                _26699[1] = float2(7.0);
                                                _26699[2] = float2(1.0) + _26781;
                                                _26700[0] = ((float2(3.0) - (_26744 * 2.0)) / _26699[0]) - float2(2.0);
                                                _26700[1] = (float2(3.0) + _26744) / _26699[1];
                                                _26700[2] = (_26744 / _26699[2]) + float2(2.0);
                                            }
                                            int _40461 = _26751 ? 2 : 3;
                                            int _38577;
                                            float _38580;
                                            _38580 = 0.0;
                                            _38577 = 0;
                                            float _38586;
                                            for (; _38577 < _40461; _38580 = _38586, _38577++)
                                            {
                                                _38586 = _38580;
                                                for (int _38583 = 0; _38583 < _40461; )
                                                {
                                                    _38586 += ((_26699[_38583].x * _26699[_38577].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_26747 + float2(_26700[_38583].x, _26700[_38577].y)), _26689.xy, _26689.zw), _26413).xy, _26413));
                                                    _38583++;
                                                    continue;
                                                }
                                            }
                                            _38587 = _38580 * (_26751 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _38599 = _38587;
                                        break;
                                    } while(false);
                                    _25352 = _38571 + ((_38572 - _26162) * _38599);
                                }
                                _38632 = _38571;
                                break;
                            } while(false);
                            _38633 = _38632;
                        }
                        else
                        {
                            float _26883 = (1200.0 / _21483) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _26890 = (-_26883) * _26883;
                            _38633 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26890 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26890 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26890 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26890 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26890 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26890 * 0.13495276868343353271484375));
                        }
                        _40133 = _21678 + ((_38633 * _24244) * ((fast::clamp(0.300000011920928955078125 - dot(_6574, _24213), 0.0, 1.0) * _38076) * 2.0));
                    }
                    else
                    {
                        _40133 = _21678;
                    }
                }
                _38399 = _38424;
                _38364 = _38366;
            }
            else
            {
                _38399 = _21570;
                _38364 = _38365;
            }
            float _21746 = fast::clamp(_38073 * mix(_3935._m2.x, _3935._m2.y, _3935._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _21750 = reflect(-_6563, _38075);
            bool _26936 = _416._m29.x > 0.5;
            float3 _38229;
            float3 _38239;
            if (_26936)
            {
                float _27030 = (_416._m29.z * _38075.x) - (_416._m29.w * _38075.z);
                float _27043 = (_416._m29.w * _38075.x) + (_416._m29.z * _38075.z);
                float _27061 = 1.09254801273345947265625 * _27030;
                spvUnsafeArray<float, 9> _34502 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _38075.y, 0.48860299587249755859375 * _27043, 0.48860299587249755859375 * _27030, _27061 * _38075.y, (1.09254801273345947265625 * _38075.y) * _27043, 0.3153919875621795654296875 * (((3.0 * _27043) * _27043) - 1.0), _27061 * _27043, 0.546274006366729736328125 * ((_27030 * _27030) - (_38075.y * _38075.y)) });
                spvUnsafeArray<float, 9> _26975 = _34502;
                float3 _38214;
                _38214 = float3(0.0);
                for (int _38213 = 0; _38213 < 9; )
                {
                    _38214 += (_2664.read(uint2((int2(496, 256) + int2(_38213, 0))), 0).xyz * _26975[_38213]);
                    _38213++;
                    continue;
                }
                float _27156 = _21750.x;
                float _27161 = _21750.z;
                float2 _27193 = float2((precise::atan2((_416._m29.z * _27156) - (_416._m29.w * _27161), -((_416._m29.w * _27156) + (_416._m29.z * _27161))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_21750.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _27125 = _21746 * 5.0;
                int _27128 = min(int(_27125), 4);
                float2 _27214 = (_27193 * float2(_2721[_27128].zw)) - float2(0.5);
                float2 _27216 = floor(_27214);
                float2 _27219 = _27214 - _27216;
                int _27222 = int(_27216.x);
                int _27225 = int(_27216.y);
                int _38215;
                if (_27222 < 0)
                {
                    _38215 = _27222 + _2721[_27128].z;
                }
                else
                {
                    _38215 = _27222;
                }
                int _38216;
                if (_38215 >= _2721[_27128].z)
                {
                    _38216 = _38215 - _2721[_27128].z;
                }
                else
                {
                    _38216 = _38215;
                }
                int _27245 = _38216 + 1;
                int _40462 = (_27245 == _2721[_27128].z) ? 0 : _27245;
                int _27260 = min((_27225 + 1), (_2721[_27128].w - 1));
                int _27262 = max(_27225, 0);
                float3 _27315 = float3(_27219.x);
                int _27135 = _27128 + 1;
                float2 _27347 = (_27193 * float2(_2721[_27135].zw)) - float2(0.5);
                float2 _27349 = floor(_27347);
                float2 _27352 = _27347 - _27349;
                int _27355 = int(_27349.x);
                int _27358 = int(_27349.y);
                int _38222;
                if (_27355 < 0)
                {
                    _38222 = _27355 + _2721[_27135].z;
                }
                else
                {
                    _38222 = _27355;
                }
                int _38223;
                if (_38222 >= _2721[_27135].z)
                {
                    _38223 = _38222 - _2721[_27135].z;
                }
                else
                {
                    _38223 = _38222;
                }
                int _27378 = _38223 + 1;
                int _40463 = (_27378 == _2721[_27135].z) ? 0 : _27378;
                int _27393 = min((_27358 + 1), (_2721[_27135].w - 1));
                int _27395 = max(_27358, 0);
                float3 _27448 = float3(_27352.x);
                float3 _27150 = mix(mix(mix(_2664.read(uint2((_2721[_27128].xy + int2(_38216, _27262))), 0).xyz, _2664.read(uint2((_2721[_27128].xy + int2(_40462, _27262))), 0).xyz, _27315), mix(_2664.read(uint2((_2721[_27128].xy + int2(_38216, _27260))), 0).xyz, _2664.read(uint2((_2721[_27128].xy + int2(_40462, _27260))), 0).xyz, _27315), float3(_27219.y)), mix(mix(_2664.read(uint2((_2721[_27135].xy + int2(_38223, _27395))), 0).xyz, _2664.read(uint2((_2721[_27135].xy + int2(_40463, _27395))), 0).xyz, _27448), mix(_2664.read(uint2((_2721[_27135].xy + int2(_38223, _27393))), 0).xyz, _2664.read(uint2((_2721[_27135].xy + int2(_40463, _27393))), 0).xyz, _27448), float3(_27352.y)), float3(_27125 - float(_27128))) * _416._m29.y;
                _38239 = _27150;
                _38229 = fast::max(_38214, float3(0.0)) * _416._m29.y;
            }
            else
            {
                float3 _27476 = mix(_416._m9.xyz, _416._m8.xyz, float3((_38075.y * 0.5) + 0.5)) * _416._m8.w;
                _38239 = mix(mix(_416._m9.xyz, _416._m8.xyz, float3((_21750.y * 0.5) + 0.5)) * _416._m8.w, _27476, float3(_21746));
                _38229 = _27476;
            }
            float3 _38330;
            if (_416._m34.y > 0.5)
            {
                int _27613 = int(_416._m34.y);
                int _27616 = int(_416._m34.x);
                float3 _38237;
                _38237 = _38229;
                float3 _40126;
                for (int _38236 = 0; _38236 < _27613; _38237 = _40126, _38236++)
                {
                    int _27628 = 8 * (_27616 + _38236);
                    float4 _27837 = as_type<float4>(_1414._m0[_27628 + 3]);
                    float4 _27881 = as_type<float4>(_1414._m0[_27628]);
                    float4 _27887 = as_type<float4>(_1414._m0[_27628 + 1]);
                    float4 _27893 = as_type<float4>(_1414._m0[_27628 + 2]);
                    float3 _27855 = _27881.xyz;
                    float _27859 = _27881.w;
                    float3 _27862 = _27887.xyz;
                    float _27866 = _27887.w;
                    float3 _27869 = _27893.xyz;
                    float _27873 = _27893.w;
                    float3 _27875 = float3(dot(_27855, in.m_3700) + _27859, dot(_27862, in.m_3700) + _27866, dot(_27869, in.m_3700) + _27873);
                    float3 _27637 = _27837.xyz;
                    float _27639 = _27837.w;
                    float _38446;
                    do
                    {
                        float3 _27905 = _27637 - abs(_27875);
                        float _27913 = fast::min(_27905.x, fast::min(_27905.y, _27905.z));
                        if (_27913 <= 0.0)
                        {
                            _38446 = 0.0;
                            break;
                        }
                        if (_27639 <= 0.0)
                        {
                            _38446 = 1.0;
                            break;
                        }
                        float _27925 = fast::min(_27913 / _27639, 1.0);
                        _38446 = (_27925 * _27925) * (3.0 - (2.0 * _27925));
                        break;
                    } while(false);
                    if (_38446 <= 0.0)
                    {
                        _40126 = _38237;
                        continue;
                    }
                    float3 _27648 = as_type<float4>(_1414._m0[_27628 + 4]).xyz;
                    float4 _27946 = as_type<float4>(_1414._m0[_27628 + 5]);
                    int _27952 = int(((device uint*)&_1414._m0[_27628 + 6])[0u]);
                    float _27962 = dot(_27855, _38075);
                    float _27968 = dot(_27862, _38075);
                    float _27974 = dot(_27869, _38075);
                    float3 _27975 = float3(_27962, _27968, _27974);
                    float3 _27668 = (in.m_3700 + (_38075 * _27946.x)) + (_6563 * _27946.y);
                    float3 _27687 = fast::clamp((((float3(dot(_27855, _27668) + _27859, dot(_27862, _27668) + _27866, dot(_27869, _27668) + _27873) + _27637) / fast::max(_27637 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _27648) - float3(0.5), float3(0.0), _27648 - float3(1.0));
                    int3 _27689 = int3(_27648);
                    int3 _27696 = min(int3(_27687), max((_27689 - int3(2)), int3(0)));
                    float3 _27700 = _27687 - float3(_27696);
                    float _28055 = 0.48860299587249755859375 * _27968;
                    float _28058 = 0.48860299587249755859375 * _27974;
                    float _28061 = 0.48860299587249755859375 * _27962;
                    float _28066 = 1.09254801273345947265625 * _27962;
                    float _28069 = _28066 * _27968;
                    float _28075 = (1.09254801273345947265625 * _27968) * _27974;
                    float _28083 = 0.3153919875621795654296875 * (((3.0 * _27974) * _27974) - 1.0);
                    float _28089 = _28066 * _27974;
                    float _28103 = 0.546274006366729736328125 * ((_27962 * _27962) - (_27968 * _27968));
                    int3 _28122 = _27689 - int3(1);
                    int3 _28123 = min(_27696, _28122);
                    int _28128 = _27689.x;
                    int _28132 = _27689.y;
                    int _28140 = _27952 + ((_28123.x + (_28128 * (_28123.y + (_28132 * _28123.z)))) * 4);
                    float3 _28143 = float3(1.0) - _27700;
                    float3 _28161 = (((((float3(_28123) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _28171 = dot(_28161 * rsqrt(fast::max(dot(_28161, _28161), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    float _28174 = _28143.x;
                    float _28176 = _28143.y;
                    float _28177 = _28174 * _28176;
                    float _28179 = _28143.z;
                    int _28203 = _28140 + 3;
                    float _28189 = ((_28177 * _28179) * ((0.25 * (_28171 * _28171)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28203])[1u])).y > 0.5);
                    int _28233 = _28140 + 1;
                    int _28237 = _28140 + 2;
                    float2 _28249 = float2(as_type<half2>(_1414._m0[_28140].y));
                    float2 _28258 = float2(as_type<half2>(_1414._m0[_28233].x));
                    float2 _28267 = float2(as_type<half2>(_1414._m0[_28233].w));
                    float2 _28276 = float2(as_type<half2>(_1414._m0[_28237].z));
                    float3 _28364 = (((((((float3(float2(as_type<half2>(_1414._m0[_28140].x)), _28249.x) * 0.2820949852466583251953125) + (float3(_28249.y, float2(as_type<half2>(_1414._m0[_28140].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_28140].w)), _28258.x) * _28058)) + (float3(_28258.y, float2(as_type<half2>(_1414._m0[_28233].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_28233].z)), _28267.x) * _28069)) + (float3(_28267.y, float2(as_type<half2>(_1414._m0[_28237].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_28237].y)), _28276.x) * _28083)) + (float3(_28276.y, float2(as_type<half2>(_1414._m0[_28237].w))) * _28089);
                    int3 _28392 = min((_27696 + int3(1, 0, 0)), _28122);
                    int _28409 = _27952 + ((_28392.x + (_28128 * (_28392.y + (_28132 * _28392.z)))) * 4);
                    float3 _28430 = (((((float3(_28392) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _28440 = dot(_28430 * rsqrt(fast::max(dot(_28430, _28430), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    float _28446 = _27700.x * _28176;
                    int _28472 = _28409 + 3;
                    float _28458 = ((_28446 * _28179) * ((0.25 * (_28440 * _28440)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28472])[1u])).y > 0.5);
                    int _28502 = _28409 + 1;
                    int _28506 = _28409 + 2;
                    float2 _28518 = float2(as_type<half2>(_1414._m0[_28409].y));
                    float2 _28527 = float2(as_type<half2>(_1414._m0[_28502].x));
                    float2 _28536 = float2(as_type<half2>(_1414._m0[_28502].w));
                    float2 _28545 = float2(as_type<half2>(_1414._m0[_28506].z));
                    float3 _28633 = (((((((float3(float2(as_type<half2>(_1414._m0[_28409].x)), _28518.x) * 0.2820949852466583251953125) + (float3(_28518.y, float2(as_type<half2>(_1414._m0[_28409].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_28409].w)), _28527.x) * _28058)) + (float3(_28527.y, float2(as_type<half2>(_1414._m0[_28502].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_28502].z)), _28536.x) * _28069)) + (float3(_28536.y, float2(as_type<half2>(_1414._m0[_28506].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_28506].y)), _28545.x) * _28083)) + (float3(_28545.y, float2(as_type<half2>(_1414._m0[_28506].w))) * _28089);
                    int3 _28661 = min((_27696 + int3(0, 1, 0)), _28122);
                    int _28678 = _27952 + ((_28661.x + (_28128 * (_28661.y + (_28132 * _28661.z)))) * 4);
                    float3 _28699 = (((((float3(_28661) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _28709 = dot(_28699 * rsqrt(fast::max(dot(_28699, _28699), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    float _28715 = _28174 * _27700.y;
                    int _28741 = _28678 + 3;
                    float _28727 = ((_28715 * _28179) * ((0.25 * (_28709 * _28709)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28741])[1u])).y > 0.5);
                    int _28771 = _28678 + 1;
                    int _28775 = _28678 + 2;
                    float2 _28787 = float2(as_type<half2>(_1414._m0[_28678].y));
                    float2 _28796 = float2(as_type<half2>(_1414._m0[_28771].x));
                    float2 _28805 = float2(as_type<half2>(_1414._m0[_28771].w));
                    float2 _28814 = float2(as_type<half2>(_1414._m0[_28775].z));
                    float3 _28902 = (((((((float3(float2(as_type<half2>(_1414._m0[_28678].x)), _28787.x) * 0.2820949852466583251953125) + (float3(_28787.y, float2(as_type<half2>(_1414._m0[_28678].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_28678].w)), _28796.x) * _28058)) + (float3(_28796.y, float2(as_type<half2>(_1414._m0[_28771].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_28771].z)), _28805.x) * _28069)) + (float3(_28805.y, float2(as_type<half2>(_1414._m0[_28775].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_28775].y)), _28814.x) * _28083)) + (float3(_28814.y, float2(as_type<half2>(_1414._m0[_28775].w))) * _28089);
                    int3 _28930 = min((_27696 + int3(1, 1, 0)), _28122);
                    int _28947 = _27952 + ((_28930.x + (_28128 * (_28930.y + (_28132 * _28930.z)))) * 4);
                    float3 _28968 = (((((float3(_28930) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _28978 = dot(_28968 * rsqrt(fast::max(dot(_28968, _28968), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    float _28984 = _27700.x * _27700.y;
                    int _29010 = _28947 + 3;
                    float _28996 = ((_28984 * _28179) * ((0.25 * (_28978 * _28978)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29010])[1u])).y > 0.5);
                    int _29040 = _28947 + 1;
                    int _29044 = _28947 + 2;
                    float2 _29056 = float2(as_type<half2>(_1414._m0[_28947].y));
                    float2 _29065 = float2(as_type<half2>(_1414._m0[_29040].x));
                    float2 _29074 = float2(as_type<half2>(_1414._m0[_29040].w));
                    float2 _29083 = float2(as_type<half2>(_1414._m0[_29044].z));
                    float3 _29171 = (((((((float3(float2(as_type<half2>(_1414._m0[_28947].x)), _29056.x) * 0.2820949852466583251953125) + (float3(_29056.y, float2(as_type<half2>(_1414._m0[_28947].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_28947].w)), _29065.x) * _28058)) + (float3(_29065.y, float2(as_type<half2>(_1414._m0[_29040].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_29040].z)), _29074.x) * _28069)) + (float3(_29074.y, float2(as_type<half2>(_1414._m0[_29044].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_29044].y)), _29083.x) * _28083)) + (float3(_29083.y, float2(as_type<half2>(_1414._m0[_29044].w))) * _28089);
                    int3 _29199 = min((_27696 + int3(0, 0, 1)), _28122);
                    int _29216 = _27952 + ((_29199.x + (_28128 * (_29199.y + (_28132 * _29199.z)))) * 4);
                    float3 _29237 = (((((float3(_29199) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _29247 = dot(_29237 * rsqrt(fast::max(dot(_29237, _29237), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    int _29279 = _29216 + 3;
                    float _29265 = ((_28177 * _27700.z) * ((0.25 * (_29247 * _29247)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29279])[1u])).y > 0.5);
                    int _29309 = _29216 + 1;
                    int _29313 = _29216 + 2;
                    float2 _29325 = float2(as_type<half2>(_1414._m0[_29216].y));
                    float2 _29334 = float2(as_type<half2>(_1414._m0[_29309].x));
                    float2 _29343 = float2(as_type<half2>(_1414._m0[_29309].w));
                    float2 _29352 = float2(as_type<half2>(_1414._m0[_29313].z));
                    float3 _29440 = (((((((float3(float2(as_type<half2>(_1414._m0[_29216].x)), _29325.x) * 0.2820949852466583251953125) + (float3(_29325.y, float2(as_type<half2>(_1414._m0[_29216].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_29216].w)), _29334.x) * _28058)) + (float3(_29334.y, float2(as_type<half2>(_1414._m0[_29309].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_29309].z)), _29343.x) * _28069)) + (float3(_29343.y, float2(as_type<half2>(_1414._m0[_29313].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_29313].y)), _29352.x) * _28083)) + (float3(_29352.y, float2(as_type<half2>(_1414._m0[_29313].w))) * _28089);
                    float4 _27767 = (((float4((_28364 + (float3(float2(as_type<half2>(_1414._m0[_28203].x)), float2(as_type<half2>(_1414._m0[_28203].y)).x) * _28103)) * _28189, _28189) + float4((_28633 + (float3(float2(as_type<half2>(_1414._m0[_28472].x)), float2(as_type<half2>(_1414._m0[_28472].y)).x) * _28103)) * _28458, _28458)) + float4((_28902 + (float3(float2(as_type<half2>(_1414._m0[_28741].x)), float2(as_type<half2>(_1414._m0[_28741].y)).x) * _28103)) * _28727, _28727)) + float4((_29171 + (float3(float2(as_type<half2>(_1414._m0[_29010].x)), float2(as_type<half2>(_1414._m0[_29010].y)).x) * _28103)) * _28996, _28996)) + float4((_29440 + (float3(float2(as_type<half2>(_1414._m0[_29279].x)), float2(as_type<half2>(_1414._m0[_29279].y)).x) * _28103)) * _29265, _29265);
                    int3 _29468 = min((_27696 + int3(1, 0, 1)), _28122);
                    int _29485 = _27952 + ((_29468.x + (_28128 * (_29468.y + (_28132 * _29468.z)))) * 4);
                    float3 _29506 = (((((float3(_29468) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _29516 = dot(_29506 * rsqrt(fast::max(dot(_29506, _29506), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    int _29548 = _29485 + 3;
                    float _29534 = ((_28446 * _27700.z) * ((0.25 * (_29516 * _29516)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29548])[1u])).y > 0.5);
                    int _29578 = _29485 + 1;
                    int _29582 = _29485 + 2;
                    float2 _29594 = float2(as_type<half2>(_1414._m0[_29485].y));
                    float2 _29603 = float2(as_type<half2>(_1414._m0[_29578].x));
                    float2 _29612 = float2(as_type<half2>(_1414._m0[_29578].w));
                    float2 _29621 = float2(as_type<half2>(_1414._m0[_29582].z));
                    float3 _29709 = (((((((float3(float2(as_type<half2>(_1414._m0[_29485].x)), _29594.x) * 0.2820949852466583251953125) + (float3(_29594.y, float2(as_type<half2>(_1414._m0[_29485].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_29485].w)), _29603.x) * _28058)) + (float3(_29603.y, float2(as_type<half2>(_1414._m0[_29578].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_29578].z)), _29612.x) * _28069)) + (float3(_29612.y, float2(as_type<half2>(_1414._m0[_29582].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_29582].y)), _29621.x) * _28083)) + (float3(_29621.y, float2(as_type<half2>(_1414._m0[_29582].w))) * _28089);
                    int3 _29737 = min((_27696 + int3(0, 1, 1)), _28122);
                    int _29754 = _27952 + ((_29737.x + (_28128 * (_29737.y + (_28132 * _29737.z)))) * 4);
                    float3 _29775 = (((((float3(_29737) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _29785 = dot(_29775 * rsqrt(fast::max(dot(_29775, _29775), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    int _29817 = _29754 + 3;
                    float _29803 = ((_28715 * _27700.z) * ((0.25 * (_29785 * _29785)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29817])[1u])).y > 0.5);
                    int _29847 = _29754 + 1;
                    int _29851 = _29754 + 2;
                    float2 _29863 = float2(as_type<half2>(_1414._m0[_29754].y));
                    float2 _29872 = float2(as_type<half2>(_1414._m0[_29847].x));
                    float2 _29881 = float2(as_type<half2>(_1414._m0[_29847].w));
                    float2 _29890 = float2(as_type<half2>(_1414._m0[_29851].z));
                    float3 _29978 = (((((((float3(float2(as_type<half2>(_1414._m0[_29754].x)), _29863.x) * 0.2820949852466583251953125) + (float3(_29863.y, float2(as_type<half2>(_1414._m0[_29754].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_29754].w)), _29872.x) * _28058)) + (float3(_29872.y, float2(as_type<half2>(_1414._m0[_29847].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_29847].z)), _29881.x) * _28069)) + (float3(_29881.y, float2(as_type<half2>(_1414._m0[_29851].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_29851].y)), _29890.x) * _28083)) + (float3(_29890.y, float2(as_type<half2>(_1414._m0[_29851].w))) * _28089);
                    int3 _30006 = min((_27696 + int3(1)), _28122);
                    int _30023 = _27952 + ((_30006.x + (_28128 * (_30006.y + (_28132 * _30006.z)))) * 4);
                    float3 _30044 = (((((float3(_30006) + float3(0.5)) / _27648) * _27637) * 2.0) - _27637) - _27875;
                    float _30054 = dot(_30044 * rsqrt(fast::max(dot(_30044, _30044), 1.0000000133514319600180897396058e-10)), _27975) + 1.0;
                    int _30086 = _30023 + 3;
                    float _30072 = ((_28984 * _27700.z) * ((0.25 * (_30054 * _30054)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_30086])[1u])).y > 0.5);
                    int _30116 = _30023 + 1;
                    int _30120 = _30023 + 2;
                    float2 _30132 = float2(as_type<half2>(_1414._m0[_30023].y));
                    float2 _30141 = float2(as_type<half2>(_1414._m0[_30116].x));
                    float2 _30150 = float2(as_type<half2>(_1414._m0[_30116].w));
                    float2 _30159 = float2(as_type<half2>(_1414._m0[_30120].z));
                    float3 _30247 = (((((((float3(float2(as_type<half2>(_1414._m0[_30023].x)), _30132.x) * 0.2820949852466583251953125) + (float3(_30132.y, float2(as_type<half2>(_1414._m0[_30023].z))) * _28055)) + (float3(float2(as_type<half2>(_1414._m0[_30023].w)), _30141.x) * _28058)) + (float3(_30141.y, float2(as_type<half2>(_1414._m0[_30116].y))) * _28061)) + (float3(float2(as_type<half2>(_1414._m0[_30116].z)), _30150.x) * _28069)) + (float3(_30150.y, float2(as_type<half2>(_1414._m0[_30120].x))) * _28075)) + (float3(float2(as_type<half2>(_1414._m0[_30120].y)), _30159.x) * _28083)) + (float3(_30159.y, float2(as_type<half2>(_1414._m0[_30120].w))) * _28089);
                    float4 _27806 = ((_27767 + float4((_29709 + (float3(float2(as_type<half2>(_1414._m0[_29548].x)), float2(as_type<half2>(_1414._m0[_29548].y)).x) * _28103)) * _29534, _29534)) + float4((_29978 + (float3(float2(as_type<half2>(_1414._m0[_29817].x)), float2(as_type<half2>(_1414._m0[_29817].y)).x) * _28103)) * _29803, _29803)) + float4((_30247 + (float3(float2(as_type<half2>(_1414._m0[_30086].x)), float2(as_type<half2>(_1414._m0[_30086].y)).x) * _28103)) * _30072, _30072);
                    float _27810 = _27806.w;
                    float3 _40127;
                    if (_27810 > 9.9999997473787516355514526367188e-06)
                    {
                        _40127 = mix(_38237, (fast::max(_27806.xyz, float3(0.0)) / float3(_27810)) * _27946.z, float3(_38446));
                    }
                    else
                    {
                        _40127 = _38237;
                    }
                    _40126 = _40127;
                }
                _38330 = _38237;
            }
            else
            {
                _38330 = _38229;
            }
            float3 _38351;
            if (_416._m34.x > 0.5)
            {
                int _30295 = int(_416._m34.x);
                float _38242;
                float3 _38308;
                _38308 = float3(0.0);
                _38242 = 0.0;
                float _40131;
                float3 _40132;
                for (int _38241 = 0; _38241 < _30295; _38308 = _40132, _38242 = _40131, _38241++)
                {
                    if (_38242 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _30307 = _38241 * 8;
                    float4 _30422 = as_type<float4>(_1414._m0[_30307]);
                    float4 _30428 = as_type<float4>(_1414._m0[_30307 + 1]);
                    float4 _30434 = as_type<float4>(_1414._m0[_30307 + 2]);
                    float3 _30396 = _30422.xyz;
                    float3 _30403 = _30428.xyz;
                    float3 _30410 = _30434.xyz;
                    float3 _30416 = float3(dot(_30396, in.m_3700) + _30422.w, dot(_30403, in.m_3700) + _30428.w, dot(_30410, in.m_3700) + _30434.w);
                    float4 _30440 = as_type<float4>(_1414._m0[_30307 + 3]);
                    float _30318 = _30440.w;
                    float _38243;
                    do
                    {
                        float3 _30452 = _30440.xyz - abs(_30416);
                        float _30460 = fast::min(_30452.x, fast::min(_30452.y, _30452.z));
                        if (_30460 <= 0.0)
                        {
                            _38243 = 0.0;
                            break;
                        }
                        if (_30318 <= 0.0)
                        {
                            _38243 = 1.0;
                            break;
                        }
                        float _30472 = fast::min(_30460 / _30318, 1.0);
                        _38243 = (_30472 * _30472) * (3.0 - (2.0 * _30472));
                        break;
                    } while(false);
                    if (_38243 <= 0.0)
                    {
                        _40132 = _38308;
                        _40131 = _38242;
                        continue;
                    }
                    float4 _30487 = as_type<float4>(_1414._m0[_30307 + 4]);
                    float4 _30493 = as_type<float4>(_1414._m0[_30307 + 5]);
                    float3 _30516 = float3(dot(_30396, _21750), dot(_30403, _21750), dot(_30410, _21750));
                    float3 _38245;
                    if (_30487.w > 0.5)
                    {
                        float3 _30340 = _30487.xyz;
                        float3 _30546 = -_30340;
                        float3 _30548 = fast::clamp(_30416, _30546, _30340);
                        float3 _30558 = step(float3(9.9999999747524270787835121154785e-07), abs(_30516));
                        float3 _30568 = mix(float3(1000000015047466219876688855040.0), (mix(_30546, _30340, step(float3(0.0), _30516)) - _30548) / mix(float3(9.9999999747524270787835121154785e-07), _30516, _30558), _30558);
                        float3 _30584 = (_30548 + (_30516 * fast::max(fast::min(_30568.x, fast::min(_30568.y, _30568.z)), 0.0))) - _30493.xyz;
                        float3 _38244;
                        if (dot(_30584, _30584) > 9.9999999600419720025001879548654e-13)
                        {
                            _38244 = fast::normalize(_30584);
                        }
                        else
                        {
                            _38244 = _30516;
                        }
                        _38245 = _38244;
                    }
                    else
                    {
                        _38245 = _30516;
                    }
                    int _30601 = int(((device uint*)&_1414._m0[_30307 + 6])[0u]);
                    float2 _30651 = float2((precise::atan2(_38245.x, -_38245.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_38245.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _30617 = _21746 * 5.0;
                    int _30620 = min(int(_30617), 4);
                    int _30691 = _30601 + _1486[_30620].x;
                    float2 _30698 = (_30651 * float2(_1486[_30620].yz)) - float2(0.5);
                    float2 _30700 = floor(_30698);
                    float2 _30703 = _30698 - _30700;
                    int _30706 = int(_30700.x);
                    int _30709 = int(_30700.y);
                    int _38246;
                    if (_30706 < 0)
                    {
                        _38246 = _30706 + _1486[_30620].y;
                    }
                    else
                    {
                        _38246 = _30706;
                    }
                    int _38247;
                    if (_38246 >= _1486[_30620].y)
                    {
                        _38247 = _38246 - _1486[_30620].y;
                    }
                    else
                    {
                        _38247 = _38246;
                    }
                    int _30729 = _38247 + 1;
                    int _40464 = (_30729 == _1486[_30620].y) ? 0 : _30729;
                    int _30797 = _30691 + (max(_30709, 0) * _1486[_30620].y);
                    int _30799 = _30797 + _38247;
                    int _30801 = _30799 >> 1;
                    uint2 _38253;
                    if ((_30799 & 1) == 0)
                    {
                        _38253 = _1414._m0[_30801].xy;
                    }
                    else
                    {
                        _38253 = _1414._m0[_30801].zw;
                    }
                    int _30837 = _30797 + _40464;
                    int _30839 = _30837 >> 1;
                    uint2 _38255;
                    if ((_30837 & 1) == 0)
                    {
                        _38255 = _1414._m0[_30839].xy;
                    }
                    else
                    {
                        _38255 = _1414._m0[_30839].zw;
                    }
                    int _30873 = _30691 + (min((_30709 + 1), (_1486[_30620].z - 1)) * _1486[_30620].y);
                    int _30875 = _30873 + _38247;
                    int _30877 = _30875 >> 1;
                    uint2 _38258;
                    if ((_30875 & 1) == 0)
                    {
                        _38258 = _1414._m0[_30877].xy;
                    }
                    else
                    {
                        _38258 = _1414._m0[_30877].zw;
                    }
                    int _30913 = _30873 + _40464;
                    int _30915 = _30913 >> 1;
                    uint2 _38259;
                    if ((_30913 & 1) == 0)
                    {
                        _38259 = _1414._m0[_30915].xy;
                    }
                    else
                    {
                        _38259 = _1414._m0[_30915].zw;
                    }
                    float3 _30775 = float3(_30703.x);
                    int _30626 = _30620 + 1;
                    int _30978 = _30601 + _1486[_30626].x;
                    float2 _30985 = (_30651 * float2(_1486[_30626].yz)) - float2(0.5);
                    float2 _30987 = floor(_30985);
                    float2 _30990 = _30985 - _30987;
                    int _30993 = int(_30987.x);
                    int _30996 = int(_30987.y);
                    int _38260;
                    if (_30993 < 0)
                    {
                        _38260 = _30993 + _1486[_30626].y;
                    }
                    else
                    {
                        _38260 = _30993;
                    }
                    int _38261;
                    if (_38260 >= _1486[_30626].y)
                    {
                        _38261 = _38260 - _1486[_30626].y;
                    }
                    else
                    {
                        _38261 = _38260;
                    }
                    int _31016 = _38261 + 1;
                    int _40465 = (_31016 == _1486[_30626].y) ? 0 : _31016;
                    int _31084 = _30978 + (max(_30996, 0) * _1486[_30626].y);
                    int _31086 = _31084 + _38261;
                    int _31088 = _31086 >> 1;
                    uint2 _38267;
                    if ((_31086 & 1) == 0)
                    {
                        _38267 = _1414._m0[_31088].xy;
                    }
                    else
                    {
                        _38267 = _1414._m0[_31088].zw;
                    }
                    int _31124 = _31084 + _40465;
                    int _31126 = _31124 >> 1;
                    uint2 _38269;
                    if ((_31124 & 1) == 0)
                    {
                        _38269 = _1414._m0[_31126].xy;
                    }
                    else
                    {
                        _38269 = _1414._m0[_31126].zw;
                    }
                    int _31160 = _30978 + (min((_30996 + 1), (_1486[_30626].z - 1)) * _1486[_30626].y);
                    int _31162 = _31160 + _38261;
                    int _31164 = _31162 >> 1;
                    uint2 _38272;
                    if ((_31162 & 1) == 0)
                    {
                        _38272 = _1414._m0[_31164].xy;
                    }
                    else
                    {
                        _38272 = _1414._m0[_31164].zw;
                    }
                    int _31200 = _31160 + _40465;
                    int _31202 = _31200 >> 1;
                    uint2 _38273;
                    if ((_31200 & 1) == 0)
                    {
                        _38273 = _1414._m0[_31202].xy;
                    }
                    else
                    {
                        _38273 = _1414._m0[_31202].zw;
                    }
                    float3 _31062 = float3(_30990.x);
                    float3 _30356 = mix(mix(mix(float3(float2(as_type<half2>(_38253.x)), float2(as_type<half2>(_38253.y)).x), float3(float2(as_type<half2>(_38255.x)), float2(as_type<half2>(_38255.y)).x), _30775), mix(float3(float2(as_type<half2>(_38258.x)), float2(as_type<half2>(_38258.y)).x), float3(float2(as_type<half2>(_38259.x)), float2(as_type<half2>(_38259.y)).x), _30775), float3(_30703.y)), mix(mix(float3(float2(as_type<half2>(_38267.x)), float2(as_type<half2>(_38267.y)).x), float3(float2(as_type<half2>(_38269.x)), float2(as_type<half2>(_38269.y)).x), _31062), mix(float3(float2(as_type<half2>(_38272.x)), float2(as_type<half2>(_38272.y)).x), float3(float2(as_type<half2>(_38273.x)), float2(as_type<half2>(_38273.y)).x), _31062), float3(_30990.y)), float3(_30617 - float(_30620))) * _30493.w;
                    float _30360 = _38243 * (1.0 - _38242);
                    _40132 = _38308 + (_30356 * _30360);
                    _40131 = _38242 + _30360;
                }
                _38351 = _38308 + (_38239 * (1.0 - _38242));
            }
            else
            {
                _38351 = _38239;
            }
            float2 _38352;
            if (_26936)
            {
                _38352 = _2765.sample(_2767, (((float2(_21429, _21746) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _31269 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _21746) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _31271 = _31269.x;
                _38352 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_31271 * _31271, exp2((-9.27999973297119140625) * _21429)) * _31271) + _31269.y)) + _31269.zw;
            }
            float3 _21767 = (_21437 * _38352.x) + float3(_38352.y);
            float3 _21785 = _38399 + ((_21767 * _38351) * _38072);
            _39677 = _21785;
            _39094 = ((_38001 * (1.0 - _38074)) * ((_38364 * (float3(1.0) - _21437)) + (((float3(1.0) - _21767) * _38330) * _38072))) + _21785;
        }
        _39668 = _39677;
        _39090 = _39094;
    }
    float4 _6951 = _6946.sample(_2666, _6238);
    float _6969 = -length(_6562);
    float _39281;
    if (_416._m9.w != 0.0)
    {
        float _6993 = _416._m9.w * (in.m_3700 - _416._m6.xyz).y;
        float _39278;
        if (abs(_6993) < 9.9999997473787516355514526367188e-05)
        {
            _39278 = 1.0 - (0.5 * _6993);
        }
        else
        {
            _39278 = (1.0 - exp(fast::min(-_6993, 60.0))) / _6993;
        }
        _39281 = 1.0 - exp((_6969 * (_416._m7.w * exp(fast::min((-_416._m9.w) * (_416._m6.y - _416._m6.w), 30.0)))) * _39278);
    }
    else
    {
        _39281 = 1.0 - exp(_6969 * _416._m7.w);
    }
    float3 _39663;
    if (_416._m34.z > 0.5)
    {
        float3 _39469;
        if (_416._m29.x > 0.5)
        {
            float _31347 = (_416._m29.z * _38019.x) - (_416._m29.w * _38019.z);
            float _31360 = (_416._m29.w * _38019.x) + (_416._m29.z * _38019.z);
            float _31378 = 1.09254801273345947265625 * _31347;
            spvUnsafeArray<float, 9> _34364 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _38019.y, 0.48860299587249755859375 * _31360, 0.48860299587249755859375 * _31347, _31378 * _38019.y, (1.09254801273345947265625 * _38019.y) * _31360, 0.3153919875621795654296875 * (((3.0 * _31360) * _31360) - 1.0), _31378 * _31360, 0.546274006366729736328125 * ((_31347 * _31347) - (_38019.y * _38019.y)) });
            spvUnsafeArray<float, 9> _31292 = _34364;
            float3 _39468;
            _39468 = float3(0.0);
            for (int _39467 = 0; _39467 < 9; )
            {
                _39468 += (_2664.read(uint2((int2(496, 256) + int2(_39467, 0))), 0).xyz * _31292[_39467]);
                _39467++;
                continue;
            }
            _39469 = fast::max(_39468, float3(0.0)) * _416._m29.y;
        }
        else
        {
            _39469 = mix(_416._m9.xyz, _416._m8.xyz, float3((_38019.y * 0.5) + 0.5)) * _416._m8.w;
        }
        float3 _39474;
        if (_416._m34.y > 0.5)
        {
            int _31555 = int(_416._m34.y);
            int _31558 = int(_416._m34.x);
            float3 _39473;
            _39473 = _39469;
            float3 _40219;
            for (int _39472 = 0; _39472 < _31555; _39473 = _40219, _39472++)
            {
                int _31570 = 8 * (_31558 + _39472);
                float4 _31779 = as_type<float4>(_1414._m0[_31570 + 3]);
                float4 _31823 = as_type<float4>(_1414._m0[_31570]);
                float4 _31829 = as_type<float4>(_1414._m0[_31570 + 1]);
                float4 _31835 = as_type<float4>(_1414._m0[_31570 + 2]);
                float3 _31797 = _31823.xyz;
                float _31801 = _31823.w;
                float3 _31804 = _31829.xyz;
                float _31808 = _31829.w;
                float3 _31811 = _31835.xyz;
                float _31815 = _31835.w;
                float3 _31817 = float3(dot(_31797, in.m_3700) + _31801, dot(_31804, in.m_3700) + _31808, dot(_31811, in.m_3700) + _31815);
                float3 _31579 = _31779.xyz;
                float _31581 = _31779.w;
                float _39953;
                do
                {
                    float3 _31847 = _31579 - abs(_31817);
                    float _31855 = fast::min(_31847.x, fast::min(_31847.y, _31847.z));
                    if (_31855 <= 0.0)
                    {
                        _39953 = 0.0;
                        break;
                    }
                    if (_31581 <= 0.0)
                    {
                        _39953 = 1.0;
                        break;
                    }
                    float _31867 = fast::min(_31855 / _31581, 1.0);
                    _39953 = (_31867 * _31867) * (3.0 - (2.0 * _31867));
                    break;
                } while(false);
                if (_39953 <= 0.0)
                {
                    _40219 = _39473;
                    continue;
                }
                float3 _31590 = as_type<float4>(_1414._m0[_31570 + 4]).xyz;
                float4 _31888 = as_type<float4>(_1414._m0[_31570 + 5]);
                int _31894 = int(((device uint*)&_1414._m0[_31570 + 6])[0u]);
                float _31904 = dot(_31797, _38019);
                float _31910 = dot(_31804, _38019);
                float _31916 = dot(_31811, _38019);
                float3 _31917 = float3(_31904, _31910, _31916);
                float3 _31610 = (in.m_3700 + (_38019 * _31888.x)) + (_6563 * _31888.y);
                float3 _31629 = fast::clamp((((float3(dot(_31797, _31610) + _31801, dot(_31804, _31610) + _31808, dot(_31811, _31610) + _31815) + _31579) / fast::max(_31579 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _31590) - float3(0.5), float3(0.0), _31590 - float3(1.0));
                int3 _31631 = int3(_31590);
                int3 _31638 = min(int3(_31629), max((_31631 - int3(2)), int3(0)));
                float3 _31642 = _31629 - float3(_31638);
                float _31997 = 0.48860299587249755859375 * _31910;
                float _32000 = 0.48860299587249755859375 * _31916;
                float _32003 = 0.48860299587249755859375 * _31904;
                float _32008 = 1.09254801273345947265625 * _31904;
                float _32011 = _32008 * _31910;
                float _32017 = (1.09254801273345947265625 * _31910) * _31916;
                float _32025 = 0.3153919875621795654296875 * (((3.0 * _31916) * _31916) - 1.0);
                float _32031 = _32008 * _31916;
                float _32045 = 0.546274006366729736328125 * ((_31904 * _31904) - (_31910 * _31910));
                int3 _32064 = _31631 - int3(1);
                int3 _32065 = min(_31638, _32064);
                int _32070 = _31631.x;
                int _32074 = _31631.y;
                int _32082 = _31894 + ((_32065.x + (_32070 * (_32065.y + (_32074 * _32065.z)))) * 4);
                float3 _32085 = float3(1.0) - _31642;
                float3 _32103 = (((((float3(_32065) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _32113 = dot(_32103 * rsqrt(fast::max(dot(_32103, _32103), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                float _32116 = _32085.x;
                float _32118 = _32085.y;
                float _32119 = _32116 * _32118;
                float _32121 = _32085.z;
                int _32145 = _32082 + 3;
                float _32131 = ((_32119 * _32121) * ((0.25 * (_32113 * _32113)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32145])[1u])).y > 0.5);
                int _32175 = _32082 + 1;
                int _32179 = _32082 + 2;
                float2 _32191 = float2(as_type<half2>(_1414._m0[_32082].y));
                float2 _32200 = float2(as_type<half2>(_1414._m0[_32175].x));
                float2 _32209 = float2(as_type<half2>(_1414._m0[_32175].w));
                float2 _32218 = float2(as_type<half2>(_1414._m0[_32179].z));
                float3 _32306 = (((((((float3(float2(as_type<half2>(_1414._m0[_32082].x)), _32191.x) * 0.2820949852466583251953125) + (float3(_32191.y, float2(as_type<half2>(_1414._m0[_32082].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_32082].w)), _32200.x) * _32000)) + (float3(_32200.y, float2(as_type<half2>(_1414._m0[_32175].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_32175].z)), _32209.x) * _32011)) + (float3(_32209.y, float2(as_type<half2>(_1414._m0[_32179].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_32179].y)), _32218.x) * _32025)) + (float3(_32218.y, float2(as_type<half2>(_1414._m0[_32179].w))) * _32031);
                int3 _32334 = min((_31638 + int3(1, 0, 0)), _32064);
                int _32351 = _31894 + ((_32334.x + (_32070 * (_32334.y + (_32074 * _32334.z)))) * 4);
                float3 _32372 = (((((float3(_32334) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _32382 = dot(_32372 * rsqrt(fast::max(dot(_32372, _32372), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                float _32388 = _31642.x * _32118;
                int _32414 = _32351 + 3;
                float _32400 = ((_32388 * _32121) * ((0.25 * (_32382 * _32382)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32414])[1u])).y > 0.5);
                int _32444 = _32351 + 1;
                int _32448 = _32351 + 2;
                float2 _32460 = float2(as_type<half2>(_1414._m0[_32351].y));
                float2 _32469 = float2(as_type<half2>(_1414._m0[_32444].x));
                float2 _32478 = float2(as_type<half2>(_1414._m0[_32444].w));
                float2 _32487 = float2(as_type<half2>(_1414._m0[_32448].z));
                float3 _32575 = (((((((float3(float2(as_type<half2>(_1414._m0[_32351].x)), _32460.x) * 0.2820949852466583251953125) + (float3(_32460.y, float2(as_type<half2>(_1414._m0[_32351].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_32351].w)), _32469.x) * _32000)) + (float3(_32469.y, float2(as_type<half2>(_1414._m0[_32444].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_32444].z)), _32478.x) * _32011)) + (float3(_32478.y, float2(as_type<half2>(_1414._m0[_32448].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_32448].y)), _32487.x) * _32025)) + (float3(_32487.y, float2(as_type<half2>(_1414._m0[_32448].w))) * _32031);
                int3 _32603 = min((_31638 + int3(0, 1, 0)), _32064);
                int _32620 = _31894 + ((_32603.x + (_32070 * (_32603.y + (_32074 * _32603.z)))) * 4);
                float3 _32641 = (((((float3(_32603) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _32651 = dot(_32641 * rsqrt(fast::max(dot(_32641, _32641), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                float _32657 = _32116 * _31642.y;
                int _32683 = _32620 + 3;
                float _32669 = ((_32657 * _32121) * ((0.25 * (_32651 * _32651)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32683])[1u])).y > 0.5);
                int _32713 = _32620 + 1;
                int _32717 = _32620 + 2;
                float2 _32729 = float2(as_type<half2>(_1414._m0[_32620].y));
                float2 _32738 = float2(as_type<half2>(_1414._m0[_32713].x));
                float2 _32747 = float2(as_type<half2>(_1414._m0[_32713].w));
                float2 _32756 = float2(as_type<half2>(_1414._m0[_32717].z));
                float3 _32844 = (((((((float3(float2(as_type<half2>(_1414._m0[_32620].x)), _32729.x) * 0.2820949852466583251953125) + (float3(_32729.y, float2(as_type<half2>(_1414._m0[_32620].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_32620].w)), _32738.x) * _32000)) + (float3(_32738.y, float2(as_type<half2>(_1414._m0[_32713].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_32713].z)), _32747.x) * _32011)) + (float3(_32747.y, float2(as_type<half2>(_1414._m0[_32717].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_32717].y)), _32756.x) * _32025)) + (float3(_32756.y, float2(as_type<half2>(_1414._m0[_32717].w))) * _32031);
                int3 _32872 = min((_31638 + int3(1, 1, 0)), _32064);
                int _32889 = _31894 + ((_32872.x + (_32070 * (_32872.y + (_32074 * _32872.z)))) * 4);
                float3 _32910 = (((((float3(_32872) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _32920 = dot(_32910 * rsqrt(fast::max(dot(_32910, _32910), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                float _32926 = _31642.x * _31642.y;
                int _32952 = _32889 + 3;
                float _32938 = ((_32926 * _32121) * ((0.25 * (_32920 * _32920)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32952])[1u])).y > 0.5);
                int _32982 = _32889 + 1;
                int _32986 = _32889 + 2;
                float2 _32998 = float2(as_type<half2>(_1414._m0[_32889].y));
                float2 _33007 = float2(as_type<half2>(_1414._m0[_32982].x));
                float2 _33016 = float2(as_type<half2>(_1414._m0[_32982].w));
                float2 _33025 = float2(as_type<half2>(_1414._m0[_32986].z));
                float3 _33113 = (((((((float3(float2(as_type<half2>(_1414._m0[_32889].x)), _32998.x) * 0.2820949852466583251953125) + (float3(_32998.y, float2(as_type<half2>(_1414._m0[_32889].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_32889].w)), _33007.x) * _32000)) + (float3(_33007.y, float2(as_type<half2>(_1414._m0[_32982].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_32982].z)), _33016.x) * _32011)) + (float3(_33016.y, float2(as_type<half2>(_1414._m0[_32986].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_32986].y)), _33025.x) * _32025)) + (float3(_33025.y, float2(as_type<half2>(_1414._m0[_32986].w))) * _32031);
                int3 _33141 = min((_31638 + int3(0, 0, 1)), _32064);
                int _33158 = _31894 + ((_33141.x + (_32070 * (_33141.y + (_32074 * _33141.z)))) * 4);
                float3 _33179 = (((((float3(_33141) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _33189 = dot(_33179 * rsqrt(fast::max(dot(_33179, _33179), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                int _33221 = _33158 + 3;
                float _33207 = ((_32119 * _31642.z) * ((0.25 * (_33189 * _33189)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33221])[1u])).y > 0.5);
                int _33251 = _33158 + 1;
                int _33255 = _33158 + 2;
                float2 _33267 = float2(as_type<half2>(_1414._m0[_33158].y));
                float2 _33276 = float2(as_type<half2>(_1414._m0[_33251].x));
                float2 _33285 = float2(as_type<half2>(_1414._m0[_33251].w));
                float2 _33294 = float2(as_type<half2>(_1414._m0[_33255].z));
                float3 _33382 = (((((((float3(float2(as_type<half2>(_1414._m0[_33158].x)), _33267.x) * 0.2820949852466583251953125) + (float3(_33267.y, float2(as_type<half2>(_1414._m0[_33158].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_33158].w)), _33276.x) * _32000)) + (float3(_33276.y, float2(as_type<half2>(_1414._m0[_33251].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_33251].z)), _33285.x) * _32011)) + (float3(_33285.y, float2(as_type<half2>(_1414._m0[_33255].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_33255].y)), _33294.x) * _32025)) + (float3(_33294.y, float2(as_type<half2>(_1414._m0[_33255].w))) * _32031);
                float4 _31709 = (((float4((_32306 + (float3(float2(as_type<half2>(_1414._m0[_32145].x)), float2(as_type<half2>(_1414._m0[_32145].y)).x) * _32045)) * _32131, _32131) + float4((_32575 + (float3(float2(as_type<half2>(_1414._m0[_32414].x)), float2(as_type<half2>(_1414._m0[_32414].y)).x) * _32045)) * _32400, _32400)) + float4((_32844 + (float3(float2(as_type<half2>(_1414._m0[_32683].x)), float2(as_type<half2>(_1414._m0[_32683].y)).x) * _32045)) * _32669, _32669)) + float4((_33113 + (float3(float2(as_type<half2>(_1414._m0[_32952].x)), float2(as_type<half2>(_1414._m0[_32952].y)).x) * _32045)) * _32938, _32938)) + float4((_33382 + (float3(float2(as_type<half2>(_1414._m0[_33221].x)), float2(as_type<half2>(_1414._m0[_33221].y)).x) * _32045)) * _33207, _33207);
                int3 _33410 = min((_31638 + int3(1, 0, 1)), _32064);
                int _33427 = _31894 + ((_33410.x + (_32070 * (_33410.y + (_32074 * _33410.z)))) * 4);
                float3 _33448 = (((((float3(_33410) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _33458 = dot(_33448 * rsqrt(fast::max(dot(_33448, _33448), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                int _33490 = _33427 + 3;
                float _33476 = ((_32388 * _31642.z) * ((0.25 * (_33458 * _33458)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33490])[1u])).y > 0.5);
                int _33520 = _33427 + 1;
                int _33524 = _33427 + 2;
                float2 _33536 = float2(as_type<half2>(_1414._m0[_33427].y));
                float2 _33545 = float2(as_type<half2>(_1414._m0[_33520].x));
                float2 _33554 = float2(as_type<half2>(_1414._m0[_33520].w));
                float2 _33563 = float2(as_type<half2>(_1414._m0[_33524].z));
                float3 _33651 = (((((((float3(float2(as_type<half2>(_1414._m0[_33427].x)), _33536.x) * 0.2820949852466583251953125) + (float3(_33536.y, float2(as_type<half2>(_1414._m0[_33427].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_33427].w)), _33545.x) * _32000)) + (float3(_33545.y, float2(as_type<half2>(_1414._m0[_33520].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_33520].z)), _33554.x) * _32011)) + (float3(_33554.y, float2(as_type<half2>(_1414._m0[_33524].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_33524].y)), _33563.x) * _32025)) + (float3(_33563.y, float2(as_type<half2>(_1414._m0[_33524].w))) * _32031);
                int3 _33679 = min((_31638 + int3(0, 1, 1)), _32064);
                int _33696 = _31894 + ((_33679.x + (_32070 * (_33679.y + (_32074 * _33679.z)))) * 4);
                float3 _33717 = (((((float3(_33679) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _33727 = dot(_33717 * rsqrt(fast::max(dot(_33717, _33717), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                int _33759 = _33696 + 3;
                float _33745 = ((_32657 * _31642.z) * ((0.25 * (_33727 * _33727)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33759])[1u])).y > 0.5);
                int _33789 = _33696 + 1;
                int _33793 = _33696 + 2;
                float2 _33805 = float2(as_type<half2>(_1414._m0[_33696].y));
                float2 _33814 = float2(as_type<half2>(_1414._m0[_33789].x));
                float2 _33823 = float2(as_type<half2>(_1414._m0[_33789].w));
                float2 _33832 = float2(as_type<half2>(_1414._m0[_33793].z));
                float3 _33920 = (((((((float3(float2(as_type<half2>(_1414._m0[_33696].x)), _33805.x) * 0.2820949852466583251953125) + (float3(_33805.y, float2(as_type<half2>(_1414._m0[_33696].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_33696].w)), _33814.x) * _32000)) + (float3(_33814.y, float2(as_type<half2>(_1414._m0[_33789].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_33789].z)), _33823.x) * _32011)) + (float3(_33823.y, float2(as_type<half2>(_1414._m0[_33793].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_33793].y)), _33832.x) * _32025)) + (float3(_33832.y, float2(as_type<half2>(_1414._m0[_33793].w))) * _32031);
                int3 _33948 = min((_31638 + int3(1)), _32064);
                int _33965 = _31894 + ((_33948.x + (_32070 * (_33948.y + (_32074 * _33948.z)))) * 4);
                float3 _33986 = (((((float3(_33948) + float3(0.5)) / _31590) * _31579) * 2.0) - _31579) - _31817;
                float _33996 = dot(_33986 * rsqrt(fast::max(dot(_33986, _33986), 1.0000000133514319600180897396058e-10)), _31917) + 1.0;
                int _34028 = _33965 + 3;
                float _34014 = ((_32926 * _31642.z) * ((0.25 * (_33996 * _33996)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_34028])[1u])).y > 0.5);
                int _34058 = _33965 + 1;
                int _34062 = _33965 + 2;
                float2 _34074 = float2(as_type<half2>(_1414._m0[_33965].y));
                float2 _34083 = float2(as_type<half2>(_1414._m0[_34058].x));
                float2 _34092 = float2(as_type<half2>(_1414._m0[_34058].w));
                float2 _34101 = float2(as_type<half2>(_1414._m0[_34062].z));
                float3 _34189 = (((((((float3(float2(as_type<half2>(_1414._m0[_33965].x)), _34074.x) * 0.2820949852466583251953125) + (float3(_34074.y, float2(as_type<half2>(_1414._m0[_33965].z))) * _31997)) + (float3(float2(as_type<half2>(_1414._m0[_33965].w)), _34083.x) * _32000)) + (float3(_34083.y, float2(as_type<half2>(_1414._m0[_34058].y))) * _32003)) + (float3(float2(as_type<half2>(_1414._m0[_34058].z)), _34092.x) * _32011)) + (float3(_34092.y, float2(as_type<half2>(_1414._m0[_34062].x))) * _32017)) + (float3(float2(as_type<half2>(_1414._m0[_34062].y)), _34101.x) * _32025)) + (float3(_34101.y, float2(as_type<half2>(_1414._m0[_34062].w))) * _32031);
                float4 _31748 = ((_31709 + float4((_33651 + (float3(float2(as_type<half2>(_1414._m0[_33490].x)), float2(as_type<half2>(_1414._m0[_33490].y)).x) * _32045)) * _33476, _33476)) + float4((_33920 + (float3(float2(as_type<half2>(_1414._m0[_33759].x)), float2(as_type<half2>(_1414._m0[_33759].y)).x) * _32045)) * _33745, _33745)) + float4((_34189 + (float3(float2(as_type<half2>(_1414._m0[_34028].x)), float2(as_type<half2>(_1414._m0[_34028].y)).x) * _32045)) * _34014, _34014);
                float _31752 = _31748.w;
                float3 _40220;
                if (_31752 > 9.9999997473787516355514526367188e-06)
                {
                    _40220 = mix(_39473, (fast::max(_31748.xyz, float3(0.0)) / float3(_31752)) * _31888.z, float3(_39953));
                }
                else
                {
                    _40220 = _39473;
                }
                _40219 = _40220;
            }
            _39474 = _39473;
        }
        else
        {
            _39474 = _39469;
        }
        _39663 = _39474 * _38072;
    }
    else
    {
        _39663 = mix(mix(_39090, _38001, float3(_3009._m1.y)) + ((_3009._m5.xyz * _6951.xyz) * (float3(1.0) + in.m_6576.yzw)), _416._m7.xyz, float3(_39281));
    }
    float3 _39692;
    if (_416._m33.w > 0.5)
    {
        _39692 = _39663 / (float3(1.0) + _39663);
    }
    else
    {
        _39692 = _39663;
    }
    bool _7094 = _3935._m1.w > 0.5;
    bool _7100;
    if (_7094)
    {
        _7100 = _416._m33.w < 0.5;
    }
    else
    {
        _7100 = _7094;
    }
    float _39693;
    if (_7100)
    {
        _39693 = (-1.0) - fast::max(dot(_39668 * (1.0 - _39281), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _39693 = (in.m_6257.w * _3009._m0.w) * _37151.w;
    }
    out.m_7117 = float4(_39692, _39693);
    float2 _39952;
    do
    {
        if (in.m_7127.w <= 0.0)
        {
            _39952 = float2(0.0);
            break;
        }
        _39952 = ((in.m_7127.xy / float2(in.m_7127.w)) - (in.m_7126.xy / float2(in.m_7126.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7125 = _39952;
    return out;
}

