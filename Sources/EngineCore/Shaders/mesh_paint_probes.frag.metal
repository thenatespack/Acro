// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 0f93ae446a41e03b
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

struct _315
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

struct _1313
{
    uint4 _m0[1];
};

struct _2908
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

struct _3593
{
    float4 _m0[1024];
};

struct _3627
{
    float4 _m0[1024];
};

struct _3635
{
    float4 _m0[1024];
};

struct _3729
{
    uint4 _m0[1024];
};

struct _3750
{
    uint4 _m0[1024];
};

constant float3 _22487 = {};
constant float2 _22519 = {};
constant float4 _22531 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5155 [[color(0)]];
    float2 m_5163 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4246 [[user(locn5)]];
    float4 m_5164 [[user(locn6)]];
    float4 m_5165 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float4 m_4022 [[user(locn9)]];
    float4 m_4513 [[user(locn10)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4498 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5005 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22460;
    float3 _22474;
    float3 _22491;
    float2 _22507;
    float4 _22523;
    float2 _22545;
    float4 _22562;
    float2 _22586;
    float4 _22605;
    if (_3987)
    {
        float3 _5265 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5271 = fast::max(abs(_5265) - float3(0.5), float3(0.0));
        float3 _5274 = _5271 * _5271;
        float3 _5286 = _5274 / float3(fast::max((_5274.x + _5274.y) + _5274.z, 9.9999999392252902907785028219223e-09));
        float3 _5289 = in.m_3014 * _2910._m7.x;
        float3 _5291 = dfdx(in.m_3014);
        float3 _5293 = _5291 * _2910._m7.x;
        float3 _5295 = dfdy(in.m_3014);
        float3 _5297 = _5295 * _2910._m7.x;
        bool _5356 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22448;
        if (_5356)
        {
            _22448 = _5289.yz;
        }
        else
        {
            _22448 = float2(_5289.z, -_5289.y);
        }
        float2 _5305 = _22448 + _2910._m7.zw;
        bool _5373 = _2910._m7.y > 1.5;
        float2 _22449;
        if (_5373)
        {
            _22449 = _5289.zx;
        }
        else
        {
            _22449 = _5289.xz;
        }
        float2 _5310 = _22449 + _2910._m7.zw;
        float2 _22450;
        if (_5356)
        {
            _22450 = _5289.yx;
        }
        else
        {
            _22450 = float2(_5289.x, -_5289.y);
        }
        float2 _5315 = _22450 + _2910._m7.zw;
        float2 _22451;
        if (_5356)
        {
            _22451 = _5293.yz;
        }
        else
        {
            _22451 = float2(_5293.z, -_5293.y);
        }
        float2 _22452;
        if (_5356)
        {
            _22452 = _5297.yz;
        }
        else
        {
            _22452 = float2(_5297.z, -_5297.y);
        }
        float4 _5326 = float4(_22451, _22452);
        float2 _22453;
        if (_5373)
        {
            _22453 = _5293.zx;
        }
        else
        {
            _22453 = _5293.xz;
        }
        float2 _22454;
        if (_5373)
        {
            _22454 = _5297.zx;
        }
        else
        {
            _22454 = _5297.xz;
        }
        float4 _5337 = float4(_22453, _22454);
        float2 _22455;
        if (_5356)
        {
            _22455 = _5293.yx;
        }
        else
        {
            _22455 = float2(_5293.x, -_5293.y);
        }
        float2 _22456;
        if (_5356)
        {
            _22456 = _5297.yx;
        }
        else
        {
            _22456 = float2(_5297.x, -_5297.y);
        }
        float4 _5348 = float4(_22455, _22456);
        float _5512 = _5286.x;
        float4 _22457;
        if (_5512 > 0.0)
        {
            _22457 = _3993.sample(_2567, _5305, gradient2d(_5326.xy, _5326.zw)) * _5512;
        }
        else
        {
            _22457 = float4(0.0);
        }
        float _5531 = _5286.y;
        float4 _22458;
        if (_5531 > 0.0)
        {
            _22458 = _22457 + (_3993.sample(_2567, _5310, gradient2d(_5337.xy, _5337.zw)) * _5531);
        }
        else
        {
            _22458 = _22457;
        }
        float _5550 = _5286.z;
        float4 _22459;
        if (_5550 > 0.0)
        {
            _22459 = _22458 + (_3993.sample(_2567, _5315, gradient2d(_5348.xy, _5348.zw)) * _5550);
        }
        else
        {
            _22459 = _22458;
        }
        _22605 = _5348;
        _22586 = _5315;
        _22562 = _5337;
        _22545 = _5310;
        _22523 = _5326;
        _22507 = _5305;
        _22491 = _5286;
        _22474 = _5265;
        _22460 = _22459;
    }
    else
    {
        _22605 = _22531;
        _22586 = _22519;
        _22562 = _22531;
        _22545 = _22519;
        _22523 = _22531;
        _22507 = _22519;
        _22491 = _22487;
        _22474 = _22487;
        _22460 = _3993.sample(_2567, _3983);
    }
    float3 _4026 = ((in.m_4002.xyz * _2910._m0.xyz) * _22460.xyz) * in.m_4022.xyz;
    float3 _22463;
    if (_2910._m1.x > 0.5)
    {
        float2 _4041 = floor(in.m_3602.xz * float2(0.5));
        _22463 = _4026 * ((mod(abs(_4041.x + _4041.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22463 = _4026;
    }
    float3 _22717;
    float _23076;
    float2 _23127;
    if (_2910._m3.w > 0.5)
    {
        float3 _5627;
        float2 _5634;
        float _22461;
        do
        {
            float3 _5598 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5601 = floor(_5598 * float3(1.52587890625e-05));
            float3 _5606 = _5598 - (_5601 * 65536.0);
            float3 _5609 = floor(_5606 * float3(0.00390625));
            float3 _5617 = _5606 - (_5609 * 256.0);
            _5627 = (float3(_5617.x, _5609.x, _5601.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5634 = float2(_5617.y, _5609.y) * float2(0.0039215688593685626983642578125);
            float _5637 = _5601.y - 128.0;
            float _5643 = floor(_5637 * 0.03125) * 0.3333333432674407958984375;
            float3 _5649 = fast::normalize(in.m_2980);
            float _5653 = dot(_5649, in.m_2986.xyz);
            float _5665 = (_5653 / fast::max(length(in.m_2986.xyz - (_5649 * _5653)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5665) < (-2.0))
            {
                _22461 = 0.0;
                break;
            }
            float3 _5673 = in.m_3014 * (4.0 * exp2(mod(_5637, 32.0) * 0.3333333432674407958984375));
            float3 _5717 = floor(_5673);
            float3 _5720 = _5673 - _5717;
            float3 _5728 = (_5720 * _5720) * (float3(3.0) - (_5720 * 2.0));
            uint3 _5795 = uint3(int3(_5717));
            uint _5808 = (((_5795.x * 1597334677u) ^ (_5795.y * 3812015801u)) ^ (_5795.z * 2798796415u)) * 1597334677u;
            uint3 _5823 = uint3(int3(_5717 + float3(1.0, 0.0, 0.0)));
            uint _5836 = (((_5823.x * 1597334677u) ^ (_5823.y * 3812015801u)) ^ (_5823.z * 2798796415u)) * 1597334677u;
            float _5737 = _5728.x;
            uint3 _5851 = uint3(int3(_5717 + float3(0.0, 1.0, 0.0)));
            uint _5864 = (((_5851.x * 1597334677u) ^ (_5851.y * 3812015801u)) ^ (_5851.z * 2798796415u)) * 1597334677u;
            uint3 _5879 = uint3(int3(_5717 + float3(1.0, 1.0, 0.0)));
            uint _5892 = (((_5879.x * 1597334677u) ^ (_5879.y * 3812015801u)) ^ (_5879.z * 2798796415u)) * 1597334677u;
            float _5753 = _5728.y;
            uint3 _5907 = uint3(int3(_5717 + float3(0.0, 0.0, 1.0)));
            uint _5920 = (((_5907.x * 1597334677u) ^ (_5907.y * 3812015801u)) ^ (_5907.z * 2798796415u)) * 1597334677u;
            uint3 _5935 = uint3(int3(_5717 + float3(1.0, 0.0, 1.0)));
            uint _5948 = (((_5935.x * 1597334677u) ^ (_5935.y * 3812015801u)) ^ (_5935.z * 2798796415u)) * 1597334677u;
            uint3 _5963 = uint3(int3(_5717 + float3(0.0, 1.0, 1.0)));
            uint _5976 = (((_5963.x * 1597334677u) ^ (_5963.y * 3812015801u)) ^ (_5963.z * 2798796415u)) * 1597334677u;
            uint3 _5991 = uint3(int3(_5717 + float3(1.0)));
            uint _6004 = (((_5991.x * 1597334677u) ^ (_5991.y * 3812015801u)) ^ (_5991.z * 2798796415u)) * 1597334677u;
            float3 _5679 = (_5673 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6030 = floor(_5679);
            float3 _6033 = _5679 - _6030;
            float3 _6041 = (_6033 * _6033) * (float3(3.0) - (_6033 * 2.0));
            uint3 _6108 = uint3(int3(_6030));
            uint _6121 = (((_6108.x * 1597334677u) ^ (_6108.y * 3812015801u)) ^ (_6108.z * 2798796415u)) * 1597334677u;
            uint3 _6136 = uint3(int3(_6030 + float3(1.0, 0.0, 0.0)));
            uint _6149 = (((_6136.x * 1597334677u) ^ (_6136.y * 3812015801u)) ^ (_6136.z * 2798796415u)) * 1597334677u;
            float _6050 = _6041.x;
            uint3 _6164 = uint3(int3(_6030 + float3(0.0, 1.0, 0.0)));
            uint _6177 = (((_6164.x * 1597334677u) ^ (_6164.y * 3812015801u)) ^ (_6164.z * 2798796415u)) * 1597334677u;
            uint3 _6192 = uint3(int3(_6030 + float3(1.0, 1.0, 0.0)));
            uint _6205 = (((_6192.x * 1597334677u) ^ (_6192.y * 3812015801u)) ^ (_6192.z * 2798796415u)) * 1597334677u;
            float _6066 = _6041.y;
            uint3 _6220 = uint3(int3(_6030 + float3(0.0, 0.0, 1.0)));
            uint _6233 = (((_6220.x * 1597334677u) ^ (_6220.y * 3812015801u)) ^ (_6220.z * 2798796415u)) * 1597334677u;
            uint3 _6248 = uint3(int3(_6030 + float3(1.0, 0.0, 1.0)));
            uint _6261 = (((_6248.x * 1597334677u) ^ (_6248.y * 3812015801u)) ^ (_6248.z * 2798796415u)) * 1597334677u;
            uint3 _6276 = uint3(int3(_6030 + float3(0.0, 1.0, 1.0)));
            uint _6289 = (((_6276.x * 1597334677u) ^ (_6276.y * 3812015801u)) ^ (_6276.z * 2798796415u)) * 1597334677u;
            uint3 _6304 = uint3(int3(_6030 + float3(1.0)));
            uint _6317 = (((_6304.x * 1597334677u) ^ (_6304.y * 3812015801u)) ^ (_6304.z * 2798796415u)) * 1597334677u;
            float _5684 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5643);
            float _5688 = ((mix(mix(mix(float((_5808 ^ (_5808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5836 ^ (_5836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5737), mix(float((_5864 ^ (_5864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5892 ^ (_5892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5737), _5753), mix(mix(float((_5920 ^ (_5920 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5948 ^ (_5948 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5737), mix(float((_5976 ^ (_5976 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6004 ^ (_6004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5737), _5753), _5728.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6121 ^ (_6121 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6149 ^ (_6149 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6050), mix(float((_6177 ^ (_6177 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6205 ^ (_6205 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6050), _6066), mix(mix(float((_6233 ^ (_6233 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6261 ^ (_6261 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6050), mix(float((_6289 ^ (_6289 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6317 ^ (_6317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6050), _6066), _6041.z) * 0.3499999940395355224609375)) - 0.5;
            _22461 = smoothstep(-_5684, _5684, (_5665 + (-24.450000762939453125)) + (_5688 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5643)));
            break;
        } while(false);
        _23127 = _5634;
        _23076 = _22461;
        _22717 = mix(_22463, (in.m_4002.xyz * _5627) * mix(float3(1.0), _22460.xyz * 2.0, float3(0.5)), float3(_22461));
    }
    else
    {
        _23127 = float2(0.0);
        _23076 = 0.0;
        _22717 = _22463;
    }
    float3 _4083 = fast::normalize(in.m_2980);
    bool _4086 = _2910._m6.y > 0.5;
    float3 _22626;
    if (_4086 && _3987)
    {
        bool _6364 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6367 = sign(_22474 + float3(9.9999999747524270787835121154785e-07));
        float3 _22578;
        if (_22491.x > 0.0)
        {
            bool3 _6373 = bool3(_6364);
            float3 _6374 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6373);
            float3 _6377 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6373);
            float3 _6382 = float3(_6367.x, 0.0, 0.0);
            float4 _6495 = _3378.sample(_2567, _22507, gradient2d(_22523.xy, _22523.zw));
            float3 _22534;
            if (_2910._m6.z > 0.5)
            {
                float2 _22533;
                if (_2910._m6.z > 1.5)
                {
                    _22533 = _6495.xw;
                }
                else
                {
                    _22533 = _6495.xy;
                }
                float2 _6557 = (_22533 * 2.0) - float2(1.0);
                _22534 = float3(_6557, sqrt(fast::clamp(1.0 - dot(_6557, _6557), 0.0, 1.0)));
            }
            else
            {
                _22534 = (_6495.xyz * 2.0) - float3(1.0);
            }
            float2 _6579 = _22534.xy * _2910._m4.z;
            float3 _21043 = _22534;
            _21043.x = _6579.x;
            _21043.y = _6579.y;
            float3 _6507 = float3(dot(_22474, _6374), dot(_22474, _6377), dot(_22474, _6382)) + float3(0.0, 0.0, 1.0);
            float3 _6509 = _21043 * float3(-1.0, -1.0, 1.0);
            float3 _6520 = ((_6507 * dot(_6507, _6509)) / float3(_6507.z)) - _6509;
            _22578 = (((_6374 * _6520.x) + (_6377 * _6520.y)) + (_6382 * _6520.z)) * _22491.x;
        }
        else
        {
            _22578 = float3(0.0);
        }
        float3 _22621;
        if (_22491.y > 0.0)
        {
            bool3 _6398 = bool3(_2910._m7.y > 1.5);
            float3 _6399 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6398);
            float3 _6403 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6398);
            float3 _6408 = float3(0.0, _6367.y, 0.0);
            float4 _6600 = _3378.sample(_2567, _22545, gradient2d(_22562.xy, _22562.zw));
            float3 _22572;
            if (_2910._m6.z > 0.5)
            {
                float2 _22571;
                if (_2910._m6.z > 1.5)
                {
                    _22571 = _6600.xw;
                }
                else
                {
                    _22571 = _6600.xy;
                }
                float2 _6662 = (_22571 * 2.0) - float2(1.0);
                _22572 = float3(_6662, sqrt(fast::clamp(1.0 - dot(_6662, _6662), 0.0, 1.0)));
            }
            else
            {
                _22572 = (_6600.xyz * 2.0) - float3(1.0);
            }
            float2 _6684 = _22572.xy * _2910._m4.z;
            float3 _21054 = _22572;
            _21054.x = _6684.x;
            _21054.y = _6684.y;
            float3 _6612 = float3(dot(_22474, _6399), dot(_22474, _6403), dot(_22474, _6408)) + float3(0.0, 0.0, 1.0);
            float3 _6614 = _21054 * float3(-1.0, -1.0, 1.0);
            float3 _6625 = ((_6612 * dot(_6612, _6614)) / float3(_6612.z)) - _6614;
            _22621 = _22578 + ((((_6399 * _6625.x) + (_6403 * _6625.y)) + (_6408 * _6625.z)) * _22491.y);
        }
        else
        {
            _22621 = _22578;
        }
        float3 _22622;
        if (_22491.z > 0.0)
        {
            bool3 _6423 = bool3(_6364);
            float3 _6424 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6423);
            float3 _6427 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6423);
            float3 _6432 = float3(0.0, 0.0, _6367.z);
            float4 _6705 = _3378.sample(_2567, _22586, gradient2d(_22605.xy, _22605.zw));
            float3 _22615;
            if (_2910._m6.z > 0.5)
            {
                float2 _22614;
                if (_2910._m6.z > 1.5)
                {
                    _22614 = _6705.xw;
                }
                else
                {
                    _22614 = _6705.xy;
                }
                float2 _6767 = (_22614 * 2.0) - float2(1.0);
                _22615 = float3(_6767, sqrt(fast::clamp(1.0 - dot(_6767, _6767), 0.0, 1.0)));
            }
            else
            {
                _22615 = (_6705.xyz * 2.0) - float3(1.0);
            }
            float2 _6789 = _22615.xy * _2910._m4.z;
            float3 _21065 = _22615;
            _21065.x = _6789.x;
            _21065.y = _6789.y;
            float3 _6717 = float3(dot(_22474, _6424), dot(_22474, _6427), dot(_22474, _6432)) + float3(0.0, 0.0, 1.0);
            float3 _6719 = _21065 * float3(-1.0, -1.0, 1.0);
            float3 _6730 = ((_6717 * dot(_6717, _6719)) / float3(_6717.z)) - _6719;
            _22622 = _22621 + ((((_6424 * _6730.x) + (_6427 * _6730.y)) + (_6432 * _6730.z)) * _22491.z);
        }
        else
        {
            _22622 = _22621;
        }
        float3 _6453 = cross(in.m_3122, in.m_3124);
        _22626 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6453) * _22622) * ((dot(_6453, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22627;
        if (_4086)
        {
            float3 _4107 = in.m_2986.xyz - (_4083 * dot(_4083, in.m_2986.xyz));
            float3 _22628;
            if (dot(_4107, _4107) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4115 = fast::normalize(_4107);
                float4 _4130 = _3378.sample(_2567, _3983);
                float3 _22467;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22466;
                    if (_2910._m6.z > 1.5)
                    {
                        _22466 = _4130.xw;
                    }
                    else
                    {
                        _22466 = _4130.xy;
                    }
                    float2 _4151 = (_22466 * 2.0) - float2(1.0);
                    _22467 = float3(_4151, sqrt(fast::clamp(1.0 - dot(_4151, _4151), 0.0, 1.0)));
                }
                else
                {
                    _22467 = (_4130.xyz * 2.0) - float3(1.0);
                }
                float2 _4173 = _22467.xy * _2910._m4.z;
                _22628 = fast::normalize(((_4115 * _4173.x) + ((cross(_4083, _4115) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4173.y)) + (_4083 * _22467.z));
            }
            else
            {
                _22628 = _4083;
            }
            _22627 = _22628;
        }
        else
        {
            _22627 = _4083;
        }
        _22626 = _22627;
    }
    bool _4196 = _2910._m5.w > 0.5;
    float _22623;
    if (_4196)
    {
        _22623 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22623 = 0.0;
    }
    bool _4214;
    if (_4196)
    {
        _4214 = !gl_FrontFacing;
    }
    else
    {
        _4214 = _4196;
    }
    float3 _23186;
    if (_4214 && (_22623 <= 0.0))
    {
        _23186 = -_22626;
    }
    else
    {
        _23186 = _22626;
    }
    float3 _4226 = fast::normalize(_317._m4.xyz);
    float3 _4232 = _317._m6.xyz - in.m_3602;
    float3 _4233 = fast::normalize(_4232);
    float3 _4238 = fast::normalize(_4226 + _4233);
    float3 _4244 = _4083 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4249 = in.m_4246.x > 0.5;
    float3 _23172;
    float _23228;
    if ((_317._m5.w > 0.5) && _4249)
    {
        float _22684;
        float3 _22685;
        do
        {
            int _6815 = int(_317._m21.x);
            float _6823 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22629;
            _22629 = 0;
            for (;;)
            {
                bool _6829 = _22629 < (_6815 - 1);
                bool _6837;
                if (_6829)
                {
                    _6837 = _6823 > _317._m16[_22629];
                }
                else
                {
                    _6837 = _6829;
                }
                if (_6837)
                {
                    _22629++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6823 > _317._m16[_22629])
            {
                _22685 = float3(1.0);
                _22684 = 1.0;
                break;
            }
            float _22642;
            do
            {
                float4 _6939 = _317._m14[_22629] * float4(in.m_3602 + (_4244 * _317._m18[_22629]), 1.0);
                float _6942 = _6939.x;
                bool _6943 = _6942 < 0.0;
                bool _6950;
                if (!_6943)
                {
                    _6950 = _6942 > 1.0;
                }
                else
                {
                    _6950 = _6943;
                }
                bool _6957;
                if (!_6950)
                {
                    _6957 = _6939.y < 0.0;
                }
                else
                {
                    _6957 = _6950;
                }
                bool _6964;
                if (!_6957)
                {
                    _6964 = _6939.y > 1.0;
                }
                else
                {
                    _6964 = _6957;
                }
                if (_6964)
                {
                    _22642 = 1.0;
                    break;
                }
                float2 _6977 = float2(float(_22629 & 1), float(_22629 >> 1)) * _317._m23.xy;
                float _6984 = fast::min(_6939.z, 1.0) - _317._m19[_22629];
                float2 _7003 = _317._m22.xy * 0.5;
                float2 _7008 = _6977 + (_6939.xy * _317._m23.xy);
                float4 _7021 = float4(_6977 + _7003, (_6977 + _317._m23.xy) - _7003);
                float _22641;
                do
                {
                    int _7047 = int(_317._m22.z);
                    if (_7047 <= 0)
                    {
                        _22641 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7008, _7021.xy, _7021.zw), _6984).xy, _6984);
                        break;
                    }
                    float2 _7070 = (_7008 / _317._m22.xy) + float2(0.5);
                    float2 _7071 = floor(_7070);
                    float2 _7076 = _7070 - _7071;
                    float2 _7079 = _7071 - float2(0.5);
                    bool _7083 = _7047 == 1;
                    spvUnsafeArray<float2, 3> _7031;
                    spvUnsafeArray<float2, 3> _7032;
                    if (_7083)
                    {
                        float2 _7086 = _7076 * 2.0;
                        _7031[0] = float2(3.0) - _7086;
                        _7031[1] = float2(1.0) + _7086;
                        _7032[0] = ((float2(2.0) - _7076) / _7031[0]) - float2(1.0);
                        _7032[1] = (_7076 / _7031[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7113 = _7076 * 3.0;
                        _7031[0] = float2(4.0) - _7113;
                        _7031[1] = float2(7.0);
                        _7031[2] = float2(1.0) + _7113;
                        _7032[0] = ((float2(3.0) - (_7076 * 2.0)) / _7031[0]) - float2(2.0);
                        _7032[1] = (float2(3.0) + _7076) / _7031[1];
                        _7032[2] = (_7076 / _7031[2]) + float2(2.0);
                    }
                    int _24279 = _7083 ? 2 : 3;
                    int _22631;
                    float _22634;
                    _22634 = 0.0;
                    _22631 = 0;
                    float _22640;
                    for (; _22631 < _24279; _22634 = _22640, _22631++)
                    {
                        _22640 = _22634;
                        for (int _22637 = 0; _22637 < _24279; )
                        {
                            _22640 += ((_7031[_22637].x * _7031[_22631].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7079 + float2(_7032[_22637].x, _7032[_22631].y)), _7021.xy, _7021.zw), _6984).xy, _6984));
                            _22637++;
                            continue;
                        }
                    }
                    _22641 = _22634 * (_7083 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22642 = _22641;
                break;
            } while(false);
            float3 _22679;
            float _22682;
            if (_6823 > _317._m17[_22629])
            {
                float _6877 = (_6823 - _317._m17[_22629]) / (_317._m16[_22629] - _317._m17[_22629]);
                int _6879 = _22629 + 1;
                float3 _22680;
                float _22683;
                if (_6879 < _6815)
                {
                    float _22662;
                    do
                    {
                        float4 _7226 = _317._m14[_6879] * float4(in.m_3602 + (_4244 * _317._m18[_6879]), 1.0);
                        float _7229 = _7226.x;
                        bool _7230 = _7229 < 0.0;
                        bool _7237;
                        if (!_7230)
                        {
                            _7237 = _7229 > 1.0;
                        }
                        else
                        {
                            _7237 = _7230;
                        }
                        bool _7244;
                        if (!_7237)
                        {
                            _7244 = _7226.y < 0.0;
                        }
                        else
                        {
                            _7244 = _7237;
                        }
                        bool _7251;
                        if (!_7244)
                        {
                            _7251 = _7226.y > 1.0;
                        }
                        else
                        {
                            _7251 = _7244;
                        }
                        if (_7251)
                        {
                            _22662 = 1.0;
                            break;
                        }
                        float2 _7264 = float2(float(_6879 & 1), float(_6879 >> 1)) * _317._m23.xy;
                        float _7271 = fast::min(_7226.z, 1.0) - _317._m19[_6879];
                        float2 _7290 = _317._m22.xy * 0.5;
                        float2 _7295 = _7264 + (_7226.xy * _317._m23.xy);
                        float4 _7308 = float4(_7264 + _7290, (_7264 + _317._m23.xy) - _7290);
                        float _22661;
                        do
                        {
                            int _7334 = int(_317._m22.z);
                            if (_7334 <= 0)
                            {
                                _22661 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7295, _7308.xy, _7308.zw), _7271).xy, _7271);
                                break;
                            }
                            float2 _7357 = (_7295 / _317._m22.xy) + float2(0.5);
                            float2 _7358 = floor(_7357);
                            float2 _7363 = _7357 - _7358;
                            float2 _7366 = _7358 - float2(0.5);
                            bool _7370 = _7334 == 1;
                            spvUnsafeArray<float2, 3> _7318;
                            spvUnsafeArray<float2, 3> _7319;
                            if (_7370)
                            {
                                float2 _7373 = _7363 * 2.0;
                                _7318[0] = float2(3.0) - _7373;
                                _7318[1] = float2(1.0) + _7373;
                                _7319[0] = ((float2(2.0) - _7363) / _7318[0]) - float2(1.0);
                                _7319[1] = (_7363 / _7318[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7400 = _7363 * 3.0;
                                _7318[0] = float2(4.0) - _7400;
                                _7318[1] = float2(7.0);
                                _7318[2] = float2(1.0) + _7400;
                                _7319[0] = ((float2(3.0) - (_7363 * 2.0)) / _7318[0]) - float2(2.0);
                                _7319[1] = (float2(3.0) + _7363) / _7318[1];
                                _7319[2] = (_7363 / _7318[2]) + float2(2.0);
                            }
                            int _24281 = _7370 ? 2 : 3;
                            int _22651;
                            float _22654;
                            _22654 = 0.0;
                            _22651 = 0;
                            float _22660;
                            for (; _22651 < _24281; _22654 = _22660, _22651++)
                            {
                                _22660 = _22654;
                                for (int _22657 = 0; _22657 < _24281; )
                                {
                                    _22660 += ((_7318[_22657].x * _7318[_22651].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7366 + float2(_7319[_22657].x, _7319[_22651].y)), _7308.xy, _7308.zw), _7271).xy, _7271));
                                    _22657++;
                                    continue;
                                }
                            }
                            _22661 = _22654 * (_7370 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22662 = _22661;
                        break;
                    } while(false);
                    _22683 = mix(_22642, _22662, _6877);
                    _22680 = mix(_691[_22629], _691[_6879], float3(_6877));
                }
                else
                {
                    _22683 = mix(_22642, 1.0, _6877);
                    _22680 = _691[_22629];
                }
                _22682 = _22683;
                _22679 = _22680;
            }
            else
            {
                _22682 = _22642;
                _22679 = _691[_22629];
            }
            _22685 = select(float3(1.0), _22679, bool3(_317._m22.w > 0.5));
            _22684 = _22682;
            break;
        } while(false);
        _23228 = _22684;
        _23172 = _22717 * _22685;
    }
    else
    {
        _23228 = 1.0;
        _23172 = _22717;
    }
    float3 _4275 = _317._m5.xyz * _317._m4.w;
    bool _4279 = _2910._m6.w > 0.5;
    float _23015;
    if (_4279)
    {
        _23015 = 1.0;
    }
    else
    {
        float4 _23014;
        if (_3987)
        {
            float4 _22938;
            if (_22491.x > 0.0)
            {
                _22938 = _3916.sample(_2567, _22507, gradient2d(_22523.xy, _22523.zw)) * _22491.x;
            }
            else
            {
                _22938 = float4(0.0);
            }
            float4 _23012;
            if (_22491.y > 0.0)
            {
                _23012 = _22938 + (_3916.sample(_2567, _22545, gradient2d(_22562.xy, _22562.zw)) * _22491.y);
            }
            else
            {
                _23012 = _22938;
            }
            float4 _23013;
            if (_22491.z > 0.0)
            {
                _23013 = _23012 + (_3916.sample(_2567, _22586, gradient2d(_22605.xy, _22605.zw)) * _22491.z);
            }
            else
            {
                _23013 = _23012;
            }
            _23014 = _23013;
        }
        else
        {
            _23014 = _3916.sample(_2567, _3983);
        }
        _23015 = 1.0 + (_2910._m4.w * (_23014.x - 1.0));
    }
    float _4306 = abs(in.m_2986.w);
    float _23326;
    if (_4306 > 0.0)
    {
        _23326 = _23015 * fast::min(_4306, 1.0);
    }
    else
    {
        _23326 = _23015;
    }
    float3 _23879;
    if (!_4196)
    {
        float _4322 = dot(_23186, _4226);
        bool _4347 = _317._m29.x > 0.5;
        float3 _23854;
        if (_4347)
        {
            float _7612 = (_317._m29.z * _23186.x) - (_317._m29.w * _23186.z);
            float _7625 = (_317._m29.w * _23186.x) + (_317._m29.z * _23186.z);
            float _7643 = 1.09254801273345947265625 * _7612;
            spvUnsafeArray<float, 9> _20946 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23186.y, 0.48860299587249755859375 * _7625, 0.48860299587249755859375 * _7612, _7643 * _23186.y, (1.09254801273345947265625 * _23186.y) * _7625, 0.3153919875621795654296875 * (((3.0 * _7625) * _7625) - 1.0), _7643 * _7625, 0.546274006366729736328125 * ((_7612 * _7612) - (_23186.y * _23186.y)) });
            spvUnsafeArray<float, 9> _7557 = _20946;
            float3 _23853;
            _23853 = float3(0.0);
            for (int _23852 = 0; _23852 < 9; )
            {
                _23853 += (_2565.read(uint2((int2(496, 256) + int2(_23852, 0))), 0).xyz * _7557[_23852]);
                _23852++;
                continue;
            }
            _23854 = fast::max(_23853, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23854 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23186.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4372 = (_23172 * ((_23854 * _23326) + ((_4275 * fast::max(_4322, 0.0)) * _23228))) + ((_4275 * ((powr(fast::max(dot(_23186, _4238), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4322))) * _23228);
        float3 _23881;
        if (_317._m34.y > 0.5)
        {
            float3 _23865;
            if (_4347)
            {
                float _7758 = (_317._m29.z * _23186.x) - (_317._m29.w * _23186.z);
                float _7771 = (_317._m29.w * _23186.x) + (_317._m29.z * _23186.z);
                float _7789 = 1.09254801273345947265625 * _7758;
                spvUnsafeArray<float, 9> _20927 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23186.y, 0.48860299587249755859375 * _7771, 0.48860299587249755859375 * _7758, _7789 * _23186.y, (1.09254801273345947265625 * _23186.y) * _7771, 0.3153919875621795654296875 * (((3.0 * _7771) * _7771) - 1.0), _7789 * _7771, 0.546274006366729736328125 * ((_7758 * _7758) - (_23186.y * _23186.y)) });
                spvUnsafeArray<float, 9> _7703 = _20927;
                float3 _23864;
                _23864 = float3(0.0);
                for (int _23863 = 0; _23863 < 9; )
                {
                    _23864 += (_2565.read(uint2((int2(496, 256) + int2(_23863, 0))), 0).xyz * _7703[_23863]);
                    _23863++;
                    continue;
                }
                _23865 = fast::max(_23864, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _23865 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23186.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _7966 = int(_317._m34.y);
            int _7969 = int(_317._m34.x);
            float3 _23871;
            _23871 = _23865;
            float3 _24169;
            for (int _23870 = 0; _23870 < _7966; _23871 = _24169, _23870++)
            {
                int _7981 = 8 * (_7969 + _23870);
                float4 _8190 = as_type<float4>(_1315._m0[_7981 + 3]);
                float4 _8234 = as_type<float4>(_1315._m0[_7981]);
                float4 _8240 = as_type<float4>(_1315._m0[_7981 + 1]);
                float4 _8246 = as_type<float4>(_1315._m0[_7981 + 2]);
                float3 _8208 = _8234.xyz;
                float _8212 = _8234.w;
                float3 _8215 = _8240.xyz;
                float _8219 = _8240.w;
                float3 _8222 = _8246.xyz;
                float _8226 = _8246.w;
                float3 _8228 = float3(dot(_8208, in.m_3602) + _8212, dot(_8215, in.m_3602) + _8219, dot(_8222, in.m_3602) + _8226);
                float3 _7990 = _8190.xyz;
                float _7992 = _8190.w;
                float _24132;
                do
                {
                    float3 _8258 = _7990 - abs(_8228);
                    float _8266 = fast::min(_8258.x, fast::min(_8258.y, _8258.z));
                    if (_8266 <= 0.0)
                    {
                        _24132 = 0.0;
                        break;
                    }
                    if (_7992 <= 0.0)
                    {
                        _24132 = 1.0;
                        break;
                    }
                    float _8278 = fast::min(_8266 / _7992, 1.0);
                    _24132 = (_8278 * _8278) * (3.0 - (2.0 * _8278));
                    break;
                } while(false);
                if (_24132 <= 0.0)
                {
                    _24169 = _23871;
                    continue;
                }
                float3 _8001 = as_type<float4>(_1315._m0[_7981 + 4]).xyz;
                float4 _8299 = as_type<float4>(_1315._m0[_7981 + 5]);
                int _8305 = int(((device uint*)&_1315._m0[_7981 + 6])[0u]);
                float _8315 = dot(_8208, _23186);
                float _8321 = dot(_8215, _23186);
                float _8327 = dot(_8222, _23186);
                float3 _8328 = float3(_8315, _8321, _8327);
                float3 _8021 = (in.m_3602 + (_23186 * _8299.x)) + (_4233 * _8299.y);
                float3 _8040 = fast::clamp((((float3(dot(_8208, _8021) + _8212, dot(_8215, _8021) + _8219, dot(_8222, _8021) + _8226) + _7990) / fast::max(_7990 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8001) - float3(0.5), float3(0.0), _8001 - float3(1.0));
                int3 _8042 = int3(_8001);
                int3 _8049 = min(int3(_8040), max((_8042 - int3(2)), int3(0)));
                float3 _8053 = _8040 - float3(_8049);
                float _8408 = 0.48860299587249755859375 * _8321;
                float _8411 = 0.48860299587249755859375 * _8327;
                float _8414 = 0.48860299587249755859375 * _8315;
                float _8419 = 1.09254801273345947265625 * _8315;
                float _8422 = _8419 * _8321;
                float _8428 = (1.09254801273345947265625 * _8321) * _8327;
                float _8436 = 0.3153919875621795654296875 * (((3.0 * _8327) * _8327) - 1.0);
                float _8442 = _8419 * _8327;
                float _8456 = 0.546274006366729736328125 * ((_8315 * _8315) - (_8321 * _8321));
                int3 _8475 = _8042 - int3(1);
                int3 _8476 = min(_8049, _8475);
                int _8481 = _8042.x;
                int _8485 = _8042.y;
                int _8493 = _8305 + ((_8476.x + (_8481 * (_8476.y + (_8485 * _8476.z)))) * 4);
                float3 _8496 = float3(1.0) - _8053;
                float3 _8514 = (((((float3(_8476) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _8524 = dot(_8514 * rsqrt(fast::max(dot(_8514, _8514), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                float _8527 = _8496.x;
                float _8529 = _8496.y;
                float _8530 = _8527 * _8529;
                float _8532 = _8496.z;
                int _8556 = _8493 + 3;
                float _8542 = ((_8530 * _8532) * ((0.25 * (_8524 * _8524)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8556])[1u])).y > 0.5);
                int _8586 = _8493 + 1;
                int _8590 = _8493 + 2;
                float2 _8602 = float2(as_type<half2>(_1315._m0[_8493].y));
                float2 _8611 = float2(as_type<half2>(_1315._m0[_8586].x));
                float2 _8620 = float2(as_type<half2>(_1315._m0[_8586].w));
                float2 _8629 = float2(as_type<half2>(_1315._m0[_8590].z));
                float3 _8717 = (((((((float3(float2(as_type<half2>(_1315._m0[_8493].x)), _8602.x) * 0.2820949852466583251953125) + (float3(_8602.y, float2(as_type<half2>(_1315._m0[_8493].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_8493].w)), _8611.x) * _8411)) + (float3(_8611.y, float2(as_type<half2>(_1315._m0[_8586].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_8586].z)), _8620.x) * _8422)) + (float3(_8620.y, float2(as_type<half2>(_1315._m0[_8590].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_8590].y)), _8629.x) * _8436)) + (float3(_8629.y, float2(as_type<half2>(_1315._m0[_8590].w))) * _8442);
                int3 _8745 = min((_8049 + int3(1, 0, 0)), _8475);
                int _8762 = _8305 + ((_8745.x + (_8481 * (_8745.y + (_8485 * _8745.z)))) * 4);
                float3 _8783 = (((((float3(_8745) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _8793 = dot(_8783 * rsqrt(fast::max(dot(_8783, _8783), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                float _8799 = _8053.x * _8529;
                int _8825 = _8762 + 3;
                float _8811 = ((_8799 * _8532) * ((0.25 * (_8793 * _8793)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8825])[1u])).y > 0.5);
                int _8855 = _8762 + 1;
                int _8859 = _8762 + 2;
                float2 _8871 = float2(as_type<half2>(_1315._m0[_8762].y));
                float2 _8880 = float2(as_type<half2>(_1315._m0[_8855].x));
                float2 _8889 = float2(as_type<half2>(_1315._m0[_8855].w));
                float2 _8898 = float2(as_type<half2>(_1315._m0[_8859].z));
                float3 _8986 = (((((((float3(float2(as_type<half2>(_1315._m0[_8762].x)), _8871.x) * 0.2820949852466583251953125) + (float3(_8871.y, float2(as_type<half2>(_1315._m0[_8762].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_8762].w)), _8880.x) * _8411)) + (float3(_8880.y, float2(as_type<half2>(_1315._m0[_8855].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_8855].z)), _8889.x) * _8422)) + (float3(_8889.y, float2(as_type<half2>(_1315._m0[_8859].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_8859].y)), _8898.x) * _8436)) + (float3(_8898.y, float2(as_type<half2>(_1315._m0[_8859].w))) * _8442);
                int3 _9014 = min((_8049 + int3(0, 1, 0)), _8475);
                int _9031 = _8305 + ((_9014.x + (_8481 * (_9014.y + (_8485 * _9014.z)))) * 4);
                float3 _9052 = (((((float3(_9014) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _9062 = dot(_9052 * rsqrt(fast::max(dot(_9052, _9052), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                float _9068 = _8527 * _8053.y;
                int _9094 = _9031 + 3;
                float _9080 = ((_9068 * _8532) * ((0.25 * (_9062 * _9062)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9094])[1u])).y > 0.5);
                int _9124 = _9031 + 1;
                int _9128 = _9031 + 2;
                float2 _9140 = float2(as_type<half2>(_1315._m0[_9031].y));
                float2 _9149 = float2(as_type<half2>(_1315._m0[_9124].x));
                float2 _9158 = float2(as_type<half2>(_1315._m0[_9124].w));
                float2 _9167 = float2(as_type<half2>(_1315._m0[_9128].z));
                float3 _9255 = (((((((float3(float2(as_type<half2>(_1315._m0[_9031].x)), _9140.x) * 0.2820949852466583251953125) + (float3(_9140.y, float2(as_type<half2>(_1315._m0[_9031].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9031].w)), _9149.x) * _8411)) + (float3(_9149.y, float2(as_type<half2>(_1315._m0[_9124].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_9124].z)), _9158.x) * _8422)) + (float3(_9158.y, float2(as_type<half2>(_1315._m0[_9128].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_9128].y)), _9167.x) * _8436)) + (float3(_9167.y, float2(as_type<half2>(_1315._m0[_9128].w))) * _8442);
                int3 _9283 = min((_8049 + int3(1, 1, 0)), _8475);
                int _9300 = _8305 + ((_9283.x + (_8481 * (_9283.y + (_8485 * _9283.z)))) * 4);
                float3 _9321 = (((((float3(_9283) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _9331 = dot(_9321 * rsqrt(fast::max(dot(_9321, _9321), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                float _9337 = _8053.x * _8053.y;
                int _9363 = _9300 + 3;
                float _9349 = ((_9337 * _8532) * ((0.25 * (_9331 * _9331)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9363])[1u])).y > 0.5);
                int _9393 = _9300 + 1;
                int _9397 = _9300 + 2;
                float2 _9409 = float2(as_type<half2>(_1315._m0[_9300].y));
                float2 _9418 = float2(as_type<half2>(_1315._m0[_9393].x));
                float2 _9427 = float2(as_type<half2>(_1315._m0[_9393].w));
                float2 _9436 = float2(as_type<half2>(_1315._m0[_9397].z));
                float3 _9524 = (((((((float3(float2(as_type<half2>(_1315._m0[_9300].x)), _9409.x) * 0.2820949852466583251953125) + (float3(_9409.y, float2(as_type<half2>(_1315._m0[_9300].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9300].w)), _9418.x) * _8411)) + (float3(_9418.y, float2(as_type<half2>(_1315._m0[_9393].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_9393].z)), _9427.x) * _8422)) + (float3(_9427.y, float2(as_type<half2>(_1315._m0[_9397].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_9397].y)), _9436.x) * _8436)) + (float3(_9436.y, float2(as_type<half2>(_1315._m0[_9397].w))) * _8442);
                int3 _9552 = min((_8049 + int3(0, 0, 1)), _8475);
                int _9569 = _8305 + ((_9552.x + (_8481 * (_9552.y + (_8485 * _9552.z)))) * 4);
                float3 _9590 = (((((float3(_9552) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _9600 = dot(_9590 * rsqrt(fast::max(dot(_9590, _9590), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                int _9632 = _9569 + 3;
                float _9618 = ((_8530 * _8053.z) * ((0.25 * (_9600 * _9600)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9632])[1u])).y > 0.5);
                int _9662 = _9569 + 1;
                int _9666 = _9569 + 2;
                float2 _9678 = float2(as_type<half2>(_1315._m0[_9569].y));
                float2 _9687 = float2(as_type<half2>(_1315._m0[_9662].x));
                float2 _9696 = float2(as_type<half2>(_1315._m0[_9662].w));
                float2 _9705 = float2(as_type<half2>(_1315._m0[_9666].z));
                float3 _9793 = (((((((float3(float2(as_type<half2>(_1315._m0[_9569].x)), _9678.x) * 0.2820949852466583251953125) + (float3(_9678.y, float2(as_type<half2>(_1315._m0[_9569].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9569].w)), _9687.x) * _8411)) + (float3(_9687.y, float2(as_type<half2>(_1315._m0[_9662].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_9662].z)), _9696.x) * _8422)) + (float3(_9696.y, float2(as_type<half2>(_1315._m0[_9666].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_9666].y)), _9705.x) * _8436)) + (float3(_9705.y, float2(as_type<half2>(_1315._m0[_9666].w))) * _8442);
                float4 _8120 = (((float4((_8717 + (float3(float2(as_type<half2>(_1315._m0[_8556].x)), float2(as_type<half2>(_1315._m0[_8556].y)).x) * _8456)) * _8542, _8542) + float4((_8986 + (float3(float2(as_type<half2>(_1315._m0[_8825].x)), float2(as_type<half2>(_1315._m0[_8825].y)).x) * _8456)) * _8811, _8811)) + float4((_9255 + (float3(float2(as_type<half2>(_1315._m0[_9094].x)), float2(as_type<half2>(_1315._m0[_9094].y)).x) * _8456)) * _9080, _9080)) + float4((_9524 + (float3(float2(as_type<half2>(_1315._m0[_9363].x)), float2(as_type<half2>(_1315._m0[_9363].y)).x) * _8456)) * _9349, _9349)) + float4((_9793 + (float3(float2(as_type<half2>(_1315._m0[_9632].x)), float2(as_type<half2>(_1315._m0[_9632].y)).x) * _8456)) * _9618, _9618);
                int3 _9821 = min((_8049 + int3(1, 0, 1)), _8475);
                int _9838 = _8305 + ((_9821.x + (_8481 * (_9821.y + (_8485 * _9821.z)))) * 4);
                float3 _9859 = (((((float3(_9821) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _9869 = dot(_9859 * rsqrt(fast::max(dot(_9859, _9859), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                int _9901 = _9838 + 3;
                float _9887 = ((_8799 * _8053.z) * ((0.25 * (_9869 * _9869)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9901])[1u])).y > 0.5);
                int _9931 = _9838 + 1;
                int _9935 = _9838 + 2;
                float2 _9947 = float2(as_type<half2>(_1315._m0[_9838].y));
                float2 _9956 = float2(as_type<half2>(_1315._m0[_9931].x));
                float2 _9965 = float2(as_type<half2>(_1315._m0[_9931].w));
                float2 _9974 = float2(as_type<half2>(_1315._m0[_9935].z));
                float3 _10062 = (((((((float3(float2(as_type<half2>(_1315._m0[_9838].x)), _9947.x) * 0.2820949852466583251953125) + (float3(_9947.y, float2(as_type<half2>(_1315._m0[_9838].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9838].w)), _9956.x) * _8411)) + (float3(_9956.y, float2(as_type<half2>(_1315._m0[_9931].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_9931].z)), _9965.x) * _8422)) + (float3(_9965.y, float2(as_type<half2>(_1315._m0[_9935].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_9935].y)), _9974.x) * _8436)) + (float3(_9974.y, float2(as_type<half2>(_1315._m0[_9935].w))) * _8442);
                int3 _10090 = min((_8049 + int3(0, 1, 1)), _8475);
                int _10107 = _8305 + ((_10090.x + (_8481 * (_10090.y + (_8485 * _10090.z)))) * 4);
                float3 _10128 = (((((float3(_10090) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _10138 = dot(_10128 * rsqrt(fast::max(dot(_10128, _10128), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                int _10170 = _10107 + 3;
                float _10156 = ((_9068 * _8053.z) * ((0.25 * (_10138 * _10138)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10170])[1u])).y > 0.5);
                int _10200 = _10107 + 1;
                int _10204 = _10107 + 2;
                float2 _10216 = float2(as_type<half2>(_1315._m0[_10107].y));
                float2 _10225 = float2(as_type<half2>(_1315._m0[_10200].x));
                float2 _10234 = float2(as_type<half2>(_1315._m0[_10200].w));
                float2 _10243 = float2(as_type<half2>(_1315._m0[_10204].z));
                float3 _10331 = (((((((float3(float2(as_type<half2>(_1315._m0[_10107].x)), _10216.x) * 0.2820949852466583251953125) + (float3(_10216.y, float2(as_type<half2>(_1315._m0[_10107].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_10107].w)), _10225.x) * _8411)) + (float3(_10225.y, float2(as_type<half2>(_1315._m0[_10200].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_10200].z)), _10234.x) * _8422)) + (float3(_10234.y, float2(as_type<half2>(_1315._m0[_10204].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_10204].y)), _10243.x) * _8436)) + (float3(_10243.y, float2(as_type<half2>(_1315._m0[_10204].w))) * _8442);
                int3 _10359 = min((_8049 + int3(1)), _8475);
                int _10376 = _8305 + ((_10359.x + (_8481 * (_10359.y + (_8485 * _10359.z)))) * 4);
                float3 _10397 = (((((float3(_10359) + float3(0.5)) / _8001) * _7990) * 2.0) - _7990) - _8228;
                float _10407 = dot(_10397 * rsqrt(fast::max(dot(_10397, _10397), 1.0000000133514319600180897396058e-10)), _8328) + 1.0;
                int _10439 = _10376 + 3;
                float _10425 = ((_9337 * _8053.z) * ((0.25 * (_10407 * _10407)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10439])[1u])).y > 0.5);
                int _10469 = _10376 + 1;
                int _10473 = _10376 + 2;
                float2 _10485 = float2(as_type<half2>(_1315._m0[_10376].y));
                float2 _10494 = float2(as_type<half2>(_1315._m0[_10469].x));
                float2 _10503 = float2(as_type<half2>(_1315._m0[_10469].w));
                float2 _10512 = float2(as_type<half2>(_1315._m0[_10473].z));
                float3 _10600 = (((((((float3(float2(as_type<half2>(_1315._m0[_10376].x)), _10485.x) * 0.2820949852466583251953125) + (float3(_10485.y, float2(as_type<half2>(_1315._m0[_10376].z))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_10376].w)), _10494.x) * _8411)) + (float3(_10494.y, float2(as_type<half2>(_1315._m0[_10469].y))) * _8414)) + (float3(float2(as_type<half2>(_1315._m0[_10469].z)), _10503.x) * _8422)) + (float3(_10503.y, float2(as_type<half2>(_1315._m0[_10473].x))) * _8428)) + (float3(float2(as_type<half2>(_1315._m0[_10473].y)), _10512.x) * _8436)) + (float3(_10512.y, float2(as_type<half2>(_1315._m0[_10473].w))) * _8442);
                float4 _8159 = ((_8120 + float4((_10062 + (float3(float2(as_type<half2>(_1315._m0[_9901].x)), float2(as_type<half2>(_1315._m0[_9901].y)).x) * _8456)) * _9887, _9887)) + float4((_10331 + (float3(float2(as_type<half2>(_1315._m0[_10170].x)), float2(as_type<half2>(_1315._m0[_10170].y)).x) * _8456)) * _10156, _10156)) + float4((_10600 + (float3(float2(as_type<half2>(_1315._m0[_10439].x)), float2(as_type<half2>(_1315._m0[_10439].y)).x) * _8456)) * _10425, _10425);
                float _8163 = _8159.w;
                float3 _24170;
                if (_8163 > 9.9999997473787516355514526367188e-06)
                {
                    _24170 = mix(_23871, (fast::max(_8159.xyz, float3(0.0)) / float3(_8163)) * _8299.z, float3(_24132));
                }
                else
                {
                    _24170 = _23871;
                }
                _24169 = _24170;
            }
            _23881 = _4372 + ((_23172 * (_23871 - _23865)) * _23326);
        }
        else
        {
            _23881 = _4372;
        }
        float3 _23880;
        if (_317._m13.w > 0.5)
        {
            float2 _10638 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10666 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10638.y) * _317._m13.x) + _10638.x);
            uint _10668 = _10666 >> uint(2);
            uint _10670 = _10666 & 3u;
            uint _10674 = _3731._m0[_10668][_10670] & 65535u;
            uint _10676 = _3731._m0[_10668][_10670] >> uint(16);
            float3 _23882;
            _23882 = _23881;
            float3 _4489;
            spvUnsafeArray<float2, 3> _11084;
            spvUnsafeArray<float2, 3> _11085;
            spvUnsafeArray<float2, 3> _11297;
            spvUnsafeArray<float2, 3> _11298;
            for (uint _23878 = _10674; _23878 < (_10674 + _10676); _23882 = _4489, _23878++)
            {
                uint _10682 = _23878 / 3u;
                uint _10695 = (_3752._m0[_10682 >> uint(2)][_10682 & 3u] >> ((_23878 - (_10682 * 3u)) * 10u)) & 1023u;
                float3 _10712 = _3595._m0[_10695].xyz - in.m_3602;
                float _10715 = dot(_10712, _10712);
                float _10719 = _10715 * _3595._m0[_10695].w;
                float _10724 = fast::clamp(1.0 - (_10719 * _10719), 0.0, 1.0);
                float3 _10729 = _10712 * rsqrt(fast::max(_10715, 9.9999999392252902907785028219223e-09));
                float _10747 = fast::clamp((dot(-_10729, _3637._m0[_10695].xyz) * _3629._m0[_10695].w) + _3637._m0[_10695].w, 0.0, 1.0);
                float3 _10760 = _3629._m0[_10695].xyz * ((((_10724 * _10724) * _10747) * _10747) / fast::max(_10715, 9.9999997473787516355514526367188e-05));
                float3 _24097;
                if (_4249)
                {
                    float _24046;
                    do
                    {
                        uint _10796 = uint(_317._m21.z);
                        if (_10695 < _10796)
                        {
                            float _10818 = _317._m26[_10695].z * fast::max((_317._m15[_10695] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _10842 = _317._m15[_10695] * float4((in.m_3602 + (_4244 * (_10818 * _317._m25.x))) + (_10729 * (_10818 * _317._m25.y)), 1.0);
                            float _10844 = _10842.w;
                            if (_10844 <= 0.0)
                            {
                                _24046 = 1.0;
                                break;
                            }
                            float3 _10853 = _10842.xyz / float3(_10844);
                            float _10855 = _10853.x;
                            bool _10856 = _10855 < 0.0;
                            bool _10863;
                            if (!_10856)
                            {
                                _10863 = _10855 > 1.0;
                            }
                            else
                            {
                                _10863 = _10856;
                            }
                            bool _10870;
                            if (!_10863)
                            {
                                _10870 = _10853.y < 0.0;
                            }
                            else
                            {
                                _10870 = _10863;
                            }
                            bool _10877;
                            if (!_10870)
                            {
                                _10877 = _10853.y > 1.0;
                            }
                            else
                            {
                                _10877 = _10870;
                            }
                            bool _10884;
                            if (!_10877)
                            {
                                _10884 = _10853.z > 1.0;
                            }
                            else
                            {
                                _10884 = _10877;
                            }
                            if (_10884)
                            {
                                _24046 = 1.0;
                                break;
                            }
                            float _10890 = _10853.z;
                            float2 _11056 = _317._m22.xy * 0.5;
                            float2 _11061 = _317._m26[_10695].xy + (_10853.xy * _317._m23.zw);
                            float4 _11074 = float4(_317._m26[_10695].xy + _11056, (_317._m26[_10695].xy + _317._m23.zw) - _11056);
                            float _24045;
                            do
                            {
                                int _11100 = int(_317._m22.z);
                                if (_11100 <= 0)
                                {
                                    float2 _11110 = fast::clamp(_11061, _11074.xy, _11074.zw);
                                    _24045 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11110, _10890).xy, _10890);
                                    break;
                                }
                                float2 _11123 = (_11061 / _317._m22.xy) + float2(0.5);
                                float2 _11124 = floor(_11123);
                                float2 _11129 = _11123 - _11124;
                                float2 _11132 = _11124 - float2(0.5);
                                bool _11136 = _11100 == 1;
                                if (_11136)
                                {
                                    float2 _11139 = _11129 * 2.0;
                                    _11084[0] = float2(3.0) - _11139;
                                    _11084[1] = float2(1.0) + _11139;
                                    _11085[0] = ((float2(2.0) - _11129) / _11084[0]) - float2(1.0);
                                    _11085[1] = (_11129 / _11084[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11166 = _11129 * 3.0;
                                    _11084[0] = float2(4.0) - _11166;
                                    _11084[1] = float2(7.0);
                                    _11084[2] = float2(1.0) + _11166;
                                    _11085[0] = ((float2(3.0) - (_11129 * 2.0)) / _11084[0]) - float2(2.0);
                                    _11085[1] = (float2(3.0) + _11129) / _11084[1];
                                    _11085[2] = (_11129 / _11084[2]) + float2(2.0);
                                }
                                int _24285 = _11136 ? 2 : 3;
                                int _24035;
                                float _24038;
                                _24038 = 0.0;
                                _24035 = 0;
                                float _24044;
                                for (; _24035 < _24285; _24038 = _24044, _24035++)
                                {
                                    _24044 = _24038;
                                    for (int _24041 = 0; _24041 < _24285; )
                                    {
                                        _24044 += ((_11084[_24041].x * _11084[_24035].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11132 + float2(_11085[_24041].x, _11085[_24035].y)), _11074.xy, _11074.zw), _10890).xy, _10890));
                                        _24041++;
                                        continue;
                                    }
                                }
                                _24045 = _24038 * (_11136 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24046 = _24045;
                            break;
                        }
                        uint _10900 = _10695 - _10796;
                        if (_10900 >= uint(_317._m21.w))
                        {
                            _24046 = 1.0;
                            break;
                        }
                        float _10921 = _317._m27[_10900].w * length(in.m_3602 - _317._m27[_10900].xyz);
                        float3 _10939 = ((in.m_3602 + (_4244 * (_10921 * _317._m25.x))) + (_10729 * (_10921 * _317._m25.y))) - _317._m27[_10900].xyz;
                        float3 _10941 = abs(_10939);
                        float _10943 = _10941.x;
                        float _10945 = _10941.y;
                        bool _10946 = _10943 >= _10945;
                        bool _10954;
                        if (_10946)
                        {
                            _10954 = _10943 >= _10941.z;
                        }
                        else
                        {
                            _10954 = _10946;
                        }
                        float _24020;
                        int _24022;
                        if (_10954)
                        {
                            _24022 = (_10939.x > 0.0) ? 0 : 1;
                            _24020 = _10943;
                        }
                        else
                        {
                            float _10966 = _10941.z;
                            bool _10967 = _10945 >= _10966;
                            int _24023;
                            if (_10967)
                            {
                                _24023 = (_10939.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24023 = (_10939.z > 0.0) ? 4 : 5;
                            }
                            _24022 = _24023;
                            _24020 = _10967 ? _10945 : _10966;
                        }
                        if (_24020 <= 0.0)
                        {
                            _24046 = 1.0;
                            break;
                        }
                        float2 _11004 = float2(dot(_10939, _995[_24022]), dot(_10939, _1004[_24022])) / float2(_24020 * _317._m24.z);
                        float _11011 = _317._m28[_10900].z + (_317._m28[_10900].w / _24020);
                        if (_11011 > 1.0)
                        {
                            _24046 = 1.0;
                            break;
                        }
                        float2 _11029 = _317._m28[_10900].xy + (float2(float(spvSMod(_24022, 3)), float(_24022 / 3)) * _317._m24.xy);
                        float2 _11269 = _317._m22.xy * 0.5;
                        float2 _11274 = _11029 + (float2(0.5 + (0.5 * _11004.x), 0.5 - (0.5 * _11004.y)) * _317._m24.xy);
                        float4 _11287 = float4(_11029 + _11269, (_11029 + _317._m24.xy) - _11269);
                        float _24034;
                        do
                        {
                            int _11313 = int(_317._m22.z);
                            if (_11313 <= 0)
                            {
                                _24034 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11274, _11287.xy, _11287.zw), _11011).xy, _11011);
                                break;
                            }
                            float2 _11336 = (_11274 / _317._m22.xy) + float2(0.5);
                            float2 _11337 = floor(_11336);
                            float2 _11342 = _11336 - _11337;
                            float2 _11345 = _11337 - float2(0.5);
                            bool _11349 = _11313 == 1;
                            if (_11349)
                            {
                                float2 _11352 = _11342 * 2.0;
                                _11297[0] = float2(3.0) - _11352;
                                _11297[1] = float2(1.0) + _11352;
                                _11298[0] = ((float2(2.0) - _11342) / _11297[0]) - float2(1.0);
                                _11298[1] = (_11342 / _11297[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11379 = _11342 * 3.0;
                                _11297[0] = float2(4.0) - _11379;
                                _11297[1] = float2(7.0);
                                _11297[2] = float2(1.0) + _11379;
                                _11298[0] = ((float2(3.0) - (_11342 * 2.0)) / _11297[0]) - float2(2.0);
                                _11298[1] = (float2(3.0) + _11342) / _11297[1];
                                _11298[2] = (_11342 / _11297[2]) + float2(2.0);
                            }
                            int _24288 = _11349 ? 2 : 3;
                            int _24024;
                            float _24027;
                            _24027 = 0.0;
                            _24024 = 0;
                            float _24033;
                            for (; _24024 < _24288; _24027 = _24033, _24024++)
                            {
                                _24033 = _24027;
                                for (int _24030 = 0; _24030 < _24288; )
                                {
                                    _24033 += ((_11297[_24030].x * _11297[_24024].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11345 + float2(_11298[_24030].x, _11298[_24024].y)), _11287.xy, _11287.zw), _11011).xy, _11011));
                                    _24030++;
                                    continue;
                                }
                            }
                            _24034 = _24027 * (_11349 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24046 = _24034;
                        break;
                    } while(false);
                    _24097 = _10760 * _24046;
                }
                else
                {
                    _24097 = _10760;
                }
                float _4460 = dot(_23186, _10729);
                _4489 = _23882 + (((_23172 * fast::max(_4460, 0.0)) * _24097) + (_24097 * ((powr(fast::max(dot(_23186, fast::normalize(_10729 + _4233)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4460))));
            }
            _23880 = _23882;
        }
        else
        {
            _23880 = _23881;
        }
        _23879 = _23880;
    }
    else
    {
        float4 _23061;
        if (_3987)
        {
            float4 _23045;
            if (_22491.x > 0.0)
            {
                _23045 = _4498.sample(_2567, _22507, gradient2d(_22523.xy, _22523.zw)) * _22491.x;
            }
            else
            {
                _23045 = float4(0.0);
            }
            float4 _23059;
            if (_22491.y > 0.0)
            {
                _23059 = _23045 + (_4498.sample(_2567, _22545, gradient2d(_22562.xy, _22562.zw)) * _22491.y);
            }
            else
            {
                _23059 = _23045;
            }
            float4 _23060;
            if (_22491.z > 0.0)
            {
                _23060 = _23059 + (_4498.sample(_2567, _22586, gradient2d(_22605.xy, _22605.zw)) * _22491.z);
            }
            else
            {
                _23060 = _23059;
            }
            _23061 = _23060;
        }
        else
        {
            _23061 = _4498.sample(_2567, _3983);
        }
        float _4517 = fast::clamp((_2910._m4.x * _23061.z) * in.m_4513.y, 0.0, 1.0);
        float _4528 = fast::clamp((_2910._m4.y * _23061.y) * in.m_4513.x, 0.04500000178813934326171875, 1.0);
        float _23164;
        float _23177;
        if (_23076 > 0.0)
        {
            _23177 = mix(_4517, _23127.y, _23076);
            _23164 = mix(_4528, fast::max(_23127.x, 0.04500000178813934326171875), _23076);
        }
        else
        {
            _23177 = _4517;
            _23164 = _4528;
        }
        float _4547 = _23164 * _23164;
        float3 _4552 = _23172 * (1.0 - _23177);
        float3 _4558 = mix(float3(0.039999999105930328369140625), _23172, float3(_23177));
        bool _4562 = _22623 > 0.0;
        float3 _23213;
        if (_4562)
        {
            float3 _4567 = dfdx(in.m_3602);
            float3 _4569 = dfdy(in.m_3602);
            float3 _4570 = cross(_4567, _4569);
            float3 _23214;
            if (dot(_4570, _4570) > 9.9999996826552253889678874634872e-21)
            {
                _23214 = fast::normalize((fast::normalize(_4570) * ((dot(_4570, _4233) < 0.0) ? (-1.0) : 1.0)) + (_23186 - _4083));
            }
            else
            {
                _23214 = _23186;
            }
            _23213 = _23214;
        }
        else
        {
            _23213 = _23186;
        }
        float _4596 = fast::max(dot(_23213, _4233), 9.9999997473787516355514526367188e-05);
        float _4605 = dot(_23213, _4226);
        float _4606 = fast::clamp(_4605, 0.0, 1.0);
        float _4611 = fast::clamp(dot(_23213, _4238), 0.0, 1.0);
        float _4616 = fast::clamp(dot(_4233, _4238), 0.0, 1.0);
        float _23217;
        float _23218;
        if (_4562)
        {
            _23218 = fast::max(_4596, 0.5);
            _23217 = fast::max(_4616, 0.5);
        }
        else
        {
            _23218 = _4596;
            _23217 = _4616;
        }
        float3 _11542 = float3(1.0) - _4558;
        float3 _11545 = _4558 + (_11542 * powr(1.0 - _23217, 5.0));
        float _11552 = _4547 * _4547;
        float _11557 = _11552 - 1.0;
        float _11559 = ((_4611 * _4611) * _11557) + 1.0;
        float _11579 = 1.0 - _11552;
        float _11583 = sqrt(((_23218 * _23218) * _11579) + _11552);
        float3 _4662 = (((((float3(1.0) - _11545) * _4552) * fast::clamp(dot(_23186, _4226), 0.0, 1.0)) + (((_11545 * ((_11552 / ((3.1415927410125732421875 * _11559) * _11559)) * (0.5 / fast::max((_4606 * _11583) + (_23218 * sqrt(((_4606 * _4606) * _11579) + _11552)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4606)) * _4275) * _23228;
        float3 _23340;
        if (_4562)
        {
            _23340 = _4662 + (((((_4552 * _4275) * _23228) * _22623) * fast::clamp(-_4605, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4233, _4226), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23340 = _4662;
        }
        bool _4697 = _317._m29.x > 0.5;
        float3 _23262;
        float2 _23286;
        float3 _23298;
        if (_4697)
        {
            float4 _11616 = _2666.sample(_2668, (((float2(_23218, _23164) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11675 = (_317._m29.z * _23186.x) - (_317._m29.w * _23186.z);
            float _11688 = (_317._m29.w * _23186.x) + (_317._m29.z * _23186.z);
            float _11706 = 1.09254801273345947265625 * _11675;
            spvUnsafeArray<float, 9> _20789 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23186.y, 0.48860299587249755859375 * _11688, 0.48860299587249755859375 * _11675, _11706 * _23186.y, (1.09254801273345947265625 * _23186.y) * _11688, 0.3153919875621795654296875 * (((3.0 * _11688) * _11688) - 1.0), _11706 * _11688, 0.546274006366729736328125 * ((_11675 * _11675) - (_23186.y * _23186.y)) });
            spvUnsafeArray<float, 9> _11620 = _20789;
            float3 _23244;
            _23244 = float3(0.0);
            for (int _23243 = 0; _23243 < 9; )
            {
                _23244 += (_2565.read(uint2((int2(496, 256) + int2(_23243, 0))), 0).xyz * _11620[_23243]);
                _23243++;
                continue;
            }
            float3 _4714 = reflect(-_4233, _23213);
            float _11801 = _4714.x;
            float _11806 = _4714.z;
            float2 _11838 = float2((precise::atan2((_317._m29.z * _11801) - (_317._m29.w * _11806), -((_317._m29.w * _11801) + (_317._m29.z * _11806))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4714.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11770 = _23164 * 5.0;
            int _11773 = min(int(_11770), 4);
            float2 _11859 = (_11838 * float2(_2622[_11773].zw)) - float2(0.5);
            float2 _11861 = floor(_11859);
            float2 _11864 = _11859 - _11861;
            int _11867 = int(_11861.x);
            int _11870 = int(_11861.y);
            int _23247;
            if (_11867 < 0)
            {
                _23247 = _11867 + _2622[_11773].z;
            }
            else
            {
                _23247 = _11867;
            }
            int _23248;
            if (_23247 >= _2622[_11773].z)
            {
                _23248 = _23247 - _2622[_11773].z;
            }
            else
            {
                _23248 = _23247;
            }
            int _11890 = _23248 + 1;
            int _24289 = (_11890 == _2622[_11773].z) ? 0 : _11890;
            int _11905 = min((_11870 + 1), (_2622[_11773].w - 1));
            int _11907 = max(_11870, 0);
            float3 _11960 = float3(_11864.x);
            int _11780 = _11773 + 1;
            float2 _11992 = (_11838 * float2(_2622[_11780].zw)) - float2(0.5);
            float2 _11994 = floor(_11992);
            float2 _11997 = _11992 - _11994;
            int _12000 = int(_11994.x);
            int _12003 = int(_11994.y);
            int _23254;
            if (_12000 < 0)
            {
                _23254 = _12000 + _2622[_11780].z;
            }
            else
            {
                _23254 = _12000;
            }
            int _23255;
            if (_23254 >= _2622[_11780].z)
            {
                _23255 = _23254 - _2622[_11780].z;
            }
            else
            {
                _23255 = _23254;
            }
            int _12023 = _23255 + 1;
            int _24290 = (_12023 == _2622[_11780].z) ? 0 : _12023;
            int _12038 = min((_12003 + 1), (_2622[_11780].w - 1));
            int _12040 = max(_12003, 0);
            float3 _12093 = float3(_11997.x);
            float3 _11795 = mix(mix(mix(_2565.read(uint2((_2622[_11773].xy + int2(_23248, _11907))), 0).xyz, _2565.read(uint2((_2622[_11773].xy + int2(_24289, _11907))), 0).xyz, _11960), mix(_2565.read(uint2((_2622[_11773].xy + int2(_23248, _11905))), 0).xyz, _2565.read(uint2((_2622[_11773].xy + int2(_24289, _11905))), 0).xyz, _11960), float3(_11864.y)), mix(mix(_2565.read(uint2((_2622[_11780].xy + int2(_23255, _12040))), 0).xyz, _2565.read(uint2((_2622[_11780].xy + int2(_24290, _12040))), 0).xyz, _12093), mix(_2565.read(uint2((_2622[_11780].xy + int2(_23255, _12038))), 0).xyz, _2565.read(uint2((_2622[_11780].xy + int2(_24290, _12038))), 0).xyz, _12093), float3(_11997.y)), float3(_11770 - float(_11773))) * _317._m29.y;
            _23298 = fast::max(_23244, float3(0.0)) * _317._m29.y;
            _23286 = _11616.xy;
            _23262 = _11795;
        }
        else
        {
            float4 _12111 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23164) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12113 = _12111.x;
            float3 _12148 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23186.y * 0.5) + 0.5)) * _317._m8.w;
            _23298 = _12148;
            _23286 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12113 * _12113, exp2((-9.27999973297119140625) * _23218)) * _12113) + _12111.y)) + _12111.zw;
            _23262 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4233, _23213).y * 0.5) + 0.5)) * _317._m8.w, _12148, float3(_23164));
        }
        bool _4746;
        if (_4279)
        {
            _4746 = _317._m33.z > 0.5;
        }
        else
        {
            _4746 = _4279;
        }
        float3 _23307;
        if (_4746)
        {
            float3 _23283;
            do
            {
                float _12227 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4244, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23164));
                if (_12227 <= 0.0)
                {
                    _23283 = _23262;
                    break;
                }
                float4 _12252 = _317._m30 * float4(in.m_3602 + ((_23186 - (_317._m31.xyz * dot(_23186, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12265 = ((float2(_12252.x, -_12252.y) / float2(_12252.w)) * 0.5) + float2(0.5);
                float _12269 = _317._m32.z * _23164;
                float3 _23281;
                float _23282;
                _23282 = 0.0;
                _23281 = float3(0.0);
                for (int _23280 = 0; _23280 < 12; )
                {
                    float _12276 = float(_23280);
                    float _12284 = _12276 * 2.3999631404876708984375;
                    float2 _12296 = _12265 + (float2(cos(_12284) * _317._m33.y, sin(_12284)) * (sqrt((_12276 + 0.5) * 0.083333335816860198974609375) * _12269));
                    float2 _12301 = fast::min(_12296, float2(1.0) - _12296);
                    float _12307 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12301.x, _12301.y));
                    float4 _12315 = _3916.sample(_2567, fast::clamp(_12296, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12317 = _12315.xyz;
                    _23282 += (_12315.w * _12307);
                    _23281 += ((_12317 / (float3(1.0) - fast::min(_12317, float3(0.99500000476837158203125)))) * _12307);
                    _23280++;
                    continue;
                }
                _23283 = mix(_23262, (_23281 * float3(0.083333335816860198974609375)) + (_23262 * (1.0 - (_23282 * 0.083333335816860198974609375))), float3(_12227));
                break;
            } while(false);
            _23307 = _23283;
        }
        else
        {
            _23307 = _23262;
        }
        float3 _4766 = (_4558 * _23286.x) + float3(_23286.y);
        float3 _4771 = (float3(1.0) - _4766) * _4552;
        float3 _4782 = _23340 + (((_4771 * _23298) + (_4766 * _23307)) * _23326);
        float3 _23813;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23348;
            if (_317._m34.y > 0.5)
            {
                int _12473 = int(_317._m34.y);
                int _12476 = int(_317._m34.x);
                float3 _23347;
                _23347 = _23298;
                float3 _24139;
                for (int _23346 = 0; _23346 < _12473; _23347 = _24139, _23346++)
                {
                    int _12488 = 8 * (_12476 + _23346);
                    float4 _12697 = as_type<float4>(_1315._m0[_12488 + 3]);
                    float4 _12741 = as_type<float4>(_1315._m0[_12488]);
                    float4 _12747 = as_type<float4>(_1315._m0[_12488 + 1]);
                    float4 _12753 = as_type<float4>(_1315._m0[_12488 + 2]);
                    float3 _12715 = _12741.xyz;
                    float _12719 = _12741.w;
                    float3 _12722 = _12747.xyz;
                    float _12726 = _12747.w;
                    float3 _12729 = _12753.xyz;
                    float _12733 = _12753.w;
                    float3 _12735 = float3(dot(_12715, in.m_3602) + _12719, dot(_12722, in.m_3602) + _12726, dot(_12729, in.m_3602) + _12733);
                    float3 _12497 = _12697.xyz;
                    float _12499 = _12697.w;
                    float _23847;
                    do
                    {
                        float3 _12765 = _12497 - abs(_12735);
                        float _12773 = fast::min(_12765.x, fast::min(_12765.y, _12765.z));
                        if (_12773 <= 0.0)
                        {
                            _23847 = 0.0;
                            break;
                        }
                        if (_12499 <= 0.0)
                        {
                            _23847 = 1.0;
                            break;
                        }
                        float _12785 = fast::min(_12773 / _12499, 1.0);
                        _23847 = (_12785 * _12785) * (3.0 - (2.0 * _12785));
                        break;
                    } while(false);
                    if (_23847 <= 0.0)
                    {
                        _24139 = _23347;
                        continue;
                    }
                    float3 _12508 = as_type<float4>(_1315._m0[_12488 + 4]).xyz;
                    float4 _12806 = as_type<float4>(_1315._m0[_12488 + 5]);
                    int _12812 = int(((device uint*)&_1315._m0[_12488 + 6])[0u]);
                    float _12822 = dot(_12715, _23186);
                    float _12828 = dot(_12722, _23186);
                    float _12834 = dot(_12729, _23186);
                    float3 _12835 = float3(_12822, _12828, _12834);
                    float3 _12528 = (in.m_3602 + (_23186 * _12806.x)) + (_4233 * _12806.y);
                    float3 _12547 = fast::clamp((((float3(dot(_12715, _12528) + _12719, dot(_12722, _12528) + _12726, dot(_12729, _12528) + _12733) + _12497) / fast::max(_12497 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12508) - float3(0.5), float3(0.0), _12508 - float3(1.0));
                    int3 _12549 = int3(_12508);
                    int3 _12556 = min(int3(_12547), max((_12549 - int3(2)), int3(0)));
                    float3 _12560 = _12547 - float3(_12556);
                    float _12915 = 0.48860299587249755859375 * _12828;
                    float _12918 = 0.48860299587249755859375 * _12834;
                    float _12921 = 0.48860299587249755859375 * _12822;
                    float _12926 = 1.09254801273345947265625 * _12822;
                    float _12929 = _12926 * _12828;
                    float _12935 = (1.09254801273345947265625 * _12828) * _12834;
                    float _12943 = 0.3153919875621795654296875 * (((3.0 * _12834) * _12834) - 1.0);
                    float _12949 = _12926 * _12834;
                    float _12963 = 0.546274006366729736328125 * ((_12822 * _12822) - (_12828 * _12828));
                    int3 _12982 = _12549 - int3(1);
                    int3 _12983 = min(_12556, _12982);
                    int _12988 = _12549.x;
                    int _12992 = _12549.y;
                    int _13000 = _12812 + ((_12983.x + (_12988 * (_12983.y + (_12992 * _12983.z)))) * 4);
                    float3 _13003 = float3(1.0) - _12560;
                    float3 _13021 = (((((float3(_12983) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _13031 = dot(_13021 * rsqrt(fast::max(dot(_13021, _13021), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    float _13034 = _13003.x;
                    float _13036 = _13003.y;
                    float _13037 = _13034 * _13036;
                    float _13039 = _13003.z;
                    int _13063 = _13000 + 3;
                    float _13049 = ((_13037 * _13039) * ((0.25 * (_13031 * _13031)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13063])[1u])).y > 0.5);
                    int _13093 = _13000 + 1;
                    int _13097 = _13000 + 2;
                    float2 _13109 = float2(as_type<half2>(_1315._m0[_13000].y));
                    float2 _13118 = float2(as_type<half2>(_1315._m0[_13093].x));
                    float2 _13127 = float2(as_type<half2>(_1315._m0[_13093].w));
                    float2 _13136 = float2(as_type<half2>(_1315._m0[_13097].z));
                    float3 _13224 = (((((((float3(float2(as_type<half2>(_1315._m0[_13000].x)), _13109.x) * 0.2820949852466583251953125) + (float3(_13109.y, float2(as_type<half2>(_1315._m0[_13000].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13000].w)), _13118.x) * _12918)) + (float3(_13118.y, float2(as_type<half2>(_1315._m0[_13093].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_13093].z)), _13127.x) * _12929)) + (float3(_13127.y, float2(as_type<half2>(_1315._m0[_13097].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_13097].y)), _13136.x) * _12943)) + (float3(_13136.y, float2(as_type<half2>(_1315._m0[_13097].w))) * _12949);
                    int3 _13252 = min((_12556 + int3(1, 0, 0)), _12982);
                    int _13269 = _12812 + ((_13252.x + (_12988 * (_13252.y + (_12992 * _13252.z)))) * 4);
                    float3 _13290 = (((((float3(_13252) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _13300 = dot(_13290 * rsqrt(fast::max(dot(_13290, _13290), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    float _13306 = _12560.x * _13036;
                    int _13332 = _13269 + 3;
                    float _13318 = ((_13306 * _13039) * ((0.25 * (_13300 * _13300)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13332])[1u])).y > 0.5);
                    int _13362 = _13269 + 1;
                    int _13366 = _13269 + 2;
                    float2 _13378 = float2(as_type<half2>(_1315._m0[_13269].y));
                    float2 _13387 = float2(as_type<half2>(_1315._m0[_13362].x));
                    float2 _13396 = float2(as_type<half2>(_1315._m0[_13362].w));
                    float2 _13405 = float2(as_type<half2>(_1315._m0[_13366].z));
                    float3 _13493 = (((((((float3(float2(as_type<half2>(_1315._m0[_13269].x)), _13378.x) * 0.2820949852466583251953125) + (float3(_13378.y, float2(as_type<half2>(_1315._m0[_13269].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13269].w)), _13387.x) * _12918)) + (float3(_13387.y, float2(as_type<half2>(_1315._m0[_13362].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_13362].z)), _13396.x) * _12929)) + (float3(_13396.y, float2(as_type<half2>(_1315._m0[_13366].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_13366].y)), _13405.x) * _12943)) + (float3(_13405.y, float2(as_type<half2>(_1315._m0[_13366].w))) * _12949);
                    int3 _13521 = min((_12556 + int3(0, 1, 0)), _12982);
                    int _13538 = _12812 + ((_13521.x + (_12988 * (_13521.y + (_12992 * _13521.z)))) * 4);
                    float3 _13559 = (((((float3(_13521) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _13569 = dot(_13559 * rsqrt(fast::max(dot(_13559, _13559), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    float _13575 = _13034 * _12560.y;
                    int _13601 = _13538 + 3;
                    float _13587 = ((_13575 * _13039) * ((0.25 * (_13569 * _13569)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13601])[1u])).y > 0.5);
                    int _13631 = _13538 + 1;
                    int _13635 = _13538 + 2;
                    float2 _13647 = float2(as_type<half2>(_1315._m0[_13538].y));
                    float2 _13656 = float2(as_type<half2>(_1315._m0[_13631].x));
                    float2 _13665 = float2(as_type<half2>(_1315._m0[_13631].w));
                    float2 _13674 = float2(as_type<half2>(_1315._m0[_13635].z));
                    float3 _13762 = (((((((float3(float2(as_type<half2>(_1315._m0[_13538].x)), _13647.x) * 0.2820949852466583251953125) + (float3(_13647.y, float2(as_type<half2>(_1315._m0[_13538].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13538].w)), _13656.x) * _12918)) + (float3(_13656.y, float2(as_type<half2>(_1315._m0[_13631].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_13631].z)), _13665.x) * _12929)) + (float3(_13665.y, float2(as_type<half2>(_1315._m0[_13635].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_13635].y)), _13674.x) * _12943)) + (float3(_13674.y, float2(as_type<half2>(_1315._m0[_13635].w))) * _12949);
                    int3 _13790 = min((_12556 + int3(1, 1, 0)), _12982);
                    int _13807 = _12812 + ((_13790.x + (_12988 * (_13790.y + (_12992 * _13790.z)))) * 4);
                    float3 _13828 = (((((float3(_13790) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _13838 = dot(_13828 * rsqrt(fast::max(dot(_13828, _13828), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    float _13844 = _12560.x * _12560.y;
                    int _13870 = _13807 + 3;
                    float _13856 = ((_13844 * _13039) * ((0.25 * (_13838 * _13838)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13870])[1u])).y > 0.5);
                    int _13900 = _13807 + 1;
                    int _13904 = _13807 + 2;
                    float2 _13916 = float2(as_type<half2>(_1315._m0[_13807].y));
                    float2 _13925 = float2(as_type<half2>(_1315._m0[_13900].x));
                    float2 _13934 = float2(as_type<half2>(_1315._m0[_13900].w));
                    float2 _13943 = float2(as_type<half2>(_1315._m0[_13904].z));
                    float3 _14031 = (((((((float3(float2(as_type<half2>(_1315._m0[_13807].x)), _13916.x) * 0.2820949852466583251953125) + (float3(_13916.y, float2(as_type<half2>(_1315._m0[_13807].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13807].w)), _13925.x) * _12918)) + (float3(_13925.y, float2(as_type<half2>(_1315._m0[_13900].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_13900].z)), _13934.x) * _12929)) + (float3(_13934.y, float2(as_type<half2>(_1315._m0[_13904].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_13904].y)), _13943.x) * _12943)) + (float3(_13943.y, float2(as_type<half2>(_1315._m0[_13904].w))) * _12949);
                    int3 _14059 = min((_12556 + int3(0, 0, 1)), _12982);
                    int _14076 = _12812 + ((_14059.x + (_12988 * (_14059.y + (_12992 * _14059.z)))) * 4);
                    float3 _14097 = (((((float3(_14059) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _14107 = dot(_14097 * rsqrt(fast::max(dot(_14097, _14097), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    int _14139 = _14076 + 3;
                    float _14125 = ((_13037 * _12560.z) * ((0.25 * (_14107 * _14107)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14139])[1u])).y > 0.5);
                    int _14169 = _14076 + 1;
                    int _14173 = _14076 + 2;
                    float2 _14185 = float2(as_type<half2>(_1315._m0[_14076].y));
                    float2 _14194 = float2(as_type<half2>(_1315._m0[_14169].x));
                    float2 _14203 = float2(as_type<half2>(_1315._m0[_14169].w));
                    float2 _14212 = float2(as_type<half2>(_1315._m0[_14173].z));
                    float3 _14300 = (((((((float3(float2(as_type<half2>(_1315._m0[_14076].x)), _14185.x) * 0.2820949852466583251953125) + (float3(_14185.y, float2(as_type<half2>(_1315._m0[_14076].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14076].w)), _14194.x) * _12918)) + (float3(_14194.y, float2(as_type<half2>(_1315._m0[_14169].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_14169].z)), _14203.x) * _12929)) + (float3(_14203.y, float2(as_type<half2>(_1315._m0[_14173].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_14173].y)), _14212.x) * _12943)) + (float3(_14212.y, float2(as_type<half2>(_1315._m0[_14173].w))) * _12949);
                    float4 _12627 = (((float4((_13224 + (float3(float2(as_type<half2>(_1315._m0[_13063].x)), float2(as_type<half2>(_1315._m0[_13063].y)).x) * _12963)) * _13049, _13049) + float4((_13493 + (float3(float2(as_type<half2>(_1315._m0[_13332].x)), float2(as_type<half2>(_1315._m0[_13332].y)).x) * _12963)) * _13318, _13318)) + float4((_13762 + (float3(float2(as_type<half2>(_1315._m0[_13601].x)), float2(as_type<half2>(_1315._m0[_13601].y)).x) * _12963)) * _13587, _13587)) + float4((_14031 + (float3(float2(as_type<half2>(_1315._m0[_13870].x)), float2(as_type<half2>(_1315._m0[_13870].y)).x) * _12963)) * _13856, _13856)) + float4((_14300 + (float3(float2(as_type<half2>(_1315._m0[_14139].x)), float2(as_type<half2>(_1315._m0[_14139].y)).x) * _12963)) * _14125, _14125);
                    int3 _14328 = min((_12556 + int3(1, 0, 1)), _12982);
                    int _14345 = _12812 + ((_14328.x + (_12988 * (_14328.y + (_12992 * _14328.z)))) * 4);
                    float3 _14366 = (((((float3(_14328) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _14376 = dot(_14366 * rsqrt(fast::max(dot(_14366, _14366), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    int _14408 = _14345 + 3;
                    float _14394 = ((_13306 * _12560.z) * ((0.25 * (_14376 * _14376)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14408])[1u])).y > 0.5);
                    int _14438 = _14345 + 1;
                    int _14442 = _14345 + 2;
                    float2 _14454 = float2(as_type<half2>(_1315._m0[_14345].y));
                    float2 _14463 = float2(as_type<half2>(_1315._m0[_14438].x));
                    float2 _14472 = float2(as_type<half2>(_1315._m0[_14438].w));
                    float2 _14481 = float2(as_type<half2>(_1315._m0[_14442].z));
                    float3 _14569 = (((((((float3(float2(as_type<half2>(_1315._m0[_14345].x)), _14454.x) * 0.2820949852466583251953125) + (float3(_14454.y, float2(as_type<half2>(_1315._m0[_14345].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14345].w)), _14463.x) * _12918)) + (float3(_14463.y, float2(as_type<half2>(_1315._m0[_14438].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_14438].z)), _14472.x) * _12929)) + (float3(_14472.y, float2(as_type<half2>(_1315._m0[_14442].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_14442].y)), _14481.x) * _12943)) + (float3(_14481.y, float2(as_type<half2>(_1315._m0[_14442].w))) * _12949);
                    int3 _14597 = min((_12556 + int3(0, 1, 1)), _12982);
                    int _14614 = _12812 + ((_14597.x + (_12988 * (_14597.y + (_12992 * _14597.z)))) * 4);
                    float3 _14635 = (((((float3(_14597) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _14645 = dot(_14635 * rsqrt(fast::max(dot(_14635, _14635), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    int _14677 = _14614 + 3;
                    float _14663 = ((_13575 * _12560.z) * ((0.25 * (_14645 * _14645)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14677])[1u])).y > 0.5);
                    int _14707 = _14614 + 1;
                    int _14711 = _14614 + 2;
                    float2 _14723 = float2(as_type<half2>(_1315._m0[_14614].y));
                    float2 _14732 = float2(as_type<half2>(_1315._m0[_14707].x));
                    float2 _14741 = float2(as_type<half2>(_1315._m0[_14707].w));
                    float2 _14750 = float2(as_type<half2>(_1315._m0[_14711].z));
                    float3 _14838 = (((((((float3(float2(as_type<half2>(_1315._m0[_14614].x)), _14723.x) * 0.2820949852466583251953125) + (float3(_14723.y, float2(as_type<half2>(_1315._m0[_14614].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14614].w)), _14732.x) * _12918)) + (float3(_14732.y, float2(as_type<half2>(_1315._m0[_14707].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_14707].z)), _14741.x) * _12929)) + (float3(_14741.y, float2(as_type<half2>(_1315._m0[_14711].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_14711].y)), _14750.x) * _12943)) + (float3(_14750.y, float2(as_type<half2>(_1315._m0[_14711].w))) * _12949);
                    int3 _14866 = min((_12556 + int3(1)), _12982);
                    int _14883 = _12812 + ((_14866.x + (_12988 * (_14866.y + (_12992 * _14866.z)))) * 4);
                    float3 _14904 = (((((float3(_14866) + float3(0.5)) / _12508) * _12497) * 2.0) - _12497) - _12735;
                    float _14914 = dot(_14904 * rsqrt(fast::max(dot(_14904, _14904), 1.0000000133514319600180897396058e-10)), _12835) + 1.0;
                    int _14946 = _14883 + 3;
                    float _14932 = ((_13844 * _12560.z) * ((0.25 * (_14914 * _14914)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14946])[1u])).y > 0.5);
                    int _14976 = _14883 + 1;
                    int _14980 = _14883 + 2;
                    float2 _14992 = float2(as_type<half2>(_1315._m0[_14883].y));
                    float2 _15001 = float2(as_type<half2>(_1315._m0[_14976].x));
                    float2 _15010 = float2(as_type<half2>(_1315._m0[_14976].w));
                    float2 _15019 = float2(as_type<half2>(_1315._m0[_14980].z));
                    float3 _15107 = (((((((float3(float2(as_type<half2>(_1315._m0[_14883].x)), _14992.x) * 0.2820949852466583251953125) + (float3(_14992.y, float2(as_type<half2>(_1315._m0[_14883].z))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14883].w)), _15001.x) * _12918)) + (float3(_15001.y, float2(as_type<half2>(_1315._m0[_14976].y))) * _12921)) + (float3(float2(as_type<half2>(_1315._m0[_14976].z)), _15010.x) * _12929)) + (float3(_15010.y, float2(as_type<half2>(_1315._m0[_14980].x))) * _12935)) + (float3(float2(as_type<half2>(_1315._m0[_14980].y)), _15019.x) * _12943)) + (float3(_15019.y, float2(as_type<half2>(_1315._m0[_14980].w))) * _12949);
                    float4 _12666 = ((_12627 + float4((_14569 + (float3(float2(as_type<half2>(_1315._m0[_14408].x)), float2(as_type<half2>(_1315._m0[_14408].y)).x) * _12963)) * _14394, _14394)) + float4((_14838 + (float3(float2(as_type<half2>(_1315._m0[_14677].x)), float2(as_type<half2>(_1315._m0[_14677].y)).x) * _12963)) * _14663, _14663)) + float4((_15107 + (float3(float2(as_type<half2>(_1315._m0[_14946].x)), float2(as_type<half2>(_1315._m0[_14946].y)).x) * _12963)) * _14932, _14932);
                    float _12670 = _12666.w;
                    float3 _24140;
                    if (_12670 > 9.9999997473787516355514526367188e-06)
                    {
                        _24140 = mix(_23347, (fast::max(_12666.xyz, float3(0.0)) / float3(_12670)) * _12806.z, float3(_23847));
                    }
                    else
                    {
                        _24140 = _23347;
                    }
                    _24139 = _24140;
                }
                _23348 = _23347;
            }
            else
            {
                _23348 = _23298;
            }
            float3 _23576;
            if (_317._m34.x > 0.5)
            {
                float3 _23385;
                if (_4697)
                {
                    float3 _4827 = reflect(-_4233, _23213);
                    float _15172 = _4827.x;
                    float _15177 = _4827.z;
                    float2 _15209 = float2((precise::atan2((_317._m29.z * _15172) - (_317._m29.w * _15177), -((_317._m29.w * _15172) + (_317._m29.z * _15177))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4827.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15141 = _23164 * 5.0;
                    int _15144 = min(int(_15141), 4);
                    float2 _15230 = (_15209 * float2(_2622[_15144].zw)) - float2(0.5);
                    float2 _15232 = floor(_15230);
                    float2 _15235 = _15230 - _15232;
                    int _15238 = int(_15232.x);
                    int _15241 = int(_15232.y);
                    int _23371;
                    if (_15238 < 0)
                    {
                        _23371 = _15238 + _2622[_15144].z;
                    }
                    else
                    {
                        _23371 = _15238;
                    }
                    int _23372;
                    if (_23371 >= _2622[_15144].z)
                    {
                        _23372 = _23371 - _2622[_15144].z;
                    }
                    else
                    {
                        _23372 = _23371;
                    }
                    int _15261 = _23372 + 1;
                    int _24291 = (_15261 == _2622[_15144].z) ? 0 : _15261;
                    int _15276 = min((_15241 + 1), (_2622[_15144].w - 1));
                    int _15278 = max(_15241, 0);
                    float3 _15331 = float3(_15235.x);
                    int _15151 = _15144 + 1;
                    float2 _15363 = (_15209 * float2(_2622[_15151].zw)) - float2(0.5);
                    float2 _15365 = floor(_15363);
                    float2 _15368 = _15363 - _15365;
                    int _15371 = int(_15365.x);
                    int _15374 = int(_15365.y);
                    int _23378;
                    if (_15371 < 0)
                    {
                        _23378 = _15371 + _2622[_15151].z;
                    }
                    else
                    {
                        _23378 = _15371;
                    }
                    int _23379;
                    if (_23378 >= _2622[_15151].z)
                    {
                        _23379 = _23378 - _2622[_15151].z;
                    }
                    else
                    {
                        _23379 = _23378;
                    }
                    int _15394 = _23379 + 1;
                    int _24292 = (_15394 == _2622[_15151].z) ? 0 : _15394;
                    int _15409 = min((_15374 + 1), (_2622[_15151].w - 1));
                    int _15411 = max(_15374, 0);
                    float3 _15464 = float3(_15368.x);
                    float3 _15166 = mix(mix(mix(_2565.read(uint2((_2622[_15144].xy + int2(_23372, _15278))), 0).xyz, _2565.read(uint2((_2622[_15144].xy + int2(_24291, _15278))), 0).xyz, _15331), mix(_2565.read(uint2((_2622[_15144].xy + int2(_23372, _15276))), 0).xyz, _2565.read(uint2((_2622[_15144].xy + int2(_24291, _15276))), 0).xyz, _15331), float3(_15235.y)), mix(mix(_2565.read(uint2((_2622[_15151].xy + int2(_23379, _15411))), 0).xyz, _2565.read(uint2((_2622[_15151].xy + int2(_24292, _15411))), 0).xyz, _15464), mix(_2565.read(uint2((_2622[_15151].xy + int2(_23379, _15409))), 0).xyz, _2565.read(uint2((_2622[_15151].xy + int2(_24292, _15409))), 0).xyz, _15464), float3(_15368.y)), float3(_15141 - float(_15144))) * _317._m29.y;
                    _23385 = _15166;
                }
                else
                {
                    _23385 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4233, _23213).y * 0.5) + 0.5)) * _317._m8.w, _23298, float3(_23164));
                }
                float3 _4847 = reflect(-_4233, _23213);
                int _15530 = int(_317._m34.x);
                float _23401;
                float3 _23467;
                _23467 = float3(0.0);
                _23401 = 0.0;
                float _24153;
                float3 _24154;
                for (int _23400 = 0; _23400 < _15530; _23467 = _24154, _23401 = _24153, _23400++)
                {
                    if (_23401 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15542 = _23400 * 8;
                    float4 _15657 = as_type<float4>(_1315._m0[_15542]);
                    float4 _15663 = as_type<float4>(_1315._m0[_15542 + 1]);
                    float4 _15669 = as_type<float4>(_1315._m0[_15542 + 2]);
                    float3 _15631 = _15657.xyz;
                    float3 _15638 = _15663.xyz;
                    float3 _15645 = _15669.xyz;
                    float3 _15651 = float3(dot(_15631, in.m_3602) + _15657.w, dot(_15638, in.m_3602) + _15663.w, dot(_15645, in.m_3602) + _15669.w);
                    float4 _15675 = as_type<float4>(_1315._m0[_15542 + 3]);
                    float _15553 = _15675.w;
                    float _23402;
                    do
                    {
                        float3 _15687 = _15675.xyz - abs(_15651);
                        float _15695 = fast::min(_15687.x, fast::min(_15687.y, _15687.z));
                        if (_15695 <= 0.0)
                        {
                            _23402 = 0.0;
                            break;
                        }
                        if (_15553 <= 0.0)
                        {
                            _23402 = 1.0;
                            break;
                        }
                        float _15707 = fast::min(_15695 / _15553, 1.0);
                        _23402 = (_15707 * _15707) * (3.0 - (2.0 * _15707));
                        break;
                    } while(false);
                    if (_23402 <= 0.0)
                    {
                        _24154 = _23467;
                        _24153 = _23401;
                        continue;
                    }
                    float4 _15722 = as_type<float4>(_1315._m0[_15542 + 4]);
                    float4 _15728 = as_type<float4>(_1315._m0[_15542 + 5]);
                    float3 _15751 = float3(dot(_15631, _4847), dot(_15638, _4847), dot(_15645, _4847));
                    float3 _23404;
                    if (_15722.w > 0.5)
                    {
                        float3 _15575 = _15722.xyz;
                        float3 _15781 = -_15575;
                        float3 _15783 = fast::clamp(_15651, _15781, _15575);
                        float3 _15793 = step(float3(9.9999999747524270787835121154785e-07), abs(_15751));
                        float3 _15803 = mix(float3(1000000015047466219876688855040.0), (mix(_15781, _15575, step(float3(0.0), _15751)) - _15783) / mix(float3(9.9999999747524270787835121154785e-07), _15751, _15793), _15793);
                        float3 _15819 = (_15783 + (_15751 * fast::max(fast::min(_15803.x, fast::min(_15803.y, _15803.z)), 0.0))) - _15728.xyz;
                        float3 _23403;
                        if (dot(_15819, _15819) > 9.9999999600419720025001879548654e-13)
                        {
                            _23403 = fast::normalize(_15819);
                        }
                        else
                        {
                            _23403 = _15751;
                        }
                        _23404 = _23403;
                    }
                    else
                    {
                        _23404 = _15751;
                    }
                    int _15836 = int(((device uint*)&_1315._m0[_15542 + 6])[0u]);
                    float2 _15886 = float2((precise::atan2(_23404.x, -_23404.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23404.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15852 = _23164 * 5.0;
                    int _15855 = min(int(_15852), 4);
                    int _15926 = _15836 + _1387[_15855].x;
                    float2 _15933 = (_15886 * float2(_1387[_15855].yz)) - float2(0.5);
                    float2 _15935 = floor(_15933);
                    float2 _15938 = _15933 - _15935;
                    int _15941 = int(_15935.x);
                    int _15944 = int(_15935.y);
                    int _23405;
                    if (_15941 < 0)
                    {
                        _23405 = _15941 + _1387[_15855].y;
                    }
                    else
                    {
                        _23405 = _15941;
                    }
                    int _23406;
                    if (_23405 >= _1387[_15855].y)
                    {
                        _23406 = _23405 - _1387[_15855].y;
                    }
                    else
                    {
                        _23406 = _23405;
                    }
                    int _15964 = _23406 + 1;
                    int _24293 = (_15964 == _1387[_15855].y) ? 0 : _15964;
                    int _16032 = _15926 + (max(_15944, 0) * _1387[_15855].y);
                    int _16034 = _16032 + _23406;
                    int _16036 = _16034 >> 1;
                    uint2 _23412;
                    if ((_16034 & 1) == 0)
                    {
                        _23412 = _1315._m0[_16036].xy;
                    }
                    else
                    {
                        _23412 = _1315._m0[_16036].zw;
                    }
                    int _16072 = _16032 + _24293;
                    int _16074 = _16072 >> 1;
                    uint2 _23414;
                    if ((_16072 & 1) == 0)
                    {
                        _23414 = _1315._m0[_16074].xy;
                    }
                    else
                    {
                        _23414 = _1315._m0[_16074].zw;
                    }
                    int _16108 = _15926 + (min((_15944 + 1), (_1387[_15855].z - 1)) * _1387[_15855].y);
                    int _16110 = _16108 + _23406;
                    int _16112 = _16110 >> 1;
                    uint2 _23417;
                    if ((_16110 & 1) == 0)
                    {
                        _23417 = _1315._m0[_16112].xy;
                    }
                    else
                    {
                        _23417 = _1315._m0[_16112].zw;
                    }
                    int _16148 = _16108 + _24293;
                    int _16150 = _16148 >> 1;
                    uint2 _23418;
                    if ((_16148 & 1) == 0)
                    {
                        _23418 = _1315._m0[_16150].xy;
                    }
                    else
                    {
                        _23418 = _1315._m0[_16150].zw;
                    }
                    float3 _16010 = float3(_15938.x);
                    int _15861 = _15855 + 1;
                    int _16213 = _15836 + _1387[_15861].x;
                    float2 _16220 = (_15886 * float2(_1387[_15861].yz)) - float2(0.5);
                    float2 _16222 = floor(_16220);
                    float2 _16225 = _16220 - _16222;
                    int _16228 = int(_16222.x);
                    int _16231 = int(_16222.y);
                    int _23419;
                    if (_16228 < 0)
                    {
                        _23419 = _16228 + _1387[_15861].y;
                    }
                    else
                    {
                        _23419 = _16228;
                    }
                    int _23420;
                    if (_23419 >= _1387[_15861].y)
                    {
                        _23420 = _23419 - _1387[_15861].y;
                    }
                    else
                    {
                        _23420 = _23419;
                    }
                    int _16251 = _23420 + 1;
                    int _24294 = (_16251 == _1387[_15861].y) ? 0 : _16251;
                    int _16319 = _16213 + (max(_16231, 0) * _1387[_15861].y);
                    int _16321 = _16319 + _23420;
                    int _16323 = _16321 >> 1;
                    uint2 _23426;
                    if ((_16321 & 1) == 0)
                    {
                        _23426 = _1315._m0[_16323].xy;
                    }
                    else
                    {
                        _23426 = _1315._m0[_16323].zw;
                    }
                    int _16359 = _16319 + _24294;
                    int _16361 = _16359 >> 1;
                    uint2 _23428;
                    if ((_16359 & 1) == 0)
                    {
                        _23428 = _1315._m0[_16361].xy;
                    }
                    else
                    {
                        _23428 = _1315._m0[_16361].zw;
                    }
                    int _16395 = _16213 + (min((_16231 + 1), (_1387[_15861].z - 1)) * _1387[_15861].y);
                    int _16397 = _16395 + _23420;
                    int _16399 = _16397 >> 1;
                    uint2 _23431;
                    if ((_16397 & 1) == 0)
                    {
                        _23431 = _1315._m0[_16399].xy;
                    }
                    else
                    {
                        _23431 = _1315._m0[_16399].zw;
                    }
                    int _16435 = _16395 + _24294;
                    int _16437 = _16435 >> 1;
                    uint2 _23432;
                    if ((_16435 & 1) == 0)
                    {
                        _23432 = _1315._m0[_16437].xy;
                    }
                    else
                    {
                        _23432 = _1315._m0[_16437].zw;
                    }
                    float3 _16297 = float3(_16225.x);
                    float3 _15591 = mix(mix(mix(float3(float2(as_type<half2>(_23412.x)), float2(as_type<half2>(_23412.y)).x), float3(float2(as_type<half2>(_23414.x)), float2(as_type<half2>(_23414.y)).x), _16010), mix(float3(float2(as_type<half2>(_23417.x)), float2(as_type<half2>(_23417.y)).x), float3(float2(as_type<half2>(_23418.x)), float2(as_type<half2>(_23418.y)).x), _16010), float3(_15938.y)), mix(mix(float3(float2(as_type<half2>(_23426.x)), float2(as_type<half2>(_23426.y)).x), float3(float2(as_type<half2>(_23428.x)), float2(as_type<half2>(_23428.y)).x), _16297), mix(float3(float2(as_type<half2>(_23431.x)), float2(as_type<half2>(_23431.y)).x), float3(float2(as_type<half2>(_23432.x)), float2(as_type<half2>(_23432.y)).x), _16297), float3(_16225.y)), float3(_15852 - float(_15855))) * _15728.w;
                    float _15595 = _23402 * (1.0 - _23401);
                    _24154 = _23467 + (_15591 * _15595);
                    _24153 = _23401 + _15595;
                }
                float3 _15613 = _23467 + (_23385 * (1.0 - _23401));
                bool _4864;
                if (_4279)
                {
                    _4864 = _317._m33.z > 0.5;
                }
                else
                {
                    _4864 = _4279;
                }
                float3 _23577;
                if (_4864)
                {
                    float3 _23543;
                    do
                    {
                        float _16522 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4244, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23164));
                        if (_16522 <= 0.0)
                        {
                            _23543 = _15613;
                            break;
                        }
                        float4 _16547 = _317._m30 * float4(in.m_3602 + ((_23186 - (_317._m31.xyz * dot(_23186, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16560 = ((float2(_16547.x, -_16547.y) / float2(_16547.w)) * 0.5) + float2(0.5);
                        float _16564 = _317._m32.z * _23164;
                        float3 _23541;
                        float _23542;
                        _23542 = 0.0;
                        _23541 = float3(0.0);
                        for (int _23540 = 0; _23540 < 12; )
                        {
                            float _16571 = float(_23540);
                            float _16579 = _16571 * 2.3999631404876708984375;
                            float2 _16591 = _16560 + (float2(cos(_16579) * _317._m33.y, sin(_16579)) * (sqrt((_16571 + 0.5) * 0.083333335816860198974609375) * _16564));
                            float2 _16596 = fast::min(_16591, float2(1.0) - _16591);
                            float _16602 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16596.x, _16596.y));
                            float4 _16610 = _3916.sample(_2567, fast::clamp(_16591, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16612 = _16610.xyz;
                            _23542 += (_16610.w * _16602);
                            _23541 += ((_16612 / (float3(1.0) - fast::min(_16612, float3(0.99500000476837158203125)))) * _16602);
                            _23540++;
                            continue;
                        }
                        _23543 = mix(_15613, (_23541 * float3(0.083333335816860198974609375)) + (_15613 * (1.0 - (_23542 * 0.083333335816860198974609375))), float3(_16522));
                        break;
                    } while(false);
                    _23577 = _23543;
                }
                else
                {
                    _23577 = _15613;
                }
                _23576 = _23577;
            }
            else
            {
                _23576 = _23307;
            }
            _23813 = _4782 + (((_4771 * (_23348 - _23298)) + (_4766 * (_23576 - _23307))) * _23326);
        }
        else
        {
            _23813 = _4782;
        }
        float3 _23883;
        if (_317._m13.w > 0.5)
        {
            float2 _16676 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16704 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16676.y) * _317._m13.x) + _16676.x);
            uint _16706 = _16704 >> uint(2);
            uint _16708 = _16704 & 3u;
            uint _16712 = _3731._m0[_16706][_16708] & 65535u;
            uint _16714 = _3731._m0[_16706][_16708] >> uint(16);
            float3 _23812;
            _23812 = _23813;
            float3 _4993;
            spvUnsafeArray<float2, 3> _17122;
            spvUnsafeArray<float2, 3> _17123;
            spvUnsafeArray<float2, 3> _17335;
            spvUnsafeArray<float2, 3> _17336;
            for (uint _23678 = _16712; _23678 < (_16712 + _16714); _23812 = _4993, _23678++)
            {
                uint _16720 = _23678 / 3u;
                uint _16733 = (_3752._m0[_16720 >> uint(2)][_16720 & 3u] >> ((_23678 - (_16720 * 3u)) * 10u)) & 1023u;
                float3 _16750 = _3595._m0[_16733].xyz - in.m_3602;
                float _16753 = dot(_16750, _16750);
                float _16757 = _16753 * _3595._m0[_16733].w;
                float _16762 = fast::clamp(1.0 - (_16757 * _16757), 0.0, 1.0);
                float3 _16767 = _16750 * rsqrt(fast::max(_16753, 9.9999999392252902907785028219223e-09));
                float _16785 = fast::clamp((dot(-_16767, _3637._m0[_16733].xyz) * _3629._m0[_16733].w) + _3637._m0[_16733].w, 0.0, 1.0);
                float3 _16798 = _3629._m0[_16733].xyz * ((((_16762 * _16762) * _16785) * _16785) / fast::max(_16753, 9.9999997473787516355514526367188e-05));
                float3 _23810;
                if (_4249)
                {
                    float _23705;
                    do
                    {
                        uint _16834 = uint(_317._m21.z);
                        if (_16733 < _16834)
                        {
                            float _16856 = _317._m26[_16733].z * fast::max((_317._m15[_16733] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _16880 = _317._m15[_16733] * float4((in.m_3602 + (_4244 * (_16856 * _317._m25.x))) + (_16767 * (_16856 * _317._m25.y)), 1.0);
                            float _16882 = _16880.w;
                            if (_16882 <= 0.0)
                            {
                                _23705 = 1.0;
                                break;
                            }
                            float3 _16891 = _16880.xyz / float3(_16882);
                            float _16893 = _16891.x;
                            bool _16894 = _16893 < 0.0;
                            bool _16901;
                            if (!_16894)
                            {
                                _16901 = _16893 > 1.0;
                            }
                            else
                            {
                                _16901 = _16894;
                            }
                            bool _16908;
                            if (!_16901)
                            {
                                _16908 = _16891.y < 0.0;
                            }
                            else
                            {
                                _16908 = _16901;
                            }
                            bool _16915;
                            if (!_16908)
                            {
                                _16915 = _16891.y > 1.0;
                            }
                            else
                            {
                                _16915 = _16908;
                            }
                            bool _16922;
                            if (!_16915)
                            {
                                _16922 = _16891.z > 1.0;
                            }
                            else
                            {
                                _16922 = _16915;
                            }
                            if (_16922)
                            {
                                _23705 = 1.0;
                                break;
                            }
                            float _16928 = _16891.z;
                            float2 _17094 = _317._m22.xy * 0.5;
                            float2 _17099 = _317._m26[_16733].xy + (_16891.xy * _317._m23.zw);
                            float4 _17112 = float4(_317._m26[_16733].xy + _17094, (_317._m26[_16733].xy + _317._m23.zw) - _17094);
                            float _23704;
                            do
                            {
                                int _17138 = int(_317._m22.z);
                                if (_17138 <= 0)
                                {
                                    float2 _17148 = fast::clamp(_17099, _17112.xy, _17112.zw);
                                    _23704 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17148, _16928).xy, _16928);
                                    break;
                                }
                                float2 _17161 = (_17099 / _317._m22.xy) + float2(0.5);
                                float2 _17162 = floor(_17161);
                                float2 _17167 = _17161 - _17162;
                                float2 _17170 = _17162 - float2(0.5);
                                bool _17174 = _17138 == 1;
                                if (_17174)
                                {
                                    float2 _17177 = _17167 * 2.0;
                                    _17122[0] = float2(3.0) - _17177;
                                    _17122[1] = float2(1.0) + _17177;
                                    _17123[0] = ((float2(2.0) - _17167) / _17122[0]) - float2(1.0);
                                    _17123[1] = (_17167 / _17122[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17204 = _17167 * 3.0;
                                    _17122[0] = float2(4.0) - _17204;
                                    _17122[1] = float2(7.0);
                                    _17122[2] = float2(1.0) + _17204;
                                    _17123[0] = ((float2(3.0) - (_17167 * 2.0)) / _17122[0]) - float2(2.0);
                                    _17123[1] = (float2(3.0) + _17167) / _17122[1];
                                    _17123[2] = (_17167 / _17122[2]) + float2(2.0);
                                }
                                int _24296 = _17174 ? 2 : 3;
                                int _23694;
                                float _23697;
                                _23697 = 0.0;
                                _23694 = 0;
                                float _23703;
                                for (; _23694 < _24296; _23697 = _23703, _23694++)
                                {
                                    _23703 = _23697;
                                    for (int _23700 = 0; _23700 < _24296; )
                                    {
                                        _23703 += ((_17122[_23700].x * _17122[_23694].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17170 + float2(_17123[_23700].x, _17123[_23694].y)), _17112.xy, _17112.zw), _16928).xy, _16928));
                                        _23700++;
                                        continue;
                                    }
                                }
                                _23704 = _23697 * (_17174 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23705 = _23704;
                            break;
                        }
                        uint _16938 = _16733 - _16834;
                        if (_16938 >= uint(_317._m21.w))
                        {
                            _23705 = 1.0;
                            break;
                        }
                        float _16959 = _317._m27[_16938].w * length(in.m_3602 - _317._m27[_16938].xyz);
                        float3 _16977 = ((in.m_3602 + (_4244 * (_16959 * _317._m25.x))) + (_16767 * (_16959 * _317._m25.y))) - _317._m27[_16938].xyz;
                        float3 _16979 = abs(_16977);
                        float _16981 = _16979.x;
                        float _16983 = _16979.y;
                        bool _16984 = _16981 >= _16983;
                        bool _16992;
                        if (_16984)
                        {
                            _16992 = _16981 >= _16979.z;
                        }
                        else
                        {
                            _16992 = _16984;
                        }
                        float _23679;
                        int _23681;
                        if (_16992)
                        {
                            _23681 = (_16977.x > 0.0) ? 0 : 1;
                            _23679 = _16981;
                        }
                        else
                        {
                            float _17004 = _16979.z;
                            bool _17005 = _16983 >= _17004;
                            int _23682;
                            if (_17005)
                            {
                                _23682 = (_16977.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _23682 = (_16977.z > 0.0) ? 4 : 5;
                            }
                            _23681 = _23682;
                            _23679 = _17005 ? _16983 : _17004;
                        }
                        if (_23679 <= 0.0)
                        {
                            _23705 = 1.0;
                            break;
                        }
                        float2 _17042 = float2(dot(_16977, _995[_23681]), dot(_16977, _1004[_23681])) / float2(_23679 * _317._m24.z);
                        float _17049 = _317._m28[_16938].z + (_317._m28[_16938].w / _23679);
                        if (_17049 > 1.0)
                        {
                            _23705 = 1.0;
                            break;
                        }
                        float2 _17067 = _317._m28[_16938].xy + (float2(float(spvSMod(_23681, 3)), float(_23681 / 3)) * _317._m24.xy);
                        float2 _17307 = _317._m22.xy * 0.5;
                        float2 _17312 = _17067 + (float2(0.5 + (0.5 * _17042.x), 0.5 - (0.5 * _17042.y)) * _317._m24.xy);
                        float4 _17325 = float4(_17067 + _17307, (_17067 + _317._m24.xy) - _17307);
                        float _23693;
                        do
                        {
                            int _17351 = int(_317._m22.z);
                            if (_17351 <= 0)
                            {
                                _23693 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17312, _17325.xy, _17325.zw), _17049).xy, _17049);
                                break;
                            }
                            float2 _17374 = (_17312 / _317._m22.xy) + float2(0.5);
                            float2 _17375 = floor(_17374);
                            float2 _17380 = _17374 - _17375;
                            float2 _17383 = _17375 - float2(0.5);
                            bool _17387 = _17351 == 1;
                            if (_17387)
                            {
                                float2 _17390 = _17380 * 2.0;
                                _17335[0] = float2(3.0) - _17390;
                                _17335[1] = float2(1.0) + _17390;
                                _17336[0] = ((float2(2.0) - _17380) / _17335[0]) - float2(1.0);
                                _17336[1] = (_17380 / _17335[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17417 = _17380 * 3.0;
                                _17335[0] = float2(4.0) - _17417;
                                _17335[1] = float2(7.0);
                                _17335[2] = float2(1.0) + _17417;
                                _17336[0] = ((float2(3.0) - (_17380 * 2.0)) / _17335[0]) - float2(2.0);
                                _17336[1] = (float2(3.0) + _17380) / _17335[1];
                                _17336[2] = (_17380 / _17335[2]) + float2(2.0);
                            }
                            int _24299 = _17387 ? 2 : 3;
                            int _23683;
                            float _23686;
                            _23686 = 0.0;
                            _23683 = 0;
                            float _23692;
                            for (; _23683 < _24299; _23686 = _23692, _23683++)
                            {
                                _23692 = _23686;
                                for (int _23689 = 0; _23689 < _24299; )
                                {
                                    _23692 += ((_17335[_23689].x * _17335[_23683].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17383 + float2(_17336[_23689].x, _17336[_23683].y)), _17325.xy, _17325.zw), _17049).xy, _17049));
                                    _23689++;
                                    continue;
                                }
                            }
                            _23693 = _23686 * (_17387 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _23705 = _23693;
                        break;
                    } while(false);
                    _23810 = _16798 * _23705;
                }
                else
                {
                    _23810 = _16798;
                }
                float3 _4945 = fast::normalize(_16767 + _4233);
                float _4950 = fast::clamp(dot(_23186, _16767), 0.0, 1.0);
                float _4955 = fast::clamp(dot(_23186, _4945), 0.0, 1.0);
                float3 _17522 = _4558 + (_11542 * powr(1.0 - fast::clamp(dot(_4233, _4945), 0.0, 1.0), 5.0));
                float _17536 = ((_4955 * _4955) * _11557) + 1.0;
                _4993 = _23812 + (((((float3(1.0) - _17522) * _4552) + ((_17522 * ((_11552 / ((3.1415927410125732421875 * _17536) * _17536)) * (0.5 / fast::max((_4950 * _11583) + (_23218 * sqrt(((_4950 * _4950) * _11579) + _11552)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4950) * _23810);
            }
            _23883 = _23812;
        }
        else
        {
            _23883 = _23813;
        }
        _23879 = _23883;
    }
    float4 _5010 = _5005.sample(_2567, _3983);
    float _5031 = -length(_4232);
    float _23965;
    if (_317._m9.w != 0.0)
    {
        float _5055 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _23962;
        if (abs(_5055) < 9.9999997473787516355514526367188e-05)
        {
            _23962 = 1.0 - (0.5 * _5055);
        }
        else
        {
            _23962 = (1.0 - exp(fast::min(-_5055, 60.0))) / _5055;
        }
        _23965 = 1.0 - exp((_5031 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _23962);
    }
    else
    {
        _23965 = 1.0 - exp(_5031 * _317._m7.w);
    }
    float3 _24012;
    if (_317._m34.z > 0.5)
    {
        float3 _23976;
        if (_317._m29.x > 0.5)
        {
            float _17635 = (_317._m29.z * _23186.x) - (_317._m29.w * _23186.z);
            float _17648 = (_317._m29.w * _23186.x) + (_317._m29.z * _23186.z);
            float _17666 = 1.09254801273345947265625 * _17635;
            spvUnsafeArray<float, 9> _20651 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23186.y, 0.48860299587249755859375 * _17648, 0.48860299587249755859375 * _17635, _17666 * _23186.y, (1.09254801273345947265625 * _23186.y) * _17648, 0.3153919875621795654296875 * (((3.0 * _17648) * _17648) - 1.0), _17666 * _17648, 0.546274006366729736328125 * ((_17635 * _17635) - (_23186.y * _23186.y)) });
            spvUnsafeArray<float, 9> _17580 = _20651;
            float3 _23975;
            _23975 = float3(0.0);
            for (int _23974 = 0; _23974 < 9; )
            {
                _23975 += (_2565.read(uint2((int2(496, 256) + int2(_23974, 0))), 0).xyz * _17580[_23974]);
                _23974++;
                continue;
            }
            _23976 = fast::max(_23975, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23976 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23186.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _23981;
        if (_317._m34.y > 0.5)
        {
            int _17843 = int(_317._m34.y);
            int _17846 = int(_317._m34.x);
            float3 _23980;
            _23980 = _23976;
            float3 _24183;
            for (int _23979 = 0; _23979 < _17843; _23980 = _24183, _23979++)
            {
                int _17858 = 8 * (_17846 + _23979);
                float4 _18067 = as_type<float4>(_1315._m0[_17858 + 3]);
                float4 _18111 = as_type<float4>(_1315._m0[_17858]);
                float4 _18117 = as_type<float4>(_1315._m0[_17858 + 1]);
                float4 _18123 = as_type<float4>(_1315._m0[_17858 + 2]);
                float3 _18085 = _18111.xyz;
                float _18089 = _18111.w;
                float3 _18092 = _18117.xyz;
                float _18096 = _18117.w;
                float3 _18099 = _18123.xyz;
                float _18103 = _18123.w;
                float3 _18105 = float3(dot(_18085, in.m_3602) + _18089, dot(_18092, in.m_3602) + _18096, dot(_18099, in.m_3602) + _18103);
                float3 _17867 = _18067.xyz;
                float _17869 = _18067.w;
                float _24015;
                do
                {
                    float3 _18135 = _17867 - abs(_18105);
                    float _18143 = fast::min(_18135.x, fast::min(_18135.y, _18135.z));
                    if (_18143 <= 0.0)
                    {
                        _24015 = 0.0;
                        break;
                    }
                    if (_17869 <= 0.0)
                    {
                        _24015 = 1.0;
                        break;
                    }
                    float _18155 = fast::min(_18143 / _17869, 1.0);
                    _24015 = (_18155 * _18155) * (3.0 - (2.0 * _18155));
                    break;
                } while(false);
                if (_24015 <= 0.0)
                {
                    _24183 = _23980;
                    continue;
                }
                float3 _17878 = as_type<float4>(_1315._m0[_17858 + 4]).xyz;
                float4 _18176 = as_type<float4>(_1315._m0[_17858 + 5]);
                int _18182 = int(((device uint*)&_1315._m0[_17858 + 6])[0u]);
                float _18192 = dot(_18085, _23186);
                float _18198 = dot(_18092, _23186);
                float _18204 = dot(_18099, _23186);
                float3 _18205 = float3(_18192, _18198, _18204);
                float3 _17898 = (in.m_3602 + (_23186 * _18176.x)) + (_4233 * _18176.y);
                float3 _17917 = fast::clamp((((float3(dot(_18085, _17898) + _18089, dot(_18092, _17898) + _18096, dot(_18099, _17898) + _18103) + _17867) / fast::max(_17867 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _17878) - float3(0.5), float3(0.0), _17878 - float3(1.0));
                int3 _17919 = int3(_17878);
                int3 _17926 = min(int3(_17917), max((_17919 - int3(2)), int3(0)));
                float3 _17930 = _17917 - float3(_17926);
                float _18285 = 0.48860299587249755859375 * _18198;
                float _18288 = 0.48860299587249755859375 * _18204;
                float _18291 = 0.48860299587249755859375 * _18192;
                float _18296 = 1.09254801273345947265625 * _18192;
                float _18299 = _18296 * _18198;
                float _18305 = (1.09254801273345947265625 * _18198) * _18204;
                float _18313 = 0.3153919875621795654296875 * (((3.0 * _18204) * _18204) - 1.0);
                float _18319 = _18296 * _18204;
                float _18333 = 0.546274006366729736328125 * ((_18192 * _18192) - (_18198 * _18198));
                int3 _18352 = _17919 - int3(1);
                int3 _18353 = min(_17926, _18352);
                int _18358 = _17919.x;
                int _18362 = _17919.y;
                int _18370 = _18182 + ((_18353.x + (_18358 * (_18353.y + (_18362 * _18353.z)))) * 4);
                float3 _18373 = float3(1.0) - _17930;
                float3 _18391 = (((((float3(_18353) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _18401 = dot(_18391 * rsqrt(fast::max(dot(_18391, _18391), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                float _18404 = _18373.x;
                float _18406 = _18373.y;
                float _18407 = _18404 * _18406;
                float _18409 = _18373.z;
                int _18433 = _18370 + 3;
                float _18419 = ((_18407 * _18409) * ((0.25 * (_18401 * _18401)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18433])[1u])).y > 0.5);
                int _18463 = _18370 + 1;
                int _18467 = _18370 + 2;
                float2 _18479 = float2(as_type<half2>(_1315._m0[_18370].y));
                float2 _18488 = float2(as_type<half2>(_1315._m0[_18463].x));
                float2 _18497 = float2(as_type<half2>(_1315._m0[_18463].w));
                float2 _18506 = float2(as_type<half2>(_1315._m0[_18467].z));
                float3 _18594 = (((((((float3(float2(as_type<half2>(_1315._m0[_18370].x)), _18479.x) * 0.2820949852466583251953125) + (float3(_18479.y, float2(as_type<half2>(_1315._m0[_18370].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_18370].w)), _18488.x) * _18288)) + (float3(_18488.y, float2(as_type<half2>(_1315._m0[_18463].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_18463].z)), _18497.x) * _18299)) + (float3(_18497.y, float2(as_type<half2>(_1315._m0[_18467].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_18467].y)), _18506.x) * _18313)) + (float3(_18506.y, float2(as_type<half2>(_1315._m0[_18467].w))) * _18319);
                int3 _18622 = min((_17926 + int3(1, 0, 0)), _18352);
                int _18639 = _18182 + ((_18622.x + (_18358 * (_18622.y + (_18362 * _18622.z)))) * 4);
                float3 _18660 = (((((float3(_18622) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _18670 = dot(_18660 * rsqrt(fast::max(dot(_18660, _18660), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                float _18676 = _17930.x * _18406;
                int _18702 = _18639 + 3;
                float _18688 = ((_18676 * _18409) * ((0.25 * (_18670 * _18670)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18702])[1u])).y > 0.5);
                int _18732 = _18639 + 1;
                int _18736 = _18639 + 2;
                float2 _18748 = float2(as_type<half2>(_1315._m0[_18639].y));
                float2 _18757 = float2(as_type<half2>(_1315._m0[_18732].x));
                float2 _18766 = float2(as_type<half2>(_1315._m0[_18732].w));
                float2 _18775 = float2(as_type<half2>(_1315._m0[_18736].z));
                float3 _18863 = (((((((float3(float2(as_type<half2>(_1315._m0[_18639].x)), _18748.x) * 0.2820949852466583251953125) + (float3(_18748.y, float2(as_type<half2>(_1315._m0[_18639].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_18639].w)), _18757.x) * _18288)) + (float3(_18757.y, float2(as_type<half2>(_1315._m0[_18732].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_18732].z)), _18766.x) * _18299)) + (float3(_18766.y, float2(as_type<half2>(_1315._m0[_18736].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_18736].y)), _18775.x) * _18313)) + (float3(_18775.y, float2(as_type<half2>(_1315._m0[_18736].w))) * _18319);
                int3 _18891 = min((_17926 + int3(0, 1, 0)), _18352);
                int _18908 = _18182 + ((_18891.x + (_18358 * (_18891.y + (_18362 * _18891.z)))) * 4);
                float3 _18929 = (((((float3(_18891) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _18939 = dot(_18929 * rsqrt(fast::max(dot(_18929, _18929), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                float _18945 = _18404 * _17930.y;
                int _18971 = _18908 + 3;
                float _18957 = ((_18945 * _18409) * ((0.25 * (_18939 * _18939)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18971])[1u])).y > 0.5);
                int _19001 = _18908 + 1;
                int _19005 = _18908 + 2;
                float2 _19017 = float2(as_type<half2>(_1315._m0[_18908].y));
                float2 _19026 = float2(as_type<half2>(_1315._m0[_19001].x));
                float2 _19035 = float2(as_type<half2>(_1315._m0[_19001].w));
                float2 _19044 = float2(as_type<half2>(_1315._m0[_19005].z));
                float3 _19132 = (((((((float3(float2(as_type<half2>(_1315._m0[_18908].x)), _19017.x) * 0.2820949852466583251953125) + (float3(_19017.y, float2(as_type<half2>(_1315._m0[_18908].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_18908].w)), _19026.x) * _18288)) + (float3(_19026.y, float2(as_type<half2>(_1315._m0[_19001].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_19001].z)), _19035.x) * _18299)) + (float3(_19035.y, float2(as_type<half2>(_1315._m0[_19005].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_19005].y)), _19044.x) * _18313)) + (float3(_19044.y, float2(as_type<half2>(_1315._m0[_19005].w))) * _18319);
                int3 _19160 = min((_17926 + int3(1, 1, 0)), _18352);
                int _19177 = _18182 + ((_19160.x + (_18358 * (_19160.y + (_18362 * _19160.z)))) * 4);
                float3 _19198 = (((((float3(_19160) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _19208 = dot(_19198 * rsqrt(fast::max(dot(_19198, _19198), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                float _19214 = _17930.x * _17930.y;
                int _19240 = _19177 + 3;
                float _19226 = ((_19214 * _18409) * ((0.25 * (_19208 * _19208)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19240])[1u])).y > 0.5);
                int _19270 = _19177 + 1;
                int _19274 = _19177 + 2;
                float2 _19286 = float2(as_type<half2>(_1315._m0[_19177].y));
                float2 _19295 = float2(as_type<half2>(_1315._m0[_19270].x));
                float2 _19304 = float2(as_type<half2>(_1315._m0[_19270].w));
                float2 _19313 = float2(as_type<half2>(_1315._m0[_19274].z));
                float3 _19401 = (((((((float3(float2(as_type<half2>(_1315._m0[_19177].x)), _19286.x) * 0.2820949852466583251953125) + (float3(_19286.y, float2(as_type<half2>(_1315._m0[_19177].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19177].w)), _19295.x) * _18288)) + (float3(_19295.y, float2(as_type<half2>(_1315._m0[_19270].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_19270].z)), _19304.x) * _18299)) + (float3(_19304.y, float2(as_type<half2>(_1315._m0[_19274].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_19274].y)), _19313.x) * _18313)) + (float3(_19313.y, float2(as_type<half2>(_1315._m0[_19274].w))) * _18319);
                int3 _19429 = min((_17926 + int3(0, 0, 1)), _18352);
                int _19446 = _18182 + ((_19429.x + (_18358 * (_19429.y + (_18362 * _19429.z)))) * 4);
                float3 _19467 = (((((float3(_19429) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _19477 = dot(_19467 * rsqrt(fast::max(dot(_19467, _19467), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                int _19509 = _19446 + 3;
                float _19495 = ((_18407 * _17930.z) * ((0.25 * (_19477 * _19477)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19509])[1u])).y > 0.5);
                int _19539 = _19446 + 1;
                int _19543 = _19446 + 2;
                float2 _19555 = float2(as_type<half2>(_1315._m0[_19446].y));
                float2 _19564 = float2(as_type<half2>(_1315._m0[_19539].x));
                float2 _19573 = float2(as_type<half2>(_1315._m0[_19539].w));
                float2 _19582 = float2(as_type<half2>(_1315._m0[_19543].z));
                float3 _19670 = (((((((float3(float2(as_type<half2>(_1315._m0[_19446].x)), _19555.x) * 0.2820949852466583251953125) + (float3(_19555.y, float2(as_type<half2>(_1315._m0[_19446].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19446].w)), _19564.x) * _18288)) + (float3(_19564.y, float2(as_type<half2>(_1315._m0[_19539].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_19539].z)), _19573.x) * _18299)) + (float3(_19573.y, float2(as_type<half2>(_1315._m0[_19543].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_19543].y)), _19582.x) * _18313)) + (float3(_19582.y, float2(as_type<half2>(_1315._m0[_19543].w))) * _18319);
                float4 _17997 = (((float4((_18594 + (float3(float2(as_type<half2>(_1315._m0[_18433].x)), float2(as_type<half2>(_1315._m0[_18433].y)).x) * _18333)) * _18419, _18419) + float4((_18863 + (float3(float2(as_type<half2>(_1315._m0[_18702].x)), float2(as_type<half2>(_1315._m0[_18702].y)).x) * _18333)) * _18688, _18688)) + float4((_19132 + (float3(float2(as_type<half2>(_1315._m0[_18971].x)), float2(as_type<half2>(_1315._m0[_18971].y)).x) * _18333)) * _18957, _18957)) + float4((_19401 + (float3(float2(as_type<half2>(_1315._m0[_19240].x)), float2(as_type<half2>(_1315._m0[_19240].y)).x) * _18333)) * _19226, _19226)) + float4((_19670 + (float3(float2(as_type<half2>(_1315._m0[_19509].x)), float2(as_type<half2>(_1315._m0[_19509].y)).x) * _18333)) * _19495, _19495);
                int3 _19698 = min((_17926 + int3(1, 0, 1)), _18352);
                int _19715 = _18182 + ((_19698.x + (_18358 * (_19698.y + (_18362 * _19698.z)))) * 4);
                float3 _19736 = (((((float3(_19698) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _19746 = dot(_19736 * rsqrt(fast::max(dot(_19736, _19736), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                int _19778 = _19715 + 3;
                float _19764 = ((_18676 * _17930.z) * ((0.25 * (_19746 * _19746)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19778])[1u])).y > 0.5);
                int _19808 = _19715 + 1;
                int _19812 = _19715 + 2;
                float2 _19824 = float2(as_type<half2>(_1315._m0[_19715].y));
                float2 _19833 = float2(as_type<half2>(_1315._m0[_19808].x));
                float2 _19842 = float2(as_type<half2>(_1315._m0[_19808].w));
                float2 _19851 = float2(as_type<half2>(_1315._m0[_19812].z));
                float3 _19939 = (((((((float3(float2(as_type<half2>(_1315._m0[_19715].x)), _19824.x) * 0.2820949852466583251953125) + (float3(_19824.y, float2(as_type<half2>(_1315._m0[_19715].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19715].w)), _19833.x) * _18288)) + (float3(_19833.y, float2(as_type<half2>(_1315._m0[_19808].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_19808].z)), _19842.x) * _18299)) + (float3(_19842.y, float2(as_type<half2>(_1315._m0[_19812].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_19812].y)), _19851.x) * _18313)) + (float3(_19851.y, float2(as_type<half2>(_1315._m0[_19812].w))) * _18319);
                int3 _19967 = min((_17926 + int3(0, 1, 1)), _18352);
                int _19984 = _18182 + ((_19967.x + (_18358 * (_19967.y + (_18362 * _19967.z)))) * 4);
                float3 _20005 = (((((float3(_19967) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _20015 = dot(_20005 * rsqrt(fast::max(dot(_20005, _20005), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                int _20047 = _19984 + 3;
                float _20033 = ((_18945 * _17930.z) * ((0.25 * (_20015 * _20015)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20047])[1u])).y > 0.5);
                int _20077 = _19984 + 1;
                int _20081 = _19984 + 2;
                float2 _20093 = float2(as_type<half2>(_1315._m0[_19984].y));
                float2 _20102 = float2(as_type<half2>(_1315._m0[_20077].x));
                float2 _20111 = float2(as_type<half2>(_1315._m0[_20077].w));
                float2 _20120 = float2(as_type<half2>(_1315._m0[_20081].z));
                float3 _20208 = (((((((float3(float2(as_type<half2>(_1315._m0[_19984].x)), _20093.x) * 0.2820949852466583251953125) + (float3(_20093.y, float2(as_type<half2>(_1315._m0[_19984].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19984].w)), _20102.x) * _18288)) + (float3(_20102.y, float2(as_type<half2>(_1315._m0[_20077].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_20077].z)), _20111.x) * _18299)) + (float3(_20111.y, float2(as_type<half2>(_1315._m0[_20081].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_20081].y)), _20120.x) * _18313)) + (float3(_20120.y, float2(as_type<half2>(_1315._m0[_20081].w))) * _18319);
                int3 _20236 = min((_17926 + int3(1)), _18352);
                int _20253 = _18182 + ((_20236.x + (_18358 * (_20236.y + (_18362 * _20236.z)))) * 4);
                float3 _20274 = (((((float3(_20236) + float3(0.5)) / _17878) * _17867) * 2.0) - _17867) - _18105;
                float _20284 = dot(_20274 * rsqrt(fast::max(dot(_20274, _20274), 1.0000000133514319600180897396058e-10)), _18205) + 1.0;
                int _20316 = _20253 + 3;
                float _20302 = ((_19214 * _17930.z) * ((0.25 * (_20284 * _20284)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20316])[1u])).y > 0.5);
                int _20346 = _20253 + 1;
                int _20350 = _20253 + 2;
                float2 _20362 = float2(as_type<half2>(_1315._m0[_20253].y));
                float2 _20371 = float2(as_type<half2>(_1315._m0[_20346].x));
                float2 _20380 = float2(as_type<half2>(_1315._m0[_20346].w));
                float2 _20389 = float2(as_type<half2>(_1315._m0[_20350].z));
                float3 _20477 = (((((((float3(float2(as_type<half2>(_1315._m0[_20253].x)), _20362.x) * 0.2820949852466583251953125) + (float3(_20362.y, float2(as_type<half2>(_1315._m0[_20253].z))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_20253].w)), _20371.x) * _18288)) + (float3(_20371.y, float2(as_type<half2>(_1315._m0[_20346].y))) * _18291)) + (float3(float2(as_type<half2>(_1315._m0[_20346].z)), _20380.x) * _18299)) + (float3(_20380.y, float2(as_type<half2>(_1315._m0[_20350].x))) * _18305)) + (float3(float2(as_type<half2>(_1315._m0[_20350].y)), _20389.x) * _18313)) + (float3(_20389.y, float2(as_type<half2>(_1315._m0[_20350].w))) * _18319);
                float4 _18036 = ((_17997 + float4((_19939 + (float3(float2(as_type<half2>(_1315._m0[_19778].x)), float2(as_type<half2>(_1315._m0[_19778].y)).x) * _18333)) * _19764, _19764)) + float4((_20208 + (float3(float2(as_type<half2>(_1315._m0[_20047].x)), float2(as_type<half2>(_1315._m0[_20047].y)).x) * _18333)) * _20033, _20033)) + float4((_20477 + (float3(float2(as_type<half2>(_1315._m0[_20316].x)), float2(as_type<half2>(_1315._m0[_20316].y)).x) * _18333)) * _20302, _20302);
                float _18040 = _18036.w;
                float3 _24184;
                if (_18040 > 9.9999997473787516355514526367188e-06)
                {
                    _24184 = mix(_23980, (fast::max(_18036.xyz, float3(0.0)) / float3(_18040)) * _18176.z, float3(_24015));
                }
                else
                {
                    _24184 = _23980;
                }
                _24183 = _24184;
            }
            _23981 = _23980;
        }
        else
        {
            _23981 = _23976;
        }
        _24012 = _23981 * _23326;
    }
    else
    {
        _24012 = mix(mix(_23879, _23172, float3(_2910._m1.y)) + (((_2910._m5.xyz * _5010.xyz) * (float3(1.0) + in.m_4246.yzw)) * in.m_4513.z), _317._m7.xyz, float3(_23965));
    }
    float3 _24013;
    if (_317._m33.w > 0.5)
    {
        _24013 = _24012 / (float3(1.0) + _24012);
    }
    else
    {
        _24013 = _24012;
    }
    out.m_5155 = float4(_24013, ((in.m_4002.w * _2910._m0.w) * _22460.w) * in.m_4022.w);
    float2 _24014;
    do
    {
        if (in.m_5165.w <= 0.0)
        {
            _24014 = float2(0.0);
            break;
        }
        _24014 = ((in.m_5165.xy / float2(in.m_5165.w)) - (in.m_5164.xy / float2(in.m_5164.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5163 = _24014;
    return out;
}

