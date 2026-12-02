// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 0c3f8e42287e2d00
// glsl-fnv1a64: 8bb6ea71ab4562e0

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

struct _365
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

struct _1554
{
    uint _m0[1];
};

struct _2250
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

struct _2934
{
    float4 _m0[1024];
};

struct _2968
{
    float4 _m0[1024];
};

struct _2976
{
    float4 _m0[1024];
};

struct _3070
{
    uint4 _m0[1024];
};

struct _3091
{
    uint4 _m0[1024];
};

struct _3185
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _23322 = {};
constant float2 _23360 = {};
constant float4 _23375 = {};
constant float _25935 = {};

constant spvUnsafeArray<float3, 4> _1041 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1358 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1367 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1962 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3292 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6299 [[color(0)]];
    float2 m_6307 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2943 [[user(locn0)]];
    float3 m_2321 [[user(locn1)]];
    float2 m_4885 [[user(locn2)]];
    float4 m_5481 [[user(locn3)]];
    float3 m_2355 [[user(locn4)]];
    float4 m_5809 [[user(locn5)]];
    float4 m_6308 [[user(locn6)]];
    float4 m_6309 [[user(locn7)]];
    float4 m_2326 [[user(locn8)]];
    float4 m_5501 [[user(locn9)]];
    float4 m_6077 [[user(locn10)]];
    float3 m_2462 [[user(locn11)]];
    float3 m_2464 [[user(locn12)]];
    float3 m_2466 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2250& _2252 [[buffer(2)]], constant _2934& _2936 [[buffer(3)]], constant _2968& _2970 [[buffer(4)]], constant _2976& _2978 [[buffer(5)]], constant _3070& _3072 [[buffer(6)]], constant _3091& _3093 [[buffer(7)]], constant _365& _367 [[buffer(15)]], constant _3185& _3187 [[buffer(16)]], const device _1554& _1556 [[buffer(22)]], texture2d<float> _387 [[texture(0)]], texture2d<float> _5472 [[texture(1)]], texture2d<float> _5888 [[texture(2)]], texture2d<float> _2719 [[texture(3)]], texture2d<float> _5572 [[texture(4)]], texture2d<float> _6162 [[texture(5)]], texture2d<float> _1900 [[texture(6)]], texture2d<float> _2006 [[texture(7)]], sampler _387Smplr [[sampler(0)]], sampler _1902 [[sampler(1)]], sampler _2008 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5462 = float2(dot(_2252._m2.xy, in.m_4885) + _2252._m2.z, dot(_2252._m3.xy, in.m_4885) + _2252._m3.z);
    bool _5466 = _2252._m7.x > 0.0;
    float4 _23291;
    float3 _23309;
    float3 _23329;
    float2 _23348;
    float4 _23367;
    float2 _23392;
    float4 _23412;
    float2 _23439;
    float4 _23461;
    if (_5466)
    {
        float3 _6461 = fast::normalize(transpose(float3x3(in.m_2462, in.m_2464, in.m_2466)) * fast::normalize(in.m_2321));
        float3 _6467 = fast::max(abs(_6461) - float3(0.5), float3(0.0));
        float3 _6470 = _6467 * _6467;
        float3 _6482 = _6470 / float3(fast::max((_6470.x + _6470.y) + _6470.z, 9.9999999392252902907785028219223e-09));
        float3 _6485 = in.m_2355 * _2252._m7.x;
        float3 _6487 = dfdx(in.m_2355);
        float3 _6489 = _6487 * _2252._m7.x;
        float3 _6491 = dfdy(in.m_2355);
        float3 _6493 = _6491 * _2252._m7.x;
        bool _6552 = (_2252._m7.y > 0.5) && (_2252._m7.y < 1.5);
        float2 _23279;
        if (_6552)
        {
            _23279 = _6485.yz;
        }
        else
        {
            _23279 = float2(_6485.z, -_6485.y);
        }
        float2 _6501 = _23279 + _2252._m7.zw;
        bool _6569 = _2252._m7.y > 1.5;
        float2 _23280;
        if (_6569)
        {
            _23280 = _6485.zx;
        }
        else
        {
            _23280 = _6485.xz;
        }
        float2 _6506 = _23280 + _2252._m7.zw;
        float2 _23281;
        if (_6552)
        {
            _23281 = _6485.yx;
        }
        else
        {
            _23281 = float2(_6485.x, -_6485.y);
        }
        float2 _6511 = _23281 + _2252._m7.zw;
        float2 _23282;
        if (_6552)
        {
            _23282 = _6489.yz;
        }
        else
        {
            _23282 = float2(_6489.z, -_6489.y);
        }
        float2 _23283;
        if (_6552)
        {
            _23283 = _6493.yz;
        }
        else
        {
            _23283 = float2(_6493.z, -_6493.y);
        }
        float4 _6522 = float4(_23282, _23283);
        float2 _23284;
        if (_6569)
        {
            _23284 = _6489.zx;
        }
        else
        {
            _23284 = _6489.xz;
        }
        float2 _23285;
        if (_6569)
        {
            _23285 = _6493.zx;
        }
        else
        {
            _23285 = _6493.xz;
        }
        float4 _6533 = float4(_23284, _23285);
        float2 _23286;
        if (_6552)
        {
            _23286 = _6489.yx;
        }
        else
        {
            _23286 = float2(_6489.x, -_6489.y);
        }
        float2 _23287;
        if (_6552)
        {
            _23287 = _6493.yx;
        }
        else
        {
            _23287 = float2(_6493.x, -_6493.y);
        }
        float4 _6544 = float4(_23286, _23287);
        float _6708 = _6482.x;
        float4 _23288;
        if (_6708 > 0.0)
        {
            _23288 = _5472.sample(_1902, _6501, gradient2d(_6522.xy, _6522.zw)) * _6708;
        }
        else
        {
            _23288 = float4(0.0);
        }
        float _6727 = _6482.y;
        float4 _23289;
        if (_6727 > 0.0)
        {
            _23289 = _23288 + (_5472.sample(_1902, _6506, gradient2d(_6533.xy, _6533.zw)) * _6727);
        }
        else
        {
            _23289 = _23288;
        }
        float _6746 = _6482.z;
        float4 _23290;
        if (_6746 > 0.0)
        {
            _23290 = _23289 + (_5472.sample(_1902, _6511, gradient2d(_6544.xy, _6544.zw)) * _6746);
        }
        else
        {
            _23290 = _23289;
        }
        _23461 = _6544;
        _23439 = _6511;
        _23412 = _6533;
        _23392 = _6506;
        _23367 = _6522;
        _23348 = _6501;
        _23329 = _6482;
        _23309 = _6461;
        _23291 = _23290;
    }
    else
    {
        _23461 = _23375;
        _23439 = _23360;
        _23412 = _23375;
        _23392 = _23360;
        _23367 = _23375;
        _23348 = _23360;
        _23329 = _23322;
        _23309 = _23322;
        _23291 = _5472.sample(_1902, _5462);
    }
    float3 _5505 = ((in.m_5481.xyz * _2252._m0.xyz) * _23291.xyz) * in.m_5501.xyz;
    float3 _23294;
    if (_2252._m1.x > 0.5)
    {
        float2 _5520 = floor(in.m_2943.xz * float2(0.5));
        _23294 = _5505 * ((mod(abs(_5520.x + _5520.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23294 = _5505;
    }
    float3 _23630;
    float _24210;
    float2 _24283;
    if (_2252._m3.w > 0.5)
    {
        float3 _6823;
        float2 _6830;
        float _23292;
        do
        {
            float3 _6794 = float4(_2252._m2.w, _2252._m3.w, 0.0, 0.0).xyy;
            float3 _6797 = floor(_6794 * float3(1.52587890625e-05));
            float3 _6802 = _6794 - (_6797 * 65536.0);
            float3 _6805 = floor(_6802 * float3(0.00390625));
            float3 _6813 = _6802 - (_6805 * 256.0);
            _6823 = (float3(_6813.x, _6805.x, _6797.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6830 = float2(_6813.y, _6805.y) * float2(0.0039215688593685626983642578125);
            float _6833 = _6797.y - 128.0;
            float _6839 = floor(_6833 * 0.03125) * 0.3333333432674407958984375;
            float3 _6845 = fast::normalize(in.m_2321);
            float _6849 = dot(_6845, in.m_2326.xyz);
            float _6861 = (_6849 / fast::max(length(in.m_2326.xyz - (_6845 * _6849)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6861) < (-2.0))
            {
                _23292 = 0.0;
                break;
            }
            float3 _6869 = in.m_2355 * (4.0 * exp2(mod(_6833, 32.0) * 0.3333333432674407958984375));
            float3 _6913 = floor(_6869);
            float3 _6916 = _6869 - _6913;
            float3 _6924 = (_6916 * _6916) * (float3(3.0) - (_6916 * 2.0));
            uint3 _6991 = uint3(int3(_6913));
            uint _7004 = (((_6991.x * 1597334677u) ^ (_6991.y * 3812015801u)) ^ (_6991.z * 2798796415u)) * 1597334677u;
            uint3 _7019 = uint3(int3(_6913 + float3(1.0, 0.0, 0.0)));
            uint _7032 = (((_7019.x * 1597334677u) ^ (_7019.y * 3812015801u)) ^ (_7019.z * 2798796415u)) * 1597334677u;
            float _6933 = _6924.x;
            uint3 _7047 = uint3(int3(_6913 + float3(0.0, 1.0, 0.0)));
            uint _7060 = (((_7047.x * 1597334677u) ^ (_7047.y * 3812015801u)) ^ (_7047.z * 2798796415u)) * 1597334677u;
            uint3 _7075 = uint3(int3(_6913 + float3(1.0, 1.0, 0.0)));
            uint _7088 = (((_7075.x * 1597334677u) ^ (_7075.y * 3812015801u)) ^ (_7075.z * 2798796415u)) * 1597334677u;
            float _6949 = _6924.y;
            uint3 _7103 = uint3(int3(_6913 + float3(0.0, 0.0, 1.0)));
            uint _7116 = (((_7103.x * 1597334677u) ^ (_7103.y * 3812015801u)) ^ (_7103.z * 2798796415u)) * 1597334677u;
            uint3 _7131 = uint3(int3(_6913 + float3(1.0, 0.0, 1.0)));
            uint _7144 = (((_7131.x * 1597334677u) ^ (_7131.y * 3812015801u)) ^ (_7131.z * 2798796415u)) * 1597334677u;
            uint3 _7159 = uint3(int3(_6913 + float3(0.0, 1.0, 1.0)));
            uint _7172 = (((_7159.x * 1597334677u) ^ (_7159.y * 3812015801u)) ^ (_7159.z * 2798796415u)) * 1597334677u;
            uint3 _7187 = uint3(int3(_6913 + float3(1.0)));
            uint _7200 = (((_7187.x * 1597334677u) ^ (_7187.y * 3812015801u)) ^ (_7187.z * 2798796415u)) * 1597334677u;
            float3 _6875 = (_6869 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7226 = floor(_6875);
            float3 _7229 = _6875 - _7226;
            float3 _7237 = (_7229 * _7229) * (float3(3.0) - (_7229 * 2.0));
            uint3 _7304 = uint3(int3(_7226));
            uint _7317 = (((_7304.x * 1597334677u) ^ (_7304.y * 3812015801u)) ^ (_7304.z * 2798796415u)) * 1597334677u;
            uint3 _7332 = uint3(int3(_7226 + float3(1.0, 0.0, 0.0)));
            uint _7345 = (((_7332.x * 1597334677u) ^ (_7332.y * 3812015801u)) ^ (_7332.z * 2798796415u)) * 1597334677u;
            float _7246 = _7237.x;
            uint3 _7360 = uint3(int3(_7226 + float3(0.0, 1.0, 0.0)));
            uint _7373 = (((_7360.x * 1597334677u) ^ (_7360.y * 3812015801u)) ^ (_7360.z * 2798796415u)) * 1597334677u;
            uint3 _7388 = uint3(int3(_7226 + float3(1.0, 1.0, 0.0)));
            uint _7401 = (((_7388.x * 1597334677u) ^ (_7388.y * 3812015801u)) ^ (_7388.z * 2798796415u)) * 1597334677u;
            float _7262 = _7237.y;
            uint3 _7416 = uint3(int3(_7226 + float3(0.0, 0.0, 1.0)));
            uint _7429 = (((_7416.x * 1597334677u) ^ (_7416.y * 3812015801u)) ^ (_7416.z * 2798796415u)) * 1597334677u;
            uint3 _7444 = uint3(int3(_7226 + float3(1.0, 0.0, 1.0)));
            uint _7457 = (((_7444.x * 1597334677u) ^ (_7444.y * 3812015801u)) ^ (_7444.z * 2798796415u)) * 1597334677u;
            uint3 _7472 = uint3(int3(_7226 + float3(0.0, 1.0, 1.0)));
            uint _7485 = (((_7472.x * 1597334677u) ^ (_7472.y * 3812015801u)) ^ (_7472.z * 2798796415u)) * 1597334677u;
            uint3 _7500 = uint3(int3(_7226 + float3(1.0)));
            uint _7513 = (((_7500.x * 1597334677u) ^ (_7500.y * 3812015801u)) ^ (_7500.z * 2798796415u)) * 1597334677u;
            float _6880 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6839);
            float _6884 = ((mix(mix(mix(float((_7004 ^ (_7004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7032 ^ (_7032 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6933), mix(float((_7060 ^ (_7060 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7088 ^ (_7088 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6933), _6949), mix(mix(float((_7116 ^ (_7116 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7144 ^ (_7144 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6933), mix(float((_7172 ^ (_7172 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7200 ^ (_7200 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6933), _6949), _6924.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7317 ^ (_7317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7345 ^ (_7345 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7246), mix(float((_7373 ^ (_7373 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7401 ^ (_7401 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7246), _7262), mix(mix(float((_7429 ^ (_7429 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7457 ^ (_7457 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7246), mix(float((_7485 ^ (_7485 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7513 ^ (_7513 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7246), _7262), _7237.z) * 0.3499999940395355224609375)) - 0.5;
            _23292 = smoothstep(-_6880, _6880, (_6861 + (-24.450000762939453125)) + (_6884 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6839)));
            break;
        } while(false);
        _24283 = _6830;
        _24210 = _23292;
        _23630 = mix(_23294, (in.m_5481.xyz * _6823) * mix(float3(1.0), _23291.xyz * 2.0, float3(0.5)), float3(_23292));
    }
    else
    {
        _24283 = float2(0.0);
        _24210 = 0.0;
        _23630 = _23294;
    }
    float3 _5562 = fast::normalize(in.m_2321);
    bool _5566 = _2252._m6.w < (-0.5);
    float3 _23298;
    float3 _23306;
    float4 _24094;
    if (_5566)
    {
        float4 _5577 = _5572.sample(_1902, in.m_4885);
        float3 _5587 = in.m_2326.xyz - (_5562 * dot(_5562, in.m_2326.xyz));
        float3 _23297;
        if (dot(_5587, _5587) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5595 = fast::normalize(_5587);
            _23297 = fast::normalize(((_5595 * ((_5577.x * 2.0) - 1.0)) + ((cross(_5562, _5595) * ((in.m_2326.w < 0.0) ? (-1.0) : 1.0)) * ((_5577.y * 2.0) - 1.0))) + (_5562 * ((_5577.z * 2.0) - 1.0)));
        }
        else
        {
            _23297 = _5562;
        }
        float3 _23324;
        if (_5466)
        {
            _23324 = fast::normalize(transpose(float3x3(in.m_2462, in.m_2464, in.m_2466)) * _23297);
        }
        else
        {
            _23324 = _23309;
        }
        _24094 = _5577;
        _23306 = _23324;
        _23298 = _23297;
    }
    else
    {
        _24094 = float4(0.5, 0.5, 1.0, 1.0);
        _23306 = _23309;
        _23298 = _5562;
    }
    bool _5651 = _2252._m6.y > 0.5;
    float3 _23484;
    if (_5651 && _5466)
    {
        bool _7560 = (_2252._m7.y > 0.5) && (_2252._m7.y < 1.5);
        float3 _7563 = sign(_23306 + float3(9.9999999747524270787835121154785e-07));
        float3 _23430;
        if (_23329.x > 0.0)
        {
            bool3 _7569 = bool3(_7560);
            float3 _7570 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7569);
            float3 _7573 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7569);
            float3 _7578 = float3(_7563.x, 0.0, 0.0);
            float4 _7691 = _2719.sample(_1902, _23348, gradient2d(_23367.xy, _23367.zw));
            float3 _23380;
            if (_2252._m6.z > 0.5)
            {
                float2 _23379;
                if (_2252._m6.z > 1.5)
                {
                    _23379 = _7691.xw;
                }
                else
                {
                    _23379 = _7691.xy;
                }
                float2 _7753 = (_23379 * 2.0) - float2(1.0);
                _23380 = float3(_7753, sqrt(fast::clamp(1.0 - dot(_7753, _7753), 0.0, 1.0)));
            }
            else
            {
                _23380 = (_7691.xyz * 2.0) - float3(1.0);
            }
            float2 _7775 = _23380.xy * _2252._m4.z;
            float3 _22494 = _23380;
            _22494.x = _7775.x;
            _22494.y = _7775.y;
            float3 _7703 = float3(dot(_23306, _7570), dot(_23306, _7573), dot(_23306, _7578)) + float3(0.0, 0.0, 1.0);
            float3 _7705 = _22494 * float3(-1.0, -1.0, 1.0);
            float3 _7716 = ((_7703 * dot(_7703, _7705)) / float3(_7703.z)) - _7705;
            _23430 = (((_7570 * _7716.x) + (_7573 * _7716.y)) + (_7578 * _7716.z)) * _23329.x;
        }
        else
        {
            _23430 = float3(0.0);
        }
        float3 _23479;
        if (_23329.y > 0.0)
        {
            bool3 _7594 = bool3(_2252._m7.y > 1.5);
            float3 _7595 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7594);
            float3 _7599 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7594);
            float3 _7604 = float3(0.0, _7563.y, 0.0);
            float4 _7796 = _2719.sample(_1902, _23392, gradient2d(_23412.xy, _23412.zw));
            float3 _23424;
            if (_2252._m6.z > 0.5)
            {
                float2 _23423;
                if (_2252._m6.z > 1.5)
                {
                    _23423 = _7796.xw;
                }
                else
                {
                    _23423 = _7796.xy;
                }
                float2 _7858 = (_23423 * 2.0) - float2(1.0);
                _23424 = float3(_7858, sqrt(fast::clamp(1.0 - dot(_7858, _7858), 0.0, 1.0)));
            }
            else
            {
                _23424 = (_7796.xyz * 2.0) - float3(1.0);
            }
            float2 _7880 = _23424.xy * _2252._m4.z;
            float3 _22505 = _23424;
            _22505.x = _7880.x;
            _22505.y = _7880.y;
            float3 _7808 = float3(dot(_23306, _7595), dot(_23306, _7599), dot(_23306, _7604)) + float3(0.0, 0.0, 1.0);
            float3 _7810 = _22505 * float3(-1.0, -1.0, 1.0);
            float3 _7821 = ((_7808 * dot(_7808, _7810)) / float3(_7808.z)) - _7810;
            _23479 = _23430 + ((((_7595 * _7821.x) + (_7599 * _7821.y)) + (_7604 * _7821.z)) * _23329.y);
        }
        else
        {
            _23479 = _23430;
        }
        float3 _23480;
        if (_23329.z > 0.0)
        {
            bool3 _7619 = bool3(_7560);
            float3 _7620 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7619);
            float3 _7623 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7619);
            float3 _7628 = float3(0.0, 0.0, _7563.z);
            float4 _7901 = _2719.sample(_1902, _23439, gradient2d(_23461.xy, _23461.zw));
            float3 _23473;
            if (_2252._m6.z > 0.5)
            {
                float2 _23472;
                if (_2252._m6.z > 1.5)
                {
                    _23472 = _7901.xw;
                }
                else
                {
                    _23472 = _7901.xy;
                }
                float2 _7963 = (_23472 * 2.0) - float2(1.0);
                _23473 = float3(_7963, sqrt(fast::clamp(1.0 - dot(_7963, _7963), 0.0, 1.0)));
            }
            else
            {
                _23473 = (_7901.xyz * 2.0) - float3(1.0);
            }
            float2 _7985 = _23473.xy * _2252._m4.z;
            float3 _22516 = _23473;
            _22516.x = _7985.x;
            _22516.y = _7985.y;
            float3 _7913 = float3(dot(_23306, _7620), dot(_23306, _7623), dot(_23306, _7628)) + float3(0.0, 0.0, 1.0);
            float3 _7915 = _22516 * float3(-1.0, -1.0, 1.0);
            float3 _7926 = ((_7913 * dot(_7913, _7915)) / float3(_7913.z)) - _7915;
            _23480 = _23479 + ((((_7620 * _7926.x) + (_7623 * _7926.y)) + (_7628 * _7926.z)) * _23329.z);
        }
        else
        {
            _23480 = _23479;
        }
        float3 _7649 = cross(in.m_2462, in.m_2464);
        _23484 = fast::normalize((float3x3(cross(in.m_2464, in.m_2466), cross(in.m_2466, in.m_2462), _7649) * _23480) * ((dot(_7649, in.m_2466) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _23485;
        if (_5651)
        {
            float3 _5672 = in.m_2326.xyz - (_23298 * dot(_23298, in.m_2326.xyz));
            float3 _23486;
            if (dot(_5672, _5672) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5680 = fast::normalize(_5672);
                float4 _5695 = _2719.sample(_1902, _5462);
                float3 _23301;
                if (_2252._m6.z > 0.5)
                {
                    float2 _23300;
                    if (_2252._m6.z > 1.5)
                    {
                        _23300 = _5695.xw;
                    }
                    else
                    {
                        _23300 = _5695.xy;
                    }
                    float2 _5716 = (_23300 * 2.0) - float2(1.0);
                    _23301 = float3(_5716, sqrt(fast::clamp(1.0 - dot(_5716, _5716), 0.0, 1.0)));
                }
                else
                {
                    _23301 = (_5695.xyz * 2.0) - float3(1.0);
                }
                float2 _5738 = _23301.xy * _2252._m4.z;
                _23486 = fast::normalize(((_5680 * _5738.x) + ((cross(_23298, _5680) * ((in.m_2326.w < 0.0) ? (-1.0) : 1.0)) * _5738.y)) + (_23298 * _23301.z));
            }
            else
            {
                _23486 = _23298;
            }
            _23485 = _23486;
        }
        else
        {
            _23485 = _23298;
        }
        _23484 = _23485;
    }
    bool _5761 = _2252._m5.w > 0.5;
    float _23481;
    if (_5761)
    {
        _23481 = fast::clamp(_2252._m1.z, 0.0, 1.0);
    }
    else
    {
        _23481 = 0.0;
    }
    bool _5777;
    if (_5761)
    {
        _5777 = !gl_FrontFacing;
    }
    else
    {
        _5777 = _5761;
    }
    float3 _24366;
    if (_5777 && (_23481 <= 0.0))
    {
        _24366 = -_23484;
    }
    else
    {
        _24366 = _23484;
    }
    float3 _5789 = fast::normalize(_367._m4.xyz);
    float3 _5795 = _367._m6.xyz - in.m_2943;
    float3 _5796 = fast::normalize(_5795);
    float3 _5801 = fast::normalize(_5789 + _5796);
    float3 _5807 = _5562 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5812 = in.m_5809.x > 0.5;
    float3 _24348;
    float _24419;
    if ((_367._m5.w > 0.5) && _5812)
    {
        float _8027;
        float _23564;
        float3 _23565;
        do
        {
            int _8019 = int(_367._m21.x);
            _8027 = dot(_367._m20.xyz, in.m_2943) + _367._m20.w;
            int _23487;
            _23487 = 0;
            for (;;)
            {
                bool _8033 = _23487 < (_8019 - 1);
                bool _8041;
                if (_8033)
                {
                    _8041 = _8027 > _367._m16[_23487];
                }
                else
                {
                    _8041 = _8033;
                }
                if (_8041)
                {
                    _23487++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8027 > _367._m16[_23487])
            {
                _23565 = float3(1.0);
                _23564 = 1.0;
                break;
            }
            float _8162;
            bool _8163;
            float _8059 = dot(_5807, _5789);
            float _8065 = sqrt(fast::max(1.0 - (_8059 * _8059), 0.0));
            float _23489;
            do
            {
                _8162 = _367._m25.z;
                _8163 = _8162 <= 0.0;
                if (_8163)
                {
                    _23489 = _367._m22.z;
                    break;
                }
                _23489 = fast::max(_367._m25.w * (length(float3(_367._m14[_23487][0].x, _367._m14[_23487][1].x, _367._m14[_23487][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                break;
            } while(false);
            float _23507;
            do
            {
                float4 _8220 = _367._m14[_23487] * float4(in.m_2943 + (_5807 * (_367._m18[_23487] * (1.0 + (_23489 * _8065)))), 1.0);
                float _8223 = _8220.x;
                bool _8224 = _8223 < 0.0;
                bool _8231;
                if (!_8224)
                {
                    _8231 = _8223 > 1.0;
                }
                else
                {
                    _8231 = _8224;
                }
                bool _8238;
                if (!_8231)
                {
                    _8238 = _8220.y < 0.0;
                }
                else
                {
                    _8238 = _8231;
                }
                bool _8245;
                if (!_8238)
                {
                    _8245 = _8220.y > 1.0;
                }
                else
                {
                    _8245 = _8238;
                }
                if (_8245)
                {
                    _23507 = 1.0;
                    break;
                }
                float2 _8258 = float2(float(_23487 & 1), float(_23487 >> 1)) * _367._m23.xy;
                float _8265 = fast::min(_8220.z, 1.0) - _367._m19[_23487];
                float2 _8288 = _8258 + (_8220.xy * _367._m23.xy);
                float2 _8301 = _367._m22.xy * 0.5;
                float4 _8314 = float4(_8258 + _8301, (_8258 + _367._m23.xy) - _8301);
                float _23505;
                do
                {
                    int _8331 = int(_8162);
                    if (_8331 > 0)
                    {
                        float2 _8365 = _367._m22.xy * _23489;
                        float _8367 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8375 = 1.0 / float(_8331);
                        float _23503;
                        float _23504;
                        float2 _23506;
                        _23506 = float2(cos(_8367), sin(_8367));
                        _23504 = 0.0;
                        _23503 = 0.0;
                        for (int _23502 = 0; _23502 < _8331; )
                        {
                            float _8386 = (float(_23502) + 0.5) * _8375;
                            float _8393 = 1.0 - (0.5 * _8386);
                            float2 _8403 = fast::clamp(_8288 + ((_23506 * sqrt(_8386)) * _8365), _8314.xy, _8314.zw);
                            _23506 = float2((_23506.x * (-0.7373688220977783203125)) - (_23506.y * 0.675490319728851318359375), (_23506.x * 0.675490319728851318359375) + (_23506.y * (-0.7373688220977783203125)));
                            _23504 += _8393;
                            _23503 += (_8393 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8403, _8265).xy, _8265));
                            _23502++;
                            continue;
                        }
                        _23505 = _23503 / _23504;
                        break;
                    }
                    float _23501;
                    do
                    {
                        int _8479 = int(_367._m22.z);
                        if (_8479 <= 0)
                        {
                            _23501 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8288, _8314.xy, _8314.zw), _8265).xy, _8265);
                            break;
                        }
                        float2 _8502 = (_8288 / _367._m22.xy) + float2(0.5);
                        float2 _8503 = floor(_8502);
                        float2 _8508 = _8502 - _8503;
                        float2 _8511 = _8503 - float2(0.5);
                        bool _8515 = _8479 == 1;
                        spvUnsafeArray<float2, 3> _8463;
                        spvUnsafeArray<float2, 3> _8464;
                        if (_8515)
                        {
                            float2 _8518 = _8508 * 2.0;
                            _8463[0] = float2(3.0) - _8518;
                            _8463[1] = float2(1.0) + _8518;
                            _8464[0] = ((float2(2.0) - _8508) / _8463[0]) - float2(1.0);
                            _8464[1] = (_8508 / _8463[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8545 = _8508 * 3.0;
                            _8463[0] = float2(4.0) - _8545;
                            _8463[1] = float2(7.0);
                            _8463[2] = float2(1.0) + _8545;
                            _8464[0] = ((float2(3.0) - (_8508 * 2.0)) / _8463[0]) - float2(2.0);
                            _8464[1] = (float2(3.0) + _8508) / _8463[1];
                            _8464[2] = (_8508 / _8463[2]) + float2(2.0);
                        }
                        int _25946 = _8515 ? 2 : 3;
                        int _23491;
                        float _23494;
                        _23494 = 0.0;
                        _23491 = 0;
                        float _23500;
                        for (; _23491 < _25946; _23494 = _23500, _23491++)
                        {
                            _23500 = _23494;
                            for (int _23497 = 0; _23497 < _25946; )
                            {
                                float2 _8607 = fast::clamp(_367._m22.xy * (_8511 + float2(_8464[_23497].x, _8464[_23491].y)), _8314.xy, _8314.zw);
                                _23500 += ((_8463[_23497].x * _8463[_23491].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8607, _8265).xy, _8265));
                                _23497++;
                                continue;
                            }
                        }
                        _23501 = _23494 * (_8515 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _23505 = _23501;
                    break;
                } while(false);
                _23507 = _23505;
                break;
            } while(false);
            float3 _23559;
            float _23562;
            if (_8027 > _367._m17[_23487])
            {
                float _8101 = (_8027 - _367._m17[_23487]) / (_367._m16[_23487] - _367._m17[_23487]);
                int _8103 = _23487 + 1;
                float3 _23560;
                float _23563;
                if (_8103 < _8019)
                {
                    float _23518;
                    do
                    {
                        if (_8163)
                        {
                            _23518 = _367._m22.z;
                            break;
                        }
                        _23518 = fast::max(_367._m25.w * (length(float3(_367._m14[_8103][0].x, _367._m14[_8103][1].x, _367._m14[_8103][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                        break;
                    } while(false);
                    float _23537;
                    do
                    {
                        float4 _8706 = _367._m14[_8103] * float4(in.m_2943 + (_5807 * (_367._m18[_8103] * (1.0 + (_23518 * _8065)))), 1.0);
                        float _8709 = _8706.x;
                        bool _8710 = _8709 < 0.0;
                        bool _8717;
                        if (!_8710)
                        {
                            _8717 = _8709 > 1.0;
                        }
                        else
                        {
                            _8717 = _8710;
                        }
                        bool _8724;
                        if (!_8717)
                        {
                            _8724 = _8706.y < 0.0;
                        }
                        else
                        {
                            _8724 = _8717;
                        }
                        bool _8731;
                        if (!_8724)
                        {
                            _8731 = _8706.y > 1.0;
                        }
                        else
                        {
                            _8731 = _8724;
                        }
                        if (_8731)
                        {
                            _23537 = 1.0;
                            break;
                        }
                        float2 _8744 = float2(float(_8103 & 1), float(_8103 >> 1)) * _367._m23.xy;
                        float _8751 = fast::min(_8706.z, 1.0) - _367._m19[_8103];
                        float2 _8774 = _8744 + (_8706.xy * _367._m23.xy);
                        float2 _8787 = _367._m22.xy * 0.5;
                        float4 _8800 = float4(_8744 + _8787, (_8744 + _367._m23.xy) - _8787);
                        float _23535;
                        do
                        {
                            int _8817 = int(_8162);
                            if (_8817 > 0)
                            {
                                float2 _8851 = _367._m22.xy * _23518;
                                float _8853 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8861 = 1.0 / float(_8817);
                                float _23533;
                                float _23534;
                                float2 _23536;
                                _23536 = float2(cos(_8853), sin(_8853));
                                _23534 = 0.0;
                                _23533 = 0.0;
                                for (int _23532 = 0; _23532 < _8817; )
                                {
                                    float _8872 = (float(_23532) + 0.5) * _8861;
                                    float _8879 = 1.0 - (0.5 * _8872);
                                    float2 _8889 = fast::clamp(_8774 + ((_23536 * sqrt(_8872)) * _8851), _8800.xy, _8800.zw);
                                    _23536 = float2((_23536.x * (-0.7373688220977783203125)) - (_23536.y * 0.675490319728851318359375), (_23536.x * 0.675490319728851318359375) + (_23536.y * (-0.7373688220977783203125)));
                                    _23534 += _8879;
                                    _23533 += (_8879 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8889, _8751).xy, _8751));
                                    _23532++;
                                    continue;
                                }
                                _23535 = _23533 / _23534;
                                break;
                            }
                            float _23531;
                            do
                            {
                                int _8965 = int(_367._m22.z);
                                if (_8965 <= 0)
                                {
                                    _23531 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8774, _8800.xy, _8800.zw), _8751).xy, _8751);
                                    break;
                                }
                                float2 _8988 = (_8774 / _367._m22.xy) + float2(0.5);
                                float2 _8989 = floor(_8988);
                                float2 _8994 = _8988 - _8989;
                                float2 _8997 = _8989 - float2(0.5);
                                bool _9001 = _8965 == 1;
                                spvUnsafeArray<float2, 3> _8949;
                                spvUnsafeArray<float2, 3> _8950;
                                if (_9001)
                                {
                                    float2 _9004 = _8994 * 2.0;
                                    _8949[0] = float2(3.0) - _9004;
                                    _8949[1] = float2(1.0) + _9004;
                                    _8950[0] = ((float2(2.0) - _8994) / _8949[0]) - float2(1.0);
                                    _8950[1] = (_8994 / _8949[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9031 = _8994 * 3.0;
                                    _8949[0] = float2(4.0) - _9031;
                                    _8949[1] = float2(7.0);
                                    _8949[2] = float2(1.0) + _9031;
                                    _8950[0] = ((float2(3.0) - (_8994 * 2.0)) / _8949[0]) - float2(2.0);
                                    _8950[1] = (float2(3.0) + _8994) / _8949[1];
                                    _8950[2] = (_8994 / _8949[2]) + float2(2.0);
                                }
                                int _25948 = _9001 ? 2 : 3;
                                int _23521;
                                float _23524;
                                _23524 = 0.0;
                                _23521 = 0;
                                float _23530;
                                for (; _23521 < _25948; _23524 = _23530, _23521++)
                                {
                                    _23530 = _23524;
                                    for (int _23527 = 0; _23527 < _25948; )
                                    {
                                        float2 _9093 = fast::clamp(_367._m22.xy * (_8997 + float2(_8950[_23527].x, _8950[_23521].y)), _8800.xy, _8800.zw);
                                        _23530 += ((_8949[_23527].x * _8949[_23521].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_9093, _8751).xy, _8751));
                                        _23527++;
                                        continue;
                                    }
                                }
                                _23531 = _23524 * (_9001 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23535 = _23531;
                            break;
                        } while(false);
                        _23537 = _23535;
                        break;
                    } while(false);
                    _23563 = mix(_23507, _23537, _8101);
                    _23560 = mix(_1041[_23487], _1041[_8103], float3(_8101));
                }
                else
                {
                    _23563 = mix(_23507, 1.0, _8101);
                    _23560 = _1041[_23487];
                }
                _23562 = _23563;
                _23559 = _23560;
            }
            else
            {
                _23562 = _23507;
                _23559 = _1041[_23487];
            }
            _23565 = select(float3(1.0), _23559, bool3(_367._m22.w > 0.5));
            _23564 = _23562;
            break;
        } while(false);
        float _24420;
        if (_23564 > 0.0)
        {
            float _23610;
            do
            {
                float _9150 = smoothstep(0.0, 0.100000001490116119384765625, dot(_5807, _5789));
                if ((_367._m21.y < 0.5) || (_9150 <= 0.0))
                {
                    _23610 = 1.0;
                    break;
                }
                int _9161 = int(_367._m24.w);
                int2 _9164 = int2(gl_FragCoord.xy);
                float2 _9171 = float2(_9164) / float2(float(1 << _9161));
                int2 _9175 = _9164 >> int2(_9161);
                int _9178 = int(_367._m21.y);
                float _9189 = (0.00999999977648258209228515625 * _8027) + 0.00200000009499490261077880859375;
                float _23594;
                float _23595;
                _23595 = 0.0;
                _23594 = 0.0;
                float _23601;
                float _23605;
                for (int _23593 = -1; _23593 <= 1; _23595 = _23601, _23594 = _23605, _23593++)
                {
                    _23605 = _23594;
                    _23601 = _23595;
                    float _25695;
                    float _25696;
                    for (int _23596 = -1; _23596 <= 1; _23605 = _25696, _23601 = _25695, _23596++)
                    {
                        int2 _9204 = _9175 + int2(_23596, _23593);
                        int _9206 = _9204.x;
                        bool _9207 = _9206 < 0;
                        bool _9214;
                        if (!_9207)
                        {
                            _9214 = _9204.y < 0;
                        }
                        else
                        {
                            _9214 = _9207;
                        }
                        bool _9222;
                        if (!_9214)
                        {
                            _9222 = _9206 >= _9178;
                        }
                        else
                        {
                            _9222 = _9214;
                        }
                        if (_9222)
                        {
                            _25696 = _23605;
                            _25695 = _23601;
                            continue;
                        }
                        float2 _9231 = fast::max(float2(1.5) - abs(_9171 - float2(_9204)), float2(0.0));
                        float _9236 = _9231.x * _9231.y;
                        int _9243 = (_9204.y * _9178) + _9206;
                        bool _9247 = _9236 <= 0.0;
                        bool _9259;
                        if (!_9247)
                        {
                            _9259 = abs(as_type<float>(_1556._m0[_9243] & 4294967040u) - _8027) > _9189;
                        }
                        else
                        {
                            _9259 = _9247;
                        }
                        if (_9259)
                        {
                            _25696 = _23605;
                            _25695 = _23601;
                            continue;
                        }
                        _25696 = _23605 + _9236;
                        _25695 = _23601 + (_9236 * float(_1556._m0[_9243] & 255u));
                    }
                }
                if (_23594 <= 0.0)
                {
                    _23610 = 1.0;
                    break;
                }
                _23610 = mix(1.0, _23595 / (255.0 * _23594), _9150);
                break;
            } while(false);
            _24420 = _23564 * _23610;
        }
        else
        {
            _24420 = _23564;
        }
        _24419 = _24420;
        _24348 = _23630 * _23565;
    }
    else
    {
        _24419 = 1.0;
        _24348 = _23630;
    }
    float3 _5851 = _367._m5.xyz * _367._m4.w;
    float _24041;
    if (_2252._m6.w > 0.5)
    {
        _24041 = 1.0;
    }
    else
    {
        float4 _24040;
        if (_5466)
        {
            float4 _23936;
            if (_23329.x > 0.0)
            {
                _23936 = _5572.sample(_1902, _23348, gradient2d(_23367.xy, _23367.zw)) * _23329.x;
            }
            else
            {
                _23936 = float4(0.0);
            }
            float4 _24038;
            if (_23329.y > 0.0)
            {
                _24038 = _23936 + (_5572.sample(_1902, _23392, gradient2d(_23412.xy, _23412.zw)) * _23329.y);
            }
            else
            {
                _24038 = _23936;
            }
            float4 _24039;
            if (_23329.z > 0.0)
            {
                _24039 = _24038 + (_5572.sample(_1902, _23439, gradient2d(_23461.xy, _23461.zw)) * _23329.z);
            }
            else
            {
                _24039 = _24038;
            }
            _24040 = _24039;
        }
        else
        {
            _24040 = _5572.sample(_1902, _5462);
        }
        _24041 = 1.0 + (_2252._m4.w * (_24040.x - 1.0));
    }
    float _24147;
    if (_5566)
    {
        float4 _24080;
        if (_5466)
        {
            float4 _24066;
            if (_23329.x > 0.0)
            {
                _24066 = _5888.sample(_1902, _23348, gradient2d(_23367.xy, _23367.zw)) * _23329.x;
            }
            else
            {
                _24066 = float4(0.0);
            }
            float4 _24078;
            if (_23329.y > 0.0)
            {
                _24078 = _24066 + (_5888.sample(_1902, _23392, gradient2d(_23412.xy, _23412.zw)) * _23329.y);
            }
            else
            {
                _24078 = _24066;
            }
            float4 _24079;
            if (_23329.z > 0.0)
            {
                _24079 = _24078 + (_5888.sample(_1902, _23439, gradient2d(_23461.xy, _23461.zw)) * _23329.z);
            }
            else
            {
                _24079 = _24078;
            }
            _24080 = _24079;
        }
        else
        {
            _24080 = _5888.sample(_1902, _5462);
        }
        _24147 = (1.0 + (_2252._m4.w * (_24080.x - 1.0))) * _24094.w;
    }
    else
    {
        _24147 = _24041;
    }
    float _5907 = abs(in.m_2326.w);
    float _24434;
    if (_5907 > 0.0)
    {
        _24434 = _24147 * fast::min(_5907, 1.0);
    }
    else
    {
        _24434 = _24147;
    }
    float3 _25143;
    float3 _25301;
    if (!_5761)
    {
        float _5924 = dot(_24366, _5789);
        float3 _25135;
        if (_367._m29.x > 0.5)
        {
            float _9472 = (_367._m29.z * _24366.x) - (_367._m29.w * _24366.z);
            float _9485 = (_367._m29.w * _24366.x) + (_367._m29.z * _24366.z);
            float _9503 = 1.09254801273345947265625 * _9472;
            spvUnsafeArray<float, 9> _22394 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24366.y, 0.48860299587249755859375 * _9485, 0.48860299587249755859375 * _9472, _9503 * _24366.y, (1.09254801273345947265625 * _24366.y) * _9485, 0.3153919875621795654296875 * (((3.0 * _9485) * _9485) - 1.0), _9503 * _9485, 0.546274006366729736328125 * ((_9472 * _9472) - (_24366.y * _24366.y)) });
            spvUnsafeArray<float, 9> _9417 = _22394;
            float3 _25134;
            _25134 = float3(0.0);
            for (int _25133 = 0; _25133 < 9; )
            {
                _25134 += (_1900.read(uint2((int2(496, 256) + int2(_25133, 0))), 0).xyz * _9417[_25133]);
                _25133++;
                continue;
            }
            _25135 = fast::max(_25134, float3(0.0)) * _367._m29.y;
        }
        else
        {
            _25135 = mix(_367._m9.xyz, _367._m8.xyz, float3((_24366.y * 0.5) + 0.5)) * _367._m8.w;
        }
        float3 _5974 = (_24348 * ((_25135 * _24434) + ((_5851 * fast::max(_5924, 0.0)) * _24419))) + ((_5851 * ((powr(fast::max(dot(_24366, _5801), 0.0), _2252._m1.w) * _2252._m1.z) * step(0.0, _5924))) * _24419);
        float3 _25144;
        if (_367._m13.w > 0.5)
        {
            float2 _9588 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
            uint _9616 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2943) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _9588.y) * _367._m13.x) + _9588.x);
            uint _9618 = _9616 >> uint(2);
            uint _9620 = _9616 & 3u;
            uint _9624 = _3072._m0[_9618][_9620] & 65535u;
            uint _9626 = _3072._m0[_9618][_9620] >> uint(16);
            float3 _25145;
            _25145 = _5974;
            float3 _6054;
            spvUnsafeArray<float2, 3> _10190;
            spvUnsafeArray<float2, 3> _10191;
            spvUnsafeArray<float2, 3> _10553;
            spvUnsafeArray<float2, 3> _10554;
            for (uint _25142 = _9624; _25142 < (_9624 + _9626); _25145 = _6054, _25142++)
            {
                uint _9632 = _25142 / 3u;
                uint _9645 = (_3093._m0[_9632 >> uint(2)][_9632 & 3u] >> ((_25142 - (_9632 * 3u)) * 10u)) & 1023u;
                float3 _9662 = _2936._m0[_9645].xyz - in.m_2943;
                float _9665 = dot(_9662, _9662);
                float _9669 = _9665 * _2936._m0[_9645].w;
                float _9674 = fast::clamp(1.0 - (_9669 * _9669), 0.0, 1.0);
                float3 _9679 = _9662 * rsqrt(fast::max(_9665, 9.9999999392252902907785028219223e-09));
                float _9697 = fast::clamp((dot(-_9679, _2978._m0[_9645].xyz) * _2970._m0[_9645].w) + _2978._m0[_9645].w, 0.0, 1.0);
                float3 _9710 = _2970._m0[_9645].xyz * ((((_9674 * _9674) * _9697) * _9697) / fast::max(_9665, 9.9999997473787516355514526367188e-05));
                float3 _25646;
                if (_5812)
                {
                    float _25580;
                    do
                    {
                        uint _9748 = uint(_367._m21.z);
                        if (_9645 < _9748)
                        {
                            float _9770 = _367._m26[_9645].z * fast::max((_367._m15[_9645] * float4(in.m_2943, 1.0)).w, 0.0);
                            float4 _9794 = _367._m15[_9645] * float4((in.m_2943 + (_5807 * (_9770 * _367._m25.x))) + (_9679 * (_9770 * _367._m25.y)), 1.0);
                            float _9796 = _9794.w;
                            if (_9796 <= 0.0)
                            {
                                _25580 = 1.0;
                                break;
                            }
                            float3 _9805 = _9794.xyz / float3(_9796);
                            float _9807 = _9805.x;
                            bool _9808 = _9807 < 0.0;
                            bool _9815;
                            if (!_9808)
                            {
                                _9815 = _9807 > 1.0;
                            }
                            else
                            {
                                _9815 = _9808;
                            }
                            bool _9822;
                            if (!_9815)
                            {
                                _9822 = _9805.y < 0.0;
                            }
                            else
                            {
                                _9822 = _9815;
                            }
                            bool _9829;
                            if (!_9822)
                            {
                                _9829 = _9805.y > 1.0;
                            }
                            else
                            {
                                _9829 = _9822;
                            }
                            bool _9836;
                            if (!_9829)
                            {
                                _9836 = _9805.z > 1.0;
                            }
                            else
                            {
                                _9836 = _9829;
                            }
                            if (_9836)
                            {
                                _25580 = 1.0;
                                break;
                            }
                            float _9842 = _9805.z;
                            float2 _10015 = _367._m26[_9645].xy + (_9805.xy * _367._m23.zw);
                            float2 _10028 = _367._m22.xy * 0.5;
                            float4 _10041 = float4(_367._m26[_9645].xy + _10028, (_367._m26[_9645].xy + _367._m23.zw) - _10028);
                            float _25578;
                            do
                            {
                                int _10058 = int(_367._m25.z);
                                if (_10058 > 0)
                                {
                                    float2 _10092 = _367._m22.xy * _367._m25.w;
                                    float _10094 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10102 = 1.0 / float(_10058);
                                    float _25576;
                                    float _25577;
                                    float2 _25579;
                                    _25579 = float2(cos(_10094), sin(_10094));
                                    _25577 = 0.0;
                                    _25576 = 0.0;
                                    for (int _25575 = 0; _25575 < _10058; )
                                    {
                                        float _10113 = (float(_25575) + 0.5) * _10102;
                                        float2 _10117 = _25579 * sqrt(_10113);
                                        float _10120 = 1.0 - (0.5 * _10113);
                                        _25579 = float2((_25579.x * (-0.7373688220977783203125)) - (_25579.y * 0.675490319728851318359375), (_25579.x * 0.675490319728851318359375) + (_25579.y * (-0.7373688220977783203125)));
                                        _25577 += _10120;
                                        _25576 += (_10120 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10015 + (_10117 * _10092), _10041.xy, _10041.zw), _9842).xy, _9842));
                                        _25575++;
                                        continue;
                                    }
                                    _25578 = _25576 / _25577;
                                    break;
                                }
                                float _25574;
                                do
                                {
                                    int _10206 = int(_367._m22.z);
                                    if (_10206 <= 0)
                                    {
                                        float2 _10216 = fast::clamp(_10015, _10041.xy, _10041.zw);
                                        _25574 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_10216, _9842).xy, _9842);
                                        break;
                                    }
                                    float2 _10229 = (_10015 / _367._m22.xy) + float2(0.5);
                                    float2 _10230 = floor(_10229);
                                    float2 _10235 = _10229 - _10230;
                                    float2 _10238 = _10230 - float2(0.5);
                                    bool _10242 = _10206 == 1;
                                    if (_10242)
                                    {
                                        float2 _10245 = _10235 * 2.0;
                                        _10190[0] = float2(3.0) - _10245;
                                        _10190[1] = float2(1.0) + _10245;
                                        _10191[0] = ((float2(2.0) - _10235) / _10190[0]) - float2(1.0);
                                        _10191[1] = (_10235 / _10190[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10272 = _10235 * 3.0;
                                        _10190[0] = float2(4.0) - _10272;
                                        _10190[1] = float2(7.0);
                                        _10190[2] = float2(1.0) + _10272;
                                        _10191[0] = ((float2(3.0) - (_10235 * 2.0)) / _10190[0]) - float2(2.0);
                                        _10191[1] = (float2(3.0) + _10235) / _10190[1];
                                        _10191[2] = (_10235 / _10190[2]) + float2(2.0);
                                    }
                                    int _25952 = _10242 ? 2 : 3;
                                    int _25564;
                                    float _25567;
                                    _25567 = 0.0;
                                    _25564 = 0;
                                    float _25573;
                                    for (; _25564 < _25952; _25567 = _25573, _25564++)
                                    {
                                        _25573 = _25567;
                                        for (int _25570 = 0; _25570 < _25952; )
                                        {
                                            _25573 += ((_10190[_25570].x * _10190[_25564].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10238 + float2(_10191[_25570].x, _10191[_25564].y)), _10041.xy, _10041.zw), _9842).xy, _9842));
                                            _25570++;
                                            continue;
                                        }
                                    }
                                    _25574 = _25567 * (_10242 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25578 = _25574;
                                break;
                            } while(false);
                            _25580 = _25578;
                            break;
                        }
                        uint _9854 = _9645 - _9748;
                        if (_9854 >= uint(_367._m21.w))
                        {
                            _25580 = 1.0;
                            break;
                        }
                        float _9875 = _367._m27[_9854].w * length(in.m_2943 - _367._m27[_9854].xyz);
                        float3 _9893 = ((in.m_2943 + (_5807 * (_9875 * _367._m25.x))) + (_9679 * (_9875 * _367._m25.y))) - _367._m27[_9854].xyz;
                        float3 _9895 = abs(_9893);
                        float _9897 = _9895.x;
                        float _9899 = _9895.y;
                        bool _9900 = _9897 >= _9899;
                        bool _9908;
                        if (_9900)
                        {
                            _9908 = _9897 >= _9895.z;
                        }
                        else
                        {
                            _9908 = _9900;
                        }
                        float _25544;
                        int _25546;
                        if (_9908)
                        {
                            _25546 = (_9893.x > 0.0) ? 0 : 1;
                            _25544 = _9897;
                        }
                        else
                        {
                            float _9920 = _9895.z;
                            bool _9921 = _9899 >= _9920;
                            int _25547;
                            if (_9921)
                            {
                                _25547 = (_9893.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25547 = (_9893.z > 0.0) ? 4 : 5;
                            }
                            _25546 = _25547;
                            _25544 = _9921 ? _9899 : _9920;
                        }
                        if (_25544 <= 0.0)
                        {
                            _25580 = 1.0;
                            break;
                        }
                        float2 _9958 = float2(dot(_9893, _1358[_25546]), dot(_9893, _1367[_25546])) / float2(_25544 * _367._m24.z);
                        float _9965 = _367._m28[_9854].z + (_367._m28[_9854].w / _25544);
                        if (_9965 > 1.0)
                        {
                            _25580 = 1.0;
                            break;
                        }
                        float2 _9983 = _367._m28[_9854].xy + (float2(float(spvSMod(_25546, 3)), float(_25546 / 3)) * _367._m24.xy);
                        float2 _10378 = _9983 + (float2(0.5 + (0.5 * _9958.x), 0.5 - (0.5 * _9958.y)) * _367._m24.xy);
                        float2 _10391 = _367._m22.xy * 0.5;
                        float4 _10404 = float4(_9983 + _10391, (_9983 + _367._m24.xy) - _10391);
                        float _25562;
                        do
                        {
                            int _10421 = int(_367._m25.z);
                            if (_10421 > 0)
                            {
                                float2 _10455 = _367._m22.xy * _367._m25.w;
                                float _10457 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10465 = 1.0 / float(_10421);
                                float _25560;
                                float _25561;
                                float2 _25563;
                                _25563 = float2(cos(_10457), sin(_10457));
                                _25561 = 0.0;
                                _25560 = 0.0;
                                for (int _25559 = 0; _25559 < _10421; )
                                {
                                    float _10476 = (float(_25559) + 0.5) * _10465;
                                    float2 _10480 = _25563 * sqrt(_10476);
                                    float _10483 = 1.0 - (0.5 * _10476);
                                    _25563 = float2((_25563.x * (-0.7373688220977783203125)) - (_25563.y * 0.675490319728851318359375), (_25563.x * 0.675490319728851318359375) + (_25563.y * (-0.7373688220977783203125)));
                                    _25561 += _10483;
                                    _25560 += (_10483 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10378 + (_10480 * _10455), _10404.xy, _10404.zw), _9965).xy, _9965));
                                    _25559++;
                                    continue;
                                }
                                _25562 = _25560 / _25561;
                                break;
                            }
                            float _25558;
                            do
                            {
                                int _10569 = int(_367._m22.z);
                                if (_10569 <= 0)
                                {
                                    _25558 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10378, _10404.xy, _10404.zw), _9965).xy, _9965);
                                    break;
                                }
                                float2 _10592 = (_10378 / _367._m22.xy) + float2(0.5);
                                float2 _10593 = floor(_10592);
                                float2 _10598 = _10592 - _10593;
                                float2 _10601 = _10593 - float2(0.5);
                                bool _10605 = _10569 == 1;
                                if (_10605)
                                {
                                    float2 _10608 = _10598 * 2.0;
                                    _10553[0] = float2(3.0) - _10608;
                                    _10553[1] = float2(1.0) + _10608;
                                    _10554[0] = ((float2(2.0) - _10598) / _10553[0]) - float2(1.0);
                                    _10554[1] = (_10598 / _10553[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10635 = _10598 * 3.0;
                                    _10553[0] = float2(4.0) - _10635;
                                    _10553[1] = float2(7.0);
                                    _10553[2] = float2(1.0) + _10635;
                                    _10554[0] = ((float2(3.0) - (_10598 * 2.0)) / _10553[0]) - float2(2.0);
                                    _10554[1] = (float2(3.0) + _10598) / _10553[1];
                                    _10554[2] = (_10598 / _10553[2]) + float2(2.0);
                                }
                                int _25955 = _10605 ? 2 : 3;
                                int _25548;
                                float _25551;
                                _25551 = 0.0;
                                _25548 = 0;
                                float _25557;
                                for (; _25548 < _25955; _25551 = _25557, _25548++)
                                {
                                    _25557 = _25551;
                                    for (int _25554 = 0; _25554 < _25955; )
                                    {
                                        _25557 += ((_10553[_25554].x * _10553[_25548].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10601 + float2(_10554[_25554].x, _10554[_25548].y)), _10404.xy, _10404.zw), _9965).xy, _9965));
                                        _25554++;
                                        continue;
                                    }
                                }
                                _25558 = _25551 * (_10605 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25562 = _25558;
                            break;
                        } while(false);
                        _25580 = _25562;
                        break;
                    } while(false);
                    _25646 = _9710 * _25580;
                }
                else
                {
                    _25646 = _9710;
                }
                float _6025 = dot(_24366, _9679);
                _6054 = _25145 + (((_24348 * fast::max(_6025, 0.0)) * _25646) + (_25646 * ((powr(fast::max(dot(_24366, fast::normalize(_9679 + _5796)), 0.0), _2252._m1.w) * _2252._m1.z) * step(0.0, _6025))));
            }
            _25144 = _25145;
        }
        else
        {
            _25144 = _5974;
        }
        _25301 = float3(0.0);
        _25143 = _25144;
    }
    else
    {
        float4 _24193;
        if (_5466)
        {
            float4 _24177;
            if (_23329.x > 0.0)
            {
                _24177 = _5888.sample(_1902, _23348, gradient2d(_23367.xy, _23367.zw)) * _23329.x;
            }
            else
            {
                _24177 = float4(0.0);
            }
            float4 _24191;
            if (_23329.y > 0.0)
            {
                _24191 = _24177 + (_5888.sample(_1902, _23392, gradient2d(_23412.xy, _23412.zw)) * _23329.y);
            }
            else
            {
                _24191 = _24177;
            }
            float4 _24192;
            if (_23329.z > 0.0)
            {
                _24192 = _24191 + (_5888.sample(_1902, _23439, gradient2d(_23461.xy, _23461.zw)) * _23329.z);
            }
            else
            {
                _24192 = _24191;
            }
            _24193 = _24192;
        }
        else
        {
            _24193 = _5888.sample(_1902, _5462);
        }
        float _6081 = fast::clamp((_2252._m4.x * _24193.z) * in.m_6077.y, 0.0, 1.0);
        float _6091 = fast::clamp((_2252._m4.y * _24193.y) * in.m_6077.x, 0.04500000178813934326171875, 1.0);
        float _24435;
        float _24436;
        if (_24210 > 0.0)
        {
            _24436 = mix(_6081, _24283.y, _24210);
            _24435 = mix(_6091, fast::max(_24283.x, 0.04500000178813934326171875), _24210);
        }
        else
        {
            _24436 = _6081;
            _24435 = _6091;
        }
        float3 _25146;
        float3 _25306;
        if (_3187._m1.z > 0.5)
        {
            float2 _10899 = (in.m_4885 - float2(0.5)) * 2.0;
            float _10901 = length(_10899);
            bool _10907 = _10901 > 1.0;
            float2 _25035;
            if (_10907)
            {
                _25035 = _10899 / float2(_10901);
            }
            else
            {
                _25035 = _10899;
            }
            float3 _11406;
            float3 _25036;
            do
            {
                float _11366 = asin(fast::min(length(_25035), 1.0));
                float _11369 = asin(fast::clamp(_3187._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _11373 = fast::min(_11366 / _11369, 1.0);
                float _11377 = 1.0 - (_11373 * _11373);
                float _11389 = precise::atan2(_25035.y, _25035.x + 9.999999717180685365747194737196e-10);
                float _11391 = sin(_11366);
                float _11393 = cos(_11389);
                float _11398 = sin(_11389);
                float _11401 = cos(_11366);
                float3 _11402 = float3(_11391 * _11393, _11391 * _11398, _11401);
                float _11405 = 1.0 + ((0.07999999821186065673828125 * _11377) * _11377);
                _11406 = _11402 * _11405;
                if (_11366 >= _11369)
                {
                    _25036 = _11402;
                    break;
                }
                _25036 = fast::normalize(_11402 + ((float3(_11401 * _11393, _11401 * _11398, -_11391) * (((0.319999992847442626953125 * _11373) * _11377) / _11369)) / float3(_11405)));
                break;
            } while(false);
            float3 _25037;
            if (_10907)
            {
                _25037 = float3(_25036.xy, -_25036.z);
            }
            else
            {
                _25037 = _25036;
            }
            float3 _25040;
            float3 _25041;
            float3 _25042;
            if (dot(in.m_2326.xyz, in.m_2326.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _10943 = fast::normalize(cross(_5807, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _25042 = _5807;
                _25041 = _10943;
                _25040 = cross(_10943, _5807);
            }
            else
            {
                float3 _10949 = fast::normalize(in.m_2326.xyz);
                float3 _10955 = _5807 - (_10949 * _25037.x);
                float _10957 = length(_10955);
                float2 _10965 = _25037.yz / float2(fast::max(length(_25037.yz), 9.9999999747524270787835121154785e-07));
                float3 _25038;
                if (_10957 > 9.9999999747524270787835121154785e-07)
                {
                    _25038 = _10955 / float3(_10957);
                }
                else
                {
                    _25038 = _5807;
                }
                float3 _10979 = cross(_10949, _25038);
                float _10981 = _10965.x;
                float _10985 = _10965.y;
                _25042 = (_25038 * _10985) + (_10979 * _10981);
                _25041 = (_25038 * _10981) - (_10979 * _10985);
                _25040 = _10949;
            }
            float _11011 = 1.08000004291534423828125 - _3187._m6.z;
            bool _11013 = _10901 < 1.0;
            bool _11020;
            if (_11013)
            {
                _11020 = _11406.z > _11011;
            }
            else
            {
                _11020 = _11013;
            }
            float3 _25047;
            float _25051;
            float _25053;
            if (_11020)
            {
                float3 _11025 = refract(-float3(dot(_5796, _25040), dot(_5796, _25041), dot(_5796, _25042)), _25037, 0.7485029697418212890625);
                float _11028 = _11025.z;
                float2 _25046;
                if (_11028 < (-0.001000000047497451305389404296875))
                {
                    _25046 = _11406.xy + (_11025.xy * ((_11011 - _11406.z) / _11028));
                }
                else
                {
                    _25046 = _10899;
                }
                float _11050 = length(_25046);
                float _11051 = smoothstep(_3187._m4.w - 0.0350000001490116119384765625, _3187._m4.w + 0.014999999664723873138427734375, _11050);
                float _11463 = _11050 / _3187._m4.w;
                float _11469 = precise::atan2(_25046.y, _25046.x + 9.999999717180685365747194737196e-10);
                float2 _11474 = float2(cos(_11469), sin(_11469));
                float3 _11481 = float3(_11474 * 26.0, _11463 * 2.2000000476837158203125);
                float3 _11566 = floor(_11481);
                float3 _11569 = _11481 - _11566;
                float3 _11577 = (_11569 * _11569) * (float3(3.0) - (_11569 * 2.0));
                uint3 _11644 = uint3(int3(_11566));
                uint _11657 = (((_11644.x * 1597334677u) ^ (_11644.y * 3812015801u)) ^ (_11644.z * 2798796415u)) * 1597334677u;
                uint3 _11672 = uint3(int3(_11566 + float3(1.0, 0.0, 0.0)));
                uint _11685 = (((_11672.x * 1597334677u) ^ (_11672.y * 3812015801u)) ^ (_11672.z * 2798796415u)) * 1597334677u;
                float _11586 = _11577.x;
                uint3 _11700 = uint3(int3(_11566 + float3(0.0, 1.0, 0.0)));
                uint _11713 = (((_11700.x * 1597334677u) ^ (_11700.y * 3812015801u)) ^ (_11700.z * 2798796415u)) * 1597334677u;
                uint3 _11728 = uint3(int3(_11566 + float3(1.0, 1.0, 0.0)));
                uint _11741 = (((_11728.x * 1597334677u) ^ (_11728.y * 3812015801u)) ^ (_11728.z * 2798796415u)) * 1597334677u;
                float _11602 = _11577.y;
                uint3 _11756 = uint3(int3(_11566 + float3(0.0, 0.0, 1.0)));
                uint _11769 = (((_11756.x * 1597334677u) ^ (_11756.y * 3812015801u)) ^ (_11756.z * 2798796415u)) * 1597334677u;
                uint3 _11784 = uint3(int3(_11566 + float3(1.0, 0.0, 1.0)));
                uint _11797 = (((_11784.x * 1597334677u) ^ (_11784.y * 3812015801u)) ^ (_11784.z * 2798796415u)) * 1597334677u;
                uint3 _11812 = uint3(int3(_11566 + float3(0.0, 1.0, 1.0)));
                uint _11825 = (((_11812.x * 1597334677u) ^ (_11812.y * 3812015801u)) ^ (_11812.z * 2798796415u)) * 1597334677u;
                uint3 _11840 = uint3(int3(_11566 + float3(1.0)));
                uint _11853 = (((_11840.x * 1597334677u) ^ (_11840.y * 3812015801u)) ^ (_11840.z * 2798796415u)) * 1597334677u;
                float3 _11491 = float3(_11474 * 61.0, (_11463 * 4.0) + 7.0);
                float3 _11879 = floor(_11491);
                float3 _11882 = _11491 - _11879;
                float3 _11890 = (_11882 * _11882) * (float3(3.0) - (_11882 * 2.0));
                uint3 _11957 = uint3(int3(_11879));
                uint _11970 = (((_11957.x * 1597334677u) ^ (_11957.y * 3812015801u)) ^ (_11957.z * 2798796415u)) * 1597334677u;
                uint3 _11985 = uint3(int3(_11879 + float3(1.0, 0.0, 0.0)));
                uint _11998 = (((_11985.x * 1597334677u) ^ (_11985.y * 3812015801u)) ^ (_11985.z * 2798796415u)) * 1597334677u;
                float _11899 = _11890.x;
                uint3 _12013 = uint3(int3(_11879 + float3(0.0, 1.0, 0.0)));
                uint _12026 = (((_12013.x * 1597334677u) ^ (_12013.y * 3812015801u)) ^ (_12013.z * 2798796415u)) * 1597334677u;
                uint3 _12041 = uint3(int3(_11879 + float3(1.0, 1.0, 0.0)));
                uint _12054 = (((_12041.x * 1597334677u) ^ (_12041.y * 3812015801u)) ^ (_12041.z * 2798796415u)) * 1597334677u;
                float _11915 = _11890.y;
                uint3 _12069 = uint3(int3(_11879 + float3(0.0, 0.0, 1.0)));
                uint _12082 = (((_12069.x * 1597334677u) ^ (_12069.y * 3812015801u)) ^ (_12069.z * 2798796415u)) * 1597334677u;
                uint3 _12097 = uint3(int3(_11879 + float3(1.0, 0.0, 1.0)));
                uint _12110 = (((_12097.x * 1597334677u) ^ (_12097.y * 3812015801u)) ^ (_12097.z * 2798796415u)) * 1597334677u;
                uint3 _12125 = uint3(int3(_11879 + float3(0.0, 1.0, 1.0)));
                uint _12138 = (((_12125.x * 1597334677u) ^ (_12125.y * 3812015801u)) ^ (_12125.z * 2798796415u)) * 1597334677u;
                uint3 _12153 = uint3(int3(_11879 + float3(1.0)));
                uint _12166 = (((_12153.x * 1597334677u) ^ (_12153.y * 3812015801u)) ^ (_12153.z * 2798796415u)) * 1597334677u;
                float3 _11502 = float3(_11474 * 9.0, (_11463 * 7.0) + 3.0);
                float3 _12192 = floor(_11502);
                float3 _12195 = _11502 - _12192;
                float3 _12203 = (_12195 * _12195) * (float3(3.0) - (_12195 * 2.0));
                uint3 _12270 = uint3(int3(_12192));
                uint _12283 = (((_12270.x * 1597334677u) ^ (_12270.y * 3812015801u)) ^ (_12270.z * 2798796415u)) * 1597334677u;
                uint3 _12298 = uint3(int3(_12192 + float3(1.0, 0.0, 0.0)));
                uint _12311 = (((_12298.x * 1597334677u) ^ (_12298.y * 3812015801u)) ^ (_12298.z * 2798796415u)) * 1597334677u;
                float _12212 = _12203.x;
                uint3 _12326 = uint3(int3(_12192 + float3(0.0, 1.0, 0.0)));
                uint _12339 = (((_12326.x * 1597334677u) ^ (_12326.y * 3812015801u)) ^ (_12326.z * 2798796415u)) * 1597334677u;
                uint3 _12354 = uint3(int3(_12192 + float3(1.0, 1.0, 0.0)));
                uint _12367 = (((_12354.x * 1597334677u) ^ (_12354.y * 3812015801u)) ^ (_12354.z * 2798796415u)) * 1597334677u;
                float _12228 = _12203.y;
                uint3 _12382 = uint3(int3(_12192 + float3(0.0, 0.0, 1.0)));
                uint _12395 = (((_12382.x * 1597334677u) ^ (_12382.y * 3812015801u)) ^ (_12382.z * 2798796415u)) * 1597334677u;
                uint3 _12410 = uint3(int3(_12192 + float3(1.0, 0.0, 1.0)));
                uint _12423 = (((_12410.x * 1597334677u) ^ (_12410.y * 3812015801u)) ^ (_12410.z * 2798796415u)) * 1597334677u;
                uint3 _12438 = uint3(int3(_12192 + float3(0.0, 1.0, 1.0)));
                uint _12451 = (((_12438.x * 1597334677u) ^ (_12438.y * 3812015801u)) ^ (_12438.z * 2798796415u)) * 1597334677u;
                uint3 _12466 = uint3(int3(_12192 + float3(1.0)));
                uint _12479 = (((_12466.x * 1597334677u) ^ (_12466.y * 3812015801u)) ^ (_12466.z * 2798796415u)) * 1597334677u;
                float _11506 = 1.10000002384185791015625 * ((mix(mix(mix(float((_11657 ^ (_11657 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11685 ^ (_11685 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11586), mix(float((_11713 ^ (_11713 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11741 ^ (_11741 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11586), _11602), mix(mix(float((_11769 ^ (_11769 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11797 ^ (_11797 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11586), mix(float((_11825 ^ (_11825 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11853 ^ (_11853 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11586), _11602), _11577.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_11970 ^ (_11970 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11998 ^ (_11998 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11899), mix(float((_12026 ^ (_12026 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12054 ^ (_12054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11899), _11915), mix(mix(float((_12082 ^ (_12082 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12110 ^ (_12110 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11899), mix(float((_12138 ^ (_12138 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12166 ^ (_12166 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11899), _11915), _11890.z) * 0.3499999940395355224609375));
                float3 _11529 = mix((_3187._m4.xyz * (0.449999988079071044921875 + _11506)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_12283 ^ (_12283 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12311 ^ (_12311 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12212), mix(float((_12339 ^ (_12339 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12367 ^ (_12367 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12212), _12228), mix(mix(float((_12395 ^ (_12395 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12423 ^ (_12423 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12212), mix(float((_12451 ^ (_12451 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12479 ^ (_12479 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12212), _12228), _12203.z))), (_3187._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_11463 - (_3187._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _12509 = _10899 / float2(fast::max(_10901, 9.9999997473787516355514526367188e-05));
                float3 _12517 = float3(_12509 * 6.0, (_10901 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12578 = floor(_12517);
                float3 _12581 = _12517 - _12578;
                float3 _12589 = (_12581 * _12581) * (float3(3.0) - (_12581 * 2.0));
                uint3 _12656 = uint3(int3(_12578));
                uint _12669 = (((_12656.x * 1597334677u) ^ (_12656.y * 3812015801u)) ^ (_12656.z * 2798796415u)) * 1597334677u;
                uint3 _12684 = uint3(int3(_12578 + float3(1.0, 0.0, 0.0)));
                uint _12697 = (((_12684.x * 1597334677u) ^ (_12684.y * 3812015801u)) ^ (_12684.z * 2798796415u)) * 1597334677u;
                float _12598 = _12589.x;
                uint3 _12712 = uint3(int3(_12578 + float3(0.0, 1.0, 0.0)));
                uint _12725 = (((_12712.x * 1597334677u) ^ (_12712.y * 3812015801u)) ^ (_12712.z * 2798796415u)) * 1597334677u;
                uint3 _12740 = uint3(int3(_12578 + float3(1.0, 1.0, 0.0)));
                uint _12753 = (((_12740.x * 1597334677u) ^ (_12740.y * 3812015801u)) ^ (_12740.z * 2798796415u)) * 1597334677u;
                float _12614 = _12589.y;
                uint3 _12768 = uint3(int3(_12578 + float3(0.0, 0.0, 1.0)));
                uint _12781 = (((_12768.x * 1597334677u) ^ (_12768.y * 3812015801u)) ^ (_12768.z * 2798796415u)) * 1597334677u;
                uint3 _12796 = uint3(int3(_12578 + float3(1.0, 0.0, 1.0)));
                uint _12809 = (((_12796.x * 1597334677u) ^ (_12796.y * 3812015801u)) ^ (_12796.z * 2798796415u)) * 1597334677u;
                uint3 _12824 = uint3(int3(_12578 + float3(0.0, 1.0, 1.0)));
                uint _12837 = (((_12824.x * 1597334677u) ^ (_12824.y * 3812015801u)) ^ (_12824.z * 2798796415u)) * 1597334677u;
                uint3 _12852 = uint3(int3(_12578 + float3(1.0)));
                uint _12865 = (((_12852.x * 1597334677u) ^ (_12852.y * 3812015801u)) ^ (_12852.z * 2798796415u)) * 1597334677u;
                float3 _12526 = float3(_12509 * 15.0, (_10901 * 5.0) + 9.30000019073486328125);
                float3 _12891 = floor(_12526);
                float3 _12894 = _12526 - _12891;
                float3 _12902 = (_12894 * _12894) * (float3(3.0) - (_12894 * 2.0));
                uint3 _12969 = uint3(int3(_12891));
                uint _12982 = (((_12969.x * 1597334677u) ^ (_12969.y * 3812015801u)) ^ (_12969.z * 2798796415u)) * 1597334677u;
                uint3 _12997 = uint3(int3(_12891 + float3(1.0, 0.0, 0.0)));
                uint _13010 = (((_12997.x * 1597334677u) ^ (_12997.y * 3812015801u)) ^ (_12997.z * 2798796415u)) * 1597334677u;
                float _12911 = _12902.x;
                uint3 _13025 = uint3(int3(_12891 + float3(0.0, 1.0, 0.0)));
                uint _13038 = (((_13025.x * 1597334677u) ^ (_13025.y * 3812015801u)) ^ (_13025.z * 2798796415u)) * 1597334677u;
                uint3 _13053 = uint3(int3(_12891 + float3(1.0, 1.0, 0.0)));
                uint _13066 = (((_13053.x * 1597334677u) ^ (_13053.y * 3812015801u)) ^ (_13053.z * 2798796415u)) * 1597334677u;
                float _12927 = _12902.y;
                uint3 _13081 = uint3(int3(_12891 + float3(0.0, 0.0, 1.0)));
                uint _13094 = (((_13081.x * 1597334677u) ^ (_13081.y * 3812015801u)) ^ (_13081.z * 2798796415u)) * 1597334677u;
                uint3 _13109 = uint3(int3(_12891 + float3(1.0, 0.0, 1.0)));
                uint _13122 = (((_13109.x * 1597334677u) ^ (_13109.y * 3812015801u)) ^ (_13109.z * 2798796415u)) * 1597334677u;
                uint3 _13137 = uint3(int3(_12891 + float3(0.0, 1.0, 1.0)));
                uint _13150 = (((_13137.x * 1597334677u) ^ (_13137.y * 3812015801u)) ^ (_13137.z * 2798796415u)) * 1597334677u;
                uint3 _13165 = uint3(int3(_12891 + float3(1.0)));
                uint _13178 = (((_13165.x * 1597334677u) ^ (_13165.y * 3812015801u)) ^ (_13165.z * 2798796415u)) * 1597334677u;
                float _12543 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12982 ^ (_12982 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13010 ^ (_13010 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12911), mix(float((_13038 ^ (_13038 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13066 ^ (_13066 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12911), _12927), mix(mix(float((_13094 ^ (_13094 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13122 ^ (_13122 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12911), mix(float((_13150 ^ (_13150 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13178 ^ (_13178 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12911), _12927), _12902.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10901);
                float _12552 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12669 ^ (_12669 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12697 ^ (_12697 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12598), mix(float((_12725 ^ (_12725 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12753 ^ (_12753 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12598), _12614), mix(mix(float((_12781 ^ (_12781 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12809 ^ (_12809 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12598), mix(float((_12837 ^ (_12837 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12865 ^ (_12865 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12598), _12614), _12589.z)) - 1.0), 24.0) + _12543) * smoothstep(_3187._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10901);
                _25053 = _11051;
                _25051 = 1.0 - _11051;
                _25047 = mix(mix(float3(0.0040000001899898052215576171875), _11529 * (1.0 - ((_3187._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _11463))), float3(smoothstep(_3187._m5.w - 0.02500000037252902984619140625, _3187._m5.w + 0.02500000037252902984619140625, _11463))), mix(_3187._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10901))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12552 * _3187._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3187._m6.x)), float3(_11051));
            }
            else
            {
                float2 _13208 = _10899 / float2(fast::max(_10901, 9.9999997473787516355514526367188e-05));
                float3 _13216 = float3(_13208 * 6.0, (_10901 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _13277 = floor(_13216);
                float3 _13280 = _13216 - _13277;
                float3 _13288 = (_13280 * _13280) * (float3(3.0) - (_13280 * 2.0));
                uint3 _13355 = uint3(int3(_13277));
                uint _13368 = (((_13355.x * 1597334677u) ^ (_13355.y * 3812015801u)) ^ (_13355.z * 2798796415u)) * 1597334677u;
                uint3 _13383 = uint3(int3(_13277 + float3(1.0, 0.0, 0.0)));
                uint _13396 = (((_13383.x * 1597334677u) ^ (_13383.y * 3812015801u)) ^ (_13383.z * 2798796415u)) * 1597334677u;
                float _13297 = _13288.x;
                uint3 _13411 = uint3(int3(_13277 + float3(0.0, 1.0, 0.0)));
                uint _13424 = (((_13411.x * 1597334677u) ^ (_13411.y * 3812015801u)) ^ (_13411.z * 2798796415u)) * 1597334677u;
                uint3 _13439 = uint3(int3(_13277 + float3(1.0, 1.0, 0.0)));
                uint _13452 = (((_13439.x * 1597334677u) ^ (_13439.y * 3812015801u)) ^ (_13439.z * 2798796415u)) * 1597334677u;
                float _13313 = _13288.y;
                uint3 _13467 = uint3(int3(_13277 + float3(0.0, 0.0, 1.0)));
                uint _13480 = (((_13467.x * 1597334677u) ^ (_13467.y * 3812015801u)) ^ (_13467.z * 2798796415u)) * 1597334677u;
                uint3 _13495 = uint3(int3(_13277 + float3(1.0, 0.0, 1.0)));
                uint _13508 = (((_13495.x * 1597334677u) ^ (_13495.y * 3812015801u)) ^ (_13495.z * 2798796415u)) * 1597334677u;
                uint3 _13523 = uint3(int3(_13277 + float3(0.0, 1.0, 1.0)));
                uint _13536 = (((_13523.x * 1597334677u) ^ (_13523.y * 3812015801u)) ^ (_13523.z * 2798796415u)) * 1597334677u;
                uint3 _13551 = uint3(int3(_13277 + float3(1.0)));
                uint _13564 = (((_13551.x * 1597334677u) ^ (_13551.y * 3812015801u)) ^ (_13551.z * 2798796415u)) * 1597334677u;
                float3 _13225 = float3(_13208 * 15.0, (_10901 * 5.0) + 9.30000019073486328125);
                float3 _13590 = floor(_13225);
                float3 _13593 = _13225 - _13590;
                float3 _13601 = (_13593 * _13593) * (float3(3.0) - (_13593 * 2.0));
                uint3 _13668 = uint3(int3(_13590));
                uint _13681 = (((_13668.x * 1597334677u) ^ (_13668.y * 3812015801u)) ^ (_13668.z * 2798796415u)) * 1597334677u;
                uint3 _13696 = uint3(int3(_13590 + float3(1.0, 0.0, 0.0)));
                uint _13709 = (((_13696.x * 1597334677u) ^ (_13696.y * 3812015801u)) ^ (_13696.z * 2798796415u)) * 1597334677u;
                float _13610 = _13601.x;
                uint3 _13724 = uint3(int3(_13590 + float3(0.0, 1.0, 0.0)));
                uint _13737 = (((_13724.x * 1597334677u) ^ (_13724.y * 3812015801u)) ^ (_13724.z * 2798796415u)) * 1597334677u;
                uint3 _13752 = uint3(int3(_13590 + float3(1.0, 1.0, 0.0)));
                uint _13765 = (((_13752.x * 1597334677u) ^ (_13752.y * 3812015801u)) ^ (_13752.z * 2798796415u)) * 1597334677u;
                float _13626 = _13601.y;
                uint3 _13780 = uint3(int3(_13590 + float3(0.0, 0.0, 1.0)));
                uint _13793 = (((_13780.x * 1597334677u) ^ (_13780.y * 3812015801u)) ^ (_13780.z * 2798796415u)) * 1597334677u;
                uint3 _13808 = uint3(int3(_13590 + float3(1.0, 0.0, 1.0)));
                uint _13821 = (((_13808.x * 1597334677u) ^ (_13808.y * 3812015801u)) ^ (_13808.z * 2798796415u)) * 1597334677u;
                uint3 _13836 = uint3(int3(_13590 + float3(0.0, 1.0, 1.0)));
                uint _13849 = (((_13836.x * 1597334677u) ^ (_13836.y * 3812015801u)) ^ (_13836.z * 2798796415u)) * 1597334677u;
                uint3 _13864 = uint3(int3(_13590 + float3(1.0)));
                uint _13877 = (((_13864.x * 1597334677u) ^ (_13864.y * 3812015801u)) ^ (_13864.z * 2798796415u)) * 1597334677u;
                float _13242 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13681 ^ (_13681 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13709 ^ (_13709 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13610), mix(float((_13737 ^ (_13737 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13765 ^ (_13765 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13610), _13626), mix(mix(float((_13793 ^ (_13793 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13821 ^ (_13821 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13610), mix(float((_13849 ^ (_13849 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13877 ^ (_13877 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13610), _13626), _13601.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10901);
                float _13251 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_13368 ^ (_13368 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13396 ^ (_13396 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13297), mix(float((_13424 ^ (_13424 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13452 ^ (_13452 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13297), _13313), mix(mix(float((_13480 ^ (_13480 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13508 ^ (_13508 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13297), mix(float((_13536 ^ (_13536 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13564 ^ (_13564 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13297), _13313), _13288.z)) - 1.0), 24.0) + _13242) * smoothstep(_3187._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10901);
                _25053 = 1.0;
                _25051 = 0.0;
                _25047 = mix(_3187._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10901))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_13251 * _3187._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3187._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3187._m4.w, _3187._m4.w + 0.070000000298023223876953125, _10901))));
            }
            float _11111 = _10899.y;
            float _11126 = _10907 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_10899.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _11111)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_11111))));
            float _11128 = mix(1.0, _11126, 0.60000002384185791015625);
            float _11131 = dot(_5807, _5789);
            float3 _11165 = mix(_5807, _25042, float3(_25051));
            float3 _11169 = reflect(-_5796, _5807);
            bool _13894 = _367._m29.x > 0.5;
            float3 _25071;
            float3 _25078;
            if (_13894)
            {
                float _13961 = _11165.x;
                float _13966 = _11165.z;
                float _13968 = (_367._m29.z * _13961) - (_367._m29.w * _13966);
                float _13970 = _11165.y;
                float _13981 = (_367._m29.w * _13961) + (_367._m29.z * _13966);
                float _13999 = 1.09254801273345947265625 * _13968;
                spvUnsafeArray<float, 9> _22375 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _13970, 0.48860299587249755859375 * _13981, 0.48860299587249755859375 * _13968, _13999 * _13970, (1.09254801273345947265625 * _13970) * _13981, 0.3153919875621795654296875 * (((3.0 * _13981) * _13981) - 1.0), _13999 * _13981, 0.546274006366729736328125 * ((_13968 * _13968) - (_13970 * _13970)) });
                spvUnsafeArray<float, 9> _13913 = _22375;
                float3 _25056;
                _25056 = float3(0.0);
                for (int _25055 = 0; _25055 < 9; )
                {
                    _25056 += (_1900.read(uint2((int2(496, 256) + int2(_25055, 0))), 0).xyz * _13913[_25055]);
                    _25055++;
                    continue;
                }
                float _14094 = _11169.x;
                float _14099 = _11169.z;
                float2 _14131 = float2((precise::atan2((_367._m29.z * _14094) - (_367._m29.w * _14099), -((_367._m29.w * _14094) + (_367._m29.z * _14099))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_11169.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _14152 = (_14131 * float2(512.0, 256.0)) - float2(0.5);
                float2 _14154 = floor(_14152);
                float2 _14157 = _14152 - _14154;
                int _14160 = int(_14154.x);
                int _14163 = int(_14154.y);
                int _25057;
                if (_14160 < 0)
                {
                    _25057 = _14160 + 512;
                }
                else
                {
                    _25057 = _14160;
                }
                int _25058;
                if (_25057 >= 512)
                {
                    _25058 = _25057 - 512;
                }
                else
                {
                    _25058 = _25057;
                }
                int _14183 = _25058 + 1;
                int _25956 = (_14183 == 512) ? 0 : _14183;
                int _14198 = min((_14163 + 1), 255);
                int _14200 = max(_14163, 0);
                float3 _14253 = float3(_14157.x);
                float2 _14285 = (_14131 * float2(256.0, 128.0)) - float2(0.5);
                float2 _14287 = floor(_14285);
                float2 _14290 = _14285 - _14287;
                int _14293 = int(_14287.x);
                int _14296 = int(_14287.y);
                int _25064;
                if (_14293 < 0)
                {
                    _25064 = _14293 + 256;
                }
                else
                {
                    _25064 = _14293;
                }
                int _25065;
                if (_25064 >= 256)
                {
                    _25065 = _25064 - 256;
                }
                else
                {
                    _25065 = _25064;
                }
                int _14316 = _25065 + 1;
                int _25957 = (_14316 == 256) ? 0 : _14316;
                int _14331 = min((_14296 + 1), 127);
                int _14333 = max(_14296, 0);
                float3 _14386 = float3(_14290.x);
                _25078 = mix(mix(mix(_1900.read(uint2(int2(_25058, _14200)), 0).xyz, _1900.read(uint2(int2(_25956, _14200)), 0).xyz, _14253), mix(_1900.read(uint2(int2(_25058, _14198)), 0).xyz, _1900.read(uint2(int2(_25956, _14198)), 0).xyz, _14253), float3(_14157.y)), mix(mix(_1900.read(uint2((int2(0, 256) + int2(_25065, _14333))), 0).xyz, _1900.read(uint2((int2(0, 256) + int2(_25957, _14333))), 0).xyz, _14386), mix(_1900.read(uint2((int2(0, 256) + int2(_25065, _14331))), 0).xyz, _1900.read(uint2((int2(0, 256) + int2(_25957, _14331))), 0).xyz, _14386), float3(_14290.y)), float3(0.3499999940395355224609375)) * _367._m29.y;
                _25071 = fast::max(_25056, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _14414 = mix(_367._m9.xyz, _367._m8.xyz, float3((_11165.y * 0.5) + 0.5)) * _367._m8.w;
                _25078 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_11169.y * 0.5) + 0.5)) * _367._m8.w, _14414, float3(0.070000000298023223876953125));
                _25071 = _14414;
            }
            float3 _11181 = (((float3((fast::max((dot(_25042, _5789) * 0.64999997615814208984375) + (_11131 * 0.3499999940395355224609375), 0.0) * _25051) + (fast::max((_11131 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25053)) * _5851) * _24419) * _11128) + ((_25071 * _24434) * _11126);
            float _11185 = fast::max(dot(_5807, _5796), 9.9999997473787516355514526367188e-05);
            float _11191 = fast::clamp(_11131, 0.0, 1.0);
            float _11204 = fast::clamp(dot(_5807, _5801), 0.0, 1.0);
            float _14457 = ((_11204 * _11204) * (-0.999975979328155517578125)) + 1.0;
            float _14481 = sqrt(((_11185 * _11185) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _11222 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5796, _5801), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14457) * _14457) * fast::max((_11191 * _14481) + (_11185 * sqrt(((_11191 * _11191) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11191) * _5851) * _24419) * _11128;
            float3 _25090;
            float3 _25104;
            if (_367._m13.w > 0.5)
            {
                float2 _14526 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _14554 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2943) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _14526.y) * _367._m13.x) + _14526.x);
                uint _14556 = _14554 >> uint(2);
                uint _14558 = _14554 & 3u;
                uint _14562 = _3072._m0[_14556][_14558] & 65535u;
                uint _14564 = _3072._m0[_14556][_14558] >> uint(16);
                float3 _25091;
                float3 _25105;
                _25105 = _11181;
                _25091 = _11222;
                for (uint _25087 = _14562; _25087 < (_14562 + _14564); )
                {
                    uint _14570 = _25087 / 3u;
                    uint _14583 = (_3093._m0[_14570 >> uint(2)][_14570 & 3u] >> ((_25087 - (_14570 * 3u)) * 10u)) & 1023u;
                    float3 _14600 = _2936._m0[_14583].xyz - in.m_2943;
                    float _14603 = dot(_14600, _14600);
                    float _14607 = _14603 * _2936._m0[_14583].w;
                    float _14612 = fast::clamp(1.0 - (_14607 * _14607), 0.0, 1.0);
                    float3 _14617 = _14600 * rsqrt(fast::max(_14603, 9.9999999392252902907785028219223e-09));
                    float _14635 = fast::clamp((dot(-_14617, _2978._m0[_14583].xyz) * _2970._m0[_14583].w) + _2978._m0[_14583].w, 0.0, 1.0);
                    float3 _11248 = (_2970._m0[_14583].xyz * ((((_14612 * _14612) * _14635) * _14635) / fast::max(_14603, 9.9999997473787516355514526367188e-05))) * _11128;
                    float _11252 = dot(_5807, _14617);
                    float3 _11283 = fast::normalize(_14617 + _5796);
                    float _11285 = fast::clamp(_11252, 0.0, 1.0);
                    float _11298 = fast::clamp(dot(_5807, _11283), 0.0, 1.0);
                    float _14674 = ((_11298 * _11298) * (-0.999975979328155517578125)) + 1.0;
                    _25105 += (float3((fast::max((dot(_25042, _14617) * 0.64999997615814208984375) + (_11252 * 0.3499999940395355224609375), 0.0) * _25051) + (fast::max((_11252 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25053)) * _11248);
                    _25091 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5796, _11283), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14674) * _14674) * fast::max((_11285 * _14481) + (_11185 * sqrt(((_11285 * _11285) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11285) * _11248);
                    _25087++;
                    continue;
                }
                _25104 = _25105;
                _25090 = _25091;
            }
            else
            {
                _25104 = _11181;
                _25090 = _11222;
            }
            float2 _25088;
            if (_13894)
            {
                _25088 = _2006.sample(_2008, (((float2(_11185, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _25088 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _11185)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _11330 = (float3(0.02500000037252902984619140625) * _25088.x) + float3(_25088.y);
            float3 _11338 = _25090 + ((_11330 * _25078) * mix(1.0, _11126, 0.699999988079071044921875));
            _25306 = _11338;
            _25146 = (((_25047 * _24348) * _25104) * (float3(1.0) - _11330)) + _11338;
        }
        else
        {
            float3 _24437;
            do
            {
                if ((_3187._m3.x <= 0.0) || (_3187._m3.y <= 0.0))
                {
                    _24437 = _24366;
                    break;
                }
                float3 _15284 = dfdx(in.m_2355);
                float3 _15286 = dfdy(in.m_2355);
                float _15293 = fast::max(length(_15284), length(_15286)) * _3187._m3.y;
                float _15296 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _15293);
                if (_15296 <= 0.0)
                {
                    _24437 = _24366;
                    break;
                }
                float3 _15304 = in.m_2355 * _3187._m3.y;
                float3 _15415 = floor(_15304);
                float3 _15418 = _15304 - _15415;
                float3 _15426 = (_15418 * _15418) * (float3(3.0) - (_15418 * 2.0));
                uint3 _15625 = uint3(int3(_15415));
                uint _15638 = (((_15625.x * 1597334677u) ^ (_15625.y * 3812015801u)) ^ (_15625.z * 2798796415u)) * 1597334677u;
                float _15645 = float((_15638 ^ (_15638 >> uint(16))) & 65535u);
                float _15646 = _15645 * 1.525902189314365386962890625e-05;
                uint3 _15653 = uint3(int3(_15415 + float3(1.0, 0.0, 0.0)));
                uint _15666 = (((_15653.x * 1597334677u) ^ (_15653.y * 3812015801u)) ^ (_15653.z * 2798796415u)) * 1597334677u;
                float _15674 = float((_15666 ^ (_15666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15681 = uint3(int3(_15415 + float3(0.0, 1.0, 0.0)));
                uint _15694 = (((_15681.x * 1597334677u) ^ (_15681.y * 3812015801u)) ^ (_15681.z * 2798796415u)) * 1597334677u;
                float _15702 = float((_15694 ^ (_15694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15709 = uint3(int3(_15415 + float3(1.0, 1.0, 0.0)));
                uint _15722 = (((_15709.x * 1597334677u) ^ (_15709.y * 3812015801u)) ^ (_15709.z * 2798796415u)) * 1597334677u;
                float _15730 = float((_15722 ^ (_15722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15737 = uint3(int3(_15415 + float3(0.0, 0.0, 1.0)));
                uint _15750 = (((_15737.x * 1597334677u) ^ (_15737.y * 3812015801u)) ^ (_15737.z * 2798796415u)) * 1597334677u;
                float _15758 = float((_15750 ^ (_15750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15765 = uint3(int3(_15415 + float3(1.0, 0.0, 1.0)));
                uint _15778 = (((_15765.x * 1597334677u) ^ (_15765.y * 3812015801u)) ^ (_15765.z * 2798796415u)) * 1597334677u;
                float _15786 = float((_15778 ^ (_15778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15793 = uint3(int3(_15415 + float3(0.0, 1.0, 1.0)));
                uint _15806 = (((_15793.x * 1597334677u) ^ (_15793.y * 3812015801u)) ^ (_15793.z * 2798796415u)) * 1597334677u;
                float _15814 = float((_15806 ^ (_15806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15821 = uint3(int3(_15415 + float3(1.0)));
                uint _15834 = (((_15821.x * 1597334677u) ^ (_15821.y * 3812015801u)) ^ (_15821.z * 2798796415u)) * 1597334677u;
                float _15458 = _15674 - _15646;
                float _15461 = _15702 - _15646;
                float _15464 = _15758 - _15646;
                float _15467 = _15646 - _15674;
                float _15471 = (_15467 - _15702) + _15730;
                float _15478 = ((_15646 - _15702) - _15758) + _15814;
                float _15485 = (_15467 - _15758) + _15786;
                float _15501 = (((((((_15645 * (-1.525902189314365386962890625e-05)) + _15674) + _15702) - _15730) + _15758) - _15786) - _15814) + (float((_15834 ^ (_15834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15505 = _15426.x;
                float _15510 = _15426.y;
                float _15515 = _15426.z;
                float _15521 = _15471 * _15505;
                float _15529 = _15478 * _15510;
                float _15537 = _15485 * _15515;
                float _15548 = (_15501 * _15505) * _15510;
                float _15552 = ((((((_15646 + (_15458 * _15505)) + (_15461 * _15510)) + (_15464 * _15515)) + (_15521 * _15510)) + (_15529 * _15515)) + (_15537 * _15505)) + (_15548 * _15515);
                float _15309 = 1.0 - _15552;
                float3 _15321 = (_15304 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _15875 = floor(_15321);
                float3 _15878 = _15321 - _15875;
                float3 _15886 = (_15878 * _15878) * (float3(3.0) - (_15878 * 2.0));
                uint3 _16085 = uint3(int3(_15875));
                uint _16098 = (((_16085.x * 1597334677u) ^ (_16085.y * 3812015801u)) ^ (_16085.z * 2798796415u)) * 1597334677u;
                float _16105 = float((_16098 ^ (_16098 >> uint(16))) & 65535u);
                float _16106 = _16105 * 1.525902189314365386962890625e-05;
                uint3 _16113 = uint3(int3(_15875 + float3(1.0, 0.0, 0.0)));
                uint _16126 = (((_16113.x * 1597334677u) ^ (_16113.y * 3812015801u)) ^ (_16113.z * 2798796415u)) * 1597334677u;
                float _16134 = float((_16126 ^ (_16126 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16141 = uint3(int3(_15875 + float3(0.0, 1.0, 0.0)));
                uint _16154 = (((_16141.x * 1597334677u) ^ (_16141.y * 3812015801u)) ^ (_16141.z * 2798796415u)) * 1597334677u;
                float _16162 = float((_16154 ^ (_16154 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16169 = uint3(int3(_15875 + float3(1.0, 1.0, 0.0)));
                uint _16182 = (((_16169.x * 1597334677u) ^ (_16169.y * 3812015801u)) ^ (_16169.z * 2798796415u)) * 1597334677u;
                float _16190 = float((_16182 ^ (_16182 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16197 = uint3(int3(_15875 + float3(0.0, 0.0, 1.0)));
                uint _16210 = (((_16197.x * 1597334677u) ^ (_16197.y * 3812015801u)) ^ (_16197.z * 2798796415u)) * 1597334677u;
                float _16218 = float((_16210 ^ (_16210 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16225 = uint3(int3(_15875 + float3(1.0, 0.0, 1.0)));
                uint _16238 = (((_16225.x * 1597334677u) ^ (_16225.y * 3812015801u)) ^ (_16225.z * 2798796415u)) * 1597334677u;
                float _16246 = float((_16238 ^ (_16238 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16253 = uint3(int3(_15875 + float3(0.0, 1.0, 1.0)));
                uint _16266 = (((_16253.x * 1597334677u) ^ (_16253.y * 3812015801u)) ^ (_16253.z * 2798796415u)) * 1597334677u;
                float _16274 = float((_16266 ^ (_16266 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16281 = uint3(int3(_15875 + float3(1.0)));
                uint _16294 = (((_16281.x * 1597334677u) ^ (_16281.y * 3812015801u)) ^ (_16281.z * 2798796415u)) * 1597334677u;
                float _15927 = _16106 - _16134;
                float _15931 = (_15927 - _16162) + _16190;
                float _15938 = ((_16106 - _16162) - _16218) + _16274;
                float _15945 = (_15927 - _16218) + _16246;
                float _15961 = (((((((_16105 * (-1.525902189314365386962890625e-05)) + _16134) + _16162) - _16190) + _16218) - _16246) - _16274) + (float((_16294 ^ (_16294 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15965 = _15886.x;
                float _15970 = _15886.y;
                float _15975 = _15886.z;
                float3 _15338 = ((float4(_15552, ((_15418 * 6.0) * (float3(1.0) - _15418)) * float3(((_15458 + (_15471 * _15510)) + _15537) + ((_15501 * _15510) * _15515), ((_15461 + (_15478 * _15515)) + _15521) + ((_15501 * _15515) * _15505), ((_15464 + (_15485 * _15505)) + _15529) + _15548)).yzw * (((4.0 * _15309) * _15309) * _15309)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_25935, ((_15878 * 6.0) * (float3(1.0) - _15878)) * float3((((_16134 - _16106) + (_15931 * _15970)) + (_15945 * _15975)) + ((_15961 * _15970) * _15975), (((_16162 - _16106) + (_15938 * _15975)) + (_15931 * _15965)) + ((_15961 * _15975) * _15965), (((_16218 - _16106) + (_15945 * _15965)) + (_15938 * _15970)) + ((_15961 * _15965) * _15970))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _15293 * 2.900000095367431640625)))) * ((0.25 * _3187._m3.x) * _15296);
                float3 _15346 = dfdx(in.m_2943);
                float3 _15348 = dfdy(in.m_2943);
                float3 _15351 = cross(_15348, _24366);
                float _15357 = dot(_15346, _15351);
                float _15359 = abs(_15357);
                if (_15359 < 9.9999996826552253889678874634872e-21)
                {
                    _24437 = _24366;
                    break;
                }
                _24437 = fast::normalize((_24366 * _15359) - (((_15351 * dot(_15338, _15284)) + (cross(_24366, _15346) * dot(_15338, _15286))) * sign(_15357)));
                break;
            } while(false);
            float _14884 = fast::max(dot(_24437, _5796), 9.9999997473787516355514526367188e-05);
            float3 _14892 = mix(float3(0.0280000008642673492431640625), _24348, float3(_24436));
            float3 _14898 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3187._m0.w, float3(0.0), float3(1.0));
            bool _14901 = _3187._m0.w > 0.0;
            bool _14907;
            if (_14901)
            {
                _14907 = _3187._m1.x > 0.0;
            }
            else
            {
                _14907 = _14901;
            }
            bool _14914 = _14907 && (isunordered(_3187._m1.w, 0.5) || _3187._m1.w <= 0.5);
            float _24438;
            if (_14907)
            {
                _24438 = _3187._m1.y;
            }
            else
            {
                _24438 = 0.0;
            }
            bool _14924 = _24438 > 0.0;
            float _24439;
            if (_14914 || _14924)
            {
                _24439 = fast::clamp(length(fwidth(_5807)) / fast::max(length(fwidth(in.m_2943)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _24439 = 0.0;
            }
            float _14938 = fast::max(_24439, 2.0);
            spvUnsafeArray<float3, 2> _3439;
            spvUnsafeArray<float3, 2> _3446;
            spvUnsafeArray<float3, 2> _3452;
            spvUnsafeArray<float3, 2> _3459;
            if (_14914)
            {
                float3 _16315 = (_3187._m0.xyz * (_3187._m1.x * 0.5)) * _24439;
                for (int _24440 = 0; _24440 < 2; )
                {
                    float3 _16325 = _16315 * ((_24440 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _16328 = _16325 * 1.35562622547149658203125;
                    _3439[_24440] = cos(_16328);
                    _3446[_24440] = sin(_16328);
                    float3 _16338 = _16325 * 2.8569700717926025390625;
                    _3452[_24440] = cos(_16338);
                    _3459[_24440] = sin(_16338);
                    _24440++;
                    continue;
                }
            }
            float3 _24446;
            if (_14914)
            {
                _24446 = fast::normalize(mix(_24437, _5807, float3(_14898.x)));
            }
            else
            {
                _24446 = _24437;
            }
            float3 _24448;
            if (_14914)
            {
                _24448 = fast::normalize(mix(_24437, _5807, float3(_14898.y * 0.60000002384185791015625)));
            }
            else
            {
                _24448 = _24437;
            }
            float3 _24450;
            if (_14914)
            {
                _24450 = fast::normalize(mix(_24437, _5807, float3(_14898.z * 0.4000000059604644775390625)));
            }
            else
            {
                _24450 = _24437;
            }
            float _14991 = dot(_24448, _5789);
            float3 _14995 = float3(dot(_24446, _5789), _14991, dot(_24450, _5789));
            float3 _24453;
            if (_14914)
            {
                float3 _16360 = fast::clamp(_14995, float3(-1.0), float3(1.0));
                float3 _16367 = sqrt(fast::max(float3(1.0) - (_16360 * _16360), float3(0.0)));
                float3 _24452;
                _24452 = float3(0.0);
                for (int _24451 = 0; _24451 < 2; )
                {
                    _24452 += ((((fast::max(_16360, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_16360 * _3439[_24451]) - (_16367 * _3446[_24451]), float3(0.0)) + fast::max((_16360 * _3439[_24451]) + (_16367 * _3446[_24451]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_16360 * _3452[_24451]) - (_16367 * _3459[_24451]), float3(0.0)) + fast::max((_16360 * _3452[_24451]) + (_16367 * _3459[_24451]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24451 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _24451++;
                    continue;
                }
                _24453 = mix(fast::max(_14995, float3(0.0)), _24452, _14898);
            }
            else
            {
                _24453 = float3(fast::max(_14991, 0.0));
            }
            float3 _15012 = (_24453 * _5851) * _24419;
            float3 _24460;
            do
            {
                float _16481 = fast::clamp(dot(_24437, _5789), 0.0, 1.0);
                if (_16481 <= 0.0)
                {
                    _24460 = float3(0.0);
                    break;
                }
                float _16489 = fast::clamp(dot(_24437, _5801), 0.0, 1.0);
                float _16500 = fast::clamp(_24435 * _3187._m2.x, 0.04500000178813934326171875, 1.0);
                float _16503 = _16500 * _16500;
                float _16563 = _16503 * _16503;
                float _16566 = _16489 * _16489;
                float _16570 = (_16566 * (_16563 - 1.0)) + 1.0;
                float _16588 = _14884 * _14884;
                float _16590 = 1.0 - _16563;
                float _16599 = _16481 * _16481;
                float _16511 = (_16563 / ((3.1415927410125732421875 * _16570) * _16570)) * (0.5 / fast::max((_16481 * sqrt((_16588 * _16590) + _16563)) + (_14884 * sqrt((_16599 * _16590) + _16563)), 9.9999997473787516355514526367188e-06));
                float _24459;
                if (_3187._m2.w > 0.5)
                {
                    float _16520 = fast::clamp(_24435 * _3187._m2.y, 0.04500000178813934326171875, 1.0);
                    float _16523 = _16520 * _16520;
                    float _16618 = _16523 * _16523;
                    float _16625 = (_16566 * (_16618 - 1.0)) + 1.0;
                    float _16645 = 1.0 - _16618;
                    _24459 = mix(_16511, (_16618 / ((3.1415927410125732421875 * _16625) * _16625)) * (0.5 / fast::max((_16481 * sqrt((_16588 * _16645) + _16618)) + (_14884 * sqrt((_16599 * _16645) + _16618)), 9.9999997473787516355514526367188e-06)), _3187._m2.z);
                }
                else
                {
                    _24459 = _16511;
                }
                _24460 = (_14892 + ((float3(1.0) - _14892) * powr(1.0 - fast::clamp(dot(_5796, _5801), 0.0, 1.0), 5.0))) * ((_24459 * 3.1415927410125732421875) * _16481);
                break;
            } while(false);
            float3 _15025 = (_24460 * _5851) * _24419;
            bool _15036;
            if (_14924)
            {
                _15036 = dot(_5807, _5789) < 0.100000001490116119384765625;
            }
            else
            {
                _15036 = _14924;
            }
            bool _15042;
            if (_15036)
            {
                _15042 = _367._m4.w > 0.0;
            }
            else
            {
                _15042 = _15036;
            }
            float3 _24643;
            if (_15042)
            {
                float3 _24541;
                if (_5812)
                {
                    float3 _24540;
                    do
                    {
                        int _16694 = int(_367._m21.x);
                        if ((_367._m5.w < 0.5) || (_16694 == 0))
                        {
                            float _16802 = (1200.0 / _14938) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _16809 = (-_16802) * _16802;
                            _24540 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16809 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16809 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16809 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16809 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16809 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16809 * 0.13495276868343353271484375));
                            break;
                        }
                        float _16713 = dot(_367._m20.xyz, in.m_2943) + _367._m20.w;
                        int _24465;
                        _24465 = 0;
                        for (;;)
                        {
                            bool _16719 = _24465 < (_16694 - 1);
                            bool _16727;
                            if (_16719)
                            {
                                _16727 = _16713 > _367._m16[_24465];
                            }
                            else
                            {
                                _16727 = _16719;
                            }
                            if (_16727)
                            {
                                _24465++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_16713 > _367._m16[_24465])
                        {
                            float _16847 = (1200.0 / _14938) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _16854 = (-_16847) * _16847;
                            _24540 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16854 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16854 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16854 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16854 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16854 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16854 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _16899;
                        float3 _16751 = in.m_2943 - (_5807 * fast::max(_367._m18[_24465] * 2.0, 0.0040000001899898052215576171875));
                        float _24484;
                        do
                        {
                            _16899 = _367._m14[_24465];
                            float4 _16905 = _16899 * float4(_16751 + (_5789 * 0.0199999995529651641845703125), 1.0);
                            float _16908 = _16905.x;
                            bool _16909 = _16908 < 0.0;
                            bool _16916;
                            if (!_16909)
                            {
                                _16916 = _16908 > 1.0;
                            }
                            else
                            {
                                _16916 = _16909;
                            }
                            bool _16923;
                            if (!_16916)
                            {
                                _16923 = _16905.y < 0.0;
                            }
                            else
                            {
                                _16923 = _16916;
                            }
                            bool _16930;
                            if (!_16923)
                            {
                                _16930 = _16905.y > 1.0;
                            }
                            else
                            {
                                _16930 = _16923;
                            }
                            if (_16930)
                            {
                                _24484 = 1.0;
                                break;
                            }
                            float _16967;
                            float2 _16943 = float2(float(_24465 & 1), float(_24465 >> 1)) * _367._m23.xy;
                            float _16946 = fast::min(_16905.z, 1.0);
                            float _24467;
                            do
                            {
                                _16967 = _367._m25.z;
                                if (_16967 <= 0.0)
                                {
                                    _24467 = _367._m22.z;
                                    break;
                                }
                                _24467 = fast::max(_367._m25.w * (length(float3(_16899[0].x, _16899[1].x, _16899[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _17017 = _16943 + (_16905.xy * _367._m23.xy);
                            float2 _17030 = _367._m22.xy * 0.5;
                            float4 _17043 = float4(_16943 + _17030, (_16943 + _367._m23.xy) - _17030);
                            float _24482;
                            do
                            {
                                int _17060 = int(_16967);
                                if (_17060 > 0)
                                {
                                    float2 _17094 = _367._m22.xy * _24467;
                                    float _17096 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _17104 = 1.0 / float(_17060);
                                    float _24480;
                                    float _24481;
                                    float2 _24483;
                                    _24483 = float2(cos(_17096), sin(_17096));
                                    _24481 = 0.0;
                                    _24480 = 0.0;
                                    for (int _24479 = 0; _24479 < _17060; )
                                    {
                                        float _17115 = (float(_24479) + 0.5) * _17104;
                                        float2 _17119 = _24483 * sqrt(_17115);
                                        float _17122 = 1.0 - (0.5 * _17115);
                                        _24483 = float2((_24483.x * (-0.7373688220977783203125)) - (_24483.y * 0.675490319728851318359375), (_24483.x * 0.675490319728851318359375) + (_24483.y * (-0.7373688220977783203125)));
                                        _24481 += _17122;
                                        _24480 += (_17122 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17017 + (_17119 * _17094), _17043.xy, _17043.zw), _16946).xy, _16946));
                                        _24479++;
                                        continue;
                                    }
                                    _24482 = _24480 / _24481;
                                    break;
                                }
                                float _24478;
                                do
                                {
                                    int _17208 = int(_367._m22.z);
                                    if (_17208 <= 0)
                                    {
                                        _24478 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17017, _17043.xy, _17043.zw), _16946).xy, _16946);
                                        break;
                                    }
                                    float2 _17231 = (_17017 / _367._m22.xy) + float2(0.5);
                                    float2 _17232 = floor(_17231);
                                    float2 _17237 = _17231 - _17232;
                                    float2 _17240 = _17232 - float2(0.5);
                                    bool _17244 = _17208 == 1;
                                    spvUnsafeArray<float2, 3> _17192;
                                    spvUnsafeArray<float2, 3> _17193;
                                    if (_17244)
                                    {
                                        float2 _17247 = _17237 * 2.0;
                                        _17192[0] = float2(3.0) - _17247;
                                        _17192[1] = float2(1.0) + _17247;
                                        _17193[0] = ((float2(2.0) - _17237) / _17192[0]) - float2(1.0);
                                        _17193[1] = (_17237 / _17192[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _17274 = _17237 * 3.0;
                                        _17192[0] = float2(4.0) - _17274;
                                        _17192[1] = float2(7.0);
                                        _17192[2] = float2(1.0) + _17274;
                                        _17193[0] = ((float2(3.0) - (_17237 * 2.0)) / _17192[0]) - float2(2.0);
                                        _17193[1] = (float2(3.0) + _17237) / _17192[1];
                                        _17193[2] = (_17237 / _17192[2]) + float2(2.0);
                                    }
                                    int _25959 = _17244 ? 2 : 3;
                                    int _24468;
                                    float _24471;
                                    _24471 = 0.0;
                                    _24468 = 0;
                                    float _24477;
                                    for (; _24468 < _25959; _24471 = _24477, _24468++)
                                    {
                                        _24477 = _24471;
                                        for (int _24474 = 0; _24474 < _25959; )
                                        {
                                            _24477 += ((_17192[_24474].x * _17192[_24468].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17240 + float2(_17193[_24474].x, _17193[_24468].y)), _17043.xy, _17043.zw), _16946).xy, _16946));
                                            _24474++;
                                            continue;
                                        }
                                    }
                                    _24478 = _24471 * (_17244 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24482 = _24478;
                                break;
                            } while(false);
                            _24484 = _24482;
                            break;
                        } while(false);
                        if (_24484 <= 0.0)
                        {
                            _24540 = float3(0.0);
                            break;
                        }
                        float3 _24486;
                        float3 _24487;
                        _24487 = float3(1.0);
                        _24486 = float3(0.0);
                        float3 _16785;
                        float3 _17412;
                        spvUnsafeArray<float2, 3> _17721;
                        spvUnsafeArray<float2, 3> _17722;
                        for (int _24485 = 0; _24485 < 4; _24487 = _17412, _24486 = _16785, _24485++)
                        {
                            float _17376 = (_3292[_24485] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _17383 = (-_17376) * _17376;
                            _17412 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17383 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17383 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17383 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17383 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17383 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17383 * 0.13495276868343353271484375));
                            float _24517;
                            do
                            {
                                float4 _17434 = _16899 * float4(_16751 + (_5789 * _3292[_24485]), 1.0);
                                float _17437 = _17434.x;
                                bool _17438 = _17437 < 0.0;
                                bool _17445;
                                if (!_17438)
                                {
                                    _17445 = _17437 > 1.0;
                                }
                                else
                                {
                                    _17445 = _17438;
                                }
                                bool _17452;
                                if (!_17445)
                                {
                                    _17452 = _17434.y < 0.0;
                                }
                                else
                                {
                                    _17452 = _17445;
                                }
                                bool _17459;
                                if (!_17452)
                                {
                                    _17459 = _17434.y > 1.0;
                                }
                                else
                                {
                                    _17459 = _17452;
                                }
                                if (_17459)
                                {
                                    _24517 = 1.0;
                                    break;
                                }
                                float _17496;
                                float2 _17472 = float2(float(_24465 & 1), float(_24465 >> 1)) * _367._m23.xy;
                                float _17475 = fast::min(_17434.z, 1.0);
                                float _24500;
                                do
                                {
                                    _17496 = _367._m25.z;
                                    if (_17496 <= 0.0)
                                    {
                                        _24500 = _367._m22.z;
                                        break;
                                    }
                                    _24500 = fast::max(_367._m25.w * (length(float3(_16899[0].x, _16899[1].x, _16899[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _17546 = _17472 + (_17434.xy * _367._m23.xy);
                                float2 _17559 = _367._m22.xy * 0.5;
                                float4 _17572 = float4(_17472 + _17559, (_17472 + _367._m23.xy) - _17559);
                                float _24515;
                                do
                                {
                                    int _17589 = int(_17496);
                                    if (_17589 > 0)
                                    {
                                        float2 _17623 = _367._m22.xy * _24500;
                                        float _17625 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _17633 = 1.0 / float(_17589);
                                        float _24513;
                                        float _24514;
                                        float2 _24516;
                                        _24516 = float2(cos(_17625), sin(_17625));
                                        _24514 = 0.0;
                                        _24513 = 0.0;
                                        for (int _24512 = 0; _24512 < _17589; )
                                        {
                                            float _17644 = (float(_24512) + 0.5) * _17633;
                                            float _17651 = 1.0 - (0.5 * _17644);
                                            float2 _17661 = fast::clamp(_17546 + ((_24516 * sqrt(_17644)) * _17623), _17572.xy, _17572.zw);
                                            _24516 = float2((_24516.x * (-0.7373688220977783203125)) - (_24516.y * 0.675490319728851318359375), (_24516.x * 0.675490319728851318359375) + (_24516.y * (-0.7373688220977783203125)));
                                            _24514 += _17651;
                                            _24513 += (_17651 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_17661, _17475).xy, _17475));
                                            _24512++;
                                            continue;
                                        }
                                        _24515 = _24513 / _24514;
                                        break;
                                    }
                                    float _24511;
                                    do
                                    {
                                        int _17737 = int(_367._m22.z);
                                        if (_17737 <= 0)
                                        {
                                            _24511 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17546, _17572.xy, _17572.zw), _17475).xy, _17475);
                                            break;
                                        }
                                        float2 _17760 = (_17546 / _367._m22.xy) + float2(0.5);
                                        float2 _17761 = floor(_17760);
                                        float2 _17766 = _17760 - _17761;
                                        float2 _17769 = _17761 - float2(0.5);
                                        bool _17773 = _17737 == 1;
                                        if (_17773)
                                        {
                                            float2 _17776 = _17766 * 2.0;
                                            _17721[0] = float2(3.0) - _17776;
                                            _17721[1] = float2(1.0) + _17776;
                                            _17722[0] = ((float2(2.0) - _17766) / _17721[0]) - float2(1.0);
                                            _17722[1] = (_17766 / _17721[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17803 = _17766 * 3.0;
                                            _17721[0] = float2(4.0) - _17803;
                                            _17721[1] = float2(7.0);
                                            _17721[2] = float2(1.0) + _17803;
                                            _17722[0] = ((float2(3.0) - (_17766 * 2.0)) / _17721[0]) - float2(2.0);
                                            _17722[1] = (float2(3.0) + _17766) / _17721[1];
                                            _17722[2] = (_17766 / _17721[2]) + float2(2.0);
                                        }
                                        int _25961 = _17773 ? 2 : 3;
                                        int _24501;
                                        float _24504;
                                        _24504 = 0.0;
                                        _24501 = 0;
                                        float _24510;
                                        for (; _24501 < _25961; _24504 = _24510, _24501++)
                                        {
                                            _24510 = _24504;
                                            for (int _24507 = 0; _24507 < _25961; )
                                            {
                                                _24510 += ((_17721[_24507].x * _17721[_24501].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17769 + float2(_17722[_24507].x, _17722[_24501].y)), _17572.xy, _17572.zw), _17475).xy, _17475));
                                                _24507++;
                                                continue;
                                            }
                                        }
                                        _24511 = _24504 * (_17773 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24515 = _24511;
                                    break;
                                } while(false);
                                _24517 = _24515;
                                break;
                            } while(false);
                            _16785 = _24486 + ((_24487 - _17412) * _24517);
                        }
                        _24540 = _24486;
                        break;
                    } while(false);
                    _24541 = _24540;
                }
                else
                {
                    float _17905 = (1200.0 / _14938) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                    float _17912 = (-_17905) * _17905;
                    _24541 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17912 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17912 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17912 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17912 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17912 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17912 * 0.13495276868343353271484375));
                }
                float _15059 = dot(_5807, _5789);
                _24643 = _15012 + ((_24541 * _5851) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15059) * fast::clamp(0.300000011920928955078125 - _15059, 0.0, 1.0)) * _24438) * 2.0));
            }
            else
            {
                _24643 = _15012;
            }
            float3 _24642;
            float3 _24654;
            if (_367._m13.w > 0.5)
            {
                float2 _17977 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _18005 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2943) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _17977.y) * _367._m13.x) + _17977.x);
                uint _18007 = _18005 >> uint(2);
                uint _18009 = _18005 & 3u;
                uint _18013 = _3072._m0[_18007][_18009] & 65535u;
                uint _18015 = _3072._m0[_18007][_18009] >> uint(16);
                float3 _24644;
                float3 _24685;
                _24685 = _15025;
                _24644 = _24643;
                float3 _15145;
                spvUnsafeArray<float2, 3> _18579;
                spvUnsafeArray<float2, 3> _18580;
                spvUnsafeArray<float2, 3> _18942;
                spvUnsafeArray<float2, 3> _18943;
                spvUnsafeArray<float2, 3> _20046;
                spvUnsafeArray<float2, 3> _20047;
                spvUnsafeArray<float2, 3> _20409;
                spvUnsafeArray<float2, 3> _20410;
                spvUnsafeArray<float2, 3> _21109;
                spvUnsafeArray<float2, 3> _21110;
                spvUnsafeArray<float2, 3> _21472;
                spvUnsafeArray<float2, 3> _21473;
                float3 _25757;
                for (uint _24573 = _18013; _24573 < (_18013 + _18015); _24685 = _15145, _24644 = _25757, _24573++)
                {
                    uint _18021 = _24573 / 3u;
                    uint _18034 = (_3093._m0[_18021 >> uint(2)][_18021 & 3u] >> ((_24573 - (_18021 * 3u)) * 10u)) & 1023u;
                    float3 _18051 = _2936._m0[_18034].xyz - in.m_2943;
                    float _18054 = dot(_18051, _18051);
                    float _18058 = _18054 * _2936._m0[_18034].w;
                    float _18063 = fast::clamp(1.0 - (_18058 * _18058), 0.0, 1.0);
                    float3 _18068 = _18051 * rsqrt(fast::max(_18054, 9.9999999392252902907785028219223e-09));
                    float _18086 = fast::clamp((dot(-_18068, _2978._m0[_18034].xyz) * _2970._m0[_18034].w) + _2978._m0[_18034].w, 0.0, 1.0);
                    float3 _18099 = _2970._m0[_18034].xyz * ((((_18063 * _18063) * _18086) * _18086) / fast::max(_18054, 9.9999997473787516355514526367188e-05));
                    float _24723;
                    if (_5812)
                    {
                        float _24722;
                        do
                        {
                            uint _18137 = uint(_367._m21.z);
                            if (_18034 < _18137)
                            {
                                float _18159 = _367._m26[_18034].z * fast::max((_367._m15[_18034] * float4(in.m_2943, 1.0)).w, 0.0);
                                float4 _18183 = _367._m15[_18034] * float4((in.m_2943 + (_5807 * (_18159 * _367._m25.x))) + (_18068 * (_18159 * _367._m25.y)), 1.0);
                                float _18185 = _18183.w;
                                if (_18185 <= 0.0)
                                {
                                    _24722 = 1.0;
                                    break;
                                }
                                float3 _18194 = _18183.xyz / float3(_18185);
                                float _18196 = _18194.x;
                                bool _18197 = _18196 < 0.0;
                                bool _18204;
                                if (!_18197)
                                {
                                    _18204 = _18196 > 1.0;
                                }
                                else
                                {
                                    _18204 = _18197;
                                }
                                bool _18211;
                                if (!_18204)
                                {
                                    _18211 = _18194.y < 0.0;
                                }
                                else
                                {
                                    _18211 = _18204;
                                }
                                bool _18218;
                                if (!_18211)
                                {
                                    _18218 = _18194.y > 1.0;
                                }
                                else
                                {
                                    _18218 = _18211;
                                }
                                bool _18225;
                                if (!_18218)
                                {
                                    _18225 = _18194.z > 1.0;
                                }
                                else
                                {
                                    _18225 = _18218;
                                }
                                if (_18225)
                                {
                                    _24722 = 1.0;
                                    break;
                                }
                                float _18231 = _18194.z;
                                float2 _18404 = _367._m26[_18034].xy + (_18194.xy * _367._m23.zw);
                                float2 _18417 = _367._m22.xy * 0.5;
                                float4 _18430 = float4(_367._m26[_18034].xy + _18417, (_367._m26[_18034].xy + _367._m23.zw) - _18417);
                                float _24720;
                                do
                                {
                                    int _18447 = int(_367._m25.z);
                                    if (_18447 > 0)
                                    {
                                        float2 _18481 = _367._m22.xy * _367._m25.w;
                                        float _18483 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18491 = 1.0 / float(_18447);
                                        float _24718;
                                        float _24719;
                                        float2 _24721;
                                        _24721 = float2(cos(_18483), sin(_18483));
                                        _24719 = 0.0;
                                        _24718 = 0.0;
                                        for (int _24717 = 0; _24717 < _18447; )
                                        {
                                            float _18502 = (float(_24717) + 0.5) * _18491;
                                            float2 _18506 = _24721 * sqrt(_18502);
                                            float _18509 = 1.0 - (0.5 * _18502);
                                            _24721 = float2((_24721.x * (-0.7373688220977783203125)) - (_24721.y * 0.675490319728851318359375), (_24721.x * 0.675490319728851318359375) + (_24721.y * (-0.7373688220977783203125)));
                                            _24719 += _18509;
                                            _24718 += (_18509 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18404 + (_18506 * _18481), _18430.xy, _18430.zw), _18231).xy, _18231));
                                            _24717++;
                                            continue;
                                        }
                                        _24720 = _24718 / _24719;
                                        break;
                                    }
                                    float _24716;
                                    do
                                    {
                                        int _18595 = int(_367._m22.z);
                                        if (_18595 <= 0)
                                        {
                                            float2 _18605 = fast::clamp(_18404, _18430.xy, _18430.zw);
                                            _24716 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_18605, _18231).xy, _18231);
                                            break;
                                        }
                                        float2 _18618 = (_18404 / _367._m22.xy) + float2(0.5);
                                        float2 _18619 = floor(_18618);
                                        float2 _18624 = _18618 - _18619;
                                        float2 _18627 = _18619 - float2(0.5);
                                        bool _18631 = _18595 == 1;
                                        if (_18631)
                                        {
                                            float2 _18634 = _18624 * 2.0;
                                            _18579[0] = float2(3.0) - _18634;
                                            _18579[1] = float2(1.0) + _18634;
                                            _18580[0] = ((float2(2.0) - _18624) / _18579[0]) - float2(1.0);
                                            _18580[1] = (_18624 / _18579[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18661 = _18624 * 3.0;
                                            _18579[0] = float2(4.0) - _18661;
                                            _18579[1] = float2(7.0);
                                            _18579[2] = float2(1.0) + _18661;
                                            _18580[0] = ((float2(3.0) - (_18624 * 2.0)) / _18579[0]) - float2(2.0);
                                            _18580[1] = (float2(3.0) + _18624) / _18579[1];
                                            _18580[2] = (_18624 / _18579[2]) + float2(2.0);
                                        }
                                        int _25963 = _18631 ? 2 : 3;
                                        int _24706;
                                        float _24709;
                                        _24709 = 0.0;
                                        _24706 = 0;
                                        float _24715;
                                        for (; _24706 < _25963; _24709 = _24715, _24706++)
                                        {
                                            _24715 = _24709;
                                            for (int _24712 = 0; _24712 < _25963; )
                                            {
                                                _24715 += ((_18579[_24712].x * _18579[_24706].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_18627 + float2(_18580[_24712].x, _18580[_24706].y)), _18430.xy, _18430.zw), _18231).xy, _18231));
                                                _24712++;
                                                continue;
                                            }
                                        }
                                        _24716 = _24709 * (_18631 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24720 = _24716;
                                    break;
                                } while(false);
                                _24722 = _24720;
                                break;
                            }
                            uint _18243 = _18034 - _18137;
                            if (_18243 >= uint(_367._m21.w))
                            {
                                _24722 = 1.0;
                                break;
                            }
                            float _18264 = _367._m27[_18243].w * length(in.m_2943 - _367._m27[_18243].xyz);
                            float3 _18282 = ((in.m_2943 + (_5807 * (_18264 * _367._m25.x))) + (_18068 * (_18264 * _367._m25.y))) - _367._m27[_18243].xyz;
                            float3 _18284 = abs(_18282);
                            float _18286 = _18284.x;
                            float _18288 = _18284.y;
                            bool _18289 = _18286 >= _18288;
                            bool _18297;
                            if (_18289)
                            {
                                _18297 = _18286 >= _18284.z;
                            }
                            else
                            {
                                _18297 = _18289;
                            }
                            float _24686;
                            int _24688;
                            if (_18297)
                            {
                                _24688 = (_18282.x > 0.0) ? 0 : 1;
                                _24686 = _18286;
                            }
                            else
                            {
                                float _18309 = _18284.z;
                                bool _18310 = _18288 >= _18309;
                                int _24689;
                                if (_18310)
                                {
                                    _24689 = (_18282.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _24689 = (_18282.z > 0.0) ? 4 : 5;
                                }
                                _24688 = _24689;
                                _24686 = _18310 ? _18288 : _18309;
                            }
                            if (_24686 <= 0.0)
                            {
                                _24722 = 1.0;
                                break;
                            }
                            float2 _18347 = float2(dot(_18282, _1358[_24688]), dot(_18282, _1367[_24688])) / float2(_24686 * _367._m24.z);
                            float _18354 = _367._m28[_18243].z + (_367._m28[_18243].w / _24686);
                            if (_18354 > 1.0)
                            {
                                _24722 = 1.0;
                                break;
                            }
                            float2 _18372 = _367._m28[_18243].xy + (float2(float(spvSMod(_24688, 3)), float(_24688 / 3)) * _367._m24.xy);
                            float2 _18767 = _18372 + (float2(0.5 + (0.5 * _18347.x), 0.5 - (0.5 * _18347.y)) * _367._m24.xy);
                            float2 _18780 = _367._m22.xy * 0.5;
                            float4 _18793 = float4(_18372 + _18780, (_18372 + _367._m24.xy) - _18780);
                            float _24704;
                            do
                            {
                                int _18810 = int(_367._m25.z);
                                if (_18810 > 0)
                                {
                                    float2 _18844 = _367._m22.xy * _367._m25.w;
                                    float _18846 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18854 = 1.0 / float(_18810);
                                    float _24702;
                                    float _24703;
                                    float2 _24705;
                                    _24705 = float2(cos(_18846), sin(_18846));
                                    _24703 = 0.0;
                                    _24702 = 0.0;
                                    for (int _24701 = 0; _24701 < _18810; )
                                    {
                                        float _18865 = (float(_24701) + 0.5) * _18854;
                                        float2 _18869 = _24705 * sqrt(_18865);
                                        float _18872 = 1.0 - (0.5 * _18865);
                                        _24705 = float2((_24705.x * (-0.7373688220977783203125)) - (_24705.y * 0.675490319728851318359375), (_24705.x * 0.675490319728851318359375) + (_24705.y * (-0.7373688220977783203125)));
                                        _24703 += _18872;
                                        _24702 += (_18872 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18767 + (_18869 * _18844), _18793.xy, _18793.zw), _18354).xy, _18354));
                                        _24701++;
                                        continue;
                                    }
                                    _24704 = _24702 / _24703;
                                    break;
                                }
                                float _24700;
                                do
                                {
                                    int _18958 = int(_367._m22.z);
                                    if (_18958 <= 0)
                                    {
                                        _24700 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18767, _18793.xy, _18793.zw), _18354).xy, _18354);
                                        break;
                                    }
                                    float2 _18981 = (_18767 / _367._m22.xy) + float2(0.5);
                                    float2 _18982 = floor(_18981);
                                    float2 _18987 = _18981 - _18982;
                                    float2 _18990 = _18982 - float2(0.5);
                                    bool _18994 = _18958 == 1;
                                    if (_18994)
                                    {
                                        float2 _18997 = _18987 * 2.0;
                                        _18942[0] = float2(3.0) - _18997;
                                        _18942[1] = float2(1.0) + _18997;
                                        _18943[0] = ((float2(2.0) - _18987) / _18942[0]) - float2(1.0);
                                        _18943[1] = (_18987 / _18942[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _19024 = _18987 * 3.0;
                                        _18942[0] = float2(4.0) - _19024;
                                        _18942[1] = float2(7.0);
                                        _18942[2] = float2(1.0) + _19024;
                                        _18943[0] = ((float2(3.0) - (_18987 * 2.0)) / _18942[0]) - float2(2.0);
                                        _18943[1] = (float2(3.0) + _18987) / _18942[1];
                                        _18943[2] = (_18987 / _18942[2]) + float2(2.0);
                                    }
                                    int _25966 = _18994 ? 2 : 3;
                                    int _24690;
                                    float _24693;
                                    _24693 = 0.0;
                                    _24690 = 0;
                                    float _24699;
                                    for (; _24690 < _25966; _24693 = _24699, _24690++)
                                    {
                                        _24699 = _24693;
                                        for (int _24696 = 0; _24696 < _25966; )
                                        {
                                            _24699 += ((_18942[_24696].x * _18942[_24690].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_18990 + float2(_18943[_24696].x, _18943[_24690].y)), _18793.xy, _18793.zw), _18354).xy, _18354));
                                            _24696++;
                                            continue;
                                        }
                                    }
                                    _24700 = _24693 * (_18994 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24704 = _24700;
                                break;
                            } while(false);
                            _24722 = _24704;
                            break;
                        } while(false);
                        _24723 = _24722;
                    }
                    else
                    {
                        _24723 = 1.0;
                    }
                    float _15109 = dot(_24448, _18068);
                    float3 _15113 = float3(dot(_24446, _18068), _15109, dot(_24450, _18068));
                    float3 _24726;
                    if (_14914)
                    {
                        float3 _19128 = fast::clamp(_15113, float3(-1.0), float3(1.0));
                        float3 _19135 = sqrt(fast::max(float3(1.0) - (_19128 * _19128), float3(0.0)));
                        float3 _24725;
                        _24725 = float3(0.0);
                        for (int _24724 = 0; _24724 < 2; )
                        {
                            _24725 += ((((fast::max(_19128, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_19128 * _3439[_24724]) - (_19135 * _3446[_24724]), float3(0.0)) + fast::max((_19128 * _3439[_24724]) + (_19135 * _3446[_24724]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_19128 * _3452[_24724]) - (_19135 * _3459[_24724]), float3(0.0)) + fast::max((_19128 * _3452[_24724]) + (_19135 * _3459[_24724]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24724 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _24724++;
                            continue;
                        }
                        _24726 = mix(fast::max(_15113, float3(0.0)), _24725, _14898);
                    }
                    else
                    {
                        _24726 = float3(fast::max(_15109, 0.0));
                    }
                    float3 _15132 = _24644 + ((_24726 * _18099) * _24723);
                    float3 _24774;
                    do
                    {
                        float3 _19245 = fast::normalize(_18068 + _5796);
                        float _19249 = fast::clamp(dot(_24437, _18068), 0.0, 1.0);
                        if (_19249 <= 0.0)
                        {
                            _24774 = float3(0.0);
                            break;
                        }
                        float _19257 = fast::clamp(dot(_24437, _19245), 0.0, 1.0);
                        float _19268 = fast::clamp(_24435 * _3187._m2.x, 0.04500000178813934326171875, 1.0);
                        float _19271 = _19268 * _19268;
                        float _19331 = _19271 * _19271;
                        float _19334 = _19257 * _19257;
                        float _19338 = (_19334 * (_19331 - 1.0)) + 1.0;
                        float _19356 = _14884 * _14884;
                        float _19358 = 1.0 - _19331;
                        float _19367 = _19249 * _19249;
                        float _19279 = (_19331 / ((3.1415927410125732421875 * _19338) * _19338)) * (0.5 / fast::max((_19249 * sqrt((_19356 * _19358) + _19331)) + (_14884 * sqrt((_19367 * _19358) + _19331)), 9.9999997473787516355514526367188e-06));
                        float _24773;
                        if (_3187._m2.w > 0.5)
                        {
                            float _19288 = fast::clamp(_24435 * _3187._m2.y, 0.04500000178813934326171875, 1.0);
                            float _19291 = _19288 * _19288;
                            float _19386 = _19291 * _19291;
                            float _19393 = (_19334 * (_19386 - 1.0)) + 1.0;
                            float _19413 = 1.0 - _19386;
                            _24773 = mix(_19279, (_19386 / ((3.1415927410125732421875 * _19393) * _19393)) * (0.5 / fast::max((_19249 * sqrt((_19356 * _19413) + _19386)) + (_14884 * sqrt((_19367 * _19413) + _19386)), 9.9999997473787516355514526367188e-06)), _3187._m2.z);
                        }
                        else
                        {
                            _24773 = _19279;
                        }
                        _24774 = (_14892 + ((float3(1.0) - _14892) * powr(1.0 - fast::clamp(dot(_5796, _19245), 0.0, 1.0), 5.0))) * ((_24773 * 3.1415927410125732421875) * _19249);
                        break;
                    } while(false);
                    _15145 = _24685 + ((_24774 * _18099) * _24723);
                    bool _15154;
                    if (_14924)
                    {
                        _15154 = dot(_5807, _18068) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _15154 = _14924;
                    }
                    if (_15154)
                    {
                        float3 _24918;
                        if (_5812)
                        {
                            float3 _24917;
                            do
                            {
                                if (_18034 >= uint(_367._m21.z + _367._m21.w))
                                {
                                    float _19530 = (1200.0 / _14938) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                                    float _19537 = (-_19530) * _19530;
                                    _24917 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_19537 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_19537 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_19537 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_19537 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_19537 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_19537 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _19604;
                                bool _19607;
                                float3 _19475 = in.m_2943 - (_5807 * 0.0040000001899898052215576171875);
                                float3 _19479 = _19475 + (_18068 * 0.0199999995529651641845703125);
                                float _24836;
                                do
                                {
                                    _19604 = uint(_367._m21.z);
                                    _19607 = _18034 < _19604;
                                    if (_19607)
                                    {
                                        float _19626 = _367._m26[_18034].z * fast::max((_367._m15[_18034] * float4(_19479, 1.0)).w, 0.0);
                                        float4 _19650 = _367._m15[_18034] * float4((_19479 + (_5807 * (_19626 * _367._m25.x))) + (_18068 * (_19626 * _367._m25.y)), 1.0);
                                        float _19652 = _19650.w;
                                        if (_19652 <= 0.0)
                                        {
                                            _24836 = 1.0;
                                            break;
                                        }
                                        float3 _19661 = _19650.xyz / float3(_19652);
                                        float _19663 = _19661.x;
                                        bool _19664 = _19663 < 0.0;
                                        bool _19671;
                                        if (!_19664)
                                        {
                                            _19671 = _19663 > 1.0;
                                        }
                                        else
                                        {
                                            _19671 = _19664;
                                        }
                                        bool _19678;
                                        if (!_19671)
                                        {
                                            _19678 = _19661.y < 0.0;
                                        }
                                        else
                                        {
                                            _19678 = _19671;
                                        }
                                        bool _19685;
                                        if (!_19678)
                                        {
                                            _19685 = _19661.y > 1.0;
                                        }
                                        else
                                        {
                                            _19685 = _19678;
                                        }
                                        bool _19692;
                                        if (!_19685)
                                        {
                                            _19692 = _19661.z > 1.0;
                                        }
                                        else
                                        {
                                            _19692 = _19685;
                                        }
                                        if (_19692)
                                        {
                                            _24836 = 1.0;
                                            break;
                                        }
                                        float _19698 = _19661.z;
                                        float2 _19871 = _367._m26[_18034].xy + (_19661.xy * _367._m23.zw);
                                        float2 _19884 = _367._m22.xy * 0.5;
                                        float4 _19897 = float4(_367._m26[_18034].xy + _19884, (_367._m26[_18034].xy + _367._m23.zw) - _19884);
                                        float _24834;
                                        do
                                        {
                                            int _19914 = int(_367._m25.z);
                                            if (_19914 > 0)
                                            {
                                                float2 _19948 = _367._m22.xy * _367._m25.w;
                                                float _19950 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _19958 = 1.0 / float(_19914);
                                                float _24832;
                                                float _24833;
                                                float2 _24835;
                                                _24835 = float2(cos(_19950), sin(_19950));
                                                _24833 = 0.0;
                                                _24832 = 0.0;
                                                for (int _24831 = 0; _24831 < _19914; )
                                                {
                                                    float _19969 = (float(_24831) + 0.5) * _19958;
                                                    float2 _19973 = _24835 * sqrt(_19969);
                                                    float _19976 = 1.0 - (0.5 * _19969);
                                                    _24835 = float2((_24835.x * (-0.7373688220977783203125)) - (_24835.y * 0.675490319728851318359375), (_24835.x * 0.675490319728851318359375) + (_24835.y * (-0.7373688220977783203125)));
                                                    _24833 += _19976;
                                                    _24832 += (_19976 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19871 + (_19973 * _19948), _19897.xy, _19897.zw), _19698).xy, _19698));
                                                    _24831++;
                                                    continue;
                                                }
                                                _24834 = _24832 / _24833;
                                                break;
                                            }
                                            float _24830;
                                            do
                                            {
                                                int _20062 = int(_367._m22.z);
                                                if (_20062 <= 0)
                                                {
                                                    _24830 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19871, _19897.xy, _19897.zw), _19698).xy, _19698);
                                                    break;
                                                }
                                                float2 _20085 = (_19871 / _367._m22.xy) + float2(0.5);
                                                float2 _20086 = floor(_20085);
                                                float2 _20091 = _20085 - _20086;
                                                float2 _20094 = _20086 - float2(0.5);
                                                bool _20098 = _20062 == 1;
                                                if (_20098)
                                                {
                                                    float2 _20101 = _20091 * 2.0;
                                                    _20046[0] = float2(3.0) - _20101;
                                                    _20046[1] = float2(1.0) + _20101;
                                                    _20047[0] = ((float2(2.0) - _20091) / _20046[0]) - float2(1.0);
                                                    _20047[1] = (_20091 / _20046[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _20128 = _20091 * 3.0;
                                                    _20046[0] = float2(4.0) - _20128;
                                                    _20046[1] = float2(7.0);
                                                    _20046[2] = float2(1.0) + _20128;
                                                    _20047[0] = ((float2(3.0) - (_20091 * 2.0)) / _20046[0]) - float2(2.0);
                                                    _20047[1] = (float2(3.0) + _20091) / _20046[1];
                                                    _20047[2] = (_20091 / _20046[2]) + float2(2.0);
                                                }
                                                int _25968 = _20098 ? 2 : 3;
                                                int _24820;
                                                float _24823;
                                                _24823 = 0.0;
                                                _24820 = 0;
                                                float _24829;
                                                for (; _24820 < _25968; _24823 = _24829, _24820++)
                                                {
                                                    _24829 = _24823;
                                                    for (int _24826 = 0; _24826 < _25968; )
                                                    {
                                                        _24829 += ((_20046[_24826].x * _20046[_24820].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20094 + float2(_20047[_24826].x, _20047[_24820].y)), _19897.xy, _19897.zw), _19698).xy, _19698));
                                                        _24826++;
                                                        continue;
                                                    }
                                                }
                                                _24830 = _24823 * (_20098 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24834 = _24830;
                                            break;
                                        } while(false);
                                        _24836 = _24834;
                                        break;
                                    }
                                    uint _19710 = _18034 - _19604;
                                    if (_19710 >= uint(_367._m21.w))
                                    {
                                        _24836 = 1.0;
                                        break;
                                    }
                                    float _19731 = _367._m27[_19710].w * length(_19479 - _367._m27[_19710].xyz);
                                    float3 _19749 = ((_19479 + (_5807 * (_19731 * _367._m25.x))) + (_18068 * (_19731 * _367._m25.y))) - _367._m27[_19710].xyz;
                                    float3 _19751 = abs(_19749);
                                    float _19753 = _19751.x;
                                    float _19755 = _19751.y;
                                    bool _19756 = _19753 >= _19755;
                                    bool _19764;
                                    if (_19756)
                                    {
                                        _19764 = _19753 >= _19751.z;
                                    }
                                    else
                                    {
                                        _19764 = _19756;
                                    }
                                    float _24800;
                                    int _24802;
                                    if (_19764)
                                    {
                                        _24802 = (_19749.x > 0.0) ? 0 : 1;
                                        _24800 = _19753;
                                    }
                                    else
                                    {
                                        float _19776 = _19751.z;
                                        bool _19777 = _19755 >= _19776;
                                        int _24803;
                                        if (_19777)
                                        {
                                            _24803 = (_19749.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _24803 = (_19749.z > 0.0) ? 4 : 5;
                                        }
                                        _24802 = _24803;
                                        _24800 = _19777 ? _19755 : _19776;
                                    }
                                    if (_24800 <= 0.0)
                                    {
                                        _24836 = 1.0;
                                        break;
                                    }
                                    float2 _19814 = float2(dot(_19749, _1358[_24802]), dot(_19749, _1367[_24802])) / float2(_24800 * _367._m24.z);
                                    float _19821 = _367._m28[_19710].z + (_367._m28[_19710].w / _24800);
                                    if (_19821 > 1.0)
                                    {
                                        _24836 = 1.0;
                                        break;
                                    }
                                    float2 _19839 = _367._m28[_19710].xy + (float2(float(spvSMod(_24802, 3)), float(_24802 / 3)) * _367._m24.xy);
                                    float2 _20234 = _19839 + (float2(0.5 + (0.5 * _19814.x), 0.5 - (0.5 * _19814.y)) * _367._m24.xy);
                                    float2 _20247 = _367._m22.xy * 0.5;
                                    float4 _20260 = float4(_19839 + _20247, (_19839 + _367._m24.xy) - _20247);
                                    float _24818;
                                    do
                                    {
                                        int _20277 = int(_367._m25.z);
                                        if (_20277 > 0)
                                        {
                                            float2 _20311 = _367._m22.xy * _367._m25.w;
                                            float _20313 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _20321 = 1.0 / float(_20277);
                                            float _24816;
                                            float _24817;
                                            float2 _24819;
                                            _24819 = float2(cos(_20313), sin(_20313));
                                            _24817 = 0.0;
                                            _24816 = 0.0;
                                            for (int _24815 = 0; _24815 < _20277; )
                                            {
                                                float _20332 = (float(_24815) + 0.5) * _20321;
                                                float2 _20336 = _24819 * sqrt(_20332);
                                                float _20339 = 1.0 - (0.5 * _20332);
                                                _24819 = float2((_24819.x * (-0.7373688220977783203125)) - (_24819.y * 0.675490319728851318359375), (_24819.x * 0.675490319728851318359375) + (_24819.y * (-0.7373688220977783203125)));
                                                _24817 += _20339;
                                                _24816 += (_20339 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20234 + (_20336 * _20311), _20260.xy, _20260.zw), _19821).xy, _19821));
                                                _24815++;
                                                continue;
                                            }
                                            _24818 = _24816 / _24817;
                                            break;
                                        }
                                        float _24814;
                                        do
                                        {
                                            int _20425 = int(_367._m22.z);
                                            if (_20425 <= 0)
                                            {
                                                _24814 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20234, _20260.xy, _20260.zw), _19821).xy, _19821);
                                                break;
                                            }
                                            float2 _20448 = (_20234 / _367._m22.xy) + float2(0.5);
                                            float2 _20449 = floor(_20448);
                                            float2 _20454 = _20448 - _20449;
                                            float2 _20457 = _20449 - float2(0.5);
                                            bool _20461 = _20425 == 1;
                                            if (_20461)
                                            {
                                                float2 _20464 = _20454 * 2.0;
                                                _20409[0] = float2(3.0) - _20464;
                                                _20409[1] = float2(1.0) + _20464;
                                                _20410[0] = ((float2(2.0) - _20454) / _20409[0]) - float2(1.0);
                                                _20410[1] = (_20454 / _20409[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _20491 = _20454 * 3.0;
                                                _20409[0] = float2(4.0) - _20491;
                                                _20409[1] = float2(7.0);
                                                _20409[2] = float2(1.0) + _20491;
                                                _20410[0] = ((float2(3.0) - (_20454 * 2.0)) / _20409[0]) - float2(2.0);
                                                _20410[1] = (float2(3.0) + _20454) / _20409[1];
                                                _20410[2] = (_20454 / _20409[2]) + float2(2.0);
                                            }
                                            int _25971 = _20461 ? 2 : 3;
                                            int _24804;
                                            float _24807;
                                            _24807 = 0.0;
                                            _24804 = 0;
                                            float _24813;
                                            for (; _24804 < _25971; _24807 = _24813, _24804++)
                                            {
                                                _24813 = _24807;
                                                for (int _24810 = 0; _24810 < _25971; )
                                                {
                                                    _24813 += ((_20409[_24810].x * _20409[_24804].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20457 + float2(_20410[_24810].x, _20410[_24804].y)), _20260.xy, _20260.zw), _19821).xy, _19821));
                                                    _24810++;
                                                    continue;
                                                }
                                            }
                                            _24814 = _24807 * (_20461 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _24818 = _24814;
                                        break;
                                    } while(false);
                                    _24836 = _24818;
                                    break;
                                } while(false);
                                if (_24836 <= 0.0)
                                {
                                    _24917 = float3(0.0);
                                    break;
                                }
                                float3 _24838;
                                float3 _24839;
                                _24839 = float3(1.0);
                                _24838 = float3(0.0);
                                float3 _19513;
                                float3 _20629;
                                for (int _24837 = 0; _24837 < 4; _24839 = _20629, _24838 = _19513, _24837++)
                                {
                                    float _20593 = (_3292[_24837] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                                    float _20600 = (-_20593) * _20593;
                                    _20629 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20600 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20600 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20600 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20600 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20600 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20600 * 0.13495276868343353271484375));
                                    float3 _19506 = _19475 + (_18068 * _3292[_24837]);
                                    float _24876;
                                    do
                                    {
                                        if (_19607)
                                        {
                                            float _20689 = _367._m26[_18034].z * fast::max((_367._m15[_18034] * float4(_19506, 1.0)).w, 0.0);
                                            float4 _20713 = _367._m15[_18034] * float4((_19506 + (_5807 * (_20689 * _367._m25.x))) + (_18068 * (_20689 * _367._m25.y)), 1.0);
                                            float _20715 = _20713.w;
                                            if (_20715 <= 0.0)
                                            {
                                                _24876 = 1.0;
                                                break;
                                            }
                                            float3 _20724 = _20713.xyz / float3(_20715);
                                            float _20726 = _20724.x;
                                            bool _20727 = _20726 < 0.0;
                                            bool _20734;
                                            if (!_20727)
                                            {
                                                _20734 = _20726 > 1.0;
                                            }
                                            else
                                            {
                                                _20734 = _20727;
                                            }
                                            bool _20741;
                                            if (!_20734)
                                            {
                                                _20741 = _20724.y < 0.0;
                                            }
                                            else
                                            {
                                                _20741 = _20734;
                                            }
                                            bool _20748;
                                            if (!_20741)
                                            {
                                                _20748 = _20724.y > 1.0;
                                            }
                                            else
                                            {
                                                _20748 = _20741;
                                            }
                                            bool _20755;
                                            if (!_20748)
                                            {
                                                _20755 = _20724.z > 1.0;
                                            }
                                            else
                                            {
                                                _20755 = _20748;
                                            }
                                            if (_20755)
                                            {
                                                _24876 = 1.0;
                                                break;
                                            }
                                            float _20761 = _20724.z;
                                            float2 _20934 = _367._m26[_18034].xy + (_20724.xy * _367._m23.zw);
                                            float2 _20947 = _367._m22.xy * 0.5;
                                            float4 _20960 = float4(_367._m26[_18034].xy + _20947, (_367._m26[_18034].xy + _367._m23.zw) - _20947);
                                            float _24874;
                                            do
                                            {
                                                int _20977 = int(_367._m25.z);
                                                if (_20977 > 0)
                                                {
                                                    float2 _21011 = _367._m22.xy * _367._m25.w;
                                                    float _21013 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _21021 = 1.0 / float(_20977);
                                                    float _24872;
                                                    float _24873;
                                                    float2 _24875;
                                                    _24875 = float2(cos(_21013), sin(_21013));
                                                    _24873 = 0.0;
                                                    _24872 = 0.0;
                                                    for (int _24871 = 0; _24871 < _20977; )
                                                    {
                                                        float _21032 = (float(_24871) + 0.5) * _21021;
                                                        float2 _21036 = _24875 * sqrt(_21032);
                                                        float _21039 = 1.0 - (0.5 * _21032);
                                                        _24875 = float2((_24875.x * (-0.7373688220977783203125)) - (_24875.y * 0.675490319728851318359375), (_24875.x * 0.675490319728851318359375) + (_24875.y * (-0.7373688220977783203125)));
                                                        _24873 += _21039;
                                                        _24872 += (_21039 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20934 + (_21036 * _21011), _20960.xy, _20960.zw), _20761).xy, _20761));
                                                        _24871++;
                                                        continue;
                                                    }
                                                    _24874 = _24872 / _24873;
                                                    break;
                                                }
                                                float _24870;
                                                do
                                                {
                                                    int _21125 = int(_367._m22.z);
                                                    if (_21125 <= 0)
                                                    {
                                                        _24870 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20934, _20960.xy, _20960.zw), _20761).xy, _20761);
                                                        break;
                                                    }
                                                    float2 _21148 = (_20934 / _367._m22.xy) + float2(0.5);
                                                    float2 _21149 = floor(_21148);
                                                    float2 _21154 = _21148 - _21149;
                                                    float2 _21157 = _21149 - float2(0.5);
                                                    bool _21161 = _21125 == 1;
                                                    if (_21161)
                                                    {
                                                        float2 _21164 = _21154 * 2.0;
                                                        _21109[0] = float2(3.0) - _21164;
                                                        _21109[1] = float2(1.0) + _21164;
                                                        _21110[0] = ((float2(2.0) - _21154) / _21109[0]) - float2(1.0);
                                                        _21110[1] = (_21154 / _21109[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _21191 = _21154 * 3.0;
                                                        _21109[0] = float2(4.0) - _21191;
                                                        _21109[1] = float2(7.0);
                                                        _21109[2] = float2(1.0) + _21191;
                                                        _21110[0] = ((float2(3.0) - (_21154 * 2.0)) / _21109[0]) - float2(2.0);
                                                        _21110[1] = (float2(3.0) + _21154) / _21109[1];
                                                        _21110[2] = (_21154 / _21109[2]) + float2(2.0);
                                                    }
                                                    int _25973 = _21161 ? 2 : 3;
                                                    int _24860;
                                                    float _24863;
                                                    _24863 = 0.0;
                                                    _24860 = 0;
                                                    float _24869;
                                                    for (; _24860 < _25973; _24863 = _24869, _24860++)
                                                    {
                                                        _24869 = _24863;
                                                        for (int _24866 = 0; _24866 < _25973; )
                                                        {
                                                            _24869 += ((_21109[_24866].x * _21109[_24860].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21157 + float2(_21110[_24866].x, _21110[_24860].y)), _20960.xy, _20960.zw), _20761).xy, _20761));
                                                            _24866++;
                                                            continue;
                                                        }
                                                    }
                                                    _24870 = _24863 * (_21161 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _24874 = _24870;
                                                break;
                                            } while(false);
                                            _24876 = _24874;
                                            break;
                                        }
                                        uint _20773 = _18034 - _19604;
                                        if (_20773 >= uint(_367._m21.w))
                                        {
                                            _24876 = 1.0;
                                            break;
                                        }
                                        float _20794 = _367._m27[_20773].w * length(_19506 - _367._m27[_20773].xyz);
                                        float3 _20812 = ((_19506 + (_5807 * (_20794 * _367._m25.x))) + (_18068 * (_20794 * _367._m25.y))) - _367._m27[_20773].xyz;
                                        float3 _20814 = abs(_20812);
                                        float _20816 = _20814.x;
                                        float _20818 = _20814.y;
                                        bool _20819 = _20816 >= _20818;
                                        bool _20827;
                                        if (_20819)
                                        {
                                            _20827 = _20816 >= _20814.z;
                                        }
                                        else
                                        {
                                            _20827 = _20819;
                                        }
                                        float _24840;
                                        int _24842;
                                        if (_20827)
                                        {
                                            _24842 = (_20812.x > 0.0) ? 0 : 1;
                                            _24840 = _20816;
                                        }
                                        else
                                        {
                                            float _20839 = _20814.z;
                                            bool _20840 = _20818 >= _20839;
                                            int _24843;
                                            if (_20840)
                                            {
                                                _24843 = (_20812.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _24843 = (_20812.z > 0.0) ? 4 : 5;
                                            }
                                            _24842 = _24843;
                                            _24840 = _20840 ? _20818 : _20839;
                                        }
                                        if (_24840 <= 0.0)
                                        {
                                            _24876 = 1.0;
                                            break;
                                        }
                                        float2 _20877 = float2(dot(_20812, _1358[_24842]), dot(_20812, _1367[_24842])) / float2(_24840 * _367._m24.z);
                                        float _20884 = _367._m28[_20773].z + (_367._m28[_20773].w / _24840);
                                        if (_20884 > 1.0)
                                        {
                                            _24876 = 1.0;
                                            break;
                                        }
                                        float2 _20902 = _367._m28[_20773].xy + (float2(float(spvSMod(_24842, 3)), float(_24842 / 3)) * _367._m24.xy);
                                        float2 _21297 = _20902 + (float2(0.5 + (0.5 * _20877.x), 0.5 - (0.5 * _20877.y)) * _367._m24.xy);
                                        float2 _21310 = _367._m22.xy * 0.5;
                                        float4 _21323 = float4(_20902 + _21310, (_20902 + _367._m24.xy) - _21310);
                                        float _24858;
                                        do
                                        {
                                            int _21340 = int(_367._m25.z);
                                            if (_21340 > 0)
                                            {
                                                float2 _21374 = _367._m22.xy * _367._m25.w;
                                                float _21376 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _21384 = 1.0 / float(_21340);
                                                float _24856;
                                                float _24857;
                                                float2 _24859;
                                                _24859 = float2(cos(_21376), sin(_21376));
                                                _24857 = 0.0;
                                                _24856 = 0.0;
                                                for (int _24855 = 0; _24855 < _21340; )
                                                {
                                                    float _21395 = (float(_24855) + 0.5) * _21384;
                                                    float2 _21399 = _24859 * sqrt(_21395);
                                                    float _21402 = 1.0 - (0.5 * _21395);
                                                    _24859 = float2((_24859.x * (-0.7373688220977783203125)) - (_24859.y * 0.675490319728851318359375), (_24859.x * 0.675490319728851318359375) + (_24859.y * (-0.7373688220977783203125)));
                                                    _24857 += _21402;
                                                    _24856 += (_21402 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21297 + (_21399 * _21374), _21323.xy, _21323.zw), _20884).xy, _20884));
                                                    _24855++;
                                                    continue;
                                                }
                                                _24858 = _24856 / _24857;
                                                break;
                                            }
                                            float _24854;
                                            do
                                            {
                                                int _21488 = int(_367._m22.z);
                                                if (_21488 <= 0)
                                                {
                                                    _24854 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21297, _21323.xy, _21323.zw), _20884).xy, _20884);
                                                    break;
                                                }
                                                float2 _21511 = (_21297 / _367._m22.xy) + float2(0.5);
                                                float2 _21512 = floor(_21511);
                                                float2 _21517 = _21511 - _21512;
                                                float2 _21520 = _21512 - float2(0.5);
                                                bool _21524 = _21488 == 1;
                                                if (_21524)
                                                {
                                                    float2 _21527 = _21517 * 2.0;
                                                    _21472[0] = float2(3.0) - _21527;
                                                    _21472[1] = float2(1.0) + _21527;
                                                    _21473[0] = ((float2(2.0) - _21517) / _21472[0]) - float2(1.0);
                                                    _21473[1] = (_21517 / _21472[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21554 = _21517 * 3.0;
                                                    _21472[0] = float2(4.0) - _21554;
                                                    _21472[1] = float2(7.0);
                                                    _21472[2] = float2(1.0) + _21554;
                                                    _21473[0] = ((float2(3.0) - (_21517 * 2.0)) / _21472[0]) - float2(2.0);
                                                    _21473[1] = (float2(3.0) + _21517) / _21472[1];
                                                    _21473[2] = (_21517 / _21472[2]) + float2(2.0);
                                                }
                                                int _25976 = _21524 ? 2 : 3;
                                                int _24844;
                                                float _24847;
                                                _24847 = 0.0;
                                                _24844 = 0;
                                                float _24853;
                                                for (; _24844 < _25976; _24847 = _24853, _24844++)
                                                {
                                                    _24853 = _24847;
                                                    for (int _24850 = 0; _24850 < _25976; )
                                                    {
                                                        _24853 += ((_21472[_24850].x * _21472[_24844].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21520 + float2(_21473[_24850].x, _21473[_24844].y)), _21323.xy, _21323.zw), _20884).xy, _20884));
                                                        _24850++;
                                                        continue;
                                                    }
                                                }
                                                _24854 = _24847 * (_21524 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24858 = _24854;
                                            break;
                                        } while(false);
                                        _24876 = _24858;
                                        break;
                                    } while(false);
                                    _19513 = _24838 + ((_24839 - _20629) * _24876);
                                }
                                _24917 = _24838;
                                break;
                            } while(false);
                            _24918 = _24917;
                        }
                        else
                        {
                            float _21656 = (1200.0 / _14938) / (0.60000002384185791015625 + (6.0 * _3187._m1.y));
                            float _21663 = (-_21656) * _21656;
                            _24918 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21663 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21663 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21663 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21663 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21663 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21663 * 0.13495276868343353271484375));
                        }
                        float _15172 = dot(_5807, _18068);
                        _25757 = _15132 + ((_24918 * _18099) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15172) * fast::clamp(0.300000011920928955078125 - _15172, 0.0, 1.0)) * _24438) * 2.0));
                    }
                    else
                    {
                        _25757 = _15132;
                    }
                }
                _24654 = _24685;
                _24642 = _24644;
            }
            else
            {
                _24654 = _15025;
                _24642 = _24643;
            }
            float _15199 = fast::clamp(_24435 * mix(_3187._m2.x, _3187._m2.y, _3187._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _15203 = reflect(-_5796, _24437);
            bool _21709 = _367._m29.x > 0.5;
            float3 _24624;
            float3 _24631;
            if (_21709)
            {
                float _21783 = (_367._m29.z * _24437.x) - (_367._m29.w * _24437.z);
                float _21796 = (_367._m29.w * _24437.x) + (_367._m29.z * _24437.z);
                float _21814 = 1.09254801273345947265625 * _21783;
                spvUnsafeArray<float, 9> _22356 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24437.y, 0.48860299587249755859375 * _21796, 0.48860299587249755859375 * _21783, _21814 * _24437.y, (1.09254801273345947265625 * _24437.y) * _21796, 0.3153919875621795654296875 * (((3.0 * _21796) * _21796) - 1.0), _21814 * _21796, 0.546274006366729736328125 * ((_21783 * _21783) - (_24437.y * _24437.y)) });
                spvUnsafeArray<float, 9> _21728 = _22356;
                float3 _24609;
                _24609 = float3(0.0);
                for (int _24608 = 0; _24608 < 9; )
                {
                    _24609 += (_1900.read(uint2((int2(496, 256) + int2(_24608, 0))), 0).xyz * _21728[_24608]);
                    _24608++;
                    continue;
                }
                float _21909 = _15203.x;
                float _21914 = _15203.z;
                float2 _21946 = float2((precise::atan2((_367._m29.z * _21909) - (_367._m29.w * _21914), -((_367._m29.w * _21909) + (_367._m29.z * _21914))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15203.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _21878 = _15199 * 5.0;
                int _21881 = min(int(_21878), 4);
                float2 _21967 = (_21946 * float2(_1962[_21881].zw)) - float2(0.5);
                float2 _21969 = floor(_21967);
                float2 _21972 = _21967 - _21969;
                int _21975 = int(_21969.x);
                int _21978 = int(_21969.y);
                int _24610;
                if (_21975 < 0)
                {
                    _24610 = _21975 + _1962[_21881].z;
                }
                else
                {
                    _24610 = _21975;
                }
                int _24611;
                if (_24610 >= _1962[_21881].z)
                {
                    _24611 = _24610 - _1962[_21881].z;
                }
                else
                {
                    _24611 = _24610;
                }
                int _21998 = _24611 + 1;
                int _25977 = (_21998 == _1962[_21881].z) ? 0 : _21998;
                int _22013 = min((_21978 + 1), (_1962[_21881].w - 1));
                int _22015 = max(_21978, 0);
                float3 _22068 = float3(_21972.x);
                int _21888 = _21881 + 1;
                float2 _22100 = (_21946 * float2(_1962[_21888].zw)) - float2(0.5);
                float2 _22102 = floor(_22100);
                float2 _22105 = _22100 - _22102;
                int _22108 = int(_22102.x);
                int _22111 = int(_22102.y);
                int _24617;
                if (_22108 < 0)
                {
                    _24617 = _22108 + _1962[_21888].z;
                }
                else
                {
                    _24617 = _22108;
                }
                int _24618;
                if (_24617 >= _1962[_21888].z)
                {
                    _24618 = _24617 - _1962[_21888].z;
                }
                else
                {
                    _24618 = _24617;
                }
                int _22131 = _24618 + 1;
                int _25978 = (_22131 == _1962[_21888].z) ? 0 : _22131;
                int _22146 = min((_22111 + 1), (_1962[_21888].w - 1));
                int _22148 = max(_22111, 0);
                float3 _22201 = float3(_22105.x);
                float3 _21903 = mix(mix(mix(_1900.read(uint2((_1962[_21881].xy + int2(_24611, _22015))), 0).xyz, _1900.read(uint2((_1962[_21881].xy + int2(_25977, _22015))), 0).xyz, _22068), mix(_1900.read(uint2((_1962[_21881].xy + int2(_24611, _22013))), 0).xyz, _1900.read(uint2((_1962[_21881].xy + int2(_25977, _22013))), 0).xyz, _22068), float3(_21972.y)), mix(mix(_1900.read(uint2((_1962[_21888].xy + int2(_24618, _22148))), 0).xyz, _1900.read(uint2((_1962[_21888].xy + int2(_25978, _22148))), 0).xyz, _22201), mix(_1900.read(uint2((_1962[_21888].xy + int2(_24618, _22146))), 0).xyz, _1900.read(uint2((_1962[_21888].xy + int2(_25978, _22146))), 0).xyz, _22201), float3(_22105.y)), float3(_21878 - float(_21881))) * _367._m29.y;
                _24631 = _21903;
                _24624 = fast::max(_24609, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _22229 = mix(_367._m9.xyz, _367._m8.xyz, float3((_24437.y * 0.5) + 0.5)) * _367._m8.w;
                _24631 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_15203.y * 0.5) + 0.5)) * _367._m8.w, _22229, float3(_15199));
                _24624 = _22229;
            }
            float2 _24632;
            if (_21709)
            {
                _24632 = _2006.sample(_2008, (((float2(_14884, _15199) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _22290 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _15199) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _22292 = _22290.x;
                _24632 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_22292 * _22292, exp2((-9.27999973297119140625) * _14884)) * _22292) + _22290.y)) + _22290.zw;
            }
            float3 _15220 = (_14892 * _24632.x) + float3(_24632.y);
            float3 _15238 = _24654 + ((_15220 * _24631) * _24434);
            _25306 = _15238;
            _25146 = ((_24348 * (1.0 - _24436)) * ((_24642 * (float3(1.0) - _14892)) + (((float3(1.0) - _15220) * _24624) * _24434))) + _15238;
        }
        _25301 = _25306;
        _25143 = _25146;
    }
    float4 _6167 = _6162.sample(_1902, _5462);
    float _6188 = -length(_5795);
    float _25297;
    if (_367._m9.w != 0.0)
    {
        float _6212 = _367._m9.w * (in.m_2943 - _367._m6.xyz).y;
        float _25294;
        if (abs(_6212) < 9.9999997473787516355514526367188e-05)
        {
            _25294 = 1.0 - (0.5 * _6212);
        }
        else
        {
            _25294 = (1.0 - exp(fast::min(-_6212, 60.0))) / _6212;
        }
        _25297 = 1.0 - exp((_6188 * (_367._m7.w * exp(fast::min((-_367._m9.w) * (_367._m6.y - _367._m6.w), 30.0)))) * _25294);
    }
    else
    {
        _25297 = 1.0 - exp(_6188 * _367._m7.w);
    }
    float3 _6262 = mix(mix(_25143, _24348, float3(_2252._m1.y)) + (((_2252._m5.xyz * _6167.xyz) * (float3(1.0) + in.m_5809.yzw)) * in.m_6077.z), _367._m7.xyz, float3(_25297));
    float3 _25312;
    if (_367._m33.w > 0.5)
    {
        _25312 = _6262 / (float3(1.0) + _6262);
    }
    else
    {
        _25312 = _6262;
    }
    bool _6276 = _3187._m1.w > 0.5;
    bool _6282;
    if (_6276)
    {
        _6282 = _367._m33.w < 0.5;
    }
    else
    {
        _6282 = _6276;
    }
    float _25313;
    if (_6282)
    {
        _25313 = (-1.0) - fast::max(dot(_25301 * (1.0 - _25297), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _25313 = ((in.m_5481.w * _2252._m0.w) * _23291.w) * in.m_5501.w;
    }
    out.m_6299 = float4(_25312, _25313);
    float2 _25543;
    do
    {
        if (in.m_6309.w <= 0.0)
        {
            _25543 = float2(0.0);
            break;
        }
        _25543 = ((in.m_6309.xy / float2(in.m_6309.w)) - (in.m_6308.xy / float2(in.m_6308.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6307 = _25543;
    return out;
}

