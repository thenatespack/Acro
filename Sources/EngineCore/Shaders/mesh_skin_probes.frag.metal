// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c5e6ce3ca77031f1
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

struct _451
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

struct _1756
{
    uint4 _m0[1];
};

struct _3351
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

struct _4034
{
    float4 _m0[1024];
};

struct _4068
{
    float4 _m0[1024];
};

struct _4076
{
    float4 _m0[1024];
};

struct _4169
{
    uint4 _m0[1024];
};

struct _4190
{
    uint4 _m0[1024];
};

struct _4285
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _39605 = {};
constant float2 _39643 = {};
constant float4 _39658 = {};
constant float _43186 = {};

constant spvUnsafeArray<float3, 4> _1118 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1435 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1444 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1830 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3065 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4394 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7468 [[color(0)]];
    float2 m_7476 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4043 [[user(locn0)]];
    float3 m_3423 [[user(locn1)]];
    float2 m_6013 [[user(locn2)]];
    float4 m_6608 [[user(locn3)]];
    float3 m_3456 [[user(locn4)]];
    float4 m_6927 [[user(locn5)]];
    float4 m_7477 [[user(locn6)]];
    float4 m_7478 [[user(locn7)]];
    float4 m_3428 [[user(locn8)]];
    float3 m_3564 [[user(locn11)]];
    float3 m_3566 [[user(locn12)]];
    float3 m_3568 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3351& _3353 [[buffer(2)]], constant _4034& _4036 [[buffer(3)]], constant _4068& _4070 [[buffer(4)]], constant _4076& _4078 [[buffer(5)]], constant _4169& _4171 [[buffer(6)]], constant _4190& _4192 [[buffer(7)]], constant _451& _453 [[buffer(15)]], constant _4285& _4287 [[buffer(16)]], const device _1756& _1758 [[buffer(21)]], texture2d<float> _473 [[texture(0)]], texture2d<float> _6599 [[texture(1)]], texture2d<float> _6993 [[texture(2)]], texture2d<float> _3820 [[texture(3)]], texture2d<float> _6690 [[texture(4)]], texture2d<float> _7297 [[texture(5)]], texture2d<float> _3008 [[texture(6)]], texture2d<float> _3109 [[texture(7)]], sampler _473Smplr [[sampler(0)]], sampler _3010 [[sampler(1)]], sampler _3111 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6589 = float2(dot(_3353._m2.xy, in.m_6013) + _3353._m2.z, dot(_3353._m3.xy, in.m_6013) + _3353._m3.z);
    bool _6593 = _3353._m7.x > 0.0;
    float4 _39574;
    float3 _39592;
    float3 _39612;
    float2 _39631;
    float4 _39650;
    float2 _39675;
    float4 _39695;
    float2 _39722;
    float4 _39744;
    if (_6593)
    {
        float3 _7613 = fast::normalize(transpose(float3x3(in.m_3564, in.m_3566, in.m_3568)) * fast::normalize(in.m_3423));
        float3 _7619 = fast::max(abs(_7613) - float3(0.5), float3(0.0));
        float3 _7622 = _7619 * _7619;
        float3 _7634 = _7622 / float3(fast::max((_7622.x + _7622.y) + _7622.z, 9.9999999392252902907785028219223e-09));
        float3 _7637 = in.m_3456 * _3353._m7.x;
        float3 _7639 = dfdx(in.m_3456);
        float3 _7641 = _7639 * _3353._m7.x;
        float3 _7643 = dfdy(in.m_3456);
        float3 _7645 = _7643 * _3353._m7.x;
        bool _7704 = (_3353._m7.y > 0.5) && (_3353._m7.y < 1.5);
        float2 _39562;
        if (_7704)
        {
            _39562 = _7637.yz;
        }
        else
        {
            _39562 = float2(_7637.z, -_7637.y);
        }
        float2 _7653 = _39562 + _3353._m7.zw;
        bool _7721 = _3353._m7.y > 1.5;
        float2 _39563;
        if (_7721)
        {
            _39563 = _7637.zx;
        }
        else
        {
            _39563 = _7637.xz;
        }
        float2 _7658 = _39563 + _3353._m7.zw;
        float2 _39564;
        if (_7704)
        {
            _39564 = _7637.yx;
        }
        else
        {
            _39564 = float2(_7637.x, -_7637.y);
        }
        float2 _7663 = _39564 + _3353._m7.zw;
        float2 _39565;
        if (_7704)
        {
            _39565 = _7641.yz;
        }
        else
        {
            _39565 = float2(_7641.z, -_7641.y);
        }
        float2 _39566;
        if (_7704)
        {
            _39566 = _7645.yz;
        }
        else
        {
            _39566 = float2(_7645.z, -_7645.y);
        }
        float4 _7674 = float4(_39565, _39566);
        float2 _39567;
        if (_7721)
        {
            _39567 = _7641.zx;
        }
        else
        {
            _39567 = _7641.xz;
        }
        float2 _39568;
        if (_7721)
        {
            _39568 = _7645.zx;
        }
        else
        {
            _39568 = _7645.xz;
        }
        float4 _7685 = float4(_39567, _39568);
        float2 _39569;
        if (_7704)
        {
            _39569 = _7641.yx;
        }
        else
        {
            _39569 = float2(_7641.x, -_7641.y);
        }
        float2 _39570;
        if (_7704)
        {
            _39570 = _7645.yx;
        }
        else
        {
            _39570 = float2(_7645.x, -_7645.y);
        }
        float4 _7696 = float4(_39569, _39570);
        float _7860 = _7634.x;
        float4 _39571;
        if (_7860 > 0.0)
        {
            _39571 = _6599.sample(_3010, _7653, gradient2d(_7674.xy, _7674.zw)) * _7860;
        }
        else
        {
            _39571 = float4(0.0);
        }
        float _7879 = _7634.y;
        float4 _39572;
        if (_7879 > 0.0)
        {
            _39572 = _39571 + (_6599.sample(_3010, _7658, gradient2d(_7685.xy, _7685.zw)) * _7879);
        }
        else
        {
            _39572 = _39571;
        }
        float _7898 = _7634.z;
        float4 _39573;
        if (_7898 > 0.0)
        {
            _39573 = _39572 + (_6599.sample(_3010, _7663, gradient2d(_7696.xy, _7696.zw)) * _7898);
        }
        else
        {
            _39573 = _39572;
        }
        _39744 = _7696;
        _39722 = _7663;
        _39695 = _7685;
        _39675 = _7658;
        _39650 = _7674;
        _39631 = _7653;
        _39612 = _7634;
        _39592 = _7613;
        _39574 = _39573;
    }
    else
    {
        _39744 = _39658;
        _39722 = _39643;
        _39695 = _39658;
        _39675 = _39643;
        _39650 = _39658;
        _39631 = _39643;
        _39612 = _39605;
        _39592 = _39605;
        _39574 = _6599.sample(_3010, _6589);
    }
    float3 _6617 = (in.m_6608.xyz * _3353._m0.xyz) * _39574.xyz;
    float3 _39577;
    if (_3353._m1.x > 0.5)
    {
        float2 _6638 = floor(in.m_4043.xz * float2(0.5));
        _39577 = _6617 * ((mod(abs(_6638.x + _6638.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _39577 = _6617;
    }
    float3 _39887;
    float _40396;
    float2 _40461;
    if (_3353._m3.w > 0.5)
    {
        float3 _7975;
        float2 _7982;
        float _39575;
        do
        {
            float3 _7946 = float4(_3353._m2.w, _3353._m3.w, 0.0, 0.0).xyy;
            float3 _7949 = floor(_7946 * float3(1.52587890625e-05));
            float3 _7954 = _7946 - (_7949 * 65536.0);
            float3 _7957 = floor(_7954 * float3(0.00390625));
            float3 _7965 = _7954 - (_7957 * 256.0);
            _7975 = (float3(_7965.x, _7957.x, _7949.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _7982 = float2(_7965.y, _7957.y) * float2(0.0039215688593685626983642578125);
            float _7985 = _7949.y - 128.0;
            float _7991 = floor(_7985 * 0.03125) * 0.3333333432674407958984375;
            float3 _7997 = fast::normalize(in.m_3423);
            float _8001 = dot(_7997, in.m_3428.xyz);
            float _8013 = (_8001 / fast::max(length(in.m_3428.xyz - (_7997 * _8001)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8013) < (-2.0))
            {
                _39575 = 0.0;
                break;
            }
            float3 _8021 = in.m_3456 * (4.0 * exp2(mod(_7985, 32.0) * 0.3333333432674407958984375));
            float3 _8065 = floor(_8021);
            float3 _8068 = _8021 - _8065;
            float3 _8076 = (_8068 * _8068) * (float3(3.0) - (_8068 * 2.0));
            uint3 _8143 = uint3(int3(_8065));
            uint _8156 = (((_8143.x * 1597334677u) ^ (_8143.y * 3812015801u)) ^ (_8143.z * 2798796415u)) * 1597334677u;
            uint3 _8171 = uint3(int3(_8065 + float3(1.0, 0.0, 0.0)));
            uint _8184 = (((_8171.x * 1597334677u) ^ (_8171.y * 3812015801u)) ^ (_8171.z * 2798796415u)) * 1597334677u;
            float _8085 = _8076.x;
            uint3 _8199 = uint3(int3(_8065 + float3(0.0, 1.0, 0.0)));
            uint _8212 = (((_8199.x * 1597334677u) ^ (_8199.y * 3812015801u)) ^ (_8199.z * 2798796415u)) * 1597334677u;
            uint3 _8227 = uint3(int3(_8065 + float3(1.0, 1.0, 0.0)));
            uint _8240 = (((_8227.x * 1597334677u) ^ (_8227.y * 3812015801u)) ^ (_8227.z * 2798796415u)) * 1597334677u;
            float _8101 = _8076.y;
            uint3 _8255 = uint3(int3(_8065 + float3(0.0, 0.0, 1.0)));
            uint _8268 = (((_8255.x * 1597334677u) ^ (_8255.y * 3812015801u)) ^ (_8255.z * 2798796415u)) * 1597334677u;
            uint3 _8283 = uint3(int3(_8065 + float3(1.0, 0.0, 1.0)));
            uint _8296 = (((_8283.x * 1597334677u) ^ (_8283.y * 3812015801u)) ^ (_8283.z * 2798796415u)) * 1597334677u;
            uint3 _8311 = uint3(int3(_8065 + float3(0.0, 1.0, 1.0)));
            uint _8324 = (((_8311.x * 1597334677u) ^ (_8311.y * 3812015801u)) ^ (_8311.z * 2798796415u)) * 1597334677u;
            uint3 _8339 = uint3(int3(_8065 + float3(1.0)));
            uint _8352 = (((_8339.x * 1597334677u) ^ (_8339.y * 3812015801u)) ^ (_8339.z * 2798796415u)) * 1597334677u;
            float3 _8027 = (_8021 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8378 = floor(_8027);
            float3 _8381 = _8027 - _8378;
            float3 _8389 = (_8381 * _8381) * (float3(3.0) - (_8381 * 2.0));
            uint3 _8456 = uint3(int3(_8378));
            uint _8469 = (((_8456.x * 1597334677u) ^ (_8456.y * 3812015801u)) ^ (_8456.z * 2798796415u)) * 1597334677u;
            uint3 _8484 = uint3(int3(_8378 + float3(1.0, 0.0, 0.0)));
            uint _8497 = (((_8484.x * 1597334677u) ^ (_8484.y * 3812015801u)) ^ (_8484.z * 2798796415u)) * 1597334677u;
            float _8398 = _8389.x;
            uint3 _8512 = uint3(int3(_8378 + float3(0.0, 1.0, 0.0)));
            uint _8525 = (((_8512.x * 1597334677u) ^ (_8512.y * 3812015801u)) ^ (_8512.z * 2798796415u)) * 1597334677u;
            uint3 _8540 = uint3(int3(_8378 + float3(1.0, 1.0, 0.0)));
            uint _8553 = (((_8540.x * 1597334677u) ^ (_8540.y * 3812015801u)) ^ (_8540.z * 2798796415u)) * 1597334677u;
            float _8414 = _8389.y;
            uint3 _8568 = uint3(int3(_8378 + float3(0.0, 0.0, 1.0)));
            uint _8581 = (((_8568.x * 1597334677u) ^ (_8568.y * 3812015801u)) ^ (_8568.z * 2798796415u)) * 1597334677u;
            uint3 _8596 = uint3(int3(_8378 + float3(1.0, 0.0, 1.0)));
            uint _8609 = (((_8596.x * 1597334677u) ^ (_8596.y * 3812015801u)) ^ (_8596.z * 2798796415u)) * 1597334677u;
            uint3 _8624 = uint3(int3(_8378 + float3(0.0, 1.0, 1.0)));
            uint _8637 = (((_8624.x * 1597334677u) ^ (_8624.y * 3812015801u)) ^ (_8624.z * 2798796415u)) * 1597334677u;
            uint3 _8652 = uint3(int3(_8378 + float3(1.0)));
            uint _8665 = (((_8652.x * 1597334677u) ^ (_8652.y * 3812015801u)) ^ (_8652.z * 2798796415u)) * 1597334677u;
            float _8032 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _7991);
            float _8036 = ((mix(mix(mix(float((_8156 ^ (_8156 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8184 ^ (_8184 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8085), mix(float((_8212 ^ (_8212 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8240 ^ (_8240 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8085), _8101), mix(mix(float((_8268 ^ (_8268 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8296 ^ (_8296 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8085), mix(float((_8324 ^ (_8324 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8352 ^ (_8352 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8085), _8101), _8076.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8469 ^ (_8469 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8497 ^ (_8497 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8398), mix(float((_8525 ^ (_8525 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8553 ^ (_8553 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8398), _8414), mix(mix(float((_8581 ^ (_8581 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8609 ^ (_8609 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8398), mix(float((_8637 ^ (_8637 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8665 ^ (_8665 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8398), _8414), _8389.z) * 0.3499999940395355224609375)) - 0.5;
            _39575 = smoothstep(-_8032, _8032, (_8013 + (-24.450000762939453125)) + (_8036 * mix(0.800000011920928955078125, 2.2000000476837158203125, _7991)));
            break;
        } while(false);
        _40461 = _7982;
        _40396 = _39575;
        _39887 = mix(_39577, (in.m_6608.xyz * _7975) * mix(float3(1.0), _39574.xyz * 2.0, float3(0.5)), float3(_39575));
    }
    else
    {
        _40461 = float2(0.0);
        _40396 = 0.0;
        _39887 = _39577;
    }
    float3 _6680 = fast::normalize(in.m_3423);
    bool _6684 = _3353._m6.w < (-0.5);
    float3 _39581;
    float3 _39589;
    float4 _40288;
    if (_6684)
    {
        float4 _6695 = _6690.sample(_3010, in.m_6013);
        float3 _6705 = in.m_3428.xyz - (_6680 * dot(_6680, in.m_3428.xyz));
        float3 _39580;
        if (dot(_6705, _6705) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6713 = fast::normalize(_6705);
            _39580 = fast::normalize(((_6713 * ((_6695.x * 2.0) - 1.0)) + ((cross(_6680, _6713) * ((in.m_3428.w < 0.0) ? (-1.0) : 1.0)) * ((_6695.y * 2.0) - 1.0))) + (_6680 * ((_6695.z * 2.0) - 1.0)));
        }
        else
        {
            _39580 = _6680;
        }
        float3 _39607;
        if (_6593)
        {
            _39607 = fast::normalize(transpose(float3x3(in.m_3564, in.m_3566, in.m_3568)) * _39580);
        }
        else
        {
            _39607 = _39592;
        }
        _40288 = _6695;
        _39589 = _39607;
        _39581 = _39580;
    }
    else
    {
        _40288 = float4(0.5, 0.5, 1.0, 1.0);
        _39589 = _39592;
        _39581 = _6680;
    }
    bool _6769 = _3353._m6.y > 0.5;
    float3 _39767;
    if (_6769 && _6593)
    {
        bool _8712 = (_3353._m7.y > 0.5) && (_3353._m7.y < 1.5);
        float3 _8715 = sign(_39589 + float3(9.9999999747524270787835121154785e-07));
        float3 _39713;
        if (_39612.x > 0.0)
        {
            bool3 _8721 = bool3(_8712);
            float3 _8722 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8721);
            float3 _8725 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8721);
            float3 _8730 = float3(_8715.x, 0.0, 0.0);
            float4 _8843 = _3820.sample(_3010, _39631, gradient2d(_39650.xy, _39650.zw));
            float3 _39663;
            if (_3353._m6.z > 0.5)
            {
                float2 _39662;
                if (_3353._m6.z > 1.5)
                {
                    _39662 = _8843.xw;
                }
                else
                {
                    _39662 = _8843.xy;
                }
                float2 _8905 = (_39662 * 2.0) - float2(1.0);
                _39663 = float3(_8905, sqrt(fast::clamp(1.0 - dot(_8905, _8905), 0.0, 1.0)));
            }
            else
            {
                _39663 = (_8843.xyz * 2.0) - float3(1.0);
            }
            float2 _8927 = _39663.xy * _3353._m4.z;
            float3 _37248 = _39663;
            _37248.x = _8927.x;
            _37248.y = _8927.y;
            float3 _8855 = float3(dot(_39589, _8722), dot(_39589, _8725), dot(_39589, _8730)) + float3(0.0, 0.0, 1.0);
            float3 _8857 = _37248 * float3(-1.0, -1.0, 1.0);
            float3 _8868 = ((_8855 * dot(_8855, _8857)) / float3(_8855.z)) - _8857;
            _39713 = (((_8722 * _8868.x) + (_8725 * _8868.y)) + (_8730 * _8868.z)) * _39612.x;
        }
        else
        {
            _39713 = float3(0.0);
        }
        float3 _39762;
        if (_39612.y > 0.0)
        {
            bool3 _8746 = bool3(_3353._m7.y > 1.5);
            float3 _8747 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8746);
            float3 _8751 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8746);
            float3 _8756 = float3(0.0, _8715.y, 0.0);
            float4 _8948 = _3820.sample(_3010, _39675, gradient2d(_39695.xy, _39695.zw));
            float3 _39707;
            if (_3353._m6.z > 0.5)
            {
                float2 _39706;
                if (_3353._m6.z > 1.5)
                {
                    _39706 = _8948.xw;
                }
                else
                {
                    _39706 = _8948.xy;
                }
                float2 _9010 = (_39706 * 2.0) - float2(1.0);
                _39707 = float3(_9010, sqrt(fast::clamp(1.0 - dot(_9010, _9010), 0.0, 1.0)));
            }
            else
            {
                _39707 = (_8948.xyz * 2.0) - float3(1.0);
            }
            float2 _9032 = _39707.xy * _3353._m4.z;
            float3 _37259 = _39707;
            _37259.x = _9032.x;
            _37259.y = _9032.y;
            float3 _8960 = float3(dot(_39589, _8747), dot(_39589, _8751), dot(_39589, _8756)) + float3(0.0, 0.0, 1.0);
            float3 _8962 = _37259 * float3(-1.0, -1.0, 1.0);
            float3 _8973 = ((_8960 * dot(_8960, _8962)) / float3(_8960.z)) - _8962;
            _39762 = _39713 + ((((_8747 * _8973.x) + (_8751 * _8973.y)) + (_8756 * _8973.z)) * _39612.y);
        }
        else
        {
            _39762 = _39713;
        }
        float3 _39763;
        if (_39612.z > 0.0)
        {
            bool3 _8771 = bool3(_8712);
            float3 _8772 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8771);
            float3 _8775 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8771);
            float3 _8780 = float3(0.0, 0.0, _8715.z);
            float4 _9053 = _3820.sample(_3010, _39722, gradient2d(_39744.xy, _39744.zw));
            float3 _39756;
            if (_3353._m6.z > 0.5)
            {
                float2 _39755;
                if (_3353._m6.z > 1.5)
                {
                    _39755 = _9053.xw;
                }
                else
                {
                    _39755 = _9053.xy;
                }
                float2 _9115 = (_39755 * 2.0) - float2(1.0);
                _39756 = float3(_9115, sqrt(fast::clamp(1.0 - dot(_9115, _9115), 0.0, 1.0)));
            }
            else
            {
                _39756 = (_9053.xyz * 2.0) - float3(1.0);
            }
            float2 _9137 = _39756.xy * _3353._m4.z;
            float3 _37270 = _39756;
            _37270.x = _9137.x;
            _37270.y = _9137.y;
            float3 _9065 = float3(dot(_39589, _8772), dot(_39589, _8775), dot(_39589, _8780)) + float3(0.0, 0.0, 1.0);
            float3 _9067 = _37270 * float3(-1.0, -1.0, 1.0);
            float3 _9078 = ((_9065 * dot(_9065, _9067)) / float3(_9065.z)) - _9067;
            _39763 = _39762 + ((((_8772 * _9078.x) + (_8775 * _9078.y)) + (_8780 * _9078.z)) * _39612.z);
        }
        else
        {
            _39763 = _39762;
        }
        float3 _8801 = cross(in.m_3564, in.m_3566);
        _39767 = fast::normalize((float3x3(cross(in.m_3566, in.m_3568), cross(in.m_3568, in.m_3564), _8801) * _39763) * ((dot(_8801, in.m_3568) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _39768;
        if (_6769)
        {
            float3 _6790 = in.m_3428.xyz - (_39581 * dot(_39581, in.m_3428.xyz));
            float3 _39769;
            if (dot(_6790, _6790) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6798 = fast::normalize(_6790);
                float4 _6813 = _3820.sample(_3010, _6589);
                float3 _39584;
                if (_3353._m6.z > 0.5)
                {
                    float2 _39583;
                    if (_3353._m6.z > 1.5)
                    {
                        _39583 = _6813.xw;
                    }
                    else
                    {
                        _39583 = _6813.xy;
                    }
                    float2 _6834 = (_39583 * 2.0) - float2(1.0);
                    _39584 = float3(_6834, sqrt(fast::clamp(1.0 - dot(_6834, _6834), 0.0, 1.0)));
                }
                else
                {
                    _39584 = (_6813.xyz * 2.0) - float3(1.0);
                }
                float2 _6856 = _39584.xy * _3353._m4.z;
                _39769 = fast::normalize(((_6798 * _6856.x) + ((cross(_39581, _6798) * ((in.m_3428.w < 0.0) ? (-1.0) : 1.0)) * _6856.y)) + (_39581 * _39584.z));
            }
            else
            {
                _39769 = _39581;
            }
            _39768 = _39769;
        }
        else
        {
            _39768 = _39581;
        }
        _39767 = _39768;
    }
    bool _6879 = _3353._m5.w > 0.5;
    float _39764;
    if (_6879)
    {
        _39764 = fast::clamp(_3353._m1.z, 0.0, 1.0);
    }
    else
    {
        _39764 = 0.0;
    }
    bool _6895;
    if (_6879)
    {
        _6895 = !gl_FrontFacing;
    }
    else
    {
        _6895 = _6879;
    }
    float3 _40536;
    if (_6895 && (_39764 <= 0.0))
    {
        _40536 = -_39767;
    }
    else
    {
        _40536 = _39767;
    }
    float3 _6907 = fast::normalize(_453._m4.xyz);
    float3 _6913 = _453._m6.xyz - in.m_4043;
    float3 _6914 = fast::normalize(_6913);
    float3 _6919 = fast::normalize(_6907 + _6914);
    float3 _6925 = _6680 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _6930 = in.m_6927.x > 0.5;
    float3 _40518;
    float _40581;
    if ((_453._m5.w > 0.5) && _6930)
    {
        float _39847;
        float3 _39848;
        do
        {
            int _9171 = int(_453._m21.x);
            float _9179 = dot(_453._m20.xyz, in.m_4043) + _453._m20.w;
            int _39770;
            _39770 = 0;
            for (;;)
            {
                bool _9185 = _39770 < (_9171 - 1);
                bool _9193;
                if (_9185)
                {
                    _9193 = _9179 > _453._m16[_39770];
                }
                else
                {
                    _9193 = _9185;
                }
                if (_9193)
                {
                    _39770++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9179 > _453._m16[_39770])
            {
                _39848 = float3(1.0);
                _39847 = 1.0;
                break;
            }
            float _9314;
            bool _9315;
            float _9211 = dot(_6925, _6907);
            float _9217 = sqrt(fast::max(1.0 - (_9211 * _9211), 0.0));
            float _39772;
            do
            {
                _9314 = _453._m25.z;
                _9315 = _9314 <= 0.0;
                if (_9315)
                {
                    _39772 = _453._m22.z;
                    break;
                }
                _39772 = fast::max(_453._m25.w * (length(float3(_453._m14[_39770][0].x, _453._m14[_39770][1].x, _453._m14[_39770][2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                break;
            } while(false);
            float _39790;
            do
            {
                float4 _9372 = _453._m14[_39770] * float4(in.m_4043 + (_6925 * (_453._m18[_39770] * (1.0 + (_39772 * _9217)))), 1.0);
                float _9375 = _9372.x;
                bool _9376 = _9375 < 0.0;
                bool _9383;
                if (!_9376)
                {
                    _9383 = _9375 > 1.0;
                }
                else
                {
                    _9383 = _9376;
                }
                bool _9390;
                if (!_9383)
                {
                    _9390 = _9372.y < 0.0;
                }
                else
                {
                    _9390 = _9383;
                }
                bool _9397;
                if (!_9390)
                {
                    _9397 = _9372.y > 1.0;
                }
                else
                {
                    _9397 = _9390;
                }
                if (_9397)
                {
                    _39790 = 1.0;
                    break;
                }
                float2 _9410 = float2(float(_39770 & 1), float(_39770 >> 1)) * _453._m23.xy;
                float _9417 = fast::min(_9372.z, 1.0) - _453._m19[_39770];
                float2 _9440 = _9410 + (_9372.xy * _453._m23.xy);
                float2 _9453 = _453._m22.xy * 0.5;
                float4 _9466 = float4(_9410 + _9453, (_9410 + _453._m23.xy) - _9453);
                float _39788;
                do
                {
                    int _9483 = int(_9314);
                    if (_9483 > 0)
                    {
                        float2 _9517 = _453._m22.xy * _39772;
                        float _9519 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _9527 = 1.0 / float(_9483);
                        float _39786;
                        float _39787;
                        float2 _39789;
                        _39789 = float2(cos(_9519), sin(_9519));
                        _39787 = 0.0;
                        _39786 = 0.0;
                        for (int _39785 = 0; _39785 < _9483; )
                        {
                            float _9538 = (float(_39785) + 0.5) * _9527;
                            float _9545 = 1.0 - (0.5 * _9538);
                            float2 _9555 = fast::clamp(_9440 + ((_39789 * sqrt(_9538)) * _9517), _9466.xy, _9466.zw);
                            _39789 = float2((_39789.x * (-0.7373688220977783203125)) - (_39789.y * 0.675490319728851318359375), (_39789.x * 0.675490319728851318359375) + (_39789.y * (-0.7373688220977783203125)));
                            _39787 += _9545;
                            _39786 += (_9545 * spvDepthCast(_473).sample_compare(_473Smplr, float3(_9555, _9417).xy, _9417));
                            _39785++;
                            continue;
                        }
                        _39788 = _39786 / _39787;
                        break;
                    }
                    float _39784;
                    do
                    {
                        int _9624 = int(_453._m22.z);
                        if (_9624 <= 0)
                        {
                            _39784 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_9440, _9466.xy, _9466.zw), _9417).xy, _9417);
                            break;
                        }
                        float2 _9647 = (_9440 / _453._m22.xy) + float2(0.5);
                        float2 _9648 = floor(_9647);
                        float2 _9653 = _9647 - _9648;
                        float2 _9656 = _9648 - float2(0.5);
                        bool _9660 = _9624 == 1;
                        spvUnsafeArray<float2, 3> _9608;
                        spvUnsafeArray<float2, 3> _9609;
                        if (_9660)
                        {
                            float2 _9663 = _9653 * 2.0;
                            _9608[0] = float2(3.0) - _9663;
                            _9608[1] = float2(1.0) + _9663;
                            _9609[0] = ((float2(2.0) - _9653) / _9608[0]) - float2(1.0);
                            _9609[1] = (_9653 / _9608[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9690 = _9653 * 3.0;
                            _9608[0] = float2(4.0) - _9690;
                            _9608[1] = float2(7.0);
                            _9608[2] = float2(1.0) + _9690;
                            _9609[0] = ((float2(3.0) - (_9653 * 2.0)) / _9608[0]) - float2(2.0);
                            _9609[1] = (float2(3.0) + _9653) / _9608[1];
                            _9609[2] = (_9653 / _9608[2]) + float2(2.0);
                        }
                        int _43201 = _9660 ? 2 : 3;
                        int _39774;
                        float _39777;
                        _39777 = 0.0;
                        _39774 = 0;
                        float _39783;
                        for (; _39774 < _43201; _39777 = _39783, _39774++)
                        {
                            _39783 = _39777;
                            for (int _39780 = 0; _39780 < _43201; )
                            {
                                float2 _9752 = fast::clamp(_453._m22.xy * (_9656 + float2(_9609[_39780].x, _9609[_39774].y)), _9466.xy, _9466.zw);
                                _39783 += ((_9608[_39780].x * _9608[_39774].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(_9752, _9417).xy, _9417));
                                _39780++;
                                continue;
                            }
                        }
                        _39784 = _39777 * (_9660 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _39788 = _39784;
                    break;
                } while(false);
                _39790 = _39788;
                break;
            } while(false);
            float3 _39842;
            float _39845;
            if (_9179 > _453._m17[_39770])
            {
                float _9253 = (_9179 - _453._m17[_39770]) / (_453._m16[_39770] - _453._m17[_39770]);
                int _9255 = _39770 + 1;
                float3 _39843;
                float _39846;
                if (_9255 < _9171)
                {
                    float _39801;
                    do
                    {
                        if (_9315)
                        {
                            _39801 = _453._m22.z;
                            break;
                        }
                        _39801 = fast::max(_453._m25.w * (length(float3(_453._m14[_9255][0].x, _453._m14[_9255][1].x, _453._m14[_9255][2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                        break;
                    } while(false);
                    float _39820;
                    do
                    {
                        float4 _9851 = _453._m14[_9255] * float4(in.m_4043 + (_6925 * (_453._m18[_9255] * (1.0 + (_39801 * _9217)))), 1.0);
                        float _9854 = _9851.x;
                        bool _9855 = _9854 < 0.0;
                        bool _9862;
                        if (!_9855)
                        {
                            _9862 = _9854 > 1.0;
                        }
                        else
                        {
                            _9862 = _9855;
                        }
                        bool _9869;
                        if (!_9862)
                        {
                            _9869 = _9851.y < 0.0;
                        }
                        else
                        {
                            _9869 = _9862;
                        }
                        bool _9876;
                        if (!_9869)
                        {
                            _9876 = _9851.y > 1.0;
                        }
                        else
                        {
                            _9876 = _9869;
                        }
                        if (_9876)
                        {
                            _39820 = 1.0;
                            break;
                        }
                        float2 _9889 = float2(float(_9255 & 1), float(_9255 >> 1)) * _453._m23.xy;
                        float _9896 = fast::min(_9851.z, 1.0) - _453._m19[_9255];
                        float2 _9919 = _9889 + (_9851.xy * _453._m23.xy);
                        float2 _9932 = _453._m22.xy * 0.5;
                        float4 _9945 = float4(_9889 + _9932, (_9889 + _453._m23.xy) - _9932);
                        float _39818;
                        do
                        {
                            int _9962 = int(_9314);
                            if (_9962 > 0)
                            {
                                float2 _9996 = _453._m22.xy * _39801;
                                float _9998 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10006 = 1.0 / float(_9962);
                                float _39816;
                                float _39817;
                                float2 _39819;
                                _39819 = float2(cos(_9998), sin(_9998));
                                _39817 = 0.0;
                                _39816 = 0.0;
                                for (int _39815 = 0; _39815 < _9962; )
                                {
                                    float _10017 = (float(_39815) + 0.5) * _10006;
                                    float _10024 = 1.0 - (0.5 * _10017);
                                    float2 _10034 = fast::clamp(_9919 + ((_39819 * sqrt(_10017)) * _9996), _9945.xy, _9945.zw);
                                    _39819 = float2((_39819.x * (-0.7373688220977783203125)) - (_39819.y * 0.675490319728851318359375), (_39819.x * 0.675490319728851318359375) + (_39819.y * (-0.7373688220977783203125)));
                                    _39817 += _10024;
                                    _39816 += (_10024 * spvDepthCast(_473).sample_compare(_473Smplr, float3(_10034, _9896).xy, _9896));
                                    _39815++;
                                    continue;
                                }
                                _39818 = _39816 / _39817;
                                break;
                            }
                            float _39814;
                            do
                            {
                                int _10103 = int(_453._m22.z);
                                if (_10103 <= 0)
                                {
                                    _39814 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_9919, _9945.xy, _9945.zw), _9896).xy, _9896);
                                    break;
                                }
                                float2 _10126 = (_9919 / _453._m22.xy) + float2(0.5);
                                float2 _10127 = floor(_10126);
                                float2 _10132 = _10126 - _10127;
                                float2 _10135 = _10127 - float2(0.5);
                                bool _10139 = _10103 == 1;
                                spvUnsafeArray<float2, 3> _10087;
                                spvUnsafeArray<float2, 3> _10088;
                                if (_10139)
                                {
                                    float2 _10142 = _10132 * 2.0;
                                    _10087[0] = float2(3.0) - _10142;
                                    _10087[1] = float2(1.0) + _10142;
                                    _10088[0] = ((float2(2.0) - _10132) / _10087[0]) - float2(1.0);
                                    _10088[1] = (_10132 / _10087[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10169 = _10132 * 3.0;
                                    _10087[0] = float2(4.0) - _10169;
                                    _10087[1] = float2(7.0);
                                    _10087[2] = float2(1.0) + _10169;
                                    _10088[0] = ((float2(3.0) - (_10132 * 2.0)) / _10087[0]) - float2(2.0);
                                    _10088[1] = (float2(3.0) + _10132) / _10087[1];
                                    _10088[2] = (_10132 / _10087[2]) + float2(2.0);
                                }
                                int _43203 = _10139 ? 2 : 3;
                                int _39804;
                                float _39807;
                                _39807 = 0.0;
                                _39804 = 0;
                                float _39813;
                                for (; _39804 < _43203; _39807 = _39813, _39804++)
                                {
                                    _39813 = _39807;
                                    for (int _39810 = 0; _39810 < _43203; )
                                    {
                                        float2 _10231 = fast::clamp(_453._m22.xy * (_10135 + float2(_10088[_39810].x, _10088[_39804].y)), _9945.xy, _9945.zw);
                                        _39813 += ((_10087[_39810].x * _10087[_39804].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(_10231, _9896).xy, _9896));
                                        _39810++;
                                        continue;
                                    }
                                }
                                _39814 = _39807 * (_10139 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _39818 = _39814;
                            break;
                        } while(false);
                        _39820 = _39818;
                        break;
                    } while(false);
                    _39846 = mix(_39790, _39820, _9253);
                    _39843 = mix(_1118[_39770], _1118[_9255], float3(_9253));
                }
                else
                {
                    _39846 = mix(_39790, 1.0, _9253);
                    _39843 = _1118[_39770];
                }
                _39845 = _39846;
                _39842 = _39843;
            }
            else
            {
                _39845 = _39790;
                _39842 = _1118[_39770];
            }
            _39848 = select(float3(1.0), _39842, bool3(_453._m22.w > 0.5));
            _39847 = _39845;
            break;
        } while(false);
        _40581 = _39847;
        _40518 = _39887 * _39848;
    }
    else
    {
        _40581 = 1.0;
        _40518 = _39887;
    }
    float3 _6956 = _453._m5.xyz * _453._m4.w;
    float _40235;
    if (_3353._m6.w > 0.5)
    {
        _40235 = 1.0;
    }
    else
    {
        float4 _40234;
        if (_6593)
        {
            float4 _40146;
            if (_39612.x > 0.0)
            {
                _40146 = _6690.sample(_3010, _39631, gradient2d(_39650.xy, _39650.zw)) * _39612.x;
            }
            else
            {
                _40146 = float4(0.0);
            }
            float4 _40232;
            if (_39612.y > 0.0)
            {
                _40232 = _40146 + (_6690.sample(_3010, _39675, gradient2d(_39695.xy, _39695.zw)) * _39612.y);
            }
            else
            {
                _40232 = _40146;
            }
            float4 _40233;
            if (_39612.z > 0.0)
            {
                _40233 = _40232 + (_6690.sample(_3010, _39722, gradient2d(_39744.xy, _39744.zw)) * _39612.z);
            }
            else
            {
                _40233 = _40232;
            }
            _40234 = _40233;
        }
        else
        {
            _40234 = _6690.sample(_3010, _6589);
        }
        _40235 = 1.0 + (_3353._m4.w * (_40234.x - 1.0));
    }
    float _40333;
    if (_6684)
    {
        float4 _40274;
        if (_6593)
        {
            float4 _40260;
            if (_39612.x > 0.0)
            {
                _40260 = _6993.sample(_3010, _39631, gradient2d(_39650.xy, _39650.zw)) * _39612.x;
            }
            else
            {
                _40260 = float4(0.0);
            }
            float4 _40272;
            if (_39612.y > 0.0)
            {
                _40272 = _40260 + (_6993.sample(_3010, _39675, gradient2d(_39695.xy, _39695.zw)) * _39612.y);
            }
            else
            {
                _40272 = _40260;
            }
            float4 _40273;
            if (_39612.z > 0.0)
            {
                _40273 = _40272 + (_6993.sample(_3010, _39722, gradient2d(_39744.xy, _39744.zw)) * _39612.z);
            }
            else
            {
                _40273 = _40272;
            }
            _40274 = _40273;
        }
        else
        {
            _40274 = _6993.sample(_3010, _6589);
        }
        _40333 = (1.0 + (_3353._m4.w * (_40274.x - 1.0))) * _40288.w;
    }
    else
    {
        _40333 = _40235;
    }
    float _7012 = abs(in.m_3428.w);
    float _40595;
    if (_7012 > 0.0)
    {
        _40595 = _40333 * fast::min(_7012, 1.0);
    }
    else
    {
        _40595 = _40333;
    }
    float3 _41722;
    float3 _42354;
    if (!_6879)
    {
        float _7029 = dot(_40536, _6907);
        bool _7054 = _453._m29.x > 0.5;
        float3 _41697;
        if (_7054)
        {
            float _10442 = (_453._m29.z * _40536.x) - (_453._m29.w * _40536.z);
            float _10455 = (_453._m29.w * _40536.x) + (_453._m29.z * _40536.z);
            float _10473 = 1.09254801273345947265625 * _10442;
            spvUnsafeArray<float, 9> _37148 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40536.y, 0.48860299587249755859375 * _10455, 0.48860299587249755859375 * _10442, _10473 * _40536.y, (1.09254801273345947265625 * _40536.y) * _10455, 0.3153919875621795654296875 * (((3.0 * _10455) * _10455) - 1.0), _10473 * _10455, 0.546274006366729736328125 * ((_10442 * _10442) - (_40536.y * _40536.y)) });
            spvUnsafeArray<float, 9> _10387 = _37148;
            float3 _41696;
            _41696 = float3(0.0);
            for (int _41695 = 0; _41695 < 9; )
            {
                _41696 += (_3008.read(uint2((int2(496, 256) + int2(_41695, 0))), 0).xyz * _10387[_41695]);
                _41695++;
                continue;
            }
            _41697 = fast::max(_41696, float3(0.0)) * _453._m29.y;
        }
        else
        {
            _41697 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40536.y * 0.5) + 0.5)) * _453._m8.w;
        }
        float3 _7079 = (_40518 * ((_41697 * _40595) + ((_6956 * fast::max(_7029, 0.0)) * _40581))) + ((_6956 * ((powr(fast::max(dot(_40536, _6919), 0.0), _3353._m1.w) * _3353._m1.z) * step(0.0, _7029))) * _40581);
        float3 _41724;
        if (_453._m34.y > 0.5)
        {
            float3 _41708;
            if (_7054)
            {
                float _10588 = (_453._m29.z * _40536.x) - (_453._m29.w * _40536.z);
                float _10601 = (_453._m29.w * _40536.x) + (_453._m29.z * _40536.z);
                float _10619 = 1.09254801273345947265625 * _10588;
                spvUnsafeArray<float, 9> _37129 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40536.y, 0.48860299587249755859375 * _10601, 0.48860299587249755859375 * _10588, _10619 * _40536.y, (1.09254801273345947265625 * _40536.y) * _10601, 0.3153919875621795654296875 * (((3.0 * _10601) * _10601) - 1.0), _10619 * _10601, 0.546274006366729736328125 * ((_10588 * _10588) - (_40536.y * _40536.y)) });
                spvUnsafeArray<float, 9> _10533 = _37129;
                float3 _41707;
                _41707 = float3(0.0);
                for (int _41706 = 0; _41706 < 9; )
                {
                    _41707 += (_3008.read(uint2((int2(496, 256) + int2(_41706, 0))), 0).xyz * _10533[_41706]);
                    _41706++;
                    continue;
                }
                _41708 = fast::max(_41707, float3(0.0)) * _453._m29.y;
            }
            else
            {
                _41708 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40536.y * 0.5) + 0.5)) * _453._m8.w;
            }
            int _10796 = int(_453._m34.y);
            int _10799 = int(_453._m34.x);
            float3 _41714;
            _41714 = _41708;
            float3 _42964;
            for (int _41713 = 0; _41713 < _10796; _41714 = _42964, _41713++)
            {
                int _10811 = 8 * (_10799 + _41713);
                float4 _11020 = as_type<float4>(_1758._m0[_10811 + 3]);
                float4 _11064 = as_type<float4>(_1758._m0[_10811]);
                float4 _11070 = as_type<float4>(_1758._m0[_10811 + 1]);
                float4 _11076 = as_type<float4>(_1758._m0[_10811 + 2]);
                float3 _11038 = _11064.xyz;
                float _11042 = _11064.w;
                float3 _11045 = _11070.xyz;
                float _11049 = _11070.w;
                float3 _11052 = _11076.xyz;
                float _11056 = _11076.w;
                float3 _11058 = float3(dot(_11038, in.m_4043) + _11042, dot(_11045, in.m_4043) + _11049, dot(_11052, in.m_4043) + _11056);
                float3 _10820 = _11020.xyz;
                float _10822 = _11020.w;
                float _42810;
                do
                {
                    float3 _11088 = _10820 - abs(_11058);
                    float _11096 = fast::min(_11088.x, fast::min(_11088.y, _11088.z));
                    if (_11096 <= 0.0)
                    {
                        _42810 = 0.0;
                        break;
                    }
                    if (_10822 <= 0.0)
                    {
                        _42810 = 1.0;
                        break;
                    }
                    float _11108 = fast::min(_11096 / _10822, 1.0);
                    _42810 = (_11108 * _11108) * (3.0 - (2.0 * _11108));
                    break;
                } while(false);
                if (_42810 <= 0.0)
                {
                    _42964 = _41714;
                    continue;
                }
                float3 _10831 = as_type<float4>(_1758._m0[_10811 + 4]).xyz;
                float4 _11129 = as_type<float4>(_1758._m0[_10811 + 5]);
                int _11135 = int(((device uint*)&_1758._m0[_10811 + 6])[0u]);
                float _11145 = dot(_11038, _40536);
                float _11151 = dot(_11045, _40536);
                float _11157 = dot(_11052, _40536);
                float3 _11158 = float3(_11145, _11151, _11157);
                float3 _10851 = (in.m_4043 + (_40536 * _11129.x)) + (_6914 * _11129.y);
                float3 _10870 = fast::clamp((((float3(dot(_11038, _10851) + _11042, dot(_11045, _10851) + _11049, dot(_11052, _10851) + _11056) + _10820) / fast::max(_10820 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _10831) - float3(0.5), float3(0.0), _10831 - float3(1.0));
                int3 _10872 = int3(_10831);
                int3 _10879 = min(int3(_10870), max((_10872 - int3(2)), int3(0)));
                float3 _10883 = _10870 - float3(_10879);
                float _11238 = 0.48860299587249755859375 * _11151;
                float _11241 = 0.48860299587249755859375 * _11157;
                float _11244 = 0.48860299587249755859375 * _11145;
                float _11249 = 1.09254801273345947265625 * _11145;
                float _11252 = _11249 * _11151;
                float _11258 = (1.09254801273345947265625 * _11151) * _11157;
                float _11266 = 0.3153919875621795654296875 * (((3.0 * _11157) * _11157) - 1.0);
                float _11272 = _11249 * _11157;
                float _11286 = 0.546274006366729736328125 * ((_11145 * _11145) - (_11151 * _11151));
                int3 _11305 = _10872 - int3(1);
                int3 _11306 = min(_10879, _11305);
                int _11311 = _10872.x;
                int _11315 = _10872.y;
                int _11323 = _11135 + ((_11306.x + (_11311 * (_11306.y + (_11315 * _11306.z)))) * 4);
                float3 _11326 = float3(1.0) - _10883;
                float3 _11344 = (((((float3(_11306) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _11354 = dot(_11344 * rsqrt(fast::max(dot(_11344, _11344), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                float _11357 = _11326.x;
                float _11359 = _11326.y;
                float _11360 = _11357 * _11359;
                float _11362 = _11326.z;
                int _11386 = _11323 + 3;
                float _11372 = ((_11360 * _11362) * ((0.25 * (_11354 * _11354)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_11386])[1u])).y > 0.5);
                int _11416 = _11323 + 1;
                int _11420 = _11323 + 2;
                float2 _11432 = float2(as_type<half2>(_1758._m0[_11323].y));
                float2 _11441 = float2(as_type<half2>(_1758._m0[_11416].x));
                float2 _11450 = float2(as_type<half2>(_1758._m0[_11416].w));
                float2 _11459 = float2(as_type<half2>(_1758._m0[_11420].z));
                float3 _11547 = (((((((float3(float2(as_type<half2>(_1758._m0[_11323].x)), _11432.x) * 0.2820949852466583251953125) + (float3(_11432.y, float2(as_type<half2>(_1758._m0[_11323].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_11323].w)), _11441.x) * _11241)) + (float3(_11441.y, float2(as_type<half2>(_1758._m0[_11416].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_11416].z)), _11450.x) * _11252)) + (float3(_11450.y, float2(as_type<half2>(_1758._m0[_11420].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_11420].y)), _11459.x) * _11266)) + (float3(_11459.y, float2(as_type<half2>(_1758._m0[_11420].w))) * _11272);
                int3 _11575 = min((_10879 + int3(1, 0, 0)), _11305);
                int _11592 = _11135 + ((_11575.x + (_11311 * (_11575.y + (_11315 * _11575.z)))) * 4);
                float3 _11613 = (((((float3(_11575) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _11623 = dot(_11613 * rsqrt(fast::max(dot(_11613, _11613), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                float _11629 = _10883.x * _11359;
                int _11655 = _11592 + 3;
                float _11641 = ((_11629 * _11362) * ((0.25 * (_11623 * _11623)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_11655])[1u])).y > 0.5);
                int _11685 = _11592 + 1;
                int _11689 = _11592 + 2;
                float2 _11701 = float2(as_type<half2>(_1758._m0[_11592].y));
                float2 _11710 = float2(as_type<half2>(_1758._m0[_11685].x));
                float2 _11719 = float2(as_type<half2>(_1758._m0[_11685].w));
                float2 _11728 = float2(as_type<half2>(_1758._m0[_11689].z));
                float3 _11816 = (((((((float3(float2(as_type<half2>(_1758._m0[_11592].x)), _11701.x) * 0.2820949852466583251953125) + (float3(_11701.y, float2(as_type<half2>(_1758._m0[_11592].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_11592].w)), _11710.x) * _11241)) + (float3(_11710.y, float2(as_type<half2>(_1758._m0[_11685].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_11685].z)), _11719.x) * _11252)) + (float3(_11719.y, float2(as_type<half2>(_1758._m0[_11689].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_11689].y)), _11728.x) * _11266)) + (float3(_11728.y, float2(as_type<half2>(_1758._m0[_11689].w))) * _11272);
                int3 _11844 = min((_10879 + int3(0, 1, 0)), _11305);
                int _11861 = _11135 + ((_11844.x + (_11311 * (_11844.y + (_11315 * _11844.z)))) * 4);
                float3 _11882 = (((((float3(_11844) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _11892 = dot(_11882 * rsqrt(fast::max(dot(_11882, _11882), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                float _11898 = _11357 * _10883.y;
                int _11924 = _11861 + 3;
                float _11910 = ((_11898 * _11362) * ((0.25 * (_11892 * _11892)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_11924])[1u])).y > 0.5);
                int _11954 = _11861 + 1;
                int _11958 = _11861 + 2;
                float2 _11970 = float2(as_type<half2>(_1758._m0[_11861].y));
                float2 _11979 = float2(as_type<half2>(_1758._m0[_11954].x));
                float2 _11988 = float2(as_type<half2>(_1758._m0[_11954].w));
                float2 _11997 = float2(as_type<half2>(_1758._m0[_11958].z));
                float3 _12085 = (((((((float3(float2(as_type<half2>(_1758._m0[_11861].x)), _11970.x) * 0.2820949852466583251953125) + (float3(_11970.y, float2(as_type<half2>(_1758._m0[_11861].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_11861].w)), _11979.x) * _11241)) + (float3(_11979.y, float2(as_type<half2>(_1758._m0[_11954].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_11954].z)), _11988.x) * _11252)) + (float3(_11988.y, float2(as_type<half2>(_1758._m0[_11958].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_11958].y)), _11997.x) * _11266)) + (float3(_11997.y, float2(as_type<half2>(_1758._m0[_11958].w))) * _11272);
                int3 _12113 = min((_10879 + int3(1, 1, 0)), _11305);
                int _12130 = _11135 + ((_12113.x + (_11311 * (_12113.y + (_11315 * _12113.z)))) * 4);
                float3 _12151 = (((((float3(_12113) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _12161 = dot(_12151 * rsqrt(fast::max(dot(_12151, _12151), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                float _12167 = _10883.x * _10883.y;
                int _12193 = _12130 + 3;
                float _12179 = ((_12167 * _11362) * ((0.25 * (_12161 * _12161)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_12193])[1u])).y > 0.5);
                int _12223 = _12130 + 1;
                int _12227 = _12130 + 2;
                float2 _12239 = float2(as_type<half2>(_1758._m0[_12130].y));
                float2 _12248 = float2(as_type<half2>(_1758._m0[_12223].x));
                float2 _12257 = float2(as_type<half2>(_1758._m0[_12223].w));
                float2 _12266 = float2(as_type<half2>(_1758._m0[_12227].z));
                float3 _12354 = (((((((float3(float2(as_type<half2>(_1758._m0[_12130].x)), _12239.x) * 0.2820949852466583251953125) + (float3(_12239.y, float2(as_type<half2>(_1758._m0[_12130].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_12130].w)), _12248.x) * _11241)) + (float3(_12248.y, float2(as_type<half2>(_1758._m0[_12223].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_12223].z)), _12257.x) * _11252)) + (float3(_12257.y, float2(as_type<half2>(_1758._m0[_12227].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_12227].y)), _12266.x) * _11266)) + (float3(_12266.y, float2(as_type<half2>(_1758._m0[_12227].w))) * _11272);
                int3 _12382 = min((_10879 + int3(0, 0, 1)), _11305);
                int _12399 = _11135 + ((_12382.x + (_11311 * (_12382.y + (_11315 * _12382.z)))) * 4);
                float3 _12420 = (((((float3(_12382) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _12430 = dot(_12420 * rsqrt(fast::max(dot(_12420, _12420), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                int _12462 = _12399 + 3;
                float _12448 = ((_11360 * _10883.z) * ((0.25 * (_12430 * _12430)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_12462])[1u])).y > 0.5);
                int _12492 = _12399 + 1;
                int _12496 = _12399 + 2;
                float2 _12508 = float2(as_type<half2>(_1758._m0[_12399].y));
                float2 _12517 = float2(as_type<half2>(_1758._m0[_12492].x));
                float2 _12526 = float2(as_type<half2>(_1758._m0[_12492].w));
                float2 _12535 = float2(as_type<half2>(_1758._m0[_12496].z));
                float3 _12623 = (((((((float3(float2(as_type<half2>(_1758._m0[_12399].x)), _12508.x) * 0.2820949852466583251953125) + (float3(_12508.y, float2(as_type<half2>(_1758._m0[_12399].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_12399].w)), _12517.x) * _11241)) + (float3(_12517.y, float2(as_type<half2>(_1758._m0[_12492].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_12492].z)), _12526.x) * _11252)) + (float3(_12526.y, float2(as_type<half2>(_1758._m0[_12496].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_12496].y)), _12535.x) * _11266)) + (float3(_12535.y, float2(as_type<half2>(_1758._m0[_12496].w))) * _11272);
                float4 _10950 = (((float4((_11547 + (float3(float2(as_type<half2>(_1758._m0[_11386].x)), float2(as_type<half2>(_1758._m0[_11386].y)).x) * _11286)) * _11372, _11372) + float4((_11816 + (float3(float2(as_type<half2>(_1758._m0[_11655].x)), float2(as_type<half2>(_1758._m0[_11655].y)).x) * _11286)) * _11641, _11641)) + float4((_12085 + (float3(float2(as_type<half2>(_1758._m0[_11924].x)), float2(as_type<half2>(_1758._m0[_11924].y)).x) * _11286)) * _11910, _11910)) + float4((_12354 + (float3(float2(as_type<half2>(_1758._m0[_12193].x)), float2(as_type<half2>(_1758._m0[_12193].y)).x) * _11286)) * _12179, _12179)) + float4((_12623 + (float3(float2(as_type<half2>(_1758._m0[_12462].x)), float2(as_type<half2>(_1758._m0[_12462].y)).x) * _11286)) * _12448, _12448);
                int3 _12651 = min((_10879 + int3(1, 0, 1)), _11305);
                int _12668 = _11135 + ((_12651.x + (_11311 * (_12651.y + (_11315 * _12651.z)))) * 4);
                float3 _12689 = (((((float3(_12651) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _12699 = dot(_12689 * rsqrt(fast::max(dot(_12689, _12689), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                int _12731 = _12668 + 3;
                float _12717 = ((_11629 * _10883.z) * ((0.25 * (_12699 * _12699)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_12731])[1u])).y > 0.5);
                int _12761 = _12668 + 1;
                int _12765 = _12668 + 2;
                float2 _12777 = float2(as_type<half2>(_1758._m0[_12668].y));
                float2 _12786 = float2(as_type<half2>(_1758._m0[_12761].x));
                float2 _12795 = float2(as_type<half2>(_1758._m0[_12761].w));
                float2 _12804 = float2(as_type<half2>(_1758._m0[_12765].z));
                float3 _12892 = (((((((float3(float2(as_type<half2>(_1758._m0[_12668].x)), _12777.x) * 0.2820949852466583251953125) + (float3(_12777.y, float2(as_type<half2>(_1758._m0[_12668].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_12668].w)), _12786.x) * _11241)) + (float3(_12786.y, float2(as_type<half2>(_1758._m0[_12761].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_12761].z)), _12795.x) * _11252)) + (float3(_12795.y, float2(as_type<half2>(_1758._m0[_12765].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_12765].y)), _12804.x) * _11266)) + (float3(_12804.y, float2(as_type<half2>(_1758._m0[_12765].w))) * _11272);
                int3 _12920 = min((_10879 + int3(0, 1, 1)), _11305);
                int _12937 = _11135 + ((_12920.x + (_11311 * (_12920.y + (_11315 * _12920.z)))) * 4);
                float3 _12958 = (((((float3(_12920) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _12968 = dot(_12958 * rsqrt(fast::max(dot(_12958, _12958), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                int _13000 = _12937 + 3;
                float _12986 = ((_11898 * _10883.z) * ((0.25 * (_12968 * _12968)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_13000])[1u])).y > 0.5);
                int _13030 = _12937 + 1;
                int _13034 = _12937 + 2;
                float2 _13046 = float2(as_type<half2>(_1758._m0[_12937].y));
                float2 _13055 = float2(as_type<half2>(_1758._m0[_13030].x));
                float2 _13064 = float2(as_type<half2>(_1758._m0[_13030].w));
                float2 _13073 = float2(as_type<half2>(_1758._m0[_13034].z));
                float3 _13161 = (((((((float3(float2(as_type<half2>(_1758._m0[_12937].x)), _13046.x) * 0.2820949852466583251953125) + (float3(_13046.y, float2(as_type<half2>(_1758._m0[_12937].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_12937].w)), _13055.x) * _11241)) + (float3(_13055.y, float2(as_type<half2>(_1758._m0[_13030].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_13030].z)), _13064.x) * _11252)) + (float3(_13064.y, float2(as_type<half2>(_1758._m0[_13034].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_13034].y)), _13073.x) * _11266)) + (float3(_13073.y, float2(as_type<half2>(_1758._m0[_13034].w))) * _11272);
                int3 _13189 = min((_10879 + int3(1)), _11305);
                int _13206 = _11135 + ((_13189.x + (_11311 * (_13189.y + (_11315 * _13189.z)))) * 4);
                float3 _13227 = (((((float3(_13189) + float3(0.5)) / _10831) * _10820) * 2.0) - _10820) - _11058;
                float _13237 = dot(_13227 * rsqrt(fast::max(dot(_13227, _13227), 1.0000000133514319600180897396058e-10)), _11158) + 1.0;
                int _13269 = _13206 + 3;
                float _13255 = ((_12167 * _10883.z) * ((0.25 * (_13237 * _13237)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_13269])[1u])).y > 0.5);
                int _13299 = _13206 + 1;
                int _13303 = _13206 + 2;
                float2 _13315 = float2(as_type<half2>(_1758._m0[_13206].y));
                float2 _13324 = float2(as_type<half2>(_1758._m0[_13299].x));
                float2 _13333 = float2(as_type<half2>(_1758._m0[_13299].w));
                float2 _13342 = float2(as_type<half2>(_1758._m0[_13303].z));
                float3 _13430 = (((((((float3(float2(as_type<half2>(_1758._m0[_13206].x)), _13315.x) * 0.2820949852466583251953125) + (float3(_13315.y, float2(as_type<half2>(_1758._m0[_13206].z))) * _11238)) + (float3(float2(as_type<half2>(_1758._m0[_13206].w)), _13324.x) * _11241)) + (float3(_13324.y, float2(as_type<half2>(_1758._m0[_13299].y))) * _11244)) + (float3(float2(as_type<half2>(_1758._m0[_13299].z)), _13333.x) * _11252)) + (float3(_13333.y, float2(as_type<half2>(_1758._m0[_13303].x))) * _11258)) + (float3(float2(as_type<half2>(_1758._m0[_13303].y)), _13342.x) * _11266)) + (float3(_13342.y, float2(as_type<half2>(_1758._m0[_13303].w))) * _11272);
                float4 _10989 = ((_10950 + float4((_12892 + (float3(float2(as_type<half2>(_1758._m0[_12731].x)), float2(as_type<half2>(_1758._m0[_12731].y)).x) * _11286)) * _12717, _12717)) + float4((_13161 + (float3(float2(as_type<half2>(_1758._m0[_13000].x)), float2(as_type<half2>(_1758._m0[_13000].y)).x) * _11286)) * _12986, _12986)) + float4((_13430 + (float3(float2(as_type<half2>(_1758._m0[_13269].x)), float2(as_type<half2>(_1758._m0[_13269].y)).x) * _11286)) * _13255, _13255);
                float _10993 = _10989.w;
                float3 _42965;
                if (_10993 > 9.9999997473787516355514526367188e-06)
                {
                    _42965 = mix(_41714, (fast::max(_10989.xyz, float3(0.0)) / float3(_10993)) * _11129.z, float3(_42810));
                }
                else
                {
                    _42965 = _41714;
                }
                _42964 = _42965;
            }
            _41724 = _7079 + ((_40518 * (_41714 - _41708)) * _40595);
        }
        else
        {
            _41724 = _7079;
        }
        float3 _41723;
        if (_453._m13.w > 0.5)
        {
            float2 _13468 = fast::clamp(floor(gl_FragCoord.xy * _453._m12.xy), float2(0.0), _453._m13.xy - float2(1.0));
            uint _13496 = uint((((fast::clamp(floor((log2(fast::max(dot(_453._m11.xyz, in.m_4043) + _453._m11.w, 9.9999999747524270787835121154785e-07)) * _453._m12.z) + _453._m12.w), 0.0, _453._m13.z - 1.0) * _453._m13.y) + _13468.y) * _453._m13.x) + _13468.x);
            uint _13498 = _13496 >> uint(2);
            uint _13500 = _13496 & 3u;
            uint _13504 = _4171._m0[_13498][_13500] & 65535u;
            uint _13506 = _4171._m0[_13498][_13500] >> uint(16);
            float3 _41725;
            _41725 = _41724;
            float3 _7196;
            spvUnsafeArray<float2, 3> _14063;
            spvUnsafeArray<float2, 3> _14064;
            spvUnsafeArray<float2, 3> _14419;
            spvUnsafeArray<float2, 3> _14420;
            for (uint _41721 = _13504; _41721 < (_13504 + _13506); _41725 = _7196, _41721++)
            {
                uint _13512 = _41721 / 3u;
                uint _13525 = (_4192._m0[_13512 >> uint(2)][_13512 & 3u] >> ((_41721 - (_13512 * 3u)) * 10u)) & 1023u;
                float3 _13542 = _4036._m0[_13525].xyz - in.m_4043;
                float _13545 = dot(_13542, _13542);
                float _13549 = _13545 * _4036._m0[_13525].w;
                float _13554 = fast::clamp(1.0 - (_13549 * _13549), 0.0, 1.0);
                float3 _13559 = _13542 * rsqrt(fast::max(_13545, 9.9999999392252902907785028219223e-09));
                float _13577 = fast::clamp((dot(-_13559, _4078._m0[_13525].xyz) * _4070._m0[_13525].w) + _4078._m0[_13525].w, 0.0, 1.0);
                float3 _13590 = _4070._m0[_13525].xyz * ((((_13554 * _13554) * _13577) * _13577) / fast::max(_13545, 9.9999997473787516355514526367188e-05));
                float3 _42767;
                if (_6930)
                {
                    float _42704;
                    do
                    {
                        uint _13628 = uint(_453._m21.z);
                        if (_13525 < _13628)
                        {
                            float _13650 = _453._m26[_13525].z * fast::max((_453._m15[_13525] * float4(in.m_4043, 1.0)).w, 0.0);
                            float4 _13674 = _453._m15[_13525] * float4((in.m_4043 + (_6925 * (_13650 * _453._m25.x))) + (_13559 * (_13650 * _453._m25.y)), 1.0);
                            float _13676 = _13674.w;
                            if (_13676 <= 0.0)
                            {
                                _42704 = 1.0;
                                break;
                            }
                            float3 _13685 = _13674.xyz / float3(_13676);
                            float _13687 = _13685.x;
                            bool _13688 = _13687 < 0.0;
                            bool _13695;
                            if (!_13688)
                            {
                                _13695 = _13687 > 1.0;
                            }
                            else
                            {
                                _13695 = _13688;
                            }
                            bool _13702;
                            if (!_13695)
                            {
                                _13702 = _13685.y < 0.0;
                            }
                            else
                            {
                                _13702 = _13695;
                            }
                            bool _13709;
                            if (!_13702)
                            {
                                _13709 = _13685.y > 1.0;
                            }
                            else
                            {
                                _13709 = _13702;
                            }
                            bool _13716;
                            if (!_13709)
                            {
                                _13716 = _13685.z > 1.0;
                            }
                            else
                            {
                                _13716 = _13709;
                            }
                            if (_13716)
                            {
                                _42704 = 1.0;
                                break;
                            }
                            float _13722 = _13685.z;
                            float2 _13895 = _453._m26[_13525].xy + (_13685.xy * _453._m23.zw);
                            float2 _13908 = _453._m22.xy * 0.5;
                            float4 _13921 = float4(_453._m26[_13525].xy + _13908, (_453._m26[_13525].xy + _453._m23.zw) - _13908);
                            float _42702;
                            do
                            {
                                int _13938 = int(_453._m25.z);
                                if (_13938 > 0)
                                {
                                    float2 _13972 = _453._m22.xy * _453._m25.w;
                                    float _13974 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _13982 = 1.0 / float(_13938);
                                    float _42700;
                                    float _42701;
                                    float2 _42703;
                                    _42703 = float2(cos(_13974), sin(_13974));
                                    _42701 = 0.0;
                                    _42700 = 0.0;
                                    for (int _42699 = 0; _42699 < _13938; )
                                    {
                                        float _13993 = (float(_42699) + 0.5) * _13982;
                                        float2 _13997 = _42703 * sqrt(_13993);
                                        float _14000 = 1.0 - (0.5 * _13993);
                                        _42703 = float2((_42703.x * (-0.7373688220977783203125)) - (_42703.y * 0.675490319728851318359375), (_42703.x * 0.675490319728851318359375) + (_42703.y * (-0.7373688220977783203125)));
                                        _42701 += _14000;
                                        _42700 += (_14000 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_13895 + (_13997 * _13972), _13921.xy, _13921.zw), _13722).xy, _13722));
                                        _42699++;
                                        continue;
                                    }
                                    _42702 = _42700 / _42701;
                                    break;
                                }
                                float _42698;
                                do
                                {
                                    int _14079 = int(_453._m22.z);
                                    if (_14079 <= 0)
                                    {
                                        float2 _14089 = fast::clamp(_13895, _13921.xy, _13921.zw);
                                        _42698 = spvDepthCast(_473).sample_compare(_473Smplr, float3(_14089, _13722).xy, _13722);
                                        break;
                                    }
                                    float2 _14102 = (_13895 / _453._m22.xy) + float2(0.5);
                                    float2 _14103 = floor(_14102);
                                    float2 _14108 = _14102 - _14103;
                                    float2 _14111 = _14103 - float2(0.5);
                                    bool _14115 = _14079 == 1;
                                    if (_14115)
                                    {
                                        float2 _14118 = _14108 * 2.0;
                                        _14063[0] = float2(3.0) - _14118;
                                        _14063[1] = float2(1.0) + _14118;
                                        _14064[0] = ((float2(2.0) - _14108) / _14063[0]) - float2(1.0);
                                        _14064[1] = (_14108 / _14063[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _14145 = _14108 * 3.0;
                                        _14063[0] = float2(4.0) - _14145;
                                        _14063[1] = float2(7.0);
                                        _14063[2] = float2(1.0) + _14145;
                                        _14064[0] = ((float2(3.0) - (_14108 * 2.0)) / _14063[0]) - float2(2.0);
                                        _14064[1] = (float2(3.0) + _14108) / _14063[1];
                                        _14064[2] = (_14108 / _14063[2]) + float2(2.0);
                                    }
                                    int _43207 = _14115 ? 2 : 3;
                                    int _42688;
                                    float _42691;
                                    _42691 = 0.0;
                                    _42688 = 0;
                                    float _42697;
                                    for (; _42688 < _43207; _42691 = _42697, _42688++)
                                    {
                                        _42697 = _42691;
                                        for (int _42694 = 0; _42694 < _43207; )
                                        {
                                            _42697 += ((_14063[_42694].x * _14063[_42688].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_14111 + float2(_14064[_42694].x, _14064[_42688].y)), _13921.xy, _13921.zw), _13722).xy, _13722));
                                            _42694++;
                                            continue;
                                        }
                                    }
                                    _42698 = _42691 * (_14115 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _42702 = _42698;
                                break;
                            } while(false);
                            _42704 = _42702;
                            break;
                        }
                        uint _13734 = _13525 - _13628;
                        if (_13734 >= uint(_453._m21.w))
                        {
                            _42704 = 1.0;
                            break;
                        }
                        float _13755 = _453._m27[_13734].w * length(in.m_4043 - _453._m27[_13734].xyz);
                        float3 _13773 = ((in.m_4043 + (_6925 * (_13755 * _453._m25.x))) + (_13559 * (_13755 * _453._m25.y))) - _453._m27[_13734].xyz;
                        float3 _13775 = abs(_13773);
                        float _13777 = _13775.x;
                        float _13779 = _13775.y;
                        bool _13780 = _13777 >= _13779;
                        bool _13788;
                        if (_13780)
                        {
                            _13788 = _13777 >= _13775.z;
                        }
                        else
                        {
                            _13788 = _13780;
                        }
                        float _42668;
                        int _42670;
                        if (_13788)
                        {
                            _42670 = (_13773.x > 0.0) ? 0 : 1;
                            _42668 = _13777;
                        }
                        else
                        {
                            float _13800 = _13775.z;
                            bool _13801 = _13779 >= _13800;
                            int _42671;
                            if (_13801)
                            {
                                _42671 = (_13773.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _42671 = (_13773.z > 0.0) ? 4 : 5;
                            }
                            _42670 = _42671;
                            _42668 = _13801 ? _13779 : _13800;
                        }
                        if (_42668 <= 0.0)
                        {
                            _42704 = 1.0;
                            break;
                        }
                        float2 _13838 = float2(dot(_13773, _1435[_42670]), dot(_13773, _1444[_42670])) / float2(_42668 * _453._m24.z);
                        float _13845 = _453._m28[_13734].z + (_453._m28[_13734].w / _42668);
                        if (_13845 > 1.0)
                        {
                            _42704 = 1.0;
                            break;
                        }
                        float2 _13863 = _453._m28[_13734].xy + (float2(float(spvSMod(_42670, 3)), float(_42670 / 3)) * _453._m24.xy);
                        float2 _14251 = _13863 + (float2(0.5 + (0.5 * _13838.x), 0.5 - (0.5 * _13838.y)) * _453._m24.xy);
                        float2 _14264 = _453._m22.xy * 0.5;
                        float4 _14277 = float4(_13863 + _14264, (_13863 + _453._m24.xy) - _14264);
                        float _42686;
                        do
                        {
                            int _14294 = int(_453._m25.z);
                            if (_14294 > 0)
                            {
                                float2 _14328 = _453._m22.xy * _453._m25.w;
                                float _14330 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _14338 = 1.0 / float(_14294);
                                float _42684;
                                float _42685;
                                float2 _42687;
                                _42687 = float2(cos(_14330), sin(_14330));
                                _42685 = 0.0;
                                _42684 = 0.0;
                                for (int _42683 = 0; _42683 < _14294; )
                                {
                                    float _14349 = (float(_42683) + 0.5) * _14338;
                                    float2 _14353 = _42687 * sqrt(_14349);
                                    float _14356 = 1.0 - (0.5 * _14349);
                                    _42687 = float2((_42687.x * (-0.7373688220977783203125)) - (_42687.y * 0.675490319728851318359375), (_42687.x * 0.675490319728851318359375) + (_42687.y * (-0.7373688220977783203125)));
                                    _42685 += _14356;
                                    _42684 += (_14356 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_14251 + (_14353 * _14328), _14277.xy, _14277.zw), _13845).xy, _13845));
                                    _42683++;
                                    continue;
                                }
                                _42686 = _42684 / _42685;
                                break;
                            }
                            float _42682;
                            do
                            {
                                int _14435 = int(_453._m22.z);
                                if (_14435 <= 0)
                                {
                                    _42682 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_14251, _14277.xy, _14277.zw), _13845).xy, _13845);
                                    break;
                                }
                                float2 _14458 = (_14251 / _453._m22.xy) + float2(0.5);
                                float2 _14459 = floor(_14458);
                                float2 _14464 = _14458 - _14459;
                                float2 _14467 = _14459 - float2(0.5);
                                bool _14471 = _14435 == 1;
                                if (_14471)
                                {
                                    float2 _14474 = _14464 * 2.0;
                                    _14419[0] = float2(3.0) - _14474;
                                    _14419[1] = float2(1.0) + _14474;
                                    _14420[0] = ((float2(2.0) - _14464) / _14419[0]) - float2(1.0);
                                    _14420[1] = (_14464 / _14419[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14501 = _14464 * 3.0;
                                    _14419[0] = float2(4.0) - _14501;
                                    _14419[1] = float2(7.0);
                                    _14419[2] = float2(1.0) + _14501;
                                    _14420[0] = ((float2(3.0) - (_14464 * 2.0)) / _14419[0]) - float2(2.0);
                                    _14420[1] = (float2(3.0) + _14464) / _14419[1];
                                    _14420[2] = (_14464 / _14419[2]) + float2(2.0);
                                }
                                int _43210 = _14471 ? 2 : 3;
                                int _42672;
                                float _42675;
                                _42675 = 0.0;
                                _42672 = 0;
                                float _42681;
                                for (; _42672 < _43210; _42675 = _42681, _42672++)
                                {
                                    _42681 = _42675;
                                    for (int _42678 = 0; _42678 < _43210; )
                                    {
                                        _42681 += ((_14419[_42678].x * _14419[_42672].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_14467 + float2(_14420[_42678].x, _14420[_42672].y)), _14277.xy, _14277.zw), _13845).xy, _13845));
                                        _42678++;
                                        continue;
                                    }
                                }
                                _42682 = _42675 * (_14471 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _42686 = _42682;
                            break;
                        } while(false);
                        _42704 = _42686;
                        break;
                    } while(false);
                    _42767 = _13590 * _42704;
                }
                else
                {
                    _42767 = _13590;
                }
                float _7167 = dot(_40536, _13559);
                _7196 = _41725 + (((_40518 * fast::max(_7167, 0.0)) * _42767) + (_42767 * ((powr(fast::max(dot(_40536, fast::normalize(_13559 + _6914)), 0.0), _3353._m1.w) * _3353._m1.z) * step(0.0, _7167))));
            }
            _41723 = _41725;
        }
        else
        {
            _41723 = _41724;
        }
        _42354 = float3(0.0);
        _41722 = _41723;
    }
    else
    {
        float4 _40379;
        if (_6593)
        {
            float4 _40363;
            if (_39612.x > 0.0)
            {
                _40363 = _6993.sample(_3010, _39631, gradient2d(_39650.xy, _39650.zw)) * _39612.x;
            }
            else
            {
                _40363 = float4(0.0);
            }
            float4 _40377;
            if (_39612.y > 0.0)
            {
                _40377 = _40363 + (_6993.sample(_3010, _39675, gradient2d(_39695.xy, _39695.zw)) * _39612.y);
            }
            else
            {
                _40377 = _40363;
            }
            float4 _40378;
            if (_39612.z > 0.0)
            {
                _40378 = _40377 + (_6993.sample(_3010, _39722, gradient2d(_39744.xy, _39744.zw)) * _39612.z);
            }
            else
            {
                _40378 = _40377;
            }
            _40379 = _40378;
        }
        else
        {
            _40379 = _6993.sample(_3010, _6589);
        }
        float _7219 = fast::clamp(_3353._m4.x * _40379.z, 0.0, 1.0);
        float _7226 = fast::clamp(_3353._m4.y * _40379.y, 0.04500000178813934326171875, 1.0);
        float _40596;
        float _40597;
        if (_40396 > 0.0)
        {
            _40597 = mix(_7219, _40461.y, _40396);
            _40596 = mix(_7226, fast::max(_40461.x, 0.04500000178813934326171875), _40396);
        }
        else
        {
            _40597 = _7219;
            _40596 = _7226;
        }
        float3 _41726;
        float3 _42363;
        if (_4287._m1.z > 0.5)
        {
            float2 _14765 = (in.m_6013 - float2(0.5)) * 2.0;
            float _14767 = length(_14765);
            bool _14773 = _14767 > 1.0;
            float2 _41362;
            if (_14773)
            {
                _41362 = _14765 / float2(_14767);
            }
            else
            {
                _41362 = _14765;
            }
            float3 _15272;
            float3 _41363;
            do
            {
                float _15232 = asin(fast::min(length(_41362), 1.0));
                float _15235 = asin(fast::clamp(_4287._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _15239 = fast::min(_15232 / _15235, 1.0);
                float _15243 = 1.0 - (_15239 * _15239);
                float _15255 = precise::atan2(_41362.y, _41362.x + 9.999999717180685365747194737196e-10);
                float _15257 = sin(_15232);
                float _15259 = cos(_15255);
                float _15264 = sin(_15255);
                float _15267 = cos(_15232);
                float3 _15268 = float3(_15257 * _15259, _15257 * _15264, _15267);
                float _15271 = 1.0 + ((0.07999999821186065673828125 * _15243) * _15243);
                _15272 = _15268 * _15271;
                if (_15232 >= _15235)
                {
                    _41363 = _15268;
                    break;
                }
                _41363 = fast::normalize(_15268 + ((float3(_15267 * _15259, _15267 * _15264, -_15257) * (((0.319999992847442626953125 * _15239) * _15243) / _15235)) / float3(_15271)));
                break;
            } while(false);
            float3 _41364;
            if (_14773)
            {
                _41364 = float3(_41363.xy, -_41363.z);
            }
            else
            {
                _41364 = _41363;
            }
            float3 _41367;
            float3 _41368;
            float3 _41369;
            if (dot(in.m_3428.xyz, in.m_3428.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _14809 = fast::normalize(cross(_6925, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _41369 = _6925;
                _41368 = _14809;
                _41367 = cross(_14809, _6925);
            }
            else
            {
                float3 _14815 = fast::normalize(in.m_3428.xyz);
                float3 _14821 = _6925 - (_14815 * _41364.x);
                float _14823 = length(_14821);
                float2 _14831 = _41364.yz / float2(fast::max(length(_41364.yz), 9.9999999747524270787835121154785e-07));
                float3 _41365;
                if (_14823 > 9.9999999747524270787835121154785e-07)
                {
                    _41365 = _14821 / float3(_14823);
                }
                else
                {
                    _41365 = _6925;
                }
                float3 _14845 = cross(_14815, _41365);
                float _14847 = _14831.x;
                float _14851 = _14831.y;
                _41369 = (_41365 * _14851) + (_14845 * _14847);
                _41368 = (_41365 * _14847) - (_14845 * _14851);
                _41367 = _14815;
            }
            float _14877 = 1.08000004291534423828125 - _4287._m6.z;
            bool _14879 = _14767 < 1.0;
            bool _14886;
            if (_14879)
            {
                _14886 = _15272.z > _14877;
            }
            else
            {
                _14886 = _14879;
            }
            float3 _41374;
            float _41378;
            float _41380;
            if (_14886)
            {
                float3 _14891 = refract(-float3(dot(_6914, _41367), dot(_6914, _41368), dot(_6914, _41369)), _41364, 0.7485029697418212890625);
                float _14894 = _14891.z;
                float2 _41373;
                if (_14894 < (-0.001000000047497451305389404296875))
                {
                    _41373 = _15272.xy + (_14891.xy * ((_14877 - _15272.z) / _14894));
                }
                else
                {
                    _41373 = _14765;
                }
                float _14916 = length(_41373);
                float _14917 = smoothstep(_4287._m4.w - 0.0350000001490116119384765625, _4287._m4.w + 0.014999999664723873138427734375, _14916);
                float _15329 = _14916 / _4287._m4.w;
                float _15335 = precise::atan2(_41373.y, _41373.x + 9.999999717180685365747194737196e-10);
                float2 _15340 = float2(cos(_15335), sin(_15335));
                float3 _15347 = float3(_15340 * 26.0, _15329 * 2.2000000476837158203125);
                float3 _15432 = floor(_15347);
                float3 _15435 = _15347 - _15432;
                float3 _15443 = (_15435 * _15435) * (float3(3.0) - (_15435 * 2.0));
                uint3 _15510 = uint3(int3(_15432));
                uint _15523 = (((_15510.x * 1597334677u) ^ (_15510.y * 3812015801u)) ^ (_15510.z * 2798796415u)) * 1597334677u;
                uint3 _15538 = uint3(int3(_15432 + float3(1.0, 0.0, 0.0)));
                uint _15551 = (((_15538.x * 1597334677u) ^ (_15538.y * 3812015801u)) ^ (_15538.z * 2798796415u)) * 1597334677u;
                float _15452 = _15443.x;
                uint3 _15566 = uint3(int3(_15432 + float3(0.0, 1.0, 0.0)));
                uint _15579 = (((_15566.x * 1597334677u) ^ (_15566.y * 3812015801u)) ^ (_15566.z * 2798796415u)) * 1597334677u;
                uint3 _15594 = uint3(int3(_15432 + float3(1.0, 1.0, 0.0)));
                uint _15607 = (((_15594.x * 1597334677u) ^ (_15594.y * 3812015801u)) ^ (_15594.z * 2798796415u)) * 1597334677u;
                float _15468 = _15443.y;
                uint3 _15622 = uint3(int3(_15432 + float3(0.0, 0.0, 1.0)));
                uint _15635 = (((_15622.x * 1597334677u) ^ (_15622.y * 3812015801u)) ^ (_15622.z * 2798796415u)) * 1597334677u;
                uint3 _15650 = uint3(int3(_15432 + float3(1.0, 0.0, 1.0)));
                uint _15663 = (((_15650.x * 1597334677u) ^ (_15650.y * 3812015801u)) ^ (_15650.z * 2798796415u)) * 1597334677u;
                uint3 _15678 = uint3(int3(_15432 + float3(0.0, 1.0, 1.0)));
                uint _15691 = (((_15678.x * 1597334677u) ^ (_15678.y * 3812015801u)) ^ (_15678.z * 2798796415u)) * 1597334677u;
                uint3 _15706 = uint3(int3(_15432 + float3(1.0)));
                uint _15719 = (((_15706.x * 1597334677u) ^ (_15706.y * 3812015801u)) ^ (_15706.z * 2798796415u)) * 1597334677u;
                float3 _15357 = float3(_15340 * 61.0, (_15329 * 4.0) + 7.0);
                float3 _15745 = floor(_15357);
                float3 _15748 = _15357 - _15745;
                float3 _15756 = (_15748 * _15748) * (float3(3.0) - (_15748 * 2.0));
                uint3 _15823 = uint3(int3(_15745));
                uint _15836 = (((_15823.x * 1597334677u) ^ (_15823.y * 3812015801u)) ^ (_15823.z * 2798796415u)) * 1597334677u;
                uint3 _15851 = uint3(int3(_15745 + float3(1.0, 0.0, 0.0)));
                uint _15864 = (((_15851.x * 1597334677u) ^ (_15851.y * 3812015801u)) ^ (_15851.z * 2798796415u)) * 1597334677u;
                float _15765 = _15756.x;
                uint3 _15879 = uint3(int3(_15745 + float3(0.0, 1.0, 0.0)));
                uint _15892 = (((_15879.x * 1597334677u) ^ (_15879.y * 3812015801u)) ^ (_15879.z * 2798796415u)) * 1597334677u;
                uint3 _15907 = uint3(int3(_15745 + float3(1.0, 1.0, 0.0)));
                uint _15920 = (((_15907.x * 1597334677u) ^ (_15907.y * 3812015801u)) ^ (_15907.z * 2798796415u)) * 1597334677u;
                float _15781 = _15756.y;
                uint3 _15935 = uint3(int3(_15745 + float3(0.0, 0.0, 1.0)));
                uint _15948 = (((_15935.x * 1597334677u) ^ (_15935.y * 3812015801u)) ^ (_15935.z * 2798796415u)) * 1597334677u;
                uint3 _15963 = uint3(int3(_15745 + float3(1.0, 0.0, 1.0)));
                uint _15976 = (((_15963.x * 1597334677u) ^ (_15963.y * 3812015801u)) ^ (_15963.z * 2798796415u)) * 1597334677u;
                uint3 _15991 = uint3(int3(_15745 + float3(0.0, 1.0, 1.0)));
                uint _16004 = (((_15991.x * 1597334677u) ^ (_15991.y * 3812015801u)) ^ (_15991.z * 2798796415u)) * 1597334677u;
                uint3 _16019 = uint3(int3(_15745 + float3(1.0)));
                uint _16032 = (((_16019.x * 1597334677u) ^ (_16019.y * 3812015801u)) ^ (_16019.z * 2798796415u)) * 1597334677u;
                float3 _15368 = float3(_15340 * 9.0, (_15329 * 7.0) + 3.0);
                float3 _16058 = floor(_15368);
                float3 _16061 = _15368 - _16058;
                float3 _16069 = (_16061 * _16061) * (float3(3.0) - (_16061 * 2.0));
                uint3 _16136 = uint3(int3(_16058));
                uint _16149 = (((_16136.x * 1597334677u) ^ (_16136.y * 3812015801u)) ^ (_16136.z * 2798796415u)) * 1597334677u;
                uint3 _16164 = uint3(int3(_16058 + float3(1.0, 0.0, 0.0)));
                uint _16177 = (((_16164.x * 1597334677u) ^ (_16164.y * 3812015801u)) ^ (_16164.z * 2798796415u)) * 1597334677u;
                float _16078 = _16069.x;
                uint3 _16192 = uint3(int3(_16058 + float3(0.0, 1.0, 0.0)));
                uint _16205 = (((_16192.x * 1597334677u) ^ (_16192.y * 3812015801u)) ^ (_16192.z * 2798796415u)) * 1597334677u;
                uint3 _16220 = uint3(int3(_16058 + float3(1.0, 1.0, 0.0)));
                uint _16233 = (((_16220.x * 1597334677u) ^ (_16220.y * 3812015801u)) ^ (_16220.z * 2798796415u)) * 1597334677u;
                float _16094 = _16069.y;
                uint3 _16248 = uint3(int3(_16058 + float3(0.0, 0.0, 1.0)));
                uint _16261 = (((_16248.x * 1597334677u) ^ (_16248.y * 3812015801u)) ^ (_16248.z * 2798796415u)) * 1597334677u;
                uint3 _16276 = uint3(int3(_16058 + float3(1.0, 0.0, 1.0)));
                uint _16289 = (((_16276.x * 1597334677u) ^ (_16276.y * 3812015801u)) ^ (_16276.z * 2798796415u)) * 1597334677u;
                uint3 _16304 = uint3(int3(_16058 + float3(0.0, 1.0, 1.0)));
                uint _16317 = (((_16304.x * 1597334677u) ^ (_16304.y * 3812015801u)) ^ (_16304.z * 2798796415u)) * 1597334677u;
                uint3 _16332 = uint3(int3(_16058 + float3(1.0)));
                uint _16345 = (((_16332.x * 1597334677u) ^ (_16332.y * 3812015801u)) ^ (_16332.z * 2798796415u)) * 1597334677u;
                float _15372 = 1.10000002384185791015625 * ((mix(mix(mix(float((_15523 ^ (_15523 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15551 ^ (_15551 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15452), mix(float((_15579 ^ (_15579 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15607 ^ (_15607 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15452), _15468), mix(mix(float((_15635 ^ (_15635 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15663 ^ (_15663 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15452), mix(float((_15691 ^ (_15691 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15719 ^ (_15719 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15452), _15468), _15443.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_15836 ^ (_15836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15864 ^ (_15864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15765), mix(float((_15892 ^ (_15892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15920 ^ (_15920 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15765), _15781), mix(mix(float((_15948 ^ (_15948 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15976 ^ (_15976 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15765), mix(float((_16004 ^ (_16004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16032 ^ (_16032 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15765), _15781), _15756.z) * 0.3499999940395355224609375));
                float3 _15395 = mix((_4287._m4.xyz * (0.449999988079071044921875 + _15372)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_16149 ^ (_16149 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16177 ^ (_16177 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16078), mix(float((_16205 ^ (_16205 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16233 ^ (_16233 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16078), _16094), mix(mix(float((_16261 ^ (_16261 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16289 ^ (_16289 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16078), mix(float((_16317 ^ (_16317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16345 ^ (_16345 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16078), _16094), _16069.z))), (_4287._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_15329 - (_4287._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _16375 = _14765 / float2(fast::max(_14767, 9.9999997473787516355514526367188e-05));
                float3 _16383 = float3(_16375 * 6.0, (_14767 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16444 = floor(_16383);
                float3 _16447 = _16383 - _16444;
                float3 _16455 = (_16447 * _16447) * (float3(3.0) - (_16447 * 2.0));
                uint3 _16522 = uint3(int3(_16444));
                uint _16535 = (((_16522.x * 1597334677u) ^ (_16522.y * 3812015801u)) ^ (_16522.z * 2798796415u)) * 1597334677u;
                uint3 _16550 = uint3(int3(_16444 + float3(1.0, 0.0, 0.0)));
                uint _16563 = (((_16550.x * 1597334677u) ^ (_16550.y * 3812015801u)) ^ (_16550.z * 2798796415u)) * 1597334677u;
                float _16464 = _16455.x;
                uint3 _16578 = uint3(int3(_16444 + float3(0.0, 1.0, 0.0)));
                uint _16591 = (((_16578.x * 1597334677u) ^ (_16578.y * 3812015801u)) ^ (_16578.z * 2798796415u)) * 1597334677u;
                uint3 _16606 = uint3(int3(_16444 + float3(1.0, 1.0, 0.0)));
                uint _16619 = (((_16606.x * 1597334677u) ^ (_16606.y * 3812015801u)) ^ (_16606.z * 2798796415u)) * 1597334677u;
                float _16480 = _16455.y;
                uint3 _16634 = uint3(int3(_16444 + float3(0.0, 0.0, 1.0)));
                uint _16647 = (((_16634.x * 1597334677u) ^ (_16634.y * 3812015801u)) ^ (_16634.z * 2798796415u)) * 1597334677u;
                uint3 _16662 = uint3(int3(_16444 + float3(1.0, 0.0, 1.0)));
                uint _16675 = (((_16662.x * 1597334677u) ^ (_16662.y * 3812015801u)) ^ (_16662.z * 2798796415u)) * 1597334677u;
                uint3 _16690 = uint3(int3(_16444 + float3(0.0, 1.0, 1.0)));
                uint _16703 = (((_16690.x * 1597334677u) ^ (_16690.y * 3812015801u)) ^ (_16690.z * 2798796415u)) * 1597334677u;
                uint3 _16718 = uint3(int3(_16444 + float3(1.0)));
                uint _16731 = (((_16718.x * 1597334677u) ^ (_16718.y * 3812015801u)) ^ (_16718.z * 2798796415u)) * 1597334677u;
                float3 _16392 = float3(_16375 * 15.0, (_14767 * 5.0) + 9.30000019073486328125);
                float3 _16757 = floor(_16392);
                float3 _16760 = _16392 - _16757;
                float3 _16768 = (_16760 * _16760) * (float3(3.0) - (_16760 * 2.0));
                uint3 _16835 = uint3(int3(_16757));
                uint _16848 = (((_16835.x * 1597334677u) ^ (_16835.y * 3812015801u)) ^ (_16835.z * 2798796415u)) * 1597334677u;
                uint3 _16863 = uint3(int3(_16757 + float3(1.0, 0.0, 0.0)));
                uint _16876 = (((_16863.x * 1597334677u) ^ (_16863.y * 3812015801u)) ^ (_16863.z * 2798796415u)) * 1597334677u;
                float _16777 = _16768.x;
                uint3 _16891 = uint3(int3(_16757 + float3(0.0, 1.0, 0.0)));
                uint _16904 = (((_16891.x * 1597334677u) ^ (_16891.y * 3812015801u)) ^ (_16891.z * 2798796415u)) * 1597334677u;
                uint3 _16919 = uint3(int3(_16757 + float3(1.0, 1.0, 0.0)));
                uint _16932 = (((_16919.x * 1597334677u) ^ (_16919.y * 3812015801u)) ^ (_16919.z * 2798796415u)) * 1597334677u;
                float _16793 = _16768.y;
                uint3 _16947 = uint3(int3(_16757 + float3(0.0, 0.0, 1.0)));
                uint _16960 = (((_16947.x * 1597334677u) ^ (_16947.y * 3812015801u)) ^ (_16947.z * 2798796415u)) * 1597334677u;
                uint3 _16975 = uint3(int3(_16757 + float3(1.0, 0.0, 1.0)));
                uint _16988 = (((_16975.x * 1597334677u) ^ (_16975.y * 3812015801u)) ^ (_16975.z * 2798796415u)) * 1597334677u;
                uint3 _17003 = uint3(int3(_16757 + float3(0.0, 1.0, 1.0)));
                uint _17016 = (((_17003.x * 1597334677u) ^ (_17003.y * 3812015801u)) ^ (_17003.z * 2798796415u)) * 1597334677u;
                uint3 _17031 = uint3(int3(_16757 + float3(1.0)));
                uint _17044 = (((_17031.x * 1597334677u) ^ (_17031.y * 3812015801u)) ^ (_17031.z * 2798796415u)) * 1597334677u;
                float _16409 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_16848 ^ (_16848 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16876 ^ (_16876 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16777), mix(float((_16904 ^ (_16904 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16932 ^ (_16932 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16777), _16793), mix(mix(float((_16960 ^ (_16960 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16988 ^ (_16988 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16777), mix(float((_17016 ^ (_17016 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17044 ^ (_17044 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16777), _16793), _16768.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _14767);
                float _16418 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16535 ^ (_16535 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16563 ^ (_16563 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16464), mix(float((_16591 ^ (_16591 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16619 ^ (_16619 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16464), _16480), mix(mix(float((_16647 ^ (_16647 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16675 ^ (_16675 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16464), mix(float((_16703 ^ (_16703 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16731 ^ (_16731 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16464), _16480), _16455.z)) - 1.0), 24.0) + _16409) * smoothstep(_4287._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _14767);
                _41380 = _14917;
                _41378 = 1.0 - _14917;
                _41374 = mix(mix(float3(0.0040000001899898052215576171875), _15395 * (1.0 - ((_4287._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _15329))), float3(smoothstep(_4287._m5.w - 0.02500000037252902984619140625, _4287._m5.w + 0.02500000037252902984619140625, _15329))), mix(_4287._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _14767))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16418 * _4287._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4287._m6.x)), float3(_14917));
            }
            else
            {
                float2 _17074 = _14765 / float2(fast::max(_14767, 9.9999997473787516355514526367188e-05));
                float3 _17082 = float3(_17074 * 6.0, (_14767 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17143 = floor(_17082);
                float3 _17146 = _17082 - _17143;
                float3 _17154 = (_17146 * _17146) * (float3(3.0) - (_17146 * 2.0));
                uint3 _17221 = uint3(int3(_17143));
                uint _17234 = (((_17221.x * 1597334677u) ^ (_17221.y * 3812015801u)) ^ (_17221.z * 2798796415u)) * 1597334677u;
                uint3 _17249 = uint3(int3(_17143 + float3(1.0, 0.0, 0.0)));
                uint _17262 = (((_17249.x * 1597334677u) ^ (_17249.y * 3812015801u)) ^ (_17249.z * 2798796415u)) * 1597334677u;
                float _17163 = _17154.x;
                uint3 _17277 = uint3(int3(_17143 + float3(0.0, 1.0, 0.0)));
                uint _17290 = (((_17277.x * 1597334677u) ^ (_17277.y * 3812015801u)) ^ (_17277.z * 2798796415u)) * 1597334677u;
                uint3 _17305 = uint3(int3(_17143 + float3(1.0, 1.0, 0.0)));
                uint _17318 = (((_17305.x * 1597334677u) ^ (_17305.y * 3812015801u)) ^ (_17305.z * 2798796415u)) * 1597334677u;
                float _17179 = _17154.y;
                uint3 _17333 = uint3(int3(_17143 + float3(0.0, 0.0, 1.0)));
                uint _17346 = (((_17333.x * 1597334677u) ^ (_17333.y * 3812015801u)) ^ (_17333.z * 2798796415u)) * 1597334677u;
                uint3 _17361 = uint3(int3(_17143 + float3(1.0, 0.0, 1.0)));
                uint _17374 = (((_17361.x * 1597334677u) ^ (_17361.y * 3812015801u)) ^ (_17361.z * 2798796415u)) * 1597334677u;
                uint3 _17389 = uint3(int3(_17143 + float3(0.0, 1.0, 1.0)));
                uint _17402 = (((_17389.x * 1597334677u) ^ (_17389.y * 3812015801u)) ^ (_17389.z * 2798796415u)) * 1597334677u;
                uint3 _17417 = uint3(int3(_17143 + float3(1.0)));
                uint _17430 = (((_17417.x * 1597334677u) ^ (_17417.y * 3812015801u)) ^ (_17417.z * 2798796415u)) * 1597334677u;
                float3 _17091 = float3(_17074 * 15.0, (_14767 * 5.0) + 9.30000019073486328125);
                float3 _17456 = floor(_17091);
                float3 _17459 = _17091 - _17456;
                float3 _17467 = (_17459 * _17459) * (float3(3.0) - (_17459 * 2.0));
                uint3 _17534 = uint3(int3(_17456));
                uint _17547 = (((_17534.x * 1597334677u) ^ (_17534.y * 3812015801u)) ^ (_17534.z * 2798796415u)) * 1597334677u;
                uint3 _17562 = uint3(int3(_17456 + float3(1.0, 0.0, 0.0)));
                uint _17575 = (((_17562.x * 1597334677u) ^ (_17562.y * 3812015801u)) ^ (_17562.z * 2798796415u)) * 1597334677u;
                float _17476 = _17467.x;
                uint3 _17590 = uint3(int3(_17456 + float3(0.0, 1.0, 0.0)));
                uint _17603 = (((_17590.x * 1597334677u) ^ (_17590.y * 3812015801u)) ^ (_17590.z * 2798796415u)) * 1597334677u;
                uint3 _17618 = uint3(int3(_17456 + float3(1.0, 1.0, 0.0)));
                uint _17631 = (((_17618.x * 1597334677u) ^ (_17618.y * 3812015801u)) ^ (_17618.z * 2798796415u)) * 1597334677u;
                float _17492 = _17467.y;
                uint3 _17646 = uint3(int3(_17456 + float3(0.0, 0.0, 1.0)));
                uint _17659 = (((_17646.x * 1597334677u) ^ (_17646.y * 3812015801u)) ^ (_17646.z * 2798796415u)) * 1597334677u;
                uint3 _17674 = uint3(int3(_17456 + float3(1.0, 0.0, 1.0)));
                uint _17687 = (((_17674.x * 1597334677u) ^ (_17674.y * 3812015801u)) ^ (_17674.z * 2798796415u)) * 1597334677u;
                uint3 _17702 = uint3(int3(_17456 + float3(0.0, 1.0, 1.0)));
                uint _17715 = (((_17702.x * 1597334677u) ^ (_17702.y * 3812015801u)) ^ (_17702.z * 2798796415u)) * 1597334677u;
                uint3 _17730 = uint3(int3(_17456 + float3(1.0)));
                uint _17743 = (((_17730.x * 1597334677u) ^ (_17730.y * 3812015801u)) ^ (_17730.z * 2798796415u)) * 1597334677u;
                float _17108 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17547 ^ (_17547 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17575 ^ (_17575 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17476), mix(float((_17603 ^ (_17603 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17631 ^ (_17631 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17476), _17492), mix(mix(float((_17659 ^ (_17659 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17687 ^ (_17687 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17476), mix(float((_17715 ^ (_17715 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17743 ^ (_17743 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17476), _17492), _17467.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _14767);
                float _17117 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17234 ^ (_17234 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17262 ^ (_17262 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17163), mix(float((_17290 ^ (_17290 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17318 ^ (_17318 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17163), _17179), mix(mix(float((_17346 ^ (_17346 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17374 ^ (_17374 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17163), mix(float((_17402 ^ (_17402 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17430 ^ (_17430 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17163), _17179), _17154.z)) - 1.0), 24.0) + _17108) * smoothstep(_4287._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _14767);
                _41380 = 1.0;
                _41378 = 0.0;
                _41374 = mix(_4287._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _14767))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17117 * _4287._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4287._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4287._m4.w, _4287._m4.w + 0.070000000298023223876953125, _14767))));
            }
            float _14977 = _14765.y;
            float _14992 = _14773 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_14765.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _14977)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_14977))));
            float _14994 = mix(1.0, _14992, 0.60000002384185791015625);
            float _14997 = dot(_6925, _6907);
            float3 _15031 = mix(_6925, _41369, float3(_41378));
            float3 _15035 = reflect(-_6914, _6925);
            bool _17768 = _453._m29.x > 0.5;
            float3 _41398;
            float3 _41408;
            if (_17768)
            {
                float _17855 = _15031.x;
                float _17860 = _15031.z;
                float _17862 = (_453._m29.z * _17855) - (_453._m29.w * _17860);
                float _17864 = _15031.y;
                float _17875 = (_453._m29.w * _17855) + (_453._m29.z * _17860);
                float _17893 = 1.09254801273345947265625 * _17862;
                spvUnsafeArray<float, 9> _36991 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _17864, 0.48860299587249755859375 * _17875, 0.48860299587249755859375 * _17862, _17893 * _17864, (1.09254801273345947265625 * _17864) * _17875, 0.3153919875621795654296875 * (((3.0 * _17875) * _17875) - 1.0), _17893 * _17875, 0.546274006366729736328125 * ((_17862 * _17862) - (_17864 * _17864)) });
                spvUnsafeArray<float, 9> _17807 = _36991;
                float3 _41383;
                _41383 = float3(0.0);
                for (int _41382 = 0; _41382 < 9; )
                {
                    _41383 += (_3008.read(uint2((int2(496, 256) + int2(_41382, 0))), 0).xyz * _17807[_41382]);
                    _41382++;
                    continue;
                }
                float _17988 = _15035.x;
                float _17993 = _15035.z;
                float2 _18025 = float2((precise::atan2((_453._m29.z * _17988) - (_453._m29.w * _17993), -((_453._m29.w * _17988) + (_453._m29.z * _17993))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15035.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _18046 = (_18025 * float2(512.0, 256.0)) - float2(0.5);
                float2 _18048 = floor(_18046);
                float2 _18051 = _18046 - _18048;
                int _18054 = int(_18048.x);
                int _18057 = int(_18048.y);
                int _41384;
                if (_18054 < 0)
                {
                    _41384 = _18054 + 512;
                }
                else
                {
                    _41384 = _18054;
                }
                int _41385;
                if (_41384 >= 512)
                {
                    _41385 = _41384 - 512;
                }
                else
                {
                    _41385 = _41384;
                }
                int _18077 = _41385 + 1;
                int _43211 = (_18077 == 512) ? 0 : _18077;
                int _18092 = min((_18057 + 1), 255);
                int _18094 = max(_18057, 0);
                float3 _18147 = float3(_18051.x);
                float2 _18179 = (_18025 * float2(256.0, 128.0)) - float2(0.5);
                float2 _18181 = floor(_18179);
                float2 _18184 = _18179 - _18181;
                int _18187 = int(_18181.x);
                int _18190 = int(_18181.y);
                int _41391;
                if (_18187 < 0)
                {
                    _41391 = _18187 + 256;
                }
                else
                {
                    _41391 = _18187;
                }
                int _41392;
                if (_41391 >= 256)
                {
                    _41392 = _41391 - 256;
                }
                else
                {
                    _41392 = _41391;
                }
                int _18210 = _41392 + 1;
                int _43212 = (_18210 == 256) ? 0 : _18210;
                int _18225 = min((_18190 + 1), 127);
                int _18227 = max(_18190, 0);
                float3 _18280 = float3(_18184.x);
                _41408 = mix(mix(mix(_3008.read(uint2(int2(_41385, _18094)), 0).xyz, _3008.read(uint2(int2(_43211, _18094)), 0).xyz, _18147), mix(_3008.read(uint2(int2(_41385, _18092)), 0).xyz, _3008.read(uint2(int2(_43211, _18092)), 0).xyz, _18147), float3(_18051.y)), mix(mix(_3008.read(uint2((int2(0, 256) + int2(_41392, _18227))), 0).xyz, _3008.read(uint2((int2(0, 256) + int2(_43212, _18227))), 0).xyz, _18280), mix(_3008.read(uint2((int2(0, 256) + int2(_41392, _18225))), 0).xyz, _3008.read(uint2((int2(0, 256) + int2(_43212, _18225))), 0).xyz, _18280), float3(_18184.y)), float3(0.3499999940395355224609375)) * _453._m29.y;
                _41398 = fast::max(_41383, float3(0.0)) * _453._m29.y;
            }
            else
            {
                float3 _18308 = mix(_453._m9.xyz, _453._m8.xyz, float3((_15031.y * 0.5) + 0.5)) * _453._m8.w;
                _41408 = mix(mix(_453._m9.xyz, _453._m8.xyz, float3((_15035.y * 0.5) + 0.5)) * _453._m8.w, _18308, float3(0.070000000298023223876953125));
                _41398 = _18308;
            }
            float3 _41499;
            if (_453._m34.y > 0.5)
            {
                int _18445 = int(_453._m34.y);
                int _18448 = int(_453._m34.x);
                float3 _41406;
                _41406 = _41398;
                float3 _42942;
                for (int _41405 = 0; _41405 < _18445; _41406 = _42942, _41405++)
                {
                    int _18460 = 8 * (_18448 + _41405);
                    float4 _18669 = as_type<float4>(_1758._m0[_18460 + 3]);
                    float4 _18713 = as_type<float4>(_1758._m0[_18460]);
                    float4 _18719 = as_type<float4>(_1758._m0[_18460 + 1]);
                    float4 _18725 = as_type<float4>(_1758._m0[_18460 + 2]);
                    float3 _18687 = _18713.xyz;
                    float _18691 = _18713.w;
                    float3 _18694 = _18719.xyz;
                    float _18698 = _18719.w;
                    float3 _18701 = _18725.xyz;
                    float _18705 = _18725.w;
                    float3 _18707 = float3(dot(_18687, in.m_4043) + _18691, dot(_18694, in.m_4043) + _18698, dot(_18701, in.m_4043) + _18705);
                    float3 _18469 = _18669.xyz;
                    float _18471 = _18669.w;
                    float _41690;
                    do
                    {
                        float3 _18737 = _18469 - abs(_18707);
                        float _18745 = fast::min(_18737.x, fast::min(_18737.y, _18737.z));
                        if (_18745 <= 0.0)
                        {
                            _41690 = 0.0;
                            break;
                        }
                        if (_18471 <= 0.0)
                        {
                            _41690 = 1.0;
                            break;
                        }
                        float _18757 = fast::min(_18745 / _18471, 1.0);
                        _41690 = (_18757 * _18757) * (3.0 - (2.0 * _18757));
                        break;
                    } while(false);
                    if (_41690 <= 0.0)
                    {
                        _42942 = _41406;
                        continue;
                    }
                    float3 _18480 = as_type<float4>(_1758._m0[_18460 + 4]).xyz;
                    float4 _18778 = as_type<float4>(_1758._m0[_18460 + 5]);
                    int _18784 = int(((device uint*)&_1758._m0[_18460 + 6])[0u]);
                    float _18794 = dot(_18687, _15031);
                    float _18800 = dot(_18694, _15031);
                    float _18806 = dot(_18701, _15031);
                    float3 _18807 = float3(_18794, _18800, _18806);
                    float3 _18500 = (in.m_4043 + (_15031 * _18778.x)) + (_6914 * _18778.y);
                    float3 _18519 = fast::clamp((((float3(dot(_18687, _18500) + _18691, dot(_18694, _18500) + _18698, dot(_18701, _18500) + _18705) + _18469) / fast::max(_18469 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18480) - float3(0.5), float3(0.0), _18480 - float3(1.0));
                    int3 _18521 = int3(_18480);
                    int3 _18528 = min(int3(_18519), max((_18521 - int3(2)), int3(0)));
                    float3 _18532 = _18519 - float3(_18528);
                    float _18887 = 0.48860299587249755859375 * _18800;
                    float _18890 = 0.48860299587249755859375 * _18806;
                    float _18893 = 0.48860299587249755859375 * _18794;
                    float _18898 = 1.09254801273345947265625 * _18794;
                    float _18901 = _18898 * _18800;
                    float _18907 = (1.09254801273345947265625 * _18800) * _18806;
                    float _18915 = 0.3153919875621795654296875 * (((3.0 * _18806) * _18806) - 1.0);
                    float _18921 = _18898 * _18806;
                    float _18935 = 0.546274006366729736328125 * ((_18794 * _18794) - (_18800 * _18800));
                    int3 _18954 = _18521 - int3(1);
                    int3 _18955 = min(_18528, _18954);
                    int _18960 = _18521.x;
                    int _18964 = _18521.y;
                    int _18972 = _18784 + ((_18955.x + (_18960 * (_18955.y + (_18964 * _18955.z)))) * 4);
                    float3 _18975 = float3(1.0) - _18532;
                    float3 _18993 = (((((float3(_18955) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _19003 = dot(_18993 * rsqrt(fast::max(dot(_18993, _18993), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    float _19006 = _18975.x;
                    float _19008 = _18975.y;
                    float _19009 = _19006 * _19008;
                    float _19011 = _18975.z;
                    int _19035 = _18972 + 3;
                    float _19021 = ((_19009 * _19011) * ((0.25 * (_19003 * _19003)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19035])[1u])).y > 0.5);
                    int _19065 = _18972 + 1;
                    int _19069 = _18972 + 2;
                    float2 _19081 = float2(as_type<half2>(_1758._m0[_18972].y));
                    float2 _19090 = float2(as_type<half2>(_1758._m0[_19065].x));
                    float2 _19099 = float2(as_type<half2>(_1758._m0[_19065].w));
                    float2 _19108 = float2(as_type<half2>(_1758._m0[_19069].z));
                    float3 _19196 = (((((((float3(float2(as_type<half2>(_1758._m0[_18972].x)), _19081.x) * 0.2820949852466583251953125) + (float3(_19081.y, float2(as_type<half2>(_1758._m0[_18972].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_18972].w)), _19090.x) * _18890)) + (float3(_19090.y, float2(as_type<half2>(_1758._m0[_19065].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_19065].z)), _19099.x) * _18901)) + (float3(_19099.y, float2(as_type<half2>(_1758._m0[_19069].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_19069].y)), _19108.x) * _18915)) + (float3(_19108.y, float2(as_type<half2>(_1758._m0[_19069].w))) * _18921);
                    int3 _19224 = min((_18528 + int3(1, 0, 0)), _18954);
                    int _19241 = _18784 + ((_19224.x + (_18960 * (_19224.y + (_18964 * _19224.z)))) * 4);
                    float3 _19262 = (((((float3(_19224) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _19272 = dot(_19262 * rsqrt(fast::max(dot(_19262, _19262), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    float _19275 = _18532.x;
                    float _19278 = _19275 * _19008;
                    int _19304 = _19241 + 3;
                    float _19290 = ((_19278 * _19011) * ((0.25 * (_19272 * _19272)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19304])[1u])).y > 0.5);
                    int _19334 = _19241 + 1;
                    int _19338 = _19241 + 2;
                    float2 _19350 = float2(as_type<half2>(_1758._m0[_19241].y));
                    float2 _19359 = float2(as_type<half2>(_1758._m0[_19334].x));
                    float2 _19368 = float2(as_type<half2>(_1758._m0[_19334].w));
                    float2 _19377 = float2(as_type<half2>(_1758._m0[_19338].z));
                    float3 _19465 = (((((((float3(float2(as_type<half2>(_1758._m0[_19241].x)), _19350.x) * 0.2820949852466583251953125) + (float3(_19350.y, float2(as_type<half2>(_1758._m0[_19241].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_19241].w)), _19359.x) * _18890)) + (float3(_19359.y, float2(as_type<half2>(_1758._m0[_19334].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_19334].z)), _19368.x) * _18901)) + (float3(_19368.y, float2(as_type<half2>(_1758._m0[_19338].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_19338].y)), _19377.x) * _18915)) + (float3(_19377.y, float2(as_type<half2>(_1758._m0[_19338].w))) * _18921);
                    int3 _19493 = min((_18528 + int3(0, 1, 0)), _18954);
                    int _19510 = _18784 + ((_19493.x + (_18960 * (_19493.y + (_18964 * _19493.z)))) * 4);
                    float3 _19531 = (((((float3(_19493) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _19541 = dot(_19531 * rsqrt(fast::max(dot(_19531, _19531), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    float _19546 = _18532.y;
                    float _19547 = _19006 * _19546;
                    int _19573 = _19510 + 3;
                    float _19559 = ((_19547 * _19011) * ((0.25 * (_19541 * _19541)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19573])[1u])).y > 0.5);
                    int _19603 = _19510 + 1;
                    int _19607 = _19510 + 2;
                    float2 _19619 = float2(as_type<half2>(_1758._m0[_19510].y));
                    float2 _19628 = float2(as_type<half2>(_1758._m0[_19603].x));
                    float2 _19637 = float2(as_type<half2>(_1758._m0[_19603].w));
                    float2 _19646 = float2(as_type<half2>(_1758._m0[_19607].z));
                    float3 _19734 = (((((((float3(float2(as_type<half2>(_1758._m0[_19510].x)), _19619.x) * 0.2820949852466583251953125) + (float3(_19619.y, float2(as_type<half2>(_1758._m0[_19510].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_19510].w)), _19628.x) * _18890)) + (float3(_19628.y, float2(as_type<half2>(_1758._m0[_19603].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_19603].z)), _19637.x) * _18901)) + (float3(_19637.y, float2(as_type<half2>(_1758._m0[_19607].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_19607].y)), _19646.x) * _18915)) + (float3(_19646.y, float2(as_type<half2>(_1758._m0[_19607].w))) * _18921);
                    int3 _19762 = min((_18528 + int3(1, 1, 0)), _18954);
                    int _19779 = _18784 + ((_19762.x + (_18960 * (_19762.y + (_18964 * _19762.z)))) * 4);
                    float3 _19800 = (((((float3(_19762) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _19810 = dot(_19800 * rsqrt(fast::max(dot(_19800, _19800), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    float _19816 = _19275 * _19546;
                    int _19842 = _19779 + 3;
                    float _19828 = ((_19816 * _19011) * ((0.25 * (_19810 * _19810)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19842])[1u])).y > 0.5);
                    int _19872 = _19779 + 1;
                    int _19876 = _19779 + 2;
                    float2 _19888 = float2(as_type<half2>(_1758._m0[_19779].y));
                    float2 _19897 = float2(as_type<half2>(_1758._m0[_19872].x));
                    float2 _19906 = float2(as_type<half2>(_1758._m0[_19872].w));
                    float2 _19915 = float2(as_type<half2>(_1758._m0[_19876].z));
                    float3 _20003 = (((((((float3(float2(as_type<half2>(_1758._m0[_19779].x)), _19888.x) * 0.2820949852466583251953125) + (float3(_19888.y, float2(as_type<half2>(_1758._m0[_19779].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_19779].w)), _19897.x) * _18890)) + (float3(_19897.y, float2(as_type<half2>(_1758._m0[_19872].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_19872].z)), _19906.x) * _18901)) + (float3(_19906.y, float2(as_type<half2>(_1758._m0[_19876].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_19876].y)), _19915.x) * _18915)) + (float3(_19915.y, float2(as_type<half2>(_1758._m0[_19876].w))) * _18921);
                    int3 _20031 = min((_18528 + int3(0, 0, 1)), _18954);
                    int _20048 = _18784 + ((_20031.x + (_18960 * (_20031.y + (_18964 * _20031.z)))) * 4);
                    float3 _20069 = (((((float3(_20031) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _20079 = dot(_20069 * rsqrt(fast::max(dot(_20069, _20069), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    float _20087 = _18532.z;
                    int _20111 = _20048 + 3;
                    float _20097 = ((_19009 * _20087) * ((0.25 * (_20079 * _20079)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20111])[1u])).y > 0.5);
                    int _20141 = _20048 + 1;
                    int _20145 = _20048 + 2;
                    float2 _20157 = float2(as_type<half2>(_1758._m0[_20048].y));
                    float2 _20166 = float2(as_type<half2>(_1758._m0[_20141].x));
                    float2 _20175 = float2(as_type<half2>(_1758._m0[_20141].w));
                    float2 _20184 = float2(as_type<half2>(_1758._m0[_20145].z));
                    float3 _20272 = (((((((float3(float2(as_type<half2>(_1758._m0[_20048].x)), _20157.x) * 0.2820949852466583251953125) + (float3(_20157.y, float2(as_type<half2>(_1758._m0[_20048].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_20048].w)), _20166.x) * _18890)) + (float3(_20166.y, float2(as_type<half2>(_1758._m0[_20141].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_20141].z)), _20175.x) * _18901)) + (float3(_20175.y, float2(as_type<half2>(_1758._m0[_20145].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_20145].y)), _20184.x) * _18915)) + (float3(_20184.y, float2(as_type<half2>(_1758._m0[_20145].w))) * _18921);
                    float4 _18599 = (((float4((_19196 + (float3(float2(as_type<half2>(_1758._m0[_19035].x)), float2(as_type<half2>(_1758._m0[_19035].y)).x) * _18935)) * _19021, _19021) + float4((_19465 + (float3(float2(as_type<half2>(_1758._m0[_19304].x)), float2(as_type<half2>(_1758._m0[_19304].y)).x) * _18935)) * _19290, _19290)) + float4((_19734 + (float3(float2(as_type<half2>(_1758._m0[_19573].x)), float2(as_type<half2>(_1758._m0[_19573].y)).x) * _18935)) * _19559, _19559)) + float4((_20003 + (float3(float2(as_type<half2>(_1758._m0[_19842].x)), float2(as_type<half2>(_1758._m0[_19842].y)).x) * _18935)) * _19828, _19828)) + float4((_20272 + (float3(float2(as_type<half2>(_1758._m0[_20111].x)), float2(as_type<half2>(_1758._m0[_20111].y)).x) * _18935)) * _20097, _20097);
                    int3 _20300 = min((_18528 + int3(1, 0, 1)), _18954);
                    int _20317 = _18784 + ((_20300.x + (_18960 * (_20300.y + (_18964 * _20300.z)))) * 4);
                    float3 _20338 = (((((float3(_20300) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _20348 = dot(_20338 * rsqrt(fast::max(dot(_20338, _20338), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    int _20380 = _20317 + 3;
                    float _20366 = ((_19278 * _20087) * ((0.25 * (_20348 * _20348)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20380])[1u])).y > 0.5);
                    int _20410 = _20317 + 1;
                    int _20414 = _20317 + 2;
                    float2 _20426 = float2(as_type<half2>(_1758._m0[_20317].y));
                    float2 _20435 = float2(as_type<half2>(_1758._m0[_20410].x));
                    float2 _20444 = float2(as_type<half2>(_1758._m0[_20410].w));
                    float2 _20453 = float2(as_type<half2>(_1758._m0[_20414].z));
                    float3 _20541 = (((((((float3(float2(as_type<half2>(_1758._m0[_20317].x)), _20426.x) * 0.2820949852466583251953125) + (float3(_20426.y, float2(as_type<half2>(_1758._m0[_20317].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_20317].w)), _20435.x) * _18890)) + (float3(_20435.y, float2(as_type<half2>(_1758._m0[_20410].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_20410].z)), _20444.x) * _18901)) + (float3(_20444.y, float2(as_type<half2>(_1758._m0[_20414].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_20414].y)), _20453.x) * _18915)) + (float3(_20453.y, float2(as_type<half2>(_1758._m0[_20414].w))) * _18921);
                    int3 _20569 = min((_18528 + int3(0, 1, 1)), _18954);
                    int _20586 = _18784 + ((_20569.x + (_18960 * (_20569.y + (_18964 * _20569.z)))) * 4);
                    float3 _20607 = (((((float3(_20569) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _20617 = dot(_20607 * rsqrt(fast::max(dot(_20607, _20607), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    int _20649 = _20586 + 3;
                    float _20635 = ((_19547 * _20087) * ((0.25 * (_20617 * _20617)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20649])[1u])).y > 0.5);
                    int _20679 = _20586 + 1;
                    int _20683 = _20586 + 2;
                    float2 _20695 = float2(as_type<half2>(_1758._m0[_20586].y));
                    float2 _20704 = float2(as_type<half2>(_1758._m0[_20679].x));
                    float2 _20713 = float2(as_type<half2>(_1758._m0[_20679].w));
                    float2 _20722 = float2(as_type<half2>(_1758._m0[_20683].z));
                    float3 _20810 = (((((((float3(float2(as_type<half2>(_1758._m0[_20586].x)), _20695.x) * 0.2820949852466583251953125) + (float3(_20695.y, float2(as_type<half2>(_1758._m0[_20586].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_20586].w)), _20704.x) * _18890)) + (float3(_20704.y, float2(as_type<half2>(_1758._m0[_20679].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_20679].z)), _20713.x) * _18901)) + (float3(_20713.y, float2(as_type<half2>(_1758._m0[_20683].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_20683].y)), _20722.x) * _18915)) + (float3(_20722.y, float2(as_type<half2>(_1758._m0[_20683].w))) * _18921);
                    int3 _20838 = min((_18528 + int3(1)), _18954);
                    int _20855 = _18784 + ((_20838.x + (_18960 * (_20838.y + (_18964 * _20838.z)))) * 4);
                    float3 _20876 = (((((float3(_20838) + float3(0.5)) / _18480) * _18469) * 2.0) - _18469) - _18707;
                    float _20886 = dot(_20876 * rsqrt(fast::max(dot(_20876, _20876), 1.0000000133514319600180897396058e-10)), _18807) + 1.0;
                    int _20918 = _20855 + 3;
                    float _20904 = ((_19816 * _20087) * ((0.25 * (_20886 * _20886)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20918])[1u])).y > 0.5);
                    int _20948 = _20855 + 1;
                    int _20952 = _20855 + 2;
                    float2 _20964 = float2(as_type<half2>(_1758._m0[_20855].y));
                    float2 _20973 = float2(as_type<half2>(_1758._m0[_20948].x));
                    float2 _20982 = float2(as_type<half2>(_1758._m0[_20948].w));
                    float2 _20991 = float2(as_type<half2>(_1758._m0[_20952].z));
                    float3 _21079 = (((((((float3(float2(as_type<half2>(_1758._m0[_20855].x)), _20964.x) * 0.2820949852466583251953125) + (float3(_20964.y, float2(as_type<half2>(_1758._m0[_20855].z))) * _18887)) + (float3(float2(as_type<half2>(_1758._m0[_20855].w)), _20973.x) * _18890)) + (float3(_20973.y, float2(as_type<half2>(_1758._m0[_20948].y))) * _18893)) + (float3(float2(as_type<half2>(_1758._m0[_20948].z)), _20982.x) * _18901)) + (float3(_20982.y, float2(as_type<half2>(_1758._m0[_20952].x))) * _18907)) + (float3(float2(as_type<half2>(_1758._m0[_20952].y)), _20991.x) * _18915)) + (float3(_20991.y, float2(as_type<half2>(_1758._m0[_20952].w))) * _18921);
                    float4 _18638 = ((_18599 + float4((_20541 + (float3(float2(as_type<half2>(_1758._m0[_20380].x)), float2(as_type<half2>(_1758._m0[_20380].y)).x) * _18935)) * _20366, _20366)) + float4((_20810 + (float3(float2(as_type<half2>(_1758._m0[_20649].x)), float2(as_type<half2>(_1758._m0[_20649].y)).x) * _18935)) * _20635, _20635)) + float4((_21079 + (float3(float2(as_type<half2>(_1758._m0[_20918].x)), float2(as_type<half2>(_1758._m0[_20918].y)).x) * _18935)) * _20904, _20904);
                    float _18642 = _18638.w;
                    float3 _42943;
                    if (_18642 > 9.9999997473787516355514526367188e-06)
                    {
                        _42943 = mix(_41406, (fast::max(_18638.xyz, float3(0.0)) / float3(_18642)) * _18778.z, float3(_41690));
                    }
                    else
                    {
                        _42943 = _41406;
                    }
                    _42942 = _42943;
                }
                _41499 = _41406;
            }
            else
            {
                _41499 = _41398;
            }
            float3 _41520;
            if (_453._m34.x > 0.5)
            {
                int _21127 = int(_453._m34.x);
                float _41411;
                float3 _41477;
                _41477 = float3(0.0);
                _41411 = 0.0;
                float _42947;
                float3 _42948;
                for (int _41410 = 0; _41410 < _21127; _41477 = _42948, _41411 = _42947, _41410++)
                {
                    if (_41411 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _21139 = _41410 * 8;
                    float4 _21254 = as_type<float4>(_1758._m0[_21139]);
                    float4 _21260 = as_type<float4>(_1758._m0[_21139 + 1]);
                    float4 _21266 = as_type<float4>(_1758._m0[_21139 + 2]);
                    float3 _21228 = _21254.xyz;
                    float3 _21235 = _21260.xyz;
                    float3 _21242 = _21266.xyz;
                    float3 _21248 = float3(dot(_21228, in.m_4043) + _21254.w, dot(_21235, in.m_4043) + _21260.w, dot(_21242, in.m_4043) + _21266.w);
                    float4 _21272 = as_type<float4>(_1758._m0[_21139 + 3]);
                    float _21150 = _21272.w;
                    float _41412;
                    do
                    {
                        float3 _21284 = _21272.xyz - abs(_21248);
                        float _21292 = fast::min(_21284.x, fast::min(_21284.y, _21284.z));
                        if (_21292 <= 0.0)
                        {
                            _41412 = 0.0;
                            break;
                        }
                        if (_21150 <= 0.0)
                        {
                            _41412 = 1.0;
                            break;
                        }
                        float _21304 = fast::min(_21292 / _21150, 1.0);
                        _41412 = (_21304 * _21304) * (3.0 - (2.0 * _21304));
                        break;
                    } while(false);
                    if (_41412 <= 0.0)
                    {
                        _42948 = _41477;
                        _42947 = _41411;
                        continue;
                    }
                    float4 _21319 = as_type<float4>(_1758._m0[_21139 + 4]);
                    float4 _21325 = as_type<float4>(_1758._m0[_21139 + 5]);
                    float3 _21348 = float3(dot(_21228, _15035), dot(_21235, _15035), dot(_21242, _15035));
                    float3 _41414;
                    if (_21319.w > 0.5)
                    {
                        float3 _21172 = _21319.xyz;
                        float3 _21378 = -_21172;
                        float3 _21380 = fast::clamp(_21248, _21378, _21172);
                        float3 _21390 = step(float3(9.9999999747524270787835121154785e-07), abs(_21348));
                        float3 _21400 = mix(float3(1000000015047466219876688855040.0), (mix(_21378, _21172, step(float3(0.0), _21348)) - _21380) / mix(float3(9.9999999747524270787835121154785e-07), _21348, _21390), _21390);
                        float3 _21416 = (_21380 + (_21348 * fast::max(fast::min(_21400.x, fast::min(_21400.y, _21400.z)), 0.0))) - _21325.xyz;
                        float3 _41413;
                        if (dot(_21416, _21416) > 9.9999999600419720025001879548654e-13)
                        {
                            _41413 = fast::normalize(_21416);
                        }
                        else
                        {
                            _41413 = _21348;
                        }
                        _41414 = _41413;
                    }
                    else
                    {
                        _41414 = _21348;
                    }
                    int _21433 = int(((device uint*)&_1758._m0[_21139 + 6])[0u]);
                    float2 _21483 = float2((precise::atan2(_41414.x, -_41414.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_41414.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _21530 = (_21483 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _21532 = floor(_21530);
                    float2 _21535 = _21530 - _21532;
                    int _21538 = int(_21532.x);
                    int _21541 = int(_21532.y);
                    int _41415;
                    if (_21538 < 0)
                    {
                        _41415 = _21538 + 256;
                    }
                    else
                    {
                        _41415 = _21538;
                    }
                    int _41416;
                    if (_41415 >= 256)
                    {
                        _41416 = _41415 - 256;
                    }
                    else
                    {
                        _41416 = _41415;
                    }
                    int _21561 = _41416 + 1;
                    int _43213 = (_21561 == 256) ? 0 : _21561;
                    int _21629 = _21433 + (max(_21541, 0) * 256);
                    int _21631 = _21629 + _41416;
                    int _21633 = _21631 >> 1;
                    uint2 _41422;
                    if ((_21631 & 1) == 0)
                    {
                        _41422 = _1758._m0[_21633].xy;
                    }
                    else
                    {
                        _41422 = _1758._m0[_21633].zw;
                    }
                    int _21669 = _21629 + _43213;
                    int _21671 = _21669 >> 1;
                    uint2 _41424;
                    if ((_21669 & 1) == 0)
                    {
                        _41424 = _1758._m0[_21671].xy;
                    }
                    else
                    {
                        _41424 = _1758._m0[_21671].zw;
                    }
                    int _21705 = _21433 + (min((_21541 + 1), 127) * 256);
                    int _21707 = _21705 + _41416;
                    int _21709 = _21707 >> 1;
                    uint2 _41427;
                    if ((_21707 & 1) == 0)
                    {
                        _41427 = _1758._m0[_21709].xy;
                    }
                    else
                    {
                        _41427 = _1758._m0[_21709].zw;
                    }
                    int _21745 = _21705 + _43213;
                    int _21747 = _21745 >> 1;
                    uint2 _41428;
                    if ((_21745 & 1) == 0)
                    {
                        _41428 = _1758._m0[_21747].xy;
                    }
                    else
                    {
                        _41428 = _1758._m0[_21747].zw;
                    }
                    float3 _21607 = float3(_21535.x);
                    int _21810 = _21433 + 32768;
                    float2 _21817 = (_21483 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _21819 = floor(_21817);
                    float2 _21822 = _21817 - _21819;
                    int _21825 = int(_21819.x);
                    int _21828 = int(_21819.y);
                    int _41429;
                    if (_21825 < 0)
                    {
                        _41429 = _21825 + 128;
                    }
                    else
                    {
                        _41429 = _21825;
                    }
                    int _41430;
                    if (_41429 >= 128)
                    {
                        _41430 = _41429 - 128;
                    }
                    else
                    {
                        _41430 = _41429;
                    }
                    int _21848 = _41430 + 1;
                    int _43214 = (_21848 == 128) ? 0 : _21848;
                    int _21916 = _21810 + (max(_21828, 0) * 128);
                    int _21918 = _21916 + _41430;
                    int _21920 = _21918 >> 1;
                    uint2 _41436;
                    if ((_21918 & 1) == 0)
                    {
                        _41436 = _1758._m0[_21920].xy;
                    }
                    else
                    {
                        _41436 = _1758._m0[_21920].zw;
                    }
                    int _21956 = _21916 + _43214;
                    int _21958 = _21956 >> 1;
                    uint2 _41438;
                    if ((_21956 & 1) == 0)
                    {
                        _41438 = _1758._m0[_21958].xy;
                    }
                    else
                    {
                        _41438 = _1758._m0[_21958].zw;
                    }
                    int _21992 = _21810 + (min((_21828 + 1), 63) * 128);
                    int _21994 = _21992 + _41430;
                    int _21996 = _21994 >> 1;
                    uint2 _41441;
                    if ((_21994 & 1) == 0)
                    {
                        _41441 = _1758._m0[_21996].xy;
                    }
                    else
                    {
                        _41441 = _1758._m0[_21996].zw;
                    }
                    int _22032 = _21992 + _43214;
                    int _22034 = _22032 >> 1;
                    uint2 _41442;
                    if ((_22032 & 1) == 0)
                    {
                        _41442 = _1758._m0[_22034].xy;
                    }
                    else
                    {
                        _41442 = _1758._m0[_22034].zw;
                    }
                    float3 _21894 = float3(_21822.x);
                    float3 _21188 = mix(mix(mix(float3(float2(as_type<half2>(_41422.x)), float2(as_type<half2>(_41422.y)).x), float3(float2(as_type<half2>(_41424.x)), float2(as_type<half2>(_41424.y)).x), _21607), mix(float3(float2(as_type<half2>(_41427.x)), float2(as_type<half2>(_41427.y)).x), float3(float2(as_type<half2>(_41428.x)), float2(as_type<half2>(_41428.y)).x), _21607), float3(_21535.y)), mix(mix(float3(float2(as_type<half2>(_41436.x)), float2(as_type<half2>(_41436.y)).x), float3(float2(as_type<half2>(_41438.x)), float2(as_type<half2>(_41438.y)).x), _21894), mix(float3(float2(as_type<half2>(_41441.x)), float2(as_type<half2>(_41441.y)).x), float3(float2(as_type<half2>(_41442.x)), float2(as_type<half2>(_41442.y)).x), _21894), float3(_21822.y)), float3(0.3499999940395355224609375)) * _21325.w;
                    float _21192 = _41412 * (1.0 - _41411);
                    _42948 = _41477 + (_21188 * _21192);
                    _42947 = _41411 + _21192;
                }
                _41520 = _41477 + (_41408 * (1.0 - _41411));
            }
            else
            {
                _41520 = _41408;
            }
            float3 _15047 = (((float3((fast::max((dot(_41369, _6907) * 0.64999997615814208984375) + (_14997 * 0.3499999940395355224609375), 0.0) * _41378) + (fast::max((_14997 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41380)) * _6956) * _40581) * _14994) + ((_41499 * _40595) * _14992);
            float _15051 = fast::max(dot(_6925, _6914), 9.9999997473787516355514526367188e-05);
            float _15057 = fast::clamp(_14997, 0.0, 1.0);
            float _15070 = fast::clamp(dot(_6925, _6919), 0.0, 1.0);
            float _22083 = ((_15070 * _15070) * (-0.999975979328155517578125)) + 1.0;
            float _22107 = sqrt(((_15051 * _15051) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _15088 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6914, _6919), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22083) * _22083) * fast::max((_15057 * _22107) + (_15051 * sqrt(((_15057 * _15057) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15057) * _6956) * _40581) * _14994;
            float3 _41555;
            float3 _41592;
            if (_453._m13.w > 0.5)
            {
                float2 _22152 = fast::clamp(floor(gl_FragCoord.xy * _453._m12.xy), float2(0.0), _453._m13.xy - float2(1.0));
                uint _22180 = uint((((fast::clamp(floor((log2(fast::max(dot(_453._m11.xyz, in.m_4043) + _453._m11.w, 9.9999999747524270787835121154785e-07)) * _453._m12.z) + _453._m12.w), 0.0, _453._m13.z - 1.0) * _453._m13.y) + _22152.y) * _453._m13.x) + _22152.x);
                uint _22182 = _22180 >> uint(2);
                uint _22184 = _22180 & 3u;
                uint _22188 = _4171._m0[_22182][_22184] & 65535u;
                uint _22190 = _4171._m0[_22182][_22184] >> uint(16);
                float3 _41556;
                float3 _41593;
                _41593 = _15047;
                _41556 = _15088;
                for (uint _41552 = _22188; _41552 < (_22188 + _22190); )
                {
                    uint _22196 = _41552 / 3u;
                    uint _22209 = (_4192._m0[_22196 >> uint(2)][_22196 & 3u] >> ((_41552 - (_22196 * 3u)) * 10u)) & 1023u;
                    float3 _22226 = _4036._m0[_22209].xyz - in.m_4043;
                    float _22229 = dot(_22226, _22226);
                    float _22233 = _22229 * _4036._m0[_22209].w;
                    float _22238 = fast::clamp(1.0 - (_22233 * _22233), 0.0, 1.0);
                    float3 _22243 = _22226 * rsqrt(fast::max(_22229, 9.9999999392252902907785028219223e-09));
                    float _22261 = fast::clamp((dot(-_22243, _4078._m0[_22209].xyz) * _4070._m0[_22209].w) + _4078._m0[_22209].w, 0.0, 1.0);
                    float3 _15114 = (_4070._m0[_22209].xyz * ((((_22238 * _22238) * _22261) * _22261) / fast::max(_22229, 9.9999997473787516355514526367188e-05))) * _14994;
                    float _15118 = dot(_6925, _22243);
                    float3 _15149 = fast::normalize(_22243 + _6914);
                    float _15151 = fast::clamp(_15118, 0.0, 1.0);
                    float _15164 = fast::clamp(dot(_6925, _15149), 0.0, 1.0);
                    float _22300 = ((_15164 * _15164) * (-0.999975979328155517578125)) + 1.0;
                    _41593 += (float3((fast::max((dot(_41369, _22243) * 0.64999997615814208984375) + (_15118 * 0.3499999940395355224609375), 0.0) * _41378) + (fast::max((_15118 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41380)) * _15114);
                    _41556 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6914, _15149), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22300) * _22300) * fast::max((_15151 * _22107) + (_15051 * sqrt(((_15151 * _15151) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15151) * _15114);
                    _41552++;
                    continue;
                }
                _41592 = _41593;
                _41555 = _41556;
            }
            else
            {
                _41592 = _15047;
                _41555 = _15088;
            }
            float2 _41553;
            if (_17768)
            {
                _41553 = _3109.sample(_3111, (((float2(_15051, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _41553 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _15051)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _15196 = (float3(0.02500000037252902984619140625) * _41553.x) + float3(_41553.y);
            float3 _15204 = _41555 + ((_15196 * _41520) * mix(1.0, _14992, 0.699999988079071044921875));
            _42363 = _15204;
            _41726 = (((_41374 * _40518) * _41592) * (float3(1.0) - _15196)) + _15204;
        }
        else
        {
            float3 _40598;
            do
            {
                if ((_4287._m3.x <= 0.0) || (_4287._m3.y <= 0.0))
                {
                    _40598 = _40536;
                    break;
                }
                float3 _22910 = dfdx(in.m_3456);
                float3 _22912 = dfdy(in.m_3456);
                float _22919 = fast::max(length(_22910), length(_22912)) * _4287._m3.y;
                float _22922 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _22919);
                if (_22922 <= 0.0)
                {
                    _40598 = _40536;
                    break;
                }
                float3 _22930 = in.m_3456 * _4287._m3.y;
                float3 _23041 = floor(_22930);
                float3 _23044 = _22930 - _23041;
                float3 _23052 = (_23044 * _23044) * (float3(3.0) - (_23044 * 2.0));
                uint3 _23251 = uint3(int3(_23041));
                uint _23264 = (((_23251.x * 1597334677u) ^ (_23251.y * 3812015801u)) ^ (_23251.z * 2798796415u)) * 1597334677u;
                float _23271 = float((_23264 ^ (_23264 >> uint(16))) & 65535u);
                float _23272 = _23271 * 1.525902189314365386962890625e-05;
                uint3 _23279 = uint3(int3(_23041 + float3(1.0, 0.0, 0.0)));
                uint _23292 = (((_23279.x * 1597334677u) ^ (_23279.y * 3812015801u)) ^ (_23279.z * 2798796415u)) * 1597334677u;
                float _23300 = float((_23292 ^ (_23292 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23307 = uint3(int3(_23041 + float3(0.0, 1.0, 0.0)));
                uint _23320 = (((_23307.x * 1597334677u) ^ (_23307.y * 3812015801u)) ^ (_23307.z * 2798796415u)) * 1597334677u;
                float _23328 = float((_23320 ^ (_23320 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23335 = uint3(int3(_23041 + float3(1.0, 1.0, 0.0)));
                uint _23348 = (((_23335.x * 1597334677u) ^ (_23335.y * 3812015801u)) ^ (_23335.z * 2798796415u)) * 1597334677u;
                float _23356 = float((_23348 ^ (_23348 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23363 = uint3(int3(_23041 + float3(0.0, 0.0, 1.0)));
                uint _23376 = (((_23363.x * 1597334677u) ^ (_23363.y * 3812015801u)) ^ (_23363.z * 2798796415u)) * 1597334677u;
                float _23384 = float((_23376 ^ (_23376 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23391 = uint3(int3(_23041 + float3(1.0, 0.0, 1.0)));
                uint _23404 = (((_23391.x * 1597334677u) ^ (_23391.y * 3812015801u)) ^ (_23391.z * 2798796415u)) * 1597334677u;
                float _23412 = float((_23404 ^ (_23404 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23419 = uint3(int3(_23041 + float3(0.0, 1.0, 1.0)));
                uint _23432 = (((_23419.x * 1597334677u) ^ (_23419.y * 3812015801u)) ^ (_23419.z * 2798796415u)) * 1597334677u;
                float _23440 = float((_23432 ^ (_23432 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23447 = uint3(int3(_23041 + float3(1.0)));
                uint _23460 = (((_23447.x * 1597334677u) ^ (_23447.y * 3812015801u)) ^ (_23447.z * 2798796415u)) * 1597334677u;
                float _23084 = _23300 - _23272;
                float _23087 = _23328 - _23272;
                float _23090 = _23384 - _23272;
                float _23093 = _23272 - _23300;
                float _23097 = (_23093 - _23328) + _23356;
                float _23104 = ((_23272 - _23328) - _23384) + _23440;
                float _23111 = (_23093 - _23384) + _23412;
                float _23127 = (((((((_23271 * (-1.525902189314365386962890625e-05)) + _23300) + _23328) - _23356) + _23384) - _23412) - _23440) + (float((_23460 ^ (_23460 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23131 = _23052.x;
                float _23136 = _23052.y;
                float _23141 = _23052.z;
                float _23147 = _23097 * _23131;
                float _23155 = _23104 * _23136;
                float _23163 = _23111 * _23141;
                float _23174 = (_23127 * _23131) * _23136;
                float _23178 = ((((((_23272 + (_23084 * _23131)) + (_23087 * _23136)) + (_23090 * _23141)) + (_23147 * _23136)) + (_23155 * _23141)) + (_23163 * _23131)) + (_23174 * _23141);
                float _22935 = 1.0 - _23178;
                float3 _22947 = (_22930 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _23501 = floor(_22947);
                float3 _23504 = _22947 - _23501;
                float3 _23512 = (_23504 * _23504) * (float3(3.0) - (_23504 * 2.0));
                uint3 _23711 = uint3(int3(_23501));
                uint _23724 = (((_23711.x * 1597334677u) ^ (_23711.y * 3812015801u)) ^ (_23711.z * 2798796415u)) * 1597334677u;
                float _23731 = float((_23724 ^ (_23724 >> uint(16))) & 65535u);
                float _23732 = _23731 * 1.525902189314365386962890625e-05;
                uint3 _23739 = uint3(int3(_23501 + float3(1.0, 0.0, 0.0)));
                uint _23752 = (((_23739.x * 1597334677u) ^ (_23739.y * 3812015801u)) ^ (_23739.z * 2798796415u)) * 1597334677u;
                float _23760 = float((_23752 ^ (_23752 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23767 = uint3(int3(_23501 + float3(0.0, 1.0, 0.0)));
                uint _23780 = (((_23767.x * 1597334677u) ^ (_23767.y * 3812015801u)) ^ (_23767.z * 2798796415u)) * 1597334677u;
                float _23788 = float((_23780 ^ (_23780 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23795 = uint3(int3(_23501 + float3(1.0, 1.0, 0.0)));
                uint _23808 = (((_23795.x * 1597334677u) ^ (_23795.y * 3812015801u)) ^ (_23795.z * 2798796415u)) * 1597334677u;
                float _23816 = float((_23808 ^ (_23808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23823 = uint3(int3(_23501 + float3(0.0, 0.0, 1.0)));
                uint _23836 = (((_23823.x * 1597334677u) ^ (_23823.y * 3812015801u)) ^ (_23823.z * 2798796415u)) * 1597334677u;
                float _23844 = float((_23836 ^ (_23836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23851 = uint3(int3(_23501 + float3(1.0, 0.0, 1.0)));
                uint _23864 = (((_23851.x * 1597334677u) ^ (_23851.y * 3812015801u)) ^ (_23851.z * 2798796415u)) * 1597334677u;
                float _23872 = float((_23864 ^ (_23864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23879 = uint3(int3(_23501 + float3(0.0, 1.0, 1.0)));
                uint _23892 = (((_23879.x * 1597334677u) ^ (_23879.y * 3812015801u)) ^ (_23879.z * 2798796415u)) * 1597334677u;
                float _23900 = float((_23892 ^ (_23892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23907 = uint3(int3(_23501 + float3(1.0)));
                uint _23920 = (((_23907.x * 1597334677u) ^ (_23907.y * 3812015801u)) ^ (_23907.z * 2798796415u)) * 1597334677u;
                float _23553 = _23732 - _23760;
                float _23557 = (_23553 - _23788) + _23816;
                float _23564 = ((_23732 - _23788) - _23844) + _23900;
                float _23571 = (_23553 - _23844) + _23872;
                float _23587 = (((((((_23731 * (-1.525902189314365386962890625e-05)) + _23760) + _23788) - _23816) + _23844) - _23872) - _23900) + (float((_23920 ^ (_23920 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23591 = _23512.x;
                float _23596 = _23512.y;
                float _23601 = _23512.z;
                float3 _22964 = ((float4(_23178, ((_23044 * 6.0) * (float3(1.0) - _23044)) * float3(((_23084 + (_23097 * _23136)) + _23163) + ((_23127 * _23136) * _23141), ((_23087 + (_23104 * _23141)) + _23147) + ((_23127 * _23141) * _23131), ((_23090 + (_23111 * _23131)) + _23155) + _23174)).yzw * (((4.0 * _22935) * _22935) * _22935)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_43186, ((_23504 * 6.0) * (float3(1.0) - _23504)) * float3((((_23760 - _23732) + (_23557 * _23596)) + (_23571 * _23601)) + ((_23587 * _23596) * _23601), (((_23788 - _23732) + (_23564 * _23601)) + (_23557 * _23591)) + ((_23587 * _23601) * _23591), (((_23844 - _23732) + (_23571 * _23591)) + (_23564 * _23596)) + ((_23587 * _23591) * _23596))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _22919 * 2.900000095367431640625)))) * ((0.25 * _4287._m3.x) * _22922);
                float3 _22972 = dfdx(in.m_4043);
                float3 _22974 = dfdy(in.m_4043);
                float3 _22977 = cross(_22974, _40536);
                float _22983 = dot(_22972, _22977);
                float _22985 = abs(_22983);
                if (_22985 < 9.9999996826552253889678874634872e-21)
                {
                    _40598 = _40536;
                    break;
                }
                _40598 = fast::normalize((_40536 * _22985) - (((_22977 * dot(_22964, _22910)) + (cross(_40536, _22972) * dot(_22964, _22912))) * sign(_22983)));
                break;
            } while(false);
            float _22510 = fast::max(dot(_40598, _6914), 9.9999997473787516355514526367188e-05);
            float3 _22518 = mix(float3(0.0280000008642673492431640625), _40518, float3(_40597));
            float3 _22524 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4287._m0.w, float3(0.0), float3(1.0));
            bool _22527 = _4287._m0.w > 0.0;
            bool _22533;
            if (_22527)
            {
                _22533 = _4287._m1.x > 0.0;
            }
            else
            {
                _22533 = _22527;
            }
            bool _22540 = _22533 && (isunordered(_4287._m1.w, 0.5) || _4287._m1.w <= 0.5);
            float _40599;
            if (_22533)
            {
                _40599 = _4287._m1.y;
            }
            else
            {
                _40599 = 0.0;
            }
            bool _22550 = _40599 > 0.0;
            float _40600;
            if (_22540 || _22550)
            {
                _40600 = fast::clamp(length(fwidth(_6925)) / fast::max(length(fwidth(in.m_4043)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _40600 = 0.0;
            }
            float _22564 = fast::max(_40600, 2.0);
            spvUnsafeArray<float3, 2> _4541;
            spvUnsafeArray<float3, 2> _4548;
            spvUnsafeArray<float3, 2> _4554;
            spvUnsafeArray<float3, 2> _4561;
            if (_22540)
            {
                float3 _23941 = (_4287._m0.xyz * (_4287._m1.x * 0.5)) * _40600;
                for (int _40601 = 0; _40601 < 2; )
                {
                    float3 _23951 = _23941 * ((_40601 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _23954 = _23951 * 1.35562622547149658203125;
                    _4541[_40601] = cos(_23954);
                    _4548[_40601] = sin(_23954);
                    float3 _23964 = _23951 * 2.8569700717926025390625;
                    _4554[_40601] = cos(_23964);
                    _4561[_40601] = sin(_23964);
                    _40601++;
                    continue;
                }
            }
            float3 _40607;
            if (_22540)
            {
                _40607 = fast::normalize(mix(_40598, _6925, float3(_22524.x)));
            }
            else
            {
                _40607 = _40598;
            }
            float3 _40609;
            if (_22540)
            {
                _40609 = fast::normalize(mix(_40598, _6925, float3(_22524.y * 0.60000002384185791015625)));
            }
            else
            {
                _40609 = _40598;
            }
            float3 _40611;
            if (_22540)
            {
                _40611 = fast::normalize(mix(_40598, _6925, float3(_22524.z * 0.4000000059604644775390625)));
            }
            else
            {
                _40611 = _40598;
            }
            float _22617 = dot(_40609, _6907);
            float3 _22621 = float3(dot(_40607, _6907), _22617, dot(_40611, _6907));
            float3 _40614;
            if (_22540)
            {
                float3 _23986 = fast::clamp(_22621, float3(-1.0), float3(1.0));
                float3 _23993 = sqrt(fast::max(float3(1.0) - (_23986 * _23986), float3(0.0)));
                float3 _40613;
                _40613 = float3(0.0);
                for (int _40612 = 0; _40612 < 2; )
                {
                    _40613 += ((((fast::max(_23986, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_23986 * _4541[_40612]) - (_23993 * _4548[_40612]), float3(0.0)) + fast::max((_23986 * _4541[_40612]) + (_23993 * _4548[_40612]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_23986 * _4554[_40612]) - (_23993 * _4561[_40612]), float3(0.0)) + fast::max((_23986 * _4554[_40612]) + (_23993 * _4561[_40612]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_40612 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _40612++;
                    continue;
                }
                _40614 = mix(fast::max(_22621, float3(0.0)), _40613, _22524);
            }
            else
            {
                _40614 = float3(fast::max(_22617, 0.0));
            }
            float3 _22638 = (_40614 * _6956) * _40581;
            float3 _40621;
            do
            {
                float _24107 = fast::clamp(dot(_40598, _6907), 0.0, 1.0);
                if (_24107 <= 0.0)
                {
                    _40621 = float3(0.0);
                    break;
                }
                float _24115 = fast::clamp(dot(_40598, _6919), 0.0, 1.0);
                float _24126 = fast::clamp(_40596 * _4287._m2.x, 0.04500000178813934326171875, 1.0);
                float _24129 = _24126 * _24126;
                float _24189 = _24129 * _24129;
                float _24192 = _24115 * _24115;
                float _24196 = (_24192 * (_24189 - 1.0)) + 1.0;
                float _24214 = _22510 * _22510;
                float _24216 = 1.0 - _24189;
                float _24225 = _24107 * _24107;
                float _24137 = (_24189 / ((3.1415927410125732421875 * _24196) * _24196)) * (0.5 / fast::max((_24107 * sqrt((_24214 * _24216) + _24189)) + (_22510 * sqrt((_24225 * _24216) + _24189)), 9.9999997473787516355514526367188e-06));
                float _40620;
                if (_4287._m2.w > 0.5)
                {
                    float _24146 = fast::clamp(_40596 * _4287._m2.y, 0.04500000178813934326171875, 1.0);
                    float _24149 = _24146 * _24146;
                    float _24244 = _24149 * _24149;
                    float _24251 = (_24192 * (_24244 - 1.0)) + 1.0;
                    float _24271 = 1.0 - _24244;
                    _40620 = mix(_24137, (_24244 / ((3.1415927410125732421875 * _24251) * _24251)) * (0.5 / fast::max((_24107 * sqrt((_24214 * _24271) + _24244)) + (_22510 * sqrt((_24225 * _24271) + _24244)), 9.9999997473787516355514526367188e-06)), _4287._m2.z);
                }
                else
                {
                    _40620 = _24137;
                }
                _40621 = (_22518 + ((float3(1.0) - _22518) * powr(1.0 - fast::clamp(dot(_6914, _6919), 0.0, 1.0), 5.0))) * ((_40620 * 3.1415927410125732421875) * _24107);
                break;
            } while(false);
            float3 _22651 = (_40621 * _6956) * _40581;
            bool _22662;
            if (_22550)
            {
                _22662 = dot(_6925, _6907) < 0.100000001490116119384765625;
            }
            else
            {
                _22662 = _22550;
            }
            bool _22668;
            if (_22662)
            {
                _22668 = _453._m4.w > 0.0;
            }
            else
            {
                _22668 = _22662;
            }
            float3 _40921;
            if (_22668)
            {
                float3 _40702;
                if (_6930)
                {
                    float3 _40701;
                    do
                    {
                        int _24320 = int(_453._m21.x);
                        if ((_453._m5.w < 0.5) || (_24320 == 0))
                        {
                            float _24428 = (1200.0 / _22564) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _24435 = (-_24428) * _24428;
                            _40701 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24435 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24435 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24435 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24435 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24435 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24435 * 0.13495276868343353271484375));
                            break;
                        }
                        float _24339 = dot(_453._m20.xyz, in.m_4043) + _453._m20.w;
                        int _40626;
                        _40626 = 0;
                        for (;;)
                        {
                            bool _24345 = _40626 < (_24320 - 1);
                            bool _24353;
                            if (_24345)
                            {
                                _24353 = _24339 > _453._m16[_40626];
                            }
                            else
                            {
                                _24353 = _24345;
                            }
                            if (_24353)
                            {
                                _40626++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_24339 > _453._m16[_40626])
                        {
                            float _24473 = (1200.0 / _22564) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _24480 = (-_24473) * _24473;
                            _40701 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24480 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24480 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24480 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24480 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24480 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24480 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _24525;
                        float3 _24377 = in.m_4043 - (_6925 * fast::max(_453._m18[_40626] * 2.0, 0.0040000001899898052215576171875));
                        float _40645;
                        do
                        {
                            _24525 = _453._m14[_40626];
                            float4 _24531 = _24525 * float4(_24377 + (_6907 * 0.0199999995529651641845703125), 1.0);
                            float _24534 = _24531.x;
                            bool _24535 = _24534 < 0.0;
                            bool _24542;
                            if (!_24535)
                            {
                                _24542 = _24534 > 1.0;
                            }
                            else
                            {
                                _24542 = _24535;
                            }
                            bool _24549;
                            if (!_24542)
                            {
                                _24549 = _24531.y < 0.0;
                            }
                            else
                            {
                                _24549 = _24542;
                            }
                            bool _24556;
                            if (!_24549)
                            {
                                _24556 = _24531.y > 1.0;
                            }
                            else
                            {
                                _24556 = _24549;
                            }
                            if (_24556)
                            {
                                _40645 = 1.0;
                                break;
                            }
                            float _24593;
                            float2 _24569 = float2(float(_40626 & 1), float(_40626 >> 1)) * _453._m23.xy;
                            float _24572 = fast::min(_24531.z, 1.0);
                            float _40628;
                            do
                            {
                                _24593 = _453._m25.z;
                                if (_24593 <= 0.0)
                                {
                                    _40628 = _453._m22.z;
                                    break;
                                }
                                _40628 = fast::max(_453._m25.w * (length(float3(_24525[0].x, _24525[1].x, _24525[2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _24643 = _24569 + (_24531.xy * _453._m23.xy);
                            float2 _24656 = _453._m22.xy * 0.5;
                            float4 _24669 = float4(_24569 + _24656, (_24569 + _453._m23.xy) - _24656);
                            float _40643;
                            do
                            {
                                int _24686 = int(_24593);
                                if (_24686 > 0)
                                {
                                    float2 _24720 = _453._m22.xy * _40628;
                                    float _24722 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _24730 = 1.0 / float(_24686);
                                    float _40641;
                                    float _40642;
                                    float2 _40644;
                                    _40644 = float2(cos(_24722), sin(_24722));
                                    _40642 = 0.0;
                                    _40641 = 0.0;
                                    for (int _40640 = 0; _40640 < _24686; )
                                    {
                                        float _24741 = (float(_40640) + 0.5) * _24730;
                                        float2 _24745 = _40644 * sqrt(_24741);
                                        float _24748 = 1.0 - (0.5 * _24741);
                                        _40644 = float2((_40644.x * (-0.7373688220977783203125)) - (_40644.y * 0.675490319728851318359375), (_40644.x * 0.675490319728851318359375) + (_40644.y * (-0.7373688220977783203125)));
                                        _40642 += _24748;
                                        _40641 += (_24748 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_24643 + (_24745 * _24720), _24669.xy, _24669.zw), _24572).xy, _24572));
                                        _40640++;
                                        continue;
                                    }
                                    _40643 = _40641 / _40642;
                                    break;
                                }
                                float _40639;
                                do
                                {
                                    int _24827 = int(_453._m22.z);
                                    if (_24827 <= 0)
                                    {
                                        _40639 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_24643, _24669.xy, _24669.zw), _24572).xy, _24572);
                                        break;
                                    }
                                    float2 _24850 = (_24643 / _453._m22.xy) + float2(0.5);
                                    float2 _24851 = floor(_24850);
                                    float2 _24856 = _24850 - _24851;
                                    float2 _24859 = _24851 - float2(0.5);
                                    bool _24863 = _24827 == 1;
                                    spvUnsafeArray<float2, 3> _24811;
                                    spvUnsafeArray<float2, 3> _24812;
                                    if (_24863)
                                    {
                                        float2 _24866 = _24856 * 2.0;
                                        _24811[0] = float2(3.0) - _24866;
                                        _24811[1] = float2(1.0) + _24866;
                                        _24812[0] = ((float2(2.0) - _24856) / _24811[0]) - float2(1.0);
                                        _24812[1] = (_24856 / _24811[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _24893 = _24856 * 3.0;
                                        _24811[0] = float2(4.0) - _24893;
                                        _24811[1] = float2(7.0);
                                        _24811[2] = float2(1.0) + _24893;
                                        _24812[0] = ((float2(3.0) - (_24856 * 2.0)) / _24811[0]) - float2(2.0);
                                        _24812[1] = (float2(3.0) + _24856) / _24811[1];
                                        _24812[2] = (_24856 / _24811[2]) + float2(2.0);
                                    }
                                    int _43216 = _24863 ? 2 : 3;
                                    int _40629;
                                    float _40632;
                                    _40632 = 0.0;
                                    _40629 = 0;
                                    float _40638;
                                    for (; _40629 < _43216; _40632 = _40638, _40629++)
                                    {
                                        _40638 = _40632;
                                        for (int _40635 = 0; _40635 < _43216; )
                                        {
                                            _40638 += ((_24811[_40635].x * _24811[_40629].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_24859 + float2(_24812[_40635].x, _24812[_40629].y)), _24669.xy, _24669.zw), _24572).xy, _24572));
                                            _40635++;
                                            continue;
                                        }
                                    }
                                    _40639 = _40632 * (_24863 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _40643 = _40639;
                                break;
                            } while(false);
                            _40645 = _40643;
                            break;
                        } while(false);
                        if (_40645 <= 0.0)
                        {
                            _40701 = float3(0.0);
                            break;
                        }
                        float3 _40647;
                        float3 _40648;
                        _40648 = float3(1.0);
                        _40647 = float3(0.0);
                        float3 _24411;
                        float3 _25031;
                        spvUnsafeArray<float2, 3> _25333;
                        spvUnsafeArray<float2, 3> _25334;
                        for (int _40646 = 0; _40646 < 4; _40648 = _25031, _40647 = _24411, _40646++)
                        {
                            float _24995 = (_4394[_40646] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _25002 = (-_24995) * _24995;
                            _25031 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25002 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25002 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25002 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25002 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25002 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25002 * 0.13495276868343353271484375));
                            float _40678;
                            do
                            {
                                float4 _25053 = _24525 * float4(_24377 + (_6907 * _4394[_40646]), 1.0);
                                float _25056 = _25053.x;
                                bool _25057 = _25056 < 0.0;
                                bool _25064;
                                if (!_25057)
                                {
                                    _25064 = _25056 > 1.0;
                                }
                                else
                                {
                                    _25064 = _25057;
                                }
                                bool _25071;
                                if (!_25064)
                                {
                                    _25071 = _25053.y < 0.0;
                                }
                                else
                                {
                                    _25071 = _25064;
                                }
                                bool _25078;
                                if (!_25071)
                                {
                                    _25078 = _25053.y > 1.0;
                                }
                                else
                                {
                                    _25078 = _25071;
                                }
                                if (_25078)
                                {
                                    _40678 = 1.0;
                                    break;
                                }
                                float _25115;
                                float2 _25091 = float2(float(_40626 & 1), float(_40626 >> 1)) * _453._m23.xy;
                                float _25094 = fast::min(_25053.z, 1.0);
                                float _40661;
                                do
                                {
                                    _25115 = _453._m25.z;
                                    if (_25115 <= 0.0)
                                    {
                                        _40661 = _453._m22.z;
                                        break;
                                    }
                                    _40661 = fast::max(_453._m25.w * (length(float3(_24525[0].x, _24525[1].x, _24525[2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _25165 = _25091 + (_25053.xy * _453._m23.xy);
                                float2 _25178 = _453._m22.xy * 0.5;
                                float4 _25191 = float4(_25091 + _25178, (_25091 + _453._m23.xy) - _25178);
                                float _40676;
                                do
                                {
                                    int _25208 = int(_25115);
                                    if (_25208 > 0)
                                    {
                                        float2 _25242 = _453._m22.xy * _40661;
                                        float _25244 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _25252 = 1.0 / float(_25208);
                                        float _40674;
                                        float _40675;
                                        float2 _40677;
                                        _40677 = float2(cos(_25244), sin(_25244));
                                        _40675 = 0.0;
                                        _40674 = 0.0;
                                        for (int _40673 = 0; _40673 < _25208; )
                                        {
                                            float _25263 = (float(_40673) + 0.5) * _25252;
                                            float _25270 = 1.0 - (0.5 * _25263);
                                            float2 _25280 = fast::clamp(_25165 + ((_40677 * sqrt(_25263)) * _25242), _25191.xy, _25191.zw);
                                            _40677 = float2((_40677.x * (-0.7373688220977783203125)) - (_40677.y * 0.675490319728851318359375), (_40677.x * 0.675490319728851318359375) + (_40677.y * (-0.7373688220977783203125)));
                                            _40675 += _25270;
                                            _40674 += (_25270 * spvDepthCast(_473).sample_compare(_473Smplr, float3(_25280, _25094).xy, _25094));
                                            _40673++;
                                            continue;
                                        }
                                        _40676 = _40674 / _40675;
                                        break;
                                    }
                                    float _40672;
                                    do
                                    {
                                        int _25349 = int(_453._m22.z);
                                        if (_25349 <= 0)
                                        {
                                            _40672 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_25165, _25191.xy, _25191.zw), _25094).xy, _25094);
                                            break;
                                        }
                                        float2 _25372 = (_25165 / _453._m22.xy) + float2(0.5);
                                        float2 _25373 = floor(_25372);
                                        float2 _25378 = _25372 - _25373;
                                        float2 _25381 = _25373 - float2(0.5);
                                        bool _25385 = _25349 == 1;
                                        if (_25385)
                                        {
                                            float2 _25388 = _25378 * 2.0;
                                            _25333[0] = float2(3.0) - _25388;
                                            _25333[1] = float2(1.0) + _25388;
                                            _25334[0] = ((float2(2.0) - _25378) / _25333[0]) - float2(1.0);
                                            _25334[1] = (_25378 / _25333[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25415 = _25378 * 3.0;
                                            _25333[0] = float2(4.0) - _25415;
                                            _25333[1] = float2(7.0);
                                            _25333[2] = float2(1.0) + _25415;
                                            _25334[0] = ((float2(3.0) - (_25378 * 2.0)) / _25333[0]) - float2(2.0);
                                            _25334[1] = (float2(3.0) + _25378) / _25333[1];
                                            _25334[2] = (_25378 / _25333[2]) + float2(2.0);
                                        }
                                        int _43218 = _25385 ? 2 : 3;
                                        int _40662;
                                        float _40665;
                                        _40665 = 0.0;
                                        _40662 = 0;
                                        float _40671;
                                        for (; _40662 < _43218; _40665 = _40671, _40662++)
                                        {
                                            _40671 = _40665;
                                            for (int _40668 = 0; _40668 < _43218; )
                                            {
                                                _40671 += ((_25333[_40668].x * _25333[_40662].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_25381 + float2(_25334[_40668].x, _25334[_40662].y)), _25191.xy, _25191.zw), _25094).xy, _25094));
                                                _40668++;
                                                continue;
                                            }
                                        }
                                        _40672 = _40665 * (_25385 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _40676 = _40672;
                                    break;
                                } while(false);
                                _40678 = _40676;
                                break;
                            } while(false);
                            _24411 = _40647 + ((_40648 - _25031) * _40678);
                        }
                        _40701 = _40647;
                        break;
                    } while(false);
                    _40702 = _40701;
                }
                else
                {
                    float _25517 = (1200.0 / _22564) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                    float _25524 = (-_25517) * _25517;
                    _40702 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25524 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25524 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25524 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25524 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25524 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25524 * 0.13495276868343353271484375));
                }
                float _22685 = dot(_6925, _6907);
                _40921 = _22638 + ((_40702 * _6956) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _22685) * fast::clamp(0.300000011920928955078125 - _22685, 0.0, 1.0)) * _40599) * 2.0));
            }
            else
            {
                _40921 = _22638;
            }
            float3 _40920;
            float3 _40955;
            if (_453._m13.w > 0.5)
            {
                float2 _25589 = fast::clamp(floor(gl_FragCoord.xy * _453._m12.xy), float2(0.0), _453._m13.xy - float2(1.0));
                uint _25617 = uint((((fast::clamp(floor((log2(fast::max(dot(_453._m11.xyz, in.m_4043) + _453._m11.w, 9.9999999747524270787835121154785e-07)) * _453._m12.z) + _453._m12.w), 0.0, _453._m13.z - 1.0) * _453._m13.y) + _25589.y) * _453._m13.x) + _25589.x);
                uint _25619 = _25617 >> uint(2);
                uint _25621 = _25617 & 3u;
                uint _25625 = _4171._m0[_25619][_25621] & 65535u;
                uint _25627 = _4171._m0[_25619][_25621] >> uint(16);
                float3 _40922;
                float3 _40986;
                _40986 = _22651;
                _40922 = _40921;
                float3 _22771;
                spvUnsafeArray<float2, 3> _26184;
                spvUnsafeArray<float2, 3> _26185;
                spvUnsafeArray<float2, 3> _26540;
                spvUnsafeArray<float2, 3> _26541;
                spvUnsafeArray<float2, 3> _27637;
                spvUnsafeArray<float2, 3> _27638;
                spvUnsafeArray<float2, 3> _27993;
                spvUnsafeArray<float2, 3> _27994;
                spvUnsafeArray<float2, 3> _28686;
                spvUnsafeArray<float2, 3> _28687;
                spvUnsafeArray<float2, 3> _29042;
                spvUnsafeArray<float2, 3> _29043;
                float3 _42884;
                for (uint _40734 = _25625; _40734 < (_25625 + _25627); _40986 = _22771, _40922 = _42884, _40734++)
                {
                    uint _25633 = _40734 / 3u;
                    uint _25646 = (_4192._m0[_25633 >> uint(2)][_25633 & 3u] >> ((_40734 - (_25633 * 3u)) * 10u)) & 1023u;
                    float3 _25663 = _4036._m0[_25646].xyz - in.m_4043;
                    float _25666 = dot(_25663, _25663);
                    float _25670 = _25666 * _4036._m0[_25646].w;
                    float _25675 = fast::clamp(1.0 - (_25670 * _25670), 0.0, 1.0);
                    float3 _25680 = _25663 * rsqrt(fast::max(_25666, 9.9999999392252902907785028219223e-09));
                    float _25698 = fast::clamp((dot(-_25680, _4078._m0[_25646].xyz) * _4070._m0[_25646].w) + _4078._m0[_25646].w, 0.0, 1.0);
                    float3 _25711 = _4070._m0[_25646].xyz * ((((_25675 * _25675) * _25698) * _25698) / fast::max(_25666, 9.9999997473787516355514526367188e-05));
                    float _41050;
                    if (_6930)
                    {
                        float _41049;
                        do
                        {
                            uint _25749 = uint(_453._m21.z);
                            if (_25646 < _25749)
                            {
                                float _25771 = _453._m26[_25646].z * fast::max((_453._m15[_25646] * float4(in.m_4043, 1.0)).w, 0.0);
                                float4 _25795 = _453._m15[_25646] * float4((in.m_4043 + (_6925 * (_25771 * _453._m25.x))) + (_25680 * (_25771 * _453._m25.y)), 1.0);
                                float _25797 = _25795.w;
                                if (_25797 <= 0.0)
                                {
                                    _41049 = 1.0;
                                    break;
                                }
                                float3 _25806 = _25795.xyz / float3(_25797);
                                float _25808 = _25806.x;
                                bool _25809 = _25808 < 0.0;
                                bool _25816;
                                if (!_25809)
                                {
                                    _25816 = _25808 > 1.0;
                                }
                                else
                                {
                                    _25816 = _25809;
                                }
                                bool _25823;
                                if (!_25816)
                                {
                                    _25823 = _25806.y < 0.0;
                                }
                                else
                                {
                                    _25823 = _25816;
                                }
                                bool _25830;
                                if (!_25823)
                                {
                                    _25830 = _25806.y > 1.0;
                                }
                                else
                                {
                                    _25830 = _25823;
                                }
                                bool _25837;
                                if (!_25830)
                                {
                                    _25837 = _25806.z > 1.0;
                                }
                                else
                                {
                                    _25837 = _25830;
                                }
                                if (_25837)
                                {
                                    _41049 = 1.0;
                                    break;
                                }
                                float _25843 = _25806.z;
                                float2 _26016 = _453._m26[_25646].xy + (_25806.xy * _453._m23.zw);
                                float2 _26029 = _453._m22.xy * 0.5;
                                float4 _26042 = float4(_453._m26[_25646].xy + _26029, (_453._m26[_25646].xy + _453._m23.zw) - _26029);
                                float _41047;
                                do
                                {
                                    int _26059 = int(_453._m25.z);
                                    if (_26059 > 0)
                                    {
                                        float2 _26093 = _453._m22.xy * _453._m25.w;
                                        float _26095 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26103 = 1.0 / float(_26059);
                                        float _41045;
                                        float _41046;
                                        float2 _41048;
                                        _41048 = float2(cos(_26095), sin(_26095));
                                        _41046 = 0.0;
                                        _41045 = 0.0;
                                        for (int _41044 = 0; _41044 < _26059; )
                                        {
                                            float _26114 = (float(_41044) + 0.5) * _26103;
                                            float2 _26118 = _41048 * sqrt(_26114);
                                            float _26121 = 1.0 - (0.5 * _26114);
                                            _41048 = float2((_41048.x * (-0.7373688220977783203125)) - (_41048.y * 0.675490319728851318359375), (_41048.x * 0.675490319728851318359375) + (_41048.y * (-0.7373688220977783203125)));
                                            _41046 += _26121;
                                            _41045 += (_26121 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_26016 + (_26118 * _26093), _26042.xy, _26042.zw), _25843).xy, _25843));
                                            _41044++;
                                            continue;
                                        }
                                        _41047 = _41045 / _41046;
                                        break;
                                    }
                                    float _41043;
                                    do
                                    {
                                        int _26200 = int(_453._m22.z);
                                        if (_26200 <= 0)
                                        {
                                            float2 _26210 = fast::clamp(_26016, _26042.xy, _26042.zw);
                                            _41043 = spvDepthCast(_473).sample_compare(_473Smplr, float3(_26210, _25843).xy, _25843);
                                            break;
                                        }
                                        float2 _26223 = (_26016 / _453._m22.xy) + float2(0.5);
                                        float2 _26224 = floor(_26223);
                                        float2 _26229 = _26223 - _26224;
                                        float2 _26232 = _26224 - float2(0.5);
                                        bool _26236 = _26200 == 1;
                                        if (_26236)
                                        {
                                            float2 _26239 = _26229 * 2.0;
                                            _26184[0] = float2(3.0) - _26239;
                                            _26184[1] = float2(1.0) + _26239;
                                            _26185[0] = ((float2(2.0) - _26229) / _26184[0]) - float2(1.0);
                                            _26185[1] = (_26229 / _26184[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26266 = _26229 * 3.0;
                                            _26184[0] = float2(4.0) - _26266;
                                            _26184[1] = float2(7.0);
                                            _26184[2] = float2(1.0) + _26266;
                                            _26185[0] = ((float2(3.0) - (_26229 * 2.0)) / _26184[0]) - float2(2.0);
                                            _26185[1] = (float2(3.0) + _26229) / _26184[1];
                                            _26185[2] = (_26229 / _26184[2]) + float2(2.0);
                                        }
                                        int _43220 = _26236 ? 2 : 3;
                                        int _41033;
                                        float _41036;
                                        _41036 = 0.0;
                                        _41033 = 0;
                                        float _41042;
                                        for (; _41033 < _43220; _41036 = _41042, _41033++)
                                        {
                                            _41042 = _41036;
                                            for (int _41039 = 0; _41039 < _43220; )
                                            {
                                                _41042 += ((_26184[_41039].x * _26184[_41033].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_26232 + float2(_26185[_41039].x, _26185[_41033].y)), _26042.xy, _26042.zw), _25843).xy, _25843));
                                                _41039++;
                                                continue;
                                            }
                                        }
                                        _41043 = _41036 * (_26236 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41047 = _41043;
                                    break;
                                } while(false);
                                _41049 = _41047;
                                break;
                            }
                            uint _25855 = _25646 - _25749;
                            if (_25855 >= uint(_453._m21.w))
                            {
                                _41049 = 1.0;
                                break;
                            }
                            float _25876 = _453._m27[_25855].w * length(in.m_4043 - _453._m27[_25855].xyz);
                            float3 _25894 = ((in.m_4043 + (_6925 * (_25876 * _453._m25.x))) + (_25680 * (_25876 * _453._m25.y))) - _453._m27[_25855].xyz;
                            float3 _25896 = abs(_25894);
                            float _25898 = _25896.x;
                            float _25900 = _25896.y;
                            bool _25901 = _25898 >= _25900;
                            bool _25909;
                            if (_25901)
                            {
                                _25909 = _25898 >= _25896.z;
                            }
                            else
                            {
                                _25909 = _25901;
                            }
                            float _41013;
                            int _41015;
                            if (_25909)
                            {
                                _41015 = (_25894.x > 0.0) ? 0 : 1;
                                _41013 = _25898;
                            }
                            else
                            {
                                float _25921 = _25896.z;
                                bool _25922 = _25900 >= _25921;
                                int _41016;
                                if (_25922)
                                {
                                    _41016 = (_25894.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _41016 = (_25894.z > 0.0) ? 4 : 5;
                                }
                                _41015 = _41016;
                                _41013 = _25922 ? _25900 : _25921;
                            }
                            if (_41013 <= 0.0)
                            {
                                _41049 = 1.0;
                                break;
                            }
                            float2 _25959 = float2(dot(_25894, _1435[_41015]), dot(_25894, _1444[_41015])) / float2(_41013 * _453._m24.z);
                            float _25966 = _453._m28[_25855].z + (_453._m28[_25855].w / _41013);
                            if (_25966 > 1.0)
                            {
                                _41049 = 1.0;
                                break;
                            }
                            float2 _25984 = _453._m28[_25855].xy + (float2(float(spvSMod(_41015, 3)), float(_41015 / 3)) * _453._m24.xy);
                            float2 _26372 = _25984 + (float2(0.5 + (0.5 * _25959.x), 0.5 - (0.5 * _25959.y)) * _453._m24.xy);
                            float2 _26385 = _453._m22.xy * 0.5;
                            float4 _26398 = float4(_25984 + _26385, (_25984 + _453._m24.xy) - _26385);
                            float _41031;
                            do
                            {
                                int _26415 = int(_453._m25.z);
                                if (_26415 > 0)
                                {
                                    float2 _26449 = _453._m22.xy * _453._m25.w;
                                    float _26451 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26459 = 1.0 / float(_26415);
                                    float _41029;
                                    float _41030;
                                    float2 _41032;
                                    _41032 = float2(cos(_26451), sin(_26451));
                                    _41030 = 0.0;
                                    _41029 = 0.0;
                                    for (int _41028 = 0; _41028 < _26415; )
                                    {
                                        float _26470 = (float(_41028) + 0.5) * _26459;
                                        float2 _26474 = _41032 * sqrt(_26470);
                                        float _26477 = 1.0 - (0.5 * _26470);
                                        _41032 = float2((_41032.x * (-0.7373688220977783203125)) - (_41032.y * 0.675490319728851318359375), (_41032.x * 0.675490319728851318359375) + (_41032.y * (-0.7373688220977783203125)));
                                        _41030 += _26477;
                                        _41029 += (_26477 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_26372 + (_26474 * _26449), _26398.xy, _26398.zw), _25966).xy, _25966));
                                        _41028++;
                                        continue;
                                    }
                                    _41031 = _41029 / _41030;
                                    break;
                                }
                                float _41027;
                                do
                                {
                                    int _26556 = int(_453._m22.z);
                                    if (_26556 <= 0)
                                    {
                                        _41027 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_26372, _26398.xy, _26398.zw), _25966).xy, _25966);
                                        break;
                                    }
                                    float2 _26579 = (_26372 / _453._m22.xy) + float2(0.5);
                                    float2 _26580 = floor(_26579);
                                    float2 _26585 = _26579 - _26580;
                                    float2 _26588 = _26580 - float2(0.5);
                                    bool _26592 = _26556 == 1;
                                    if (_26592)
                                    {
                                        float2 _26595 = _26585 * 2.0;
                                        _26540[0] = float2(3.0) - _26595;
                                        _26540[1] = float2(1.0) + _26595;
                                        _26541[0] = ((float2(2.0) - _26585) / _26540[0]) - float2(1.0);
                                        _26541[1] = (_26585 / _26540[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _26622 = _26585 * 3.0;
                                        _26540[0] = float2(4.0) - _26622;
                                        _26540[1] = float2(7.0);
                                        _26540[2] = float2(1.0) + _26622;
                                        _26541[0] = ((float2(3.0) - (_26585 * 2.0)) / _26540[0]) - float2(2.0);
                                        _26541[1] = (float2(3.0) + _26585) / _26540[1];
                                        _26541[2] = (_26585 / _26540[2]) + float2(2.0);
                                    }
                                    int _43223 = _26592 ? 2 : 3;
                                    int _41017;
                                    float _41020;
                                    _41020 = 0.0;
                                    _41017 = 0;
                                    float _41026;
                                    for (; _41017 < _43223; _41020 = _41026, _41017++)
                                    {
                                        _41026 = _41020;
                                        for (int _41023 = 0; _41023 < _43223; )
                                        {
                                            _41026 += ((_26540[_41023].x * _26540[_41017].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_26588 + float2(_26541[_41023].x, _26541[_41017].y)), _26398.xy, _26398.zw), _25966).xy, _25966));
                                            _41023++;
                                            continue;
                                        }
                                    }
                                    _41027 = _41020 * (_26592 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41031 = _41027;
                                break;
                            } while(false);
                            _41049 = _41031;
                            break;
                        } while(false);
                        _41050 = _41049;
                    }
                    else
                    {
                        _41050 = 1.0;
                    }
                    float _22735 = dot(_40609, _25680);
                    float3 _22739 = float3(dot(_40607, _25680), _22735, dot(_40611, _25680));
                    float3 _41053;
                    if (_22540)
                    {
                        float3 _26726 = fast::clamp(_22739, float3(-1.0), float3(1.0));
                        float3 _26733 = sqrt(fast::max(float3(1.0) - (_26726 * _26726), float3(0.0)));
                        float3 _41052;
                        _41052 = float3(0.0);
                        for (int _41051 = 0; _41051 < 2; )
                        {
                            _41052 += ((((fast::max(_26726, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_26726 * _4541[_41051]) - (_26733 * _4548[_41051]), float3(0.0)) + fast::max((_26726 * _4541[_41051]) + (_26733 * _4548[_41051]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_26726 * _4554[_41051]) - (_26733 * _4561[_41051]), float3(0.0)) + fast::max((_26726 * _4554[_41051]) + (_26733 * _4561[_41051]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41051 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _41051++;
                            continue;
                        }
                        _41053 = mix(fast::max(_22739, float3(0.0)), _41052, _22524);
                    }
                    else
                    {
                        _41053 = float3(fast::max(_22735, 0.0));
                    }
                    float3 _22758 = _40922 + ((_41053 * _25711) * _41050);
                    float3 _41101;
                    do
                    {
                        float3 _26843 = fast::normalize(_25680 + _6914);
                        float _26847 = fast::clamp(dot(_40598, _25680), 0.0, 1.0);
                        if (_26847 <= 0.0)
                        {
                            _41101 = float3(0.0);
                            break;
                        }
                        float _26855 = fast::clamp(dot(_40598, _26843), 0.0, 1.0);
                        float _26866 = fast::clamp(_40596 * _4287._m2.x, 0.04500000178813934326171875, 1.0);
                        float _26869 = _26866 * _26866;
                        float _26929 = _26869 * _26869;
                        float _26932 = _26855 * _26855;
                        float _26936 = (_26932 * (_26929 - 1.0)) + 1.0;
                        float _26954 = _22510 * _22510;
                        float _26956 = 1.0 - _26929;
                        float _26965 = _26847 * _26847;
                        float _26877 = (_26929 / ((3.1415927410125732421875 * _26936) * _26936)) * (0.5 / fast::max((_26847 * sqrt((_26954 * _26956) + _26929)) + (_22510 * sqrt((_26965 * _26956) + _26929)), 9.9999997473787516355514526367188e-06));
                        float _41100;
                        if (_4287._m2.w > 0.5)
                        {
                            float _26886 = fast::clamp(_40596 * _4287._m2.y, 0.04500000178813934326171875, 1.0);
                            float _26889 = _26886 * _26886;
                            float _26984 = _26889 * _26889;
                            float _26991 = (_26932 * (_26984 - 1.0)) + 1.0;
                            float _27011 = 1.0 - _26984;
                            _41100 = mix(_26877, (_26984 / ((3.1415927410125732421875 * _26991) * _26991)) * (0.5 / fast::max((_26847 * sqrt((_26954 * _27011) + _26984)) + (_22510 * sqrt((_26965 * _27011) + _26984)), 9.9999997473787516355514526367188e-06)), _4287._m2.z);
                        }
                        else
                        {
                            _41100 = _26877;
                        }
                        _41101 = (_22518 + ((float3(1.0) - _22518) * powr(1.0 - fast::clamp(dot(_6914, _26843), 0.0, 1.0), 5.0))) * ((_41100 * 3.1415927410125732421875) * _26847);
                        break;
                    } while(false);
                    _22771 = _40986 + ((_41101 * _25711) * _41050);
                    bool _22780;
                    if (_22550)
                    {
                        _22780 = dot(_6925, _25680) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _22780 = _22550;
                    }
                    if (_22780)
                    {
                        float3 _41245;
                        if (_6930)
                        {
                            float3 _41244;
                            do
                            {
                                if (_25646 >= uint(_453._m21.z + _453._m21.w))
                                {
                                    float _27128 = (1200.0 / _22564) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                                    float _27135 = (-_27128) * _27128;
                                    _41244 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27135 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27135 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27135 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27135 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27135 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27135 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _27202;
                                bool _27205;
                                float3 _27073 = in.m_4043 - (_6925 * 0.0040000001899898052215576171875);
                                float3 _27077 = _27073 + (_25680 * 0.0199999995529651641845703125);
                                float _41163;
                                do
                                {
                                    _27202 = uint(_453._m21.z);
                                    _27205 = _25646 < _27202;
                                    if (_27205)
                                    {
                                        float _27224 = _453._m26[_25646].z * fast::max((_453._m15[_25646] * float4(_27077, 1.0)).w, 0.0);
                                        float4 _27248 = _453._m15[_25646] * float4((_27077 + (_6925 * (_27224 * _453._m25.x))) + (_25680 * (_27224 * _453._m25.y)), 1.0);
                                        float _27250 = _27248.w;
                                        if (_27250 <= 0.0)
                                        {
                                            _41163 = 1.0;
                                            break;
                                        }
                                        float3 _27259 = _27248.xyz / float3(_27250);
                                        float _27261 = _27259.x;
                                        bool _27262 = _27261 < 0.0;
                                        bool _27269;
                                        if (!_27262)
                                        {
                                            _27269 = _27261 > 1.0;
                                        }
                                        else
                                        {
                                            _27269 = _27262;
                                        }
                                        bool _27276;
                                        if (!_27269)
                                        {
                                            _27276 = _27259.y < 0.0;
                                        }
                                        else
                                        {
                                            _27276 = _27269;
                                        }
                                        bool _27283;
                                        if (!_27276)
                                        {
                                            _27283 = _27259.y > 1.0;
                                        }
                                        else
                                        {
                                            _27283 = _27276;
                                        }
                                        bool _27290;
                                        if (!_27283)
                                        {
                                            _27290 = _27259.z > 1.0;
                                        }
                                        else
                                        {
                                            _27290 = _27283;
                                        }
                                        if (_27290)
                                        {
                                            _41163 = 1.0;
                                            break;
                                        }
                                        float _27296 = _27259.z;
                                        float2 _27469 = _453._m26[_25646].xy + (_27259.xy * _453._m23.zw);
                                        float2 _27482 = _453._m22.xy * 0.5;
                                        float4 _27495 = float4(_453._m26[_25646].xy + _27482, (_453._m26[_25646].xy + _453._m23.zw) - _27482);
                                        float _41161;
                                        do
                                        {
                                            int _27512 = int(_453._m25.z);
                                            if (_27512 > 0)
                                            {
                                                float2 _27546 = _453._m22.xy * _453._m25.w;
                                                float _27548 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _27556 = 1.0 / float(_27512);
                                                float _41159;
                                                float _41160;
                                                float2 _41162;
                                                _41162 = float2(cos(_27548), sin(_27548));
                                                _41160 = 0.0;
                                                _41159 = 0.0;
                                                for (int _41158 = 0; _41158 < _27512; )
                                                {
                                                    float _27567 = (float(_41158) + 0.5) * _27556;
                                                    float2 _27571 = _41162 * sqrt(_27567);
                                                    float _27574 = 1.0 - (0.5 * _27567);
                                                    _41162 = float2((_41162.x * (-0.7373688220977783203125)) - (_41162.y * 0.675490319728851318359375), (_41162.x * 0.675490319728851318359375) + (_41162.y * (-0.7373688220977783203125)));
                                                    _41160 += _27574;
                                                    _41159 += (_27574 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27469 + (_27571 * _27546), _27495.xy, _27495.zw), _27296).xy, _27296));
                                                    _41158++;
                                                    continue;
                                                }
                                                _41161 = _41159 / _41160;
                                                break;
                                            }
                                            float _41157;
                                            do
                                            {
                                                int _27653 = int(_453._m22.z);
                                                if (_27653 <= 0)
                                                {
                                                    _41157 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27469, _27495.xy, _27495.zw), _27296).xy, _27296);
                                                    break;
                                                }
                                                float2 _27676 = (_27469 / _453._m22.xy) + float2(0.5);
                                                float2 _27677 = floor(_27676);
                                                float2 _27682 = _27676 - _27677;
                                                float2 _27685 = _27677 - float2(0.5);
                                                bool _27689 = _27653 == 1;
                                                if (_27689)
                                                {
                                                    float2 _27692 = _27682 * 2.0;
                                                    _27637[0] = float2(3.0) - _27692;
                                                    _27637[1] = float2(1.0) + _27692;
                                                    _27638[0] = ((float2(2.0) - _27682) / _27637[0]) - float2(1.0);
                                                    _27638[1] = (_27682 / _27637[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _27719 = _27682 * 3.0;
                                                    _27637[0] = float2(4.0) - _27719;
                                                    _27637[1] = float2(7.0);
                                                    _27637[2] = float2(1.0) + _27719;
                                                    _27638[0] = ((float2(3.0) - (_27682 * 2.0)) / _27637[0]) - float2(2.0);
                                                    _27638[1] = (float2(3.0) + _27682) / _27637[1];
                                                    _27638[2] = (_27682 / _27637[2]) + float2(2.0);
                                                }
                                                int _43225 = _27689 ? 2 : 3;
                                                int _41147;
                                                float _41150;
                                                _41150 = 0.0;
                                                _41147 = 0;
                                                float _41156;
                                                for (; _41147 < _43225; _41150 = _41156, _41147++)
                                                {
                                                    _41156 = _41150;
                                                    for (int _41153 = 0; _41153 < _43225; )
                                                    {
                                                        _41156 += ((_27637[_41153].x * _27637[_41147].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_27685 + float2(_27638[_41153].x, _27638[_41147].y)), _27495.xy, _27495.zw), _27296).xy, _27296));
                                                        _41153++;
                                                        continue;
                                                    }
                                                }
                                                _41157 = _41150 * (_27689 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41161 = _41157;
                                            break;
                                        } while(false);
                                        _41163 = _41161;
                                        break;
                                    }
                                    uint _27308 = _25646 - _27202;
                                    if (_27308 >= uint(_453._m21.w))
                                    {
                                        _41163 = 1.0;
                                        break;
                                    }
                                    float _27329 = _453._m27[_27308].w * length(_27077 - _453._m27[_27308].xyz);
                                    float3 _27347 = ((_27077 + (_6925 * (_27329 * _453._m25.x))) + (_25680 * (_27329 * _453._m25.y))) - _453._m27[_27308].xyz;
                                    float3 _27349 = abs(_27347);
                                    float _27351 = _27349.x;
                                    float _27353 = _27349.y;
                                    bool _27354 = _27351 >= _27353;
                                    bool _27362;
                                    if (_27354)
                                    {
                                        _27362 = _27351 >= _27349.z;
                                    }
                                    else
                                    {
                                        _27362 = _27354;
                                    }
                                    float _41127;
                                    int _41129;
                                    if (_27362)
                                    {
                                        _41129 = (_27347.x > 0.0) ? 0 : 1;
                                        _41127 = _27351;
                                    }
                                    else
                                    {
                                        float _27374 = _27349.z;
                                        bool _27375 = _27353 >= _27374;
                                        int _41130;
                                        if (_27375)
                                        {
                                            _41130 = (_27347.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _41130 = (_27347.z > 0.0) ? 4 : 5;
                                        }
                                        _41129 = _41130;
                                        _41127 = _27375 ? _27353 : _27374;
                                    }
                                    if (_41127 <= 0.0)
                                    {
                                        _41163 = 1.0;
                                        break;
                                    }
                                    float2 _27412 = float2(dot(_27347, _1435[_41129]), dot(_27347, _1444[_41129])) / float2(_41127 * _453._m24.z);
                                    float _27419 = _453._m28[_27308].z + (_453._m28[_27308].w / _41127);
                                    if (_27419 > 1.0)
                                    {
                                        _41163 = 1.0;
                                        break;
                                    }
                                    float2 _27437 = _453._m28[_27308].xy + (float2(float(spvSMod(_41129, 3)), float(_41129 / 3)) * _453._m24.xy);
                                    float2 _27825 = _27437 + (float2(0.5 + (0.5 * _27412.x), 0.5 - (0.5 * _27412.y)) * _453._m24.xy);
                                    float2 _27838 = _453._m22.xy * 0.5;
                                    float4 _27851 = float4(_27437 + _27838, (_27437 + _453._m24.xy) - _27838);
                                    float _41145;
                                    do
                                    {
                                        int _27868 = int(_453._m25.z);
                                        if (_27868 > 0)
                                        {
                                            float2 _27902 = _453._m22.xy * _453._m25.w;
                                            float _27904 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _27912 = 1.0 / float(_27868);
                                            float _41143;
                                            float _41144;
                                            float2 _41146;
                                            _41146 = float2(cos(_27904), sin(_27904));
                                            _41144 = 0.0;
                                            _41143 = 0.0;
                                            for (int _41142 = 0; _41142 < _27868; )
                                            {
                                                float _27923 = (float(_41142) + 0.5) * _27912;
                                                float2 _27927 = _41146 * sqrt(_27923);
                                                float _27930 = 1.0 - (0.5 * _27923);
                                                _41146 = float2((_41146.x * (-0.7373688220977783203125)) - (_41146.y * 0.675490319728851318359375), (_41146.x * 0.675490319728851318359375) + (_41146.y * (-0.7373688220977783203125)));
                                                _41144 += _27930;
                                                _41143 += (_27930 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27825 + (_27927 * _27902), _27851.xy, _27851.zw), _27419).xy, _27419));
                                                _41142++;
                                                continue;
                                            }
                                            _41145 = _41143 / _41144;
                                            break;
                                        }
                                        float _41141;
                                        do
                                        {
                                            int _28009 = int(_453._m22.z);
                                            if (_28009 <= 0)
                                            {
                                                _41141 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27825, _27851.xy, _27851.zw), _27419).xy, _27419);
                                                break;
                                            }
                                            float2 _28032 = (_27825 / _453._m22.xy) + float2(0.5);
                                            float2 _28033 = floor(_28032);
                                            float2 _28038 = _28032 - _28033;
                                            float2 _28041 = _28033 - float2(0.5);
                                            bool _28045 = _28009 == 1;
                                            if (_28045)
                                            {
                                                float2 _28048 = _28038 * 2.0;
                                                _27993[0] = float2(3.0) - _28048;
                                                _27993[1] = float2(1.0) + _28048;
                                                _27994[0] = ((float2(2.0) - _28038) / _27993[0]) - float2(1.0);
                                                _27994[1] = (_28038 / _27993[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _28075 = _28038 * 3.0;
                                                _27993[0] = float2(4.0) - _28075;
                                                _27993[1] = float2(7.0);
                                                _27993[2] = float2(1.0) + _28075;
                                                _27994[0] = ((float2(3.0) - (_28038 * 2.0)) / _27993[0]) - float2(2.0);
                                                _27994[1] = (float2(3.0) + _28038) / _27993[1];
                                                _27994[2] = (_28038 / _27993[2]) + float2(2.0);
                                            }
                                            int _43228 = _28045 ? 2 : 3;
                                            int _41131;
                                            float _41134;
                                            _41134 = 0.0;
                                            _41131 = 0;
                                            float _41140;
                                            for (; _41131 < _43228; _41134 = _41140, _41131++)
                                            {
                                                _41140 = _41134;
                                                for (int _41137 = 0; _41137 < _43228; )
                                                {
                                                    _41140 += ((_27993[_41137].x * _27993[_41131].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_28041 + float2(_27994[_41137].x, _27994[_41131].y)), _27851.xy, _27851.zw), _27419).xy, _27419));
                                                    _41137++;
                                                    continue;
                                                }
                                            }
                                            _41141 = _41134 * (_28045 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _41145 = _41141;
                                        break;
                                    } while(false);
                                    _41163 = _41145;
                                    break;
                                } while(false);
                                if (_41163 <= 0.0)
                                {
                                    _41244 = float3(0.0);
                                    break;
                                }
                                float3 _41165;
                                float3 _41166;
                                _41166 = float3(1.0);
                                _41165 = float3(0.0);
                                float3 _27111;
                                float3 _28213;
                                for (int _41164 = 0; _41164 < 4; _41166 = _28213, _41165 = _27111, _41164++)
                                {
                                    float _28177 = (_4394[_41164] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                                    float _28184 = (-_28177) * _28177;
                                    _28213 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28184 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28184 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28184 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28184 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28184 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28184 * 0.13495276868343353271484375));
                                    float3 _27104 = _27073 + (_25680 * _4394[_41164]);
                                    float _41203;
                                    do
                                    {
                                        if (_27205)
                                        {
                                            float _28273 = _453._m26[_25646].z * fast::max((_453._m15[_25646] * float4(_27104, 1.0)).w, 0.0);
                                            float4 _28297 = _453._m15[_25646] * float4((_27104 + (_6925 * (_28273 * _453._m25.x))) + (_25680 * (_28273 * _453._m25.y)), 1.0);
                                            float _28299 = _28297.w;
                                            if (_28299 <= 0.0)
                                            {
                                                _41203 = 1.0;
                                                break;
                                            }
                                            float3 _28308 = _28297.xyz / float3(_28299);
                                            float _28310 = _28308.x;
                                            bool _28311 = _28310 < 0.0;
                                            bool _28318;
                                            if (!_28311)
                                            {
                                                _28318 = _28310 > 1.0;
                                            }
                                            else
                                            {
                                                _28318 = _28311;
                                            }
                                            bool _28325;
                                            if (!_28318)
                                            {
                                                _28325 = _28308.y < 0.0;
                                            }
                                            else
                                            {
                                                _28325 = _28318;
                                            }
                                            bool _28332;
                                            if (!_28325)
                                            {
                                                _28332 = _28308.y > 1.0;
                                            }
                                            else
                                            {
                                                _28332 = _28325;
                                            }
                                            bool _28339;
                                            if (!_28332)
                                            {
                                                _28339 = _28308.z > 1.0;
                                            }
                                            else
                                            {
                                                _28339 = _28332;
                                            }
                                            if (_28339)
                                            {
                                                _41203 = 1.0;
                                                break;
                                            }
                                            float _28345 = _28308.z;
                                            float2 _28518 = _453._m26[_25646].xy + (_28308.xy * _453._m23.zw);
                                            float2 _28531 = _453._m22.xy * 0.5;
                                            float4 _28544 = float4(_453._m26[_25646].xy + _28531, (_453._m26[_25646].xy + _453._m23.zw) - _28531);
                                            float _41201;
                                            do
                                            {
                                                int _28561 = int(_453._m25.z);
                                                if (_28561 > 0)
                                                {
                                                    float2 _28595 = _453._m22.xy * _453._m25.w;
                                                    float _28597 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _28605 = 1.0 / float(_28561);
                                                    float _41199;
                                                    float _41200;
                                                    float2 _41202;
                                                    _41202 = float2(cos(_28597), sin(_28597));
                                                    _41200 = 0.0;
                                                    _41199 = 0.0;
                                                    for (int _41198 = 0; _41198 < _28561; )
                                                    {
                                                        float _28616 = (float(_41198) + 0.5) * _28605;
                                                        float2 _28620 = _41202 * sqrt(_28616);
                                                        float _28623 = 1.0 - (0.5 * _28616);
                                                        _41202 = float2((_41202.x * (-0.7373688220977783203125)) - (_41202.y * 0.675490319728851318359375), (_41202.x * 0.675490319728851318359375) + (_41202.y * (-0.7373688220977783203125)));
                                                        _41200 += _28623;
                                                        _41199 += (_28623 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28518 + (_28620 * _28595), _28544.xy, _28544.zw), _28345).xy, _28345));
                                                        _41198++;
                                                        continue;
                                                    }
                                                    _41201 = _41199 / _41200;
                                                    break;
                                                }
                                                float _41197;
                                                do
                                                {
                                                    int _28702 = int(_453._m22.z);
                                                    if (_28702 <= 0)
                                                    {
                                                        _41197 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28518, _28544.xy, _28544.zw), _28345).xy, _28345);
                                                        break;
                                                    }
                                                    float2 _28725 = (_28518 / _453._m22.xy) + float2(0.5);
                                                    float2 _28726 = floor(_28725);
                                                    float2 _28731 = _28725 - _28726;
                                                    float2 _28734 = _28726 - float2(0.5);
                                                    bool _28738 = _28702 == 1;
                                                    if (_28738)
                                                    {
                                                        float2 _28741 = _28731 * 2.0;
                                                        _28686[0] = float2(3.0) - _28741;
                                                        _28686[1] = float2(1.0) + _28741;
                                                        _28687[0] = ((float2(2.0) - _28731) / _28686[0]) - float2(1.0);
                                                        _28687[1] = (_28731 / _28686[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _28768 = _28731 * 3.0;
                                                        _28686[0] = float2(4.0) - _28768;
                                                        _28686[1] = float2(7.0);
                                                        _28686[2] = float2(1.0) + _28768;
                                                        _28687[0] = ((float2(3.0) - (_28731 * 2.0)) / _28686[0]) - float2(2.0);
                                                        _28687[1] = (float2(3.0) + _28731) / _28686[1];
                                                        _28687[2] = (_28731 / _28686[2]) + float2(2.0);
                                                    }
                                                    int _43230 = _28738 ? 2 : 3;
                                                    int _41187;
                                                    float _41190;
                                                    _41190 = 0.0;
                                                    _41187 = 0;
                                                    float _41196;
                                                    for (; _41187 < _43230; _41190 = _41196, _41187++)
                                                    {
                                                        _41196 = _41190;
                                                        for (int _41193 = 0; _41193 < _43230; )
                                                        {
                                                            _41196 += ((_28686[_41193].x * _28686[_41187].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_28734 + float2(_28687[_41193].x, _28687[_41187].y)), _28544.xy, _28544.zw), _28345).xy, _28345));
                                                            _41193++;
                                                            continue;
                                                        }
                                                    }
                                                    _41197 = _41190 * (_28738 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _41201 = _41197;
                                                break;
                                            } while(false);
                                            _41203 = _41201;
                                            break;
                                        }
                                        uint _28357 = _25646 - _27202;
                                        if (_28357 >= uint(_453._m21.w))
                                        {
                                            _41203 = 1.0;
                                            break;
                                        }
                                        float _28378 = _453._m27[_28357].w * length(_27104 - _453._m27[_28357].xyz);
                                        float3 _28396 = ((_27104 + (_6925 * (_28378 * _453._m25.x))) + (_25680 * (_28378 * _453._m25.y))) - _453._m27[_28357].xyz;
                                        float3 _28398 = abs(_28396);
                                        float _28400 = _28398.x;
                                        float _28402 = _28398.y;
                                        bool _28403 = _28400 >= _28402;
                                        bool _28411;
                                        if (_28403)
                                        {
                                            _28411 = _28400 >= _28398.z;
                                        }
                                        else
                                        {
                                            _28411 = _28403;
                                        }
                                        float _41167;
                                        int _41169;
                                        if (_28411)
                                        {
                                            _41169 = (_28396.x > 0.0) ? 0 : 1;
                                            _41167 = _28400;
                                        }
                                        else
                                        {
                                            float _28423 = _28398.z;
                                            bool _28424 = _28402 >= _28423;
                                            int _41170;
                                            if (_28424)
                                            {
                                                _41170 = (_28396.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _41170 = (_28396.z > 0.0) ? 4 : 5;
                                            }
                                            _41169 = _41170;
                                            _41167 = _28424 ? _28402 : _28423;
                                        }
                                        if (_41167 <= 0.0)
                                        {
                                            _41203 = 1.0;
                                            break;
                                        }
                                        float2 _28461 = float2(dot(_28396, _1435[_41169]), dot(_28396, _1444[_41169])) / float2(_41167 * _453._m24.z);
                                        float _28468 = _453._m28[_28357].z + (_453._m28[_28357].w / _41167);
                                        if (_28468 > 1.0)
                                        {
                                            _41203 = 1.0;
                                            break;
                                        }
                                        float2 _28486 = _453._m28[_28357].xy + (float2(float(spvSMod(_41169, 3)), float(_41169 / 3)) * _453._m24.xy);
                                        float2 _28874 = _28486 + (float2(0.5 + (0.5 * _28461.x), 0.5 - (0.5 * _28461.y)) * _453._m24.xy);
                                        float2 _28887 = _453._m22.xy * 0.5;
                                        float4 _28900 = float4(_28486 + _28887, (_28486 + _453._m24.xy) - _28887);
                                        float _41185;
                                        do
                                        {
                                            int _28917 = int(_453._m25.z);
                                            if (_28917 > 0)
                                            {
                                                float2 _28951 = _453._m22.xy * _453._m25.w;
                                                float _28953 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28961 = 1.0 / float(_28917);
                                                float _41183;
                                                float _41184;
                                                float2 _41186;
                                                _41186 = float2(cos(_28953), sin(_28953));
                                                _41184 = 0.0;
                                                _41183 = 0.0;
                                                for (int _41182 = 0; _41182 < _28917; )
                                                {
                                                    float _28972 = (float(_41182) + 0.5) * _28961;
                                                    float2 _28976 = _41186 * sqrt(_28972);
                                                    float _28979 = 1.0 - (0.5 * _28972);
                                                    _41186 = float2((_41186.x * (-0.7373688220977783203125)) - (_41186.y * 0.675490319728851318359375), (_41186.x * 0.675490319728851318359375) + (_41186.y * (-0.7373688220977783203125)));
                                                    _41184 += _28979;
                                                    _41183 += (_28979 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28874 + (_28976 * _28951), _28900.xy, _28900.zw), _28468).xy, _28468));
                                                    _41182++;
                                                    continue;
                                                }
                                                _41185 = _41183 / _41184;
                                                break;
                                            }
                                            float _41181;
                                            do
                                            {
                                                int _29058 = int(_453._m22.z);
                                                if (_29058 <= 0)
                                                {
                                                    _41181 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28874, _28900.xy, _28900.zw), _28468).xy, _28468);
                                                    break;
                                                }
                                                float2 _29081 = (_28874 / _453._m22.xy) + float2(0.5);
                                                float2 _29082 = floor(_29081);
                                                float2 _29087 = _29081 - _29082;
                                                float2 _29090 = _29082 - float2(0.5);
                                                bool _29094 = _29058 == 1;
                                                if (_29094)
                                                {
                                                    float2 _29097 = _29087 * 2.0;
                                                    _29042[0] = float2(3.0) - _29097;
                                                    _29042[1] = float2(1.0) + _29097;
                                                    _29043[0] = ((float2(2.0) - _29087) / _29042[0]) - float2(1.0);
                                                    _29043[1] = (_29087 / _29042[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29124 = _29087 * 3.0;
                                                    _29042[0] = float2(4.0) - _29124;
                                                    _29042[1] = float2(7.0);
                                                    _29042[2] = float2(1.0) + _29124;
                                                    _29043[0] = ((float2(3.0) - (_29087 * 2.0)) / _29042[0]) - float2(2.0);
                                                    _29043[1] = (float2(3.0) + _29087) / _29042[1];
                                                    _29043[2] = (_29087 / _29042[2]) + float2(2.0);
                                                }
                                                int _43233 = _29094 ? 2 : 3;
                                                int _41171;
                                                float _41174;
                                                _41174 = 0.0;
                                                _41171 = 0;
                                                float _41180;
                                                for (; _41171 < _43233; _41174 = _41180, _41171++)
                                                {
                                                    _41180 = _41174;
                                                    for (int _41177 = 0; _41177 < _43233; )
                                                    {
                                                        _41180 += ((_29042[_41177].x * _29042[_41171].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_29090 + float2(_29043[_41177].x, _29043[_41171].y)), _28900.xy, _28900.zw), _28468).xy, _28468));
                                                        _41177++;
                                                        continue;
                                                    }
                                                }
                                                _41181 = _41174 * (_29094 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41185 = _41181;
                                            break;
                                        } while(false);
                                        _41203 = _41185;
                                        break;
                                    } while(false);
                                    _27111 = _41165 + ((_41166 - _28213) * _41203);
                                }
                                _41244 = _41165;
                                break;
                            } while(false);
                            _41245 = _41244;
                        }
                        else
                        {
                            float _29226 = (1200.0 / _22564) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _29233 = (-_29226) * _29226;
                            _41245 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29233 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29233 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29233 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29233 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29233 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29233 * 0.13495276868343353271484375));
                        }
                        float _22798 = dot(_6925, _25680);
                        _42884 = _22758 + ((_41245 * _25711) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _22798) * fast::clamp(0.300000011920928955078125 - _22798, 0.0, 1.0)) * _40599) * 2.0));
                    }
                    else
                    {
                        _42884 = _22758;
                    }
                }
                _40955 = _40986;
                _40920 = _40922;
            }
            else
            {
                _40955 = _22651;
                _40920 = _40921;
            }
            float _22825 = fast::clamp(_40596 * mix(_4287._m2.x, _4287._m2.y, _4287._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _22829 = reflect(-_6914, _40598);
            bool _29287 = _453._m29.x > 0.5;
            float3 _40785;
            float3 _40795;
            if (_29287)
            {
                float _29381 = (_453._m29.z * _40598.x) - (_453._m29.w * _40598.z);
                float _29394 = (_453._m29.w * _40598.x) + (_453._m29.z * _40598.z);
                float _29412 = 1.09254801273345947265625 * _29381;
                spvUnsafeArray<float, 9> _36853 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40598.y, 0.48860299587249755859375 * _29394, 0.48860299587249755859375 * _29381, _29412 * _40598.y, (1.09254801273345947265625 * _40598.y) * _29394, 0.3153919875621795654296875 * (((3.0 * _29394) * _29394) - 1.0), _29412 * _29394, 0.546274006366729736328125 * ((_29381 * _29381) - (_40598.y * _40598.y)) });
                spvUnsafeArray<float, 9> _29326 = _36853;
                float3 _40770;
                _40770 = float3(0.0);
                for (int _40769 = 0; _40769 < 9; )
                {
                    _40770 += (_3008.read(uint2((int2(496, 256) + int2(_40769, 0))), 0).xyz * _29326[_40769]);
                    _40769++;
                    continue;
                }
                float _29507 = _22829.x;
                float _29512 = _22829.z;
                float2 _29544 = float2((precise::atan2((_453._m29.z * _29507) - (_453._m29.w * _29512), -((_453._m29.w * _29507) + (_453._m29.z * _29512))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_22829.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _29476 = _22825 * 5.0;
                int _29479 = min(int(_29476), 4);
                float2 _29565 = (_29544 * float2(_3065[_29479].zw)) - float2(0.5);
                float2 _29567 = floor(_29565);
                float2 _29570 = _29565 - _29567;
                int _29573 = int(_29567.x);
                int _29576 = int(_29567.y);
                int _40771;
                if (_29573 < 0)
                {
                    _40771 = _29573 + _3065[_29479].z;
                }
                else
                {
                    _40771 = _29573;
                }
                int _40772;
                if (_40771 >= _3065[_29479].z)
                {
                    _40772 = _40771 - _3065[_29479].z;
                }
                else
                {
                    _40772 = _40771;
                }
                int _29596 = _40772 + 1;
                int _43234 = (_29596 == _3065[_29479].z) ? 0 : _29596;
                int _29611 = min((_29576 + 1), (_3065[_29479].w - 1));
                int _29613 = max(_29576, 0);
                float3 _29666 = float3(_29570.x);
                int _29486 = _29479 + 1;
                float2 _29698 = (_29544 * float2(_3065[_29486].zw)) - float2(0.5);
                float2 _29700 = floor(_29698);
                float2 _29703 = _29698 - _29700;
                int _29706 = int(_29700.x);
                int _29709 = int(_29700.y);
                int _40778;
                if (_29706 < 0)
                {
                    _40778 = _29706 + _3065[_29486].z;
                }
                else
                {
                    _40778 = _29706;
                }
                int _40779;
                if (_40778 >= _3065[_29486].z)
                {
                    _40779 = _40778 - _3065[_29486].z;
                }
                else
                {
                    _40779 = _40778;
                }
                int _29729 = _40779 + 1;
                int _43235 = (_29729 == _3065[_29486].z) ? 0 : _29729;
                int _29744 = min((_29709 + 1), (_3065[_29486].w - 1));
                int _29746 = max(_29709, 0);
                float3 _29799 = float3(_29703.x);
                float3 _29501 = mix(mix(mix(_3008.read(uint2((_3065[_29479].xy + int2(_40772, _29613))), 0).xyz, _3008.read(uint2((_3065[_29479].xy + int2(_43234, _29613))), 0).xyz, _29666), mix(_3008.read(uint2((_3065[_29479].xy + int2(_40772, _29611))), 0).xyz, _3008.read(uint2((_3065[_29479].xy + int2(_43234, _29611))), 0).xyz, _29666), float3(_29570.y)), mix(mix(_3008.read(uint2((_3065[_29486].xy + int2(_40779, _29746))), 0).xyz, _3008.read(uint2((_3065[_29486].xy + int2(_43235, _29746))), 0).xyz, _29799), mix(_3008.read(uint2((_3065[_29486].xy + int2(_40779, _29744))), 0).xyz, _3008.read(uint2((_3065[_29486].xy + int2(_43235, _29744))), 0).xyz, _29799), float3(_29703.y)), float3(_29476 - float(_29479))) * _453._m29.y;
                _40795 = _29501;
                _40785 = fast::max(_40770, float3(0.0)) * _453._m29.y;
            }
            else
            {
                float3 _29827 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40598.y * 0.5) + 0.5)) * _453._m8.w;
                _40795 = mix(mix(_453._m9.xyz, _453._m8.xyz, float3((_22829.y * 0.5) + 0.5)) * _453._m8.w, _29827, float3(_22825));
                _40785 = _29827;
            }
            float3 _40886;
            if (_453._m34.y > 0.5)
            {
                int _29964 = int(_453._m34.y);
                int _29967 = int(_453._m34.x);
                float3 _40793;
                _40793 = _40785;
                float3 _42877;
                for (int _40792 = 0; _40792 < _29964; _40793 = _42877, _40792++)
                {
                    int _29979 = 8 * (_29967 + _40792);
                    float4 _30188 = as_type<float4>(_1758._m0[_29979 + 3]);
                    float4 _30232 = as_type<float4>(_1758._m0[_29979]);
                    float4 _30238 = as_type<float4>(_1758._m0[_29979 + 1]);
                    float4 _30244 = as_type<float4>(_1758._m0[_29979 + 2]);
                    float3 _30206 = _30232.xyz;
                    float _30210 = _30232.w;
                    float3 _30213 = _30238.xyz;
                    float _30217 = _30238.w;
                    float3 _30220 = _30244.xyz;
                    float _30224 = _30244.w;
                    float3 _30226 = float3(dot(_30206, in.m_4043) + _30210, dot(_30213, in.m_4043) + _30217, dot(_30220, in.m_4043) + _30224);
                    float3 _29988 = _30188.xyz;
                    float _29990 = _30188.w;
                    float _41008;
                    do
                    {
                        float3 _30256 = _29988 - abs(_30226);
                        float _30264 = fast::min(_30256.x, fast::min(_30256.y, _30256.z));
                        if (_30264 <= 0.0)
                        {
                            _41008 = 0.0;
                            break;
                        }
                        if (_29990 <= 0.0)
                        {
                            _41008 = 1.0;
                            break;
                        }
                        float _30276 = fast::min(_30264 / _29990, 1.0);
                        _41008 = (_30276 * _30276) * (3.0 - (2.0 * _30276));
                        break;
                    } while(false);
                    if (_41008 <= 0.0)
                    {
                        _42877 = _40793;
                        continue;
                    }
                    float3 _29999 = as_type<float4>(_1758._m0[_29979 + 4]).xyz;
                    float4 _30297 = as_type<float4>(_1758._m0[_29979 + 5]);
                    int _30303 = int(((device uint*)&_1758._m0[_29979 + 6])[0u]);
                    float _30313 = dot(_30206, _40598);
                    float _30319 = dot(_30213, _40598);
                    float _30325 = dot(_30220, _40598);
                    float3 _30326 = float3(_30313, _30319, _30325);
                    float3 _30019 = (in.m_4043 + (_40598 * _30297.x)) + (_6914 * _30297.y);
                    float3 _30038 = fast::clamp((((float3(dot(_30206, _30019) + _30210, dot(_30213, _30019) + _30217, dot(_30220, _30019) + _30224) + _29988) / fast::max(_29988 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _29999) - float3(0.5), float3(0.0), _29999 - float3(1.0));
                    int3 _30040 = int3(_29999);
                    int3 _30047 = min(int3(_30038), max((_30040 - int3(2)), int3(0)));
                    float3 _30051 = _30038 - float3(_30047);
                    float _30406 = 0.48860299587249755859375 * _30319;
                    float _30409 = 0.48860299587249755859375 * _30325;
                    float _30412 = 0.48860299587249755859375 * _30313;
                    float _30417 = 1.09254801273345947265625 * _30313;
                    float _30420 = _30417 * _30319;
                    float _30426 = (1.09254801273345947265625 * _30319) * _30325;
                    float _30434 = 0.3153919875621795654296875 * (((3.0 * _30325) * _30325) - 1.0);
                    float _30440 = _30417 * _30325;
                    float _30454 = 0.546274006366729736328125 * ((_30313 * _30313) - (_30319 * _30319));
                    int3 _30473 = _30040 - int3(1);
                    int3 _30474 = min(_30047, _30473);
                    int _30479 = _30040.x;
                    int _30483 = _30040.y;
                    int _30491 = _30303 + ((_30474.x + (_30479 * (_30474.y + (_30483 * _30474.z)))) * 4);
                    float3 _30494 = float3(1.0) - _30051;
                    float3 _30512 = (((((float3(_30474) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _30522 = dot(_30512 * rsqrt(fast::max(dot(_30512, _30512), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    float _30525 = _30494.x;
                    float _30527 = _30494.y;
                    float _30528 = _30525 * _30527;
                    float _30530 = _30494.z;
                    int _30554 = _30491 + 3;
                    float _30540 = ((_30528 * _30530) * ((0.25 * (_30522 * _30522)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_30554])[1u])).y > 0.5);
                    int _30584 = _30491 + 1;
                    int _30588 = _30491 + 2;
                    float2 _30600 = float2(as_type<half2>(_1758._m0[_30491].y));
                    float2 _30609 = float2(as_type<half2>(_1758._m0[_30584].x));
                    float2 _30618 = float2(as_type<half2>(_1758._m0[_30584].w));
                    float2 _30627 = float2(as_type<half2>(_1758._m0[_30588].z));
                    float3 _30715 = (((((((float3(float2(as_type<half2>(_1758._m0[_30491].x)), _30600.x) * 0.2820949852466583251953125) + (float3(_30600.y, float2(as_type<half2>(_1758._m0[_30491].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_30491].w)), _30609.x) * _30409)) + (float3(_30609.y, float2(as_type<half2>(_1758._m0[_30584].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_30584].z)), _30618.x) * _30420)) + (float3(_30618.y, float2(as_type<half2>(_1758._m0[_30588].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_30588].y)), _30627.x) * _30434)) + (float3(_30627.y, float2(as_type<half2>(_1758._m0[_30588].w))) * _30440);
                    int3 _30743 = min((_30047 + int3(1, 0, 0)), _30473);
                    int _30760 = _30303 + ((_30743.x + (_30479 * (_30743.y + (_30483 * _30743.z)))) * 4);
                    float3 _30781 = (((((float3(_30743) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _30791 = dot(_30781 * rsqrt(fast::max(dot(_30781, _30781), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    float _30797 = _30051.x * _30527;
                    int _30823 = _30760 + 3;
                    float _30809 = ((_30797 * _30530) * ((0.25 * (_30791 * _30791)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_30823])[1u])).y > 0.5);
                    int _30853 = _30760 + 1;
                    int _30857 = _30760 + 2;
                    float2 _30869 = float2(as_type<half2>(_1758._m0[_30760].y));
                    float2 _30878 = float2(as_type<half2>(_1758._m0[_30853].x));
                    float2 _30887 = float2(as_type<half2>(_1758._m0[_30853].w));
                    float2 _30896 = float2(as_type<half2>(_1758._m0[_30857].z));
                    float3 _30984 = (((((((float3(float2(as_type<half2>(_1758._m0[_30760].x)), _30869.x) * 0.2820949852466583251953125) + (float3(_30869.y, float2(as_type<half2>(_1758._m0[_30760].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_30760].w)), _30878.x) * _30409)) + (float3(_30878.y, float2(as_type<half2>(_1758._m0[_30853].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_30853].z)), _30887.x) * _30420)) + (float3(_30887.y, float2(as_type<half2>(_1758._m0[_30857].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_30857].y)), _30896.x) * _30434)) + (float3(_30896.y, float2(as_type<half2>(_1758._m0[_30857].w))) * _30440);
                    int3 _31012 = min((_30047 + int3(0, 1, 0)), _30473);
                    int _31029 = _30303 + ((_31012.x + (_30479 * (_31012.y + (_30483 * _31012.z)))) * 4);
                    float3 _31050 = (((((float3(_31012) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _31060 = dot(_31050 * rsqrt(fast::max(dot(_31050, _31050), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    float _31066 = _30525 * _30051.y;
                    int _31092 = _31029 + 3;
                    float _31078 = ((_31066 * _30530) * ((0.25 * (_31060 * _31060)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31092])[1u])).y > 0.5);
                    int _31122 = _31029 + 1;
                    int _31126 = _31029 + 2;
                    float2 _31138 = float2(as_type<half2>(_1758._m0[_31029].y));
                    float2 _31147 = float2(as_type<half2>(_1758._m0[_31122].x));
                    float2 _31156 = float2(as_type<half2>(_1758._m0[_31122].w));
                    float2 _31165 = float2(as_type<half2>(_1758._m0[_31126].z));
                    float3 _31253 = (((((((float3(float2(as_type<half2>(_1758._m0[_31029].x)), _31138.x) * 0.2820949852466583251953125) + (float3(_31138.y, float2(as_type<half2>(_1758._m0[_31029].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_31029].w)), _31147.x) * _30409)) + (float3(_31147.y, float2(as_type<half2>(_1758._m0[_31122].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_31122].z)), _31156.x) * _30420)) + (float3(_31156.y, float2(as_type<half2>(_1758._m0[_31126].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_31126].y)), _31165.x) * _30434)) + (float3(_31165.y, float2(as_type<half2>(_1758._m0[_31126].w))) * _30440);
                    int3 _31281 = min((_30047 + int3(1, 1, 0)), _30473);
                    int _31298 = _30303 + ((_31281.x + (_30479 * (_31281.y + (_30483 * _31281.z)))) * 4);
                    float3 _31319 = (((((float3(_31281) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _31329 = dot(_31319 * rsqrt(fast::max(dot(_31319, _31319), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    float _31335 = _30051.x * _30051.y;
                    int _31361 = _31298 + 3;
                    float _31347 = ((_31335 * _30530) * ((0.25 * (_31329 * _31329)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31361])[1u])).y > 0.5);
                    int _31391 = _31298 + 1;
                    int _31395 = _31298 + 2;
                    float2 _31407 = float2(as_type<half2>(_1758._m0[_31298].y));
                    float2 _31416 = float2(as_type<half2>(_1758._m0[_31391].x));
                    float2 _31425 = float2(as_type<half2>(_1758._m0[_31391].w));
                    float2 _31434 = float2(as_type<half2>(_1758._m0[_31395].z));
                    float3 _31522 = (((((((float3(float2(as_type<half2>(_1758._m0[_31298].x)), _31407.x) * 0.2820949852466583251953125) + (float3(_31407.y, float2(as_type<half2>(_1758._m0[_31298].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_31298].w)), _31416.x) * _30409)) + (float3(_31416.y, float2(as_type<half2>(_1758._m0[_31391].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_31391].z)), _31425.x) * _30420)) + (float3(_31425.y, float2(as_type<half2>(_1758._m0[_31395].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_31395].y)), _31434.x) * _30434)) + (float3(_31434.y, float2(as_type<half2>(_1758._m0[_31395].w))) * _30440);
                    int3 _31550 = min((_30047 + int3(0, 0, 1)), _30473);
                    int _31567 = _30303 + ((_31550.x + (_30479 * (_31550.y + (_30483 * _31550.z)))) * 4);
                    float3 _31588 = (((((float3(_31550) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _31598 = dot(_31588 * rsqrt(fast::max(dot(_31588, _31588), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    int _31630 = _31567 + 3;
                    float _31616 = ((_30528 * _30051.z) * ((0.25 * (_31598 * _31598)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31630])[1u])).y > 0.5);
                    int _31660 = _31567 + 1;
                    int _31664 = _31567 + 2;
                    float2 _31676 = float2(as_type<half2>(_1758._m0[_31567].y));
                    float2 _31685 = float2(as_type<half2>(_1758._m0[_31660].x));
                    float2 _31694 = float2(as_type<half2>(_1758._m0[_31660].w));
                    float2 _31703 = float2(as_type<half2>(_1758._m0[_31664].z));
                    float3 _31791 = (((((((float3(float2(as_type<half2>(_1758._m0[_31567].x)), _31676.x) * 0.2820949852466583251953125) + (float3(_31676.y, float2(as_type<half2>(_1758._m0[_31567].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_31567].w)), _31685.x) * _30409)) + (float3(_31685.y, float2(as_type<half2>(_1758._m0[_31660].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_31660].z)), _31694.x) * _30420)) + (float3(_31694.y, float2(as_type<half2>(_1758._m0[_31664].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_31664].y)), _31703.x) * _30434)) + (float3(_31703.y, float2(as_type<half2>(_1758._m0[_31664].w))) * _30440);
                    float4 _30118 = (((float4((_30715 + (float3(float2(as_type<half2>(_1758._m0[_30554].x)), float2(as_type<half2>(_1758._m0[_30554].y)).x) * _30454)) * _30540, _30540) + float4((_30984 + (float3(float2(as_type<half2>(_1758._m0[_30823].x)), float2(as_type<half2>(_1758._m0[_30823].y)).x) * _30454)) * _30809, _30809)) + float4((_31253 + (float3(float2(as_type<half2>(_1758._m0[_31092].x)), float2(as_type<half2>(_1758._m0[_31092].y)).x) * _30454)) * _31078, _31078)) + float4((_31522 + (float3(float2(as_type<half2>(_1758._m0[_31361].x)), float2(as_type<half2>(_1758._m0[_31361].y)).x) * _30454)) * _31347, _31347)) + float4((_31791 + (float3(float2(as_type<half2>(_1758._m0[_31630].x)), float2(as_type<half2>(_1758._m0[_31630].y)).x) * _30454)) * _31616, _31616);
                    int3 _31819 = min((_30047 + int3(1, 0, 1)), _30473);
                    int _31836 = _30303 + ((_31819.x + (_30479 * (_31819.y + (_30483 * _31819.z)))) * 4);
                    float3 _31857 = (((((float3(_31819) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _31867 = dot(_31857 * rsqrt(fast::max(dot(_31857, _31857), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    int _31899 = _31836 + 3;
                    float _31885 = ((_30797 * _30051.z) * ((0.25 * (_31867 * _31867)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31899])[1u])).y > 0.5);
                    int _31929 = _31836 + 1;
                    int _31933 = _31836 + 2;
                    float2 _31945 = float2(as_type<half2>(_1758._m0[_31836].y));
                    float2 _31954 = float2(as_type<half2>(_1758._m0[_31929].x));
                    float2 _31963 = float2(as_type<half2>(_1758._m0[_31929].w));
                    float2 _31972 = float2(as_type<half2>(_1758._m0[_31933].z));
                    float3 _32060 = (((((((float3(float2(as_type<half2>(_1758._m0[_31836].x)), _31945.x) * 0.2820949852466583251953125) + (float3(_31945.y, float2(as_type<half2>(_1758._m0[_31836].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_31836].w)), _31954.x) * _30409)) + (float3(_31954.y, float2(as_type<half2>(_1758._m0[_31929].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_31929].z)), _31963.x) * _30420)) + (float3(_31963.y, float2(as_type<half2>(_1758._m0[_31933].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_31933].y)), _31972.x) * _30434)) + (float3(_31972.y, float2(as_type<half2>(_1758._m0[_31933].w))) * _30440);
                    int3 _32088 = min((_30047 + int3(0, 1, 1)), _30473);
                    int _32105 = _30303 + ((_32088.x + (_30479 * (_32088.y + (_30483 * _32088.z)))) * 4);
                    float3 _32126 = (((((float3(_32088) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _32136 = dot(_32126 * rsqrt(fast::max(dot(_32126, _32126), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    int _32168 = _32105 + 3;
                    float _32154 = ((_31066 * _30051.z) * ((0.25 * (_32136 * _32136)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_32168])[1u])).y > 0.5);
                    int _32198 = _32105 + 1;
                    int _32202 = _32105 + 2;
                    float2 _32214 = float2(as_type<half2>(_1758._m0[_32105].y));
                    float2 _32223 = float2(as_type<half2>(_1758._m0[_32198].x));
                    float2 _32232 = float2(as_type<half2>(_1758._m0[_32198].w));
                    float2 _32241 = float2(as_type<half2>(_1758._m0[_32202].z));
                    float3 _32329 = (((((((float3(float2(as_type<half2>(_1758._m0[_32105].x)), _32214.x) * 0.2820949852466583251953125) + (float3(_32214.y, float2(as_type<half2>(_1758._m0[_32105].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_32105].w)), _32223.x) * _30409)) + (float3(_32223.y, float2(as_type<half2>(_1758._m0[_32198].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_32198].z)), _32232.x) * _30420)) + (float3(_32232.y, float2(as_type<half2>(_1758._m0[_32202].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_32202].y)), _32241.x) * _30434)) + (float3(_32241.y, float2(as_type<half2>(_1758._m0[_32202].w))) * _30440);
                    int3 _32357 = min((_30047 + int3(1)), _30473);
                    int _32374 = _30303 + ((_32357.x + (_30479 * (_32357.y + (_30483 * _32357.z)))) * 4);
                    float3 _32395 = (((((float3(_32357) + float3(0.5)) / _29999) * _29988) * 2.0) - _29988) - _30226;
                    float _32405 = dot(_32395 * rsqrt(fast::max(dot(_32395, _32395), 1.0000000133514319600180897396058e-10)), _30326) + 1.0;
                    int _32437 = _32374 + 3;
                    float _32423 = ((_31335 * _30051.z) * ((0.25 * (_32405 * _32405)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_32437])[1u])).y > 0.5);
                    int _32467 = _32374 + 1;
                    int _32471 = _32374 + 2;
                    float2 _32483 = float2(as_type<half2>(_1758._m0[_32374].y));
                    float2 _32492 = float2(as_type<half2>(_1758._m0[_32467].x));
                    float2 _32501 = float2(as_type<half2>(_1758._m0[_32467].w));
                    float2 _32510 = float2(as_type<half2>(_1758._m0[_32471].z));
                    float3 _32598 = (((((((float3(float2(as_type<half2>(_1758._m0[_32374].x)), _32483.x) * 0.2820949852466583251953125) + (float3(_32483.y, float2(as_type<half2>(_1758._m0[_32374].z))) * _30406)) + (float3(float2(as_type<half2>(_1758._m0[_32374].w)), _32492.x) * _30409)) + (float3(_32492.y, float2(as_type<half2>(_1758._m0[_32467].y))) * _30412)) + (float3(float2(as_type<half2>(_1758._m0[_32467].z)), _32501.x) * _30420)) + (float3(_32501.y, float2(as_type<half2>(_1758._m0[_32471].x))) * _30426)) + (float3(float2(as_type<half2>(_1758._m0[_32471].y)), _32510.x) * _30434)) + (float3(_32510.y, float2(as_type<half2>(_1758._m0[_32471].w))) * _30440);
                    float4 _30157 = ((_30118 + float4((_32060 + (float3(float2(as_type<half2>(_1758._m0[_31899].x)), float2(as_type<half2>(_1758._m0[_31899].y)).x) * _30454)) * _31885, _31885)) + float4((_32329 + (float3(float2(as_type<half2>(_1758._m0[_32168].x)), float2(as_type<half2>(_1758._m0[_32168].y)).x) * _30454)) * _32154, _32154)) + float4((_32598 + (float3(float2(as_type<half2>(_1758._m0[_32437].x)), float2(as_type<half2>(_1758._m0[_32437].y)).x) * _30454)) * _32423, _32423);
                    float _30161 = _30157.w;
                    float3 _42878;
                    if (_30161 > 9.9999997473787516355514526367188e-06)
                    {
                        _42878 = mix(_40793, (fast::max(_30157.xyz, float3(0.0)) / float3(_30161)) * _30297.z, float3(_41008));
                    }
                    else
                    {
                        _42878 = _40793;
                    }
                    _42877 = _42878;
                }
                _40886 = _40793;
            }
            else
            {
                _40886 = _40785;
            }
            float3 _40907;
            if (_453._m34.x > 0.5)
            {
                int _32646 = int(_453._m34.x);
                float _40798;
                float3 _40864;
                _40864 = float3(0.0);
                _40798 = 0.0;
                float _42882;
                float3 _42883;
                for (int _40797 = 0; _40797 < _32646; _40864 = _42883, _40798 = _42882, _40797++)
                {
                    if (_40798 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _32658 = _40797 * 8;
                    float4 _32773 = as_type<float4>(_1758._m0[_32658]);
                    float4 _32779 = as_type<float4>(_1758._m0[_32658 + 1]);
                    float4 _32785 = as_type<float4>(_1758._m0[_32658 + 2]);
                    float3 _32747 = _32773.xyz;
                    float3 _32754 = _32779.xyz;
                    float3 _32761 = _32785.xyz;
                    float3 _32767 = float3(dot(_32747, in.m_4043) + _32773.w, dot(_32754, in.m_4043) + _32779.w, dot(_32761, in.m_4043) + _32785.w);
                    float4 _32791 = as_type<float4>(_1758._m0[_32658 + 3]);
                    float _32669 = _32791.w;
                    float _40799;
                    do
                    {
                        float3 _32803 = _32791.xyz - abs(_32767);
                        float _32811 = fast::min(_32803.x, fast::min(_32803.y, _32803.z));
                        if (_32811 <= 0.0)
                        {
                            _40799 = 0.0;
                            break;
                        }
                        if (_32669 <= 0.0)
                        {
                            _40799 = 1.0;
                            break;
                        }
                        float _32823 = fast::min(_32811 / _32669, 1.0);
                        _40799 = (_32823 * _32823) * (3.0 - (2.0 * _32823));
                        break;
                    } while(false);
                    if (_40799 <= 0.0)
                    {
                        _42883 = _40864;
                        _42882 = _40798;
                        continue;
                    }
                    float4 _32838 = as_type<float4>(_1758._m0[_32658 + 4]);
                    float4 _32844 = as_type<float4>(_1758._m0[_32658 + 5]);
                    float3 _32867 = float3(dot(_32747, _22829), dot(_32754, _22829), dot(_32761, _22829));
                    float3 _40801;
                    if (_32838.w > 0.5)
                    {
                        float3 _32691 = _32838.xyz;
                        float3 _32897 = -_32691;
                        float3 _32899 = fast::clamp(_32767, _32897, _32691);
                        float3 _32909 = step(float3(9.9999999747524270787835121154785e-07), abs(_32867));
                        float3 _32919 = mix(float3(1000000015047466219876688855040.0), (mix(_32897, _32691, step(float3(0.0), _32867)) - _32899) / mix(float3(9.9999999747524270787835121154785e-07), _32867, _32909), _32909);
                        float3 _32935 = (_32899 + (_32867 * fast::max(fast::min(_32919.x, fast::min(_32919.y, _32919.z)), 0.0))) - _32844.xyz;
                        float3 _40800;
                        if (dot(_32935, _32935) > 9.9999999600419720025001879548654e-13)
                        {
                            _40800 = fast::normalize(_32935);
                        }
                        else
                        {
                            _40800 = _32867;
                        }
                        _40801 = _40800;
                    }
                    else
                    {
                        _40801 = _32867;
                    }
                    int _32952 = int(((device uint*)&_1758._m0[_32658 + 6])[0u]);
                    float2 _33002 = float2((precise::atan2(_40801.x, -_40801.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_40801.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _32968 = _22825 * 5.0;
                    int _32971 = min(int(_32968), 4);
                    int _33042 = _32952 + _1830[_32971].x;
                    float2 _33049 = (_33002 * float2(_1830[_32971].yz)) - float2(0.5);
                    float2 _33051 = floor(_33049);
                    float2 _33054 = _33049 - _33051;
                    int _33057 = int(_33051.x);
                    int _33060 = int(_33051.y);
                    int _40802;
                    if (_33057 < 0)
                    {
                        _40802 = _33057 + _1830[_32971].y;
                    }
                    else
                    {
                        _40802 = _33057;
                    }
                    int _40803;
                    if (_40802 >= _1830[_32971].y)
                    {
                        _40803 = _40802 - _1830[_32971].y;
                    }
                    else
                    {
                        _40803 = _40802;
                    }
                    int _33080 = _40803 + 1;
                    int _43236 = (_33080 == _1830[_32971].y) ? 0 : _33080;
                    int _33148 = _33042 + (max(_33060, 0) * _1830[_32971].y);
                    int _33150 = _33148 + _40803;
                    int _33152 = _33150 >> 1;
                    uint2 _40809;
                    if ((_33150 & 1) == 0)
                    {
                        _40809 = _1758._m0[_33152].xy;
                    }
                    else
                    {
                        _40809 = _1758._m0[_33152].zw;
                    }
                    int _33188 = _33148 + _43236;
                    int _33190 = _33188 >> 1;
                    uint2 _40811;
                    if ((_33188 & 1) == 0)
                    {
                        _40811 = _1758._m0[_33190].xy;
                    }
                    else
                    {
                        _40811 = _1758._m0[_33190].zw;
                    }
                    int _33224 = _33042 + (min((_33060 + 1), (_1830[_32971].z - 1)) * _1830[_32971].y);
                    int _33226 = _33224 + _40803;
                    int _33228 = _33226 >> 1;
                    uint2 _40814;
                    if ((_33226 & 1) == 0)
                    {
                        _40814 = _1758._m0[_33228].xy;
                    }
                    else
                    {
                        _40814 = _1758._m0[_33228].zw;
                    }
                    int _33264 = _33224 + _43236;
                    int _33266 = _33264 >> 1;
                    uint2 _40815;
                    if ((_33264 & 1) == 0)
                    {
                        _40815 = _1758._m0[_33266].xy;
                    }
                    else
                    {
                        _40815 = _1758._m0[_33266].zw;
                    }
                    float3 _33126 = float3(_33054.x);
                    int _32977 = _32971 + 1;
                    int _33329 = _32952 + _1830[_32977].x;
                    float2 _33336 = (_33002 * float2(_1830[_32977].yz)) - float2(0.5);
                    float2 _33338 = floor(_33336);
                    float2 _33341 = _33336 - _33338;
                    int _33344 = int(_33338.x);
                    int _33347 = int(_33338.y);
                    int _40816;
                    if (_33344 < 0)
                    {
                        _40816 = _33344 + _1830[_32977].y;
                    }
                    else
                    {
                        _40816 = _33344;
                    }
                    int _40817;
                    if (_40816 >= _1830[_32977].y)
                    {
                        _40817 = _40816 - _1830[_32977].y;
                    }
                    else
                    {
                        _40817 = _40816;
                    }
                    int _33367 = _40817 + 1;
                    int _43237 = (_33367 == _1830[_32977].y) ? 0 : _33367;
                    int _33435 = _33329 + (max(_33347, 0) * _1830[_32977].y);
                    int _33437 = _33435 + _40817;
                    int _33439 = _33437 >> 1;
                    uint2 _40823;
                    if ((_33437 & 1) == 0)
                    {
                        _40823 = _1758._m0[_33439].xy;
                    }
                    else
                    {
                        _40823 = _1758._m0[_33439].zw;
                    }
                    int _33475 = _33435 + _43237;
                    int _33477 = _33475 >> 1;
                    uint2 _40825;
                    if ((_33475 & 1) == 0)
                    {
                        _40825 = _1758._m0[_33477].xy;
                    }
                    else
                    {
                        _40825 = _1758._m0[_33477].zw;
                    }
                    int _33511 = _33329 + (min((_33347 + 1), (_1830[_32977].z - 1)) * _1830[_32977].y);
                    int _33513 = _33511 + _40817;
                    int _33515 = _33513 >> 1;
                    uint2 _40828;
                    if ((_33513 & 1) == 0)
                    {
                        _40828 = _1758._m0[_33515].xy;
                    }
                    else
                    {
                        _40828 = _1758._m0[_33515].zw;
                    }
                    int _33551 = _33511 + _43237;
                    int _33553 = _33551 >> 1;
                    uint2 _40829;
                    if ((_33551 & 1) == 0)
                    {
                        _40829 = _1758._m0[_33553].xy;
                    }
                    else
                    {
                        _40829 = _1758._m0[_33553].zw;
                    }
                    float3 _33413 = float3(_33341.x);
                    float3 _32707 = mix(mix(mix(float3(float2(as_type<half2>(_40809.x)), float2(as_type<half2>(_40809.y)).x), float3(float2(as_type<half2>(_40811.x)), float2(as_type<half2>(_40811.y)).x), _33126), mix(float3(float2(as_type<half2>(_40814.x)), float2(as_type<half2>(_40814.y)).x), float3(float2(as_type<half2>(_40815.x)), float2(as_type<half2>(_40815.y)).x), _33126), float3(_33054.y)), mix(mix(float3(float2(as_type<half2>(_40823.x)), float2(as_type<half2>(_40823.y)).x), float3(float2(as_type<half2>(_40825.x)), float2(as_type<half2>(_40825.y)).x), _33413), mix(float3(float2(as_type<half2>(_40828.x)), float2(as_type<half2>(_40828.y)).x), float3(float2(as_type<half2>(_40829.x)), float2(as_type<half2>(_40829.y)).x), _33413), float3(_33341.y)), float3(_32968 - float(_32971))) * _32844.w;
                    float _32711 = _40799 * (1.0 - _40798);
                    _42883 = _40864 + (_32707 * _32711);
                    _42882 = _40798 + _32711;
                }
                _40907 = _40864 + (_40795 * (1.0 - _40798));
            }
            else
            {
                _40907 = _40795;
            }
            float2 _40908;
            if (_29287)
            {
                _40908 = _3109.sample(_3111, (((float2(_22510, _22825) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _33620 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _22825) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _33622 = _33620.x;
                _40908 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_33622 * _33622, exp2((-9.27999973297119140625) * _22510)) * _33622) + _33620.y)) + _33620.zw;
            }
            float3 _22846 = (_22518 * _40908.x) + float3(_40908.y);
            float3 _22864 = _40955 + ((_22846 * _40907) * _40595);
            _42363 = _22864;
            _41726 = ((_40518 * (1.0 - _40597)) * ((_40920 * (float3(1.0) - _22518)) + (((float3(1.0) - _22846) * _40886) * _40595))) + _22864;
        }
        _42354 = _42363;
        _41722 = _41726;
    }
    float4 _7302 = _7297.sample(_3010, _6589);
    float _7320 = -length(_6913);
    float _41931;
    if (_453._m9.w != 0.0)
    {
        float _7344 = _453._m9.w * (in.m_4043 - _453._m6.xyz).y;
        float _41928;
        if (abs(_7344) < 9.9999997473787516355514526367188e-05)
        {
            _41928 = 1.0 - (0.5 * _7344);
        }
        else
        {
            _41928 = (1.0 - exp(fast::min(-_7344, 60.0))) / _7344;
        }
        _41931 = 1.0 - exp((_7320 * (_453._m7.w * exp(fast::min((-_453._m9.w) * (_453._m6.y - _453._m6.w), 30.0)))) * _41928);
    }
    else
    {
        _41931 = 1.0 - exp(_7320 * _453._m7.w);
    }
    float3 _42349;
    if (_453._m34.z > 0.5)
    {
        float3 _42137;
        if (_453._m29.x > 0.5)
        {
            float _33698 = (_453._m29.z * _40536.x) - (_453._m29.w * _40536.z);
            float _33711 = (_453._m29.w * _40536.x) + (_453._m29.z * _40536.z);
            float _33729 = 1.09254801273345947265625 * _33698;
            spvUnsafeArray<float, 9> _36715 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40536.y, 0.48860299587249755859375 * _33711, 0.48860299587249755859375 * _33698, _33729 * _40536.y, (1.09254801273345947265625 * _40536.y) * _33711, 0.3153919875621795654296875 * (((3.0 * _33711) * _33711) - 1.0), _33729 * _33711, 0.546274006366729736328125 * ((_33698 * _33698) - (_40536.y * _40536.y)) });
            spvUnsafeArray<float, 9> _33643 = _36715;
            float3 _42136;
            _42136 = float3(0.0);
            for (int _42135 = 0; _42135 < 9; )
            {
                _42136 += (_3008.read(uint2((int2(496, 256) + int2(_42135, 0))), 0).xyz * _33643[_42135]);
                _42135++;
                continue;
            }
            _42137 = fast::max(_42136, float3(0.0)) * _453._m29.y;
        }
        else
        {
            _42137 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40536.y * 0.5) + 0.5)) * _453._m8.w;
        }
        float3 _42142;
        if (_453._m34.y > 0.5)
        {
            int _33906 = int(_453._m34.y);
            int _33909 = int(_453._m34.x);
            float3 _42141;
            _42141 = _42137;
            float3 _42978;
            for (int _42140 = 0; _42140 < _33906; _42141 = _42978, _42140++)
            {
                int _33921 = 8 * (_33909 + _42140);
                float4 _34130 = as_type<float4>(_1758._m0[_33921 + 3]);
                float4 _34174 = as_type<float4>(_1758._m0[_33921]);
                float4 _34180 = as_type<float4>(_1758._m0[_33921 + 1]);
                float4 _34186 = as_type<float4>(_1758._m0[_33921 + 2]);
                float3 _34148 = _34174.xyz;
                float _34152 = _34174.w;
                float3 _34155 = _34180.xyz;
                float _34159 = _34180.w;
                float3 _34162 = _34186.xyz;
                float _34166 = _34186.w;
                float3 _34168 = float3(dot(_34148, in.m_4043) + _34152, dot(_34155, in.m_4043) + _34159, dot(_34162, in.m_4043) + _34166);
                float3 _33930 = _34130.xyz;
                float _33932 = _34130.w;
                float _42663;
                do
                {
                    float3 _34198 = _33930 - abs(_34168);
                    float _34206 = fast::min(_34198.x, fast::min(_34198.y, _34198.z));
                    if (_34206 <= 0.0)
                    {
                        _42663 = 0.0;
                        break;
                    }
                    if (_33932 <= 0.0)
                    {
                        _42663 = 1.0;
                        break;
                    }
                    float _34218 = fast::min(_34206 / _33932, 1.0);
                    _42663 = (_34218 * _34218) * (3.0 - (2.0 * _34218));
                    break;
                } while(false);
                if (_42663 <= 0.0)
                {
                    _42978 = _42141;
                    continue;
                }
                float3 _33941 = as_type<float4>(_1758._m0[_33921 + 4]).xyz;
                float4 _34239 = as_type<float4>(_1758._m0[_33921 + 5]);
                int _34245 = int(((device uint*)&_1758._m0[_33921 + 6])[0u]);
                float _34255 = dot(_34148, _40536);
                float _34261 = dot(_34155, _40536);
                float _34267 = dot(_34162, _40536);
                float3 _34268 = float3(_34255, _34261, _34267);
                float3 _33961 = (in.m_4043 + (_40536 * _34239.x)) + (_6914 * _34239.y);
                float3 _33980 = fast::clamp((((float3(dot(_34148, _33961) + _34152, dot(_34155, _33961) + _34159, dot(_34162, _33961) + _34166) + _33930) / fast::max(_33930 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _33941) - float3(0.5), float3(0.0), _33941 - float3(1.0));
                int3 _33982 = int3(_33941);
                int3 _33989 = min(int3(_33980), max((_33982 - int3(2)), int3(0)));
                float3 _33993 = _33980 - float3(_33989);
                float _34348 = 0.48860299587249755859375 * _34261;
                float _34351 = 0.48860299587249755859375 * _34267;
                float _34354 = 0.48860299587249755859375 * _34255;
                float _34359 = 1.09254801273345947265625 * _34255;
                float _34362 = _34359 * _34261;
                float _34368 = (1.09254801273345947265625 * _34261) * _34267;
                float _34376 = 0.3153919875621795654296875 * (((3.0 * _34267) * _34267) - 1.0);
                float _34382 = _34359 * _34267;
                float _34396 = 0.546274006366729736328125 * ((_34255 * _34255) - (_34261 * _34261));
                int3 _34415 = _33982 - int3(1);
                int3 _34416 = min(_33989, _34415);
                int _34421 = _33982.x;
                int _34425 = _33982.y;
                int _34433 = _34245 + ((_34416.x + (_34421 * (_34416.y + (_34425 * _34416.z)))) * 4);
                float3 _34436 = float3(1.0) - _33993;
                float3 _34454 = (((((float3(_34416) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _34464 = dot(_34454 * rsqrt(fast::max(dot(_34454, _34454), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                float _34467 = _34436.x;
                float _34469 = _34436.y;
                float _34470 = _34467 * _34469;
                float _34472 = _34436.z;
                int _34496 = _34433 + 3;
                float _34482 = ((_34470 * _34472) * ((0.25 * (_34464 * _34464)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_34496])[1u])).y > 0.5);
                int _34526 = _34433 + 1;
                int _34530 = _34433 + 2;
                float2 _34542 = float2(as_type<half2>(_1758._m0[_34433].y));
                float2 _34551 = float2(as_type<half2>(_1758._m0[_34526].x));
                float2 _34560 = float2(as_type<half2>(_1758._m0[_34526].w));
                float2 _34569 = float2(as_type<half2>(_1758._m0[_34530].z));
                float3 _34657 = (((((((float3(float2(as_type<half2>(_1758._m0[_34433].x)), _34542.x) * 0.2820949852466583251953125) + (float3(_34542.y, float2(as_type<half2>(_1758._m0[_34433].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_34433].w)), _34551.x) * _34351)) + (float3(_34551.y, float2(as_type<half2>(_1758._m0[_34526].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_34526].z)), _34560.x) * _34362)) + (float3(_34560.y, float2(as_type<half2>(_1758._m0[_34530].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_34530].y)), _34569.x) * _34376)) + (float3(_34569.y, float2(as_type<half2>(_1758._m0[_34530].w))) * _34382);
                int3 _34685 = min((_33989 + int3(1, 0, 0)), _34415);
                int _34702 = _34245 + ((_34685.x + (_34421 * (_34685.y + (_34425 * _34685.z)))) * 4);
                float3 _34723 = (((((float3(_34685) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _34733 = dot(_34723 * rsqrt(fast::max(dot(_34723, _34723), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                float _34739 = _33993.x * _34469;
                int _34765 = _34702 + 3;
                float _34751 = ((_34739 * _34472) * ((0.25 * (_34733 * _34733)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_34765])[1u])).y > 0.5);
                int _34795 = _34702 + 1;
                int _34799 = _34702 + 2;
                float2 _34811 = float2(as_type<half2>(_1758._m0[_34702].y));
                float2 _34820 = float2(as_type<half2>(_1758._m0[_34795].x));
                float2 _34829 = float2(as_type<half2>(_1758._m0[_34795].w));
                float2 _34838 = float2(as_type<half2>(_1758._m0[_34799].z));
                float3 _34926 = (((((((float3(float2(as_type<half2>(_1758._m0[_34702].x)), _34811.x) * 0.2820949852466583251953125) + (float3(_34811.y, float2(as_type<half2>(_1758._m0[_34702].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_34702].w)), _34820.x) * _34351)) + (float3(_34820.y, float2(as_type<half2>(_1758._m0[_34795].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_34795].z)), _34829.x) * _34362)) + (float3(_34829.y, float2(as_type<half2>(_1758._m0[_34799].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_34799].y)), _34838.x) * _34376)) + (float3(_34838.y, float2(as_type<half2>(_1758._m0[_34799].w))) * _34382);
                int3 _34954 = min((_33989 + int3(0, 1, 0)), _34415);
                int _34971 = _34245 + ((_34954.x + (_34421 * (_34954.y + (_34425 * _34954.z)))) * 4);
                float3 _34992 = (((((float3(_34954) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _35002 = dot(_34992 * rsqrt(fast::max(dot(_34992, _34992), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                float _35008 = _34467 * _33993.y;
                int _35034 = _34971 + 3;
                float _35020 = ((_35008 * _34472) * ((0.25 * (_35002 * _35002)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35034])[1u])).y > 0.5);
                int _35064 = _34971 + 1;
                int _35068 = _34971 + 2;
                float2 _35080 = float2(as_type<half2>(_1758._m0[_34971].y));
                float2 _35089 = float2(as_type<half2>(_1758._m0[_35064].x));
                float2 _35098 = float2(as_type<half2>(_1758._m0[_35064].w));
                float2 _35107 = float2(as_type<half2>(_1758._m0[_35068].z));
                float3 _35195 = (((((((float3(float2(as_type<half2>(_1758._m0[_34971].x)), _35080.x) * 0.2820949852466583251953125) + (float3(_35080.y, float2(as_type<half2>(_1758._m0[_34971].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_34971].w)), _35089.x) * _34351)) + (float3(_35089.y, float2(as_type<half2>(_1758._m0[_35064].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_35064].z)), _35098.x) * _34362)) + (float3(_35098.y, float2(as_type<half2>(_1758._m0[_35068].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_35068].y)), _35107.x) * _34376)) + (float3(_35107.y, float2(as_type<half2>(_1758._m0[_35068].w))) * _34382);
                int3 _35223 = min((_33989 + int3(1, 1, 0)), _34415);
                int _35240 = _34245 + ((_35223.x + (_34421 * (_35223.y + (_34425 * _35223.z)))) * 4);
                float3 _35261 = (((((float3(_35223) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _35271 = dot(_35261 * rsqrt(fast::max(dot(_35261, _35261), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                float _35277 = _33993.x * _33993.y;
                int _35303 = _35240 + 3;
                float _35289 = ((_35277 * _34472) * ((0.25 * (_35271 * _35271)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35303])[1u])).y > 0.5);
                int _35333 = _35240 + 1;
                int _35337 = _35240 + 2;
                float2 _35349 = float2(as_type<half2>(_1758._m0[_35240].y));
                float2 _35358 = float2(as_type<half2>(_1758._m0[_35333].x));
                float2 _35367 = float2(as_type<half2>(_1758._m0[_35333].w));
                float2 _35376 = float2(as_type<half2>(_1758._m0[_35337].z));
                float3 _35464 = (((((((float3(float2(as_type<half2>(_1758._m0[_35240].x)), _35349.x) * 0.2820949852466583251953125) + (float3(_35349.y, float2(as_type<half2>(_1758._m0[_35240].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_35240].w)), _35358.x) * _34351)) + (float3(_35358.y, float2(as_type<half2>(_1758._m0[_35333].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_35333].z)), _35367.x) * _34362)) + (float3(_35367.y, float2(as_type<half2>(_1758._m0[_35337].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_35337].y)), _35376.x) * _34376)) + (float3(_35376.y, float2(as_type<half2>(_1758._m0[_35337].w))) * _34382);
                int3 _35492 = min((_33989 + int3(0, 0, 1)), _34415);
                int _35509 = _34245 + ((_35492.x + (_34421 * (_35492.y + (_34425 * _35492.z)))) * 4);
                float3 _35530 = (((((float3(_35492) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _35540 = dot(_35530 * rsqrt(fast::max(dot(_35530, _35530), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                int _35572 = _35509 + 3;
                float _35558 = ((_34470 * _33993.z) * ((0.25 * (_35540 * _35540)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35572])[1u])).y > 0.5);
                int _35602 = _35509 + 1;
                int _35606 = _35509 + 2;
                float2 _35618 = float2(as_type<half2>(_1758._m0[_35509].y));
                float2 _35627 = float2(as_type<half2>(_1758._m0[_35602].x));
                float2 _35636 = float2(as_type<half2>(_1758._m0[_35602].w));
                float2 _35645 = float2(as_type<half2>(_1758._m0[_35606].z));
                float3 _35733 = (((((((float3(float2(as_type<half2>(_1758._m0[_35509].x)), _35618.x) * 0.2820949852466583251953125) + (float3(_35618.y, float2(as_type<half2>(_1758._m0[_35509].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_35509].w)), _35627.x) * _34351)) + (float3(_35627.y, float2(as_type<half2>(_1758._m0[_35602].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_35602].z)), _35636.x) * _34362)) + (float3(_35636.y, float2(as_type<half2>(_1758._m0[_35606].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_35606].y)), _35645.x) * _34376)) + (float3(_35645.y, float2(as_type<half2>(_1758._m0[_35606].w))) * _34382);
                float4 _34060 = (((float4((_34657 + (float3(float2(as_type<half2>(_1758._m0[_34496].x)), float2(as_type<half2>(_1758._m0[_34496].y)).x) * _34396)) * _34482, _34482) + float4((_34926 + (float3(float2(as_type<half2>(_1758._m0[_34765].x)), float2(as_type<half2>(_1758._m0[_34765].y)).x) * _34396)) * _34751, _34751)) + float4((_35195 + (float3(float2(as_type<half2>(_1758._m0[_35034].x)), float2(as_type<half2>(_1758._m0[_35034].y)).x) * _34396)) * _35020, _35020)) + float4((_35464 + (float3(float2(as_type<half2>(_1758._m0[_35303].x)), float2(as_type<half2>(_1758._m0[_35303].y)).x) * _34396)) * _35289, _35289)) + float4((_35733 + (float3(float2(as_type<half2>(_1758._m0[_35572].x)), float2(as_type<half2>(_1758._m0[_35572].y)).x) * _34396)) * _35558, _35558);
                int3 _35761 = min((_33989 + int3(1, 0, 1)), _34415);
                int _35778 = _34245 + ((_35761.x + (_34421 * (_35761.y + (_34425 * _35761.z)))) * 4);
                float3 _35799 = (((((float3(_35761) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _35809 = dot(_35799 * rsqrt(fast::max(dot(_35799, _35799), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                int _35841 = _35778 + 3;
                float _35827 = ((_34739 * _33993.z) * ((0.25 * (_35809 * _35809)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35841])[1u])).y > 0.5);
                int _35871 = _35778 + 1;
                int _35875 = _35778 + 2;
                float2 _35887 = float2(as_type<half2>(_1758._m0[_35778].y));
                float2 _35896 = float2(as_type<half2>(_1758._m0[_35871].x));
                float2 _35905 = float2(as_type<half2>(_1758._m0[_35871].w));
                float2 _35914 = float2(as_type<half2>(_1758._m0[_35875].z));
                float3 _36002 = (((((((float3(float2(as_type<half2>(_1758._m0[_35778].x)), _35887.x) * 0.2820949852466583251953125) + (float3(_35887.y, float2(as_type<half2>(_1758._m0[_35778].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_35778].w)), _35896.x) * _34351)) + (float3(_35896.y, float2(as_type<half2>(_1758._m0[_35871].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_35871].z)), _35905.x) * _34362)) + (float3(_35905.y, float2(as_type<half2>(_1758._m0[_35875].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_35875].y)), _35914.x) * _34376)) + (float3(_35914.y, float2(as_type<half2>(_1758._m0[_35875].w))) * _34382);
                int3 _36030 = min((_33989 + int3(0, 1, 1)), _34415);
                int _36047 = _34245 + ((_36030.x + (_34421 * (_36030.y + (_34425 * _36030.z)))) * 4);
                float3 _36068 = (((((float3(_36030) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _36078 = dot(_36068 * rsqrt(fast::max(dot(_36068, _36068), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                int _36110 = _36047 + 3;
                float _36096 = ((_35008 * _33993.z) * ((0.25 * (_36078 * _36078)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_36110])[1u])).y > 0.5);
                int _36140 = _36047 + 1;
                int _36144 = _36047 + 2;
                float2 _36156 = float2(as_type<half2>(_1758._m0[_36047].y));
                float2 _36165 = float2(as_type<half2>(_1758._m0[_36140].x));
                float2 _36174 = float2(as_type<half2>(_1758._m0[_36140].w));
                float2 _36183 = float2(as_type<half2>(_1758._m0[_36144].z));
                float3 _36271 = (((((((float3(float2(as_type<half2>(_1758._m0[_36047].x)), _36156.x) * 0.2820949852466583251953125) + (float3(_36156.y, float2(as_type<half2>(_1758._m0[_36047].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_36047].w)), _36165.x) * _34351)) + (float3(_36165.y, float2(as_type<half2>(_1758._m0[_36140].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_36140].z)), _36174.x) * _34362)) + (float3(_36174.y, float2(as_type<half2>(_1758._m0[_36144].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_36144].y)), _36183.x) * _34376)) + (float3(_36183.y, float2(as_type<half2>(_1758._m0[_36144].w))) * _34382);
                int3 _36299 = min((_33989 + int3(1)), _34415);
                int _36316 = _34245 + ((_36299.x + (_34421 * (_36299.y + (_34425 * _36299.z)))) * 4);
                float3 _36337 = (((((float3(_36299) + float3(0.5)) / _33941) * _33930) * 2.0) - _33930) - _34168;
                float _36347 = dot(_36337 * rsqrt(fast::max(dot(_36337, _36337), 1.0000000133514319600180897396058e-10)), _34268) + 1.0;
                int _36379 = _36316 + 3;
                float _36365 = ((_35277 * _33993.z) * ((0.25 * (_36347 * _36347)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_36379])[1u])).y > 0.5);
                int _36409 = _36316 + 1;
                int _36413 = _36316 + 2;
                float2 _36425 = float2(as_type<half2>(_1758._m0[_36316].y));
                float2 _36434 = float2(as_type<half2>(_1758._m0[_36409].x));
                float2 _36443 = float2(as_type<half2>(_1758._m0[_36409].w));
                float2 _36452 = float2(as_type<half2>(_1758._m0[_36413].z));
                float3 _36540 = (((((((float3(float2(as_type<half2>(_1758._m0[_36316].x)), _36425.x) * 0.2820949852466583251953125) + (float3(_36425.y, float2(as_type<half2>(_1758._m0[_36316].z))) * _34348)) + (float3(float2(as_type<half2>(_1758._m0[_36316].w)), _36434.x) * _34351)) + (float3(_36434.y, float2(as_type<half2>(_1758._m0[_36409].y))) * _34354)) + (float3(float2(as_type<half2>(_1758._m0[_36409].z)), _36443.x) * _34362)) + (float3(_36443.y, float2(as_type<half2>(_1758._m0[_36413].x))) * _34368)) + (float3(float2(as_type<half2>(_1758._m0[_36413].y)), _36452.x) * _34376)) + (float3(_36452.y, float2(as_type<half2>(_1758._m0[_36413].w))) * _34382);
                float4 _34099 = ((_34060 + float4((_36002 + (float3(float2(as_type<half2>(_1758._m0[_35841].x)), float2(as_type<half2>(_1758._m0[_35841].y)).x) * _34396)) * _35827, _35827)) + float4((_36271 + (float3(float2(as_type<half2>(_1758._m0[_36110].x)), float2(as_type<half2>(_1758._m0[_36110].y)).x) * _34396)) * _36096, _36096)) + float4((_36540 + (float3(float2(as_type<half2>(_1758._m0[_36379].x)), float2(as_type<half2>(_1758._m0[_36379].y)).x) * _34396)) * _36365, _36365);
                float _34103 = _34099.w;
                float3 _42979;
                if (_34103 > 9.9999997473787516355514526367188e-06)
                {
                    _42979 = mix(_42141, (fast::max(_34099.xyz, float3(0.0)) / float3(_34103)) * _34239.z, float3(_42663));
                }
                else
                {
                    _42979 = _42141;
                }
                _42978 = _42979;
            }
            _42142 = _42141;
        }
        else
        {
            _42142 = _42137;
        }
        _42349 = _42142 * _40595;
    }
    else
    {
        _42349 = mix(mix(_41722, _40518, float3(_3353._m1.y)) + ((_3353._m5.xyz * _7302.xyz) * (float3(1.0) + in.m_6927.yzw)), _453._m7.xyz, float3(_41931));
    }
    float3 _42378;
    if (_453._m33.w > 0.5)
    {
        _42378 = _42349 / (float3(1.0) + _42349);
    }
    else
    {
        _42378 = _42349;
    }
    bool _7445 = _4287._m1.w > 0.5;
    bool _7451;
    if (_7445)
    {
        _7451 = _453._m33.w < 0.5;
    }
    else
    {
        _7451 = _7445;
    }
    float _42379;
    if (_7451)
    {
        _42379 = (-1.0) - fast::max(dot(_42354 * (1.0 - _41931), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _42379 = (in.m_6608.w * _3353._m0.w) * _39574.w;
    }
    out.m_7468 = float4(_42378, _42379);
    float2 _42662;
    do
    {
        if (in.m_7478.w <= 0.0)
        {
            _42662 = float2(0.0);
            break;
        }
        _42662 = ((in.m_7478.xy / float2(in.m_7478.w)) - (in.m_7477.xy / float2(in.m_7477.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7476 = _42662;
    return out;
}

