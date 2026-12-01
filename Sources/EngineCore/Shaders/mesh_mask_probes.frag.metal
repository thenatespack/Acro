// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c80142ad1b6c313d
// glsl-fnv1a64: 5c6be677d8a5c6fa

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

constant float3 _22482 = {};
constant float2 _22514 = {};
constant float4 _22526 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5149 [[color(0)]];
    float2 m_5157 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4250 [[user(locn5)]];
    float4 m_5158 [[user(locn6)]];
    float4 m_5159 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4502 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5002 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22455;
    float3 _22469;
    float3 _22486;
    float2 _22502;
    float4 _22518;
    float2 _22540;
    float4 _22557;
    float2 _22581;
    float4 _22600;
    if (_3987)
    {
        float3 _5259 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5265 = fast::max(abs(_5259) - float3(0.5), float3(0.0));
        float3 _5268 = _5265 * _5265;
        float3 _5280 = _5268 / float3(fast::max((_5268.x + _5268.y) + _5268.z, 9.9999999392252902907785028219223e-09));
        float3 _5283 = in.m_3014 * _2910._m7.x;
        float3 _5285 = dfdx(in.m_3014);
        float3 _5287 = _5285 * _2910._m7.x;
        float3 _5289 = dfdy(in.m_3014);
        float3 _5291 = _5289 * _2910._m7.x;
        bool _5350 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22443;
        if (_5350)
        {
            _22443 = _5283.yz;
        }
        else
        {
            _22443 = float2(_5283.z, -_5283.y);
        }
        float2 _5299 = _22443 + _2910._m7.zw;
        bool _5367 = _2910._m7.y > 1.5;
        float2 _22444;
        if (_5367)
        {
            _22444 = _5283.zx;
        }
        else
        {
            _22444 = _5283.xz;
        }
        float2 _5304 = _22444 + _2910._m7.zw;
        float2 _22445;
        if (_5350)
        {
            _22445 = _5283.yx;
        }
        else
        {
            _22445 = float2(_5283.x, -_5283.y);
        }
        float2 _5309 = _22445 + _2910._m7.zw;
        float2 _22446;
        if (_5350)
        {
            _22446 = _5287.yz;
        }
        else
        {
            _22446 = float2(_5287.z, -_5287.y);
        }
        float2 _22447;
        if (_5350)
        {
            _22447 = _5291.yz;
        }
        else
        {
            _22447 = float2(_5291.z, -_5291.y);
        }
        float4 _5320 = float4(_22446, _22447);
        float2 _22448;
        if (_5367)
        {
            _22448 = _5287.zx;
        }
        else
        {
            _22448 = _5287.xz;
        }
        float2 _22449;
        if (_5367)
        {
            _22449 = _5291.zx;
        }
        else
        {
            _22449 = _5291.xz;
        }
        float4 _5331 = float4(_22448, _22449);
        float2 _22450;
        if (_5350)
        {
            _22450 = _5287.yx;
        }
        else
        {
            _22450 = float2(_5287.x, -_5287.y);
        }
        float2 _22451;
        if (_5350)
        {
            _22451 = _5291.yx;
        }
        else
        {
            _22451 = float2(_5291.x, -_5291.y);
        }
        float4 _5342 = float4(_22450, _22451);
        float _5506 = _5280.x;
        float4 _22452;
        if (_5506 > 0.0)
        {
            _22452 = _3993.sample(_2567, _5299, gradient2d(_5320.xy, _5320.zw)) * _5506;
        }
        else
        {
            _22452 = float4(0.0);
        }
        float _5525 = _5280.y;
        float4 _22453;
        if (_5525 > 0.0)
        {
            _22453 = _22452 + (_3993.sample(_2567, _5304, gradient2d(_5331.xy, _5331.zw)) * _5525);
        }
        else
        {
            _22453 = _22452;
        }
        float _5544 = _5280.z;
        float4 _22454;
        if (_5544 > 0.0)
        {
            _22454 = _22453 + (_3993.sample(_2567, _5309, gradient2d(_5342.xy, _5342.zw)) * _5544);
        }
        else
        {
            _22454 = _22453;
        }
        _22600 = _5342;
        _22581 = _5309;
        _22557 = _5331;
        _22540 = _5304;
        _22518 = _5320;
        _22502 = _5299;
        _22486 = _5280;
        _22469 = _5259;
        _22455 = _22454;
    }
    else
    {
        _22600 = _22526;
        _22581 = _22514;
        _22557 = _22526;
        _22540 = _22514;
        _22518 = _22526;
        _22502 = _22514;
        _22486 = _22482;
        _22469 = _22482;
        _22455 = _3993.sample(_2567, _3983);
    }
    float3 _4011 = (in.m_4002.xyz * _2910._m0.xyz) * _22455.xyz;
    if ((_2910._m0.w * _22455.w) < _2910._m6.x)
    {
        discard_fragment();
    }
    float3 _22458;
    if (_2910._m1.x > 0.5)
    {
        float2 _4045 = floor(in.m_3602.xz * float2(0.5));
        _22458 = _4011 * ((mod(abs(_4045.x + _4045.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22458 = _4011;
    }
    float3 _22712;
    float _23071;
    float2 _23122;
    if (_2910._m3.w > 0.5)
    {
        float3 _5621;
        float2 _5628;
        float _22456;
        do
        {
            float3 _5592 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5595 = floor(_5592 * float3(1.52587890625e-05));
            float3 _5600 = _5592 - (_5595 * 65536.0);
            float3 _5603 = floor(_5600 * float3(0.00390625));
            float3 _5611 = _5600 - (_5603 * 256.0);
            _5621 = (float3(_5611.x, _5603.x, _5595.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5628 = float2(_5611.y, _5603.y) * float2(0.0039215688593685626983642578125);
            float _5631 = _5595.y - 128.0;
            float _5637 = floor(_5631 * 0.03125) * 0.3333333432674407958984375;
            float3 _5643 = fast::normalize(in.m_2980);
            float _5647 = dot(_5643, in.m_2986.xyz);
            float _5659 = (_5647 / fast::max(length(in.m_2986.xyz - (_5643 * _5647)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5659) < (-2.0))
            {
                _22456 = 0.0;
                break;
            }
            float3 _5667 = in.m_3014 * (4.0 * exp2(mod(_5631, 32.0) * 0.3333333432674407958984375));
            float3 _5711 = floor(_5667);
            float3 _5714 = _5667 - _5711;
            float3 _5722 = (_5714 * _5714) * (float3(3.0) - (_5714 * 2.0));
            uint3 _5789 = uint3(int3(_5711));
            uint _5802 = (((_5789.x * 1597334677u) ^ (_5789.y * 3812015801u)) ^ (_5789.z * 2798796415u)) * 1597334677u;
            uint3 _5817 = uint3(int3(_5711 + float3(1.0, 0.0, 0.0)));
            uint _5830 = (((_5817.x * 1597334677u) ^ (_5817.y * 3812015801u)) ^ (_5817.z * 2798796415u)) * 1597334677u;
            float _5731 = _5722.x;
            uint3 _5845 = uint3(int3(_5711 + float3(0.0, 1.0, 0.0)));
            uint _5858 = (((_5845.x * 1597334677u) ^ (_5845.y * 3812015801u)) ^ (_5845.z * 2798796415u)) * 1597334677u;
            uint3 _5873 = uint3(int3(_5711 + float3(1.0, 1.0, 0.0)));
            uint _5886 = (((_5873.x * 1597334677u) ^ (_5873.y * 3812015801u)) ^ (_5873.z * 2798796415u)) * 1597334677u;
            float _5747 = _5722.y;
            uint3 _5901 = uint3(int3(_5711 + float3(0.0, 0.0, 1.0)));
            uint _5914 = (((_5901.x * 1597334677u) ^ (_5901.y * 3812015801u)) ^ (_5901.z * 2798796415u)) * 1597334677u;
            uint3 _5929 = uint3(int3(_5711 + float3(1.0, 0.0, 1.0)));
            uint _5942 = (((_5929.x * 1597334677u) ^ (_5929.y * 3812015801u)) ^ (_5929.z * 2798796415u)) * 1597334677u;
            uint3 _5957 = uint3(int3(_5711 + float3(0.0, 1.0, 1.0)));
            uint _5970 = (((_5957.x * 1597334677u) ^ (_5957.y * 3812015801u)) ^ (_5957.z * 2798796415u)) * 1597334677u;
            uint3 _5985 = uint3(int3(_5711 + float3(1.0)));
            uint _5998 = (((_5985.x * 1597334677u) ^ (_5985.y * 3812015801u)) ^ (_5985.z * 2798796415u)) * 1597334677u;
            float3 _5673 = (_5667 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6024 = floor(_5673);
            float3 _6027 = _5673 - _6024;
            float3 _6035 = (_6027 * _6027) * (float3(3.0) - (_6027 * 2.0));
            uint3 _6102 = uint3(int3(_6024));
            uint _6115 = (((_6102.x * 1597334677u) ^ (_6102.y * 3812015801u)) ^ (_6102.z * 2798796415u)) * 1597334677u;
            uint3 _6130 = uint3(int3(_6024 + float3(1.0, 0.0, 0.0)));
            uint _6143 = (((_6130.x * 1597334677u) ^ (_6130.y * 3812015801u)) ^ (_6130.z * 2798796415u)) * 1597334677u;
            float _6044 = _6035.x;
            uint3 _6158 = uint3(int3(_6024 + float3(0.0, 1.0, 0.0)));
            uint _6171 = (((_6158.x * 1597334677u) ^ (_6158.y * 3812015801u)) ^ (_6158.z * 2798796415u)) * 1597334677u;
            uint3 _6186 = uint3(int3(_6024 + float3(1.0, 1.0, 0.0)));
            uint _6199 = (((_6186.x * 1597334677u) ^ (_6186.y * 3812015801u)) ^ (_6186.z * 2798796415u)) * 1597334677u;
            float _6060 = _6035.y;
            uint3 _6214 = uint3(int3(_6024 + float3(0.0, 0.0, 1.0)));
            uint _6227 = (((_6214.x * 1597334677u) ^ (_6214.y * 3812015801u)) ^ (_6214.z * 2798796415u)) * 1597334677u;
            uint3 _6242 = uint3(int3(_6024 + float3(1.0, 0.0, 1.0)));
            uint _6255 = (((_6242.x * 1597334677u) ^ (_6242.y * 3812015801u)) ^ (_6242.z * 2798796415u)) * 1597334677u;
            uint3 _6270 = uint3(int3(_6024 + float3(0.0, 1.0, 1.0)));
            uint _6283 = (((_6270.x * 1597334677u) ^ (_6270.y * 3812015801u)) ^ (_6270.z * 2798796415u)) * 1597334677u;
            uint3 _6298 = uint3(int3(_6024 + float3(1.0)));
            uint _6311 = (((_6298.x * 1597334677u) ^ (_6298.y * 3812015801u)) ^ (_6298.z * 2798796415u)) * 1597334677u;
            float _5678 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5637);
            float _5682 = ((mix(mix(mix(float((_5802 ^ (_5802 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5830 ^ (_5830 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5731), mix(float((_5858 ^ (_5858 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5886 ^ (_5886 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5731), _5747), mix(mix(float((_5914 ^ (_5914 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5942 ^ (_5942 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5731), mix(float((_5970 ^ (_5970 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5998 ^ (_5998 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5731), _5747), _5722.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6115 ^ (_6115 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6143 ^ (_6143 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6044), mix(float((_6171 ^ (_6171 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6199 ^ (_6199 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6044), _6060), mix(mix(float((_6227 ^ (_6227 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6255 ^ (_6255 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6044), mix(float((_6283 ^ (_6283 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6311 ^ (_6311 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6044), _6060), _6035.z) * 0.3499999940395355224609375)) - 0.5;
            _22456 = smoothstep(-_5678, _5678, (_5659 + (-24.450000762939453125)) + (_5682 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5637)));
            break;
        } while(false);
        _23122 = _5628;
        _23071 = _22456;
        _22712 = mix(_22458, (in.m_4002.xyz * _5621) * mix(float3(1.0), _22455.xyz * 2.0, float3(0.5)), float3(_22456));
    }
    else
    {
        _23122 = float2(0.0);
        _23071 = 0.0;
        _22712 = _22458;
    }
    float3 _4087 = fast::normalize(in.m_2980);
    bool _4090 = _2910._m6.y > 0.5;
    float3 _22621;
    if (_4090 && _3987)
    {
        bool _6358 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6361 = sign(_22469 + float3(9.9999999747524270787835121154785e-07));
        float3 _22573;
        if (_22486.x > 0.0)
        {
            bool3 _6367 = bool3(_6358);
            float3 _6368 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6367);
            float3 _6371 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6367);
            float3 _6376 = float3(_6361.x, 0.0, 0.0);
            float4 _6489 = _3378.sample(_2567, _22502, gradient2d(_22518.xy, _22518.zw));
            float3 _22529;
            if (_2910._m6.z > 0.5)
            {
                float2 _22528;
                if (_2910._m6.z > 1.5)
                {
                    _22528 = _6489.xw;
                }
                else
                {
                    _22528 = _6489.xy;
                }
                float2 _6551 = (_22528 * 2.0) - float2(1.0);
                _22529 = float3(_6551, sqrt(fast::clamp(1.0 - dot(_6551, _6551), 0.0, 1.0)));
            }
            else
            {
                _22529 = (_6489.xyz * 2.0) - float3(1.0);
            }
            float2 _6573 = _22529.xy * _2910._m4.z;
            float3 _21038 = _22529;
            _21038.x = _6573.x;
            _21038.y = _6573.y;
            float3 _6501 = float3(dot(_22469, _6368), dot(_22469, _6371), dot(_22469, _6376)) + float3(0.0, 0.0, 1.0);
            float3 _6503 = _21038 * float3(-1.0, -1.0, 1.0);
            float3 _6514 = ((_6501 * dot(_6501, _6503)) / float3(_6501.z)) - _6503;
            _22573 = (((_6368 * _6514.x) + (_6371 * _6514.y)) + (_6376 * _6514.z)) * _22486.x;
        }
        else
        {
            _22573 = float3(0.0);
        }
        float3 _22616;
        if (_22486.y > 0.0)
        {
            bool3 _6392 = bool3(_2910._m7.y > 1.5);
            float3 _6393 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6392);
            float3 _6397 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6392);
            float3 _6402 = float3(0.0, _6361.y, 0.0);
            float4 _6594 = _3378.sample(_2567, _22540, gradient2d(_22557.xy, _22557.zw));
            float3 _22567;
            if (_2910._m6.z > 0.5)
            {
                float2 _22566;
                if (_2910._m6.z > 1.5)
                {
                    _22566 = _6594.xw;
                }
                else
                {
                    _22566 = _6594.xy;
                }
                float2 _6656 = (_22566 * 2.0) - float2(1.0);
                _22567 = float3(_6656, sqrt(fast::clamp(1.0 - dot(_6656, _6656), 0.0, 1.0)));
            }
            else
            {
                _22567 = (_6594.xyz * 2.0) - float3(1.0);
            }
            float2 _6678 = _22567.xy * _2910._m4.z;
            float3 _21049 = _22567;
            _21049.x = _6678.x;
            _21049.y = _6678.y;
            float3 _6606 = float3(dot(_22469, _6393), dot(_22469, _6397), dot(_22469, _6402)) + float3(0.0, 0.0, 1.0);
            float3 _6608 = _21049 * float3(-1.0, -1.0, 1.0);
            float3 _6619 = ((_6606 * dot(_6606, _6608)) / float3(_6606.z)) - _6608;
            _22616 = _22573 + ((((_6393 * _6619.x) + (_6397 * _6619.y)) + (_6402 * _6619.z)) * _22486.y);
        }
        else
        {
            _22616 = _22573;
        }
        float3 _22617;
        if (_22486.z > 0.0)
        {
            bool3 _6417 = bool3(_6358);
            float3 _6418 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6417);
            float3 _6421 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6417);
            float3 _6426 = float3(0.0, 0.0, _6361.z);
            float4 _6699 = _3378.sample(_2567, _22581, gradient2d(_22600.xy, _22600.zw));
            float3 _22610;
            if (_2910._m6.z > 0.5)
            {
                float2 _22609;
                if (_2910._m6.z > 1.5)
                {
                    _22609 = _6699.xw;
                }
                else
                {
                    _22609 = _6699.xy;
                }
                float2 _6761 = (_22609 * 2.0) - float2(1.0);
                _22610 = float3(_6761, sqrt(fast::clamp(1.0 - dot(_6761, _6761), 0.0, 1.0)));
            }
            else
            {
                _22610 = (_6699.xyz * 2.0) - float3(1.0);
            }
            float2 _6783 = _22610.xy * _2910._m4.z;
            float3 _21060 = _22610;
            _21060.x = _6783.x;
            _21060.y = _6783.y;
            float3 _6711 = float3(dot(_22469, _6418), dot(_22469, _6421), dot(_22469, _6426)) + float3(0.0, 0.0, 1.0);
            float3 _6713 = _21060 * float3(-1.0, -1.0, 1.0);
            float3 _6724 = ((_6711 * dot(_6711, _6713)) / float3(_6711.z)) - _6713;
            _22617 = _22616 + ((((_6418 * _6724.x) + (_6421 * _6724.y)) + (_6426 * _6724.z)) * _22486.z);
        }
        else
        {
            _22617 = _22616;
        }
        float3 _6447 = cross(in.m_3122, in.m_3124);
        _22621 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6447) * _22617) * ((dot(_6447, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22622;
        if (_4090)
        {
            float3 _4111 = in.m_2986.xyz - (_4087 * dot(_4087, in.m_2986.xyz));
            float3 _22623;
            if (dot(_4111, _4111) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4119 = fast::normalize(_4111);
                float4 _4134 = _3378.sample(_2567, _3983);
                float3 _22462;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22461;
                    if (_2910._m6.z > 1.5)
                    {
                        _22461 = _4134.xw;
                    }
                    else
                    {
                        _22461 = _4134.xy;
                    }
                    float2 _4155 = (_22461 * 2.0) - float2(1.0);
                    _22462 = float3(_4155, sqrt(fast::clamp(1.0 - dot(_4155, _4155), 0.0, 1.0)));
                }
                else
                {
                    _22462 = (_4134.xyz * 2.0) - float3(1.0);
                }
                float2 _4177 = _22462.xy * _2910._m4.z;
                _22623 = fast::normalize(((_4119 * _4177.x) + ((cross(_4087, _4119) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4177.y)) + (_4087 * _22462.z));
            }
            else
            {
                _22623 = _4087;
            }
            _22622 = _22623;
        }
        else
        {
            _22622 = _4087;
        }
        _22621 = _22622;
    }
    bool _4200 = _2910._m5.w > 0.5;
    float _22618;
    if (_4200)
    {
        _22618 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22618 = 0.0;
    }
    bool _4218;
    if (_4200)
    {
        _4218 = !gl_FrontFacing;
    }
    else
    {
        _4218 = _4200;
    }
    float3 _23181;
    if (_4218 && (_22618 <= 0.0))
    {
        _23181 = -_22621;
    }
    else
    {
        _23181 = _22621;
    }
    float3 _4230 = fast::normalize(_317._m4.xyz);
    float3 _4236 = _317._m6.xyz - in.m_3602;
    float3 _4237 = fast::normalize(_4236);
    float3 _4242 = fast::normalize(_4230 + _4237);
    float3 _4248 = _4087 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4253 = in.m_4250.x > 0.5;
    float3 _23167;
    float _23223;
    if ((_317._m5.w > 0.5) && _4253)
    {
        float _22679;
        float3 _22680;
        do
        {
            int _6809 = int(_317._m21.x);
            float _6817 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22624;
            _22624 = 0;
            for (;;)
            {
                bool _6823 = _22624 < (_6809 - 1);
                bool _6831;
                if (_6823)
                {
                    _6831 = _6817 > _317._m16[_22624];
                }
                else
                {
                    _6831 = _6823;
                }
                if (_6831)
                {
                    _22624++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6817 > _317._m16[_22624])
            {
                _22680 = float3(1.0);
                _22679 = 1.0;
                break;
            }
            float _22637;
            do
            {
                float4 _6933 = _317._m14[_22624] * float4(in.m_3602 + (_4248 * _317._m18[_22624]), 1.0);
                float _6936 = _6933.x;
                bool _6937 = _6936 < 0.0;
                bool _6944;
                if (!_6937)
                {
                    _6944 = _6936 > 1.0;
                }
                else
                {
                    _6944 = _6937;
                }
                bool _6951;
                if (!_6944)
                {
                    _6951 = _6933.y < 0.0;
                }
                else
                {
                    _6951 = _6944;
                }
                bool _6958;
                if (!_6951)
                {
                    _6958 = _6933.y > 1.0;
                }
                else
                {
                    _6958 = _6951;
                }
                if (_6958)
                {
                    _22637 = 1.0;
                    break;
                }
                float2 _6971 = float2(float(_22624 & 1), float(_22624 >> 1)) * _317._m23.xy;
                float _6978 = fast::min(_6933.z, 1.0) - _317._m19[_22624];
                float2 _6997 = _317._m22.xy * 0.5;
                float2 _7002 = _6971 + (_6933.xy * _317._m23.xy);
                float4 _7015 = float4(_6971 + _6997, (_6971 + _317._m23.xy) - _6997);
                float _22636;
                do
                {
                    int _7041 = int(_317._m22.z);
                    if (_7041 <= 0)
                    {
                        _22636 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7002, _7015.xy, _7015.zw), _6978).xy, _6978);
                        break;
                    }
                    float2 _7064 = (_7002 / _317._m22.xy) + float2(0.5);
                    float2 _7065 = floor(_7064);
                    float2 _7070 = _7064 - _7065;
                    float2 _7073 = _7065 - float2(0.5);
                    bool _7077 = _7041 == 1;
                    spvUnsafeArray<float2, 3> _7025;
                    spvUnsafeArray<float2, 3> _7026;
                    if (_7077)
                    {
                        float2 _7080 = _7070 * 2.0;
                        _7025[0] = float2(3.0) - _7080;
                        _7025[1] = float2(1.0) + _7080;
                        _7026[0] = ((float2(2.0) - _7070) / _7025[0]) - float2(1.0);
                        _7026[1] = (_7070 / _7025[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7107 = _7070 * 3.0;
                        _7025[0] = float2(4.0) - _7107;
                        _7025[1] = float2(7.0);
                        _7025[2] = float2(1.0) + _7107;
                        _7026[0] = ((float2(3.0) - (_7070 * 2.0)) / _7025[0]) - float2(2.0);
                        _7026[1] = (float2(3.0) + _7070) / _7025[1];
                        _7026[2] = (_7070 / _7025[2]) + float2(2.0);
                    }
                    int _24441 = _7077 ? 2 : 3;
                    int _22626;
                    float _22629;
                    _22629 = 0.0;
                    _22626 = 0;
                    float _22635;
                    for (; _22626 < _24441; _22629 = _22635, _22626++)
                    {
                        _22635 = _22629;
                        for (int _22632 = 0; _22632 < _24441; )
                        {
                            _22635 += ((_7025[_22632].x * _7025[_22626].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7073 + float2(_7026[_22632].x, _7026[_22626].y)), _7015.xy, _7015.zw), _6978).xy, _6978));
                            _22632++;
                            continue;
                        }
                    }
                    _22636 = _22629 * (_7077 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22637 = _22636;
                break;
            } while(false);
            float3 _22674;
            float _22677;
            if (_6817 > _317._m17[_22624])
            {
                float _6871 = (_6817 - _317._m17[_22624]) / (_317._m16[_22624] - _317._m17[_22624]);
                int _6873 = _22624 + 1;
                float3 _22675;
                float _22678;
                if (_6873 < _6809)
                {
                    float _22657;
                    do
                    {
                        float4 _7220 = _317._m14[_6873] * float4(in.m_3602 + (_4248 * _317._m18[_6873]), 1.0);
                        float _7223 = _7220.x;
                        bool _7224 = _7223 < 0.0;
                        bool _7231;
                        if (!_7224)
                        {
                            _7231 = _7223 > 1.0;
                        }
                        else
                        {
                            _7231 = _7224;
                        }
                        bool _7238;
                        if (!_7231)
                        {
                            _7238 = _7220.y < 0.0;
                        }
                        else
                        {
                            _7238 = _7231;
                        }
                        bool _7245;
                        if (!_7238)
                        {
                            _7245 = _7220.y > 1.0;
                        }
                        else
                        {
                            _7245 = _7238;
                        }
                        if (_7245)
                        {
                            _22657 = 1.0;
                            break;
                        }
                        float2 _7258 = float2(float(_6873 & 1), float(_6873 >> 1)) * _317._m23.xy;
                        float _7265 = fast::min(_7220.z, 1.0) - _317._m19[_6873];
                        float2 _7284 = _317._m22.xy * 0.5;
                        float2 _7289 = _7258 + (_7220.xy * _317._m23.xy);
                        float4 _7302 = float4(_7258 + _7284, (_7258 + _317._m23.xy) - _7284);
                        float _22656;
                        do
                        {
                            int _7328 = int(_317._m22.z);
                            if (_7328 <= 0)
                            {
                                _22656 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7289, _7302.xy, _7302.zw), _7265).xy, _7265);
                                break;
                            }
                            float2 _7351 = (_7289 / _317._m22.xy) + float2(0.5);
                            float2 _7352 = floor(_7351);
                            float2 _7357 = _7351 - _7352;
                            float2 _7360 = _7352 - float2(0.5);
                            bool _7364 = _7328 == 1;
                            spvUnsafeArray<float2, 3> _7312;
                            spvUnsafeArray<float2, 3> _7313;
                            if (_7364)
                            {
                                float2 _7367 = _7357 * 2.0;
                                _7312[0] = float2(3.0) - _7367;
                                _7312[1] = float2(1.0) + _7367;
                                _7313[0] = ((float2(2.0) - _7357) / _7312[0]) - float2(1.0);
                                _7313[1] = (_7357 / _7312[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7394 = _7357 * 3.0;
                                _7312[0] = float2(4.0) - _7394;
                                _7312[1] = float2(7.0);
                                _7312[2] = float2(1.0) + _7394;
                                _7313[0] = ((float2(3.0) - (_7357 * 2.0)) / _7312[0]) - float2(2.0);
                                _7313[1] = (float2(3.0) + _7357) / _7312[1];
                                _7313[2] = (_7357 / _7312[2]) + float2(2.0);
                            }
                            int _24443 = _7364 ? 2 : 3;
                            int _22646;
                            float _22649;
                            _22649 = 0.0;
                            _22646 = 0;
                            float _22655;
                            for (; _22646 < _24443; _22649 = _22655, _22646++)
                            {
                                _22655 = _22649;
                                for (int _22652 = 0; _22652 < _24443; )
                                {
                                    _22655 += ((_7312[_22652].x * _7312[_22646].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7360 + float2(_7313[_22652].x, _7313[_22646].y)), _7302.xy, _7302.zw), _7265).xy, _7265));
                                    _22652++;
                                    continue;
                                }
                            }
                            _22656 = _22649 * (_7364 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22657 = _22656;
                        break;
                    } while(false);
                    _22678 = mix(_22637, _22657, _6871);
                    _22675 = mix(_691[_22624], _691[_6873], float3(_6871));
                }
                else
                {
                    _22678 = mix(_22637, 1.0, _6871);
                    _22675 = _691[_22624];
                }
                _22677 = _22678;
                _22674 = _22675;
            }
            else
            {
                _22677 = _22637;
                _22674 = _691[_22624];
            }
            _22680 = select(float3(1.0), _22674, bool3(_317._m22.w > 0.5));
            _22679 = _22677;
            break;
        } while(false);
        _23223 = _22679;
        _23167 = _22712 * _22680;
    }
    else
    {
        _23223 = 1.0;
        _23167 = _22712;
    }
    float3 _4279 = _317._m5.xyz * _317._m4.w;
    bool _4283 = _2910._m6.w > 0.5;
    float _23010;
    if (_4283)
    {
        _23010 = 1.0;
    }
    else
    {
        float4 _23009;
        if (_3987)
        {
            float4 _22933;
            if (_22486.x > 0.0)
            {
                _22933 = _3916.sample(_2567, _22502, gradient2d(_22518.xy, _22518.zw)) * _22486.x;
            }
            else
            {
                _22933 = float4(0.0);
            }
            float4 _23007;
            if (_22486.y > 0.0)
            {
                _23007 = _22933 + (_3916.sample(_2567, _22540, gradient2d(_22557.xy, _22557.zw)) * _22486.y);
            }
            else
            {
                _23007 = _22933;
            }
            float4 _23008;
            if (_22486.z > 0.0)
            {
                _23008 = _23007 + (_3916.sample(_2567, _22581, gradient2d(_22600.xy, _22600.zw)) * _22486.z);
            }
            else
            {
                _23008 = _23007;
            }
            _23009 = _23008;
        }
        else
        {
            _23009 = _3916.sample(_2567, _3983);
        }
        _23010 = 1.0 + (_2910._m4.w * (_23009.x - 1.0));
    }
    float _4310 = abs(in.m_2986.w);
    float _23321;
    if (_4310 > 0.0)
    {
        _23321 = _23010 * fast::min(_4310, 1.0);
    }
    else
    {
        _23321 = _23010;
    }
    float3 _23874;
    if (!_4200)
    {
        float _4326 = dot(_23181, _4230);
        bool _4351 = _317._m29.x > 0.5;
        float3 _23849;
        if (_4351)
        {
            float _7606 = (_317._m29.z * _23181.x) - (_317._m29.w * _23181.z);
            float _7619 = (_317._m29.w * _23181.x) + (_317._m29.z * _23181.z);
            float _7637 = 1.09254801273345947265625 * _7606;
            spvUnsafeArray<float, 9> _20940 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23181.y, 0.48860299587249755859375 * _7619, 0.48860299587249755859375 * _7606, _7637 * _23181.y, (1.09254801273345947265625 * _23181.y) * _7619, 0.3153919875621795654296875 * (((3.0 * _7619) * _7619) - 1.0), _7637 * _7619, 0.546274006366729736328125 * ((_7606 * _7606) - (_23181.y * _23181.y)) });
            spvUnsafeArray<float, 9> _7551 = _20940;
            float3 _23848;
            _23848 = float3(0.0);
            for (int _23847 = 0; _23847 < 9; )
            {
                _23848 += (_2565.read(uint2((int2(496, 256) + int2(_23847, 0))), 0).xyz * _7551[_23847]);
                _23847++;
                continue;
            }
            _23849 = fast::max(_23848, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23849 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23181.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4376 = (_23167 * ((_23849 * _23321) + ((_4279 * fast::max(_4326, 0.0)) * _23223))) + ((_4279 * ((powr(fast::max(dot(_23181, _4242), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4326))) * _23223);
        float3 _23876;
        if (_317._m34.y > 0.5)
        {
            float3 _23860;
            if (_4351)
            {
                float _7752 = (_317._m29.z * _23181.x) - (_317._m29.w * _23181.z);
                float _7765 = (_317._m29.w * _23181.x) + (_317._m29.z * _23181.z);
                float _7783 = 1.09254801273345947265625 * _7752;
                spvUnsafeArray<float, 9> _20921 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23181.y, 0.48860299587249755859375 * _7765, 0.48860299587249755859375 * _7752, _7783 * _23181.y, (1.09254801273345947265625 * _23181.y) * _7765, 0.3153919875621795654296875 * (((3.0 * _7765) * _7765) - 1.0), _7783 * _7765, 0.546274006366729736328125 * ((_7752 * _7752) - (_23181.y * _23181.y)) });
                spvUnsafeArray<float, 9> _7697 = _20921;
                float3 _23859;
                _23859 = float3(0.0);
                for (int _23858 = 0; _23858 < 9; )
                {
                    _23859 += (_2565.read(uint2((int2(496, 256) + int2(_23858, 0))), 0).xyz * _7697[_23858]);
                    _23858++;
                    continue;
                }
                _23860 = fast::max(_23859, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _23860 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23181.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _7960 = int(_317._m34.y);
            int _7963 = int(_317._m34.x);
            float3 _23866;
            _23866 = _23860;
            float3 _24308;
            for (int _23865 = 0; _23865 < _7960; _23866 = _24308, _23865++)
            {
                int _7975 = 8 * (_7963 + _23865);
                float4 _8184 = as_type<float4>(_1315._m0[_7975 + 3]);
                float4 _8228 = as_type<float4>(_1315._m0[_7975]);
                float4 _8234 = as_type<float4>(_1315._m0[_7975 + 1]);
                float4 _8240 = as_type<float4>(_1315._m0[_7975 + 2]);
                float3 _8202 = _8228.xyz;
                float _8206 = _8228.w;
                float3 _8209 = _8234.xyz;
                float _8213 = _8234.w;
                float3 _8216 = _8240.xyz;
                float _8220 = _8240.w;
                float3 _8222 = float3(dot(_8202, in.m_3602) + _8206, dot(_8209, in.m_3602) + _8213, dot(_8216, in.m_3602) + _8220);
                float3 _7984 = _8184.xyz;
                float _7986 = _8184.w;
                float _24271;
                do
                {
                    float3 _8252 = _7984 - abs(_8222);
                    float _8260 = fast::min(_8252.x, fast::min(_8252.y, _8252.z));
                    if (_8260 <= 0.0)
                    {
                        _24271 = 0.0;
                        break;
                    }
                    if (_7986 <= 0.0)
                    {
                        _24271 = 1.0;
                        break;
                    }
                    float _8272 = fast::min(_8260 / _7986, 1.0);
                    _24271 = (_8272 * _8272) * (3.0 - (2.0 * _8272));
                    break;
                } while(false);
                if (_24271 <= 0.0)
                {
                    _24308 = _23866;
                    continue;
                }
                float3 _7995 = as_type<float4>(_1315._m0[_7975 + 4]).xyz;
                float4 _8293 = as_type<float4>(_1315._m0[_7975 + 5]);
                int _8299 = int(((device uint*)&_1315._m0[_7975 + 6])[0u]);
                float _8309 = dot(_8202, _23181);
                float _8315 = dot(_8209, _23181);
                float _8321 = dot(_8216, _23181);
                float3 _8322 = float3(_8309, _8315, _8321);
                float3 _8015 = (in.m_3602 + (_23181 * _8293.x)) + (_4237 * _8293.y);
                float3 _8034 = fast::clamp((((float3(dot(_8202, _8015) + _8206, dot(_8209, _8015) + _8213, dot(_8216, _8015) + _8220) + _7984) / fast::max(_7984 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _7995) - float3(0.5), float3(0.0), _7995 - float3(1.0));
                int3 _8036 = int3(_7995);
                int3 _8043 = min(int3(_8034), max((_8036 - int3(2)), int3(0)));
                float3 _8047 = _8034 - float3(_8043);
                float _8402 = 0.48860299587249755859375 * _8315;
                float _8405 = 0.48860299587249755859375 * _8321;
                float _8408 = 0.48860299587249755859375 * _8309;
                float _8413 = 1.09254801273345947265625 * _8309;
                float _8416 = _8413 * _8315;
                float _8422 = (1.09254801273345947265625 * _8315) * _8321;
                float _8430 = 0.3153919875621795654296875 * (((3.0 * _8321) * _8321) - 1.0);
                float _8436 = _8413 * _8321;
                float _8450 = 0.546274006366729736328125 * ((_8309 * _8309) - (_8315 * _8315));
                int3 _8469 = _8036 - int3(1);
                int3 _8470 = min(_8043, _8469);
                int _8475 = _8036.x;
                int _8479 = _8036.y;
                int _8487 = _8299 + ((_8470.x + (_8475 * (_8470.y + (_8479 * _8470.z)))) * 4);
                float3 _8490 = float3(1.0) - _8047;
                float3 _8508 = (((((float3(_8470) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _8518 = dot(_8508 * rsqrt(fast::max(dot(_8508, _8508), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                float _8521 = _8490.x;
                float _8523 = _8490.y;
                float _8524 = _8521 * _8523;
                float _8526 = _8490.z;
                int _8550 = _8487 + 3;
                float _8536 = ((_8524 * _8526) * ((0.25 * (_8518 * _8518)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8550])[1u])).y > 0.5);
                int _8580 = _8487 + 1;
                int _8584 = _8487 + 2;
                float2 _8596 = float2(as_type<half2>(_1315._m0[_8487].y));
                float2 _8605 = float2(as_type<half2>(_1315._m0[_8580].x));
                float2 _8614 = float2(as_type<half2>(_1315._m0[_8580].w));
                float2 _8623 = float2(as_type<half2>(_1315._m0[_8584].z));
                float3 _8711 = (((((((float3(float2(as_type<half2>(_1315._m0[_8487].x)), _8596.x) * 0.2820949852466583251953125) + (float3(_8596.y, float2(as_type<half2>(_1315._m0[_8487].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_8487].w)), _8605.x) * _8405)) + (float3(_8605.y, float2(as_type<half2>(_1315._m0[_8580].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_8580].z)), _8614.x) * _8416)) + (float3(_8614.y, float2(as_type<half2>(_1315._m0[_8584].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_8584].y)), _8623.x) * _8430)) + (float3(_8623.y, float2(as_type<half2>(_1315._m0[_8584].w))) * _8436);
                int3 _8739 = min((_8043 + int3(1, 0, 0)), _8469);
                int _8756 = _8299 + ((_8739.x + (_8475 * (_8739.y + (_8479 * _8739.z)))) * 4);
                float3 _8777 = (((((float3(_8739) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _8787 = dot(_8777 * rsqrt(fast::max(dot(_8777, _8777), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                float _8793 = _8047.x * _8523;
                int _8819 = _8756 + 3;
                float _8805 = ((_8793 * _8526) * ((0.25 * (_8787 * _8787)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8819])[1u])).y > 0.5);
                int _8849 = _8756 + 1;
                int _8853 = _8756 + 2;
                float2 _8865 = float2(as_type<half2>(_1315._m0[_8756].y));
                float2 _8874 = float2(as_type<half2>(_1315._m0[_8849].x));
                float2 _8883 = float2(as_type<half2>(_1315._m0[_8849].w));
                float2 _8892 = float2(as_type<half2>(_1315._m0[_8853].z));
                float3 _8980 = (((((((float3(float2(as_type<half2>(_1315._m0[_8756].x)), _8865.x) * 0.2820949852466583251953125) + (float3(_8865.y, float2(as_type<half2>(_1315._m0[_8756].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_8756].w)), _8874.x) * _8405)) + (float3(_8874.y, float2(as_type<half2>(_1315._m0[_8849].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_8849].z)), _8883.x) * _8416)) + (float3(_8883.y, float2(as_type<half2>(_1315._m0[_8853].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_8853].y)), _8892.x) * _8430)) + (float3(_8892.y, float2(as_type<half2>(_1315._m0[_8853].w))) * _8436);
                int3 _9008 = min((_8043 + int3(0, 1, 0)), _8469);
                int _9025 = _8299 + ((_9008.x + (_8475 * (_9008.y + (_8479 * _9008.z)))) * 4);
                float3 _9046 = (((((float3(_9008) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _9056 = dot(_9046 * rsqrt(fast::max(dot(_9046, _9046), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                float _9062 = _8521 * _8047.y;
                int _9088 = _9025 + 3;
                float _9074 = ((_9062 * _8526) * ((0.25 * (_9056 * _9056)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9088])[1u])).y > 0.5);
                int _9118 = _9025 + 1;
                int _9122 = _9025 + 2;
                float2 _9134 = float2(as_type<half2>(_1315._m0[_9025].y));
                float2 _9143 = float2(as_type<half2>(_1315._m0[_9118].x));
                float2 _9152 = float2(as_type<half2>(_1315._m0[_9118].w));
                float2 _9161 = float2(as_type<half2>(_1315._m0[_9122].z));
                float3 _9249 = (((((((float3(float2(as_type<half2>(_1315._m0[_9025].x)), _9134.x) * 0.2820949852466583251953125) + (float3(_9134.y, float2(as_type<half2>(_1315._m0[_9025].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_9025].w)), _9143.x) * _8405)) + (float3(_9143.y, float2(as_type<half2>(_1315._m0[_9118].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9118].z)), _9152.x) * _8416)) + (float3(_9152.y, float2(as_type<half2>(_1315._m0[_9122].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_9122].y)), _9161.x) * _8430)) + (float3(_9161.y, float2(as_type<half2>(_1315._m0[_9122].w))) * _8436);
                int3 _9277 = min((_8043 + int3(1, 1, 0)), _8469);
                int _9294 = _8299 + ((_9277.x + (_8475 * (_9277.y + (_8479 * _9277.z)))) * 4);
                float3 _9315 = (((((float3(_9277) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _9325 = dot(_9315 * rsqrt(fast::max(dot(_9315, _9315), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                float _9331 = _8047.x * _8047.y;
                int _9357 = _9294 + 3;
                float _9343 = ((_9331 * _8526) * ((0.25 * (_9325 * _9325)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9357])[1u])).y > 0.5);
                int _9387 = _9294 + 1;
                int _9391 = _9294 + 2;
                float2 _9403 = float2(as_type<half2>(_1315._m0[_9294].y));
                float2 _9412 = float2(as_type<half2>(_1315._m0[_9387].x));
                float2 _9421 = float2(as_type<half2>(_1315._m0[_9387].w));
                float2 _9430 = float2(as_type<half2>(_1315._m0[_9391].z));
                float3 _9518 = (((((((float3(float2(as_type<half2>(_1315._m0[_9294].x)), _9403.x) * 0.2820949852466583251953125) + (float3(_9403.y, float2(as_type<half2>(_1315._m0[_9294].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_9294].w)), _9412.x) * _8405)) + (float3(_9412.y, float2(as_type<half2>(_1315._m0[_9387].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9387].z)), _9421.x) * _8416)) + (float3(_9421.y, float2(as_type<half2>(_1315._m0[_9391].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_9391].y)), _9430.x) * _8430)) + (float3(_9430.y, float2(as_type<half2>(_1315._m0[_9391].w))) * _8436);
                int3 _9546 = min((_8043 + int3(0, 0, 1)), _8469);
                int _9563 = _8299 + ((_9546.x + (_8475 * (_9546.y + (_8479 * _9546.z)))) * 4);
                float3 _9584 = (((((float3(_9546) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _9594 = dot(_9584 * rsqrt(fast::max(dot(_9584, _9584), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                int _9626 = _9563 + 3;
                float _9612 = ((_8524 * _8047.z) * ((0.25 * (_9594 * _9594)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9626])[1u])).y > 0.5);
                int _9656 = _9563 + 1;
                int _9660 = _9563 + 2;
                float2 _9672 = float2(as_type<half2>(_1315._m0[_9563].y));
                float2 _9681 = float2(as_type<half2>(_1315._m0[_9656].x));
                float2 _9690 = float2(as_type<half2>(_1315._m0[_9656].w));
                float2 _9699 = float2(as_type<half2>(_1315._m0[_9660].z));
                float3 _9787 = (((((((float3(float2(as_type<half2>(_1315._m0[_9563].x)), _9672.x) * 0.2820949852466583251953125) + (float3(_9672.y, float2(as_type<half2>(_1315._m0[_9563].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_9563].w)), _9681.x) * _8405)) + (float3(_9681.y, float2(as_type<half2>(_1315._m0[_9656].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9656].z)), _9690.x) * _8416)) + (float3(_9690.y, float2(as_type<half2>(_1315._m0[_9660].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_9660].y)), _9699.x) * _8430)) + (float3(_9699.y, float2(as_type<half2>(_1315._m0[_9660].w))) * _8436);
                float4 _8114 = (((float4((_8711 + (float3(float2(as_type<half2>(_1315._m0[_8550].x)), float2(as_type<half2>(_1315._m0[_8550].y)).x) * _8450)) * _8536, _8536) + float4((_8980 + (float3(float2(as_type<half2>(_1315._m0[_8819].x)), float2(as_type<half2>(_1315._m0[_8819].y)).x) * _8450)) * _8805, _8805)) + float4((_9249 + (float3(float2(as_type<half2>(_1315._m0[_9088].x)), float2(as_type<half2>(_1315._m0[_9088].y)).x) * _8450)) * _9074, _9074)) + float4((_9518 + (float3(float2(as_type<half2>(_1315._m0[_9357].x)), float2(as_type<half2>(_1315._m0[_9357].y)).x) * _8450)) * _9343, _9343)) + float4((_9787 + (float3(float2(as_type<half2>(_1315._m0[_9626].x)), float2(as_type<half2>(_1315._m0[_9626].y)).x) * _8450)) * _9612, _9612);
                int3 _9815 = min((_8043 + int3(1, 0, 1)), _8469);
                int _9832 = _8299 + ((_9815.x + (_8475 * (_9815.y + (_8479 * _9815.z)))) * 4);
                float3 _9853 = (((((float3(_9815) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _9863 = dot(_9853 * rsqrt(fast::max(dot(_9853, _9853), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                int _9895 = _9832 + 3;
                float _9881 = ((_8793 * _8047.z) * ((0.25 * (_9863 * _9863)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9895])[1u])).y > 0.5);
                int _9925 = _9832 + 1;
                int _9929 = _9832 + 2;
                float2 _9941 = float2(as_type<half2>(_1315._m0[_9832].y));
                float2 _9950 = float2(as_type<half2>(_1315._m0[_9925].x));
                float2 _9959 = float2(as_type<half2>(_1315._m0[_9925].w));
                float2 _9968 = float2(as_type<half2>(_1315._m0[_9929].z));
                float3 _10056 = (((((((float3(float2(as_type<half2>(_1315._m0[_9832].x)), _9941.x) * 0.2820949852466583251953125) + (float3(_9941.y, float2(as_type<half2>(_1315._m0[_9832].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_9832].w)), _9950.x) * _8405)) + (float3(_9950.y, float2(as_type<half2>(_1315._m0[_9925].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_9925].z)), _9959.x) * _8416)) + (float3(_9959.y, float2(as_type<half2>(_1315._m0[_9929].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_9929].y)), _9968.x) * _8430)) + (float3(_9968.y, float2(as_type<half2>(_1315._m0[_9929].w))) * _8436);
                int3 _10084 = min((_8043 + int3(0, 1, 1)), _8469);
                int _10101 = _8299 + ((_10084.x + (_8475 * (_10084.y + (_8479 * _10084.z)))) * 4);
                float3 _10122 = (((((float3(_10084) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _10132 = dot(_10122 * rsqrt(fast::max(dot(_10122, _10122), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                int _10164 = _10101 + 3;
                float _10150 = ((_9062 * _8047.z) * ((0.25 * (_10132 * _10132)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10164])[1u])).y > 0.5);
                int _10194 = _10101 + 1;
                int _10198 = _10101 + 2;
                float2 _10210 = float2(as_type<half2>(_1315._m0[_10101].y));
                float2 _10219 = float2(as_type<half2>(_1315._m0[_10194].x));
                float2 _10228 = float2(as_type<half2>(_1315._m0[_10194].w));
                float2 _10237 = float2(as_type<half2>(_1315._m0[_10198].z));
                float3 _10325 = (((((((float3(float2(as_type<half2>(_1315._m0[_10101].x)), _10210.x) * 0.2820949852466583251953125) + (float3(_10210.y, float2(as_type<half2>(_1315._m0[_10101].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_10101].w)), _10219.x) * _8405)) + (float3(_10219.y, float2(as_type<half2>(_1315._m0[_10194].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_10194].z)), _10228.x) * _8416)) + (float3(_10228.y, float2(as_type<half2>(_1315._m0[_10198].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_10198].y)), _10237.x) * _8430)) + (float3(_10237.y, float2(as_type<half2>(_1315._m0[_10198].w))) * _8436);
                int3 _10353 = min((_8043 + int3(1)), _8469);
                int _10370 = _8299 + ((_10353.x + (_8475 * (_10353.y + (_8479 * _10353.z)))) * 4);
                float3 _10391 = (((((float3(_10353) + float3(0.5)) / _7995) * _7984) * 2.0) - _7984) - _8222;
                float _10401 = dot(_10391 * rsqrt(fast::max(dot(_10391, _10391), 1.0000000133514319600180897396058e-10)), _8322) + 1.0;
                int _10433 = _10370 + 3;
                float _10419 = ((_9331 * _8047.z) * ((0.25 * (_10401 * _10401)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10433])[1u])).y > 0.5);
                int _10463 = _10370 + 1;
                int _10467 = _10370 + 2;
                float2 _10479 = float2(as_type<half2>(_1315._m0[_10370].y));
                float2 _10488 = float2(as_type<half2>(_1315._m0[_10463].x));
                float2 _10497 = float2(as_type<half2>(_1315._m0[_10463].w));
                float2 _10506 = float2(as_type<half2>(_1315._m0[_10467].z));
                float3 _10594 = (((((((float3(float2(as_type<half2>(_1315._m0[_10370].x)), _10479.x) * 0.2820949852466583251953125) + (float3(_10479.y, float2(as_type<half2>(_1315._m0[_10370].z))) * _8402)) + (float3(float2(as_type<half2>(_1315._m0[_10370].w)), _10488.x) * _8405)) + (float3(_10488.y, float2(as_type<half2>(_1315._m0[_10463].y))) * _8408)) + (float3(float2(as_type<half2>(_1315._m0[_10463].z)), _10497.x) * _8416)) + (float3(_10497.y, float2(as_type<half2>(_1315._m0[_10467].x))) * _8422)) + (float3(float2(as_type<half2>(_1315._m0[_10467].y)), _10506.x) * _8430)) + (float3(_10506.y, float2(as_type<half2>(_1315._m0[_10467].w))) * _8436);
                float4 _8153 = ((_8114 + float4((_10056 + (float3(float2(as_type<half2>(_1315._m0[_9895].x)), float2(as_type<half2>(_1315._m0[_9895].y)).x) * _8450)) * _9881, _9881)) + float4((_10325 + (float3(float2(as_type<half2>(_1315._m0[_10164].x)), float2(as_type<half2>(_1315._m0[_10164].y)).x) * _8450)) * _10150, _10150)) + float4((_10594 + (float3(float2(as_type<half2>(_1315._m0[_10433].x)), float2(as_type<half2>(_1315._m0[_10433].y)).x) * _8450)) * _10419, _10419);
                float _8157 = _8153.w;
                float3 _24309;
                if (_8157 > 9.9999997473787516355514526367188e-06)
                {
                    _24309 = mix(_23866, (fast::max(_8153.xyz, float3(0.0)) / float3(_8157)) * _8293.z, float3(_24271));
                }
                else
                {
                    _24309 = _23866;
                }
                _24308 = _24309;
            }
            _23876 = _4376 + ((_23167 * (_23866 - _23860)) * _23321);
        }
        else
        {
            _23876 = _4376;
        }
        float3 _23875;
        if (_317._m13.w > 0.5)
        {
            float2 _10632 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10660 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10632.y) * _317._m13.x) + _10632.x);
            uint _10662 = _10660 >> uint(2);
            uint _10664 = _10660 & 3u;
            uint _10668 = _3731._m0[_10662][_10664] & 65535u;
            uint _10670 = _3731._m0[_10662][_10664] >> uint(16);
            float3 _23877;
            _23877 = _23876;
            float3 _4493;
            spvUnsafeArray<float2, 3> _11078;
            spvUnsafeArray<float2, 3> _11079;
            spvUnsafeArray<float2, 3> _11291;
            spvUnsafeArray<float2, 3> _11292;
            for (uint _23873 = _10668; _23873 < (_10668 + _10670); _23877 = _4493, _23873++)
            {
                uint _10676 = _23873 / 3u;
                uint _10689 = (_3752._m0[_10676 >> uint(2)][_10676 & 3u] >> ((_23873 - (_10676 * 3u)) * 10u)) & 1023u;
                float3 _10706 = _3595._m0[_10689].xyz - in.m_3602;
                float _10709 = dot(_10706, _10706);
                float _10713 = _10709 * _3595._m0[_10689].w;
                float _10718 = fast::clamp(1.0 - (_10713 * _10713), 0.0, 1.0);
                float3 _10723 = _10706 * rsqrt(fast::max(_10709, 9.9999999392252902907785028219223e-09));
                float _10741 = fast::clamp((dot(-_10723, _3637._m0[_10689].xyz) * _3629._m0[_10689].w) + _3637._m0[_10689].w, 0.0, 1.0);
                float3 _10754 = _3629._m0[_10689].xyz * ((((_10718 * _10718) * _10741) * _10741) / fast::max(_10709, 9.9999997473787516355514526367188e-05));
                float3 _24236;
                if (_4253)
                {
                    float _24185;
                    do
                    {
                        uint _10790 = uint(_317._m21.z);
                        if (_10689 < _10790)
                        {
                            float _10812 = _317._m26[_10689].z * fast::max((_317._m15[_10689] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _10836 = _317._m15[_10689] * float4((in.m_3602 + (_4248 * (_10812 * _317._m25.x))) + (_10723 * (_10812 * _317._m25.y)), 1.0);
                            float _10838 = _10836.w;
                            if (_10838 <= 0.0)
                            {
                                _24185 = 1.0;
                                break;
                            }
                            float3 _10847 = _10836.xyz / float3(_10838);
                            float _10849 = _10847.x;
                            bool _10850 = _10849 < 0.0;
                            bool _10857;
                            if (!_10850)
                            {
                                _10857 = _10849 > 1.0;
                            }
                            else
                            {
                                _10857 = _10850;
                            }
                            bool _10864;
                            if (!_10857)
                            {
                                _10864 = _10847.y < 0.0;
                            }
                            else
                            {
                                _10864 = _10857;
                            }
                            bool _10871;
                            if (!_10864)
                            {
                                _10871 = _10847.y > 1.0;
                            }
                            else
                            {
                                _10871 = _10864;
                            }
                            bool _10878;
                            if (!_10871)
                            {
                                _10878 = _10847.z > 1.0;
                            }
                            else
                            {
                                _10878 = _10871;
                            }
                            if (_10878)
                            {
                                _24185 = 1.0;
                                break;
                            }
                            float _10884 = _10847.z;
                            float2 _11050 = _317._m22.xy * 0.5;
                            float2 _11055 = _317._m26[_10689].xy + (_10847.xy * _317._m23.zw);
                            float4 _11068 = float4(_317._m26[_10689].xy + _11050, (_317._m26[_10689].xy + _317._m23.zw) - _11050);
                            float _24184;
                            do
                            {
                                int _11094 = int(_317._m22.z);
                                if (_11094 <= 0)
                                {
                                    float2 _11104 = fast::clamp(_11055, _11068.xy, _11068.zw);
                                    _24184 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11104, _10884).xy, _10884);
                                    break;
                                }
                                float2 _11117 = (_11055 / _317._m22.xy) + float2(0.5);
                                float2 _11118 = floor(_11117);
                                float2 _11123 = _11117 - _11118;
                                float2 _11126 = _11118 - float2(0.5);
                                bool _11130 = _11094 == 1;
                                if (_11130)
                                {
                                    float2 _11133 = _11123 * 2.0;
                                    _11078[0] = float2(3.0) - _11133;
                                    _11078[1] = float2(1.0) + _11133;
                                    _11079[0] = ((float2(2.0) - _11123) / _11078[0]) - float2(1.0);
                                    _11079[1] = (_11123 / _11078[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11160 = _11123 * 3.0;
                                    _11078[0] = float2(4.0) - _11160;
                                    _11078[1] = float2(7.0);
                                    _11078[2] = float2(1.0) + _11160;
                                    _11079[0] = ((float2(3.0) - (_11123 * 2.0)) / _11078[0]) - float2(2.0);
                                    _11079[1] = (float2(3.0) + _11123) / _11078[1];
                                    _11079[2] = (_11123 / _11078[2]) + float2(2.0);
                                }
                                int _24447 = _11130 ? 2 : 3;
                                int _24174;
                                float _24177;
                                _24177 = 0.0;
                                _24174 = 0;
                                float _24183;
                                for (; _24174 < _24447; _24177 = _24183, _24174++)
                                {
                                    _24183 = _24177;
                                    for (int _24180 = 0; _24180 < _24447; )
                                    {
                                        _24183 += ((_11078[_24180].x * _11078[_24174].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11126 + float2(_11079[_24180].x, _11079[_24174].y)), _11068.xy, _11068.zw), _10884).xy, _10884));
                                        _24180++;
                                        continue;
                                    }
                                }
                                _24184 = _24177 * (_11130 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24185 = _24184;
                            break;
                        }
                        uint _10894 = _10689 - _10790;
                        if (_10894 >= uint(_317._m21.w))
                        {
                            _24185 = 1.0;
                            break;
                        }
                        float _10915 = _317._m27[_10894].w * length(in.m_3602 - _317._m27[_10894].xyz);
                        float3 _10933 = ((in.m_3602 + (_4248 * (_10915 * _317._m25.x))) + (_10723 * (_10915 * _317._m25.y))) - _317._m27[_10894].xyz;
                        float3 _10935 = abs(_10933);
                        float _10937 = _10935.x;
                        float _10939 = _10935.y;
                        bool _10940 = _10937 >= _10939;
                        bool _10948;
                        if (_10940)
                        {
                            _10948 = _10937 >= _10935.z;
                        }
                        else
                        {
                            _10948 = _10940;
                        }
                        float _24159;
                        int _24161;
                        if (_10948)
                        {
                            _24161 = (_10933.x > 0.0) ? 0 : 1;
                            _24159 = _10937;
                        }
                        else
                        {
                            float _10960 = _10935.z;
                            bool _10961 = _10939 >= _10960;
                            int _24162;
                            if (_10961)
                            {
                                _24162 = (_10933.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24162 = (_10933.z > 0.0) ? 4 : 5;
                            }
                            _24161 = _24162;
                            _24159 = _10961 ? _10939 : _10960;
                        }
                        if (_24159 <= 0.0)
                        {
                            _24185 = 1.0;
                            break;
                        }
                        float2 _10998 = float2(dot(_10933, _995[_24161]), dot(_10933, _1004[_24161])) / float2(_24159 * _317._m24.z);
                        float _11005 = _317._m28[_10894].z + (_317._m28[_10894].w / _24159);
                        if (_11005 > 1.0)
                        {
                            _24185 = 1.0;
                            break;
                        }
                        float2 _11023 = _317._m28[_10894].xy + (float2(float(spvSMod(_24161, 3)), float(_24161 / 3)) * _317._m24.xy);
                        float2 _11263 = _317._m22.xy * 0.5;
                        float2 _11268 = _11023 + (float2(0.5 + (0.5 * _10998.x), 0.5 - (0.5 * _10998.y)) * _317._m24.xy);
                        float4 _11281 = float4(_11023 + _11263, (_11023 + _317._m24.xy) - _11263);
                        float _24173;
                        do
                        {
                            int _11307 = int(_317._m22.z);
                            if (_11307 <= 0)
                            {
                                _24173 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11268, _11281.xy, _11281.zw), _11005).xy, _11005);
                                break;
                            }
                            float2 _11330 = (_11268 / _317._m22.xy) + float2(0.5);
                            float2 _11331 = floor(_11330);
                            float2 _11336 = _11330 - _11331;
                            float2 _11339 = _11331 - float2(0.5);
                            bool _11343 = _11307 == 1;
                            if (_11343)
                            {
                                float2 _11346 = _11336 * 2.0;
                                _11291[0] = float2(3.0) - _11346;
                                _11291[1] = float2(1.0) + _11346;
                                _11292[0] = ((float2(2.0) - _11336) / _11291[0]) - float2(1.0);
                                _11292[1] = (_11336 / _11291[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11373 = _11336 * 3.0;
                                _11291[0] = float2(4.0) - _11373;
                                _11291[1] = float2(7.0);
                                _11291[2] = float2(1.0) + _11373;
                                _11292[0] = ((float2(3.0) - (_11336 * 2.0)) / _11291[0]) - float2(2.0);
                                _11292[1] = (float2(3.0) + _11336) / _11291[1];
                                _11292[2] = (_11336 / _11291[2]) + float2(2.0);
                            }
                            int _24450 = _11343 ? 2 : 3;
                            int _24163;
                            float _24166;
                            _24166 = 0.0;
                            _24163 = 0;
                            float _24172;
                            for (; _24163 < _24450; _24166 = _24172, _24163++)
                            {
                                _24172 = _24166;
                                for (int _24169 = 0; _24169 < _24450; )
                                {
                                    _24172 += ((_11291[_24169].x * _11291[_24163].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11339 + float2(_11292[_24169].x, _11292[_24163].y)), _11281.xy, _11281.zw), _11005).xy, _11005));
                                    _24169++;
                                    continue;
                                }
                            }
                            _24173 = _24166 * (_11343 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24185 = _24173;
                        break;
                    } while(false);
                    _24236 = _10754 * _24185;
                }
                else
                {
                    _24236 = _10754;
                }
                float _4464 = dot(_23181, _10723);
                _4493 = _23877 + (((_23167 * fast::max(_4464, 0.0)) * _24236) + (_24236 * ((powr(fast::max(dot(_23181, fast::normalize(_10723 + _4237)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4464))));
            }
            _23875 = _23877;
        }
        else
        {
            _23875 = _23876;
        }
        _23874 = _23875;
    }
    else
    {
        float4 _23056;
        if (_3987)
        {
            float4 _23040;
            if (_22486.x > 0.0)
            {
                _23040 = _4502.sample(_2567, _22502, gradient2d(_22518.xy, _22518.zw)) * _22486.x;
            }
            else
            {
                _23040 = float4(0.0);
            }
            float4 _23054;
            if (_22486.y > 0.0)
            {
                _23054 = _23040 + (_4502.sample(_2567, _22540, gradient2d(_22557.xy, _22557.zw)) * _22486.y);
            }
            else
            {
                _23054 = _23040;
            }
            float4 _23055;
            if (_22486.z > 0.0)
            {
                _23055 = _23054 + (_4502.sample(_2567, _22581, gradient2d(_22600.xy, _22600.zw)) * _22486.z);
            }
            else
            {
                _23055 = _23054;
            }
            _23056 = _23055;
        }
        else
        {
            _23056 = _4502.sample(_2567, _3983);
        }
        float _4517 = fast::clamp(_2910._m4.x * _23056.z, 0.0, 1.0);
        float _4525 = fast::clamp(_2910._m4.y * _23056.y, 0.04500000178813934326171875, 1.0);
        float _23159;
        float _23172;
        if (_23071 > 0.0)
        {
            _23172 = mix(_4517, _23122.y, _23071);
            _23159 = mix(_4525, fast::max(_23122.x, 0.04500000178813934326171875), _23071);
        }
        else
        {
            _23172 = _4517;
            _23159 = _4525;
        }
        float _4544 = _23159 * _23159;
        float3 _4549 = _23167 * (1.0 - _23172);
        float3 _4555 = mix(float3(0.039999999105930328369140625), _23167, float3(_23172));
        bool _4559 = _22618 > 0.0;
        float3 _23208;
        if (_4559)
        {
            float3 _4564 = dfdx(in.m_3602);
            float3 _4566 = dfdy(in.m_3602);
            float3 _4567 = cross(_4564, _4566);
            float3 _23209;
            if (dot(_4567, _4567) > 9.9999996826552253889678874634872e-21)
            {
                _23209 = fast::normalize((fast::normalize(_4567) * ((dot(_4567, _4237) < 0.0) ? (-1.0) : 1.0)) + (_23181 - _4087));
            }
            else
            {
                _23209 = _23181;
            }
            _23208 = _23209;
        }
        else
        {
            _23208 = _23181;
        }
        float _4593 = fast::max(dot(_23208, _4237), 9.9999997473787516355514526367188e-05);
        float _4602 = dot(_23208, _4230);
        float _4603 = fast::clamp(_4602, 0.0, 1.0);
        float _4608 = fast::clamp(dot(_23208, _4242), 0.0, 1.0);
        float _4613 = fast::clamp(dot(_4237, _4242), 0.0, 1.0);
        float _23212;
        float _23213;
        if (_4559)
        {
            _23213 = fast::max(_4593, 0.5);
            _23212 = fast::max(_4613, 0.5);
        }
        else
        {
            _23213 = _4593;
            _23212 = _4613;
        }
        float3 _11536 = float3(1.0) - _4555;
        float3 _11539 = _4555 + (_11536 * powr(1.0 - _23212, 5.0));
        float _11546 = _4544 * _4544;
        float _11551 = _11546 - 1.0;
        float _11553 = ((_4608 * _4608) * _11551) + 1.0;
        float _11573 = 1.0 - _11546;
        float _11577 = sqrt(((_23213 * _23213) * _11573) + _11546);
        float3 _4659 = (((((float3(1.0) - _11539) * _4549) * fast::clamp(dot(_23181, _4230), 0.0, 1.0)) + (((_11539 * ((_11546 / ((3.1415927410125732421875 * _11553) * _11553)) * (0.5 / fast::max((_4603 * _11577) + (_23213 * sqrt(((_4603 * _4603) * _11573) + _11546)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4603)) * _4279) * _23223;
        float3 _23335;
        if (_4559)
        {
            _23335 = _4659 + (((((_4549 * _4279) * _23223) * _22618) * fast::clamp(-_4602, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4237, _4230), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23335 = _4659;
        }
        bool _4694 = _317._m29.x > 0.5;
        float3 _23257;
        float2 _23281;
        float3 _23293;
        if (_4694)
        {
            float4 _11610 = _2666.sample(_2668, (((float2(_23213, _23159) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11669 = (_317._m29.z * _23181.x) - (_317._m29.w * _23181.z);
            float _11682 = (_317._m29.w * _23181.x) + (_317._m29.z * _23181.z);
            float _11700 = 1.09254801273345947265625 * _11669;
            spvUnsafeArray<float, 9> _20783 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23181.y, 0.48860299587249755859375 * _11682, 0.48860299587249755859375 * _11669, _11700 * _23181.y, (1.09254801273345947265625 * _23181.y) * _11682, 0.3153919875621795654296875 * (((3.0 * _11682) * _11682) - 1.0), _11700 * _11682, 0.546274006366729736328125 * ((_11669 * _11669) - (_23181.y * _23181.y)) });
            spvUnsafeArray<float, 9> _11614 = _20783;
            float3 _23239;
            _23239 = float3(0.0);
            for (int _23238 = 0; _23238 < 9; )
            {
                _23239 += (_2565.read(uint2((int2(496, 256) + int2(_23238, 0))), 0).xyz * _11614[_23238]);
                _23238++;
                continue;
            }
            float3 _4711 = reflect(-_4237, _23208);
            float _11795 = _4711.x;
            float _11800 = _4711.z;
            float2 _11832 = float2((precise::atan2((_317._m29.z * _11795) - (_317._m29.w * _11800), -((_317._m29.w * _11795) + (_317._m29.z * _11800))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4711.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11764 = _23159 * 5.0;
            int _11767 = min(int(_11764), 4);
            float2 _11853 = (_11832 * float2(_2622[_11767].zw)) - float2(0.5);
            float2 _11855 = floor(_11853);
            float2 _11858 = _11853 - _11855;
            int _11861 = int(_11855.x);
            int _11864 = int(_11855.y);
            int _23242;
            if (_11861 < 0)
            {
                _23242 = _11861 + _2622[_11767].z;
            }
            else
            {
                _23242 = _11861;
            }
            int _23243;
            if (_23242 >= _2622[_11767].z)
            {
                _23243 = _23242 - _2622[_11767].z;
            }
            else
            {
                _23243 = _23242;
            }
            int _11884 = _23243 + 1;
            int _24451 = (_11884 == _2622[_11767].z) ? 0 : _11884;
            int _11899 = min((_11864 + 1), (_2622[_11767].w - 1));
            int _11901 = max(_11864, 0);
            float3 _11954 = float3(_11858.x);
            int _11774 = _11767 + 1;
            float2 _11986 = (_11832 * float2(_2622[_11774].zw)) - float2(0.5);
            float2 _11988 = floor(_11986);
            float2 _11991 = _11986 - _11988;
            int _11994 = int(_11988.x);
            int _11997 = int(_11988.y);
            int _23249;
            if (_11994 < 0)
            {
                _23249 = _11994 + _2622[_11774].z;
            }
            else
            {
                _23249 = _11994;
            }
            int _23250;
            if (_23249 >= _2622[_11774].z)
            {
                _23250 = _23249 - _2622[_11774].z;
            }
            else
            {
                _23250 = _23249;
            }
            int _12017 = _23250 + 1;
            int _24452 = (_12017 == _2622[_11774].z) ? 0 : _12017;
            int _12032 = min((_11997 + 1), (_2622[_11774].w - 1));
            int _12034 = max(_11997, 0);
            float3 _12087 = float3(_11991.x);
            float3 _11789 = mix(mix(mix(_2565.read(uint2((_2622[_11767].xy + int2(_23243, _11901))), 0).xyz, _2565.read(uint2((_2622[_11767].xy + int2(_24451, _11901))), 0).xyz, _11954), mix(_2565.read(uint2((_2622[_11767].xy + int2(_23243, _11899))), 0).xyz, _2565.read(uint2((_2622[_11767].xy + int2(_24451, _11899))), 0).xyz, _11954), float3(_11858.y)), mix(mix(_2565.read(uint2((_2622[_11774].xy + int2(_23250, _12034))), 0).xyz, _2565.read(uint2((_2622[_11774].xy + int2(_24452, _12034))), 0).xyz, _12087), mix(_2565.read(uint2((_2622[_11774].xy + int2(_23250, _12032))), 0).xyz, _2565.read(uint2((_2622[_11774].xy + int2(_24452, _12032))), 0).xyz, _12087), float3(_11991.y)), float3(_11764 - float(_11767))) * _317._m29.y;
            _23293 = fast::max(_23239, float3(0.0)) * _317._m29.y;
            _23281 = _11610.xy;
            _23257 = _11789;
        }
        else
        {
            float4 _12105 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23159) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12107 = _12105.x;
            float3 _12142 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23181.y * 0.5) + 0.5)) * _317._m8.w;
            _23293 = _12142;
            _23281 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12107 * _12107, exp2((-9.27999973297119140625) * _23213)) * _12107) + _12105.y)) + _12105.zw;
            _23257 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4237, _23208).y * 0.5) + 0.5)) * _317._m8.w, _12142, float3(_23159));
        }
        bool _4743;
        if (_4283)
        {
            _4743 = _317._m33.z > 0.5;
        }
        else
        {
            _4743 = _4283;
        }
        float3 _23302;
        if (_4743)
        {
            float3 _23278;
            do
            {
                float _12221 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4248, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23159));
                if (_12221 <= 0.0)
                {
                    _23278 = _23257;
                    break;
                }
                float4 _12246 = _317._m30 * float4(in.m_3602 + ((_23181 - (_317._m31.xyz * dot(_23181, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12259 = ((float2(_12246.x, -_12246.y) / float2(_12246.w)) * 0.5) + float2(0.5);
                float _12263 = _317._m32.z * _23159;
                float3 _23276;
                float _23277;
                _23277 = 0.0;
                _23276 = float3(0.0);
                for (int _23275 = 0; _23275 < 12; )
                {
                    float _12270 = float(_23275);
                    float _12278 = _12270 * 2.3999631404876708984375;
                    float2 _12290 = _12259 + (float2(cos(_12278) * _317._m33.y, sin(_12278)) * (sqrt((_12270 + 0.5) * 0.083333335816860198974609375) * _12263));
                    float2 _12295 = fast::min(_12290, float2(1.0) - _12290);
                    float _12301 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12295.x, _12295.y));
                    float4 _12309 = _3916.sample(_2567, fast::clamp(_12290, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12311 = _12309.xyz;
                    _23277 += (_12309.w * _12301);
                    _23276 += ((_12311 / (float3(1.0) - fast::min(_12311, float3(0.99500000476837158203125)))) * _12301);
                    _23275++;
                    continue;
                }
                _23278 = mix(_23257, (_23276 * float3(0.083333335816860198974609375)) + (_23257 * (1.0 - (_23277 * 0.083333335816860198974609375))), float3(_12221));
                break;
            } while(false);
            _23302 = _23278;
        }
        else
        {
            _23302 = _23257;
        }
        float3 _4763 = (_4555 * _23281.x) + float3(_23281.y);
        float3 _4768 = (float3(1.0) - _4763) * _4549;
        float3 _4779 = _23335 + (((_4768 * _23293) + (_4763 * _23302)) * _23321);
        float3 _23808;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23343;
            if (_317._m34.y > 0.5)
            {
                int _12467 = int(_317._m34.y);
                int _12470 = int(_317._m34.x);
                float3 _23342;
                _23342 = _23293;
                float3 _24278;
                for (int _23341 = 0; _23341 < _12467; _23342 = _24278, _23341++)
                {
                    int _12482 = 8 * (_12470 + _23341);
                    float4 _12691 = as_type<float4>(_1315._m0[_12482 + 3]);
                    float4 _12735 = as_type<float4>(_1315._m0[_12482]);
                    float4 _12741 = as_type<float4>(_1315._m0[_12482 + 1]);
                    float4 _12747 = as_type<float4>(_1315._m0[_12482 + 2]);
                    float3 _12709 = _12735.xyz;
                    float _12713 = _12735.w;
                    float3 _12716 = _12741.xyz;
                    float _12720 = _12741.w;
                    float3 _12723 = _12747.xyz;
                    float _12727 = _12747.w;
                    float3 _12729 = float3(dot(_12709, in.m_3602) + _12713, dot(_12716, in.m_3602) + _12720, dot(_12723, in.m_3602) + _12727);
                    float3 _12491 = _12691.xyz;
                    float _12493 = _12691.w;
                    float _23842;
                    do
                    {
                        float3 _12759 = _12491 - abs(_12729);
                        float _12767 = fast::min(_12759.x, fast::min(_12759.y, _12759.z));
                        if (_12767 <= 0.0)
                        {
                            _23842 = 0.0;
                            break;
                        }
                        if (_12493 <= 0.0)
                        {
                            _23842 = 1.0;
                            break;
                        }
                        float _12779 = fast::min(_12767 / _12493, 1.0);
                        _23842 = (_12779 * _12779) * (3.0 - (2.0 * _12779));
                        break;
                    } while(false);
                    if (_23842 <= 0.0)
                    {
                        _24278 = _23342;
                        continue;
                    }
                    float3 _12502 = as_type<float4>(_1315._m0[_12482 + 4]).xyz;
                    float4 _12800 = as_type<float4>(_1315._m0[_12482 + 5]);
                    int _12806 = int(((device uint*)&_1315._m0[_12482 + 6])[0u]);
                    float _12816 = dot(_12709, _23181);
                    float _12822 = dot(_12716, _23181);
                    float _12828 = dot(_12723, _23181);
                    float3 _12829 = float3(_12816, _12822, _12828);
                    float3 _12522 = (in.m_3602 + (_23181 * _12800.x)) + (_4237 * _12800.y);
                    float3 _12541 = fast::clamp((((float3(dot(_12709, _12522) + _12713, dot(_12716, _12522) + _12720, dot(_12723, _12522) + _12727) + _12491) / fast::max(_12491 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12502) - float3(0.5), float3(0.0), _12502 - float3(1.0));
                    int3 _12543 = int3(_12502);
                    int3 _12550 = min(int3(_12541), max((_12543 - int3(2)), int3(0)));
                    float3 _12554 = _12541 - float3(_12550);
                    float _12909 = 0.48860299587249755859375 * _12822;
                    float _12912 = 0.48860299587249755859375 * _12828;
                    float _12915 = 0.48860299587249755859375 * _12816;
                    float _12920 = 1.09254801273345947265625 * _12816;
                    float _12923 = _12920 * _12822;
                    float _12929 = (1.09254801273345947265625 * _12822) * _12828;
                    float _12937 = 0.3153919875621795654296875 * (((3.0 * _12828) * _12828) - 1.0);
                    float _12943 = _12920 * _12828;
                    float _12957 = 0.546274006366729736328125 * ((_12816 * _12816) - (_12822 * _12822));
                    int3 _12976 = _12543 - int3(1);
                    int3 _12977 = min(_12550, _12976);
                    int _12982 = _12543.x;
                    int _12986 = _12543.y;
                    int _12994 = _12806 + ((_12977.x + (_12982 * (_12977.y + (_12986 * _12977.z)))) * 4);
                    float3 _12997 = float3(1.0) - _12554;
                    float3 _13015 = (((((float3(_12977) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _13025 = dot(_13015 * rsqrt(fast::max(dot(_13015, _13015), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    float _13028 = _12997.x;
                    float _13030 = _12997.y;
                    float _13031 = _13028 * _13030;
                    float _13033 = _12997.z;
                    int _13057 = _12994 + 3;
                    float _13043 = ((_13031 * _13033) * ((0.25 * (_13025 * _13025)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13057])[1u])).y > 0.5);
                    int _13087 = _12994 + 1;
                    int _13091 = _12994 + 2;
                    float2 _13103 = float2(as_type<half2>(_1315._m0[_12994].y));
                    float2 _13112 = float2(as_type<half2>(_1315._m0[_13087].x));
                    float2 _13121 = float2(as_type<half2>(_1315._m0[_13087].w));
                    float2 _13130 = float2(as_type<half2>(_1315._m0[_13091].z));
                    float3 _13218 = (((((((float3(float2(as_type<half2>(_1315._m0[_12994].x)), _13103.x) * 0.2820949852466583251953125) + (float3(_13103.y, float2(as_type<half2>(_1315._m0[_12994].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_12994].w)), _13112.x) * _12912)) + (float3(_13112.y, float2(as_type<half2>(_1315._m0[_13087].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13087].z)), _13121.x) * _12923)) + (float3(_13121.y, float2(as_type<half2>(_1315._m0[_13091].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_13091].y)), _13130.x) * _12937)) + (float3(_13130.y, float2(as_type<half2>(_1315._m0[_13091].w))) * _12943);
                    int3 _13246 = min((_12550 + int3(1, 0, 0)), _12976);
                    int _13263 = _12806 + ((_13246.x + (_12982 * (_13246.y + (_12986 * _13246.z)))) * 4);
                    float3 _13284 = (((((float3(_13246) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _13294 = dot(_13284 * rsqrt(fast::max(dot(_13284, _13284), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    float _13300 = _12554.x * _13030;
                    int _13326 = _13263 + 3;
                    float _13312 = ((_13300 * _13033) * ((0.25 * (_13294 * _13294)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13326])[1u])).y > 0.5);
                    int _13356 = _13263 + 1;
                    int _13360 = _13263 + 2;
                    float2 _13372 = float2(as_type<half2>(_1315._m0[_13263].y));
                    float2 _13381 = float2(as_type<half2>(_1315._m0[_13356].x));
                    float2 _13390 = float2(as_type<half2>(_1315._m0[_13356].w));
                    float2 _13399 = float2(as_type<half2>(_1315._m0[_13360].z));
                    float3 _13487 = (((((((float3(float2(as_type<half2>(_1315._m0[_13263].x)), _13372.x) * 0.2820949852466583251953125) + (float3(_13372.y, float2(as_type<half2>(_1315._m0[_13263].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_13263].w)), _13381.x) * _12912)) + (float3(_13381.y, float2(as_type<half2>(_1315._m0[_13356].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13356].z)), _13390.x) * _12923)) + (float3(_13390.y, float2(as_type<half2>(_1315._m0[_13360].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_13360].y)), _13399.x) * _12937)) + (float3(_13399.y, float2(as_type<half2>(_1315._m0[_13360].w))) * _12943);
                    int3 _13515 = min((_12550 + int3(0, 1, 0)), _12976);
                    int _13532 = _12806 + ((_13515.x + (_12982 * (_13515.y + (_12986 * _13515.z)))) * 4);
                    float3 _13553 = (((((float3(_13515) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _13563 = dot(_13553 * rsqrt(fast::max(dot(_13553, _13553), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    float _13569 = _13028 * _12554.y;
                    int _13595 = _13532 + 3;
                    float _13581 = ((_13569 * _13033) * ((0.25 * (_13563 * _13563)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13595])[1u])).y > 0.5);
                    int _13625 = _13532 + 1;
                    int _13629 = _13532 + 2;
                    float2 _13641 = float2(as_type<half2>(_1315._m0[_13532].y));
                    float2 _13650 = float2(as_type<half2>(_1315._m0[_13625].x));
                    float2 _13659 = float2(as_type<half2>(_1315._m0[_13625].w));
                    float2 _13668 = float2(as_type<half2>(_1315._m0[_13629].z));
                    float3 _13756 = (((((((float3(float2(as_type<half2>(_1315._m0[_13532].x)), _13641.x) * 0.2820949852466583251953125) + (float3(_13641.y, float2(as_type<half2>(_1315._m0[_13532].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_13532].w)), _13650.x) * _12912)) + (float3(_13650.y, float2(as_type<half2>(_1315._m0[_13625].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13625].z)), _13659.x) * _12923)) + (float3(_13659.y, float2(as_type<half2>(_1315._m0[_13629].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_13629].y)), _13668.x) * _12937)) + (float3(_13668.y, float2(as_type<half2>(_1315._m0[_13629].w))) * _12943);
                    int3 _13784 = min((_12550 + int3(1, 1, 0)), _12976);
                    int _13801 = _12806 + ((_13784.x + (_12982 * (_13784.y + (_12986 * _13784.z)))) * 4);
                    float3 _13822 = (((((float3(_13784) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _13832 = dot(_13822 * rsqrt(fast::max(dot(_13822, _13822), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    float _13838 = _12554.x * _12554.y;
                    int _13864 = _13801 + 3;
                    float _13850 = ((_13838 * _13033) * ((0.25 * (_13832 * _13832)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13864])[1u])).y > 0.5);
                    int _13894 = _13801 + 1;
                    int _13898 = _13801 + 2;
                    float2 _13910 = float2(as_type<half2>(_1315._m0[_13801].y));
                    float2 _13919 = float2(as_type<half2>(_1315._m0[_13894].x));
                    float2 _13928 = float2(as_type<half2>(_1315._m0[_13894].w));
                    float2 _13937 = float2(as_type<half2>(_1315._m0[_13898].z));
                    float3 _14025 = (((((((float3(float2(as_type<half2>(_1315._m0[_13801].x)), _13910.x) * 0.2820949852466583251953125) + (float3(_13910.y, float2(as_type<half2>(_1315._m0[_13801].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_13801].w)), _13919.x) * _12912)) + (float3(_13919.y, float2(as_type<half2>(_1315._m0[_13894].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_13894].z)), _13928.x) * _12923)) + (float3(_13928.y, float2(as_type<half2>(_1315._m0[_13898].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_13898].y)), _13937.x) * _12937)) + (float3(_13937.y, float2(as_type<half2>(_1315._m0[_13898].w))) * _12943);
                    int3 _14053 = min((_12550 + int3(0, 0, 1)), _12976);
                    int _14070 = _12806 + ((_14053.x + (_12982 * (_14053.y + (_12986 * _14053.z)))) * 4);
                    float3 _14091 = (((((float3(_14053) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _14101 = dot(_14091 * rsqrt(fast::max(dot(_14091, _14091), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    int _14133 = _14070 + 3;
                    float _14119 = ((_13031 * _12554.z) * ((0.25 * (_14101 * _14101)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14133])[1u])).y > 0.5);
                    int _14163 = _14070 + 1;
                    int _14167 = _14070 + 2;
                    float2 _14179 = float2(as_type<half2>(_1315._m0[_14070].y));
                    float2 _14188 = float2(as_type<half2>(_1315._m0[_14163].x));
                    float2 _14197 = float2(as_type<half2>(_1315._m0[_14163].w));
                    float2 _14206 = float2(as_type<half2>(_1315._m0[_14167].z));
                    float3 _14294 = (((((((float3(float2(as_type<half2>(_1315._m0[_14070].x)), _14179.x) * 0.2820949852466583251953125) + (float3(_14179.y, float2(as_type<half2>(_1315._m0[_14070].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_14070].w)), _14188.x) * _12912)) + (float3(_14188.y, float2(as_type<half2>(_1315._m0[_14163].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14163].z)), _14197.x) * _12923)) + (float3(_14197.y, float2(as_type<half2>(_1315._m0[_14167].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_14167].y)), _14206.x) * _12937)) + (float3(_14206.y, float2(as_type<half2>(_1315._m0[_14167].w))) * _12943);
                    float4 _12621 = (((float4((_13218 + (float3(float2(as_type<half2>(_1315._m0[_13057].x)), float2(as_type<half2>(_1315._m0[_13057].y)).x) * _12957)) * _13043, _13043) + float4((_13487 + (float3(float2(as_type<half2>(_1315._m0[_13326].x)), float2(as_type<half2>(_1315._m0[_13326].y)).x) * _12957)) * _13312, _13312)) + float4((_13756 + (float3(float2(as_type<half2>(_1315._m0[_13595].x)), float2(as_type<half2>(_1315._m0[_13595].y)).x) * _12957)) * _13581, _13581)) + float4((_14025 + (float3(float2(as_type<half2>(_1315._m0[_13864].x)), float2(as_type<half2>(_1315._m0[_13864].y)).x) * _12957)) * _13850, _13850)) + float4((_14294 + (float3(float2(as_type<half2>(_1315._m0[_14133].x)), float2(as_type<half2>(_1315._m0[_14133].y)).x) * _12957)) * _14119, _14119);
                    int3 _14322 = min((_12550 + int3(1, 0, 1)), _12976);
                    int _14339 = _12806 + ((_14322.x + (_12982 * (_14322.y + (_12986 * _14322.z)))) * 4);
                    float3 _14360 = (((((float3(_14322) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _14370 = dot(_14360 * rsqrt(fast::max(dot(_14360, _14360), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    int _14402 = _14339 + 3;
                    float _14388 = ((_13300 * _12554.z) * ((0.25 * (_14370 * _14370)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14402])[1u])).y > 0.5);
                    int _14432 = _14339 + 1;
                    int _14436 = _14339 + 2;
                    float2 _14448 = float2(as_type<half2>(_1315._m0[_14339].y));
                    float2 _14457 = float2(as_type<half2>(_1315._m0[_14432].x));
                    float2 _14466 = float2(as_type<half2>(_1315._m0[_14432].w));
                    float2 _14475 = float2(as_type<half2>(_1315._m0[_14436].z));
                    float3 _14563 = (((((((float3(float2(as_type<half2>(_1315._m0[_14339].x)), _14448.x) * 0.2820949852466583251953125) + (float3(_14448.y, float2(as_type<half2>(_1315._m0[_14339].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_14339].w)), _14457.x) * _12912)) + (float3(_14457.y, float2(as_type<half2>(_1315._m0[_14432].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14432].z)), _14466.x) * _12923)) + (float3(_14466.y, float2(as_type<half2>(_1315._m0[_14436].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_14436].y)), _14475.x) * _12937)) + (float3(_14475.y, float2(as_type<half2>(_1315._m0[_14436].w))) * _12943);
                    int3 _14591 = min((_12550 + int3(0, 1, 1)), _12976);
                    int _14608 = _12806 + ((_14591.x + (_12982 * (_14591.y + (_12986 * _14591.z)))) * 4);
                    float3 _14629 = (((((float3(_14591) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _14639 = dot(_14629 * rsqrt(fast::max(dot(_14629, _14629), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    int _14671 = _14608 + 3;
                    float _14657 = ((_13569 * _12554.z) * ((0.25 * (_14639 * _14639)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14671])[1u])).y > 0.5);
                    int _14701 = _14608 + 1;
                    int _14705 = _14608 + 2;
                    float2 _14717 = float2(as_type<half2>(_1315._m0[_14608].y));
                    float2 _14726 = float2(as_type<half2>(_1315._m0[_14701].x));
                    float2 _14735 = float2(as_type<half2>(_1315._m0[_14701].w));
                    float2 _14744 = float2(as_type<half2>(_1315._m0[_14705].z));
                    float3 _14832 = (((((((float3(float2(as_type<half2>(_1315._m0[_14608].x)), _14717.x) * 0.2820949852466583251953125) + (float3(_14717.y, float2(as_type<half2>(_1315._m0[_14608].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_14608].w)), _14726.x) * _12912)) + (float3(_14726.y, float2(as_type<half2>(_1315._m0[_14701].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14701].z)), _14735.x) * _12923)) + (float3(_14735.y, float2(as_type<half2>(_1315._m0[_14705].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_14705].y)), _14744.x) * _12937)) + (float3(_14744.y, float2(as_type<half2>(_1315._m0[_14705].w))) * _12943);
                    int3 _14860 = min((_12550 + int3(1)), _12976);
                    int _14877 = _12806 + ((_14860.x + (_12982 * (_14860.y + (_12986 * _14860.z)))) * 4);
                    float3 _14898 = (((((float3(_14860) + float3(0.5)) / _12502) * _12491) * 2.0) - _12491) - _12729;
                    float _14908 = dot(_14898 * rsqrt(fast::max(dot(_14898, _14898), 1.0000000133514319600180897396058e-10)), _12829) + 1.0;
                    int _14940 = _14877 + 3;
                    float _14926 = ((_13838 * _12554.z) * ((0.25 * (_14908 * _14908)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14940])[1u])).y > 0.5);
                    int _14970 = _14877 + 1;
                    int _14974 = _14877 + 2;
                    float2 _14986 = float2(as_type<half2>(_1315._m0[_14877].y));
                    float2 _14995 = float2(as_type<half2>(_1315._m0[_14970].x));
                    float2 _15004 = float2(as_type<half2>(_1315._m0[_14970].w));
                    float2 _15013 = float2(as_type<half2>(_1315._m0[_14974].z));
                    float3 _15101 = (((((((float3(float2(as_type<half2>(_1315._m0[_14877].x)), _14986.x) * 0.2820949852466583251953125) + (float3(_14986.y, float2(as_type<half2>(_1315._m0[_14877].z))) * _12909)) + (float3(float2(as_type<half2>(_1315._m0[_14877].w)), _14995.x) * _12912)) + (float3(_14995.y, float2(as_type<half2>(_1315._m0[_14970].y))) * _12915)) + (float3(float2(as_type<half2>(_1315._m0[_14970].z)), _15004.x) * _12923)) + (float3(_15004.y, float2(as_type<half2>(_1315._m0[_14974].x))) * _12929)) + (float3(float2(as_type<half2>(_1315._m0[_14974].y)), _15013.x) * _12937)) + (float3(_15013.y, float2(as_type<half2>(_1315._m0[_14974].w))) * _12943);
                    float4 _12660 = ((_12621 + float4((_14563 + (float3(float2(as_type<half2>(_1315._m0[_14402].x)), float2(as_type<half2>(_1315._m0[_14402].y)).x) * _12957)) * _14388, _14388)) + float4((_14832 + (float3(float2(as_type<half2>(_1315._m0[_14671].x)), float2(as_type<half2>(_1315._m0[_14671].y)).x) * _12957)) * _14657, _14657)) + float4((_15101 + (float3(float2(as_type<half2>(_1315._m0[_14940].x)), float2(as_type<half2>(_1315._m0[_14940].y)).x) * _12957)) * _14926, _14926);
                    float _12664 = _12660.w;
                    float3 _24279;
                    if (_12664 > 9.9999997473787516355514526367188e-06)
                    {
                        _24279 = mix(_23342, (fast::max(_12660.xyz, float3(0.0)) / float3(_12664)) * _12800.z, float3(_23842));
                    }
                    else
                    {
                        _24279 = _23342;
                    }
                    _24278 = _24279;
                }
                _23343 = _23342;
            }
            else
            {
                _23343 = _23293;
            }
            float3 _23571;
            if (_317._m34.x > 0.5)
            {
                float3 _23380;
                if (_4694)
                {
                    float3 _4824 = reflect(-_4237, _23208);
                    float _15166 = _4824.x;
                    float _15171 = _4824.z;
                    float2 _15203 = float2((precise::atan2((_317._m29.z * _15166) - (_317._m29.w * _15171), -((_317._m29.w * _15166) + (_317._m29.z * _15171))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4824.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15135 = _23159 * 5.0;
                    int _15138 = min(int(_15135), 4);
                    float2 _15224 = (_15203 * float2(_2622[_15138].zw)) - float2(0.5);
                    float2 _15226 = floor(_15224);
                    float2 _15229 = _15224 - _15226;
                    int _15232 = int(_15226.x);
                    int _15235 = int(_15226.y);
                    int _23366;
                    if (_15232 < 0)
                    {
                        _23366 = _15232 + _2622[_15138].z;
                    }
                    else
                    {
                        _23366 = _15232;
                    }
                    int _23367;
                    if (_23366 >= _2622[_15138].z)
                    {
                        _23367 = _23366 - _2622[_15138].z;
                    }
                    else
                    {
                        _23367 = _23366;
                    }
                    int _15255 = _23367 + 1;
                    int _24453 = (_15255 == _2622[_15138].z) ? 0 : _15255;
                    int _15270 = min((_15235 + 1), (_2622[_15138].w - 1));
                    int _15272 = max(_15235, 0);
                    float3 _15325 = float3(_15229.x);
                    int _15145 = _15138 + 1;
                    float2 _15357 = (_15203 * float2(_2622[_15145].zw)) - float2(0.5);
                    float2 _15359 = floor(_15357);
                    float2 _15362 = _15357 - _15359;
                    int _15365 = int(_15359.x);
                    int _15368 = int(_15359.y);
                    int _23373;
                    if (_15365 < 0)
                    {
                        _23373 = _15365 + _2622[_15145].z;
                    }
                    else
                    {
                        _23373 = _15365;
                    }
                    int _23374;
                    if (_23373 >= _2622[_15145].z)
                    {
                        _23374 = _23373 - _2622[_15145].z;
                    }
                    else
                    {
                        _23374 = _23373;
                    }
                    int _15388 = _23374 + 1;
                    int _24454 = (_15388 == _2622[_15145].z) ? 0 : _15388;
                    int _15403 = min((_15368 + 1), (_2622[_15145].w - 1));
                    int _15405 = max(_15368, 0);
                    float3 _15458 = float3(_15362.x);
                    float3 _15160 = mix(mix(mix(_2565.read(uint2((_2622[_15138].xy + int2(_23367, _15272))), 0).xyz, _2565.read(uint2((_2622[_15138].xy + int2(_24453, _15272))), 0).xyz, _15325), mix(_2565.read(uint2((_2622[_15138].xy + int2(_23367, _15270))), 0).xyz, _2565.read(uint2((_2622[_15138].xy + int2(_24453, _15270))), 0).xyz, _15325), float3(_15229.y)), mix(mix(_2565.read(uint2((_2622[_15145].xy + int2(_23374, _15405))), 0).xyz, _2565.read(uint2((_2622[_15145].xy + int2(_24454, _15405))), 0).xyz, _15458), mix(_2565.read(uint2((_2622[_15145].xy + int2(_23374, _15403))), 0).xyz, _2565.read(uint2((_2622[_15145].xy + int2(_24454, _15403))), 0).xyz, _15458), float3(_15362.y)), float3(_15135 - float(_15138))) * _317._m29.y;
                    _23380 = _15160;
                }
                else
                {
                    _23380 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4237, _23208).y * 0.5) + 0.5)) * _317._m8.w, _23293, float3(_23159));
                }
                float3 _4844 = reflect(-_4237, _23208);
                int _15524 = int(_317._m34.x);
                float _23396;
                float3 _23462;
                _23462 = float3(0.0);
                _23396 = 0.0;
                float _24292;
                float3 _24293;
                for (int _23395 = 0; _23395 < _15524; _23462 = _24293, _23396 = _24292, _23395++)
                {
                    if (_23396 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15536 = _23395 * 8;
                    float4 _15651 = as_type<float4>(_1315._m0[_15536]);
                    float4 _15657 = as_type<float4>(_1315._m0[_15536 + 1]);
                    float4 _15663 = as_type<float4>(_1315._m0[_15536 + 2]);
                    float3 _15625 = _15651.xyz;
                    float3 _15632 = _15657.xyz;
                    float3 _15639 = _15663.xyz;
                    float3 _15645 = float3(dot(_15625, in.m_3602) + _15651.w, dot(_15632, in.m_3602) + _15657.w, dot(_15639, in.m_3602) + _15663.w);
                    float4 _15669 = as_type<float4>(_1315._m0[_15536 + 3]);
                    float _15547 = _15669.w;
                    float _23397;
                    do
                    {
                        float3 _15681 = _15669.xyz - abs(_15645);
                        float _15689 = fast::min(_15681.x, fast::min(_15681.y, _15681.z));
                        if (_15689 <= 0.0)
                        {
                            _23397 = 0.0;
                            break;
                        }
                        if (_15547 <= 0.0)
                        {
                            _23397 = 1.0;
                            break;
                        }
                        float _15701 = fast::min(_15689 / _15547, 1.0);
                        _23397 = (_15701 * _15701) * (3.0 - (2.0 * _15701));
                        break;
                    } while(false);
                    if (_23397 <= 0.0)
                    {
                        _24293 = _23462;
                        _24292 = _23396;
                        continue;
                    }
                    float4 _15716 = as_type<float4>(_1315._m0[_15536 + 4]);
                    float4 _15722 = as_type<float4>(_1315._m0[_15536 + 5]);
                    float3 _15745 = float3(dot(_15625, _4844), dot(_15632, _4844), dot(_15639, _4844));
                    float3 _23399;
                    if (_15716.w > 0.5)
                    {
                        float3 _15569 = _15716.xyz;
                        float3 _15775 = -_15569;
                        float3 _15777 = fast::clamp(_15645, _15775, _15569);
                        float3 _15787 = step(float3(9.9999999747524270787835121154785e-07), abs(_15745));
                        float3 _15797 = mix(float3(1000000015047466219876688855040.0), (mix(_15775, _15569, step(float3(0.0), _15745)) - _15777) / mix(float3(9.9999999747524270787835121154785e-07), _15745, _15787), _15787);
                        float3 _15813 = (_15777 + (_15745 * fast::max(fast::min(_15797.x, fast::min(_15797.y, _15797.z)), 0.0))) - _15722.xyz;
                        float3 _23398;
                        if (dot(_15813, _15813) > 9.9999999600419720025001879548654e-13)
                        {
                            _23398 = fast::normalize(_15813);
                        }
                        else
                        {
                            _23398 = _15745;
                        }
                        _23399 = _23398;
                    }
                    else
                    {
                        _23399 = _15745;
                    }
                    int _15830 = int(((device uint*)&_1315._m0[_15536 + 6])[0u]);
                    float2 _15880 = float2((precise::atan2(_23399.x, -_23399.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23399.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15846 = _23159 * 5.0;
                    int _15849 = min(int(_15846), 4);
                    int _15920 = _15830 + _1387[_15849].x;
                    float2 _15927 = (_15880 * float2(_1387[_15849].yz)) - float2(0.5);
                    float2 _15929 = floor(_15927);
                    float2 _15932 = _15927 - _15929;
                    int _15935 = int(_15929.x);
                    int _15938 = int(_15929.y);
                    int _23400;
                    if (_15935 < 0)
                    {
                        _23400 = _15935 + _1387[_15849].y;
                    }
                    else
                    {
                        _23400 = _15935;
                    }
                    int _23401;
                    if (_23400 >= _1387[_15849].y)
                    {
                        _23401 = _23400 - _1387[_15849].y;
                    }
                    else
                    {
                        _23401 = _23400;
                    }
                    int _15958 = _23401 + 1;
                    int _24455 = (_15958 == _1387[_15849].y) ? 0 : _15958;
                    int _16026 = _15920 + (max(_15938, 0) * _1387[_15849].y);
                    int _16028 = _16026 + _23401;
                    int _16030 = _16028 >> 1;
                    uint2 _23407;
                    if ((_16028 & 1) == 0)
                    {
                        _23407 = _1315._m0[_16030].xy;
                    }
                    else
                    {
                        _23407 = _1315._m0[_16030].zw;
                    }
                    int _16066 = _16026 + _24455;
                    int _16068 = _16066 >> 1;
                    uint2 _23409;
                    if ((_16066 & 1) == 0)
                    {
                        _23409 = _1315._m0[_16068].xy;
                    }
                    else
                    {
                        _23409 = _1315._m0[_16068].zw;
                    }
                    int _16102 = _15920 + (min((_15938 + 1), (_1387[_15849].z - 1)) * _1387[_15849].y);
                    int _16104 = _16102 + _23401;
                    int _16106 = _16104 >> 1;
                    uint2 _23412;
                    if ((_16104 & 1) == 0)
                    {
                        _23412 = _1315._m0[_16106].xy;
                    }
                    else
                    {
                        _23412 = _1315._m0[_16106].zw;
                    }
                    int _16142 = _16102 + _24455;
                    int _16144 = _16142 >> 1;
                    uint2 _23413;
                    if ((_16142 & 1) == 0)
                    {
                        _23413 = _1315._m0[_16144].xy;
                    }
                    else
                    {
                        _23413 = _1315._m0[_16144].zw;
                    }
                    float3 _16004 = float3(_15932.x);
                    int _15855 = _15849 + 1;
                    int _16207 = _15830 + _1387[_15855].x;
                    float2 _16214 = (_15880 * float2(_1387[_15855].yz)) - float2(0.5);
                    float2 _16216 = floor(_16214);
                    float2 _16219 = _16214 - _16216;
                    int _16222 = int(_16216.x);
                    int _16225 = int(_16216.y);
                    int _23414;
                    if (_16222 < 0)
                    {
                        _23414 = _16222 + _1387[_15855].y;
                    }
                    else
                    {
                        _23414 = _16222;
                    }
                    int _23415;
                    if (_23414 >= _1387[_15855].y)
                    {
                        _23415 = _23414 - _1387[_15855].y;
                    }
                    else
                    {
                        _23415 = _23414;
                    }
                    int _16245 = _23415 + 1;
                    int _24456 = (_16245 == _1387[_15855].y) ? 0 : _16245;
                    int _16313 = _16207 + (max(_16225, 0) * _1387[_15855].y);
                    int _16315 = _16313 + _23415;
                    int _16317 = _16315 >> 1;
                    uint2 _23421;
                    if ((_16315 & 1) == 0)
                    {
                        _23421 = _1315._m0[_16317].xy;
                    }
                    else
                    {
                        _23421 = _1315._m0[_16317].zw;
                    }
                    int _16353 = _16313 + _24456;
                    int _16355 = _16353 >> 1;
                    uint2 _23423;
                    if ((_16353 & 1) == 0)
                    {
                        _23423 = _1315._m0[_16355].xy;
                    }
                    else
                    {
                        _23423 = _1315._m0[_16355].zw;
                    }
                    int _16389 = _16207 + (min((_16225 + 1), (_1387[_15855].z - 1)) * _1387[_15855].y);
                    int _16391 = _16389 + _23415;
                    int _16393 = _16391 >> 1;
                    uint2 _23426;
                    if ((_16391 & 1) == 0)
                    {
                        _23426 = _1315._m0[_16393].xy;
                    }
                    else
                    {
                        _23426 = _1315._m0[_16393].zw;
                    }
                    int _16429 = _16389 + _24456;
                    int _16431 = _16429 >> 1;
                    uint2 _23427;
                    if ((_16429 & 1) == 0)
                    {
                        _23427 = _1315._m0[_16431].xy;
                    }
                    else
                    {
                        _23427 = _1315._m0[_16431].zw;
                    }
                    float3 _16291 = float3(_16219.x);
                    float3 _15585 = mix(mix(mix(float3(float2(as_type<half2>(_23407.x)), float2(as_type<half2>(_23407.y)).x), float3(float2(as_type<half2>(_23409.x)), float2(as_type<half2>(_23409.y)).x), _16004), mix(float3(float2(as_type<half2>(_23412.x)), float2(as_type<half2>(_23412.y)).x), float3(float2(as_type<half2>(_23413.x)), float2(as_type<half2>(_23413.y)).x), _16004), float3(_15932.y)), mix(mix(float3(float2(as_type<half2>(_23421.x)), float2(as_type<half2>(_23421.y)).x), float3(float2(as_type<half2>(_23423.x)), float2(as_type<half2>(_23423.y)).x), _16291), mix(float3(float2(as_type<half2>(_23426.x)), float2(as_type<half2>(_23426.y)).x), float3(float2(as_type<half2>(_23427.x)), float2(as_type<half2>(_23427.y)).x), _16291), float3(_16219.y)), float3(_15846 - float(_15849))) * _15722.w;
                    float _15589 = _23397 * (1.0 - _23396);
                    _24293 = _23462 + (_15585 * _15589);
                    _24292 = _23396 + _15589;
                }
                float3 _15607 = _23462 + (_23380 * (1.0 - _23396));
                bool _4861;
                if (_4283)
                {
                    _4861 = _317._m33.z > 0.5;
                }
                else
                {
                    _4861 = _4283;
                }
                float3 _23572;
                if (_4861)
                {
                    float3 _23538;
                    do
                    {
                        float _16516 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4248, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23159));
                        if (_16516 <= 0.0)
                        {
                            _23538 = _15607;
                            break;
                        }
                        float4 _16541 = _317._m30 * float4(in.m_3602 + ((_23181 - (_317._m31.xyz * dot(_23181, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16554 = ((float2(_16541.x, -_16541.y) / float2(_16541.w)) * 0.5) + float2(0.5);
                        float _16558 = _317._m32.z * _23159;
                        float3 _23536;
                        float _23537;
                        _23537 = 0.0;
                        _23536 = float3(0.0);
                        for (int _23535 = 0; _23535 < 12; )
                        {
                            float _16565 = float(_23535);
                            float _16573 = _16565 * 2.3999631404876708984375;
                            float2 _16585 = _16554 + (float2(cos(_16573) * _317._m33.y, sin(_16573)) * (sqrt((_16565 + 0.5) * 0.083333335816860198974609375) * _16558));
                            float2 _16590 = fast::min(_16585, float2(1.0) - _16585);
                            float _16596 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16590.x, _16590.y));
                            float4 _16604 = _3916.sample(_2567, fast::clamp(_16585, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16606 = _16604.xyz;
                            _23537 += (_16604.w * _16596);
                            _23536 += ((_16606 / (float3(1.0) - fast::min(_16606, float3(0.99500000476837158203125)))) * _16596);
                            _23535++;
                            continue;
                        }
                        _23538 = mix(_15607, (_23536 * float3(0.083333335816860198974609375)) + (_15607 * (1.0 - (_23537 * 0.083333335816860198974609375))), float3(_16516));
                        break;
                    } while(false);
                    _23572 = _23538;
                }
                else
                {
                    _23572 = _15607;
                }
                _23571 = _23572;
            }
            else
            {
                _23571 = _23302;
            }
            _23808 = _4779 + (((_4768 * (_23343 - _23293)) + (_4763 * (_23571 - _23302))) * _23321);
        }
        else
        {
            _23808 = _4779;
        }
        float3 _23878;
        if (_317._m13.w > 0.5)
        {
            float2 _16670 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16698 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16670.y) * _317._m13.x) + _16670.x);
            uint _16700 = _16698 >> uint(2);
            uint _16702 = _16698 & 3u;
            uint _16706 = _3731._m0[_16700][_16702] & 65535u;
            uint _16708 = _3731._m0[_16700][_16702] >> uint(16);
            float3 _23807;
            _23807 = _23808;
            float3 _4990;
            spvUnsafeArray<float2, 3> _17116;
            spvUnsafeArray<float2, 3> _17117;
            spvUnsafeArray<float2, 3> _17329;
            spvUnsafeArray<float2, 3> _17330;
            for (uint _23673 = _16706; _23673 < (_16706 + _16708); _23807 = _4990, _23673++)
            {
                uint _16714 = _23673 / 3u;
                uint _16727 = (_3752._m0[_16714 >> uint(2)][_16714 & 3u] >> ((_23673 - (_16714 * 3u)) * 10u)) & 1023u;
                float3 _16744 = _3595._m0[_16727].xyz - in.m_3602;
                float _16747 = dot(_16744, _16744);
                float _16751 = _16747 * _3595._m0[_16727].w;
                float _16756 = fast::clamp(1.0 - (_16751 * _16751), 0.0, 1.0);
                float3 _16761 = _16744 * rsqrt(fast::max(_16747, 9.9999999392252902907785028219223e-09));
                float _16779 = fast::clamp((dot(-_16761, _3637._m0[_16727].xyz) * _3629._m0[_16727].w) + _3637._m0[_16727].w, 0.0, 1.0);
                float3 _16792 = _3629._m0[_16727].xyz * ((((_16756 * _16756) * _16779) * _16779) / fast::max(_16747, 9.9999997473787516355514526367188e-05));
                float3 _23805;
                if (_4253)
                {
                    float _23700;
                    do
                    {
                        uint _16828 = uint(_317._m21.z);
                        if (_16727 < _16828)
                        {
                            float _16850 = _317._m26[_16727].z * fast::max((_317._m15[_16727] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _16874 = _317._m15[_16727] * float4((in.m_3602 + (_4248 * (_16850 * _317._m25.x))) + (_16761 * (_16850 * _317._m25.y)), 1.0);
                            float _16876 = _16874.w;
                            if (_16876 <= 0.0)
                            {
                                _23700 = 1.0;
                                break;
                            }
                            float3 _16885 = _16874.xyz / float3(_16876);
                            float _16887 = _16885.x;
                            bool _16888 = _16887 < 0.0;
                            bool _16895;
                            if (!_16888)
                            {
                                _16895 = _16887 > 1.0;
                            }
                            else
                            {
                                _16895 = _16888;
                            }
                            bool _16902;
                            if (!_16895)
                            {
                                _16902 = _16885.y < 0.0;
                            }
                            else
                            {
                                _16902 = _16895;
                            }
                            bool _16909;
                            if (!_16902)
                            {
                                _16909 = _16885.y > 1.0;
                            }
                            else
                            {
                                _16909 = _16902;
                            }
                            bool _16916;
                            if (!_16909)
                            {
                                _16916 = _16885.z > 1.0;
                            }
                            else
                            {
                                _16916 = _16909;
                            }
                            if (_16916)
                            {
                                _23700 = 1.0;
                                break;
                            }
                            float _16922 = _16885.z;
                            float2 _17088 = _317._m22.xy * 0.5;
                            float2 _17093 = _317._m26[_16727].xy + (_16885.xy * _317._m23.zw);
                            float4 _17106 = float4(_317._m26[_16727].xy + _17088, (_317._m26[_16727].xy + _317._m23.zw) - _17088);
                            float _23699;
                            do
                            {
                                int _17132 = int(_317._m22.z);
                                if (_17132 <= 0)
                                {
                                    float2 _17142 = fast::clamp(_17093, _17106.xy, _17106.zw);
                                    _23699 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17142, _16922).xy, _16922);
                                    break;
                                }
                                float2 _17155 = (_17093 / _317._m22.xy) + float2(0.5);
                                float2 _17156 = floor(_17155);
                                float2 _17161 = _17155 - _17156;
                                float2 _17164 = _17156 - float2(0.5);
                                bool _17168 = _17132 == 1;
                                if (_17168)
                                {
                                    float2 _17171 = _17161 * 2.0;
                                    _17116[0] = float2(3.0) - _17171;
                                    _17116[1] = float2(1.0) + _17171;
                                    _17117[0] = ((float2(2.0) - _17161) / _17116[0]) - float2(1.0);
                                    _17117[1] = (_17161 / _17116[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17198 = _17161 * 3.0;
                                    _17116[0] = float2(4.0) - _17198;
                                    _17116[1] = float2(7.0);
                                    _17116[2] = float2(1.0) + _17198;
                                    _17117[0] = ((float2(3.0) - (_17161 * 2.0)) / _17116[0]) - float2(2.0);
                                    _17117[1] = (float2(3.0) + _17161) / _17116[1];
                                    _17117[2] = (_17161 / _17116[2]) + float2(2.0);
                                }
                                int _24458 = _17168 ? 2 : 3;
                                int _23689;
                                float _23692;
                                _23692 = 0.0;
                                _23689 = 0;
                                float _23698;
                                for (; _23689 < _24458; _23692 = _23698, _23689++)
                                {
                                    _23698 = _23692;
                                    for (int _23695 = 0; _23695 < _24458; )
                                    {
                                        _23698 += ((_17116[_23695].x * _17116[_23689].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17164 + float2(_17117[_23695].x, _17117[_23689].y)), _17106.xy, _17106.zw), _16922).xy, _16922));
                                        _23695++;
                                        continue;
                                    }
                                }
                                _23699 = _23692 * (_17168 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23700 = _23699;
                            break;
                        }
                        uint _16932 = _16727 - _16828;
                        if (_16932 >= uint(_317._m21.w))
                        {
                            _23700 = 1.0;
                            break;
                        }
                        float _16953 = _317._m27[_16932].w * length(in.m_3602 - _317._m27[_16932].xyz);
                        float3 _16971 = ((in.m_3602 + (_4248 * (_16953 * _317._m25.x))) + (_16761 * (_16953 * _317._m25.y))) - _317._m27[_16932].xyz;
                        float3 _16973 = abs(_16971);
                        float _16975 = _16973.x;
                        float _16977 = _16973.y;
                        bool _16978 = _16975 >= _16977;
                        bool _16986;
                        if (_16978)
                        {
                            _16986 = _16975 >= _16973.z;
                        }
                        else
                        {
                            _16986 = _16978;
                        }
                        float _23674;
                        int _23676;
                        if (_16986)
                        {
                            _23676 = (_16971.x > 0.0) ? 0 : 1;
                            _23674 = _16975;
                        }
                        else
                        {
                            float _16998 = _16973.z;
                            bool _16999 = _16977 >= _16998;
                            int _23677;
                            if (_16999)
                            {
                                _23677 = (_16971.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _23677 = (_16971.z > 0.0) ? 4 : 5;
                            }
                            _23676 = _23677;
                            _23674 = _16999 ? _16977 : _16998;
                        }
                        if (_23674 <= 0.0)
                        {
                            _23700 = 1.0;
                            break;
                        }
                        float2 _17036 = float2(dot(_16971, _995[_23676]), dot(_16971, _1004[_23676])) / float2(_23674 * _317._m24.z);
                        float _17043 = _317._m28[_16932].z + (_317._m28[_16932].w / _23674);
                        if (_17043 > 1.0)
                        {
                            _23700 = 1.0;
                            break;
                        }
                        float2 _17061 = _317._m28[_16932].xy + (float2(float(spvSMod(_23676, 3)), float(_23676 / 3)) * _317._m24.xy);
                        float2 _17301 = _317._m22.xy * 0.5;
                        float2 _17306 = _17061 + (float2(0.5 + (0.5 * _17036.x), 0.5 - (0.5 * _17036.y)) * _317._m24.xy);
                        float4 _17319 = float4(_17061 + _17301, (_17061 + _317._m24.xy) - _17301);
                        float _23688;
                        do
                        {
                            int _17345 = int(_317._m22.z);
                            if (_17345 <= 0)
                            {
                                _23688 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17306, _17319.xy, _17319.zw), _17043).xy, _17043);
                                break;
                            }
                            float2 _17368 = (_17306 / _317._m22.xy) + float2(0.5);
                            float2 _17369 = floor(_17368);
                            float2 _17374 = _17368 - _17369;
                            float2 _17377 = _17369 - float2(0.5);
                            bool _17381 = _17345 == 1;
                            if (_17381)
                            {
                                float2 _17384 = _17374 * 2.0;
                                _17329[0] = float2(3.0) - _17384;
                                _17329[1] = float2(1.0) + _17384;
                                _17330[0] = ((float2(2.0) - _17374) / _17329[0]) - float2(1.0);
                                _17330[1] = (_17374 / _17329[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17411 = _17374 * 3.0;
                                _17329[0] = float2(4.0) - _17411;
                                _17329[1] = float2(7.0);
                                _17329[2] = float2(1.0) + _17411;
                                _17330[0] = ((float2(3.0) - (_17374 * 2.0)) / _17329[0]) - float2(2.0);
                                _17330[1] = (float2(3.0) + _17374) / _17329[1];
                                _17330[2] = (_17374 / _17329[2]) + float2(2.0);
                            }
                            int _24461 = _17381 ? 2 : 3;
                            int _23678;
                            float _23681;
                            _23681 = 0.0;
                            _23678 = 0;
                            float _23687;
                            for (; _23678 < _24461; _23681 = _23687, _23678++)
                            {
                                _23687 = _23681;
                                for (int _23684 = 0; _23684 < _24461; )
                                {
                                    _23687 += ((_17329[_23684].x * _17329[_23678].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17377 + float2(_17330[_23684].x, _17330[_23678].y)), _17319.xy, _17319.zw), _17043).xy, _17043));
                                    _23684++;
                                    continue;
                                }
                            }
                            _23688 = _23681 * (_17381 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _23700 = _23688;
                        break;
                    } while(false);
                    _23805 = _16792 * _23700;
                }
                else
                {
                    _23805 = _16792;
                }
                float3 _4942 = fast::normalize(_16761 + _4237);
                float _4947 = fast::clamp(dot(_23181, _16761), 0.0, 1.0);
                float _4952 = fast::clamp(dot(_23181, _4942), 0.0, 1.0);
                float3 _17516 = _4555 + (_11536 * powr(1.0 - fast::clamp(dot(_4237, _4942), 0.0, 1.0), 5.0));
                float _17530 = ((_4952 * _4952) * _11551) + 1.0;
                _4990 = _23807 + (((((float3(1.0) - _17516) * _4549) + ((_17516 * ((_11546 / ((3.1415927410125732421875 * _17530) * _17530)) * (0.5 / fast::max((_4947 * _11577) + (_23213 * sqrt(((_4947 * _4947) * _11573) + _11546)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4947) * _23805);
            }
            _23878 = _23807;
        }
        else
        {
            _23878 = _23808;
        }
        _23874 = _23878;
    }
    float4 _5007 = _5002.sample(_2567, _3983);
    float _5025 = -length(_4236);
    float _23960;
    if (_317._m9.w != 0.0)
    {
        float _5049 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _23957;
        if (abs(_5049) < 9.9999997473787516355514526367188e-05)
        {
            _23957 = 1.0 - (0.5 * _5049);
        }
        else
        {
            _23957 = (1.0 - exp(fast::min(-_5049, 60.0))) / _5049;
        }
        _23960 = 1.0 - exp((_5025 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _23957);
    }
    else
    {
        _23960 = 1.0 - exp(_5025 * _317._m7.w);
    }
    float3 _24007;
    if (_317._m34.z > 0.5)
    {
        float3 _23971;
        if (_317._m29.x > 0.5)
        {
            float _17629 = (_317._m29.z * _23181.x) - (_317._m29.w * _23181.z);
            float _17642 = (_317._m29.w * _23181.x) + (_317._m29.z * _23181.z);
            float _17660 = 1.09254801273345947265625 * _17629;
            spvUnsafeArray<float, 9> _20645 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23181.y, 0.48860299587249755859375 * _17642, 0.48860299587249755859375 * _17629, _17660 * _23181.y, (1.09254801273345947265625 * _23181.y) * _17642, 0.3153919875621795654296875 * (((3.0 * _17642) * _17642) - 1.0), _17660 * _17642, 0.546274006366729736328125 * ((_17629 * _17629) - (_23181.y * _23181.y)) });
            spvUnsafeArray<float, 9> _17574 = _20645;
            float3 _23970;
            _23970 = float3(0.0);
            for (int _23969 = 0; _23969 < 9; )
            {
                _23970 += (_2565.read(uint2((int2(496, 256) + int2(_23969, 0))), 0).xyz * _17574[_23969]);
                _23969++;
                continue;
            }
            _23971 = fast::max(_23970, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23971 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23181.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _23976;
        if (_317._m34.y > 0.5)
        {
            int _17837 = int(_317._m34.y);
            int _17840 = int(_317._m34.x);
            float3 _23975;
            _23975 = _23971;
            float3 _24322;
            for (int _23974 = 0; _23974 < _17837; _23975 = _24322, _23974++)
            {
                int _17852 = 8 * (_17840 + _23974);
                float4 _18061 = as_type<float4>(_1315._m0[_17852 + 3]);
                float4 _18105 = as_type<float4>(_1315._m0[_17852]);
                float4 _18111 = as_type<float4>(_1315._m0[_17852 + 1]);
                float4 _18117 = as_type<float4>(_1315._m0[_17852 + 2]);
                float3 _18079 = _18105.xyz;
                float _18083 = _18105.w;
                float3 _18086 = _18111.xyz;
                float _18090 = _18111.w;
                float3 _18093 = _18117.xyz;
                float _18097 = _18117.w;
                float3 _18099 = float3(dot(_18079, in.m_3602) + _18083, dot(_18086, in.m_3602) + _18090, dot(_18093, in.m_3602) + _18097);
                float3 _17861 = _18061.xyz;
                float _17863 = _18061.w;
                float _24154;
                do
                {
                    float3 _18129 = _17861 - abs(_18099);
                    float _18137 = fast::min(_18129.x, fast::min(_18129.y, _18129.z));
                    if (_18137 <= 0.0)
                    {
                        _24154 = 0.0;
                        break;
                    }
                    if (_17863 <= 0.0)
                    {
                        _24154 = 1.0;
                        break;
                    }
                    float _18149 = fast::min(_18137 / _17863, 1.0);
                    _24154 = (_18149 * _18149) * (3.0 - (2.0 * _18149));
                    break;
                } while(false);
                if (_24154 <= 0.0)
                {
                    _24322 = _23975;
                    continue;
                }
                float3 _17872 = as_type<float4>(_1315._m0[_17852 + 4]).xyz;
                float4 _18170 = as_type<float4>(_1315._m0[_17852 + 5]);
                int _18176 = int(((device uint*)&_1315._m0[_17852 + 6])[0u]);
                float _18186 = dot(_18079, _23181);
                float _18192 = dot(_18086, _23181);
                float _18198 = dot(_18093, _23181);
                float3 _18199 = float3(_18186, _18192, _18198);
                float3 _17892 = (in.m_3602 + (_23181 * _18170.x)) + (_4237 * _18170.y);
                float3 _17911 = fast::clamp((((float3(dot(_18079, _17892) + _18083, dot(_18086, _17892) + _18090, dot(_18093, _17892) + _18097) + _17861) / fast::max(_17861 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _17872) - float3(0.5), float3(0.0), _17872 - float3(1.0));
                int3 _17913 = int3(_17872);
                int3 _17920 = min(int3(_17911), max((_17913 - int3(2)), int3(0)));
                float3 _17924 = _17911 - float3(_17920);
                float _18279 = 0.48860299587249755859375 * _18192;
                float _18282 = 0.48860299587249755859375 * _18198;
                float _18285 = 0.48860299587249755859375 * _18186;
                float _18290 = 1.09254801273345947265625 * _18186;
                float _18293 = _18290 * _18192;
                float _18299 = (1.09254801273345947265625 * _18192) * _18198;
                float _18307 = 0.3153919875621795654296875 * (((3.0 * _18198) * _18198) - 1.0);
                float _18313 = _18290 * _18198;
                float _18327 = 0.546274006366729736328125 * ((_18186 * _18186) - (_18192 * _18192));
                int3 _18346 = _17913 - int3(1);
                int3 _18347 = min(_17920, _18346);
                int _18352 = _17913.x;
                int _18356 = _17913.y;
                int _18364 = _18176 + ((_18347.x + (_18352 * (_18347.y + (_18356 * _18347.z)))) * 4);
                float3 _18367 = float3(1.0) - _17924;
                float3 _18385 = (((((float3(_18347) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _18395 = dot(_18385 * rsqrt(fast::max(dot(_18385, _18385), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                float _18398 = _18367.x;
                float _18400 = _18367.y;
                float _18401 = _18398 * _18400;
                float _18403 = _18367.z;
                int _18427 = _18364 + 3;
                float _18413 = ((_18401 * _18403) * ((0.25 * (_18395 * _18395)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18427])[1u])).y > 0.5);
                int _18457 = _18364 + 1;
                int _18461 = _18364 + 2;
                float2 _18473 = float2(as_type<half2>(_1315._m0[_18364].y));
                float2 _18482 = float2(as_type<half2>(_1315._m0[_18457].x));
                float2 _18491 = float2(as_type<half2>(_1315._m0[_18457].w));
                float2 _18500 = float2(as_type<half2>(_1315._m0[_18461].z));
                float3 _18588 = (((((((float3(float2(as_type<half2>(_1315._m0[_18364].x)), _18473.x) * 0.2820949852466583251953125) + (float3(_18473.y, float2(as_type<half2>(_1315._m0[_18364].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_18364].w)), _18482.x) * _18282)) + (float3(_18482.y, float2(as_type<half2>(_1315._m0[_18457].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_18457].z)), _18491.x) * _18293)) + (float3(_18491.y, float2(as_type<half2>(_1315._m0[_18461].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_18461].y)), _18500.x) * _18307)) + (float3(_18500.y, float2(as_type<half2>(_1315._m0[_18461].w))) * _18313);
                int3 _18616 = min((_17920 + int3(1, 0, 0)), _18346);
                int _18633 = _18176 + ((_18616.x + (_18352 * (_18616.y + (_18356 * _18616.z)))) * 4);
                float3 _18654 = (((((float3(_18616) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _18664 = dot(_18654 * rsqrt(fast::max(dot(_18654, _18654), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                float _18670 = _17924.x * _18400;
                int _18696 = _18633 + 3;
                float _18682 = ((_18670 * _18403) * ((0.25 * (_18664 * _18664)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18696])[1u])).y > 0.5);
                int _18726 = _18633 + 1;
                int _18730 = _18633 + 2;
                float2 _18742 = float2(as_type<half2>(_1315._m0[_18633].y));
                float2 _18751 = float2(as_type<half2>(_1315._m0[_18726].x));
                float2 _18760 = float2(as_type<half2>(_1315._m0[_18726].w));
                float2 _18769 = float2(as_type<half2>(_1315._m0[_18730].z));
                float3 _18857 = (((((((float3(float2(as_type<half2>(_1315._m0[_18633].x)), _18742.x) * 0.2820949852466583251953125) + (float3(_18742.y, float2(as_type<half2>(_1315._m0[_18633].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_18633].w)), _18751.x) * _18282)) + (float3(_18751.y, float2(as_type<half2>(_1315._m0[_18726].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_18726].z)), _18760.x) * _18293)) + (float3(_18760.y, float2(as_type<half2>(_1315._m0[_18730].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_18730].y)), _18769.x) * _18307)) + (float3(_18769.y, float2(as_type<half2>(_1315._m0[_18730].w))) * _18313);
                int3 _18885 = min((_17920 + int3(0, 1, 0)), _18346);
                int _18902 = _18176 + ((_18885.x + (_18352 * (_18885.y + (_18356 * _18885.z)))) * 4);
                float3 _18923 = (((((float3(_18885) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _18933 = dot(_18923 * rsqrt(fast::max(dot(_18923, _18923), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                float _18939 = _18398 * _17924.y;
                int _18965 = _18902 + 3;
                float _18951 = ((_18939 * _18403) * ((0.25 * (_18933 * _18933)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18965])[1u])).y > 0.5);
                int _18995 = _18902 + 1;
                int _18999 = _18902 + 2;
                float2 _19011 = float2(as_type<half2>(_1315._m0[_18902].y));
                float2 _19020 = float2(as_type<half2>(_1315._m0[_18995].x));
                float2 _19029 = float2(as_type<half2>(_1315._m0[_18995].w));
                float2 _19038 = float2(as_type<half2>(_1315._m0[_18999].z));
                float3 _19126 = (((((((float3(float2(as_type<half2>(_1315._m0[_18902].x)), _19011.x) * 0.2820949852466583251953125) + (float3(_19011.y, float2(as_type<half2>(_1315._m0[_18902].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_18902].w)), _19020.x) * _18282)) + (float3(_19020.y, float2(as_type<half2>(_1315._m0[_18995].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_18995].z)), _19029.x) * _18293)) + (float3(_19029.y, float2(as_type<half2>(_1315._m0[_18999].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_18999].y)), _19038.x) * _18307)) + (float3(_19038.y, float2(as_type<half2>(_1315._m0[_18999].w))) * _18313);
                int3 _19154 = min((_17920 + int3(1, 1, 0)), _18346);
                int _19171 = _18176 + ((_19154.x + (_18352 * (_19154.y + (_18356 * _19154.z)))) * 4);
                float3 _19192 = (((((float3(_19154) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _19202 = dot(_19192 * rsqrt(fast::max(dot(_19192, _19192), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                float _19208 = _17924.x * _17924.y;
                int _19234 = _19171 + 3;
                float _19220 = ((_19208 * _18403) * ((0.25 * (_19202 * _19202)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19234])[1u])).y > 0.5);
                int _19264 = _19171 + 1;
                int _19268 = _19171 + 2;
                float2 _19280 = float2(as_type<half2>(_1315._m0[_19171].y));
                float2 _19289 = float2(as_type<half2>(_1315._m0[_19264].x));
                float2 _19298 = float2(as_type<half2>(_1315._m0[_19264].w));
                float2 _19307 = float2(as_type<half2>(_1315._m0[_19268].z));
                float3 _19395 = (((((((float3(float2(as_type<half2>(_1315._m0[_19171].x)), _19280.x) * 0.2820949852466583251953125) + (float3(_19280.y, float2(as_type<half2>(_1315._m0[_19171].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_19171].w)), _19289.x) * _18282)) + (float3(_19289.y, float2(as_type<half2>(_1315._m0[_19264].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19264].z)), _19298.x) * _18293)) + (float3(_19298.y, float2(as_type<half2>(_1315._m0[_19268].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_19268].y)), _19307.x) * _18307)) + (float3(_19307.y, float2(as_type<half2>(_1315._m0[_19268].w))) * _18313);
                int3 _19423 = min((_17920 + int3(0, 0, 1)), _18346);
                int _19440 = _18176 + ((_19423.x + (_18352 * (_19423.y + (_18356 * _19423.z)))) * 4);
                float3 _19461 = (((((float3(_19423) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _19471 = dot(_19461 * rsqrt(fast::max(dot(_19461, _19461), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                int _19503 = _19440 + 3;
                float _19489 = ((_18401 * _17924.z) * ((0.25 * (_19471 * _19471)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19503])[1u])).y > 0.5);
                int _19533 = _19440 + 1;
                int _19537 = _19440 + 2;
                float2 _19549 = float2(as_type<half2>(_1315._m0[_19440].y));
                float2 _19558 = float2(as_type<half2>(_1315._m0[_19533].x));
                float2 _19567 = float2(as_type<half2>(_1315._m0[_19533].w));
                float2 _19576 = float2(as_type<half2>(_1315._m0[_19537].z));
                float3 _19664 = (((((((float3(float2(as_type<half2>(_1315._m0[_19440].x)), _19549.x) * 0.2820949852466583251953125) + (float3(_19549.y, float2(as_type<half2>(_1315._m0[_19440].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_19440].w)), _19558.x) * _18282)) + (float3(_19558.y, float2(as_type<half2>(_1315._m0[_19533].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19533].z)), _19567.x) * _18293)) + (float3(_19567.y, float2(as_type<half2>(_1315._m0[_19537].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_19537].y)), _19576.x) * _18307)) + (float3(_19576.y, float2(as_type<half2>(_1315._m0[_19537].w))) * _18313);
                float4 _17991 = (((float4((_18588 + (float3(float2(as_type<half2>(_1315._m0[_18427].x)), float2(as_type<half2>(_1315._m0[_18427].y)).x) * _18327)) * _18413, _18413) + float4((_18857 + (float3(float2(as_type<half2>(_1315._m0[_18696].x)), float2(as_type<half2>(_1315._m0[_18696].y)).x) * _18327)) * _18682, _18682)) + float4((_19126 + (float3(float2(as_type<half2>(_1315._m0[_18965].x)), float2(as_type<half2>(_1315._m0[_18965].y)).x) * _18327)) * _18951, _18951)) + float4((_19395 + (float3(float2(as_type<half2>(_1315._m0[_19234].x)), float2(as_type<half2>(_1315._m0[_19234].y)).x) * _18327)) * _19220, _19220)) + float4((_19664 + (float3(float2(as_type<half2>(_1315._m0[_19503].x)), float2(as_type<half2>(_1315._m0[_19503].y)).x) * _18327)) * _19489, _19489);
                int3 _19692 = min((_17920 + int3(1, 0, 1)), _18346);
                int _19709 = _18176 + ((_19692.x + (_18352 * (_19692.y + (_18356 * _19692.z)))) * 4);
                float3 _19730 = (((((float3(_19692) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _19740 = dot(_19730 * rsqrt(fast::max(dot(_19730, _19730), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                int _19772 = _19709 + 3;
                float _19758 = ((_18670 * _17924.z) * ((0.25 * (_19740 * _19740)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19772])[1u])).y > 0.5);
                int _19802 = _19709 + 1;
                int _19806 = _19709 + 2;
                float2 _19818 = float2(as_type<half2>(_1315._m0[_19709].y));
                float2 _19827 = float2(as_type<half2>(_1315._m0[_19802].x));
                float2 _19836 = float2(as_type<half2>(_1315._m0[_19802].w));
                float2 _19845 = float2(as_type<half2>(_1315._m0[_19806].z));
                float3 _19933 = (((((((float3(float2(as_type<half2>(_1315._m0[_19709].x)), _19818.x) * 0.2820949852466583251953125) + (float3(_19818.y, float2(as_type<half2>(_1315._m0[_19709].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_19709].w)), _19827.x) * _18282)) + (float3(_19827.y, float2(as_type<half2>(_1315._m0[_19802].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_19802].z)), _19836.x) * _18293)) + (float3(_19836.y, float2(as_type<half2>(_1315._m0[_19806].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_19806].y)), _19845.x) * _18307)) + (float3(_19845.y, float2(as_type<half2>(_1315._m0[_19806].w))) * _18313);
                int3 _19961 = min((_17920 + int3(0, 1, 1)), _18346);
                int _19978 = _18176 + ((_19961.x + (_18352 * (_19961.y + (_18356 * _19961.z)))) * 4);
                float3 _19999 = (((((float3(_19961) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _20009 = dot(_19999 * rsqrt(fast::max(dot(_19999, _19999), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                int _20041 = _19978 + 3;
                float _20027 = ((_18939 * _17924.z) * ((0.25 * (_20009 * _20009)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20041])[1u])).y > 0.5);
                int _20071 = _19978 + 1;
                int _20075 = _19978 + 2;
                float2 _20087 = float2(as_type<half2>(_1315._m0[_19978].y));
                float2 _20096 = float2(as_type<half2>(_1315._m0[_20071].x));
                float2 _20105 = float2(as_type<half2>(_1315._m0[_20071].w));
                float2 _20114 = float2(as_type<half2>(_1315._m0[_20075].z));
                float3 _20202 = (((((((float3(float2(as_type<half2>(_1315._m0[_19978].x)), _20087.x) * 0.2820949852466583251953125) + (float3(_20087.y, float2(as_type<half2>(_1315._m0[_19978].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_19978].w)), _20096.x) * _18282)) + (float3(_20096.y, float2(as_type<half2>(_1315._m0[_20071].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_20071].z)), _20105.x) * _18293)) + (float3(_20105.y, float2(as_type<half2>(_1315._m0[_20075].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_20075].y)), _20114.x) * _18307)) + (float3(_20114.y, float2(as_type<half2>(_1315._m0[_20075].w))) * _18313);
                int3 _20230 = min((_17920 + int3(1)), _18346);
                int _20247 = _18176 + ((_20230.x + (_18352 * (_20230.y + (_18356 * _20230.z)))) * 4);
                float3 _20268 = (((((float3(_20230) + float3(0.5)) / _17872) * _17861) * 2.0) - _17861) - _18099;
                float _20278 = dot(_20268 * rsqrt(fast::max(dot(_20268, _20268), 1.0000000133514319600180897396058e-10)), _18199) + 1.0;
                int _20310 = _20247 + 3;
                float _20296 = ((_19208 * _17924.z) * ((0.25 * (_20278 * _20278)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20310])[1u])).y > 0.5);
                int _20340 = _20247 + 1;
                int _20344 = _20247 + 2;
                float2 _20356 = float2(as_type<half2>(_1315._m0[_20247].y));
                float2 _20365 = float2(as_type<half2>(_1315._m0[_20340].x));
                float2 _20374 = float2(as_type<half2>(_1315._m0[_20340].w));
                float2 _20383 = float2(as_type<half2>(_1315._m0[_20344].z));
                float3 _20471 = (((((((float3(float2(as_type<half2>(_1315._m0[_20247].x)), _20356.x) * 0.2820949852466583251953125) + (float3(_20356.y, float2(as_type<half2>(_1315._m0[_20247].z))) * _18279)) + (float3(float2(as_type<half2>(_1315._m0[_20247].w)), _20365.x) * _18282)) + (float3(_20365.y, float2(as_type<half2>(_1315._m0[_20340].y))) * _18285)) + (float3(float2(as_type<half2>(_1315._m0[_20340].z)), _20374.x) * _18293)) + (float3(_20374.y, float2(as_type<half2>(_1315._m0[_20344].x))) * _18299)) + (float3(float2(as_type<half2>(_1315._m0[_20344].y)), _20383.x) * _18307)) + (float3(_20383.y, float2(as_type<half2>(_1315._m0[_20344].w))) * _18313);
                float4 _18030 = ((_17991 + float4((_19933 + (float3(float2(as_type<half2>(_1315._m0[_19772].x)), float2(as_type<half2>(_1315._m0[_19772].y)).x) * _18327)) * _19758, _19758)) + float4((_20202 + (float3(float2(as_type<half2>(_1315._m0[_20041].x)), float2(as_type<half2>(_1315._m0[_20041].y)).x) * _18327)) * _20027, _20027)) + float4((_20471 + (float3(float2(as_type<half2>(_1315._m0[_20310].x)), float2(as_type<half2>(_1315._m0[_20310].y)).x) * _18327)) * _20296, _20296);
                float _18034 = _18030.w;
                float3 _24323;
                if (_18034 > 9.9999997473787516355514526367188e-06)
                {
                    _24323 = mix(_23975, (fast::max(_18030.xyz, float3(0.0)) / float3(_18034)) * _18170.z, float3(_24154));
                }
                else
                {
                    _24323 = _23975;
                }
                _24322 = _24323;
            }
            _23976 = _23975;
        }
        else
        {
            _23976 = _23971;
        }
        _24007 = _23976 * _23321;
    }
    else
    {
        _24007 = mix(mix(_23874, _23167, float3(_2910._m1.y)) + ((_2910._m5.xyz * _5007.xyz) * (float3(1.0) + in.m_4250.yzw)), _317._m7.xyz, float3(_23960));
    }
    float3 _24008;
    if (_317._m33.w > 0.5)
    {
        _24008 = _24007 / (float3(1.0) + _24007);
    }
    else
    {
        _24008 = _24007;
    }
    out.m_5149 = float4(_24008, in.m_4002.w);
    float2 _24153;
    do
    {
        if (in.m_5159.w <= 0.0)
        {
            _24153 = float2(0.0);
            break;
        }
        _24153 = ((in.m_5159.xy / float2(in.m_5159.w)) - (in.m_5158.xy / float2(in.m_5158.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5157 = _24153;
    return out;
}

