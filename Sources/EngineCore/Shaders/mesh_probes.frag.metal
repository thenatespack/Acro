// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 426dae7ec8389374
// glsl-fnv1a64: dc6b24bfa5314702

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

constant float3 _22653 = {};
constant float2 _22691 = {};
constant float4 _22706 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5245 [[color(0)]];
    float2 m_5253 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4322 [[user(locn5)]];
    float4 m_5254 [[user(locn6)]];
    float4 m_5255 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4388 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5098 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22622;
    float3 _22640;
    float3 _22660;
    float2 _22679;
    float4 _22698;
    float2 _22723;
    float4 _22743;
    float2 _22770;
    float4 _22792;
    if (_3987)
    {
        float3 _5355 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5361 = fast::max(abs(_5355) - float3(0.5), float3(0.0));
        float3 _5364 = _5361 * _5361;
        float3 _5376 = _5364 / float3(fast::max((_5364.x + _5364.y) + _5364.z, 9.9999999392252902907785028219223e-09));
        float3 _5379 = in.m_3014 * _2910._m7.x;
        float3 _5381 = dfdx(in.m_3014);
        float3 _5383 = _5381 * _2910._m7.x;
        float3 _5385 = dfdy(in.m_3014);
        float3 _5387 = _5385 * _2910._m7.x;
        bool _5446 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22610;
        if (_5446)
        {
            _22610 = _5379.yz;
        }
        else
        {
            _22610 = float2(_5379.z, -_5379.y);
        }
        float2 _5395 = _22610 + _2910._m7.zw;
        bool _5463 = _2910._m7.y > 1.5;
        float2 _22611;
        if (_5463)
        {
            _22611 = _5379.zx;
        }
        else
        {
            _22611 = _5379.xz;
        }
        float2 _5400 = _22611 + _2910._m7.zw;
        float2 _22612;
        if (_5446)
        {
            _22612 = _5379.yx;
        }
        else
        {
            _22612 = float2(_5379.x, -_5379.y);
        }
        float2 _5405 = _22612 + _2910._m7.zw;
        float2 _22613;
        if (_5446)
        {
            _22613 = _5383.yz;
        }
        else
        {
            _22613 = float2(_5383.z, -_5383.y);
        }
        float2 _22614;
        if (_5446)
        {
            _22614 = _5387.yz;
        }
        else
        {
            _22614 = float2(_5387.z, -_5387.y);
        }
        float4 _5416 = float4(_22613, _22614);
        float2 _22615;
        if (_5463)
        {
            _22615 = _5383.zx;
        }
        else
        {
            _22615 = _5383.xz;
        }
        float2 _22616;
        if (_5463)
        {
            _22616 = _5387.zx;
        }
        else
        {
            _22616 = _5387.xz;
        }
        float4 _5427 = float4(_22615, _22616);
        float2 _22617;
        if (_5446)
        {
            _22617 = _5383.yx;
        }
        else
        {
            _22617 = float2(_5383.x, -_5383.y);
        }
        float2 _22618;
        if (_5446)
        {
            _22618 = _5387.yx;
        }
        else
        {
            _22618 = float2(_5387.x, -_5387.y);
        }
        float4 _5438 = float4(_22617, _22618);
        float _5602 = _5376.x;
        float4 _22619;
        if (_5602 > 0.0)
        {
            _22619 = _3993.sample(_2567, _5395, gradient2d(_5416.xy, _5416.zw)) * _5602;
        }
        else
        {
            _22619 = float4(0.0);
        }
        float _5621 = _5376.y;
        float4 _22620;
        if (_5621 > 0.0)
        {
            _22620 = _22619 + (_3993.sample(_2567, _5400, gradient2d(_5427.xy, _5427.zw)) * _5621);
        }
        else
        {
            _22620 = _22619;
        }
        float _5640 = _5376.z;
        float4 _22621;
        if (_5640 > 0.0)
        {
            _22621 = _22620 + (_3993.sample(_2567, _5405, gradient2d(_5438.xy, _5438.zw)) * _5640);
        }
        else
        {
            _22621 = _22620;
        }
        _22792 = _5438;
        _22770 = _5405;
        _22743 = _5427;
        _22723 = _5400;
        _22698 = _5416;
        _22679 = _5395;
        _22660 = _5376;
        _22640 = _5355;
        _22622 = _22621;
    }
    else
    {
        _22792 = _22706;
        _22770 = _22691;
        _22743 = _22706;
        _22723 = _22691;
        _22698 = _22706;
        _22679 = _22691;
        _22660 = _22653;
        _22640 = _22653;
        _22622 = _3993.sample(_2567, _3983);
    }
    float3 _4011 = (in.m_4002.xyz * _2910._m0.xyz) * _22622.xyz;
    float3 _22625;
    if (_2910._m1.x > 0.5)
    {
        float2 _4032 = floor(in.m_3602.xz * float2(0.5));
        _22625 = _4011 * ((mod(abs(_4032.x + _4032.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22625 = _4011;
    }
    float3 _22907;
    float _23362;
    float2 _23421;
    if (_2910._m3.w > 0.5)
    {
        float3 _5717;
        float2 _5724;
        float _22623;
        do
        {
            float3 _5688 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5691 = floor(_5688 * float3(1.52587890625e-05));
            float3 _5696 = _5688 - (_5691 * 65536.0);
            float3 _5699 = floor(_5696 * float3(0.00390625));
            float3 _5707 = _5696 - (_5699 * 256.0);
            _5717 = (float3(_5707.x, _5699.x, _5691.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5724 = float2(_5707.y, _5699.y) * float2(0.0039215688593685626983642578125);
            float _5727 = _5691.y - 128.0;
            float _5733 = floor(_5727 * 0.03125) * 0.3333333432674407958984375;
            float3 _5739 = fast::normalize(in.m_2980);
            float _5743 = dot(_5739, in.m_2986.xyz);
            float _5755 = (_5743 / fast::max(length(in.m_2986.xyz - (_5739 * _5743)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5755) < (-2.0))
            {
                _22623 = 0.0;
                break;
            }
            float3 _5763 = in.m_3014 * (4.0 * exp2(mod(_5727, 32.0) * 0.3333333432674407958984375));
            float3 _5807 = floor(_5763);
            float3 _5810 = _5763 - _5807;
            float3 _5818 = (_5810 * _5810) * (float3(3.0) - (_5810 * 2.0));
            uint3 _5885 = uint3(int3(_5807));
            uint _5898 = (((_5885.x * 1597334677u) ^ (_5885.y * 3812015801u)) ^ (_5885.z * 2798796415u)) * 1597334677u;
            uint3 _5913 = uint3(int3(_5807 + float3(1.0, 0.0, 0.0)));
            uint _5926 = (((_5913.x * 1597334677u) ^ (_5913.y * 3812015801u)) ^ (_5913.z * 2798796415u)) * 1597334677u;
            float _5827 = _5818.x;
            uint3 _5941 = uint3(int3(_5807 + float3(0.0, 1.0, 0.0)));
            uint _5954 = (((_5941.x * 1597334677u) ^ (_5941.y * 3812015801u)) ^ (_5941.z * 2798796415u)) * 1597334677u;
            uint3 _5969 = uint3(int3(_5807 + float3(1.0, 1.0, 0.0)));
            uint _5982 = (((_5969.x * 1597334677u) ^ (_5969.y * 3812015801u)) ^ (_5969.z * 2798796415u)) * 1597334677u;
            float _5843 = _5818.y;
            uint3 _5997 = uint3(int3(_5807 + float3(0.0, 0.0, 1.0)));
            uint _6010 = (((_5997.x * 1597334677u) ^ (_5997.y * 3812015801u)) ^ (_5997.z * 2798796415u)) * 1597334677u;
            uint3 _6025 = uint3(int3(_5807 + float3(1.0, 0.0, 1.0)));
            uint _6038 = (((_6025.x * 1597334677u) ^ (_6025.y * 3812015801u)) ^ (_6025.z * 2798796415u)) * 1597334677u;
            uint3 _6053 = uint3(int3(_5807 + float3(0.0, 1.0, 1.0)));
            uint _6066 = (((_6053.x * 1597334677u) ^ (_6053.y * 3812015801u)) ^ (_6053.z * 2798796415u)) * 1597334677u;
            uint3 _6081 = uint3(int3(_5807 + float3(1.0)));
            uint _6094 = (((_6081.x * 1597334677u) ^ (_6081.y * 3812015801u)) ^ (_6081.z * 2798796415u)) * 1597334677u;
            float3 _5769 = (_5763 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6120 = floor(_5769);
            float3 _6123 = _5769 - _6120;
            float3 _6131 = (_6123 * _6123) * (float3(3.0) - (_6123 * 2.0));
            uint3 _6198 = uint3(int3(_6120));
            uint _6211 = (((_6198.x * 1597334677u) ^ (_6198.y * 3812015801u)) ^ (_6198.z * 2798796415u)) * 1597334677u;
            uint3 _6226 = uint3(int3(_6120 + float3(1.0, 0.0, 0.0)));
            uint _6239 = (((_6226.x * 1597334677u) ^ (_6226.y * 3812015801u)) ^ (_6226.z * 2798796415u)) * 1597334677u;
            float _6140 = _6131.x;
            uint3 _6254 = uint3(int3(_6120 + float3(0.0, 1.0, 0.0)));
            uint _6267 = (((_6254.x * 1597334677u) ^ (_6254.y * 3812015801u)) ^ (_6254.z * 2798796415u)) * 1597334677u;
            uint3 _6282 = uint3(int3(_6120 + float3(1.0, 1.0, 0.0)));
            uint _6295 = (((_6282.x * 1597334677u) ^ (_6282.y * 3812015801u)) ^ (_6282.z * 2798796415u)) * 1597334677u;
            float _6156 = _6131.y;
            uint3 _6310 = uint3(int3(_6120 + float3(0.0, 0.0, 1.0)));
            uint _6323 = (((_6310.x * 1597334677u) ^ (_6310.y * 3812015801u)) ^ (_6310.z * 2798796415u)) * 1597334677u;
            uint3 _6338 = uint3(int3(_6120 + float3(1.0, 0.0, 1.0)));
            uint _6351 = (((_6338.x * 1597334677u) ^ (_6338.y * 3812015801u)) ^ (_6338.z * 2798796415u)) * 1597334677u;
            uint3 _6366 = uint3(int3(_6120 + float3(0.0, 1.0, 1.0)));
            uint _6379 = (((_6366.x * 1597334677u) ^ (_6366.y * 3812015801u)) ^ (_6366.z * 2798796415u)) * 1597334677u;
            uint3 _6394 = uint3(int3(_6120 + float3(1.0)));
            uint _6407 = (((_6394.x * 1597334677u) ^ (_6394.y * 3812015801u)) ^ (_6394.z * 2798796415u)) * 1597334677u;
            float _5774 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5733);
            float _5778 = ((mix(mix(mix(float((_5898 ^ (_5898 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5926 ^ (_5926 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5827), mix(float((_5954 ^ (_5954 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5982 ^ (_5982 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5827), _5843), mix(mix(float((_6010 ^ (_6010 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6038 ^ (_6038 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5827), mix(float((_6066 ^ (_6066 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6094 ^ (_6094 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5827), _5843), _5818.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6211 ^ (_6211 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6239 ^ (_6239 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6140), mix(float((_6267 ^ (_6267 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6295 ^ (_6295 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6140), _6156), mix(mix(float((_6323 ^ (_6323 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6351 ^ (_6351 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6140), mix(float((_6379 ^ (_6379 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6407 ^ (_6407 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6140), _6156), _6131.z) * 0.3499999940395355224609375)) - 0.5;
            _22623 = smoothstep(-_5774, _5774, (_5755 + (-24.450000762939453125)) + (_5778 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5733)));
            break;
        } while(false);
        _23421 = _5724;
        _23362 = _22623;
        _22907 = mix(_22625, (in.m_4002.xyz * _5717) * mix(float3(1.0), _22622.xyz * 2.0, float3(0.5)), float3(_22623));
    }
    else
    {
        _23421 = float2(0.0);
        _23362 = 0.0;
        _22907 = _22625;
    }
    float3 _4074 = fast::normalize(in.m_2980);
    bool _4078 = _2910._m6.w < (-0.5);
    float3 _22629;
    float3 _22637;
    float4 _23260;
    if (_4078)
    {
        float4 _4088 = _3916.sample(_2567, in.m_3969);
        float3 _4098 = in.m_2986.xyz - (_4074 * dot(_4074, in.m_2986.xyz));
        float3 _22628;
        if (dot(_4098, _4098) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4106 = fast::normalize(_4098);
            _22628 = fast::normalize(((_4106 * ((_4088.x * 2.0) - 1.0)) + ((cross(_4074, _4106) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * ((_4088.y * 2.0) - 1.0))) + (_4074 * ((_4088.z * 2.0) - 1.0)));
        }
        else
        {
            _22628 = _4074;
        }
        float3 _22655;
        if (_3987)
        {
            _22655 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * _22628);
        }
        else
        {
            _22655 = _22640;
        }
        _23260 = _4088;
        _22637 = _22655;
        _22629 = _22628;
    }
    else
    {
        _23260 = float4(0.5, 0.5, 1.0, 1.0);
        _22637 = _22640;
        _22629 = _4074;
    }
    bool _4162 = _2910._m6.y > 0.5;
    float3 _22815;
    if (_4162 && _3987)
    {
        bool _6454 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6457 = sign(_22637 + float3(9.9999999747524270787835121154785e-07));
        float3 _22761;
        if (_22660.x > 0.0)
        {
            bool3 _6463 = bool3(_6454);
            float3 _6464 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6463);
            float3 _6467 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6463);
            float3 _6472 = float3(_6457.x, 0.0, 0.0);
            float4 _6585 = _3378.sample(_2567, _22679, gradient2d(_22698.xy, _22698.zw));
            float3 _22711;
            if (_2910._m6.z > 0.5)
            {
                float2 _22710;
                if (_2910._m6.z > 1.5)
                {
                    _22710 = _6585.xw;
                }
                else
                {
                    _22710 = _6585.xy;
                }
                float2 _6647 = (_22710 * 2.0) - float2(1.0);
                _22711 = float3(_6647, sqrt(fast::clamp(1.0 - dot(_6647, _6647), 0.0, 1.0)));
            }
            else
            {
                _22711 = (_6585.xyz * 2.0) - float3(1.0);
            }
            float2 _6669 = _22711.xy * _2910._m4.z;
            float3 _21197 = _22711;
            _21197.x = _6669.x;
            _21197.y = _6669.y;
            float3 _6597 = float3(dot(_22637, _6464), dot(_22637, _6467), dot(_22637, _6472)) + float3(0.0, 0.0, 1.0);
            float3 _6599 = _21197 * float3(-1.0, -1.0, 1.0);
            float3 _6610 = ((_6597 * dot(_6597, _6599)) / float3(_6597.z)) - _6599;
            _22761 = (((_6464 * _6610.x) + (_6467 * _6610.y)) + (_6472 * _6610.z)) * _22660.x;
        }
        else
        {
            _22761 = float3(0.0);
        }
        float3 _22810;
        if (_22660.y > 0.0)
        {
            bool3 _6488 = bool3(_2910._m7.y > 1.5);
            float3 _6489 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6488);
            float3 _6493 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6488);
            float3 _6498 = float3(0.0, _6457.y, 0.0);
            float4 _6690 = _3378.sample(_2567, _22723, gradient2d(_22743.xy, _22743.zw));
            float3 _22755;
            if (_2910._m6.z > 0.5)
            {
                float2 _22754;
                if (_2910._m6.z > 1.5)
                {
                    _22754 = _6690.xw;
                }
                else
                {
                    _22754 = _6690.xy;
                }
                float2 _6752 = (_22754 * 2.0) - float2(1.0);
                _22755 = float3(_6752, sqrt(fast::clamp(1.0 - dot(_6752, _6752), 0.0, 1.0)));
            }
            else
            {
                _22755 = (_6690.xyz * 2.0) - float3(1.0);
            }
            float2 _6774 = _22755.xy * _2910._m4.z;
            float3 _21208 = _22755;
            _21208.x = _6774.x;
            _21208.y = _6774.y;
            float3 _6702 = float3(dot(_22637, _6489), dot(_22637, _6493), dot(_22637, _6498)) + float3(0.0, 0.0, 1.0);
            float3 _6704 = _21208 * float3(-1.0, -1.0, 1.0);
            float3 _6715 = ((_6702 * dot(_6702, _6704)) / float3(_6702.z)) - _6704;
            _22810 = _22761 + ((((_6489 * _6715.x) + (_6493 * _6715.y)) + (_6498 * _6715.z)) * _22660.y);
        }
        else
        {
            _22810 = _22761;
        }
        float3 _22811;
        if (_22660.z > 0.0)
        {
            bool3 _6513 = bool3(_6454);
            float3 _6514 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6513);
            float3 _6517 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6513);
            float3 _6522 = float3(0.0, 0.0, _6457.z);
            float4 _6795 = _3378.sample(_2567, _22770, gradient2d(_22792.xy, _22792.zw));
            float3 _22804;
            if (_2910._m6.z > 0.5)
            {
                float2 _22803;
                if (_2910._m6.z > 1.5)
                {
                    _22803 = _6795.xw;
                }
                else
                {
                    _22803 = _6795.xy;
                }
                float2 _6857 = (_22803 * 2.0) - float2(1.0);
                _22804 = float3(_6857, sqrt(fast::clamp(1.0 - dot(_6857, _6857), 0.0, 1.0)));
            }
            else
            {
                _22804 = (_6795.xyz * 2.0) - float3(1.0);
            }
            float2 _6879 = _22804.xy * _2910._m4.z;
            float3 _21219 = _22804;
            _21219.x = _6879.x;
            _21219.y = _6879.y;
            float3 _6807 = float3(dot(_22637, _6514), dot(_22637, _6517), dot(_22637, _6522)) + float3(0.0, 0.0, 1.0);
            float3 _6809 = _21219 * float3(-1.0, -1.0, 1.0);
            float3 _6820 = ((_6807 * dot(_6807, _6809)) / float3(_6807.z)) - _6809;
            _22811 = _22810 + ((((_6514 * _6820.x) + (_6517 * _6820.y)) + (_6522 * _6820.z)) * _22660.z);
        }
        else
        {
            _22811 = _22810;
        }
        float3 _6543 = cross(in.m_3122, in.m_3124);
        _22815 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6543) * _22811) * ((dot(_6543, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22816;
        if (_4162)
        {
            float3 _4183 = in.m_2986.xyz - (_22629 * dot(_22629, in.m_2986.xyz));
            float3 _22817;
            if (dot(_4183, _4183) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4191 = fast::normalize(_4183);
                float4 _4206 = _3378.sample(_2567, _3983);
                float3 _22632;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22631;
                    if (_2910._m6.z > 1.5)
                    {
                        _22631 = _4206.xw;
                    }
                    else
                    {
                        _22631 = _4206.xy;
                    }
                    float2 _4227 = (_22631 * 2.0) - float2(1.0);
                    _22632 = float3(_4227, sqrt(fast::clamp(1.0 - dot(_4227, _4227), 0.0, 1.0)));
                }
                else
                {
                    _22632 = (_4206.xyz * 2.0) - float3(1.0);
                }
                float2 _4249 = _22632.xy * _2910._m4.z;
                _22817 = fast::normalize(((_4191 * _4249.x) + ((cross(_22629, _4191) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4249.y)) + (_22629 * _22632.z));
            }
            else
            {
                _22817 = _22629;
            }
            _22816 = _22817;
        }
        else
        {
            _22816 = _22629;
        }
        _22815 = _22816;
    }
    bool _4272 = _2910._m5.w > 0.5;
    float _22812;
    if (_4272)
    {
        _22812 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22812 = 0.0;
    }
    bool _4290;
    if (_4272)
    {
        _4290 = !gl_FrontFacing;
    }
    else
    {
        _4290 = _4272;
    }
    float3 _23492;
    if (_4290 && (_22812 <= 0.0))
    {
        _23492 = -_22815;
    }
    else
    {
        _23492 = _22815;
    }
    float3 _4302 = fast::normalize(_317._m4.xyz);
    float3 _4308 = _317._m6.xyz - in.m_3602;
    float3 _4309 = fast::normalize(_4308);
    float3 _4314 = fast::normalize(_4302 + _4309);
    float3 _4320 = _4074 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4325 = in.m_4322.x > 0.5;
    float3 _23473;
    float _23539;
    if ((_317._m5.w > 0.5) && _4325)
    {
        float _22873;
        float3 _22874;
        do
        {
            int _6905 = int(_317._m21.x);
            float _6913 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22818;
            _22818 = 0;
            for (;;)
            {
                bool _6919 = _22818 < (_6905 - 1);
                bool _6927;
                if (_6919)
                {
                    _6927 = _6913 > _317._m16[_22818];
                }
                else
                {
                    _6927 = _6919;
                }
                if (_6927)
                {
                    _22818++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6913 > _317._m16[_22818])
            {
                _22874 = float3(1.0);
                _22873 = 1.0;
                break;
            }
            float _22831;
            do
            {
                float4 _7029 = _317._m14[_22818] * float4(in.m_3602 + (_4320 * _317._m18[_22818]), 1.0);
                float _7032 = _7029.x;
                bool _7033 = _7032 < 0.0;
                bool _7040;
                if (!_7033)
                {
                    _7040 = _7032 > 1.0;
                }
                else
                {
                    _7040 = _7033;
                }
                bool _7047;
                if (!_7040)
                {
                    _7047 = _7029.y < 0.0;
                }
                else
                {
                    _7047 = _7040;
                }
                bool _7054;
                if (!_7047)
                {
                    _7054 = _7029.y > 1.0;
                }
                else
                {
                    _7054 = _7047;
                }
                if (_7054)
                {
                    _22831 = 1.0;
                    break;
                }
                float2 _7067 = float2(float(_22818 & 1), float(_22818 >> 1)) * _317._m23.xy;
                float _7074 = fast::min(_7029.z, 1.0) - _317._m19[_22818];
                float2 _7093 = _317._m22.xy * 0.5;
                float2 _7098 = _7067 + (_7029.xy * _317._m23.xy);
                float4 _7111 = float4(_7067 + _7093, (_7067 + _317._m23.xy) - _7093);
                float _22830;
                do
                {
                    int _7137 = int(_317._m22.z);
                    if (_7137 <= 0)
                    {
                        _22830 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7098, _7111.xy, _7111.zw), _7074).xy, _7074);
                        break;
                    }
                    float2 _7160 = (_7098 / _317._m22.xy) + float2(0.5);
                    float2 _7161 = floor(_7160);
                    float2 _7166 = _7160 - _7161;
                    float2 _7169 = _7161 - float2(0.5);
                    bool _7173 = _7137 == 1;
                    spvUnsafeArray<float2, 3> _7121;
                    spvUnsafeArray<float2, 3> _7122;
                    if (_7173)
                    {
                        float2 _7176 = _7166 * 2.0;
                        _7121[0] = float2(3.0) - _7176;
                        _7121[1] = float2(1.0) + _7176;
                        _7122[0] = ((float2(2.0) - _7166) / _7121[0]) - float2(1.0);
                        _7122[1] = (_7166 / _7121[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7203 = _7166 * 3.0;
                        _7121[0] = float2(4.0) - _7203;
                        _7121[1] = float2(7.0);
                        _7121[2] = float2(1.0) + _7203;
                        _7122[0] = ((float2(3.0) - (_7166 * 2.0)) / _7121[0]) - float2(2.0);
                        _7122[1] = (float2(3.0) + _7166) / _7121[1];
                        _7122[2] = (_7166 / _7121[2]) + float2(2.0);
                    }
                    int _24594 = _7173 ? 2 : 3;
                    int _22820;
                    float _22823;
                    _22823 = 0.0;
                    _22820 = 0;
                    float _22829;
                    for (; _22820 < _24594; _22823 = _22829, _22820++)
                    {
                        _22829 = _22823;
                        for (int _22826 = 0; _22826 < _24594; )
                        {
                            _22829 += ((_7121[_22826].x * _7121[_22820].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7169 + float2(_7122[_22826].x, _7122[_22820].y)), _7111.xy, _7111.zw), _7074).xy, _7074));
                            _22826++;
                            continue;
                        }
                    }
                    _22830 = _22823 * (_7173 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22831 = _22830;
                break;
            } while(false);
            float3 _22868;
            float _22871;
            if (_6913 > _317._m17[_22818])
            {
                float _6967 = (_6913 - _317._m17[_22818]) / (_317._m16[_22818] - _317._m17[_22818]);
                int _6969 = _22818 + 1;
                float3 _22869;
                float _22872;
                if (_6969 < _6905)
                {
                    float _22851;
                    do
                    {
                        float4 _7316 = _317._m14[_6969] * float4(in.m_3602 + (_4320 * _317._m18[_6969]), 1.0);
                        float _7319 = _7316.x;
                        bool _7320 = _7319 < 0.0;
                        bool _7327;
                        if (!_7320)
                        {
                            _7327 = _7319 > 1.0;
                        }
                        else
                        {
                            _7327 = _7320;
                        }
                        bool _7334;
                        if (!_7327)
                        {
                            _7334 = _7316.y < 0.0;
                        }
                        else
                        {
                            _7334 = _7327;
                        }
                        bool _7341;
                        if (!_7334)
                        {
                            _7341 = _7316.y > 1.0;
                        }
                        else
                        {
                            _7341 = _7334;
                        }
                        if (_7341)
                        {
                            _22851 = 1.0;
                            break;
                        }
                        float2 _7354 = float2(float(_6969 & 1), float(_6969 >> 1)) * _317._m23.xy;
                        float _7361 = fast::min(_7316.z, 1.0) - _317._m19[_6969];
                        float2 _7380 = _317._m22.xy * 0.5;
                        float2 _7385 = _7354 + (_7316.xy * _317._m23.xy);
                        float4 _7398 = float4(_7354 + _7380, (_7354 + _317._m23.xy) - _7380);
                        float _22850;
                        do
                        {
                            int _7424 = int(_317._m22.z);
                            if (_7424 <= 0)
                            {
                                _22850 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7385, _7398.xy, _7398.zw), _7361).xy, _7361);
                                break;
                            }
                            float2 _7447 = (_7385 / _317._m22.xy) + float2(0.5);
                            float2 _7448 = floor(_7447);
                            float2 _7453 = _7447 - _7448;
                            float2 _7456 = _7448 - float2(0.5);
                            bool _7460 = _7424 == 1;
                            spvUnsafeArray<float2, 3> _7408;
                            spvUnsafeArray<float2, 3> _7409;
                            if (_7460)
                            {
                                float2 _7463 = _7453 * 2.0;
                                _7408[0] = float2(3.0) - _7463;
                                _7408[1] = float2(1.0) + _7463;
                                _7409[0] = ((float2(2.0) - _7453) / _7408[0]) - float2(1.0);
                                _7409[1] = (_7453 / _7408[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7490 = _7453 * 3.0;
                                _7408[0] = float2(4.0) - _7490;
                                _7408[1] = float2(7.0);
                                _7408[2] = float2(1.0) + _7490;
                                _7409[0] = ((float2(3.0) - (_7453 * 2.0)) / _7408[0]) - float2(2.0);
                                _7409[1] = (float2(3.0) + _7453) / _7408[1];
                                _7409[2] = (_7453 / _7408[2]) + float2(2.0);
                            }
                            int _24596 = _7460 ? 2 : 3;
                            int _22840;
                            float _22843;
                            _22843 = 0.0;
                            _22840 = 0;
                            float _22849;
                            for (; _22840 < _24596; _22843 = _22849, _22840++)
                            {
                                _22849 = _22843;
                                for (int _22846 = 0; _22846 < _24596; )
                                {
                                    _22849 += ((_7408[_22846].x * _7408[_22840].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7456 + float2(_7409[_22846].x, _7409[_22840].y)), _7398.xy, _7398.zw), _7361).xy, _7361));
                                    _22846++;
                                    continue;
                                }
                            }
                            _22850 = _22843 * (_7460 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22851 = _22850;
                        break;
                    } while(false);
                    _22872 = mix(_22831, _22851, _6967);
                    _22869 = mix(_691[_22818], _691[_6969], float3(_6967));
                }
                else
                {
                    _22872 = mix(_22831, 1.0, _6967);
                    _22869 = _691[_22818];
                }
                _22871 = _22872;
                _22868 = _22869;
            }
            else
            {
                _22871 = _22831;
                _22868 = _691[_22818];
            }
            _22874 = select(float3(1.0), _22868, bool3(_317._m22.w > 0.5));
            _22873 = _22871;
            break;
        } while(false);
        _23539 = _22873;
        _23473 = _22907 * _22874;
    }
    else
    {
        _23539 = 1.0;
        _23473 = _22907;
    }
    float3 _4351 = _317._m5.xyz * _317._m4.w;
    bool _4355 = _2910._m6.w > 0.5;
    float _23207;
    if (_4355)
    {
        _23207 = 1.0;
    }
    else
    {
        float4 _23206;
        if (_3987)
        {
            float4 _23130;
            if (_22660.x > 0.0)
            {
                _23130 = _3916.sample(_2567, _22679, gradient2d(_22698.xy, _22698.zw)) * _22660.x;
            }
            else
            {
                _23130 = float4(0.0);
            }
            float4 _23204;
            if (_22660.y > 0.0)
            {
                _23204 = _23130 + (_3916.sample(_2567, _22723, gradient2d(_22743.xy, _22743.zw)) * _22660.y);
            }
            else
            {
                _23204 = _23130;
            }
            float4 _23205;
            if (_22660.z > 0.0)
            {
                _23205 = _23204 + (_3916.sample(_2567, _22770, gradient2d(_22792.xy, _22792.zw)) * _22660.z);
            }
            else
            {
                _23205 = _23204;
            }
            _23206 = _23205;
        }
        else
        {
            _23206 = _3916.sample(_2567, _3983);
        }
        _23207 = 1.0 + (_2910._m4.w * (_23206.x - 1.0));
    }
    float _23299;
    if (_4078)
    {
        float4 _23246;
        if (_3987)
        {
            float4 _23232;
            if (_22660.x > 0.0)
            {
                _23232 = _4388.sample(_2567, _22679, gradient2d(_22698.xy, _22698.zw)) * _22660.x;
            }
            else
            {
                _23232 = float4(0.0);
            }
            float4 _23244;
            if (_22660.y > 0.0)
            {
                _23244 = _23232 + (_4388.sample(_2567, _22723, gradient2d(_22743.xy, _22743.zw)) * _22660.y);
            }
            else
            {
                _23244 = _23232;
            }
            float4 _23245;
            if (_22660.z > 0.0)
            {
                _23245 = _23244 + (_4388.sample(_2567, _22770, gradient2d(_22792.xy, _22792.zw)) * _22660.z);
            }
            else
            {
                _23245 = _23244;
            }
            _23246 = _23245;
        }
        else
        {
            _23246 = _4388.sample(_2567, _3983);
        }
        _23299 = (1.0 + (_2910._m4.w * (_23246.x - 1.0))) * _23260.w;
    }
    else
    {
        _23299 = _23207;
    }
    float _4407 = abs(in.m_2986.w);
    float _23641;
    if (_4407 > 0.0)
    {
        _23641 = _23299 * fast::min(_4407, 1.0);
    }
    else
    {
        _23641 = _23299;
    }
    float3 _24194;
    if (!_4272)
    {
        float _4423 = dot(_23492, _4302);
        bool _4448 = _317._m29.x > 0.5;
        float3 _24169;
        if (_4448)
        {
            float _7763 = (_317._m29.z * _23492.x) - (_317._m29.w * _23492.z);
            float _7776 = (_317._m29.w * _23492.x) + (_317._m29.z * _23492.z);
            float _7794 = 1.09254801273345947265625 * _7763;
            spvUnsafeArray<float, 9> _21097 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23492.y, 0.48860299587249755859375 * _7776, 0.48860299587249755859375 * _7763, _7794 * _23492.y, (1.09254801273345947265625 * _23492.y) * _7776, 0.3153919875621795654296875 * (((3.0 * _7776) * _7776) - 1.0), _7794 * _7776, 0.546274006366729736328125 * ((_7763 * _7763) - (_23492.y * _23492.y)) });
            spvUnsafeArray<float, 9> _7708 = _21097;
            float3 _24168;
            _24168 = float3(0.0);
            for (int _24167 = 0; _24167 < 9; )
            {
                _24168 += (_2565.read(uint2((int2(496, 256) + int2(_24167, 0))), 0).xyz * _7708[_24167]);
                _24167++;
                continue;
            }
            _24169 = fast::max(_24168, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24169 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23492.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4473 = (_23473 * ((_24169 * _23641) + ((_4351 * fast::max(_4423, 0.0)) * _23539))) + ((_4351 * ((powr(fast::max(dot(_23492, _4314), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4423))) * _23539);
        float3 _24196;
        if (_317._m34.y > 0.5)
        {
            float3 _24180;
            if (_4448)
            {
                float _7909 = (_317._m29.z * _23492.x) - (_317._m29.w * _23492.z);
                float _7922 = (_317._m29.w * _23492.x) + (_317._m29.z * _23492.z);
                float _7940 = 1.09254801273345947265625 * _7909;
                spvUnsafeArray<float, 9> _21078 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23492.y, 0.48860299587249755859375 * _7922, 0.48860299587249755859375 * _7909, _7940 * _23492.y, (1.09254801273345947265625 * _23492.y) * _7922, 0.3153919875621795654296875 * (((3.0 * _7922) * _7922) - 1.0), _7940 * _7922, 0.546274006366729736328125 * ((_7909 * _7909) - (_23492.y * _23492.y)) });
                spvUnsafeArray<float, 9> _7854 = _21078;
                float3 _24179;
                _24179 = float3(0.0);
                for (int _24178 = 0; _24178 < 9; )
                {
                    _24179 += (_2565.read(uint2((int2(496, 256) + int2(_24178, 0))), 0).xyz * _7854[_24178]);
                    _24178++;
                    continue;
                }
                _24180 = fast::max(_24179, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _24180 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23492.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _8117 = int(_317._m34.y);
            int _8120 = int(_317._m34.x);
            float3 _24186;
            _24186 = _24180;
            float3 _24484;
            for (int _24185 = 0; _24185 < _8117; _24186 = _24484, _24185++)
            {
                int _8132 = 8 * (_8120 + _24185);
                float4 _8341 = as_type<float4>(_1315._m0[_8132 + 3]);
                float4 _8385 = as_type<float4>(_1315._m0[_8132]);
                float4 _8391 = as_type<float4>(_1315._m0[_8132 + 1]);
                float4 _8397 = as_type<float4>(_1315._m0[_8132 + 2]);
                float3 _8359 = _8385.xyz;
                float _8363 = _8385.w;
                float3 _8366 = _8391.xyz;
                float _8370 = _8391.w;
                float3 _8373 = _8397.xyz;
                float _8377 = _8397.w;
                float3 _8379 = float3(dot(_8359, in.m_3602) + _8363, dot(_8366, in.m_3602) + _8370, dot(_8373, in.m_3602) + _8377);
                float3 _8141 = _8341.xyz;
                float _8143 = _8341.w;
                float _24447;
                do
                {
                    float3 _8409 = _8141 - abs(_8379);
                    float _8417 = fast::min(_8409.x, fast::min(_8409.y, _8409.z));
                    if (_8417 <= 0.0)
                    {
                        _24447 = 0.0;
                        break;
                    }
                    if (_8143 <= 0.0)
                    {
                        _24447 = 1.0;
                        break;
                    }
                    float _8429 = fast::min(_8417 / _8143, 1.0);
                    _24447 = (_8429 * _8429) * (3.0 - (2.0 * _8429));
                    break;
                } while(false);
                if (_24447 <= 0.0)
                {
                    _24484 = _24186;
                    continue;
                }
                float3 _8152 = as_type<float4>(_1315._m0[_8132 + 4]).xyz;
                float4 _8450 = as_type<float4>(_1315._m0[_8132 + 5]);
                int _8456 = int(((device uint*)&_1315._m0[_8132 + 6])[0u]);
                float _8466 = dot(_8359, _23492);
                float _8472 = dot(_8366, _23492);
                float _8478 = dot(_8373, _23492);
                float3 _8479 = float3(_8466, _8472, _8478);
                float3 _8172 = (in.m_3602 + (_23492 * _8450.x)) + (_4309 * _8450.y);
                float3 _8191 = fast::clamp((((float3(dot(_8359, _8172) + _8363, dot(_8366, _8172) + _8370, dot(_8373, _8172) + _8377) + _8141) / fast::max(_8141 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8152) - float3(0.5), float3(0.0), _8152 - float3(1.0));
                int3 _8193 = int3(_8152);
                int3 _8200 = min(int3(_8191), max((_8193 - int3(2)), int3(0)));
                float3 _8204 = _8191 - float3(_8200);
                float _8559 = 0.48860299587249755859375 * _8472;
                float _8562 = 0.48860299587249755859375 * _8478;
                float _8565 = 0.48860299587249755859375 * _8466;
                float _8570 = 1.09254801273345947265625 * _8466;
                float _8573 = _8570 * _8472;
                float _8579 = (1.09254801273345947265625 * _8472) * _8478;
                float _8587 = 0.3153919875621795654296875 * (((3.0 * _8478) * _8478) - 1.0);
                float _8593 = _8570 * _8478;
                float _8607 = 0.546274006366729736328125 * ((_8466 * _8466) - (_8472 * _8472));
                int3 _8626 = _8193 - int3(1);
                int3 _8627 = min(_8200, _8626);
                int _8632 = _8193.x;
                int _8636 = _8193.y;
                int _8644 = _8456 + ((_8627.x + (_8632 * (_8627.y + (_8636 * _8627.z)))) * 4);
                float3 _8647 = float3(1.0) - _8204;
                float3 _8665 = (((((float3(_8627) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _8675 = dot(_8665 * rsqrt(fast::max(dot(_8665, _8665), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                float _8678 = _8647.x;
                float _8680 = _8647.y;
                float _8681 = _8678 * _8680;
                float _8683 = _8647.z;
                int _8707 = _8644 + 3;
                float _8693 = ((_8681 * _8683) * ((0.25 * (_8675 * _8675)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8707])[1u])).y > 0.5);
                int _8737 = _8644 + 1;
                int _8741 = _8644 + 2;
                float2 _8753 = float2(as_type<half2>(_1315._m0[_8644].y));
                float2 _8762 = float2(as_type<half2>(_1315._m0[_8737].x));
                float2 _8771 = float2(as_type<half2>(_1315._m0[_8737].w));
                float2 _8780 = float2(as_type<half2>(_1315._m0[_8741].z));
                float3 _8868 = (((((((float3(float2(as_type<half2>(_1315._m0[_8644].x)), _8753.x) * 0.2820949852466583251953125) + (float3(_8753.y, float2(as_type<half2>(_1315._m0[_8644].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_8644].w)), _8762.x) * _8562)) + (float3(_8762.y, float2(as_type<half2>(_1315._m0[_8737].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_8737].z)), _8771.x) * _8573)) + (float3(_8771.y, float2(as_type<half2>(_1315._m0[_8741].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_8741].y)), _8780.x) * _8587)) + (float3(_8780.y, float2(as_type<half2>(_1315._m0[_8741].w))) * _8593);
                int3 _8896 = min((_8200 + int3(1, 0, 0)), _8626);
                int _8913 = _8456 + ((_8896.x + (_8632 * (_8896.y + (_8636 * _8896.z)))) * 4);
                float3 _8934 = (((((float3(_8896) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _8944 = dot(_8934 * rsqrt(fast::max(dot(_8934, _8934), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                float _8950 = _8204.x * _8680;
                int _8976 = _8913 + 3;
                float _8962 = ((_8950 * _8683) * ((0.25 * (_8944 * _8944)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8976])[1u])).y > 0.5);
                int _9006 = _8913 + 1;
                int _9010 = _8913 + 2;
                float2 _9022 = float2(as_type<half2>(_1315._m0[_8913].y));
                float2 _9031 = float2(as_type<half2>(_1315._m0[_9006].x));
                float2 _9040 = float2(as_type<half2>(_1315._m0[_9006].w));
                float2 _9049 = float2(as_type<half2>(_1315._m0[_9010].z));
                float3 _9137 = (((((((float3(float2(as_type<half2>(_1315._m0[_8913].x)), _9022.x) * 0.2820949852466583251953125) + (float3(_9022.y, float2(as_type<half2>(_1315._m0[_8913].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_8913].w)), _9031.x) * _8562)) + (float3(_9031.y, float2(as_type<half2>(_1315._m0[_9006].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_9006].z)), _9040.x) * _8573)) + (float3(_9040.y, float2(as_type<half2>(_1315._m0[_9010].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_9010].y)), _9049.x) * _8587)) + (float3(_9049.y, float2(as_type<half2>(_1315._m0[_9010].w))) * _8593);
                int3 _9165 = min((_8200 + int3(0, 1, 0)), _8626);
                int _9182 = _8456 + ((_9165.x + (_8632 * (_9165.y + (_8636 * _9165.z)))) * 4);
                float3 _9203 = (((((float3(_9165) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _9213 = dot(_9203 * rsqrt(fast::max(dot(_9203, _9203), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                float _9219 = _8678 * _8204.y;
                int _9245 = _9182 + 3;
                float _9231 = ((_9219 * _8683) * ((0.25 * (_9213 * _9213)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9245])[1u])).y > 0.5);
                int _9275 = _9182 + 1;
                int _9279 = _9182 + 2;
                float2 _9291 = float2(as_type<half2>(_1315._m0[_9182].y));
                float2 _9300 = float2(as_type<half2>(_1315._m0[_9275].x));
                float2 _9309 = float2(as_type<half2>(_1315._m0[_9275].w));
                float2 _9318 = float2(as_type<half2>(_1315._m0[_9279].z));
                float3 _9406 = (((((((float3(float2(as_type<half2>(_1315._m0[_9182].x)), _9291.x) * 0.2820949852466583251953125) + (float3(_9291.y, float2(as_type<half2>(_1315._m0[_9182].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_9182].w)), _9300.x) * _8562)) + (float3(_9300.y, float2(as_type<half2>(_1315._m0[_9275].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_9275].z)), _9309.x) * _8573)) + (float3(_9309.y, float2(as_type<half2>(_1315._m0[_9279].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_9279].y)), _9318.x) * _8587)) + (float3(_9318.y, float2(as_type<half2>(_1315._m0[_9279].w))) * _8593);
                int3 _9434 = min((_8200 + int3(1, 1, 0)), _8626);
                int _9451 = _8456 + ((_9434.x + (_8632 * (_9434.y + (_8636 * _9434.z)))) * 4);
                float3 _9472 = (((((float3(_9434) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _9482 = dot(_9472 * rsqrt(fast::max(dot(_9472, _9472), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                float _9488 = _8204.x * _8204.y;
                int _9514 = _9451 + 3;
                float _9500 = ((_9488 * _8683) * ((0.25 * (_9482 * _9482)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9514])[1u])).y > 0.5);
                int _9544 = _9451 + 1;
                int _9548 = _9451 + 2;
                float2 _9560 = float2(as_type<half2>(_1315._m0[_9451].y));
                float2 _9569 = float2(as_type<half2>(_1315._m0[_9544].x));
                float2 _9578 = float2(as_type<half2>(_1315._m0[_9544].w));
                float2 _9587 = float2(as_type<half2>(_1315._m0[_9548].z));
                float3 _9675 = (((((((float3(float2(as_type<half2>(_1315._m0[_9451].x)), _9560.x) * 0.2820949852466583251953125) + (float3(_9560.y, float2(as_type<half2>(_1315._m0[_9451].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_9451].w)), _9569.x) * _8562)) + (float3(_9569.y, float2(as_type<half2>(_1315._m0[_9544].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_9544].z)), _9578.x) * _8573)) + (float3(_9578.y, float2(as_type<half2>(_1315._m0[_9548].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_9548].y)), _9587.x) * _8587)) + (float3(_9587.y, float2(as_type<half2>(_1315._m0[_9548].w))) * _8593);
                int3 _9703 = min((_8200 + int3(0, 0, 1)), _8626);
                int _9720 = _8456 + ((_9703.x + (_8632 * (_9703.y + (_8636 * _9703.z)))) * 4);
                float3 _9741 = (((((float3(_9703) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _9751 = dot(_9741 * rsqrt(fast::max(dot(_9741, _9741), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                int _9783 = _9720 + 3;
                float _9769 = ((_8681 * _8204.z) * ((0.25 * (_9751 * _9751)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9783])[1u])).y > 0.5);
                int _9813 = _9720 + 1;
                int _9817 = _9720 + 2;
                float2 _9829 = float2(as_type<half2>(_1315._m0[_9720].y));
                float2 _9838 = float2(as_type<half2>(_1315._m0[_9813].x));
                float2 _9847 = float2(as_type<half2>(_1315._m0[_9813].w));
                float2 _9856 = float2(as_type<half2>(_1315._m0[_9817].z));
                float3 _9944 = (((((((float3(float2(as_type<half2>(_1315._m0[_9720].x)), _9829.x) * 0.2820949852466583251953125) + (float3(_9829.y, float2(as_type<half2>(_1315._m0[_9720].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_9720].w)), _9838.x) * _8562)) + (float3(_9838.y, float2(as_type<half2>(_1315._m0[_9813].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_9813].z)), _9847.x) * _8573)) + (float3(_9847.y, float2(as_type<half2>(_1315._m0[_9817].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_9817].y)), _9856.x) * _8587)) + (float3(_9856.y, float2(as_type<half2>(_1315._m0[_9817].w))) * _8593);
                float4 _8271 = (((float4((_8868 + (float3(float2(as_type<half2>(_1315._m0[_8707].x)), float2(as_type<half2>(_1315._m0[_8707].y)).x) * _8607)) * _8693, _8693) + float4((_9137 + (float3(float2(as_type<half2>(_1315._m0[_8976].x)), float2(as_type<half2>(_1315._m0[_8976].y)).x) * _8607)) * _8962, _8962)) + float4((_9406 + (float3(float2(as_type<half2>(_1315._m0[_9245].x)), float2(as_type<half2>(_1315._m0[_9245].y)).x) * _8607)) * _9231, _9231)) + float4((_9675 + (float3(float2(as_type<half2>(_1315._m0[_9514].x)), float2(as_type<half2>(_1315._m0[_9514].y)).x) * _8607)) * _9500, _9500)) + float4((_9944 + (float3(float2(as_type<half2>(_1315._m0[_9783].x)), float2(as_type<half2>(_1315._m0[_9783].y)).x) * _8607)) * _9769, _9769);
                int3 _9972 = min((_8200 + int3(1, 0, 1)), _8626);
                int _9989 = _8456 + ((_9972.x + (_8632 * (_9972.y + (_8636 * _9972.z)))) * 4);
                float3 _10010 = (((((float3(_9972) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _10020 = dot(_10010 * rsqrt(fast::max(dot(_10010, _10010), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                int _10052 = _9989 + 3;
                float _10038 = ((_8950 * _8204.z) * ((0.25 * (_10020 * _10020)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10052])[1u])).y > 0.5);
                int _10082 = _9989 + 1;
                int _10086 = _9989 + 2;
                float2 _10098 = float2(as_type<half2>(_1315._m0[_9989].y));
                float2 _10107 = float2(as_type<half2>(_1315._m0[_10082].x));
                float2 _10116 = float2(as_type<half2>(_1315._m0[_10082].w));
                float2 _10125 = float2(as_type<half2>(_1315._m0[_10086].z));
                float3 _10213 = (((((((float3(float2(as_type<half2>(_1315._m0[_9989].x)), _10098.x) * 0.2820949852466583251953125) + (float3(_10098.y, float2(as_type<half2>(_1315._m0[_9989].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_9989].w)), _10107.x) * _8562)) + (float3(_10107.y, float2(as_type<half2>(_1315._m0[_10082].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_10082].z)), _10116.x) * _8573)) + (float3(_10116.y, float2(as_type<half2>(_1315._m0[_10086].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_10086].y)), _10125.x) * _8587)) + (float3(_10125.y, float2(as_type<half2>(_1315._m0[_10086].w))) * _8593);
                int3 _10241 = min((_8200 + int3(0, 1, 1)), _8626);
                int _10258 = _8456 + ((_10241.x + (_8632 * (_10241.y + (_8636 * _10241.z)))) * 4);
                float3 _10279 = (((((float3(_10241) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _10289 = dot(_10279 * rsqrt(fast::max(dot(_10279, _10279), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                int _10321 = _10258 + 3;
                float _10307 = ((_9219 * _8204.z) * ((0.25 * (_10289 * _10289)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10321])[1u])).y > 0.5);
                int _10351 = _10258 + 1;
                int _10355 = _10258 + 2;
                float2 _10367 = float2(as_type<half2>(_1315._m0[_10258].y));
                float2 _10376 = float2(as_type<half2>(_1315._m0[_10351].x));
                float2 _10385 = float2(as_type<half2>(_1315._m0[_10351].w));
                float2 _10394 = float2(as_type<half2>(_1315._m0[_10355].z));
                float3 _10482 = (((((((float3(float2(as_type<half2>(_1315._m0[_10258].x)), _10367.x) * 0.2820949852466583251953125) + (float3(_10367.y, float2(as_type<half2>(_1315._m0[_10258].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_10258].w)), _10376.x) * _8562)) + (float3(_10376.y, float2(as_type<half2>(_1315._m0[_10351].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_10351].z)), _10385.x) * _8573)) + (float3(_10385.y, float2(as_type<half2>(_1315._m0[_10355].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_10355].y)), _10394.x) * _8587)) + (float3(_10394.y, float2(as_type<half2>(_1315._m0[_10355].w))) * _8593);
                int3 _10510 = min((_8200 + int3(1)), _8626);
                int _10527 = _8456 + ((_10510.x + (_8632 * (_10510.y + (_8636 * _10510.z)))) * 4);
                float3 _10548 = (((((float3(_10510) + float3(0.5)) / _8152) * _8141) * 2.0) - _8141) - _8379;
                float _10558 = dot(_10548 * rsqrt(fast::max(dot(_10548, _10548), 1.0000000133514319600180897396058e-10)), _8479) + 1.0;
                int _10590 = _10527 + 3;
                float _10576 = ((_9488 * _8204.z) * ((0.25 * (_10558 * _10558)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10590])[1u])).y > 0.5);
                int _10620 = _10527 + 1;
                int _10624 = _10527 + 2;
                float2 _10636 = float2(as_type<half2>(_1315._m0[_10527].y));
                float2 _10645 = float2(as_type<half2>(_1315._m0[_10620].x));
                float2 _10654 = float2(as_type<half2>(_1315._m0[_10620].w));
                float2 _10663 = float2(as_type<half2>(_1315._m0[_10624].z));
                float3 _10751 = (((((((float3(float2(as_type<half2>(_1315._m0[_10527].x)), _10636.x) * 0.2820949852466583251953125) + (float3(_10636.y, float2(as_type<half2>(_1315._m0[_10527].z))) * _8559)) + (float3(float2(as_type<half2>(_1315._m0[_10527].w)), _10645.x) * _8562)) + (float3(_10645.y, float2(as_type<half2>(_1315._m0[_10620].y))) * _8565)) + (float3(float2(as_type<half2>(_1315._m0[_10620].z)), _10654.x) * _8573)) + (float3(_10654.y, float2(as_type<half2>(_1315._m0[_10624].x))) * _8579)) + (float3(float2(as_type<half2>(_1315._m0[_10624].y)), _10663.x) * _8587)) + (float3(_10663.y, float2(as_type<half2>(_1315._m0[_10624].w))) * _8593);
                float4 _8310 = ((_8271 + float4((_10213 + (float3(float2(as_type<half2>(_1315._m0[_10052].x)), float2(as_type<half2>(_1315._m0[_10052].y)).x) * _8607)) * _10038, _10038)) + float4((_10482 + (float3(float2(as_type<half2>(_1315._m0[_10321].x)), float2(as_type<half2>(_1315._m0[_10321].y)).x) * _8607)) * _10307, _10307)) + float4((_10751 + (float3(float2(as_type<half2>(_1315._m0[_10590].x)), float2(as_type<half2>(_1315._m0[_10590].y)).x) * _8607)) * _10576, _10576);
                float _8314 = _8310.w;
                float3 _24485;
                if (_8314 > 9.9999997473787516355514526367188e-06)
                {
                    _24485 = mix(_24186, (fast::max(_8310.xyz, float3(0.0)) / float3(_8314)) * _8450.z, float3(_24447));
                }
                else
                {
                    _24485 = _24186;
                }
                _24484 = _24485;
            }
            _24196 = _4473 + ((_23473 * (_24186 - _24180)) * _23641);
        }
        else
        {
            _24196 = _4473;
        }
        float3 _24195;
        if (_317._m13.w > 0.5)
        {
            float2 _10789 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10817 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10789.y) * _317._m13.x) + _10789.x);
            uint _10819 = _10817 >> uint(2);
            uint _10821 = _10817 & 3u;
            uint _10825 = _3731._m0[_10819][_10821] & 65535u;
            uint _10827 = _3731._m0[_10819][_10821] >> uint(16);
            float3 _24197;
            _24197 = _24196;
            float3 _4590;
            spvUnsafeArray<float2, 3> _11235;
            spvUnsafeArray<float2, 3> _11236;
            spvUnsafeArray<float2, 3> _11448;
            spvUnsafeArray<float2, 3> _11449;
            for (uint _24193 = _10825; _24193 < (_10825 + _10827); _24197 = _4590, _24193++)
            {
                uint _10833 = _24193 / 3u;
                uint _10846 = (_3752._m0[_10833 >> uint(2)][_10833 & 3u] >> ((_24193 - (_10833 * 3u)) * 10u)) & 1023u;
                float3 _10863 = _3595._m0[_10846].xyz - in.m_3602;
                float _10866 = dot(_10863, _10863);
                float _10870 = _10866 * _3595._m0[_10846].w;
                float _10875 = fast::clamp(1.0 - (_10870 * _10870), 0.0, 1.0);
                float3 _10880 = _10863 * rsqrt(fast::max(_10866, 9.9999999392252902907785028219223e-09));
                float _10898 = fast::clamp((dot(-_10880, _3637._m0[_10846].xyz) * _3629._m0[_10846].w) + _3637._m0[_10846].w, 0.0, 1.0);
                float3 _10911 = _3629._m0[_10846].xyz * ((((_10875 * _10875) * _10898) * _10898) / fast::max(_10866, 9.9999997473787516355514526367188e-05));
                float3 _24412;
                if (_4325)
                {
                    float _24361;
                    do
                    {
                        uint _10947 = uint(_317._m21.z);
                        if (_10846 < _10947)
                        {
                            float _10969 = _317._m26[_10846].z * fast::max((_317._m15[_10846] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _10993 = _317._m15[_10846] * float4((in.m_3602 + (_4320 * (_10969 * _317._m25.x))) + (_10880 * (_10969 * _317._m25.y)), 1.0);
                            float _10995 = _10993.w;
                            if (_10995 <= 0.0)
                            {
                                _24361 = 1.0;
                                break;
                            }
                            float3 _11004 = _10993.xyz / float3(_10995);
                            float _11006 = _11004.x;
                            bool _11007 = _11006 < 0.0;
                            bool _11014;
                            if (!_11007)
                            {
                                _11014 = _11006 > 1.0;
                            }
                            else
                            {
                                _11014 = _11007;
                            }
                            bool _11021;
                            if (!_11014)
                            {
                                _11021 = _11004.y < 0.0;
                            }
                            else
                            {
                                _11021 = _11014;
                            }
                            bool _11028;
                            if (!_11021)
                            {
                                _11028 = _11004.y > 1.0;
                            }
                            else
                            {
                                _11028 = _11021;
                            }
                            bool _11035;
                            if (!_11028)
                            {
                                _11035 = _11004.z > 1.0;
                            }
                            else
                            {
                                _11035 = _11028;
                            }
                            if (_11035)
                            {
                                _24361 = 1.0;
                                break;
                            }
                            float _11041 = _11004.z;
                            float2 _11207 = _317._m22.xy * 0.5;
                            float2 _11212 = _317._m26[_10846].xy + (_11004.xy * _317._m23.zw);
                            float4 _11225 = float4(_317._m26[_10846].xy + _11207, (_317._m26[_10846].xy + _317._m23.zw) - _11207);
                            float _24360;
                            do
                            {
                                int _11251 = int(_317._m22.z);
                                if (_11251 <= 0)
                                {
                                    float2 _11261 = fast::clamp(_11212, _11225.xy, _11225.zw);
                                    _24360 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11261, _11041).xy, _11041);
                                    break;
                                }
                                float2 _11274 = (_11212 / _317._m22.xy) + float2(0.5);
                                float2 _11275 = floor(_11274);
                                float2 _11280 = _11274 - _11275;
                                float2 _11283 = _11275 - float2(0.5);
                                bool _11287 = _11251 == 1;
                                if (_11287)
                                {
                                    float2 _11290 = _11280 * 2.0;
                                    _11235[0] = float2(3.0) - _11290;
                                    _11235[1] = float2(1.0) + _11290;
                                    _11236[0] = ((float2(2.0) - _11280) / _11235[0]) - float2(1.0);
                                    _11236[1] = (_11280 / _11235[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11317 = _11280 * 3.0;
                                    _11235[0] = float2(4.0) - _11317;
                                    _11235[1] = float2(7.0);
                                    _11235[2] = float2(1.0) + _11317;
                                    _11236[0] = ((float2(3.0) - (_11280 * 2.0)) / _11235[0]) - float2(2.0);
                                    _11236[1] = (float2(3.0) + _11280) / _11235[1];
                                    _11236[2] = (_11280 / _11235[2]) + float2(2.0);
                                }
                                int _24600 = _11287 ? 2 : 3;
                                int _24350;
                                float _24353;
                                _24353 = 0.0;
                                _24350 = 0;
                                float _24359;
                                for (; _24350 < _24600; _24353 = _24359, _24350++)
                                {
                                    _24359 = _24353;
                                    for (int _24356 = 0; _24356 < _24600; )
                                    {
                                        _24359 += ((_11235[_24356].x * _11235[_24350].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11283 + float2(_11236[_24356].x, _11236[_24350].y)), _11225.xy, _11225.zw), _11041).xy, _11041));
                                        _24356++;
                                        continue;
                                    }
                                }
                                _24360 = _24353 * (_11287 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24361 = _24360;
                            break;
                        }
                        uint _11051 = _10846 - _10947;
                        if (_11051 >= uint(_317._m21.w))
                        {
                            _24361 = 1.0;
                            break;
                        }
                        float _11072 = _317._m27[_11051].w * length(in.m_3602 - _317._m27[_11051].xyz);
                        float3 _11090 = ((in.m_3602 + (_4320 * (_11072 * _317._m25.x))) + (_10880 * (_11072 * _317._m25.y))) - _317._m27[_11051].xyz;
                        float3 _11092 = abs(_11090);
                        float _11094 = _11092.x;
                        float _11096 = _11092.y;
                        bool _11097 = _11094 >= _11096;
                        bool _11105;
                        if (_11097)
                        {
                            _11105 = _11094 >= _11092.z;
                        }
                        else
                        {
                            _11105 = _11097;
                        }
                        float _24335;
                        int _24337;
                        if (_11105)
                        {
                            _24337 = (_11090.x > 0.0) ? 0 : 1;
                            _24335 = _11094;
                        }
                        else
                        {
                            float _11117 = _11092.z;
                            bool _11118 = _11096 >= _11117;
                            int _24338;
                            if (_11118)
                            {
                                _24338 = (_11090.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24338 = (_11090.z > 0.0) ? 4 : 5;
                            }
                            _24337 = _24338;
                            _24335 = _11118 ? _11096 : _11117;
                        }
                        if (_24335 <= 0.0)
                        {
                            _24361 = 1.0;
                            break;
                        }
                        float2 _11155 = float2(dot(_11090, _995[_24337]), dot(_11090, _1004[_24337])) / float2(_24335 * _317._m24.z);
                        float _11162 = _317._m28[_11051].z + (_317._m28[_11051].w / _24335);
                        if (_11162 > 1.0)
                        {
                            _24361 = 1.0;
                            break;
                        }
                        float2 _11180 = _317._m28[_11051].xy + (float2(float(spvSMod(_24337, 3)), float(_24337 / 3)) * _317._m24.xy);
                        float2 _11420 = _317._m22.xy * 0.5;
                        float2 _11425 = _11180 + (float2(0.5 + (0.5 * _11155.x), 0.5 - (0.5 * _11155.y)) * _317._m24.xy);
                        float4 _11438 = float4(_11180 + _11420, (_11180 + _317._m24.xy) - _11420);
                        float _24349;
                        do
                        {
                            int _11464 = int(_317._m22.z);
                            if (_11464 <= 0)
                            {
                                _24349 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11425, _11438.xy, _11438.zw), _11162).xy, _11162);
                                break;
                            }
                            float2 _11487 = (_11425 / _317._m22.xy) + float2(0.5);
                            float2 _11488 = floor(_11487);
                            float2 _11493 = _11487 - _11488;
                            float2 _11496 = _11488 - float2(0.5);
                            bool _11500 = _11464 == 1;
                            if (_11500)
                            {
                                float2 _11503 = _11493 * 2.0;
                                _11448[0] = float2(3.0) - _11503;
                                _11448[1] = float2(1.0) + _11503;
                                _11449[0] = ((float2(2.0) - _11493) / _11448[0]) - float2(1.0);
                                _11449[1] = (_11493 / _11448[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11530 = _11493 * 3.0;
                                _11448[0] = float2(4.0) - _11530;
                                _11448[1] = float2(7.0);
                                _11448[2] = float2(1.0) + _11530;
                                _11449[0] = ((float2(3.0) - (_11493 * 2.0)) / _11448[0]) - float2(2.0);
                                _11449[1] = (float2(3.0) + _11493) / _11448[1];
                                _11449[2] = (_11493 / _11448[2]) + float2(2.0);
                            }
                            int _24603 = _11500 ? 2 : 3;
                            int _24339;
                            float _24342;
                            _24342 = 0.0;
                            _24339 = 0;
                            float _24348;
                            for (; _24339 < _24603; _24342 = _24348, _24339++)
                            {
                                _24348 = _24342;
                                for (int _24345 = 0; _24345 < _24603; )
                                {
                                    _24348 += ((_11448[_24345].x * _11448[_24339].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11496 + float2(_11449[_24345].x, _11449[_24339].y)), _11438.xy, _11438.zw), _11162).xy, _11162));
                                    _24345++;
                                    continue;
                                }
                            }
                            _24349 = _24342 * (_11500 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24361 = _24349;
                        break;
                    } while(false);
                    _24412 = _10911 * _24361;
                }
                else
                {
                    _24412 = _10911;
                }
                float _4561 = dot(_23492, _10880);
                _4590 = _24197 + (((_23473 * fast::max(_4561, 0.0)) * _24412) + (_24412 * ((powr(fast::max(dot(_23492, fast::normalize(_10880 + _4309)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4561))));
            }
            _24195 = _24197;
        }
        else
        {
            _24195 = _24196;
        }
        _24194 = _24195;
    }
    else
    {
        float4 _23345;
        if (_3987)
        {
            float4 _23329;
            if (_22660.x > 0.0)
            {
                _23329 = _4388.sample(_2567, _22679, gradient2d(_22698.xy, _22698.zw)) * _22660.x;
            }
            else
            {
                _23329 = float4(0.0);
            }
            float4 _23343;
            if (_22660.y > 0.0)
            {
                _23343 = _23329 + (_4388.sample(_2567, _22723, gradient2d(_22743.xy, _22743.zw)) * _22660.y);
            }
            else
            {
                _23343 = _23329;
            }
            float4 _23344;
            if (_22660.z > 0.0)
            {
                _23344 = _23343 + (_4388.sample(_2567, _22770, gradient2d(_22792.xy, _22792.zw)) * _22660.z);
            }
            else
            {
                _23344 = _23343;
            }
            _23345 = _23344;
        }
        else
        {
            _23345 = _4388.sample(_2567, _3983);
        }
        float _4613 = fast::clamp(_2910._m4.x * _23345.z, 0.0, 1.0);
        float _4621 = fast::clamp(_2910._m4.y * _23345.y, 0.04500000178813934326171875, 1.0);
        float _23464;
        float _23482;
        if (_23362 > 0.0)
        {
            _23482 = mix(_4613, _23421.y, _23362);
            _23464 = mix(_4621, fast::max(_23421.x, 0.04500000178813934326171875), _23362);
        }
        else
        {
            _23482 = _4613;
            _23464 = _4621;
        }
        float _4640 = _23464 * _23464;
        float3 _4645 = _23473 * (1.0 - _23482);
        float3 _4651 = mix(float3(0.039999999105930328369140625), _23473, float3(_23482));
        bool _4655 = _22812 > 0.0;
        float3 _23523;
        if (_4655)
        {
            float3 _4660 = dfdx(in.m_3602);
            float3 _4662 = dfdy(in.m_3602);
            float3 _4663 = cross(_4660, _4662);
            float3 _23524;
            if (dot(_4663, _4663) > 9.9999996826552253889678874634872e-21)
            {
                _23524 = fast::normalize((fast::normalize(_4663) * ((dot(_4663, _4309) < 0.0) ? (-1.0) : 1.0)) + (_23492 - _4074));
            }
            else
            {
                _23524 = _23492;
            }
            _23523 = _23524;
        }
        else
        {
            _23523 = _23492;
        }
        float _4689 = fast::max(dot(_23523, _4309), 9.9999997473787516355514526367188e-05);
        float _4698 = dot(_23523, _4302);
        float _4699 = fast::clamp(_4698, 0.0, 1.0);
        float _4704 = fast::clamp(dot(_23523, _4314), 0.0, 1.0);
        float _4709 = fast::clamp(dot(_4309, _4314), 0.0, 1.0);
        float _23527;
        float _23528;
        if (_4655)
        {
            _23528 = fast::max(_4689, 0.5);
            _23527 = fast::max(_4709, 0.5);
        }
        else
        {
            _23528 = _4689;
            _23527 = _4709;
        }
        float3 _11693 = float3(1.0) - _4651;
        float3 _11696 = _4651 + (_11693 * powr(1.0 - _23527, 5.0));
        float _11703 = _4640 * _4640;
        float _11708 = _11703 - 1.0;
        float _11710 = ((_4704 * _4704) * _11708) + 1.0;
        float _11730 = 1.0 - _11703;
        float _11734 = sqrt(((_23528 * _23528) * _11730) + _11703);
        float3 _4755 = (((((float3(1.0) - _11696) * _4645) * fast::clamp(dot(_23492, _4302), 0.0, 1.0)) + (((_11696 * ((_11703 / ((3.1415927410125732421875 * _11710) * _11710)) * (0.5 / fast::max((_4699 * _11734) + (_23528 * sqrt(((_4699 * _4699) * _11730) + _11703)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4699)) * _4351) * _23539;
        float3 _23655;
        if (_4655)
        {
            _23655 = _4755 + (((((_4645 * _4351) * _23539) * _22812) * fast::clamp(-_4698, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4309, _4302), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23655 = _4755;
        }
        bool _4790 = _317._m29.x > 0.5;
        float3 _23577;
        float2 _23601;
        float3 _23613;
        if (_4790)
        {
            float4 _11767 = _2666.sample(_2668, (((float2(_23528, _23464) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11826 = (_317._m29.z * _23492.x) - (_317._m29.w * _23492.z);
            float _11839 = (_317._m29.w * _23492.x) + (_317._m29.z * _23492.z);
            float _11857 = 1.09254801273345947265625 * _11826;
            spvUnsafeArray<float, 9> _20940 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23492.y, 0.48860299587249755859375 * _11839, 0.48860299587249755859375 * _11826, _11857 * _23492.y, (1.09254801273345947265625 * _23492.y) * _11839, 0.3153919875621795654296875 * (((3.0 * _11839) * _11839) - 1.0), _11857 * _11839, 0.546274006366729736328125 * ((_11826 * _11826) - (_23492.y * _23492.y)) });
            spvUnsafeArray<float, 9> _11771 = _20940;
            float3 _23559;
            _23559 = float3(0.0);
            for (int _23558 = 0; _23558 < 9; )
            {
                _23559 += (_2565.read(uint2((int2(496, 256) + int2(_23558, 0))), 0).xyz * _11771[_23558]);
                _23558++;
                continue;
            }
            float3 _4807 = reflect(-_4309, _23523);
            float _11952 = _4807.x;
            float _11957 = _4807.z;
            float2 _11989 = float2((precise::atan2((_317._m29.z * _11952) - (_317._m29.w * _11957), -((_317._m29.w * _11952) + (_317._m29.z * _11957))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4807.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11921 = _23464 * 5.0;
            int _11924 = min(int(_11921), 4);
            float2 _12010 = (_11989 * float2(_2622[_11924].zw)) - float2(0.5);
            float2 _12012 = floor(_12010);
            float2 _12015 = _12010 - _12012;
            int _12018 = int(_12012.x);
            int _12021 = int(_12012.y);
            int _23562;
            if (_12018 < 0)
            {
                _23562 = _12018 + _2622[_11924].z;
            }
            else
            {
                _23562 = _12018;
            }
            int _23563;
            if (_23562 >= _2622[_11924].z)
            {
                _23563 = _23562 - _2622[_11924].z;
            }
            else
            {
                _23563 = _23562;
            }
            int _12041 = _23563 + 1;
            int _24604 = (_12041 == _2622[_11924].z) ? 0 : _12041;
            int _12056 = min((_12021 + 1), (_2622[_11924].w - 1));
            int _12058 = max(_12021, 0);
            float3 _12111 = float3(_12015.x);
            int _11931 = _11924 + 1;
            float2 _12143 = (_11989 * float2(_2622[_11931].zw)) - float2(0.5);
            float2 _12145 = floor(_12143);
            float2 _12148 = _12143 - _12145;
            int _12151 = int(_12145.x);
            int _12154 = int(_12145.y);
            int _23569;
            if (_12151 < 0)
            {
                _23569 = _12151 + _2622[_11931].z;
            }
            else
            {
                _23569 = _12151;
            }
            int _23570;
            if (_23569 >= _2622[_11931].z)
            {
                _23570 = _23569 - _2622[_11931].z;
            }
            else
            {
                _23570 = _23569;
            }
            int _12174 = _23570 + 1;
            int _24605 = (_12174 == _2622[_11931].z) ? 0 : _12174;
            int _12189 = min((_12154 + 1), (_2622[_11931].w - 1));
            int _12191 = max(_12154, 0);
            float3 _12244 = float3(_12148.x);
            float3 _11946 = mix(mix(mix(_2565.read(uint2((_2622[_11924].xy + int2(_23563, _12058))), 0).xyz, _2565.read(uint2((_2622[_11924].xy + int2(_24604, _12058))), 0).xyz, _12111), mix(_2565.read(uint2((_2622[_11924].xy + int2(_23563, _12056))), 0).xyz, _2565.read(uint2((_2622[_11924].xy + int2(_24604, _12056))), 0).xyz, _12111), float3(_12015.y)), mix(mix(_2565.read(uint2((_2622[_11931].xy + int2(_23570, _12191))), 0).xyz, _2565.read(uint2((_2622[_11931].xy + int2(_24605, _12191))), 0).xyz, _12244), mix(_2565.read(uint2((_2622[_11931].xy + int2(_23570, _12189))), 0).xyz, _2565.read(uint2((_2622[_11931].xy + int2(_24605, _12189))), 0).xyz, _12244), float3(_12148.y)), float3(_11921 - float(_11924))) * _317._m29.y;
            _23613 = fast::max(_23559, float3(0.0)) * _317._m29.y;
            _23601 = _11767.xy;
            _23577 = _11946;
        }
        else
        {
            float4 _12262 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23464) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12264 = _12262.x;
            float3 _12299 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23492.y * 0.5) + 0.5)) * _317._m8.w;
            _23613 = _12299;
            _23601 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12264 * _12264, exp2((-9.27999973297119140625) * _23528)) * _12264) + _12262.y)) + _12262.zw;
            _23577 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4309, _23523).y * 0.5) + 0.5)) * _317._m8.w, _12299, float3(_23464));
        }
        bool _4839;
        if (_4355)
        {
            _4839 = _317._m33.z > 0.5;
        }
        else
        {
            _4839 = _4355;
        }
        float3 _23622;
        if (_4839)
        {
            float3 _23598;
            do
            {
                float _12378 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4320, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23464));
                if (_12378 <= 0.0)
                {
                    _23598 = _23577;
                    break;
                }
                float4 _12403 = _317._m30 * float4(in.m_3602 + ((_23492 - (_317._m31.xyz * dot(_23492, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12416 = ((float2(_12403.x, -_12403.y) / float2(_12403.w)) * 0.5) + float2(0.5);
                float _12420 = _317._m32.z * _23464;
                float3 _23596;
                float _23597;
                _23597 = 0.0;
                _23596 = float3(0.0);
                for (int _23595 = 0; _23595 < 12; )
                {
                    float _12427 = float(_23595);
                    float _12435 = _12427 * 2.3999631404876708984375;
                    float2 _12447 = _12416 + (float2(cos(_12435) * _317._m33.y, sin(_12435)) * (sqrt((_12427 + 0.5) * 0.083333335816860198974609375) * _12420));
                    float2 _12452 = fast::min(_12447, float2(1.0) - _12447);
                    float _12458 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12452.x, _12452.y));
                    float4 _12466 = _3916.sample(_2567, fast::clamp(_12447, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12468 = _12466.xyz;
                    _23597 += (_12466.w * _12458);
                    _23596 += ((_12468 / (float3(1.0) - fast::min(_12468, float3(0.99500000476837158203125)))) * _12458);
                    _23595++;
                    continue;
                }
                _23598 = mix(_23577, (_23596 * float3(0.083333335816860198974609375)) + (_23577 * (1.0 - (_23597 * 0.083333335816860198974609375))), float3(_12378));
                break;
            } while(false);
            _23622 = _23598;
        }
        else
        {
            _23622 = _23577;
        }
        float3 _4859 = (_4651 * _23601.x) + float3(_23601.y);
        float3 _4864 = (float3(1.0) - _4859) * _4645;
        float3 _4875 = _23655 + (((_4864 * _23613) + (_4859 * _23622)) * _23641);
        float3 _24128;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23663;
            if (_317._m34.y > 0.5)
            {
                int _12624 = int(_317._m34.y);
                int _12627 = int(_317._m34.x);
                float3 _23662;
                _23662 = _23613;
                float3 _24454;
                for (int _23661 = 0; _23661 < _12624; _23662 = _24454, _23661++)
                {
                    int _12639 = 8 * (_12627 + _23661);
                    float4 _12848 = as_type<float4>(_1315._m0[_12639 + 3]);
                    float4 _12892 = as_type<float4>(_1315._m0[_12639]);
                    float4 _12898 = as_type<float4>(_1315._m0[_12639 + 1]);
                    float4 _12904 = as_type<float4>(_1315._m0[_12639 + 2]);
                    float3 _12866 = _12892.xyz;
                    float _12870 = _12892.w;
                    float3 _12873 = _12898.xyz;
                    float _12877 = _12898.w;
                    float3 _12880 = _12904.xyz;
                    float _12884 = _12904.w;
                    float3 _12886 = float3(dot(_12866, in.m_3602) + _12870, dot(_12873, in.m_3602) + _12877, dot(_12880, in.m_3602) + _12884);
                    float3 _12648 = _12848.xyz;
                    float _12650 = _12848.w;
                    float _24162;
                    do
                    {
                        float3 _12916 = _12648 - abs(_12886);
                        float _12924 = fast::min(_12916.x, fast::min(_12916.y, _12916.z));
                        if (_12924 <= 0.0)
                        {
                            _24162 = 0.0;
                            break;
                        }
                        if (_12650 <= 0.0)
                        {
                            _24162 = 1.0;
                            break;
                        }
                        float _12936 = fast::min(_12924 / _12650, 1.0);
                        _24162 = (_12936 * _12936) * (3.0 - (2.0 * _12936));
                        break;
                    } while(false);
                    if (_24162 <= 0.0)
                    {
                        _24454 = _23662;
                        continue;
                    }
                    float3 _12659 = as_type<float4>(_1315._m0[_12639 + 4]).xyz;
                    float4 _12957 = as_type<float4>(_1315._m0[_12639 + 5]);
                    int _12963 = int(((device uint*)&_1315._m0[_12639 + 6])[0u]);
                    float _12973 = dot(_12866, _23492);
                    float _12979 = dot(_12873, _23492);
                    float _12985 = dot(_12880, _23492);
                    float3 _12986 = float3(_12973, _12979, _12985);
                    float3 _12679 = (in.m_3602 + (_23492 * _12957.x)) + (_4309 * _12957.y);
                    float3 _12698 = fast::clamp((((float3(dot(_12866, _12679) + _12870, dot(_12873, _12679) + _12877, dot(_12880, _12679) + _12884) + _12648) / fast::max(_12648 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12659) - float3(0.5), float3(0.0), _12659 - float3(1.0));
                    int3 _12700 = int3(_12659);
                    int3 _12707 = min(int3(_12698), max((_12700 - int3(2)), int3(0)));
                    float3 _12711 = _12698 - float3(_12707);
                    float _13066 = 0.48860299587249755859375 * _12979;
                    float _13069 = 0.48860299587249755859375 * _12985;
                    float _13072 = 0.48860299587249755859375 * _12973;
                    float _13077 = 1.09254801273345947265625 * _12973;
                    float _13080 = _13077 * _12979;
                    float _13086 = (1.09254801273345947265625 * _12979) * _12985;
                    float _13094 = 0.3153919875621795654296875 * (((3.0 * _12985) * _12985) - 1.0);
                    float _13100 = _13077 * _12985;
                    float _13114 = 0.546274006366729736328125 * ((_12973 * _12973) - (_12979 * _12979));
                    int3 _13133 = _12700 - int3(1);
                    int3 _13134 = min(_12707, _13133);
                    int _13139 = _12700.x;
                    int _13143 = _12700.y;
                    int _13151 = _12963 + ((_13134.x + (_13139 * (_13134.y + (_13143 * _13134.z)))) * 4);
                    float3 _13154 = float3(1.0) - _12711;
                    float3 _13172 = (((((float3(_13134) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _13182 = dot(_13172 * rsqrt(fast::max(dot(_13172, _13172), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    float _13185 = _13154.x;
                    float _13187 = _13154.y;
                    float _13188 = _13185 * _13187;
                    float _13190 = _13154.z;
                    int _13214 = _13151 + 3;
                    float _13200 = ((_13188 * _13190) * ((0.25 * (_13182 * _13182)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13214])[1u])).y > 0.5);
                    int _13244 = _13151 + 1;
                    int _13248 = _13151 + 2;
                    float2 _13260 = float2(as_type<half2>(_1315._m0[_13151].y));
                    float2 _13269 = float2(as_type<half2>(_1315._m0[_13244].x));
                    float2 _13278 = float2(as_type<half2>(_1315._m0[_13244].w));
                    float2 _13287 = float2(as_type<half2>(_1315._m0[_13248].z));
                    float3 _13375 = (((((((float3(float2(as_type<half2>(_1315._m0[_13151].x)), _13260.x) * 0.2820949852466583251953125) + (float3(_13260.y, float2(as_type<half2>(_1315._m0[_13151].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_13151].w)), _13269.x) * _13069)) + (float3(_13269.y, float2(as_type<half2>(_1315._m0[_13244].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_13244].z)), _13278.x) * _13080)) + (float3(_13278.y, float2(as_type<half2>(_1315._m0[_13248].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_13248].y)), _13287.x) * _13094)) + (float3(_13287.y, float2(as_type<half2>(_1315._m0[_13248].w))) * _13100);
                    int3 _13403 = min((_12707 + int3(1, 0, 0)), _13133);
                    int _13420 = _12963 + ((_13403.x + (_13139 * (_13403.y + (_13143 * _13403.z)))) * 4);
                    float3 _13441 = (((((float3(_13403) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _13451 = dot(_13441 * rsqrt(fast::max(dot(_13441, _13441), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    float _13457 = _12711.x * _13187;
                    int _13483 = _13420 + 3;
                    float _13469 = ((_13457 * _13190) * ((0.25 * (_13451 * _13451)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13483])[1u])).y > 0.5);
                    int _13513 = _13420 + 1;
                    int _13517 = _13420 + 2;
                    float2 _13529 = float2(as_type<half2>(_1315._m0[_13420].y));
                    float2 _13538 = float2(as_type<half2>(_1315._m0[_13513].x));
                    float2 _13547 = float2(as_type<half2>(_1315._m0[_13513].w));
                    float2 _13556 = float2(as_type<half2>(_1315._m0[_13517].z));
                    float3 _13644 = (((((((float3(float2(as_type<half2>(_1315._m0[_13420].x)), _13529.x) * 0.2820949852466583251953125) + (float3(_13529.y, float2(as_type<half2>(_1315._m0[_13420].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_13420].w)), _13538.x) * _13069)) + (float3(_13538.y, float2(as_type<half2>(_1315._m0[_13513].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_13513].z)), _13547.x) * _13080)) + (float3(_13547.y, float2(as_type<half2>(_1315._m0[_13517].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_13517].y)), _13556.x) * _13094)) + (float3(_13556.y, float2(as_type<half2>(_1315._m0[_13517].w))) * _13100);
                    int3 _13672 = min((_12707 + int3(0, 1, 0)), _13133);
                    int _13689 = _12963 + ((_13672.x + (_13139 * (_13672.y + (_13143 * _13672.z)))) * 4);
                    float3 _13710 = (((((float3(_13672) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _13720 = dot(_13710 * rsqrt(fast::max(dot(_13710, _13710), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    float _13726 = _13185 * _12711.y;
                    int _13752 = _13689 + 3;
                    float _13738 = ((_13726 * _13190) * ((0.25 * (_13720 * _13720)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13752])[1u])).y > 0.5);
                    int _13782 = _13689 + 1;
                    int _13786 = _13689 + 2;
                    float2 _13798 = float2(as_type<half2>(_1315._m0[_13689].y));
                    float2 _13807 = float2(as_type<half2>(_1315._m0[_13782].x));
                    float2 _13816 = float2(as_type<half2>(_1315._m0[_13782].w));
                    float2 _13825 = float2(as_type<half2>(_1315._m0[_13786].z));
                    float3 _13913 = (((((((float3(float2(as_type<half2>(_1315._m0[_13689].x)), _13798.x) * 0.2820949852466583251953125) + (float3(_13798.y, float2(as_type<half2>(_1315._m0[_13689].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_13689].w)), _13807.x) * _13069)) + (float3(_13807.y, float2(as_type<half2>(_1315._m0[_13782].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_13782].z)), _13816.x) * _13080)) + (float3(_13816.y, float2(as_type<half2>(_1315._m0[_13786].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_13786].y)), _13825.x) * _13094)) + (float3(_13825.y, float2(as_type<half2>(_1315._m0[_13786].w))) * _13100);
                    int3 _13941 = min((_12707 + int3(1, 1, 0)), _13133);
                    int _13958 = _12963 + ((_13941.x + (_13139 * (_13941.y + (_13143 * _13941.z)))) * 4);
                    float3 _13979 = (((((float3(_13941) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _13989 = dot(_13979 * rsqrt(fast::max(dot(_13979, _13979), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    float _13995 = _12711.x * _12711.y;
                    int _14021 = _13958 + 3;
                    float _14007 = ((_13995 * _13190) * ((0.25 * (_13989 * _13989)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14021])[1u])).y > 0.5);
                    int _14051 = _13958 + 1;
                    int _14055 = _13958 + 2;
                    float2 _14067 = float2(as_type<half2>(_1315._m0[_13958].y));
                    float2 _14076 = float2(as_type<half2>(_1315._m0[_14051].x));
                    float2 _14085 = float2(as_type<half2>(_1315._m0[_14051].w));
                    float2 _14094 = float2(as_type<half2>(_1315._m0[_14055].z));
                    float3 _14182 = (((((((float3(float2(as_type<half2>(_1315._m0[_13958].x)), _14067.x) * 0.2820949852466583251953125) + (float3(_14067.y, float2(as_type<half2>(_1315._m0[_13958].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_13958].w)), _14076.x) * _13069)) + (float3(_14076.y, float2(as_type<half2>(_1315._m0[_14051].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_14051].z)), _14085.x) * _13080)) + (float3(_14085.y, float2(as_type<half2>(_1315._m0[_14055].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_14055].y)), _14094.x) * _13094)) + (float3(_14094.y, float2(as_type<half2>(_1315._m0[_14055].w))) * _13100);
                    int3 _14210 = min((_12707 + int3(0, 0, 1)), _13133);
                    int _14227 = _12963 + ((_14210.x + (_13139 * (_14210.y + (_13143 * _14210.z)))) * 4);
                    float3 _14248 = (((((float3(_14210) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _14258 = dot(_14248 * rsqrt(fast::max(dot(_14248, _14248), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    int _14290 = _14227 + 3;
                    float _14276 = ((_13188 * _12711.z) * ((0.25 * (_14258 * _14258)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14290])[1u])).y > 0.5);
                    int _14320 = _14227 + 1;
                    int _14324 = _14227 + 2;
                    float2 _14336 = float2(as_type<half2>(_1315._m0[_14227].y));
                    float2 _14345 = float2(as_type<half2>(_1315._m0[_14320].x));
                    float2 _14354 = float2(as_type<half2>(_1315._m0[_14320].w));
                    float2 _14363 = float2(as_type<half2>(_1315._m0[_14324].z));
                    float3 _14451 = (((((((float3(float2(as_type<half2>(_1315._m0[_14227].x)), _14336.x) * 0.2820949852466583251953125) + (float3(_14336.y, float2(as_type<half2>(_1315._m0[_14227].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_14227].w)), _14345.x) * _13069)) + (float3(_14345.y, float2(as_type<half2>(_1315._m0[_14320].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_14320].z)), _14354.x) * _13080)) + (float3(_14354.y, float2(as_type<half2>(_1315._m0[_14324].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_14324].y)), _14363.x) * _13094)) + (float3(_14363.y, float2(as_type<half2>(_1315._m0[_14324].w))) * _13100);
                    float4 _12778 = (((float4((_13375 + (float3(float2(as_type<half2>(_1315._m0[_13214].x)), float2(as_type<half2>(_1315._m0[_13214].y)).x) * _13114)) * _13200, _13200) + float4((_13644 + (float3(float2(as_type<half2>(_1315._m0[_13483].x)), float2(as_type<half2>(_1315._m0[_13483].y)).x) * _13114)) * _13469, _13469)) + float4((_13913 + (float3(float2(as_type<half2>(_1315._m0[_13752].x)), float2(as_type<half2>(_1315._m0[_13752].y)).x) * _13114)) * _13738, _13738)) + float4((_14182 + (float3(float2(as_type<half2>(_1315._m0[_14021].x)), float2(as_type<half2>(_1315._m0[_14021].y)).x) * _13114)) * _14007, _14007)) + float4((_14451 + (float3(float2(as_type<half2>(_1315._m0[_14290].x)), float2(as_type<half2>(_1315._m0[_14290].y)).x) * _13114)) * _14276, _14276);
                    int3 _14479 = min((_12707 + int3(1, 0, 1)), _13133);
                    int _14496 = _12963 + ((_14479.x + (_13139 * (_14479.y + (_13143 * _14479.z)))) * 4);
                    float3 _14517 = (((((float3(_14479) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _14527 = dot(_14517 * rsqrt(fast::max(dot(_14517, _14517), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    int _14559 = _14496 + 3;
                    float _14545 = ((_13457 * _12711.z) * ((0.25 * (_14527 * _14527)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14559])[1u])).y > 0.5);
                    int _14589 = _14496 + 1;
                    int _14593 = _14496 + 2;
                    float2 _14605 = float2(as_type<half2>(_1315._m0[_14496].y));
                    float2 _14614 = float2(as_type<half2>(_1315._m0[_14589].x));
                    float2 _14623 = float2(as_type<half2>(_1315._m0[_14589].w));
                    float2 _14632 = float2(as_type<half2>(_1315._m0[_14593].z));
                    float3 _14720 = (((((((float3(float2(as_type<half2>(_1315._m0[_14496].x)), _14605.x) * 0.2820949852466583251953125) + (float3(_14605.y, float2(as_type<half2>(_1315._m0[_14496].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_14496].w)), _14614.x) * _13069)) + (float3(_14614.y, float2(as_type<half2>(_1315._m0[_14589].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_14589].z)), _14623.x) * _13080)) + (float3(_14623.y, float2(as_type<half2>(_1315._m0[_14593].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_14593].y)), _14632.x) * _13094)) + (float3(_14632.y, float2(as_type<half2>(_1315._m0[_14593].w))) * _13100);
                    int3 _14748 = min((_12707 + int3(0, 1, 1)), _13133);
                    int _14765 = _12963 + ((_14748.x + (_13139 * (_14748.y + (_13143 * _14748.z)))) * 4);
                    float3 _14786 = (((((float3(_14748) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _14796 = dot(_14786 * rsqrt(fast::max(dot(_14786, _14786), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    int _14828 = _14765 + 3;
                    float _14814 = ((_13726 * _12711.z) * ((0.25 * (_14796 * _14796)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14828])[1u])).y > 0.5);
                    int _14858 = _14765 + 1;
                    int _14862 = _14765 + 2;
                    float2 _14874 = float2(as_type<half2>(_1315._m0[_14765].y));
                    float2 _14883 = float2(as_type<half2>(_1315._m0[_14858].x));
                    float2 _14892 = float2(as_type<half2>(_1315._m0[_14858].w));
                    float2 _14901 = float2(as_type<half2>(_1315._m0[_14862].z));
                    float3 _14989 = (((((((float3(float2(as_type<half2>(_1315._m0[_14765].x)), _14874.x) * 0.2820949852466583251953125) + (float3(_14874.y, float2(as_type<half2>(_1315._m0[_14765].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_14765].w)), _14883.x) * _13069)) + (float3(_14883.y, float2(as_type<half2>(_1315._m0[_14858].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_14858].z)), _14892.x) * _13080)) + (float3(_14892.y, float2(as_type<half2>(_1315._m0[_14862].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_14862].y)), _14901.x) * _13094)) + (float3(_14901.y, float2(as_type<half2>(_1315._m0[_14862].w))) * _13100);
                    int3 _15017 = min((_12707 + int3(1)), _13133);
                    int _15034 = _12963 + ((_15017.x + (_13139 * (_15017.y + (_13143 * _15017.z)))) * 4);
                    float3 _15055 = (((((float3(_15017) + float3(0.5)) / _12659) * _12648) * 2.0) - _12648) - _12886;
                    float _15065 = dot(_15055 * rsqrt(fast::max(dot(_15055, _15055), 1.0000000133514319600180897396058e-10)), _12986) + 1.0;
                    int _15097 = _15034 + 3;
                    float _15083 = ((_13995 * _12711.z) * ((0.25 * (_15065 * _15065)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_15097])[1u])).y > 0.5);
                    int _15127 = _15034 + 1;
                    int _15131 = _15034 + 2;
                    float2 _15143 = float2(as_type<half2>(_1315._m0[_15034].y));
                    float2 _15152 = float2(as_type<half2>(_1315._m0[_15127].x));
                    float2 _15161 = float2(as_type<half2>(_1315._m0[_15127].w));
                    float2 _15170 = float2(as_type<half2>(_1315._m0[_15131].z));
                    float3 _15258 = (((((((float3(float2(as_type<half2>(_1315._m0[_15034].x)), _15143.x) * 0.2820949852466583251953125) + (float3(_15143.y, float2(as_type<half2>(_1315._m0[_15034].z))) * _13066)) + (float3(float2(as_type<half2>(_1315._m0[_15034].w)), _15152.x) * _13069)) + (float3(_15152.y, float2(as_type<half2>(_1315._m0[_15127].y))) * _13072)) + (float3(float2(as_type<half2>(_1315._m0[_15127].z)), _15161.x) * _13080)) + (float3(_15161.y, float2(as_type<half2>(_1315._m0[_15131].x))) * _13086)) + (float3(float2(as_type<half2>(_1315._m0[_15131].y)), _15170.x) * _13094)) + (float3(_15170.y, float2(as_type<half2>(_1315._m0[_15131].w))) * _13100);
                    float4 _12817 = ((_12778 + float4((_14720 + (float3(float2(as_type<half2>(_1315._m0[_14559].x)), float2(as_type<half2>(_1315._m0[_14559].y)).x) * _13114)) * _14545, _14545)) + float4((_14989 + (float3(float2(as_type<half2>(_1315._m0[_14828].x)), float2(as_type<half2>(_1315._m0[_14828].y)).x) * _13114)) * _14814, _14814)) + float4((_15258 + (float3(float2(as_type<half2>(_1315._m0[_15097].x)), float2(as_type<half2>(_1315._m0[_15097].y)).x) * _13114)) * _15083, _15083);
                    float _12821 = _12817.w;
                    float3 _24455;
                    if (_12821 > 9.9999997473787516355514526367188e-06)
                    {
                        _24455 = mix(_23662, (fast::max(_12817.xyz, float3(0.0)) / float3(_12821)) * _12957.z, float3(_24162));
                    }
                    else
                    {
                        _24455 = _23662;
                    }
                    _24454 = _24455;
                }
                _23663 = _23662;
            }
            else
            {
                _23663 = _23613;
            }
            float3 _23891;
            if (_317._m34.x > 0.5)
            {
                float3 _23700;
                if (_4790)
                {
                    float3 _4920 = reflect(-_4309, _23523);
                    float _15323 = _4920.x;
                    float _15328 = _4920.z;
                    float2 _15360 = float2((precise::atan2((_317._m29.z * _15323) - (_317._m29.w * _15328), -((_317._m29.w * _15323) + (_317._m29.z * _15328))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4920.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15292 = _23464 * 5.0;
                    int _15295 = min(int(_15292), 4);
                    float2 _15381 = (_15360 * float2(_2622[_15295].zw)) - float2(0.5);
                    float2 _15383 = floor(_15381);
                    float2 _15386 = _15381 - _15383;
                    int _15389 = int(_15383.x);
                    int _15392 = int(_15383.y);
                    int _23686;
                    if (_15389 < 0)
                    {
                        _23686 = _15389 + _2622[_15295].z;
                    }
                    else
                    {
                        _23686 = _15389;
                    }
                    int _23687;
                    if (_23686 >= _2622[_15295].z)
                    {
                        _23687 = _23686 - _2622[_15295].z;
                    }
                    else
                    {
                        _23687 = _23686;
                    }
                    int _15412 = _23687 + 1;
                    int _24606 = (_15412 == _2622[_15295].z) ? 0 : _15412;
                    int _15427 = min((_15392 + 1), (_2622[_15295].w - 1));
                    int _15429 = max(_15392, 0);
                    float3 _15482 = float3(_15386.x);
                    int _15302 = _15295 + 1;
                    float2 _15514 = (_15360 * float2(_2622[_15302].zw)) - float2(0.5);
                    float2 _15516 = floor(_15514);
                    float2 _15519 = _15514 - _15516;
                    int _15522 = int(_15516.x);
                    int _15525 = int(_15516.y);
                    int _23693;
                    if (_15522 < 0)
                    {
                        _23693 = _15522 + _2622[_15302].z;
                    }
                    else
                    {
                        _23693 = _15522;
                    }
                    int _23694;
                    if (_23693 >= _2622[_15302].z)
                    {
                        _23694 = _23693 - _2622[_15302].z;
                    }
                    else
                    {
                        _23694 = _23693;
                    }
                    int _15545 = _23694 + 1;
                    int _24607 = (_15545 == _2622[_15302].z) ? 0 : _15545;
                    int _15560 = min((_15525 + 1), (_2622[_15302].w - 1));
                    int _15562 = max(_15525, 0);
                    float3 _15615 = float3(_15519.x);
                    float3 _15317 = mix(mix(mix(_2565.read(uint2((_2622[_15295].xy + int2(_23687, _15429))), 0).xyz, _2565.read(uint2((_2622[_15295].xy + int2(_24606, _15429))), 0).xyz, _15482), mix(_2565.read(uint2((_2622[_15295].xy + int2(_23687, _15427))), 0).xyz, _2565.read(uint2((_2622[_15295].xy + int2(_24606, _15427))), 0).xyz, _15482), float3(_15386.y)), mix(mix(_2565.read(uint2((_2622[_15302].xy + int2(_23694, _15562))), 0).xyz, _2565.read(uint2((_2622[_15302].xy + int2(_24607, _15562))), 0).xyz, _15615), mix(_2565.read(uint2((_2622[_15302].xy + int2(_23694, _15560))), 0).xyz, _2565.read(uint2((_2622[_15302].xy + int2(_24607, _15560))), 0).xyz, _15615), float3(_15519.y)), float3(_15292 - float(_15295))) * _317._m29.y;
                    _23700 = _15317;
                }
                else
                {
                    _23700 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4309, _23523).y * 0.5) + 0.5)) * _317._m8.w, _23613, float3(_23464));
                }
                float3 _4940 = reflect(-_4309, _23523);
                int _15681 = int(_317._m34.x);
                float _23716;
                float3 _23782;
                _23782 = float3(0.0);
                _23716 = 0.0;
                float _24468;
                float3 _24469;
                for (int _23715 = 0; _23715 < _15681; _23782 = _24469, _23716 = _24468, _23715++)
                {
                    if (_23716 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15693 = _23715 * 8;
                    float4 _15808 = as_type<float4>(_1315._m0[_15693]);
                    float4 _15814 = as_type<float4>(_1315._m0[_15693 + 1]);
                    float4 _15820 = as_type<float4>(_1315._m0[_15693 + 2]);
                    float3 _15782 = _15808.xyz;
                    float3 _15789 = _15814.xyz;
                    float3 _15796 = _15820.xyz;
                    float3 _15802 = float3(dot(_15782, in.m_3602) + _15808.w, dot(_15789, in.m_3602) + _15814.w, dot(_15796, in.m_3602) + _15820.w);
                    float4 _15826 = as_type<float4>(_1315._m0[_15693 + 3]);
                    float _15704 = _15826.w;
                    float _23717;
                    do
                    {
                        float3 _15838 = _15826.xyz - abs(_15802);
                        float _15846 = fast::min(_15838.x, fast::min(_15838.y, _15838.z));
                        if (_15846 <= 0.0)
                        {
                            _23717 = 0.0;
                            break;
                        }
                        if (_15704 <= 0.0)
                        {
                            _23717 = 1.0;
                            break;
                        }
                        float _15858 = fast::min(_15846 / _15704, 1.0);
                        _23717 = (_15858 * _15858) * (3.0 - (2.0 * _15858));
                        break;
                    } while(false);
                    if (_23717 <= 0.0)
                    {
                        _24469 = _23782;
                        _24468 = _23716;
                        continue;
                    }
                    float4 _15873 = as_type<float4>(_1315._m0[_15693 + 4]);
                    float4 _15879 = as_type<float4>(_1315._m0[_15693 + 5]);
                    float3 _15902 = float3(dot(_15782, _4940), dot(_15789, _4940), dot(_15796, _4940));
                    float3 _23719;
                    if (_15873.w > 0.5)
                    {
                        float3 _15726 = _15873.xyz;
                        float3 _15932 = -_15726;
                        float3 _15934 = fast::clamp(_15802, _15932, _15726);
                        float3 _15944 = step(float3(9.9999999747524270787835121154785e-07), abs(_15902));
                        float3 _15954 = mix(float3(1000000015047466219876688855040.0), (mix(_15932, _15726, step(float3(0.0), _15902)) - _15934) / mix(float3(9.9999999747524270787835121154785e-07), _15902, _15944), _15944);
                        float3 _15970 = (_15934 + (_15902 * fast::max(fast::min(_15954.x, fast::min(_15954.y, _15954.z)), 0.0))) - _15879.xyz;
                        float3 _23718;
                        if (dot(_15970, _15970) > 9.9999999600419720025001879548654e-13)
                        {
                            _23718 = fast::normalize(_15970);
                        }
                        else
                        {
                            _23718 = _15902;
                        }
                        _23719 = _23718;
                    }
                    else
                    {
                        _23719 = _15902;
                    }
                    int _15987 = int(((device uint*)&_1315._m0[_15693 + 6])[0u]);
                    float2 _16037 = float2((precise::atan2(_23719.x, -_23719.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23719.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16003 = _23464 * 5.0;
                    int _16006 = min(int(_16003), 4);
                    int _16077 = _15987 + _1387[_16006].x;
                    float2 _16084 = (_16037 * float2(_1387[_16006].yz)) - float2(0.5);
                    float2 _16086 = floor(_16084);
                    float2 _16089 = _16084 - _16086;
                    int _16092 = int(_16086.x);
                    int _16095 = int(_16086.y);
                    int _23720;
                    if (_16092 < 0)
                    {
                        _23720 = _16092 + _1387[_16006].y;
                    }
                    else
                    {
                        _23720 = _16092;
                    }
                    int _23721;
                    if (_23720 >= _1387[_16006].y)
                    {
                        _23721 = _23720 - _1387[_16006].y;
                    }
                    else
                    {
                        _23721 = _23720;
                    }
                    int _16115 = _23721 + 1;
                    int _24608 = (_16115 == _1387[_16006].y) ? 0 : _16115;
                    int _16183 = _16077 + (max(_16095, 0) * _1387[_16006].y);
                    int _16185 = _16183 + _23721;
                    int _16187 = _16185 >> 1;
                    uint2 _23727;
                    if ((_16185 & 1) == 0)
                    {
                        _23727 = _1315._m0[_16187].xy;
                    }
                    else
                    {
                        _23727 = _1315._m0[_16187].zw;
                    }
                    int _16223 = _16183 + _24608;
                    int _16225 = _16223 >> 1;
                    uint2 _23729;
                    if ((_16223 & 1) == 0)
                    {
                        _23729 = _1315._m0[_16225].xy;
                    }
                    else
                    {
                        _23729 = _1315._m0[_16225].zw;
                    }
                    int _16259 = _16077 + (min((_16095 + 1), (_1387[_16006].z - 1)) * _1387[_16006].y);
                    int _16261 = _16259 + _23721;
                    int _16263 = _16261 >> 1;
                    uint2 _23732;
                    if ((_16261 & 1) == 0)
                    {
                        _23732 = _1315._m0[_16263].xy;
                    }
                    else
                    {
                        _23732 = _1315._m0[_16263].zw;
                    }
                    int _16299 = _16259 + _24608;
                    int _16301 = _16299 >> 1;
                    uint2 _23733;
                    if ((_16299 & 1) == 0)
                    {
                        _23733 = _1315._m0[_16301].xy;
                    }
                    else
                    {
                        _23733 = _1315._m0[_16301].zw;
                    }
                    float3 _16161 = float3(_16089.x);
                    int _16012 = _16006 + 1;
                    int _16364 = _15987 + _1387[_16012].x;
                    float2 _16371 = (_16037 * float2(_1387[_16012].yz)) - float2(0.5);
                    float2 _16373 = floor(_16371);
                    float2 _16376 = _16371 - _16373;
                    int _16379 = int(_16373.x);
                    int _16382 = int(_16373.y);
                    int _23734;
                    if (_16379 < 0)
                    {
                        _23734 = _16379 + _1387[_16012].y;
                    }
                    else
                    {
                        _23734 = _16379;
                    }
                    int _23735;
                    if (_23734 >= _1387[_16012].y)
                    {
                        _23735 = _23734 - _1387[_16012].y;
                    }
                    else
                    {
                        _23735 = _23734;
                    }
                    int _16402 = _23735 + 1;
                    int _24609 = (_16402 == _1387[_16012].y) ? 0 : _16402;
                    int _16470 = _16364 + (max(_16382, 0) * _1387[_16012].y);
                    int _16472 = _16470 + _23735;
                    int _16474 = _16472 >> 1;
                    uint2 _23741;
                    if ((_16472 & 1) == 0)
                    {
                        _23741 = _1315._m0[_16474].xy;
                    }
                    else
                    {
                        _23741 = _1315._m0[_16474].zw;
                    }
                    int _16510 = _16470 + _24609;
                    int _16512 = _16510 >> 1;
                    uint2 _23743;
                    if ((_16510 & 1) == 0)
                    {
                        _23743 = _1315._m0[_16512].xy;
                    }
                    else
                    {
                        _23743 = _1315._m0[_16512].zw;
                    }
                    int _16546 = _16364 + (min((_16382 + 1), (_1387[_16012].z - 1)) * _1387[_16012].y);
                    int _16548 = _16546 + _23735;
                    int _16550 = _16548 >> 1;
                    uint2 _23746;
                    if ((_16548 & 1) == 0)
                    {
                        _23746 = _1315._m0[_16550].xy;
                    }
                    else
                    {
                        _23746 = _1315._m0[_16550].zw;
                    }
                    int _16586 = _16546 + _24609;
                    int _16588 = _16586 >> 1;
                    uint2 _23747;
                    if ((_16586 & 1) == 0)
                    {
                        _23747 = _1315._m0[_16588].xy;
                    }
                    else
                    {
                        _23747 = _1315._m0[_16588].zw;
                    }
                    float3 _16448 = float3(_16376.x);
                    float3 _15742 = mix(mix(mix(float3(float2(as_type<half2>(_23727.x)), float2(as_type<half2>(_23727.y)).x), float3(float2(as_type<half2>(_23729.x)), float2(as_type<half2>(_23729.y)).x), _16161), mix(float3(float2(as_type<half2>(_23732.x)), float2(as_type<half2>(_23732.y)).x), float3(float2(as_type<half2>(_23733.x)), float2(as_type<half2>(_23733.y)).x), _16161), float3(_16089.y)), mix(mix(float3(float2(as_type<half2>(_23741.x)), float2(as_type<half2>(_23741.y)).x), float3(float2(as_type<half2>(_23743.x)), float2(as_type<half2>(_23743.y)).x), _16448), mix(float3(float2(as_type<half2>(_23746.x)), float2(as_type<half2>(_23746.y)).x), float3(float2(as_type<half2>(_23747.x)), float2(as_type<half2>(_23747.y)).x), _16448), float3(_16376.y)), float3(_16003 - float(_16006))) * _15879.w;
                    float _15746 = _23717 * (1.0 - _23716);
                    _24469 = _23782 + (_15742 * _15746);
                    _24468 = _23716 + _15746;
                }
                float3 _15764 = _23782 + (_23700 * (1.0 - _23716));
                bool _4957;
                if (_4355)
                {
                    _4957 = _317._m33.z > 0.5;
                }
                else
                {
                    _4957 = _4355;
                }
                float3 _23892;
                if (_4957)
                {
                    float3 _23858;
                    do
                    {
                        float _16673 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4320, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23464));
                        if (_16673 <= 0.0)
                        {
                            _23858 = _15764;
                            break;
                        }
                        float4 _16698 = _317._m30 * float4(in.m_3602 + ((_23492 - (_317._m31.xyz * dot(_23492, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16711 = ((float2(_16698.x, -_16698.y) / float2(_16698.w)) * 0.5) + float2(0.5);
                        float _16715 = _317._m32.z * _23464;
                        float3 _23856;
                        float _23857;
                        _23857 = 0.0;
                        _23856 = float3(0.0);
                        for (int _23855 = 0; _23855 < 12; )
                        {
                            float _16722 = float(_23855);
                            float _16730 = _16722 * 2.3999631404876708984375;
                            float2 _16742 = _16711 + (float2(cos(_16730) * _317._m33.y, sin(_16730)) * (sqrt((_16722 + 0.5) * 0.083333335816860198974609375) * _16715));
                            float2 _16747 = fast::min(_16742, float2(1.0) - _16742);
                            float _16753 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16747.x, _16747.y));
                            float4 _16761 = _3916.sample(_2567, fast::clamp(_16742, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16763 = _16761.xyz;
                            _23857 += (_16761.w * _16753);
                            _23856 += ((_16763 / (float3(1.0) - fast::min(_16763, float3(0.99500000476837158203125)))) * _16753);
                            _23855++;
                            continue;
                        }
                        _23858 = mix(_15764, (_23856 * float3(0.083333335816860198974609375)) + (_15764 * (1.0 - (_23857 * 0.083333335816860198974609375))), float3(_16673));
                        break;
                    } while(false);
                    _23892 = _23858;
                }
                else
                {
                    _23892 = _15764;
                }
                _23891 = _23892;
            }
            else
            {
                _23891 = _23622;
            }
            _24128 = _4875 + (((_4864 * (_23663 - _23613)) + (_4859 * (_23891 - _23622))) * _23641);
        }
        else
        {
            _24128 = _4875;
        }
        float3 _24198;
        if (_317._m13.w > 0.5)
        {
            float2 _16827 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16855 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16827.y) * _317._m13.x) + _16827.x);
            uint _16857 = _16855 >> uint(2);
            uint _16859 = _16855 & 3u;
            uint _16863 = _3731._m0[_16857][_16859] & 65535u;
            uint _16865 = _3731._m0[_16857][_16859] >> uint(16);
            float3 _24127;
            _24127 = _24128;
            float3 _5086;
            spvUnsafeArray<float2, 3> _17273;
            spvUnsafeArray<float2, 3> _17274;
            spvUnsafeArray<float2, 3> _17486;
            spvUnsafeArray<float2, 3> _17487;
            for (uint _23993 = _16863; _23993 < (_16863 + _16865); _24127 = _5086, _23993++)
            {
                uint _16871 = _23993 / 3u;
                uint _16884 = (_3752._m0[_16871 >> uint(2)][_16871 & 3u] >> ((_23993 - (_16871 * 3u)) * 10u)) & 1023u;
                float3 _16901 = _3595._m0[_16884].xyz - in.m_3602;
                float _16904 = dot(_16901, _16901);
                float _16908 = _16904 * _3595._m0[_16884].w;
                float _16913 = fast::clamp(1.0 - (_16908 * _16908), 0.0, 1.0);
                float3 _16918 = _16901 * rsqrt(fast::max(_16904, 9.9999999392252902907785028219223e-09));
                float _16936 = fast::clamp((dot(-_16918, _3637._m0[_16884].xyz) * _3629._m0[_16884].w) + _3637._m0[_16884].w, 0.0, 1.0);
                float3 _16949 = _3629._m0[_16884].xyz * ((((_16913 * _16913) * _16936) * _16936) / fast::max(_16904, 9.9999997473787516355514526367188e-05));
                float3 _24125;
                if (_4325)
                {
                    float _24020;
                    do
                    {
                        uint _16985 = uint(_317._m21.z);
                        if (_16884 < _16985)
                        {
                            float _17007 = _317._m26[_16884].z * fast::max((_317._m15[_16884] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _17031 = _317._m15[_16884] * float4((in.m_3602 + (_4320 * (_17007 * _317._m25.x))) + (_16918 * (_17007 * _317._m25.y)), 1.0);
                            float _17033 = _17031.w;
                            if (_17033 <= 0.0)
                            {
                                _24020 = 1.0;
                                break;
                            }
                            float3 _17042 = _17031.xyz / float3(_17033);
                            float _17044 = _17042.x;
                            bool _17045 = _17044 < 0.0;
                            bool _17052;
                            if (!_17045)
                            {
                                _17052 = _17044 > 1.0;
                            }
                            else
                            {
                                _17052 = _17045;
                            }
                            bool _17059;
                            if (!_17052)
                            {
                                _17059 = _17042.y < 0.0;
                            }
                            else
                            {
                                _17059 = _17052;
                            }
                            bool _17066;
                            if (!_17059)
                            {
                                _17066 = _17042.y > 1.0;
                            }
                            else
                            {
                                _17066 = _17059;
                            }
                            bool _17073;
                            if (!_17066)
                            {
                                _17073 = _17042.z > 1.0;
                            }
                            else
                            {
                                _17073 = _17066;
                            }
                            if (_17073)
                            {
                                _24020 = 1.0;
                                break;
                            }
                            float _17079 = _17042.z;
                            float2 _17245 = _317._m22.xy * 0.5;
                            float2 _17250 = _317._m26[_16884].xy + (_17042.xy * _317._m23.zw);
                            float4 _17263 = float4(_317._m26[_16884].xy + _17245, (_317._m26[_16884].xy + _317._m23.zw) - _17245);
                            float _24019;
                            do
                            {
                                int _17289 = int(_317._m22.z);
                                if (_17289 <= 0)
                                {
                                    float2 _17299 = fast::clamp(_17250, _17263.xy, _17263.zw);
                                    _24019 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17299, _17079).xy, _17079);
                                    break;
                                }
                                float2 _17312 = (_17250 / _317._m22.xy) + float2(0.5);
                                float2 _17313 = floor(_17312);
                                float2 _17318 = _17312 - _17313;
                                float2 _17321 = _17313 - float2(0.5);
                                bool _17325 = _17289 == 1;
                                if (_17325)
                                {
                                    float2 _17328 = _17318 * 2.0;
                                    _17273[0] = float2(3.0) - _17328;
                                    _17273[1] = float2(1.0) + _17328;
                                    _17274[0] = ((float2(2.0) - _17318) / _17273[0]) - float2(1.0);
                                    _17274[1] = (_17318 / _17273[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17355 = _17318 * 3.0;
                                    _17273[0] = float2(4.0) - _17355;
                                    _17273[1] = float2(7.0);
                                    _17273[2] = float2(1.0) + _17355;
                                    _17274[0] = ((float2(3.0) - (_17318 * 2.0)) / _17273[0]) - float2(2.0);
                                    _17274[1] = (float2(3.0) + _17318) / _17273[1];
                                    _17274[2] = (_17318 / _17273[2]) + float2(2.0);
                                }
                                int _24611 = _17325 ? 2 : 3;
                                int _24009;
                                float _24012;
                                _24012 = 0.0;
                                _24009 = 0;
                                float _24018;
                                for (; _24009 < _24611; _24012 = _24018, _24009++)
                                {
                                    _24018 = _24012;
                                    for (int _24015 = 0; _24015 < _24611; )
                                    {
                                        _24018 += ((_17273[_24015].x * _17273[_24009].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17321 + float2(_17274[_24015].x, _17274[_24009].y)), _17263.xy, _17263.zw), _17079).xy, _17079));
                                        _24015++;
                                        continue;
                                    }
                                }
                                _24019 = _24012 * (_17325 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24020 = _24019;
                            break;
                        }
                        uint _17089 = _16884 - _16985;
                        if (_17089 >= uint(_317._m21.w))
                        {
                            _24020 = 1.0;
                            break;
                        }
                        float _17110 = _317._m27[_17089].w * length(in.m_3602 - _317._m27[_17089].xyz);
                        float3 _17128 = ((in.m_3602 + (_4320 * (_17110 * _317._m25.x))) + (_16918 * (_17110 * _317._m25.y))) - _317._m27[_17089].xyz;
                        float3 _17130 = abs(_17128);
                        float _17132 = _17130.x;
                        float _17134 = _17130.y;
                        bool _17135 = _17132 >= _17134;
                        bool _17143;
                        if (_17135)
                        {
                            _17143 = _17132 >= _17130.z;
                        }
                        else
                        {
                            _17143 = _17135;
                        }
                        float _23994;
                        int _23996;
                        if (_17143)
                        {
                            _23996 = (_17128.x > 0.0) ? 0 : 1;
                            _23994 = _17132;
                        }
                        else
                        {
                            float _17155 = _17130.z;
                            bool _17156 = _17134 >= _17155;
                            int _23997;
                            if (_17156)
                            {
                                _23997 = (_17128.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _23997 = (_17128.z > 0.0) ? 4 : 5;
                            }
                            _23996 = _23997;
                            _23994 = _17156 ? _17134 : _17155;
                        }
                        if (_23994 <= 0.0)
                        {
                            _24020 = 1.0;
                            break;
                        }
                        float2 _17193 = float2(dot(_17128, _995[_23996]), dot(_17128, _1004[_23996])) / float2(_23994 * _317._m24.z);
                        float _17200 = _317._m28[_17089].z + (_317._m28[_17089].w / _23994);
                        if (_17200 > 1.0)
                        {
                            _24020 = 1.0;
                            break;
                        }
                        float2 _17218 = _317._m28[_17089].xy + (float2(float(spvSMod(_23996, 3)), float(_23996 / 3)) * _317._m24.xy);
                        float2 _17458 = _317._m22.xy * 0.5;
                        float2 _17463 = _17218 + (float2(0.5 + (0.5 * _17193.x), 0.5 - (0.5 * _17193.y)) * _317._m24.xy);
                        float4 _17476 = float4(_17218 + _17458, (_17218 + _317._m24.xy) - _17458);
                        float _24008;
                        do
                        {
                            int _17502 = int(_317._m22.z);
                            if (_17502 <= 0)
                            {
                                _24008 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17463, _17476.xy, _17476.zw), _17200).xy, _17200);
                                break;
                            }
                            float2 _17525 = (_17463 / _317._m22.xy) + float2(0.5);
                            float2 _17526 = floor(_17525);
                            float2 _17531 = _17525 - _17526;
                            float2 _17534 = _17526 - float2(0.5);
                            bool _17538 = _17502 == 1;
                            if (_17538)
                            {
                                float2 _17541 = _17531 * 2.0;
                                _17486[0] = float2(3.0) - _17541;
                                _17486[1] = float2(1.0) + _17541;
                                _17487[0] = ((float2(2.0) - _17531) / _17486[0]) - float2(1.0);
                                _17487[1] = (_17531 / _17486[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17568 = _17531 * 3.0;
                                _17486[0] = float2(4.0) - _17568;
                                _17486[1] = float2(7.0);
                                _17486[2] = float2(1.0) + _17568;
                                _17487[0] = ((float2(3.0) - (_17531 * 2.0)) / _17486[0]) - float2(2.0);
                                _17487[1] = (float2(3.0) + _17531) / _17486[1];
                                _17487[2] = (_17531 / _17486[2]) + float2(2.0);
                            }
                            int _24614 = _17538 ? 2 : 3;
                            int _23998;
                            float _24001;
                            _24001 = 0.0;
                            _23998 = 0;
                            float _24007;
                            for (; _23998 < _24614; _24001 = _24007, _23998++)
                            {
                                _24007 = _24001;
                                for (int _24004 = 0; _24004 < _24614; )
                                {
                                    _24007 += ((_17486[_24004].x * _17486[_23998].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17534 + float2(_17487[_24004].x, _17487[_23998].y)), _17476.xy, _17476.zw), _17200).xy, _17200));
                                    _24004++;
                                    continue;
                                }
                            }
                            _24008 = _24001 * (_17538 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24020 = _24008;
                        break;
                    } while(false);
                    _24125 = _16949 * _24020;
                }
                else
                {
                    _24125 = _16949;
                }
                float3 _5038 = fast::normalize(_16918 + _4309);
                float _5043 = fast::clamp(dot(_23492, _16918), 0.0, 1.0);
                float _5048 = fast::clamp(dot(_23492, _5038), 0.0, 1.0);
                float3 _17673 = _4651 + (_11693 * powr(1.0 - fast::clamp(dot(_4309, _5038), 0.0, 1.0), 5.0));
                float _17687 = ((_5048 * _5048) * _11708) + 1.0;
                _5086 = _24127 + (((((float3(1.0) - _17673) * _4645) + ((_17673 * ((_11703 / ((3.1415927410125732421875 * _17687) * _17687)) * (0.5 / fast::max((_5043 * _11734) + (_23528 * sqrt(((_5043 * _5043) * _11730) + _11703)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5043) * _24125);
            }
            _24198 = _24127;
        }
        else
        {
            _24198 = _24128;
        }
        _24194 = _24198;
    }
    float4 _5103 = _5098.sample(_2567, _3983);
    float _5121 = -length(_4308);
    float _24280;
    if (_317._m9.w != 0.0)
    {
        float _5145 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _24277;
        if (abs(_5145) < 9.9999997473787516355514526367188e-05)
        {
            _24277 = 1.0 - (0.5 * _5145);
        }
        else
        {
            _24277 = (1.0 - exp(fast::min(-_5145, 60.0))) / _5145;
        }
        _24280 = 1.0 - exp((_5121 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _24277);
    }
    else
    {
        _24280 = 1.0 - exp(_5121 * _317._m7.w);
    }
    float3 _24327;
    if (_317._m34.z > 0.5)
    {
        float3 _24291;
        if (_317._m29.x > 0.5)
        {
            float _17786 = (_317._m29.z * _23492.x) - (_317._m29.w * _23492.z);
            float _17799 = (_317._m29.w * _23492.x) + (_317._m29.z * _23492.z);
            float _17817 = 1.09254801273345947265625 * _17786;
            spvUnsafeArray<float, 9> _20802 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23492.y, 0.48860299587249755859375 * _17799, 0.48860299587249755859375 * _17786, _17817 * _23492.y, (1.09254801273345947265625 * _23492.y) * _17799, 0.3153919875621795654296875 * (((3.0 * _17799) * _17799) - 1.0), _17817 * _17799, 0.546274006366729736328125 * ((_17786 * _17786) - (_23492.y * _23492.y)) });
            spvUnsafeArray<float, 9> _17731 = _20802;
            float3 _24290;
            _24290 = float3(0.0);
            for (int _24289 = 0; _24289 < 9; )
            {
                _24290 += (_2565.read(uint2((int2(496, 256) + int2(_24289, 0))), 0).xyz * _17731[_24289]);
                _24289++;
                continue;
            }
            _24291 = fast::max(_24290, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24291 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23492.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _24296;
        if (_317._m34.y > 0.5)
        {
            int _17994 = int(_317._m34.y);
            int _17997 = int(_317._m34.x);
            float3 _24295;
            _24295 = _24291;
            float3 _24498;
            for (int _24294 = 0; _24294 < _17994; _24295 = _24498, _24294++)
            {
                int _18009 = 8 * (_17997 + _24294);
                float4 _18218 = as_type<float4>(_1315._m0[_18009 + 3]);
                float4 _18262 = as_type<float4>(_1315._m0[_18009]);
                float4 _18268 = as_type<float4>(_1315._m0[_18009 + 1]);
                float4 _18274 = as_type<float4>(_1315._m0[_18009 + 2]);
                float3 _18236 = _18262.xyz;
                float _18240 = _18262.w;
                float3 _18243 = _18268.xyz;
                float _18247 = _18268.w;
                float3 _18250 = _18274.xyz;
                float _18254 = _18274.w;
                float3 _18256 = float3(dot(_18236, in.m_3602) + _18240, dot(_18243, in.m_3602) + _18247, dot(_18250, in.m_3602) + _18254);
                float3 _18018 = _18218.xyz;
                float _18020 = _18218.w;
                float _24330;
                do
                {
                    float3 _18286 = _18018 - abs(_18256);
                    float _18294 = fast::min(_18286.x, fast::min(_18286.y, _18286.z));
                    if (_18294 <= 0.0)
                    {
                        _24330 = 0.0;
                        break;
                    }
                    if (_18020 <= 0.0)
                    {
                        _24330 = 1.0;
                        break;
                    }
                    float _18306 = fast::min(_18294 / _18020, 1.0);
                    _24330 = (_18306 * _18306) * (3.0 - (2.0 * _18306));
                    break;
                } while(false);
                if (_24330 <= 0.0)
                {
                    _24498 = _24295;
                    continue;
                }
                float3 _18029 = as_type<float4>(_1315._m0[_18009 + 4]).xyz;
                float4 _18327 = as_type<float4>(_1315._m0[_18009 + 5]);
                int _18333 = int(((device uint*)&_1315._m0[_18009 + 6])[0u]);
                float _18343 = dot(_18236, _23492);
                float _18349 = dot(_18243, _23492);
                float _18355 = dot(_18250, _23492);
                float3 _18356 = float3(_18343, _18349, _18355);
                float3 _18049 = (in.m_3602 + (_23492 * _18327.x)) + (_4309 * _18327.y);
                float3 _18068 = fast::clamp((((float3(dot(_18236, _18049) + _18240, dot(_18243, _18049) + _18247, dot(_18250, _18049) + _18254) + _18018) / fast::max(_18018 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18029) - float3(0.5), float3(0.0), _18029 - float3(1.0));
                int3 _18070 = int3(_18029);
                int3 _18077 = min(int3(_18068), max((_18070 - int3(2)), int3(0)));
                float3 _18081 = _18068 - float3(_18077);
                float _18436 = 0.48860299587249755859375 * _18349;
                float _18439 = 0.48860299587249755859375 * _18355;
                float _18442 = 0.48860299587249755859375 * _18343;
                float _18447 = 1.09254801273345947265625 * _18343;
                float _18450 = _18447 * _18349;
                float _18456 = (1.09254801273345947265625 * _18349) * _18355;
                float _18464 = 0.3153919875621795654296875 * (((3.0 * _18355) * _18355) - 1.0);
                float _18470 = _18447 * _18355;
                float _18484 = 0.546274006366729736328125 * ((_18343 * _18343) - (_18349 * _18349));
                int3 _18503 = _18070 - int3(1);
                int3 _18504 = min(_18077, _18503);
                int _18509 = _18070.x;
                int _18513 = _18070.y;
                int _18521 = _18333 + ((_18504.x + (_18509 * (_18504.y + (_18513 * _18504.z)))) * 4);
                float3 _18524 = float3(1.0) - _18081;
                float3 _18542 = (((((float3(_18504) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _18552 = dot(_18542 * rsqrt(fast::max(dot(_18542, _18542), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                float _18555 = _18524.x;
                float _18557 = _18524.y;
                float _18558 = _18555 * _18557;
                float _18560 = _18524.z;
                int _18584 = _18521 + 3;
                float _18570 = ((_18558 * _18560) * ((0.25 * (_18552 * _18552)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18584])[1u])).y > 0.5);
                int _18614 = _18521 + 1;
                int _18618 = _18521 + 2;
                float2 _18630 = float2(as_type<half2>(_1315._m0[_18521].y));
                float2 _18639 = float2(as_type<half2>(_1315._m0[_18614].x));
                float2 _18648 = float2(as_type<half2>(_1315._m0[_18614].w));
                float2 _18657 = float2(as_type<half2>(_1315._m0[_18618].z));
                float3 _18745 = (((((((float3(float2(as_type<half2>(_1315._m0[_18521].x)), _18630.x) * 0.2820949852466583251953125) + (float3(_18630.y, float2(as_type<half2>(_1315._m0[_18521].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_18521].w)), _18639.x) * _18439)) + (float3(_18639.y, float2(as_type<half2>(_1315._m0[_18614].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_18614].z)), _18648.x) * _18450)) + (float3(_18648.y, float2(as_type<half2>(_1315._m0[_18618].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_18618].y)), _18657.x) * _18464)) + (float3(_18657.y, float2(as_type<half2>(_1315._m0[_18618].w))) * _18470);
                int3 _18773 = min((_18077 + int3(1, 0, 0)), _18503);
                int _18790 = _18333 + ((_18773.x + (_18509 * (_18773.y + (_18513 * _18773.z)))) * 4);
                float3 _18811 = (((((float3(_18773) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _18821 = dot(_18811 * rsqrt(fast::max(dot(_18811, _18811), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                float _18827 = _18081.x * _18557;
                int _18853 = _18790 + 3;
                float _18839 = ((_18827 * _18560) * ((0.25 * (_18821 * _18821)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18853])[1u])).y > 0.5);
                int _18883 = _18790 + 1;
                int _18887 = _18790 + 2;
                float2 _18899 = float2(as_type<half2>(_1315._m0[_18790].y));
                float2 _18908 = float2(as_type<half2>(_1315._m0[_18883].x));
                float2 _18917 = float2(as_type<half2>(_1315._m0[_18883].w));
                float2 _18926 = float2(as_type<half2>(_1315._m0[_18887].z));
                float3 _19014 = (((((((float3(float2(as_type<half2>(_1315._m0[_18790].x)), _18899.x) * 0.2820949852466583251953125) + (float3(_18899.y, float2(as_type<half2>(_1315._m0[_18790].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_18790].w)), _18908.x) * _18439)) + (float3(_18908.y, float2(as_type<half2>(_1315._m0[_18883].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_18883].z)), _18917.x) * _18450)) + (float3(_18917.y, float2(as_type<half2>(_1315._m0[_18887].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_18887].y)), _18926.x) * _18464)) + (float3(_18926.y, float2(as_type<half2>(_1315._m0[_18887].w))) * _18470);
                int3 _19042 = min((_18077 + int3(0, 1, 0)), _18503);
                int _19059 = _18333 + ((_19042.x + (_18509 * (_19042.y + (_18513 * _19042.z)))) * 4);
                float3 _19080 = (((((float3(_19042) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _19090 = dot(_19080 * rsqrt(fast::max(dot(_19080, _19080), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                float _19096 = _18555 * _18081.y;
                int _19122 = _19059 + 3;
                float _19108 = ((_19096 * _18560) * ((0.25 * (_19090 * _19090)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19122])[1u])).y > 0.5);
                int _19152 = _19059 + 1;
                int _19156 = _19059 + 2;
                float2 _19168 = float2(as_type<half2>(_1315._m0[_19059].y));
                float2 _19177 = float2(as_type<half2>(_1315._m0[_19152].x));
                float2 _19186 = float2(as_type<half2>(_1315._m0[_19152].w));
                float2 _19195 = float2(as_type<half2>(_1315._m0[_19156].z));
                float3 _19283 = (((((((float3(float2(as_type<half2>(_1315._m0[_19059].x)), _19168.x) * 0.2820949852466583251953125) + (float3(_19168.y, float2(as_type<half2>(_1315._m0[_19059].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_19059].w)), _19177.x) * _18439)) + (float3(_19177.y, float2(as_type<half2>(_1315._m0[_19152].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_19152].z)), _19186.x) * _18450)) + (float3(_19186.y, float2(as_type<half2>(_1315._m0[_19156].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_19156].y)), _19195.x) * _18464)) + (float3(_19195.y, float2(as_type<half2>(_1315._m0[_19156].w))) * _18470);
                int3 _19311 = min((_18077 + int3(1, 1, 0)), _18503);
                int _19328 = _18333 + ((_19311.x + (_18509 * (_19311.y + (_18513 * _19311.z)))) * 4);
                float3 _19349 = (((((float3(_19311) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _19359 = dot(_19349 * rsqrt(fast::max(dot(_19349, _19349), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                float _19365 = _18081.x * _18081.y;
                int _19391 = _19328 + 3;
                float _19377 = ((_19365 * _18560) * ((0.25 * (_19359 * _19359)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19391])[1u])).y > 0.5);
                int _19421 = _19328 + 1;
                int _19425 = _19328 + 2;
                float2 _19437 = float2(as_type<half2>(_1315._m0[_19328].y));
                float2 _19446 = float2(as_type<half2>(_1315._m0[_19421].x));
                float2 _19455 = float2(as_type<half2>(_1315._m0[_19421].w));
                float2 _19464 = float2(as_type<half2>(_1315._m0[_19425].z));
                float3 _19552 = (((((((float3(float2(as_type<half2>(_1315._m0[_19328].x)), _19437.x) * 0.2820949852466583251953125) + (float3(_19437.y, float2(as_type<half2>(_1315._m0[_19328].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_19328].w)), _19446.x) * _18439)) + (float3(_19446.y, float2(as_type<half2>(_1315._m0[_19421].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_19421].z)), _19455.x) * _18450)) + (float3(_19455.y, float2(as_type<half2>(_1315._m0[_19425].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_19425].y)), _19464.x) * _18464)) + (float3(_19464.y, float2(as_type<half2>(_1315._m0[_19425].w))) * _18470);
                int3 _19580 = min((_18077 + int3(0, 0, 1)), _18503);
                int _19597 = _18333 + ((_19580.x + (_18509 * (_19580.y + (_18513 * _19580.z)))) * 4);
                float3 _19618 = (((((float3(_19580) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _19628 = dot(_19618 * rsqrt(fast::max(dot(_19618, _19618), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                int _19660 = _19597 + 3;
                float _19646 = ((_18558 * _18081.z) * ((0.25 * (_19628 * _19628)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19660])[1u])).y > 0.5);
                int _19690 = _19597 + 1;
                int _19694 = _19597 + 2;
                float2 _19706 = float2(as_type<half2>(_1315._m0[_19597].y));
                float2 _19715 = float2(as_type<half2>(_1315._m0[_19690].x));
                float2 _19724 = float2(as_type<half2>(_1315._m0[_19690].w));
                float2 _19733 = float2(as_type<half2>(_1315._m0[_19694].z));
                float3 _19821 = (((((((float3(float2(as_type<half2>(_1315._m0[_19597].x)), _19706.x) * 0.2820949852466583251953125) + (float3(_19706.y, float2(as_type<half2>(_1315._m0[_19597].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_19597].w)), _19715.x) * _18439)) + (float3(_19715.y, float2(as_type<half2>(_1315._m0[_19690].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_19690].z)), _19724.x) * _18450)) + (float3(_19724.y, float2(as_type<half2>(_1315._m0[_19694].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_19694].y)), _19733.x) * _18464)) + (float3(_19733.y, float2(as_type<half2>(_1315._m0[_19694].w))) * _18470);
                float4 _18148 = (((float4((_18745 + (float3(float2(as_type<half2>(_1315._m0[_18584].x)), float2(as_type<half2>(_1315._m0[_18584].y)).x) * _18484)) * _18570, _18570) + float4((_19014 + (float3(float2(as_type<half2>(_1315._m0[_18853].x)), float2(as_type<half2>(_1315._m0[_18853].y)).x) * _18484)) * _18839, _18839)) + float4((_19283 + (float3(float2(as_type<half2>(_1315._m0[_19122].x)), float2(as_type<half2>(_1315._m0[_19122].y)).x) * _18484)) * _19108, _19108)) + float4((_19552 + (float3(float2(as_type<half2>(_1315._m0[_19391].x)), float2(as_type<half2>(_1315._m0[_19391].y)).x) * _18484)) * _19377, _19377)) + float4((_19821 + (float3(float2(as_type<half2>(_1315._m0[_19660].x)), float2(as_type<half2>(_1315._m0[_19660].y)).x) * _18484)) * _19646, _19646);
                int3 _19849 = min((_18077 + int3(1, 0, 1)), _18503);
                int _19866 = _18333 + ((_19849.x + (_18509 * (_19849.y + (_18513 * _19849.z)))) * 4);
                float3 _19887 = (((((float3(_19849) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _19897 = dot(_19887 * rsqrt(fast::max(dot(_19887, _19887), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                int _19929 = _19866 + 3;
                float _19915 = ((_18827 * _18081.z) * ((0.25 * (_19897 * _19897)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19929])[1u])).y > 0.5);
                int _19959 = _19866 + 1;
                int _19963 = _19866 + 2;
                float2 _19975 = float2(as_type<half2>(_1315._m0[_19866].y));
                float2 _19984 = float2(as_type<half2>(_1315._m0[_19959].x));
                float2 _19993 = float2(as_type<half2>(_1315._m0[_19959].w));
                float2 _20002 = float2(as_type<half2>(_1315._m0[_19963].z));
                float3 _20090 = (((((((float3(float2(as_type<half2>(_1315._m0[_19866].x)), _19975.x) * 0.2820949852466583251953125) + (float3(_19975.y, float2(as_type<half2>(_1315._m0[_19866].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_19866].w)), _19984.x) * _18439)) + (float3(_19984.y, float2(as_type<half2>(_1315._m0[_19959].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_19959].z)), _19993.x) * _18450)) + (float3(_19993.y, float2(as_type<half2>(_1315._m0[_19963].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_19963].y)), _20002.x) * _18464)) + (float3(_20002.y, float2(as_type<half2>(_1315._m0[_19963].w))) * _18470);
                int3 _20118 = min((_18077 + int3(0, 1, 1)), _18503);
                int _20135 = _18333 + ((_20118.x + (_18509 * (_20118.y + (_18513 * _20118.z)))) * 4);
                float3 _20156 = (((((float3(_20118) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _20166 = dot(_20156 * rsqrt(fast::max(dot(_20156, _20156), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                int _20198 = _20135 + 3;
                float _20184 = ((_19096 * _18081.z) * ((0.25 * (_20166 * _20166)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20198])[1u])).y > 0.5);
                int _20228 = _20135 + 1;
                int _20232 = _20135 + 2;
                float2 _20244 = float2(as_type<half2>(_1315._m0[_20135].y));
                float2 _20253 = float2(as_type<half2>(_1315._m0[_20228].x));
                float2 _20262 = float2(as_type<half2>(_1315._m0[_20228].w));
                float2 _20271 = float2(as_type<half2>(_1315._m0[_20232].z));
                float3 _20359 = (((((((float3(float2(as_type<half2>(_1315._m0[_20135].x)), _20244.x) * 0.2820949852466583251953125) + (float3(_20244.y, float2(as_type<half2>(_1315._m0[_20135].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_20135].w)), _20253.x) * _18439)) + (float3(_20253.y, float2(as_type<half2>(_1315._m0[_20228].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_20228].z)), _20262.x) * _18450)) + (float3(_20262.y, float2(as_type<half2>(_1315._m0[_20232].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_20232].y)), _20271.x) * _18464)) + (float3(_20271.y, float2(as_type<half2>(_1315._m0[_20232].w))) * _18470);
                int3 _20387 = min((_18077 + int3(1)), _18503);
                int _20404 = _18333 + ((_20387.x + (_18509 * (_20387.y + (_18513 * _20387.z)))) * 4);
                float3 _20425 = (((((float3(_20387) + float3(0.5)) / _18029) * _18018) * 2.0) - _18018) - _18256;
                float _20435 = dot(_20425 * rsqrt(fast::max(dot(_20425, _20425), 1.0000000133514319600180897396058e-10)), _18356) + 1.0;
                int _20467 = _20404 + 3;
                float _20453 = ((_19365 * _18081.z) * ((0.25 * (_20435 * _20435)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20467])[1u])).y > 0.5);
                int _20497 = _20404 + 1;
                int _20501 = _20404 + 2;
                float2 _20513 = float2(as_type<half2>(_1315._m0[_20404].y));
                float2 _20522 = float2(as_type<half2>(_1315._m0[_20497].x));
                float2 _20531 = float2(as_type<half2>(_1315._m0[_20497].w));
                float2 _20540 = float2(as_type<half2>(_1315._m0[_20501].z));
                float3 _20628 = (((((((float3(float2(as_type<half2>(_1315._m0[_20404].x)), _20513.x) * 0.2820949852466583251953125) + (float3(_20513.y, float2(as_type<half2>(_1315._m0[_20404].z))) * _18436)) + (float3(float2(as_type<half2>(_1315._m0[_20404].w)), _20522.x) * _18439)) + (float3(_20522.y, float2(as_type<half2>(_1315._m0[_20497].y))) * _18442)) + (float3(float2(as_type<half2>(_1315._m0[_20497].z)), _20531.x) * _18450)) + (float3(_20531.y, float2(as_type<half2>(_1315._m0[_20501].x))) * _18456)) + (float3(float2(as_type<half2>(_1315._m0[_20501].y)), _20540.x) * _18464)) + (float3(_20540.y, float2(as_type<half2>(_1315._m0[_20501].w))) * _18470);
                float4 _18187 = ((_18148 + float4((_20090 + (float3(float2(as_type<half2>(_1315._m0[_19929].x)), float2(as_type<half2>(_1315._m0[_19929].y)).x) * _18484)) * _19915, _19915)) + float4((_20359 + (float3(float2(as_type<half2>(_1315._m0[_20198].x)), float2(as_type<half2>(_1315._m0[_20198].y)).x) * _18484)) * _20184, _20184)) + float4((_20628 + (float3(float2(as_type<half2>(_1315._m0[_20467].x)), float2(as_type<half2>(_1315._m0[_20467].y)).x) * _18484)) * _20453, _20453);
                float _18191 = _18187.w;
                float3 _24499;
                if (_18191 > 9.9999997473787516355514526367188e-06)
                {
                    _24499 = mix(_24295, (fast::max(_18187.xyz, float3(0.0)) / float3(_18191)) * _18327.z, float3(_24330));
                }
                else
                {
                    _24499 = _24295;
                }
                _24498 = _24499;
            }
            _24296 = _24295;
        }
        else
        {
            _24296 = _24291;
        }
        _24327 = _24296 * _23641;
    }
    else
    {
        _24327 = mix(mix(_24194, _23473, float3(_2910._m1.y)) + ((_2910._m5.xyz * _5103.xyz) * (float3(1.0) + in.m_4322.yzw)), _317._m7.xyz, float3(_24280));
    }
    float3 _24328;
    if (_317._m33.w > 0.5)
    {
        _24328 = _24327 / (float3(1.0) + _24327);
    }
    else
    {
        _24328 = _24327;
    }
    out.m_5245 = float4(_24328, (in.m_4002.w * _2910._m0.w) * _22622.w);
    float2 _24329;
    do
    {
        if (in.m_5255.w <= 0.0)
        {
            _24329 = float2(0.0);
            break;
        }
        _24329 = ((in.m_5255.xy / float2(in.m_5255.w)) - (in.m_5254.xy / float2(in.m_5254.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5253 = _24329;
    return out;
}

