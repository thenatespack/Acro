// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 7564079876aa7d80
// glsl-fnv1a64: b8ec068bdaddc208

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

constant float3 _39624 = {};
constant float2 _39662 = {};
constant float4 _39677 = {};
constant float _43205 = {};

constant spvUnsafeArray<float3, 4> _1118 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1435 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1444 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1830 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3065 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4394 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7487 [[color(0)]];
    float2 m_7495 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4043 [[user(locn0)]];
    float3 m_3423 [[user(locn1)]];
    float2 m_6013 [[user(locn2)]];
    float4 m_6608 [[user(locn3)]];
    float3 m_3456 [[user(locn4)]];
    float4 m_6936 [[user(locn5)]];
    float4 m_7496 [[user(locn6)]];
    float4 m_7497 [[user(locn7)]];
    float4 m_3428 [[user(locn8)]];
    float4 m_6628 [[user(locn9)]];
    float4 m_7228 [[user(locn10)]];
    float3 m_3564 [[user(locn11)]];
    float3 m_3566 [[user(locn12)]];
    float3 m_3568 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3351& _3353 [[buffer(2)]], constant _4034& _4036 [[buffer(3)]], constant _4068& _4070 [[buffer(4)]], constant _4076& _4078 [[buffer(5)]], constant _4169& _4171 [[buffer(6)]], constant _4190& _4192 [[buffer(7)]], constant _451& _453 [[buffer(15)]], constant _4285& _4287 [[buffer(16)]], const device _1756& _1758 [[buffer(21)]], texture2d<float> _473 [[texture(0)]], texture2d<float> _6599 [[texture(1)]], texture2d<float> _7002 [[texture(2)]], texture2d<float> _3820 [[texture(3)]], texture2d<float> _6699 [[texture(4)]], texture2d<float> _7313 [[texture(5)]], texture2d<float> _3008 [[texture(6)]], texture2d<float> _3109 [[texture(7)]], sampler _473Smplr [[sampler(0)]], sampler _3010 [[sampler(1)]], sampler _3111 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6589 = float2(dot(_3353._m2.xy, in.m_6013) + _3353._m2.z, dot(_3353._m3.xy, in.m_6013) + _3353._m3.z);
    bool _6593 = _3353._m7.x > 0.0;
    float4 _39593;
    float3 _39611;
    float3 _39631;
    float2 _39650;
    float4 _39669;
    float2 _39694;
    float4 _39714;
    float2 _39741;
    float4 _39763;
    if (_6593)
    {
        float3 _7632 = fast::normalize(transpose(float3x3(in.m_3564, in.m_3566, in.m_3568)) * fast::normalize(in.m_3423));
        float3 _7638 = fast::max(abs(_7632) - float3(0.5), float3(0.0));
        float3 _7641 = _7638 * _7638;
        float3 _7653 = _7641 / float3(fast::max((_7641.x + _7641.y) + _7641.z, 9.9999999392252902907785028219223e-09));
        float3 _7656 = in.m_3456 * _3353._m7.x;
        float3 _7658 = dfdx(in.m_3456);
        float3 _7660 = _7658 * _3353._m7.x;
        float3 _7662 = dfdy(in.m_3456);
        float3 _7664 = _7662 * _3353._m7.x;
        bool _7723 = (_3353._m7.y > 0.5) && (_3353._m7.y < 1.5);
        float2 _39581;
        if (_7723)
        {
            _39581 = _7656.yz;
        }
        else
        {
            _39581 = float2(_7656.z, -_7656.y);
        }
        float2 _7672 = _39581 + _3353._m7.zw;
        bool _7740 = _3353._m7.y > 1.5;
        float2 _39582;
        if (_7740)
        {
            _39582 = _7656.zx;
        }
        else
        {
            _39582 = _7656.xz;
        }
        float2 _7677 = _39582 + _3353._m7.zw;
        float2 _39583;
        if (_7723)
        {
            _39583 = _7656.yx;
        }
        else
        {
            _39583 = float2(_7656.x, -_7656.y);
        }
        float2 _7682 = _39583 + _3353._m7.zw;
        float2 _39584;
        if (_7723)
        {
            _39584 = _7660.yz;
        }
        else
        {
            _39584 = float2(_7660.z, -_7660.y);
        }
        float2 _39585;
        if (_7723)
        {
            _39585 = _7664.yz;
        }
        else
        {
            _39585 = float2(_7664.z, -_7664.y);
        }
        float4 _7693 = float4(_39584, _39585);
        float2 _39586;
        if (_7740)
        {
            _39586 = _7660.zx;
        }
        else
        {
            _39586 = _7660.xz;
        }
        float2 _39587;
        if (_7740)
        {
            _39587 = _7664.zx;
        }
        else
        {
            _39587 = _7664.xz;
        }
        float4 _7704 = float4(_39586, _39587);
        float2 _39588;
        if (_7723)
        {
            _39588 = _7660.yx;
        }
        else
        {
            _39588 = float2(_7660.x, -_7660.y);
        }
        float2 _39589;
        if (_7723)
        {
            _39589 = _7664.yx;
        }
        else
        {
            _39589 = float2(_7664.x, -_7664.y);
        }
        float4 _7715 = float4(_39588, _39589);
        float _7879 = _7653.x;
        float4 _39590;
        if (_7879 > 0.0)
        {
            _39590 = _6599.sample(_3010, _7672, gradient2d(_7693.xy, _7693.zw)) * _7879;
        }
        else
        {
            _39590 = float4(0.0);
        }
        float _7898 = _7653.y;
        float4 _39591;
        if (_7898 > 0.0)
        {
            _39591 = _39590 + (_6599.sample(_3010, _7677, gradient2d(_7704.xy, _7704.zw)) * _7898);
        }
        else
        {
            _39591 = _39590;
        }
        float _7917 = _7653.z;
        float4 _39592;
        if (_7917 > 0.0)
        {
            _39592 = _39591 + (_6599.sample(_3010, _7682, gradient2d(_7715.xy, _7715.zw)) * _7917);
        }
        else
        {
            _39592 = _39591;
        }
        _39763 = _7715;
        _39741 = _7682;
        _39714 = _7704;
        _39694 = _7677;
        _39669 = _7693;
        _39650 = _7672;
        _39631 = _7653;
        _39611 = _7632;
        _39593 = _39592;
    }
    else
    {
        _39763 = _39677;
        _39741 = _39662;
        _39714 = _39677;
        _39694 = _39662;
        _39669 = _39677;
        _39650 = _39662;
        _39631 = _39624;
        _39611 = _39624;
        _39593 = _6599.sample(_3010, _6589);
    }
    float3 _6632 = ((in.m_6608.xyz * _3353._m0.xyz) * _39593.xyz) * in.m_6628.xyz;
    float3 _39596;
    if (_3353._m1.x > 0.5)
    {
        float2 _6647 = floor(in.m_4043.xz * float2(0.5));
        _39596 = _6632 * ((mod(abs(_6647.x + _6647.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _39596 = _6632;
    }
    float3 _39906;
    float _40415;
    float2 _40480;
    if (_3353._m3.w > 0.5)
    {
        float3 _7994;
        float2 _8001;
        float _39594;
        do
        {
            float3 _7965 = float4(_3353._m2.w, _3353._m3.w, 0.0, 0.0).xyy;
            float3 _7968 = floor(_7965 * float3(1.52587890625e-05));
            float3 _7973 = _7965 - (_7968 * 65536.0);
            float3 _7976 = floor(_7973 * float3(0.00390625));
            float3 _7984 = _7973 - (_7976 * 256.0);
            _7994 = (float3(_7984.x, _7976.x, _7968.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8001 = float2(_7984.y, _7976.y) * float2(0.0039215688593685626983642578125);
            float _8004 = _7968.y - 128.0;
            float _8010 = floor(_8004 * 0.03125) * 0.3333333432674407958984375;
            float3 _8016 = fast::normalize(in.m_3423);
            float _8020 = dot(_8016, in.m_3428.xyz);
            float _8032 = (_8020 / fast::max(length(in.m_3428.xyz - (_8016 * _8020)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8032) < (-2.0))
            {
                _39594 = 0.0;
                break;
            }
            float3 _8040 = in.m_3456 * (4.0 * exp2(mod(_8004, 32.0) * 0.3333333432674407958984375));
            float3 _8084 = floor(_8040);
            float3 _8087 = _8040 - _8084;
            float3 _8095 = (_8087 * _8087) * (float3(3.0) - (_8087 * 2.0));
            uint3 _8162 = uint3(int3(_8084));
            uint _8175 = (((_8162.x * 1597334677u) ^ (_8162.y * 3812015801u)) ^ (_8162.z * 2798796415u)) * 1597334677u;
            uint3 _8190 = uint3(int3(_8084 + float3(1.0, 0.0, 0.0)));
            uint _8203 = (((_8190.x * 1597334677u) ^ (_8190.y * 3812015801u)) ^ (_8190.z * 2798796415u)) * 1597334677u;
            float _8104 = _8095.x;
            uint3 _8218 = uint3(int3(_8084 + float3(0.0, 1.0, 0.0)));
            uint _8231 = (((_8218.x * 1597334677u) ^ (_8218.y * 3812015801u)) ^ (_8218.z * 2798796415u)) * 1597334677u;
            uint3 _8246 = uint3(int3(_8084 + float3(1.0, 1.0, 0.0)));
            uint _8259 = (((_8246.x * 1597334677u) ^ (_8246.y * 3812015801u)) ^ (_8246.z * 2798796415u)) * 1597334677u;
            float _8120 = _8095.y;
            uint3 _8274 = uint3(int3(_8084 + float3(0.0, 0.0, 1.0)));
            uint _8287 = (((_8274.x * 1597334677u) ^ (_8274.y * 3812015801u)) ^ (_8274.z * 2798796415u)) * 1597334677u;
            uint3 _8302 = uint3(int3(_8084 + float3(1.0, 0.0, 1.0)));
            uint _8315 = (((_8302.x * 1597334677u) ^ (_8302.y * 3812015801u)) ^ (_8302.z * 2798796415u)) * 1597334677u;
            uint3 _8330 = uint3(int3(_8084 + float3(0.0, 1.0, 1.0)));
            uint _8343 = (((_8330.x * 1597334677u) ^ (_8330.y * 3812015801u)) ^ (_8330.z * 2798796415u)) * 1597334677u;
            uint3 _8358 = uint3(int3(_8084 + float3(1.0)));
            uint _8371 = (((_8358.x * 1597334677u) ^ (_8358.y * 3812015801u)) ^ (_8358.z * 2798796415u)) * 1597334677u;
            float3 _8046 = (_8040 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8397 = floor(_8046);
            float3 _8400 = _8046 - _8397;
            float3 _8408 = (_8400 * _8400) * (float3(3.0) - (_8400 * 2.0));
            uint3 _8475 = uint3(int3(_8397));
            uint _8488 = (((_8475.x * 1597334677u) ^ (_8475.y * 3812015801u)) ^ (_8475.z * 2798796415u)) * 1597334677u;
            uint3 _8503 = uint3(int3(_8397 + float3(1.0, 0.0, 0.0)));
            uint _8516 = (((_8503.x * 1597334677u) ^ (_8503.y * 3812015801u)) ^ (_8503.z * 2798796415u)) * 1597334677u;
            float _8417 = _8408.x;
            uint3 _8531 = uint3(int3(_8397 + float3(0.0, 1.0, 0.0)));
            uint _8544 = (((_8531.x * 1597334677u) ^ (_8531.y * 3812015801u)) ^ (_8531.z * 2798796415u)) * 1597334677u;
            uint3 _8559 = uint3(int3(_8397 + float3(1.0, 1.0, 0.0)));
            uint _8572 = (((_8559.x * 1597334677u) ^ (_8559.y * 3812015801u)) ^ (_8559.z * 2798796415u)) * 1597334677u;
            float _8433 = _8408.y;
            uint3 _8587 = uint3(int3(_8397 + float3(0.0, 0.0, 1.0)));
            uint _8600 = (((_8587.x * 1597334677u) ^ (_8587.y * 3812015801u)) ^ (_8587.z * 2798796415u)) * 1597334677u;
            uint3 _8615 = uint3(int3(_8397 + float3(1.0, 0.0, 1.0)));
            uint _8628 = (((_8615.x * 1597334677u) ^ (_8615.y * 3812015801u)) ^ (_8615.z * 2798796415u)) * 1597334677u;
            uint3 _8643 = uint3(int3(_8397 + float3(0.0, 1.0, 1.0)));
            uint _8656 = (((_8643.x * 1597334677u) ^ (_8643.y * 3812015801u)) ^ (_8643.z * 2798796415u)) * 1597334677u;
            uint3 _8671 = uint3(int3(_8397 + float3(1.0)));
            uint _8684 = (((_8671.x * 1597334677u) ^ (_8671.y * 3812015801u)) ^ (_8671.z * 2798796415u)) * 1597334677u;
            float _8051 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8010);
            float _8055 = ((mix(mix(mix(float((_8175 ^ (_8175 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8203 ^ (_8203 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8104), mix(float((_8231 ^ (_8231 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8259 ^ (_8259 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8104), _8120), mix(mix(float((_8287 ^ (_8287 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8315 ^ (_8315 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8104), mix(float((_8343 ^ (_8343 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8371 ^ (_8371 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8104), _8120), _8095.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8488 ^ (_8488 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8516 ^ (_8516 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8417), mix(float((_8544 ^ (_8544 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8572 ^ (_8572 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8417), _8433), mix(mix(float((_8600 ^ (_8600 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8628 ^ (_8628 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8417), mix(float((_8656 ^ (_8656 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8684 ^ (_8684 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8417), _8433), _8408.z) * 0.3499999940395355224609375)) - 0.5;
            _39594 = smoothstep(-_8051, _8051, (_8032 + (-24.450000762939453125)) + (_8055 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8010)));
            break;
        } while(false);
        _40480 = _8001;
        _40415 = _39594;
        _39906 = mix(_39596, (in.m_6608.xyz * _7994) * mix(float3(1.0), _39593.xyz * 2.0, float3(0.5)), float3(_39594));
    }
    else
    {
        _40480 = float2(0.0);
        _40415 = 0.0;
        _39906 = _39596;
    }
    float3 _6689 = fast::normalize(in.m_3423);
    bool _6693 = _3353._m6.w < (-0.5);
    float3 _39600;
    float3 _39608;
    float4 _40307;
    if (_6693)
    {
        float4 _6704 = _6699.sample(_3010, in.m_6013);
        float3 _6714 = in.m_3428.xyz - (_6689 * dot(_6689, in.m_3428.xyz));
        float3 _39599;
        if (dot(_6714, _6714) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6722 = fast::normalize(_6714);
            _39599 = fast::normalize(((_6722 * ((_6704.x * 2.0) - 1.0)) + ((cross(_6689, _6722) * ((in.m_3428.w < 0.0) ? (-1.0) : 1.0)) * ((_6704.y * 2.0) - 1.0))) + (_6689 * ((_6704.z * 2.0) - 1.0)));
        }
        else
        {
            _39599 = _6689;
        }
        float3 _39626;
        if (_6593)
        {
            _39626 = fast::normalize(transpose(float3x3(in.m_3564, in.m_3566, in.m_3568)) * _39599);
        }
        else
        {
            _39626 = _39611;
        }
        _40307 = _6704;
        _39608 = _39626;
        _39600 = _39599;
    }
    else
    {
        _40307 = float4(0.5, 0.5, 1.0, 1.0);
        _39608 = _39611;
        _39600 = _6689;
    }
    bool _6778 = _3353._m6.y > 0.5;
    float3 _39786;
    if (_6778 && _6593)
    {
        bool _8731 = (_3353._m7.y > 0.5) && (_3353._m7.y < 1.5);
        float3 _8734 = sign(_39608 + float3(9.9999999747524270787835121154785e-07));
        float3 _39732;
        if (_39631.x > 0.0)
        {
            bool3 _8740 = bool3(_8731);
            float3 _8741 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8740);
            float3 _8744 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8740);
            float3 _8749 = float3(_8734.x, 0.0, 0.0);
            float4 _8862 = _3820.sample(_3010, _39650, gradient2d(_39669.xy, _39669.zw));
            float3 _39682;
            if (_3353._m6.z > 0.5)
            {
                float2 _39681;
                if (_3353._m6.z > 1.5)
                {
                    _39681 = _8862.xw;
                }
                else
                {
                    _39681 = _8862.xy;
                }
                float2 _8924 = (_39681 * 2.0) - float2(1.0);
                _39682 = float3(_8924, sqrt(fast::clamp(1.0 - dot(_8924, _8924), 0.0, 1.0)));
            }
            else
            {
                _39682 = (_8862.xyz * 2.0) - float3(1.0);
            }
            float2 _8946 = _39682.xy * _3353._m4.z;
            float3 _37267 = _39682;
            _37267.x = _8946.x;
            _37267.y = _8946.y;
            float3 _8874 = float3(dot(_39608, _8741), dot(_39608, _8744), dot(_39608, _8749)) + float3(0.0, 0.0, 1.0);
            float3 _8876 = _37267 * float3(-1.0, -1.0, 1.0);
            float3 _8887 = ((_8874 * dot(_8874, _8876)) / float3(_8874.z)) - _8876;
            _39732 = (((_8741 * _8887.x) + (_8744 * _8887.y)) + (_8749 * _8887.z)) * _39631.x;
        }
        else
        {
            _39732 = float3(0.0);
        }
        float3 _39781;
        if (_39631.y > 0.0)
        {
            bool3 _8765 = bool3(_3353._m7.y > 1.5);
            float3 _8766 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8765);
            float3 _8770 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8765);
            float3 _8775 = float3(0.0, _8734.y, 0.0);
            float4 _8967 = _3820.sample(_3010, _39694, gradient2d(_39714.xy, _39714.zw));
            float3 _39726;
            if (_3353._m6.z > 0.5)
            {
                float2 _39725;
                if (_3353._m6.z > 1.5)
                {
                    _39725 = _8967.xw;
                }
                else
                {
                    _39725 = _8967.xy;
                }
                float2 _9029 = (_39725 * 2.0) - float2(1.0);
                _39726 = float3(_9029, sqrt(fast::clamp(1.0 - dot(_9029, _9029), 0.0, 1.0)));
            }
            else
            {
                _39726 = (_8967.xyz * 2.0) - float3(1.0);
            }
            float2 _9051 = _39726.xy * _3353._m4.z;
            float3 _37278 = _39726;
            _37278.x = _9051.x;
            _37278.y = _9051.y;
            float3 _8979 = float3(dot(_39608, _8766), dot(_39608, _8770), dot(_39608, _8775)) + float3(0.0, 0.0, 1.0);
            float3 _8981 = _37278 * float3(-1.0, -1.0, 1.0);
            float3 _8992 = ((_8979 * dot(_8979, _8981)) / float3(_8979.z)) - _8981;
            _39781 = _39732 + ((((_8766 * _8992.x) + (_8770 * _8992.y)) + (_8775 * _8992.z)) * _39631.y);
        }
        else
        {
            _39781 = _39732;
        }
        float3 _39782;
        if (_39631.z > 0.0)
        {
            bool3 _8790 = bool3(_8731);
            float3 _8791 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8790);
            float3 _8794 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8790);
            float3 _8799 = float3(0.0, 0.0, _8734.z);
            float4 _9072 = _3820.sample(_3010, _39741, gradient2d(_39763.xy, _39763.zw));
            float3 _39775;
            if (_3353._m6.z > 0.5)
            {
                float2 _39774;
                if (_3353._m6.z > 1.5)
                {
                    _39774 = _9072.xw;
                }
                else
                {
                    _39774 = _9072.xy;
                }
                float2 _9134 = (_39774 * 2.0) - float2(1.0);
                _39775 = float3(_9134, sqrt(fast::clamp(1.0 - dot(_9134, _9134), 0.0, 1.0)));
            }
            else
            {
                _39775 = (_9072.xyz * 2.0) - float3(1.0);
            }
            float2 _9156 = _39775.xy * _3353._m4.z;
            float3 _37289 = _39775;
            _37289.x = _9156.x;
            _37289.y = _9156.y;
            float3 _9084 = float3(dot(_39608, _8791), dot(_39608, _8794), dot(_39608, _8799)) + float3(0.0, 0.0, 1.0);
            float3 _9086 = _37289 * float3(-1.0, -1.0, 1.0);
            float3 _9097 = ((_9084 * dot(_9084, _9086)) / float3(_9084.z)) - _9086;
            _39782 = _39781 + ((((_8791 * _9097.x) + (_8794 * _9097.y)) + (_8799 * _9097.z)) * _39631.z);
        }
        else
        {
            _39782 = _39781;
        }
        float3 _8820 = cross(in.m_3564, in.m_3566);
        _39786 = fast::normalize((float3x3(cross(in.m_3566, in.m_3568), cross(in.m_3568, in.m_3564), _8820) * _39782) * ((dot(_8820, in.m_3568) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _39787;
        if (_6778)
        {
            float3 _6799 = in.m_3428.xyz - (_39600 * dot(_39600, in.m_3428.xyz));
            float3 _39788;
            if (dot(_6799, _6799) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6807 = fast::normalize(_6799);
                float4 _6822 = _3820.sample(_3010, _6589);
                float3 _39603;
                if (_3353._m6.z > 0.5)
                {
                    float2 _39602;
                    if (_3353._m6.z > 1.5)
                    {
                        _39602 = _6822.xw;
                    }
                    else
                    {
                        _39602 = _6822.xy;
                    }
                    float2 _6843 = (_39602 * 2.0) - float2(1.0);
                    _39603 = float3(_6843, sqrt(fast::clamp(1.0 - dot(_6843, _6843), 0.0, 1.0)));
                }
                else
                {
                    _39603 = (_6822.xyz * 2.0) - float3(1.0);
                }
                float2 _6865 = _39603.xy * _3353._m4.z;
                _39788 = fast::normalize(((_6807 * _6865.x) + ((cross(_39600, _6807) * ((in.m_3428.w < 0.0) ? (-1.0) : 1.0)) * _6865.y)) + (_39600 * _39603.z));
            }
            else
            {
                _39788 = _39600;
            }
            _39787 = _39788;
        }
        else
        {
            _39787 = _39600;
        }
        _39786 = _39787;
    }
    bool _6888 = _3353._m5.w > 0.5;
    float _39783;
    if (_6888)
    {
        _39783 = fast::clamp(_3353._m1.z, 0.0, 1.0);
    }
    else
    {
        _39783 = 0.0;
    }
    bool _6904;
    if (_6888)
    {
        _6904 = !gl_FrontFacing;
    }
    else
    {
        _6904 = _6888;
    }
    float3 _40555;
    if (_6904 && (_39783 <= 0.0))
    {
        _40555 = -_39786;
    }
    else
    {
        _40555 = _39786;
    }
    float3 _6916 = fast::normalize(_453._m4.xyz);
    float3 _6922 = _453._m6.xyz - in.m_4043;
    float3 _6923 = fast::normalize(_6922);
    float3 _6928 = fast::normalize(_6916 + _6923);
    float3 _6934 = _6689 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _6939 = in.m_6936.x > 0.5;
    float3 _40537;
    float _40600;
    if ((_453._m5.w > 0.5) && _6939)
    {
        float _39866;
        float3 _39867;
        do
        {
            int _9190 = int(_453._m21.x);
            float _9198 = dot(_453._m20.xyz, in.m_4043) + _453._m20.w;
            int _39789;
            _39789 = 0;
            for (;;)
            {
                bool _9204 = _39789 < (_9190 - 1);
                bool _9212;
                if (_9204)
                {
                    _9212 = _9198 > _453._m16[_39789];
                }
                else
                {
                    _9212 = _9204;
                }
                if (_9212)
                {
                    _39789++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9198 > _453._m16[_39789])
            {
                _39867 = float3(1.0);
                _39866 = 1.0;
                break;
            }
            float _9333;
            bool _9334;
            float _9230 = dot(_6934, _6916);
            float _9236 = sqrt(fast::max(1.0 - (_9230 * _9230), 0.0));
            float _39791;
            do
            {
                _9333 = _453._m25.z;
                _9334 = _9333 <= 0.0;
                if (_9334)
                {
                    _39791 = _453._m22.z;
                    break;
                }
                _39791 = fast::max(_453._m25.w * (length(float3(_453._m14[_39789][0].x, _453._m14[_39789][1].x, _453._m14[_39789][2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                break;
            } while(false);
            float _39809;
            do
            {
                float4 _9391 = _453._m14[_39789] * float4(in.m_4043 + (_6934 * (_453._m18[_39789] * (1.0 + (_39791 * _9236)))), 1.0);
                float _9394 = _9391.x;
                bool _9395 = _9394 < 0.0;
                bool _9402;
                if (!_9395)
                {
                    _9402 = _9394 > 1.0;
                }
                else
                {
                    _9402 = _9395;
                }
                bool _9409;
                if (!_9402)
                {
                    _9409 = _9391.y < 0.0;
                }
                else
                {
                    _9409 = _9402;
                }
                bool _9416;
                if (!_9409)
                {
                    _9416 = _9391.y > 1.0;
                }
                else
                {
                    _9416 = _9409;
                }
                if (_9416)
                {
                    _39809 = 1.0;
                    break;
                }
                float2 _9429 = float2(float(_39789 & 1), float(_39789 >> 1)) * _453._m23.xy;
                float _9436 = fast::min(_9391.z, 1.0) - _453._m19[_39789];
                float2 _9459 = _9429 + (_9391.xy * _453._m23.xy);
                float2 _9472 = _453._m22.xy * 0.5;
                float4 _9485 = float4(_9429 + _9472, (_9429 + _453._m23.xy) - _9472);
                float _39807;
                do
                {
                    int _9502 = int(_9333);
                    if (_9502 > 0)
                    {
                        float2 _9536 = _453._m22.xy * _39791;
                        float _9538 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _9546 = 1.0 / float(_9502);
                        float _39805;
                        float _39806;
                        float2 _39808;
                        _39808 = float2(cos(_9538), sin(_9538));
                        _39806 = 0.0;
                        _39805 = 0.0;
                        for (int _39804 = 0; _39804 < _9502; )
                        {
                            float _9557 = (float(_39804) + 0.5) * _9546;
                            float _9564 = 1.0 - (0.5 * _9557);
                            float2 _9574 = fast::clamp(_9459 + ((_39808 * sqrt(_9557)) * _9536), _9485.xy, _9485.zw);
                            _39808 = float2((_39808.x * (-0.7373688220977783203125)) - (_39808.y * 0.675490319728851318359375), (_39808.x * 0.675490319728851318359375) + (_39808.y * (-0.7373688220977783203125)));
                            _39806 += _9564;
                            _39805 += (_9564 * spvDepthCast(_473).sample_compare(_473Smplr, float3(_9574, _9436).xy, _9436));
                            _39804++;
                            continue;
                        }
                        _39807 = _39805 / _39806;
                        break;
                    }
                    float _39803;
                    do
                    {
                        int _9643 = int(_453._m22.z);
                        if (_9643 <= 0)
                        {
                            _39803 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_9459, _9485.xy, _9485.zw), _9436).xy, _9436);
                            break;
                        }
                        float2 _9666 = (_9459 / _453._m22.xy) + float2(0.5);
                        float2 _9667 = floor(_9666);
                        float2 _9672 = _9666 - _9667;
                        float2 _9675 = _9667 - float2(0.5);
                        bool _9679 = _9643 == 1;
                        spvUnsafeArray<float2, 3> _9627;
                        spvUnsafeArray<float2, 3> _9628;
                        if (_9679)
                        {
                            float2 _9682 = _9672 * 2.0;
                            _9627[0] = float2(3.0) - _9682;
                            _9627[1] = float2(1.0) + _9682;
                            _9628[0] = ((float2(2.0) - _9672) / _9627[0]) - float2(1.0);
                            _9628[1] = (_9672 / _9627[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9709 = _9672 * 3.0;
                            _9627[0] = float2(4.0) - _9709;
                            _9627[1] = float2(7.0);
                            _9627[2] = float2(1.0) + _9709;
                            _9628[0] = ((float2(3.0) - (_9672 * 2.0)) / _9627[0]) - float2(2.0);
                            _9628[1] = (float2(3.0) + _9672) / _9627[1];
                            _9628[2] = (_9672 / _9627[2]) + float2(2.0);
                        }
                        int _43220 = _9679 ? 2 : 3;
                        int _39793;
                        float _39796;
                        _39796 = 0.0;
                        _39793 = 0;
                        float _39802;
                        for (; _39793 < _43220; _39796 = _39802, _39793++)
                        {
                            _39802 = _39796;
                            for (int _39799 = 0; _39799 < _43220; )
                            {
                                float2 _9771 = fast::clamp(_453._m22.xy * (_9675 + float2(_9628[_39799].x, _9628[_39793].y)), _9485.xy, _9485.zw);
                                _39802 += ((_9627[_39799].x * _9627[_39793].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(_9771, _9436).xy, _9436));
                                _39799++;
                                continue;
                            }
                        }
                        _39803 = _39796 * (_9679 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _39807 = _39803;
                    break;
                } while(false);
                _39809 = _39807;
                break;
            } while(false);
            float3 _39861;
            float _39864;
            if (_9198 > _453._m17[_39789])
            {
                float _9272 = (_9198 - _453._m17[_39789]) / (_453._m16[_39789] - _453._m17[_39789]);
                int _9274 = _39789 + 1;
                float3 _39862;
                float _39865;
                if (_9274 < _9190)
                {
                    float _39820;
                    do
                    {
                        if (_9334)
                        {
                            _39820 = _453._m22.z;
                            break;
                        }
                        _39820 = fast::max(_453._m25.w * (length(float3(_453._m14[_9274][0].x, _453._m14[_9274][1].x, _453._m14[_9274][2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                        break;
                    } while(false);
                    float _39839;
                    do
                    {
                        float4 _9870 = _453._m14[_9274] * float4(in.m_4043 + (_6934 * (_453._m18[_9274] * (1.0 + (_39820 * _9236)))), 1.0);
                        float _9873 = _9870.x;
                        bool _9874 = _9873 < 0.0;
                        bool _9881;
                        if (!_9874)
                        {
                            _9881 = _9873 > 1.0;
                        }
                        else
                        {
                            _9881 = _9874;
                        }
                        bool _9888;
                        if (!_9881)
                        {
                            _9888 = _9870.y < 0.0;
                        }
                        else
                        {
                            _9888 = _9881;
                        }
                        bool _9895;
                        if (!_9888)
                        {
                            _9895 = _9870.y > 1.0;
                        }
                        else
                        {
                            _9895 = _9888;
                        }
                        if (_9895)
                        {
                            _39839 = 1.0;
                            break;
                        }
                        float2 _9908 = float2(float(_9274 & 1), float(_9274 >> 1)) * _453._m23.xy;
                        float _9915 = fast::min(_9870.z, 1.0) - _453._m19[_9274];
                        float2 _9938 = _9908 + (_9870.xy * _453._m23.xy);
                        float2 _9951 = _453._m22.xy * 0.5;
                        float4 _9964 = float4(_9908 + _9951, (_9908 + _453._m23.xy) - _9951);
                        float _39837;
                        do
                        {
                            int _9981 = int(_9333);
                            if (_9981 > 0)
                            {
                                float2 _10015 = _453._m22.xy * _39820;
                                float _10017 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10025 = 1.0 / float(_9981);
                                float _39835;
                                float _39836;
                                float2 _39838;
                                _39838 = float2(cos(_10017), sin(_10017));
                                _39836 = 0.0;
                                _39835 = 0.0;
                                for (int _39834 = 0; _39834 < _9981; )
                                {
                                    float _10036 = (float(_39834) + 0.5) * _10025;
                                    float _10043 = 1.0 - (0.5 * _10036);
                                    float2 _10053 = fast::clamp(_9938 + ((_39838 * sqrt(_10036)) * _10015), _9964.xy, _9964.zw);
                                    _39838 = float2((_39838.x * (-0.7373688220977783203125)) - (_39838.y * 0.675490319728851318359375), (_39838.x * 0.675490319728851318359375) + (_39838.y * (-0.7373688220977783203125)));
                                    _39836 += _10043;
                                    _39835 += (_10043 * spvDepthCast(_473).sample_compare(_473Smplr, float3(_10053, _9915).xy, _9915));
                                    _39834++;
                                    continue;
                                }
                                _39837 = _39835 / _39836;
                                break;
                            }
                            float _39833;
                            do
                            {
                                int _10122 = int(_453._m22.z);
                                if (_10122 <= 0)
                                {
                                    _39833 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_9938, _9964.xy, _9964.zw), _9915).xy, _9915);
                                    break;
                                }
                                float2 _10145 = (_9938 / _453._m22.xy) + float2(0.5);
                                float2 _10146 = floor(_10145);
                                float2 _10151 = _10145 - _10146;
                                float2 _10154 = _10146 - float2(0.5);
                                bool _10158 = _10122 == 1;
                                spvUnsafeArray<float2, 3> _10106;
                                spvUnsafeArray<float2, 3> _10107;
                                if (_10158)
                                {
                                    float2 _10161 = _10151 * 2.0;
                                    _10106[0] = float2(3.0) - _10161;
                                    _10106[1] = float2(1.0) + _10161;
                                    _10107[0] = ((float2(2.0) - _10151) / _10106[0]) - float2(1.0);
                                    _10107[1] = (_10151 / _10106[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10188 = _10151 * 3.0;
                                    _10106[0] = float2(4.0) - _10188;
                                    _10106[1] = float2(7.0);
                                    _10106[2] = float2(1.0) + _10188;
                                    _10107[0] = ((float2(3.0) - (_10151 * 2.0)) / _10106[0]) - float2(2.0);
                                    _10107[1] = (float2(3.0) + _10151) / _10106[1];
                                    _10107[2] = (_10151 / _10106[2]) + float2(2.0);
                                }
                                int _43222 = _10158 ? 2 : 3;
                                int _39823;
                                float _39826;
                                _39826 = 0.0;
                                _39823 = 0;
                                float _39832;
                                for (; _39823 < _43222; _39826 = _39832, _39823++)
                                {
                                    _39832 = _39826;
                                    for (int _39829 = 0; _39829 < _43222; )
                                    {
                                        float2 _10250 = fast::clamp(_453._m22.xy * (_10154 + float2(_10107[_39829].x, _10107[_39823].y)), _9964.xy, _9964.zw);
                                        _39832 += ((_10106[_39829].x * _10106[_39823].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(_10250, _9915).xy, _9915));
                                        _39829++;
                                        continue;
                                    }
                                }
                                _39833 = _39826 * (_10158 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _39837 = _39833;
                            break;
                        } while(false);
                        _39839 = _39837;
                        break;
                    } while(false);
                    _39865 = mix(_39809, _39839, _9272);
                    _39862 = mix(_1118[_39789], _1118[_9274], float3(_9272));
                }
                else
                {
                    _39865 = mix(_39809, 1.0, _9272);
                    _39862 = _1118[_39789];
                }
                _39864 = _39865;
                _39861 = _39862;
            }
            else
            {
                _39864 = _39809;
                _39861 = _1118[_39789];
            }
            _39867 = select(float3(1.0), _39861, bool3(_453._m22.w > 0.5));
            _39866 = _39864;
            break;
        } while(false);
        _40600 = _39866;
        _40537 = _39906 * _39867;
    }
    else
    {
        _40600 = 1.0;
        _40537 = _39906;
    }
    float3 _6965 = _453._m5.xyz * _453._m4.w;
    float _40254;
    if (_3353._m6.w > 0.5)
    {
        _40254 = 1.0;
    }
    else
    {
        float4 _40253;
        if (_6593)
        {
            float4 _40165;
            if (_39631.x > 0.0)
            {
                _40165 = _6699.sample(_3010, _39650, gradient2d(_39669.xy, _39669.zw)) * _39631.x;
            }
            else
            {
                _40165 = float4(0.0);
            }
            float4 _40251;
            if (_39631.y > 0.0)
            {
                _40251 = _40165 + (_6699.sample(_3010, _39694, gradient2d(_39714.xy, _39714.zw)) * _39631.y);
            }
            else
            {
                _40251 = _40165;
            }
            float4 _40252;
            if (_39631.z > 0.0)
            {
                _40252 = _40251 + (_6699.sample(_3010, _39741, gradient2d(_39763.xy, _39763.zw)) * _39631.z);
            }
            else
            {
                _40252 = _40251;
            }
            _40253 = _40252;
        }
        else
        {
            _40253 = _6699.sample(_3010, _6589);
        }
        _40254 = 1.0 + (_3353._m4.w * (_40253.x - 1.0));
    }
    float _40352;
    if (_6693)
    {
        float4 _40293;
        if (_6593)
        {
            float4 _40279;
            if (_39631.x > 0.0)
            {
                _40279 = _7002.sample(_3010, _39650, gradient2d(_39669.xy, _39669.zw)) * _39631.x;
            }
            else
            {
                _40279 = float4(0.0);
            }
            float4 _40291;
            if (_39631.y > 0.0)
            {
                _40291 = _40279 + (_7002.sample(_3010, _39694, gradient2d(_39714.xy, _39714.zw)) * _39631.y);
            }
            else
            {
                _40291 = _40279;
            }
            float4 _40292;
            if (_39631.z > 0.0)
            {
                _40292 = _40291 + (_7002.sample(_3010, _39741, gradient2d(_39763.xy, _39763.zw)) * _39631.z);
            }
            else
            {
                _40292 = _40291;
            }
            _40293 = _40292;
        }
        else
        {
            _40293 = _7002.sample(_3010, _6589);
        }
        _40352 = (1.0 + (_3353._m4.w * (_40293.x - 1.0))) * _40307.w;
    }
    else
    {
        _40352 = _40254;
    }
    float _7021 = abs(in.m_3428.w);
    float _40614;
    if (_7021 > 0.0)
    {
        _40614 = _40352 * fast::min(_7021, 1.0);
    }
    else
    {
        _40614 = _40352;
    }
    float3 _41741;
    float3 _42373;
    if (!_6888)
    {
        float _7038 = dot(_40555, _6916);
        bool _7063 = _453._m29.x > 0.5;
        float3 _41716;
        if (_7063)
        {
            float _10461 = (_453._m29.z * _40555.x) - (_453._m29.w * _40555.z);
            float _10474 = (_453._m29.w * _40555.x) + (_453._m29.z * _40555.z);
            float _10492 = 1.09254801273345947265625 * _10461;
            spvUnsafeArray<float, 9> _37167 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40555.y, 0.48860299587249755859375 * _10474, 0.48860299587249755859375 * _10461, _10492 * _40555.y, (1.09254801273345947265625 * _40555.y) * _10474, 0.3153919875621795654296875 * (((3.0 * _10474) * _10474) - 1.0), _10492 * _10474, 0.546274006366729736328125 * ((_10461 * _10461) - (_40555.y * _40555.y)) });
            spvUnsafeArray<float, 9> _10406 = _37167;
            float3 _41715;
            _41715 = float3(0.0);
            for (int _41714 = 0; _41714 < 9; )
            {
                _41715 += (_3008.read(uint2((int2(496, 256) + int2(_41714, 0))), 0).xyz * _10406[_41714]);
                _41714++;
                continue;
            }
            _41716 = fast::max(_41715, float3(0.0)) * _453._m29.y;
        }
        else
        {
            _41716 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40555.y * 0.5) + 0.5)) * _453._m8.w;
        }
        float3 _7088 = (_40537 * ((_41716 * _40614) + ((_6965 * fast::max(_7038, 0.0)) * _40600))) + ((_6965 * ((powr(fast::max(dot(_40555, _6928), 0.0), _3353._m1.w) * _3353._m1.z) * step(0.0, _7038))) * _40600);
        float3 _41743;
        if (_453._m34.y > 0.5)
        {
            float3 _41727;
            if (_7063)
            {
                float _10607 = (_453._m29.z * _40555.x) - (_453._m29.w * _40555.z);
                float _10620 = (_453._m29.w * _40555.x) + (_453._m29.z * _40555.z);
                float _10638 = 1.09254801273345947265625 * _10607;
                spvUnsafeArray<float, 9> _37148 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40555.y, 0.48860299587249755859375 * _10620, 0.48860299587249755859375 * _10607, _10638 * _40555.y, (1.09254801273345947265625 * _40555.y) * _10620, 0.3153919875621795654296875 * (((3.0 * _10620) * _10620) - 1.0), _10638 * _10620, 0.546274006366729736328125 * ((_10607 * _10607) - (_40555.y * _40555.y)) });
                spvUnsafeArray<float, 9> _10552 = _37148;
                float3 _41726;
                _41726 = float3(0.0);
                for (int _41725 = 0; _41725 < 9; )
                {
                    _41726 += (_3008.read(uint2((int2(496, 256) + int2(_41725, 0))), 0).xyz * _10552[_41725]);
                    _41725++;
                    continue;
                }
                _41727 = fast::max(_41726, float3(0.0)) * _453._m29.y;
            }
            else
            {
                _41727 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40555.y * 0.5) + 0.5)) * _453._m8.w;
            }
            int _10815 = int(_453._m34.y);
            int _10818 = int(_453._m34.x);
            float3 _41733;
            _41733 = _41727;
            float3 _42983;
            for (int _41732 = 0; _41732 < _10815; _41733 = _42983, _41732++)
            {
                int _10830 = 8 * (_10818 + _41732);
                float4 _11039 = as_type<float4>(_1758._m0[_10830 + 3]);
                float4 _11083 = as_type<float4>(_1758._m0[_10830]);
                float4 _11089 = as_type<float4>(_1758._m0[_10830 + 1]);
                float4 _11095 = as_type<float4>(_1758._m0[_10830 + 2]);
                float3 _11057 = _11083.xyz;
                float _11061 = _11083.w;
                float3 _11064 = _11089.xyz;
                float _11068 = _11089.w;
                float3 _11071 = _11095.xyz;
                float _11075 = _11095.w;
                float3 _11077 = float3(dot(_11057, in.m_4043) + _11061, dot(_11064, in.m_4043) + _11068, dot(_11071, in.m_4043) + _11075);
                float3 _10839 = _11039.xyz;
                float _10841 = _11039.w;
                float _42829;
                do
                {
                    float3 _11107 = _10839 - abs(_11077);
                    float _11115 = fast::min(_11107.x, fast::min(_11107.y, _11107.z));
                    if (_11115 <= 0.0)
                    {
                        _42829 = 0.0;
                        break;
                    }
                    if (_10841 <= 0.0)
                    {
                        _42829 = 1.0;
                        break;
                    }
                    float _11127 = fast::min(_11115 / _10841, 1.0);
                    _42829 = (_11127 * _11127) * (3.0 - (2.0 * _11127));
                    break;
                } while(false);
                if (_42829 <= 0.0)
                {
                    _42983 = _41733;
                    continue;
                }
                float3 _10850 = as_type<float4>(_1758._m0[_10830 + 4]).xyz;
                float4 _11148 = as_type<float4>(_1758._m0[_10830 + 5]);
                int _11154 = int(((device uint*)&_1758._m0[_10830 + 6])[0u]);
                float _11164 = dot(_11057, _40555);
                float _11170 = dot(_11064, _40555);
                float _11176 = dot(_11071, _40555);
                float3 _11177 = float3(_11164, _11170, _11176);
                float3 _10870 = (in.m_4043 + (_40555 * _11148.x)) + (_6923 * _11148.y);
                float3 _10889 = fast::clamp((((float3(dot(_11057, _10870) + _11061, dot(_11064, _10870) + _11068, dot(_11071, _10870) + _11075) + _10839) / fast::max(_10839 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _10850) - float3(0.5), float3(0.0), _10850 - float3(1.0));
                int3 _10891 = int3(_10850);
                int3 _10898 = min(int3(_10889), max((_10891 - int3(2)), int3(0)));
                float3 _10902 = _10889 - float3(_10898);
                float _11257 = 0.48860299587249755859375 * _11170;
                float _11260 = 0.48860299587249755859375 * _11176;
                float _11263 = 0.48860299587249755859375 * _11164;
                float _11268 = 1.09254801273345947265625 * _11164;
                float _11271 = _11268 * _11170;
                float _11277 = (1.09254801273345947265625 * _11170) * _11176;
                float _11285 = 0.3153919875621795654296875 * (((3.0 * _11176) * _11176) - 1.0);
                float _11291 = _11268 * _11176;
                float _11305 = 0.546274006366729736328125 * ((_11164 * _11164) - (_11170 * _11170));
                int3 _11324 = _10891 - int3(1);
                int3 _11325 = min(_10898, _11324);
                int _11330 = _10891.x;
                int _11334 = _10891.y;
                int _11342 = _11154 + ((_11325.x + (_11330 * (_11325.y + (_11334 * _11325.z)))) * 4);
                float3 _11345 = float3(1.0) - _10902;
                float3 _11363 = (((((float3(_11325) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _11373 = dot(_11363 * rsqrt(fast::max(dot(_11363, _11363), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                float _11376 = _11345.x;
                float _11378 = _11345.y;
                float _11379 = _11376 * _11378;
                float _11381 = _11345.z;
                int _11405 = _11342 + 3;
                float _11391 = ((_11379 * _11381) * ((0.25 * (_11373 * _11373)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_11405])[1u])).y > 0.5);
                int _11435 = _11342 + 1;
                int _11439 = _11342 + 2;
                float2 _11451 = float2(as_type<half2>(_1758._m0[_11342].y));
                float2 _11460 = float2(as_type<half2>(_1758._m0[_11435].x));
                float2 _11469 = float2(as_type<half2>(_1758._m0[_11435].w));
                float2 _11478 = float2(as_type<half2>(_1758._m0[_11439].z));
                float3 _11566 = (((((((float3(float2(as_type<half2>(_1758._m0[_11342].x)), _11451.x) * 0.2820949852466583251953125) + (float3(_11451.y, float2(as_type<half2>(_1758._m0[_11342].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_11342].w)), _11460.x) * _11260)) + (float3(_11460.y, float2(as_type<half2>(_1758._m0[_11435].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_11435].z)), _11469.x) * _11271)) + (float3(_11469.y, float2(as_type<half2>(_1758._m0[_11439].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_11439].y)), _11478.x) * _11285)) + (float3(_11478.y, float2(as_type<half2>(_1758._m0[_11439].w))) * _11291);
                int3 _11594 = min((_10898 + int3(1, 0, 0)), _11324);
                int _11611 = _11154 + ((_11594.x + (_11330 * (_11594.y + (_11334 * _11594.z)))) * 4);
                float3 _11632 = (((((float3(_11594) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _11642 = dot(_11632 * rsqrt(fast::max(dot(_11632, _11632), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                float _11648 = _10902.x * _11378;
                int _11674 = _11611 + 3;
                float _11660 = ((_11648 * _11381) * ((0.25 * (_11642 * _11642)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_11674])[1u])).y > 0.5);
                int _11704 = _11611 + 1;
                int _11708 = _11611 + 2;
                float2 _11720 = float2(as_type<half2>(_1758._m0[_11611].y));
                float2 _11729 = float2(as_type<half2>(_1758._m0[_11704].x));
                float2 _11738 = float2(as_type<half2>(_1758._m0[_11704].w));
                float2 _11747 = float2(as_type<half2>(_1758._m0[_11708].z));
                float3 _11835 = (((((((float3(float2(as_type<half2>(_1758._m0[_11611].x)), _11720.x) * 0.2820949852466583251953125) + (float3(_11720.y, float2(as_type<half2>(_1758._m0[_11611].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_11611].w)), _11729.x) * _11260)) + (float3(_11729.y, float2(as_type<half2>(_1758._m0[_11704].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_11704].z)), _11738.x) * _11271)) + (float3(_11738.y, float2(as_type<half2>(_1758._m0[_11708].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_11708].y)), _11747.x) * _11285)) + (float3(_11747.y, float2(as_type<half2>(_1758._m0[_11708].w))) * _11291);
                int3 _11863 = min((_10898 + int3(0, 1, 0)), _11324);
                int _11880 = _11154 + ((_11863.x + (_11330 * (_11863.y + (_11334 * _11863.z)))) * 4);
                float3 _11901 = (((((float3(_11863) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _11911 = dot(_11901 * rsqrt(fast::max(dot(_11901, _11901), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                float _11917 = _11376 * _10902.y;
                int _11943 = _11880 + 3;
                float _11929 = ((_11917 * _11381) * ((0.25 * (_11911 * _11911)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_11943])[1u])).y > 0.5);
                int _11973 = _11880 + 1;
                int _11977 = _11880 + 2;
                float2 _11989 = float2(as_type<half2>(_1758._m0[_11880].y));
                float2 _11998 = float2(as_type<half2>(_1758._m0[_11973].x));
                float2 _12007 = float2(as_type<half2>(_1758._m0[_11973].w));
                float2 _12016 = float2(as_type<half2>(_1758._m0[_11977].z));
                float3 _12104 = (((((((float3(float2(as_type<half2>(_1758._m0[_11880].x)), _11989.x) * 0.2820949852466583251953125) + (float3(_11989.y, float2(as_type<half2>(_1758._m0[_11880].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_11880].w)), _11998.x) * _11260)) + (float3(_11998.y, float2(as_type<half2>(_1758._m0[_11973].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_11973].z)), _12007.x) * _11271)) + (float3(_12007.y, float2(as_type<half2>(_1758._m0[_11977].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_11977].y)), _12016.x) * _11285)) + (float3(_12016.y, float2(as_type<half2>(_1758._m0[_11977].w))) * _11291);
                int3 _12132 = min((_10898 + int3(1, 1, 0)), _11324);
                int _12149 = _11154 + ((_12132.x + (_11330 * (_12132.y + (_11334 * _12132.z)))) * 4);
                float3 _12170 = (((((float3(_12132) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _12180 = dot(_12170 * rsqrt(fast::max(dot(_12170, _12170), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                float _12186 = _10902.x * _10902.y;
                int _12212 = _12149 + 3;
                float _12198 = ((_12186 * _11381) * ((0.25 * (_12180 * _12180)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_12212])[1u])).y > 0.5);
                int _12242 = _12149 + 1;
                int _12246 = _12149 + 2;
                float2 _12258 = float2(as_type<half2>(_1758._m0[_12149].y));
                float2 _12267 = float2(as_type<half2>(_1758._m0[_12242].x));
                float2 _12276 = float2(as_type<half2>(_1758._m0[_12242].w));
                float2 _12285 = float2(as_type<half2>(_1758._m0[_12246].z));
                float3 _12373 = (((((((float3(float2(as_type<half2>(_1758._m0[_12149].x)), _12258.x) * 0.2820949852466583251953125) + (float3(_12258.y, float2(as_type<half2>(_1758._m0[_12149].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_12149].w)), _12267.x) * _11260)) + (float3(_12267.y, float2(as_type<half2>(_1758._m0[_12242].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_12242].z)), _12276.x) * _11271)) + (float3(_12276.y, float2(as_type<half2>(_1758._m0[_12246].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_12246].y)), _12285.x) * _11285)) + (float3(_12285.y, float2(as_type<half2>(_1758._m0[_12246].w))) * _11291);
                int3 _12401 = min((_10898 + int3(0, 0, 1)), _11324);
                int _12418 = _11154 + ((_12401.x + (_11330 * (_12401.y + (_11334 * _12401.z)))) * 4);
                float3 _12439 = (((((float3(_12401) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _12449 = dot(_12439 * rsqrt(fast::max(dot(_12439, _12439), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                int _12481 = _12418 + 3;
                float _12467 = ((_11379 * _10902.z) * ((0.25 * (_12449 * _12449)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_12481])[1u])).y > 0.5);
                int _12511 = _12418 + 1;
                int _12515 = _12418 + 2;
                float2 _12527 = float2(as_type<half2>(_1758._m0[_12418].y));
                float2 _12536 = float2(as_type<half2>(_1758._m0[_12511].x));
                float2 _12545 = float2(as_type<half2>(_1758._m0[_12511].w));
                float2 _12554 = float2(as_type<half2>(_1758._m0[_12515].z));
                float3 _12642 = (((((((float3(float2(as_type<half2>(_1758._m0[_12418].x)), _12527.x) * 0.2820949852466583251953125) + (float3(_12527.y, float2(as_type<half2>(_1758._m0[_12418].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_12418].w)), _12536.x) * _11260)) + (float3(_12536.y, float2(as_type<half2>(_1758._m0[_12511].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_12511].z)), _12545.x) * _11271)) + (float3(_12545.y, float2(as_type<half2>(_1758._m0[_12515].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_12515].y)), _12554.x) * _11285)) + (float3(_12554.y, float2(as_type<half2>(_1758._m0[_12515].w))) * _11291);
                float4 _10969 = (((float4((_11566 + (float3(float2(as_type<half2>(_1758._m0[_11405].x)), float2(as_type<half2>(_1758._m0[_11405].y)).x) * _11305)) * _11391, _11391) + float4((_11835 + (float3(float2(as_type<half2>(_1758._m0[_11674].x)), float2(as_type<half2>(_1758._m0[_11674].y)).x) * _11305)) * _11660, _11660)) + float4((_12104 + (float3(float2(as_type<half2>(_1758._m0[_11943].x)), float2(as_type<half2>(_1758._m0[_11943].y)).x) * _11305)) * _11929, _11929)) + float4((_12373 + (float3(float2(as_type<half2>(_1758._m0[_12212].x)), float2(as_type<half2>(_1758._m0[_12212].y)).x) * _11305)) * _12198, _12198)) + float4((_12642 + (float3(float2(as_type<half2>(_1758._m0[_12481].x)), float2(as_type<half2>(_1758._m0[_12481].y)).x) * _11305)) * _12467, _12467);
                int3 _12670 = min((_10898 + int3(1, 0, 1)), _11324);
                int _12687 = _11154 + ((_12670.x + (_11330 * (_12670.y + (_11334 * _12670.z)))) * 4);
                float3 _12708 = (((((float3(_12670) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _12718 = dot(_12708 * rsqrt(fast::max(dot(_12708, _12708), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                int _12750 = _12687 + 3;
                float _12736 = ((_11648 * _10902.z) * ((0.25 * (_12718 * _12718)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_12750])[1u])).y > 0.5);
                int _12780 = _12687 + 1;
                int _12784 = _12687 + 2;
                float2 _12796 = float2(as_type<half2>(_1758._m0[_12687].y));
                float2 _12805 = float2(as_type<half2>(_1758._m0[_12780].x));
                float2 _12814 = float2(as_type<half2>(_1758._m0[_12780].w));
                float2 _12823 = float2(as_type<half2>(_1758._m0[_12784].z));
                float3 _12911 = (((((((float3(float2(as_type<half2>(_1758._m0[_12687].x)), _12796.x) * 0.2820949852466583251953125) + (float3(_12796.y, float2(as_type<half2>(_1758._m0[_12687].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_12687].w)), _12805.x) * _11260)) + (float3(_12805.y, float2(as_type<half2>(_1758._m0[_12780].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_12780].z)), _12814.x) * _11271)) + (float3(_12814.y, float2(as_type<half2>(_1758._m0[_12784].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_12784].y)), _12823.x) * _11285)) + (float3(_12823.y, float2(as_type<half2>(_1758._m0[_12784].w))) * _11291);
                int3 _12939 = min((_10898 + int3(0, 1, 1)), _11324);
                int _12956 = _11154 + ((_12939.x + (_11330 * (_12939.y + (_11334 * _12939.z)))) * 4);
                float3 _12977 = (((((float3(_12939) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _12987 = dot(_12977 * rsqrt(fast::max(dot(_12977, _12977), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                int _13019 = _12956 + 3;
                float _13005 = ((_11917 * _10902.z) * ((0.25 * (_12987 * _12987)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_13019])[1u])).y > 0.5);
                int _13049 = _12956 + 1;
                int _13053 = _12956 + 2;
                float2 _13065 = float2(as_type<half2>(_1758._m0[_12956].y));
                float2 _13074 = float2(as_type<half2>(_1758._m0[_13049].x));
                float2 _13083 = float2(as_type<half2>(_1758._m0[_13049].w));
                float2 _13092 = float2(as_type<half2>(_1758._m0[_13053].z));
                float3 _13180 = (((((((float3(float2(as_type<half2>(_1758._m0[_12956].x)), _13065.x) * 0.2820949852466583251953125) + (float3(_13065.y, float2(as_type<half2>(_1758._m0[_12956].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_12956].w)), _13074.x) * _11260)) + (float3(_13074.y, float2(as_type<half2>(_1758._m0[_13049].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_13049].z)), _13083.x) * _11271)) + (float3(_13083.y, float2(as_type<half2>(_1758._m0[_13053].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_13053].y)), _13092.x) * _11285)) + (float3(_13092.y, float2(as_type<half2>(_1758._m0[_13053].w))) * _11291);
                int3 _13208 = min((_10898 + int3(1)), _11324);
                int _13225 = _11154 + ((_13208.x + (_11330 * (_13208.y + (_11334 * _13208.z)))) * 4);
                float3 _13246 = (((((float3(_13208) + float3(0.5)) / _10850) * _10839) * 2.0) - _10839) - _11077;
                float _13256 = dot(_13246 * rsqrt(fast::max(dot(_13246, _13246), 1.0000000133514319600180897396058e-10)), _11177) + 1.0;
                int _13288 = _13225 + 3;
                float _13274 = ((_12186 * _10902.z) * ((0.25 * (_13256 * _13256)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_13288])[1u])).y > 0.5);
                int _13318 = _13225 + 1;
                int _13322 = _13225 + 2;
                float2 _13334 = float2(as_type<half2>(_1758._m0[_13225].y));
                float2 _13343 = float2(as_type<half2>(_1758._m0[_13318].x));
                float2 _13352 = float2(as_type<half2>(_1758._m0[_13318].w));
                float2 _13361 = float2(as_type<half2>(_1758._m0[_13322].z));
                float3 _13449 = (((((((float3(float2(as_type<half2>(_1758._m0[_13225].x)), _13334.x) * 0.2820949852466583251953125) + (float3(_13334.y, float2(as_type<half2>(_1758._m0[_13225].z))) * _11257)) + (float3(float2(as_type<half2>(_1758._m0[_13225].w)), _13343.x) * _11260)) + (float3(_13343.y, float2(as_type<half2>(_1758._m0[_13318].y))) * _11263)) + (float3(float2(as_type<half2>(_1758._m0[_13318].z)), _13352.x) * _11271)) + (float3(_13352.y, float2(as_type<half2>(_1758._m0[_13322].x))) * _11277)) + (float3(float2(as_type<half2>(_1758._m0[_13322].y)), _13361.x) * _11285)) + (float3(_13361.y, float2(as_type<half2>(_1758._m0[_13322].w))) * _11291);
                float4 _11008 = ((_10969 + float4((_12911 + (float3(float2(as_type<half2>(_1758._m0[_12750].x)), float2(as_type<half2>(_1758._m0[_12750].y)).x) * _11305)) * _12736, _12736)) + float4((_13180 + (float3(float2(as_type<half2>(_1758._m0[_13019].x)), float2(as_type<half2>(_1758._m0[_13019].y)).x) * _11305)) * _13005, _13005)) + float4((_13449 + (float3(float2(as_type<half2>(_1758._m0[_13288].x)), float2(as_type<half2>(_1758._m0[_13288].y)).x) * _11305)) * _13274, _13274);
                float _11012 = _11008.w;
                float3 _42984;
                if (_11012 > 9.9999997473787516355514526367188e-06)
                {
                    _42984 = mix(_41733, (fast::max(_11008.xyz, float3(0.0)) / float3(_11012)) * _11148.z, float3(_42829));
                }
                else
                {
                    _42984 = _41733;
                }
                _42983 = _42984;
            }
            _41743 = _7088 + ((_40537 * (_41733 - _41727)) * _40614);
        }
        else
        {
            _41743 = _7088;
        }
        float3 _41742;
        if (_453._m13.w > 0.5)
        {
            float2 _13487 = fast::clamp(floor(gl_FragCoord.xy * _453._m12.xy), float2(0.0), _453._m13.xy - float2(1.0));
            uint _13515 = uint((((fast::clamp(floor((log2(fast::max(dot(_453._m11.xyz, in.m_4043) + _453._m11.w, 9.9999999747524270787835121154785e-07)) * _453._m12.z) + _453._m12.w), 0.0, _453._m13.z - 1.0) * _453._m13.y) + _13487.y) * _453._m13.x) + _13487.x);
            uint _13517 = _13515 >> uint(2);
            uint _13519 = _13515 & 3u;
            uint _13523 = _4171._m0[_13517][_13519] & 65535u;
            uint _13525 = _4171._m0[_13517][_13519] >> uint(16);
            float3 _41744;
            _41744 = _41743;
            float3 _7205;
            spvUnsafeArray<float2, 3> _14082;
            spvUnsafeArray<float2, 3> _14083;
            spvUnsafeArray<float2, 3> _14438;
            spvUnsafeArray<float2, 3> _14439;
            for (uint _41740 = _13523; _41740 < (_13523 + _13525); _41744 = _7205, _41740++)
            {
                uint _13531 = _41740 / 3u;
                uint _13544 = (_4192._m0[_13531 >> uint(2)][_13531 & 3u] >> ((_41740 - (_13531 * 3u)) * 10u)) & 1023u;
                float3 _13561 = _4036._m0[_13544].xyz - in.m_4043;
                float _13564 = dot(_13561, _13561);
                float _13568 = _13564 * _4036._m0[_13544].w;
                float _13573 = fast::clamp(1.0 - (_13568 * _13568), 0.0, 1.0);
                float3 _13578 = _13561 * rsqrt(fast::max(_13564, 9.9999999392252902907785028219223e-09));
                float _13596 = fast::clamp((dot(-_13578, _4078._m0[_13544].xyz) * _4070._m0[_13544].w) + _4078._m0[_13544].w, 0.0, 1.0);
                float3 _13609 = _4070._m0[_13544].xyz * ((((_13573 * _13573) * _13596) * _13596) / fast::max(_13564, 9.9999997473787516355514526367188e-05));
                float3 _42786;
                if (_6939)
                {
                    float _42723;
                    do
                    {
                        uint _13647 = uint(_453._m21.z);
                        if (_13544 < _13647)
                        {
                            float _13669 = _453._m26[_13544].z * fast::max((_453._m15[_13544] * float4(in.m_4043, 1.0)).w, 0.0);
                            float4 _13693 = _453._m15[_13544] * float4((in.m_4043 + (_6934 * (_13669 * _453._m25.x))) + (_13578 * (_13669 * _453._m25.y)), 1.0);
                            float _13695 = _13693.w;
                            if (_13695 <= 0.0)
                            {
                                _42723 = 1.0;
                                break;
                            }
                            float3 _13704 = _13693.xyz / float3(_13695);
                            float _13706 = _13704.x;
                            bool _13707 = _13706 < 0.0;
                            bool _13714;
                            if (!_13707)
                            {
                                _13714 = _13706 > 1.0;
                            }
                            else
                            {
                                _13714 = _13707;
                            }
                            bool _13721;
                            if (!_13714)
                            {
                                _13721 = _13704.y < 0.0;
                            }
                            else
                            {
                                _13721 = _13714;
                            }
                            bool _13728;
                            if (!_13721)
                            {
                                _13728 = _13704.y > 1.0;
                            }
                            else
                            {
                                _13728 = _13721;
                            }
                            bool _13735;
                            if (!_13728)
                            {
                                _13735 = _13704.z > 1.0;
                            }
                            else
                            {
                                _13735 = _13728;
                            }
                            if (_13735)
                            {
                                _42723 = 1.0;
                                break;
                            }
                            float _13741 = _13704.z;
                            float2 _13914 = _453._m26[_13544].xy + (_13704.xy * _453._m23.zw);
                            float2 _13927 = _453._m22.xy * 0.5;
                            float4 _13940 = float4(_453._m26[_13544].xy + _13927, (_453._m26[_13544].xy + _453._m23.zw) - _13927);
                            float _42721;
                            do
                            {
                                int _13957 = int(_453._m25.z);
                                if (_13957 > 0)
                                {
                                    float2 _13991 = _453._m22.xy * _453._m25.w;
                                    float _13993 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _14001 = 1.0 / float(_13957);
                                    float _42719;
                                    float _42720;
                                    float2 _42722;
                                    _42722 = float2(cos(_13993), sin(_13993));
                                    _42720 = 0.0;
                                    _42719 = 0.0;
                                    for (int _42718 = 0; _42718 < _13957; )
                                    {
                                        float _14012 = (float(_42718) + 0.5) * _14001;
                                        float2 _14016 = _42722 * sqrt(_14012);
                                        float _14019 = 1.0 - (0.5 * _14012);
                                        _42722 = float2((_42722.x * (-0.7373688220977783203125)) - (_42722.y * 0.675490319728851318359375), (_42722.x * 0.675490319728851318359375) + (_42722.y * (-0.7373688220977783203125)));
                                        _42720 += _14019;
                                        _42719 += (_14019 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_13914 + (_14016 * _13991), _13940.xy, _13940.zw), _13741).xy, _13741));
                                        _42718++;
                                        continue;
                                    }
                                    _42721 = _42719 / _42720;
                                    break;
                                }
                                float _42717;
                                do
                                {
                                    int _14098 = int(_453._m22.z);
                                    if (_14098 <= 0)
                                    {
                                        float2 _14108 = fast::clamp(_13914, _13940.xy, _13940.zw);
                                        _42717 = spvDepthCast(_473).sample_compare(_473Smplr, float3(_14108, _13741).xy, _13741);
                                        break;
                                    }
                                    float2 _14121 = (_13914 / _453._m22.xy) + float2(0.5);
                                    float2 _14122 = floor(_14121);
                                    float2 _14127 = _14121 - _14122;
                                    float2 _14130 = _14122 - float2(0.5);
                                    bool _14134 = _14098 == 1;
                                    if (_14134)
                                    {
                                        float2 _14137 = _14127 * 2.0;
                                        _14082[0] = float2(3.0) - _14137;
                                        _14082[1] = float2(1.0) + _14137;
                                        _14083[0] = ((float2(2.0) - _14127) / _14082[0]) - float2(1.0);
                                        _14083[1] = (_14127 / _14082[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _14164 = _14127 * 3.0;
                                        _14082[0] = float2(4.0) - _14164;
                                        _14082[1] = float2(7.0);
                                        _14082[2] = float2(1.0) + _14164;
                                        _14083[0] = ((float2(3.0) - (_14127 * 2.0)) / _14082[0]) - float2(2.0);
                                        _14083[1] = (float2(3.0) + _14127) / _14082[1];
                                        _14083[2] = (_14127 / _14082[2]) + float2(2.0);
                                    }
                                    int _43226 = _14134 ? 2 : 3;
                                    int _42707;
                                    float _42710;
                                    _42710 = 0.0;
                                    _42707 = 0;
                                    float _42716;
                                    for (; _42707 < _43226; _42710 = _42716, _42707++)
                                    {
                                        _42716 = _42710;
                                        for (int _42713 = 0; _42713 < _43226; )
                                        {
                                            _42716 += ((_14082[_42713].x * _14082[_42707].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_14130 + float2(_14083[_42713].x, _14083[_42707].y)), _13940.xy, _13940.zw), _13741).xy, _13741));
                                            _42713++;
                                            continue;
                                        }
                                    }
                                    _42717 = _42710 * (_14134 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _42721 = _42717;
                                break;
                            } while(false);
                            _42723 = _42721;
                            break;
                        }
                        uint _13753 = _13544 - _13647;
                        if (_13753 >= uint(_453._m21.w))
                        {
                            _42723 = 1.0;
                            break;
                        }
                        float _13774 = _453._m27[_13753].w * length(in.m_4043 - _453._m27[_13753].xyz);
                        float3 _13792 = ((in.m_4043 + (_6934 * (_13774 * _453._m25.x))) + (_13578 * (_13774 * _453._m25.y))) - _453._m27[_13753].xyz;
                        float3 _13794 = abs(_13792);
                        float _13796 = _13794.x;
                        float _13798 = _13794.y;
                        bool _13799 = _13796 >= _13798;
                        bool _13807;
                        if (_13799)
                        {
                            _13807 = _13796 >= _13794.z;
                        }
                        else
                        {
                            _13807 = _13799;
                        }
                        float _42687;
                        int _42689;
                        if (_13807)
                        {
                            _42689 = (_13792.x > 0.0) ? 0 : 1;
                            _42687 = _13796;
                        }
                        else
                        {
                            float _13819 = _13794.z;
                            bool _13820 = _13798 >= _13819;
                            int _42690;
                            if (_13820)
                            {
                                _42690 = (_13792.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _42690 = (_13792.z > 0.0) ? 4 : 5;
                            }
                            _42689 = _42690;
                            _42687 = _13820 ? _13798 : _13819;
                        }
                        if (_42687 <= 0.0)
                        {
                            _42723 = 1.0;
                            break;
                        }
                        float2 _13857 = float2(dot(_13792, _1435[_42689]), dot(_13792, _1444[_42689])) / float2(_42687 * _453._m24.z);
                        float _13864 = _453._m28[_13753].z + (_453._m28[_13753].w / _42687);
                        if (_13864 > 1.0)
                        {
                            _42723 = 1.0;
                            break;
                        }
                        float2 _13882 = _453._m28[_13753].xy + (float2(float(spvSMod(_42689, 3)), float(_42689 / 3)) * _453._m24.xy);
                        float2 _14270 = _13882 + (float2(0.5 + (0.5 * _13857.x), 0.5 - (0.5 * _13857.y)) * _453._m24.xy);
                        float2 _14283 = _453._m22.xy * 0.5;
                        float4 _14296 = float4(_13882 + _14283, (_13882 + _453._m24.xy) - _14283);
                        float _42705;
                        do
                        {
                            int _14313 = int(_453._m25.z);
                            if (_14313 > 0)
                            {
                                float2 _14347 = _453._m22.xy * _453._m25.w;
                                float _14349 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _14357 = 1.0 / float(_14313);
                                float _42703;
                                float _42704;
                                float2 _42706;
                                _42706 = float2(cos(_14349), sin(_14349));
                                _42704 = 0.0;
                                _42703 = 0.0;
                                for (int _42702 = 0; _42702 < _14313; )
                                {
                                    float _14368 = (float(_42702) + 0.5) * _14357;
                                    float2 _14372 = _42706 * sqrt(_14368);
                                    float _14375 = 1.0 - (0.5 * _14368);
                                    _42706 = float2((_42706.x * (-0.7373688220977783203125)) - (_42706.y * 0.675490319728851318359375), (_42706.x * 0.675490319728851318359375) + (_42706.y * (-0.7373688220977783203125)));
                                    _42704 += _14375;
                                    _42703 += (_14375 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_14270 + (_14372 * _14347), _14296.xy, _14296.zw), _13864).xy, _13864));
                                    _42702++;
                                    continue;
                                }
                                _42705 = _42703 / _42704;
                                break;
                            }
                            float _42701;
                            do
                            {
                                int _14454 = int(_453._m22.z);
                                if (_14454 <= 0)
                                {
                                    _42701 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_14270, _14296.xy, _14296.zw), _13864).xy, _13864);
                                    break;
                                }
                                float2 _14477 = (_14270 / _453._m22.xy) + float2(0.5);
                                float2 _14478 = floor(_14477);
                                float2 _14483 = _14477 - _14478;
                                float2 _14486 = _14478 - float2(0.5);
                                bool _14490 = _14454 == 1;
                                if (_14490)
                                {
                                    float2 _14493 = _14483 * 2.0;
                                    _14438[0] = float2(3.0) - _14493;
                                    _14438[1] = float2(1.0) + _14493;
                                    _14439[0] = ((float2(2.0) - _14483) / _14438[0]) - float2(1.0);
                                    _14439[1] = (_14483 / _14438[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14520 = _14483 * 3.0;
                                    _14438[0] = float2(4.0) - _14520;
                                    _14438[1] = float2(7.0);
                                    _14438[2] = float2(1.0) + _14520;
                                    _14439[0] = ((float2(3.0) - (_14483 * 2.0)) / _14438[0]) - float2(2.0);
                                    _14439[1] = (float2(3.0) + _14483) / _14438[1];
                                    _14439[2] = (_14483 / _14438[2]) + float2(2.0);
                                }
                                int _43229 = _14490 ? 2 : 3;
                                int _42691;
                                float _42694;
                                _42694 = 0.0;
                                _42691 = 0;
                                float _42700;
                                for (; _42691 < _43229; _42694 = _42700, _42691++)
                                {
                                    _42700 = _42694;
                                    for (int _42697 = 0; _42697 < _43229; )
                                    {
                                        _42700 += ((_14438[_42697].x * _14438[_42691].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_14486 + float2(_14439[_42697].x, _14439[_42691].y)), _14296.xy, _14296.zw), _13864).xy, _13864));
                                        _42697++;
                                        continue;
                                    }
                                }
                                _42701 = _42694 * (_14490 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _42705 = _42701;
                            break;
                        } while(false);
                        _42723 = _42705;
                        break;
                    } while(false);
                    _42786 = _13609 * _42723;
                }
                else
                {
                    _42786 = _13609;
                }
                float _7176 = dot(_40555, _13578);
                _7205 = _41744 + (((_40537 * fast::max(_7176, 0.0)) * _42786) + (_42786 * ((powr(fast::max(dot(_40555, fast::normalize(_13578 + _6923)), 0.0), _3353._m1.w) * _3353._m1.z) * step(0.0, _7176))));
            }
            _41742 = _41744;
        }
        else
        {
            _41742 = _41743;
        }
        _42373 = float3(0.0);
        _41741 = _41742;
    }
    else
    {
        float4 _40398;
        if (_6593)
        {
            float4 _40382;
            if (_39631.x > 0.0)
            {
                _40382 = _7002.sample(_3010, _39650, gradient2d(_39669.xy, _39669.zw)) * _39631.x;
            }
            else
            {
                _40382 = float4(0.0);
            }
            float4 _40396;
            if (_39631.y > 0.0)
            {
                _40396 = _40382 + (_7002.sample(_3010, _39694, gradient2d(_39714.xy, _39714.zw)) * _39631.y);
            }
            else
            {
                _40396 = _40382;
            }
            float4 _40397;
            if (_39631.z > 0.0)
            {
                _40397 = _40396 + (_7002.sample(_3010, _39741, gradient2d(_39763.xy, _39763.zw)) * _39631.z);
            }
            else
            {
                _40397 = _40396;
            }
            _40398 = _40397;
        }
        else
        {
            _40398 = _7002.sample(_3010, _6589);
        }
        float _7232 = fast::clamp((_3353._m4.x * _40398.z) * in.m_7228.y, 0.0, 1.0);
        float _7242 = fast::clamp((_3353._m4.y * _40398.y) * in.m_7228.x, 0.04500000178813934326171875, 1.0);
        float _40615;
        float _40616;
        if (_40415 > 0.0)
        {
            _40616 = mix(_7232, _40480.y, _40415);
            _40615 = mix(_7242, fast::max(_40480.x, 0.04500000178813934326171875), _40415);
        }
        else
        {
            _40616 = _7232;
            _40615 = _7242;
        }
        float3 _41745;
        float3 _42382;
        if (_4287._m1.z > 0.5)
        {
            float2 _14784 = (in.m_6013 - float2(0.5)) * 2.0;
            float _14786 = length(_14784);
            bool _14792 = _14786 > 1.0;
            float2 _41381;
            if (_14792)
            {
                _41381 = _14784 / float2(_14786);
            }
            else
            {
                _41381 = _14784;
            }
            float3 _15291;
            float3 _41382;
            do
            {
                float _15251 = asin(fast::min(length(_41381), 1.0));
                float _15254 = asin(fast::clamp(_4287._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _15258 = fast::min(_15251 / _15254, 1.0);
                float _15262 = 1.0 - (_15258 * _15258);
                float _15274 = precise::atan2(_41381.y, _41381.x + 9.999999717180685365747194737196e-10);
                float _15276 = sin(_15251);
                float _15278 = cos(_15274);
                float _15283 = sin(_15274);
                float _15286 = cos(_15251);
                float3 _15287 = float3(_15276 * _15278, _15276 * _15283, _15286);
                float _15290 = 1.0 + ((0.07999999821186065673828125 * _15262) * _15262);
                _15291 = _15287 * _15290;
                if (_15251 >= _15254)
                {
                    _41382 = _15287;
                    break;
                }
                _41382 = fast::normalize(_15287 + ((float3(_15286 * _15278, _15286 * _15283, -_15276) * (((0.319999992847442626953125 * _15258) * _15262) / _15254)) / float3(_15290)));
                break;
            } while(false);
            float3 _41383;
            if (_14792)
            {
                _41383 = float3(_41382.xy, -_41382.z);
            }
            else
            {
                _41383 = _41382;
            }
            float3 _41386;
            float3 _41387;
            float3 _41388;
            if (dot(in.m_3428.xyz, in.m_3428.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _14828 = fast::normalize(cross(_6934, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _41388 = _6934;
                _41387 = _14828;
                _41386 = cross(_14828, _6934);
            }
            else
            {
                float3 _14834 = fast::normalize(in.m_3428.xyz);
                float3 _14840 = _6934 - (_14834 * _41383.x);
                float _14842 = length(_14840);
                float2 _14850 = _41383.yz / float2(fast::max(length(_41383.yz), 9.9999999747524270787835121154785e-07));
                float3 _41384;
                if (_14842 > 9.9999999747524270787835121154785e-07)
                {
                    _41384 = _14840 / float3(_14842);
                }
                else
                {
                    _41384 = _6934;
                }
                float3 _14864 = cross(_14834, _41384);
                float _14866 = _14850.x;
                float _14870 = _14850.y;
                _41388 = (_41384 * _14870) + (_14864 * _14866);
                _41387 = (_41384 * _14866) - (_14864 * _14870);
                _41386 = _14834;
            }
            float _14896 = 1.08000004291534423828125 - _4287._m6.z;
            bool _14898 = _14786 < 1.0;
            bool _14905;
            if (_14898)
            {
                _14905 = _15291.z > _14896;
            }
            else
            {
                _14905 = _14898;
            }
            float3 _41393;
            float _41397;
            float _41399;
            if (_14905)
            {
                float3 _14910 = refract(-float3(dot(_6923, _41386), dot(_6923, _41387), dot(_6923, _41388)), _41383, 0.7485029697418212890625);
                float _14913 = _14910.z;
                float2 _41392;
                if (_14913 < (-0.001000000047497451305389404296875))
                {
                    _41392 = _15291.xy + (_14910.xy * ((_14896 - _15291.z) / _14913));
                }
                else
                {
                    _41392 = _14784;
                }
                float _14935 = length(_41392);
                float _14936 = smoothstep(_4287._m4.w - 0.0350000001490116119384765625, _4287._m4.w + 0.014999999664723873138427734375, _14935);
                float _15348 = _14935 / _4287._m4.w;
                float _15354 = precise::atan2(_41392.y, _41392.x + 9.999999717180685365747194737196e-10);
                float2 _15359 = float2(cos(_15354), sin(_15354));
                float3 _15366 = float3(_15359 * 26.0, _15348 * 2.2000000476837158203125);
                float3 _15451 = floor(_15366);
                float3 _15454 = _15366 - _15451;
                float3 _15462 = (_15454 * _15454) * (float3(3.0) - (_15454 * 2.0));
                uint3 _15529 = uint3(int3(_15451));
                uint _15542 = (((_15529.x * 1597334677u) ^ (_15529.y * 3812015801u)) ^ (_15529.z * 2798796415u)) * 1597334677u;
                uint3 _15557 = uint3(int3(_15451 + float3(1.0, 0.0, 0.0)));
                uint _15570 = (((_15557.x * 1597334677u) ^ (_15557.y * 3812015801u)) ^ (_15557.z * 2798796415u)) * 1597334677u;
                float _15471 = _15462.x;
                uint3 _15585 = uint3(int3(_15451 + float3(0.0, 1.0, 0.0)));
                uint _15598 = (((_15585.x * 1597334677u) ^ (_15585.y * 3812015801u)) ^ (_15585.z * 2798796415u)) * 1597334677u;
                uint3 _15613 = uint3(int3(_15451 + float3(1.0, 1.0, 0.0)));
                uint _15626 = (((_15613.x * 1597334677u) ^ (_15613.y * 3812015801u)) ^ (_15613.z * 2798796415u)) * 1597334677u;
                float _15487 = _15462.y;
                uint3 _15641 = uint3(int3(_15451 + float3(0.0, 0.0, 1.0)));
                uint _15654 = (((_15641.x * 1597334677u) ^ (_15641.y * 3812015801u)) ^ (_15641.z * 2798796415u)) * 1597334677u;
                uint3 _15669 = uint3(int3(_15451 + float3(1.0, 0.0, 1.0)));
                uint _15682 = (((_15669.x * 1597334677u) ^ (_15669.y * 3812015801u)) ^ (_15669.z * 2798796415u)) * 1597334677u;
                uint3 _15697 = uint3(int3(_15451 + float3(0.0, 1.0, 1.0)));
                uint _15710 = (((_15697.x * 1597334677u) ^ (_15697.y * 3812015801u)) ^ (_15697.z * 2798796415u)) * 1597334677u;
                uint3 _15725 = uint3(int3(_15451 + float3(1.0)));
                uint _15738 = (((_15725.x * 1597334677u) ^ (_15725.y * 3812015801u)) ^ (_15725.z * 2798796415u)) * 1597334677u;
                float3 _15376 = float3(_15359 * 61.0, (_15348 * 4.0) + 7.0);
                float3 _15764 = floor(_15376);
                float3 _15767 = _15376 - _15764;
                float3 _15775 = (_15767 * _15767) * (float3(3.0) - (_15767 * 2.0));
                uint3 _15842 = uint3(int3(_15764));
                uint _15855 = (((_15842.x * 1597334677u) ^ (_15842.y * 3812015801u)) ^ (_15842.z * 2798796415u)) * 1597334677u;
                uint3 _15870 = uint3(int3(_15764 + float3(1.0, 0.0, 0.0)));
                uint _15883 = (((_15870.x * 1597334677u) ^ (_15870.y * 3812015801u)) ^ (_15870.z * 2798796415u)) * 1597334677u;
                float _15784 = _15775.x;
                uint3 _15898 = uint3(int3(_15764 + float3(0.0, 1.0, 0.0)));
                uint _15911 = (((_15898.x * 1597334677u) ^ (_15898.y * 3812015801u)) ^ (_15898.z * 2798796415u)) * 1597334677u;
                uint3 _15926 = uint3(int3(_15764 + float3(1.0, 1.0, 0.0)));
                uint _15939 = (((_15926.x * 1597334677u) ^ (_15926.y * 3812015801u)) ^ (_15926.z * 2798796415u)) * 1597334677u;
                float _15800 = _15775.y;
                uint3 _15954 = uint3(int3(_15764 + float3(0.0, 0.0, 1.0)));
                uint _15967 = (((_15954.x * 1597334677u) ^ (_15954.y * 3812015801u)) ^ (_15954.z * 2798796415u)) * 1597334677u;
                uint3 _15982 = uint3(int3(_15764 + float3(1.0, 0.0, 1.0)));
                uint _15995 = (((_15982.x * 1597334677u) ^ (_15982.y * 3812015801u)) ^ (_15982.z * 2798796415u)) * 1597334677u;
                uint3 _16010 = uint3(int3(_15764 + float3(0.0, 1.0, 1.0)));
                uint _16023 = (((_16010.x * 1597334677u) ^ (_16010.y * 3812015801u)) ^ (_16010.z * 2798796415u)) * 1597334677u;
                uint3 _16038 = uint3(int3(_15764 + float3(1.0)));
                uint _16051 = (((_16038.x * 1597334677u) ^ (_16038.y * 3812015801u)) ^ (_16038.z * 2798796415u)) * 1597334677u;
                float3 _15387 = float3(_15359 * 9.0, (_15348 * 7.0) + 3.0);
                float3 _16077 = floor(_15387);
                float3 _16080 = _15387 - _16077;
                float3 _16088 = (_16080 * _16080) * (float3(3.0) - (_16080 * 2.0));
                uint3 _16155 = uint3(int3(_16077));
                uint _16168 = (((_16155.x * 1597334677u) ^ (_16155.y * 3812015801u)) ^ (_16155.z * 2798796415u)) * 1597334677u;
                uint3 _16183 = uint3(int3(_16077 + float3(1.0, 0.0, 0.0)));
                uint _16196 = (((_16183.x * 1597334677u) ^ (_16183.y * 3812015801u)) ^ (_16183.z * 2798796415u)) * 1597334677u;
                float _16097 = _16088.x;
                uint3 _16211 = uint3(int3(_16077 + float3(0.0, 1.0, 0.0)));
                uint _16224 = (((_16211.x * 1597334677u) ^ (_16211.y * 3812015801u)) ^ (_16211.z * 2798796415u)) * 1597334677u;
                uint3 _16239 = uint3(int3(_16077 + float3(1.0, 1.0, 0.0)));
                uint _16252 = (((_16239.x * 1597334677u) ^ (_16239.y * 3812015801u)) ^ (_16239.z * 2798796415u)) * 1597334677u;
                float _16113 = _16088.y;
                uint3 _16267 = uint3(int3(_16077 + float3(0.0, 0.0, 1.0)));
                uint _16280 = (((_16267.x * 1597334677u) ^ (_16267.y * 3812015801u)) ^ (_16267.z * 2798796415u)) * 1597334677u;
                uint3 _16295 = uint3(int3(_16077 + float3(1.0, 0.0, 1.0)));
                uint _16308 = (((_16295.x * 1597334677u) ^ (_16295.y * 3812015801u)) ^ (_16295.z * 2798796415u)) * 1597334677u;
                uint3 _16323 = uint3(int3(_16077 + float3(0.0, 1.0, 1.0)));
                uint _16336 = (((_16323.x * 1597334677u) ^ (_16323.y * 3812015801u)) ^ (_16323.z * 2798796415u)) * 1597334677u;
                uint3 _16351 = uint3(int3(_16077 + float3(1.0)));
                uint _16364 = (((_16351.x * 1597334677u) ^ (_16351.y * 3812015801u)) ^ (_16351.z * 2798796415u)) * 1597334677u;
                float _15391 = 1.10000002384185791015625 * ((mix(mix(mix(float((_15542 ^ (_15542 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15570 ^ (_15570 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15471), mix(float((_15598 ^ (_15598 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15626 ^ (_15626 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15471), _15487), mix(mix(float((_15654 ^ (_15654 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15682 ^ (_15682 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15471), mix(float((_15710 ^ (_15710 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15738 ^ (_15738 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15471), _15487), _15462.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_15855 ^ (_15855 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15883 ^ (_15883 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15784), mix(float((_15911 ^ (_15911 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15939 ^ (_15939 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15784), _15800), mix(mix(float((_15967 ^ (_15967 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15995 ^ (_15995 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15784), mix(float((_16023 ^ (_16023 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16051 ^ (_16051 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15784), _15800), _15775.z) * 0.3499999940395355224609375));
                float3 _15414 = mix((_4287._m4.xyz * (0.449999988079071044921875 + _15391)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_16168 ^ (_16168 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16196 ^ (_16196 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16097), mix(float((_16224 ^ (_16224 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16252 ^ (_16252 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16097), _16113), mix(mix(float((_16280 ^ (_16280 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16308 ^ (_16308 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16097), mix(float((_16336 ^ (_16336 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16364 ^ (_16364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16097), _16113), _16088.z))), (_4287._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_15348 - (_4287._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _16394 = _14784 / float2(fast::max(_14786, 9.9999997473787516355514526367188e-05));
                float3 _16402 = float3(_16394 * 6.0, (_14786 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16463 = floor(_16402);
                float3 _16466 = _16402 - _16463;
                float3 _16474 = (_16466 * _16466) * (float3(3.0) - (_16466 * 2.0));
                uint3 _16541 = uint3(int3(_16463));
                uint _16554 = (((_16541.x * 1597334677u) ^ (_16541.y * 3812015801u)) ^ (_16541.z * 2798796415u)) * 1597334677u;
                uint3 _16569 = uint3(int3(_16463 + float3(1.0, 0.0, 0.0)));
                uint _16582 = (((_16569.x * 1597334677u) ^ (_16569.y * 3812015801u)) ^ (_16569.z * 2798796415u)) * 1597334677u;
                float _16483 = _16474.x;
                uint3 _16597 = uint3(int3(_16463 + float3(0.0, 1.0, 0.0)));
                uint _16610 = (((_16597.x * 1597334677u) ^ (_16597.y * 3812015801u)) ^ (_16597.z * 2798796415u)) * 1597334677u;
                uint3 _16625 = uint3(int3(_16463 + float3(1.0, 1.0, 0.0)));
                uint _16638 = (((_16625.x * 1597334677u) ^ (_16625.y * 3812015801u)) ^ (_16625.z * 2798796415u)) * 1597334677u;
                float _16499 = _16474.y;
                uint3 _16653 = uint3(int3(_16463 + float3(0.0, 0.0, 1.0)));
                uint _16666 = (((_16653.x * 1597334677u) ^ (_16653.y * 3812015801u)) ^ (_16653.z * 2798796415u)) * 1597334677u;
                uint3 _16681 = uint3(int3(_16463 + float3(1.0, 0.0, 1.0)));
                uint _16694 = (((_16681.x * 1597334677u) ^ (_16681.y * 3812015801u)) ^ (_16681.z * 2798796415u)) * 1597334677u;
                uint3 _16709 = uint3(int3(_16463 + float3(0.0, 1.0, 1.0)));
                uint _16722 = (((_16709.x * 1597334677u) ^ (_16709.y * 3812015801u)) ^ (_16709.z * 2798796415u)) * 1597334677u;
                uint3 _16737 = uint3(int3(_16463 + float3(1.0)));
                uint _16750 = (((_16737.x * 1597334677u) ^ (_16737.y * 3812015801u)) ^ (_16737.z * 2798796415u)) * 1597334677u;
                float3 _16411 = float3(_16394 * 15.0, (_14786 * 5.0) + 9.30000019073486328125);
                float3 _16776 = floor(_16411);
                float3 _16779 = _16411 - _16776;
                float3 _16787 = (_16779 * _16779) * (float3(3.0) - (_16779 * 2.0));
                uint3 _16854 = uint3(int3(_16776));
                uint _16867 = (((_16854.x * 1597334677u) ^ (_16854.y * 3812015801u)) ^ (_16854.z * 2798796415u)) * 1597334677u;
                uint3 _16882 = uint3(int3(_16776 + float3(1.0, 0.0, 0.0)));
                uint _16895 = (((_16882.x * 1597334677u) ^ (_16882.y * 3812015801u)) ^ (_16882.z * 2798796415u)) * 1597334677u;
                float _16796 = _16787.x;
                uint3 _16910 = uint3(int3(_16776 + float3(0.0, 1.0, 0.0)));
                uint _16923 = (((_16910.x * 1597334677u) ^ (_16910.y * 3812015801u)) ^ (_16910.z * 2798796415u)) * 1597334677u;
                uint3 _16938 = uint3(int3(_16776 + float3(1.0, 1.0, 0.0)));
                uint _16951 = (((_16938.x * 1597334677u) ^ (_16938.y * 3812015801u)) ^ (_16938.z * 2798796415u)) * 1597334677u;
                float _16812 = _16787.y;
                uint3 _16966 = uint3(int3(_16776 + float3(0.0, 0.0, 1.0)));
                uint _16979 = (((_16966.x * 1597334677u) ^ (_16966.y * 3812015801u)) ^ (_16966.z * 2798796415u)) * 1597334677u;
                uint3 _16994 = uint3(int3(_16776 + float3(1.0, 0.0, 1.0)));
                uint _17007 = (((_16994.x * 1597334677u) ^ (_16994.y * 3812015801u)) ^ (_16994.z * 2798796415u)) * 1597334677u;
                uint3 _17022 = uint3(int3(_16776 + float3(0.0, 1.0, 1.0)));
                uint _17035 = (((_17022.x * 1597334677u) ^ (_17022.y * 3812015801u)) ^ (_17022.z * 2798796415u)) * 1597334677u;
                uint3 _17050 = uint3(int3(_16776 + float3(1.0)));
                uint _17063 = (((_17050.x * 1597334677u) ^ (_17050.y * 3812015801u)) ^ (_17050.z * 2798796415u)) * 1597334677u;
                float _16428 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_16867 ^ (_16867 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16895 ^ (_16895 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16796), mix(float((_16923 ^ (_16923 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16951 ^ (_16951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16796), _16812), mix(mix(float((_16979 ^ (_16979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17007 ^ (_17007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16796), mix(float((_17035 ^ (_17035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17063 ^ (_17063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16796), _16812), _16787.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _14786);
                float _16437 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16554 ^ (_16554 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16582 ^ (_16582 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16483), mix(float((_16610 ^ (_16610 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16638 ^ (_16638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16483), _16499), mix(mix(float((_16666 ^ (_16666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16694 ^ (_16694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16483), mix(float((_16722 ^ (_16722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16750 ^ (_16750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16483), _16499), _16474.z)) - 1.0), 24.0) + _16428) * smoothstep(_4287._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _14786);
                _41399 = _14936;
                _41397 = 1.0 - _14936;
                _41393 = mix(mix(float3(0.0040000001899898052215576171875), _15414 * (1.0 - ((_4287._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _15348))), float3(smoothstep(_4287._m5.w - 0.02500000037252902984619140625, _4287._m5.w + 0.02500000037252902984619140625, _15348))), mix(_4287._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _14786))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16437 * _4287._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4287._m6.x)), float3(_14936));
            }
            else
            {
                float2 _17093 = _14784 / float2(fast::max(_14786, 9.9999997473787516355514526367188e-05));
                float3 _17101 = float3(_17093 * 6.0, (_14786 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17162 = floor(_17101);
                float3 _17165 = _17101 - _17162;
                float3 _17173 = (_17165 * _17165) * (float3(3.0) - (_17165 * 2.0));
                uint3 _17240 = uint3(int3(_17162));
                uint _17253 = (((_17240.x * 1597334677u) ^ (_17240.y * 3812015801u)) ^ (_17240.z * 2798796415u)) * 1597334677u;
                uint3 _17268 = uint3(int3(_17162 + float3(1.0, 0.0, 0.0)));
                uint _17281 = (((_17268.x * 1597334677u) ^ (_17268.y * 3812015801u)) ^ (_17268.z * 2798796415u)) * 1597334677u;
                float _17182 = _17173.x;
                uint3 _17296 = uint3(int3(_17162 + float3(0.0, 1.0, 0.0)));
                uint _17309 = (((_17296.x * 1597334677u) ^ (_17296.y * 3812015801u)) ^ (_17296.z * 2798796415u)) * 1597334677u;
                uint3 _17324 = uint3(int3(_17162 + float3(1.0, 1.0, 0.0)));
                uint _17337 = (((_17324.x * 1597334677u) ^ (_17324.y * 3812015801u)) ^ (_17324.z * 2798796415u)) * 1597334677u;
                float _17198 = _17173.y;
                uint3 _17352 = uint3(int3(_17162 + float3(0.0, 0.0, 1.0)));
                uint _17365 = (((_17352.x * 1597334677u) ^ (_17352.y * 3812015801u)) ^ (_17352.z * 2798796415u)) * 1597334677u;
                uint3 _17380 = uint3(int3(_17162 + float3(1.0, 0.0, 1.0)));
                uint _17393 = (((_17380.x * 1597334677u) ^ (_17380.y * 3812015801u)) ^ (_17380.z * 2798796415u)) * 1597334677u;
                uint3 _17408 = uint3(int3(_17162 + float3(0.0, 1.0, 1.0)));
                uint _17421 = (((_17408.x * 1597334677u) ^ (_17408.y * 3812015801u)) ^ (_17408.z * 2798796415u)) * 1597334677u;
                uint3 _17436 = uint3(int3(_17162 + float3(1.0)));
                uint _17449 = (((_17436.x * 1597334677u) ^ (_17436.y * 3812015801u)) ^ (_17436.z * 2798796415u)) * 1597334677u;
                float3 _17110 = float3(_17093 * 15.0, (_14786 * 5.0) + 9.30000019073486328125);
                float3 _17475 = floor(_17110);
                float3 _17478 = _17110 - _17475;
                float3 _17486 = (_17478 * _17478) * (float3(3.0) - (_17478 * 2.0));
                uint3 _17553 = uint3(int3(_17475));
                uint _17566 = (((_17553.x * 1597334677u) ^ (_17553.y * 3812015801u)) ^ (_17553.z * 2798796415u)) * 1597334677u;
                uint3 _17581 = uint3(int3(_17475 + float3(1.0, 0.0, 0.0)));
                uint _17594 = (((_17581.x * 1597334677u) ^ (_17581.y * 3812015801u)) ^ (_17581.z * 2798796415u)) * 1597334677u;
                float _17495 = _17486.x;
                uint3 _17609 = uint3(int3(_17475 + float3(0.0, 1.0, 0.0)));
                uint _17622 = (((_17609.x * 1597334677u) ^ (_17609.y * 3812015801u)) ^ (_17609.z * 2798796415u)) * 1597334677u;
                uint3 _17637 = uint3(int3(_17475 + float3(1.0, 1.0, 0.0)));
                uint _17650 = (((_17637.x * 1597334677u) ^ (_17637.y * 3812015801u)) ^ (_17637.z * 2798796415u)) * 1597334677u;
                float _17511 = _17486.y;
                uint3 _17665 = uint3(int3(_17475 + float3(0.0, 0.0, 1.0)));
                uint _17678 = (((_17665.x * 1597334677u) ^ (_17665.y * 3812015801u)) ^ (_17665.z * 2798796415u)) * 1597334677u;
                uint3 _17693 = uint3(int3(_17475 + float3(1.0, 0.0, 1.0)));
                uint _17706 = (((_17693.x * 1597334677u) ^ (_17693.y * 3812015801u)) ^ (_17693.z * 2798796415u)) * 1597334677u;
                uint3 _17721 = uint3(int3(_17475 + float3(0.0, 1.0, 1.0)));
                uint _17734 = (((_17721.x * 1597334677u) ^ (_17721.y * 3812015801u)) ^ (_17721.z * 2798796415u)) * 1597334677u;
                uint3 _17749 = uint3(int3(_17475 + float3(1.0)));
                uint _17762 = (((_17749.x * 1597334677u) ^ (_17749.y * 3812015801u)) ^ (_17749.z * 2798796415u)) * 1597334677u;
                float _17127 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17566 ^ (_17566 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17594 ^ (_17594 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17495), mix(float((_17622 ^ (_17622 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17650 ^ (_17650 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17495), _17511), mix(mix(float((_17678 ^ (_17678 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17706 ^ (_17706 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17495), mix(float((_17734 ^ (_17734 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17762 ^ (_17762 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17495), _17511), _17486.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _14786);
                float _17136 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17253 ^ (_17253 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17281 ^ (_17281 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17182), mix(float((_17309 ^ (_17309 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17337 ^ (_17337 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17182), _17198), mix(mix(float((_17365 ^ (_17365 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17393 ^ (_17393 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17182), mix(float((_17421 ^ (_17421 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17449 ^ (_17449 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17182), _17198), _17173.z)) - 1.0), 24.0) + _17127) * smoothstep(_4287._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _14786);
                _41399 = 1.0;
                _41397 = 0.0;
                _41393 = mix(_4287._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _14786))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17136 * _4287._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4287._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4287._m4.w, _4287._m4.w + 0.070000000298023223876953125, _14786))));
            }
            float _14996 = _14784.y;
            float _15011 = _14792 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_14784.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _14996)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_14996))));
            float _15013 = mix(1.0, _15011, 0.60000002384185791015625);
            float _15016 = dot(_6934, _6916);
            float3 _15050 = mix(_6934, _41388, float3(_41397));
            float3 _15054 = reflect(-_6923, _6934);
            bool _17787 = _453._m29.x > 0.5;
            float3 _41417;
            float3 _41427;
            if (_17787)
            {
                float _17874 = _15050.x;
                float _17879 = _15050.z;
                float _17881 = (_453._m29.z * _17874) - (_453._m29.w * _17879);
                float _17883 = _15050.y;
                float _17894 = (_453._m29.w * _17874) + (_453._m29.z * _17879);
                float _17912 = 1.09254801273345947265625 * _17881;
                spvUnsafeArray<float, 9> _37010 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _17883, 0.48860299587249755859375 * _17894, 0.48860299587249755859375 * _17881, _17912 * _17883, (1.09254801273345947265625 * _17883) * _17894, 0.3153919875621795654296875 * (((3.0 * _17894) * _17894) - 1.0), _17912 * _17894, 0.546274006366729736328125 * ((_17881 * _17881) - (_17883 * _17883)) });
                spvUnsafeArray<float, 9> _17826 = _37010;
                float3 _41402;
                _41402 = float3(0.0);
                for (int _41401 = 0; _41401 < 9; )
                {
                    _41402 += (_3008.read(uint2((int2(496, 256) + int2(_41401, 0))), 0).xyz * _17826[_41401]);
                    _41401++;
                    continue;
                }
                float _18007 = _15054.x;
                float _18012 = _15054.z;
                float2 _18044 = float2((precise::atan2((_453._m29.z * _18007) - (_453._m29.w * _18012), -((_453._m29.w * _18007) + (_453._m29.z * _18012))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15054.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _18065 = (_18044 * float2(512.0, 256.0)) - float2(0.5);
                float2 _18067 = floor(_18065);
                float2 _18070 = _18065 - _18067;
                int _18073 = int(_18067.x);
                int _18076 = int(_18067.y);
                int _41403;
                if (_18073 < 0)
                {
                    _41403 = _18073 + 512;
                }
                else
                {
                    _41403 = _18073;
                }
                int _41404;
                if (_41403 >= 512)
                {
                    _41404 = _41403 - 512;
                }
                else
                {
                    _41404 = _41403;
                }
                int _18096 = _41404 + 1;
                int _43230 = (_18096 == 512) ? 0 : _18096;
                int _18111 = min((_18076 + 1), 255);
                int _18113 = max(_18076, 0);
                float3 _18166 = float3(_18070.x);
                float2 _18198 = (_18044 * float2(256.0, 128.0)) - float2(0.5);
                float2 _18200 = floor(_18198);
                float2 _18203 = _18198 - _18200;
                int _18206 = int(_18200.x);
                int _18209 = int(_18200.y);
                int _41410;
                if (_18206 < 0)
                {
                    _41410 = _18206 + 256;
                }
                else
                {
                    _41410 = _18206;
                }
                int _41411;
                if (_41410 >= 256)
                {
                    _41411 = _41410 - 256;
                }
                else
                {
                    _41411 = _41410;
                }
                int _18229 = _41411 + 1;
                int _43231 = (_18229 == 256) ? 0 : _18229;
                int _18244 = min((_18209 + 1), 127);
                int _18246 = max(_18209, 0);
                float3 _18299 = float3(_18203.x);
                _41427 = mix(mix(mix(_3008.read(uint2(int2(_41404, _18113)), 0).xyz, _3008.read(uint2(int2(_43230, _18113)), 0).xyz, _18166), mix(_3008.read(uint2(int2(_41404, _18111)), 0).xyz, _3008.read(uint2(int2(_43230, _18111)), 0).xyz, _18166), float3(_18070.y)), mix(mix(_3008.read(uint2((int2(0, 256) + int2(_41411, _18246))), 0).xyz, _3008.read(uint2((int2(0, 256) + int2(_43231, _18246))), 0).xyz, _18299), mix(_3008.read(uint2((int2(0, 256) + int2(_41411, _18244))), 0).xyz, _3008.read(uint2((int2(0, 256) + int2(_43231, _18244))), 0).xyz, _18299), float3(_18203.y)), float3(0.3499999940395355224609375)) * _453._m29.y;
                _41417 = fast::max(_41402, float3(0.0)) * _453._m29.y;
            }
            else
            {
                float3 _18327 = mix(_453._m9.xyz, _453._m8.xyz, float3((_15050.y * 0.5) + 0.5)) * _453._m8.w;
                _41427 = mix(mix(_453._m9.xyz, _453._m8.xyz, float3((_15054.y * 0.5) + 0.5)) * _453._m8.w, _18327, float3(0.070000000298023223876953125));
                _41417 = _18327;
            }
            float3 _41518;
            if (_453._m34.y > 0.5)
            {
                int _18464 = int(_453._m34.y);
                int _18467 = int(_453._m34.x);
                float3 _41425;
                _41425 = _41417;
                float3 _42961;
                for (int _41424 = 0; _41424 < _18464; _41425 = _42961, _41424++)
                {
                    int _18479 = 8 * (_18467 + _41424);
                    float4 _18688 = as_type<float4>(_1758._m0[_18479 + 3]);
                    float4 _18732 = as_type<float4>(_1758._m0[_18479]);
                    float4 _18738 = as_type<float4>(_1758._m0[_18479 + 1]);
                    float4 _18744 = as_type<float4>(_1758._m0[_18479 + 2]);
                    float3 _18706 = _18732.xyz;
                    float _18710 = _18732.w;
                    float3 _18713 = _18738.xyz;
                    float _18717 = _18738.w;
                    float3 _18720 = _18744.xyz;
                    float _18724 = _18744.w;
                    float3 _18726 = float3(dot(_18706, in.m_4043) + _18710, dot(_18713, in.m_4043) + _18717, dot(_18720, in.m_4043) + _18724);
                    float3 _18488 = _18688.xyz;
                    float _18490 = _18688.w;
                    float _41709;
                    do
                    {
                        float3 _18756 = _18488 - abs(_18726);
                        float _18764 = fast::min(_18756.x, fast::min(_18756.y, _18756.z));
                        if (_18764 <= 0.0)
                        {
                            _41709 = 0.0;
                            break;
                        }
                        if (_18490 <= 0.0)
                        {
                            _41709 = 1.0;
                            break;
                        }
                        float _18776 = fast::min(_18764 / _18490, 1.0);
                        _41709 = (_18776 * _18776) * (3.0 - (2.0 * _18776));
                        break;
                    } while(false);
                    if (_41709 <= 0.0)
                    {
                        _42961 = _41425;
                        continue;
                    }
                    float3 _18499 = as_type<float4>(_1758._m0[_18479 + 4]).xyz;
                    float4 _18797 = as_type<float4>(_1758._m0[_18479 + 5]);
                    int _18803 = int(((device uint*)&_1758._m0[_18479 + 6])[0u]);
                    float _18813 = dot(_18706, _15050);
                    float _18819 = dot(_18713, _15050);
                    float _18825 = dot(_18720, _15050);
                    float3 _18826 = float3(_18813, _18819, _18825);
                    float3 _18519 = (in.m_4043 + (_15050 * _18797.x)) + (_6923 * _18797.y);
                    float3 _18538 = fast::clamp((((float3(dot(_18706, _18519) + _18710, dot(_18713, _18519) + _18717, dot(_18720, _18519) + _18724) + _18488) / fast::max(_18488 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18499) - float3(0.5), float3(0.0), _18499 - float3(1.0));
                    int3 _18540 = int3(_18499);
                    int3 _18547 = min(int3(_18538), max((_18540 - int3(2)), int3(0)));
                    float3 _18551 = _18538 - float3(_18547);
                    float _18906 = 0.48860299587249755859375 * _18819;
                    float _18909 = 0.48860299587249755859375 * _18825;
                    float _18912 = 0.48860299587249755859375 * _18813;
                    float _18917 = 1.09254801273345947265625 * _18813;
                    float _18920 = _18917 * _18819;
                    float _18926 = (1.09254801273345947265625 * _18819) * _18825;
                    float _18934 = 0.3153919875621795654296875 * (((3.0 * _18825) * _18825) - 1.0);
                    float _18940 = _18917 * _18825;
                    float _18954 = 0.546274006366729736328125 * ((_18813 * _18813) - (_18819 * _18819));
                    int3 _18973 = _18540 - int3(1);
                    int3 _18974 = min(_18547, _18973);
                    int _18979 = _18540.x;
                    int _18983 = _18540.y;
                    int _18991 = _18803 + ((_18974.x + (_18979 * (_18974.y + (_18983 * _18974.z)))) * 4);
                    float3 _18994 = float3(1.0) - _18551;
                    float3 _19012 = (((((float3(_18974) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _19022 = dot(_19012 * rsqrt(fast::max(dot(_19012, _19012), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    float _19025 = _18994.x;
                    float _19027 = _18994.y;
                    float _19028 = _19025 * _19027;
                    float _19030 = _18994.z;
                    int _19054 = _18991 + 3;
                    float _19040 = ((_19028 * _19030) * ((0.25 * (_19022 * _19022)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19054])[1u])).y > 0.5);
                    int _19084 = _18991 + 1;
                    int _19088 = _18991 + 2;
                    float2 _19100 = float2(as_type<half2>(_1758._m0[_18991].y));
                    float2 _19109 = float2(as_type<half2>(_1758._m0[_19084].x));
                    float2 _19118 = float2(as_type<half2>(_1758._m0[_19084].w));
                    float2 _19127 = float2(as_type<half2>(_1758._m0[_19088].z));
                    float3 _19215 = (((((((float3(float2(as_type<half2>(_1758._m0[_18991].x)), _19100.x) * 0.2820949852466583251953125) + (float3(_19100.y, float2(as_type<half2>(_1758._m0[_18991].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_18991].w)), _19109.x) * _18909)) + (float3(_19109.y, float2(as_type<half2>(_1758._m0[_19084].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_19084].z)), _19118.x) * _18920)) + (float3(_19118.y, float2(as_type<half2>(_1758._m0[_19088].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_19088].y)), _19127.x) * _18934)) + (float3(_19127.y, float2(as_type<half2>(_1758._m0[_19088].w))) * _18940);
                    int3 _19243 = min((_18547 + int3(1, 0, 0)), _18973);
                    int _19260 = _18803 + ((_19243.x + (_18979 * (_19243.y + (_18983 * _19243.z)))) * 4);
                    float3 _19281 = (((((float3(_19243) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _19291 = dot(_19281 * rsqrt(fast::max(dot(_19281, _19281), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    float _19294 = _18551.x;
                    float _19297 = _19294 * _19027;
                    int _19323 = _19260 + 3;
                    float _19309 = ((_19297 * _19030) * ((0.25 * (_19291 * _19291)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19323])[1u])).y > 0.5);
                    int _19353 = _19260 + 1;
                    int _19357 = _19260 + 2;
                    float2 _19369 = float2(as_type<half2>(_1758._m0[_19260].y));
                    float2 _19378 = float2(as_type<half2>(_1758._m0[_19353].x));
                    float2 _19387 = float2(as_type<half2>(_1758._m0[_19353].w));
                    float2 _19396 = float2(as_type<half2>(_1758._m0[_19357].z));
                    float3 _19484 = (((((((float3(float2(as_type<half2>(_1758._m0[_19260].x)), _19369.x) * 0.2820949852466583251953125) + (float3(_19369.y, float2(as_type<half2>(_1758._m0[_19260].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_19260].w)), _19378.x) * _18909)) + (float3(_19378.y, float2(as_type<half2>(_1758._m0[_19353].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_19353].z)), _19387.x) * _18920)) + (float3(_19387.y, float2(as_type<half2>(_1758._m0[_19357].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_19357].y)), _19396.x) * _18934)) + (float3(_19396.y, float2(as_type<half2>(_1758._m0[_19357].w))) * _18940);
                    int3 _19512 = min((_18547 + int3(0, 1, 0)), _18973);
                    int _19529 = _18803 + ((_19512.x + (_18979 * (_19512.y + (_18983 * _19512.z)))) * 4);
                    float3 _19550 = (((((float3(_19512) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _19560 = dot(_19550 * rsqrt(fast::max(dot(_19550, _19550), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    float _19565 = _18551.y;
                    float _19566 = _19025 * _19565;
                    int _19592 = _19529 + 3;
                    float _19578 = ((_19566 * _19030) * ((0.25 * (_19560 * _19560)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19592])[1u])).y > 0.5);
                    int _19622 = _19529 + 1;
                    int _19626 = _19529 + 2;
                    float2 _19638 = float2(as_type<half2>(_1758._m0[_19529].y));
                    float2 _19647 = float2(as_type<half2>(_1758._m0[_19622].x));
                    float2 _19656 = float2(as_type<half2>(_1758._m0[_19622].w));
                    float2 _19665 = float2(as_type<half2>(_1758._m0[_19626].z));
                    float3 _19753 = (((((((float3(float2(as_type<half2>(_1758._m0[_19529].x)), _19638.x) * 0.2820949852466583251953125) + (float3(_19638.y, float2(as_type<half2>(_1758._m0[_19529].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_19529].w)), _19647.x) * _18909)) + (float3(_19647.y, float2(as_type<half2>(_1758._m0[_19622].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_19622].z)), _19656.x) * _18920)) + (float3(_19656.y, float2(as_type<half2>(_1758._m0[_19626].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_19626].y)), _19665.x) * _18934)) + (float3(_19665.y, float2(as_type<half2>(_1758._m0[_19626].w))) * _18940);
                    int3 _19781 = min((_18547 + int3(1, 1, 0)), _18973);
                    int _19798 = _18803 + ((_19781.x + (_18979 * (_19781.y + (_18983 * _19781.z)))) * 4);
                    float3 _19819 = (((((float3(_19781) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _19829 = dot(_19819 * rsqrt(fast::max(dot(_19819, _19819), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    float _19835 = _19294 * _19565;
                    int _19861 = _19798 + 3;
                    float _19847 = ((_19835 * _19030) * ((0.25 * (_19829 * _19829)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_19861])[1u])).y > 0.5);
                    int _19891 = _19798 + 1;
                    int _19895 = _19798 + 2;
                    float2 _19907 = float2(as_type<half2>(_1758._m0[_19798].y));
                    float2 _19916 = float2(as_type<half2>(_1758._m0[_19891].x));
                    float2 _19925 = float2(as_type<half2>(_1758._m0[_19891].w));
                    float2 _19934 = float2(as_type<half2>(_1758._m0[_19895].z));
                    float3 _20022 = (((((((float3(float2(as_type<half2>(_1758._m0[_19798].x)), _19907.x) * 0.2820949852466583251953125) + (float3(_19907.y, float2(as_type<half2>(_1758._m0[_19798].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_19798].w)), _19916.x) * _18909)) + (float3(_19916.y, float2(as_type<half2>(_1758._m0[_19891].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_19891].z)), _19925.x) * _18920)) + (float3(_19925.y, float2(as_type<half2>(_1758._m0[_19895].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_19895].y)), _19934.x) * _18934)) + (float3(_19934.y, float2(as_type<half2>(_1758._m0[_19895].w))) * _18940);
                    int3 _20050 = min((_18547 + int3(0, 0, 1)), _18973);
                    int _20067 = _18803 + ((_20050.x + (_18979 * (_20050.y + (_18983 * _20050.z)))) * 4);
                    float3 _20088 = (((((float3(_20050) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _20098 = dot(_20088 * rsqrt(fast::max(dot(_20088, _20088), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    float _20106 = _18551.z;
                    int _20130 = _20067 + 3;
                    float _20116 = ((_19028 * _20106) * ((0.25 * (_20098 * _20098)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20130])[1u])).y > 0.5);
                    int _20160 = _20067 + 1;
                    int _20164 = _20067 + 2;
                    float2 _20176 = float2(as_type<half2>(_1758._m0[_20067].y));
                    float2 _20185 = float2(as_type<half2>(_1758._m0[_20160].x));
                    float2 _20194 = float2(as_type<half2>(_1758._m0[_20160].w));
                    float2 _20203 = float2(as_type<half2>(_1758._m0[_20164].z));
                    float3 _20291 = (((((((float3(float2(as_type<half2>(_1758._m0[_20067].x)), _20176.x) * 0.2820949852466583251953125) + (float3(_20176.y, float2(as_type<half2>(_1758._m0[_20067].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_20067].w)), _20185.x) * _18909)) + (float3(_20185.y, float2(as_type<half2>(_1758._m0[_20160].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_20160].z)), _20194.x) * _18920)) + (float3(_20194.y, float2(as_type<half2>(_1758._m0[_20164].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_20164].y)), _20203.x) * _18934)) + (float3(_20203.y, float2(as_type<half2>(_1758._m0[_20164].w))) * _18940);
                    float4 _18618 = (((float4((_19215 + (float3(float2(as_type<half2>(_1758._m0[_19054].x)), float2(as_type<half2>(_1758._m0[_19054].y)).x) * _18954)) * _19040, _19040) + float4((_19484 + (float3(float2(as_type<half2>(_1758._m0[_19323].x)), float2(as_type<half2>(_1758._m0[_19323].y)).x) * _18954)) * _19309, _19309)) + float4((_19753 + (float3(float2(as_type<half2>(_1758._m0[_19592].x)), float2(as_type<half2>(_1758._m0[_19592].y)).x) * _18954)) * _19578, _19578)) + float4((_20022 + (float3(float2(as_type<half2>(_1758._m0[_19861].x)), float2(as_type<half2>(_1758._m0[_19861].y)).x) * _18954)) * _19847, _19847)) + float4((_20291 + (float3(float2(as_type<half2>(_1758._m0[_20130].x)), float2(as_type<half2>(_1758._m0[_20130].y)).x) * _18954)) * _20116, _20116);
                    int3 _20319 = min((_18547 + int3(1, 0, 1)), _18973);
                    int _20336 = _18803 + ((_20319.x + (_18979 * (_20319.y + (_18983 * _20319.z)))) * 4);
                    float3 _20357 = (((((float3(_20319) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _20367 = dot(_20357 * rsqrt(fast::max(dot(_20357, _20357), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    int _20399 = _20336 + 3;
                    float _20385 = ((_19297 * _20106) * ((0.25 * (_20367 * _20367)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20399])[1u])).y > 0.5);
                    int _20429 = _20336 + 1;
                    int _20433 = _20336 + 2;
                    float2 _20445 = float2(as_type<half2>(_1758._m0[_20336].y));
                    float2 _20454 = float2(as_type<half2>(_1758._m0[_20429].x));
                    float2 _20463 = float2(as_type<half2>(_1758._m0[_20429].w));
                    float2 _20472 = float2(as_type<half2>(_1758._m0[_20433].z));
                    float3 _20560 = (((((((float3(float2(as_type<half2>(_1758._m0[_20336].x)), _20445.x) * 0.2820949852466583251953125) + (float3(_20445.y, float2(as_type<half2>(_1758._m0[_20336].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_20336].w)), _20454.x) * _18909)) + (float3(_20454.y, float2(as_type<half2>(_1758._m0[_20429].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_20429].z)), _20463.x) * _18920)) + (float3(_20463.y, float2(as_type<half2>(_1758._m0[_20433].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_20433].y)), _20472.x) * _18934)) + (float3(_20472.y, float2(as_type<half2>(_1758._m0[_20433].w))) * _18940);
                    int3 _20588 = min((_18547 + int3(0, 1, 1)), _18973);
                    int _20605 = _18803 + ((_20588.x + (_18979 * (_20588.y + (_18983 * _20588.z)))) * 4);
                    float3 _20626 = (((((float3(_20588) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _20636 = dot(_20626 * rsqrt(fast::max(dot(_20626, _20626), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    int _20668 = _20605 + 3;
                    float _20654 = ((_19566 * _20106) * ((0.25 * (_20636 * _20636)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20668])[1u])).y > 0.5);
                    int _20698 = _20605 + 1;
                    int _20702 = _20605 + 2;
                    float2 _20714 = float2(as_type<half2>(_1758._m0[_20605].y));
                    float2 _20723 = float2(as_type<half2>(_1758._m0[_20698].x));
                    float2 _20732 = float2(as_type<half2>(_1758._m0[_20698].w));
                    float2 _20741 = float2(as_type<half2>(_1758._m0[_20702].z));
                    float3 _20829 = (((((((float3(float2(as_type<half2>(_1758._m0[_20605].x)), _20714.x) * 0.2820949852466583251953125) + (float3(_20714.y, float2(as_type<half2>(_1758._m0[_20605].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_20605].w)), _20723.x) * _18909)) + (float3(_20723.y, float2(as_type<half2>(_1758._m0[_20698].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_20698].z)), _20732.x) * _18920)) + (float3(_20732.y, float2(as_type<half2>(_1758._m0[_20702].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_20702].y)), _20741.x) * _18934)) + (float3(_20741.y, float2(as_type<half2>(_1758._m0[_20702].w))) * _18940);
                    int3 _20857 = min((_18547 + int3(1)), _18973);
                    int _20874 = _18803 + ((_20857.x + (_18979 * (_20857.y + (_18983 * _20857.z)))) * 4);
                    float3 _20895 = (((((float3(_20857) + float3(0.5)) / _18499) * _18488) * 2.0) - _18488) - _18726;
                    float _20905 = dot(_20895 * rsqrt(fast::max(dot(_20895, _20895), 1.0000000133514319600180897396058e-10)), _18826) + 1.0;
                    int _20937 = _20874 + 3;
                    float _20923 = ((_19835 * _20106) * ((0.25 * (_20905 * _20905)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_20937])[1u])).y > 0.5);
                    int _20967 = _20874 + 1;
                    int _20971 = _20874 + 2;
                    float2 _20983 = float2(as_type<half2>(_1758._m0[_20874].y));
                    float2 _20992 = float2(as_type<half2>(_1758._m0[_20967].x));
                    float2 _21001 = float2(as_type<half2>(_1758._m0[_20967].w));
                    float2 _21010 = float2(as_type<half2>(_1758._m0[_20971].z));
                    float3 _21098 = (((((((float3(float2(as_type<half2>(_1758._m0[_20874].x)), _20983.x) * 0.2820949852466583251953125) + (float3(_20983.y, float2(as_type<half2>(_1758._m0[_20874].z))) * _18906)) + (float3(float2(as_type<half2>(_1758._m0[_20874].w)), _20992.x) * _18909)) + (float3(_20992.y, float2(as_type<half2>(_1758._m0[_20967].y))) * _18912)) + (float3(float2(as_type<half2>(_1758._m0[_20967].z)), _21001.x) * _18920)) + (float3(_21001.y, float2(as_type<half2>(_1758._m0[_20971].x))) * _18926)) + (float3(float2(as_type<half2>(_1758._m0[_20971].y)), _21010.x) * _18934)) + (float3(_21010.y, float2(as_type<half2>(_1758._m0[_20971].w))) * _18940);
                    float4 _18657 = ((_18618 + float4((_20560 + (float3(float2(as_type<half2>(_1758._m0[_20399].x)), float2(as_type<half2>(_1758._m0[_20399].y)).x) * _18954)) * _20385, _20385)) + float4((_20829 + (float3(float2(as_type<half2>(_1758._m0[_20668].x)), float2(as_type<half2>(_1758._m0[_20668].y)).x) * _18954)) * _20654, _20654)) + float4((_21098 + (float3(float2(as_type<half2>(_1758._m0[_20937].x)), float2(as_type<half2>(_1758._m0[_20937].y)).x) * _18954)) * _20923, _20923);
                    float _18661 = _18657.w;
                    float3 _42962;
                    if (_18661 > 9.9999997473787516355514526367188e-06)
                    {
                        _42962 = mix(_41425, (fast::max(_18657.xyz, float3(0.0)) / float3(_18661)) * _18797.z, float3(_41709));
                    }
                    else
                    {
                        _42962 = _41425;
                    }
                    _42961 = _42962;
                }
                _41518 = _41425;
            }
            else
            {
                _41518 = _41417;
            }
            float3 _41539;
            if (_453._m34.x > 0.5)
            {
                int _21146 = int(_453._m34.x);
                float _41430;
                float3 _41496;
                _41496 = float3(0.0);
                _41430 = 0.0;
                float _42966;
                float3 _42967;
                for (int _41429 = 0; _41429 < _21146; _41496 = _42967, _41430 = _42966, _41429++)
                {
                    if (_41430 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _21158 = _41429 * 8;
                    float4 _21273 = as_type<float4>(_1758._m0[_21158]);
                    float4 _21279 = as_type<float4>(_1758._m0[_21158 + 1]);
                    float4 _21285 = as_type<float4>(_1758._m0[_21158 + 2]);
                    float3 _21247 = _21273.xyz;
                    float3 _21254 = _21279.xyz;
                    float3 _21261 = _21285.xyz;
                    float3 _21267 = float3(dot(_21247, in.m_4043) + _21273.w, dot(_21254, in.m_4043) + _21279.w, dot(_21261, in.m_4043) + _21285.w);
                    float4 _21291 = as_type<float4>(_1758._m0[_21158 + 3]);
                    float _21169 = _21291.w;
                    float _41431;
                    do
                    {
                        float3 _21303 = _21291.xyz - abs(_21267);
                        float _21311 = fast::min(_21303.x, fast::min(_21303.y, _21303.z));
                        if (_21311 <= 0.0)
                        {
                            _41431 = 0.0;
                            break;
                        }
                        if (_21169 <= 0.0)
                        {
                            _41431 = 1.0;
                            break;
                        }
                        float _21323 = fast::min(_21311 / _21169, 1.0);
                        _41431 = (_21323 * _21323) * (3.0 - (2.0 * _21323));
                        break;
                    } while(false);
                    if (_41431 <= 0.0)
                    {
                        _42967 = _41496;
                        _42966 = _41430;
                        continue;
                    }
                    float4 _21338 = as_type<float4>(_1758._m0[_21158 + 4]);
                    float4 _21344 = as_type<float4>(_1758._m0[_21158 + 5]);
                    float3 _21367 = float3(dot(_21247, _15054), dot(_21254, _15054), dot(_21261, _15054));
                    float3 _41433;
                    if (_21338.w > 0.5)
                    {
                        float3 _21191 = _21338.xyz;
                        float3 _21397 = -_21191;
                        float3 _21399 = fast::clamp(_21267, _21397, _21191);
                        float3 _21409 = step(float3(9.9999999747524270787835121154785e-07), abs(_21367));
                        float3 _21419 = mix(float3(1000000015047466219876688855040.0), (mix(_21397, _21191, step(float3(0.0), _21367)) - _21399) / mix(float3(9.9999999747524270787835121154785e-07), _21367, _21409), _21409);
                        float3 _21435 = (_21399 + (_21367 * fast::max(fast::min(_21419.x, fast::min(_21419.y, _21419.z)), 0.0))) - _21344.xyz;
                        float3 _41432;
                        if (dot(_21435, _21435) > 9.9999999600419720025001879548654e-13)
                        {
                            _41432 = fast::normalize(_21435);
                        }
                        else
                        {
                            _41432 = _21367;
                        }
                        _41433 = _41432;
                    }
                    else
                    {
                        _41433 = _21367;
                    }
                    int _21452 = int(((device uint*)&_1758._m0[_21158 + 6])[0u]);
                    float2 _21502 = float2((precise::atan2(_41433.x, -_41433.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_41433.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _21549 = (_21502 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _21551 = floor(_21549);
                    float2 _21554 = _21549 - _21551;
                    int _21557 = int(_21551.x);
                    int _21560 = int(_21551.y);
                    int _41434;
                    if (_21557 < 0)
                    {
                        _41434 = _21557 + 256;
                    }
                    else
                    {
                        _41434 = _21557;
                    }
                    int _41435;
                    if (_41434 >= 256)
                    {
                        _41435 = _41434 - 256;
                    }
                    else
                    {
                        _41435 = _41434;
                    }
                    int _21580 = _41435 + 1;
                    int _43232 = (_21580 == 256) ? 0 : _21580;
                    int _21648 = _21452 + (max(_21560, 0) * 256);
                    int _21650 = _21648 + _41435;
                    int _21652 = _21650 >> 1;
                    uint2 _41441;
                    if ((_21650 & 1) == 0)
                    {
                        _41441 = _1758._m0[_21652].xy;
                    }
                    else
                    {
                        _41441 = _1758._m0[_21652].zw;
                    }
                    int _21688 = _21648 + _43232;
                    int _21690 = _21688 >> 1;
                    uint2 _41443;
                    if ((_21688 & 1) == 0)
                    {
                        _41443 = _1758._m0[_21690].xy;
                    }
                    else
                    {
                        _41443 = _1758._m0[_21690].zw;
                    }
                    int _21724 = _21452 + (min((_21560 + 1), 127) * 256);
                    int _21726 = _21724 + _41435;
                    int _21728 = _21726 >> 1;
                    uint2 _41446;
                    if ((_21726 & 1) == 0)
                    {
                        _41446 = _1758._m0[_21728].xy;
                    }
                    else
                    {
                        _41446 = _1758._m0[_21728].zw;
                    }
                    int _21764 = _21724 + _43232;
                    int _21766 = _21764 >> 1;
                    uint2 _41447;
                    if ((_21764 & 1) == 0)
                    {
                        _41447 = _1758._m0[_21766].xy;
                    }
                    else
                    {
                        _41447 = _1758._m0[_21766].zw;
                    }
                    float3 _21626 = float3(_21554.x);
                    int _21829 = _21452 + 32768;
                    float2 _21836 = (_21502 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _21838 = floor(_21836);
                    float2 _21841 = _21836 - _21838;
                    int _21844 = int(_21838.x);
                    int _21847 = int(_21838.y);
                    int _41448;
                    if (_21844 < 0)
                    {
                        _41448 = _21844 + 128;
                    }
                    else
                    {
                        _41448 = _21844;
                    }
                    int _41449;
                    if (_41448 >= 128)
                    {
                        _41449 = _41448 - 128;
                    }
                    else
                    {
                        _41449 = _41448;
                    }
                    int _21867 = _41449 + 1;
                    int _43233 = (_21867 == 128) ? 0 : _21867;
                    int _21935 = _21829 + (max(_21847, 0) * 128);
                    int _21937 = _21935 + _41449;
                    int _21939 = _21937 >> 1;
                    uint2 _41455;
                    if ((_21937 & 1) == 0)
                    {
                        _41455 = _1758._m0[_21939].xy;
                    }
                    else
                    {
                        _41455 = _1758._m0[_21939].zw;
                    }
                    int _21975 = _21935 + _43233;
                    int _21977 = _21975 >> 1;
                    uint2 _41457;
                    if ((_21975 & 1) == 0)
                    {
                        _41457 = _1758._m0[_21977].xy;
                    }
                    else
                    {
                        _41457 = _1758._m0[_21977].zw;
                    }
                    int _22011 = _21829 + (min((_21847 + 1), 63) * 128);
                    int _22013 = _22011 + _41449;
                    int _22015 = _22013 >> 1;
                    uint2 _41460;
                    if ((_22013 & 1) == 0)
                    {
                        _41460 = _1758._m0[_22015].xy;
                    }
                    else
                    {
                        _41460 = _1758._m0[_22015].zw;
                    }
                    int _22051 = _22011 + _43233;
                    int _22053 = _22051 >> 1;
                    uint2 _41461;
                    if ((_22051 & 1) == 0)
                    {
                        _41461 = _1758._m0[_22053].xy;
                    }
                    else
                    {
                        _41461 = _1758._m0[_22053].zw;
                    }
                    float3 _21913 = float3(_21841.x);
                    float3 _21207 = mix(mix(mix(float3(float2(as_type<half2>(_41441.x)), float2(as_type<half2>(_41441.y)).x), float3(float2(as_type<half2>(_41443.x)), float2(as_type<half2>(_41443.y)).x), _21626), mix(float3(float2(as_type<half2>(_41446.x)), float2(as_type<half2>(_41446.y)).x), float3(float2(as_type<half2>(_41447.x)), float2(as_type<half2>(_41447.y)).x), _21626), float3(_21554.y)), mix(mix(float3(float2(as_type<half2>(_41455.x)), float2(as_type<half2>(_41455.y)).x), float3(float2(as_type<half2>(_41457.x)), float2(as_type<half2>(_41457.y)).x), _21913), mix(float3(float2(as_type<half2>(_41460.x)), float2(as_type<half2>(_41460.y)).x), float3(float2(as_type<half2>(_41461.x)), float2(as_type<half2>(_41461.y)).x), _21913), float3(_21841.y)), float3(0.3499999940395355224609375)) * _21344.w;
                    float _21211 = _41431 * (1.0 - _41430);
                    _42967 = _41496 + (_21207 * _21211);
                    _42966 = _41430 + _21211;
                }
                _41539 = _41496 + (_41427 * (1.0 - _41430));
            }
            else
            {
                _41539 = _41427;
            }
            float3 _15066 = (((float3((fast::max((dot(_41388, _6916) * 0.64999997615814208984375) + (_15016 * 0.3499999940395355224609375), 0.0) * _41397) + (fast::max((_15016 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41399)) * _6965) * _40600) * _15013) + ((_41518 * _40614) * _15011);
            float _15070 = fast::max(dot(_6934, _6923), 9.9999997473787516355514526367188e-05);
            float _15076 = fast::clamp(_15016, 0.0, 1.0);
            float _15089 = fast::clamp(dot(_6934, _6928), 0.0, 1.0);
            float _22102 = ((_15089 * _15089) * (-0.999975979328155517578125)) + 1.0;
            float _22126 = sqrt(((_15070 * _15070) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _15107 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6923, _6928), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22102) * _22102) * fast::max((_15076 * _22126) + (_15070 * sqrt(((_15076 * _15076) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15076) * _6965) * _40600) * _15013;
            float3 _41574;
            float3 _41611;
            if (_453._m13.w > 0.5)
            {
                float2 _22171 = fast::clamp(floor(gl_FragCoord.xy * _453._m12.xy), float2(0.0), _453._m13.xy - float2(1.0));
                uint _22199 = uint((((fast::clamp(floor((log2(fast::max(dot(_453._m11.xyz, in.m_4043) + _453._m11.w, 9.9999999747524270787835121154785e-07)) * _453._m12.z) + _453._m12.w), 0.0, _453._m13.z - 1.0) * _453._m13.y) + _22171.y) * _453._m13.x) + _22171.x);
                uint _22201 = _22199 >> uint(2);
                uint _22203 = _22199 & 3u;
                uint _22207 = _4171._m0[_22201][_22203] & 65535u;
                uint _22209 = _4171._m0[_22201][_22203] >> uint(16);
                float3 _41575;
                float3 _41612;
                _41612 = _15066;
                _41575 = _15107;
                for (uint _41571 = _22207; _41571 < (_22207 + _22209); )
                {
                    uint _22215 = _41571 / 3u;
                    uint _22228 = (_4192._m0[_22215 >> uint(2)][_22215 & 3u] >> ((_41571 - (_22215 * 3u)) * 10u)) & 1023u;
                    float3 _22245 = _4036._m0[_22228].xyz - in.m_4043;
                    float _22248 = dot(_22245, _22245);
                    float _22252 = _22248 * _4036._m0[_22228].w;
                    float _22257 = fast::clamp(1.0 - (_22252 * _22252), 0.0, 1.0);
                    float3 _22262 = _22245 * rsqrt(fast::max(_22248, 9.9999999392252902907785028219223e-09));
                    float _22280 = fast::clamp((dot(-_22262, _4078._m0[_22228].xyz) * _4070._m0[_22228].w) + _4078._m0[_22228].w, 0.0, 1.0);
                    float3 _15133 = (_4070._m0[_22228].xyz * ((((_22257 * _22257) * _22280) * _22280) / fast::max(_22248, 9.9999997473787516355514526367188e-05))) * _15013;
                    float _15137 = dot(_6934, _22262);
                    float3 _15168 = fast::normalize(_22262 + _6923);
                    float _15170 = fast::clamp(_15137, 0.0, 1.0);
                    float _15183 = fast::clamp(dot(_6934, _15168), 0.0, 1.0);
                    float _22319 = ((_15183 * _15183) * (-0.999975979328155517578125)) + 1.0;
                    _41612 += (float3((fast::max((dot(_41388, _22262) * 0.64999997615814208984375) + (_15137 * 0.3499999940395355224609375), 0.0) * _41397) + (fast::max((_15137 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41399)) * _15133);
                    _41575 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_6923, _15168), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22319) * _22319) * fast::max((_15170 * _22126) + (_15070 * sqrt(((_15170 * _15170) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15170) * _15133);
                    _41571++;
                    continue;
                }
                _41611 = _41612;
                _41574 = _41575;
            }
            else
            {
                _41611 = _15066;
                _41574 = _15107;
            }
            float2 _41572;
            if (_17787)
            {
                _41572 = _3109.sample(_3111, (((float2(_15070, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _41572 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _15070)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _15215 = (float3(0.02500000037252902984619140625) * _41572.x) + float3(_41572.y);
            float3 _15223 = _41574 + ((_15215 * _41539) * mix(1.0, _15011, 0.699999988079071044921875));
            _42382 = _15223;
            _41745 = (((_41393 * _40537) * _41611) * (float3(1.0) - _15215)) + _15223;
        }
        else
        {
            float3 _40617;
            do
            {
                if ((_4287._m3.x <= 0.0) || (_4287._m3.y <= 0.0))
                {
                    _40617 = _40555;
                    break;
                }
                float3 _22929 = dfdx(in.m_3456);
                float3 _22931 = dfdy(in.m_3456);
                float _22938 = fast::max(length(_22929), length(_22931)) * _4287._m3.y;
                float _22941 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _22938);
                if (_22941 <= 0.0)
                {
                    _40617 = _40555;
                    break;
                }
                float3 _22949 = in.m_3456 * _4287._m3.y;
                float3 _23060 = floor(_22949);
                float3 _23063 = _22949 - _23060;
                float3 _23071 = (_23063 * _23063) * (float3(3.0) - (_23063 * 2.0));
                uint3 _23270 = uint3(int3(_23060));
                uint _23283 = (((_23270.x * 1597334677u) ^ (_23270.y * 3812015801u)) ^ (_23270.z * 2798796415u)) * 1597334677u;
                float _23290 = float((_23283 ^ (_23283 >> uint(16))) & 65535u);
                float _23291 = _23290 * 1.525902189314365386962890625e-05;
                uint3 _23298 = uint3(int3(_23060 + float3(1.0, 0.0, 0.0)));
                uint _23311 = (((_23298.x * 1597334677u) ^ (_23298.y * 3812015801u)) ^ (_23298.z * 2798796415u)) * 1597334677u;
                float _23319 = float((_23311 ^ (_23311 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23326 = uint3(int3(_23060 + float3(0.0, 1.0, 0.0)));
                uint _23339 = (((_23326.x * 1597334677u) ^ (_23326.y * 3812015801u)) ^ (_23326.z * 2798796415u)) * 1597334677u;
                float _23347 = float((_23339 ^ (_23339 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23354 = uint3(int3(_23060 + float3(1.0, 1.0, 0.0)));
                uint _23367 = (((_23354.x * 1597334677u) ^ (_23354.y * 3812015801u)) ^ (_23354.z * 2798796415u)) * 1597334677u;
                float _23375 = float((_23367 ^ (_23367 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23382 = uint3(int3(_23060 + float3(0.0, 0.0, 1.0)));
                uint _23395 = (((_23382.x * 1597334677u) ^ (_23382.y * 3812015801u)) ^ (_23382.z * 2798796415u)) * 1597334677u;
                float _23403 = float((_23395 ^ (_23395 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23410 = uint3(int3(_23060 + float3(1.0, 0.0, 1.0)));
                uint _23423 = (((_23410.x * 1597334677u) ^ (_23410.y * 3812015801u)) ^ (_23410.z * 2798796415u)) * 1597334677u;
                float _23431 = float((_23423 ^ (_23423 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23438 = uint3(int3(_23060 + float3(0.0, 1.0, 1.0)));
                uint _23451 = (((_23438.x * 1597334677u) ^ (_23438.y * 3812015801u)) ^ (_23438.z * 2798796415u)) * 1597334677u;
                float _23459 = float((_23451 ^ (_23451 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23466 = uint3(int3(_23060 + float3(1.0)));
                uint _23479 = (((_23466.x * 1597334677u) ^ (_23466.y * 3812015801u)) ^ (_23466.z * 2798796415u)) * 1597334677u;
                float _23103 = _23319 - _23291;
                float _23106 = _23347 - _23291;
                float _23109 = _23403 - _23291;
                float _23112 = _23291 - _23319;
                float _23116 = (_23112 - _23347) + _23375;
                float _23123 = ((_23291 - _23347) - _23403) + _23459;
                float _23130 = (_23112 - _23403) + _23431;
                float _23146 = (((((((_23290 * (-1.525902189314365386962890625e-05)) + _23319) + _23347) - _23375) + _23403) - _23431) - _23459) + (float((_23479 ^ (_23479 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23150 = _23071.x;
                float _23155 = _23071.y;
                float _23160 = _23071.z;
                float _23166 = _23116 * _23150;
                float _23174 = _23123 * _23155;
                float _23182 = _23130 * _23160;
                float _23193 = (_23146 * _23150) * _23155;
                float _23197 = ((((((_23291 + (_23103 * _23150)) + (_23106 * _23155)) + (_23109 * _23160)) + (_23166 * _23155)) + (_23174 * _23160)) + (_23182 * _23150)) + (_23193 * _23160);
                float _22954 = 1.0 - _23197;
                float3 _22966 = (_22949 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _23520 = floor(_22966);
                float3 _23523 = _22966 - _23520;
                float3 _23531 = (_23523 * _23523) * (float3(3.0) - (_23523 * 2.0));
                uint3 _23730 = uint3(int3(_23520));
                uint _23743 = (((_23730.x * 1597334677u) ^ (_23730.y * 3812015801u)) ^ (_23730.z * 2798796415u)) * 1597334677u;
                float _23750 = float((_23743 ^ (_23743 >> uint(16))) & 65535u);
                float _23751 = _23750 * 1.525902189314365386962890625e-05;
                uint3 _23758 = uint3(int3(_23520 + float3(1.0, 0.0, 0.0)));
                uint _23771 = (((_23758.x * 1597334677u) ^ (_23758.y * 3812015801u)) ^ (_23758.z * 2798796415u)) * 1597334677u;
                float _23779 = float((_23771 ^ (_23771 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23786 = uint3(int3(_23520 + float3(0.0, 1.0, 0.0)));
                uint _23799 = (((_23786.x * 1597334677u) ^ (_23786.y * 3812015801u)) ^ (_23786.z * 2798796415u)) * 1597334677u;
                float _23807 = float((_23799 ^ (_23799 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23814 = uint3(int3(_23520 + float3(1.0, 1.0, 0.0)));
                uint _23827 = (((_23814.x * 1597334677u) ^ (_23814.y * 3812015801u)) ^ (_23814.z * 2798796415u)) * 1597334677u;
                float _23835 = float((_23827 ^ (_23827 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23842 = uint3(int3(_23520 + float3(0.0, 0.0, 1.0)));
                uint _23855 = (((_23842.x * 1597334677u) ^ (_23842.y * 3812015801u)) ^ (_23842.z * 2798796415u)) * 1597334677u;
                float _23863 = float((_23855 ^ (_23855 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23870 = uint3(int3(_23520 + float3(1.0, 0.0, 1.0)));
                uint _23883 = (((_23870.x * 1597334677u) ^ (_23870.y * 3812015801u)) ^ (_23870.z * 2798796415u)) * 1597334677u;
                float _23891 = float((_23883 ^ (_23883 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23898 = uint3(int3(_23520 + float3(0.0, 1.0, 1.0)));
                uint _23911 = (((_23898.x * 1597334677u) ^ (_23898.y * 3812015801u)) ^ (_23898.z * 2798796415u)) * 1597334677u;
                float _23919 = float((_23911 ^ (_23911 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23926 = uint3(int3(_23520 + float3(1.0)));
                uint _23939 = (((_23926.x * 1597334677u) ^ (_23926.y * 3812015801u)) ^ (_23926.z * 2798796415u)) * 1597334677u;
                float _23572 = _23751 - _23779;
                float _23576 = (_23572 - _23807) + _23835;
                float _23583 = ((_23751 - _23807) - _23863) + _23919;
                float _23590 = (_23572 - _23863) + _23891;
                float _23606 = (((((((_23750 * (-1.525902189314365386962890625e-05)) + _23779) + _23807) - _23835) + _23863) - _23891) - _23919) + (float((_23939 ^ (_23939 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23610 = _23531.x;
                float _23615 = _23531.y;
                float _23620 = _23531.z;
                float3 _22983 = ((float4(_23197, ((_23063 * 6.0) * (float3(1.0) - _23063)) * float3(((_23103 + (_23116 * _23155)) + _23182) + ((_23146 * _23155) * _23160), ((_23106 + (_23123 * _23160)) + _23166) + ((_23146 * _23160) * _23150), ((_23109 + (_23130 * _23150)) + _23174) + _23193)).yzw * (((4.0 * _22954) * _22954) * _22954)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_43205, ((_23523 * 6.0) * (float3(1.0) - _23523)) * float3((((_23779 - _23751) + (_23576 * _23615)) + (_23590 * _23620)) + ((_23606 * _23615) * _23620), (((_23807 - _23751) + (_23583 * _23620)) + (_23576 * _23610)) + ((_23606 * _23620) * _23610), (((_23863 - _23751) + (_23590 * _23610)) + (_23583 * _23615)) + ((_23606 * _23610) * _23615))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _22938 * 2.900000095367431640625)))) * ((0.25 * _4287._m3.x) * _22941);
                float3 _22991 = dfdx(in.m_4043);
                float3 _22993 = dfdy(in.m_4043);
                float3 _22996 = cross(_22993, _40555);
                float _23002 = dot(_22991, _22996);
                float _23004 = abs(_23002);
                if (_23004 < 9.9999996826552253889678874634872e-21)
                {
                    _40617 = _40555;
                    break;
                }
                _40617 = fast::normalize((_40555 * _23004) - (((_22996 * dot(_22983, _22929)) + (cross(_40555, _22991) * dot(_22983, _22931))) * sign(_23002)));
                break;
            } while(false);
            float _22529 = fast::max(dot(_40617, _6923), 9.9999997473787516355514526367188e-05);
            float3 _22537 = mix(float3(0.0280000008642673492431640625), _40537, float3(_40616));
            float3 _22543 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4287._m0.w, float3(0.0), float3(1.0));
            bool _22546 = _4287._m0.w > 0.0;
            bool _22552;
            if (_22546)
            {
                _22552 = _4287._m1.x > 0.0;
            }
            else
            {
                _22552 = _22546;
            }
            bool _22559 = _22552 && (isunordered(_4287._m1.w, 0.5) || _4287._m1.w <= 0.5);
            float _40618;
            if (_22552)
            {
                _40618 = _4287._m1.y;
            }
            else
            {
                _40618 = 0.0;
            }
            bool _22569 = _40618 > 0.0;
            float _40619;
            if (_22559 || _22569)
            {
                _40619 = fast::clamp(length(fwidth(_6934)) / fast::max(length(fwidth(in.m_4043)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _40619 = 0.0;
            }
            float _22583 = fast::max(_40619, 2.0);
            spvUnsafeArray<float3, 2> _4541;
            spvUnsafeArray<float3, 2> _4548;
            spvUnsafeArray<float3, 2> _4554;
            spvUnsafeArray<float3, 2> _4561;
            if (_22559)
            {
                float3 _23960 = (_4287._m0.xyz * (_4287._m1.x * 0.5)) * _40619;
                for (int _40620 = 0; _40620 < 2; )
                {
                    float3 _23970 = _23960 * ((_40620 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _23973 = _23970 * 1.35562622547149658203125;
                    _4541[_40620] = cos(_23973);
                    _4548[_40620] = sin(_23973);
                    float3 _23983 = _23970 * 2.8569700717926025390625;
                    _4554[_40620] = cos(_23983);
                    _4561[_40620] = sin(_23983);
                    _40620++;
                    continue;
                }
            }
            float3 _40626;
            if (_22559)
            {
                _40626 = fast::normalize(mix(_40617, _6934, float3(_22543.x)));
            }
            else
            {
                _40626 = _40617;
            }
            float3 _40628;
            if (_22559)
            {
                _40628 = fast::normalize(mix(_40617, _6934, float3(_22543.y * 0.60000002384185791015625)));
            }
            else
            {
                _40628 = _40617;
            }
            float3 _40630;
            if (_22559)
            {
                _40630 = fast::normalize(mix(_40617, _6934, float3(_22543.z * 0.4000000059604644775390625)));
            }
            else
            {
                _40630 = _40617;
            }
            float _22636 = dot(_40628, _6916);
            float3 _22640 = float3(dot(_40626, _6916), _22636, dot(_40630, _6916));
            float3 _40633;
            if (_22559)
            {
                float3 _24005 = fast::clamp(_22640, float3(-1.0), float3(1.0));
                float3 _24012 = sqrt(fast::max(float3(1.0) - (_24005 * _24005), float3(0.0)));
                float3 _40632;
                _40632 = float3(0.0);
                for (int _40631 = 0; _40631 < 2; )
                {
                    _40632 += ((((fast::max(_24005, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24005 * _4541[_40631]) - (_24012 * _4548[_40631]), float3(0.0)) + fast::max((_24005 * _4541[_40631]) + (_24012 * _4548[_40631]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24005 * _4554[_40631]) - (_24012 * _4561[_40631]), float3(0.0)) + fast::max((_24005 * _4554[_40631]) + (_24012 * _4561[_40631]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_40631 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _40631++;
                    continue;
                }
                _40633 = mix(fast::max(_22640, float3(0.0)), _40632, _22543);
            }
            else
            {
                _40633 = float3(fast::max(_22636, 0.0));
            }
            float3 _22657 = (_40633 * _6965) * _40600;
            float3 _40640;
            do
            {
                float _24126 = fast::clamp(dot(_40617, _6916), 0.0, 1.0);
                if (_24126 <= 0.0)
                {
                    _40640 = float3(0.0);
                    break;
                }
                float _24134 = fast::clamp(dot(_40617, _6928), 0.0, 1.0);
                float _24145 = fast::clamp(_40615 * _4287._m2.x, 0.04500000178813934326171875, 1.0);
                float _24148 = _24145 * _24145;
                float _24208 = _24148 * _24148;
                float _24211 = _24134 * _24134;
                float _24215 = (_24211 * (_24208 - 1.0)) + 1.0;
                float _24233 = _22529 * _22529;
                float _24235 = 1.0 - _24208;
                float _24244 = _24126 * _24126;
                float _24156 = (_24208 / ((3.1415927410125732421875 * _24215) * _24215)) * (0.5 / fast::max((_24126 * sqrt((_24233 * _24235) + _24208)) + (_22529 * sqrt((_24244 * _24235) + _24208)), 9.9999997473787516355514526367188e-06));
                float _40639;
                if (_4287._m2.w > 0.5)
                {
                    float _24165 = fast::clamp(_40615 * _4287._m2.y, 0.04500000178813934326171875, 1.0);
                    float _24168 = _24165 * _24165;
                    float _24263 = _24168 * _24168;
                    float _24270 = (_24211 * (_24263 - 1.0)) + 1.0;
                    float _24290 = 1.0 - _24263;
                    _40639 = mix(_24156, (_24263 / ((3.1415927410125732421875 * _24270) * _24270)) * (0.5 / fast::max((_24126 * sqrt((_24233 * _24290) + _24263)) + (_22529 * sqrt((_24244 * _24290) + _24263)), 9.9999997473787516355514526367188e-06)), _4287._m2.z);
                }
                else
                {
                    _40639 = _24156;
                }
                _40640 = (_22537 + ((float3(1.0) - _22537) * powr(1.0 - fast::clamp(dot(_6923, _6928), 0.0, 1.0), 5.0))) * ((_40639 * 3.1415927410125732421875) * _24126);
                break;
            } while(false);
            float3 _22670 = (_40640 * _6965) * _40600;
            bool _22681;
            if (_22569)
            {
                _22681 = dot(_6934, _6916) < 0.100000001490116119384765625;
            }
            else
            {
                _22681 = _22569;
            }
            bool _22687;
            if (_22681)
            {
                _22687 = _453._m4.w > 0.0;
            }
            else
            {
                _22687 = _22681;
            }
            float3 _40940;
            if (_22687)
            {
                float3 _40721;
                if (_6939)
                {
                    float3 _40720;
                    do
                    {
                        int _24339 = int(_453._m21.x);
                        if ((_453._m5.w < 0.5) || (_24339 == 0))
                        {
                            float _24447 = (1200.0 / _22583) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _24454 = (-_24447) * _24447;
                            _40720 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24454 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24454 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24454 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24454 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24454 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24454 * 0.13495276868343353271484375));
                            break;
                        }
                        float _24358 = dot(_453._m20.xyz, in.m_4043) + _453._m20.w;
                        int _40645;
                        _40645 = 0;
                        for (;;)
                        {
                            bool _24364 = _40645 < (_24339 - 1);
                            bool _24372;
                            if (_24364)
                            {
                                _24372 = _24358 > _453._m16[_40645];
                            }
                            else
                            {
                                _24372 = _24364;
                            }
                            if (_24372)
                            {
                                _40645++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_24358 > _453._m16[_40645])
                        {
                            float _24492 = (1200.0 / _22583) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _24499 = (-_24492) * _24492;
                            _40720 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24499 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24499 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24499 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24499 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24499 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24499 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _24544;
                        float3 _24396 = in.m_4043 - (_6934 * fast::max(_453._m18[_40645] * 2.0, 0.0040000001899898052215576171875));
                        float _40664;
                        do
                        {
                            _24544 = _453._m14[_40645];
                            float4 _24550 = _24544 * float4(_24396 + (_6916 * 0.0199999995529651641845703125), 1.0);
                            float _24553 = _24550.x;
                            bool _24554 = _24553 < 0.0;
                            bool _24561;
                            if (!_24554)
                            {
                                _24561 = _24553 > 1.0;
                            }
                            else
                            {
                                _24561 = _24554;
                            }
                            bool _24568;
                            if (!_24561)
                            {
                                _24568 = _24550.y < 0.0;
                            }
                            else
                            {
                                _24568 = _24561;
                            }
                            bool _24575;
                            if (!_24568)
                            {
                                _24575 = _24550.y > 1.0;
                            }
                            else
                            {
                                _24575 = _24568;
                            }
                            if (_24575)
                            {
                                _40664 = 1.0;
                                break;
                            }
                            float _24612;
                            float2 _24588 = float2(float(_40645 & 1), float(_40645 >> 1)) * _453._m23.xy;
                            float _24591 = fast::min(_24550.z, 1.0);
                            float _40647;
                            do
                            {
                                _24612 = _453._m25.z;
                                if (_24612 <= 0.0)
                                {
                                    _40647 = _453._m22.z;
                                    break;
                                }
                                _40647 = fast::max(_453._m25.w * (length(float3(_24544[0].x, _24544[1].x, _24544[2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _24662 = _24588 + (_24550.xy * _453._m23.xy);
                            float2 _24675 = _453._m22.xy * 0.5;
                            float4 _24688 = float4(_24588 + _24675, (_24588 + _453._m23.xy) - _24675);
                            float _40662;
                            do
                            {
                                int _24705 = int(_24612);
                                if (_24705 > 0)
                                {
                                    float2 _24739 = _453._m22.xy * _40647;
                                    float _24741 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _24749 = 1.0 / float(_24705);
                                    float _40660;
                                    float _40661;
                                    float2 _40663;
                                    _40663 = float2(cos(_24741), sin(_24741));
                                    _40661 = 0.0;
                                    _40660 = 0.0;
                                    for (int _40659 = 0; _40659 < _24705; )
                                    {
                                        float _24760 = (float(_40659) + 0.5) * _24749;
                                        float2 _24764 = _40663 * sqrt(_24760);
                                        float _24767 = 1.0 - (0.5 * _24760);
                                        _40663 = float2((_40663.x * (-0.7373688220977783203125)) - (_40663.y * 0.675490319728851318359375), (_40663.x * 0.675490319728851318359375) + (_40663.y * (-0.7373688220977783203125)));
                                        _40661 += _24767;
                                        _40660 += (_24767 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_24662 + (_24764 * _24739), _24688.xy, _24688.zw), _24591).xy, _24591));
                                        _40659++;
                                        continue;
                                    }
                                    _40662 = _40660 / _40661;
                                    break;
                                }
                                float _40658;
                                do
                                {
                                    int _24846 = int(_453._m22.z);
                                    if (_24846 <= 0)
                                    {
                                        _40658 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_24662, _24688.xy, _24688.zw), _24591).xy, _24591);
                                        break;
                                    }
                                    float2 _24869 = (_24662 / _453._m22.xy) + float2(0.5);
                                    float2 _24870 = floor(_24869);
                                    float2 _24875 = _24869 - _24870;
                                    float2 _24878 = _24870 - float2(0.5);
                                    bool _24882 = _24846 == 1;
                                    spvUnsafeArray<float2, 3> _24830;
                                    spvUnsafeArray<float2, 3> _24831;
                                    if (_24882)
                                    {
                                        float2 _24885 = _24875 * 2.0;
                                        _24830[0] = float2(3.0) - _24885;
                                        _24830[1] = float2(1.0) + _24885;
                                        _24831[0] = ((float2(2.0) - _24875) / _24830[0]) - float2(1.0);
                                        _24831[1] = (_24875 / _24830[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _24912 = _24875 * 3.0;
                                        _24830[0] = float2(4.0) - _24912;
                                        _24830[1] = float2(7.0);
                                        _24830[2] = float2(1.0) + _24912;
                                        _24831[0] = ((float2(3.0) - (_24875 * 2.0)) / _24830[0]) - float2(2.0);
                                        _24831[1] = (float2(3.0) + _24875) / _24830[1];
                                        _24831[2] = (_24875 / _24830[2]) + float2(2.0);
                                    }
                                    int _43235 = _24882 ? 2 : 3;
                                    int _40648;
                                    float _40651;
                                    _40651 = 0.0;
                                    _40648 = 0;
                                    float _40657;
                                    for (; _40648 < _43235; _40651 = _40657, _40648++)
                                    {
                                        _40657 = _40651;
                                        for (int _40654 = 0; _40654 < _43235; )
                                        {
                                            _40657 += ((_24830[_40654].x * _24830[_40648].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_24878 + float2(_24831[_40654].x, _24831[_40648].y)), _24688.xy, _24688.zw), _24591).xy, _24591));
                                            _40654++;
                                            continue;
                                        }
                                    }
                                    _40658 = _40651 * (_24882 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _40662 = _40658;
                                break;
                            } while(false);
                            _40664 = _40662;
                            break;
                        } while(false);
                        if (_40664 <= 0.0)
                        {
                            _40720 = float3(0.0);
                            break;
                        }
                        float3 _40666;
                        float3 _40667;
                        _40667 = float3(1.0);
                        _40666 = float3(0.0);
                        float3 _24430;
                        float3 _25050;
                        spvUnsafeArray<float2, 3> _25352;
                        spvUnsafeArray<float2, 3> _25353;
                        for (int _40665 = 0; _40665 < 4; _40667 = _25050, _40666 = _24430, _40665++)
                        {
                            float _25014 = (_4394[_40665] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _25021 = (-_25014) * _25014;
                            _25050 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25021 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25021 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25021 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25021 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25021 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25021 * 0.13495276868343353271484375));
                            float _40697;
                            do
                            {
                                float4 _25072 = _24544 * float4(_24396 + (_6916 * _4394[_40665]), 1.0);
                                float _25075 = _25072.x;
                                bool _25076 = _25075 < 0.0;
                                bool _25083;
                                if (!_25076)
                                {
                                    _25083 = _25075 > 1.0;
                                }
                                else
                                {
                                    _25083 = _25076;
                                }
                                bool _25090;
                                if (!_25083)
                                {
                                    _25090 = _25072.y < 0.0;
                                }
                                else
                                {
                                    _25090 = _25083;
                                }
                                bool _25097;
                                if (!_25090)
                                {
                                    _25097 = _25072.y > 1.0;
                                }
                                else
                                {
                                    _25097 = _25090;
                                }
                                if (_25097)
                                {
                                    _40697 = 1.0;
                                    break;
                                }
                                float _25134;
                                float2 _25110 = float2(float(_40645 & 1), float(_40645 >> 1)) * _453._m23.xy;
                                float _25113 = fast::min(_25072.z, 1.0);
                                float _40680;
                                do
                                {
                                    _25134 = _453._m25.z;
                                    if (_25134 <= 0.0)
                                    {
                                        _40680 = _453._m22.z;
                                        break;
                                    }
                                    _40680 = fast::max(_453._m25.w * (length(float3(_24544[0].x, _24544[1].x, _24544[2].x)) / length(float3(_453._m14[0][0].x, _453._m14[0][1].x, _453._m14[0][2].x))), fast::min(_453._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _25184 = _25110 + (_25072.xy * _453._m23.xy);
                                float2 _25197 = _453._m22.xy * 0.5;
                                float4 _25210 = float4(_25110 + _25197, (_25110 + _453._m23.xy) - _25197);
                                float _40695;
                                do
                                {
                                    int _25227 = int(_25134);
                                    if (_25227 > 0)
                                    {
                                        float2 _25261 = _453._m22.xy * _40680;
                                        float _25263 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _25271 = 1.0 / float(_25227);
                                        float _40693;
                                        float _40694;
                                        float2 _40696;
                                        _40696 = float2(cos(_25263), sin(_25263));
                                        _40694 = 0.0;
                                        _40693 = 0.0;
                                        for (int _40692 = 0; _40692 < _25227; )
                                        {
                                            float _25282 = (float(_40692) + 0.5) * _25271;
                                            float _25289 = 1.0 - (0.5 * _25282);
                                            float2 _25299 = fast::clamp(_25184 + ((_40696 * sqrt(_25282)) * _25261), _25210.xy, _25210.zw);
                                            _40696 = float2((_40696.x * (-0.7373688220977783203125)) - (_40696.y * 0.675490319728851318359375), (_40696.x * 0.675490319728851318359375) + (_40696.y * (-0.7373688220977783203125)));
                                            _40694 += _25289;
                                            _40693 += (_25289 * spvDepthCast(_473).sample_compare(_473Smplr, float3(_25299, _25113).xy, _25113));
                                            _40692++;
                                            continue;
                                        }
                                        _40695 = _40693 / _40694;
                                        break;
                                    }
                                    float _40691;
                                    do
                                    {
                                        int _25368 = int(_453._m22.z);
                                        if (_25368 <= 0)
                                        {
                                            _40691 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_25184, _25210.xy, _25210.zw), _25113).xy, _25113);
                                            break;
                                        }
                                        float2 _25391 = (_25184 / _453._m22.xy) + float2(0.5);
                                        float2 _25392 = floor(_25391);
                                        float2 _25397 = _25391 - _25392;
                                        float2 _25400 = _25392 - float2(0.5);
                                        bool _25404 = _25368 == 1;
                                        if (_25404)
                                        {
                                            float2 _25407 = _25397 * 2.0;
                                            _25352[0] = float2(3.0) - _25407;
                                            _25352[1] = float2(1.0) + _25407;
                                            _25353[0] = ((float2(2.0) - _25397) / _25352[0]) - float2(1.0);
                                            _25353[1] = (_25397 / _25352[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25434 = _25397 * 3.0;
                                            _25352[0] = float2(4.0) - _25434;
                                            _25352[1] = float2(7.0);
                                            _25352[2] = float2(1.0) + _25434;
                                            _25353[0] = ((float2(3.0) - (_25397 * 2.0)) / _25352[0]) - float2(2.0);
                                            _25353[1] = (float2(3.0) + _25397) / _25352[1];
                                            _25353[2] = (_25397 / _25352[2]) + float2(2.0);
                                        }
                                        int _43237 = _25404 ? 2 : 3;
                                        int _40681;
                                        float _40684;
                                        _40684 = 0.0;
                                        _40681 = 0;
                                        float _40690;
                                        for (; _40681 < _43237; _40684 = _40690, _40681++)
                                        {
                                            _40690 = _40684;
                                            for (int _40687 = 0; _40687 < _43237; )
                                            {
                                                _40690 += ((_25352[_40687].x * _25352[_40681].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_25400 + float2(_25353[_40687].x, _25353[_40681].y)), _25210.xy, _25210.zw), _25113).xy, _25113));
                                                _40687++;
                                                continue;
                                            }
                                        }
                                        _40691 = _40684 * (_25404 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _40695 = _40691;
                                    break;
                                } while(false);
                                _40697 = _40695;
                                break;
                            } while(false);
                            _24430 = _40666 + ((_40667 - _25050) * _40697);
                        }
                        _40720 = _40666;
                        break;
                    } while(false);
                    _40721 = _40720;
                }
                else
                {
                    float _25536 = (1200.0 / _22583) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                    float _25543 = (-_25536) * _25536;
                    _40721 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25543 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25543 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25543 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25543 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25543 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25543 * 0.13495276868343353271484375));
                }
                float _22704 = dot(_6934, _6916);
                _40940 = _22657 + ((_40721 * _6965) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _22704) * fast::clamp(0.300000011920928955078125 - _22704, 0.0, 1.0)) * _40618) * 2.0));
            }
            else
            {
                _40940 = _22657;
            }
            float3 _40939;
            float3 _40974;
            if (_453._m13.w > 0.5)
            {
                float2 _25608 = fast::clamp(floor(gl_FragCoord.xy * _453._m12.xy), float2(0.0), _453._m13.xy - float2(1.0));
                uint _25636 = uint((((fast::clamp(floor((log2(fast::max(dot(_453._m11.xyz, in.m_4043) + _453._m11.w, 9.9999999747524270787835121154785e-07)) * _453._m12.z) + _453._m12.w), 0.0, _453._m13.z - 1.0) * _453._m13.y) + _25608.y) * _453._m13.x) + _25608.x);
                uint _25638 = _25636 >> uint(2);
                uint _25640 = _25636 & 3u;
                uint _25644 = _4171._m0[_25638][_25640] & 65535u;
                uint _25646 = _4171._m0[_25638][_25640] >> uint(16);
                float3 _40941;
                float3 _41005;
                _41005 = _22670;
                _40941 = _40940;
                float3 _22790;
                spvUnsafeArray<float2, 3> _26203;
                spvUnsafeArray<float2, 3> _26204;
                spvUnsafeArray<float2, 3> _26559;
                spvUnsafeArray<float2, 3> _26560;
                spvUnsafeArray<float2, 3> _27656;
                spvUnsafeArray<float2, 3> _27657;
                spvUnsafeArray<float2, 3> _28012;
                spvUnsafeArray<float2, 3> _28013;
                spvUnsafeArray<float2, 3> _28705;
                spvUnsafeArray<float2, 3> _28706;
                spvUnsafeArray<float2, 3> _29061;
                spvUnsafeArray<float2, 3> _29062;
                float3 _42903;
                for (uint _40753 = _25644; _40753 < (_25644 + _25646); _41005 = _22790, _40941 = _42903, _40753++)
                {
                    uint _25652 = _40753 / 3u;
                    uint _25665 = (_4192._m0[_25652 >> uint(2)][_25652 & 3u] >> ((_40753 - (_25652 * 3u)) * 10u)) & 1023u;
                    float3 _25682 = _4036._m0[_25665].xyz - in.m_4043;
                    float _25685 = dot(_25682, _25682);
                    float _25689 = _25685 * _4036._m0[_25665].w;
                    float _25694 = fast::clamp(1.0 - (_25689 * _25689), 0.0, 1.0);
                    float3 _25699 = _25682 * rsqrt(fast::max(_25685, 9.9999999392252902907785028219223e-09));
                    float _25717 = fast::clamp((dot(-_25699, _4078._m0[_25665].xyz) * _4070._m0[_25665].w) + _4078._m0[_25665].w, 0.0, 1.0);
                    float3 _25730 = _4070._m0[_25665].xyz * ((((_25694 * _25694) * _25717) * _25717) / fast::max(_25685, 9.9999997473787516355514526367188e-05));
                    float _41069;
                    if (_6939)
                    {
                        float _41068;
                        do
                        {
                            uint _25768 = uint(_453._m21.z);
                            if (_25665 < _25768)
                            {
                                float _25790 = _453._m26[_25665].z * fast::max((_453._m15[_25665] * float4(in.m_4043, 1.0)).w, 0.0);
                                float4 _25814 = _453._m15[_25665] * float4((in.m_4043 + (_6934 * (_25790 * _453._m25.x))) + (_25699 * (_25790 * _453._m25.y)), 1.0);
                                float _25816 = _25814.w;
                                if (_25816 <= 0.0)
                                {
                                    _41068 = 1.0;
                                    break;
                                }
                                float3 _25825 = _25814.xyz / float3(_25816);
                                float _25827 = _25825.x;
                                bool _25828 = _25827 < 0.0;
                                bool _25835;
                                if (!_25828)
                                {
                                    _25835 = _25827 > 1.0;
                                }
                                else
                                {
                                    _25835 = _25828;
                                }
                                bool _25842;
                                if (!_25835)
                                {
                                    _25842 = _25825.y < 0.0;
                                }
                                else
                                {
                                    _25842 = _25835;
                                }
                                bool _25849;
                                if (!_25842)
                                {
                                    _25849 = _25825.y > 1.0;
                                }
                                else
                                {
                                    _25849 = _25842;
                                }
                                bool _25856;
                                if (!_25849)
                                {
                                    _25856 = _25825.z > 1.0;
                                }
                                else
                                {
                                    _25856 = _25849;
                                }
                                if (_25856)
                                {
                                    _41068 = 1.0;
                                    break;
                                }
                                float _25862 = _25825.z;
                                float2 _26035 = _453._m26[_25665].xy + (_25825.xy * _453._m23.zw);
                                float2 _26048 = _453._m22.xy * 0.5;
                                float4 _26061 = float4(_453._m26[_25665].xy + _26048, (_453._m26[_25665].xy + _453._m23.zw) - _26048);
                                float _41066;
                                do
                                {
                                    int _26078 = int(_453._m25.z);
                                    if (_26078 > 0)
                                    {
                                        float2 _26112 = _453._m22.xy * _453._m25.w;
                                        float _26114 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26122 = 1.0 / float(_26078);
                                        float _41064;
                                        float _41065;
                                        float2 _41067;
                                        _41067 = float2(cos(_26114), sin(_26114));
                                        _41065 = 0.0;
                                        _41064 = 0.0;
                                        for (int _41063 = 0; _41063 < _26078; )
                                        {
                                            float _26133 = (float(_41063) + 0.5) * _26122;
                                            float2 _26137 = _41067 * sqrt(_26133);
                                            float _26140 = 1.0 - (0.5 * _26133);
                                            _41067 = float2((_41067.x * (-0.7373688220977783203125)) - (_41067.y * 0.675490319728851318359375), (_41067.x * 0.675490319728851318359375) + (_41067.y * (-0.7373688220977783203125)));
                                            _41065 += _26140;
                                            _41064 += (_26140 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_26035 + (_26137 * _26112), _26061.xy, _26061.zw), _25862).xy, _25862));
                                            _41063++;
                                            continue;
                                        }
                                        _41066 = _41064 / _41065;
                                        break;
                                    }
                                    float _41062;
                                    do
                                    {
                                        int _26219 = int(_453._m22.z);
                                        if (_26219 <= 0)
                                        {
                                            float2 _26229 = fast::clamp(_26035, _26061.xy, _26061.zw);
                                            _41062 = spvDepthCast(_473).sample_compare(_473Smplr, float3(_26229, _25862).xy, _25862);
                                            break;
                                        }
                                        float2 _26242 = (_26035 / _453._m22.xy) + float2(0.5);
                                        float2 _26243 = floor(_26242);
                                        float2 _26248 = _26242 - _26243;
                                        float2 _26251 = _26243 - float2(0.5);
                                        bool _26255 = _26219 == 1;
                                        if (_26255)
                                        {
                                            float2 _26258 = _26248 * 2.0;
                                            _26203[0] = float2(3.0) - _26258;
                                            _26203[1] = float2(1.0) + _26258;
                                            _26204[0] = ((float2(2.0) - _26248) / _26203[0]) - float2(1.0);
                                            _26204[1] = (_26248 / _26203[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26285 = _26248 * 3.0;
                                            _26203[0] = float2(4.0) - _26285;
                                            _26203[1] = float2(7.0);
                                            _26203[2] = float2(1.0) + _26285;
                                            _26204[0] = ((float2(3.0) - (_26248 * 2.0)) / _26203[0]) - float2(2.0);
                                            _26204[1] = (float2(3.0) + _26248) / _26203[1];
                                            _26204[2] = (_26248 / _26203[2]) + float2(2.0);
                                        }
                                        int _43239 = _26255 ? 2 : 3;
                                        int _41052;
                                        float _41055;
                                        _41055 = 0.0;
                                        _41052 = 0;
                                        float _41061;
                                        for (; _41052 < _43239; _41055 = _41061, _41052++)
                                        {
                                            _41061 = _41055;
                                            for (int _41058 = 0; _41058 < _43239; )
                                            {
                                                _41061 += ((_26203[_41058].x * _26203[_41052].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_26251 + float2(_26204[_41058].x, _26204[_41052].y)), _26061.xy, _26061.zw), _25862).xy, _25862));
                                                _41058++;
                                                continue;
                                            }
                                        }
                                        _41062 = _41055 * (_26255 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41066 = _41062;
                                    break;
                                } while(false);
                                _41068 = _41066;
                                break;
                            }
                            uint _25874 = _25665 - _25768;
                            if (_25874 >= uint(_453._m21.w))
                            {
                                _41068 = 1.0;
                                break;
                            }
                            float _25895 = _453._m27[_25874].w * length(in.m_4043 - _453._m27[_25874].xyz);
                            float3 _25913 = ((in.m_4043 + (_6934 * (_25895 * _453._m25.x))) + (_25699 * (_25895 * _453._m25.y))) - _453._m27[_25874].xyz;
                            float3 _25915 = abs(_25913);
                            float _25917 = _25915.x;
                            float _25919 = _25915.y;
                            bool _25920 = _25917 >= _25919;
                            bool _25928;
                            if (_25920)
                            {
                                _25928 = _25917 >= _25915.z;
                            }
                            else
                            {
                                _25928 = _25920;
                            }
                            float _41032;
                            int _41034;
                            if (_25928)
                            {
                                _41034 = (_25913.x > 0.0) ? 0 : 1;
                                _41032 = _25917;
                            }
                            else
                            {
                                float _25940 = _25915.z;
                                bool _25941 = _25919 >= _25940;
                                int _41035;
                                if (_25941)
                                {
                                    _41035 = (_25913.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _41035 = (_25913.z > 0.0) ? 4 : 5;
                                }
                                _41034 = _41035;
                                _41032 = _25941 ? _25919 : _25940;
                            }
                            if (_41032 <= 0.0)
                            {
                                _41068 = 1.0;
                                break;
                            }
                            float2 _25978 = float2(dot(_25913, _1435[_41034]), dot(_25913, _1444[_41034])) / float2(_41032 * _453._m24.z);
                            float _25985 = _453._m28[_25874].z + (_453._m28[_25874].w / _41032);
                            if (_25985 > 1.0)
                            {
                                _41068 = 1.0;
                                break;
                            }
                            float2 _26003 = _453._m28[_25874].xy + (float2(float(spvSMod(_41034, 3)), float(_41034 / 3)) * _453._m24.xy);
                            float2 _26391 = _26003 + (float2(0.5 + (0.5 * _25978.x), 0.5 - (0.5 * _25978.y)) * _453._m24.xy);
                            float2 _26404 = _453._m22.xy * 0.5;
                            float4 _26417 = float4(_26003 + _26404, (_26003 + _453._m24.xy) - _26404);
                            float _41050;
                            do
                            {
                                int _26434 = int(_453._m25.z);
                                if (_26434 > 0)
                                {
                                    float2 _26468 = _453._m22.xy * _453._m25.w;
                                    float _26470 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26478 = 1.0 / float(_26434);
                                    float _41048;
                                    float _41049;
                                    float2 _41051;
                                    _41051 = float2(cos(_26470), sin(_26470));
                                    _41049 = 0.0;
                                    _41048 = 0.0;
                                    for (int _41047 = 0; _41047 < _26434; )
                                    {
                                        float _26489 = (float(_41047) + 0.5) * _26478;
                                        float2 _26493 = _41051 * sqrt(_26489);
                                        float _26496 = 1.0 - (0.5 * _26489);
                                        _41051 = float2((_41051.x * (-0.7373688220977783203125)) - (_41051.y * 0.675490319728851318359375), (_41051.x * 0.675490319728851318359375) + (_41051.y * (-0.7373688220977783203125)));
                                        _41049 += _26496;
                                        _41048 += (_26496 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_26391 + (_26493 * _26468), _26417.xy, _26417.zw), _25985).xy, _25985));
                                        _41047++;
                                        continue;
                                    }
                                    _41050 = _41048 / _41049;
                                    break;
                                }
                                float _41046;
                                do
                                {
                                    int _26575 = int(_453._m22.z);
                                    if (_26575 <= 0)
                                    {
                                        _41046 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_26391, _26417.xy, _26417.zw), _25985).xy, _25985);
                                        break;
                                    }
                                    float2 _26598 = (_26391 / _453._m22.xy) + float2(0.5);
                                    float2 _26599 = floor(_26598);
                                    float2 _26604 = _26598 - _26599;
                                    float2 _26607 = _26599 - float2(0.5);
                                    bool _26611 = _26575 == 1;
                                    if (_26611)
                                    {
                                        float2 _26614 = _26604 * 2.0;
                                        _26559[0] = float2(3.0) - _26614;
                                        _26559[1] = float2(1.0) + _26614;
                                        _26560[0] = ((float2(2.0) - _26604) / _26559[0]) - float2(1.0);
                                        _26560[1] = (_26604 / _26559[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _26641 = _26604 * 3.0;
                                        _26559[0] = float2(4.0) - _26641;
                                        _26559[1] = float2(7.0);
                                        _26559[2] = float2(1.0) + _26641;
                                        _26560[0] = ((float2(3.0) - (_26604 * 2.0)) / _26559[0]) - float2(2.0);
                                        _26560[1] = (float2(3.0) + _26604) / _26559[1];
                                        _26560[2] = (_26604 / _26559[2]) + float2(2.0);
                                    }
                                    int _43242 = _26611 ? 2 : 3;
                                    int _41036;
                                    float _41039;
                                    _41039 = 0.0;
                                    _41036 = 0;
                                    float _41045;
                                    for (; _41036 < _43242; _41039 = _41045, _41036++)
                                    {
                                        _41045 = _41039;
                                        for (int _41042 = 0; _41042 < _43242; )
                                        {
                                            _41045 += ((_26559[_41042].x * _26559[_41036].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_26607 + float2(_26560[_41042].x, _26560[_41036].y)), _26417.xy, _26417.zw), _25985).xy, _25985));
                                            _41042++;
                                            continue;
                                        }
                                    }
                                    _41046 = _41039 * (_26611 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41050 = _41046;
                                break;
                            } while(false);
                            _41068 = _41050;
                            break;
                        } while(false);
                        _41069 = _41068;
                    }
                    else
                    {
                        _41069 = 1.0;
                    }
                    float _22754 = dot(_40628, _25699);
                    float3 _22758 = float3(dot(_40626, _25699), _22754, dot(_40630, _25699));
                    float3 _41072;
                    if (_22559)
                    {
                        float3 _26745 = fast::clamp(_22758, float3(-1.0), float3(1.0));
                        float3 _26752 = sqrt(fast::max(float3(1.0) - (_26745 * _26745), float3(0.0)));
                        float3 _41071;
                        _41071 = float3(0.0);
                        for (int _41070 = 0; _41070 < 2; )
                        {
                            _41071 += ((((fast::max(_26745, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_26745 * _4541[_41070]) - (_26752 * _4548[_41070]), float3(0.0)) + fast::max((_26745 * _4541[_41070]) + (_26752 * _4548[_41070]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_26745 * _4554[_41070]) - (_26752 * _4561[_41070]), float3(0.0)) + fast::max((_26745 * _4554[_41070]) + (_26752 * _4561[_41070]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41070 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _41070++;
                            continue;
                        }
                        _41072 = mix(fast::max(_22758, float3(0.0)), _41071, _22543);
                    }
                    else
                    {
                        _41072 = float3(fast::max(_22754, 0.0));
                    }
                    float3 _22777 = _40941 + ((_41072 * _25730) * _41069);
                    float3 _41120;
                    do
                    {
                        float3 _26862 = fast::normalize(_25699 + _6923);
                        float _26866 = fast::clamp(dot(_40617, _25699), 0.0, 1.0);
                        if (_26866 <= 0.0)
                        {
                            _41120 = float3(0.0);
                            break;
                        }
                        float _26874 = fast::clamp(dot(_40617, _26862), 0.0, 1.0);
                        float _26885 = fast::clamp(_40615 * _4287._m2.x, 0.04500000178813934326171875, 1.0);
                        float _26888 = _26885 * _26885;
                        float _26948 = _26888 * _26888;
                        float _26951 = _26874 * _26874;
                        float _26955 = (_26951 * (_26948 - 1.0)) + 1.0;
                        float _26973 = _22529 * _22529;
                        float _26975 = 1.0 - _26948;
                        float _26984 = _26866 * _26866;
                        float _26896 = (_26948 / ((3.1415927410125732421875 * _26955) * _26955)) * (0.5 / fast::max((_26866 * sqrt((_26973 * _26975) + _26948)) + (_22529 * sqrt((_26984 * _26975) + _26948)), 9.9999997473787516355514526367188e-06));
                        float _41119;
                        if (_4287._m2.w > 0.5)
                        {
                            float _26905 = fast::clamp(_40615 * _4287._m2.y, 0.04500000178813934326171875, 1.0);
                            float _26908 = _26905 * _26905;
                            float _27003 = _26908 * _26908;
                            float _27010 = (_26951 * (_27003 - 1.0)) + 1.0;
                            float _27030 = 1.0 - _27003;
                            _41119 = mix(_26896, (_27003 / ((3.1415927410125732421875 * _27010) * _27010)) * (0.5 / fast::max((_26866 * sqrt((_26973 * _27030) + _27003)) + (_22529 * sqrt((_26984 * _27030) + _27003)), 9.9999997473787516355514526367188e-06)), _4287._m2.z);
                        }
                        else
                        {
                            _41119 = _26896;
                        }
                        _41120 = (_22537 + ((float3(1.0) - _22537) * powr(1.0 - fast::clamp(dot(_6923, _26862), 0.0, 1.0), 5.0))) * ((_41119 * 3.1415927410125732421875) * _26866);
                        break;
                    } while(false);
                    _22790 = _41005 + ((_41120 * _25730) * _41069);
                    bool _22799;
                    if (_22569)
                    {
                        _22799 = dot(_6934, _25699) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _22799 = _22569;
                    }
                    if (_22799)
                    {
                        float3 _41264;
                        if (_6939)
                        {
                            float3 _41263;
                            do
                            {
                                if (_25665 >= uint(_453._m21.z + _453._m21.w))
                                {
                                    float _27147 = (1200.0 / _22583) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                                    float _27154 = (-_27147) * _27147;
                                    _41263 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27154 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27154 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27154 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27154 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27154 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27154 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _27221;
                                bool _27224;
                                float3 _27092 = in.m_4043 - (_6934 * 0.0040000001899898052215576171875);
                                float3 _27096 = _27092 + (_25699 * 0.0199999995529651641845703125);
                                float _41182;
                                do
                                {
                                    _27221 = uint(_453._m21.z);
                                    _27224 = _25665 < _27221;
                                    if (_27224)
                                    {
                                        float _27243 = _453._m26[_25665].z * fast::max((_453._m15[_25665] * float4(_27096, 1.0)).w, 0.0);
                                        float4 _27267 = _453._m15[_25665] * float4((_27096 + (_6934 * (_27243 * _453._m25.x))) + (_25699 * (_27243 * _453._m25.y)), 1.0);
                                        float _27269 = _27267.w;
                                        if (_27269 <= 0.0)
                                        {
                                            _41182 = 1.0;
                                            break;
                                        }
                                        float3 _27278 = _27267.xyz / float3(_27269);
                                        float _27280 = _27278.x;
                                        bool _27281 = _27280 < 0.0;
                                        bool _27288;
                                        if (!_27281)
                                        {
                                            _27288 = _27280 > 1.0;
                                        }
                                        else
                                        {
                                            _27288 = _27281;
                                        }
                                        bool _27295;
                                        if (!_27288)
                                        {
                                            _27295 = _27278.y < 0.0;
                                        }
                                        else
                                        {
                                            _27295 = _27288;
                                        }
                                        bool _27302;
                                        if (!_27295)
                                        {
                                            _27302 = _27278.y > 1.0;
                                        }
                                        else
                                        {
                                            _27302 = _27295;
                                        }
                                        bool _27309;
                                        if (!_27302)
                                        {
                                            _27309 = _27278.z > 1.0;
                                        }
                                        else
                                        {
                                            _27309 = _27302;
                                        }
                                        if (_27309)
                                        {
                                            _41182 = 1.0;
                                            break;
                                        }
                                        float _27315 = _27278.z;
                                        float2 _27488 = _453._m26[_25665].xy + (_27278.xy * _453._m23.zw);
                                        float2 _27501 = _453._m22.xy * 0.5;
                                        float4 _27514 = float4(_453._m26[_25665].xy + _27501, (_453._m26[_25665].xy + _453._m23.zw) - _27501);
                                        float _41180;
                                        do
                                        {
                                            int _27531 = int(_453._m25.z);
                                            if (_27531 > 0)
                                            {
                                                float2 _27565 = _453._m22.xy * _453._m25.w;
                                                float _27567 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _27575 = 1.0 / float(_27531);
                                                float _41178;
                                                float _41179;
                                                float2 _41181;
                                                _41181 = float2(cos(_27567), sin(_27567));
                                                _41179 = 0.0;
                                                _41178 = 0.0;
                                                for (int _41177 = 0; _41177 < _27531; )
                                                {
                                                    float _27586 = (float(_41177) + 0.5) * _27575;
                                                    float2 _27590 = _41181 * sqrt(_27586);
                                                    float _27593 = 1.0 - (0.5 * _27586);
                                                    _41181 = float2((_41181.x * (-0.7373688220977783203125)) - (_41181.y * 0.675490319728851318359375), (_41181.x * 0.675490319728851318359375) + (_41181.y * (-0.7373688220977783203125)));
                                                    _41179 += _27593;
                                                    _41178 += (_27593 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27488 + (_27590 * _27565), _27514.xy, _27514.zw), _27315).xy, _27315));
                                                    _41177++;
                                                    continue;
                                                }
                                                _41180 = _41178 / _41179;
                                                break;
                                            }
                                            float _41176;
                                            do
                                            {
                                                int _27672 = int(_453._m22.z);
                                                if (_27672 <= 0)
                                                {
                                                    _41176 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27488, _27514.xy, _27514.zw), _27315).xy, _27315);
                                                    break;
                                                }
                                                float2 _27695 = (_27488 / _453._m22.xy) + float2(0.5);
                                                float2 _27696 = floor(_27695);
                                                float2 _27701 = _27695 - _27696;
                                                float2 _27704 = _27696 - float2(0.5);
                                                bool _27708 = _27672 == 1;
                                                if (_27708)
                                                {
                                                    float2 _27711 = _27701 * 2.0;
                                                    _27656[0] = float2(3.0) - _27711;
                                                    _27656[1] = float2(1.0) + _27711;
                                                    _27657[0] = ((float2(2.0) - _27701) / _27656[0]) - float2(1.0);
                                                    _27657[1] = (_27701 / _27656[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _27738 = _27701 * 3.0;
                                                    _27656[0] = float2(4.0) - _27738;
                                                    _27656[1] = float2(7.0);
                                                    _27656[2] = float2(1.0) + _27738;
                                                    _27657[0] = ((float2(3.0) - (_27701 * 2.0)) / _27656[0]) - float2(2.0);
                                                    _27657[1] = (float2(3.0) + _27701) / _27656[1];
                                                    _27657[2] = (_27701 / _27656[2]) + float2(2.0);
                                                }
                                                int _43244 = _27708 ? 2 : 3;
                                                int _41166;
                                                float _41169;
                                                _41169 = 0.0;
                                                _41166 = 0;
                                                float _41175;
                                                for (; _41166 < _43244; _41169 = _41175, _41166++)
                                                {
                                                    _41175 = _41169;
                                                    for (int _41172 = 0; _41172 < _43244; )
                                                    {
                                                        _41175 += ((_27656[_41172].x * _27656[_41166].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_27704 + float2(_27657[_41172].x, _27657[_41166].y)), _27514.xy, _27514.zw), _27315).xy, _27315));
                                                        _41172++;
                                                        continue;
                                                    }
                                                }
                                                _41176 = _41169 * (_27708 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41180 = _41176;
                                            break;
                                        } while(false);
                                        _41182 = _41180;
                                        break;
                                    }
                                    uint _27327 = _25665 - _27221;
                                    if (_27327 >= uint(_453._m21.w))
                                    {
                                        _41182 = 1.0;
                                        break;
                                    }
                                    float _27348 = _453._m27[_27327].w * length(_27096 - _453._m27[_27327].xyz);
                                    float3 _27366 = ((_27096 + (_6934 * (_27348 * _453._m25.x))) + (_25699 * (_27348 * _453._m25.y))) - _453._m27[_27327].xyz;
                                    float3 _27368 = abs(_27366);
                                    float _27370 = _27368.x;
                                    float _27372 = _27368.y;
                                    bool _27373 = _27370 >= _27372;
                                    bool _27381;
                                    if (_27373)
                                    {
                                        _27381 = _27370 >= _27368.z;
                                    }
                                    else
                                    {
                                        _27381 = _27373;
                                    }
                                    float _41146;
                                    int _41148;
                                    if (_27381)
                                    {
                                        _41148 = (_27366.x > 0.0) ? 0 : 1;
                                        _41146 = _27370;
                                    }
                                    else
                                    {
                                        float _27393 = _27368.z;
                                        bool _27394 = _27372 >= _27393;
                                        int _41149;
                                        if (_27394)
                                        {
                                            _41149 = (_27366.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _41149 = (_27366.z > 0.0) ? 4 : 5;
                                        }
                                        _41148 = _41149;
                                        _41146 = _27394 ? _27372 : _27393;
                                    }
                                    if (_41146 <= 0.0)
                                    {
                                        _41182 = 1.0;
                                        break;
                                    }
                                    float2 _27431 = float2(dot(_27366, _1435[_41148]), dot(_27366, _1444[_41148])) / float2(_41146 * _453._m24.z);
                                    float _27438 = _453._m28[_27327].z + (_453._m28[_27327].w / _41146);
                                    if (_27438 > 1.0)
                                    {
                                        _41182 = 1.0;
                                        break;
                                    }
                                    float2 _27456 = _453._m28[_27327].xy + (float2(float(spvSMod(_41148, 3)), float(_41148 / 3)) * _453._m24.xy);
                                    float2 _27844 = _27456 + (float2(0.5 + (0.5 * _27431.x), 0.5 - (0.5 * _27431.y)) * _453._m24.xy);
                                    float2 _27857 = _453._m22.xy * 0.5;
                                    float4 _27870 = float4(_27456 + _27857, (_27456 + _453._m24.xy) - _27857);
                                    float _41164;
                                    do
                                    {
                                        int _27887 = int(_453._m25.z);
                                        if (_27887 > 0)
                                        {
                                            float2 _27921 = _453._m22.xy * _453._m25.w;
                                            float _27923 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _27931 = 1.0 / float(_27887);
                                            float _41162;
                                            float _41163;
                                            float2 _41165;
                                            _41165 = float2(cos(_27923), sin(_27923));
                                            _41163 = 0.0;
                                            _41162 = 0.0;
                                            for (int _41161 = 0; _41161 < _27887; )
                                            {
                                                float _27942 = (float(_41161) + 0.5) * _27931;
                                                float2 _27946 = _41165 * sqrt(_27942);
                                                float _27949 = 1.0 - (0.5 * _27942);
                                                _41165 = float2((_41165.x * (-0.7373688220977783203125)) - (_41165.y * 0.675490319728851318359375), (_41165.x * 0.675490319728851318359375) + (_41165.y * (-0.7373688220977783203125)));
                                                _41163 += _27949;
                                                _41162 += (_27949 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27844 + (_27946 * _27921), _27870.xy, _27870.zw), _27438).xy, _27438));
                                                _41161++;
                                                continue;
                                            }
                                            _41164 = _41162 / _41163;
                                            break;
                                        }
                                        float _41160;
                                        do
                                        {
                                            int _28028 = int(_453._m22.z);
                                            if (_28028 <= 0)
                                            {
                                                _41160 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_27844, _27870.xy, _27870.zw), _27438).xy, _27438);
                                                break;
                                            }
                                            float2 _28051 = (_27844 / _453._m22.xy) + float2(0.5);
                                            float2 _28052 = floor(_28051);
                                            float2 _28057 = _28051 - _28052;
                                            float2 _28060 = _28052 - float2(0.5);
                                            bool _28064 = _28028 == 1;
                                            if (_28064)
                                            {
                                                float2 _28067 = _28057 * 2.0;
                                                _28012[0] = float2(3.0) - _28067;
                                                _28012[1] = float2(1.0) + _28067;
                                                _28013[0] = ((float2(2.0) - _28057) / _28012[0]) - float2(1.0);
                                                _28013[1] = (_28057 / _28012[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _28094 = _28057 * 3.0;
                                                _28012[0] = float2(4.0) - _28094;
                                                _28012[1] = float2(7.0);
                                                _28012[2] = float2(1.0) + _28094;
                                                _28013[0] = ((float2(3.0) - (_28057 * 2.0)) / _28012[0]) - float2(2.0);
                                                _28013[1] = (float2(3.0) + _28057) / _28012[1];
                                                _28013[2] = (_28057 / _28012[2]) + float2(2.0);
                                            }
                                            int _43247 = _28064 ? 2 : 3;
                                            int _41150;
                                            float _41153;
                                            _41153 = 0.0;
                                            _41150 = 0;
                                            float _41159;
                                            for (; _41150 < _43247; _41153 = _41159, _41150++)
                                            {
                                                _41159 = _41153;
                                                for (int _41156 = 0; _41156 < _43247; )
                                                {
                                                    _41159 += ((_28012[_41156].x * _28012[_41150].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_28060 + float2(_28013[_41156].x, _28013[_41150].y)), _27870.xy, _27870.zw), _27438).xy, _27438));
                                                    _41156++;
                                                    continue;
                                                }
                                            }
                                            _41160 = _41153 * (_28064 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _41164 = _41160;
                                        break;
                                    } while(false);
                                    _41182 = _41164;
                                    break;
                                } while(false);
                                if (_41182 <= 0.0)
                                {
                                    _41263 = float3(0.0);
                                    break;
                                }
                                float3 _41184;
                                float3 _41185;
                                _41185 = float3(1.0);
                                _41184 = float3(0.0);
                                float3 _27130;
                                float3 _28232;
                                for (int _41183 = 0; _41183 < 4; _41185 = _28232, _41184 = _27130, _41183++)
                                {
                                    float _28196 = (_4394[_41183] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                                    float _28203 = (-_28196) * _28196;
                                    _28232 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28203 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28203 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28203 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28203 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28203 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28203 * 0.13495276868343353271484375));
                                    float3 _27123 = _27092 + (_25699 * _4394[_41183]);
                                    float _41222;
                                    do
                                    {
                                        if (_27224)
                                        {
                                            float _28292 = _453._m26[_25665].z * fast::max((_453._m15[_25665] * float4(_27123, 1.0)).w, 0.0);
                                            float4 _28316 = _453._m15[_25665] * float4((_27123 + (_6934 * (_28292 * _453._m25.x))) + (_25699 * (_28292 * _453._m25.y)), 1.0);
                                            float _28318 = _28316.w;
                                            if (_28318 <= 0.0)
                                            {
                                                _41222 = 1.0;
                                                break;
                                            }
                                            float3 _28327 = _28316.xyz / float3(_28318);
                                            float _28329 = _28327.x;
                                            bool _28330 = _28329 < 0.0;
                                            bool _28337;
                                            if (!_28330)
                                            {
                                                _28337 = _28329 > 1.0;
                                            }
                                            else
                                            {
                                                _28337 = _28330;
                                            }
                                            bool _28344;
                                            if (!_28337)
                                            {
                                                _28344 = _28327.y < 0.0;
                                            }
                                            else
                                            {
                                                _28344 = _28337;
                                            }
                                            bool _28351;
                                            if (!_28344)
                                            {
                                                _28351 = _28327.y > 1.0;
                                            }
                                            else
                                            {
                                                _28351 = _28344;
                                            }
                                            bool _28358;
                                            if (!_28351)
                                            {
                                                _28358 = _28327.z > 1.0;
                                            }
                                            else
                                            {
                                                _28358 = _28351;
                                            }
                                            if (_28358)
                                            {
                                                _41222 = 1.0;
                                                break;
                                            }
                                            float _28364 = _28327.z;
                                            float2 _28537 = _453._m26[_25665].xy + (_28327.xy * _453._m23.zw);
                                            float2 _28550 = _453._m22.xy * 0.5;
                                            float4 _28563 = float4(_453._m26[_25665].xy + _28550, (_453._m26[_25665].xy + _453._m23.zw) - _28550);
                                            float _41220;
                                            do
                                            {
                                                int _28580 = int(_453._m25.z);
                                                if (_28580 > 0)
                                                {
                                                    float2 _28614 = _453._m22.xy * _453._m25.w;
                                                    float _28616 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _28624 = 1.0 / float(_28580);
                                                    float _41218;
                                                    float _41219;
                                                    float2 _41221;
                                                    _41221 = float2(cos(_28616), sin(_28616));
                                                    _41219 = 0.0;
                                                    _41218 = 0.0;
                                                    for (int _41217 = 0; _41217 < _28580; )
                                                    {
                                                        float _28635 = (float(_41217) + 0.5) * _28624;
                                                        float2 _28639 = _41221 * sqrt(_28635);
                                                        float _28642 = 1.0 - (0.5 * _28635);
                                                        _41221 = float2((_41221.x * (-0.7373688220977783203125)) - (_41221.y * 0.675490319728851318359375), (_41221.x * 0.675490319728851318359375) + (_41221.y * (-0.7373688220977783203125)));
                                                        _41219 += _28642;
                                                        _41218 += (_28642 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28537 + (_28639 * _28614), _28563.xy, _28563.zw), _28364).xy, _28364));
                                                        _41217++;
                                                        continue;
                                                    }
                                                    _41220 = _41218 / _41219;
                                                    break;
                                                }
                                                float _41216;
                                                do
                                                {
                                                    int _28721 = int(_453._m22.z);
                                                    if (_28721 <= 0)
                                                    {
                                                        _41216 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28537, _28563.xy, _28563.zw), _28364).xy, _28364);
                                                        break;
                                                    }
                                                    float2 _28744 = (_28537 / _453._m22.xy) + float2(0.5);
                                                    float2 _28745 = floor(_28744);
                                                    float2 _28750 = _28744 - _28745;
                                                    float2 _28753 = _28745 - float2(0.5);
                                                    bool _28757 = _28721 == 1;
                                                    if (_28757)
                                                    {
                                                        float2 _28760 = _28750 * 2.0;
                                                        _28705[0] = float2(3.0) - _28760;
                                                        _28705[1] = float2(1.0) + _28760;
                                                        _28706[0] = ((float2(2.0) - _28750) / _28705[0]) - float2(1.0);
                                                        _28706[1] = (_28750 / _28705[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _28787 = _28750 * 3.0;
                                                        _28705[0] = float2(4.0) - _28787;
                                                        _28705[1] = float2(7.0);
                                                        _28705[2] = float2(1.0) + _28787;
                                                        _28706[0] = ((float2(3.0) - (_28750 * 2.0)) / _28705[0]) - float2(2.0);
                                                        _28706[1] = (float2(3.0) + _28750) / _28705[1];
                                                        _28706[2] = (_28750 / _28705[2]) + float2(2.0);
                                                    }
                                                    int _43249 = _28757 ? 2 : 3;
                                                    int _41206;
                                                    float _41209;
                                                    _41209 = 0.0;
                                                    _41206 = 0;
                                                    float _41215;
                                                    for (; _41206 < _43249; _41209 = _41215, _41206++)
                                                    {
                                                        _41215 = _41209;
                                                        for (int _41212 = 0; _41212 < _43249; )
                                                        {
                                                            _41215 += ((_28705[_41212].x * _28705[_41206].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_28753 + float2(_28706[_41212].x, _28706[_41206].y)), _28563.xy, _28563.zw), _28364).xy, _28364));
                                                            _41212++;
                                                            continue;
                                                        }
                                                    }
                                                    _41216 = _41209 * (_28757 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _41220 = _41216;
                                                break;
                                            } while(false);
                                            _41222 = _41220;
                                            break;
                                        }
                                        uint _28376 = _25665 - _27221;
                                        if (_28376 >= uint(_453._m21.w))
                                        {
                                            _41222 = 1.0;
                                            break;
                                        }
                                        float _28397 = _453._m27[_28376].w * length(_27123 - _453._m27[_28376].xyz);
                                        float3 _28415 = ((_27123 + (_6934 * (_28397 * _453._m25.x))) + (_25699 * (_28397 * _453._m25.y))) - _453._m27[_28376].xyz;
                                        float3 _28417 = abs(_28415);
                                        float _28419 = _28417.x;
                                        float _28421 = _28417.y;
                                        bool _28422 = _28419 >= _28421;
                                        bool _28430;
                                        if (_28422)
                                        {
                                            _28430 = _28419 >= _28417.z;
                                        }
                                        else
                                        {
                                            _28430 = _28422;
                                        }
                                        float _41186;
                                        int _41188;
                                        if (_28430)
                                        {
                                            _41188 = (_28415.x > 0.0) ? 0 : 1;
                                            _41186 = _28419;
                                        }
                                        else
                                        {
                                            float _28442 = _28417.z;
                                            bool _28443 = _28421 >= _28442;
                                            int _41189;
                                            if (_28443)
                                            {
                                                _41189 = (_28415.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _41189 = (_28415.z > 0.0) ? 4 : 5;
                                            }
                                            _41188 = _41189;
                                            _41186 = _28443 ? _28421 : _28442;
                                        }
                                        if (_41186 <= 0.0)
                                        {
                                            _41222 = 1.0;
                                            break;
                                        }
                                        float2 _28480 = float2(dot(_28415, _1435[_41188]), dot(_28415, _1444[_41188])) / float2(_41186 * _453._m24.z);
                                        float _28487 = _453._m28[_28376].z + (_453._m28[_28376].w / _41186);
                                        if (_28487 > 1.0)
                                        {
                                            _41222 = 1.0;
                                            break;
                                        }
                                        float2 _28505 = _453._m28[_28376].xy + (float2(float(spvSMod(_41188, 3)), float(_41188 / 3)) * _453._m24.xy);
                                        float2 _28893 = _28505 + (float2(0.5 + (0.5 * _28480.x), 0.5 - (0.5 * _28480.y)) * _453._m24.xy);
                                        float2 _28906 = _453._m22.xy * 0.5;
                                        float4 _28919 = float4(_28505 + _28906, (_28505 + _453._m24.xy) - _28906);
                                        float _41204;
                                        do
                                        {
                                            int _28936 = int(_453._m25.z);
                                            if (_28936 > 0)
                                            {
                                                float2 _28970 = _453._m22.xy * _453._m25.w;
                                                float _28972 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28980 = 1.0 / float(_28936);
                                                float _41202;
                                                float _41203;
                                                float2 _41205;
                                                _41205 = float2(cos(_28972), sin(_28972));
                                                _41203 = 0.0;
                                                _41202 = 0.0;
                                                for (int _41201 = 0; _41201 < _28936; )
                                                {
                                                    float _28991 = (float(_41201) + 0.5) * _28980;
                                                    float2 _28995 = _41205 * sqrt(_28991);
                                                    float _28998 = 1.0 - (0.5 * _28991);
                                                    _41205 = float2((_41205.x * (-0.7373688220977783203125)) - (_41205.y * 0.675490319728851318359375), (_41205.x * 0.675490319728851318359375) + (_41205.y * (-0.7373688220977783203125)));
                                                    _41203 += _28998;
                                                    _41202 += (_28998 * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28893 + (_28995 * _28970), _28919.xy, _28919.zw), _28487).xy, _28487));
                                                    _41201++;
                                                    continue;
                                                }
                                                _41204 = _41202 / _41203;
                                                break;
                                            }
                                            float _41200;
                                            do
                                            {
                                                int _29077 = int(_453._m22.z);
                                                if (_29077 <= 0)
                                                {
                                                    _41200 = spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_28893, _28919.xy, _28919.zw), _28487).xy, _28487);
                                                    break;
                                                }
                                                float2 _29100 = (_28893 / _453._m22.xy) + float2(0.5);
                                                float2 _29101 = floor(_29100);
                                                float2 _29106 = _29100 - _29101;
                                                float2 _29109 = _29101 - float2(0.5);
                                                bool _29113 = _29077 == 1;
                                                if (_29113)
                                                {
                                                    float2 _29116 = _29106 * 2.0;
                                                    _29061[0] = float2(3.0) - _29116;
                                                    _29061[1] = float2(1.0) + _29116;
                                                    _29062[0] = ((float2(2.0) - _29106) / _29061[0]) - float2(1.0);
                                                    _29062[1] = (_29106 / _29061[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29143 = _29106 * 3.0;
                                                    _29061[0] = float2(4.0) - _29143;
                                                    _29061[1] = float2(7.0);
                                                    _29061[2] = float2(1.0) + _29143;
                                                    _29062[0] = ((float2(3.0) - (_29106 * 2.0)) / _29061[0]) - float2(2.0);
                                                    _29062[1] = (float2(3.0) + _29106) / _29061[1];
                                                    _29062[2] = (_29106 / _29061[2]) + float2(2.0);
                                                }
                                                int _43252 = _29113 ? 2 : 3;
                                                int _41190;
                                                float _41193;
                                                _41193 = 0.0;
                                                _41190 = 0;
                                                float _41199;
                                                for (; _41190 < _43252; _41193 = _41199, _41190++)
                                                {
                                                    _41199 = _41193;
                                                    for (int _41196 = 0; _41196 < _43252; )
                                                    {
                                                        _41199 += ((_29061[_41196].x * _29061[_41190].y) * spvDepthCast(_473).sample_compare(_473Smplr, float3(fast::clamp(_453._m22.xy * (_29109 + float2(_29062[_41196].x, _29062[_41190].y)), _28919.xy, _28919.zw), _28487).xy, _28487));
                                                        _41196++;
                                                        continue;
                                                    }
                                                }
                                                _41200 = _41193 * (_29113 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41204 = _41200;
                                            break;
                                        } while(false);
                                        _41222 = _41204;
                                        break;
                                    } while(false);
                                    _27130 = _41184 + ((_41185 - _28232) * _41222);
                                }
                                _41263 = _41184;
                                break;
                            } while(false);
                            _41264 = _41263;
                        }
                        else
                        {
                            float _29245 = (1200.0 / _22583) / (0.60000002384185791015625 + (6.0 * _4287._m1.y));
                            float _29252 = (-_29245) * _29245;
                            _41264 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29252 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29252 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29252 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29252 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29252 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29252 * 0.13495276868343353271484375));
                        }
                        float _22817 = dot(_6934, _25699);
                        _42903 = _22777 + ((_41264 * _25730) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _22817) * fast::clamp(0.300000011920928955078125 - _22817, 0.0, 1.0)) * _40618) * 2.0));
                    }
                    else
                    {
                        _42903 = _22777;
                    }
                }
                _40974 = _41005;
                _40939 = _40941;
            }
            else
            {
                _40974 = _22670;
                _40939 = _40940;
            }
            float _22844 = fast::clamp(_40615 * mix(_4287._m2.x, _4287._m2.y, _4287._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _22848 = reflect(-_6923, _40617);
            bool _29306 = _453._m29.x > 0.5;
            float3 _40804;
            float3 _40814;
            if (_29306)
            {
                float _29400 = (_453._m29.z * _40617.x) - (_453._m29.w * _40617.z);
                float _29413 = (_453._m29.w * _40617.x) + (_453._m29.z * _40617.z);
                float _29431 = 1.09254801273345947265625 * _29400;
                spvUnsafeArray<float, 9> _36872 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40617.y, 0.48860299587249755859375 * _29413, 0.48860299587249755859375 * _29400, _29431 * _40617.y, (1.09254801273345947265625 * _40617.y) * _29413, 0.3153919875621795654296875 * (((3.0 * _29413) * _29413) - 1.0), _29431 * _29413, 0.546274006366729736328125 * ((_29400 * _29400) - (_40617.y * _40617.y)) });
                spvUnsafeArray<float, 9> _29345 = _36872;
                float3 _40789;
                _40789 = float3(0.0);
                for (int _40788 = 0; _40788 < 9; )
                {
                    _40789 += (_3008.read(uint2((int2(496, 256) + int2(_40788, 0))), 0).xyz * _29345[_40788]);
                    _40788++;
                    continue;
                }
                float _29526 = _22848.x;
                float _29531 = _22848.z;
                float2 _29563 = float2((precise::atan2((_453._m29.z * _29526) - (_453._m29.w * _29531), -((_453._m29.w * _29526) + (_453._m29.z * _29531))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_22848.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _29495 = _22844 * 5.0;
                int _29498 = min(int(_29495), 4);
                float2 _29584 = (_29563 * float2(_3065[_29498].zw)) - float2(0.5);
                float2 _29586 = floor(_29584);
                float2 _29589 = _29584 - _29586;
                int _29592 = int(_29586.x);
                int _29595 = int(_29586.y);
                int _40790;
                if (_29592 < 0)
                {
                    _40790 = _29592 + _3065[_29498].z;
                }
                else
                {
                    _40790 = _29592;
                }
                int _40791;
                if (_40790 >= _3065[_29498].z)
                {
                    _40791 = _40790 - _3065[_29498].z;
                }
                else
                {
                    _40791 = _40790;
                }
                int _29615 = _40791 + 1;
                int _43253 = (_29615 == _3065[_29498].z) ? 0 : _29615;
                int _29630 = min((_29595 + 1), (_3065[_29498].w - 1));
                int _29632 = max(_29595, 0);
                float3 _29685 = float3(_29589.x);
                int _29505 = _29498 + 1;
                float2 _29717 = (_29563 * float2(_3065[_29505].zw)) - float2(0.5);
                float2 _29719 = floor(_29717);
                float2 _29722 = _29717 - _29719;
                int _29725 = int(_29719.x);
                int _29728 = int(_29719.y);
                int _40797;
                if (_29725 < 0)
                {
                    _40797 = _29725 + _3065[_29505].z;
                }
                else
                {
                    _40797 = _29725;
                }
                int _40798;
                if (_40797 >= _3065[_29505].z)
                {
                    _40798 = _40797 - _3065[_29505].z;
                }
                else
                {
                    _40798 = _40797;
                }
                int _29748 = _40798 + 1;
                int _43254 = (_29748 == _3065[_29505].z) ? 0 : _29748;
                int _29763 = min((_29728 + 1), (_3065[_29505].w - 1));
                int _29765 = max(_29728, 0);
                float3 _29818 = float3(_29722.x);
                float3 _29520 = mix(mix(mix(_3008.read(uint2((_3065[_29498].xy + int2(_40791, _29632))), 0).xyz, _3008.read(uint2((_3065[_29498].xy + int2(_43253, _29632))), 0).xyz, _29685), mix(_3008.read(uint2((_3065[_29498].xy + int2(_40791, _29630))), 0).xyz, _3008.read(uint2((_3065[_29498].xy + int2(_43253, _29630))), 0).xyz, _29685), float3(_29589.y)), mix(mix(_3008.read(uint2((_3065[_29505].xy + int2(_40798, _29765))), 0).xyz, _3008.read(uint2((_3065[_29505].xy + int2(_43254, _29765))), 0).xyz, _29818), mix(_3008.read(uint2((_3065[_29505].xy + int2(_40798, _29763))), 0).xyz, _3008.read(uint2((_3065[_29505].xy + int2(_43254, _29763))), 0).xyz, _29818), float3(_29722.y)), float3(_29495 - float(_29498))) * _453._m29.y;
                _40814 = _29520;
                _40804 = fast::max(_40789, float3(0.0)) * _453._m29.y;
            }
            else
            {
                float3 _29846 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40617.y * 0.5) + 0.5)) * _453._m8.w;
                _40814 = mix(mix(_453._m9.xyz, _453._m8.xyz, float3((_22848.y * 0.5) + 0.5)) * _453._m8.w, _29846, float3(_22844));
                _40804 = _29846;
            }
            float3 _40905;
            if (_453._m34.y > 0.5)
            {
                int _29983 = int(_453._m34.y);
                int _29986 = int(_453._m34.x);
                float3 _40812;
                _40812 = _40804;
                float3 _42896;
                for (int _40811 = 0; _40811 < _29983; _40812 = _42896, _40811++)
                {
                    int _29998 = 8 * (_29986 + _40811);
                    float4 _30207 = as_type<float4>(_1758._m0[_29998 + 3]);
                    float4 _30251 = as_type<float4>(_1758._m0[_29998]);
                    float4 _30257 = as_type<float4>(_1758._m0[_29998 + 1]);
                    float4 _30263 = as_type<float4>(_1758._m0[_29998 + 2]);
                    float3 _30225 = _30251.xyz;
                    float _30229 = _30251.w;
                    float3 _30232 = _30257.xyz;
                    float _30236 = _30257.w;
                    float3 _30239 = _30263.xyz;
                    float _30243 = _30263.w;
                    float3 _30245 = float3(dot(_30225, in.m_4043) + _30229, dot(_30232, in.m_4043) + _30236, dot(_30239, in.m_4043) + _30243);
                    float3 _30007 = _30207.xyz;
                    float _30009 = _30207.w;
                    float _41027;
                    do
                    {
                        float3 _30275 = _30007 - abs(_30245);
                        float _30283 = fast::min(_30275.x, fast::min(_30275.y, _30275.z));
                        if (_30283 <= 0.0)
                        {
                            _41027 = 0.0;
                            break;
                        }
                        if (_30009 <= 0.0)
                        {
                            _41027 = 1.0;
                            break;
                        }
                        float _30295 = fast::min(_30283 / _30009, 1.0);
                        _41027 = (_30295 * _30295) * (3.0 - (2.0 * _30295));
                        break;
                    } while(false);
                    if (_41027 <= 0.0)
                    {
                        _42896 = _40812;
                        continue;
                    }
                    float3 _30018 = as_type<float4>(_1758._m0[_29998 + 4]).xyz;
                    float4 _30316 = as_type<float4>(_1758._m0[_29998 + 5]);
                    int _30322 = int(((device uint*)&_1758._m0[_29998 + 6])[0u]);
                    float _30332 = dot(_30225, _40617);
                    float _30338 = dot(_30232, _40617);
                    float _30344 = dot(_30239, _40617);
                    float3 _30345 = float3(_30332, _30338, _30344);
                    float3 _30038 = (in.m_4043 + (_40617 * _30316.x)) + (_6923 * _30316.y);
                    float3 _30057 = fast::clamp((((float3(dot(_30225, _30038) + _30229, dot(_30232, _30038) + _30236, dot(_30239, _30038) + _30243) + _30007) / fast::max(_30007 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _30018) - float3(0.5), float3(0.0), _30018 - float3(1.0));
                    int3 _30059 = int3(_30018);
                    int3 _30066 = min(int3(_30057), max((_30059 - int3(2)), int3(0)));
                    float3 _30070 = _30057 - float3(_30066);
                    float _30425 = 0.48860299587249755859375 * _30338;
                    float _30428 = 0.48860299587249755859375 * _30344;
                    float _30431 = 0.48860299587249755859375 * _30332;
                    float _30436 = 1.09254801273345947265625 * _30332;
                    float _30439 = _30436 * _30338;
                    float _30445 = (1.09254801273345947265625 * _30338) * _30344;
                    float _30453 = 0.3153919875621795654296875 * (((3.0 * _30344) * _30344) - 1.0);
                    float _30459 = _30436 * _30344;
                    float _30473 = 0.546274006366729736328125 * ((_30332 * _30332) - (_30338 * _30338));
                    int3 _30492 = _30059 - int3(1);
                    int3 _30493 = min(_30066, _30492);
                    int _30498 = _30059.x;
                    int _30502 = _30059.y;
                    int _30510 = _30322 + ((_30493.x + (_30498 * (_30493.y + (_30502 * _30493.z)))) * 4);
                    float3 _30513 = float3(1.0) - _30070;
                    float3 _30531 = (((((float3(_30493) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _30541 = dot(_30531 * rsqrt(fast::max(dot(_30531, _30531), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    float _30544 = _30513.x;
                    float _30546 = _30513.y;
                    float _30547 = _30544 * _30546;
                    float _30549 = _30513.z;
                    int _30573 = _30510 + 3;
                    float _30559 = ((_30547 * _30549) * ((0.25 * (_30541 * _30541)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_30573])[1u])).y > 0.5);
                    int _30603 = _30510 + 1;
                    int _30607 = _30510 + 2;
                    float2 _30619 = float2(as_type<half2>(_1758._m0[_30510].y));
                    float2 _30628 = float2(as_type<half2>(_1758._m0[_30603].x));
                    float2 _30637 = float2(as_type<half2>(_1758._m0[_30603].w));
                    float2 _30646 = float2(as_type<half2>(_1758._m0[_30607].z));
                    float3 _30734 = (((((((float3(float2(as_type<half2>(_1758._m0[_30510].x)), _30619.x) * 0.2820949852466583251953125) + (float3(_30619.y, float2(as_type<half2>(_1758._m0[_30510].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_30510].w)), _30628.x) * _30428)) + (float3(_30628.y, float2(as_type<half2>(_1758._m0[_30603].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_30603].z)), _30637.x) * _30439)) + (float3(_30637.y, float2(as_type<half2>(_1758._m0[_30607].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_30607].y)), _30646.x) * _30453)) + (float3(_30646.y, float2(as_type<half2>(_1758._m0[_30607].w))) * _30459);
                    int3 _30762 = min((_30066 + int3(1, 0, 0)), _30492);
                    int _30779 = _30322 + ((_30762.x + (_30498 * (_30762.y + (_30502 * _30762.z)))) * 4);
                    float3 _30800 = (((((float3(_30762) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _30810 = dot(_30800 * rsqrt(fast::max(dot(_30800, _30800), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    float _30816 = _30070.x * _30546;
                    int _30842 = _30779 + 3;
                    float _30828 = ((_30816 * _30549) * ((0.25 * (_30810 * _30810)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_30842])[1u])).y > 0.5);
                    int _30872 = _30779 + 1;
                    int _30876 = _30779 + 2;
                    float2 _30888 = float2(as_type<half2>(_1758._m0[_30779].y));
                    float2 _30897 = float2(as_type<half2>(_1758._m0[_30872].x));
                    float2 _30906 = float2(as_type<half2>(_1758._m0[_30872].w));
                    float2 _30915 = float2(as_type<half2>(_1758._m0[_30876].z));
                    float3 _31003 = (((((((float3(float2(as_type<half2>(_1758._m0[_30779].x)), _30888.x) * 0.2820949852466583251953125) + (float3(_30888.y, float2(as_type<half2>(_1758._m0[_30779].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_30779].w)), _30897.x) * _30428)) + (float3(_30897.y, float2(as_type<half2>(_1758._m0[_30872].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_30872].z)), _30906.x) * _30439)) + (float3(_30906.y, float2(as_type<half2>(_1758._m0[_30876].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_30876].y)), _30915.x) * _30453)) + (float3(_30915.y, float2(as_type<half2>(_1758._m0[_30876].w))) * _30459);
                    int3 _31031 = min((_30066 + int3(0, 1, 0)), _30492);
                    int _31048 = _30322 + ((_31031.x + (_30498 * (_31031.y + (_30502 * _31031.z)))) * 4);
                    float3 _31069 = (((((float3(_31031) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _31079 = dot(_31069 * rsqrt(fast::max(dot(_31069, _31069), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    float _31085 = _30544 * _30070.y;
                    int _31111 = _31048 + 3;
                    float _31097 = ((_31085 * _30549) * ((0.25 * (_31079 * _31079)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31111])[1u])).y > 0.5);
                    int _31141 = _31048 + 1;
                    int _31145 = _31048 + 2;
                    float2 _31157 = float2(as_type<half2>(_1758._m0[_31048].y));
                    float2 _31166 = float2(as_type<half2>(_1758._m0[_31141].x));
                    float2 _31175 = float2(as_type<half2>(_1758._m0[_31141].w));
                    float2 _31184 = float2(as_type<half2>(_1758._m0[_31145].z));
                    float3 _31272 = (((((((float3(float2(as_type<half2>(_1758._m0[_31048].x)), _31157.x) * 0.2820949852466583251953125) + (float3(_31157.y, float2(as_type<half2>(_1758._m0[_31048].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_31048].w)), _31166.x) * _30428)) + (float3(_31166.y, float2(as_type<half2>(_1758._m0[_31141].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_31141].z)), _31175.x) * _30439)) + (float3(_31175.y, float2(as_type<half2>(_1758._m0[_31145].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_31145].y)), _31184.x) * _30453)) + (float3(_31184.y, float2(as_type<half2>(_1758._m0[_31145].w))) * _30459);
                    int3 _31300 = min((_30066 + int3(1, 1, 0)), _30492);
                    int _31317 = _30322 + ((_31300.x + (_30498 * (_31300.y + (_30502 * _31300.z)))) * 4);
                    float3 _31338 = (((((float3(_31300) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _31348 = dot(_31338 * rsqrt(fast::max(dot(_31338, _31338), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    float _31354 = _30070.x * _30070.y;
                    int _31380 = _31317 + 3;
                    float _31366 = ((_31354 * _30549) * ((0.25 * (_31348 * _31348)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31380])[1u])).y > 0.5);
                    int _31410 = _31317 + 1;
                    int _31414 = _31317 + 2;
                    float2 _31426 = float2(as_type<half2>(_1758._m0[_31317].y));
                    float2 _31435 = float2(as_type<half2>(_1758._m0[_31410].x));
                    float2 _31444 = float2(as_type<half2>(_1758._m0[_31410].w));
                    float2 _31453 = float2(as_type<half2>(_1758._m0[_31414].z));
                    float3 _31541 = (((((((float3(float2(as_type<half2>(_1758._m0[_31317].x)), _31426.x) * 0.2820949852466583251953125) + (float3(_31426.y, float2(as_type<half2>(_1758._m0[_31317].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_31317].w)), _31435.x) * _30428)) + (float3(_31435.y, float2(as_type<half2>(_1758._m0[_31410].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_31410].z)), _31444.x) * _30439)) + (float3(_31444.y, float2(as_type<half2>(_1758._m0[_31414].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_31414].y)), _31453.x) * _30453)) + (float3(_31453.y, float2(as_type<half2>(_1758._m0[_31414].w))) * _30459);
                    int3 _31569 = min((_30066 + int3(0, 0, 1)), _30492);
                    int _31586 = _30322 + ((_31569.x + (_30498 * (_31569.y + (_30502 * _31569.z)))) * 4);
                    float3 _31607 = (((((float3(_31569) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _31617 = dot(_31607 * rsqrt(fast::max(dot(_31607, _31607), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    int _31649 = _31586 + 3;
                    float _31635 = ((_30547 * _30070.z) * ((0.25 * (_31617 * _31617)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31649])[1u])).y > 0.5);
                    int _31679 = _31586 + 1;
                    int _31683 = _31586 + 2;
                    float2 _31695 = float2(as_type<half2>(_1758._m0[_31586].y));
                    float2 _31704 = float2(as_type<half2>(_1758._m0[_31679].x));
                    float2 _31713 = float2(as_type<half2>(_1758._m0[_31679].w));
                    float2 _31722 = float2(as_type<half2>(_1758._m0[_31683].z));
                    float3 _31810 = (((((((float3(float2(as_type<half2>(_1758._m0[_31586].x)), _31695.x) * 0.2820949852466583251953125) + (float3(_31695.y, float2(as_type<half2>(_1758._m0[_31586].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_31586].w)), _31704.x) * _30428)) + (float3(_31704.y, float2(as_type<half2>(_1758._m0[_31679].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_31679].z)), _31713.x) * _30439)) + (float3(_31713.y, float2(as_type<half2>(_1758._m0[_31683].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_31683].y)), _31722.x) * _30453)) + (float3(_31722.y, float2(as_type<half2>(_1758._m0[_31683].w))) * _30459);
                    float4 _30137 = (((float4((_30734 + (float3(float2(as_type<half2>(_1758._m0[_30573].x)), float2(as_type<half2>(_1758._m0[_30573].y)).x) * _30473)) * _30559, _30559) + float4((_31003 + (float3(float2(as_type<half2>(_1758._m0[_30842].x)), float2(as_type<half2>(_1758._m0[_30842].y)).x) * _30473)) * _30828, _30828)) + float4((_31272 + (float3(float2(as_type<half2>(_1758._m0[_31111].x)), float2(as_type<half2>(_1758._m0[_31111].y)).x) * _30473)) * _31097, _31097)) + float4((_31541 + (float3(float2(as_type<half2>(_1758._m0[_31380].x)), float2(as_type<half2>(_1758._m0[_31380].y)).x) * _30473)) * _31366, _31366)) + float4((_31810 + (float3(float2(as_type<half2>(_1758._m0[_31649].x)), float2(as_type<half2>(_1758._m0[_31649].y)).x) * _30473)) * _31635, _31635);
                    int3 _31838 = min((_30066 + int3(1, 0, 1)), _30492);
                    int _31855 = _30322 + ((_31838.x + (_30498 * (_31838.y + (_30502 * _31838.z)))) * 4);
                    float3 _31876 = (((((float3(_31838) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _31886 = dot(_31876 * rsqrt(fast::max(dot(_31876, _31876), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    int _31918 = _31855 + 3;
                    float _31904 = ((_30816 * _30070.z) * ((0.25 * (_31886 * _31886)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_31918])[1u])).y > 0.5);
                    int _31948 = _31855 + 1;
                    int _31952 = _31855 + 2;
                    float2 _31964 = float2(as_type<half2>(_1758._m0[_31855].y));
                    float2 _31973 = float2(as_type<half2>(_1758._m0[_31948].x));
                    float2 _31982 = float2(as_type<half2>(_1758._m0[_31948].w));
                    float2 _31991 = float2(as_type<half2>(_1758._m0[_31952].z));
                    float3 _32079 = (((((((float3(float2(as_type<half2>(_1758._m0[_31855].x)), _31964.x) * 0.2820949852466583251953125) + (float3(_31964.y, float2(as_type<half2>(_1758._m0[_31855].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_31855].w)), _31973.x) * _30428)) + (float3(_31973.y, float2(as_type<half2>(_1758._m0[_31948].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_31948].z)), _31982.x) * _30439)) + (float3(_31982.y, float2(as_type<half2>(_1758._m0[_31952].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_31952].y)), _31991.x) * _30453)) + (float3(_31991.y, float2(as_type<half2>(_1758._m0[_31952].w))) * _30459);
                    int3 _32107 = min((_30066 + int3(0, 1, 1)), _30492);
                    int _32124 = _30322 + ((_32107.x + (_30498 * (_32107.y + (_30502 * _32107.z)))) * 4);
                    float3 _32145 = (((((float3(_32107) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _32155 = dot(_32145 * rsqrt(fast::max(dot(_32145, _32145), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    int _32187 = _32124 + 3;
                    float _32173 = ((_31085 * _30070.z) * ((0.25 * (_32155 * _32155)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_32187])[1u])).y > 0.5);
                    int _32217 = _32124 + 1;
                    int _32221 = _32124 + 2;
                    float2 _32233 = float2(as_type<half2>(_1758._m0[_32124].y));
                    float2 _32242 = float2(as_type<half2>(_1758._m0[_32217].x));
                    float2 _32251 = float2(as_type<half2>(_1758._m0[_32217].w));
                    float2 _32260 = float2(as_type<half2>(_1758._m0[_32221].z));
                    float3 _32348 = (((((((float3(float2(as_type<half2>(_1758._m0[_32124].x)), _32233.x) * 0.2820949852466583251953125) + (float3(_32233.y, float2(as_type<half2>(_1758._m0[_32124].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_32124].w)), _32242.x) * _30428)) + (float3(_32242.y, float2(as_type<half2>(_1758._m0[_32217].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_32217].z)), _32251.x) * _30439)) + (float3(_32251.y, float2(as_type<half2>(_1758._m0[_32221].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_32221].y)), _32260.x) * _30453)) + (float3(_32260.y, float2(as_type<half2>(_1758._m0[_32221].w))) * _30459);
                    int3 _32376 = min((_30066 + int3(1)), _30492);
                    int _32393 = _30322 + ((_32376.x + (_30498 * (_32376.y + (_30502 * _32376.z)))) * 4);
                    float3 _32414 = (((((float3(_32376) + float3(0.5)) / _30018) * _30007) * 2.0) - _30007) - _30245;
                    float _32424 = dot(_32414 * rsqrt(fast::max(dot(_32414, _32414), 1.0000000133514319600180897396058e-10)), _30345) + 1.0;
                    int _32456 = _32393 + 3;
                    float _32442 = ((_31354 * _30070.z) * ((0.25 * (_32424 * _32424)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_32456])[1u])).y > 0.5);
                    int _32486 = _32393 + 1;
                    int _32490 = _32393 + 2;
                    float2 _32502 = float2(as_type<half2>(_1758._m0[_32393].y));
                    float2 _32511 = float2(as_type<half2>(_1758._m0[_32486].x));
                    float2 _32520 = float2(as_type<half2>(_1758._m0[_32486].w));
                    float2 _32529 = float2(as_type<half2>(_1758._m0[_32490].z));
                    float3 _32617 = (((((((float3(float2(as_type<half2>(_1758._m0[_32393].x)), _32502.x) * 0.2820949852466583251953125) + (float3(_32502.y, float2(as_type<half2>(_1758._m0[_32393].z))) * _30425)) + (float3(float2(as_type<half2>(_1758._m0[_32393].w)), _32511.x) * _30428)) + (float3(_32511.y, float2(as_type<half2>(_1758._m0[_32486].y))) * _30431)) + (float3(float2(as_type<half2>(_1758._m0[_32486].z)), _32520.x) * _30439)) + (float3(_32520.y, float2(as_type<half2>(_1758._m0[_32490].x))) * _30445)) + (float3(float2(as_type<half2>(_1758._m0[_32490].y)), _32529.x) * _30453)) + (float3(_32529.y, float2(as_type<half2>(_1758._m0[_32490].w))) * _30459);
                    float4 _30176 = ((_30137 + float4((_32079 + (float3(float2(as_type<half2>(_1758._m0[_31918].x)), float2(as_type<half2>(_1758._m0[_31918].y)).x) * _30473)) * _31904, _31904)) + float4((_32348 + (float3(float2(as_type<half2>(_1758._m0[_32187].x)), float2(as_type<half2>(_1758._m0[_32187].y)).x) * _30473)) * _32173, _32173)) + float4((_32617 + (float3(float2(as_type<half2>(_1758._m0[_32456].x)), float2(as_type<half2>(_1758._m0[_32456].y)).x) * _30473)) * _32442, _32442);
                    float _30180 = _30176.w;
                    float3 _42897;
                    if (_30180 > 9.9999997473787516355514526367188e-06)
                    {
                        _42897 = mix(_40812, (fast::max(_30176.xyz, float3(0.0)) / float3(_30180)) * _30316.z, float3(_41027));
                    }
                    else
                    {
                        _42897 = _40812;
                    }
                    _42896 = _42897;
                }
                _40905 = _40812;
            }
            else
            {
                _40905 = _40804;
            }
            float3 _40926;
            if (_453._m34.x > 0.5)
            {
                int _32665 = int(_453._m34.x);
                float _40817;
                float3 _40883;
                _40883 = float3(0.0);
                _40817 = 0.0;
                float _42901;
                float3 _42902;
                for (int _40816 = 0; _40816 < _32665; _40883 = _42902, _40817 = _42901, _40816++)
                {
                    if (_40817 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _32677 = _40816 * 8;
                    float4 _32792 = as_type<float4>(_1758._m0[_32677]);
                    float4 _32798 = as_type<float4>(_1758._m0[_32677 + 1]);
                    float4 _32804 = as_type<float4>(_1758._m0[_32677 + 2]);
                    float3 _32766 = _32792.xyz;
                    float3 _32773 = _32798.xyz;
                    float3 _32780 = _32804.xyz;
                    float3 _32786 = float3(dot(_32766, in.m_4043) + _32792.w, dot(_32773, in.m_4043) + _32798.w, dot(_32780, in.m_4043) + _32804.w);
                    float4 _32810 = as_type<float4>(_1758._m0[_32677 + 3]);
                    float _32688 = _32810.w;
                    float _40818;
                    do
                    {
                        float3 _32822 = _32810.xyz - abs(_32786);
                        float _32830 = fast::min(_32822.x, fast::min(_32822.y, _32822.z));
                        if (_32830 <= 0.0)
                        {
                            _40818 = 0.0;
                            break;
                        }
                        if (_32688 <= 0.0)
                        {
                            _40818 = 1.0;
                            break;
                        }
                        float _32842 = fast::min(_32830 / _32688, 1.0);
                        _40818 = (_32842 * _32842) * (3.0 - (2.0 * _32842));
                        break;
                    } while(false);
                    if (_40818 <= 0.0)
                    {
                        _42902 = _40883;
                        _42901 = _40817;
                        continue;
                    }
                    float4 _32857 = as_type<float4>(_1758._m0[_32677 + 4]);
                    float4 _32863 = as_type<float4>(_1758._m0[_32677 + 5]);
                    float3 _32886 = float3(dot(_32766, _22848), dot(_32773, _22848), dot(_32780, _22848));
                    float3 _40820;
                    if (_32857.w > 0.5)
                    {
                        float3 _32710 = _32857.xyz;
                        float3 _32916 = -_32710;
                        float3 _32918 = fast::clamp(_32786, _32916, _32710);
                        float3 _32928 = step(float3(9.9999999747524270787835121154785e-07), abs(_32886));
                        float3 _32938 = mix(float3(1000000015047466219876688855040.0), (mix(_32916, _32710, step(float3(0.0), _32886)) - _32918) / mix(float3(9.9999999747524270787835121154785e-07), _32886, _32928), _32928);
                        float3 _32954 = (_32918 + (_32886 * fast::max(fast::min(_32938.x, fast::min(_32938.y, _32938.z)), 0.0))) - _32863.xyz;
                        float3 _40819;
                        if (dot(_32954, _32954) > 9.9999999600419720025001879548654e-13)
                        {
                            _40819 = fast::normalize(_32954);
                        }
                        else
                        {
                            _40819 = _32886;
                        }
                        _40820 = _40819;
                    }
                    else
                    {
                        _40820 = _32886;
                    }
                    int _32971 = int(((device uint*)&_1758._m0[_32677 + 6])[0u]);
                    float2 _33021 = float2((precise::atan2(_40820.x, -_40820.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_40820.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _32987 = _22844 * 5.0;
                    int _32990 = min(int(_32987), 4);
                    int _33061 = _32971 + _1830[_32990].x;
                    float2 _33068 = (_33021 * float2(_1830[_32990].yz)) - float2(0.5);
                    float2 _33070 = floor(_33068);
                    float2 _33073 = _33068 - _33070;
                    int _33076 = int(_33070.x);
                    int _33079 = int(_33070.y);
                    int _40821;
                    if (_33076 < 0)
                    {
                        _40821 = _33076 + _1830[_32990].y;
                    }
                    else
                    {
                        _40821 = _33076;
                    }
                    int _40822;
                    if (_40821 >= _1830[_32990].y)
                    {
                        _40822 = _40821 - _1830[_32990].y;
                    }
                    else
                    {
                        _40822 = _40821;
                    }
                    int _33099 = _40822 + 1;
                    int _43255 = (_33099 == _1830[_32990].y) ? 0 : _33099;
                    int _33167 = _33061 + (max(_33079, 0) * _1830[_32990].y);
                    int _33169 = _33167 + _40822;
                    int _33171 = _33169 >> 1;
                    uint2 _40828;
                    if ((_33169 & 1) == 0)
                    {
                        _40828 = _1758._m0[_33171].xy;
                    }
                    else
                    {
                        _40828 = _1758._m0[_33171].zw;
                    }
                    int _33207 = _33167 + _43255;
                    int _33209 = _33207 >> 1;
                    uint2 _40830;
                    if ((_33207 & 1) == 0)
                    {
                        _40830 = _1758._m0[_33209].xy;
                    }
                    else
                    {
                        _40830 = _1758._m0[_33209].zw;
                    }
                    int _33243 = _33061 + (min((_33079 + 1), (_1830[_32990].z - 1)) * _1830[_32990].y);
                    int _33245 = _33243 + _40822;
                    int _33247 = _33245 >> 1;
                    uint2 _40833;
                    if ((_33245 & 1) == 0)
                    {
                        _40833 = _1758._m0[_33247].xy;
                    }
                    else
                    {
                        _40833 = _1758._m0[_33247].zw;
                    }
                    int _33283 = _33243 + _43255;
                    int _33285 = _33283 >> 1;
                    uint2 _40834;
                    if ((_33283 & 1) == 0)
                    {
                        _40834 = _1758._m0[_33285].xy;
                    }
                    else
                    {
                        _40834 = _1758._m0[_33285].zw;
                    }
                    float3 _33145 = float3(_33073.x);
                    int _32996 = _32990 + 1;
                    int _33348 = _32971 + _1830[_32996].x;
                    float2 _33355 = (_33021 * float2(_1830[_32996].yz)) - float2(0.5);
                    float2 _33357 = floor(_33355);
                    float2 _33360 = _33355 - _33357;
                    int _33363 = int(_33357.x);
                    int _33366 = int(_33357.y);
                    int _40835;
                    if (_33363 < 0)
                    {
                        _40835 = _33363 + _1830[_32996].y;
                    }
                    else
                    {
                        _40835 = _33363;
                    }
                    int _40836;
                    if (_40835 >= _1830[_32996].y)
                    {
                        _40836 = _40835 - _1830[_32996].y;
                    }
                    else
                    {
                        _40836 = _40835;
                    }
                    int _33386 = _40836 + 1;
                    int _43256 = (_33386 == _1830[_32996].y) ? 0 : _33386;
                    int _33454 = _33348 + (max(_33366, 0) * _1830[_32996].y);
                    int _33456 = _33454 + _40836;
                    int _33458 = _33456 >> 1;
                    uint2 _40842;
                    if ((_33456 & 1) == 0)
                    {
                        _40842 = _1758._m0[_33458].xy;
                    }
                    else
                    {
                        _40842 = _1758._m0[_33458].zw;
                    }
                    int _33494 = _33454 + _43256;
                    int _33496 = _33494 >> 1;
                    uint2 _40844;
                    if ((_33494 & 1) == 0)
                    {
                        _40844 = _1758._m0[_33496].xy;
                    }
                    else
                    {
                        _40844 = _1758._m0[_33496].zw;
                    }
                    int _33530 = _33348 + (min((_33366 + 1), (_1830[_32996].z - 1)) * _1830[_32996].y);
                    int _33532 = _33530 + _40836;
                    int _33534 = _33532 >> 1;
                    uint2 _40847;
                    if ((_33532 & 1) == 0)
                    {
                        _40847 = _1758._m0[_33534].xy;
                    }
                    else
                    {
                        _40847 = _1758._m0[_33534].zw;
                    }
                    int _33570 = _33530 + _43256;
                    int _33572 = _33570 >> 1;
                    uint2 _40848;
                    if ((_33570 & 1) == 0)
                    {
                        _40848 = _1758._m0[_33572].xy;
                    }
                    else
                    {
                        _40848 = _1758._m0[_33572].zw;
                    }
                    float3 _33432 = float3(_33360.x);
                    float3 _32726 = mix(mix(mix(float3(float2(as_type<half2>(_40828.x)), float2(as_type<half2>(_40828.y)).x), float3(float2(as_type<half2>(_40830.x)), float2(as_type<half2>(_40830.y)).x), _33145), mix(float3(float2(as_type<half2>(_40833.x)), float2(as_type<half2>(_40833.y)).x), float3(float2(as_type<half2>(_40834.x)), float2(as_type<half2>(_40834.y)).x), _33145), float3(_33073.y)), mix(mix(float3(float2(as_type<half2>(_40842.x)), float2(as_type<half2>(_40842.y)).x), float3(float2(as_type<half2>(_40844.x)), float2(as_type<half2>(_40844.y)).x), _33432), mix(float3(float2(as_type<half2>(_40847.x)), float2(as_type<half2>(_40847.y)).x), float3(float2(as_type<half2>(_40848.x)), float2(as_type<half2>(_40848.y)).x), _33432), float3(_33360.y)), float3(_32987 - float(_32990))) * _32863.w;
                    float _32730 = _40818 * (1.0 - _40817);
                    _42902 = _40883 + (_32726 * _32730);
                    _42901 = _40817 + _32730;
                }
                _40926 = _40883 + (_40814 * (1.0 - _40817));
            }
            else
            {
                _40926 = _40814;
            }
            float2 _40927;
            if (_29306)
            {
                _40927 = _3109.sample(_3111, (((float2(_22529, _22844) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _33639 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _22844) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _33641 = _33639.x;
                _40927 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_33641 * _33641, exp2((-9.27999973297119140625) * _22529)) * _33641) + _33639.y)) + _33639.zw;
            }
            float3 _22865 = (_22537 * _40927.x) + float3(_40927.y);
            float3 _22883 = _40974 + ((_22865 * _40926) * _40614);
            _42382 = _22883;
            _41745 = ((_40537 * (1.0 - _40616)) * ((_40939 * (float3(1.0) - _22537)) + (((float3(1.0) - _22865) * _40905) * _40614))) + _22883;
        }
        _42373 = _42382;
        _41741 = _41745;
    }
    float4 _7318 = _7313.sample(_3010, _6589);
    float _7339 = -length(_6922);
    float _41950;
    if (_453._m9.w != 0.0)
    {
        float _7363 = _453._m9.w * (in.m_4043 - _453._m6.xyz).y;
        float _41947;
        if (abs(_7363) < 9.9999997473787516355514526367188e-05)
        {
            _41947 = 1.0 - (0.5 * _7363);
        }
        else
        {
            _41947 = (1.0 - exp(fast::min(-_7363, 60.0))) / _7363;
        }
        _41950 = 1.0 - exp((_7339 * (_453._m7.w * exp(fast::min((-_453._m9.w) * (_453._m6.y - _453._m6.w), 30.0)))) * _41947);
    }
    else
    {
        _41950 = 1.0 - exp(_7339 * _453._m7.w);
    }
    float3 _42368;
    if (_453._m34.z > 0.5)
    {
        float3 _42156;
        if (_453._m29.x > 0.5)
        {
            float _33717 = (_453._m29.z * _40555.x) - (_453._m29.w * _40555.z);
            float _33730 = (_453._m29.w * _40555.x) + (_453._m29.z * _40555.z);
            float _33748 = 1.09254801273345947265625 * _33717;
            spvUnsafeArray<float, 9> _36734 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _40555.y, 0.48860299587249755859375 * _33730, 0.48860299587249755859375 * _33717, _33748 * _40555.y, (1.09254801273345947265625 * _40555.y) * _33730, 0.3153919875621795654296875 * (((3.0 * _33730) * _33730) - 1.0), _33748 * _33730, 0.546274006366729736328125 * ((_33717 * _33717) - (_40555.y * _40555.y)) });
            spvUnsafeArray<float, 9> _33662 = _36734;
            float3 _42155;
            _42155 = float3(0.0);
            for (int _42154 = 0; _42154 < 9; )
            {
                _42155 += (_3008.read(uint2((int2(496, 256) + int2(_42154, 0))), 0).xyz * _33662[_42154]);
                _42154++;
                continue;
            }
            _42156 = fast::max(_42155, float3(0.0)) * _453._m29.y;
        }
        else
        {
            _42156 = mix(_453._m9.xyz, _453._m8.xyz, float3((_40555.y * 0.5) + 0.5)) * _453._m8.w;
        }
        float3 _42161;
        if (_453._m34.y > 0.5)
        {
            int _33925 = int(_453._m34.y);
            int _33928 = int(_453._m34.x);
            float3 _42160;
            _42160 = _42156;
            float3 _42997;
            for (int _42159 = 0; _42159 < _33925; _42160 = _42997, _42159++)
            {
                int _33940 = 8 * (_33928 + _42159);
                float4 _34149 = as_type<float4>(_1758._m0[_33940 + 3]);
                float4 _34193 = as_type<float4>(_1758._m0[_33940]);
                float4 _34199 = as_type<float4>(_1758._m0[_33940 + 1]);
                float4 _34205 = as_type<float4>(_1758._m0[_33940 + 2]);
                float3 _34167 = _34193.xyz;
                float _34171 = _34193.w;
                float3 _34174 = _34199.xyz;
                float _34178 = _34199.w;
                float3 _34181 = _34205.xyz;
                float _34185 = _34205.w;
                float3 _34187 = float3(dot(_34167, in.m_4043) + _34171, dot(_34174, in.m_4043) + _34178, dot(_34181, in.m_4043) + _34185);
                float3 _33949 = _34149.xyz;
                float _33951 = _34149.w;
                float _42682;
                do
                {
                    float3 _34217 = _33949 - abs(_34187);
                    float _34225 = fast::min(_34217.x, fast::min(_34217.y, _34217.z));
                    if (_34225 <= 0.0)
                    {
                        _42682 = 0.0;
                        break;
                    }
                    if (_33951 <= 0.0)
                    {
                        _42682 = 1.0;
                        break;
                    }
                    float _34237 = fast::min(_34225 / _33951, 1.0);
                    _42682 = (_34237 * _34237) * (3.0 - (2.0 * _34237));
                    break;
                } while(false);
                if (_42682 <= 0.0)
                {
                    _42997 = _42160;
                    continue;
                }
                float3 _33960 = as_type<float4>(_1758._m0[_33940 + 4]).xyz;
                float4 _34258 = as_type<float4>(_1758._m0[_33940 + 5]);
                int _34264 = int(((device uint*)&_1758._m0[_33940 + 6])[0u]);
                float _34274 = dot(_34167, _40555);
                float _34280 = dot(_34174, _40555);
                float _34286 = dot(_34181, _40555);
                float3 _34287 = float3(_34274, _34280, _34286);
                float3 _33980 = (in.m_4043 + (_40555 * _34258.x)) + (_6923 * _34258.y);
                float3 _33999 = fast::clamp((((float3(dot(_34167, _33980) + _34171, dot(_34174, _33980) + _34178, dot(_34181, _33980) + _34185) + _33949) / fast::max(_33949 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _33960) - float3(0.5), float3(0.0), _33960 - float3(1.0));
                int3 _34001 = int3(_33960);
                int3 _34008 = min(int3(_33999), max((_34001 - int3(2)), int3(0)));
                float3 _34012 = _33999 - float3(_34008);
                float _34367 = 0.48860299587249755859375 * _34280;
                float _34370 = 0.48860299587249755859375 * _34286;
                float _34373 = 0.48860299587249755859375 * _34274;
                float _34378 = 1.09254801273345947265625 * _34274;
                float _34381 = _34378 * _34280;
                float _34387 = (1.09254801273345947265625 * _34280) * _34286;
                float _34395 = 0.3153919875621795654296875 * (((3.0 * _34286) * _34286) - 1.0);
                float _34401 = _34378 * _34286;
                float _34415 = 0.546274006366729736328125 * ((_34274 * _34274) - (_34280 * _34280));
                int3 _34434 = _34001 - int3(1);
                int3 _34435 = min(_34008, _34434);
                int _34440 = _34001.x;
                int _34444 = _34001.y;
                int _34452 = _34264 + ((_34435.x + (_34440 * (_34435.y + (_34444 * _34435.z)))) * 4);
                float3 _34455 = float3(1.0) - _34012;
                float3 _34473 = (((((float3(_34435) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _34483 = dot(_34473 * rsqrt(fast::max(dot(_34473, _34473), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                float _34486 = _34455.x;
                float _34488 = _34455.y;
                float _34489 = _34486 * _34488;
                float _34491 = _34455.z;
                int _34515 = _34452 + 3;
                float _34501 = ((_34489 * _34491) * ((0.25 * (_34483 * _34483)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_34515])[1u])).y > 0.5);
                int _34545 = _34452 + 1;
                int _34549 = _34452 + 2;
                float2 _34561 = float2(as_type<half2>(_1758._m0[_34452].y));
                float2 _34570 = float2(as_type<half2>(_1758._m0[_34545].x));
                float2 _34579 = float2(as_type<half2>(_1758._m0[_34545].w));
                float2 _34588 = float2(as_type<half2>(_1758._m0[_34549].z));
                float3 _34676 = (((((((float3(float2(as_type<half2>(_1758._m0[_34452].x)), _34561.x) * 0.2820949852466583251953125) + (float3(_34561.y, float2(as_type<half2>(_1758._m0[_34452].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_34452].w)), _34570.x) * _34370)) + (float3(_34570.y, float2(as_type<half2>(_1758._m0[_34545].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_34545].z)), _34579.x) * _34381)) + (float3(_34579.y, float2(as_type<half2>(_1758._m0[_34549].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_34549].y)), _34588.x) * _34395)) + (float3(_34588.y, float2(as_type<half2>(_1758._m0[_34549].w))) * _34401);
                int3 _34704 = min((_34008 + int3(1, 0, 0)), _34434);
                int _34721 = _34264 + ((_34704.x + (_34440 * (_34704.y + (_34444 * _34704.z)))) * 4);
                float3 _34742 = (((((float3(_34704) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _34752 = dot(_34742 * rsqrt(fast::max(dot(_34742, _34742), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                float _34758 = _34012.x * _34488;
                int _34784 = _34721 + 3;
                float _34770 = ((_34758 * _34491) * ((0.25 * (_34752 * _34752)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_34784])[1u])).y > 0.5);
                int _34814 = _34721 + 1;
                int _34818 = _34721 + 2;
                float2 _34830 = float2(as_type<half2>(_1758._m0[_34721].y));
                float2 _34839 = float2(as_type<half2>(_1758._m0[_34814].x));
                float2 _34848 = float2(as_type<half2>(_1758._m0[_34814].w));
                float2 _34857 = float2(as_type<half2>(_1758._m0[_34818].z));
                float3 _34945 = (((((((float3(float2(as_type<half2>(_1758._m0[_34721].x)), _34830.x) * 0.2820949852466583251953125) + (float3(_34830.y, float2(as_type<half2>(_1758._m0[_34721].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_34721].w)), _34839.x) * _34370)) + (float3(_34839.y, float2(as_type<half2>(_1758._m0[_34814].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_34814].z)), _34848.x) * _34381)) + (float3(_34848.y, float2(as_type<half2>(_1758._m0[_34818].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_34818].y)), _34857.x) * _34395)) + (float3(_34857.y, float2(as_type<half2>(_1758._m0[_34818].w))) * _34401);
                int3 _34973 = min((_34008 + int3(0, 1, 0)), _34434);
                int _34990 = _34264 + ((_34973.x + (_34440 * (_34973.y + (_34444 * _34973.z)))) * 4);
                float3 _35011 = (((((float3(_34973) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _35021 = dot(_35011 * rsqrt(fast::max(dot(_35011, _35011), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                float _35027 = _34486 * _34012.y;
                int _35053 = _34990 + 3;
                float _35039 = ((_35027 * _34491) * ((0.25 * (_35021 * _35021)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35053])[1u])).y > 0.5);
                int _35083 = _34990 + 1;
                int _35087 = _34990 + 2;
                float2 _35099 = float2(as_type<half2>(_1758._m0[_34990].y));
                float2 _35108 = float2(as_type<half2>(_1758._m0[_35083].x));
                float2 _35117 = float2(as_type<half2>(_1758._m0[_35083].w));
                float2 _35126 = float2(as_type<half2>(_1758._m0[_35087].z));
                float3 _35214 = (((((((float3(float2(as_type<half2>(_1758._m0[_34990].x)), _35099.x) * 0.2820949852466583251953125) + (float3(_35099.y, float2(as_type<half2>(_1758._m0[_34990].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_34990].w)), _35108.x) * _34370)) + (float3(_35108.y, float2(as_type<half2>(_1758._m0[_35083].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_35083].z)), _35117.x) * _34381)) + (float3(_35117.y, float2(as_type<half2>(_1758._m0[_35087].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_35087].y)), _35126.x) * _34395)) + (float3(_35126.y, float2(as_type<half2>(_1758._m0[_35087].w))) * _34401);
                int3 _35242 = min((_34008 + int3(1, 1, 0)), _34434);
                int _35259 = _34264 + ((_35242.x + (_34440 * (_35242.y + (_34444 * _35242.z)))) * 4);
                float3 _35280 = (((((float3(_35242) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _35290 = dot(_35280 * rsqrt(fast::max(dot(_35280, _35280), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                float _35296 = _34012.x * _34012.y;
                int _35322 = _35259 + 3;
                float _35308 = ((_35296 * _34491) * ((0.25 * (_35290 * _35290)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35322])[1u])).y > 0.5);
                int _35352 = _35259 + 1;
                int _35356 = _35259 + 2;
                float2 _35368 = float2(as_type<half2>(_1758._m0[_35259].y));
                float2 _35377 = float2(as_type<half2>(_1758._m0[_35352].x));
                float2 _35386 = float2(as_type<half2>(_1758._m0[_35352].w));
                float2 _35395 = float2(as_type<half2>(_1758._m0[_35356].z));
                float3 _35483 = (((((((float3(float2(as_type<half2>(_1758._m0[_35259].x)), _35368.x) * 0.2820949852466583251953125) + (float3(_35368.y, float2(as_type<half2>(_1758._m0[_35259].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_35259].w)), _35377.x) * _34370)) + (float3(_35377.y, float2(as_type<half2>(_1758._m0[_35352].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_35352].z)), _35386.x) * _34381)) + (float3(_35386.y, float2(as_type<half2>(_1758._m0[_35356].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_35356].y)), _35395.x) * _34395)) + (float3(_35395.y, float2(as_type<half2>(_1758._m0[_35356].w))) * _34401);
                int3 _35511 = min((_34008 + int3(0, 0, 1)), _34434);
                int _35528 = _34264 + ((_35511.x + (_34440 * (_35511.y + (_34444 * _35511.z)))) * 4);
                float3 _35549 = (((((float3(_35511) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _35559 = dot(_35549 * rsqrt(fast::max(dot(_35549, _35549), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                int _35591 = _35528 + 3;
                float _35577 = ((_34489 * _34012.z) * ((0.25 * (_35559 * _35559)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35591])[1u])).y > 0.5);
                int _35621 = _35528 + 1;
                int _35625 = _35528 + 2;
                float2 _35637 = float2(as_type<half2>(_1758._m0[_35528].y));
                float2 _35646 = float2(as_type<half2>(_1758._m0[_35621].x));
                float2 _35655 = float2(as_type<half2>(_1758._m0[_35621].w));
                float2 _35664 = float2(as_type<half2>(_1758._m0[_35625].z));
                float3 _35752 = (((((((float3(float2(as_type<half2>(_1758._m0[_35528].x)), _35637.x) * 0.2820949852466583251953125) + (float3(_35637.y, float2(as_type<half2>(_1758._m0[_35528].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_35528].w)), _35646.x) * _34370)) + (float3(_35646.y, float2(as_type<half2>(_1758._m0[_35621].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_35621].z)), _35655.x) * _34381)) + (float3(_35655.y, float2(as_type<half2>(_1758._m0[_35625].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_35625].y)), _35664.x) * _34395)) + (float3(_35664.y, float2(as_type<half2>(_1758._m0[_35625].w))) * _34401);
                float4 _34079 = (((float4((_34676 + (float3(float2(as_type<half2>(_1758._m0[_34515].x)), float2(as_type<half2>(_1758._m0[_34515].y)).x) * _34415)) * _34501, _34501) + float4((_34945 + (float3(float2(as_type<half2>(_1758._m0[_34784].x)), float2(as_type<half2>(_1758._m0[_34784].y)).x) * _34415)) * _34770, _34770)) + float4((_35214 + (float3(float2(as_type<half2>(_1758._m0[_35053].x)), float2(as_type<half2>(_1758._m0[_35053].y)).x) * _34415)) * _35039, _35039)) + float4((_35483 + (float3(float2(as_type<half2>(_1758._m0[_35322].x)), float2(as_type<half2>(_1758._m0[_35322].y)).x) * _34415)) * _35308, _35308)) + float4((_35752 + (float3(float2(as_type<half2>(_1758._m0[_35591].x)), float2(as_type<half2>(_1758._m0[_35591].y)).x) * _34415)) * _35577, _35577);
                int3 _35780 = min((_34008 + int3(1, 0, 1)), _34434);
                int _35797 = _34264 + ((_35780.x + (_34440 * (_35780.y + (_34444 * _35780.z)))) * 4);
                float3 _35818 = (((((float3(_35780) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _35828 = dot(_35818 * rsqrt(fast::max(dot(_35818, _35818), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                int _35860 = _35797 + 3;
                float _35846 = ((_34758 * _34012.z) * ((0.25 * (_35828 * _35828)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_35860])[1u])).y > 0.5);
                int _35890 = _35797 + 1;
                int _35894 = _35797 + 2;
                float2 _35906 = float2(as_type<half2>(_1758._m0[_35797].y));
                float2 _35915 = float2(as_type<half2>(_1758._m0[_35890].x));
                float2 _35924 = float2(as_type<half2>(_1758._m0[_35890].w));
                float2 _35933 = float2(as_type<half2>(_1758._m0[_35894].z));
                float3 _36021 = (((((((float3(float2(as_type<half2>(_1758._m0[_35797].x)), _35906.x) * 0.2820949852466583251953125) + (float3(_35906.y, float2(as_type<half2>(_1758._m0[_35797].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_35797].w)), _35915.x) * _34370)) + (float3(_35915.y, float2(as_type<half2>(_1758._m0[_35890].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_35890].z)), _35924.x) * _34381)) + (float3(_35924.y, float2(as_type<half2>(_1758._m0[_35894].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_35894].y)), _35933.x) * _34395)) + (float3(_35933.y, float2(as_type<half2>(_1758._m0[_35894].w))) * _34401);
                int3 _36049 = min((_34008 + int3(0, 1, 1)), _34434);
                int _36066 = _34264 + ((_36049.x + (_34440 * (_36049.y + (_34444 * _36049.z)))) * 4);
                float3 _36087 = (((((float3(_36049) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _36097 = dot(_36087 * rsqrt(fast::max(dot(_36087, _36087), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                int _36129 = _36066 + 3;
                float _36115 = ((_35027 * _34012.z) * ((0.25 * (_36097 * _36097)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_36129])[1u])).y > 0.5);
                int _36159 = _36066 + 1;
                int _36163 = _36066 + 2;
                float2 _36175 = float2(as_type<half2>(_1758._m0[_36066].y));
                float2 _36184 = float2(as_type<half2>(_1758._m0[_36159].x));
                float2 _36193 = float2(as_type<half2>(_1758._m0[_36159].w));
                float2 _36202 = float2(as_type<half2>(_1758._m0[_36163].z));
                float3 _36290 = (((((((float3(float2(as_type<half2>(_1758._m0[_36066].x)), _36175.x) * 0.2820949852466583251953125) + (float3(_36175.y, float2(as_type<half2>(_1758._m0[_36066].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_36066].w)), _36184.x) * _34370)) + (float3(_36184.y, float2(as_type<half2>(_1758._m0[_36159].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_36159].z)), _36193.x) * _34381)) + (float3(_36193.y, float2(as_type<half2>(_1758._m0[_36163].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_36163].y)), _36202.x) * _34395)) + (float3(_36202.y, float2(as_type<half2>(_1758._m0[_36163].w))) * _34401);
                int3 _36318 = min((_34008 + int3(1)), _34434);
                int _36335 = _34264 + ((_36318.x + (_34440 * (_36318.y + (_34444 * _36318.z)))) * 4);
                float3 _36356 = (((((float3(_36318) + float3(0.5)) / _33960) * _33949) * 2.0) - _33949) - _34187;
                float _36366 = dot(_36356 * rsqrt(fast::max(dot(_36356, _36356), 1.0000000133514319600180897396058e-10)), _34287) + 1.0;
                int _36398 = _36335 + 3;
                float _36384 = ((_35296 * _34012.z) * ((0.25 * (_36366 * _36366)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1758._m0[_36398])[1u])).y > 0.5);
                int _36428 = _36335 + 1;
                int _36432 = _36335 + 2;
                float2 _36444 = float2(as_type<half2>(_1758._m0[_36335].y));
                float2 _36453 = float2(as_type<half2>(_1758._m0[_36428].x));
                float2 _36462 = float2(as_type<half2>(_1758._m0[_36428].w));
                float2 _36471 = float2(as_type<half2>(_1758._m0[_36432].z));
                float3 _36559 = (((((((float3(float2(as_type<half2>(_1758._m0[_36335].x)), _36444.x) * 0.2820949852466583251953125) + (float3(_36444.y, float2(as_type<half2>(_1758._m0[_36335].z))) * _34367)) + (float3(float2(as_type<half2>(_1758._m0[_36335].w)), _36453.x) * _34370)) + (float3(_36453.y, float2(as_type<half2>(_1758._m0[_36428].y))) * _34373)) + (float3(float2(as_type<half2>(_1758._m0[_36428].z)), _36462.x) * _34381)) + (float3(_36462.y, float2(as_type<half2>(_1758._m0[_36432].x))) * _34387)) + (float3(float2(as_type<half2>(_1758._m0[_36432].y)), _36471.x) * _34395)) + (float3(_36471.y, float2(as_type<half2>(_1758._m0[_36432].w))) * _34401);
                float4 _34118 = ((_34079 + float4((_36021 + (float3(float2(as_type<half2>(_1758._m0[_35860].x)), float2(as_type<half2>(_1758._m0[_35860].y)).x) * _34415)) * _35846, _35846)) + float4((_36290 + (float3(float2(as_type<half2>(_1758._m0[_36129].x)), float2(as_type<half2>(_1758._m0[_36129].y)).x) * _34415)) * _36115, _36115)) + float4((_36559 + (float3(float2(as_type<half2>(_1758._m0[_36398].x)), float2(as_type<half2>(_1758._m0[_36398].y)).x) * _34415)) * _36384, _36384);
                float _34122 = _34118.w;
                float3 _42998;
                if (_34122 > 9.9999997473787516355514526367188e-06)
                {
                    _42998 = mix(_42160, (fast::max(_34118.xyz, float3(0.0)) / float3(_34122)) * _34258.z, float3(_42682));
                }
                else
                {
                    _42998 = _42160;
                }
                _42997 = _42998;
            }
            _42161 = _42160;
        }
        else
        {
            _42161 = _42156;
        }
        _42368 = _42161 * _40614;
    }
    else
    {
        _42368 = mix(mix(_41741, _40537, float3(_3353._m1.y)) + (((_3353._m5.xyz * _7318.xyz) * (float3(1.0) + in.m_6936.yzw)) * in.m_7228.z), _453._m7.xyz, float3(_41950));
    }
    float3 _42397;
    if (_453._m33.w > 0.5)
    {
        _42397 = _42368 / (float3(1.0) + _42368);
    }
    else
    {
        _42397 = _42368;
    }
    bool _7464 = _4287._m1.w > 0.5;
    bool _7470;
    if (_7464)
    {
        _7470 = _453._m33.w < 0.5;
    }
    else
    {
        _7470 = _7464;
    }
    float _42398;
    if (_7470)
    {
        _42398 = (-1.0) - fast::max(dot(_42373 * (1.0 - _41950), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _42398 = ((in.m_6608.w * _3353._m0.w) * _39593.w) * in.m_6628.w;
    }
    out.m_7487 = float4(_42397, _42398);
    float2 _42681;
    do
    {
        if (in.m_7497.w <= 0.0)
        {
            _42681 = float2(0.0);
            break;
        }
        _42681 = ((in.m_7497.xy / float2(in.m_7497.w)) - (in.m_7496.xy / float2(in.m_7496.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7495 = _42681;
    return out;
}

