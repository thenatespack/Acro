// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ceb2625d3292977d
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

constant float3 _22672 = {};
constant float2 _22710 = {};
constant float4 _22725 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5264 [[color(0)]];
    float2 m_5272 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4331 [[user(locn5)]];
    float4 m_5273 [[user(locn6)]];
    float4 m_5274 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float4 m_4022 [[user(locn9)]];
    float4 m_4622 [[user(locn10)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4397 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5114 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22641;
    float3 _22659;
    float3 _22679;
    float2 _22698;
    float4 _22717;
    float2 _22742;
    float4 _22762;
    float2 _22789;
    float4 _22811;
    if (_3987)
    {
        float3 _5374 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5380 = fast::max(abs(_5374) - float3(0.5), float3(0.0));
        float3 _5383 = _5380 * _5380;
        float3 _5395 = _5383 / float3(fast::max((_5383.x + _5383.y) + _5383.z, 9.9999999392252902907785028219223e-09));
        float3 _5398 = in.m_3014 * _2910._m7.x;
        float3 _5400 = dfdx(in.m_3014);
        float3 _5402 = _5400 * _2910._m7.x;
        float3 _5404 = dfdy(in.m_3014);
        float3 _5406 = _5404 * _2910._m7.x;
        bool _5465 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22629;
        if (_5465)
        {
            _22629 = _5398.yz;
        }
        else
        {
            _22629 = float2(_5398.z, -_5398.y);
        }
        float2 _5414 = _22629 + _2910._m7.zw;
        bool _5482 = _2910._m7.y > 1.5;
        float2 _22630;
        if (_5482)
        {
            _22630 = _5398.zx;
        }
        else
        {
            _22630 = _5398.xz;
        }
        float2 _5419 = _22630 + _2910._m7.zw;
        float2 _22631;
        if (_5465)
        {
            _22631 = _5398.yx;
        }
        else
        {
            _22631 = float2(_5398.x, -_5398.y);
        }
        float2 _5424 = _22631 + _2910._m7.zw;
        float2 _22632;
        if (_5465)
        {
            _22632 = _5402.yz;
        }
        else
        {
            _22632 = float2(_5402.z, -_5402.y);
        }
        float2 _22633;
        if (_5465)
        {
            _22633 = _5406.yz;
        }
        else
        {
            _22633 = float2(_5406.z, -_5406.y);
        }
        float4 _5435 = float4(_22632, _22633);
        float2 _22634;
        if (_5482)
        {
            _22634 = _5402.zx;
        }
        else
        {
            _22634 = _5402.xz;
        }
        float2 _22635;
        if (_5482)
        {
            _22635 = _5406.zx;
        }
        else
        {
            _22635 = _5406.xz;
        }
        float4 _5446 = float4(_22634, _22635);
        float2 _22636;
        if (_5465)
        {
            _22636 = _5402.yx;
        }
        else
        {
            _22636 = float2(_5402.x, -_5402.y);
        }
        float2 _22637;
        if (_5465)
        {
            _22637 = _5406.yx;
        }
        else
        {
            _22637 = float2(_5406.x, -_5406.y);
        }
        float4 _5457 = float4(_22636, _22637);
        float _5621 = _5395.x;
        float4 _22638;
        if (_5621 > 0.0)
        {
            _22638 = _3993.sample(_2567, _5414, gradient2d(_5435.xy, _5435.zw)) * _5621;
        }
        else
        {
            _22638 = float4(0.0);
        }
        float _5640 = _5395.y;
        float4 _22639;
        if (_5640 > 0.0)
        {
            _22639 = _22638 + (_3993.sample(_2567, _5419, gradient2d(_5446.xy, _5446.zw)) * _5640);
        }
        else
        {
            _22639 = _22638;
        }
        float _5659 = _5395.z;
        float4 _22640;
        if (_5659 > 0.0)
        {
            _22640 = _22639 + (_3993.sample(_2567, _5424, gradient2d(_5457.xy, _5457.zw)) * _5659);
        }
        else
        {
            _22640 = _22639;
        }
        _22811 = _5457;
        _22789 = _5424;
        _22762 = _5446;
        _22742 = _5419;
        _22717 = _5435;
        _22698 = _5414;
        _22679 = _5395;
        _22659 = _5374;
        _22641 = _22640;
    }
    else
    {
        _22811 = _22725;
        _22789 = _22710;
        _22762 = _22725;
        _22742 = _22710;
        _22717 = _22725;
        _22698 = _22710;
        _22679 = _22672;
        _22659 = _22672;
        _22641 = _3993.sample(_2567, _3983);
    }
    float3 _4026 = ((in.m_4002.xyz * _2910._m0.xyz) * _22641.xyz) * in.m_4022.xyz;
    float3 _22644;
    if (_2910._m1.x > 0.5)
    {
        float2 _4041 = floor(in.m_3602.xz * float2(0.5));
        _22644 = _4026 * ((mod(abs(_4041.x + _4041.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22644 = _4026;
    }
    float3 _22926;
    float _23381;
    float2 _23440;
    if (_2910._m3.w > 0.5)
    {
        float3 _5736;
        float2 _5743;
        float _22642;
        do
        {
            float3 _5707 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5710 = floor(_5707 * float3(1.52587890625e-05));
            float3 _5715 = _5707 - (_5710 * 65536.0);
            float3 _5718 = floor(_5715 * float3(0.00390625));
            float3 _5726 = _5715 - (_5718 * 256.0);
            _5736 = (float3(_5726.x, _5718.x, _5710.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5743 = float2(_5726.y, _5718.y) * float2(0.0039215688593685626983642578125);
            float _5746 = _5710.y - 128.0;
            float _5752 = floor(_5746 * 0.03125) * 0.3333333432674407958984375;
            float3 _5758 = fast::normalize(in.m_2980);
            float _5762 = dot(_5758, in.m_2986.xyz);
            float _5774 = (_5762 / fast::max(length(in.m_2986.xyz - (_5758 * _5762)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5774) < (-2.0))
            {
                _22642 = 0.0;
                break;
            }
            float3 _5782 = in.m_3014 * (4.0 * exp2(mod(_5746, 32.0) * 0.3333333432674407958984375));
            float3 _5826 = floor(_5782);
            float3 _5829 = _5782 - _5826;
            float3 _5837 = (_5829 * _5829) * (float3(3.0) - (_5829 * 2.0));
            uint3 _5904 = uint3(int3(_5826));
            uint _5917 = (((_5904.x * 1597334677u) ^ (_5904.y * 3812015801u)) ^ (_5904.z * 2798796415u)) * 1597334677u;
            uint3 _5932 = uint3(int3(_5826 + float3(1.0, 0.0, 0.0)));
            uint _5945 = (((_5932.x * 1597334677u) ^ (_5932.y * 3812015801u)) ^ (_5932.z * 2798796415u)) * 1597334677u;
            float _5846 = _5837.x;
            uint3 _5960 = uint3(int3(_5826 + float3(0.0, 1.0, 0.0)));
            uint _5973 = (((_5960.x * 1597334677u) ^ (_5960.y * 3812015801u)) ^ (_5960.z * 2798796415u)) * 1597334677u;
            uint3 _5988 = uint3(int3(_5826 + float3(1.0, 1.0, 0.0)));
            uint _6001 = (((_5988.x * 1597334677u) ^ (_5988.y * 3812015801u)) ^ (_5988.z * 2798796415u)) * 1597334677u;
            float _5862 = _5837.y;
            uint3 _6016 = uint3(int3(_5826 + float3(0.0, 0.0, 1.0)));
            uint _6029 = (((_6016.x * 1597334677u) ^ (_6016.y * 3812015801u)) ^ (_6016.z * 2798796415u)) * 1597334677u;
            uint3 _6044 = uint3(int3(_5826 + float3(1.0, 0.0, 1.0)));
            uint _6057 = (((_6044.x * 1597334677u) ^ (_6044.y * 3812015801u)) ^ (_6044.z * 2798796415u)) * 1597334677u;
            uint3 _6072 = uint3(int3(_5826 + float3(0.0, 1.0, 1.0)));
            uint _6085 = (((_6072.x * 1597334677u) ^ (_6072.y * 3812015801u)) ^ (_6072.z * 2798796415u)) * 1597334677u;
            uint3 _6100 = uint3(int3(_5826 + float3(1.0)));
            uint _6113 = (((_6100.x * 1597334677u) ^ (_6100.y * 3812015801u)) ^ (_6100.z * 2798796415u)) * 1597334677u;
            float3 _5788 = (_5782 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6139 = floor(_5788);
            float3 _6142 = _5788 - _6139;
            float3 _6150 = (_6142 * _6142) * (float3(3.0) - (_6142 * 2.0));
            uint3 _6217 = uint3(int3(_6139));
            uint _6230 = (((_6217.x * 1597334677u) ^ (_6217.y * 3812015801u)) ^ (_6217.z * 2798796415u)) * 1597334677u;
            uint3 _6245 = uint3(int3(_6139 + float3(1.0, 0.0, 0.0)));
            uint _6258 = (((_6245.x * 1597334677u) ^ (_6245.y * 3812015801u)) ^ (_6245.z * 2798796415u)) * 1597334677u;
            float _6159 = _6150.x;
            uint3 _6273 = uint3(int3(_6139 + float3(0.0, 1.0, 0.0)));
            uint _6286 = (((_6273.x * 1597334677u) ^ (_6273.y * 3812015801u)) ^ (_6273.z * 2798796415u)) * 1597334677u;
            uint3 _6301 = uint3(int3(_6139 + float3(1.0, 1.0, 0.0)));
            uint _6314 = (((_6301.x * 1597334677u) ^ (_6301.y * 3812015801u)) ^ (_6301.z * 2798796415u)) * 1597334677u;
            float _6175 = _6150.y;
            uint3 _6329 = uint3(int3(_6139 + float3(0.0, 0.0, 1.0)));
            uint _6342 = (((_6329.x * 1597334677u) ^ (_6329.y * 3812015801u)) ^ (_6329.z * 2798796415u)) * 1597334677u;
            uint3 _6357 = uint3(int3(_6139 + float3(1.0, 0.0, 1.0)));
            uint _6370 = (((_6357.x * 1597334677u) ^ (_6357.y * 3812015801u)) ^ (_6357.z * 2798796415u)) * 1597334677u;
            uint3 _6385 = uint3(int3(_6139 + float3(0.0, 1.0, 1.0)));
            uint _6398 = (((_6385.x * 1597334677u) ^ (_6385.y * 3812015801u)) ^ (_6385.z * 2798796415u)) * 1597334677u;
            uint3 _6413 = uint3(int3(_6139 + float3(1.0)));
            uint _6426 = (((_6413.x * 1597334677u) ^ (_6413.y * 3812015801u)) ^ (_6413.z * 2798796415u)) * 1597334677u;
            float _5793 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5752);
            float _5797 = ((mix(mix(mix(float((_5917 ^ (_5917 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5945 ^ (_5945 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5846), mix(float((_5973 ^ (_5973 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6001 ^ (_6001 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5846), _5862), mix(mix(float((_6029 ^ (_6029 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6057 ^ (_6057 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5846), mix(float((_6085 ^ (_6085 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6113 ^ (_6113 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5846), _5862), _5837.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6230 ^ (_6230 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6258 ^ (_6258 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6159), mix(float((_6286 ^ (_6286 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6314 ^ (_6314 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6159), _6175), mix(mix(float((_6342 ^ (_6342 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6370 ^ (_6370 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6159), mix(float((_6398 ^ (_6398 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6426 ^ (_6426 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6159), _6175), _6150.z) * 0.3499999940395355224609375)) - 0.5;
            _22642 = smoothstep(-_5793, _5793, (_5774 + (-24.450000762939453125)) + (_5797 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5752)));
            break;
        } while(false);
        _23440 = _5743;
        _23381 = _22642;
        _22926 = mix(_22644, (in.m_4002.xyz * _5736) * mix(float3(1.0), _22641.xyz * 2.0, float3(0.5)), float3(_22642));
    }
    else
    {
        _23440 = float2(0.0);
        _23381 = 0.0;
        _22926 = _22644;
    }
    float3 _4083 = fast::normalize(in.m_2980);
    bool _4087 = _2910._m6.w < (-0.5);
    float3 _22648;
    float3 _22656;
    float4 _23279;
    if (_4087)
    {
        float4 _4097 = _3916.sample(_2567, in.m_3969);
        float3 _4107 = in.m_2986.xyz - (_4083 * dot(_4083, in.m_2986.xyz));
        float3 _22647;
        if (dot(_4107, _4107) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4115 = fast::normalize(_4107);
            _22647 = fast::normalize(((_4115 * ((_4097.x * 2.0) - 1.0)) + ((cross(_4083, _4115) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * ((_4097.y * 2.0) - 1.0))) + (_4083 * ((_4097.z * 2.0) - 1.0)));
        }
        else
        {
            _22647 = _4083;
        }
        float3 _22674;
        if (_3987)
        {
            _22674 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * _22647);
        }
        else
        {
            _22674 = _22659;
        }
        _23279 = _4097;
        _22656 = _22674;
        _22648 = _22647;
    }
    else
    {
        _23279 = float4(0.5, 0.5, 1.0, 1.0);
        _22656 = _22659;
        _22648 = _4083;
    }
    bool _4171 = _2910._m6.y > 0.5;
    float3 _22834;
    if (_4171 && _3987)
    {
        bool _6473 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6476 = sign(_22656 + float3(9.9999999747524270787835121154785e-07));
        float3 _22780;
        if (_22679.x > 0.0)
        {
            bool3 _6482 = bool3(_6473);
            float3 _6483 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6482);
            float3 _6486 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6482);
            float3 _6491 = float3(_6476.x, 0.0, 0.0);
            float4 _6604 = _3378.sample(_2567, _22698, gradient2d(_22717.xy, _22717.zw));
            float3 _22730;
            if (_2910._m6.z > 0.5)
            {
                float2 _22729;
                if (_2910._m6.z > 1.5)
                {
                    _22729 = _6604.xw;
                }
                else
                {
                    _22729 = _6604.xy;
                }
                float2 _6666 = (_22729 * 2.0) - float2(1.0);
                _22730 = float3(_6666, sqrt(fast::clamp(1.0 - dot(_6666, _6666), 0.0, 1.0)));
            }
            else
            {
                _22730 = (_6604.xyz * 2.0) - float3(1.0);
            }
            float2 _6688 = _22730.xy * _2910._m4.z;
            float3 _21216 = _22730;
            _21216.x = _6688.x;
            _21216.y = _6688.y;
            float3 _6616 = float3(dot(_22656, _6483), dot(_22656, _6486), dot(_22656, _6491)) + float3(0.0, 0.0, 1.0);
            float3 _6618 = _21216 * float3(-1.0, -1.0, 1.0);
            float3 _6629 = ((_6616 * dot(_6616, _6618)) / float3(_6616.z)) - _6618;
            _22780 = (((_6483 * _6629.x) + (_6486 * _6629.y)) + (_6491 * _6629.z)) * _22679.x;
        }
        else
        {
            _22780 = float3(0.0);
        }
        float3 _22829;
        if (_22679.y > 0.0)
        {
            bool3 _6507 = bool3(_2910._m7.y > 1.5);
            float3 _6508 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6507);
            float3 _6512 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6507);
            float3 _6517 = float3(0.0, _6476.y, 0.0);
            float4 _6709 = _3378.sample(_2567, _22742, gradient2d(_22762.xy, _22762.zw));
            float3 _22774;
            if (_2910._m6.z > 0.5)
            {
                float2 _22773;
                if (_2910._m6.z > 1.5)
                {
                    _22773 = _6709.xw;
                }
                else
                {
                    _22773 = _6709.xy;
                }
                float2 _6771 = (_22773 * 2.0) - float2(1.0);
                _22774 = float3(_6771, sqrt(fast::clamp(1.0 - dot(_6771, _6771), 0.0, 1.0)));
            }
            else
            {
                _22774 = (_6709.xyz * 2.0) - float3(1.0);
            }
            float2 _6793 = _22774.xy * _2910._m4.z;
            float3 _21227 = _22774;
            _21227.x = _6793.x;
            _21227.y = _6793.y;
            float3 _6721 = float3(dot(_22656, _6508), dot(_22656, _6512), dot(_22656, _6517)) + float3(0.0, 0.0, 1.0);
            float3 _6723 = _21227 * float3(-1.0, -1.0, 1.0);
            float3 _6734 = ((_6721 * dot(_6721, _6723)) / float3(_6721.z)) - _6723;
            _22829 = _22780 + ((((_6508 * _6734.x) + (_6512 * _6734.y)) + (_6517 * _6734.z)) * _22679.y);
        }
        else
        {
            _22829 = _22780;
        }
        float3 _22830;
        if (_22679.z > 0.0)
        {
            bool3 _6532 = bool3(_6473);
            float3 _6533 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6532);
            float3 _6536 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6532);
            float3 _6541 = float3(0.0, 0.0, _6476.z);
            float4 _6814 = _3378.sample(_2567, _22789, gradient2d(_22811.xy, _22811.zw));
            float3 _22823;
            if (_2910._m6.z > 0.5)
            {
                float2 _22822;
                if (_2910._m6.z > 1.5)
                {
                    _22822 = _6814.xw;
                }
                else
                {
                    _22822 = _6814.xy;
                }
                float2 _6876 = (_22822 * 2.0) - float2(1.0);
                _22823 = float3(_6876, sqrt(fast::clamp(1.0 - dot(_6876, _6876), 0.0, 1.0)));
            }
            else
            {
                _22823 = (_6814.xyz * 2.0) - float3(1.0);
            }
            float2 _6898 = _22823.xy * _2910._m4.z;
            float3 _21238 = _22823;
            _21238.x = _6898.x;
            _21238.y = _6898.y;
            float3 _6826 = float3(dot(_22656, _6533), dot(_22656, _6536), dot(_22656, _6541)) + float3(0.0, 0.0, 1.0);
            float3 _6828 = _21238 * float3(-1.0, -1.0, 1.0);
            float3 _6839 = ((_6826 * dot(_6826, _6828)) / float3(_6826.z)) - _6828;
            _22830 = _22829 + ((((_6533 * _6839.x) + (_6536 * _6839.y)) + (_6541 * _6839.z)) * _22679.z);
        }
        else
        {
            _22830 = _22829;
        }
        float3 _6562 = cross(in.m_3122, in.m_3124);
        _22834 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6562) * _22830) * ((dot(_6562, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22835;
        if (_4171)
        {
            float3 _4192 = in.m_2986.xyz - (_22648 * dot(_22648, in.m_2986.xyz));
            float3 _22836;
            if (dot(_4192, _4192) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4200 = fast::normalize(_4192);
                float4 _4215 = _3378.sample(_2567, _3983);
                float3 _22651;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22650;
                    if (_2910._m6.z > 1.5)
                    {
                        _22650 = _4215.xw;
                    }
                    else
                    {
                        _22650 = _4215.xy;
                    }
                    float2 _4236 = (_22650 * 2.0) - float2(1.0);
                    _22651 = float3(_4236, sqrt(fast::clamp(1.0 - dot(_4236, _4236), 0.0, 1.0)));
                }
                else
                {
                    _22651 = (_4215.xyz * 2.0) - float3(1.0);
                }
                float2 _4258 = _22651.xy * _2910._m4.z;
                _22836 = fast::normalize(((_4200 * _4258.x) + ((cross(_22648, _4200) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4258.y)) + (_22648 * _22651.z));
            }
            else
            {
                _22836 = _22648;
            }
            _22835 = _22836;
        }
        else
        {
            _22835 = _22648;
        }
        _22834 = _22835;
    }
    bool _4281 = _2910._m5.w > 0.5;
    float _22831;
    if (_4281)
    {
        _22831 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22831 = 0.0;
    }
    bool _4299;
    if (_4281)
    {
        _4299 = !gl_FrontFacing;
    }
    else
    {
        _4299 = _4281;
    }
    float3 _23511;
    if (_4299 && (_22831 <= 0.0))
    {
        _23511 = -_22834;
    }
    else
    {
        _23511 = _22834;
    }
    float3 _4311 = fast::normalize(_317._m4.xyz);
    float3 _4317 = _317._m6.xyz - in.m_3602;
    float3 _4318 = fast::normalize(_4317);
    float3 _4323 = fast::normalize(_4311 + _4318);
    float3 _4329 = _4083 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4334 = in.m_4331.x > 0.5;
    float3 _23492;
    float _23558;
    if ((_317._m5.w > 0.5) && _4334)
    {
        float _22892;
        float3 _22893;
        do
        {
            int _6924 = int(_317._m21.x);
            float _6932 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22837;
            _22837 = 0;
            for (;;)
            {
                bool _6938 = _22837 < (_6924 - 1);
                bool _6946;
                if (_6938)
                {
                    _6946 = _6932 > _317._m16[_22837];
                }
                else
                {
                    _6946 = _6938;
                }
                if (_6946)
                {
                    _22837++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6932 > _317._m16[_22837])
            {
                _22893 = float3(1.0);
                _22892 = 1.0;
                break;
            }
            float _22850;
            do
            {
                float4 _7048 = _317._m14[_22837] * float4(in.m_3602 + (_4329 * _317._m18[_22837]), 1.0);
                float _7051 = _7048.x;
                bool _7052 = _7051 < 0.0;
                bool _7059;
                if (!_7052)
                {
                    _7059 = _7051 > 1.0;
                }
                else
                {
                    _7059 = _7052;
                }
                bool _7066;
                if (!_7059)
                {
                    _7066 = _7048.y < 0.0;
                }
                else
                {
                    _7066 = _7059;
                }
                bool _7073;
                if (!_7066)
                {
                    _7073 = _7048.y > 1.0;
                }
                else
                {
                    _7073 = _7066;
                }
                if (_7073)
                {
                    _22850 = 1.0;
                    break;
                }
                float2 _7086 = float2(float(_22837 & 1), float(_22837 >> 1)) * _317._m23.xy;
                float _7093 = fast::min(_7048.z, 1.0) - _317._m19[_22837];
                float2 _7112 = _317._m22.xy * 0.5;
                float2 _7117 = _7086 + (_7048.xy * _317._m23.xy);
                float4 _7130 = float4(_7086 + _7112, (_7086 + _317._m23.xy) - _7112);
                float _22849;
                do
                {
                    int _7156 = int(_317._m22.z);
                    if (_7156 <= 0)
                    {
                        _22849 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7117, _7130.xy, _7130.zw), _7093).xy, _7093);
                        break;
                    }
                    float2 _7179 = (_7117 / _317._m22.xy) + float2(0.5);
                    float2 _7180 = floor(_7179);
                    float2 _7185 = _7179 - _7180;
                    float2 _7188 = _7180 - float2(0.5);
                    bool _7192 = _7156 == 1;
                    spvUnsafeArray<float2, 3> _7140;
                    spvUnsafeArray<float2, 3> _7141;
                    if (_7192)
                    {
                        float2 _7195 = _7185 * 2.0;
                        _7140[0] = float2(3.0) - _7195;
                        _7140[1] = float2(1.0) + _7195;
                        _7141[0] = ((float2(2.0) - _7185) / _7140[0]) - float2(1.0);
                        _7141[1] = (_7185 / _7140[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7222 = _7185 * 3.0;
                        _7140[0] = float2(4.0) - _7222;
                        _7140[1] = float2(7.0);
                        _7140[2] = float2(1.0) + _7222;
                        _7141[0] = ((float2(3.0) - (_7185 * 2.0)) / _7140[0]) - float2(2.0);
                        _7141[1] = (float2(3.0) + _7185) / _7140[1];
                        _7141[2] = (_7185 / _7140[2]) + float2(2.0);
                    }
                    int _24613 = _7192 ? 2 : 3;
                    int _22839;
                    float _22842;
                    _22842 = 0.0;
                    _22839 = 0;
                    float _22848;
                    for (; _22839 < _24613; _22842 = _22848, _22839++)
                    {
                        _22848 = _22842;
                        for (int _22845 = 0; _22845 < _24613; )
                        {
                            _22848 += ((_7140[_22845].x * _7140[_22839].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7188 + float2(_7141[_22845].x, _7141[_22839].y)), _7130.xy, _7130.zw), _7093).xy, _7093));
                            _22845++;
                            continue;
                        }
                    }
                    _22849 = _22842 * (_7192 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22850 = _22849;
                break;
            } while(false);
            float3 _22887;
            float _22890;
            if (_6932 > _317._m17[_22837])
            {
                float _6986 = (_6932 - _317._m17[_22837]) / (_317._m16[_22837] - _317._m17[_22837]);
                int _6988 = _22837 + 1;
                float3 _22888;
                float _22891;
                if (_6988 < _6924)
                {
                    float _22870;
                    do
                    {
                        float4 _7335 = _317._m14[_6988] * float4(in.m_3602 + (_4329 * _317._m18[_6988]), 1.0);
                        float _7338 = _7335.x;
                        bool _7339 = _7338 < 0.0;
                        bool _7346;
                        if (!_7339)
                        {
                            _7346 = _7338 > 1.0;
                        }
                        else
                        {
                            _7346 = _7339;
                        }
                        bool _7353;
                        if (!_7346)
                        {
                            _7353 = _7335.y < 0.0;
                        }
                        else
                        {
                            _7353 = _7346;
                        }
                        bool _7360;
                        if (!_7353)
                        {
                            _7360 = _7335.y > 1.0;
                        }
                        else
                        {
                            _7360 = _7353;
                        }
                        if (_7360)
                        {
                            _22870 = 1.0;
                            break;
                        }
                        float2 _7373 = float2(float(_6988 & 1), float(_6988 >> 1)) * _317._m23.xy;
                        float _7380 = fast::min(_7335.z, 1.0) - _317._m19[_6988];
                        float2 _7399 = _317._m22.xy * 0.5;
                        float2 _7404 = _7373 + (_7335.xy * _317._m23.xy);
                        float4 _7417 = float4(_7373 + _7399, (_7373 + _317._m23.xy) - _7399);
                        float _22869;
                        do
                        {
                            int _7443 = int(_317._m22.z);
                            if (_7443 <= 0)
                            {
                                _22869 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7404, _7417.xy, _7417.zw), _7380).xy, _7380);
                                break;
                            }
                            float2 _7466 = (_7404 / _317._m22.xy) + float2(0.5);
                            float2 _7467 = floor(_7466);
                            float2 _7472 = _7466 - _7467;
                            float2 _7475 = _7467 - float2(0.5);
                            bool _7479 = _7443 == 1;
                            spvUnsafeArray<float2, 3> _7427;
                            spvUnsafeArray<float2, 3> _7428;
                            if (_7479)
                            {
                                float2 _7482 = _7472 * 2.0;
                                _7427[0] = float2(3.0) - _7482;
                                _7427[1] = float2(1.0) + _7482;
                                _7428[0] = ((float2(2.0) - _7472) / _7427[0]) - float2(1.0);
                                _7428[1] = (_7472 / _7427[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7509 = _7472 * 3.0;
                                _7427[0] = float2(4.0) - _7509;
                                _7427[1] = float2(7.0);
                                _7427[2] = float2(1.0) + _7509;
                                _7428[0] = ((float2(3.0) - (_7472 * 2.0)) / _7427[0]) - float2(2.0);
                                _7428[1] = (float2(3.0) + _7472) / _7427[1];
                                _7428[2] = (_7472 / _7427[2]) + float2(2.0);
                            }
                            int _24615 = _7479 ? 2 : 3;
                            int _22859;
                            float _22862;
                            _22862 = 0.0;
                            _22859 = 0;
                            float _22868;
                            for (; _22859 < _24615; _22862 = _22868, _22859++)
                            {
                                _22868 = _22862;
                                for (int _22865 = 0; _22865 < _24615; )
                                {
                                    _22868 += ((_7427[_22865].x * _7427[_22859].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7475 + float2(_7428[_22865].x, _7428[_22859].y)), _7417.xy, _7417.zw), _7380).xy, _7380));
                                    _22865++;
                                    continue;
                                }
                            }
                            _22869 = _22862 * (_7479 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22870 = _22869;
                        break;
                    } while(false);
                    _22891 = mix(_22850, _22870, _6986);
                    _22888 = mix(_691[_22837], _691[_6988], float3(_6986));
                }
                else
                {
                    _22891 = mix(_22850, 1.0, _6986);
                    _22888 = _691[_22837];
                }
                _22890 = _22891;
                _22887 = _22888;
            }
            else
            {
                _22890 = _22850;
                _22887 = _691[_22837];
            }
            _22893 = select(float3(1.0), _22887, bool3(_317._m22.w > 0.5));
            _22892 = _22890;
            break;
        } while(false);
        _23558 = _22892;
        _23492 = _22926 * _22893;
    }
    else
    {
        _23558 = 1.0;
        _23492 = _22926;
    }
    float3 _4360 = _317._m5.xyz * _317._m4.w;
    bool _4364 = _2910._m6.w > 0.5;
    float _23226;
    if (_4364)
    {
        _23226 = 1.0;
    }
    else
    {
        float4 _23225;
        if (_3987)
        {
            float4 _23149;
            if (_22679.x > 0.0)
            {
                _23149 = _3916.sample(_2567, _22698, gradient2d(_22717.xy, _22717.zw)) * _22679.x;
            }
            else
            {
                _23149 = float4(0.0);
            }
            float4 _23223;
            if (_22679.y > 0.0)
            {
                _23223 = _23149 + (_3916.sample(_2567, _22742, gradient2d(_22762.xy, _22762.zw)) * _22679.y);
            }
            else
            {
                _23223 = _23149;
            }
            float4 _23224;
            if (_22679.z > 0.0)
            {
                _23224 = _23223 + (_3916.sample(_2567, _22789, gradient2d(_22811.xy, _22811.zw)) * _22679.z);
            }
            else
            {
                _23224 = _23223;
            }
            _23225 = _23224;
        }
        else
        {
            _23225 = _3916.sample(_2567, _3983);
        }
        _23226 = 1.0 + (_2910._m4.w * (_23225.x - 1.0));
    }
    float _23318;
    if (_4087)
    {
        float4 _23265;
        if (_3987)
        {
            float4 _23251;
            if (_22679.x > 0.0)
            {
                _23251 = _4397.sample(_2567, _22698, gradient2d(_22717.xy, _22717.zw)) * _22679.x;
            }
            else
            {
                _23251 = float4(0.0);
            }
            float4 _23263;
            if (_22679.y > 0.0)
            {
                _23263 = _23251 + (_4397.sample(_2567, _22742, gradient2d(_22762.xy, _22762.zw)) * _22679.y);
            }
            else
            {
                _23263 = _23251;
            }
            float4 _23264;
            if (_22679.z > 0.0)
            {
                _23264 = _23263 + (_4397.sample(_2567, _22789, gradient2d(_22811.xy, _22811.zw)) * _22679.z);
            }
            else
            {
                _23264 = _23263;
            }
            _23265 = _23264;
        }
        else
        {
            _23265 = _4397.sample(_2567, _3983);
        }
        _23318 = (1.0 + (_2910._m4.w * (_23265.x - 1.0))) * _23279.w;
    }
    else
    {
        _23318 = _23226;
    }
    float _4416 = abs(in.m_2986.w);
    float _23660;
    if (_4416 > 0.0)
    {
        _23660 = _23318 * fast::min(_4416, 1.0);
    }
    else
    {
        _23660 = _23318;
    }
    float3 _24213;
    if (!_4281)
    {
        float _4432 = dot(_23511, _4311);
        bool _4457 = _317._m29.x > 0.5;
        float3 _24188;
        if (_4457)
        {
            float _7782 = (_317._m29.z * _23511.x) - (_317._m29.w * _23511.z);
            float _7795 = (_317._m29.w * _23511.x) + (_317._m29.z * _23511.z);
            float _7813 = 1.09254801273345947265625 * _7782;
            spvUnsafeArray<float, 9> _21116 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23511.y, 0.48860299587249755859375 * _7795, 0.48860299587249755859375 * _7782, _7813 * _23511.y, (1.09254801273345947265625 * _23511.y) * _7795, 0.3153919875621795654296875 * (((3.0 * _7795) * _7795) - 1.0), _7813 * _7795, 0.546274006366729736328125 * ((_7782 * _7782) - (_23511.y * _23511.y)) });
            spvUnsafeArray<float, 9> _7727 = _21116;
            float3 _24187;
            _24187 = float3(0.0);
            for (int _24186 = 0; _24186 < 9; )
            {
                _24187 += (_2565.read(uint2((int2(496, 256) + int2(_24186, 0))), 0).xyz * _7727[_24186]);
                _24186++;
                continue;
            }
            _24188 = fast::max(_24187, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24188 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23511.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4482 = (_23492 * ((_24188 * _23660) + ((_4360 * fast::max(_4432, 0.0)) * _23558))) + ((_4360 * ((powr(fast::max(dot(_23511, _4323), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4432))) * _23558);
        float3 _24215;
        if (_317._m34.y > 0.5)
        {
            float3 _24199;
            if (_4457)
            {
                float _7928 = (_317._m29.z * _23511.x) - (_317._m29.w * _23511.z);
                float _7941 = (_317._m29.w * _23511.x) + (_317._m29.z * _23511.z);
                float _7959 = 1.09254801273345947265625 * _7928;
                spvUnsafeArray<float, 9> _21097 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23511.y, 0.48860299587249755859375 * _7941, 0.48860299587249755859375 * _7928, _7959 * _23511.y, (1.09254801273345947265625 * _23511.y) * _7941, 0.3153919875621795654296875 * (((3.0 * _7941) * _7941) - 1.0), _7959 * _7941, 0.546274006366729736328125 * ((_7928 * _7928) - (_23511.y * _23511.y)) });
                spvUnsafeArray<float, 9> _7873 = _21097;
                float3 _24198;
                _24198 = float3(0.0);
                for (int _24197 = 0; _24197 < 9; )
                {
                    _24198 += (_2565.read(uint2((int2(496, 256) + int2(_24197, 0))), 0).xyz * _7873[_24197]);
                    _24197++;
                    continue;
                }
                _24199 = fast::max(_24198, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _24199 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23511.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _8136 = int(_317._m34.y);
            int _8139 = int(_317._m34.x);
            float3 _24205;
            _24205 = _24199;
            float3 _24503;
            for (int _24204 = 0; _24204 < _8136; _24205 = _24503, _24204++)
            {
                int _8151 = 8 * (_8139 + _24204);
                float4 _8360 = as_type<float4>(_1315._m0[_8151 + 3]);
                float4 _8404 = as_type<float4>(_1315._m0[_8151]);
                float4 _8410 = as_type<float4>(_1315._m0[_8151 + 1]);
                float4 _8416 = as_type<float4>(_1315._m0[_8151 + 2]);
                float3 _8378 = _8404.xyz;
                float _8382 = _8404.w;
                float3 _8385 = _8410.xyz;
                float _8389 = _8410.w;
                float3 _8392 = _8416.xyz;
                float _8396 = _8416.w;
                float3 _8398 = float3(dot(_8378, in.m_3602) + _8382, dot(_8385, in.m_3602) + _8389, dot(_8392, in.m_3602) + _8396);
                float3 _8160 = _8360.xyz;
                float _8162 = _8360.w;
                float _24466;
                do
                {
                    float3 _8428 = _8160 - abs(_8398);
                    float _8436 = fast::min(_8428.x, fast::min(_8428.y, _8428.z));
                    if (_8436 <= 0.0)
                    {
                        _24466 = 0.0;
                        break;
                    }
                    if (_8162 <= 0.0)
                    {
                        _24466 = 1.0;
                        break;
                    }
                    float _8448 = fast::min(_8436 / _8162, 1.0);
                    _24466 = (_8448 * _8448) * (3.0 - (2.0 * _8448));
                    break;
                } while(false);
                if (_24466 <= 0.0)
                {
                    _24503 = _24205;
                    continue;
                }
                float3 _8171 = as_type<float4>(_1315._m0[_8151 + 4]).xyz;
                float4 _8469 = as_type<float4>(_1315._m0[_8151 + 5]);
                int _8475 = int(((device uint*)&_1315._m0[_8151 + 6])[0u]);
                float _8485 = dot(_8378, _23511);
                float _8491 = dot(_8385, _23511);
                float _8497 = dot(_8392, _23511);
                float3 _8498 = float3(_8485, _8491, _8497);
                float3 _8191 = (in.m_3602 + (_23511 * _8469.x)) + (_4318 * _8469.y);
                float3 _8210 = fast::clamp((((float3(dot(_8378, _8191) + _8382, dot(_8385, _8191) + _8389, dot(_8392, _8191) + _8396) + _8160) / fast::max(_8160 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8171) - float3(0.5), float3(0.0), _8171 - float3(1.0));
                int3 _8212 = int3(_8171);
                int3 _8219 = min(int3(_8210), max((_8212 - int3(2)), int3(0)));
                float3 _8223 = _8210 - float3(_8219);
                float _8578 = 0.48860299587249755859375 * _8491;
                float _8581 = 0.48860299587249755859375 * _8497;
                float _8584 = 0.48860299587249755859375 * _8485;
                float _8589 = 1.09254801273345947265625 * _8485;
                float _8592 = _8589 * _8491;
                float _8598 = (1.09254801273345947265625 * _8491) * _8497;
                float _8606 = 0.3153919875621795654296875 * (((3.0 * _8497) * _8497) - 1.0);
                float _8612 = _8589 * _8497;
                float _8626 = 0.546274006366729736328125 * ((_8485 * _8485) - (_8491 * _8491));
                int3 _8645 = _8212 - int3(1);
                int3 _8646 = min(_8219, _8645);
                int _8651 = _8212.x;
                int _8655 = _8212.y;
                int _8663 = _8475 + ((_8646.x + (_8651 * (_8646.y + (_8655 * _8646.z)))) * 4);
                float3 _8666 = float3(1.0) - _8223;
                float3 _8684 = (((((float3(_8646) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _8694 = dot(_8684 * rsqrt(fast::max(dot(_8684, _8684), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                float _8697 = _8666.x;
                float _8699 = _8666.y;
                float _8700 = _8697 * _8699;
                float _8702 = _8666.z;
                int _8726 = _8663 + 3;
                float _8712 = ((_8700 * _8702) * ((0.25 * (_8694 * _8694)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8726])[1u])).y > 0.5);
                int _8756 = _8663 + 1;
                int _8760 = _8663 + 2;
                float2 _8772 = float2(as_type<half2>(_1315._m0[_8663].y));
                float2 _8781 = float2(as_type<half2>(_1315._m0[_8756].x));
                float2 _8790 = float2(as_type<half2>(_1315._m0[_8756].w));
                float2 _8799 = float2(as_type<half2>(_1315._m0[_8760].z));
                float3 _8887 = (((((((float3(float2(as_type<half2>(_1315._m0[_8663].x)), _8772.x) * 0.2820949852466583251953125) + (float3(_8772.y, float2(as_type<half2>(_1315._m0[_8663].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_8663].w)), _8781.x) * _8581)) + (float3(_8781.y, float2(as_type<half2>(_1315._m0[_8756].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_8756].z)), _8790.x) * _8592)) + (float3(_8790.y, float2(as_type<half2>(_1315._m0[_8760].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_8760].y)), _8799.x) * _8606)) + (float3(_8799.y, float2(as_type<half2>(_1315._m0[_8760].w))) * _8612);
                int3 _8915 = min((_8219 + int3(1, 0, 0)), _8645);
                int _8932 = _8475 + ((_8915.x + (_8651 * (_8915.y + (_8655 * _8915.z)))) * 4);
                float3 _8953 = (((((float3(_8915) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _8963 = dot(_8953 * rsqrt(fast::max(dot(_8953, _8953), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                float _8969 = _8223.x * _8699;
                int _8995 = _8932 + 3;
                float _8981 = ((_8969 * _8702) * ((0.25 * (_8963 * _8963)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8995])[1u])).y > 0.5);
                int _9025 = _8932 + 1;
                int _9029 = _8932 + 2;
                float2 _9041 = float2(as_type<half2>(_1315._m0[_8932].y));
                float2 _9050 = float2(as_type<half2>(_1315._m0[_9025].x));
                float2 _9059 = float2(as_type<half2>(_1315._m0[_9025].w));
                float2 _9068 = float2(as_type<half2>(_1315._m0[_9029].z));
                float3 _9156 = (((((((float3(float2(as_type<half2>(_1315._m0[_8932].x)), _9041.x) * 0.2820949852466583251953125) + (float3(_9041.y, float2(as_type<half2>(_1315._m0[_8932].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_8932].w)), _9050.x) * _8581)) + (float3(_9050.y, float2(as_type<half2>(_1315._m0[_9025].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_9025].z)), _9059.x) * _8592)) + (float3(_9059.y, float2(as_type<half2>(_1315._m0[_9029].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_9029].y)), _9068.x) * _8606)) + (float3(_9068.y, float2(as_type<half2>(_1315._m0[_9029].w))) * _8612);
                int3 _9184 = min((_8219 + int3(0, 1, 0)), _8645);
                int _9201 = _8475 + ((_9184.x + (_8651 * (_9184.y + (_8655 * _9184.z)))) * 4);
                float3 _9222 = (((((float3(_9184) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _9232 = dot(_9222 * rsqrt(fast::max(dot(_9222, _9222), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                float _9238 = _8697 * _8223.y;
                int _9264 = _9201 + 3;
                float _9250 = ((_9238 * _8702) * ((0.25 * (_9232 * _9232)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9264])[1u])).y > 0.5);
                int _9294 = _9201 + 1;
                int _9298 = _9201 + 2;
                float2 _9310 = float2(as_type<half2>(_1315._m0[_9201].y));
                float2 _9319 = float2(as_type<half2>(_1315._m0[_9294].x));
                float2 _9328 = float2(as_type<half2>(_1315._m0[_9294].w));
                float2 _9337 = float2(as_type<half2>(_1315._m0[_9298].z));
                float3 _9425 = (((((((float3(float2(as_type<half2>(_1315._m0[_9201].x)), _9310.x) * 0.2820949852466583251953125) + (float3(_9310.y, float2(as_type<half2>(_1315._m0[_9201].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9201].w)), _9319.x) * _8581)) + (float3(_9319.y, float2(as_type<half2>(_1315._m0[_9294].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_9294].z)), _9328.x) * _8592)) + (float3(_9328.y, float2(as_type<half2>(_1315._m0[_9298].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_9298].y)), _9337.x) * _8606)) + (float3(_9337.y, float2(as_type<half2>(_1315._m0[_9298].w))) * _8612);
                int3 _9453 = min((_8219 + int3(1, 1, 0)), _8645);
                int _9470 = _8475 + ((_9453.x + (_8651 * (_9453.y + (_8655 * _9453.z)))) * 4);
                float3 _9491 = (((((float3(_9453) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _9501 = dot(_9491 * rsqrt(fast::max(dot(_9491, _9491), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                float _9507 = _8223.x * _8223.y;
                int _9533 = _9470 + 3;
                float _9519 = ((_9507 * _8702) * ((0.25 * (_9501 * _9501)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9533])[1u])).y > 0.5);
                int _9563 = _9470 + 1;
                int _9567 = _9470 + 2;
                float2 _9579 = float2(as_type<half2>(_1315._m0[_9470].y));
                float2 _9588 = float2(as_type<half2>(_1315._m0[_9563].x));
                float2 _9597 = float2(as_type<half2>(_1315._m0[_9563].w));
                float2 _9606 = float2(as_type<half2>(_1315._m0[_9567].z));
                float3 _9694 = (((((((float3(float2(as_type<half2>(_1315._m0[_9470].x)), _9579.x) * 0.2820949852466583251953125) + (float3(_9579.y, float2(as_type<half2>(_1315._m0[_9470].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9470].w)), _9588.x) * _8581)) + (float3(_9588.y, float2(as_type<half2>(_1315._m0[_9563].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_9563].z)), _9597.x) * _8592)) + (float3(_9597.y, float2(as_type<half2>(_1315._m0[_9567].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_9567].y)), _9606.x) * _8606)) + (float3(_9606.y, float2(as_type<half2>(_1315._m0[_9567].w))) * _8612);
                int3 _9722 = min((_8219 + int3(0, 0, 1)), _8645);
                int _9739 = _8475 + ((_9722.x + (_8651 * (_9722.y + (_8655 * _9722.z)))) * 4);
                float3 _9760 = (((((float3(_9722) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _9770 = dot(_9760 * rsqrt(fast::max(dot(_9760, _9760), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                int _9802 = _9739 + 3;
                float _9788 = ((_8700 * _8223.z) * ((0.25 * (_9770 * _9770)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9802])[1u])).y > 0.5);
                int _9832 = _9739 + 1;
                int _9836 = _9739 + 2;
                float2 _9848 = float2(as_type<half2>(_1315._m0[_9739].y));
                float2 _9857 = float2(as_type<half2>(_1315._m0[_9832].x));
                float2 _9866 = float2(as_type<half2>(_1315._m0[_9832].w));
                float2 _9875 = float2(as_type<half2>(_1315._m0[_9836].z));
                float3 _9963 = (((((((float3(float2(as_type<half2>(_1315._m0[_9739].x)), _9848.x) * 0.2820949852466583251953125) + (float3(_9848.y, float2(as_type<half2>(_1315._m0[_9739].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_9739].w)), _9857.x) * _8581)) + (float3(_9857.y, float2(as_type<half2>(_1315._m0[_9832].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_9832].z)), _9866.x) * _8592)) + (float3(_9866.y, float2(as_type<half2>(_1315._m0[_9836].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_9836].y)), _9875.x) * _8606)) + (float3(_9875.y, float2(as_type<half2>(_1315._m0[_9836].w))) * _8612);
                float4 _8290 = (((float4((_8887 + (float3(float2(as_type<half2>(_1315._m0[_8726].x)), float2(as_type<half2>(_1315._m0[_8726].y)).x) * _8626)) * _8712, _8712) + float4((_9156 + (float3(float2(as_type<half2>(_1315._m0[_8995].x)), float2(as_type<half2>(_1315._m0[_8995].y)).x) * _8626)) * _8981, _8981)) + float4((_9425 + (float3(float2(as_type<half2>(_1315._m0[_9264].x)), float2(as_type<half2>(_1315._m0[_9264].y)).x) * _8626)) * _9250, _9250)) + float4((_9694 + (float3(float2(as_type<half2>(_1315._m0[_9533].x)), float2(as_type<half2>(_1315._m0[_9533].y)).x) * _8626)) * _9519, _9519)) + float4((_9963 + (float3(float2(as_type<half2>(_1315._m0[_9802].x)), float2(as_type<half2>(_1315._m0[_9802].y)).x) * _8626)) * _9788, _9788);
                int3 _9991 = min((_8219 + int3(1, 0, 1)), _8645);
                int _10008 = _8475 + ((_9991.x + (_8651 * (_9991.y + (_8655 * _9991.z)))) * 4);
                float3 _10029 = (((((float3(_9991) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _10039 = dot(_10029 * rsqrt(fast::max(dot(_10029, _10029), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                int _10071 = _10008 + 3;
                float _10057 = ((_8969 * _8223.z) * ((0.25 * (_10039 * _10039)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10071])[1u])).y > 0.5);
                int _10101 = _10008 + 1;
                int _10105 = _10008 + 2;
                float2 _10117 = float2(as_type<half2>(_1315._m0[_10008].y));
                float2 _10126 = float2(as_type<half2>(_1315._m0[_10101].x));
                float2 _10135 = float2(as_type<half2>(_1315._m0[_10101].w));
                float2 _10144 = float2(as_type<half2>(_1315._m0[_10105].z));
                float3 _10232 = (((((((float3(float2(as_type<half2>(_1315._m0[_10008].x)), _10117.x) * 0.2820949852466583251953125) + (float3(_10117.y, float2(as_type<half2>(_1315._m0[_10008].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_10008].w)), _10126.x) * _8581)) + (float3(_10126.y, float2(as_type<half2>(_1315._m0[_10101].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_10101].z)), _10135.x) * _8592)) + (float3(_10135.y, float2(as_type<half2>(_1315._m0[_10105].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_10105].y)), _10144.x) * _8606)) + (float3(_10144.y, float2(as_type<half2>(_1315._m0[_10105].w))) * _8612);
                int3 _10260 = min((_8219 + int3(0, 1, 1)), _8645);
                int _10277 = _8475 + ((_10260.x + (_8651 * (_10260.y + (_8655 * _10260.z)))) * 4);
                float3 _10298 = (((((float3(_10260) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _10308 = dot(_10298 * rsqrt(fast::max(dot(_10298, _10298), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                int _10340 = _10277 + 3;
                float _10326 = ((_9238 * _8223.z) * ((0.25 * (_10308 * _10308)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10340])[1u])).y > 0.5);
                int _10370 = _10277 + 1;
                int _10374 = _10277 + 2;
                float2 _10386 = float2(as_type<half2>(_1315._m0[_10277].y));
                float2 _10395 = float2(as_type<half2>(_1315._m0[_10370].x));
                float2 _10404 = float2(as_type<half2>(_1315._m0[_10370].w));
                float2 _10413 = float2(as_type<half2>(_1315._m0[_10374].z));
                float3 _10501 = (((((((float3(float2(as_type<half2>(_1315._m0[_10277].x)), _10386.x) * 0.2820949852466583251953125) + (float3(_10386.y, float2(as_type<half2>(_1315._m0[_10277].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_10277].w)), _10395.x) * _8581)) + (float3(_10395.y, float2(as_type<half2>(_1315._m0[_10370].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_10370].z)), _10404.x) * _8592)) + (float3(_10404.y, float2(as_type<half2>(_1315._m0[_10374].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_10374].y)), _10413.x) * _8606)) + (float3(_10413.y, float2(as_type<half2>(_1315._m0[_10374].w))) * _8612);
                int3 _10529 = min((_8219 + int3(1)), _8645);
                int _10546 = _8475 + ((_10529.x + (_8651 * (_10529.y + (_8655 * _10529.z)))) * 4);
                float3 _10567 = (((((float3(_10529) + float3(0.5)) / _8171) * _8160) * 2.0) - _8160) - _8398;
                float _10577 = dot(_10567 * rsqrt(fast::max(dot(_10567, _10567), 1.0000000133514319600180897396058e-10)), _8498) + 1.0;
                int _10609 = _10546 + 3;
                float _10595 = ((_9507 * _8223.z) * ((0.25 * (_10577 * _10577)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10609])[1u])).y > 0.5);
                int _10639 = _10546 + 1;
                int _10643 = _10546 + 2;
                float2 _10655 = float2(as_type<half2>(_1315._m0[_10546].y));
                float2 _10664 = float2(as_type<half2>(_1315._m0[_10639].x));
                float2 _10673 = float2(as_type<half2>(_1315._m0[_10639].w));
                float2 _10682 = float2(as_type<half2>(_1315._m0[_10643].z));
                float3 _10770 = (((((((float3(float2(as_type<half2>(_1315._m0[_10546].x)), _10655.x) * 0.2820949852466583251953125) + (float3(_10655.y, float2(as_type<half2>(_1315._m0[_10546].z))) * _8578)) + (float3(float2(as_type<half2>(_1315._m0[_10546].w)), _10664.x) * _8581)) + (float3(_10664.y, float2(as_type<half2>(_1315._m0[_10639].y))) * _8584)) + (float3(float2(as_type<half2>(_1315._m0[_10639].z)), _10673.x) * _8592)) + (float3(_10673.y, float2(as_type<half2>(_1315._m0[_10643].x))) * _8598)) + (float3(float2(as_type<half2>(_1315._m0[_10643].y)), _10682.x) * _8606)) + (float3(_10682.y, float2(as_type<half2>(_1315._m0[_10643].w))) * _8612);
                float4 _8329 = ((_8290 + float4((_10232 + (float3(float2(as_type<half2>(_1315._m0[_10071].x)), float2(as_type<half2>(_1315._m0[_10071].y)).x) * _8626)) * _10057, _10057)) + float4((_10501 + (float3(float2(as_type<half2>(_1315._m0[_10340].x)), float2(as_type<half2>(_1315._m0[_10340].y)).x) * _8626)) * _10326, _10326)) + float4((_10770 + (float3(float2(as_type<half2>(_1315._m0[_10609].x)), float2(as_type<half2>(_1315._m0[_10609].y)).x) * _8626)) * _10595, _10595);
                float _8333 = _8329.w;
                float3 _24504;
                if (_8333 > 9.9999997473787516355514526367188e-06)
                {
                    _24504 = mix(_24205, (fast::max(_8329.xyz, float3(0.0)) / float3(_8333)) * _8469.z, float3(_24466));
                }
                else
                {
                    _24504 = _24205;
                }
                _24503 = _24504;
            }
            _24215 = _4482 + ((_23492 * (_24205 - _24199)) * _23660);
        }
        else
        {
            _24215 = _4482;
        }
        float3 _24214;
        if (_317._m13.w > 0.5)
        {
            float2 _10808 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10836 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10808.y) * _317._m13.x) + _10808.x);
            uint _10838 = _10836 >> uint(2);
            uint _10840 = _10836 & 3u;
            uint _10844 = _3731._m0[_10838][_10840] & 65535u;
            uint _10846 = _3731._m0[_10838][_10840] >> uint(16);
            float3 _24216;
            _24216 = _24215;
            float3 _4599;
            spvUnsafeArray<float2, 3> _11254;
            spvUnsafeArray<float2, 3> _11255;
            spvUnsafeArray<float2, 3> _11467;
            spvUnsafeArray<float2, 3> _11468;
            for (uint _24212 = _10844; _24212 < (_10844 + _10846); _24216 = _4599, _24212++)
            {
                uint _10852 = _24212 / 3u;
                uint _10865 = (_3752._m0[_10852 >> uint(2)][_10852 & 3u] >> ((_24212 - (_10852 * 3u)) * 10u)) & 1023u;
                float3 _10882 = _3595._m0[_10865].xyz - in.m_3602;
                float _10885 = dot(_10882, _10882);
                float _10889 = _10885 * _3595._m0[_10865].w;
                float _10894 = fast::clamp(1.0 - (_10889 * _10889), 0.0, 1.0);
                float3 _10899 = _10882 * rsqrt(fast::max(_10885, 9.9999999392252902907785028219223e-09));
                float _10917 = fast::clamp((dot(-_10899, _3637._m0[_10865].xyz) * _3629._m0[_10865].w) + _3637._m0[_10865].w, 0.0, 1.0);
                float3 _10930 = _3629._m0[_10865].xyz * ((((_10894 * _10894) * _10917) * _10917) / fast::max(_10885, 9.9999997473787516355514526367188e-05));
                float3 _24431;
                if (_4334)
                {
                    float _24380;
                    do
                    {
                        uint _10966 = uint(_317._m21.z);
                        if (_10865 < _10966)
                        {
                            float _10988 = _317._m26[_10865].z * fast::max((_317._m15[_10865] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _11012 = _317._m15[_10865] * float4((in.m_3602 + (_4329 * (_10988 * _317._m25.x))) + (_10899 * (_10988 * _317._m25.y)), 1.0);
                            float _11014 = _11012.w;
                            if (_11014 <= 0.0)
                            {
                                _24380 = 1.0;
                                break;
                            }
                            float3 _11023 = _11012.xyz / float3(_11014);
                            float _11025 = _11023.x;
                            bool _11026 = _11025 < 0.0;
                            bool _11033;
                            if (!_11026)
                            {
                                _11033 = _11025 > 1.0;
                            }
                            else
                            {
                                _11033 = _11026;
                            }
                            bool _11040;
                            if (!_11033)
                            {
                                _11040 = _11023.y < 0.0;
                            }
                            else
                            {
                                _11040 = _11033;
                            }
                            bool _11047;
                            if (!_11040)
                            {
                                _11047 = _11023.y > 1.0;
                            }
                            else
                            {
                                _11047 = _11040;
                            }
                            bool _11054;
                            if (!_11047)
                            {
                                _11054 = _11023.z > 1.0;
                            }
                            else
                            {
                                _11054 = _11047;
                            }
                            if (_11054)
                            {
                                _24380 = 1.0;
                                break;
                            }
                            float _11060 = _11023.z;
                            float2 _11226 = _317._m22.xy * 0.5;
                            float2 _11231 = _317._m26[_10865].xy + (_11023.xy * _317._m23.zw);
                            float4 _11244 = float4(_317._m26[_10865].xy + _11226, (_317._m26[_10865].xy + _317._m23.zw) - _11226);
                            float _24379;
                            do
                            {
                                int _11270 = int(_317._m22.z);
                                if (_11270 <= 0)
                                {
                                    float2 _11280 = fast::clamp(_11231, _11244.xy, _11244.zw);
                                    _24379 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11280, _11060).xy, _11060);
                                    break;
                                }
                                float2 _11293 = (_11231 / _317._m22.xy) + float2(0.5);
                                float2 _11294 = floor(_11293);
                                float2 _11299 = _11293 - _11294;
                                float2 _11302 = _11294 - float2(0.5);
                                bool _11306 = _11270 == 1;
                                if (_11306)
                                {
                                    float2 _11309 = _11299 * 2.0;
                                    _11254[0] = float2(3.0) - _11309;
                                    _11254[1] = float2(1.0) + _11309;
                                    _11255[0] = ((float2(2.0) - _11299) / _11254[0]) - float2(1.0);
                                    _11255[1] = (_11299 / _11254[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11336 = _11299 * 3.0;
                                    _11254[0] = float2(4.0) - _11336;
                                    _11254[1] = float2(7.0);
                                    _11254[2] = float2(1.0) + _11336;
                                    _11255[0] = ((float2(3.0) - (_11299 * 2.0)) / _11254[0]) - float2(2.0);
                                    _11255[1] = (float2(3.0) + _11299) / _11254[1];
                                    _11255[2] = (_11299 / _11254[2]) + float2(2.0);
                                }
                                int _24619 = _11306 ? 2 : 3;
                                int _24369;
                                float _24372;
                                _24372 = 0.0;
                                _24369 = 0;
                                float _24378;
                                for (; _24369 < _24619; _24372 = _24378, _24369++)
                                {
                                    _24378 = _24372;
                                    for (int _24375 = 0; _24375 < _24619; )
                                    {
                                        _24378 += ((_11254[_24375].x * _11254[_24369].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11302 + float2(_11255[_24375].x, _11255[_24369].y)), _11244.xy, _11244.zw), _11060).xy, _11060));
                                        _24375++;
                                        continue;
                                    }
                                }
                                _24379 = _24372 * (_11306 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24380 = _24379;
                            break;
                        }
                        uint _11070 = _10865 - _10966;
                        if (_11070 >= uint(_317._m21.w))
                        {
                            _24380 = 1.0;
                            break;
                        }
                        float _11091 = _317._m27[_11070].w * length(in.m_3602 - _317._m27[_11070].xyz);
                        float3 _11109 = ((in.m_3602 + (_4329 * (_11091 * _317._m25.x))) + (_10899 * (_11091 * _317._m25.y))) - _317._m27[_11070].xyz;
                        float3 _11111 = abs(_11109);
                        float _11113 = _11111.x;
                        float _11115 = _11111.y;
                        bool _11116 = _11113 >= _11115;
                        bool _11124;
                        if (_11116)
                        {
                            _11124 = _11113 >= _11111.z;
                        }
                        else
                        {
                            _11124 = _11116;
                        }
                        float _24354;
                        int _24356;
                        if (_11124)
                        {
                            _24356 = (_11109.x > 0.0) ? 0 : 1;
                            _24354 = _11113;
                        }
                        else
                        {
                            float _11136 = _11111.z;
                            bool _11137 = _11115 >= _11136;
                            int _24357;
                            if (_11137)
                            {
                                _24357 = (_11109.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24357 = (_11109.z > 0.0) ? 4 : 5;
                            }
                            _24356 = _24357;
                            _24354 = _11137 ? _11115 : _11136;
                        }
                        if (_24354 <= 0.0)
                        {
                            _24380 = 1.0;
                            break;
                        }
                        float2 _11174 = float2(dot(_11109, _995[_24356]), dot(_11109, _1004[_24356])) / float2(_24354 * _317._m24.z);
                        float _11181 = _317._m28[_11070].z + (_317._m28[_11070].w / _24354);
                        if (_11181 > 1.0)
                        {
                            _24380 = 1.0;
                            break;
                        }
                        float2 _11199 = _317._m28[_11070].xy + (float2(float(spvSMod(_24356, 3)), float(_24356 / 3)) * _317._m24.xy);
                        float2 _11439 = _317._m22.xy * 0.5;
                        float2 _11444 = _11199 + (float2(0.5 + (0.5 * _11174.x), 0.5 - (0.5 * _11174.y)) * _317._m24.xy);
                        float4 _11457 = float4(_11199 + _11439, (_11199 + _317._m24.xy) - _11439);
                        float _24368;
                        do
                        {
                            int _11483 = int(_317._m22.z);
                            if (_11483 <= 0)
                            {
                                _24368 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11444, _11457.xy, _11457.zw), _11181).xy, _11181);
                                break;
                            }
                            float2 _11506 = (_11444 / _317._m22.xy) + float2(0.5);
                            float2 _11507 = floor(_11506);
                            float2 _11512 = _11506 - _11507;
                            float2 _11515 = _11507 - float2(0.5);
                            bool _11519 = _11483 == 1;
                            if (_11519)
                            {
                                float2 _11522 = _11512 * 2.0;
                                _11467[0] = float2(3.0) - _11522;
                                _11467[1] = float2(1.0) + _11522;
                                _11468[0] = ((float2(2.0) - _11512) / _11467[0]) - float2(1.0);
                                _11468[1] = (_11512 / _11467[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11549 = _11512 * 3.0;
                                _11467[0] = float2(4.0) - _11549;
                                _11467[1] = float2(7.0);
                                _11467[2] = float2(1.0) + _11549;
                                _11468[0] = ((float2(3.0) - (_11512 * 2.0)) / _11467[0]) - float2(2.0);
                                _11468[1] = (float2(3.0) + _11512) / _11467[1];
                                _11468[2] = (_11512 / _11467[2]) + float2(2.0);
                            }
                            int _24622 = _11519 ? 2 : 3;
                            int _24358;
                            float _24361;
                            _24361 = 0.0;
                            _24358 = 0;
                            float _24367;
                            for (; _24358 < _24622; _24361 = _24367, _24358++)
                            {
                                _24367 = _24361;
                                for (int _24364 = 0; _24364 < _24622; )
                                {
                                    _24367 += ((_11467[_24364].x * _11467[_24358].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11515 + float2(_11468[_24364].x, _11468[_24358].y)), _11457.xy, _11457.zw), _11181).xy, _11181));
                                    _24364++;
                                    continue;
                                }
                            }
                            _24368 = _24361 * (_11519 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24380 = _24368;
                        break;
                    } while(false);
                    _24431 = _10930 * _24380;
                }
                else
                {
                    _24431 = _10930;
                }
                float _4570 = dot(_23511, _10899);
                _4599 = _24216 + (((_23492 * fast::max(_4570, 0.0)) * _24431) + (_24431 * ((powr(fast::max(dot(_23511, fast::normalize(_10899 + _4318)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4570))));
            }
            _24214 = _24216;
        }
        else
        {
            _24214 = _24215;
        }
        _24213 = _24214;
    }
    else
    {
        float4 _23364;
        if (_3987)
        {
            float4 _23348;
            if (_22679.x > 0.0)
            {
                _23348 = _4397.sample(_2567, _22698, gradient2d(_22717.xy, _22717.zw)) * _22679.x;
            }
            else
            {
                _23348 = float4(0.0);
            }
            float4 _23362;
            if (_22679.y > 0.0)
            {
                _23362 = _23348 + (_4397.sample(_2567, _22742, gradient2d(_22762.xy, _22762.zw)) * _22679.y);
            }
            else
            {
                _23362 = _23348;
            }
            float4 _23363;
            if (_22679.z > 0.0)
            {
                _23363 = _23362 + (_4397.sample(_2567, _22789, gradient2d(_22811.xy, _22811.zw)) * _22679.z);
            }
            else
            {
                _23363 = _23362;
            }
            _23364 = _23363;
        }
        else
        {
            _23364 = _4397.sample(_2567, _3983);
        }
        float _4626 = fast::clamp((_2910._m4.x * _23364.z) * in.m_4622.y, 0.0, 1.0);
        float _4637 = fast::clamp((_2910._m4.y * _23364.y) * in.m_4622.x, 0.04500000178813934326171875, 1.0);
        float _23483;
        float _23501;
        if (_23381 > 0.0)
        {
            _23501 = mix(_4626, _23440.y, _23381);
            _23483 = mix(_4637, fast::max(_23440.x, 0.04500000178813934326171875), _23381);
        }
        else
        {
            _23501 = _4626;
            _23483 = _4637;
        }
        float _4656 = _23483 * _23483;
        float3 _4661 = _23492 * (1.0 - _23501);
        float3 _4667 = mix(float3(0.039999999105930328369140625), _23492, float3(_23501));
        bool _4671 = _22831 > 0.0;
        float3 _23542;
        if (_4671)
        {
            float3 _4676 = dfdx(in.m_3602);
            float3 _4678 = dfdy(in.m_3602);
            float3 _4679 = cross(_4676, _4678);
            float3 _23543;
            if (dot(_4679, _4679) > 9.9999996826552253889678874634872e-21)
            {
                _23543 = fast::normalize((fast::normalize(_4679) * ((dot(_4679, _4318) < 0.0) ? (-1.0) : 1.0)) + (_23511 - _4083));
            }
            else
            {
                _23543 = _23511;
            }
            _23542 = _23543;
        }
        else
        {
            _23542 = _23511;
        }
        float _4705 = fast::max(dot(_23542, _4318), 9.9999997473787516355514526367188e-05);
        float _4714 = dot(_23542, _4311);
        float _4715 = fast::clamp(_4714, 0.0, 1.0);
        float _4720 = fast::clamp(dot(_23542, _4323), 0.0, 1.0);
        float _4725 = fast::clamp(dot(_4318, _4323), 0.0, 1.0);
        float _23546;
        float _23547;
        if (_4671)
        {
            _23547 = fast::max(_4705, 0.5);
            _23546 = fast::max(_4725, 0.5);
        }
        else
        {
            _23547 = _4705;
            _23546 = _4725;
        }
        float3 _11712 = float3(1.0) - _4667;
        float3 _11715 = _4667 + (_11712 * powr(1.0 - _23546, 5.0));
        float _11722 = _4656 * _4656;
        float _11727 = _11722 - 1.0;
        float _11729 = ((_4720 * _4720) * _11727) + 1.0;
        float _11749 = 1.0 - _11722;
        float _11753 = sqrt(((_23547 * _23547) * _11749) + _11722);
        float3 _4771 = (((((float3(1.0) - _11715) * _4661) * fast::clamp(dot(_23511, _4311), 0.0, 1.0)) + (((_11715 * ((_11722 / ((3.1415927410125732421875 * _11729) * _11729)) * (0.5 / fast::max((_4715 * _11753) + (_23547 * sqrt(((_4715 * _4715) * _11749) + _11722)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4715)) * _4360) * _23558;
        float3 _23674;
        if (_4671)
        {
            _23674 = _4771 + (((((_4661 * _4360) * _23558) * _22831) * fast::clamp(-_4714, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4318, _4311), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23674 = _4771;
        }
        bool _4806 = _317._m29.x > 0.5;
        float3 _23596;
        float2 _23620;
        float3 _23632;
        if (_4806)
        {
            float4 _11786 = _2666.sample(_2668, (((float2(_23547, _23483) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11845 = (_317._m29.z * _23511.x) - (_317._m29.w * _23511.z);
            float _11858 = (_317._m29.w * _23511.x) + (_317._m29.z * _23511.z);
            float _11876 = 1.09254801273345947265625 * _11845;
            spvUnsafeArray<float, 9> _20959 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23511.y, 0.48860299587249755859375 * _11858, 0.48860299587249755859375 * _11845, _11876 * _23511.y, (1.09254801273345947265625 * _23511.y) * _11858, 0.3153919875621795654296875 * (((3.0 * _11858) * _11858) - 1.0), _11876 * _11858, 0.546274006366729736328125 * ((_11845 * _11845) - (_23511.y * _23511.y)) });
            spvUnsafeArray<float, 9> _11790 = _20959;
            float3 _23578;
            _23578 = float3(0.0);
            for (int _23577 = 0; _23577 < 9; )
            {
                _23578 += (_2565.read(uint2((int2(496, 256) + int2(_23577, 0))), 0).xyz * _11790[_23577]);
                _23577++;
                continue;
            }
            float3 _4823 = reflect(-_4318, _23542);
            float _11971 = _4823.x;
            float _11976 = _4823.z;
            float2 _12008 = float2((precise::atan2((_317._m29.z * _11971) - (_317._m29.w * _11976), -((_317._m29.w * _11971) + (_317._m29.z * _11976))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4823.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11940 = _23483 * 5.0;
            int _11943 = min(int(_11940), 4);
            float2 _12029 = (_12008 * float2(_2622[_11943].zw)) - float2(0.5);
            float2 _12031 = floor(_12029);
            float2 _12034 = _12029 - _12031;
            int _12037 = int(_12031.x);
            int _12040 = int(_12031.y);
            int _23581;
            if (_12037 < 0)
            {
                _23581 = _12037 + _2622[_11943].z;
            }
            else
            {
                _23581 = _12037;
            }
            int _23582;
            if (_23581 >= _2622[_11943].z)
            {
                _23582 = _23581 - _2622[_11943].z;
            }
            else
            {
                _23582 = _23581;
            }
            int _12060 = _23582 + 1;
            int _24623 = (_12060 == _2622[_11943].z) ? 0 : _12060;
            int _12075 = min((_12040 + 1), (_2622[_11943].w - 1));
            int _12077 = max(_12040, 0);
            float3 _12130 = float3(_12034.x);
            int _11950 = _11943 + 1;
            float2 _12162 = (_12008 * float2(_2622[_11950].zw)) - float2(0.5);
            float2 _12164 = floor(_12162);
            float2 _12167 = _12162 - _12164;
            int _12170 = int(_12164.x);
            int _12173 = int(_12164.y);
            int _23588;
            if (_12170 < 0)
            {
                _23588 = _12170 + _2622[_11950].z;
            }
            else
            {
                _23588 = _12170;
            }
            int _23589;
            if (_23588 >= _2622[_11950].z)
            {
                _23589 = _23588 - _2622[_11950].z;
            }
            else
            {
                _23589 = _23588;
            }
            int _12193 = _23589 + 1;
            int _24624 = (_12193 == _2622[_11950].z) ? 0 : _12193;
            int _12208 = min((_12173 + 1), (_2622[_11950].w - 1));
            int _12210 = max(_12173, 0);
            float3 _12263 = float3(_12167.x);
            float3 _11965 = mix(mix(mix(_2565.read(uint2((_2622[_11943].xy + int2(_23582, _12077))), 0).xyz, _2565.read(uint2((_2622[_11943].xy + int2(_24623, _12077))), 0).xyz, _12130), mix(_2565.read(uint2((_2622[_11943].xy + int2(_23582, _12075))), 0).xyz, _2565.read(uint2((_2622[_11943].xy + int2(_24623, _12075))), 0).xyz, _12130), float3(_12034.y)), mix(mix(_2565.read(uint2((_2622[_11950].xy + int2(_23589, _12210))), 0).xyz, _2565.read(uint2((_2622[_11950].xy + int2(_24624, _12210))), 0).xyz, _12263), mix(_2565.read(uint2((_2622[_11950].xy + int2(_23589, _12208))), 0).xyz, _2565.read(uint2((_2622[_11950].xy + int2(_24624, _12208))), 0).xyz, _12263), float3(_12167.y)), float3(_11940 - float(_11943))) * _317._m29.y;
            _23632 = fast::max(_23578, float3(0.0)) * _317._m29.y;
            _23620 = _11786.xy;
            _23596 = _11965;
        }
        else
        {
            float4 _12281 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23483) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12283 = _12281.x;
            float3 _12318 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23511.y * 0.5) + 0.5)) * _317._m8.w;
            _23632 = _12318;
            _23620 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12283 * _12283, exp2((-9.27999973297119140625) * _23547)) * _12283) + _12281.y)) + _12281.zw;
            _23596 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4318, _23542).y * 0.5) + 0.5)) * _317._m8.w, _12318, float3(_23483));
        }
        bool _4855;
        if (_4364)
        {
            _4855 = _317._m33.z > 0.5;
        }
        else
        {
            _4855 = _4364;
        }
        float3 _23641;
        if (_4855)
        {
            float3 _23617;
            do
            {
                float _12397 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4329, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23483));
                if (_12397 <= 0.0)
                {
                    _23617 = _23596;
                    break;
                }
                float4 _12422 = _317._m30 * float4(in.m_3602 + ((_23511 - (_317._m31.xyz * dot(_23511, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12435 = ((float2(_12422.x, -_12422.y) / float2(_12422.w)) * 0.5) + float2(0.5);
                float _12439 = _317._m32.z * _23483;
                float3 _23615;
                float _23616;
                _23616 = 0.0;
                _23615 = float3(0.0);
                for (int _23614 = 0; _23614 < 12; )
                {
                    float _12446 = float(_23614);
                    float _12454 = _12446 * 2.3999631404876708984375;
                    float2 _12466 = _12435 + (float2(cos(_12454) * _317._m33.y, sin(_12454)) * (sqrt((_12446 + 0.5) * 0.083333335816860198974609375) * _12439));
                    float2 _12471 = fast::min(_12466, float2(1.0) - _12466);
                    float _12477 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12471.x, _12471.y));
                    float4 _12485 = _3916.sample(_2567, fast::clamp(_12466, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12487 = _12485.xyz;
                    _23616 += (_12485.w * _12477);
                    _23615 += ((_12487 / (float3(1.0) - fast::min(_12487, float3(0.99500000476837158203125)))) * _12477);
                    _23614++;
                    continue;
                }
                _23617 = mix(_23596, (_23615 * float3(0.083333335816860198974609375)) + (_23596 * (1.0 - (_23616 * 0.083333335816860198974609375))), float3(_12397));
                break;
            } while(false);
            _23641 = _23617;
        }
        else
        {
            _23641 = _23596;
        }
        float3 _4875 = (_4667 * _23620.x) + float3(_23620.y);
        float3 _4880 = (float3(1.0) - _4875) * _4661;
        float3 _4891 = _23674 + (((_4880 * _23632) + (_4875 * _23641)) * _23660);
        float3 _24147;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23682;
            if (_317._m34.y > 0.5)
            {
                int _12643 = int(_317._m34.y);
                int _12646 = int(_317._m34.x);
                float3 _23681;
                _23681 = _23632;
                float3 _24473;
                for (int _23680 = 0; _23680 < _12643; _23681 = _24473, _23680++)
                {
                    int _12658 = 8 * (_12646 + _23680);
                    float4 _12867 = as_type<float4>(_1315._m0[_12658 + 3]);
                    float4 _12911 = as_type<float4>(_1315._m0[_12658]);
                    float4 _12917 = as_type<float4>(_1315._m0[_12658 + 1]);
                    float4 _12923 = as_type<float4>(_1315._m0[_12658 + 2]);
                    float3 _12885 = _12911.xyz;
                    float _12889 = _12911.w;
                    float3 _12892 = _12917.xyz;
                    float _12896 = _12917.w;
                    float3 _12899 = _12923.xyz;
                    float _12903 = _12923.w;
                    float3 _12905 = float3(dot(_12885, in.m_3602) + _12889, dot(_12892, in.m_3602) + _12896, dot(_12899, in.m_3602) + _12903);
                    float3 _12667 = _12867.xyz;
                    float _12669 = _12867.w;
                    float _24181;
                    do
                    {
                        float3 _12935 = _12667 - abs(_12905);
                        float _12943 = fast::min(_12935.x, fast::min(_12935.y, _12935.z));
                        if (_12943 <= 0.0)
                        {
                            _24181 = 0.0;
                            break;
                        }
                        if (_12669 <= 0.0)
                        {
                            _24181 = 1.0;
                            break;
                        }
                        float _12955 = fast::min(_12943 / _12669, 1.0);
                        _24181 = (_12955 * _12955) * (3.0 - (2.0 * _12955));
                        break;
                    } while(false);
                    if (_24181 <= 0.0)
                    {
                        _24473 = _23681;
                        continue;
                    }
                    float3 _12678 = as_type<float4>(_1315._m0[_12658 + 4]).xyz;
                    float4 _12976 = as_type<float4>(_1315._m0[_12658 + 5]);
                    int _12982 = int(((device uint*)&_1315._m0[_12658 + 6])[0u]);
                    float _12992 = dot(_12885, _23511);
                    float _12998 = dot(_12892, _23511);
                    float _13004 = dot(_12899, _23511);
                    float3 _13005 = float3(_12992, _12998, _13004);
                    float3 _12698 = (in.m_3602 + (_23511 * _12976.x)) + (_4318 * _12976.y);
                    float3 _12717 = fast::clamp((((float3(dot(_12885, _12698) + _12889, dot(_12892, _12698) + _12896, dot(_12899, _12698) + _12903) + _12667) / fast::max(_12667 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12678) - float3(0.5), float3(0.0), _12678 - float3(1.0));
                    int3 _12719 = int3(_12678);
                    int3 _12726 = min(int3(_12717), max((_12719 - int3(2)), int3(0)));
                    float3 _12730 = _12717 - float3(_12726);
                    float _13085 = 0.48860299587249755859375 * _12998;
                    float _13088 = 0.48860299587249755859375 * _13004;
                    float _13091 = 0.48860299587249755859375 * _12992;
                    float _13096 = 1.09254801273345947265625 * _12992;
                    float _13099 = _13096 * _12998;
                    float _13105 = (1.09254801273345947265625 * _12998) * _13004;
                    float _13113 = 0.3153919875621795654296875 * (((3.0 * _13004) * _13004) - 1.0);
                    float _13119 = _13096 * _13004;
                    float _13133 = 0.546274006366729736328125 * ((_12992 * _12992) - (_12998 * _12998));
                    int3 _13152 = _12719 - int3(1);
                    int3 _13153 = min(_12726, _13152);
                    int _13158 = _12719.x;
                    int _13162 = _12719.y;
                    int _13170 = _12982 + ((_13153.x + (_13158 * (_13153.y + (_13162 * _13153.z)))) * 4);
                    float3 _13173 = float3(1.0) - _12730;
                    float3 _13191 = (((((float3(_13153) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _13201 = dot(_13191 * rsqrt(fast::max(dot(_13191, _13191), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    float _13204 = _13173.x;
                    float _13206 = _13173.y;
                    float _13207 = _13204 * _13206;
                    float _13209 = _13173.z;
                    int _13233 = _13170 + 3;
                    float _13219 = ((_13207 * _13209) * ((0.25 * (_13201 * _13201)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13233])[1u])).y > 0.5);
                    int _13263 = _13170 + 1;
                    int _13267 = _13170 + 2;
                    float2 _13279 = float2(as_type<half2>(_1315._m0[_13170].y));
                    float2 _13288 = float2(as_type<half2>(_1315._m0[_13263].x));
                    float2 _13297 = float2(as_type<half2>(_1315._m0[_13263].w));
                    float2 _13306 = float2(as_type<half2>(_1315._m0[_13267].z));
                    float3 _13394 = (((((((float3(float2(as_type<half2>(_1315._m0[_13170].x)), _13279.x) * 0.2820949852466583251953125) + (float3(_13279.y, float2(as_type<half2>(_1315._m0[_13170].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13170].w)), _13288.x) * _13088)) + (float3(_13288.y, float2(as_type<half2>(_1315._m0[_13263].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_13263].z)), _13297.x) * _13099)) + (float3(_13297.y, float2(as_type<half2>(_1315._m0[_13267].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_13267].y)), _13306.x) * _13113)) + (float3(_13306.y, float2(as_type<half2>(_1315._m0[_13267].w))) * _13119);
                    int3 _13422 = min((_12726 + int3(1, 0, 0)), _13152);
                    int _13439 = _12982 + ((_13422.x + (_13158 * (_13422.y + (_13162 * _13422.z)))) * 4);
                    float3 _13460 = (((((float3(_13422) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _13470 = dot(_13460 * rsqrt(fast::max(dot(_13460, _13460), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    float _13476 = _12730.x * _13206;
                    int _13502 = _13439 + 3;
                    float _13488 = ((_13476 * _13209) * ((0.25 * (_13470 * _13470)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13502])[1u])).y > 0.5);
                    int _13532 = _13439 + 1;
                    int _13536 = _13439 + 2;
                    float2 _13548 = float2(as_type<half2>(_1315._m0[_13439].y));
                    float2 _13557 = float2(as_type<half2>(_1315._m0[_13532].x));
                    float2 _13566 = float2(as_type<half2>(_1315._m0[_13532].w));
                    float2 _13575 = float2(as_type<half2>(_1315._m0[_13536].z));
                    float3 _13663 = (((((((float3(float2(as_type<half2>(_1315._m0[_13439].x)), _13548.x) * 0.2820949852466583251953125) + (float3(_13548.y, float2(as_type<half2>(_1315._m0[_13439].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13439].w)), _13557.x) * _13088)) + (float3(_13557.y, float2(as_type<half2>(_1315._m0[_13532].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_13532].z)), _13566.x) * _13099)) + (float3(_13566.y, float2(as_type<half2>(_1315._m0[_13536].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_13536].y)), _13575.x) * _13113)) + (float3(_13575.y, float2(as_type<half2>(_1315._m0[_13536].w))) * _13119);
                    int3 _13691 = min((_12726 + int3(0, 1, 0)), _13152);
                    int _13708 = _12982 + ((_13691.x + (_13158 * (_13691.y + (_13162 * _13691.z)))) * 4);
                    float3 _13729 = (((((float3(_13691) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _13739 = dot(_13729 * rsqrt(fast::max(dot(_13729, _13729), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    float _13745 = _13204 * _12730.y;
                    int _13771 = _13708 + 3;
                    float _13757 = ((_13745 * _13209) * ((0.25 * (_13739 * _13739)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13771])[1u])).y > 0.5);
                    int _13801 = _13708 + 1;
                    int _13805 = _13708 + 2;
                    float2 _13817 = float2(as_type<half2>(_1315._m0[_13708].y));
                    float2 _13826 = float2(as_type<half2>(_1315._m0[_13801].x));
                    float2 _13835 = float2(as_type<half2>(_1315._m0[_13801].w));
                    float2 _13844 = float2(as_type<half2>(_1315._m0[_13805].z));
                    float3 _13932 = (((((((float3(float2(as_type<half2>(_1315._m0[_13708].x)), _13817.x) * 0.2820949852466583251953125) + (float3(_13817.y, float2(as_type<half2>(_1315._m0[_13708].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13708].w)), _13826.x) * _13088)) + (float3(_13826.y, float2(as_type<half2>(_1315._m0[_13801].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_13801].z)), _13835.x) * _13099)) + (float3(_13835.y, float2(as_type<half2>(_1315._m0[_13805].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_13805].y)), _13844.x) * _13113)) + (float3(_13844.y, float2(as_type<half2>(_1315._m0[_13805].w))) * _13119);
                    int3 _13960 = min((_12726 + int3(1, 1, 0)), _13152);
                    int _13977 = _12982 + ((_13960.x + (_13158 * (_13960.y + (_13162 * _13960.z)))) * 4);
                    float3 _13998 = (((((float3(_13960) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _14008 = dot(_13998 * rsqrt(fast::max(dot(_13998, _13998), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    float _14014 = _12730.x * _12730.y;
                    int _14040 = _13977 + 3;
                    float _14026 = ((_14014 * _13209) * ((0.25 * (_14008 * _14008)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14040])[1u])).y > 0.5);
                    int _14070 = _13977 + 1;
                    int _14074 = _13977 + 2;
                    float2 _14086 = float2(as_type<half2>(_1315._m0[_13977].y));
                    float2 _14095 = float2(as_type<half2>(_1315._m0[_14070].x));
                    float2 _14104 = float2(as_type<half2>(_1315._m0[_14070].w));
                    float2 _14113 = float2(as_type<half2>(_1315._m0[_14074].z));
                    float3 _14201 = (((((((float3(float2(as_type<half2>(_1315._m0[_13977].x)), _14086.x) * 0.2820949852466583251953125) + (float3(_14086.y, float2(as_type<half2>(_1315._m0[_13977].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_13977].w)), _14095.x) * _13088)) + (float3(_14095.y, float2(as_type<half2>(_1315._m0[_14070].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_14070].z)), _14104.x) * _13099)) + (float3(_14104.y, float2(as_type<half2>(_1315._m0[_14074].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_14074].y)), _14113.x) * _13113)) + (float3(_14113.y, float2(as_type<half2>(_1315._m0[_14074].w))) * _13119);
                    int3 _14229 = min((_12726 + int3(0, 0, 1)), _13152);
                    int _14246 = _12982 + ((_14229.x + (_13158 * (_14229.y + (_13162 * _14229.z)))) * 4);
                    float3 _14267 = (((((float3(_14229) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _14277 = dot(_14267 * rsqrt(fast::max(dot(_14267, _14267), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    int _14309 = _14246 + 3;
                    float _14295 = ((_13207 * _12730.z) * ((0.25 * (_14277 * _14277)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14309])[1u])).y > 0.5);
                    int _14339 = _14246 + 1;
                    int _14343 = _14246 + 2;
                    float2 _14355 = float2(as_type<half2>(_1315._m0[_14246].y));
                    float2 _14364 = float2(as_type<half2>(_1315._m0[_14339].x));
                    float2 _14373 = float2(as_type<half2>(_1315._m0[_14339].w));
                    float2 _14382 = float2(as_type<half2>(_1315._m0[_14343].z));
                    float3 _14470 = (((((((float3(float2(as_type<half2>(_1315._m0[_14246].x)), _14355.x) * 0.2820949852466583251953125) + (float3(_14355.y, float2(as_type<half2>(_1315._m0[_14246].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14246].w)), _14364.x) * _13088)) + (float3(_14364.y, float2(as_type<half2>(_1315._m0[_14339].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_14339].z)), _14373.x) * _13099)) + (float3(_14373.y, float2(as_type<half2>(_1315._m0[_14343].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_14343].y)), _14382.x) * _13113)) + (float3(_14382.y, float2(as_type<half2>(_1315._m0[_14343].w))) * _13119);
                    float4 _12797 = (((float4((_13394 + (float3(float2(as_type<half2>(_1315._m0[_13233].x)), float2(as_type<half2>(_1315._m0[_13233].y)).x) * _13133)) * _13219, _13219) + float4((_13663 + (float3(float2(as_type<half2>(_1315._m0[_13502].x)), float2(as_type<half2>(_1315._m0[_13502].y)).x) * _13133)) * _13488, _13488)) + float4((_13932 + (float3(float2(as_type<half2>(_1315._m0[_13771].x)), float2(as_type<half2>(_1315._m0[_13771].y)).x) * _13133)) * _13757, _13757)) + float4((_14201 + (float3(float2(as_type<half2>(_1315._m0[_14040].x)), float2(as_type<half2>(_1315._m0[_14040].y)).x) * _13133)) * _14026, _14026)) + float4((_14470 + (float3(float2(as_type<half2>(_1315._m0[_14309].x)), float2(as_type<half2>(_1315._m0[_14309].y)).x) * _13133)) * _14295, _14295);
                    int3 _14498 = min((_12726 + int3(1, 0, 1)), _13152);
                    int _14515 = _12982 + ((_14498.x + (_13158 * (_14498.y + (_13162 * _14498.z)))) * 4);
                    float3 _14536 = (((((float3(_14498) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _14546 = dot(_14536 * rsqrt(fast::max(dot(_14536, _14536), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    int _14578 = _14515 + 3;
                    float _14564 = ((_13476 * _12730.z) * ((0.25 * (_14546 * _14546)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14578])[1u])).y > 0.5);
                    int _14608 = _14515 + 1;
                    int _14612 = _14515 + 2;
                    float2 _14624 = float2(as_type<half2>(_1315._m0[_14515].y));
                    float2 _14633 = float2(as_type<half2>(_1315._m0[_14608].x));
                    float2 _14642 = float2(as_type<half2>(_1315._m0[_14608].w));
                    float2 _14651 = float2(as_type<half2>(_1315._m0[_14612].z));
                    float3 _14739 = (((((((float3(float2(as_type<half2>(_1315._m0[_14515].x)), _14624.x) * 0.2820949852466583251953125) + (float3(_14624.y, float2(as_type<half2>(_1315._m0[_14515].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14515].w)), _14633.x) * _13088)) + (float3(_14633.y, float2(as_type<half2>(_1315._m0[_14608].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_14608].z)), _14642.x) * _13099)) + (float3(_14642.y, float2(as_type<half2>(_1315._m0[_14612].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_14612].y)), _14651.x) * _13113)) + (float3(_14651.y, float2(as_type<half2>(_1315._m0[_14612].w))) * _13119);
                    int3 _14767 = min((_12726 + int3(0, 1, 1)), _13152);
                    int _14784 = _12982 + ((_14767.x + (_13158 * (_14767.y + (_13162 * _14767.z)))) * 4);
                    float3 _14805 = (((((float3(_14767) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _14815 = dot(_14805 * rsqrt(fast::max(dot(_14805, _14805), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    int _14847 = _14784 + 3;
                    float _14833 = ((_13745 * _12730.z) * ((0.25 * (_14815 * _14815)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14847])[1u])).y > 0.5);
                    int _14877 = _14784 + 1;
                    int _14881 = _14784 + 2;
                    float2 _14893 = float2(as_type<half2>(_1315._m0[_14784].y));
                    float2 _14902 = float2(as_type<half2>(_1315._m0[_14877].x));
                    float2 _14911 = float2(as_type<half2>(_1315._m0[_14877].w));
                    float2 _14920 = float2(as_type<half2>(_1315._m0[_14881].z));
                    float3 _15008 = (((((((float3(float2(as_type<half2>(_1315._m0[_14784].x)), _14893.x) * 0.2820949852466583251953125) + (float3(_14893.y, float2(as_type<half2>(_1315._m0[_14784].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_14784].w)), _14902.x) * _13088)) + (float3(_14902.y, float2(as_type<half2>(_1315._m0[_14877].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_14877].z)), _14911.x) * _13099)) + (float3(_14911.y, float2(as_type<half2>(_1315._m0[_14881].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_14881].y)), _14920.x) * _13113)) + (float3(_14920.y, float2(as_type<half2>(_1315._m0[_14881].w))) * _13119);
                    int3 _15036 = min((_12726 + int3(1)), _13152);
                    int _15053 = _12982 + ((_15036.x + (_13158 * (_15036.y + (_13162 * _15036.z)))) * 4);
                    float3 _15074 = (((((float3(_15036) + float3(0.5)) / _12678) * _12667) * 2.0) - _12667) - _12905;
                    float _15084 = dot(_15074 * rsqrt(fast::max(dot(_15074, _15074), 1.0000000133514319600180897396058e-10)), _13005) + 1.0;
                    int _15116 = _15053 + 3;
                    float _15102 = ((_14014 * _12730.z) * ((0.25 * (_15084 * _15084)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_15116])[1u])).y > 0.5);
                    int _15146 = _15053 + 1;
                    int _15150 = _15053 + 2;
                    float2 _15162 = float2(as_type<half2>(_1315._m0[_15053].y));
                    float2 _15171 = float2(as_type<half2>(_1315._m0[_15146].x));
                    float2 _15180 = float2(as_type<half2>(_1315._m0[_15146].w));
                    float2 _15189 = float2(as_type<half2>(_1315._m0[_15150].z));
                    float3 _15277 = (((((((float3(float2(as_type<half2>(_1315._m0[_15053].x)), _15162.x) * 0.2820949852466583251953125) + (float3(_15162.y, float2(as_type<half2>(_1315._m0[_15053].z))) * _13085)) + (float3(float2(as_type<half2>(_1315._m0[_15053].w)), _15171.x) * _13088)) + (float3(_15171.y, float2(as_type<half2>(_1315._m0[_15146].y))) * _13091)) + (float3(float2(as_type<half2>(_1315._m0[_15146].z)), _15180.x) * _13099)) + (float3(_15180.y, float2(as_type<half2>(_1315._m0[_15150].x))) * _13105)) + (float3(float2(as_type<half2>(_1315._m0[_15150].y)), _15189.x) * _13113)) + (float3(_15189.y, float2(as_type<half2>(_1315._m0[_15150].w))) * _13119);
                    float4 _12836 = ((_12797 + float4((_14739 + (float3(float2(as_type<half2>(_1315._m0[_14578].x)), float2(as_type<half2>(_1315._m0[_14578].y)).x) * _13133)) * _14564, _14564)) + float4((_15008 + (float3(float2(as_type<half2>(_1315._m0[_14847].x)), float2(as_type<half2>(_1315._m0[_14847].y)).x) * _13133)) * _14833, _14833)) + float4((_15277 + (float3(float2(as_type<half2>(_1315._m0[_15116].x)), float2(as_type<half2>(_1315._m0[_15116].y)).x) * _13133)) * _15102, _15102);
                    float _12840 = _12836.w;
                    float3 _24474;
                    if (_12840 > 9.9999997473787516355514526367188e-06)
                    {
                        _24474 = mix(_23681, (fast::max(_12836.xyz, float3(0.0)) / float3(_12840)) * _12976.z, float3(_24181));
                    }
                    else
                    {
                        _24474 = _23681;
                    }
                    _24473 = _24474;
                }
                _23682 = _23681;
            }
            else
            {
                _23682 = _23632;
            }
            float3 _23910;
            if (_317._m34.x > 0.5)
            {
                float3 _23719;
                if (_4806)
                {
                    float3 _4936 = reflect(-_4318, _23542);
                    float _15342 = _4936.x;
                    float _15347 = _4936.z;
                    float2 _15379 = float2((precise::atan2((_317._m29.z * _15342) - (_317._m29.w * _15347), -((_317._m29.w * _15342) + (_317._m29.z * _15347))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4936.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15311 = _23483 * 5.0;
                    int _15314 = min(int(_15311), 4);
                    float2 _15400 = (_15379 * float2(_2622[_15314].zw)) - float2(0.5);
                    float2 _15402 = floor(_15400);
                    float2 _15405 = _15400 - _15402;
                    int _15408 = int(_15402.x);
                    int _15411 = int(_15402.y);
                    int _23705;
                    if (_15408 < 0)
                    {
                        _23705 = _15408 + _2622[_15314].z;
                    }
                    else
                    {
                        _23705 = _15408;
                    }
                    int _23706;
                    if (_23705 >= _2622[_15314].z)
                    {
                        _23706 = _23705 - _2622[_15314].z;
                    }
                    else
                    {
                        _23706 = _23705;
                    }
                    int _15431 = _23706 + 1;
                    int _24625 = (_15431 == _2622[_15314].z) ? 0 : _15431;
                    int _15446 = min((_15411 + 1), (_2622[_15314].w - 1));
                    int _15448 = max(_15411, 0);
                    float3 _15501 = float3(_15405.x);
                    int _15321 = _15314 + 1;
                    float2 _15533 = (_15379 * float2(_2622[_15321].zw)) - float2(0.5);
                    float2 _15535 = floor(_15533);
                    float2 _15538 = _15533 - _15535;
                    int _15541 = int(_15535.x);
                    int _15544 = int(_15535.y);
                    int _23712;
                    if (_15541 < 0)
                    {
                        _23712 = _15541 + _2622[_15321].z;
                    }
                    else
                    {
                        _23712 = _15541;
                    }
                    int _23713;
                    if (_23712 >= _2622[_15321].z)
                    {
                        _23713 = _23712 - _2622[_15321].z;
                    }
                    else
                    {
                        _23713 = _23712;
                    }
                    int _15564 = _23713 + 1;
                    int _24626 = (_15564 == _2622[_15321].z) ? 0 : _15564;
                    int _15579 = min((_15544 + 1), (_2622[_15321].w - 1));
                    int _15581 = max(_15544, 0);
                    float3 _15634 = float3(_15538.x);
                    float3 _15336 = mix(mix(mix(_2565.read(uint2((_2622[_15314].xy + int2(_23706, _15448))), 0).xyz, _2565.read(uint2((_2622[_15314].xy + int2(_24625, _15448))), 0).xyz, _15501), mix(_2565.read(uint2((_2622[_15314].xy + int2(_23706, _15446))), 0).xyz, _2565.read(uint2((_2622[_15314].xy + int2(_24625, _15446))), 0).xyz, _15501), float3(_15405.y)), mix(mix(_2565.read(uint2((_2622[_15321].xy + int2(_23713, _15581))), 0).xyz, _2565.read(uint2((_2622[_15321].xy + int2(_24626, _15581))), 0).xyz, _15634), mix(_2565.read(uint2((_2622[_15321].xy + int2(_23713, _15579))), 0).xyz, _2565.read(uint2((_2622[_15321].xy + int2(_24626, _15579))), 0).xyz, _15634), float3(_15538.y)), float3(_15311 - float(_15314))) * _317._m29.y;
                    _23719 = _15336;
                }
                else
                {
                    _23719 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4318, _23542).y * 0.5) + 0.5)) * _317._m8.w, _23632, float3(_23483));
                }
                float3 _4956 = reflect(-_4318, _23542);
                int _15700 = int(_317._m34.x);
                float _23735;
                float3 _23801;
                _23801 = float3(0.0);
                _23735 = 0.0;
                float _24487;
                float3 _24488;
                for (int _23734 = 0; _23734 < _15700; _23801 = _24488, _23735 = _24487, _23734++)
                {
                    if (_23735 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15712 = _23734 * 8;
                    float4 _15827 = as_type<float4>(_1315._m0[_15712]);
                    float4 _15833 = as_type<float4>(_1315._m0[_15712 + 1]);
                    float4 _15839 = as_type<float4>(_1315._m0[_15712 + 2]);
                    float3 _15801 = _15827.xyz;
                    float3 _15808 = _15833.xyz;
                    float3 _15815 = _15839.xyz;
                    float3 _15821 = float3(dot(_15801, in.m_3602) + _15827.w, dot(_15808, in.m_3602) + _15833.w, dot(_15815, in.m_3602) + _15839.w);
                    float4 _15845 = as_type<float4>(_1315._m0[_15712 + 3]);
                    float _15723 = _15845.w;
                    float _23736;
                    do
                    {
                        float3 _15857 = _15845.xyz - abs(_15821);
                        float _15865 = fast::min(_15857.x, fast::min(_15857.y, _15857.z));
                        if (_15865 <= 0.0)
                        {
                            _23736 = 0.0;
                            break;
                        }
                        if (_15723 <= 0.0)
                        {
                            _23736 = 1.0;
                            break;
                        }
                        float _15877 = fast::min(_15865 / _15723, 1.0);
                        _23736 = (_15877 * _15877) * (3.0 - (2.0 * _15877));
                        break;
                    } while(false);
                    if (_23736 <= 0.0)
                    {
                        _24488 = _23801;
                        _24487 = _23735;
                        continue;
                    }
                    float4 _15892 = as_type<float4>(_1315._m0[_15712 + 4]);
                    float4 _15898 = as_type<float4>(_1315._m0[_15712 + 5]);
                    float3 _15921 = float3(dot(_15801, _4956), dot(_15808, _4956), dot(_15815, _4956));
                    float3 _23738;
                    if (_15892.w > 0.5)
                    {
                        float3 _15745 = _15892.xyz;
                        float3 _15951 = -_15745;
                        float3 _15953 = fast::clamp(_15821, _15951, _15745);
                        float3 _15963 = step(float3(9.9999999747524270787835121154785e-07), abs(_15921));
                        float3 _15973 = mix(float3(1000000015047466219876688855040.0), (mix(_15951, _15745, step(float3(0.0), _15921)) - _15953) / mix(float3(9.9999999747524270787835121154785e-07), _15921, _15963), _15963);
                        float3 _15989 = (_15953 + (_15921 * fast::max(fast::min(_15973.x, fast::min(_15973.y, _15973.z)), 0.0))) - _15898.xyz;
                        float3 _23737;
                        if (dot(_15989, _15989) > 9.9999999600419720025001879548654e-13)
                        {
                            _23737 = fast::normalize(_15989);
                        }
                        else
                        {
                            _23737 = _15921;
                        }
                        _23738 = _23737;
                    }
                    else
                    {
                        _23738 = _15921;
                    }
                    int _16006 = int(((device uint*)&_1315._m0[_15712 + 6])[0u]);
                    float2 _16056 = float2((precise::atan2(_23738.x, -_23738.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23738.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16022 = _23483 * 5.0;
                    int _16025 = min(int(_16022), 4);
                    int _16096 = _16006 + _1387[_16025].x;
                    float2 _16103 = (_16056 * float2(_1387[_16025].yz)) - float2(0.5);
                    float2 _16105 = floor(_16103);
                    float2 _16108 = _16103 - _16105;
                    int _16111 = int(_16105.x);
                    int _16114 = int(_16105.y);
                    int _23739;
                    if (_16111 < 0)
                    {
                        _23739 = _16111 + _1387[_16025].y;
                    }
                    else
                    {
                        _23739 = _16111;
                    }
                    int _23740;
                    if (_23739 >= _1387[_16025].y)
                    {
                        _23740 = _23739 - _1387[_16025].y;
                    }
                    else
                    {
                        _23740 = _23739;
                    }
                    int _16134 = _23740 + 1;
                    int _24627 = (_16134 == _1387[_16025].y) ? 0 : _16134;
                    int _16202 = _16096 + (max(_16114, 0) * _1387[_16025].y);
                    int _16204 = _16202 + _23740;
                    int _16206 = _16204 >> 1;
                    uint2 _23746;
                    if ((_16204 & 1) == 0)
                    {
                        _23746 = _1315._m0[_16206].xy;
                    }
                    else
                    {
                        _23746 = _1315._m0[_16206].zw;
                    }
                    int _16242 = _16202 + _24627;
                    int _16244 = _16242 >> 1;
                    uint2 _23748;
                    if ((_16242 & 1) == 0)
                    {
                        _23748 = _1315._m0[_16244].xy;
                    }
                    else
                    {
                        _23748 = _1315._m0[_16244].zw;
                    }
                    int _16278 = _16096 + (min((_16114 + 1), (_1387[_16025].z - 1)) * _1387[_16025].y);
                    int _16280 = _16278 + _23740;
                    int _16282 = _16280 >> 1;
                    uint2 _23751;
                    if ((_16280 & 1) == 0)
                    {
                        _23751 = _1315._m0[_16282].xy;
                    }
                    else
                    {
                        _23751 = _1315._m0[_16282].zw;
                    }
                    int _16318 = _16278 + _24627;
                    int _16320 = _16318 >> 1;
                    uint2 _23752;
                    if ((_16318 & 1) == 0)
                    {
                        _23752 = _1315._m0[_16320].xy;
                    }
                    else
                    {
                        _23752 = _1315._m0[_16320].zw;
                    }
                    float3 _16180 = float3(_16108.x);
                    int _16031 = _16025 + 1;
                    int _16383 = _16006 + _1387[_16031].x;
                    float2 _16390 = (_16056 * float2(_1387[_16031].yz)) - float2(0.5);
                    float2 _16392 = floor(_16390);
                    float2 _16395 = _16390 - _16392;
                    int _16398 = int(_16392.x);
                    int _16401 = int(_16392.y);
                    int _23753;
                    if (_16398 < 0)
                    {
                        _23753 = _16398 + _1387[_16031].y;
                    }
                    else
                    {
                        _23753 = _16398;
                    }
                    int _23754;
                    if (_23753 >= _1387[_16031].y)
                    {
                        _23754 = _23753 - _1387[_16031].y;
                    }
                    else
                    {
                        _23754 = _23753;
                    }
                    int _16421 = _23754 + 1;
                    int _24628 = (_16421 == _1387[_16031].y) ? 0 : _16421;
                    int _16489 = _16383 + (max(_16401, 0) * _1387[_16031].y);
                    int _16491 = _16489 + _23754;
                    int _16493 = _16491 >> 1;
                    uint2 _23760;
                    if ((_16491 & 1) == 0)
                    {
                        _23760 = _1315._m0[_16493].xy;
                    }
                    else
                    {
                        _23760 = _1315._m0[_16493].zw;
                    }
                    int _16529 = _16489 + _24628;
                    int _16531 = _16529 >> 1;
                    uint2 _23762;
                    if ((_16529 & 1) == 0)
                    {
                        _23762 = _1315._m0[_16531].xy;
                    }
                    else
                    {
                        _23762 = _1315._m0[_16531].zw;
                    }
                    int _16565 = _16383 + (min((_16401 + 1), (_1387[_16031].z - 1)) * _1387[_16031].y);
                    int _16567 = _16565 + _23754;
                    int _16569 = _16567 >> 1;
                    uint2 _23765;
                    if ((_16567 & 1) == 0)
                    {
                        _23765 = _1315._m0[_16569].xy;
                    }
                    else
                    {
                        _23765 = _1315._m0[_16569].zw;
                    }
                    int _16605 = _16565 + _24628;
                    int _16607 = _16605 >> 1;
                    uint2 _23766;
                    if ((_16605 & 1) == 0)
                    {
                        _23766 = _1315._m0[_16607].xy;
                    }
                    else
                    {
                        _23766 = _1315._m0[_16607].zw;
                    }
                    float3 _16467 = float3(_16395.x);
                    float3 _15761 = mix(mix(mix(float3(float2(as_type<half2>(_23746.x)), float2(as_type<half2>(_23746.y)).x), float3(float2(as_type<half2>(_23748.x)), float2(as_type<half2>(_23748.y)).x), _16180), mix(float3(float2(as_type<half2>(_23751.x)), float2(as_type<half2>(_23751.y)).x), float3(float2(as_type<half2>(_23752.x)), float2(as_type<half2>(_23752.y)).x), _16180), float3(_16108.y)), mix(mix(float3(float2(as_type<half2>(_23760.x)), float2(as_type<half2>(_23760.y)).x), float3(float2(as_type<half2>(_23762.x)), float2(as_type<half2>(_23762.y)).x), _16467), mix(float3(float2(as_type<half2>(_23765.x)), float2(as_type<half2>(_23765.y)).x), float3(float2(as_type<half2>(_23766.x)), float2(as_type<half2>(_23766.y)).x), _16467), float3(_16395.y)), float3(_16022 - float(_16025))) * _15898.w;
                    float _15765 = _23736 * (1.0 - _23735);
                    _24488 = _23801 + (_15761 * _15765);
                    _24487 = _23735 + _15765;
                }
                float3 _15783 = _23801 + (_23719 * (1.0 - _23735));
                bool _4973;
                if (_4364)
                {
                    _4973 = _317._m33.z > 0.5;
                }
                else
                {
                    _4973 = _4364;
                }
                float3 _23911;
                if (_4973)
                {
                    float3 _23877;
                    do
                    {
                        float _16692 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4329, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23483));
                        if (_16692 <= 0.0)
                        {
                            _23877 = _15783;
                            break;
                        }
                        float4 _16717 = _317._m30 * float4(in.m_3602 + ((_23511 - (_317._m31.xyz * dot(_23511, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16730 = ((float2(_16717.x, -_16717.y) / float2(_16717.w)) * 0.5) + float2(0.5);
                        float _16734 = _317._m32.z * _23483;
                        float3 _23875;
                        float _23876;
                        _23876 = 0.0;
                        _23875 = float3(0.0);
                        for (int _23874 = 0; _23874 < 12; )
                        {
                            float _16741 = float(_23874);
                            float _16749 = _16741 * 2.3999631404876708984375;
                            float2 _16761 = _16730 + (float2(cos(_16749) * _317._m33.y, sin(_16749)) * (sqrt((_16741 + 0.5) * 0.083333335816860198974609375) * _16734));
                            float2 _16766 = fast::min(_16761, float2(1.0) - _16761);
                            float _16772 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16766.x, _16766.y));
                            float4 _16780 = _3916.sample(_2567, fast::clamp(_16761, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16782 = _16780.xyz;
                            _23876 += (_16780.w * _16772);
                            _23875 += ((_16782 / (float3(1.0) - fast::min(_16782, float3(0.99500000476837158203125)))) * _16772);
                            _23874++;
                            continue;
                        }
                        _23877 = mix(_15783, (_23875 * float3(0.083333335816860198974609375)) + (_15783 * (1.0 - (_23876 * 0.083333335816860198974609375))), float3(_16692));
                        break;
                    } while(false);
                    _23911 = _23877;
                }
                else
                {
                    _23911 = _15783;
                }
                _23910 = _23911;
            }
            else
            {
                _23910 = _23641;
            }
            _24147 = _4891 + (((_4880 * (_23682 - _23632)) + (_4875 * (_23910 - _23641))) * _23660);
        }
        else
        {
            _24147 = _4891;
        }
        float3 _24217;
        if (_317._m13.w > 0.5)
        {
            float2 _16846 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16874 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16846.y) * _317._m13.x) + _16846.x);
            uint _16876 = _16874 >> uint(2);
            uint _16878 = _16874 & 3u;
            uint _16882 = _3731._m0[_16876][_16878] & 65535u;
            uint _16884 = _3731._m0[_16876][_16878] >> uint(16);
            float3 _24146;
            _24146 = _24147;
            float3 _5102;
            spvUnsafeArray<float2, 3> _17292;
            spvUnsafeArray<float2, 3> _17293;
            spvUnsafeArray<float2, 3> _17505;
            spvUnsafeArray<float2, 3> _17506;
            for (uint _24012 = _16882; _24012 < (_16882 + _16884); _24146 = _5102, _24012++)
            {
                uint _16890 = _24012 / 3u;
                uint _16903 = (_3752._m0[_16890 >> uint(2)][_16890 & 3u] >> ((_24012 - (_16890 * 3u)) * 10u)) & 1023u;
                float3 _16920 = _3595._m0[_16903].xyz - in.m_3602;
                float _16923 = dot(_16920, _16920);
                float _16927 = _16923 * _3595._m0[_16903].w;
                float _16932 = fast::clamp(1.0 - (_16927 * _16927), 0.0, 1.0);
                float3 _16937 = _16920 * rsqrt(fast::max(_16923, 9.9999999392252902907785028219223e-09));
                float _16955 = fast::clamp((dot(-_16937, _3637._m0[_16903].xyz) * _3629._m0[_16903].w) + _3637._m0[_16903].w, 0.0, 1.0);
                float3 _16968 = _3629._m0[_16903].xyz * ((((_16932 * _16932) * _16955) * _16955) / fast::max(_16923, 9.9999997473787516355514526367188e-05));
                float3 _24144;
                if (_4334)
                {
                    float _24039;
                    do
                    {
                        uint _17004 = uint(_317._m21.z);
                        if (_16903 < _17004)
                        {
                            float _17026 = _317._m26[_16903].z * fast::max((_317._m15[_16903] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _17050 = _317._m15[_16903] * float4((in.m_3602 + (_4329 * (_17026 * _317._m25.x))) + (_16937 * (_17026 * _317._m25.y)), 1.0);
                            float _17052 = _17050.w;
                            if (_17052 <= 0.0)
                            {
                                _24039 = 1.0;
                                break;
                            }
                            float3 _17061 = _17050.xyz / float3(_17052);
                            float _17063 = _17061.x;
                            bool _17064 = _17063 < 0.0;
                            bool _17071;
                            if (!_17064)
                            {
                                _17071 = _17063 > 1.0;
                            }
                            else
                            {
                                _17071 = _17064;
                            }
                            bool _17078;
                            if (!_17071)
                            {
                                _17078 = _17061.y < 0.0;
                            }
                            else
                            {
                                _17078 = _17071;
                            }
                            bool _17085;
                            if (!_17078)
                            {
                                _17085 = _17061.y > 1.0;
                            }
                            else
                            {
                                _17085 = _17078;
                            }
                            bool _17092;
                            if (!_17085)
                            {
                                _17092 = _17061.z > 1.0;
                            }
                            else
                            {
                                _17092 = _17085;
                            }
                            if (_17092)
                            {
                                _24039 = 1.0;
                                break;
                            }
                            float _17098 = _17061.z;
                            float2 _17264 = _317._m22.xy * 0.5;
                            float2 _17269 = _317._m26[_16903].xy + (_17061.xy * _317._m23.zw);
                            float4 _17282 = float4(_317._m26[_16903].xy + _17264, (_317._m26[_16903].xy + _317._m23.zw) - _17264);
                            float _24038;
                            do
                            {
                                int _17308 = int(_317._m22.z);
                                if (_17308 <= 0)
                                {
                                    float2 _17318 = fast::clamp(_17269, _17282.xy, _17282.zw);
                                    _24038 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17318, _17098).xy, _17098);
                                    break;
                                }
                                float2 _17331 = (_17269 / _317._m22.xy) + float2(0.5);
                                float2 _17332 = floor(_17331);
                                float2 _17337 = _17331 - _17332;
                                float2 _17340 = _17332 - float2(0.5);
                                bool _17344 = _17308 == 1;
                                if (_17344)
                                {
                                    float2 _17347 = _17337 * 2.0;
                                    _17292[0] = float2(3.0) - _17347;
                                    _17292[1] = float2(1.0) + _17347;
                                    _17293[0] = ((float2(2.0) - _17337) / _17292[0]) - float2(1.0);
                                    _17293[1] = (_17337 / _17292[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17374 = _17337 * 3.0;
                                    _17292[0] = float2(4.0) - _17374;
                                    _17292[1] = float2(7.0);
                                    _17292[2] = float2(1.0) + _17374;
                                    _17293[0] = ((float2(3.0) - (_17337 * 2.0)) / _17292[0]) - float2(2.0);
                                    _17293[1] = (float2(3.0) + _17337) / _17292[1];
                                    _17293[2] = (_17337 / _17292[2]) + float2(2.0);
                                }
                                int _24630 = _17344 ? 2 : 3;
                                int _24028;
                                float _24031;
                                _24031 = 0.0;
                                _24028 = 0;
                                float _24037;
                                for (; _24028 < _24630; _24031 = _24037, _24028++)
                                {
                                    _24037 = _24031;
                                    for (int _24034 = 0; _24034 < _24630; )
                                    {
                                        _24037 += ((_17292[_24034].x * _17292[_24028].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17340 + float2(_17293[_24034].x, _17293[_24028].y)), _17282.xy, _17282.zw), _17098).xy, _17098));
                                        _24034++;
                                        continue;
                                    }
                                }
                                _24038 = _24031 * (_17344 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24039 = _24038;
                            break;
                        }
                        uint _17108 = _16903 - _17004;
                        if (_17108 >= uint(_317._m21.w))
                        {
                            _24039 = 1.0;
                            break;
                        }
                        float _17129 = _317._m27[_17108].w * length(in.m_3602 - _317._m27[_17108].xyz);
                        float3 _17147 = ((in.m_3602 + (_4329 * (_17129 * _317._m25.x))) + (_16937 * (_17129 * _317._m25.y))) - _317._m27[_17108].xyz;
                        float3 _17149 = abs(_17147);
                        float _17151 = _17149.x;
                        float _17153 = _17149.y;
                        bool _17154 = _17151 >= _17153;
                        bool _17162;
                        if (_17154)
                        {
                            _17162 = _17151 >= _17149.z;
                        }
                        else
                        {
                            _17162 = _17154;
                        }
                        float _24013;
                        int _24015;
                        if (_17162)
                        {
                            _24015 = (_17147.x > 0.0) ? 0 : 1;
                            _24013 = _17151;
                        }
                        else
                        {
                            float _17174 = _17149.z;
                            bool _17175 = _17153 >= _17174;
                            int _24016;
                            if (_17175)
                            {
                                _24016 = (_17147.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24016 = (_17147.z > 0.0) ? 4 : 5;
                            }
                            _24015 = _24016;
                            _24013 = _17175 ? _17153 : _17174;
                        }
                        if (_24013 <= 0.0)
                        {
                            _24039 = 1.0;
                            break;
                        }
                        float2 _17212 = float2(dot(_17147, _995[_24015]), dot(_17147, _1004[_24015])) / float2(_24013 * _317._m24.z);
                        float _17219 = _317._m28[_17108].z + (_317._m28[_17108].w / _24013);
                        if (_17219 > 1.0)
                        {
                            _24039 = 1.0;
                            break;
                        }
                        float2 _17237 = _317._m28[_17108].xy + (float2(float(spvSMod(_24015, 3)), float(_24015 / 3)) * _317._m24.xy);
                        float2 _17477 = _317._m22.xy * 0.5;
                        float2 _17482 = _17237 + (float2(0.5 + (0.5 * _17212.x), 0.5 - (0.5 * _17212.y)) * _317._m24.xy);
                        float4 _17495 = float4(_17237 + _17477, (_17237 + _317._m24.xy) - _17477);
                        float _24027;
                        do
                        {
                            int _17521 = int(_317._m22.z);
                            if (_17521 <= 0)
                            {
                                _24027 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17482, _17495.xy, _17495.zw), _17219).xy, _17219);
                                break;
                            }
                            float2 _17544 = (_17482 / _317._m22.xy) + float2(0.5);
                            float2 _17545 = floor(_17544);
                            float2 _17550 = _17544 - _17545;
                            float2 _17553 = _17545 - float2(0.5);
                            bool _17557 = _17521 == 1;
                            if (_17557)
                            {
                                float2 _17560 = _17550 * 2.0;
                                _17505[0] = float2(3.0) - _17560;
                                _17505[1] = float2(1.0) + _17560;
                                _17506[0] = ((float2(2.0) - _17550) / _17505[0]) - float2(1.0);
                                _17506[1] = (_17550 / _17505[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17587 = _17550 * 3.0;
                                _17505[0] = float2(4.0) - _17587;
                                _17505[1] = float2(7.0);
                                _17505[2] = float2(1.0) + _17587;
                                _17506[0] = ((float2(3.0) - (_17550 * 2.0)) / _17505[0]) - float2(2.0);
                                _17506[1] = (float2(3.0) + _17550) / _17505[1];
                                _17506[2] = (_17550 / _17505[2]) + float2(2.0);
                            }
                            int _24633 = _17557 ? 2 : 3;
                            int _24017;
                            float _24020;
                            _24020 = 0.0;
                            _24017 = 0;
                            float _24026;
                            for (; _24017 < _24633; _24020 = _24026, _24017++)
                            {
                                _24026 = _24020;
                                for (int _24023 = 0; _24023 < _24633; )
                                {
                                    _24026 += ((_17505[_24023].x * _17505[_24017].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17553 + float2(_17506[_24023].x, _17506[_24017].y)), _17495.xy, _17495.zw), _17219).xy, _17219));
                                    _24023++;
                                    continue;
                                }
                            }
                            _24027 = _24020 * (_17557 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24039 = _24027;
                        break;
                    } while(false);
                    _24144 = _16968 * _24039;
                }
                else
                {
                    _24144 = _16968;
                }
                float3 _5054 = fast::normalize(_16937 + _4318);
                float _5059 = fast::clamp(dot(_23511, _16937), 0.0, 1.0);
                float _5064 = fast::clamp(dot(_23511, _5054), 0.0, 1.0);
                float3 _17692 = _4667 + (_11712 * powr(1.0 - fast::clamp(dot(_4318, _5054), 0.0, 1.0), 5.0));
                float _17706 = ((_5064 * _5064) * _11727) + 1.0;
                _5102 = _24146 + (((((float3(1.0) - _17692) * _4661) + ((_17692 * ((_11722 / ((3.1415927410125732421875 * _17706) * _17706)) * (0.5 / fast::max((_5059 * _11753) + (_23547 * sqrt(((_5059 * _5059) * _11749) + _11722)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5059) * _24144);
            }
            _24217 = _24146;
        }
        else
        {
            _24217 = _24147;
        }
        _24213 = _24217;
    }
    float4 _5119 = _5114.sample(_2567, _3983);
    float _5140 = -length(_4317);
    float _24299;
    if (_317._m9.w != 0.0)
    {
        float _5164 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _24296;
        if (abs(_5164) < 9.9999997473787516355514526367188e-05)
        {
            _24296 = 1.0 - (0.5 * _5164);
        }
        else
        {
            _24296 = (1.0 - exp(fast::min(-_5164, 60.0))) / _5164;
        }
        _24299 = 1.0 - exp((_5140 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _24296);
    }
    else
    {
        _24299 = 1.0 - exp(_5140 * _317._m7.w);
    }
    float3 _24346;
    if (_317._m34.z > 0.5)
    {
        float3 _24310;
        if (_317._m29.x > 0.5)
        {
            float _17805 = (_317._m29.z * _23511.x) - (_317._m29.w * _23511.z);
            float _17818 = (_317._m29.w * _23511.x) + (_317._m29.z * _23511.z);
            float _17836 = 1.09254801273345947265625 * _17805;
            spvUnsafeArray<float, 9> _20821 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23511.y, 0.48860299587249755859375 * _17818, 0.48860299587249755859375 * _17805, _17836 * _23511.y, (1.09254801273345947265625 * _23511.y) * _17818, 0.3153919875621795654296875 * (((3.0 * _17818) * _17818) - 1.0), _17836 * _17818, 0.546274006366729736328125 * ((_17805 * _17805) - (_23511.y * _23511.y)) });
            spvUnsafeArray<float, 9> _17750 = _20821;
            float3 _24309;
            _24309 = float3(0.0);
            for (int _24308 = 0; _24308 < 9; )
            {
                _24309 += (_2565.read(uint2((int2(496, 256) + int2(_24308, 0))), 0).xyz * _17750[_24308]);
                _24308++;
                continue;
            }
            _24310 = fast::max(_24309, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24310 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23511.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _24315;
        if (_317._m34.y > 0.5)
        {
            int _18013 = int(_317._m34.y);
            int _18016 = int(_317._m34.x);
            float3 _24314;
            _24314 = _24310;
            float3 _24517;
            for (int _24313 = 0; _24313 < _18013; _24314 = _24517, _24313++)
            {
                int _18028 = 8 * (_18016 + _24313);
                float4 _18237 = as_type<float4>(_1315._m0[_18028 + 3]);
                float4 _18281 = as_type<float4>(_1315._m0[_18028]);
                float4 _18287 = as_type<float4>(_1315._m0[_18028 + 1]);
                float4 _18293 = as_type<float4>(_1315._m0[_18028 + 2]);
                float3 _18255 = _18281.xyz;
                float _18259 = _18281.w;
                float3 _18262 = _18287.xyz;
                float _18266 = _18287.w;
                float3 _18269 = _18293.xyz;
                float _18273 = _18293.w;
                float3 _18275 = float3(dot(_18255, in.m_3602) + _18259, dot(_18262, in.m_3602) + _18266, dot(_18269, in.m_3602) + _18273);
                float3 _18037 = _18237.xyz;
                float _18039 = _18237.w;
                float _24349;
                do
                {
                    float3 _18305 = _18037 - abs(_18275);
                    float _18313 = fast::min(_18305.x, fast::min(_18305.y, _18305.z));
                    if (_18313 <= 0.0)
                    {
                        _24349 = 0.0;
                        break;
                    }
                    if (_18039 <= 0.0)
                    {
                        _24349 = 1.0;
                        break;
                    }
                    float _18325 = fast::min(_18313 / _18039, 1.0);
                    _24349 = (_18325 * _18325) * (3.0 - (2.0 * _18325));
                    break;
                } while(false);
                if (_24349 <= 0.0)
                {
                    _24517 = _24314;
                    continue;
                }
                float3 _18048 = as_type<float4>(_1315._m0[_18028 + 4]).xyz;
                float4 _18346 = as_type<float4>(_1315._m0[_18028 + 5]);
                int _18352 = int(((device uint*)&_1315._m0[_18028 + 6])[0u]);
                float _18362 = dot(_18255, _23511);
                float _18368 = dot(_18262, _23511);
                float _18374 = dot(_18269, _23511);
                float3 _18375 = float3(_18362, _18368, _18374);
                float3 _18068 = (in.m_3602 + (_23511 * _18346.x)) + (_4318 * _18346.y);
                float3 _18087 = fast::clamp((((float3(dot(_18255, _18068) + _18259, dot(_18262, _18068) + _18266, dot(_18269, _18068) + _18273) + _18037) / fast::max(_18037 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18048) - float3(0.5), float3(0.0), _18048 - float3(1.0));
                int3 _18089 = int3(_18048);
                int3 _18096 = min(int3(_18087), max((_18089 - int3(2)), int3(0)));
                float3 _18100 = _18087 - float3(_18096);
                float _18455 = 0.48860299587249755859375 * _18368;
                float _18458 = 0.48860299587249755859375 * _18374;
                float _18461 = 0.48860299587249755859375 * _18362;
                float _18466 = 1.09254801273345947265625 * _18362;
                float _18469 = _18466 * _18368;
                float _18475 = (1.09254801273345947265625 * _18368) * _18374;
                float _18483 = 0.3153919875621795654296875 * (((3.0 * _18374) * _18374) - 1.0);
                float _18489 = _18466 * _18374;
                float _18503 = 0.546274006366729736328125 * ((_18362 * _18362) - (_18368 * _18368));
                int3 _18522 = _18089 - int3(1);
                int3 _18523 = min(_18096, _18522);
                int _18528 = _18089.x;
                int _18532 = _18089.y;
                int _18540 = _18352 + ((_18523.x + (_18528 * (_18523.y + (_18532 * _18523.z)))) * 4);
                float3 _18543 = float3(1.0) - _18100;
                float3 _18561 = (((((float3(_18523) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _18571 = dot(_18561 * rsqrt(fast::max(dot(_18561, _18561), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                float _18574 = _18543.x;
                float _18576 = _18543.y;
                float _18577 = _18574 * _18576;
                float _18579 = _18543.z;
                int _18603 = _18540 + 3;
                float _18589 = ((_18577 * _18579) * ((0.25 * (_18571 * _18571)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18603])[1u])).y > 0.5);
                int _18633 = _18540 + 1;
                int _18637 = _18540 + 2;
                float2 _18649 = float2(as_type<half2>(_1315._m0[_18540].y));
                float2 _18658 = float2(as_type<half2>(_1315._m0[_18633].x));
                float2 _18667 = float2(as_type<half2>(_1315._m0[_18633].w));
                float2 _18676 = float2(as_type<half2>(_1315._m0[_18637].z));
                float3 _18764 = (((((((float3(float2(as_type<half2>(_1315._m0[_18540].x)), _18649.x) * 0.2820949852466583251953125) + (float3(_18649.y, float2(as_type<half2>(_1315._m0[_18540].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_18540].w)), _18658.x) * _18458)) + (float3(_18658.y, float2(as_type<half2>(_1315._m0[_18633].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_18633].z)), _18667.x) * _18469)) + (float3(_18667.y, float2(as_type<half2>(_1315._m0[_18637].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_18637].y)), _18676.x) * _18483)) + (float3(_18676.y, float2(as_type<half2>(_1315._m0[_18637].w))) * _18489);
                int3 _18792 = min((_18096 + int3(1, 0, 0)), _18522);
                int _18809 = _18352 + ((_18792.x + (_18528 * (_18792.y + (_18532 * _18792.z)))) * 4);
                float3 _18830 = (((((float3(_18792) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _18840 = dot(_18830 * rsqrt(fast::max(dot(_18830, _18830), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                float _18846 = _18100.x * _18576;
                int _18872 = _18809 + 3;
                float _18858 = ((_18846 * _18579) * ((0.25 * (_18840 * _18840)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18872])[1u])).y > 0.5);
                int _18902 = _18809 + 1;
                int _18906 = _18809 + 2;
                float2 _18918 = float2(as_type<half2>(_1315._m0[_18809].y));
                float2 _18927 = float2(as_type<half2>(_1315._m0[_18902].x));
                float2 _18936 = float2(as_type<half2>(_1315._m0[_18902].w));
                float2 _18945 = float2(as_type<half2>(_1315._m0[_18906].z));
                float3 _19033 = (((((((float3(float2(as_type<half2>(_1315._m0[_18809].x)), _18918.x) * 0.2820949852466583251953125) + (float3(_18918.y, float2(as_type<half2>(_1315._m0[_18809].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_18809].w)), _18927.x) * _18458)) + (float3(_18927.y, float2(as_type<half2>(_1315._m0[_18902].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_18902].z)), _18936.x) * _18469)) + (float3(_18936.y, float2(as_type<half2>(_1315._m0[_18906].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_18906].y)), _18945.x) * _18483)) + (float3(_18945.y, float2(as_type<half2>(_1315._m0[_18906].w))) * _18489);
                int3 _19061 = min((_18096 + int3(0, 1, 0)), _18522);
                int _19078 = _18352 + ((_19061.x + (_18528 * (_19061.y + (_18532 * _19061.z)))) * 4);
                float3 _19099 = (((((float3(_19061) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _19109 = dot(_19099 * rsqrt(fast::max(dot(_19099, _19099), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                float _19115 = _18574 * _18100.y;
                int _19141 = _19078 + 3;
                float _19127 = ((_19115 * _18579) * ((0.25 * (_19109 * _19109)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19141])[1u])).y > 0.5);
                int _19171 = _19078 + 1;
                int _19175 = _19078 + 2;
                float2 _19187 = float2(as_type<half2>(_1315._m0[_19078].y));
                float2 _19196 = float2(as_type<half2>(_1315._m0[_19171].x));
                float2 _19205 = float2(as_type<half2>(_1315._m0[_19171].w));
                float2 _19214 = float2(as_type<half2>(_1315._m0[_19175].z));
                float3 _19302 = (((((((float3(float2(as_type<half2>(_1315._m0[_19078].x)), _19187.x) * 0.2820949852466583251953125) + (float3(_19187.y, float2(as_type<half2>(_1315._m0[_19078].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19078].w)), _19196.x) * _18458)) + (float3(_19196.y, float2(as_type<half2>(_1315._m0[_19171].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_19171].z)), _19205.x) * _18469)) + (float3(_19205.y, float2(as_type<half2>(_1315._m0[_19175].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_19175].y)), _19214.x) * _18483)) + (float3(_19214.y, float2(as_type<half2>(_1315._m0[_19175].w))) * _18489);
                int3 _19330 = min((_18096 + int3(1, 1, 0)), _18522);
                int _19347 = _18352 + ((_19330.x + (_18528 * (_19330.y + (_18532 * _19330.z)))) * 4);
                float3 _19368 = (((((float3(_19330) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _19378 = dot(_19368 * rsqrt(fast::max(dot(_19368, _19368), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                float _19384 = _18100.x * _18100.y;
                int _19410 = _19347 + 3;
                float _19396 = ((_19384 * _18579) * ((0.25 * (_19378 * _19378)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19410])[1u])).y > 0.5);
                int _19440 = _19347 + 1;
                int _19444 = _19347 + 2;
                float2 _19456 = float2(as_type<half2>(_1315._m0[_19347].y));
                float2 _19465 = float2(as_type<half2>(_1315._m0[_19440].x));
                float2 _19474 = float2(as_type<half2>(_1315._m0[_19440].w));
                float2 _19483 = float2(as_type<half2>(_1315._m0[_19444].z));
                float3 _19571 = (((((((float3(float2(as_type<half2>(_1315._m0[_19347].x)), _19456.x) * 0.2820949852466583251953125) + (float3(_19456.y, float2(as_type<half2>(_1315._m0[_19347].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19347].w)), _19465.x) * _18458)) + (float3(_19465.y, float2(as_type<half2>(_1315._m0[_19440].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_19440].z)), _19474.x) * _18469)) + (float3(_19474.y, float2(as_type<half2>(_1315._m0[_19444].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_19444].y)), _19483.x) * _18483)) + (float3(_19483.y, float2(as_type<half2>(_1315._m0[_19444].w))) * _18489);
                int3 _19599 = min((_18096 + int3(0, 0, 1)), _18522);
                int _19616 = _18352 + ((_19599.x + (_18528 * (_19599.y + (_18532 * _19599.z)))) * 4);
                float3 _19637 = (((((float3(_19599) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _19647 = dot(_19637 * rsqrt(fast::max(dot(_19637, _19637), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                int _19679 = _19616 + 3;
                float _19665 = ((_18577 * _18100.z) * ((0.25 * (_19647 * _19647)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19679])[1u])).y > 0.5);
                int _19709 = _19616 + 1;
                int _19713 = _19616 + 2;
                float2 _19725 = float2(as_type<half2>(_1315._m0[_19616].y));
                float2 _19734 = float2(as_type<half2>(_1315._m0[_19709].x));
                float2 _19743 = float2(as_type<half2>(_1315._m0[_19709].w));
                float2 _19752 = float2(as_type<half2>(_1315._m0[_19713].z));
                float3 _19840 = (((((((float3(float2(as_type<half2>(_1315._m0[_19616].x)), _19725.x) * 0.2820949852466583251953125) + (float3(_19725.y, float2(as_type<half2>(_1315._m0[_19616].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19616].w)), _19734.x) * _18458)) + (float3(_19734.y, float2(as_type<half2>(_1315._m0[_19709].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_19709].z)), _19743.x) * _18469)) + (float3(_19743.y, float2(as_type<half2>(_1315._m0[_19713].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_19713].y)), _19752.x) * _18483)) + (float3(_19752.y, float2(as_type<half2>(_1315._m0[_19713].w))) * _18489);
                float4 _18167 = (((float4((_18764 + (float3(float2(as_type<half2>(_1315._m0[_18603].x)), float2(as_type<half2>(_1315._m0[_18603].y)).x) * _18503)) * _18589, _18589) + float4((_19033 + (float3(float2(as_type<half2>(_1315._m0[_18872].x)), float2(as_type<half2>(_1315._m0[_18872].y)).x) * _18503)) * _18858, _18858)) + float4((_19302 + (float3(float2(as_type<half2>(_1315._m0[_19141].x)), float2(as_type<half2>(_1315._m0[_19141].y)).x) * _18503)) * _19127, _19127)) + float4((_19571 + (float3(float2(as_type<half2>(_1315._m0[_19410].x)), float2(as_type<half2>(_1315._m0[_19410].y)).x) * _18503)) * _19396, _19396)) + float4((_19840 + (float3(float2(as_type<half2>(_1315._m0[_19679].x)), float2(as_type<half2>(_1315._m0[_19679].y)).x) * _18503)) * _19665, _19665);
                int3 _19868 = min((_18096 + int3(1, 0, 1)), _18522);
                int _19885 = _18352 + ((_19868.x + (_18528 * (_19868.y + (_18532 * _19868.z)))) * 4);
                float3 _19906 = (((((float3(_19868) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _19916 = dot(_19906 * rsqrt(fast::max(dot(_19906, _19906), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                int _19948 = _19885 + 3;
                float _19934 = ((_18846 * _18100.z) * ((0.25 * (_19916 * _19916)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19948])[1u])).y > 0.5);
                int _19978 = _19885 + 1;
                int _19982 = _19885 + 2;
                float2 _19994 = float2(as_type<half2>(_1315._m0[_19885].y));
                float2 _20003 = float2(as_type<half2>(_1315._m0[_19978].x));
                float2 _20012 = float2(as_type<half2>(_1315._m0[_19978].w));
                float2 _20021 = float2(as_type<half2>(_1315._m0[_19982].z));
                float3 _20109 = (((((((float3(float2(as_type<half2>(_1315._m0[_19885].x)), _19994.x) * 0.2820949852466583251953125) + (float3(_19994.y, float2(as_type<half2>(_1315._m0[_19885].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_19885].w)), _20003.x) * _18458)) + (float3(_20003.y, float2(as_type<half2>(_1315._m0[_19978].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_19978].z)), _20012.x) * _18469)) + (float3(_20012.y, float2(as_type<half2>(_1315._m0[_19982].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_19982].y)), _20021.x) * _18483)) + (float3(_20021.y, float2(as_type<half2>(_1315._m0[_19982].w))) * _18489);
                int3 _20137 = min((_18096 + int3(0, 1, 1)), _18522);
                int _20154 = _18352 + ((_20137.x + (_18528 * (_20137.y + (_18532 * _20137.z)))) * 4);
                float3 _20175 = (((((float3(_20137) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _20185 = dot(_20175 * rsqrt(fast::max(dot(_20175, _20175), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                int _20217 = _20154 + 3;
                float _20203 = ((_19115 * _18100.z) * ((0.25 * (_20185 * _20185)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20217])[1u])).y > 0.5);
                int _20247 = _20154 + 1;
                int _20251 = _20154 + 2;
                float2 _20263 = float2(as_type<half2>(_1315._m0[_20154].y));
                float2 _20272 = float2(as_type<half2>(_1315._m0[_20247].x));
                float2 _20281 = float2(as_type<half2>(_1315._m0[_20247].w));
                float2 _20290 = float2(as_type<half2>(_1315._m0[_20251].z));
                float3 _20378 = (((((((float3(float2(as_type<half2>(_1315._m0[_20154].x)), _20263.x) * 0.2820949852466583251953125) + (float3(_20263.y, float2(as_type<half2>(_1315._m0[_20154].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_20154].w)), _20272.x) * _18458)) + (float3(_20272.y, float2(as_type<half2>(_1315._m0[_20247].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_20247].z)), _20281.x) * _18469)) + (float3(_20281.y, float2(as_type<half2>(_1315._m0[_20251].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_20251].y)), _20290.x) * _18483)) + (float3(_20290.y, float2(as_type<half2>(_1315._m0[_20251].w))) * _18489);
                int3 _20406 = min((_18096 + int3(1)), _18522);
                int _20423 = _18352 + ((_20406.x + (_18528 * (_20406.y + (_18532 * _20406.z)))) * 4);
                float3 _20444 = (((((float3(_20406) + float3(0.5)) / _18048) * _18037) * 2.0) - _18037) - _18275;
                float _20454 = dot(_20444 * rsqrt(fast::max(dot(_20444, _20444), 1.0000000133514319600180897396058e-10)), _18375) + 1.0;
                int _20486 = _20423 + 3;
                float _20472 = ((_19384 * _18100.z) * ((0.25 * (_20454 * _20454)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20486])[1u])).y > 0.5);
                int _20516 = _20423 + 1;
                int _20520 = _20423 + 2;
                float2 _20532 = float2(as_type<half2>(_1315._m0[_20423].y));
                float2 _20541 = float2(as_type<half2>(_1315._m0[_20516].x));
                float2 _20550 = float2(as_type<half2>(_1315._m0[_20516].w));
                float2 _20559 = float2(as_type<half2>(_1315._m0[_20520].z));
                float3 _20647 = (((((((float3(float2(as_type<half2>(_1315._m0[_20423].x)), _20532.x) * 0.2820949852466583251953125) + (float3(_20532.y, float2(as_type<half2>(_1315._m0[_20423].z))) * _18455)) + (float3(float2(as_type<half2>(_1315._m0[_20423].w)), _20541.x) * _18458)) + (float3(_20541.y, float2(as_type<half2>(_1315._m0[_20516].y))) * _18461)) + (float3(float2(as_type<half2>(_1315._m0[_20516].z)), _20550.x) * _18469)) + (float3(_20550.y, float2(as_type<half2>(_1315._m0[_20520].x))) * _18475)) + (float3(float2(as_type<half2>(_1315._m0[_20520].y)), _20559.x) * _18483)) + (float3(_20559.y, float2(as_type<half2>(_1315._m0[_20520].w))) * _18489);
                float4 _18206 = ((_18167 + float4((_20109 + (float3(float2(as_type<half2>(_1315._m0[_19948].x)), float2(as_type<half2>(_1315._m0[_19948].y)).x) * _18503)) * _19934, _19934)) + float4((_20378 + (float3(float2(as_type<half2>(_1315._m0[_20217].x)), float2(as_type<half2>(_1315._m0[_20217].y)).x) * _18503)) * _20203, _20203)) + float4((_20647 + (float3(float2(as_type<half2>(_1315._m0[_20486].x)), float2(as_type<half2>(_1315._m0[_20486].y)).x) * _18503)) * _20472, _20472);
                float _18210 = _18206.w;
                float3 _24518;
                if (_18210 > 9.9999997473787516355514526367188e-06)
                {
                    _24518 = mix(_24314, (fast::max(_18206.xyz, float3(0.0)) / float3(_18210)) * _18346.z, float3(_24349));
                }
                else
                {
                    _24518 = _24314;
                }
                _24517 = _24518;
            }
            _24315 = _24314;
        }
        else
        {
            _24315 = _24310;
        }
        _24346 = _24315 * _23660;
    }
    else
    {
        _24346 = mix(mix(_24213, _23492, float3(_2910._m1.y)) + (((_2910._m5.xyz * _5119.xyz) * (float3(1.0) + in.m_4331.yzw)) * in.m_4622.z), _317._m7.xyz, float3(_24299));
    }
    float3 _24347;
    if (_317._m33.w > 0.5)
    {
        _24347 = _24346 / (float3(1.0) + _24346);
    }
    else
    {
        _24347 = _24346;
    }
    out.m_5264 = float4(_24347, ((in.m_4002.w * _2910._m0.w) * _22641.w) * in.m_4022.w);
    float2 _24348;
    do
    {
        if (in.m_5274.w <= 0.0)
        {
            _24348 = float2(0.0);
            break;
        }
        _24348 = ((in.m_5274.xy / float2(in.m_5274.w)) - (in.m_5273.xy / float2(in.m_5273.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5272 = _24348;
    return out;
}

