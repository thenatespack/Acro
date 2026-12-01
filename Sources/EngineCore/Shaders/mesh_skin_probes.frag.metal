// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 4b7ed6d0240b2e41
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

constant float3 _36997 = {};
constant float2 _37029 = {};
constant float4 _37041 = {};
constant float _40072 = {};

constant spvUnsafeArray<float3, 4> _790 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1094 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1103 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1486 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2721 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4042 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7008 [[color(0)]];
    float2 m_7016 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3700 [[user(locn0)]];
    float3 m_3079 [[user(locn1)]];
    float2 m_5662 [[user(locn2)]];
    float4 m_6257 [[user(locn3)]];
    float3 m_3113 [[user(locn4)]];
    float4 m_6490 [[user(locn5)]];
    float4 m_7017 [[user(locn6)]];
    float4 m_7018 [[user(locn7)]];
    float4 m_3085 [[user(locn8)]];
    float3 m_3221 [[user(locn11)]];
    float3 m_3223 [[user(locn12)]];
    float3 m_3225 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3007& _3009 [[buffer(2)]], constant _3691& _3693 [[buffer(3)]], constant _3725& _3727 [[buffer(4)]], constant _3733& _3735 [[buffer(5)]], constant _3827& _3829 [[buffer(6)]], constant _3848& _3850 [[buffer(7)]], constant _414& _416 [[buffer(15)]], constant _3933& _3935 [[buffer(16)]], const device _1412& _1414 [[buffer(21)]], texture2d<float> _436 [[texture(0)]], texture2d<float> _6248 [[texture(1)]], texture2d<float> _6744 [[texture(2)]], texture2d<float> _3477 [[texture(3)]], texture2d<float> _6534 [[texture(4)]], texture2d<float> _6837 [[texture(5)]], texture2d<float> _2664 [[texture(6)]], texture2d<float> _2765 [[texture(7)]], sampler _436Smplr [[sampler(0)]], sampler _2666 [[sampler(1)]], sampler _2767 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6238 = float2(dot(_3009._m2.xy, in.m_5662) + _3009._m2.z, dot(_3009._m3.xy, in.m_5662) + _3009._m3.z);
    bool _6242 = _3009._m7.x > 0.0;
    float4 _36970;
    float3 _36984;
    float3 _37001;
    float2 _37017;
    float4 _37033;
    float2 _37055;
    float4 _37072;
    float2 _37096;
    float4 _37115;
    if (_6242)
    {
        float3 _7138 = fast::normalize(transpose(float3x3(in.m_3221, in.m_3223, in.m_3225)) * fast::normalize(in.m_3079));
        float3 _7144 = fast::max(abs(_7138) - float3(0.5), float3(0.0));
        float3 _7147 = _7144 * _7144;
        float3 _7159 = _7147 / float3(fast::max((_7147.x + _7147.y) + _7147.z, 9.9999999392252902907785028219223e-09));
        float3 _7162 = in.m_3113 * _3009._m7.x;
        float3 _7164 = dfdx(in.m_3113);
        float3 _7166 = _7164 * _3009._m7.x;
        float3 _7168 = dfdy(in.m_3113);
        float3 _7170 = _7168 * _3009._m7.x;
        bool _7229 = (_3009._m7.y > 0.5) && (_3009._m7.y < 1.5);
        float2 _36958;
        if (_7229)
        {
            _36958 = _7162.yz;
        }
        else
        {
            _36958 = float2(_7162.z, -_7162.y);
        }
        float2 _7178 = _36958 + _3009._m7.zw;
        bool _7246 = _3009._m7.y > 1.5;
        float2 _36959;
        if (_7246)
        {
            _36959 = _7162.zx;
        }
        else
        {
            _36959 = _7162.xz;
        }
        float2 _7183 = _36959 + _3009._m7.zw;
        float2 _36960;
        if (_7229)
        {
            _36960 = _7162.yx;
        }
        else
        {
            _36960 = float2(_7162.x, -_7162.y);
        }
        float2 _7188 = _36960 + _3009._m7.zw;
        float2 _36961;
        if (_7229)
        {
            _36961 = _7166.yz;
        }
        else
        {
            _36961 = float2(_7166.z, -_7166.y);
        }
        float2 _36962;
        if (_7229)
        {
            _36962 = _7170.yz;
        }
        else
        {
            _36962 = float2(_7170.z, -_7170.y);
        }
        float4 _7199 = float4(_36961, _36962);
        float2 _36963;
        if (_7246)
        {
            _36963 = _7166.zx;
        }
        else
        {
            _36963 = _7166.xz;
        }
        float2 _36964;
        if (_7246)
        {
            _36964 = _7170.zx;
        }
        else
        {
            _36964 = _7170.xz;
        }
        float4 _7210 = float4(_36963, _36964);
        float2 _36965;
        if (_7229)
        {
            _36965 = _7166.yx;
        }
        else
        {
            _36965 = float2(_7166.x, -_7166.y);
        }
        float2 _36966;
        if (_7229)
        {
            _36966 = _7170.yx;
        }
        else
        {
            _36966 = float2(_7170.x, -_7170.y);
        }
        float4 _7221 = float4(_36965, _36966);
        float _7385 = _7159.x;
        float4 _36967;
        if (_7385 > 0.0)
        {
            _36967 = _6248.sample(_2666, _7178, gradient2d(_7199.xy, _7199.zw)) * _7385;
        }
        else
        {
            _36967 = float4(0.0);
        }
        float _7404 = _7159.y;
        float4 _36968;
        if (_7404 > 0.0)
        {
            _36968 = _36967 + (_6248.sample(_2666, _7183, gradient2d(_7210.xy, _7210.zw)) * _7404);
        }
        else
        {
            _36968 = _36967;
        }
        float _7423 = _7159.z;
        float4 _36969;
        if (_7423 > 0.0)
        {
            _36969 = _36968 + (_6248.sample(_2666, _7188, gradient2d(_7221.xy, _7221.zw)) * _7423);
        }
        else
        {
            _36969 = _36968;
        }
        _37115 = _7221;
        _37096 = _7188;
        _37072 = _7210;
        _37055 = _7183;
        _37033 = _7199;
        _37017 = _7178;
        _37001 = _7159;
        _36984 = _7138;
        _36970 = _36969;
    }
    else
    {
        _37115 = _37041;
        _37096 = _37029;
        _37072 = _37041;
        _37055 = _37029;
        _37033 = _37041;
        _37017 = _37029;
        _37001 = _36997;
        _36984 = _36997;
        _36970 = _6248.sample(_2666, _6238);
    }
    float3 _6266 = (in.m_6257.xyz * _3009._m0.xyz) * _36970.xyz;
    float3 _36973;
    if (_3009._m1.x > 0.5)
    {
        float2 _6287 = floor(in.m_3700.xz * float2(0.5));
        _36973 = _6266 * ((mod(abs(_6287.x + _6287.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _36973 = _6266;
    }
    float3 _37227;
    float _37586;
    float2 _37637;
    if (_3009._m3.w > 0.5)
    {
        float3 _7500;
        float2 _7507;
        float _36971;
        do
        {
            float3 _7471 = float4(_3009._m2.w, _3009._m3.w, 0.0, 0.0).xyy;
            float3 _7474 = floor(_7471 * float3(1.52587890625e-05));
            float3 _7479 = _7471 - (_7474 * 65536.0);
            float3 _7482 = floor(_7479 * float3(0.00390625));
            float3 _7490 = _7479 - (_7482 * 256.0);
            _7500 = (float3(_7490.x, _7482.x, _7474.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _7507 = float2(_7490.y, _7482.y) * float2(0.0039215688593685626983642578125);
            float _7510 = _7474.y - 128.0;
            float _7516 = floor(_7510 * 0.03125) * 0.3333333432674407958984375;
            float3 _7522 = fast::normalize(in.m_3079);
            float _7526 = dot(_7522, in.m_3085.xyz);
            float _7538 = (_7526 / fast::max(length(in.m_3085.xyz - (_7522 * _7526)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _7538) < (-2.0))
            {
                _36971 = 0.0;
                break;
            }
            float3 _7546 = in.m_3113 * (4.0 * exp2(mod(_7510, 32.0) * 0.3333333432674407958984375));
            float3 _7590 = floor(_7546);
            float3 _7593 = _7546 - _7590;
            float3 _7601 = (_7593 * _7593) * (float3(3.0) - (_7593 * 2.0));
            uint3 _7668 = uint3(int3(_7590));
            uint _7681 = (((_7668.x * 1597334677u) ^ (_7668.y * 3812015801u)) ^ (_7668.z * 2798796415u)) * 1597334677u;
            uint3 _7696 = uint3(int3(_7590 + float3(1.0, 0.0, 0.0)));
            uint _7709 = (((_7696.x * 1597334677u) ^ (_7696.y * 3812015801u)) ^ (_7696.z * 2798796415u)) * 1597334677u;
            float _7610 = _7601.x;
            uint3 _7724 = uint3(int3(_7590 + float3(0.0, 1.0, 0.0)));
            uint _7737 = (((_7724.x * 1597334677u) ^ (_7724.y * 3812015801u)) ^ (_7724.z * 2798796415u)) * 1597334677u;
            uint3 _7752 = uint3(int3(_7590 + float3(1.0, 1.0, 0.0)));
            uint _7765 = (((_7752.x * 1597334677u) ^ (_7752.y * 3812015801u)) ^ (_7752.z * 2798796415u)) * 1597334677u;
            float _7626 = _7601.y;
            uint3 _7780 = uint3(int3(_7590 + float3(0.0, 0.0, 1.0)));
            uint _7793 = (((_7780.x * 1597334677u) ^ (_7780.y * 3812015801u)) ^ (_7780.z * 2798796415u)) * 1597334677u;
            uint3 _7808 = uint3(int3(_7590 + float3(1.0, 0.0, 1.0)));
            uint _7821 = (((_7808.x * 1597334677u) ^ (_7808.y * 3812015801u)) ^ (_7808.z * 2798796415u)) * 1597334677u;
            uint3 _7836 = uint3(int3(_7590 + float3(0.0, 1.0, 1.0)));
            uint _7849 = (((_7836.x * 1597334677u) ^ (_7836.y * 3812015801u)) ^ (_7836.z * 2798796415u)) * 1597334677u;
            uint3 _7864 = uint3(int3(_7590 + float3(1.0)));
            uint _7877 = (((_7864.x * 1597334677u) ^ (_7864.y * 3812015801u)) ^ (_7864.z * 2798796415u)) * 1597334677u;
            float3 _7552 = (_7546 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7903 = floor(_7552);
            float3 _7906 = _7552 - _7903;
            float3 _7914 = (_7906 * _7906) * (float3(3.0) - (_7906 * 2.0));
            uint3 _7981 = uint3(int3(_7903));
            uint _7994 = (((_7981.x * 1597334677u) ^ (_7981.y * 3812015801u)) ^ (_7981.z * 2798796415u)) * 1597334677u;
            uint3 _8009 = uint3(int3(_7903 + float3(1.0, 0.0, 0.0)));
            uint _8022 = (((_8009.x * 1597334677u) ^ (_8009.y * 3812015801u)) ^ (_8009.z * 2798796415u)) * 1597334677u;
            float _7923 = _7914.x;
            uint3 _8037 = uint3(int3(_7903 + float3(0.0, 1.0, 0.0)));
            uint _8050 = (((_8037.x * 1597334677u) ^ (_8037.y * 3812015801u)) ^ (_8037.z * 2798796415u)) * 1597334677u;
            uint3 _8065 = uint3(int3(_7903 + float3(1.0, 1.0, 0.0)));
            uint _8078 = (((_8065.x * 1597334677u) ^ (_8065.y * 3812015801u)) ^ (_8065.z * 2798796415u)) * 1597334677u;
            float _7939 = _7914.y;
            uint3 _8093 = uint3(int3(_7903 + float3(0.0, 0.0, 1.0)));
            uint _8106 = (((_8093.x * 1597334677u) ^ (_8093.y * 3812015801u)) ^ (_8093.z * 2798796415u)) * 1597334677u;
            uint3 _8121 = uint3(int3(_7903 + float3(1.0, 0.0, 1.0)));
            uint _8134 = (((_8121.x * 1597334677u) ^ (_8121.y * 3812015801u)) ^ (_8121.z * 2798796415u)) * 1597334677u;
            uint3 _8149 = uint3(int3(_7903 + float3(0.0, 1.0, 1.0)));
            uint _8162 = (((_8149.x * 1597334677u) ^ (_8149.y * 3812015801u)) ^ (_8149.z * 2798796415u)) * 1597334677u;
            uint3 _8177 = uint3(int3(_7903 + float3(1.0)));
            uint _8190 = (((_8177.x * 1597334677u) ^ (_8177.y * 3812015801u)) ^ (_8177.z * 2798796415u)) * 1597334677u;
            float _7557 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _7516);
            float _7561 = ((mix(mix(mix(float((_7681 ^ (_7681 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7709 ^ (_7709 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7610), mix(float((_7737 ^ (_7737 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7765 ^ (_7765 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7610), _7626), mix(mix(float((_7793 ^ (_7793 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7821 ^ (_7821 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7610), mix(float((_7849 ^ (_7849 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7877 ^ (_7877 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7610), _7626), _7601.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7994 ^ (_7994 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8022 ^ (_8022 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7923), mix(float((_8050 ^ (_8050 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8078 ^ (_8078 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7923), _7939), mix(mix(float((_8106 ^ (_8106 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8134 ^ (_8134 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7923), mix(float((_8162 ^ (_8162 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8190 ^ (_8190 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7923), _7939), _7914.z) * 0.3499999940395355224609375)) - 0.5;
            _36971 = smoothstep(-_7557, _7557, (_7538 + (-24.450000762939453125)) + (_7561 * mix(0.800000011920928955078125, 2.2000000476837158203125, _7516)));
            break;
        } while(false);
        _37637 = _7507;
        _37586 = _36971;
        _37227 = mix(_36973, (in.m_6257.xyz * _7500) * mix(float3(1.0), _36970.xyz * 2.0, float3(0.5)), float3(_36971));
    }
    else
    {
        _37637 = float2(0.0);
        _37586 = 0.0;
        _37227 = _36973;
    }
    float3 _6329 = fast::normalize(in.m_3079);
    bool _6332 = _3009._m6.y > 0.5;
    float3 _37136;
    if (_6332 && _6242)
    {
        bool _8237 = (_3009._m7.y > 0.5) && (_3009._m7.y < 1.5);
        float3 _8240 = sign(_36984 + float3(9.9999999747524270787835121154785e-07));
        float3 _37088;
        if (_37001.x > 0.0)
        {
            bool3 _8246 = bool3(_8237);
            float3 _8247 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8246);
            float3 _8250 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8246);
            float3 _8255 = float3(_8240.x, 0.0, 0.0);
            float4 _8368 = _3477.sample(_2666, _37017, gradient2d(_37033.xy, _37033.zw));
            float3 _37044;
            if (_3009._m6.z > 0.5)
            {
                float2 _37043;
                if (_3009._m6.z > 1.5)
                {
                    _37043 = _8368.xw;
                }
                else
                {
                    _37043 = _8368.xy;
                }
                float2 _8430 = (_37043 * 2.0) - float2(1.0);
                _37044 = float3(_8430, sqrt(fast::clamp(1.0 - dot(_8430, _8430), 0.0, 1.0)));
            }
            else
            {
                _37044 = (_8368.xyz * 2.0) - float3(1.0);
            }
            float2 _8452 = _37044.xy * _3009._m4.z;
            float3 _34724 = _37044;
            _34724.x = _8452.x;
            _34724.y = _8452.y;
            float3 _8380 = float3(dot(_36984, _8247), dot(_36984, _8250), dot(_36984, _8255)) + float3(0.0, 0.0, 1.0);
            float3 _8382 = _34724 * float3(-1.0, -1.0, 1.0);
            float3 _8393 = ((_8380 * dot(_8380, _8382)) / float3(_8380.z)) - _8382;
            _37088 = (((_8247 * _8393.x) + (_8250 * _8393.y)) + (_8255 * _8393.z)) * _37001.x;
        }
        else
        {
            _37088 = float3(0.0);
        }
        float3 _37131;
        if (_37001.y > 0.0)
        {
            bool3 _8271 = bool3(_3009._m7.y > 1.5);
            float3 _8272 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8271);
            float3 _8276 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8271);
            float3 _8281 = float3(0.0, _8240.y, 0.0);
            float4 _8473 = _3477.sample(_2666, _37055, gradient2d(_37072.xy, _37072.zw));
            float3 _37082;
            if (_3009._m6.z > 0.5)
            {
                float2 _37081;
                if (_3009._m6.z > 1.5)
                {
                    _37081 = _8473.xw;
                }
                else
                {
                    _37081 = _8473.xy;
                }
                float2 _8535 = (_37081 * 2.0) - float2(1.0);
                _37082 = float3(_8535, sqrt(fast::clamp(1.0 - dot(_8535, _8535), 0.0, 1.0)));
            }
            else
            {
                _37082 = (_8473.xyz * 2.0) - float3(1.0);
            }
            float2 _8557 = _37082.xy * _3009._m4.z;
            float3 _34735 = _37082;
            _34735.x = _8557.x;
            _34735.y = _8557.y;
            float3 _8485 = float3(dot(_36984, _8272), dot(_36984, _8276), dot(_36984, _8281)) + float3(0.0, 0.0, 1.0);
            float3 _8487 = _34735 * float3(-1.0, -1.0, 1.0);
            float3 _8498 = ((_8485 * dot(_8485, _8487)) / float3(_8485.z)) - _8487;
            _37131 = _37088 + ((((_8272 * _8498.x) + (_8276 * _8498.y)) + (_8281 * _8498.z)) * _37001.y);
        }
        else
        {
            _37131 = _37088;
        }
        float3 _37132;
        if (_37001.z > 0.0)
        {
            bool3 _8296 = bool3(_8237);
            float3 _8297 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8296);
            float3 _8300 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8296);
            float3 _8305 = float3(0.0, 0.0, _8240.z);
            float4 _8578 = _3477.sample(_2666, _37096, gradient2d(_37115.xy, _37115.zw));
            float3 _37125;
            if (_3009._m6.z > 0.5)
            {
                float2 _37124;
                if (_3009._m6.z > 1.5)
                {
                    _37124 = _8578.xw;
                }
                else
                {
                    _37124 = _8578.xy;
                }
                float2 _8640 = (_37124 * 2.0) - float2(1.0);
                _37125 = float3(_8640, sqrt(fast::clamp(1.0 - dot(_8640, _8640), 0.0, 1.0)));
            }
            else
            {
                _37125 = (_8578.xyz * 2.0) - float3(1.0);
            }
            float2 _8662 = _37125.xy * _3009._m4.z;
            float3 _34746 = _37125;
            _34746.x = _8662.x;
            _34746.y = _8662.y;
            float3 _8590 = float3(dot(_36984, _8297), dot(_36984, _8300), dot(_36984, _8305)) + float3(0.0, 0.0, 1.0);
            float3 _8592 = _34746 * float3(-1.0, -1.0, 1.0);
            float3 _8603 = ((_8590 * dot(_8590, _8592)) / float3(_8590.z)) - _8592;
            _37132 = _37131 + ((((_8297 * _8603.x) + (_8300 * _8603.y)) + (_8305 * _8603.z)) * _37001.z);
        }
        else
        {
            _37132 = _37131;
        }
        float3 _8326 = cross(in.m_3221, in.m_3223);
        _37136 = fast::normalize((float3x3(cross(in.m_3223, in.m_3225), cross(in.m_3225, in.m_3221), _8326) * _37132) * ((dot(_8326, in.m_3225) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _37137;
        if (_6332)
        {
            float3 _6353 = in.m_3085.xyz - (_6329 * dot(_6329, in.m_3085.xyz));
            float3 _37138;
            if (dot(_6353, _6353) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6361 = fast::normalize(_6353);
                float4 _6376 = _3477.sample(_2666, _6238);
                float3 _36977;
                if (_3009._m6.z > 0.5)
                {
                    float2 _36976;
                    if (_3009._m6.z > 1.5)
                    {
                        _36976 = _6376.xw;
                    }
                    else
                    {
                        _36976 = _6376.xy;
                    }
                    float2 _6397 = (_36976 * 2.0) - float2(1.0);
                    _36977 = float3(_6397, sqrt(fast::clamp(1.0 - dot(_6397, _6397), 0.0, 1.0)));
                }
                else
                {
                    _36977 = (_6376.xyz * 2.0) - float3(1.0);
                }
                float2 _6419 = _36977.xy * _3009._m4.z;
                _37138 = fast::normalize(((_6361 * _6419.x) + ((cross(_6329, _6361) * ((in.m_3085.w < 0.0) ? (-1.0) : 1.0)) * _6419.y)) + (_6329 * _36977.z));
            }
            else
            {
                _37138 = _6329;
            }
            _37137 = _37138;
        }
        else
        {
            _37137 = _6329;
        }
        _37136 = _37137;
    }
    bool _6442 = _3009._m5.w > 0.5;
    float _37133;
    if (_6442)
    {
        _37133 = fast::clamp(_3009._m1.z, 0.0, 1.0);
    }
    else
    {
        _37133 = 0.0;
    }
    bool _6458;
    if (_6442)
    {
        _6458 = !gl_FrontFacing;
    }
    else
    {
        _6458 = _6442;
    }
    float3 _37694;
    if (_6458 && (_37133 <= 0.0))
    {
        _37694 = -_37136;
    }
    else
    {
        _37694 = _37136;
    }
    float3 _6470 = fast::normalize(_416._m4.xyz);
    float3 _6476 = _416._m6.xyz - in.m_3700;
    float3 _6477 = fast::normalize(_6476);
    float3 _6482 = fast::normalize(_6470 + _6477);
    float3 _6488 = _6329 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _6493 = in.m_6490.x > 0.5;
    float3 _37681;
    float _37728;
    if ((_416._m5.w > 0.5) && _6493)
    {
        float _37194;
        float3 _37195;
        do
        {
            int _8688 = int(_416._m21.x);
            float _8696 = dot(_416._m20.xyz, in.m_3700) + _416._m20.w;
            int _37139;
            _37139 = 0;
            for (;;)
            {
                bool _8702 = _37139 < (_8688 - 1);
                bool _8710;
                if (_8702)
                {
                    _8710 = _8696 > _416._m16[_37139];
                }
                else
                {
                    _8710 = _8702;
                }
                if (_8710)
                {
                    _37139++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8696 > _416._m16[_37139])
            {
                _37195 = float3(1.0);
                _37194 = 1.0;
                break;
            }
            float _37152;
            do
            {
                float4 _8812 = _416._m14[_37139] * float4(in.m_3700 + (_6488 * _416._m18[_37139]), 1.0);
                float _8815 = _8812.x;
                bool _8816 = _8815 < 0.0;
                bool _8823;
                if (!_8816)
                {
                    _8823 = _8815 > 1.0;
                }
                else
                {
                    _8823 = _8816;
                }
                bool _8830;
                if (!_8823)
                {
                    _8830 = _8812.y < 0.0;
                }
                else
                {
                    _8830 = _8823;
                }
                bool _8837;
                if (!_8830)
                {
                    _8837 = _8812.y > 1.0;
                }
                else
                {
                    _8837 = _8830;
                }
                if (_8837)
                {
                    _37152 = 1.0;
                    break;
                }
                float2 _8850 = float2(float(_37139 & 1), float(_37139 >> 1)) * _416._m23.xy;
                float _8857 = fast::min(_8812.z, 1.0) - _416._m19[_37139];
                float2 _8876 = _416._m22.xy * 0.5;
                float2 _8881 = _8850 + (_8812.xy * _416._m23.xy);
                float4 _8894 = float4(_8850 + _8876, (_8850 + _416._m23.xy) - _8876);
                float _37151;
                do
                {
                    int _8920 = int(_416._m22.z);
                    if (_8920 <= 0)
                    {
                        _37151 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_8881, _8894.xy, _8894.zw), _8857).xy, _8857);
                        break;
                    }
                    float2 _8943 = (_8881 / _416._m22.xy) + float2(0.5);
                    float2 _8944 = floor(_8943);
                    float2 _8949 = _8943 - _8944;
                    float2 _8952 = _8944 - float2(0.5);
                    bool _8956 = _8920 == 1;
                    spvUnsafeArray<float2, 3> _8904;
                    spvUnsafeArray<float2, 3> _8905;
                    if (_8956)
                    {
                        float2 _8959 = _8949 * 2.0;
                        _8904[0] = float2(3.0) - _8959;
                        _8904[1] = float2(1.0) + _8959;
                        _8905[0] = ((float2(2.0) - _8949) / _8904[0]) - float2(1.0);
                        _8905[1] = (_8949 / _8904[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _8986 = _8949 * 3.0;
                        _8904[0] = float2(4.0) - _8986;
                        _8904[1] = float2(7.0);
                        _8904[2] = float2(1.0) + _8986;
                        _8905[0] = ((float2(3.0) - (_8949 * 2.0)) / _8904[0]) - float2(2.0);
                        _8905[1] = (float2(3.0) + _8949) / _8904[1];
                        _8905[2] = (_8949 / _8904[2]) + float2(2.0);
                    }
                    int _40087 = _8956 ? 2 : 3;
                    int _37141;
                    float _37144;
                    _37144 = 0.0;
                    _37141 = 0;
                    float _37150;
                    for (; _37141 < _40087; _37144 = _37150, _37141++)
                    {
                        _37150 = _37144;
                        for (int _37147 = 0; _37147 < _40087; )
                        {
                            _37150 += ((_8904[_37147].x * _8904[_37141].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_8952 + float2(_8905[_37147].x, _8905[_37141].y)), _8894.xy, _8894.zw), _8857).xy, _8857));
                            _37147++;
                            continue;
                        }
                    }
                    _37151 = _37144 * (_8956 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _37152 = _37151;
                break;
            } while(false);
            float3 _37189;
            float _37192;
            if (_8696 > _416._m17[_37139])
            {
                float _8750 = (_8696 - _416._m17[_37139]) / (_416._m16[_37139] - _416._m17[_37139]);
                int _8752 = _37139 + 1;
                float3 _37190;
                float _37193;
                if (_8752 < _8688)
                {
                    float _37172;
                    do
                    {
                        float4 _9099 = _416._m14[_8752] * float4(in.m_3700 + (_6488 * _416._m18[_8752]), 1.0);
                        float _9102 = _9099.x;
                        bool _9103 = _9102 < 0.0;
                        bool _9110;
                        if (!_9103)
                        {
                            _9110 = _9102 > 1.0;
                        }
                        else
                        {
                            _9110 = _9103;
                        }
                        bool _9117;
                        if (!_9110)
                        {
                            _9117 = _9099.y < 0.0;
                        }
                        else
                        {
                            _9117 = _9110;
                        }
                        bool _9124;
                        if (!_9117)
                        {
                            _9124 = _9099.y > 1.0;
                        }
                        else
                        {
                            _9124 = _9117;
                        }
                        if (_9124)
                        {
                            _37172 = 1.0;
                            break;
                        }
                        float2 _9137 = float2(float(_8752 & 1), float(_8752 >> 1)) * _416._m23.xy;
                        float _9144 = fast::min(_9099.z, 1.0) - _416._m19[_8752];
                        float2 _9163 = _416._m22.xy * 0.5;
                        float2 _9168 = _9137 + (_9099.xy * _416._m23.xy);
                        float4 _9181 = float4(_9137 + _9163, (_9137 + _416._m23.xy) - _9163);
                        float _37171;
                        do
                        {
                            int _9207 = int(_416._m22.z);
                            if (_9207 <= 0)
                            {
                                _37171 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_9168, _9181.xy, _9181.zw), _9144).xy, _9144);
                                break;
                            }
                            float2 _9230 = (_9168 / _416._m22.xy) + float2(0.5);
                            float2 _9231 = floor(_9230);
                            float2 _9236 = _9230 - _9231;
                            float2 _9239 = _9231 - float2(0.5);
                            bool _9243 = _9207 == 1;
                            spvUnsafeArray<float2, 3> _9191;
                            spvUnsafeArray<float2, 3> _9192;
                            if (_9243)
                            {
                                float2 _9246 = _9236 * 2.0;
                                _9191[0] = float2(3.0) - _9246;
                                _9191[1] = float2(1.0) + _9246;
                                _9192[0] = ((float2(2.0) - _9236) / _9191[0]) - float2(1.0);
                                _9192[1] = (_9236 / _9191[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _9273 = _9236 * 3.0;
                                _9191[0] = float2(4.0) - _9273;
                                _9191[1] = float2(7.0);
                                _9191[2] = float2(1.0) + _9273;
                                _9192[0] = ((float2(3.0) - (_9236 * 2.0)) / _9191[0]) - float2(2.0);
                                _9192[1] = (float2(3.0) + _9236) / _9191[1];
                                _9192[2] = (_9236 / _9191[2]) + float2(2.0);
                            }
                            int _40089 = _9243 ? 2 : 3;
                            int _37161;
                            float _37164;
                            _37164 = 0.0;
                            _37161 = 0;
                            float _37170;
                            for (; _37161 < _40089; _37164 = _37170, _37161++)
                            {
                                _37170 = _37164;
                                for (int _37167 = 0; _37167 < _40089; )
                                {
                                    _37170 += ((_9191[_37167].x * _9191[_37161].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_9239 + float2(_9192[_37167].x, _9192[_37161].y)), _9181.xy, _9181.zw), _9144).xy, _9144));
                                    _37167++;
                                    continue;
                                }
                            }
                            _37171 = _37164 * (_9243 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _37172 = _37171;
                        break;
                    } while(false);
                    _37193 = mix(_37152, _37172, _8750);
                    _37190 = mix(_790[_37139], _790[_8752], float3(_8750));
                }
                else
                {
                    _37193 = mix(_37152, 1.0, _8750);
                    _37190 = _790[_37139];
                }
                _37192 = _37193;
                _37189 = _37190;
            }
            else
            {
                _37192 = _37152;
                _37189 = _790[_37139];
            }
            _37195 = select(float3(1.0), _37189, bool3(_416._m22.w > 0.5));
            _37194 = _37192;
            break;
        } while(false);
        _37728 = _37194;
        _37681 = _37227 * _37195;
    }
    else
    {
        _37728 = 1.0;
        _37681 = _37227;
    }
    float3 _6519 = _416._m5.xyz * _416._m4.w;
    float _37525;
    if (_3009._m6.w > 0.5)
    {
        _37525 = 1.0;
    }
    else
    {
        float4 _37524;
        if (_6242)
        {
            float4 _37448;
            if (_37001.x > 0.0)
            {
                _37448 = _6534.sample(_2666, _37017, gradient2d(_37033.xy, _37033.zw)) * _37001.x;
            }
            else
            {
                _37448 = float4(0.0);
            }
            float4 _37522;
            if (_37001.y > 0.0)
            {
                _37522 = _37448 + (_6534.sample(_2666, _37055, gradient2d(_37072.xy, _37072.zw)) * _37001.y);
            }
            else
            {
                _37522 = _37448;
            }
            float4 _37523;
            if (_37001.z > 0.0)
            {
                _37523 = _37522 + (_6534.sample(_2666, _37096, gradient2d(_37115.xy, _37115.zw)) * _37001.z);
            }
            else
            {
                _37523 = _37522;
            }
            _37524 = _37523;
        }
        else
        {
            _37524 = _6534.sample(_2666, _6238);
        }
        _37525 = 1.0 + (_3009._m4.w * (_37524.x - 1.0));
    }
    float _6551 = abs(in.m_3085.w);
    float _37738;
    if (_6551 > 0.0)
    {
        _37738 = _37525 * fast::min(_6551, 1.0);
    }
    else
    {
        _37738 = _37525;
    }
    float3 _38756;
    float3 _39334;
    if (!_6442)
    {
        float _6568 = dot(_37694, _6470);
        bool _6593 = _416._m29.x > 0.5;
        float3 _38731;
        if (_6593)
        {
            float _9485 = (_416._m29.z * _37694.x) - (_416._m29.w * _37694.z);
            float _9498 = (_416._m29.w * _37694.x) + (_416._m29.z * _37694.z);
            float _9516 = 1.09254801273345947265625 * _9485;
            spvUnsafeArray<float, 9> _34627 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _37694.y, 0.48860299587249755859375 * _9498, 0.48860299587249755859375 * _9485, _9516 * _37694.y, (1.09254801273345947265625 * _37694.y) * _9498, 0.3153919875621795654296875 * (((3.0 * _9498) * _9498) - 1.0), _9516 * _9498, 0.546274006366729736328125 * ((_9485 * _9485) - (_37694.y * _37694.y)) });
            spvUnsafeArray<float, 9> _9430 = _34627;
            float3 _38730;
            _38730 = float3(0.0);
            for (int _38729 = 0; _38729 < 9; )
            {
                _38730 += (_2664.read(uint2((int2(496, 256) + int2(_38729, 0))), 0).xyz * _9430[_38729]);
                _38729++;
                continue;
            }
            _38731 = fast::max(_38730, float3(0.0)) * _416._m29.y;
        }
        else
        {
            _38731 = mix(_416._m9.xyz, _416._m8.xyz, float3((_37694.y * 0.5) + 0.5)) * _416._m8.w;
        }
        float3 _6618 = (_37681 * ((_38731 * _37738) + ((_6519 * fast::max(_6568, 0.0)) * _37728))) + ((_6519 * ((powr(fast::max(dot(_37694, _6482), 0.0), _3009._m1.w) * _3009._m1.z) * step(0.0, _6568))) * _37728);
        float3 _38758;
        if (_416._m34.y > 0.5)
        {
            float3 _38742;
            if (_6593)
            {
                float _9631 = (_416._m29.z * _37694.x) - (_416._m29.w * _37694.z);
                float _9644 = (_416._m29.w * _37694.x) + (_416._m29.z * _37694.z);
                float _9662 = 1.09254801273345947265625 * _9631;
                spvUnsafeArray<float, 9> _34608 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _37694.y, 0.48860299587249755859375 * _9644, 0.48860299587249755859375 * _9631, _9662 * _37694.y, (1.09254801273345947265625 * _37694.y) * _9644, 0.3153919875621795654296875 * (((3.0 * _9644) * _9644) - 1.0), _9662 * _9644, 0.546274006366729736328125 * ((_9631 * _9631) - (_37694.y * _37694.y)) });
                spvUnsafeArray<float, 9> _9576 = _34608;
                float3 _38741;
                _38741 = float3(0.0);
                for (int _38740 = 0; _38740 < 9; )
                {
                    _38741 += (_2664.read(uint2((int2(496, 256) + int2(_38740, 0))), 0).xyz * _9576[_38740]);
                    _38740++;
                    continue;
                }
                _38742 = fast::max(_38741, float3(0.0)) * _416._m29.y;
            }
            else
            {
                _38742 = mix(_416._m9.xyz, _416._m8.xyz, float3((_37694.y * 0.5) + 0.5)) * _416._m8.w;
            }
            int _9839 = int(_416._m34.y);
            int _9842 = int(_416._m34.x);
            float3 _38748;
            _38748 = _38742;
            float3 _39863;
            for (int _38747 = 0; _38747 < _9839; _38748 = _39863, _38747++)
            {
                int _9854 = 8 * (_9842 + _38747);
                float4 _10063 = as_type<float4>(_1414._m0[_9854 + 3]);
                float4 _10107 = as_type<float4>(_1414._m0[_9854]);
                float4 _10113 = as_type<float4>(_1414._m0[_9854 + 1]);
                float4 _10119 = as_type<float4>(_1414._m0[_9854 + 2]);
                float3 _10081 = _10107.xyz;
                float _10085 = _10107.w;
                float3 _10088 = _10113.xyz;
                float _10092 = _10113.w;
                float3 _10095 = _10119.xyz;
                float _10099 = _10119.w;
                float3 _10101 = float3(dot(_10081, in.m_3700) + _10085, dot(_10088, in.m_3700) + _10092, dot(_10095, in.m_3700) + _10099);
                float3 _9863 = _10063.xyz;
                float _9865 = _10063.w;
                float _39728;
                do
                {
                    float3 _10131 = _9863 - abs(_10101);
                    float _10139 = fast::min(_10131.x, fast::min(_10131.y, _10131.z));
                    if (_10139 <= 0.0)
                    {
                        _39728 = 0.0;
                        break;
                    }
                    if (_9865 <= 0.0)
                    {
                        _39728 = 1.0;
                        break;
                    }
                    float _10151 = fast::min(_10139 / _9865, 1.0);
                    _39728 = (_10151 * _10151) * (3.0 - (2.0 * _10151));
                    break;
                } while(false);
                if (_39728 <= 0.0)
                {
                    _39863 = _38748;
                    continue;
                }
                float3 _9874 = as_type<float4>(_1414._m0[_9854 + 4]).xyz;
                float4 _10172 = as_type<float4>(_1414._m0[_9854 + 5]);
                int _10178 = int(((device uint*)&_1414._m0[_9854 + 6])[0u]);
                float _10188 = dot(_10081, _37694);
                float _10194 = dot(_10088, _37694);
                float _10200 = dot(_10095, _37694);
                float3 _10201 = float3(_10188, _10194, _10200);
                float3 _9894 = (in.m_3700 + (_37694 * _10172.x)) + (_6477 * _10172.y);
                float3 _9913 = fast::clamp((((float3(dot(_10081, _9894) + _10085, dot(_10088, _9894) + _10092, dot(_10095, _9894) + _10099) + _9863) / fast::max(_9863 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9874) - float3(0.5), float3(0.0), _9874 - float3(1.0));
                int3 _9915 = int3(_9874);
                int3 _9922 = min(int3(_9913), max((_9915 - int3(2)), int3(0)));
                float3 _9926 = _9913 - float3(_9922);
                float _10281 = 0.48860299587249755859375 * _10194;
                float _10284 = 0.48860299587249755859375 * _10200;
                float _10287 = 0.48860299587249755859375 * _10188;
                float _10292 = 1.09254801273345947265625 * _10188;
                float _10295 = _10292 * _10194;
                float _10301 = (1.09254801273345947265625 * _10194) * _10200;
                float _10309 = 0.3153919875621795654296875 * (((3.0 * _10200) * _10200) - 1.0);
                float _10315 = _10292 * _10200;
                float _10329 = 0.546274006366729736328125 * ((_10188 * _10188) - (_10194 * _10194));
                int3 _10348 = _9915 - int3(1);
                int3 _10349 = min(_9922, _10348);
                int _10354 = _9915.x;
                int _10358 = _9915.y;
                int _10366 = _10178 + ((_10349.x + (_10354 * (_10349.y + (_10358 * _10349.z)))) * 4);
                float3 _10369 = float3(1.0) - _9926;
                float3 _10387 = (((((float3(_10349) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _10397 = dot(_10387 * rsqrt(fast::max(dot(_10387, _10387), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                float _10400 = _10369.x;
                float _10402 = _10369.y;
                float _10403 = _10400 * _10402;
                float _10405 = _10369.z;
                int _10429 = _10366 + 3;
                float _10415 = ((_10403 * _10405) * ((0.25 * (_10397 * _10397)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_10429])[1u])).y > 0.5);
                int _10459 = _10366 + 1;
                int _10463 = _10366 + 2;
                float2 _10475 = float2(as_type<half2>(_1414._m0[_10366].y));
                float2 _10484 = float2(as_type<half2>(_1414._m0[_10459].x));
                float2 _10493 = float2(as_type<half2>(_1414._m0[_10459].w));
                float2 _10502 = float2(as_type<half2>(_1414._m0[_10463].z));
                float3 _10590 = (((((((float3(float2(as_type<half2>(_1414._m0[_10366].x)), _10475.x) * 0.2820949852466583251953125) + (float3(_10475.y, float2(as_type<half2>(_1414._m0[_10366].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_10366].w)), _10484.x) * _10284)) + (float3(_10484.y, float2(as_type<half2>(_1414._m0[_10459].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_10459].z)), _10493.x) * _10295)) + (float3(_10493.y, float2(as_type<half2>(_1414._m0[_10463].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_10463].y)), _10502.x) * _10309)) + (float3(_10502.y, float2(as_type<half2>(_1414._m0[_10463].w))) * _10315);
                int3 _10618 = min((_9922 + int3(1, 0, 0)), _10348);
                int _10635 = _10178 + ((_10618.x + (_10354 * (_10618.y + (_10358 * _10618.z)))) * 4);
                float3 _10656 = (((((float3(_10618) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _10666 = dot(_10656 * rsqrt(fast::max(dot(_10656, _10656), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                float _10672 = _9926.x * _10402;
                int _10698 = _10635 + 3;
                float _10684 = ((_10672 * _10405) * ((0.25 * (_10666 * _10666)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_10698])[1u])).y > 0.5);
                int _10728 = _10635 + 1;
                int _10732 = _10635 + 2;
                float2 _10744 = float2(as_type<half2>(_1414._m0[_10635].y));
                float2 _10753 = float2(as_type<half2>(_1414._m0[_10728].x));
                float2 _10762 = float2(as_type<half2>(_1414._m0[_10728].w));
                float2 _10771 = float2(as_type<half2>(_1414._m0[_10732].z));
                float3 _10859 = (((((((float3(float2(as_type<half2>(_1414._m0[_10635].x)), _10744.x) * 0.2820949852466583251953125) + (float3(_10744.y, float2(as_type<half2>(_1414._m0[_10635].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_10635].w)), _10753.x) * _10284)) + (float3(_10753.y, float2(as_type<half2>(_1414._m0[_10728].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_10728].z)), _10762.x) * _10295)) + (float3(_10762.y, float2(as_type<half2>(_1414._m0[_10732].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_10732].y)), _10771.x) * _10309)) + (float3(_10771.y, float2(as_type<half2>(_1414._m0[_10732].w))) * _10315);
                int3 _10887 = min((_9922 + int3(0, 1, 0)), _10348);
                int _10904 = _10178 + ((_10887.x + (_10354 * (_10887.y + (_10358 * _10887.z)))) * 4);
                float3 _10925 = (((((float3(_10887) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _10935 = dot(_10925 * rsqrt(fast::max(dot(_10925, _10925), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                float _10941 = _10400 * _9926.y;
                int _10967 = _10904 + 3;
                float _10953 = ((_10941 * _10405) * ((0.25 * (_10935 * _10935)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_10967])[1u])).y > 0.5);
                int _10997 = _10904 + 1;
                int _11001 = _10904 + 2;
                float2 _11013 = float2(as_type<half2>(_1414._m0[_10904].y));
                float2 _11022 = float2(as_type<half2>(_1414._m0[_10997].x));
                float2 _11031 = float2(as_type<half2>(_1414._m0[_10997].w));
                float2 _11040 = float2(as_type<half2>(_1414._m0[_11001].z));
                float3 _11128 = (((((((float3(float2(as_type<half2>(_1414._m0[_10904].x)), _11013.x) * 0.2820949852466583251953125) + (float3(_11013.y, float2(as_type<half2>(_1414._m0[_10904].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_10904].w)), _11022.x) * _10284)) + (float3(_11022.y, float2(as_type<half2>(_1414._m0[_10997].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_10997].z)), _11031.x) * _10295)) + (float3(_11031.y, float2(as_type<half2>(_1414._m0[_11001].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_11001].y)), _11040.x) * _10309)) + (float3(_11040.y, float2(as_type<half2>(_1414._m0[_11001].w))) * _10315);
                int3 _11156 = min((_9922 + int3(1, 1, 0)), _10348);
                int _11173 = _10178 + ((_11156.x + (_10354 * (_11156.y + (_10358 * _11156.z)))) * 4);
                float3 _11194 = (((((float3(_11156) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _11204 = dot(_11194 * rsqrt(fast::max(dot(_11194, _11194), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                float _11210 = _9926.x * _9926.y;
                int _11236 = _11173 + 3;
                float _11222 = ((_11210 * _10405) * ((0.25 * (_11204 * _11204)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11236])[1u])).y > 0.5);
                int _11266 = _11173 + 1;
                int _11270 = _11173 + 2;
                float2 _11282 = float2(as_type<half2>(_1414._m0[_11173].y));
                float2 _11291 = float2(as_type<half2>(_1414._m0[_11266].x));
                float2 _11300 = float2(as_type<half2>(_1414._m0[_11266].w));
                float2 _11309 = float2(as_type<half2>(_1414._m0[_11270].z));
                float3 _11397 = (((((((float3(float2(as_type<half2>(_1414._m0[_11173].x)), _11282.x) * 0.2820949852466583251953125) + (float3(_11282.y, float2(as_type<half2>(_1414._m0[_11173].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_11173].w)), _11291.x) * _10284)) + (float3(_11291.y, float2(as_type<half2>(_1414._m0[_11266].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_11266].z)), _11300.x) * _10295)) + (float3(_11300.y, float2(as_type<half2>(_1414._m0[_11270].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_11270].y)), _11309.x) * _10309)) + (float3(_11309.y, float2(as_type<half2>(_1414._m0[_11270].w))) * _10315);
                int3 _11425 = min((_9922 + int3(0, 0, 1)), _10348);
                int _11442 = _10178 + ((_11425.x + (_10354 * (_11425.y + (_10358 * _11425.z)))) * 4);
                float3 _11463 = (((((float3(_11425) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _11473 = dot(_11463 * rsqrt(fast::max(dot(_11463, _11463), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                int _11505 = _11442 + 3;
                float _11491 = ((_10403 * _9926.z) * ((0.25 * (_11473 * _11473)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11505])[1u])).y > 0.5);
                int _11535 = _11442 + 1;
                int _11539 = _11442 + 2;
                float2 _11551 = float2(as_type<half2>(_1414._m0[_11442].y));
                float2 _11560 = float2(as_type<half2>(_1414._m0[_11535].x));
                float2 _11569 = float2(as_type<half2>(_1414._m0[_11535].w));
                float2 _11578 = float2(as_type<half2>(_1414._m0[_11539].z));
                float3 _11666 = (((((((float3(float2(as_type<half2>(_1414._m0[_11442].x)), _11551.x) * 0.2820949852466583251953125) + (float3(_11551.y, float2(as_type<half2>(_1414._m0[_11442].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_11442].w)), _11560.x) * _10284)) + (float3(_11560.y, float2(as_type<half2>(_1414._m0[_11535].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_11535].z)), _11569.x) * _10295)) + (float3(_11569.y, float2(as_type<half2>(_1414._m0[_11539].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_11539].y)), _11578.x) * _10309)) + (float3(_11578.y, float2(as_type<half2>(_1414._m0[_11539].w))) * _10315);
                float4 _9993 = (((float4((_10590 + (float3(float2(as_type<half2>(_1414._m0[_10429].x)), float2(as_type<half2>(_1414._m0[_10429].y)).x) * _10329)) * _10415, _10415) + float4((_10859 + (float3(float2(as_type<half2>(_1414._m0[_10698].x)), float2(as_type<half2>(_1414._m0[_10698].y)).x) * _10329)) * _10684, _10684)) + float4((_11128 + (float3(float2(as_type<half2>(_1414._m0[_10967].x)), float2(as_type<half2>(_1414._m0[_10967].y)).x) * _10329)) * _10953, _10953)) + float4((_11397 + (float3(float2(as_type<half2>(_1414._m0[_11236].x)), float2(as_type<half2>(_1414._m0[_11236].y)).x) * _10329)) * _11222, _11222)) + float4((_11666 + (float3(float2(as_type<half2>(_1414._m0[_11505].x)), float2(as_type<half2>(_1414._m0[_11505].y)).x) * _10329)) * _11491, _11491);
                int3 _11694 = min((_9922 + int3(1, 0, 1)), _10348);
                int _11711 = _10178 + ((_11694.x + (_10354 * (_11694.y + (_10358 * _11694.z)))) * 4);
                float3 _11732 = (((((float3(_11694) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _11742 = dot(_11732 * rsqrt(fast::max(dot(_11732, _11732), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                int _11774 = _11711 + 3;
                float _11760 = ((_10672 * _9926.z) * ((0.25 * (_11742 * _11742)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_11774])[1u])).y > 0.5);
                int _11804 = _11711 + 1;
                int _11808 = _11711 + 2;
                float2 _11820 = float2(as_type<half2>(_1414._m0[_11711].y));
                float2 _11829 = float2(as_type<half2>(_1414._m0[_11804].x));
                float2 _11838 = float2(as_type<half2>(_1414._m0[_11804].w));
                float2 _11847 = float2(as_type<half2>(_1414._m0[_11808].z));
                float3 _11935 = (((((((float3(float2(as_type<half2>(_1414._m0[_11711].x)), _11820.x) * 0.2820949852466583251953125) + (float3(_11820.y, float2(as_type<half2>(_1414._m0[_11711].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_11711].w)), _11829.x) * _10284)) + (float3(_11829.y, float2(as_type<half2>(_1414._m0[_11804].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_11804].z)), _11838.x) * _10295)) + (float3(_11838.y, float2(as_type<half2>(_1414._m0[_11808].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_11808].y)), _11847.x) * _10309)) + (float3(_11847.y, float2(as_type<half2>(_1414._m0[_11808].w))) * _10315);
                int3 _11963 = min((_9922 + int3(0, 1, 1)), _10348);
                int _11980 = _10178 + ((_11963.x + (_10354 * (_11963.y + (_10358 * _11963.z)))) * 4);
                float3 _12001 = (((((float3(_11963) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _12011 = dot(_12001 * rsqrt(fast::max(dot(_12001, _12001), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                int _12043 = _11980 + 3;
                float _12029 = ((_10941 * _9926.z) * ((0.25 * (_12011 * _12011)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_12043])[1u])).y > 0.5);
                int _12073 = _11980 + 1;
                int _12077 = _11980 + 2;
                float2 _12089 = float2(as_type<half2>(_1414._m0[_11980].y));
                float2 _12098 = float2(as_type<half2>(_1414._m0[_12073].x));
                float2 _12107 = float2(as_type<half2>(_1414._m0[_12073].w));
                float2 _12116 = float2(as_type<half2>(_1414._m0[_12077].z));
                float3 _12204 = (((((((float3(float2(as_type<half2>(_1414._m0[_11980].x)), _12089.x) * 0.2820949852466583251953125) + (float3(_12089.y, float2(as_type<half2>(_1414._m0[_11980].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_11980].w)), _12098.x) * _10284)) + (float3(_12098.y, float2(as_type<half2>(_1414._m0[_12073].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_12073].z)), _12107.x) * _10295)) + (float3(_12107.y, float2(as_type<half2>(_1414._m0[_12077].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_12077].y)), _12116.x) * _10309)) + (float3(_12116.y, float2(as_type<half2>(_1414._m0[_12077].w))) * _10315);
                int3 _12232 = min((_9922 + int3(1)), _10348);
                int _12249 = _10178 + ((_12232.x + (_10354 * (_12232.y + (_10358 * _12232.z)))) * 4);
                float3 _12270 = (((((float3(_12232) + float3(0.5)) / _9874) * _9863) * 2.0) - _9863) - _10101;
                float _12280 = dot(_12270 * rsqrt(fast::max(dot(_12270, _12270), 1.0000000133514319600180897396058e-10)), _10201) + 1.0;
                int _12312 = _12249 + 3;
                float _12298 = ((_11210 * _9926.z) * ((0.25 * (_12280 * _12280)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_12312])[1u])).y > 0.5);
                int _12342 = _12249 + 1;
                int _12346 = _12249 + 2;
                float2 _12358 = float2(as_type<half2>(_1414._m0[_12249].y));
                float2 _12367 = float2(as_type<half2>(_1414._m0[_12342].x));
                float2 _12376 = float2(as_type<half2>(_1414._m0[_12342].w));
                float2 _12385 = float2(as_type<half2>(_1414._m0[_12346].z));
                float3 _12473 = (((((((float3(float2(as_type<half2>(_1414._m0[_12249].x)), _12358.x) * 0.2820949852466583251953125) + (float3(_12358.y, float2(as_type<half2>(_1414._m0[_12249].z))) * _10281)) + (float3(float2(as_type<half2>(_1414._m0[_12249].w)), _12367.x) * _10284)) + (float3(_12367.y, float2(as_type<half2>(_1414._m0[_12342].y))) * _10287)) + (float3(float2(as_type<half2>(_1414._m0[_12342].z)), _12376.x) * _10295)) + (float3(_12376.y, float2(as_type<half2>(_1414._m0[_12346].x))) * _10301)) + (float3(float2(as_type<half2>(_1414._m0[_12346].y)), _12385.x) * _10309)) + (float3(_12385.y, float2(as_type<half2>(_1414._m0[_12346].w))) * _10315);
                float4 _10032 = ((_9993 + float4((_11935 + (float3(float2(as_type<half2>(_1414._m0[_11774].x)), float2(as_type<half2>(_1414._m0[_11774].y)).x) * _10329)) * _11760, _11760)) + float4((_12204 + (float3(float2(as_type<half2>(_1414._m0[_12043].x)), float2(as_type<half2>(_1414._m0[_12043].y)).x) * _10329)) * _12029, _12029)) + float4((_12473 + (float3(float2(as_type<half2>(_1414._m0[_12312].x)), float2(as_type<half2>(_1414._m0[_12312].y)).x) * _10329)) * _12298, _12298);
                float _10036 = _10032.w;
                float3 _39864;
                if (_10036 > 9.9999997473787516355514526367188e-06)
                {
                    _39864 = mix(_38748, (fast::max(_10032.xyz, float3(0.0)) / float3(_10036)) * _10172.z, float3(_39728));
                }
                else
                {
                    _39864 = _38748;
                }
                _39863 = _39864;
            }
            _38758 = _6618 + ((_37681 * (_38748 - _38742)) * _37738);
        }
        else
        {
            _38758 = _6618;
        }
        float3 _38757;
        if (_416._m13.w > 0.5)
        {
            float2 _12511 = fast::clamp(floor(gl_FragCoord.xy * _416._m12.xy), float2(0.0), _416._m13.xy - float2(1.0));
            uint _12539 = uint((((fast::clamp(floor((log2(fast::max(dot(_416._m11.xyz, in.m_3700) + _416._m11.w, 9.9999999747524270787835121154785e-07)) * _416._m12.z) + _416._m12.w), 0.0, _416._m13.z - 1.0) * _416._m13.y) + _12511.y) * _416._m13.x) + _12511.x);
            uint _12541 = _12539 >> uint(2);
            uint _12543 = _12539 & 3u;
            uint _12547 = _3829._m0[_12541][_12543] & 65535u;
            uint _12549 = _3829._m0[_12541][_12543] >> uint(16);
            float3 _38759;
            _38759 = _38758;
            float3 _6735;
            spvUnsafeArray<float2, 3> _12957;
            spvUnsafeArray<float2, 3> _12958;
            spvUnsafeArray<float2, 3> _13170;
            spvUnsafeArray<float2, 3> _13171;
            for (uint _38755 = _12547; _38755 < (_12547 + _12549); _38759 = _6735, _38755++)
            {
                uint _12555 = _38755 / 3u;
                uint _12568 = (_3850._m0[_12555 >> uint(2)][_12555 & 3u] >> ((_38755 - (_12555 * 3u)) * 10u)) & 1023u;
                float3 _12585 = _3693._m0[_12568].xyz - in.m_3700;
                float _12588 = dot(_12585, _12585);
                float _12592 = _12588 * _3693._m0[_12568].w;
                float _12597 = fast::clamp(1.0 - (_12592 * _12592), 0.0, 1.0);
                float3 _12602 = _12585 * rsqrt(fast::max(_12588, 9.9999999392252902907785028219223e-09));
                float _12620 = fast::clamp((dot(-_12602, _3735._m0[_12568].xyz) * _3727._m0[_12568].w) + _3735._m0[_12568].w, 0.0, 1.0);
                float3 _12633 = _3727._m0[_12568].xyz * ((((_12597 * _12597) * _12620) * _12620) / fast::max(_12588, 9.9999997473787516355514526367188e-05));
                float3 _39693;
                if (_6493)
                {
                    float _39642;
                    do
                    {
                        uint _12669 = uint(_416._m21.z);
                        if (_12568 < _12669)
                        {
                            float _12691 = _416._m26[_12568].z * fast::max((_416._m15[_12568] * float4(in.m_3700, 1.0)).w, 0.0);
                            float4 _12715 = _416._m15[_12568] * float4((in.m_3700 + (_6488 * (_12691 * _416._m25.x))) + (_12602 * (_12691 * _416._m25.y)), 1.0);
                            float _12717 = _12715.w;
                            if (_12717 <= 0.0)
                            {
                                _39642 = 1.0;
                                break;
                            }
                            float3 _12726 = _12715.xyz / float3(_12717);
                            float _12728 = _12726.x;
                            bool _12729 = _12728 < 0.0;
                            bool _12736;
                            if (!_12729)
                            {
                                _12736 = _12728 > 1.0;
                            }
                            else
                            {
                                _12736 = _12729;
                            }
                            bool _12743;
                            if (!_12736)
                            {
                                _12743 = _12726.y < 0.0;
                            }
                            else
                            {
                                _12743 = _12736;
                            }
                            bool _12750;
                            if (!_12743)
                            {
                                _12750 = _12726.y > 1.0;
                            }
                            else
                            {
                                _12750 = _12743;
                            }
                            bool _12757;
                            if (!_12750)
                            {
                                _12757 = _12726.z > 1.0;
                            }
                            else
                            {
                                _12757 = _12750;
                            }
                            if (_12757)
                            {
                                _39642 = 1.0;
                                break;
                            }
                            float _12763 = _12726.z;
                            float2 _12929 = _416._m22.xy * 0.5;
                            float2 _12934 = _416._m26[_12568].xy + (_12726.xy * _416._m23.zw);
                            float4 _12947 = float4(_416._m26[_12568].xy + _12929, (_416._m26[_12568].xy + _416._m23.zw) - _12929);
                            float _39641;
                            do
                            {
                                int _12973 = int(_416._m22.z);
                                if (_12973 <= 0)
                                {
                                    float2 _12983 = fast::clamp(_12934, _12947.xy, _12947.zw);
                                    _39641 = spvDepthCast(_436).sample_compare(_436Smplr, float3(_12983, _12763).xy, _12763);
                                    break;
                                }
                                float2 _12996 = (_12934 / _416._m22.xy) + float2(0.5);
                                float2 _12997 = floor(_12996);
                                float2 _13002 = _12996 - _12997;
                                float2 _13005 = _12997 - float2(0.5);
                                bool _13009 = _12973 == 1;
                                if (_13009)
                                {
                                    float2 _13012 = _13002 * 2.0;
                                    _12957[0] = float2(3.0) - _13012;
                                    _12957[1] = float2(1.0) + _13012;
                                    _12958[0] = ((float2(2.0) - _13002) / _12957[0]) - float2(1.0);
                                    _12958[1] = (_13002 / _12957[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _13039 = _13002 * 3.0;
                                    _12957[0] = float2(4.0) - _13039;
                                    _12957[1] = float2(7.0);
                                    _12957[2] = float2(1.0) + _13039;
                                    _12958[0] = ((float2(3.0) - (_13002 * 2.0)) / _12957[0]) - float2(2.0);
                                    _12958[1] = (float2(3.0) + _13002) / _12957[1];
                                    _12958[2] = (_13002 / _12957[2]) + float2(2.0);
                                }
                                int _40093 = _13009 ? 2 : 3;
                                int _39631;
                                float _39634;
                                _39634 = 0.0;
                                _39631 = 0;
                                float _39640;
                                for (; _39631 < _40093; _39634 = _39640, _39631++)
                                {
                                    _39640 = _39634;
                                    for (int _39637 = 0; _39637 < _40093; )
                                    {
                                        _39640 += ((_12957[_39637].x * _12957[_39631].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_13005 + float2(_12958[_39637].x, _12958[_39631].y)), _12947.xy, _12947.zw), _12763).xy, _12763));
                                        _39637++;
                                        continue;
                                    }
                                }
                                _39641 = _39634 * (_13009 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _39642 = _39641;
                            break;
                        }
                        uint _12773 = _12568 - _12669;
                        if (_12773 >= uint(_416._m21.w))
                        {
                            _39642 = 1.0;
                            break;
                        }
                        float _12794 = _416._m27[_12773].w * length(in.m_3700 - _416._m27[_12773].xyz);
                        float3 _12812 = ((in.m_3700 + (_6488 * (_12794 * _416._m25.x))) + (_12602 * (_12794 * _416._m25.y))) - _416._m27[_12773].xyz;
                        float3 _12814 = abs(_12812);
                        float _12816 = _12814.x;
                        float _12818 = _12814.y;
                        bool _12819 = _12816 >= _12818;
                        bool _12827;
                        if (_12819)
                        {
                            _12827 = _12816 >= _12814.z;
                        }
                        else
                        {
                            _12827 = _12819;
                        }
                        float _39616;
                        int _39618;
                        if (_12827)
                        {
                            _39618 = (_12812.x > 0.0) ? 0 : 1;
                            _39616 = _12816;
                        }
                        else
                        {
                            float _12839 = _12814.z;
                            bool _12840 = _12818 >= _12839;
                            int _39619;
                            if (_12840)
                            {
                                _39619 = (_12812.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _39619 = (_12812.z > 0.0) ? 4 : 5;
                            }
                            _39618 = _39619;
                            _39616 = _12840 ? _12818 : _12839;
                        }
                        if (_39616 <= 0.0)
                        {
                            _39642 = 1.0;
                            break;
                        }
                        float2 _12877 = float2(dot(_12812, _1094[_39618]), dot(_12812, _1103[_39618])) / float2(_39616 * _416._m24.z);
                        float _12884 = _416._m28[_12773].z + (_416._m28[_12773].w / _39616);
                        if (_12884 > 1.0)
                        {
                            _39642 = 1.0;
                            break;
                        }
                        float2 _12902 = _416._m28[_12773].xy + (float2(float(spvSMod(_39618, 3)), float(_39618 / 3)) * _416._m24.xy);
                        float2 _13142 = _416._m22.xy * 0.5;
                        float2 _13147 = _12902 + (float2(0.5 + (0.5 * _12877.x), 0.5 - (0.5 * _12877.y)) * _416._m24.xy);
                        float4 _13160 = float4(_12902 + _13142, (_12902 + _416._m24.xy) - _13142);
                        float _39630;
                        do
                        {
                            int _13186 = int(_416._m22.z);
                            if (_13186 <= 0)
                            {
                                _39630 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_13147, _13160.xy, _13160.zw), _12884).xy, _12884);
                                break;
                            }
                            float2 _13209 = (_13147 / _416._m22.xy) + float2(0.5);
                            float2 _13210 = floor(_13209);
                            float2 _13215 = _13209 - _13210;
                            float2 _13218 = _13210 - float2(0.5);
                            bool _13222 = _13186 == 1;
                            if (_13222)
                            {
                                float2 _13225 = _13215 * 2.0;
                                _13170[0] = float2(3.0) - _13225;
                                _13170[1] = float2(1.0) + _13225;
                                _13171[0] = ((float2(2.0) - _13215) / _13170[0]) - float2(1.0);
                                _13171[1] = (_13215 / _13170[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _13252 = _13215 * 3.0;
                                _13170[0] = float2(4.0) - _13252;
                                _13170[1] = float2(7.0);
                                _13170[2] = float2(1.0) + _13252;
                                _13171[0] = ((float2(3.0) - (_13215 * 2.0)) / _13170[0]) - float2(2.0);
                                _13171[1] = (float2(3.0) + _13215) / _13170[1];
                                _13171[2] = (_13215 / _13170[2]) + float2(2.0);
                            }
                            int _40096 = _13222 ? 2 : 3;
                            int _39620;
                            float _39623;
                            _39623 = 0.0;
                            _39620 = 0;
                            float _39629;
                            for (; _39620 < _40096; _39623 = _39629, _39620++)
                            {
                                _39629 = _39623;
                                for (int _39626 = 0; _39626 < _40096; )
                                {
                                    _39629 += ((_13170[_39626].x * _13170[_39620].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_13218 + float2(_13171[_39626].x, _13171[_39620].y)), _13160.xy, _13160.zw), _12884).xy, _12884));
                                    _39626++;
                                    continue;
                                }
                            }
                            _39630 = _39623 * (_13222 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _39642 = _39630;
                        break;
                    } while(false);
                    _39693 = _12633 * _39642;
                }
                else
                {
                    _39693 = _12633;
                }
                float _6706 = dot(_37694, _12602);
                _6735 = _38759 + (((_37681 * fast::max(_6706, 0.0)) * _39693) + (_39693 * ((powr(fast::max(dot(_37694, fast::normalize(_12602 + _6477)), 0.0), _3009._m1.w) * _3009._m1.z) * step(0.0, _6706))));
            }
            _38757 = _38759;
        }
        else
        {
            _38757 = _38758;
        }
        _39334 = float3(0.0);
        _38756 = _38757;
    }
    else
    {
        float4 _37571;
        if (_6242)
        {
            float4 _37555;
            if (_37001.x > 0.0)
            {
                _37555 = _6744.sample(_2666, _37017, gradient2d(_37033.xy, _37033.zw)) * _37001.x;
            }
            else
            {
                _37555 = float4(0.0);
            }
            float4 _37569;
            if (_37001.y > 0.0)
            {
                _37569 = _37555 + (_6744.sample(_2666, _37055, gradient2d(_37072.xy, _37072.zw)) * _37001.y);
            }
            else
            {
                _37569 = _37555;
            }
            float4 _37570;
            if (_37001.z > 0.0)
            {
                _37570 = _37569 + (_6744.sample(_2666, _37096, gradient2d(_37115.xy, _37115.zw)) * _37001.z);
            }
            else
            {
                _37570 = _37569;
            }
            _37571 = _37570;
        }
        else
        {
            _37571 = _6744.sample(_2666, _6238);
        }
        float _6759 = fast::clamp(_3009._m4.x * _37571.z, 0.0, 1.0);
        float _6766 = fast::clamp(_3009._m4.y * _37571.y, 0.04500000178813934326171875, 1.0);
        float _37739;
        float _37740;
        if (_37586 > 0.0)
        {
            _37740 = mix(_6759, _37637.y, _37586);
            _37739 = mix(_6766, fast::max(_37637.x, 0.04500000178813934326171875), _37586);
        }
        else
        {
            _37740 = _6759;
            _37739 = _6766;
        }
        float3 _38760;
        float3 _39343;
        if (_3935._m1.z > 0.5)
        {
            float2 _13516 = (in.m_5662 - float2(0.5)) * 2.0;
            float _13518 = length(_13516);
            bool _13524 = _13518 > 1.0;
            float2 _38396;
            if (_13524)
            {
                _38396 = _13516 / float2(_13518);
            }
            else
            {
                _38396 = _13516;
            }
            float3 _14023;
            float3 _38397;
            do
            {
                float _13983 = asin(fast::min(length(_38396), 1.0));
                float _13986 = asin(fast::clamp(_3935._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _13990 = fast::min(_13983 / _13986, 1.0);
                float _13994 = 1.0 - (_13990 * _13990);
                float _14006 = precise::atan2(_38396.y, _38396.x + 9.999999717180685365747194737196e-10);
                float _14008 = sin(_13983);
                float _14010 = cos(_14006);
                float _14015 = sin(_14006);
                float _14018 = cos(_13983);
                float3 _14019 = float3(_14008 * _14010, _14008 * _14015, _14018);
                float _14022 = 1.0 + ((0.07999999821186065673828125 * _13994) * _13994);
                _14023 = _14019 * _14022;
                if (_13983 >= _13986)
                {
                    _38397 = _14019;
                    break;
                }
                _38397 = fast::normalize(_14019 + ((float3(_14018 * _14010, _14018 * _14015, -_14008) * (((0.319999992847442626953125 * _13990) * _13994) / _13986)) / float3(_14022)));
                break;
            } while(false);
            float3 _38398;
            if (_13524)
            {
                _38398 = float3(_38397.xy, -_38397.z);
            }
            else
            {
                _38398 = _38397;
            }
            float3 _38401;
            float3 _38402;
            float3 _38403;
            if (dot(in.m_3085.xyz, in.m_3085.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _13560 = fast::normalize(cross(_6488, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _38403 = _6488;
                _38402 = _13560;
                _38401 = cross(_13560, _6488);
            }
            else
            {
                float3 _13566 = fast::normalize(in.m_3085.xyz);
                float3 _13572 = _6488 - (_13566 * _38398.x);
                float _13574 = length(_13572);
                float2 _13582 = _38398.yz / float2(fast::max(length(_38398.yz), 9.9999999747524270787835121154785e-07));
                float3 _38399;
                if (_13574 > 9.9999999747524270787835121154785e-07)
                {
                    _38399 = _13572 / float3(_13574);
                }
                else
                {
                    _38399 = _6488;
                }
                float3 _13596 = cross(_13566, _38399);
                float _13598 = _13582.x;
                float _13602 = _13582.y;
                _38403 = (_38399 * _13602) + (_13596 * _13598);
                _38402 = (_38399 * _13598) - (_13596 * _13602);
                _38401 = _13566;
            }
            float _13628 = 1.08000004291534423828125 - _3935._m6.z;
            bool _13630 = _13518 < 1.0;
            bool _13637;
            if (_13630)
            {
                _13637 = _14023.z > _13628;
            }
            else
            {
                _13637 = _13630;
            }
            float3 _38408;
            float _38412;
            float _38414;
            if (_13637)
            {
                float3 _13642 = refract(-float3(dot(_6477, _38401), dot(_6477, _38402), dot(_6477, _38403)), _38398, 0.7485029697418212890625);
                float _13645 = _13642.z;
                float2 _38407;
                if (_13645 < (-0.001000000047497451305389404296875))
                {
                    _38407 = _14023.xy + (_13642.xy * ((_13628 - _14023.z) / _13645));
                }
                else
                {
                    _38407 = _13516;
                }
                float _13667 = length(_38407);
                float _13668 = smoothstep(_3935._m4.w - 0.0350000001490116119384765625, _3935._m4.w + 0.014999999664723873138427734375, _13667);
                float _14080 = _13667 / _3935._m4.w;
                float _14086 = precise::atan2(_38407.y, _38407.x + 9.999999717180685365747194737196e-10);
                float2 _14091 = float2(cos(_14086), sin(_14086));
                float3 _14098 = float3(_14091 * 26.0, _14080 * 2.2000000476837158203125);
                float3 _14183 = floor(_14098);
                float3 _14186 = _14098 - _14183;
                float3 _14194 = (_14186 * _14186) * (float3(3.0) - (_14186 * 2.0));
                uint3 _14261 = uint3(int3(_14183));
                uint _14274 = (((_14261.x * 1597334677u) ^ (_14261.y * 3812015801u)) ^ (_14261.z * 2798796415u)) * 1597334677u;
                uint3 _14289 = uint3(int3(_14183 + float3(1.0, 0.0, 0.0)));
                uint _14302 = (((_14289.x * 1597334677u) ^ (_14289.y * 3812015801u)) ^ (_14289.z * 2798796415u)) * 1597334677u;
                float _14203 = _14194.x;
                uint3 _14317 = uint3(int3(_14183 + float3(0.0, 1.0, 0.0)));
                uint _14330 = (((_14317.x * 1597334677u) ^ (_14317.y * 3812015801u)) ^ (_14317.z * 2798796415u)) * 1597334677u;
                uint3 _14345 = uint3(int3(_14183 + float3(1.0, 1.0, 0.0)));
                uint _14358 = (((_14345.x * 1597334677u) ^ (_14345.y * 3812015801u)) ^ (_14345.z * 2798796415u)) * 1597334677u;
                float _14219 = _14194.y;
                uint3 _14373 = uint3(int3(_14183 + float3(0.0, 0.0, 1.0)));
                uint _14386 = (((_14373.x * 1597334677u) ^ (_14373.y * 3812015801u)) ^ (_14373.z * 2798796415u)) * 1597334677u;
                uint3 _14401 = uint3(int3(_14183 + float3(1.0, 0.0, 1.0)));
                uint _14414 = (((_14401.x * 1597334677u) ^ (_14401.y * 3812015801u)) ^ (_14401.z * 2798796415u)) * 1597334677u;
                uint3 _14429 = uint3(int3(_14183 + float3(0.0, 1.0, 1.0)));
                uint _14442 = (((_14429.x * 1597334677u) ^ (_14429.y * 3812015801u)) ^ (_14429.z * 2798796415u)) * 1597334677u;
                uint3 _14457 = uint3(int3(_14183 + float3(1.0)));
                uint _14470 = (((_14457.x * 1597334677u) ^ (_14457.y * 3812015801u)) ^ (_14457.z * 2798796415u)) * 1597334677u;
                float3 _14108 = float3(_14091 * 61.0, (_14080 * 4.0) + 7.0);
                float3 _14496 = floor(_14108);
                float3 _14499 = _14108 - _14496;
                float3 _14507 = (_14499 * _14499) * (float3(3.0) - (_14499 * 2.0));
                uint3 _14574 = uint3(int3(_14496));
                uint _14587 = (((_14574.x * 1597334677u) ^ (_14574.y * 3812015801u)) ^ (_14574.z * 2798796415u)) * 1597334677u;
                uint3 _14602 = uint3(int3(_14496 + float3(1.0, 0.0, 0.0)));
                uint _14615 = (((_14602.x * 1597334677u) ^ (_14602.y * 3812015801u)) ^ (_14602.z * 2798796415u)) * 1597334677u;
                float _14516 = _14507.x;
                uint3 _14630 = uint3(int3(_14496 + float3(0.0, 1.0, 0.0)));
                uint _14643 = (((_14630.x * 1597334677u) ^ (_14630.y * 3812015801u)) ^ (_14630.z * 2798796415u)) * 1597334677u;
                uint3 _14658 = uint3(int3(_14496 + float3(1.0, 1.0, 0.0)));
                uint _14671 = (((_14658.x * 1597334677u) ^ (_14658.y * 3812015801u)) ^ (_14658.z * 2798796415u)) * 1597334677u;
                float _14532 = _14507.y;
                uint3 _14686 = uint3(int3(_14496 + float3(0.0, 0.0, 1.0)));
                uint _14699 = (((_14686.x * 1597334677u) ^ (_14686.y * 3812015801u)) ^ (_14686.z * 2798796415u)) * 1597334677u;
                uint3 _14714 = uint3(int3(_14496 + float3(1.0, 0.0, 1.0)));
                uint _14727 = (((_14714.x * 1597334677u) ^ (_14714.y * 3812015801u)) ^ (_14714.z * 2798796415u)) * 1597334677u;
                uint3 _14742 = uint3(int3(_14496 + float3(0.0, 1.0, 1.0)));
                uint _14755 = (((_14742.x * 1597334677u) ^ (_14742.y * 3812015801u)) ^ (_14742.z * 2798796415u)) * 1597334677u;
                uint3 _14770 = uint3(int3(_14496 + float3(1.0)));
                uint _14783 = (((_14770.x * 1597334677u) ^ (_14770.y * 3812015801u)) ^ (_14770.z * 2798796415u)) * 1597334677u;
                float3 _14119 = float3(_14091 * 9.0, (_14080 * 7.0) + 3.0);
                float3 _14809 = floor(_14119);
                float3 _14812 = _14119 - _14809;
                float3 _14820 = (_14812 * _14812) * (float3(3.0) - (_14812 * 2.0));
                uint3 _14887 = uint3(int3(_14809));
                uint _14900 = (((_14887.x * 1597334677u) ^ (_14887.y * 3812015801u)) ^ (_14887.z * 2798796415u)) * 1597334677u;
                uint3 _14915 = uint3(int3(_14809 + float3(1.0, 0.0, 0.0)));
                uint _14928 = (((_14915.x * 1597334677u) ^ (_14915.y * 3812015801u)) ^ (_14915.z * 2798796415u)) * 1597334677u;
                float _14829 = _14820.x;
                uint3 _14943 = uint3(int3(_14809 + float3(0.0, 1.0, 0.0)));
                uint _14956 = (((_14943.x * 1597334677u) ^ (_14943.y * 3812015801u)) ^ (_14943.z * 2798796415u)) * 1597334677u;
                uint3 _14971 = uint3(int3(_14809 + float3(1.0, 1.0, 0.0)));
                uint _14984 = (((_14971.x * 1597334677u) ^ (_14971.y * 3812015801u)) ^ (_14971.z * 2798796415u)) * 1597334677u;
                float _14845 = _14820.y;
                uint3 _14999 = uint3(int3(_14809 + float3(0.0, 0.0, 1.0)));
                uint _15012 = (((_14999.x * 1597334677u) ^ (_14999.y * 3812015801u)) ^ (_14999.z * 2798796415u)) * 1597334677u;
                uint3 _15027 = uint3(int3(_14809 + float3(1.0, 0.0, 1.0)));
                uint _15040 = (((_15027.x * 1597334677u) ^ (_15027.y * 3812015801u)) ^ (_15027.z * 2798796415u)) * 1597334677u;
                uint3 _15055 = uint3(int3(_14809 + float3(0.0, 1.0, 1.0)));
                uint _15068 = (((_15055.x * 1597334677u) ^ (_15055.y * 3812015801u)) ^ (_15055.z * 2798796415u)) * 1597334677u;
                uint3 _15083 = uint3(int3(_14809 + float3(1.0)));
                uint _15096 = (((_15083.x * 1597334677u) ^ (_15083.y * 3812015801u)) ^ (_15083.z * 2798796415u)) * 1597334677u;
                float _14123 = 1.10000002384185791015625 * ((mix(mix(mix(float((_14274 ^ (_14274 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14302 ^ (_14302 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14203), mix(float((_14330 ^ (_14330 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14358 ^ (_14358 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14203), _14219), mix(mix(float((_14386 ^ (_14386 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14414 ^ (_14414 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14203), mix(float((_14442 ^ (_14442 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14470 ^ (_14470 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14203), _14219), _14194.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_14587 ^ (_14587 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14615 ^ (_14615 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14516), mix(float((_14643 ^ (_14643 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14671 ^ (_14671 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14516), _14532), mix(mix(float((_14699 ^ (_14699 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14727 ^ (_14727 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14516), mix(float((_14755 ^ (_14755 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14783 ^ (_14783 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14516), _14532), _14507.z) * 0.3499999940395355224609375));
                float3 _14146 = mix((_3935._m4.xyz * (0.449999988079071044921875 + _14123)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_14900 ^ (_14900 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14928 ^ (_14928 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14829), mix(float((_14956 ^ (_14956 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_14984 ^ (_14984 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14829), _14845), mix(mix(float((_15012 ^ (_15012 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15040 ^ (_15040 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14829), mix(float((_15068 ^ (_15068 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15096 ^ (_15096 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _14829), _14845), _14820.z))), (_3935._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_14080 - (_3935._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _15126 = _13516 / float2(fast::max(_13518, 9.9999997473787516355514526367188e-05));
                float3 _15134 = float3(_15126 * 6.0, (_13518 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _15195 = floor(_15134);
                float3 _15198 = _15134 - _15195;
                float3 _15206 = (_15198 * _15198) * (float3(3.0) - (_15198 * 2.0));
                uint3 _15273 = uint3(int3(_15195));
                uint _15286 = (((_15273.x * 1597334677u) ^ (_15273.y * 3812015801u)) ^ (_15273.z * 2798796415u)) * 1597334677u;
                uint3 _15301 = uint3(int3(_15195 + float3(1.0, 0.0, 0.0)));
                uint _15314 = (((_15301.x * 1597334677u) ^ (_15301.y * 3812015801u)) ^ (_15301.z * 2798796415u)) * 1597334677u;
                float _15215 = _15206.x;
                uint3 _15329 = uint3(int3(_15195 + float3(0.0, 1.0, 0.0)));
                uint _15342 = (((_15329.x * 1597334677u) ^ (_15329.y * 3812015801u)) ^ (_15329.z * 2798796415u)) * 1597334677u;
                uint3 _15357 = uint3(int3(_15195 + float3(1.0, 1.0, 0.0)));
                uint _15370 = (((_15357.x * 1597334677u) ^ (_15357.y * 3812015801u)) ^ (_15357.z * 2798796415u)) * 1597334677u;
                float _15231 = _15206.y;
                uint3 _15385 = uint3(int3(_15195 + float3(0.0, 0.0, 1.0)));
                uint _15398 = (((_15385.x * 1597334677u) ^ (_15385.y * 3812015801u)) ^ (_15385.z * 2798796415u)) * 1597334677u;
                uint3 _15413 = uint3(int3(_15195 + float3(1.0, 0.0, 1.0)));
                uint _15426 = (((_15413.x * 1597334677u) ^ (_15413.y * 3812015801u)) ^ (_15413.z * 2798796415u)) * 1597334677u;
                uint3 _15441 = uint3(int3(_15195 + float3(0.0, 1.0, 1.0)));
                uint _15454 = (((_15441.x * 1597334677u) ^ (_15441.y * 3812015801u)) ^ (_15441.z * 2798796415u)) * 1597334677u;
                uint3 _15469 = uint3(int3(_15195 + float3(1.0)));
                uint _15482 = (((_15469.x * 1597334677u) ^ (_15469.y * 3812015801u)) ^ (_15469.z * 2798796415u)) * 1597334677u;
                float3 _15143 = float3(_15126 * 15.0, (_13518 * 5.0) + 9.30000019073486328125);
                float3 _15508 = floor(_15143);
                float3 _15511 = _15143 - _15508;
                float3 _15519 = (_15511 * _15511) * (float3(3.0) - (_15511 * 2.0));
                uint3 _15586 = uint3(int3(_15508));
                uint _15599 = (((_15586.x * 1597334677u) ^ (_15586.y * 3812015801u)) ^ (_15586.z * 2798796415u)) * 1597334677u;
                uint3 _15614 = uint3(int3(_15508 + float3(1.0, 0.0, 0.0)));
                uint _15627 = (((_15614.x * 1597334677u) ^ (_15614.y * 3812015801u)) ^ (_15614.z * 2798796415u)) * 1597334677u;
                float _15528 = _15519.x;
                uint3 _15642 = uint3(int3(_15508 + float3(0.0, 1.0, 0.0)));
                uint _15655 = (((_15642.x * 1597334677u) ^ (_15642.y * 3812015801u)) ^ (_15642.z * 2798796415u)) * 1597334677u;
                uint3 _15670 = uint3(int3(_15508 + float3(1.0, 1.0, 0.0)));
                uint _15683 = (((_15670.x * 1597334677u) ^ (_15670.y * 3812015801u)) ^ (_15670.z * 2798796415u)) * 1597334677u;
                float _15544 = _15519.y;
                uint3 _15698 = uint3(int3(_15508 + float3(0.0, 0.0, 1.0)));
                uint _15711 = (((_15698.x * 1597334677u) ^ (_15698.y * 3812015801u)) ^ (_15698.z * 2798796415u)) * 1597334677u;
                uint3 _15726 = uint3(int3(_15508 + float3(1.0, 0.0, 1.0)));
                uint _15739 = (((_15726.x * 1597334677u) ^ (_15726.y * 3812015801u)) ^ (_15726.z * 2798796415u)) * 1597334677u;
                uint3 _15754 = uint3(int3(_15508 + float3(0.0, 1.0, 1.0)));
                uint _15767 = (((_15754.x * 1597334677u) ^ (_15754.y * 3812015801u)) ^ (_15754.z * 2798796415u)) * 1597334677u;
                uint3 _15782 = uint3(int3(_15508 + float3(1.0)));
                uint _15795 = (((_15782.x * 1597334677u) ^ (_15782.y * 3812015801u)) ^ (_15782.z * 2798796415u)) * 1597334677u;
                float _15160 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_15599 ^ (_15599 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15627 ^ (_15627 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15528), mix(float((_15655 ^ (_15655 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15683 ^ (_15683 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15528), _15544), mix(mix(float((_15711 ^ (_15711 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15739 ^ (_15739 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15528), mix(float((_15767 ^ (_15767 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15795 ^ (_15795 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15528), _15544), _15519.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _13518);
                float _15169 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_15286 ^ (_15286 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15314 ^ (_15314 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15215), mix(float((_15342 ^ (_15342 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15370 ^ (_15370 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15215), _15231), mix(mix(float((_15398 ^ (_15398 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15426 ^ (_15426 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15215), mix(float((_15454 ^ (_15454 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15482 ^ (_15482 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15215), _15231), _15206.z)) - 1.0), 24.0) + _15160) * smoothstep(_3935._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _13518);
                _38414 = _13668;
                _38412 = 1.0 - _13668;
                _38408 = mix(mix(float3(0.0040000001899898052215576171875), _14146 * (1.0 - ((_3935._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _14080))), float3(smoothstep(_3935._m5.w - 0.02500000037252902984619140625, _3935._m5.w + 0.02500000037252902984619140625, _14080))), mix(_3935._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _13518))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_15169 * _3935._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3935._m6.x)), float3(_13668));
            }
            else
            {
                float2 _15825 = _13516 / float2(fast::max(_13518, 9.9999997473787516355514526367188e-05));
                float3 _15833 = float3(_15825 * 6.0, (_13518 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _15894 = floor(_15833);
                float3 _15897 = _15833 - _15894;
                float3 _15905 = (_15897 * _15897) * (float3(3.0) - (_15897 * 2.0));
                uint3 _15972 = uint3(int3(_15894));
                uint _15985 = (((_15972.x * 1597334677u) ^ (_15972.y * 3812015801u)) ^ (_15972.z * 2798796415u)) * 1597334677u;
                uint3 _16000 = uint3(int3(_15894 + float3(1.0, 0.0, 0.0)));
                uint _16013 = (((_16000.x * 1597334677u) ^ (_16000.y * 3812015801u)) ^ (_16000.z * 2798796415u)) * 1597334677u;
                float _15914 = _15905.x;
                uint3 _16028 = uint3(int3(_15894 + float3(0.0, 1.0, 0.0)));
                uint _16041 = (((_16028.x * 1597334677u) ^ (_16028.y * 3812015801u)) ^ (_16028.z * 2798796415u)) * 1597334677u;
                uint3 _16056 = uint3(int3(_15894 + float3(1.0, 1.0, 0.0)));
                uint _16069 = (((_16056.x * 1597334677u) ^ (_16056.y * 3812015801u)) ^ (_16056.z * 2798796415u)) * 1597334677u;
                float _15930 = _15905.y;
                uint3 _16084 = uint3(int3(_15894 + float3(0.0, 0.0, 1.0)));
                uint _16097 = (((_16084.x * 1597334677u) ^ (_16084.y * 3812015801u)) ^ (_16084.z * 2798796415u)) * 1597334677u;
                uint3 _16112 = uint3(int3(_15894 + float3(1.0, 0.0, 1.0)));
                uint _16125 = (((_16112.x * 1597334677u) ^ (_16112.y * 3812015801u)) ^ (_16112.z * 2798796415u)) * 1597334677u;
                uint3 _16140 = uint3(int3(_15894 + float3(0.0, 1.0, 1.0)));
                uint _16153 = (((_16140.x * 1597334677u) ^ (_16140.y * 3812015801u)) ^ (_16140.z * 2798796415u)) * 1597334677u;
                uint3 _16168 = uint3(int3(_15894 + float3(1.0)));
                uint _16181 = (((_16168.x * 1597334677u) ^ (_16168.y * 3812015801u)) ^ (_16168.z * 2798796415u)) * 1597334677u;
                float3 _15842 = float3(_15825 * 15.0, (_13518 * 5.0) + 9.30000019073486328125);
                float3 _16207 = floor(_15842);
                float3 _16210 = _15842 - _16207;
                float3 _16218 = (_16210 * _16210) * (float3(3.0) - (_16210 * 2.0));
                uint3 _16285 = uint3(int3(_16207));
                uint _16298 = (((_16285.x * 1597334677u) ^ (_16285.y * 3812015801u)) ^ (_16285.z * 2798796415u)) * 1597334677u;
                uint3 _16313 = uint3(int3(_16207 + float3(1.0, 0.0, 0.0)));
                uint _16326 = (((_16313.x * 1597334677u) ^ (_16313.y * 3812015801u)) ^ (_16313.z * 2798796415u)) * 1597334677u;
                float _16227 = _16218.x;
                uint3 _16341 = uint3(int3(_16207 + float3(0.0, 1.0, 0.0)));
                uint _16354 = (((_16341.x * 1597334677u) ^ (_16341.y * 3812015801u)) ^ (_16341.z * 2798796415u)) * 1597334677u;
                uint3 _16369 = uint3(int3(_16207 + float3(1.0, 1.0, 0.0)));
                uint _16382 = (((_16369.x * 1597334677u) ^ (_16369.y * 3812015801u)) ^ (_16369.z * 2798796415u)) * 1597334677u;
                float _16243 = _16218.y;
                uint3 _16397 = uint3(int3(_16207 + float3(0.0, 0.0, 1.0)));
                uint _16410 = (((_16397.x * 1597334677u) ^ (_16397.y * 3812015801u)) ^ (_16397.z * 2798796415u)) * 1597334677u;
                uint3 _16425 = uint3(int3(_16207 + float3(1.0, 0.0, 1.0)));
                uint _16438 = (((_16425.x * 1597334677u) ^ (_16425.y * 3812015801u)) ^ (_16425.z * 2798796415u)) * 1597334677u;
                uint3 _16453 = uint3(int3(_16207 + float3(0.0, 1.0, 1.0)));
                uint _16466 = (((_16453.x * 1597334677u) ^ (_16453.y * 3812015801u)) ^ (_16453.z * 2798796415u)) * 1597334677u;
                uint3 _16481 = uint3(int3(_16207 + float3(1.0)));
                uint _16494 = (((_16481.x * 1597334677u) ^ (_16481.y * 3812015801u)) ^ (_16481.z * 2798796415u)) * 1597334677u;
                float _15859 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_16298 ^ (_16298 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16326 ^ (_16326 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16227), mix(float((_16354 ^ (_16354 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16382 ^ (_16382 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16227), _16243), mix(mix(float((_16410 ^ (_16410 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16438 ^ (_16438 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16227), mix(float((_16466 ^ (_16466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16494 ^ (_16494 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16227), _16243), _16218.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _13518);
                float _15868 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_15985 ^ (_15985 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16013 ^ (_16013 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15914), mix(float((_16041 ^ (_16041 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16069 ^ (_16069 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15914), _15930), mix(mix(float((_16097 ^ (_16097 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16125 ^ (_16125 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15914), mix(float((_16153 ^ (_16153 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16181 ^ (_16181 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15914), _15930), _15905.z)) - 1.0), 24.0) + _15859) * smoothstep(_3935._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _13518);
                _38414 = 1.0;
                _38412 = 0.0;
                _38408 = mix(_3935._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _13518))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_15868 * _3935._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3935._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3935._m4.w, _3935._m4.w + 0.070000000298023223876953125, _13518))));
            }
            float _13728 = _13516.y;
            float _13743 = _13524 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_13516.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _13728)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_13728))));
            float _13745 = mix(1.0, _13743, 0.60000002384185791015625);
            float _13748 = dot(_6488, _6470);
            float3 _13782 = mix(_6488, _38403, float3(_38412));
            float3 _13786 = reflect(-_6477, _6488);
            bool _16519 = _416._m29.x > 0.5;
            float3 _38432;
            float3 _38442;
            if (_16519)
            {
                float _16606 = _13782.x;
                float _16611 = _13782.z;
                float _16613 = (_416._m29.z * _16606) - (_416._m29.w * _16611);
                float _16615 = _13782.y;
                float _16626 = (_416._m29.w * _16606) + (_416._m29.z * _16611);
                float _16644 = 1.09254801273345947265625 * _16613;
                spvUnsafeArray<float, 9> _34470 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _16615, 0.48860299587249755859375 * _16626, 0.48860299587249755859375 * _16613, _16644 * _16615, (1.09254801273345947265625 * _16615) * _16626, 0.3153919875621795654296875 * (((3.0 * _16626) * _16626) - 1.0), _16644 * _16626, 0.546274006366729736328125 * ((_16613 * _16613) - (_16615 * _16615)) });
                spvUnsafeArray<float, 9> _16558 = _34470;
                float3 _38417;
                _38417 = float3(0.0);
                for (int _38416 = 0; _38416 < 9; )
                {
                    _38417 += (_2664.read(uint2((int2(496, 256) + int2(_38416, 0))), 0).xyz * _16558[_38416]);
                    _38416++;
                    continue;
                }
                float _16739 = _13786.x;
                float _16744 = _13786.z;
                float2 _16776 = float2((precise::atan2((_416._m29.z * _16739) - (_416._m29.w * _16744), -((_416._m29.w * _16739) + (_416._m29.z * _16744))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_13786.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _16797 = (_16776 * float2(512.0, 256.0)) - float2(0.5);
                float2 _16799 = floor(_16797);
                float2 _16802 = _16797 - _16799;
                int _16805 = int(_16799.x);
                int _16808 = int(_16799.y);
                int _38418;
                if (_16805 < 0)
                {
                    _38418 = _16805 + 512;
                }
                else
                {
                    _38418 = _16805;
                }
                int _38419;
                if (_38418 >= 512)
                {
                    _38419 = _38418 - 512;
                }
                else
                {
                    _38419 = _38418;
                }
                int _16828 = _38419 + 1;
                int _40097 = (_16828 == 512) ? 0 : _16828;
                int _16843 = min((_16808 + 1), 255);
                int _16845 = max(_16808, 0);
                float3 _16898 = float3(_16802.x);
                float2 _16930 = (_16776 * float2(256.0, 128.0)) - float2(0.5);
                float2 _16932 = floor(_16930);
                float2 _16935 = _16930 - _16932;
                int _16938 = int(_16932.x);
                int _16941 = int(_16932.y);
                int _38425;
                if (_16938 < 0)
                {
                    _38425 = _16938 + 256;
                }
                else
                {
                    _38425 = _16938;
                }
                int _38426;
                if (_38425 >= 256)
                {
                    _38426 = _38425 - 256;
                }
                else
                {
                    _38426 = _38425;
                }
                int _16961 = _38426 + 1;
                int _40098 = (_16961 == 256) ? 0 : _16961;
                int _16976 = min((_16941 + 1), 127);
                int _16978 = max(_16941, 0);
                float3 _17031 = float3(_16935.x);
                _38442 = mix(mix(mix(_2664.read(uint2(int2(_38419, _16845)), 0).xyz, _2664.read(uint2(int2(_40097, _16845)), 0).xyz, _16898), mix(_2664.read(uint2(int2(_38419, _16843)), 0).xyz, _2664.read(uint2(int2(_40097, _16843)), 0).xyz, _16898), float3(_16802.y)), mix(mix(_2664.read(uint2((int2(0, 256) + int2(_38426, _16978))), 0).xyz, _2664.read(uint2((int2(0, 256) + int2(_40098, _16978))), 0).xyz, _17031), mix(_2664.read(uint2((int2(0, 256) + int2(_38426, _16976))), 0).xyz, _2664.read(uint2((int2(0, 256) + int2(_40098, _16976))), 0).xyz, _17031), float3(_16935.y)), float3(0.3499999940395355224609375)) * _416._m29.y;
                _38432 = fast::max(_38417, float3(0.0)) * _416._m29.y;
            }
            else
            {
                float3 _17059 = mix(_416._m9.xyz, _416._m8.xyz, float3((_13782.y * 0.5) + 0.5)) * _416._m8.w;
                _38442 = mix(mix(_416._m9.xyz, _416._m8.xyz, float3((_13786.y * 0.5) + 0.5)) * _416._m8.w, _17059, float3(0.070000000298023223876953125));
                _38432 = _17059;
            }
            float3 _38533;
            if (_416._m34.y > 0.5)
            {
                int _17196 = int(_416._m34.y);
                int _17199 = int(_416._m34.x);
                float3 _38440;
                _38440 = _38432;
                float3 _39841;
                for (int _38439 = 0; _38439 < _17196; _38440 = _39841, _38439++)
                {
                    int _17211 = 8 * (_17199 + _38439);
                    float4 _17420 = as_type<float4>(_1414._m0[_17211 + 3]);
                    float4 _17464 = as_type<float4>(_1414._m0[_17211]);
                    float4 _17470 = as_type<float4>(_1414._m0[_17211 + 1]);
                    float4 _17476 = as_type<float4>(_1414._m0[_17211 + 2]);
                    float3 _17438 = _17464.xyz;
                    float _17442 = _17464.w;
                    float3 _17445 = _17470.xyz;
                    float _17449 = _17470.w;
                    float3 _17452 = _17476.xyz;
                    float _17456 = _17476.w;
                    float3 _17458 = float3(dot(_17438, in.m_3700) + _17442, dot(_17445, in.m_3700) + _17449, dot(_17452, in.m_3700) + _17456);
                    float3 _17220 = _17420.xyz;
                    float _17222 = _17420.w;
                    float _38724;
                    do
                    {
                        float3 _17488 = _17220 - abs(_17458);
                        float _17496 = fast::min(_17488.x, fast::min(_17488.y, _17488.z));
                        if (_17496 <= 0.0)
                        {
                            _38724 = 0.0;
                            break;
                        }
                        if (_17222 <= 0.0)
                        {
                            _38724 = 1.0;
                            break;
                        }
                        float _17508 = fast::min(_17496 / _17222, 1.0);
                        _38724 = (_17508 * _17508) * (3.0 - (2.0 * _17508));
                        break;
                    } while(false);
                    if (_38724 <= 0.0)
                    {
                        _39841 = _38440;
                        continue;
                    }
                    float3 _17231 = as_type<float4>(_1414._m0[_17211 + 4]).xyz;
                    float4 _17529 = as_type<float4>(_1414._m0[_17211 + 5]);
                    int _17535 = int(((device uint*)&_1414._m0[_17211 + 6])[0u]);
                    float _17545 = dot(_17438, _13782);
                    float _17551 = dot(_17445, _13782);
                    float _17557 = dot(_17452, _13782);
                    float3 _17558 = float3(_17545, _17551, _17557);
                    float3 _17251 = (in.m_3700 + (_13782 * _17529.x)) + (_6477 * _17529.y);
                    float3 _17270 = fast::clamp((((float3(dot(_17438, _17251) + _17442, dot(_17445, _17251) + _17449, dot(_17452, _17251) + _17456) + _17220) / fast::max(_17220 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _17231) - float3(0.5), float3(0.0), _17231 - float3(1.0));
                    int3 _17272 = int3(_17231);
                    int3 _17279 = min(int3(_17270), max((_17272 - int3(2)), int3(0)));
                    float3 _17283 = _17270 - float3(_17279);
                    float _17638 = 0.48860299587249755859375 * _17551;
                    float _17641 = 0.48860299587249755859375 * _17557;
                    float _17644 = 0.48860299587249755859375 * _17545;
                    float _17649 = 1.09254801273345947265625 * _17545;
                    float _17652 = _17649 * _17551;
                    float _17658 = (1.09254801273345947265625 * _17551) * _17557;
                    float _17666 = 0.3153919875621795654296875 * (((3.0 * _17557) * _17557) - 1.0);
                    float _17672 = _17649 * _17557;
                    float _17686 = 0.546274006366729736328125 * ((_17545 * _17545) - (_17551 * _17551));
                    int3 _17705 = _17272 - int3(1);
                    int3 _17706 = min(_17279, _17705);
                    int _17711 = _17272.x;
                    int _17715 = _17272.y;
                    int _17723 = _17535 + ((_17706.x + (_17711 * (_17706.y + (_17715 * _17706.z)))) * 4);
                    float3 _17726 = float3(1.0) - _17283;
                    float3 _17744 = (((((float3(_17706) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _17754 = dot(_17744 * rsqrt(fast::max(dot(_17744, _17744), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    float _17757 = _17726.x;
                    float _17759 = _17726.y;
                    float _17760 = _17757 * _17759;
                    float _17762 = _17726.z;
                    int _17786 = _17723 + 3;
                    float _17772 = ((_17760 * _17762) * ((0.25 * (_17754 * _17754)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_17786])[1u])).y > 0.5);
                    int _17816 = _17723 + 1;
                    int _17820 = _17723 + 2;
                    float2 _17832 = float2(as_type<half2>(_1414._m0[_17723].y));
                    float2 _17841 = float2(as_type<half2>(_1414._m0[_17816].x));
                    float2 _17850 = float2(as_type<half2>(_1414._m0[_17816].w));
                    float2 _17859 = float2(as_type<half2>(_1414._m0[_17820].z));
                    float3 _17947 = (((((((float3(float2(as_type<half2>(_1414._m0[_17723].x)), _17832.x) * 0.2820949852466583251953125) + (float3(_17832.y, float2(as_type<half2>(_1414._m0[_17723].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_17723].w)), _17841.x) * _17641)) + (float3(_17841.y, float2(as_type<half2>(_1414._m0[_17816].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_17816].z)), _17850.x) * _17652)) + (float3(_17850.y, float2(as_type<half2>(_1414._m0[_17820].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_17820].y)), _17859.x) * _17666)) + (float3(_17859.y, float2(as_type<half2>(_1414._m0[_17820].w))) * _17672);
                    int3 _17975 = min((_17279 + int3(1, 0, 0)), _17705);
                    int _17992 = _17535 + ((_17975.x + (_17711 * (_17975.y + (_17715 * _17975.z)))) * 4);
                    float3 _18013 = (((((float3(_17975) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _18023 = dot(_18013 * rsqrt(fast::max(dot(_18013, _18013), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    float _18026 = _17283.x;
                    float _18029 = _18026 * _17759;
                    int _18055 = _17992 + 3;
                    float _18041 = ((_18029 * _17762) * ((0.25 * (_18023 * _18023)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18055])[1u])).y > 0.5);
                    int _18085 = _17992 + 1;
                    int _18089 = _17992 + 2;
                    float2 _18101 = float2(as_type<half2>(_1414._m0[_17992].y));
                    float2 _18110 = float2(as_type<half2>(_1414._m0[_18085].x));
                    float2 _18119 = float2(as_type<half2>(_1414._m0[_18085].w));
                    float2 _18128 = float2(as_type<half2>(_1414._m0[_18089].z));
                    float3 _18216 = (((((((float3(float2(as_type<half2>(_1414._m0[_17992].x)), _18101.x) * 0.2820949852466583251953125) + (float3(_18101.y, float2(as_type<half2>(_1414._m0[_17992].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_17992].w)), _18110.x) * _17641)) + (float3(_18110.y, float2(as_type<half2>(_1414._m0[_18085].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_18085].z)), _18119.x) * _17652)) + (float3(_18119.y, float2(as_type<half2>(_1414._m0[_18089].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_18089].y)), _18128.x) * _17666)) + (float3(_18128.y, float2(as_type<half2>(_1414._m0[_18089].w))) * _17672);
                    int3 _18244 = min((_17279 + int3(0, 1, 0)), _17705);
                    int _18261 = _17535 + ((_18244.x + (_17711 * (_18244.y + (_17715 * _18244.z)))) * 4);
                    float3 _18282 = (((((float3(_18244) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _18292 = dot(_18282 * rsqrt(fast::max(dot(_18282, _18282), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    float _18297 = _17283.y;
                    float _18298 = _17757 * _18297;
                    int _18324 = _18261 + 3;
                    float _18310 = ((_18298 * _17762) * ((0.25 * (_18292 * _18292)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18324])[1u])).y > 0.5);
                    int _18354 = _18261 + 1;
                    int _18358 = _18261 + 2;
                    float2 _18370 = float2(as_type<half2>(_1414._m0[_18261].y));
                    float2 _18379 = float2(as_type<half2>(_1414._m0[_18354].x));
                    float2 _18388 = float2(as_type<half2>(_1414._m0[_18354].w));
                    float2 _18397 = float2(as_type<half2>(_1414._m0[_18358].z));
                    float3 _18485 = (((((((float3(float2(as_type<half2>(_1414._m0[_18261].x)), _18370.x) * 0.2820949852466583251953125) + (float3(_18370.y, float2(as_type<half2>(_1414._m0[_18261].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_18261].w)), _18379.x) * _17641)) + (float3(_18379.y, float2(as_type<half2>(_1414._m0[_18354].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_18354].z)), _18388.x) * _17652)) + (float3(_18388.y, float2(as_type<half2>(_1414._m0[_18358].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_18358].y)), _18397.x) * _17666)) + (float3(_18397.y, float2(as_type<half2>(_1414._m0[_18358].w))) * _17672);
                    int3 _18513 = min((_17279 + int3(1, 1, 0)), _17705);
                    int _18530 = _17535 + ((_18513.x + (_17711 * (_18513.y + (_17715 * _18513.z)))) * 4);
                    float3 _18551 = (((((float3(_18513) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _18561 = dot(_18551 * rsqrt(fast::max(dot(_18551, _18551), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    float _18567 = _18026 * _18297;
                    int _18593 = _18530 + 3;
                    float _18579 = ((_18567 * _17762) * ((0.25 * (_18561 * _18561)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18593])[1u])).y > 0.5);
                    int _18623 = _18530 + 1;
                    int _18627 = _18530 + 2;
                    float2 _18639 = float2(as_type<half2>(_1414._m0[_18530].y));
                    float2 _18648 = float2(as_type<half2>(_1414._m0[_18623].x));
                    float2 _18657 = float2(as_type<half2>(_1414._m0[_18623].w));
                    float2 _18666 = float2(as_type<half2>(_1414._m0[_18627].z));
                    float3 _18754 = (((((((float3(float2(as_type<half2>(_1414._m0[_18530].x)), _18639.x) * 0.2820949852466583251953125) + (float3(_18639.y, float2(as_type<half2>(_1414._m0[_18530].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_18530].w)), _18648.x) * _17641)) + (float3(_18648.y, float2(as_type<half2>(_1414._m0[_18623].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_18623].z)), _18657.x) * _17652)) + (float3(_18657.y, float2(as_type<half2>(_1414._m0[_18627].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_18627].y)), _18666.x) * _17666)) + (float3(_18666.y, float2(as_type<half2>(_1414._m0[_18627].w))) * _17672);
                    int3 _18782 = min((_17279 + int3(0, 0, 1)), _17705);
                    int _18799 = _17535 + ((_18782.x + (_17711 * (_18782.y + (_17715 * _18782.z)))) * 4);
                    float3 _18820 = (((((float3(_18782) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _18830 = dot(_18820 * rsqrt(fast::max(dot(_18820, _18820), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    float _18838 = _17283.z;
                    int _18862 = _18799 + 3;
                    float _18848 = ((_17760 * _18838) * ((0.25 * (_18830 * _18830)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_18862])[1u])).y > 0.5);
                    int _18892 = _18799 + 1;
                    int _18896 = _18799 + 2;
                    float2 _18908 = float2(as_type<half2>(_1414._m0[_18799].y));
                    float2 _18917 = float2(as_type<half2>(_1414._m0[_18892].x));
                    float2 _18926 = float2(as_type<half2>(_1414._m0[_18892].w));
                    float2 _18935 = float2(as_type<half2>(_1414._m0[_18896].z));
                    float3 _19023 = (((((((float3(float2(as_type<half2>(_1414._m0[_18799].x)), _18908.x) * 0.2820949852466583251953125) + (float3(_18908.y, float2(as_type<half2>(_1414._m0[_18799].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_18799].w)), _18917.x) * _17641)) + (float3(_18917.y, float2(as_type<half2>(_1414._m0[_18892].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_18892].z)), _18926.x) * _17652)) + (float3(_18926.y, float2(as_type<half2>(_1414._m0[_18896].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_18896].y)), _18935.x) * _17666)) + (float3(_18935.y, float2(as_type<half2>(_1414._m0[_18896].w))) * _17672);
                    float4 _17350 = (((float4((_17947 + (float3(float2(as_type<half2>(_1414._m0[_17786].x)), float2(as_type<half2>(_1414._m0[_17786].y)).x) * _17686)) * _17772, _17772) + float4((_18216 + (float3(float2(as_type<half2>(_1414._m0[_18055].x)), float2(as_type<half2>(_1414._m0[_18055].y)).x) * _17686)) * _18041, _18041)) + float4((_18485 + (float3(float2(as_type<half2>(_1414._m0[_18324].x)), float2(as_type<half2>(_1414._m0[_18324].y)).x) * _17686)) * _18310, _18310)) + float4((_18754 + (float3(float2(as_type<half2>(_1414._m0[_18593].x)), float2(as_type<half2>(_1414._m0[_18593].y)).x) * _17686)) * _18579, _18579)) + float4((_19023 + (float3(float2(as_type<half2>(_1414._m0[_18862].x)), float2(as_type<half2>(_1414._m0[_18862].y)).x) * _17686)) * _18848, _18848);
                    int3 _19051 = min((_17279 + int3(1, 0, 1)), _17705);
                    int _19068 = _17535 + ((_19051.x + (_17711 * (_19051.y + (_17715 * _19051.z)))) * 4);
                    float3 _19089 = (((((float3(_19051) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _19099 = dot(_19089 * rsqrt(fast::max(dot(_19089, _19089), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    int _19131 = _19068 + 3;
                    float _19117 = ((_18029 * _18838) * ((0.25 * (_19099 * _19099)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19131])[1u])).y > 0.5);
                    int _19161 = _19068 + 1;
                    int _19165 = _19068 + 2;
                    float2 _19177 = float2(as_type<half2>(_1414._m0[_19068].y));
                    float2 _19186 = float2(as_type<half2>(_1414._m0[_19161].x));
                    float2 _19195 = float2(as_type<half2>(_1414._m0[_19161].w));
                    float2 _19204 = float2(as_type<half2>(_1414._m0[_19165].z));
                    float3 _19292 = (((((((float3(float2(as_type<half2>(_1414._m0[_19068].x)), _19177.x) * 0.2820949852466583251953125) + (float3(_19177.y, float2(as_type<half2>(_1414._m0[_19068].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_19068].w)), _19186.x) * _17641)) + (float3(_19186.y, float2(as_type<half2>(_1414._m0[_19161].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_19161].z)), _19195.x) * _17652)) + (float3(_19195.y, float2(as_type<half2>(_1414._m0[_19165].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_19165].y)), _19204.x) * _17666)) + (float3(_19204.y, float2(as_type<half2>(_1414._m0[_19165].w))) * _17672);
                    int3 _19320 = min((_17279 + int3(0, 1, 1)), _17705);
                    int _19337 = _17535 + ((_19320.x + (_17711 * (_19320.y + (_17715 * _19320.z)))) * 4);
                    float3 _19358 = (((((float3(_19320) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _19368 = dot(_19358 * rsqrt(fast::max(dot(_19358, _19358), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    int _19400 = _19337 + 3;
                    float _19386 = ((_18298 * _18838) * ((0.25 * (_19368 * _19368)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19400])[1u])).y > 0.5);
                    int _19430 = _19337 + 1;
                    int _19434 = _19337 + 2;
                    float2 _19446 = float2(as_type<half2>(_1414._m0[_19337].y));
                    float2 _19455 = float2(as_type<half2>(_1414._m0[_19430].x));
                    float2 _19464 = float2(as_type<half2>(_1414._m0[_19430].w));
                    float2 _19473 = float2(as_type<half2>(_1414._m0[_19434].z));
                    float3 _19561 = (((((((float3(float2(as_type<half2>(_1414._m0[_19337].x)), _19446.x) * 0.2820949852466583251953125) + (float3(_19446.y, float2(as_type<half2>(_1414._m0[_19337].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_19337].w)), _19455.x) * _17641)) + (float3(_19455.y, float2(as_type<half2>(_1414._m0[_19430].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_19430].z)), _19464.x) * _17652)) + (float3(_19464.y, float2(as_type<half2>(_1414._m0[_19434].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_19434].y)), _19473.x) * _17666)) + (float3(_19473.y, float2(as_type<half2>(_1414._m0[_19434].w))) * _17672);
                    int3 _19589 = min((_17279 + int3(1)), _17705);
                    int _19606 = _17535 + ((_19589.x + (_17711 * (_19589.y + (_17715 * _19589.z)))) * 4);
                    float3 _19627 = (((((float3(_19589) + float3(0.5)) / _17231) * _17220) * 2.0) - _17220) - _17458;
                    float _19637 = dot(_19627 * rsqrt(fast::max(dot(_19627, _19627), 1.0000000133514319600180897396058e-10)), _17558) + 1.0;
                    int _19669 = _19606 + 3;
                    float _19655 = ((_18567 * _18838) * ((0.25 * (_19637 * _19637)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_19669])[1u])).y > 0.5);
                    int _19699 = _19606 + 1;
                    int _19703 = _19606 + 2;
                    float2 _19715 = float2(as_type<half2>(_1414._m0[_19606].y));
                    float2 _19724 = float2(as_type<half2>(_1414._m0[_19699].x));
                    float2 _19733 = float2(as_type<half2>(_1414._m0[_19699].w));
                    float2 _19742 = float2(as_type<half2>(_1414._m0[_19703].z));
                    float3 _19830 = (((((((float3(float2(as_type<half2>(_1414._m0[_19606].x)), _19715.x) * 0.2820949852466583251953125) + (float3(_19715.y, float2(as_type<half2>(_1414._m0[_19606].z))) * _17638)) + (float3(float2(as_type<half2>(_1414._m0[_19606].w)), _19724.x) * _17641)) + (float3(_19724.y, float2(as_type<half2>(_1414._m0[_19699].y))) * _17644)) + (float3(float2(as_type<half2>(_1414._m0[_19699].z)), _19733.x) * _17652)) + (float3(_19733.y, float2(as_type<half2>(_1414._m0[_19703].x))) * _17658)) + (float3(float2(as_type<half2>(_1414._m0[_19703].y)), _19742.x) * _17666)) + (float3(_19742.y, float2(as_type<half2>(_1414._m0[_19703].w))) * _17672);
                    float4 _17389 = ((_17350 + float4((_19292 + (float3(float2(as_type<half2>(_1414._m0[_19131].x)), float2(as_type<half2>(_1414._m0[_19131].y)).x) * _17686)) * _19117, _19117)) + float4((_19561 + (float3(float2(as_type<half2>(_1414._m0[_19400].x)), float2(as_type<half2>(_1414._m0[_19400].y)).x) * _17686)) * _19386, _19386)) + float4((_19830 + (float3(float2(as_type<half2>(_1414._m0[_19669].x)), float2(as_type<half2>(_1414._m0[_19669].y)).x) * _17686)) * _19655, _19655);
                    float _17393 = _17389.w;
                    float3 _39842;
                    if (_17393 > 9.9999997473787516355514526367188e-06)
                    {
                        _39842 = mix(_38440, (fast::max(_17389.xyz, float3(0.0)) / float3(_17393)) * _17529.z, float3(_38724));
                    }
                    else
                    {
                        _39842 = _38440;
                    }
                    _39841 = _39842;
                }
                _38533 = _38440;
            }
            else
            {
                _38533 = _38432;
            }
            float3 _38554;
            if (_416._m34.x > 0.5)
            {
                int _19878 = int(_416._m34.x);
                float _38445;
                float3 _38511;
                _38511 = float3(0.0);
                _38445 = 0.0;
                float _39846;
                float3 _39847;
                for (int _38444 = 0; _38444 < _19878; _38511 = _39847, _38445 = _39846, _38444++)
                {
                    if (_38445 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _19890 = _38444 * 8;
                    float4 _20005 = as_type<float4>(_1414._m0[_19890]);
                    float4 _20011 = as_type<float4>(_1414._m0[_19890 + 1]);
                    float4 _20017 = as_type<float4>(_1414._m0[_19890 + 2]);
                    float3 _19979 = _20005.xyz;
                    float3 _19986 = _20011.xyz;
                    float3 _19993 = _20017.xyz;
                    float3 _19999 = float3(dot(_19979, in.m_3700) + _20005.w, dot(_19986, in.m_3700) + _20011.w, dot(_19993, in.m_3700) + _20017.w);
                    float4 _20023 = as_type<float4>(_1414._m0[_19890 + 3]);
                    float _19901 = _20023.w;
                    float _38446;
                    do
                    {
                        float3 _20035 = _20023.xyz - abs(_19999);
                        float _20043 = fast::min(_20035.x, fast::min(_20035.y, _20035.z));
                        if (_20043 <= 0.0)
                        {
                            _38446 = 0.0;
                            break;
                        }
                        if (_19901 <= 0.0)
                        {
                            _38446 = 1.0;
                            break;
                        }
                        float _20055 = fast::min(_20043 / _19901, 1.0);
                        _38446 = (_20055 * _20055) * (3.0 - (2.0 * _20055));
                        break;
                    } while(false);
                    if (_38446 <= 0.0)
                    {
                        _39847 = _38511;
                        _39846 = _38445;
                        continue;
                    }
                    float4 _20070 = as_type<float4>(_1414._m0[_19890 + 4]);
                    float4 _20076 = as_type<float4>(_1414._m0[_19890 + 5]);
                    float3 _20099 = float3(dot(_19979, _13786), dot(_19986, _13786), dot(_19993, _13786));
                    float3 _38448;
                    if (_20070.w > 0.5)
                    {
                        float3 _19923 = _20070.xyz;
                        float3 _20129 = -_19923;
                        float3 _20131 = fast::clamp(_19999, _20129, _19923);
                        float3 _20141 = step(float3(9.9999999747524270787835121154785e-07), abs(_20099));
                        float3 _20151 = mix(float3(1000000015047466219876688855040.0), (mix(_20129, _19923, step(float3(0.0), _20099)) - _20131) / mix(float3(9.9999999747524270787835121154785e-07), _20099, _20141), _20141);
                        float3 _20167 = (_20131 + (_20099 * fast::max(fast::min(_20151.x, fast::min(_20151.y, _20151.z)), 0.0))) - _20076.xyz;
                        float3 _38447;
                        if (dot(_20167, _20167) > 9.9999999600419720025001879548654e-13)
                        {
                            _38447 = fast::normalize(_20167);
                        }
                        else
                        {
                            _38447 = _20099;
                        }
                        _38448 = _38447;
                    }
                    else
                    {
                        _38448 = _20099;
                    }
                    int _20184 = int(((device uint*)&_1414._m0[_19890 + 6])[0u]);
                    float2 _20234 = float2((precise::atan2(_38448.x, -_38448.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_38448.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _20281 = (_20234 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _20283 = floor(_20281);
                    float2 _20286 = _20281 - _20283;
                    int _20289 = int(_20283.x);
                    int _20292 = int(_20283.y);
                    int _38449;
                    if (_20289 < 0)
                    {
                        _38449 = _20289 + 256;
                    }
                    else
                    {
                        _38449 = _20289;
                    }
                    int _38450;
                    if (_38449 >= 256)
                    {
                        _38450 = _38449 - 256;
                    }
                    else
                    {
                        _38450 = _38449;
                    }
                    int _20312 = _38450 + 1;
                    int _40099 = (_20312 == 256) ? 0 : _20312;
                    int _20380 = _20184 + (max(_20292, 0) * 256);
                    int _20382 = _20380 + _38450;
                    int _20384 = _20382 >> 1;
                    uint2 _38456;
                    if ((_20382 & 1) == 0)
                    {
                        _38456 = _1414._m0[_20384].xy;
                    }
                    else
                    {
                        _38456 = _1414._m0[_20384].zw;
                    }
                    int _20420 = _20380 + _40099;
                    int _20422 = _20420 >> 1;
                    uint2 _38458;
                    if ((_20420 & 1) == 0)
                    {
                        _38458 = _1414._m0[_20422].xy;
                    }
                    else
                    {
                        _38458 = _1414._m0[_20422].zw;
                    }
                    int _20456 = _20184 + (min((_20292 + 1), 127) * 256);
                    int _20458 = _20456 + _38450;
                    int _20460 = _20458 >> 1;
                    uint2 _38461;
                    if ((_20458 & 1) == 0)
                    {
                        _38461 = _1414._m0[_20460].xy;
                    }
                    else
                    {
                        _38461 = _1414._m0[_20460].zw;
                    }
                    int _20496 = _20456 + _40099;
                    int _20498 = _20496 >> 1;
                    uint2 _38462;
                    if ((_20496 & 1) == 0)
                    {
                        _38462 = _1414._m0[_20498].xy;
                    }
                    else
                    {
                        _38462 = _1414._m0[_20498].zw;
                    }
                    float3 _20358 = float3(_20286.x);
                    int _20561 = _20184 + 32768;
                    float2 _20568 = (_20234 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _20570 = floor(_20568);
                    float2 _20573 = _20568 - _20570;
                    int _20576 = int(_20570.x);
                    int _20579 = int(_20570.y);
                    int _38463;
                    if (_20576 < 0)
                    {
                        _38463 = _20576 + 128;
                    }
                    else
                    {
                        _38463 = _20576;
                    }
                    int _38464;
                    if (_38463 >= 128)
                    {
                        _38464 = _38463 - 128;
                    }
                    else
                    {
                        _38464 = _38463;
                    }
                    int _20599 = _38464 + 1;
                    int _40100 = (_20599 == 128) ? 0 : _20599;
                    int _20667 = _20561 + (max(_20579, 0) * 128);
                    int _20669 = _20667 + _38464;
                    int _20671 = _20669 >> 1;
                    uint2 _38470;
                    if ((_20669 & 1) == 0)
                    {
                        _38470 = _1414._m0[_20671].xy;
                    }
                    else
                    {
                        _38470 = _1414._m0[_20671].zw;
                    }
                    int _20707 = _20667 + _40100;
                    int _20709 = _20707 >> 1;
                    uint2 _38472;
                    if ((_20707 & 1) == 0)
                    {
                        _38472 = _1414._m0[_20709].xy;
                    }
                    else
                    {
                        _38472 = _1414._m0[_20709].zw;
                    }
                    int _20743 = _20561 + (min((_20579 + 1), 63) * 128);
                    int _20745 = _20743 + _38464;
                    int _20747 = _20745 >> 1;
                    uint2 _38475;
                    if ((_20745 & 1) == 0)
                    {
                        _38475 = _1414._m0[_20747].xy;
                    }
                    else
                    {
                        _38475 = _1414._m0[_20747].zw;
                    }
                    int _20783 = _20743 + _40100;
                    int _20785 = _20783 >> 1;
                    uint2 _38476;
                    if ((_20783 & 1) == 0)
                    {
                        _38476 = _1414._m0[_20785].xy;
                    }
                    else
                    {
                        _38476 = _1414._m0[_20785].zw;
                    }
                    float3 _20645 = float3(_20573.x);
                    float3 _19939 = mix(mix(mix(float3(float2(as_type<half2>(_38456.x)), float2(as_type<half2>(_38456.y)).x), float3(float2(as_type<half2>(_38458.x)), float2(as_type<half2>(_38458.y)).x), _20358), mix(float3(float2(as_type<half2>(_38461.x)), float2(as_type<half2>(_38461.y)).x), float3(float2(as_type<half2>(_38462.x)), float2(as_type<half2>(_38462.y)).x), _20358), float3(_20286.y)), mix(mix(float3(float2(as_type<half2>(_38470.x)), float2(as_type<half2>(_38470.y)).x), float3(float2(as_type<half2>(_38472.x)), float2(as_type<half2>(_38472.y)).x), _20645), mix(float3(float2(as_type<half2>(_38475.x)), float2(as_type<half2>(_38475.y)).x), float3(float2(as_type<half2>(_38476.x)), float2(as_type<half2>(_38476.y)).x), _20645), float3(_20573.y)), float3(0.3499999940395355224609375)) * _20076.w;
                    float _19943 = _38446 * (1.0 - _38445);
                    _39847 = _38511 + (_19939 * _19943);
                    _39846 = _38445 + _19943;
                }
                _38554 = _38511 + (_38442 * (1.0 - _38445));
            }
            else
            {
                _38554 = _38442;
            }
            float3 _13798 = (((float3((fast::max((dot(_38403, _6470) * 0.64999997615814208984375) + (_13748 * 0.3499999940395355224609375), 0.0) * _38412) + (fast::max((_13748 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _38414)) * _6519) * _37728) * _13745) + ((_38533 * _37738) * _13743);
            float _13802 = fast::max(dot(_6488, _6477), 9.9999997473787516355514526367188e-05);
            float _13808 = fast::clamp(_13748, 0.0, 1.0);
            float _13821 = fast::clamp(dot(_6488, _6482), 0.0, 1.0);
            float _20834 = ((_13821 * _13821) * (-0.999975979328155517578125)) + 1.0;
            float _20858 = sqrt(((_13802 * _13802) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _13839 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6477, _6482), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _20834) * _20834) * fast::max((_13808 * _20858) + (_13802 * sqrt(((_13808 * _13808) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _13808) * _6519) * _37728) * _13745;
            float3 _38589;
            float3 _38626;
            if (_416._m13.w > 0.5)
            {
                float2 _20903 = fast::clamp(floor(gl_FragCoord.xy * _416._m12.xy), float2(0.0), _416._m13.xy - float2(1.0));
                uint _20931 = uint((((fast::clamp(floor((log2(fast::max(dot(_416._m11.xyz, in.m_3700) + _416._m11.w, 9.9999999747524270787835121154785e-07)) * _416._m12.z) + _416._m12.w), 0.0, _416._m13.z - 1.0) * _416._m13.y) + _20903.y) * _416._m13.x) + _20903.x);
                uint _20933 = _20931 >> uint(2);
                uint _20935 = _20931 & 3u;
                uint _20939 = _3829._m0[_20933][_20935] & 65535u;
                uint _20941 = _3829._m0[_20933][_20935] >> uint(16);
                float3 _38590;
                float3 _38627;
                _38627 = _13798;
                _38590 = _13839;
                for (uint _38586 = _20939; _38586 < (_20939 + _20941); )
                {
                    uint _20947 = _38586 / 3u;
                    uint _20960 = (_3850._m0[_20947 >> uint(2)][_20947 & 3u] >> ((_38586 - (_20947 * 3u)) * 10u)) & 1023u;
                    float3 _20977 = _3693._m0[_20960].xyz - in.m_3700;
                    float _20980 = dot(_20977, _20977);
                    float _20984 = _20980 * _3693._m0[_20960].w;
                    float _20989 = fast::clamp(1.0 - (_20984 * _20984), 0.0, 1.0);
                    float3 _20994 = _20977 * rsqrt(fast::max(_20980, 9.9999999392252902907785028219223e-09));
                    float _21012 = fast::clamp((dot(-_20994, _3735._m0[_20960].xyz) * _3727._m0[_20960].w) + _3735._m0[_20960].w, 0.0, 1.0);
                    float3 _13865 = (_3727._m0[_20960].xyz * ((((_20989 * _20989) * _21012) * _21012) / fast::max(_20980, 9.9999997473787516355514526367188e-05))) * _13745;
                    float _13869 = dot(_6488, _20994);
                    float3 _13900 = fast::normalize(_20994 + _6477);
                    float _13902 = fast::clamp(_13869, 0.0, 1.0);
                    float _13915 = fast::clamp(dot(_6488, _13900), 0.0, 1.0);
                    float _21051 = ((_13915 * _13915) * (-0.999975979328155517578125)) + 1.0;
                    _38627 += (float3((fast::max((dot(_38403, _20994) * 0.64999997615814208984375) + (_13869 * 0.3499999940395355224609375), 0.0) * _38412) + (fast::max((_13869 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _38414)) * _13865);
                    _38590 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6477, _13900), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _21051) * _21051) * fast::max((_13902 * _20858) + (_13802 * sqrt(((_13902 * _13902) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _13902) * _13865);
                    _38586++;
                    continue;
                }
                _38626 = _38627;
                _38589 = _38590;
            }
            else
            {
                _38626 = _13798;
                _38589 = _13839;
            }
            float2 _38587;
            if (_16519)
            {
                _38587 = _2765.sample(_2767, (((float2(_13802, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _38587 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _13802)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _13947 = (float3(0.02500000037252902984619140625) * _38587.x) + float3(_38587.y);
            float3 _13955 = _38589 + ((_13947 * _38554) * mix(1.0, _13743, 0.699999988079071044921875));
            _39343 = _13955;
            _38760 = (((_38408 * _37681) * _38626) * (float3(1.0) - _13947)) + _13955;
        }
        else
        {
            float3 _37741;
            do
            {
                if ((_3935._m3.x <= 0.0) || (_3935._m3.y <= 0.0))
                {
                    _37741 = _37694;
                    break;
                }
                float3 _21661 = dfdx(in.m_3113);
                float3 _21663 = dfdy(in.m_3113);
                float _21670 = fast::max(length(_21661), length(_21663)) * _3935._m3.y;
                float _21673 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _21670);
                if (_21673 <= 0.0)
                {
                    _37741 = _37694;
                    break;
                }
                float3 _21681 = in.m_3113 * _3935._m3.y;
                float3 _21792 = floor(_21681);
                float3 _21795 = _21681 - _21792;
                float3 _21803 = (_21795 * _21795) * (float3(3.0) - (_21795 * 2.0));
                uint3 _22002 = uint3(int3(_21792));
                uint _22015 = (((_22002.x * 1597334677u) ^ (_22002.y * 3812015801u)) ^ (_22002.z * 2798796415u)) * 1597334677u;
                float _22022 = float((_22015 ^ (_22015 >> uint(16))) & 65535u);
                float _22023 = _22022 * 1.525902189314365386962890625e-05;
                uint3 _22030 = uint3(int3(_21792 + float3(1.0, 0.0, 0.0)));
                uint _22043 = (((_22030.x * 1597334677u) ^ (_22030.y * 3812015801u)) ^ (_22030.z * 2798796415u)) * 1597334677u;
                float _22051 = float((_22043 ^ (_22043 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22058 = uint3(int3(_21792 + float3(0.0, 1.0, 0.0)));
                uint _22071 = (((_22058.x * 1597334677u) ^ (_22058.y * 3812015801u)) ^ (_22058.z * 2798796415u)) * 1597334677u;
                float _22079 = float((_22071 ^ (_22071 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22086 = uint3(int3(_21792 + float3(1.0, 1.0, 0.0)));
                uint _22099 = (((_22086.x * 1597334677u) ^ (_22086.y * 3812015801u)) ^ (_22086.z * 2798796415u)) * 1597334677u;
                float _22107 = float((_22099 ^ (_22099 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22114 = uint3(int3(_21792 + float3(0.0, 0.0, 1.0)));
                uint _22127 = (((_22114.x * 1597334677u) ^ (_22114.y * 3812015801u)) ^ (_22114.z * 2798796415u)) * 1597334677u;
                float _22135 = float((_22127 ^ (_22127 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22142 = uint3(int3(_21792 + float3(1.0, 0.0, 1.0)));
                uint _22155 = (((_22142.x * 1597334677u) ^ (_22142.y * 3812015801u)) ^ (_22142.z * 2798796415u)) * 1597334677u;
                float _22163 = float((_22155 ^ (_22155 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22170 = uint3(int3(_21792 + float3(0.0, 1.0, 1.0)));
                uint _22183 = (((_22170.x * 1597334677u) ^ (_22170.y * 3812015801u)) ^ (_22170.z * 2798796415u)) * 1597334677u;
                float _22191 = float((_22183 ^ (_22183 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22198 = uint3(int3(_21792 + float3(1.0)));
                uint _22211 = (((_22198.x * 1597334677u) ^ (_22198.y * 3812015801u)) ^ (_22198.z * 2798796415u)) * 1597334677u;
                float _21835 = _22051 - _22023;
                float _21838 = _22079 - _22023;
                float _21841 = _22135 - _22023;
                float _21844 = _22023 - _22051;
                float _21848 = (_21844 - _22079) + _22107;
                float _21855 = ((_22023 - _22079) - _22135) + _22191;
                float _21862 = (_21844 - _22135) + _22163;
                float _21878 = (((((((_22022 * (-1.525902189314365386962890625e-05)) + _22051) + _22079) - _22107) + _22135) - _22163) - _22191) + (float((_22211 ^ (_22211 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _21882 = _21803.x;
                float _21887 = _21803.y;
                float _21892 = _21803.z;
                float _21898 = _21848 * _21882;
                float _21906 = _21855 * _21887;
                float _21914 = _21862 * _21892;
                float _21925 = (_21878 * _21882) * _21887;
                float _21929 = ((((((_22023 + (_21835 * _21882)) + (_21838 * _21887)) + (_21841 * _21892)) + (_21898 * _21887)) + (_21906 * _21892)) + (_21914 * _21882)) + (_21925 * _21892);
                float _21686 = 1.0 - _21929;
                float3 _21698 = (_21681 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _22252 = floor(_21698);
                float3 _22255 = _21698 - _22252;
                float3 _22263 = (_22255 * _22255) * (float3(3.0) - (_22255 * 2.0));
                uint3 _22462 = uint3(int3(_22252));
                uint _22475 = (((_22462.x * 1597334677u) ^ (_22462.y * 3812015801u)) ^ (_22462.z * 2798796415u)) * 1597334677u;
                float _22482 = float((_22475 ^ (_22475 >> uint(16))) & 65535u);
                float _22483 = _22482 * 1.525902189314365386962890625e-05;
                uint3 _22490 = uint3(int3(_22252 + float3(1.0, 0.0, 0.0)));
                uint _22503 = (((_22490.x * 1597334677u) ^ (_22490.y * 3812015801u)) ^ (_22490.z * 2798796415u)) * 1597334677u;
                float _22511 = float((_22503 ^ (_22503 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22518 = uint3(int3(_22252 + float3(0.0, 1.0, 0.0)));
                uint _22531 = (((_22518.x * 1597334677u) ^ (_22518.y * 3812015801u)) ^ (_22518.z * 2798796415u)) * 1597334677u;
                float _22539 = float((_22531 ^ (_22531 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22546 = uint3(int3(_22252 + float3(1.0, 1.0, 0.0)));
                uint _22559 = (((_22546.x * 1597334677u) ^ (_22546.y * 3812015801u)) ^ (_22546.z * 2798796415u)) * 1597334677u;
                float _22567 = float((_22559 ^ (_22559 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22574 = uint3(int3(_22252 + float3(0.0, 0.0, 1.0)));
                uint _22587 = (((_22574.x * 1597334677u) ^ (_22574.y * 3812015801u)) ^ (_22574.z * 2798796415u)) * 1597334677u;
                float _22595 = float((_22587 ^ (_22587 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22602 = uint3(int3(_22252 + float3(1.0, 0.0, 1.0)));
                uint _22615 = (((_22602.x * 1597334677u) ^ (_22602.y * 3812015801u)) ^ (_22602.z * 2798796415u)) * 1597334677u;
                float _22623 = float((_22615 ^ (_22615 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22630 = uint3(int3(_22252 + float3(0.0, 1.0, 1.0)));
                uint _22643 = (((_22630.x * 1597334677u) ^ (_22630.y * 3812015801u)) ^ (_22630.z * 2798796415u)) * 1597334677u;
                float _22651 = float((_22643 ^ (_22643 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _22658 = uint3(int3(_22252 + float3(1.0)));
                uint _22671 = (((_22658.x * 1597334677u) ^ (_22658.y * 3812015801u)) ^ (_22658.z * 2798796415u)) * 1597334677u;
                float _22304 = _22483 - _22511;
                float _22308 = (_22304 - _22539) + _22567;
                float _22315 = ((_22483 - _22539) - _22595) + _22651;
                float _22322 = (_22304 - _22595) + _22623;
                float _22338 = (((((((_22482 * (-1.525902189314365386962890625e-05)) + _22511) + _22539) - _22567) + _22595) - _22623) - _22651) + (float((_22671 ^ (_22671 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _22342 = _22263.x;
                float _22347 = _22263.y;
                float _22352 = _22263.z;
                float3 _21715 = ((float4(_21929, ((_21795 * 6.0) * (float3(1.0) - _21795)) * float3(((_21835 + (_21848 * _21887)) + _21914) + ((_21878 * _21887) * _21892), ((_21838 + (_21855 * _21892)) + _21898) + ((_21878 * _21892) * _21882), ((_21841 + (_21862 * _21882)) + _21906) + _21925)).yzw * (((4.0 * _21686) * _21686) * _21686)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_40072, ((_22255 * 6.0) * (float3(1.0) - _22255)) * float3((((_22511 - _22483) + (_22308 * _22347)) + (_22322 * _22352)) + ((_22338 * _22347) * _22352), (((_22539 - _22483) + (_22315 * _22352)) + (_22308 * _22342)) + ((_22338 * _22352) * _22342), (((_22595 - _22483) + (_22322 * _22342)) + (_22315 * _22347)) + ((_22338 * _22342) * _22347))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _21670 * 2.900000095367431640625)))) * ((0.25 * _3935._m3.x) * _21673);
                float3 _21723 = dfdx(in.m_3700);
                float3 _21725 = dfdy(in.m_3700);
                float3 _21728 = cross(_21725, _37694);
                float _21734 = dot(_21723, _21728);
                float _21736 = abs(_21734);
                if (_21736 < 9.9999996826552253889678874634872e-21)
                {
                    _37741 = _37694;
                    break;
                }
                _37741 = fast::normalize((_37694 * _21736) - (((_21728 * dot(_21715, _21661)) + (cross(_37694, _21723) * dot(_21715, _21663))) * sign(_21734)));
                break;
            } while(false);
            float _21259 = fast::max(dot(_37741, _6477), 9.9999997473787516355514526367188e-05);
            float3 _21267 = mix(float3(0.0280000008642673492431640625), _37681, float3(_37740));
            float3 _21273 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3935._m0.w, float3(0.0), float3(1.0));
            bool _21276 = _3935._m0.w > 0.0;
            bool _21282;
            if (_21276)
            {
                _21282 = _3935._m1.x > 0.0;
            }
            else
            {
                _21282 = _21276;
            }
            bool _21289 = _21282 && (isunordered(_3935._m1.w, 0.5) || _3935._m1.w <= 0.5);
            float _37742;
            if (_21282)
            {
                _37742 = _3935._m1.y;
            }
            else
            {
                _37742 = 0.0;
            }
            bool _21299 = _37742 > 0.0;
            float _37743;
            if (_21289 || _21299)
            {
                _37743 = fast::clamp(length(fwidth(_6488)) / fast::max(length(fwidth(in.m_3700)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _37743 = 0.0;
            }
            float _21313 = fast::max(_37743, 2.0);
            spvUnsafeArray<float3, 2> _4189;
            spvUnsafeArray<float3, 2> _4196;
            spvUnsafeArray<float3, 2> _4202;
            spvUnsafeArray<float3, 2> _4209;
            if (_21289)
            {
                float3 _22692 = (_3935._m0.xyz * (_3935._m1.x * 0.5)) * _37743;
                for (int _37744 = 0; _37744 < 2; )
                {
                    float3 _22702 = _22692 * ((_37744 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _22705 = _22702 * 1.35562622547149658203125;
                    _4189[_37744] = cos(_22705);
                    _4196[_37744] = sin(_22705);
                    float3 _22715 = _22702 * 2.8569700717926025390625;
                    _4202[_37744] = cos(_22715);
                    _4209[_37744] = sin(_22715);
                    _37744++;
                    continue;
                }
            }
            float3 _37750;
            if (_21289)
            {
                _37750 = fast::normalize(mix(_37741, _6488, float3(_21273.x)));
            }
            else
            {
                _37750 = _37741;
            }
            float3 _37752;
            if (_21289)
            {
                _37752 = fast::normalize(mix(_37741, _6488, float3(_21273.y * 0.60000002384185791015625)));
            }
            else
            {
                _37752 = _37741;
            }
            float3 _37754;
            if (_21289)
            {
                _37754 = fast::normalize(mix(_37741, _6488, float3(_21273.z * 0.4000000059604644775390625)));
            }
            else
            {
                _37754 = _37741;
            }
            float _21366 = dot(_37752, _6470);
            float3 _21370 = float3(dot(_37750, _6470), _21366, dot(_37754, _6470));
            float3 _37757;
            if (_21289)
            {
                float3 _22737 = fast::clamp(_21370, float3(-1.0), float3(1.0));
                float3 _22744 = sqrt(fast::max(float3(1.0) - (_22737 * _22737), float3(0.0)));
                float3 _37756;
                _37756 = float3(0.0);
                for (int _37755 = 0; _37755 < 2; )
                {
                    _37756 += ((((fast::max(_22737, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_22737 * _4189[_37755]) - (_22744 * _4196[_37755]), float3(0.0)) + fast::max((_22737 * _4189[_37755]) + (_22744 * _4196[_37755]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_22737 * _4202[_37755]) - (_22744 * _4209[_37755]), float3(0.0)) + fast::max((_22737 * _4202[_37755]) + (_22744 * _4209[_37755]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_37755 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _37755++;
                    continue;
                }
                _37757 = mix(fast::max(_21370, float3(0.0)), _37756, _21273);
            }
            else
            {
                _37757 = float3(fast::max(_21366, 0.0));
            }
            float3 _21387 = (_37757 * _6519) * _37728;
            float3 _37764;
            do
            {
                float _22858 = fast::clamp(dot(_37741, _6470), 0.0, 1.0);
                if (_22858 <= 0.0)
                {
                    _37764 = float3(0.0);
                    break;
                }
                float _22866 = fast::clamp(dot(_37741, _6482), 0.0, 1.0);
                float _22877 = fast::clamp(_37739 * _3935._m2.x, 0.04500000178813934326171875, 1.0);
                float _22880 = _22877 * _22877;
                float _22940 = _22880 * _22880;
                float _22943 = _22866 * _22866;
                float _22947 = (_22943 * (_22940 - 1.0)) + 1.0;
                float _22965 = _21259 * _21259;
                float _22967 = 1.0 - _22940;
                float _22976 = _22858 * _22858;
                float _22888 = (_22940 / ((3.1415927410125732421875 * _22947) * _22947)) * (0.5 / fast::max((_22858 * sqrt((_22965 * _22967) + _22940)) + (_21259 * sqrt((_22976 * _22967) + _22940)), 9.9999997473787516355514526367188e-06));
                float _37763;
                if (_3935._m2.w > 0.5)
                {
                    float _22897 = fast::clamp(_37739 * _3935._m2.y, 0.04500000178813934326171875, 1.0);
                    float _22900 = _22897 * _22897;
                    float _22995 = _22900 * _22900;
                    float _23002 = (_22943 * (_22995 - 1.0)) + 1.0;
                    float _23022 = 1.0 - _22995;
                    _37763 = mix(_22888, (_22995 / ((3.1415927410125732421875 * _23002) * _23002)) * (0.5 / fast::max((_22858 * sqrt((_22965 * _23022) + _22995)) + (_21259 * sqrt((_22976 * _23022) + _22995)), 9.9999997473787516355514526367188e-06)), _3935._m2.z);
                }
                else
                {
                    _37763 = _22888;
                }
                _37764 = (_21267 + ((float3(1.0) - _21267) * powr(1.0 - fast::clamp(dot(_6477, _6482), 0.0, 1.0), 5.0))) * ((_37763 * 3.1415927410125732421875) * _22858);
                break;
            } while(false);
            float3 _21400 = (_37764 * _6519) * _37728;
            bool _21411;
            if (_21299)
            {
                _21411 = dot(_6488, _6470) < 0.3499999940395355224609375;
            }
            else
            {
                _21411 = _21299;
            }
            bool _21417;
            if (_21411)
            {
                _21417 = _416._m4.w > 0.0;
            }
            else
            {
                _21417 = _21411;
            }
            float3 _38031;
            if (_21417)
            {
                float3 _37824;
                if (_6493)
                {
                    float3 _37823;
                    do
                    {
                        int _23071 = int(_416._m21.x);
                        if ((_416._m5.w < 0.5) || (_23071 == 0))
                        {
                            float _23179 = (1200.0 / _21313) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _23186 = (-_23179) * _23179;
                            _37823 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23186 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23186 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23186 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23186 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23186 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23186 * 0.13495276868343353271484375));
                            break;
                        }
                        float _23090 = dot(_416._m20.xyz, in.m_3700) + _416._m20.w;
                        int _37769;
                        _37769 = 0;
                        for (;;)
                        {
                            bool _23096 = _37769 < (_23071 - 1);
                            bool _23104;
                            if (_23096)
                            {
                                _23104 = _23090 > _416._m16[_37769];
                            }
                            else
                            {
                                _23104 = _23096;
                            }
                            if (_23104)
                            {
                                _37769++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_23090 > _416._m16[_37769])
                        {
                            float _23224 = (1200.0 / _21313) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _23231 = (-_23224) * _23224;
                            _37823 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23231 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23231 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23231 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23231 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23231 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23231 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _23274;
                        float3 _23128 = in.m_3700 - (_6488 * fast::max(_416._m18[_37769] * 2.0, 0.0040000001899898052215576171875));
                        float _37782;
                        do
                        {
                            _23274 = _416._m14[_37769];
                            float4 _23280 = _23274 * float4(_23128 + (_6470 * 0.0199999995529651641845703125), 1.0);
                            float _23283 = _23280.x;
                            bool _23284 = _23283 < 0.0;
                            bool _23291;
                            if (!_23284)
                            {
                                _23291 = _23283 > 1.0;
                            }
                            else
                            {
                                _23291 = _23284;
                            }
                            bool _23298;
                            if (!_23291)
                            {
                                _23298 = _23280.y < 0.0;
                            }
                            else
                            {
                                _23298 = _23291;
                            }
                            bool _23305;
                            if (!_23298)
                            {
                                _23305 = _23280.y > 1.0;
                            }
                            else
                            {
                                _23305 = _23298;
                            }
                            if (_23305)
                            {
                                _37782 = 1.0;
                                break;
                            }
                            float2 _23318 = float2(float(_37769 & 1), float(_37769 >> 1)) * _416._m23.xy;
                            float _23325 = fast::min(_23280.z, 1.0) - _416._m19[_37769];
                            float2 _23344 = _416._m22.xy * 0.5;
                            float2 _23349 = _23318 + (_23280.xy * _416._m23.xy);
                            float4 _23362 = float4(_23318 + _23344, (_23318 + _416._m23.xy) - _23344);
                            float _37781;
                            do
                            {
                                int _23388 = int(_416._m22.z);
                                if (_23388 <= 0)
                                {
                                    _37781 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_23349, _23362.xy, _23362.zw), _23325).xy, _23325);
                                    break;
                                }
                                float2 _23411 = (_23349 / _416._m22.xy) + float2(0.5);
                                float2 _23412 = floor(_23411);
                                float2 _23417 = _23411 - _23412;
                                float2 _23420 = _23412 - float2(0.5);
                                bool _23424 = _23388 == 1;
                                spvUnsafeArray<float2, 3> _23372;
                                spvUnsafeArray<float2, 3> _23373;
                                if (_23424)
                                {
                                    float2 _23427 = _23417 * 2.0;
                                    _23372[0] = float2(3.0) - _23427;
                                    _23372[1] = float2(1.0) + _23427;
                                    _23373[0] = ((float2(2.0) - _23417) / _23372[0]) - float2(1.0);
                                    _23373[1] = (_23417 / _23372[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _23454 = _23417 * 3.0;
                                    _23372[0] = float2(4.0) - _23454;
                                    _23372[1] = float2(7.0);
                                    _23372[2] = float2(1.0) + _23454;
                                    _23373[0] = ((float2(3.0) - (_23417 * 2.0)) / _23372[0]) - float2(2.0);
                                    _23373[1] = (float2(3.0) + _23417) / _23372[1];
                                    _23373[2] = (_23417 / _23372[2]) + float2(2.0);
                                }
                                int _40102 = _23424 ? 2 : 3;
                                int _37771;
                                float _37774;
                                _37774 = 0.0;
                                _37771 = 0;
                                float _37780;
                                for (; _37771 < _40102; _37774 = _37780, _37771++)
                                {
                                    _37780 = _37774;
                                    for (int _37777 = 0; _37777 < _40102; )
                                    {
                                        _37780 += ((_23372[_37777].x * _23372[_37771].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_23420 + float2(_23373[_37777].x, _23373[_37771].y)), _23362.xy, _23362.zw), _23325).xy, _23325));
                                        _37777++;
                                        continue;
                                    }
                                }
                                _37781 = _37774 * (_23424 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _37782 = _37781;
                            break;
                        } while(false);
                        if (_37782 <= 0.0)
                        {
                            _37823 = float3(0.0);
                            break;
                        }
                        float3 _37784;
                        float3 _37785;
                        _37785 = float3(1.0);
                        _37784 = float3(0.0);
                        float3 _23162;
                        float3 _23592;
                        spvUnsafeArray<float2, 3> _23704;
                        spvUnsafeArray<float2, 3> _23705;
                        for (int _37783 = 0; _37783 < 4; _37785 = _23592, _37784 = _23162, _37783++)
                        {
                            float _23556 = (_4042[_37783] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _23563 = (-_23556) * _23556;
                            _23592 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23563 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23563 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23563 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23563 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23563 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23563 * 0.13495276868343353271484375));
                            float _37806;
                            do
                            {
                                float4 _23612 = _23274 * float4(_23128 + (_6470 * _4042[_37783]), 1.0);
                                float _23615 = _23612.x;
                                bool _23616 = _23615 < 0.0;
                                bool _23623;
                                if (!_23616)
                                {
                                    _23623 = _23615 > 1.0;
                                }
                                else
                                {
                                    _23623 = _23616;
                                }
                                bool _23630;
                                if (!_23623)
                                {
                                    _23630 = _23612.y < 0.0;
                                }
                                else
                                {
                                    _23630 = _23623;
                                }
                                bool _23637;
                                if (!_23630)
                                {
                                    _23637 = _23612.y > 1.0;
                                }
                                else
                                {
                                    _23637 = _23630;
                                }
                                if (_23637)
                                {
                                    _37806 = 1.0;
                                    break;
                                }
                                float2 _23650 = float2(float(_37769 & 1), float(_37769 >> 1)) * _416._m23.xy;
                                float _23657 = fast::min(_23612.z, 1.0) - _416._m19[_37769];
                                float2 _23676 = _416._m22.xy * 0.5;
                                float2 _23681 = _23650 + (_23612.xy * _416._m23.xy);
                                float4 _23694 = float4(_23650 + _23676, (_23650 + _416._m23.xy) - _23676);
                                float _37805;
                                do
                                {
                                    int _23720 = int(_416._m22.z);
                                    if (_23720 <= 0)
                                    {
                                        _37805 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_23681, _23694.xy, _23694.zw), _23657).xy, _23657);
                                        break;
                                    }
                                    float2 _23743 = (_23681 / _416._m22.xy) + float2(0.5);
                                    float2 _23744 = floor(_23743);
                                    float2 _23749 = _23743 - _23744;
                                    float2 _23752 = _23744 - float2(0.5);
                                    bool _23756 = _23720 == 1;
                                    if (_23756)
                                    {
                                        float2 _23759 = _23749 * 2.0;
                                        _23704[0] = float2(3.0) - _23759;
                                        _23704[1] = float2(1.0) + _23759;
                                        _23705[0] = ((float2(2.0) - _23749) / _23704[0]) - float2(1.0);
                                        _23705[1] = (_23749 / _23704[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _23786 = _23749 * 3.0;
                                        _23704[0] = float2(4.0) - _23786;
                                        _23704[1] = float2(7.0);
                                        _23704[2] = float2(1.0) + _23786;
                                        _23705[0] = ((float2(3.0) - (_23749 * 2.0)) / _23704[0]) - float2(2.0);
                                        _23705[1] = (float2(3.0) + _23749) / _23704[1];
                                        _23705[2] = (_23749 / _23704[2]) + float2(2.0);
                                    }
                                    int _40104 = _23756 ? 2 : 3;
                                    int _37795;
                                    float _37798;
                                    _37798 = 0.0;
                                    _37795 = 0;
                                    float _37804;
                                    for (; _37795 < _40104; _37798 = _37804, _37795++)
                                    {
                                        _37804 = _37798;
                                        for (int _37801 = 0; _37801 < _40104; )
                                        {
                                            _37804 += ((_23704[_37801].x * _23704[_37795].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_23752 + float2(_23705[_37801].x, _23705[_37795].y)), _23694.xy, _23694.zw), _23657).xy, _23657));
                                            _37801++;
                                            continue;
                                        }
                                    }
                                    _37805 = _37798 * (_23756 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _37806 = _37805;
                                break;
                            } while(false);
                            _23162 = _37784 + ((_37785 - _23592) * _37806);
                        }
                        _37823 = _37784;
                        break;
                    } while(false);
                    _37824 = _37823;
                }
                else
                {
                    float _23888 = (1200.0 / _21313) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                    float _23895 = (-_23888) * _23888;
                    _37824 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_23895 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_23895 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_23895 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_23895 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_23895 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_23895 * 0.13495276868343353271484375));
                }
                _38031 = _21387 + ((_37824 * _6519) * ((fast::clamp(0.300000011920928955078125 - dot(_6488, _6470), 0.0, 1.0) * _37742) * 2.0));
            }
            else
            {
                _38031 = _21387;
            }
            float3 _38030;
            float3 _38065;
            if (_416._m13.w > 0.5)
            {
                float2 _23952 = fast::clamp(floor(gl_FragCoord.xy * _416._m12.xy), float2(0.0), _416._m13.xy - float2(1.0));
                uint _23980 = uint((((fast::clamp(floor((log2(fast::max(dot(_416._m11.xyz, in.m_3700) + _416._m11.w, 9.9999999747524270787835121154785e-07)) * _416._m12.z) + _416._m12.w), 0.0, _416._m13.z - 1.0) * _416._m13.y) + _23952.y) * _416._m13.x) + _23952.x);
                uint _23982 = _23980 >> uint(2);
                uint _23984 = _23980 & 3u;
                uint _23988 = _3829._m0[_23982][_23984] & 65535u;
                uint _23990 = _3829._m0[_23982][_23984] >> uint(16);
                float3 _38032;
                float3 _38090;
                _38090 = _21400;
                _38032 = _38031;
                float3 _21521;
                spvUnsafeArray<float2, 3> _24398;
                spvUnsafeArray<float2, 3> _24399;
                spvUnsafeArray<float2, 3> _24611;
                spvUnsafeArray<float2, 3> _24612;
                spvUnsafeArray<float2, 3> _25559;
                spvUnsafeArray<float2, 3> _25560;
                spvUnsafeArray<float2, 3> _25772;
                spvUnsafeArray<float2, 3> _25773;
                spvUnsafeArray<float2, 3> _26316;
                spvUnsafeArray<float2, 3> _26317;
                spvUnsafeArray<float2, 3> _26529;
                spvUnsafeArray<float2, 3> _26530;
                float3 _39791;
                for (uint _37850 = _23988; _37850 < (_23988 + _23990); _38090 = _21521, _38032 = _39791, _37850++)
                {
                    uint _23996 = _37850 / 3u;
                    uint _24009 = (_3850._m0[_23996 >> uint(2)][_23996 & 3u] >> ((_37850 - (_23996 * 3u)) * 10u)) & 1023u;
                    float3 _24026 = _3693._m0[_24009].xyz - in.m_3700;
                    float _24029 = dot(_24026, _24026);
                    float _24033 = _24029 * _3693._m0[_24009].w;
                    float _24038 = fast::clamp(1.0 - (_24033 * _24033), 0.0, 1.0);
                    float3 _24043 = _24026 * rsqrt(fast::max(_24029, 9.9999999392252902907785028219223e-09));
                    float _24061 = fast::clamp((dot(-_24043, _3735._m0[_24009].xyz) * _3727._m0[_24009].w) + _3735._m0[_24009].w, 0.0, 1.0);
                    float3 _24074 = _3727._m0[_24009].xyz * ((((_24038 * _24038) * _24061) * _24061) / fast::max(_24029, 9.9999997473787516355514526367188e-05));
                    float _38144;
                    if (_6493)
                    {
                        float _38143;
                        do
                        {
                            uint _24110 = uint(_416._m21.z);
                            if (_24009 < _24110)
                            {
                                float _24132 = _416._m26[_24009].z * fast::max((_416._m15[_24009] * float4(in.m_3700, 1.0)).w, 0.0);
                                float4 _24156 = _416._m15[_24009] * float4((in.m_3700 + (_6488 * (_24132 * _416._m25.x))) + (_24043 * (_24132 * _416._m25.y)), 1.0);
                                float _24158 = _24156.w;
                                if (_24158 <= 0.0)
                                {
                                    _38143 = 1.0;
                                    break;
                                }
                                float3 _24167 = _24156.xyz / float3(_24158);
                                float _24169 = _24167.x;
                                bool _24170 = _24169 < 0.0;
                                bool _24177;
                                if (!_24170)
                                {
                                    _24177 = _24169 > 1.0;
                                }
                                else
                                {
                                    _24177 = _24170;
                                }
                                bool _24184;
                                if (!_24177)
                                {
                                    _24184 = _24167.y < 0.0;
                                }
                                else
                                {
                                    _24184 = _24177;
                                }
                                bool _24191;
                                if (!_24184)
                                {
                                    _24191 = _24167.y > 1.0;
                                }
                                else
                                {
                                    _24191 = _24184;
                                }
                                bool _24198;
                                if (!_24191)
                                {
                                    _24198 = _24167.z > 1.0;
                                }
                                else
                                {
                                    _24198 = _24191;
                                }
                                if (_24198)
                                {
                                    _38143 = 1.0;
                                    break;
                                }
                                float _24204 = _24167.z;
                                float2 _24370 = _416._m22.xy * 0.5;
                                float2 _24375 = _416._m26[_24009].xy + (_24167.xy * _416._m23.zw);
                                float4 _24388 = float4(_416._m26[_24009].xy + _24370, (_416._m26[_24009].xy + _416._m23.zw) - _24370);
                                float _38142;
                                do
                                {
                                    int _24414 = int(_416._m22.z);
                                    if (_24414 <= 0)
                                    {
                                        float2 _24424 = fast::clamp(_24375, _24388.xy, _24388.zw);
                                        _38142 = spvDepthCast(_436).sample_compare(_436Smplr, float3(_24424, _24204).xy, _24204);
                                        break;
                                    }
                                    float2 _24437 = (_24375 / _416._m22.xy) + float2(0.5);
                                    float2 _24438 = floor(_24437);
                                    float2 _24443 = _24437 - _24438;
                                    float2 _24446 = _24438 - float2(0.5);
                                    bool _24450 = _24414 == 1;
                                    if (_24450)
                                    {
                                        float2 _24453 = _24443 * 2.0;
                                        _24398[0] = float2(3.0) - _24453;
                                        _24398[1] = float2(1.0) + _24453;
                                        _24399[0] = ((float2(2.0) - _24443) / _24398[0]) - float2(1.0);
                                        _24399[1] = (_24443 / _24398[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _24480 = _24443 * 3.0;
                                        _24398[0] = float2(4.0) - _24480;
                                        _24398[1] = float2(7.0);
                                        _24398[2] = float2(1.0) + _24480;
                                        _24399[0] = ((float2(3.0) - (_24443 * 2.0)) / _24398[0]) - float2(2.0);
                                        _24399[1] = (float2(3.0) + _24443) / _24398[1];
                                        _24399[2] = (_24443 / _24398[2]) + float2(2.0);
                                    }
                                    int _40106 = _24450 ? 2 : 3;
                                    int _38132;
                                    float _38135;
                                    _38135 = 0.0;
                                    _38132 = 0;
                                    float _38141;
                                    for (; _38132 < _40106; _38135 = _38141, _38132++)
                                    {
                                        _38141 = _38135;
                                        for (int _38138 = 0; _38138 < _40106; )
                                        {
                                            _38141 += ((_24398[_38138].x * _24398[_38132].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_24446 + float2(_24399[_38138].x, _24399[_38132].y)), _24388.xy, _24388.zw), _24204).xy, _24204));
                                            _38138++;
                                            continue;
                                        }
                                    }
                                    _38142 = _38135 * (_24450 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _38143 = _38142;
                                break;
                            }
                            uint _24214 = _24009 - _24110;
                            if (_24214 >= uint(_416._m21.w))
                            {
                                _38143 = 1.0;
                                break;
                            }
                            float _24235 = _416._m27[_24214].w * length(in.m_3700 - _416._m27[_24214].xyz);
                            float3 _24253 = ((in.m_3700 + (_6488 * (_24235 * _416._m25.x))) + (_24043 * (_24235 * _416._m25.y))) - _416._m27[_24214].xyz;
                            float3 _24255 = abs(_24253);
                            float _24257 = _24255.x;
                            float _24259 = _24255.y;
                            bool _24260 = _24257 >= _24259;
                            bool _24268;
                            if (_24260)
                            {
                                _24268 = _24257 >= _24255.z;
                            }
                            else
                            {
                                _24268 = _24260;
                            }
                            float _38117;
                            int _38119;
                            if (_24268)
                            {
                                _38119 = (_24253.x > 0.0) ? 0 : 1;
                                _38117 = _24257;
                            }
                            else
                            {
                                float _24280 = _24255.z;
                                bool _24281 = _24259 >= _24280;
                                int _38120;
                                if (_24281)
                                {
                                    _38120 = (_24253.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _38120 = (_24253.z > 0.0) ? 4 : 5;
                                }
                                _38119 = _38120;
                                _38117 = _24281 ? _24259 : _24280;
                            }
                            if (_38117 <= 0.0)
                            {
                                _38143 = 1.0;
                                break;
                            }
                            float2 _24318 = float2(dot(_24253, _1094[_38119]), dot(_24253, _1103[_38119])) / float2(_38117 * _416._m24.z);
                            float _24325 = _416._m28[_24214].z + (_416._m28[_24214].w / _38117);
                            if (_24325 > 1.0)
                            {
                                _38143 = 1.0;
                                break;
                            }
                            float2 _24343 = _416._m28[_24214].xy + (float2(float(spvSMod(_38119, 3)), float(_38119 / 3)) * _416._m24.xy);
                            float2 _24583 = _416._m22.xy * 0.5;
                            float2 _24588 = _24343 + (float2(0.5 + (0.5 * _24318.x), 0.5 - (0.5 * _24318.y)) * _416._m24.xy);
                            float4 _24601 = float4(_24343 + _24583, (_24343 + _416._m24.xy) - _24583);
                            float _38131;
                            do
                            {
                                int _24627 = int(_416._m22.z);
                                if (_24627 <= 0)
                                {
                                    _38131 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_24588, _24601.xy, _24601.zw), _24325).xy, _24325);
                                    break;
                                }
                                float2 _24650 = (_24588 / _416._m22.xy) + float2(0.5);
                                float2 _24651 = floor(_24650);
                                float2 _24656 = _24650 - _24651;
                                float2 _24659 = _24651 - float2(0.5);
                                bool _24663 = _24627 == 1;
                                if (_24663)
                                {
                                    float2 _24666 = _24656 * 2.0;
                                    _24611[0] = float2(3.0) - _24666;
                                    _24611[1] = float2(1.0) + _24666;
                                    _24612[0] = ((float2(2.0) - _24656) / _24611[0]) - float2(1.0);
                                    _24612[1] = (_24656 / _24611[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _24693 = _24656 * 3.0;
                                    _24611[0] = float2(4.0) - _24693;
                                    _24611[1] = float2(7.0);
                                    _24611[2] = float2(1.0) + _24693;
                                    _24612[0] = ((float2(3.0) - (_24656 * 2.0)) / _24611[0]) - float2(2.0);
                                    _24612[1] = (float2(3.0) + _24656) / _24611[1];
                                    _24612[2] = (_24656 / _24611[2]) + float2(2.0);
                                }
                                int _40109 = _24663 ? 2 : 3;
                                int _38121;
                                float _38124;
                                _38124 = 0.0;
                                _38121 = 0;
                                float _38130;
                                for (; _38121 < _40109; _38124 = _38130, _38121++)
                                {
                                    _38130 = _38124;
                                    for (int _38127 = 0; _38127 < _40109; )
                                    {
                                        _38130 += ((_24611[_38127].x * _24611[_38121].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_24659 + float2(_24612[_38127].x, _24612[_38121].y)), _24601.xy, _24601.zw), _24325).xy, _24325));
                                        _38127++;
                                        continue;
                                    }
                                }
                                _38131 = _38124 * (_24663 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _38143 = _38131;
                            break;
                        } while(false);
                        _38144 = _38143;
                    }
                    else
                    {
                        _38144 = 1.0;
                    }
                    float _21485 = dot(_37752, _24043);
                    float3 _21489 = float3(dot(_37750, _24043), _21485, dot(_37754, _24043));
                    float3 _38147;
                    if (_21289)
                    {
                        float3 _24797 = fast::clamp(_21489, float3(-1.0), float3(1.0));
                        float3 _24804 = sqrt(fast::max(float3(1.0) - (_24797 * _24797), float3(0.0)));
                        float3 _38146;
                        _38146 = float3(0.0);
                        for (int _38145 = 0; _38145 < 2; )
                        {
                            _38146 += ((((fast::max(_24797, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24797 * _4189[_38145]) - (_24804 * _4196[_38145]), float3(0.0)) + fast::max((_24797 * _4189[_38145]) + (_24804 * _4196[_38145]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24797 * _4202[_38145]) - (_24804 * _4209[_38145]), float3(0.0)) + fast::max((_24797 * _4202[_38145]) + (_24804 * _4209[_38145]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_38145 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _38145++;
                            continue;
                        }
                        _38147 = mix(fast::max(_21489, float3(0.0)), _38146, _21273);
                    }
                    else
                    {
                        _38147 = float3(fast::max(_21485, 0.0));
                    }
                    float3 _21508 = _38032 + ((_38147 * _24074) * _38144);
                    float3 _38187;
                    do
                    {
                        float3 _24914 = fast::normalize(_24043 + _6477);
                        float _24918 = fast::clamp(dot(_37741, _24043), 0.0, 1.0);
                        if (_24918 <= 0.0)
                        {
                            _38187 = float3(0.0);
                            break;
                        }
                        float _24926 = fast::clamp(dot(_37741, _24914), 0.0, 1.0);
                        float _24937 = fast::clamp(_37739 * _3935._m2.x, 0.04500000178813934326171875, 1.0);
                        float _24940 = _24937 * _24937;
                        float _25000 = _24940 * _24940;
                        float _25003 = _24926 * _24926;
                        float _25007 = (_25003 * (_25000 - 1.0)) + 1.0;
                        float _25025 = _21259 * _21259;
                        float _25027 = 1.0 - _25000;
                        float _25036 = _24918 * _24918;
                        float _24948 = (_25000 / ((3.1415927410125732421875 * _25007) * _25007)) * (0.5 / fast::max((_24918 * sqrt((_25025 * _25027) + _25000)) + (_21259 * sqrt((_25036 * _25027) + _25000)), 9.9999997473787516355514526367188e-06));
                        float _38186;
                        if (_3935._m2.w > 0.5)
                        {
                            float _24957 = fast::clamp(_37739 * _3935._m2.y, 0.04500000178813934326171875, 1.0);
                            float _24960 = _24957 * _24957;
                            float _25055 = _24960 * _24960;
                            float _25062 = (_25003 * (_25055 - 1.0)) + 1.0;
                            float _25082 = 1.0 - _25055;
                            _38186 = mix(_24948, (_25055 / ((3.1415927410125732421875 * _25062) * _25062)) * (0.5 / fast::max((_24918 * sqrt((_25025 * _25082) + _25055)) + (_21259 * sqrt((_25036 * _25082) + _25055)), 9.9999997473787516355514526367188e-06)), _3935._m2.z);
                        }
                        else
                        {
                            _38186 = _24948;
                        }
                        _38187 = (_21267 + ((float3(1.0) - _21267) * powr(1.0 - fast::clamp(dot(_6477, _24914), 0.0, 1.0), 5.0))) * ((_38186 * 3.1415927410125732421875) * _24918);
                        break;
                    } while(false);
                    _21521 = _38090 + ((_38187 * _24074) * _38144);
                    bool _21530;
                    if (_21299)
                    {
                        _21530 = dot(_6488, _24043) < 0.3499999940395355224609375;
                    }
                    else
                    {
                        _21530 = _21299;
                    }
                    if (_21530)
                    {
                        float3 _38299;
                        if (_6493)
                        {
                            float3 _38298;
                            do
                            {
                                if (_24009 >= uint(_416._m21.z + _416._m21.w))
                                {
                                    float _25199 = (1200.0 / _21313) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                                    float _25206 = (-_25199) * _25199;
                                    _38298 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25206 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25206 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25206 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25206 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25206 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25206 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _25271;
                                bool _25274;
                                float3 _25144 = in.m_3700 - (_6488 * 0.0040000001899898052215576171875);
                                float3 _25148 = _25144 + (_24043 * 0.0199999995529651641845703125);
                                float _38235;
                                do
                                {
                                    _25271 = uint(_416._m21.z);
                                    _25274 = _24009 < _25271;
                                    if (_25274)
                                    {
                                        float _25293 = _416._m26[_24009].z * fast::max((_416._m15[_24009] * float4(_25148, 1.0)).w, 0.0);
                                        float4 _25317 = _416._m15[_24009] * float4((_25148 + (_6488 * (_25293 * _416._m25.x))) + (_24043 * (_25293 * _416._m25.y)), 1.0);
                                        float _25319 = _25317.w;
                                        if (_25319 <= 0.0)
                                        {
                                            _38235 = 1.0;
                                            break;
                                        }
                                        float3 _25328 = _25317.xyz / float3(_25319);
                                        float _25330 = _25328.x;
                                        bool _25331 = _25330 < 0.0;
                                        bool _25338;
                                        if (!_25331)
                                        {
                                            _25338 = _25330 > 1.0;
                                        }
                                        else
                                        {
                                            _25338 = _25331;
                                        }
                                        bool _25345;
                                        if (!_25338)
                                        {
                                            _25345 = _25328.y < 0.0;
                                        }
                                        else
                                        {
                                            _25345 = _25338;
                                        }
                                        bool _25352;
                                        if (!_25345)
                                        {
                                            _25352 = _25328.y > 1.0;
                                        }
                                        else
                                        {
                                            _25352 = _25345;
                                        }
                                        bool _25359;
                                        if (!_25352)
                                        {
                                            _25359 = _25328.z > 1.0;
                                        }
                                        else
                                        {
                                            _25359 = _25352;
                                        }
                                        if (_25359)
                                        {
                                            _38235 = 1.0;
                                            break;
                                        }
                                        float _25365 = _25328.z;
                                        float2 _25531 = _416._m22.xy * 0.5;
                                        float2 _25536 = _416._m26[_24009].xy + (_25328.xy * _416._m23.zw);
                                        float4 _25549 = float4(_416._m26[_24009].xy + _25531, (_416._m26[_24009].xy + _416._m23.zw) - _25531);
                                        float _38234;
                                        do
                                        {
                                            int _25575 = int(_416._m22.z);
                                            if (_25575 <= 0)
                                            {
                                                _38234 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_25536, _25549.xy, _25549.zw), _25365).xy, _25365);
                                                break;
                                            }
                                            float2 _25598 = (_25536 / _416._m22.xy) + float2(0.5);
                                            float2 _25599 = floor(_25598);
                                            float2 _25604 = _25598 - _25599;
                                            float2 _25607 = _25599 - float2(0.5);
                                            bool _25611 = _25575 == 1;
                                            if (_25611)
                                            {
                                                float2 _25614 = _25604 * 2.0;
                                                _25559[0] = float2(3.0) - _25614;
                                                _25559[1] = float2(1.0) + _25614;
                                                _25560[0] = ((float2(2.0) - _25604) / _25559[0]) - float2(1.0);
                                                _25560[1] = (_25604 / _25559[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _25641 = _25604 * 3.0;
                                                _25559[0] = float2(4.0) - _25641;
                                                _25559[1] = float2(7.0);
                                                _25559[2] = float2(1.0) + _25641;
                                                _25560[0] = ((float2(3.0) - (_25604 * 2.0)) / _25559[0]) - float2(2.0);
                                                _25560[1] = (float2(3.0) + _25604) / _25559[1];
                                                _25560[2] = (_25604 / _25559[2]) + float2(2.0);
                                            }
                                            int _40111 = _25611 ? 2 : 3;
                                            int _38224;
                                            float _38227;
                                            _38227 = 0.0;
                                            _38224 = 0;
                                            float _38233;
                                            for (; _38224 < _40111; _38227 = _38233, _38224++)
                                            {
                                                _38233 = _38227;
                                                for (int _38230 = 0; _38230 < _40111; )
                                                {
                                                    _38233 += ((_25559[_38230].x * _25559[_38224].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_25607 + float2(_25560[_38230].x, _25560[_38224].y)), _25549.xy, _25549.zw), _25365).xy, _25365));
                                                    _38230++;
                                                    continue;
                                                }
                                            }
                                            _38234 = _38227 * (_25611 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _38235 = _38234;
                                        break;
                                    }
                                    uint _25375 = _24009 - _25271;
                                    if (_25375 >= uint(_416._m21.w))
                                    {
                                        _38235 = 1.0;
                                        break;
                                    }
                                    float _25396 = _416._m27[_25375].w * length(_25148 - _416._m27[_25375].xyz);
                                    float3 _25414 = ((_25148 + (_6488 * (_25396 * _416._m25.x))) + (_24043 * (_25396 * _416._m25.y))) - _416._m27[_25375].xyz;
                                    float3 _25416 = abs(_25414);
                                    float _25418 = _25416.x;
                                    float _25420 = _25416.y;
                                    bool _25421 = _25418 >= _25420;
                                    bool _25429;
                                    if (_25421)
                                    {
                                        _25429 = _25418 >= _25416.z;
                                    }
                                    else
                                    {
                                        _25429 = _25421;
                                    }
                                    float _38209;
                                    int _38211;
                                    if (_25429)
                                    {
                                        _38211 = (_25414.x > 0.0) ? 0 : 1;
                                        _38209 = _25418;
                                    }
                                    else
                                    {
                                        float _25441 = _25416.z;
                                        bool _25442 = _25420 >= _25441;
                                        int _38212;
                                        if (_25442)
                                        {
                                            _38212 = (_25414.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38212 = (_25414.z > 0.0) ? 4 : 5;
                                        }
                                        _38211 = _38212;
                                        _38209 = _25442 ? _25420 : _25441;
                                    }
                                    if (_38209 <= 0.0)
                                    {
                                        _38235 = 1.0;
                                        break;
                                    }
                                    float2 _25479 = float2(dot(_25414, _1094[_38211]), dot(_25414, _1103[_38211])) / float2(_38209 * _416._m24.z);
                                    float _25486 = _416._m28[_25375].z + (_416._m28[_25375].w / _38209);
                                    if (_25486 > 1.0)
                                    {
                                        _38235 = 1.0;
                                        break;
                                    }
                                    float2 _25504 = _416._m28[_25375].xy + (float2(float(spvSMod(_38211, 3)), float(_38211 / 3)) * _416._m24.xy);
                                    float2 _25744 = _416._m22.xy * 0.5;
                                    float2 _25749 = _25504 + (float2(0.5 + (0.5 * _25479.x), 0.5 - (0.5 * _25479.y)) * _416._m24.xy);
                                    float4 _25762 = float4(_25504 + _25744, (_25504 + _416._m24.xy) - _25744);
                                    float _38223;
                                    do
                                    {
                                        int _25788 = int(_416._m22.z);
                                        if (_25788 <= 0)
                                        {
                                            _38223 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_25749, _25762.xy, _25762.zw), _25486).xy, _25486);
                                            break;
                                        }
                                        float2 _25811 = (_25749 / _416._m22.xy) + float2(0.5);
                                        float2 _25812 = floor(_25811);
                                        float2 _25817 = _25811 - _25812;
                                        float2 _25820 = _25812 - float2(0.5);
                                        bool _25824 = _25788 == 1;
                                        if (_25824)
                                        {
                                            float2 _25827 = _25817 * 2.0;
                                            _25772[0] = float2(3.0) - _25827;
                                            _25772[1] = float2(1.0) + _25827;
                                            _25773[0] = ((float2(2.0) - _25817) / _25772[0]) - float2(1.0);
                                            _25773[1] = (_25817 / _25772[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25854 = _25817 * 3.0;
                                            _25772[0] = float2(4.0) - _25854;
                                            _25772[1] = float2(7.0);
                                            _25772[2] = float2(1.0) + _25854;
                                            _25773[0] = ((float2(3.0) - (_25817 * 2.0)) / _25772[0]) - float2(2.0);
                                            _25773[1] = (float2(3.0) + _25817) / _25772[1];
                                            _25773[2] = (_25817 / _25772[2]) + float2(2.0);
                                        }
                                        int _40114 = _25824 ? 2 : 3;
                                        int _38213;
                                        float _38216;
                                        _38216 = 0.0;
                                        _38213 = 0;
                                        float _38222;
                                        for (; _38213 < _40114; _38216 = _38222, _38213++)
                                        {
                                            _38222 = _38216;
                                            for (int _38219 = 0; _38219 < _40114; )
                                            {
                                                _38222 += ((_25772[_38219].x * _25772[_38213].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_25820 + float2(_25773[_38219].x, _25773[_38213].y)), _25762.xy, _25762.zw), _25486).xy, _25486));
                                                _38219++;
                                                continue;
                                            }
                                        }
                                        _38223 = _38216 * (_25824 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _38235 = _38223;
                                    break;
                                } while(false);
                                if (_38235 <= 0.0)
                                {
                                    _38298 = float3(0.0);
                                    break;
                                }
                                float3 _38237;
                                float3 _38238;
                                _38238 = float3(1.0);
                                _38237 = float3(0.0);
                                float3 _25182;
                                float3 _25992;
                                for (int _38236 = 0; _38236 < 4; _38238 = _25992, _38237 = _25182, _38236++)
                                {
                                    float _25956 = (_4042[_38236] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                                    float _25963 = (-_25956) * _25956;
                                    _25992 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25963 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25963 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25963 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25963 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25963 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25963 * 0.13495276868343353271484375));
                                    float3 _25175 = _25144 + (_24043 * _4042[_38236]);
                                    float _38265;
                                    do
                                    {
                                        if (_25274)
                                        {
                                            float _26050 = _416._m26[_24009].z * fast::max((_416._m15[_24009] * float4(_25175, 1.0)).w, 0.0);
                                            float4 _26074 = _416._m15[_24009] * float4((_25175 + (_6488 * (_26050 * _416._m25.x))) + (_24043 * (_26050 * _416._m25.y)), 1.0);
                                            float _26076 = _26074.w;
                                            if (_26076 <= 0.0)
                                            {
                                                _38265 = 1.0;
                                                break;
                                            }
                                            float3 _26085 = _26074.xyz / float3(_26076);
                                            float _26087 = _26085.x;
                                            bool _26088 = _26087 < 0.0;
                                            bool _26095;
                                            if (!_26088)
                                            {
                                                _26095 = _26087 > 1.0;
                                            }
                                            else
                                            {
                                                _26095 = _26088;
                                            }
                                            bool _26102;
                                            if (!_26095)
                                            {
                                                _26102 = _26085.y < 0.0;
                                            }
                                            else
                                            {
                                                _26102 = _26095;
                                            }
                                            bool _26109;
                                            if (!_26102)
                                            {
                                                _26109 = _26085.y > 1.0;
                                            }
                                            else
                                            {
                                                _26109 = _26102;
                                            }
                                            bool _26116;
                                            if (!_26109)
                                            {
                                                _26116 = _26085.z > 1.0;
                                            }
                                            else
                                            {
                                                _26116 = _26109;
                                            }
                                            if (_26116)
                                            {
                                                _38265 = 1.0;
                                                break;
                                            }
                                            float _26122 = _26085.z;
                                            float2 _26288 = _416._m22.xy * 0.5;
                                            float2 _26293 = _416._m26[_24009].xy + (_26085.xy * _416._m23.zw);
                                            float4 _26306 = float4(_416._m26[_24009].xy + _26288, (_416._m26[_24009].xy + _416._m23.zw) - _26288);
                                            float _38264;
                                            do
                                            {
                                                int _26332 = int(_416._m22.z);
                                                if (_26332 <= 0)
                                                {
                                                    _38264 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_26293, _26306.xy, _26306.zw), _26122).xy, _26122);
                                                    break;
                                                }
                                                float2 _26355 = (_26293 / _416._m22.xy) + float2(0.5);
                                                float2 _26356 = floor(_26355);
                                                float2 _26361 = _26355 - _26356;
                                                float2 _26364 = _26356 - float2(0.5);
                                                bool _26368 = _26332 == 1;
                                                if (_26368)
                                                {
                                                    float2 _26371 = _26361 * 2.0;
                                                    _26316[0] = float2(3.0) - _26371;
                                                    _26316[1] = float2(1.0) + _26371;
                                                    _26317[0] = ((float2(2.0) - _26361) / _26316[0]) - float2(1.0);
                                                    _26317[1] = (_26361 / _26316[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _26398 = _26361 * 3.0;
                                                    _26316[0] = float2(4.0) - _26398;
                                                    _26316[1] = float2(7.0);
                                                    _26316[2] = float2(1.0) + _26398;
                                                    _26317[0] = ((float2(3.0) - (_26361 * 2.0)) / _26316[0]) - float2(2.0);
                                                    _26317[1] = (float2(3.0) + _26361) / _26316[1];
                                                    _26317[2] = (_26361 / _26316[2]) + float2(2.0);
                                                }
                                                int _40116 = _26368 ? 2 : 3;
                                                int _38254;
                                                float _38257;
                                                _38257 = 0.0;
                                                _38254 = 0;
                                                float _38263;
                                                for (; _38254 < _40116; _38257 = _38263, _38254++)
                                                {
                                                    _38263 = _38257;
                                                    for (int _38260 = 0; _38260 < _40116; )
                                                    {
                                                        _38263 += ((_26316[_38260].x * _26316[_38254].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_26364 + float2(_26317[_38260].x, _26317[_38254].y)), _26306.xy, _26306.zw), _26122).xy, _26122));
                                                        _38260++;
                                                        continue;
                                                    }
                                                }
                                                _38264 = _38257 * (_26368 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _38265 = _38264;
                                            break;
                                        }
                                        uint _26132 = _24009 - _25271;
                                        if (_26132 >= uint(_416._m21.w))
                                        {
                                            _38265 = 1.0;
                                            break;
                                        }
                                        float _26153 = _416._m27[_26132].w * length(_25175 - _416._m27[_26132].xyz);
                                        float3 _26171 = ((_25175 + (_6488 * (_26153 * _416._m25.x))) + (_24043 * (_26153 * _416._m25.y))) - _416._m27[_26132].xyz;
                                        float3 _26173 = abs(_26171);
                                        float _26175 = _26173.x;
                                        float _26177 = _26173.y;
                                        bool _26178 = _26175 >= _26177;
                                        bool _26186;
                                        if (_26178)
                                        {
                                            _26186 = _26175 >= _26173.z;
                                        }
                                        else
                                        {
                                            _26186 = _26178;
                                        }
                                        float _38239;
                                        int _38241;
                                        if (_26186)
                                        {
                                            _38241 = (_26171.x > 0.0) ? 0 : 1;
                                            _38239 = _26175;
                                        }
                                        else
                                        {
                                            float _26198 = _26173.z;
                                            bool _26199 = _26177 >= _26198;
                                            int _38242;
                                            if (_26199)
                                            {
                                                _38242 = (_26171.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _38242 = (_26171.z > 0.0) ? 4 : 5;
                                            }
                                            _38241 = _38242;
                                            _38239 = _26199 ? _26177 : _26198;
                                        }
                                        if (_38239 <= 0.0)
                                        {
                                            _38265 = 1.0;
                                            break;
                                        }
                                        float2 _26236 = float2(dot(_26171, _1094[_38241]), dot(_26171, _1103[_38241])) / float2(_38239 * _416._m24.z);
                                        float _26243 = _416._m28[_26132].z + (_416._m28[_26132].w / _38239);
                                        if (_26243 > 1.0)
                                        {
                                            _38265 = 1.0;
                                            break;
                                        }
                                        float2 _26261 = _416._m28[_26132].xy + (float2(float(spvSMod(_38241, 3)), float(_38241 / 3)) * _416._m24.xy);
                                        float2 _26501 = _416._m22.xy * 0.5;
                                        float2 _26506 = _26261 + (float2(0.5 + (0.5 * _26236.x), 0.5 - (0.5 * _26236.y)) * _416._m24.xy);
                                        float4 _26519 = float4(_26261 + _26501, (_26261 + _416._m24.xy) - _26501);
                                        float _38253;
                                        do
                                        {
                                            int _26545 = int(_416._m22.z);
                                            if (_26545 <= 0)
                                            {
                                                _38253 = spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_26506, _26519.xy, _26519.zw), _26243).xy, _26243);
                                                break;
                                            }
                                            float2 _26568 = (_26506 / _416._m22.xy) + float2(0.5);
                                            float2 _26569 = floor(_26568);
                                            float2 _26574 = _26568 - _26569;
                                            float2 _26577 = _26569 - float2(0.5);
                                            bool _26581 = _26545 == 1;
                                            if (_26581)
                                            {
                                                float2 _26584 = _26574 * 2.0;
                                                _26529[0] = float2(3.0) - _26584;
                                                _26529[1] = float2(1.0) + _26584;
                                                _26530[0] = ((float2(2.0) - _26574) / _26529[0]) - float2(1.0);
                                                _26530[1] = (_26574 / _26529[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _26611 = _26574 * 3.0;
                                                _26529[0] = float2(4.0) - _26611;
                                                _26529[1] = float2(7.0);
                                                _26529[2] = float2(1.0) + _26611;
                                                _26530[0] = ((float2(3.0) - (_26574 * 2.0)) / _26529[0]) - float2(2.0);
                                                _26530[1] = (float2(3.0) + _26574) / _26529[1];
                                                _26530[2] = (_26574 / _26529[2]) + float2(2.0);
                                            }
                                            int _40119 = _26581 ? 2 : 3;
                                            int _38243;
                                            float _38246;
                                            _38246 = 0.0;
                                            _38243 = 0;
                                            float _38252;
                                            for (; _38243 < _40119; _38246 = _38252, _38243++)
                                            {
                                                _38252 = _38246;
                                                for (int _38249 = 0; _38249 < _40119; )
                                                {
                                                    _38252 += ((_26529[_38249].x * _26529[_38243].y) * spvDepthCast(_436).sample_compare(_436Smplr, float3(fast::clamp(_416._m22.xy * (_26577 + float2(_26530[_38249].x, _26530[_38243].y)), _26519.xy, _26519.zw), _26243).xy, _26243));
                                                    _38249++;
                                                    continue;
                                                }
                                            }
                                            _38253 = _38246 * (_26581 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _38265 = _38253;
                                        break;
                                    } while(false);
                                    _25182 = _38237 + ((_38238 - _25992) * _38265);
                                }
                                _38298 = _38237;
                                break;
                            } while(false);
                            _38299 = _38298;
                        }
                        else
                        {
                            float _26713 = (1200.0 / _21313) / (0.60000002384185791015625 + (6.0 * _3935._m1.y));
                            float _26720 = (-_26713) * _26713;
                            _38299 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_26720 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_26720 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_26720 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_26720 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_26720 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_26720 * 0.13495276868343353271484375));
                        }
                        _39791 = _21508 + ((_38299 * _24074) * ((fast::clamp(0.300000011920928955078125 - dot(_6488, _24043), 0.0, 1.0) * _37742) * 2.0));
                    }
                    else
                    {
                        _39791 = _21508;
                    }
                }
                _38065 = _38090;
                _38030 = _38032;
            }
            else
            {
                _38065 = _21400;
                _38030 = _38031;
            }
            float _21576 = fast::clamp(_37739 * mix(_3935._m2.x, _3935._m2.y, _3935._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _21580 = reflect(-_6477, _37741);
            bool _26766 = _416._m29.x > 0.5;
            float3 _37895;
            float3 _37905;
            if (_26766)
            {
                float _26860 = (_416._m29.z * _37741.x) - (_416._m29.w * _37741.z);
                float _26873 = (_416._m29.w * _37741.x) + (_416._m29.z * _37741.z);
                float _26891 = 1.09254801273345947265625 * _26860;
                spvUnsafeArray<float, 9> _34332 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _37741.y, 0.48860299587249755859375 * _26873, 0.48860299587249755859375 * _26860, _26891 * _37741.y, (1.09254801273345947265625 * _37741.y) * _26873, 0.3153919875621795654296875 * (((3.0 * _26873) * _26873) - 1.0), _26891 * _26873, 0.546274006366729736328125 * ((_26860 * _26860) - (_37741.y * _37741.y)) });
                spvUnsafeArray<float, 9> _26805 = _34332;
                float3 _37880;
                _37880 = float3(0.0);
                for (int _37879 = 0; _37879 < 9; )
                {
                    _37880 += (_2664.read(uint2((int2(496, 256) + int2(_37879, 0))), 0).xyz * _26805[_37879]);
                    _37879++;
                    continue;
                }
                float _26986 = _21580.x;
                float _26991 = _21580.z;
                float2 _27023 = float2((precise::atan2((_416._m29.z * _26986) - (_416._m29.w * _26991), -((_416._m29.w * _26986) + (_416._m29.z * _26991))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_21580.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _26955 = _21576 * 5.0;
                int _26958 = min(int(_26955), 4);
                float2 _27044 = (_27023 * float2(_2721[_26958].zw)) - float2(0.5);
                float2 _27046 = floor(_27044);
                float2 _27049 = _27044 - _27046;
                int _27052 = int(_27046.x);
                int _27055 = int(_27046.y);
                int _37881;
                if (_27052 < 0)
                {
                    _37881 = _27052 + _2721[_26958].z;
                }
                else
                {
                    _37881 = _27052;
                }
                int _37882;
                if (_37881 >= _2721[_26958].z)
                {
                    _37882 = _37881 - _2721[_26958].z;
                }
                else
                {
                    _37882 = _37881;
                }
                int _27075 = _37882 + 1;
                int _40120 = (_27075 == _2721[_26958].z) ? 0 : _27075;
                int _27090 = min((_27055 + 1), (_2721[_26958].w - 1));
                int _27092 = max(_27055, 0);
                float3 _27145 = float3(_27049.x);
                int _26965 = _26958 + 1;
                float2 _27177 = (_27023 * float2(_2721[_26965].zw)) - float2(0.5);
                float2 _27179 = floor(_27177);
                float2 _27182 = _27177 - _27179;
                int _27185 = int(_27179.x);
                int _27188 = int(_27179.y);
                int _37888;
                if (_27185 < 0)
                {
                    _37888 = _27185 + _2721[_26965].z;
                }
                else
                {
                    _37888 = _27185;
                }
                int _37889;
                if (_37888 >= _2721[_26965].z)
                {
                    _37889 = _37888 - _2721[_26965].z;
                }
                else
                {
                    _37889 = _37888;
                }
                int _27208 = _37889 + 1;
                int _40121 = (_27208 == _2721[_26965].z) ? 0 : _27208;
                int _27223 = min((_27188 + 1), (_2721[_26965].w - 1));
                int _27225 = max(_27188, 0);
                float3 _27278 = float3(_27182.x);
                float3 _26980 = mix(mix(mix(_2664.read(uint2((_2721[_26958].xy + int2(_37882, _27092))), 0).xyz, _2664.read(uint2((_2721[_26958].xy + int2(_40120, _27092))), 0).xyz, _27145), mix(_2664.read(uint2((_2721[_26958].xy + int2(_37882, _27090))), 0).xyz, _2664.read(uint2((_2721[_26958].xy + int2(_40120, _27090))), 0).xyz, _27145), float3(_27049.y)), mix(mix(_2664.read(uint2((_2721[_26965].xy + int2(_37889, _27225))), 0).xyz, _2664.read(uint2((_2721[_26965].xy + int2(_40121, _27225))), 0).xyz, _27278), mix(_2664.read(uint2((_2721[_26965].xy + int2(_37889, _27223))), 0).xyz, _2664.read(uint2((_2721[_26965].xy + int2(_40121, _27223))), 0).xyz, _27278), float3(_27182.y)), float3(_26955 - float(_26958))) * _416._m29.y;
                _37905 = _26980;
                _37895 = fast::max(_37880, float3(0.0)) * _416._m29.y;
            }
            else
            {
                float3 _27306 = mix(_416._m9.xyz, _416._m8.xyz, float3((_37741.y * 0.5) + 0.5)) * _416._m8.w;
                _37905 = mix(mix(_416._m9.xyz, _416._m8.xyz, float3((_21580.y * 0.5) + 0.5)) * _416._m8.w, _27306, float3(_21576));
                _37895 = _27306;
            }
            float3 _37996;
            if (_416._m34.y > 0.5)
            {
                int _27443 = int(_416._m34.y);
                int _27446 = int(_416._m34.x);
                float3 _37903;
                _37903 = _37895;
                float3 _39784;
                for (int _37902 = 0; _37902 < _27443; _37903 = _39784, _37902++)
                {
                    int _27458 = 8 * (_27446 + _37902);
                    float4 _27667 = as_type<float4>(_1414._m0[_27458 + 3]);
                    float4 _27711 = as_type<float4>(_1414._m0[_27458]);
                    float4 _27717 = as_type<float4>(_1414._m0[_27458 + 1]);
                    float4 _27723 = as_type<float4>(_1414._m0[_27458 + 2]);
                    float3 _27685 = _27711.xyz;
                    float _27689 = _27711.w;
                    float3 _27692 = _27717.xyz;
                    float _27696 = _27717.w;
                    float3 _27699 = _27723.xyz;
                    float _27703 = _27723.w;
                    float3 _27705 = float3(dot(_27685, in.m_3700) + _27689, dot(_27692, in.m_3700) + _27696, dot(_27699, in.m_3700) + _27703);
                    float3 _27467 = _27667.xyz;
                    float _27469 = _27667.w;
                    float _38112;
                    do
                    {
                        float3 _27735 = _27467 - abs(_27705);
                        float _27743 = fast::min(_27735.x, fast::min(_27735.y, _27735.z));
                        if (_27743 <= 0.0)
                        {
                            _38112 = 0.0;
                            break;
                        }
                        if (_27469 <= 0.0)
                        {
                            _38112 = 1.0;
                            break;
                        }
                        float _27755 = fast::min(_27743 / _27469, 1.0);
                        _38112 = (_27755 * _27755) * (3.0 - (2.0 * _27755));
                        break;
                    } while(false);
                    if (_38112 <= 0.0)
                    {
                        _39784 = _37903;
                        continue;
                    }
                    float3 _27478 = as_type<float4>(_1414._m0[_27458 + 4]).xyz;
                    float4 _27776 = as_type<float4>(_1414._m0[_27458 + 5]);
                    int _27782 = int(((device uint*)&_1414._m0[_27458 + 6])[0u]);
                    float _27792 = dot(_27685, _37741);
                    float _27798 = dot(_27692, _37741);
                    float _27804 = dot(_27699, _37741);
                    float3 _27805 = float3(_27792, _27798, _27804);
                    float3 _27498 = (in.m_3700 + (_37741 * _27776.x)) + (_6477 * _27776.y);
                    float3 _27517 = fast::clamp((((float3(dot(_27685, _27498) + _27689, dot(_27692, _27498) + _27696, dot(_27699, _27498) + _27703) + _27467) / fast::max(_27467 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _27478) - float3(0.5), float3(0.0), _27478 - float3(1.0));
                    int3 _27519 = int3(_27478);
                    int3 _27526 = min(int3(_27517), max((_27519 - int3(2)), int3(0)));
                    float3 _27530 = _27517 - float3(_27526);
                    float _27885 = 0.48860299587249755859375 * _27798;
                    float _27888 = 0.48860299587249755859375 * _27804;
                    float _27891 = 0.48860299587249755859375 * _27792;
                    float _27896 = 1.09254801273345947265625 * _27792;
                    float _27899 = _27896 * _27798;
                    float _27905 = (1.09254801273345947265625 * _27798) * _27804;
                    float _27913 = 0.3153919875621795654296875 * (((3.0 * _27804) * _27804) - 1.0);
                    float _27919 = _27896 * _27804;
                    float _27933 = 0.546274006366729736328125 * ((_27792 * _27792) - (_27798 * _27798));
                    int3 _27952 = _27519 - int3(1);
                    int3 _27953 = min(_27526, _27952);
                    int _27958 = _27519.x;
                    int _27962 = _27519.y;
                    int _27970 = _27782 + ((_27953.x + (_27958 * (_27953.y + (_27962 * _27953.z)))) * 4);
                    float3 _27973 = float3(1.0) - _27530;
                    float3 _27991 = (((((float3(_27953) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _28001 = dot(_27991 * rsqrt(fast::max(dot(_27991, _27991), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    float _28004 = _27973.x;
                    float _28006 = _27973.y;
                    float _28007 = _28004 * _28006;
                    float _28009 = _27973.z;
                    int _28033 = _27970 + 3;
                    float _28019 = ((_28007 * _28009) * ((0.25 * (_28001 * _28001)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28033])[1u])).y > 0.5);
                    int _28063 = _27970 + 1;
                    int _28067 = _27970 + 2;
                    float2 _28079 = float2(as_type<half2>(_1414._m0[_27970].y));
                    float2 _28088 = float2(as_type<half2>(_1414._m0[_28063].x));
                    float2 _28097 = float2(as_type<half2>(_1414._m0[_28063].w));
                    float2 _28106 = float2(as_type<half2>(_1414._m0[_28067].z));
                    float3 _28194 = (((((((float3(float2(as_type<half2>(_1414._m0[_27970].x)), _28079.x) * 0.2820949852466583251953125) + (float3(_28079.y, float2(as_type<half2>(_1414._m0[_27970].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_27970].w)), _28088.x) * _27888)) + (float3(_28088.y, float2(as_type<half2>(_1414._m0[_28063].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_28063].z)), _28097.x) * _27899)) + (float3(_28097.y, float2(as_type<half2>(_1414._m0[_28067].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_28067].y)), _28106.x) * _27913)) + (float3(_28106.y, float2(as_type<half2>(_1414._m0[_28067].w))) * _27919);
                    int3 _28222 = min((_27526 + int3(1, 0, 0)), _27952);
                    int _28239 = _27782 + ((_28222.x + (_27958 * (_28222.y + (_27962 * _28222.z)))) * 4);
                    float3 _28260 = (((((float3(_28222) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _28270 = dot(_28260 * rsqrt(fast::max(dot(_28260, _28260), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    float _28276 = _27530.x * _28006;
                    int _28302 = _28239 + 3;
                    float _28288 = ((_28276 * _28009) * ((0.25 * (_28270 * _28270)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28302])[1u])).y > 0.5);
                    int _28332 = _28239 + 1;
                    int _28336 = _28239 + 2;
                    float2 _28348 = float2(as_type<half2>(_1414._m0[_28239].y));
                    float2 _28357 = float2(as_type<half2>(_1414._m0[_28332].x));
                    float2 _28366 = float2(as_type<half2>(_1414._m0[_28332].w));
                    float2 _28375 = float2(as_type<half2>(_1414._m0[_28336].z));
                    float3 _28463 = (((((((float3(float2(as_type<half2>(_1414._m0[_28239].x)), _28348.x) * 0.2820949852466583251953125) + (float3(_28348.y, float2(as_type<half2>(_1414._m0[_28239].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_28239].w)), _28357.x) * _27888)) + (float3(_28357.y, float2(as_type<half2>(_1414._m0[_28332].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_28332].z)), _28366.x) * _27899)) + (float3(_28366.y, float2(as_type<half2>(_1414._m0[_28336].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_28336].y)), _28375.x) * _27913)) + (float3(_28375.y, float2(as_type<half2>(_1414._m0[_28336].w))) * _27919);
                    int3 _28491 = min((_27526 + int3(0, 1, 0)), _27952);
                    int _28508 = _27782 + ((_28491.x + (_27958 * (_28491.y + (_27962 * _28491.z)))) * 4);
                    float3 _28529 = (((((float3(_28491) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _28539 = dot(_28529 * rsqrt(fast::max(dot(_28529, _28529), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    float _28545 = _28004 * _27530.y;
                    int _28571 = _28508 + 3;
                    float _28557 = ((_28545 * _28009) * ((0.25 * (_28539 * _28539)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28571])[1u])).y > 0.5);
                    int _28601 = _28508 + 1;
                    int _28605 = _28508 + 2;
                    float2 _28617 = float2(as_type<half2>(_1414._m0[_28508].y));
                    float2 _28626 = float2(as_type<half2>(_1414._m0[_28601].x));
                    float2 _28635 = float2(as_type<half2>(_1414._m0[_28601].w));
                    float2 _28644 = float2(as_type<half2>(_1414._m0[_28605].z));
                    float3 _28732 = (((((((float3(float2(as_type<half2>(_1414._m0[_28508].x)), _28617.x) * 0.2820949852466583251953125) + (float3(_28617.y, float2(as_type<half2>(_1414._m0[_28508].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_28508].w)), _28626.x) * _27888)) + (float3(_28626.y, float2(as_type<half2>(_1414._m0[_28601].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_28601].z)), _28635.x) * _27899)) + (float3(_28635.y, float2(as_type<half2>(_1414._m0[_28605].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_28605].y)), _28644.x) * _27913)) + (float3(_28644.y, float2(as_type<half2>(_1414._m0[_28605].w))) * _27919);
                    int3 _28760 = min((_27526 + int3(1, 1, 0)), _27952);
                    int _28777 = _27782 + ((_28760.x + (_27958 * (_28760.y + (_27962 * _28760.z)))) * 4);
                    float3 _28798 = (((((float3(_28760) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _28808 = dot(_28798 * rsqrt(fast::max(dot(_28798, _28798), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    float _28814 = _27530.x * _27530.y;
                    int _28840 = _28777 + 3;
                    float _28826 = ((_28814 * _28009) * ((0.25 * (_28808 * _28808)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_28840])[1u])).y > 0.5);
                    int _28870 = _28777 + 1;
                    int _28874 = _28777 + 2;
                    float2 _28886 = float2(as_type<half2>(_1414._m0[_28777].y));
                    float2 _28895 = float2(as_type<half2>(_1414._m0[_28870].x));
                    float2 _28904 = float2(as_type<half2>(_1414._m0[_28870].w));
                    float2 _28913 = float2(as_type<half2>(_1414._m0[_28874].z));
                    float3 _29001 = (((((((float3(float2(as_type<half2>(_1414._m0[_28777].x)), _28886.x) * 0.2820949852466583251953125) + (float3(_28886.y, float2(as_type<half2>(_1414._m0[_28777].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_28777].w)), _28895.x) * _27888)) + (float3(_28895.y, float2(as_type<half2>(_1414._m0[_28870].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_28870].z)), _28904.x) * _27899)) + (float3(_28904.y, float2(as_type<half2>(_1414._m0[_28874].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_28874].y)), _28913.x) * _27913)) + (float3(_28913.y, float2(as_type<half2>(_1414._m0[_28874].w))) * _27919);
                    int3 _29029 = min((_27526 + int3(0, 0, 1)), _27952);
                    int _29046 = _27782 + ((_29029.x + (_27958 * (_29029.y + (_27962 * _29029.z)))) * 4);
                    float3 _29067 = (((((float3(_29029) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _29077 = dot(_29067 * rsqrt(fast::max(dot(_29067, _29067), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    int _29109 = _29046 + 3;
                    float _29095 = ((_28007 * _27530.z) * ((0.25 * (_29077 * _29077)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29109])[1u])).y > 0.5);
                    int _29139 = _29046 + 1;
                    int _29143 = _29046 + 2;
                    float2 _29155 = float2(as_type<half2>(_1414._m0[_29046].y));
                    float2 _29164 = float2(as_type<half2>(_1414._m0[_29139].x));
                    float2 _29173 = float2(as_type<half2>(_1414._m0[_29139].w));
                    float2 _29182 = float2(as_type<half2>(_1414._m0[_29143].z));
                    float3 _29270 = (((((((float3(float2(as_type<half2>(_1414._m0[_29046].x)), _29155.x) * 0.2820949852466583251953125) + (float3(_29155.y, float2(as_type<half2>(_1414._m0[_29046].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_29046].w)), _29164.x) * _27888)) + (float3(_29164.y, float2(as_type<half2>(_1414._m0[_29139].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_29139].z)), _29173.x) * _27899)) + (float3(_29173.y, float2(as_type<half2>(_1414._m0[_29143].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_29143].y)), _29182.x) * _27913)) + (float3(_29182.y, float2(as_type<half2>(_1414._m0[_29143].w))) * _27919);
                    float4 _27597 = (((float4((_28194 + (float3(float2(as_type<half2>(_1414._m0[_28033].x)), float2(as_type<half2>(_1414._m0[_28033].y)).x) * _27933)) * _28019, _28019) + float4((_28463 + (float3(float2(as_type<half2>(_1414._m0[_28302].x)), float2(as_type<half2>(_1414._m0[_28302].y)).x) * _27933)) * _28288, _28288)) + float4((_28732 + (float3(float2(as_type<half2>(_1414._m0[_28571].x)), float2(as_type<half2>(_1414._m0[_28571].y)).x) * _27933)) * _28557, _28557)) + float4((_29001 + (float3(float2(as_type<half2>(_1414._m0[_28840].x)), float2(as_type<half2>(_1414._m0[_28840].y)).x) * _27933)) * _28826, _28826)) + float4((_29270 + (float3(float2(as_type<half2>(_1414._m0[_29109].x)), float2(as_type<half2>(_1414._m0[_29109].y)).x) * _27933)) * _29095, _29095);
                    int3 _29298 = min((_27526 + int3(1, 0, 1)), _27952);
                    int _29315 = _27782 + ((_29298.x + (_27958 * (_29298.y + (_27962 * _29298.z)))) * 4);
                    float3 _29336 = (((((float3(_29298) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _29346 = dot(_29336 * rsqrt(fast::max(dot(_29336, _29336), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    int _29378 = _29315 + 3;
                    float _29364 = ((_28276 * _27530.z) * ((0.25 * (_29346 * _29346)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29378])[1u])).y > 0.5);
                    int _29408 = _29315 + 1;
                    int _29412 = _29315 + 2;
                    float2 _29424 = float2(as_type<half2>(_1414._m0[_29315].y));
                    float2 _29433 = float2(as_type<half2>(_1414._m0[_29408].x));
                    float2 _29442 = float2(as_type<half2>(_1414._m0[_29408].w));
                    float2 _29451 = float2(as_type<half2>(_1414._m0[_29412].z));
                    float3 _29539 = (((((((float3(float2(as_type<half2>(_1414._m0[_29315].x)), _29424.x) * 0.2820949852466583251953125) + (float3(_29424.y, float2(as_type<half2>(_1414._m0[_29315].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_29315].w)), _29433.x) * _27888)) + (float3(_29433.y, float2(as_type<half2>(_1414._m0[_29408].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_29408].z)), _29442.x) * _27899)) + (float3(_29442.y, float2(as_type<half2>(_1414._m0[_29412].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_29412].y)), _29451.x) * _27913)) + (float3(_29451.y, float2(as_type<half2>(_1414._m0[_29412].w))) * _27919);
                    int3 _29567 = min((_27526 + int3(0, 1, 1)), _27952);
                    int _29584 = _27782 + ((_29567.x + (_27958 * (_29567.y + (_27962 * _29567.z)))) * 4);
                    float3 _29605 = (((((float3(_29567) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _29615 = dot(_29605 * rsqrt(fast::max(dot(_29605, _29605), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    int _29647 = _29584 + 3;
                    float _29633 = ((_28545 * _27530.z) * ((0.25 * (_29615 * _29615)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29647])[1u])).y > 0.5);
                    int _29677 = _29584 + 1;
                    int _29681 = _29584 + 2;
                    float2 _29693 = float2(as_type<half2>(_1414._m0[_29584].y));
                    float2 _29702 = float2(as_type<half2>(_1414._m0[_29677].x));
                    float2 _29711 = float2(as_type<half2>(_1414._m0[_29677].w));
                    float2 _29720 = float2(as_type<half2>(_1414._m0[_29681].z));
                    float3 _29808 = (((((((float3(float2(as_type<half2>(_1414._m0[_29584].x)), _29693.x) * 0.2820949852466583251953125) + (float3(_29693.y, float2(as_type<half2>(_1414._m0[_29584].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_29584].w)), _29702.x) * _27888)) + (float3(_29702.y, float2(as_type<half2>(_1414._m0[_29677].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_29677].z)), _29711.x) * _27899)) + (float3(_29711.y, float2(as_type<half2>(_1414._m0[_29681].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_29681].y)), _29720.x) * _27913)) + (float3(_29720.y, float2(as_type<half2>(_1414._m0[_29681].w))) * _27919);
                    int3 _29836 = min((_27526 + int3(1)), _27952);
                    int _29853 = _27782 + ((_29836.x + (_27958 * (_29836.y + (_27962 * _29836.z)))) * 4);
                    float3 _29874 = (((((float3(_29836) + float3(0.5)) / _27478) * _27467) * 2.0) - _27467) - _27705;
                    float _29884 = dot(_29874 * rsqrt(fast::max(dot(_29874, _29874), 1.0000000133514319600180897396058e-10)), _27805) + 1.0;
                    int _29916 = _29853 + 3;
                    float _29902 = ((_28814 * _27530.z) * ((0.25 * (_29884 * _29884)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_29916])[1u])).y > 0.5);
                    int _29946 = _29853 + 1;
                    int _29950 = _29853 + 2;
                    float2 _29962 = float2(as_type<half2>(_1414._m0[_29853].y));
                    float2 _29971 = float2(as_type<half2>(_1414._m0[_29946].x));
                    float2 _29980 = float2(as_type<half2>(_1414._m0[_29946].w));
                    float2 _29989 = float2(as_type<half2>(_1414._m0[_29950].z));
                    float3 _30077 = (((((((float3(float2(as_type<half2>(_1414._m0[_29853].x)), _29962.x) * 0.2820949852466583251953125) + (float3(_29962.y, float2(as_type<half2>(_1414._m0[_29853].z))) * _27885)) + (float3(float2(as_type<half2>(_1414._m0[_29853].w)), _29971.x) * _27888)) + (float3(_29971.y, float2(as_type<half2>(_1414._m0[_29946].y))) * _27891)) + (float3(float2(as_type<half2>(_1414._m0[_29946].z)), _29980.x) * _27899)) + (float3(_29980.y, float2(as_type<half2>(_1414._m0[_29950].x))) * _27905)) + (float3(float2(as_type<half2>(_1414._m0[_29950].y)), _29989.x) * _27913)) + (float3(_29989.y, float2(as_type<half2>(_1414._m0[_29950].w))) * _27919);
                    float4 _27636 = ((_27597 + float4((_29539 + (float3(float2(as_type<half2>(_1414._m0[_29378].x)), float2(as_type<half2>(_1414._m0[_29378].y)).x) * _27933)) * _29364, _29364)) + float4((_29808 + (float3(float2(as_type<half2>(_1414._m0[_29647].x)), float2(as_type<half2>(_1414._m0[_29647].y)).x) * _27933)) * _29633, _29633)) + float4((_30077 + (float3(float2(as_type<half2>(_1414._m0[_29916].x)), float2(as_type<half2>(_1414._m0[_29916].y)).x) * _27933)) * _29902, _29902);
                    float _27640 = _27636.w;
                    float3 _39785;
                    if (_27640 > 9.9999997473787516355514526367188e-06)
                    {
                        _39785 = mix(_37903, (fast::max(_27636.xyz, float3(0.0)) / float3(_27640)) * _27776.z, float3(_38112));
                    }
                    else
                    {
                        _39785 = _37903;
                    }
                    _39784 = _39785;
                }
                _37996 = _37903;
            }
            else
            {
                _37996 = _37895;
            }
            float3 _38017;
            if (_416._m34.x > 0.5)
            {
                int _30125 = int(_416._m34.x);
                float _37908;
                float3 _37974;
                _37974 = float3(0.0);
                _37908 = 0.0;
                float _39789;
                float3 _39790;
                for (int _37907 = 0; _37907 < _30125; _37974 = _39790, _37908 = _39789, _37907++)
                {
                    if (_37908 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _30137 = _37907 * 8;
                    float4 _30252 = as_type<float4>(_1414._m0[_30137]);
                    float4 _30258 = as_type<float4>(_1414._m0[_30137 + 1]);
                    float4 _30264 = as_type<float4>(_1414._m0[_30137 + 2]);
                    float3 _30226 = _30252.xyz;
                    float3 _30233 = _30258.xyz;
                    float3 _30240 = _30264.xyz;
                    float3 _30246 = float3(dot(_30226, in.m_3700) + _30252.w, dot(_30233, in.m_3700) + _30258.w, dot(_30240, in.m_3700) + _30264.w);
                    float4 _30270 = as_type<float4>(_1414._m0[_30137 + 3]);
                    float _30148 = _30270.w;
                    float _37909;
                    do
                    {
                        float3 _30282 = _30270.xyz - abs(_30246);
                        float _30290 = fast::min(_30282.x, fast::min(_30282.y, _30282.z));
                        if (_30290 <= 0.0)
                        {
                            _37909 = 0.0;
                            break;
                        }
                        if (_30148 <= 0.0)
                        {
                            _37909 = 1.0;
                            break;
                        }
                        float _30302 = fast::min(_30290 / _30148, 1.0);
                        _37909 = (_30302 * _30302) * (3.0 - (2.0 * _30302));
                        break;
                    } while(false);
                    if (_37909 <= 0.0)
                    {
                        _39790 = _37974;
                        _39789 = _37908;
                        continue;
                    }
                    float4 _30317 = as_type<float4>(_1414._m0[_30137 + 4]);
                    float4 _30323 = as_type<float4>(_1414._m0[_30137 + 5]);
                    float3 _30346 = float3(dot(_30226, _21580), dot(_30233, _21580), dot(_30240, _21580));
                    float3 _37911;
                    if (_30317.w > 0.5)
                    {
                        float3 _30170 = _30317.xyz;
                        float3 _30376 = -_30170;
                        float3 _30378 = fast::clamp(_30246, _30376, _30170);
                        float3 _30388 = step(float3(9.9999999747524270787835121154785e-07), abs(_30346));
                        float3 _30398 = mix(float3(1000000015047466219876688855040.0), (mix(_30376, _30170, step(float3(0.0), _30346)) - _30378) / mix(float3(9.9999999747524270787835121154785e-07), _30346, _30388), _30388);
                        float3 _30414 = (_30378 + (_30346 * fast::max(fast::min(_30398.x, fast::min(_30398.y, _30398.z)), 0.0))) - _30323.xyz;
                        float3 _37910;
                        if (dot(_30414, _30414) > 9.9999999600419720025001879548654e-13)
                        {
                            _37910 = fast::normalize(_30414);
                        }
                        else
                        {
                            _37910 = _30346;
                        }
                        _37911 = _37910;
                    }
                    else
                    {
                        _37911 = _30346;
                    }
                    int _30431 = int(((device uint*)&_1414._m0[_30137 + 6])[0u]);
                    float2 _30481 = float2((precise::atan2(_37911.x, -_37911.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_37911.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _30447 = _21576 * 5.0;
                    int _30450 = min(int(_30447), 4);
                    int _30521 = _30431 + _1486[_30450].x;
                    float2 _30528 = (_30481 * float2(_1486[_30450].yz)) - float2(0.5);
                    float2 _30530 = floor(_30528);
                    float2 _30533 = _30528 - _30530;
                    int _30536 = int(_30530.x);
                    int _30539 = int(_30530.y);
                    int _37912;
                    if (_30536 < 0)
                    {
                        _37912 = _30536 + _1486[_30450].y;
                    }
                    else
                    {
                        _37912 = _30536;
                    }
                    int _37913;
                    if (_37912 >= _1486[_30450].y)
                    {
                        _37913 = _37912 - _1486[_30450].y;
                    }
                    else
                    {
                        _37913 = _37912;
                    }
                    int _30559 = _37913 + 1;
                    int _40122 = (_30559 == _1486[_30450].y) ? 0 : _30559;
                    int _30627 = _30521 + (max(_30539, 0) * _1486[_30450].y);
                    int _30629 = _30627 + _37913;
                    int _30631 = _30629 >> 1;
                    uint2 _37919;
                    if ((_30629 & 1) == 0)
                    {
                        _37919 = _1414._m0[_30631].xy;
                    }
                    else
                    {
                        _37919 = _1414._m0[_30631].zw;
                    }
                    int _30667 = _30627 + _40122;
                    int _30669 = _30667 >> 1;
                    uint2 _37921;
                    if ((_30667 & 1) == 0)
                    {
                        _37921 = _1414._m0[_30669].xy;
                    }
                    else
                    {
                        _37921 = _1414._m0[_30669].zw;
                    }
                    int _30703 = _30521 + (min((_30539 + 1), (_1486[_30450].z - 1)) * _1486[_30450].y);
                    int _30705 = _30703 + _37913;
                    int _30707 = _30705 >> 1;
                    uint2 _37924;
                    if ((_30705 & 1) == 0)
                    {
                        _37924 = _1414._m0[_30707].xy;
                    }
                    else
                    {
                        _37924 = _1414._m0[_30707].zw;
                    }
                    int _30743 = _30703 + _40122;
                    int _30745 = _30743 >> 1;
                    uint2 _37925;
                    if ((_30743 & 1) == 0)
                    {
                        _37925 = _1414._m0[_30745].xy;
                    }
                    else
                    {
                        _37925 = _1414._m0[_30745].zw;
                    }
                    float3 _30605 = float3(_30533.x);
                    int _30456 = _30450 + 1;
                    int _30808 = _30431 + _1486[_30456].x;
                    float2 _30815 = (_30481 * float2(_1486[_30456].yz)) - float2(0.5);
                    float2 _30817 = floor(_30815);
                    float2 _30820 = _30815 - _30817;
                    int _30823 = int(_30817.x);
                    int _30826 = int(_30817.y);
                    int _37926;
                    if (_30823 < 0)
                    {
                        _37926 = _30823 + _1486[_30456].y;
                    }
                    else
                    {
                        _37926 = _30823;
                    }
                    int _37927;
                    if (_37926 >= _1486[_30456].y)
                    {
                        _37927 = _37926 - _1486[_30456].y;
                    }
                    else
                    {
                        _37927 = _37926;
                    }
                    int _30846 = _37927 + 1;
                    int _40123 = (_30846 == _1486[_30456].y) ? 0 : _30846;
                    int _30914 = _30808 + (max(_30826, 0) * _1486[_30456].y);
                    int _30916 = _30914 + _37927;
                    int _30918 = _30916 >> 1;
                    uint2 _37933;
                    if ((_30916 & 1) == 0)
                    {
                        _37933 = _1414._m0[_30918].xy;
                    }
                    else
                    {
                        _37933 = _1414._m0[_30918].zw;
                    }
                    int _30954 = _30914 + _40123;
                    int _30956 = _30954 >> 1;
                    uint2 _37935;
                    if ((_30954 & 1) == 0)
                    {
                        _37935 = _1414._m0[_30956].xy;
                    }
                    else
                    {
                        _37935 = _1414._m0[_30956].zw;
                    }
                    int _30990 = _30808 + (min((_30826 + 1), (_1486[_30456].z - 1)) * _1486[_30456].y);
                    int _30992 = _30990 + _37927;
                    int _30994 = _30992 >> 1;
                    uint2 _37938;
                    if ((_30992 & 1) == 0)
                    {
                        _37938 = _1414._m0[_30994].xy;
                    }
                    else
                    {
                        _37938 = _1414._m0[_30994].zw;
                    }
                    int _31030 = _30990 + _40123;
                    int _31032 = _31030 >> 1;
                    uint2 _37939;
                    if ((_31030 & 1) == 0)
                    {
                        _37939 = _1414._m0[_31032].xy;
                    }
                    else
                    {
                        _37939 = _1414._m0[_31032].zw;
                    }
                    float3 _30892 = float3(_30820.x);
                    float3 _30186 = mix(mix(mix(float3(float2(as_type<half2>(_37919.x)), float2(as_type<half2>(_37919.y)).x), float3(float2(as_type<half2>(_37921.x)), float2(as_type<half2>(_37921.y)).x), _30605), mix(float3(float2(as_type<half2>(_37924.x)), float2(as_type<half2>(_37924.y)).x), float3(float2(as_type<half2>(_37925.x)), float2(as_type<half2>(_37925.y)).x), _30605), float3(_30533.y)), mix(mix(float3(float2(as_type<half2>(_37933.x)), float2(as_type<half2>(_37933.y)).x), float3(float2(as_type<half2>(_37935.x)), float2(as_type<half2>(_37935.y)).x), _30892), mix(float3(float2(as_type<half2>(_37938.x)), float2(as_type<half2>(_37938.y)).x), float3(float2(as_type<half2>(_37939.x)), float2(as_type<half2>(_37939.y)).x), _30892), float3(_30820.y)), float3(_30447 - float(_30450))) * _30323.w;
                    float _30190 = _37909 * (1.0 - _37908);
                    _39790 = _37974 + (_30186 * _30190);
                    _39789 = _37908 + _30190;
                }
                _38017 = _37974 + (_37905 * (1.0 - _37908));
            }
            else
            {
                _38017 = _37905;
            }
            float2 _38018;
            if (_26766)
            {
                _38018 = _2765.sample(_2767, (((float2(_21259, _21576) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _31099 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _21576) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _31101 = _31099.x;
                _38018 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_31101 * _31101, exp2((-9.27999973297119140625) * _21259)) * _31101) + _31099.y)) + _31099.zw;
            }
            float3 _21597 = (_21267 * _38018.x) + float3(_38018.y);
            float3 _21615 = _38065 + ((_21597 * _38017) * _37738);
            _39343 = _21615;
            _38760 = ((_37681 * (1.0 - _37740)) * ((_38030 * (float3(1.0) - _21267)) + (((float3(1.0) - _21597) * _37996) * _37738))) + _21615;
        }
        _39334 = _39343;
        _38756 = _38760;
    }
    float4 _6842 = _6837.sample(_2666, _6238);
    float _6860 = -length(_6476);
    float _38947;
    if (_416._m9.w != 0.0)
    {
        float _6884 = _416._m9.w * (in.m_3700 - _416._m6.xyz).y;
        float _38944;
        if (abs(_6884) < 9.9999997473787516355514526367188e-05)
        {
            _38944 = 1.0 - (0.5 * _6884);
        }
        else
        {
            _38944 = (1.0 - exp(fast::min(-_6884, 60.0))) / _6884;
        }
        _38947 = 1.0 - exp((_6860 * (_416._m7.w * exp(fast::min((-_416._m9.w) * (_416._m6.y - _416._m6.w), 30.0)))) * _38944);
    }
    else
    {
        _38947 = 1.0 - exp(_6860 * _416._m7.w);
    }
    float3 _39329;
    if (_416._m34.z > 0.5)
    {
        float3 _39135;
        if (_416._m29.x > 0.5)
        {
            float _31177 = (_416._m29.z * _37694.x) - (_416._m29.w * _37694.z);
            float _31190 = (_416._m29.w * _37694.x) + (_416._m29.z * _37694.z);
            float _31208 = 1.09254801273345947265625 * _31177;
            spvUnsafeArray<float, 9> _34194 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _37694.y, 0.48860299587249755859375 * _31190, 0.48860299587249755859375 * _31177, _31208 * _37694.y, (1.09254801273345947265625 * _37694.y) * _31190, 0.3153919875621795654296875 * (((3.0 * _31190) * _31190) - 1.0), _31208 * _31190, 0.546274006366729736328125 * ((_31177 * _31177) - (_37694.y * _37694.y)) });
            spvUnsafeArray<float, 9> _31122 = _34194;
            float3 _39134;
            _39134 = float3(0.0);
            for (int _39133 = 0; _39133 < 9; )
            {
                _39134 += (_2664.read(uint2((int2(496, 256) + int2(_39133, 0))), 0).xyz * _31122[_39133]);
                _39133++;
                continue;
            }
            _39135 = fast::max(_39134, float3(0.0)) * _416._m29.y;
        }
        else
        {
            _39135 = mix(_416._m9.xyz, _416._m8.xyz, float3((_37694.y * 0.5) + 0.5)) * _416._m8.w;
        }
        float3 _39140;
        if (_416._m34.y > 0.5)
        {
            int _31385 = int(_416._m34.y);
            int _31388 = int(_416._m34.x);
            float3 _39139;
            _39139 = _39135;
            float3 _39877;
            for (int _39138 = 0; _39138 < _31385; _39139 = _39877, _39138++)
            {
                int _31400 = 8 * (_31388 + _39138);
                float4 _31609 = as_type<float4>(_1414._m0[_31400 + 3]);
                float4 _31653 = as_type<float4>(_1414._m0[_31400]);
                float4 _31659 = as_type<float4>(_1414._m0[_31400 + 1]);
                float4 _31665 = as_type<float4>(_1414._m0[_31400 + 2]);
                float3 _31627 = _31653.xyz;
                float _31631 = _31653.w;
                float3 _31634 = _31659.xyz;
                float _31638 = _31659.w;
                float3 _31641 = _31665.xyz;
                float _31645 = _31665.w;
                float3 _31647 = float3(dot(_31627, in.m_3700) + _31631, dot(_31634, in.m_3700) + _31638, dot(_31641, in.m_3700) + _31645);
                float3 _31409 = _31609.xyz;
                float _31411 = _31609.w;
                float _39611;
                do
                {
                    float3 _31677 = _31409 - abs(_31647);
                    float _31685 = fast::min(_31677.x, fast::min(_31677.y, _31677.z));
                    if (_31685 <= 0.0)
                    {
                        _39611 = 0.0;
                        break;
                    }
                    if (_31411 <= 0.0)
                    {
                        _39611 = 1.0;
                        break;
                    }
                    float _31697 = fast::min(_31685 / _31411, 1.0);
                    _39611 = (_31697 * _31697) * (3.0 - (2.0 * _31697));
                    break;
                } while(false);
                if (_39611 <= 0.0)
                {
                    _39877 = _39139;
                    continue;
                }
                float3 _31420 = as_type<float4>(_1414._m0[_31400 + 4]).xyz;
                float4 _31718 = as_type<float4>(_1414._m0[_31400 + 5]);
                int _31724 = int(((device uint*)&_1414._m0[_31400 + 6])[0u]);
                float _31734 = dot(_31627, _37694);
                float _31740 = dot(_31634, _37694);
                float _31746 = dot(_31641, _37694);
                float3 _31747 = float3(_31734, _31740, _31746);
                float3 _31440 = (in.m_3700 + (_37694 * _31718.x)) + (_6477 * _31718.y);
                float3 _31459 = fast::clamp((((float3(dot(_31627, _31440) + _31631, dot(_31634, _31440) + _31638, dot(_31641, _31440) + _31645) + _31409) / fast::max(_31409 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _31420) - float3(0.5), float3(0.0), _31420 - float3(1.0));
                int3 _31461 = int3(_31420);
                int3 _31468 = min(int3(_31459), max((_31461 - int3(2)), int3(0)));
                float3 _31472 = _31459 - float3(_31468);
                float _31827 = 0.48860299587249755859375 * _31740;
                float _31830 = 0.48860299587249755859375 * _31746;
                float _31833 = 0.48860299587249755859375 * _31734;
                float _31838 = 1.09254801273345947265625 * _31734;
                float _31841 = _31838 * _31740;
                float _31847 = (1.09254801273345947265625 * _31740) * _31746;
                float _31855 = 0.3153919875621795654296875 * (((3.0 * _31746) * _31746) - 1.0);
                float _31861 = _31838 * _31746;
                float _31875 = 0.546274006366729736328125 * ((_31734 * _31734) - (_31740 * _31740));
                int3 _31894 = _31461 - int3(1);
                int3 _31895 = min(_31468, _31894);
                int _31900 = _31461.x;
                int _31904 = _31461.y;
                int _31912 = _31724 + ((_31895.x + (_31900 * (_31895.y + (_31904 * _31895.z)))) * 4);
                float3 _31915 = float3(1.0) - _31472;
                float3 _31933 = (((((float3(_31895) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _31943 = dot(_31933 * rsqrt(fast::max(dot(_31933, _31933), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                float _31946 = _31915.x;
                float _31948 = _31915.y;
                float _31949 = _31946 * _31948;
                float _31951 = _31915.z;
                int _31975 = _31912 + 3;
                float _31961 = ((_31949 * _31951) * ((0.25 * (_31943 * _31943)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_31975])[1u])).y > 0.5);
                int _32005 = _31912 + 1;
                int _32009 = _31912 + 2;
                float2 _32021 = float2(as_type<half2>(_1414._m0[_31912].y));
                float2 _32030 = float2(as_type<half2>(_1414._m0[_32005].x));
                float2 _32039 = float2(as_type<half2>(_1414._m0[_32005].w));
                float2 _32048 = float2(as_type<half2>(_1414._m0[_32009].z));
                float3 _32136 = (((((((float3(float2(as_type<half2>(_1414._m0[_31912].x)), _32021.x) * 0.2820949852466583251953125) + (float3(_32021.y, float2(as_type<half2>(_1414._m0[_31912].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_31912].w)), _32030.x) * _31830)) + (float3(_32030.y, float2(as_type<half2>(_1414._m0[_32005].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_32005].z)), _32039.x) * _31841)) + (float3(_32039.y, float2(as_type<half2>(_1414._m0[_32009].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_32009].y)), _32048.x) * _31855)) + (float3(_32048.y, float2(as_type<half2>(_1414._m0[_32009].w))) * _31861);
                int3 _32164 = min((_31468 + int3(1, 0, 0)), _31894);
                int _32181 = _31724 + ((_32164.x + (_31900 * (_32164.y + (_31904 * _32164.z)))) * 4);
                float3 _32202 = (((((float3(_32164) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _32212 = dot(_32202 * rsqrt(fast::max(dot(_32202, _32202), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                float _32218 = _31472.x * _31948;
                int _32244 = _32181 + 3;
                float _32230 = ((_32218 * _31951) * ((0.25 * (_32212 * _32212)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32244])[1u])).y > 0.5);
                int _32274 = _32181 + 1;
                int _32278 = _32181 + 2;
                float2 _32290 = float2(as_type<half2>(_1414._m0[_32181].y));
                float2 _32299 = float2(as_type<half2>(_1414._m0[_32274].x));
                float2 _32308 = float2(as_type<half2>(_1414._m0[_32274].w));
                float2 _32317 = float2(as_type<half2>(_1414._m0[_32278].z));
                float3 _32405 = (((((((float3(float2(as_type<half2>(_1414._m0[_32181].x)), _32290.x) * 0.2820949852466583251953125) + (float3(_32290.y, float2(as_type<half2>(_1414._m0[_32181].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_32181].w)), _32299.x) * _31830)) + (float3(_32299.y, float2(as_type<half2>(_1414._m0[_32274].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_32274].z)), _32308.x) * _31841)) + (float3(_32308.y, float2(as_type<half2>(_1414._m0[_32278].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_32278].y)), _32317.x) * _31855)) + (float3(_32317.y, float2(as_type<half2>(_1414._m0[_32278].w))) * _31861);
                int3 _32433 = min((_31468 + int3(0, 1, 0)), _31894);
                int _32450 = _31724 + ((_32433.x + (_31900 * (_32433.y + (_31904 * _32433.z)))) * 4);
                float3 _32471 = (((((float3(_32433) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _32481 = dot(_32471 * rsqrt(fast::max(dot(_32471, _32471), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                float _32487 = _31946 * _31472.y;
                int _32513 = _32450 + 3;
                float _32499 = ((_32487 * _31951) * ((0.25 * (_32481 * _32481)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32513])[1u])).y > 0.5);
                int _32543 = _32450 + 1;
                int _32547 = _32450 + 2;
                float2 _32559 = float2(as_type<half2>(_1414._m0[_32450].y));
                float2 _32568 = float2(as_type<half2>(_1414._m0[_32543].x));
                float2 _32577 = float2(as_type<half2>(_1414._m0[_32543].w));
                float2 _32586 = float2(as_type<half2>(_1414._m0[_32547].z));
                float3 _32674 = (((((((float3(float2(as_type<half2>(_1414._m0[_32450].x)), _32559.x) * 0.2820949852466583251953125) + (float3(_32559.y, float2(as_type<half2>(_1414._m0[_32450].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_32450].w)), _32568.x) * _31830)) + (float3(_32568.y, float2(as_type<half2>(_1414._m0[_32543].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_32543].z)), _32577.x) * _31841)) + (float3(_32577.y, float2(as_type<half2>(_1414._m0[_32547].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_32547].y)), _32586.x) * _31855)) + (float3(_32586.y, float2(as_type<half2>(_1414._m0[_32547].w))) * _31861);
                int3 _32702 = min((_31468 + int3(1, 1, 0)), _31894);
                int _32719 = _31724 + ((_32702.x + (_31900 * (_32702.y + (_31904 * _32702.z)))) * 4);
                float3 _32740 = (((((float3(_32702) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _32750 = dot(_32740 * rsqrt(fast::max(dot(_32740, _32740), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                float _32756 = _31472.x * _31472.y;
                int _32782 = _32719 + 3;
                float _32768 = ((_32756 * _31951) * ((0.25 * (_32750 * _32750)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_32782])[1u])).y > 0.5);
                int _32812 = _32719 + 1;
                int _32816 = _32719 + 2;
                float2 _32828 = float2(as_type<half2>(_1414._m0[_32719].y));
                float2 _32837 = float2(as_type<half2>(_1414._m0[_32812].x));
                float2 _32846 = float2(as_type<half2>(_1414._m0[_32812].w));
                float2 _32855 = float2(as_type<half2>(_1414._m0[_32816].z));
                float3 _32943 = (((((((float3(float2(as_type<half2>(_1414._m0[_32719].x)), _32828.x) * 0.2820949852466583251953125) + (float3(_32828.y, float2(as_type<half2>(_1414._m0[_32719].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_32719].w)), _32837.x) * _31830)) + (float3(_32837.y, float2(as_type<half2>(_1414._m0[_32812].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_32812].z)), _32846.x) * _31841)) + (float3(_32846.y, float2(as_type<half2>(_1414._m0[_32816].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_32816].y)), _32855.x) * _31855)) + (float3(_32855.y, float2(as_type<half2>(_1414._m0[_32816].w))) * _31861);
                int3 _32971 = min((_31468 + int3(0, 0, 1)), _31894);
                int _32988 = _31724 + ((_32971.x + (_31900 * (_32971.y + (_31904 * _32971.z)))) * 4);
                float3 _33009 = (((((float3(_32971) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _33019 = dot(_33009 * rsqrt(fast::max(dot(_33009, _33009), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                int _33051 = _32988 + 3;
                float _33037 = ((_31949 * _31472.z) * ((0.25 * (_33019 * _33019)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33051])[1u])).y > 0.5);
                int _33081 = _32988 + 1;
                int _33085 = _32988 + 2;
                float2 _33097 = float2(as_type<half2>(_1414._m0[_32988].y));
                float2 _33106 = float2(as_type<half2>(_1414._m0[_33081].x));
                float2 _33115 = float2(as_type<half2>(_1414._m0[_33081].w));
                float2 _33124 = float2(as_type<half2>(_1414._m0[_33085].z));
                float3 _33212 = (((((((float3(float2(as_type<half2>(_1414._m0[_32988].x)), _33097.x) * 0.2820949852466583251953125) + (float3(_33097.y, float2(as_type<half2>(_1414._m0[_32988].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_32988].w)), _33106.x) * _31830)) + (float3(_33106.y, float2(as_type<half2>(_1414._m0[_33081].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_33081].z)), _33115.x) * _31841)) + (float3(_33115.y, float2(as_type<half2>(_1414._m0[_33085].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_33085].y)), _33124.x) * _31855)) + (float3(_33124.y, float2(as_type<half2>(_1414._m0[_33085].w))) * _31861);
                float4 _31539 = (((float4((_32136 + (float3(float2(as_type<half2>(_1414._m0[_31975].x)), float2(as_type<half2>(_1414._m0[_31975].y)).x) * _31875)) * _31961, _31961) + float4((_32405 + (float3(float2(as_type<half2>(_1414._m0[_32244].x)), float2(as_type<half2>(_1414._m0[_32244].y)).x) * _31875)) * _32230, _32230)) + float4((_32674 + (float3(float2(as_type<half2>(_1414._m0[_32513].x)), float2(as_type<half2>(_1414._m0[_32513].y)).x) * _31875)) * _32499, _32499)) + float4((_32943 + (float3(float2(as_type<half2>(_1414._m0[_32782].x)), float2(as_type<half2>(_1414._m0[_32782].y)).x) * _31875)) * _32768, _32768)) + float4((_33212 + (float3(float2(as_type<half2>(_1414._m0[_33051].x)), float2(as_type<half2>(_1414._m0[_33051].y)).x) * _31875)) * _33037, _33037);
                int3 _33240 = min((_31468 + int3(1, 0, 1)), _31894);
                int _33257 = _31724 + ((_33240.x + (_31900 * (_33240.y + (_31904 * _33240.z)))) * 4);
                float3 _33278 = (((((float3(_33240) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _33288 = dot(_33278 * rsqrt(fast::max(dot(_33278, _33278), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                int _33320 = _33257 + 3;
                float _33306 = ((_32218 * _31472.z) * ((0.25 * (_33288 * _33288)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33320])[1u])).y > 0.5);
                int _33350 = _33257 + 1;
                int _33354 = _33257 + 2;
                float2 _33366 = float2(as_type<half2>(_1414._m0[_33257].y));
                float2 _33375 = float2(as_type<half2>(_1414._m0[_33350].x));
                float2 _33384 = float2(as_type<half2>(_1414._m0[_33350].w));
                float2 _33393 = float2(as_type<half2>(_1414._m0[_33354].z));
                float3 _33481 = (((((((float3(float2(as_type<half2>(_1414._m0[_33257].x)), _33366.x) * 0.2820949852466583251953125) + (float3(_33366.y, float2(as_type<half2>(_1414._m0[_33257].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_33257].w)), _33375.x) * _31830)) + (float3(_33375.y, float2(as_type<half2>(_1414._m0[_33350].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_33350].z)), _33384.x) * _31841)) + (float3(_33384.y, float2(as_type<half2>(_1414._m0[_33354].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_33354].y)), _33393.x) * _31855)) + (float3(_33393.y, float2(as_type<half2>(_1414._m0[_33354].w))) * _31861);
                int3 _33509 = min((_31468 + int3(0, 1, 1)), _31894);
                int _33526 = _31724 + ((_33509.x + (_31900 * (_33509.y + (_31904 * _33509.z)))) * 4);
                float3 _33547 = (((((float3(_33509) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _33557 = dot(_33547 * rsqrt(fast::max(dot(_33547, _33547), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                int _33589 = _33526 + 3;
                float _33575 = ((_32487 * _31472.z) * ((0.25 * (_33557 * _33557)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33589])[1u])).y > 0.5);
                int _33619 = _33526 + 1;
                int _33623 = _33526 + 2;
                float2 _33635 = float2(as_type<half2>(_1414._m0[_33526].y));
                float2 _33644 = float2(as_type<half2>(_1414._m0[_33619].x));
                float2 _33653 = float2(as_type<half2>(_1414._m0[_33619].w));
                float2 _33662 = float2(as_type<half2>(_1414._m0[_33623].z));
                float3 _33750 = (((((((float3(float2(as_type<half2>(_1414._m0[_33526].x)), _33635.x) * 0.2820949852466583251953125) + (float3(_33635.y, float2(as_type<half2>(_1414._m0[_33526].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_33526].w)), _33644.x) * _31830)) + (float3(_33644.y, float2(as_type<half2>(_1414._m0[_33619].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_33619].z)), _33653.x) * _31841)) + (float3(_33653.y, float2(as_type<half2>(_1414._m0[_33623].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_33623].y)), _33662.x) * _31855)) + (float3(_33662.y, float2(as_type<half2>(_1414._m0[_33623].w))) * _31861);
                int3 _33778 = min((_31468 + int3(1)), _31894);
                int _33795 = _31724 + ((_33778.x + (_31900 * (_33778.y + (_31904 * _33778.z)))) * 4);
                float3 _33816 = (((((float3(_33778) + float3(0.5)) / _31420) * _31409) * 2.0) - _31409) - _31647;
                float _33826 = dot(_33816 * rsqrt(fast::max(dot(_33816, _33816), 1.0000000133514319600180897396058e-10)), _31747) + 1.0;
                int _33858 = _33795 + 3;
                float _33844 = ((_32756 * _31472.z) * ((0.25 * (_33826 * _33826)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1414._m0[_33858])[1u])).y > 0.5);
                int _33888 = _33795 + 1;
                int _33892 = _33795 + 2;
                float2 _33904 = float2(as_type<half2>(_1414._m0[_33795].y));
                float2 _33913 = float2(as_type<half2>(_1414._m0[_33888].x));
                float2 _33922 = float2(as_type<half2>(_1414._m0[_33888].w));
                float2 _33931 = float2(as_type<half2>(_1414._m0[_33892].z));
                float3 _34019 = (((((((float3(float2(as_type<half2>(_1414._m0[_33795].x)), _33904.x) * 0.2820949852466583251953125) + (float3(_33904.y, float2(as_type<half2>(_1414._m0[_33795].z))) * _31827)) + (float3(float2(as_type<half2>(_1414._m0[_33795].w)), _33913.x) * _31830)) + (float3(_33913.y, float2(as_type<half2>(_1414._m0[_33888].y))) * _31833)) + (float3(float2(as_type<half2>(_1414._m0[_33888].z)), _33922.x) * _31841)) + (float3(_33922.y, float2(as_type<half2>(_1414._m0[_33892].x))) * _31847)) + (float3(float2(as_type<half2>(_1414._m0[_33892].y)), _33931.x) * _31855)) + (float3(_33931.y, float2(as_type<half2>(_1414._m0[_33892].w))) * _31861);
                float4 _31578 = ((_31539 + float4((_33481 + (float3(float2(as_type<half2>(_1414._m0[_33320].x)), float2(as_type<half2>(_1414._m0[_33320].y)).x) * _31875)) * _33306, _33306)) + float4((_33750 + (float3(float2(as_type<half2>(_1414._m0[_33589].x)), float2(as_type<half2>(_1414._m0[_33589].y)).x) * _31875)) * _33575, _33575)) + float4((_34019 + (float3(float2(as_type<half2>(_1414._m0[_33858].x)), float2(as_type<half2>(_1414._m0[_33858].y)).x) * _31875)) * _33844, _33844);
                float _31582 = _31578.w;
                float3 _39878;
                if (_31582 > 9.9999997473787516355514526367188e-06)
                {
                    _39878 = mix(_39139, (fast::max(_31578.xyz, float3(0.0)) / float3(_31582)) * _31718.z, float3(_39611));
                }
                else
                {
                    _39878 = _39139;
                }
                _39877 = _39878;
            }
            _39140 = _39139;
        }
        else
        {
            _39140 = _39135;
        }
        _39329 = _39140 * _37738;
    }
    else
    {
        _39329 = mix(mix(_38756, _37681, float3(_3009._m1.y)) + ((_3009._m5.xyz * _6842.xyz) * (float3(1.0) + in.m_6490.yzw)), _416._m7.xyz, float3(_38947));
    }
    float3 _39358;
    if (_416._m33.w > 0.5)
    {
        _39358 = _39329 / (float3(1.0) + _39329);
    }
    else
    {
        _39358 = _39329;
    }
    bool _6985 = _3935._m1.w > 0.5;
    bool _6991;
    if (_6985)
    {
        _6991 = _416._m33.w < 0.5;
    }
    else
    {
        _6991 = _6985;
    }
    float _39359;
    if (_6991)
    {
        _39359 = (-1.0) - fast::max(dot(_39334 * (1.0 - _38947), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _39359 = (in.m_6257.w * _3009._m0.w) * _36970.w;
    }
    out.m_7008 = float4(_39358, _39359);
    float2 _39610;
    do
    {
        if (in.m_7018.w <= 0.0)
        {
            _39610 = float2(0.0);
            break;
        }
        _39610 = ((in.m_7018.xy / float2(in.m_7018.w)) - (in.m_7017.xy / float2(in.m_7017.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7016 = _39610;
    return out;
}

