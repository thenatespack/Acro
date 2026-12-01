// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: a6d15a9ab9984b30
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

constant float3 _22468 = {};
constant float2 _22500 = {};
constant float4 _22512 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5136 [[color(0)]];
    float2 m_5144 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4237 [[user(locn5)]];
    float4 m_5145 [[user(locn6)]];
    float4 m_5146 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4489 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _4989 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22441;
    float3 _22455;
    float3 _22472;
    float2 _22488;
    float4 _22504;
    float2 _22526;
    float4 _22543;
    float2 _22567;
    float4 _22586;
    if (_3987)
    {
        float3 _5246 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5252 = fast::max(abs(_5246) - float3(0.5), float3(0.0));
        float3 _5255 = _5252 * _5252;
        float3 _5267 = _5255 / float3(fast::max((_5255.x + _5255.y) + _5255.z, 9.9999999392252902907785028219223e-09));
        float3 _5270 = in.m_3014 * _2910._m7.x;
        float3 _5272 = dfdx(in.m_3014);
        float3 _5274 = _5272 * _2910._m7.x;
        float3 _5276 = dfdy(in.m_3014);
        float3 _5278 = _5276 * _2910._m7.x;
        bool _5337 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22429;
        if (_5337)
        {
            _22429 = _5270.yz;
        }
        else
        {
            _22429 = float2(_5270.z, -_5270.y);
        }
        float2 _5286 = _22429 + _2910._m7.zw;
        bool _5354 = _2910._m7.y > 1.5;
        float2 _22430;
        if (_5354)
        {
            _22430 = _5270.zx;
        }
        else
        {
            _22430 = _5270.xz;
        }
        float2 _5291 = _22430 + _2910._m7.zw;
        float2 _22431;
        if (_5337)
        {
            _22431 = _5270.yx;
        }
        else
        {
            _22431 = float2(_5270.x, -_5270.y);
        }
        float2 _5296 = _22431 + _2910._m7.zw;
        float2 _22432;
        if (_5337)
        {
            _22432 = _5274.yz;
        }
        else
        {
            _22432 = float2(_5274.z, -_5274.y);
        }
        float2 _22433;
        if (_5337)
        {
            _22433 = _5278.yz;
        }
        else
        {
            _22433 = float2(_5278.z, -_5278.y);
        }
        float4 _5307 = float4(_22432, _22433);
        float2 _22434;
        if (_5354)
        {
            _22434 = _5274.zx;
        }
        else
        {
            _22434 = _5274.xz;
        }
        float2 _22435;
        if (_5354)
        {
            _22435 = _5278.zx;
        }
        else
        {
            _22435 = _5278.xz;
        }
        float4 _5318 = float4(_22434, _22435);
        float2 _22436;
        if (_5337)
        {
            _22436 = _5274.yx;
        }
        else
        {
            _22436 = float2(_5274.x, -_5274.y);
        }
        float2 _22437;
        if (_5337)
        {
            _22437 = _5278.yx;
        }
        else
        {
            _22437 = float2(_5278.x, -_5278.y);
        }
        float4 _5329 = float4(_22436, _22437);
        float _5493 = _5267.x;
        float4 _22438;
        if (_5493 > 0.0)
        {
            _22438 = _3993.sample(_2567, _5286, gradient2d(_5307.xy, _5307.zw)) * _5493;
        }
        else
        {
            _22438 = float4(0.0);
        }
        float _5512 = _5267.y;
        float4 _22439;
        if (_5512 > 0.0)
        {
            _22439 = _22438 + (_3993.sample(_2567, _5291, gradient2d(_5318.xy, _5318.zw)) * _5512);
        }
        else
        {
            _22439 = _22438;
        }
        float _5531 = _5267.z;
        float4 _22440;
        if (_5531 > 0.0)
        {
            _22440 = _22439 + (_3993.sample(_2567, _5296, gradient2d(_5329.xy, _5329.zw)) * _5531);
        }
        else
        {
            _22440 = _22439;
        }
        _22586 = _5329;
        _22567 = _5296;
        _22543 = _5318;
        _22526 = _5291;
        _22504 = _5307;
        _22488 = _5286;
        _22472 = _5267;
        _22455 = _5246;
        _22441 = _22440;
    }
    else
    {
        _22586 = _22512;
        _22567 = _22500;
        _22543 = _22512;
        _22526 = _22500;
        _22504 = _22512;
        _22488 = _22500;
        _22472 = _22468;
        _22455 = _22468;
        _22441 = _3993.sample(_2567, _3983);
    }
    float3 _4011 = (in.m_4002.xyz * _2910._m0.xyz) * _22441.xyz;
    float3 _22444;
    if (_2910._m1.x > 0.5)
    {
        float2 _4032 = floor(in.m_3602.xz * float2(0.5));
        _22444 = _4011 * ((mod(abs(_4032.x + _4032.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22444 = _4011;
    }
    float3 _22698;
    float _23057;
    float2 _23108;
    if (_2910._m3.w > 0.5)
    {
        float3 _5608;
        float2 _5615;
        float _22442;
        do
        {
            float3 _5579 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5582 = floor(_5579 * float3(1.52587890625e-05));
            float3 _5587 = _5579 - (_5582 * 65536.0);
            float3 _5590 = floor(_5587 * float3(0.00390625));
            float3 _5598 = _5587 - (_5590 * 256.0);
            _5608 = (float3(_5598.x, _5590.x, _5582.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5615 = float2(_5598.y, _5590.y) * float2(0.0039215688593685626983642578125);
            float _5618 = _5582.y - 128.0;
            float _5624 = floor(_5618 * 0.03125) * 0.3333333432674407958984375;
            float3 _5630 = fast::normalize(in.m_2980);
            float _5634 = dot(_5630, in.m_2986.xyz);
            float _5646 = (_5634 / fast::max(length(in.m_2986.xyz - (_5630 * _5634)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5646) < (-2.0))
            {
                _22442 = 0.0;
                break;
            }
            float3 _5654 = in.m_3014 * (4.0 * exp2(mod(_5618, 32.0) * 0.3333333432674407958984375));
            float3 _5698 = floor(_5654);
            float3 _5701 = _5654 - _5698;
            float3 _5709 = (_5701 * _5701) * (float3(3.0) - (_5701 * 2.0));
            uint3 _5776 = uint3(int3(_5698));
            uint _5789 = (((_5776.x * 1597334677u) ^ (_5776.y * 3812015801u)) ^ (_5776.z * 2798796415u)) * 1597334677u;
            uint3 _5804 = uint3(int3(_5698 + float3(1.0, 0.0, 0.0)));
            uint _5817 = (((_5804.x * 1597334677u) ^ (_5804.y * 3812015801u)) ^ (_5804.z * 2798796415u)) * 1597334677u;
            float _5718 = _5709.x;
            uint3 _5832 = uint3(int3(_5698 + float3(0.0, 1.0, 0.0)));
            uint _5845 = (((_5832.x * 1597334677u) ^ (_5832.y * 3812015801u)) ^ (_5832.z * 2798796415u)) * 1597334677u;
            uint3 _5860 = uint3(int3(_5698 + float3(1.0, 1.0, 0.0)));
            uint _5873 = (((_5860.x * 1597334677u) ^ (_5860.y * 3812015801u)) ^ (_5860.z * 2798796415u)) * 1597334677u;
            float _5734 = _5709.y;
            uint3 _5888 = uint3(int3(_5698 + float3(0.0, 0.0, 1.0)));
            uint _5901 = (((_5888.x * 1597334677u) ^ (_5888.y * 3812015801u)) ^ (_5888.z * 2798796415u)) * 1597334677u;
            uint3 _5916 = uint3(int3(_5698 + float3(1.0, 0.0, 1.0)));
            uint _5929 = (((_5916.x * 1597334677u) ^ (_5916.y * 3812015801u)) ^ (_5916.z * 2798796415u)) * 1597334677u;
            uint3 _5944 = uint3(int3(_5698 + float3(0.0, 1.0, 1.0)));
            uint _5957 = (((_5944.x * 1597334677u) ^ (_5944.y * 3812015801u)) ^ (_5944.z * 2798796415u)) * 1597334677u;
            uint3 _5972 = uint3(int3(_5698 + float3(1.0)));
            uint _5985 = (((_5972.x * 1597334677u) ^ (_5972.y * 3812015801u)) ^ (_5972.z * 2798796415u)) * 1597334677u;
            float3 _5660 = (_5654 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6011 = floor(_5660);
            float3 _6014 = _5660 - _6011;
            float3 _6022 = (_6014 * _6014) * (float3(3.0) - (_6014 * 2.0));
            uint3 _6089 = uint3(int3(_6011));
            uint _6102 = (((_6089.x * 1597334677u) ^ (_6089.y * 3812015801u)) ^ (_6089.z * 2798796415u)) * 1597334677u;
            uint3 _6117 = uint3(int3(_6011 + float3(1.0, 0.0, 0.0)));
            uint _6130 = (((_6117.x * 1597334677u) ^ (_6117.y * 3812015801u)) ^ (_6117.z * 2798796415u)) * 1597334677u;
            float _6031 = _6022.x;
            uint3 _6145 = uint3(int3(_6011 + float3(0.0, 1.0, 0.0)));
            uint _6158 = (((_6145.x * 1597334677u) ^ (_6145.y * 3812015801u)) ^ (_6145.z * 2798796415u)) * 1597334677u;
            uint3 _6173 = uint3(int3(_6011 + float3(1.0, 1.0, 0.0)));
            uint _6186 = (((_6173.x * 1597334677u) ^ (_6173.y * 3812015801u)) ^ (_6173.z * 2798796415u)) * 1597334677u;
            float _6047 = _6022.y;
            uint3 _6201 = uint3(int3(_6011 + float3(0.0, 0.0, 1.0)));
            uint _6214 = (((_6201.x * 1597334677u) ^ (_6201.y * 3812015801u)) ^ (_6201.z * 2798796415u)) * 1597334677u;
            uint3 _6229 = uint3(int3(_6011 + float3(1.0, 0.0, 1.0)));
            uint _6242 = (((_6229.x * 1597334677u) ^ (_6229.y * 3812015801u)) ^ (_6229.z * 2798796415u)) * 1597334677u;
            uint3 _6257 = uint3(int3(_6011 + float3(0.0, 1.0, 1.0)));
            uint _6270 = (((_6257.x * 1597334677u) ^ (_6257.y * 3812015801u)) ^ (_6257.z * 2798796415u)) * 1597334677u;
            uint3 _6285 = uint3(int3(_6011 + float3(1.0)));
            uint _6298 = (((_6285.x * 1597334677u) ^ (_6285.y * 3812015801u)) ^ (_6285.z * 2798796415u)) * 1597334677u;
            float _5665 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5624);
            float _5669 = ((mix(mix(mix(float((_5789 ^ (_5789 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5817 ^ (_5817 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5718), mix(float((_5845 ^ (_5845 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5873 ^ (_5873 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5718), _5734), mix(mix(float((_5901 ^ (_5901 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5929 ^ (_5929 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5718), mix(float((_5957 ^ (_5957 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5985 ^ (_5985 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5718), _5734), _5709.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6102 ^ (_6102 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6130 ^ (_6130 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6031), mix(float((_6158 ^ (_6158 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6186 ^ (_6186 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6031), _6047), mix(mix(float((_6214 ^ (_6214 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6242 ^ (_6242 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6031), mix(float((_6270 ^ (_6270 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6298 ^ (_6298 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6031), _6047), _6022.z) * 0.3499999940395355224609375)) - 0.5;
            _22442 = smoothstep(-_5665, _5665, (_5646 + (-24.450000762939453125)) + (_5669 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5624)));
            break;
        } while(false);
        _23108 = _5615;
        _23057 = _22442;
        _22698 = mix(_22444, (in.m_4002.xyz * _5608) * mix(float3(1.0), _22441.xyz * 2.0, float3(0.5)), float3(_22442));
    }
    else
    {
        _23108 = float2(0.0);
        _23057 = 0.0;
        _22698 = _22444;
    }
    float3 _4074 = fast::normalize(in.m_2980);
    bool _4077 = _2910._m6.y > 0.5;
    float3 _22607;
    if (_4077 && _3987)
    {
        bool _6345 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6348 = sign(_22455 + float3(9.9999999747524270787835121154785e-07));
        float3 _22559;
        if (_22472.x > 0.0)
        {
            bool3 _6354 = bool3(_6345);
            float3 _6355 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6354);
            float3 _6358 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6354);
            float3 _6363 = float3(_6348.x, 0.0, 0.0);
            float4 _6476 = _3378.sample(_2567, _22488, gradient2d(_22504.xy, _22504.zw));
            float3 _22515;
            if (_2910._m6.z > 0.5)
            {
                float2 _22514;
                if (_2910._m6.z > 1.5)
                {
                    _22514 = _6476.xw;
                }
                else
                {
                    _22514 = _6476.xy;
                }
                float2 _6538 = (_22514 * 2.0) - float2(1.0);
                _22515 = float3(_6538, sqrt(fast::clamp(1.0 - dot(_6538, _6538), 0.0, 1.0)));
            }
            else
            {
                _22515 = (_6476.xyz * 2.0) - float3(1.0);
            }
            float2 _6560 = _22515.xy * _2910._m4.z;
            float3 _21024 = _22515;
            _21024.x = _6560.x;
            _21024.y = _6560.y;
            float3 _6488 = float3(dot(_22455, _6355), dot(_22455, _6358), dot(_22455, _6363)) + float3(0.0, 0.0, 1.0);
            float3 _6490 = _21024 * float3(-1.0, -1.0, 1.0);
            float3 _6501 = ((_6488 * dot(_6488, _6490)) / float3(_6488.z)) - _6490;
            _22559 = (((_6355 * _6501.x) + (_6358 * _6501.y)) + (_6363 * _6501.z)) * _22472.x;
        }
        else
        {
            _22559 = float3(0.0);
        }
        float3 _22602;
        if (_22472.y > 0.0)
        {
            bool3 _6379 = bool3(_2910._m7.y > 1.5);
            float3 _6380 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6379);
            float3 _6384 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6379);
            float3 _6389 = float3(0.0, _6348.y, 0.0);
            float4 _6581 = _3378.sample(_2567, _22526, gradient2d(_22543.xy, _22543.zw));
            float3 _22553;
            if (_2910._m6.z > 0.5)
            {
                float2 _22552;
                if (_2910._m6.z > 1.5)
                {
                    _22552 = _6581.xw;
                }
                else
                {
                    _22552 = _6581.xy;
                }
                float2 _6643 = (_22552 * 2.0) - float2(1.0);
                _22553 = float3(_6643, sqrt(fast::clamp(1.0 - dot(_6643, _6643), 0.0, 1.0)));
            }
            else
            {
                _22553 = (_6581.xyz * 2.0) - float3(1.0);
            }
            float2 _6665 = _22553.xy * _2910._m4.z;
            float3 _21035 = _22553;
            _21035.x = _6665.x;
            _21035.y = _6665.y;
            float3 _6593 = float3(dot(_22455, _6380), dot(_22455, _6384), dot(_22455, _6389)) + float3(0.0, 0.0, 1.0);
            float3 _6595 = _21035 * float3(-1.0, -1.0, 1.0);
            float3 _6606 = ((_6593 * dot(_6593, _6595)) / float3(_6593.z)) - _6595;
            _22602 = _22559 + ((((_6380 * _6606.x) + (_6384 * _6606.y)) + (_6389 * _6606.z)) * _22472.y);
        }
        else
        {
            _22602 = _22559;
        }
        float3 _22603;
        if (_22472.z > 0.0)
        {
            bool3 _6404 = bool3(_6345);
            float3 _6405 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6404);
            float3 _6408 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6404);
            float3 _6413 = float3(0.0, 0.0, _6348.z);
            float4 _6686 = _3378.sample(_2567, _22567, gradient2d(_22586.xy, _22586.zw));
            float3 _22596;
            if (_2910._m6.z > 0.5)
            {
                float2 _22595;
                if (_2910._m6.z > 1.5)
                {
                    _22595 = _6686.xw;
                }
                else
                {
                    _22595 = _6686.xy;
                }
                float2 _6748 = (_22595 * 2.0) - float2(1.0);
                _22596 = float3(_6748, sqrt(fast::clamp(1.0 - dot(_6748, _6748), 0.0, 1.0)));
            }
            else
            {
                _22596 = (_6686.xyz * 2.0) - float3(1.0);
            }
            float2 _6770 = _22596.xy * _2910._m4.z;
            float3 _21046 = _22596;
            _21046.x = _6770.x;
            _21046.y = _6770.y;
            float3 _6698 = float3(dot(_22455, _6405), dot(_22455, _6408), dot(_22455, _6413)) + float3(0.0, 0.0, 1.0);
            float3 _6700 = _21046 * float3(-1.0, -1.0, 1.0);
            float3 _6711 = ((_6698 * dot(_6698, _6700)) / float3(_6698.z)) - _6700;
            _22603 = _22602 + ((((_6405 * _6711.x) + (_6408 * _6711.y)) + (_6413 * _6711.z)) * _22472.z);
        }
        else
        {
            _22603 = _22602;
        }
        float3 _6434 = cross(in.m_3122, in.m_3124);
        _22607 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6434) * _22603) * ((dot(_6434, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22608;
        if (_4077)
        {
            float3 _4098 = in.m_2986.xyz - (_4074 * dot(_4074, in.m_2986.xyz));
            float3 _22609;
            if (dot(_4098, _4098) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4106 = fast::normalize(_4098);
                float4 _4121 = _3378.sample(_2567, _3983);
                float3 _22448;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22447;
                    if (_2910._m6.z > 1.5)
                    {
                        _22447 = _4121.xw;
                    }
                    else
                    {
                        _22447 = _4121.xy;
                    }
                    float2 _4142 = (_22447 * 2.0) - float2(1.0);
                    _22448 = float3(_4142, sqrt(fast::clamp(1.0 - dot(_4142, _4142), 0.0, 1.0)));
                }
                else
                {
                    _22448 = (_4121.xyz * 2.0) - float3(1.0);
                }
                float2 _4164 = _22448.xy * _2910._m4.z;
                _22609 = fast::normalize(((_4106 * _4164.x) + ((cross(_4074, _4106) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4164.y)) + (_4074 * _22448.z));
            }
            else
            {
                _22609 = _4074;
            }
            _22608 = _22609;
        }
        else
        {
            _22608 = _4074;
        }
        _22607 = _22608;
    }
    bool _4187 = _2910._m5.w > 0.5;
    float _22604;
    if (_4187)
    {
        _22604 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22604 = 0.0;
    }
    bool _4205;
    if (_4187)
    {
        _4205 = !gl_FrontFacing;
    }
    else
    {
        _4205 = _4187;
    }
    float3 _23167;
    if (_4205 && (_22604 <= 0.0))
    {
        _23167 = -_22607;
    }
    else
    {
        _23167 = _22607;
    }
    float3 _4217 = fast::normalize(_317._m4.xyz);
    float3 _4223 = _317._m6.xyz - in.m_3602;
    float3 _4224 = fast::normalize(_4223);
    float3 _4229 = fast::normalize(_4217 + _4224);
    float3 _4235 = _4074 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4240 = in.m_4237.x > 0.5;
    float3 _23153;
    float _23209;
    if ((_317._m5.w > 0.5) && _4240)
    {
        float _22665;
        float3 _22666;
        do
        {
            int _6796 = int(_317._m21.x);
            float _6804 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22610;
            _22610 = 0;
            for (;;)
            {
                bool _6810 = _22610 < (_6796 - 1);
                bool _6818;
                if (_6810)
                {
                    _6818 = _6804 > _317._m16[_22610];
                }
                else
                {
                    _6818 = _6810;
                }
                if (_6818)
                {
                    _22610++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6804 > _317._m16[_22610])
            {
                _22666 = float3(1.0);
                _22665 = 1.0;
                break;
            }
            float _22623;
            do
            {
                float4 _6920 = _317._m14[_22610] * float4(in.m_3602 + (_4235 * _317._m18[_22610]), 1.0);
                float _6923 = _6920.x;
                bool _6924 = _6923 < 0.0;
                bool _6931;
                if (!_6924)
                {
                    _6931 = _6923 > 1.0;
                }
                else
                {
                    _6931 = _6924;
                }
                bool _6938;
                if (!_6931)
                {
                    _6938 = _6920.y < 0.0;
                }
                else
                {
                    _6938 = _6931;
                }
                bool _6945;
                if (!_6938)
                {
                    _6945 = _6920.y > 1.0;
                }
                else
                {
                    _6945 = _6938;
                }
                if (_6945)
                {
                    _22623 = 1.0;
                    break;
                }
                float2 _6958 = float2(float(_22610 & 1), float(_22610 >> 1)) * _317._m23.xy;
                float _6965 = fast::min(_6920.z, 1.0) - _317._m19[_22610];
                float2 _6984 = _317._m22.xy * 0.5;
                float2 _6989 = _6958 + (_6920.xy * _317._m23.xy);
                float4 _7002 = float4(_6958 + _6984, (_6958 + _317._m23.xy) - _6984);
                float _22622;
                do
                {
                    int _7028 = int(_317._m22.z);
                    if (_7028 <= 0)
                    {
                        _22622 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_6989, _7002.xy, _7002.zw), _6965).xy, _6965);
                        break;
                    }
                    float2 _7051 = (_6989 / _317._m22.xy) + float2(0.5);
                    float2 _7052 = floor(_7051);
                    float2 _7057 = _7051 - _7052;
                    float2 _7060 = _7052 - float2(0.5);
                    bool _7064 = _7028 == 1;
                    spvUnsafeArray<float2, 3> _7012;
                    spvUnsafeArray<float2, 3> _7013;
                    if (_7064)
                    {
                        float2 _7067 = _7057 * 2.0;
                        _7012[0] = float2(3.0) - _7067;
                        _7012[1] = float2(1.0) + _7067;
                        _7013[0] = ((float2(2.0) - _7057) / _7012[0]) - float2(1.0);
                        _7013[1] = (_7057 / _7012[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7094 = _7057 * 3.0;
                        _7012[0] = float2(4.0) - _7094;
                        _7012[1] = float2(7.0);
                        _7012[2] = float2(1.0) + _7094;
                        _7013[0] = ((float2(3.0) - (_7057 * 2.0)) / _7012[0]) - float2(2.0);
                        _7013[1] = (float2(3.0) + _7057) / _7012[1];
                        _7013[2] = (_7057 / _7012[2]) + float2(2.0);
                    }
                    int _24260 = _7064 ? 2 : 3;
                    int _22612;
                    float _22615;
                    _22615 = 0.0;
                    _22612 = 0;
                    float _22621;
                    for (; _22612 < _24260; _22615 = _22621, _22612++)
                    {
                        _22621 = _22615;
                        for (int _22618 = 0; _22618 < _24260; )
                        {
                            _22621 += ((_7012[_22618].x * _7012[_22612].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7060 + float2(_7013[_22618].x, _7013[_22612].y)), _7002.xy, _7002.zw), _6965).xy, _6965));
                            _22618++;
                            continue;
                        }
                    }
                    _22622 = _22615 * (_7064 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22623 = _22622;
                break;
            } while(false);
            float3 _22660;
            float _22663;
            if (_6804 > _317._m17[_22610])
            {
                float _6858 = (_6804 - _317._m17[_22610]) / (_317._m16[_22610] - _317._m17[_22610]);
                int _6860 = _22610 + 1;
                float3 _22661;
                float _22664;
                if (_6860 < _6796)
                {
                    float _22643;
                    do
                    {
                        float4 _7207 = _317._m14[_6860] * float4(in.m_3602 + (_4235 * _317._m18[_6860]), 1.0);
                        float _7210 = _7207.x;
                        bool _7211 = _7210 < 0.0;
                        bool _7218;
                        if (!_7211)
                        {
                            _7218 = _7210 > 1.0;
                        }
                        else
                        {
                            _7218 = _7211;
                        }
                        bool _7225;
                        if (!_7218)
                        {
                            _7225 = _7207.y < 0.0;
                        }
                        else
                        {
                            _7225 = _7218;
                        }
                        bool _7232;
                        if (!_7225)
                        {
                            _7232 = _7207.y > 1.0;
                        }
                        else
                        {
                            _7232 = _7225;
                        }
                        if (_7232)
                        {
                            _22643 = 1.0;
                            break;
                        }
                        float2 _7245 = float2(float(_6860 & 1), float(_6860 >> 1)) * _317._m23.xy;
                        float _7252 = fast::min(_7207.z, 1.0) - _317._m19[_6860];
                        float2 _7271 = _317._m22.xy * 0.5;
                        float2 _7276 = _7245 + (_7207.xy * _317._m23.xy);
                        float4 _7289 = float4(_7245 + _7271, (_7245 + _317._m23.xy) - _7271);
                        float _22642;
                        do
                        {
                            int _7315 = int(_317._m22.z);
                            if (_7315 <= 0)
                            {
                                _22642 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7276, _7289.xy, _7289.zw), _7252).xy, _7252);
                                break;
                            }
                            float2 _7338 = (_7276 / _317._m22.xy) + float2(0.5);
                            float2 _7339 = floor(_7338);
                            float2 _7344 = _7338 - _7339;
                            float2 _7347 = _7339 - float2(0.5);
                            bool _7351 = _7315 == 1;
                            spvUnsafeArray<float2, 3> _7299;
                            spvUnsafeArray<float2, 3> _7300;
                            if (_7351)
                            {
                                float2 _7354 = _7344 * 2.0;
                                _7299[0] = float2(3.0) - _7354;
                                _7299[1] = float2(1.0) + _7354;
                                _7300[0] = ((float2(2.0) - _7344) / _7299[0]) - float2(1.0);
                                _7300[1] = (_7344 / _7299[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7381 = _7344 * 3.0;
                                _7299[0] = float2(4.0) - _7381;
                                _7299[1] = float2(7.0);
                                _7299[2] = float2(1.0) + _7381;
                                _7300[0] = ((float2(3.0) - (_7344 * 2.0)) / _7299[0]) - float2(2.0);
                                _7300[1] = (float2(3.0) + _7344) / _7299[1];
                                _7300[2] = (_7344 / _7299[2]) + float2(2.0);
                            }
                            int _24262 = _7351 ? 2 : 3;
                            int _22632;
                            float _22635;
                            _22635 = 0.0;
                            _22632 = 0;
                            float _22641;
                            for (; _22632 < _24262; _22635 = _22641, _22632++)
                            {
                                _22641 = _22635;
                                for (int _22638 = 0; _22638 < _24262; )
                                {
                                    _22641 += ((_7299[_22638].x * _7299[_22632].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7347 + float2(_7300[_22638].x, _7300[_22632].y)), _7289.xy, _7289.zw), _7252).xy, _7252));
                                    _22638++;
                                    continue;
                                }
                            }
                            _22642 = _22635 * (_7351 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22643 = _22642;
                        break;
                    } while(false);
                    _22664 = mix(_22623, _22643, _6858);
                    _22661 = mix(_691[_22610], _691[_6860], float3(_6858));
                }
                else
                {
                    _22664 = mix(_22623, 1.0, _6858);
                    _22661 = _691[_22610];
                }
                _22663 = _22664;
                _22660 = _22661;
            }
            else
            {
                _22663 = _22623;
                _22660 = _691[_22610];
            }
            _22666 = select(float3(1.0), _22660, bool3(_317._m22.w > 0.5));
            _22665 = _22663;
            break;
        } while(false);
        _23209 = _22665;
        _23153 = _22698 * _22666;
    }
    else
    {
        _23209 = 1.0;
        _23153 = _22698;
    }
    float3 _4266 = _317._m5.xyz * _317._m4.w;
    bool _4270 = _2910._m6.w > 0.5;
    float _22996;
    if (_4270)
    {
        _22996 = 1.0;
    }
    else
    {
        float4 _22995;
        if (_3987)
        {
            float4 _22919;
            if (_22472.x > 0.0)
            {
                _22919 = _3916.sample(_2567, _22488, gradient2d(_22504.xy, _22504.zw)) * _22472.x;
            }
            else
            {
                _22919 = float4(0.0);
            }
            float4 _22993;
            if (_22472.y > 0.0)
            {
                _22993 = _22919 + (_3916.sample(_2567, _22526, gradient2d(_22543.xy, _22543.zw)) * _22472.y);
            }
            else
            {
                _22993 = _22919;
            }
            float4 _22994;
            if (_22472.z > 0.0)
            {
                _22994 = _22993 + (_3916.sample(_2567, _22567, gradient2d(_22586.xy, _22586.zw)) * _22472.z);
            }
            else
            {
                _22994 = _22993;
            }
            _22995 = _22994;
        }
        else
        {
            _22995 = _3916.sample(_2567, _3983);
        }
        _22996 = 1.0 + (_2910._m4.w * (_22995.x - 1.0));
    }
    float _4297 = abs(in.m_2986.w);
    float _23307;
    if (_4297 > 0.0)
    {
        _23307 = _22996 * fast::min(_4297, 1.0);
    }
    else
    {
        _23307 = _22996;
    }
    float3 _23860;
    if (!_4187)
    {
        float _4313 = dot(_23167, _4217);
        bool _4338 = _317._m29.x > 0.5;
        float3 _23835;
        if (_4338)
        {
            float _7593 = (_317._m29.z * _23167.x) - (_317._m29.w * _23167.z);
            float _7606 = (_317._m29.w * _23167.x) + (_317._m29.z * _23167.z);
            float _7624 = 1.09254801273345947265625 * _7593;
            spvUnsafeArray<float, 9> _20927 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23167.y, 0.48860299587249755859375 * _7606, 0.48860299587249755859375 * _7593, _7624 * _23167.y, (1.09254801273345947265625 * _23167.y) * _7606, 0.3153919875621795654296875 * (((3.0 * _7606) * _7606) - 1.0), _7624 * _7606, 0.546274006366729736328125 * ((_7593 * _7593) - (_23167.y * _23167.y)) });
            spvUnsafeArray<float, 9> _7538 = _20927;
            float3 _23834;
            _23834 = float3(0.0);
            for (int _23833 = 0; _23833 < 9; )
            {
                _23834 += (_2565.read(uint2((int2(496, 256) + int2(_23833, 0))), 0).xyz * _7538[_23833]);
                _23833++;
                continue;
            }
            _23835 = fast::max(_23834, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23835 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23167.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4363 = (_23153 * ((_23835 * _23307) + ((_4266 * fast::max(_4313, 0.0)) * _23209))) + ((_4266 * ((powr(fast::max(dot(_23167, _4229), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4313))) * _23209);
        float3 _23862;
        if (_317._m34.y > 0.5)
        {
            float3 _23846;
            if (_4338)
            {
                float _7739 = (_317._m29.z * _23167.x) - (_317._m29.w * _23167.z);
                float _7752 = (_317._m29.w * _23167.x) + (_317._m29.z * _23167.z);
                float _7770 = 1.09254801273345947265625 * _7739;
                spvUnsafeArray<float, 9> _20908 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23167.y, 0.48860299587249755859375 * _7752, 0.48860299587249755859375 * _7739, _7770 * _23167.y, (1.09254801273345947265625 * _23167.y) * _7752, 0.3153919875621795654296875 * (((3.0 * _7752) * _7752) - 1.0), _7770 * _7752, 0.546274006366729736328125 * ((_7739 * _7739) - (_23167.y * _23167.y)) });
                spvUnsafeArray<float, 9> _7684 = _20908;
                float3 _23845;
                _23845 = float3(0.0);
                for (int _23844 = 0; _23844 < 9; )
                {
                    _23845 += (_2565.read(uint2((int2(496, 256) + int2(_23844, 0))), 0).xyz * _7684[_23844]);
                    _23844++;
                    continue;
                }
                _23846 = fast::max(_23845, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _23846 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23167.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _7947 = int(_317._m34.y);
            int _7950 = int(_317._m34.x);
            float3 _23852;
            _23852 = _23846;
            float3 _24150;
            for (int _23851 = 0; _23851 < _7947; _23852 = _24150, _23851++)
            {
                int _7962 = 8 * (_7950 + _23851);
                float4 _8171 = as_type<float4>(_1315._m0[_7962 + 3]);
                float4 _8215 = as_type<float4>(_1315._m0[_7962]);
                float4 _8221 = as_type<float4>(_1315._m0[_7962 + 1]);
                float4 _8227 = as_type<float4>(_1315._m0[_7962 + 2]);
                float3 _8189 = _8215.xyz;
                float _8193 = _8215.w;
                float3 _8196 = _8221.xyz;
                float _8200 = _8221.w;
                float3 _8203 = _8227.xyz;
                float _8207 = _8227.w;
                float3 _8209 = float3(dot(_8189, in.m_3602) + _8193, dot(_8196, in.m_3602) + _8200, dot(_8203, in.m_3602) + _8207);
                float3 _7971 = _8171.xyz;
                float _7973 = _8171.w;
                float _24113;
                do
                {
                    float3 _8239 = _7971 - abs(_8209);
                    float _8247 = fast::min(_8239.x, fast::min(_8239.y, _8239.z));
                    if (_8247 <= 0.0)
                    {
                        _24113 = 0.0;
                        break;
                    }
                    if (_7973 <= 0.0)
                    {
                        _24113 = 1.0;
                        break;
                    }
                    float _8259 = fast::min(_8247 / _7973, 1.0);
                    _24113 = (_8259 * _8259) * (3.0 - (2.0 * _8259));
                    break;
                } while(false);
                if (_24113 <= 0.0)
                {
                    _24150 = _23852;
                    continue;
                }
                float3 _7982 = as_type<float4>(_1315._m0[_7962 + 4]).xyz;
                float4 _8280 = as_type<float4>(_1315._m0[_7962 + 5]);
                int _8286 = int(((device uint*)&_1315._m0[_7962 + 6])[0u]);
                float _8296 = dot(_8189, _23167);
                float _8302 = dot(_8196, _23167);
                float _8308 = dot(_8203, _23167);
                float3 _8309 = float3(_8296, _8302, _8308);
                float3 _8002 = (in.m_3602 + (_23167 * _8280.x)) + (_4224 * _8280.y);
                float3 _8021 = fast::clamp((((float3(dot(_8189, _8002) + _8193, dot(_8196, _8002) + _8200, dot(_8203, _8002) + _8207) + _7971) / fast::max(_7971 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _7982) - float3(0.5), float3(0.0), _7982 - float3(1.0));
                int3 _8023 = int3(_7982);
                int3 _8030 = min(int3(_8021), max((_8023 - int3(2)), int3(0)));
                float3 _8034 = _8021 - float3(_8030);
                float _8389 = 0.48860299587249755859375 * _8302;
                float _8392 = 0.48860299587249755859375 * _8308;
                float _8395 = 0.48860299587249755859375 * _8296;
                float _8400 = 1.09254801273345947265625 * _8296;
                float _8403 = _8400 * _8302;
                float _8409 = (1.09254801273345947265625 * _8302) * _8308;
                float _8417 = 0.3153919875621795654296875 * (((3.0 * _8308) * _8308) - 1.0);
                float _8423 = _8400 * _8308;
                float _8437 = 0.546274006366729736328125 * ((_8296 * _8296) - (_8302 * _8302));
                int3 _8456 = _8023 - int3(1);
                int3 _8457 = min(_8030, _8456);
                int _8462 = _8023.x;
                int _8466 = _8023.y;
                int _8474 = _8286 + ((_8457.x + (_8462 * (_8457.y + (_8466 * _8457.z)))) * 4);
                float3 _8477 = float3(1.0) - _8034;
                float3 _8495 = (((((float3(_8457) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _8505 = dot(_8495 * rsqrt(fast::max(dot(_8495, _8495), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                float _8508 = _8477.x;
                float _8510 = _8477.y;
                float _8511 = _8508 * _8510;
                float _8513 = _8477.z;
                int _8537 = _8474 + 3;
                float _8523 = ((_8511 * _8513) * ((0.25 * (_8505 * _8505)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8537])[1u])).y > 0.5);
                int _8567 = _8474 + 1;
                int _8571 = _8474 + 2;
                float2 _8583 = float2(as_type<half2>(_1315._m0[_8474].y));
                float2 _8592 = float2(as_type<half2>(_1315._m0[_8567].x));
                float2 _8601 = float2(as_type<half2>(_1315._m0[_8567].w));
                float2 _8610 = float2(as_type<half2>(_1315._m0[_8571].z));
                float3 _8698 = (((((((float3(float2(as_type<half2>(_1315._m0[_8474].x)), _8583.x) * 0.2820949852466583251953125) + (float3(_8583.y, float2(as_type<half2>(_1315._m0[_8474].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_8474].w)), _8592.x) * _8392)) + (float3(_8592.y, float2(as_type<half2>(_1315._m0[_8567].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_8567].z)), _8601.x) * _8403)) + (float3(_8601.y, float2(as_type<half2>(_1315._m0[_8571].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_8571].y)), _8610.x) * _8417)) + (float3(_8610.y, float2(as_type<half2>(_1315._m0[_8571].w))) * _8423);
                int3 _8726 = min((_8030 + int3(1, 0, 0)), _8456);
                int _8743 = _8286 + ((_8726.x + (_8462 * (_8726.y + (_8466 * _8726.z)))) * 4);
                float3 _8764 = (((((float3(_8726) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _8774 = dot(_8764 * rsqrt(fast::max(dot(_8764, _8764), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                float _8780 = _8034.x * _8510;
                int _8806 = _8743 + 3;
                float _8792 = ((_8780 * _8513) * ((0.25 * (_8774 * _8774)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8806])[1u])).y > 0.5);
                int _8836 = _8743 + 1;
                int _8840 = _8743 + 2;
                float2 _8852 = float2(as_type<half2>(_1315._m0[_8743].y));
                float2 _8861 = float2(as_type<half2>(_1315._m0[_8836].x));
                float2 _8870 = float2(as_type<half2>(_1315._m0[_8836].w));
                float2 _8879 = float2(as_type<half2>(_1315._m0[_8840].z));
                float3 _8967 = (((((((float3(float2(as_type<half2>(_1315._m0[_8743].x)), _8852.x) * 0.2820949852466583251953125) + (float3(_8852.y, float2(as_type<half2>(_1315._m0[_8743].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_8743].w)), _8861.x) * _8392)) + (float3(_8861.y, float2(as_type<half2>(_1315._m0[_8836].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_8836].z)), _8870.x) * _8403)) + (float3(_8870.y, float2(as_type<half2>(_1315._m0[_8840].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_8840].y)), _8879.x) * _8417)) + (float3(_8879.y, float2(as_type<half2>(_1315._m0[_8840].w))) * _8423);
                int3 _8995 = min((_8030 + int3(0, 1, 0)), _8456);
                int _9012 = _8286 + ((_8995.x + (_8462 * (_8995.y + (_8466 * _8995.z)))) * 4);
                float3 _9033 = (((((float3(_8995) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _9043 = dot(_9033 * rsqrt(fast::max(dot(_9033, _9033), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                float _9049 = _8508 * _8034.y;
                int _9075 = _9012 + 3;
                float _9061 = ((_9049 * _8513) * ((0.25 * (_9043 * _9043)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9075])[1u])).y > 0.5);
                int _9105 = _9012 + 1;
                int _9109 = _9012 + 2;
                float2 _9121 = float2(as_type<half2>(_1315._m0[_9012].y));
                float2 _9130 = float2(as_type<half2>(_1315._m0[_9105].x));
                float2 _9139 = float2(as_type<half2>(_1315._m0[_9105].w));
                float2 _9148 = float2(as_type<half2>(_1315._m0[_9109].z));
                float3 _9236 = (((((((float3(float2(as_type<half2>(_1315._m0[_9012].x)), _9121.x) * 0.2820949852466583251953125) + (float3(_9121.y, float2(as_type<half2>(_1315._m0[_9012].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_9012].w)), _9130.x) * _8392)) + (float3(_9130.y, float2(as_type<half2>(_1315._m0[_9105].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_9105].z)), _9139.x) * _8403)) + (float3(_9139.y, float2(as_type<half2>(_1315._m0[_9109].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_9109].y)), _9148.x) * _8417)) + (float3(_9148.y, float2(as_type<half2>(_1315._m0[_9109].w))) * _8423);
                int3 _9264 = min((_8030 + int3(1, 1, 0)), _8456);
                int _9281 = _8286 + ((_9264.x + (_8462 * (_9264.y + (_8466 * _9264.z)))) * 4);
                float3 _9302 = (((((float3(_9264) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _9312 = dot(_9302 * rsqrt(fast::max(dot(_9302, _9302), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                float _9318 = _8034.x * _8034.y;
                int _9344 = _9281 + 3;
                float _9330 = ((_9318 * _8513) * ((0.25 * (_9312 * _9312)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9344])[1u])).y > 0.5);
                int _9374 = _9281 + 1;
                int _9378 = _9281 + 2;
                float2 _9390 = float2(as_type<half2>(_1315._m0[_9281].y));
                float2 _9399 = float2(as_type<half2>(_1315._m0[_9374].x));
                float2 _9408 = float2(as_type<half2>(_1315._m0[_9374].w));
                float2 _9417 = float2(as_type<half2>(_1315._m0[_9378].z));
                float3 _9505 = (((((((float3(float2(as_type<half2>(_1315._m0[_9281].x)), _9390.x) * 0.2820949852466583251953125) + (float3(_9390.y, float2(as_type<half2>(_1315._m0[_9281].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_9281].w)), _9399.x) * _8392)) + (float3(_9399.y, float2(as_type<half2>(_1315._m0[_9374].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_9374].z)), _9408.x) * _8403)) + (float3(_9408.y, float2(as_type<half2>(_1315._m0[_9378].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_9378].y)), _9417.x) * _8417)) + (float3(_9417.y, float2(as_type<half2>(_1315._m0[_9378].w))) * _8423);
                int3 _9533 = min((_8030 + int3(0, 0, 1)), _8456);
                int _9550 = _8286 + ((_9533.x + (_8462 * (_9533.y + (_8466 * _9533.z)))) * 4);
                float3 _9571 = (((((float3(_9533) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _9581 = dot(_9571 * rsqrt(fast::max(dot(_9571, _9571), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                int _9613 = _9550 + 3;
                float _9599 = ((_8511 * _8034.z) * ((0.25 * (_9581 * _9581)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9613])[1u])).y > 0.5);
                int _9643 = _9550 + 1;
                int _9647 = _9550 + 2;
                float2 _9659 = float2(as_type<half2>(_1315._m0[_9550].y));
                float2 _9668 = float2(as_type<half2>(_1315._m0[_9643].x));
                float2 _9677 = float2(as_type<half2>(_1315._m0[_9643].w));
                float2 _9686 = float2(as_type<half2>(_1315._m0[_9647].z));
                float3 _9774 = (((((((float3(float2(as_type<half2>(_1315._m0[_9550].x)), _9659.x) * 0.2820949852466583251953125) + (float3(_9659.y, float2(as_type<half2>(_1315._m0[_9550].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_9550].w)), _9668.x) * _8392)) + (float3(_9668.y, float2(as_type<half2>(_1315._m0[_9643].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_9643].z)), _9677.x) * _8403)) + (float3(_9677.y, float2(as_type<half2>(_1315._m0[_9647].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_9647].y)), _9686.x) * _8417)) + (float3(_9686.y, float2(as_type<half2>(_1315._m0[_9647].w))) * _8423);
                float4 _8101 = (((float4((_8698 + (float3(float2(as_type<half2>(_1315._m0[_8537].x)), float2(as_type<half2>(_1315._m0[_8537].y)).x) * _8437)) * _8523, _8523) + float4((_8967 + (float3(float2(as_type<half2>(_1315._m0[_8806].x)), float2(as_type<half2>(_1315._m0[_8806].y)).x) * _8437)) * _8792, _8792)) + float4((_9236 + (float3(float2(as_type<half2>(_1315._m0[_9075].x)), float2(as_type<half2>(_1315._m0[_9075].y)).x) * _8437)) * _9061, _9061)) + float4((_9505 + (float3(float2(as_type<half2>(_1315._m0[_9344].x)), float2(as_type<half2>(_1315._m0[_9344].y)).x) * _8437)) * _9330, _9330)) + float4((_9774 + (float3(float2(as_type<half2>(_1315._m0[_9613].x)), float2(as_type<half2>(_1315._m0[_9613].y)).x) * _8437)) * _9599, _9599);
                int3 _9802 = min((_8030 + int3(1, 0, 1)), _8456);
                int _9819 = _8286 + ((_9802.x + (_8462 * (_9802.y + (_8466 * _9802.z)))) * 4);
                float3 _9840 = (((((float3(_9802) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _9850 = dot(_9840 * rsqrt(fast::max(dot(_9840, _9840), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                int _9882 = _9819 + 3;
                float _9868 = ((_8780 * _8034.z) * ((0.25 * (_9850 * _9850)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9882])[1u])).y > 0.5);
                int _9912 = _9819 + 1;
                int _9916 = _9819 + 2;
                float2 _9928 = float2(as_type<half2>(_1315._m0[_9819].y));
                float2 _9937 = float2(as_type<half2>(_1315._m0[_9912].x));
                float2 _9946 = float2(as_type<half2>(_1315._m0[_9912].w));
                float2 _9955 = float2(as_type<half2>(_1315._m0[_9916].z));
                float3 _10043 = (((((((float3(float2(as_type<half2>(_1315._m0[_9819].x)), _9928.x) * 0.2820949852466583251953125) + (float3(_9928.y, float2(as_type<half2>(_1315._m0[_9819].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_9819].w)), _9937.x) * _8392)) + (float3(_9937.y, float2(as_type<half2>(_1315._m0[_9912].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_9912].z)), _9946.x) * _8403)) + (float3(_9946.y, float2(as_type<half2>(_1315._m0[_9916].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_9916].y)), _9955.x) * _8417)) + (float3(_9955.y, float2(as_type<half2>(_1315._m0[_9916].w))) * _8423);
                int3 _10071 = min((_8030 + int3(0, 1, 1)), _8456);
                int _10088 = _8286 + ((_10071.x + (_8462 * (_10071.y + (_8466 * _10071.z)))) * 4);
                float3 _10109 = (((((float3(_10071) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _10119 = dot(_10109 * rsqrt(fast::max(dot(_10109, _10109), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                int _10151 = _10088 + 3;
                float _10137 = ((_9049 * _8034.z) * ((0.25 * (_10119 * _10119)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10151])[1u])).y > 0.5);
                int _10181 = _10088 + 1;
                int _10185 = _10088 + 2;
                float2 _10197 = float2(as_type<half2>(_1315._m0[_10088].y));
                float2 _10206 = float2(as_type<half2>(_1315._m0[_10181].x));
                float2 _10215 = float2(as_type<half2>(_1315._m0[_10181].w));
                float2 _10224 = float2(as_type<half2>(_1315._m0[_10185].z));
                float3 _10312 = (((((((float3(float2(as_type<half2>(_1315._m0[_10088].x)), _10197.x) * 0.2820949852466583251953125) + (float3(_10197.y, float2(as_type<half2>(_1315._m0[_10088].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_10088].w)), _10206.x) * _8392)) + (float3(_10206.y, float2(as_type<half2>(_1315._m0[_10181].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_10181].z)), _10215.x) * _8403)) + (float3(_10215.y, float2(as_type<half2>(_1315._m0[_10185].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_10185].y)), _10224.x) * _8417)) + (float3(_10224.y, float2(as_type<half2>(_1315._m0[_10185].w))) * _8423);
                int3 _10340 = min((_8030 + int3(1)), _8456);
                int _10357 = _8286 + ((_10340.x + (_8462 * (_10340.y + (_8466 * _10340.z)))) * 4);
                float3 _10378 = (((((float3(_10340) + float3(0.5)) / _7982) * _7971) * 2.0) - _7971) - _8209;
                float _10388 = dot(_10378 * rsqrt(fast::max(dot(_10378, _10378), 1.0000000133514319600180897396058e-10)), _8309) + 1.0;
                int _10420 = _10357 + 3;
                float _10406 = ((_9318 * _8034.z) * ((0.25 * (_10388 * _10388)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10420])[1u])).y > 0.5);
                int _10450 = _10357 + 1;
                int _10454 = _10357 + 2;
                float2 _10466 = float2(as_type<half2>(_1315._m0[_10357].y));
                float2 _10475 = float2(as_type<half2>(_1315._m0[_10450].x));
                float2 _10484 = float2(as_type<half2>(_1315._m0[_10450].w));
                float2 _10493 = float2(as_type<half2>(_1315._m0[_10454].z));
                float3 _10581 = (((((((float3(float2(as_type<half2>(_1315._m0[_10357].x)), _10466.x) * 0.2820949852466583251953125) + (float3(_10466.y, float2(as_type<half2>(_1315._m0[_10357].z))) * _8389)) + (float3(float2(as_type<half2>(_1315._m0[_10357].w)), _10475.x) * _8392)) + (float3(_10475.y, float2(as_type<half2>(_1315._m0[_10450].y))) * _8395)) + (float3(float2(as_type<half2>(_1315._m0[_10450].z)), _10484.x) * _8403)) + (float3(_10484.y, float2(as_type<half2>(_1315._m0[_10454].x))) * _8409)) + (float3(float2(as_type<half2>(_1315._m0[_10454].y)), _10493.x) * _8417)) + (float3(_10493.y, float2(as_type<half2>(_1315._m0[_10454].w))) * _8423);
                float4 _8140 = ((_8101 + float4((_10043 + (float3(float2(as_type<half2>(_1315._m0[_9882].x)), float2(as_type<half2>(_1315._m0[_9882].y)).x) * _8437)) * _9868, _9868)) + float4((_10312 + (float3(float2(as_type<half2>(_1315._m0[_10151].x)), float2(as_type<half2>(_1315._m0[_10151].y)).x) * _8437)) * _10137, _10137)) + float4((_10581 + (float3(float2(as_type<half2>(_1315._m0[_10420].x)), float2(as_type<half2>(_1315._m0[_10420].y)).x) * _8437)) * _10406, _10406);
                float _8144 = _8140.w;
                float3 _24151;
                if (_8144 > 9.9999997473787516355514526367188e-06)
                {
                    _24151 = mix(_23852, (fast::max(_8140.xyz, float3(0.0)) / float3(_8144)) * _8280.z, float3(_24113));
                }
                else
                {
                    _24151 = _23852;
                }
                _24150 = _24151;
            }
            _23862 = _4363 + ((_23153 * (_23852 - _23846)) * _23307);
        }
        else
        {
            _23862 = _4363;
        }
        float3 _23861;
        if (_317._m13.w > 0.5)
        {
            float2 _10619 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10647 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10619.y) * _317._m13.x) + _10619.x);
            uint _10649 = _10647 >> uint(2);
            uint _10651 = _10647 & 3u;
            uint _10655 = _3731._m0[_10649][_10651] & 65535u;
            uint _10657 = _3731._m0[_10649][_10651] >> uint(16);
            float3 _23863;
            _23863 = _23862;
            float3 _4480;
            spvUnsafeArray<float2, 3> _11065;
            spvUnsafeArray<float2, 3> _11066;
            spvUnsafeArray<float2, 3> _11278;
            spvUnsafeArray<float2, 3> _11279;
            for (uint _23859 = _10655; _23859 < (_10655 + _10657); _23863 = _4480, _23859++)
            {
                uint _10663 = _23859 / 3u;
                uint _10676 = (_3752._m0[_10663 >> uint(2)][_10663 & 3u] >> ((_23859 - (_10663 * 3u)) * 10u)) & 1023u;
                float3 _10693 = _3595._m0[_10676].xyz - in.m_3602;
                float _10696 = dot(_10693, _10693);
                float _10700 = _10696 * _3595._m0[_10676].w;
                float _10705 = fast::clamp(1.0 - (_10700 * _10700), 0.0, 1.0);
                float3 _10710 = _10693 * rsqrt(fast::max(_10696, 9.9999999392252902907785028219223e-09));
                float _10728 = fast::clamp((dot(-_10710, _3637._m0[_10676].xyz) * _3629._m0[_10676].w) + _3637._m0[_10676].w, 0.0, 1.0);
                float3 _10741 = _3629._m0[_10676].xyz * ((((_10705 * _10705) * _10728) * _10728) / fast::max(_10696, 9.9999997473787516355514526367188e-05));
                float3 _24078;
                if (_4240)
                {
                    float _24027;
                    do
                    {
                        uint _10777 = uint(_317._m21.z);
                        if (_10676 < _10777)
                        {
                            float _10799 = _317._m26[_10676].z * fast::max((_317._m15[_10676] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _10823 = _317._m15[_10676] * float4((in.m_3602 + (_4235 * (_10799 * _317._m25.x))) + (_10710 * (_10799 * _317._m25.y)), 1.0);
                            float _10825 = _10823.w;
                            if (_10825 <= 0.0)
                            {
                                _24027 = 1.0;
                                break;
                            }
                            float3 _10834 = _10823.xyz / float3(_10825);
                            float _10836 = _10834.x;
                            bool _10837 = _10836 < 0.0;
                            bool _10844;
                            if (!_10837)
                            {
                                _10844 = _10836 > 1.0;
                            }
                            else
                            {
                                _10844 = _10837;
                            }
                            bool _10851;
                            if (!_10844)
                            {
                                _10851 = _10834.y < 0.0;
                            }
                            else
                            {
                                _10851 = _10844;
                            }
                            bool _10858;
                            if (!_10851)
                            {
                                _10858 = _10834.y > 1.0;
                            }
                            else
                            {
                                _10858 = _10851;
                            }
                            bool _10865;
                            if (!_10858)
                            {
                                _10865 = _10834.z > 1.0;
                            }
                            else
                            {
                                _10865 = _10858;
                            }
                            if (_10865)
                            {
                                _24027 = 1.0;
                                break;
                            }
                            float _10871 = _10834.z;
                            float2 _11037 = _317._m22.xy * 0.5;
                            float2 _11042 = _317._m26[_10676].xy + (_10834.xy * _317._m23.zw);
                            float4 _11055 = float4(_317._m26[_10676].xy + _11037, (_317._m26[_10676].xy + _317._m23.zw) - _11037);
                            float _24026;
                            do
                            {
                                int _11081 = int(_317._m22.z);
                                if (_11081 <= 0)
                                {
                                    float2 _11091 = fast::clamp(_11042, _11055.xy, _11055.zw);
                                    _24026 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11091, _10871).xy, _10871);
                                    break;
                                }
                                float2 _11104 = (_11042 / _317._m22.xy) + float2(0.5);
                                float2 _11105 = floor(_11104);
                                float2 _11110 = _11104 - _11105;
                                float2 _11113 = _11105 - float2(0.5);
                                bool _11117 = _11081 == 1;
                                if (_11117)
                                {
                                    float2 _11120 = _11110 * 2.0;
                                    _11065[0] = float2(3.0) - _11120;
                                    _11065[1] = float2(1.0) + _11120;
                                    _11066[0] = ((float2(2.0) - _11110) / _11065[0]) - float2(1.0);
                                    _11066[1] = (_11110 / _11065[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11147 = _11110 * 3.0;
                                    _11065[0] = float2(4.0) - _11147;
                                    _11065[1] = float2(7.0);
                                    _11065[2] = float2(1.0) + _11147;
                                    _11066[0] = ((float2(3.0) - (_11110 * 2.0)) / _11065[0]) - float2(2.0);
                                    _11066[1] = (float2(3.0) + _11110) / _11065[1];
                                    _11066[2] = (_11110 / _11065[2]) + float2(2.0);
                                }
                                int _24266 = _11117 ? 2 : 3;
                                int _24016;
                                float _24019;
                                _24019 = 0.0;
                                _24016 = 0;
                                float _24025;
                                for (; _24016 < _24266; _24019 = _24025, _24016++)
                                {
                                    _24025 = _24019;
                                    for (int _24022 = 0; _24022 < _24266; )
                                    {
                                        _24025 += ((_11065[_24022].x * _11065[_24016].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11113 + float2(_11066[_24022].x, _11066[_24016].y)), _11055.xy, _11055.zw), _10871).xy, _10871));
                                        _24022++;
                                        continue;
                                    }
                                }
                                _24026 = _24019 * (_11117 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24027 = _24026;
                            break;
                        }
                        uint _10881 = _10676 - _10777;
                        if (_10881 >= uint(_317._m21.w))
                        {
                            _24027 = 1.0;
                            break;
                        }
                        float _10902 = _317._m27[_10881].w * length(in.m_3602 - _317._m27[_10881].xyz);
                        float3 _10920 = ((in.m_3602 + (_4235 * (_10902 * _317._m25.x))) + (_10710 * (_10902 * _317._m25.y))) - _317._m27[_10881].xyz;
                        float3 _10922 = abs(_10920);
                        float _10924 = _10922.x;
                        float _10926 = _10922.y;
                        bool _10927 = _10924 >= _10926;
                        bool _10935;
                        if (_10927)
                        {
                            _10935 = _10924 >= _10922.z;
                        }
                        else
                        {
                            _10935 = _10927;
                        }
                        float _24001;
                        int _24003;
                        if (_10935)
                        {
                            _24003 = (_10920.x > 0.0) ? 0 : 1;
                            _24001 = _10924;
                        }
                        else
                        {
                            float _10947 = _10922.z;
                            bool _10948 = _10926 >= _10947;
                            int _24004;
                            if (_10948)
                            {
                                _24004 = (_10920.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24004 = (_10920.z > 0.0) ? 4 : 5;
                            }
                            _24003 = _24004;
                            _24001 = _10948 ? _10926 : _10947;
                        }
                        if (_24001 <= 0.0)
                        {
                            _24027 = 1.0;
                            break;
                        }
                        float2 _10985 = float2(dot(_10920, _995[_24003]), dot(_10920, _1004[_24003])) / float2(_24001 * _317._m24.z);
                        float _10992 = _317._m28[_10881].z + (_317._m28[_10881].w / _24001);
                        if (_10992 > 1.0)
                        {
                            _24027 = 1.0;
                            break;
                        }
                        float2 _11010 = _317._m28[_10881].xy + (float2(float(spvSMod(_24003, 3)), float(_24003 / 3)) * _317._m24.xy);
                        float2 _11250 = _317._m22.xy * 0.5;
                        float2 _11255 = _11010 + (float2(0.5 + (0.5 * _10985.x), 0.5 - (0.5 * _10985.y)) * _317._m24.xy);
                        float4 _11268 = float4(_11010 + _11250, (_11010 + _317._m24.xy) - _11250);
                        float _24015;
                        do
                        {
                            int _11294 = int(_317._m22.z);
                            if (_11294 <= 0)
                            {
                                _24015 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11255, _11268.xy, _11268.zw), _10992).xy, _10992);
                                break;
                            }
                            float2 _11317 = (_11255 / _317._m22.xy) + float2(0.5);
                            float2 _11318 = floor(_11317);
                            float2 _11323 = _11317 - _11318;
                            float2 _11326 = _11318 - float2(0.5);
                            bool _11330 = _11294 == 1;
                            if (_11330)
                            {
                                float2 _11333 = _11323 * 2.0;
                                _11278[0] = float2(3.0) - _11333;
                                _11278[1] = float2(1.0) + _11333;
                                _11279[0] = ((float2(2.0) - _11323) / _11278[0]) - float2(1.0);
                                _11279[1] = (_11323 / _11278[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11360 = _11323 * 3.0;
                                _11278[0] = float2(4.0) - _11360;
                                _11278[1] = float2(7.0);
                                _11278[2] = float2(1.0) + _11360;
                                _11279[0] = ((float2(3.0) - (_11323 * 2.0)) / _11278[0]) - float2(2.0);
                                _11279[1] = (float2(3.0) + _11323) / _11278[1];
                                _11279[2] = (_11323 / _11278[2]) + float2(2.0);
                            }
                            int _24269 = _11330 ? 2 : 3;
                            int _24005;
                            float _24008;
                            _24008 = 0.0;
                            _24005 = 0;
                            float _24014;
                            for (; _24005 < _24269; _24008 = _24014, _24005++)
                            {
                                _24014 = _24008;
                                for (int _24011 = 0; _24011 < _24269; )
                                {
                                    _24014 += ((_11278[_24011].x * _11278[_24005].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11326 + float2(_11279[_24011].x, _11279[_24005].y)), _11268.xy, _11268.zw), _10992).xy, _10992));
                                    _24011++;
                                    continue;
                                }
                            }
                            _24015 = _24008 * (_11330 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24027 = _24015;
                        break;
                    } while(false);
                    _24078 = _10741 * _24027;
                }
                else
                {
                    _24078 = _10741;
                }
                float _4451 = dot(_23167, _10710);
                _4480 = _23863 + (((_23153 * fast::max(_4451, 0.0)) * _24078) + (_24078 * ((powr(fast::max(dot(_23167, fast::normalize(_10710 + _4224)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4451))));
            }
            _23861 = _23863;
        }
        else
        {
            _23861 = _23862;
        }
        _23860 = _23861;
    }
    else
    {
        float4 _23042;
        if (_3987)
        {
            float4 _23026;
            if (_22472.x > 0.0)
            {
                _23026 = _4489.sample(_2567, _22488, gradient2d(_22504.xy, _22504.zw)) * _22472.x;
            }
            else
            {
                _23026 = float4(0.0);
            }
            float4 _23040;
            if (_22472.y > 0.0)
            {
                _23040 = _23026 + (_4489.sample(_2567, _22526, gradient2d(_22543.xy, _22543.zw)) * _22472.y);
            }
            else
            {
                _23040 = _23026;
            }
            float4 _23041;
            if (_22472.z > 0.0)
            {
                _23041 = _23040 + (_4489.sample(_2567, _22567, gradient2d(_22586.xy, _22586.zw)) * _22472.z);
            }
            else
            {
                _23041 = _23040;
            }
            _23042 = _23041;
        }
        else
        {
            _23042 = _4489.sample(_2567, _3983);
        }
        float _4504 = fast::clamp(_2910._m4.x * _23042.z, 0.0, 1.0);
        float _4512 = fast::clamp(_2910._m4.y * _23042.y, 0.04500000178813934326171875, 1.0);
        float _23145;
        float _23158;
        if (_23057 > 0.0)
        {
            _23158 = mix(_4504, _23108.y, _23057);
            _23145 = mix(_4512, fast::max(_23108.x, 0.04500000178813934326171875), _23057);
        }
        else
        {
            _23158 = _4504;
            _23145 = _4512;
        }
        float _4531 = _23145 * _23145;
        float3 _4536 = _23153 * (1.0 - _23158);
        float3 _4542 = mix(float3(0.039999999105930328369140625), _23153, float3(_23158));
        bool _4546 = _22604 > 0.0;
        float3 _23194;
        if (_4546)
        {
            float3 _4551 = dfdx(in.m_3602);
            float3 _4553 = dfdy(in.m_3602);
            float3 _4554 = cross(_4551, _4553);
            float3 _23195;
            if (dot(_4554, _4554) > 9.9999996826552253889678874634872e-21)
            {
                _23195 = fast::normalize((fast::normalize(_4554) * ((dot(_4554, _4224) < 0.0) ? (-1.0) : 1.0)) + (_23167 - _4074));
            }
            else
            {
                _23195 = _23167;
            }
            _23194 = _23195;
        }
        else
        {
            _23194 = _23167;
        }
        float _4580 = fast::max(dot(_23194, _4224), 9.9999997473787516355514526367188e-05);
        float _4589 = dot(_23194, _4217);
        float _4590 = fast::clamp(_4589, 0.0, 1.0);
        float _4595 = fast::clamp(dot(_23194, _4229), 0.0, 1.0);
        float _4600 = fast::clamp(dot(_4224, _4229), 0.0, 1.0);
        float _23198;
        float _23199;
        if (_4546)
        {
            _23199 = fast::max(_4580, 0.5);
            _23198 = fast::max(_4600, 0.5);
        }
        else
        {
            _23199 = _4580;
            _23198 = _4600;
        }
        float3 _11523 = float3(1.0) - _4542;
        float3 _11526 = _4542 + (_11523 * powr(1.0 - _23198, 5.0));
        float _11533 = _4531 * _4531;
        float _11538 = _11533 - 1.0;
        float _11540 = ((_4595 * _4595) * _11538) + 1.0;
        float _11560 = 1.0 - _11533;
        float _11564 = sqrt(((_23199 * _23199) * _11560) + _11533);
        float3 _4646 = (((((float3(1.0) - _11526) * _4536) * fast::clamp(dot(_23167, _4217), 0.0, 1.0)) + (((_11526 * ((_11533 / ((3.1415927410125732421875 * _11540) * _11540)) * (0.5 / fast::max((_4590 * _11564) + (_23199 * sqrt(((_4590 * _4590) * _11560) + _11533)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4590)) * _4266) * _23209;
        float3 _23321;
        if (_4546)
        {
            _23321 = _4646 + (((((_4536 * _4266) * _23209) * _22604) * fast::clamp(-_4589, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4224, _4217), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23321 = _4646;
        }
        bool _4681 = _317._m29.x > 0.5;
        float3 _23243;
        float2 _23267;
        float3 _23279;
        if (_4681)
        {
            float4 _11597 = _2666.sample(_2668, (((float2(_23199, _23145) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11656 = (_317._m29.z * _23167.x) - (_317._m29.w * _23167.z);
            float _11669 = (_317._m29.w * _23167.x) + (_317._m29.z * _23167.z);
            float _11687 = 1.09254801273345947265625 * _11656;
            spvUnsafeArray<float, 9> _20770 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23167.y, 0.48860299587249755859375 * _11669, 0.48860299587249755859375 * _11656, _11687 * _23167.y, (1.09254801273345947265625 * _23167.y) * _11669, 0.3153919875621795654296875 * (((3.0 * _11669) * _11669) - 1.0), _11687 * _11669, 0.546274006366729736328125 * ((_11656 * _11656) - (_23167.y * _23167.y)) });
            spvUnsafeArray<float, 9> _11601 = _20770;
            float3 _23225;
            _23225 = float3(0.0);
            for (int _23224 = 0; _23224 < 9; )
            {
                _23225 += (_2565.read(uint2((int2(496, 256) + int2(_23224, 0))), 0).xyz * _11601[_23224]);
                _23224++;
                continue;
            }
            float3 _4698 = reflect(-_4224, _23194);
            float _11782 = _4698.x;
            float _11787 = _4698.z;
            float2 _11819 = float2((precise::atan2((_317._m29.z * _11782) - (_317._m29.w * _11787), -((_317._m29.w * _11782) + (_317._m29.z * _11787))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4698.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11751 = _23145 * 5.0;
            int _11754 = min(int(_11751), 4);
            float2 _11840 = (_11819 * float2(_2622[_11754].zw)) - float2(0.5);
            float2 _11842 = floor(_11840);
            float2 _11845 = _11840 - _11842;
            int _11848 = int(_11842.x);
            int _11851 = int(_11842.y);
            int _23228;
            if (_11848 < 0)
            {
                _23228 = _11848 + _2622[_11754].z;
            }
            else
            {
                _23228 = _11848;
            }
            int _23229;
            if (_23228 >= _2622[_11754].z)
            {
                _23229 = _23228 - _2622[_11754].z;
            }
            else
            {
                _23229 = _23228;
            }
            int _11871 = _23229 + 1;
            int _24270 = (_11871 == _2622[_11754].z) ? 0 : _11871;
            int _11886 = min((_11851 + 1), (_2622[_11754].w - 1));
            int _11888 = max(_11851, 0);
            float3 _11941 = float3(_11845.x);
            int _11761 = _11754 + 1;
            float2 _11973 = (_11819 * float2(_2622[_11761].zw)) - float2(0.5);
            float2 _11975 = floor(_11973);
            float2 _11978 = _11973 - _11975;
            int _11981 = int(_11975.x);
            int _11984 = int(_11975.y);
            int _23235;
            if (_11981 < 0)
            {
                _23235 = _11981 + _2622[_11761].z;
            }
            else
            {
                _23235 = _11981;
            }
            int _23236;
            if (_23235 >= _2622[_11761].z)
            {
                _23236 = _23235 - _2622[_11761].z;
            }
            else
            {
                _23236 = _23235;
            }
            int _12004 = _23236 + 1;
            int _24271 = (_12004 == _2622[_11761].z) ? 0 : _12004;
            int _12019 = min((_11984 + 1), (_2622[_11761].w - 1));
            int _12021 = max(_11984, 0);
            float3 _12074 = float3(_11978.x);
            float3 _11776 = mix(mix(mix(_2565.read(uint2((_2622[_11754].xy + int2(_23229, _11888))), 0).xyz, _2565.read(uint2((_2622[_11754].xy + int2(_24270, _11888))), 0).xyz, _11941), mix(_2565.read(uint2((_2622[_11754].xy + int2(_23229, _11886))), 0).xyz, _2565.read(uint2((_2622[_11754].xy + int2(_24270, _11886))), 0).xyz, _11941), float3(_11845.y)), mix(mix(_2565.read(uint2((_2622[_11761].xy + int2(_23236, _12021))), 0).xyz, _2565.read(uint2((_2622[_11761].xy + int2(_24271, _12021))), 0).xyz, _12074), mix(_2565.read(uint2((_2622[_11761].xy + int2(_23236, _12019))), 0).xyz, _2565.read(uint2((_2622[_11761].xy + int2(_24271, _12019))), 0).xyz, _12074), float3(_11978.y)), float3(_11751 - float(_11754))) * _317._m29.y;
            _23279 = fast::max(_23225, float3(0.0)) * _317._m29.y;
            _23267 = _11597.xy;
            _23243 = _11776;
        }
        else
        {
            float4 _12092 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23145) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12094 = _12092.x;
            float3 _12129 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23167.y * 0.5) + 0.5)) * _317._m8.w;
            _23279 = _12129;
            _23267 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12094 * _12094, exp2((-9.27999973297119140625) * _23199)) * _12094) + _12092.y)) + _12092.zw;
            _23243 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4224, _23194).y * 0.5) + 0.5)) * _317._m8.w, _12129, float3(_23145));
        }
        bool _4730;
        if (_4270)
        {
            _4730 = _317._m33.z > 0.5;
        }
        else
        {
            _4730 = _4270;
        }
        float3 _23288;
        if (_4730)
        {
            float3 _23264;
            do
            {
                float _12208 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4235, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23145));
                if (_12208 <= 0.0)
                {
                    _23264 = _23243;
                    break;
                }
                float4 _12233 = _317._m30 * float4(in.m_3602 + ((_23167 - (_317._m31.xyz * dot(_23167, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12246 = ((float2(_12233.x, -_12233.y) / float2(_12233.w)) * 0.5) + float2(0.5);
                float _12250 = _317._m32.z * _23145;
                float3 _23262;
                float _23263;
                _23263 = 0.0;
                _23262 = float3(0.0);
                for (int _23261 = 0; _23261 < 12; )
                {
                    float _12257 = float(_23261);
                    float _12265 = _12257 * 2.3999631404876708984375;
                    float2 _12277 = _12246 + (float2(cos(_12265) * _317._m33.y, sin(_12265)) * (sqrt((_12257 + 0.5) * 0.083333335816860198974609375) * _12250));
                    float2 _12282 = fast::min(_12277, float2(1.0) - _12277);
                    float _12288 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12282.x, _12282.y));
                    float4 _12296 = _3916.sample(_2567, fast::clamp(_12277, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12298 = _12296.xyz;
                    _23263 += (_12296.w * _12288);
                    _23262 += ((_12298 / (float3(1.0) - fast::min(_12298, float3(0.99500000476837158203125)))) * _12288);
                    _23261++;
                    continue;
                }
                _23264 = mix(_23243, (_23262 * float3(0.083333335816860198974609375)) + (_23243 * (1.0 - (_23263 * 0.083333335816860198974609375))), float3(_12208));
                break;
            } while(false);
            _23288 = _23264;
        }
        else
        {
            _23288 = _23243;
        }
        float3 _4750 = (_4542 * _23267.x) + float3(_23267.y);
        float3 _4755 = (float3(1.0) - _4750) * _4536;
        float3 _4766 = _23321 + (((_4755 * _23279) + (_4750 * _23288)) * _23307);
        float3 _23794;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23329;
            if (_317._m34.y > 0.5)
            {
                int _12454 = int(_317._m34.y);
                int _12457 = int(_317._m34.x);
                float3 _23328;
                _23328 = _23279;
                float3 _24120;
                for (int _23327 = 0; _23327 < _12454; _23328 = _24120, _23327++)
                {
                    int _12469 = 8 * (_12457 + _23327);
                    float4 _12678 = as_type<float4>(_1315._m0[_12469 + 3]);
                    float4 _12722 = as_type<float4>(_1315._m0[_12469]);
                    float4 _12728 = as_type<float4>(_1315._m0[_12469 + 1]);
                    float4 _12734 = as_type<float4>(_1315._m0[_12469 + 2]);
                    float3 _12696 = _12722.xyz;
                    float _12700 = _12722.w;
                    float3 _12703 = _12728.xyz;
                    float _12707 = _12728.w;
                    float3 _12710 = _12734.xyz;
                    float _12714 = _12734.w;
                    float3 _12716 = float3(dot(_12696, in.m_3602) + _12700, dot(_12703, in.m_3602) + _12707, dot(_12710, in.m_3602) + _12714);
                    float3 _12478 = _12678.xyz;
                    float _12480 = _12678.w;
                    float _23828;
                    do
                    {
                        float3 _12746 = _12478 - abs(_12716);
                        float _12754 = fast::min(_12746.x, fast::min(_12746.y, _12746.z));
                        if (_12754 <= 0.0)
                        {
                            _23828 = 0.0;
                            break;
                        }
                        if (_12480 <= 0.0)
                        {
                            _23828 = 1.0;
                            break;
                        }
                        float _12766 = fast::min(_12754 / _12480, 1.0);
                        _23828 = (_12766 * _12766) * (3.0 - (2.0 * _12766));
                        break;
                    } while(false);
                    if (_23828 <= 0.0)
                    {
                        _24120 = _23328;
                        continue;
                    }
                    float3 _12489 = as_type<float4>(_1315._m0[_12469 + 4]).xyz;
                    float4 _12787 = as_type<float4>(_1315._m0[_12469 + 5]);
                    int _12793 = int(((device uint*)&_1315._m0[_12469 + 6])[0u]);
                    float _12803 = dot(_12696, _23167);
                    float _12809 = dot(_12703, _23167);
                    float _12815 = dot(_12710, _23167);
                    float3 _12816 = float3(_12803, _12809, _12815);
                    float3 _12509 = (in.m_3602 + (_23167 * _12787.x)) + (_4224 * _12787.y);
                    float3 _12528 = fast::clamp((((float3(dot(_12696, _12509) + _12700, dot(_12703, _12509) + _12707, dot(_12710, _12509) + _12714) + _12478) / fast::max(_12478 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12489) - float3(0.5), float3(0.0), _12489 - float3(1.0));
                    int3 _12530 = int3(_12489);
                    int3 _12537 = min(int3(_12528), max((_12530 - int3(2)), int3(0)));
                    float3 _12541 = _12528 - float3(_12537);
                    float _12896 = 0.48860299587249755859375 * _12809;
                    float _12899 = 0.48860299587249755859375 * _12815;
                    float _12902 = 0.48860299587249755859375 * _12803;
                    float _12907 = 1.09254801273345947265625 * _12803;
                    float _12910 = _12907 * _12809;
                    float _12916 = (1.09254801273345947265625 * _12809) * _12815;
                    float _12924 = 0.3153919875621795654296875 * (((3.0 * _12815) * _12815) - 1.0);
                    float _12930 = _12907 * _12815;
                    float _12944 = 0.546274006366729736328125 * ((_12803 * _12803) - (_12809 * _12809));
                    int3 _12963 = _12530 - int3(1);
                    int3 _12964 = min(_12537, _12963);
                    int _12969 = _12530.x;
                    int _12973 = _12530.y;
                    int _12981 = _12793 + ((_12964.x + (_12969 * (_12964.y + (_12973 * _12964.z)))) * 4);
                    float3 _12984 = float3(1.0) - _12541;
                    float3 _13002 = (((((float3(_12964) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _13012 = dot(_13002 * rsqrt(fast::max(dot(_13002, _13002), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    float _13015 = _12984.x;
                    float _13017 = _12984.y;
                    float _13018 = _13015 * _13017;
                    float _13020 = _12984.z;
                    int _13044 = _12981 + 3;
                    float _13030 = ((_13018 * _13020) * ((0.25 * (_13012 * _13012)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13044])[1u])).y > 0.5);
                    int _13074 = _12981 + 1;
                    int _13078 = _12981 + 2;
                    float2 _13090 = float2(as_type<half2>(_1315._m0[_12981].y));
                    float2 _13099 = float2(as_type<half2>(_1315._m0[_13074].x));
                    float2 _13108 = float2(as_type<half2>(_1315._m0[_13074].w));
                    float2 _13117 = float2(as_type<half2>(_1315._m0[_13078].z));
                    float3 _13205 = (((((((float3(float2(as_type<half2>(_1315._m0[_12981].x)), _13090.x) * 0.2820949852466583251953125) + (float3(_13090.y, float2(as_type<half2>(_1315._m0[_12981].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_12981].w)), _13099.x) * _12899)) + (float3(_13099.y, float2(as_type<half2>(_1315._m0[_13074].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_13074].z)), _13108.x) * _12910)) + (float3(_13108.y, float2(as_type<half2>(_1315._m0[_13078].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_13078].y)), _13117.x) * _12924)) + (float3(_13117.y, float2(as_type<half2>(_1315._m0[_13078].w))) * _12930);
                    int3 _13233 = min((_12537 + int3(1, 0, 0)), _12963);
                    int _13250 = _12793 + ((_13233.x + (_12969 * (_13233.y + (_12973 * _13233.z)))) * 4);
                    float3 _13271 = (((((float3(_13233) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _13281 = dot(_13271 * rsqrt(fast::max(dot(_13271, _13271), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    float _13287 = _12541.x * _13017;
                    int _13313 = _13250 + 3;
                    float _13299 = ((_13287 * _13020) * ((0.25 * (_13281 * _13281)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13313])[1u])).y > 0.5);
                    int _13343 = _13250 + 1;
                    int _13347 = _13250 + 2;
                    float2 _13359 = float2(as_type<half2>(_1315._m0[_13250].y));
                    float2 _13368 = float2(as_type<half2>(_1315._m0[_13343].x));
                    float2 _13377 = float2(as_type<half2>(_1315._m0[_13343].w));
                    float2 _13386 = float2(as_type<half2>(_1315._m0[_13347].z));
                    float3 _13474 = (((((((float3(float2(as_type<half2>(_1315._m0[_13250].x)), _13359.x) * 0.2820949852466583251953125) + (float3(_13359.y, float2(as_type<half2>(_1315._m0[_13250].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_13250].w)), _13368.x) * _12899)) + (float3(_13368.y, float2(as_type<half2>(_1315._m0[_13343].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_13343].z)), _13377.x) * _12910)) + (float3(_13377.y, float2(as_type<half2>(_1315._m0[_13347].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_13347].y)), _13386.x) * _12924)) + (float3(_13386.y, float2(as_type<half2>(_1315._m0[_13347].w))) * _12930);
                    int3 _13502 = min((_12537 + int3(0, 1, 0)), _12963);
                    int _13519 = _12793 + ((_13502.x + (_12969 * (_13502.y + (_12973 * _13502.z)))) * 4);
                    float3 _13540 = (((((float3(_13502) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _13550 = dot(_13540 * rsqrt(fast::max(dot(_13540, _13540), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    float _13556 = _13015 * _12541.y;
                    int _13582 = _13519 + 3;
                    float _13568 = ((_13556 * _13020) * ((0.25 * (_13550 * _13550)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13582])[1u])).y > 0.5);
                    int _13612 = _13519 + 1;
                    int _13616 = _13519 + 2;
                    float2 _13628 = float2(as_type<half2>(_1315._m0[_13519].y));
                    float2 _13637 = float2(as_type<half2>(_1315._m0[_13612].x));
                    float2 _13646 = float2(as_type<half2>(_1315._m0[_13612].w));
                    float2 _13655 = float2(as_type<half2>(_1315._m0[_13616].z));
                    float3 _13743 = (((((((float3(float2(as_type<half2>(_1315._m0[_13519].x)), _13628.x) * 0.2820949852466583251953125) + (float3(_13628.y, float2(as_type<half2>(_1315._m0[_13519].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_13519].w)), _13637.x) * _12899)) + (float3(_13637.y, float2(as_type<half2>(_1315._m0[_13612].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_13612].z)), _13646.x) * _12910)) + (float3(_13646.y, float2(as_type<half2>(_1315._m0[_13616].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_13616].y)), _13655.x) * _12924)) + (float3(_13655.y, float2(as_type<half2>(_1315._m0[_13616].w))) * _12930);
                    int3 _13771 = min((_12537 + int3(1, 1, 0)), _12963);
                    int _13788 = _12793 + ((_13771.x + (_12969 * (_13771.y + (_12973 * _13771.z)))) * 4);
                    float3 _13809 = (((((float3(_13771) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _13819 = dot(_13809 * rsqrt(fast::max(dot(_13809, _13809), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    float _13825 = _12541.x * _12541.y;
                    int _13851 = _13788 + 3;
                    float _13837 = ((_13825 * _13020) * ((0.25 * (_13819 * _13819)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13851])[1u])).y > 0.5);
                    int _13881 = _13788 + 1;
                    int _13885 = _13788 + 2;
                    float2 _13897 = float2(as_type<half2>(_1315._m0[_13788].y));
                    float2 _13906 = float2(as_type<half2>(_1315._m0[_13881].x));
                    float2 _13915 = float2(as_type<half2>(_1315._m0[_13881].w));
                    float2 _13924 = float2(as_type<half2>(_1315._m0[_13885].z));
                    float3 _14012 = (((((((float3(float2(as_type<half2>(_1315._m0[_13788].x)), _13897.x) * 0.2820949852466583251953125) + (float3(_13897.y, float2(as_type<half2>(_1315._m0[_13788].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_13788].w)), _13906.x) * _12899)) + (float3(_13906.y, float2(as_type<half2>(_1315._m0[_13881].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_13881].z)), _13915.x) * _12910)) + (float3(_13915.y, float2(as_type<half2>(_1315._m0[_13885].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_13885].y)), _13924.x) * _12924)) + (float3(_13924.y, float2(as_type<half2>(_1315._m0[_13885].w))) * _12930);
                    int3 _14040 = min((_12537 + int3(0, 0, 1)), _12963);
                    int _14057 = _12793 + ((_14040.x + (_12969 * (_14040.y + (_12973 * _14040.z)))) * 4);
                    float3 _14078 = (((((float3(_14040) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _14088 = dot(_14078 * rsqrt(fast::max(dot(_14078, _14078), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    int _14120 = _14057 + 3;
                    float _14106 = ((_13018 * _12541.z) * ((0.25 * (_14088 * _14088)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14120])[1u])).y > 0.5);
                    int _14150 = _14057 + 1;
                    int _14154 = _14057 + 2;
                    float2 _14166 = float2(as_type<half2>(_1315._m0[_14057].y));
                    float2 _14175 = float2(as_type<half2>(_1315._m0[_14150].x));
                    float2 _14184 = float2(as_type<half2>(_1315._m0[_14150].w));
                    float2 _14193 = float2(as_type<half2>(_1315._m0[_14154].z));
                    float3 _14281 = (((((((float3(float2(as_type<half2>(_1315._m0[_14057].x)), _14166.x) * 0.2820949852466583251953125) + (float3(_14166.y, float2(as_type<half2>(_1315._m0[_14057].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_14057].w)), _14175.x) * _12899)) + (float3(_14175.y, float2(as_type<half2>(_1315._m0[_14150].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_14150].z)), _14184.x) * _12910)) + (float3(_14184.y, float2(as_type<half2>(_1315._m0[_14154].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_14154].y)), _14193.x) * _12924)) + (float3(_14193.y, float2(as_type<half2>(_1315._m0[_14154].w))) * _12930);
                    float4 _12608 = (((float4((_13205 + (float3(float2(as_type<half2>(_1315._m0[_13044].x)), float2(as_type<half2>(_1315._m0[_13044].y)).x) * _12944)) * _13030, _13030) + float4((_13474 + (float3(float2(as_type<half2>(_1315._m0[_13313].x)), float2(as_type<half2>(_1315._m0[_13313].y)).x) * _12944)) * _13299, _13299)) + float4((_13743 + (float3(float2(as_type<half2>(_1315._m0[_13582].x)), float2(as_type<half2>(_1315._m0[_13582].y)).x) * _12944)) * _13568, _13568)) + float4((_14012 + (float3(float2(as_type<half2>(_1315._m0[_13851].x)), float2(as_type<half2>(_1315._m0[_13851].y)).x) * _12944)) * _13837, _13837)) + float4((_14281 + (float3(float2(as_type<half2>(_1315._m0[_14120].x)), float2(as_type<half2>(_1315._m0[_14120].y)).x) * _12944)) * _14106, _14106);
                    int3 _14309 = min((_12537 + int3(1, 0, 1)), _12963);
                    int _14326 = _12793 + ((_14309.x + (_12969 * (_14309.y + (_12973 * _14309.z)))) * 4);
                    float3 _14347 = (((((float3(_14309) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _14357 = dot(_14347 * rsqrt(fast::max(dot(_14347, _14347), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    int _14389 = _14326 + 3;
                    float _14375 = ((_13287 * _12541.z) * ((0.25 * (_14357 * _14357)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14389])[1u])).y > 0.5);
                    int _14419 = _14326 + 1;
                    int _14423 = _14326 + 2;
                    float2 _14435 = float2(as_type<half2>(_1315._m0[_14326].y));
                    float2 _14444 = float2(as_type<half2>(_1315._m0[_14419].x));
                    float2 _14453 = float2(as_type<half2>(_1315._m0[_14419].w));
                    float2 _14462 = float2(as_type<half2>(_1315._m0[_14423].z));
                    float3 _14550 = (((((((float3(float2(as_type<half2>(_1315._m0[_14326].x)), _14435.x) * 0.2820949852466583251953125) + (float3(_14435.y, float2(as_type<half2>(_1315._m0[_14326].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_14326].w)), _14444.x) * _12899)) + (float3(_14444.y, float2(as_type<half2>(_1315._m0[_14419].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_14419].z)), _14453.x) * _12910)) + (float3(_14453.y, float2(as_type<half2>(_1315._m0[_14423].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_14423].y)), _14462.x) * _12924)) + (float3(_14462.y, float2(as_type<half2>(_1315._m0[_14423].w))) * _12930);
                    int3 _14578 = min((_12537 + int3(0, 1, 1)), _12963);
                    int _14595 = _12793 + ((_14578.x + (_12969 * (_14578.y + (_12973 * _14578.z)))) * 4);
                    float3 _14616 = (((((float3(_14578) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _14626 = dot(_14616 * rsqrt(fast::max(dot(_14616, _14616), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    int _14658 = _14595 + 3;
                    float _14644 = ((_13556 * _12541.z) * ((0.25 * (_14626 * _14626)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14658])[1u])).y > 0.5);
                    int _14688 = _14595 + 1;
                    int _14692 = _14595 + 2;
                    float2 _14704 = float2(as_type<half2>(_1315._m0[_14595].y));
                    float2 _14713 = float2(as_type<half2>(_1315._m0[_14688].x));
                    float2 _14722 = float2(as_type<half2>(_1315._m0[_14688].w));
                    float2 _14731 = float2(as_type<half2>(_1315._m0[_14692].z));
                    float3 _14819 = (((((((float3(float2(as_type<half2>(_1315._m0[_14595].x)), _14704.x) * 0.2820949852466583251953125) + (float3(_14704.y, float2(as_type<half2>(_1315._m0[_14595].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_14595].w)), _14713.x) * _12899)) + (float3(_14713.y, float2(as_type<half2>(_1315._m0[_14688].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_14688].z)), _14722.x) * _12910)) + (float3(_14722.y, float2(as_type<half2>(_1315._m0[_14692].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_14692].y)), _14731.x) * _12924)) + (float3(_14731.y, float2(as_type<half2>(_1315._m0[_14692].w))) * _12930);
                    int3 _14847 = min((_12537 + int3(1)), _12963);
                    int _14864 = _12793 + ((_14847.x + (_12969 * (_14847.y + (_12973 * _14847.z)))) * 4);
                    float3 _14885 = (((((float3(_14847) + float3(0.5)) / _12489) * _12478) * 2.0) - _12478) - _12716;
                    float _14895 = dot(_14885 * rsqrt(fast::max(dot(_14885, _14885), 1.0000000133514319600180897396058e-10)), _12816) + 1.0;
                    int _14927 = _14864 + 3;
                    float _14913 = ((_13825 * _12541.z) * ((0.25 * (_14895 * _14895)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14927])[1u])).y > 0.5);
                    int _14957 = _14864 + 1;
                    int _14961 = _14864 + 2;
                    float2 _14973 = float2(as_type<half2>(_1315._m0[_14864].y));
                    float2 _14982 = float2(as_type<half2>(_1315._m0[_14957].x));
                    float2 _14991 = float2(as_type<half2>(_1315._m0[_14957].w));
                    float2 _15000 = float2(as_type<half2>(_1315._m0[_14961].z));
                    float3 _15088 = (((((((float3(float2(as_type<half2>(_1315._m0[_14864].x)), _14973.x) * 0.2820949852466583251953125) + (float3(_14973.y, float2(as_type<half2>(_1315._m0[_14864].z))) * _12896)) + (float3(float2(as_type<half2>(_1315._m0[_14864].w)), _14982.x) * _12899)) + (float3(_14982.y, float2(as_type<half2>(_1315._m0[_14957].y))) * _12902)) + (float3(float2(as_type<half2>(_1315._m0[_14957].z)), _14991.x) * _12910)) + (float3(_14991.y, float2(as_type<half2>(_1315._m0[_14961].x))) * _12916)) + (float3(float2(as_type<half2>(_1315._m0[_14961].y)), _15000.x) * _12924)) + (float3(_15000.y, float2(as_type<half2>(_1315._m0[_14961].w))) * _12930);
                    float4 _12647 = ((_12608 + float4((_14550 + (float3(float2(as_type<half2>(_1315._m0[_14389].x)), float2(as_type<half2>(_1315._m0[_14389].y)).x) * _12944)) * _14375, _14375)) + float4((_14819 + (float3(float2(as_type<half2>(_1315._m0[_14658].x)), float2(as_type<half2>(_1315._m0[_14658].y)).x) * _12944)) * _14644, _14644)) + float4((_15088 + (float3(float2(as_type<half2>(_1315._m0[_14927].x)), float2(as_type<half2>(_1315._m0[_14927].y)).x) * _12944)) * _14913, _14913);
                    float _12651 = _12647.w;
                    float3 _24121;
                    if (_12651 > 9.9999997473787516355514526367188e-06)
                    {
                        _24121 = mix(_23328, (fast::max(_12647.xyz, float3(0.0)) / float3(_12651)) * _12787.z, float3(_23828));
                    }
                    else
                    {
                        _24121 = _23328;
                    }
                    _24120 = _24121;
                }
                _23329 = _23328;
            }
            else
            {
                _23329 = _23279;
            }
            float3 _23557;
            if (_317._m34.x > 0.5)
            {
                float3 _23366;
                if (_4681)
                {
                    float3 _4811 = reflect(-_4224, _23194);
                    float _15153 = _4811.x;
                    float _15158 = _4811.z;
                    float2 _15190 = float2((precise::atan2((_317._m29.z * _15153) - (_317._m29.w * _15158), -((_317._m29.w * _15153) + (_317._m29.z * _15158))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4811.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15122 = _23145 * 5.0;
                    int _15125 = min(int(_15122), 4);
                    float2 _15211 = (_15190 * float2(_2622[_15125].zw)) - float2(0.5);
                    float2 _15213 = floor(_15211);
                    float2 _15216 = _15211 - _15213;
                    int _15219 = int(_15213.x);
                    int _15222 = int(_15213.y);
                    int _23352;
                    if (_15219 < 0)
                    {
                        _23352 = _15219 + _2622[_15125].z;
                    }
                    else
                    {
                        _23352 = _15219;
                    }
                    int _23353;
                    if (_23352 >= _2622[_15125].z)
                    {
                        _23353 = _23352 - _2622[_15125].z;
                    }
                    else
                    {
                        _23353 = _23352;
                    }
                    int _15242 = _23353 + 1;
                    int _24272 = (_15242 == _2622[_15125].z) ? 0 : _15242;
                    int _15257 = min((_15222 + 1), (_2622[_15125].w - 1));
                    int _15259 = max(_15222, 0);
                    float3 _15312 = float3(_15216.x);
                    int _15132 = _15125 + 1;
                    float2 _15344 = (_15190 * float2(_2622[_15132].zw)) - float2(0.5);
                    float2 _15346 = floor(_15344);
                    float2 _15349 = _15344 - _15346;
                    int _15352 = int(_15346.x);
                    int _15355 = int(_15346.y);
                    int _23359;
                    if (_15352 < 0)
                    {
                        _23359 = _15352 + _2622[_15132].z;
                    }
                    else
                    {
                        _23359 = _15352;
                    }
                    int _23360;
                    if (_23359 >= _2622[_15132].z)
                    {
                        _23360 = _23359 - _2622[_15132].z;
                    }
                    else
                    {
                        _23360 = _23359;
                    }
                    int _15375 = _23360 + 1;
                    int _24273 = (_15375 == _2622[_15132].z) ? 0 : _15375;
                    int _15390 = min((_15355 + 1), (_2622[_15132].w - 1));
                    int _15392 = max(_15355, 0);
                    float3 _15445 = float3(_15349.x);
                    float3 _15147 = mix(mix(mix(_2565.read(uint2((_2622[_15125].xy + int2(_23353, _15259))), 0).xyz, _2565.read(uint2((_2622[_15125].xy + int2(_24272, _15259))), 0).xyz, _15312), mix(_2565.read(uint2((_2622[_15125].xy + int2(_23353, _15257))), 0).xyz, _2565.read(uint2((_2622[_15125].xy + int2(_24272, _15257))), 0).xyz, _15312), float3(_15216.y)), mix(mix(_2565.read(uint2((_2622[_15132].xy + int2(_23360, _15392))), 0).xyz, _2565.read(uint2((_2622[_15132].xy + int2(_24273, _15392))), 0).xyz, _15445), mix(_2565.read(uint2((_2622[_15132].xy + int2(_23360, _15390))), 0).xyz, _2565.read(uint2((_2622[_15132].xy + int2(_24273, _15390))), 0).xyz, _15445), float3(_15349.y)), float3(_15122 - float(_15125))) * _317._m29.y;
                    _23366 = _15147;
                }
                else
                {
                    _23366 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4224, _23194).y * 0.5) + 0.5)) * _317._m8.w, _23279, float3(_23145));
                }
                float3 _4831 = reflect(-_4224, _23194);
                int _15511 = int(_317._m34.x);
                float _23382;
                float3 _23448;
                _23448 = float3(0.0);
                _23382 = 0.0;
                float _24134;
                float3 _24135;
                for (int _23381 = 0; _23381 < _15511; _23448 = _24135, _23382 = _24134, _23381++)
                {
                    if (_23382 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15523 = _23381 * 8;
                    float4 _15638 = as_type<float4>(_1315._m0[_15523]);
                    float4 _15644 = as_type<float4>(_1315._m0[_15523 + 1]);
                    float4 _15650 = as_type<float4>(_1315._m0[_15523 + 2]);
                    float3 _15612 = _15638.xyz;
                    float3 _15619 = _15644.xyz;
                    float3 _15626 = _15650.xyz;
                    float3 _15632 = float3(dot(_15612, in.m_3602) + _15638.w, dot(_15619, in.m_3602) + _15644.w, dot(_15626, in.m_3602) + _15650.w);
                    float4 _15656 = as_type<float4>(_1315._m0[_15523 + 3]);
                    float _15534 = _15656.w;
                    float _23383;
                    do
                    {
                        float3 _15668 = _15656.xyz - abs(_15632);
                        float _15676 = fast::min(_15668.x, fast::min(_15668.y, _15668.z));
                        if (_15676 <= 0.0)
                        {
                            _23383 = 0.0;
                            break;
                        }
                        if (_15534 <= 0.0)
                        {
                            _23383 = 1.0;
                            break;
                        }
                        float _15688 = fast::min(_15676 / _15534, 1.0);
                        _23383 = (_15688 * _15688) * (3.0 - (2.0 * _15688));
                        break;
                    } while(false);
                    if (_23383 <= 0.0)
                    {
                        _24135 = _23448;
                        _24134 = _23382;
                        continue;
                    }
                    float4 _15703 = as_type<float4>(_1315._m0[_15523 + 4]);
                    float4 _15709 = as_type<float4>(_1315._m0[_15523 + 5]);
                    float3 _15732 = float3(dot(_15612, _4831), dot(_15619, _4831), dot(_15626, _4831));
                    float3 _23385;
                    if (_15703.w > 0.5)
                    {
                        float3 _15556 = _15703.xyz;
                        float3 _15762 = -_15556;
                        float3 _15764 = fast::clamp(_15632, _15762, _15556);
                        float3 _15774 = step(float3(9.9999999747524270787835121154785e-07), abs(_15732));
                        float3 _15784 = mix(float3(1000000015047466219876688855040.0), (mix(_15762, _15556, step(float3(0.0), _15732)) - _15764) / mix(float3(9.9999999747524270787835121154785e-07), _15732, _15774), _15774);
                        float3 _15800 = (_15764 + (_15732 * fast::max(fast::min(_15784.x, fast::min(_15784.y, _15784.z)), 0.0))) - _15709.xyz;
                        float3 _23384;
                        if (dot(_15800, _15800) > 9.9999999600419720025001879548654e-13)
                        {
                            _23384 = fast::normalize(_15800);
                        }
                        else
                        {
                            _23384 = _15732;
                        }
                        _23385 = _23384;
                    }
                    else
                    {
                        _23385 = _15732;
                    }
                    int _15817 = int(((device uint*)&_1315._m0[_15523 + 6])[0u]);
                    float2 _15867 = float2((precise::atan2(_23385.x, -_23385.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23385.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15833 = _23145 * 5.0;
                    int _15836 = min(int(_15833), 4);
                    int _15907 = _15817 + _1387[_15836].x;
                    float2 _15914 = (_15867 * float2(_1387[_15836].yz)) - float2(0.5);
                    float2 _15916 = floor(_15914);
                    float2 _15919 = _15914 - _15916;
                    int _15922 = int(_15916.x);
                    int _15925 = int(_15916.y);
                    int _23386;
                    if (_15922 < 0)
                    {
                        _23386 = _15922 + _1387[_15836].y;
                    }
                    else
                    {
                        _23386 = _15922;
                    }
                    int _23387;
                    if (_23386 >= _1387[_15836].y)
                    {
                        _23387 = _23386 - _1387[_15836].y;
                    }
                    else
                    {
                        _23387 = _23386;
                    }
                    int _15945 = _23387 + 1;
                    int _24274 = (_15945 == _1387[_15836].y) ? 0 : _15945;
                    int _16013 = _15907 + (max(_15925, 0) * _1387[_15836].y);
                    int _16015 = _16013 + _23387;
                    int _16017 = _16015 >> 1;
                    uint2 _23393;
                    if ((_16015 & 1) == 0)
                    {
                        _23393 = _1315._m0[_16017].xy;
                    }
                    else
                    {
                        _23393 = _1315._m0[_16017].zw;
                    }
                    int _16053 = _16013 + _24274;
                    int _16055 = _16053 >> 1;
                    uint2 _23395;
                    if ((_16053 & 1) == 0)
                    {
                        _23395 = _1315._m0[_16055].xy;
                    }
                    else
                    {
                        _23395 = _1315._m0[_16055].zw;
                    }
                    int _16089 = _15907 + (min((_15925 + 1), (_1387[_15836].z - 1)) * _1387[_15836].y);
                    int _16091 = _16089 + _23387;
                    int _16093 = _16091 >> 1;
                    uint2 _23398;
                    if ((_16091 & 1) == 0)
                    {
                        _23398 = _1315._m0[_16093].xy;
                    }
                    else
                    {
                        _23398 = _1315._m0[_16093].zw;
                    }
                    int _16129 = _16089 + _24274;
                    int _16131 = _16129 >> 1;
                    uint2 _23399;
                    if ((_16129 & 1) == 0)
                    {
                        _23399 = _1315._m0[_16131].xy;
                    }
                    else
                    {
                        _23399 = _1315._m0[_16131].zw;
                    }
                    float3 _15991 = float3(_15919.x);
                    int _15842 = _15836 + 1;
                    int _16194 = _15817 + _1387[_15842].x;
                    float2 _16201 = (_15867 * float2(_1387[_15842].yz)) - float2(0.5);
                    float2 _16203 = floor(_16201);
                    float2 _16206 = _16201 - _16203;
                    int _16209 = int(_16203.x);
                    int _16212 = int(_16203.y);
                    int _23400;
                    if (_16209 < 0)
                    {
                        _23400 = _16209 + _1387[_15842].y;
                    }
                    else
                    {
                        _23400 = _16209;
                    }
                    int _23401;
                    if (_23400 >= _1387[_15842].y)
                    {
                        _23401 = _23400 - _1387[_15842].y;
                    }
                    else
                    {
                        _23401 = _23400;
                    }
                    int _16232 = _23401 + 1;
                    int _24275 = (_16232 == _1387[_15842].y) ? 0 : _16232;
                    int _16300 = _16194 + (max(_16212, 0) * _1387[_15842].y);
                    int _16302 = _16300 + _23401;
                    int _16304 = _16302 >> 1;
                    uint2 _23407;
                    if ((_16302 & 1) == 0)
                    {
                        _23407 = _1315._m0[_16304].xy;
                    }
                    else
                    {
                        _23407 = _1315._m0[_16304].zw;
                    }
                    int _16340 = _16300 + _24275;
                    int _16342 = _16340 >> 1;
                    uint2 _23409;
                    if ((_16340 & 1) == 0)
                    {
                        _23409 = _1315._m0[_16342].xy;
                    }
                    else
                    {
                        _23409 = _1315._m0[_16342].zw;
                    }
                    int _16376 = _16194 + (min((_16212 + 1), (_1387[_15842].z - 1)) * _1387[_15842].y);
                    int _16378 = _16376 + _23401;
                    int _16380 = _16378 >> 1;
                    uint2 _23412;
                    if ((_16378 & 1) == 0)
                    {
                        _23412 = _1315._m0[_16380].xy;
                    }
                    else
                    {
                        _23412 = _1315._m0[_16380].zw;
                    }
                    int _16416 = _16376 + _24275;
                    int _16418 = _16416 >> 1;
                    uint2 _23413;
                    if ((_16416 & 1) == 0)
                    {
                        _23413 = _1315._m0[_16418].xy;
                    }
                    else
                    {
                        _23413 = _1315._m0[_16418].zw;
                    }
                    float3 _16278 = float3(_16206.x);
                    float3 _15572 = mix(mix(mix(float3(float2(as_type<half2>(_23393.x)), float2(as_type<half2>(_23393.y)).x), float3(float2(as_type<half2>(_23395.x)), float2(as_type<half2>(_23395.y)).x), _15991), mix(float3(float2(as_type<half2>(_23398.x)), float2(as_type<half2>(_23398.y)).x), float3(float2(as_type<half2>(_23399.x)), float2(as_type<half2>(_23399.y)).x), _15991), float3(_15919.y)), mix(mix(float3(float2(as_type<half2>(_23407.x)), float2(as_type<half2>(_23407.y)).x), float3(float2(as_type<half2>(_23409.x)), float2(as_type<half2>(_23409.y)).x), _16278), mix(float3(float2(as_type<half2>(_23412.x)), float2(as_type<half2>(_23412.y)).x), float3(float2(as_type<half2>(_23413.x)), float2(as_type<half2>(_23413.y)).x), _16278), float3(_16206.y)), float3(_15833 - float(_15836))) * _15709.w;
                    float _15576 = _23383 * (1.0 - _23382);
                    _24135 = _23448 + (_15572 * _15576);
                    _24134 = _23382 + _15576;
                }
                float3 _15594 = _23448 + (_23366 * (1.0 - _23382));
                bool _4848;
                if (_4270)
                {
                    _4848 = _317._m33.z > 0.5;
                }
                else
                {
                    _4848 = _4270;
                }
                float3 _23558;
                if (_4848)
                {
                    float3 _23524;
                    do
                    {
                        float _16503 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4235, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23145));
                        if (_16503 <= 0.0)
                        {
                            _23524 = _15594;
                            break;
                        }
                        float4 _16528 = _317._m30 * float4(in.m_3602 + ((_23167 - (_317._m31.xyz * dot(_23167, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16541 = ((float2(_16528.x, -_16528.y) / float2(_16528.w)) * 0.5) + float2(0.5);
                        float _16545 = _317._m32.z * _23145;
                        float3 _23522;
                        float _23523;
                        _23523 = 0.0;
                        _23522 = float3(0.0);
                        for (int _23521 = 0; _23521 < 12; )
                        {
                            float _16552 = float(_23521);
                            float _16560 = _16552 * 2.3999631404876708984375;
                            float2 _16572 = _16541 + (float2(cos(_16560) * _317._m33.y, sin(_16560)) * (sqrt((_16552 + 0.5) * 0.083333335816860198974609375) * _16545));
                            float2 _16577 = fast::min(_16572, float2(1.0) - _16572);
                            float _16583 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16577.x, _16577.y));
                            float4 _16591 = _3916.sample(_2567, fast::clamp(_16572, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16593 = _16591.xyz;
                            _23523 += (_16591.w * _16583);
                            _23522 += ((_16593 / (float3(1.0) - fast::min(_16593, float3(0.99500000476837158203125)))) * _16583);
                            _23521++;
                            continue;
                        }
                        _23524 = mix(_15594, (_23522 * float3(0.083333335816860198974609375)) + (_15594 * (1.0 - (_23523 * 0.083333335816860198974609375))), float3(_16503));
                        break;
                    } while(false);
                    _23558 = _23524;
                }
                else
                {
                    _23558 = _15594;
                }
                _23557 = _23558;
            }
            else
            {
                _23557 = _23288;
            }
            _23794 = _4766 + (((_4755 * (_23329 - _23279)) + (_4750 * (_23557 - _23288))) * _23307);
        }
        else
        {
            _23794 = _4766;
        }
        float3 _23864;
        if (_317._m13.w > 0.5)
        {
            float2 _16657 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16685 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16657.y) * _317._m13.x) + _16657.x);
            uint _16687 = _16685 >> uint(2);
            uint _16689 = _16685 & 3u;
            uint _16693 = _3731._m0[_16687][_16689] & 65535u;
            uint _16695 = _3731._m0[_16687][_16689] >> uint(16);
            float3 _23793;
            _23793 = _23794;
            float3 _4977;
            spvUnsafeArray<float2, 3> _17103;
            spvUnsafeArray<float2, 3> _17104;
            spvUnsafeArray<float2, 3> _17316;
            spvUnsafeArray<float2, 3> _17317;
            for (uint _23659 = _16693; _23659 < (_16693 + _16695); _23793 = _4977, _23659++)
            {
                uint _16701 = _23659 / 3u;
                uint _16714 = (_3752._m0[_16701 >> uint(2)][_16701 & 3u] >> ((_23659 - (_16701 * 3u)) * 10u)) & 1023u;
                float3 _16731 = _3595._m0[_16714].xyz - in.m_3602;
                float _16734 = dot(_16731, _16731);
                float _16738 = _16734 * _3595._m0[_16714].w;
                float _16743 = fast::clamp(1.0 - (_16738 * _16738), 0.0, 1.0);
                float3 _16748 = _16731 * rsqrt(fast::max(_16734, 9.9999999392252902907785028219223e-09));
                float _16766 = fast::clamp((dot(-_16748, _3637._m0[_16714].xyz) * _3629._m0[_16714].w) + _3637._m0[_16714].w, 0.0, 1.0);
                float3 _16779 = _3629._m0[_16714].xyz * ((((_16743 * _16743) * _16766) * _16766) / fast::max(_16734, 9.9999997473787516355514526367188e-05));
                float3 _23791;
                if (_4240)
                {
                    float _23686;
                    do
                    {
                        uint _16815 = uint(_317._m21.z);
                        if (_16714 < _16815)
                        {
                            float _16837 = _317._m26[_16714].z * fast::max((_317._m15[_16714] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _16861 = _317._m15[_16714] * float4((in.m_3602 + (_4235 * (_16837 * _317._m25.x))) + (_16748 * (_16837 * _317._m25.y)), 1.0);
                            float _16863 = _16861.w;
                            if (_16863 <= 0.0)
                            {
                                _23686 = 1.0;
                                break;
                            }
                            float3 _16872 = _16861.xyz / float3(_16863);
                            float _16874 = _16872.x;
                            bool _16875 = _16874 < 0.0;
                            bool _16882;
                            if (!_16875)
                            {
                                _16882 = _16874 > 1.0;
                            }
                            else
                            {
                                _16882 = _16875;
                            }
                            bool _16889;
                            if (!_16882)
                            {
                                _16889 = _16872.y < 0.0;
                            }
                            else
                            {
                                _16889 = _16882;
                            }
                            bool _16896;
                            if (!_16889)
                            {
                                _16896 = _16872.y > 1.0;
                            }
                            else
                            {
                                _16896 = _16889;
                            }
                            bool _16903;
                            if (!_16896)
                            {
                                _16903 = _16872.z > 1.0;
                            }
                            else
                            {
                                _16903 = _16896;
                            }
                            if (_16903)
                            {
                                _23686 = 1.0;
                                break;
                            }
                            float _16909 = _16872.z;
                            float2 _17075 = _317._m22.xy * 0.5;
                            float2 _17080 = _317._m26[_16714].xy + (_16872.xy * _317._m23.zw);
                            float4 _17093 = float4(_317._m26[_16714].xy + _17075, (_317._m26[_16714].xy + _317._m23.zw) - _17075);
                            float _23685;
                            do
                            {
                                int _17119 = int(_317._m22.z);
                                if (_17119 <= 0)
                                {
                                    float2 _17129 = fast::clamp(_17080, _17093.xy, _17093.zw);
                                    _23685 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17129, _16909).xy, _16909);
                                    break;
                                }
                                float2 _17142 = (_17080 / _317._m22.xy) + float2(0.5);
                                float2 _17143 = floor(_17142);
                                float2 _17148 = _17142 - _17143;
                                float2 _17151 = _17143 - float2(0.5);
                                bool _17155 = _17119 == 1;
                                if (_17155)
                                {
                                    float2 _17158 = _17148 * 2.0;
                                    _17103[0] = float2(3.0) - _17158;
                                    _17103[1] = float2(1.0) + _17158;
                                    _17104[0] = ((float2(2.0) - _17148) / _17103[0]) - float2(1.0);
                                    _17104[1] = (_17148 / _17103[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17185 = _17148 * 3.0;
                                    _17103[0] = float2(4.0) - _17185;
                                    _17103[1] = float2(7.0);
                                    _17103[2] = float2(1.0) + _17185;
                                    _17104[0] = ((float2(3.0) - (_17148 * 2.0)) / _17103[0]) - float2(2.0);
                                    _17104[1] = (float2(3.0) + _17148) / _17103[1];
                                    _17104[2] = (_17148 / _17103[2]) + float2(2.0);
                                }
                                int _24277 = _17155 ? 2 : 3;
                                int _23675;
                                float _23678;
                                _23678 = 0.0;
                                _23675 = 0;
                                float _23684;
                                for (; _23675 < _24277; _23678 = _23684, _23675++)
                                {
                                    _23684 = _23678;
                                    for (int _23681 = 0; _23681 < _24277; )
                                    {
                                        _23684 += ((_17103[_23681].x * _17103[_23675].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17151 + float2(_17104[_23681].x, _17104[_23675].y)), _17093.xy, _17093.zw), _16909).xy, _16909));
                                        _23681++;
                                        continue;
                                    }
                                }
                                _23685 = _23678 * (_17155 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23686 = _23685;
                            break;
                        }
                        uint _16919 = _16714 - _16815;
                        if (_16919 >= uint(_317._m21.w))
                        {
                            _23686 = 1.0;
                            break;
                        }
                        float _16940 = _317._m27[_16919].w * length(in.m_3602 - _317._m27[_16919].xyz);
                        float3 _16958 = ((in.m_3602 + (_4235 * (_16940 * _317._m25.x))) + (_16748 * (_16940 * _317._m25.y))) - _317._m27[_16919].xyz;
                        float3 _16960 = abs(_16958);
                        float _16962 = _16960.x;
                        float _16964 = _16960.y;
                        bool _16965 = _16962 >= _16964;
                        bool _16973;
                        if (_16965)
                        {
                            _16973 = _16962 >= _16960.z;
                        }
                        else
                        {
                            _16973 = _16965;
                        }
                        float _23660;
                        int _23662;
                        if (_16973)
                        {
                            _23662 = (_16958.x > 0.0) ? 0 : 1;
                            _23660 = _16962;
                        }
                        else
                        {
                            float _16985 = _16960.z;
                            bool _16986 = _16964 >= _16985;
                            int _23663;
                            if (_16986)
                            {
                                _23663 = (_16958.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _23663 = (_16958.z > 0.0) ? 4 : 5;
                            }
                            _23662 = _23663;
                            _23660 = _16986 ? _16964 : _16985;
                        }
                        if (_23660 <= 0.0)
                        {
                            _23686 = 1.0;
                            break;
                        }
                        float2 _17023 = float2(dot(_16958, _995[_23662]), dot(_16958, _1004[_23662])) / float2(_23660 * _317._m24.z);
                        float _17030 = _317._m28[_16919].z + (_317._m28[_16919].w / _23660);
                        if (_17030 > 1.0)
                        {
                            _23686 = 1.0;
                            break;
                        }
                        float2 _17048 = _317._m28[_16919].xy + (float2(float(spvSMod(_23662, 3)), float(_23662 / 3)) * _317._m24.xy);
                        float2 _17288 = _317._m22.xy * 0.5;
                        float2 _17293 = _17048 + (float2(0.5 + (0.5 * _17023.x), 0.5 - (0.5 * _17023.y)) * _317._m24.xy);
                        float4 _17306 = float4(_17048 + _17288, (_17048 + _317._m24.xy) - _17288);
                        float _23674;
                        do
                        {
                            int _17332 = int(_317._m22.z);
                            if (_17332 <= 0)
                            {
                                _23674 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17293, _17306.xy, _17306.zw), _17030).xy, _17030);
                                break;
                            }
                            float2 _17355 = (_17293 / _317._m22.xy) + float2(0.5);
                            float2 _17356 = floor(_17355);
                            float2 _17361 = _17355 - _17356;
                            float2 _17364 = _17356 - float2(0.5);
                            bool _17368 = _17332 == 1;
                            if (_17368)
                            {
                                float2 _17371 = _17361 * 2.0;
                                _17316[0] = float2(3.0) - _17371;
                                _17316[1] = float2(1.0) + _17371;
                                _17317[0] = ((float2(2.0) - _17361) / _17316[0]) - float2(1.0);
                                _17317[1] = (_17361 / _17316[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17398 = _17361 * 3.0;
                                _17316[0] = float2(4.0) - _17398;
                                _17316[1] = float2(7.0);
                                _17316[2] = float2(1.0) + _17398;
                                _17317[0] = ((float2(3.0) - (_17361 * 2.0)) / _17316[0]) - float2(2.0);
                                _17317[1] = (float2(3.0) + _17361) / _17316[1];
                                _17317[2] = (_17361 / _17316[2]) + float2(2.0);
                            }
                            int _24280 = _17368 ? 2 : 3;
                            int _23664;
                            float _23667;
                            _23667 = 0.0;
                            _23664 = 0;
                            float _23673;
                            for (; _23664 < _24280; _23667 = _23673, _23664++)
                            {
                                _23673 = _23667;
                                for (int _23670 = 0; _23670 < _24280; )
                                {
                                    _23673 += ((_17316[_23670].x * _17316[_23664].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17364 + float2(_17317[_23670].x, _17317[_23664].y)), _17306.xy, _17306.zw), _17030).xy, _17030));
                                    _23670++;
                                    continue;
                                }
                            }
                            _23674 = _23667 * (_17368 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _23686 = _23674;
                        break;
                    } while(false);
                    _23791 = _16779 * _23686;
                }
                else
                {
                    _23791 = _16779;
                }
                float3 _4929 = fast::normalize(_16748 + _4224);
                float _4934 = fast::clamp(dot(_23167, _16748), 0.0, 1.0);
                float _4939 = fast::clamp(dot(_23167, _4929), 0.0, 1.0);
                float3 _17503 = _4542 + (_11523 * powr(1.0 - fast::clamp(dot(_4224, _4929), 0.0, 1.0), 5.0));
                float _17517 = ((_4939 * _4939) * _11538) + 1.0;
                _4977 = _23793 + (((((float3(1.0) - _17503) * _4536) + ((_17503 * ((_11533 / ((3.1415927410125732421875 * _17517) * _17517)) * (0.5 / fast::max((_4934 * _11564) + (_23199 * sqrt(((_4934 * _4934) * _11560) + _11533)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4934) * _23791);
            }
            _23864 = _23793;
        }
        else
        {
            _23864 = _23794;
        }
        _23860 = _23864;
    }
    float4 _4994 = _4989.sample(_2567, _3983);
    float _5012 = -length(_4223);
    float _23946;
    if (_317._m9.w != 0.0)
    {
        float _5036 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _23943;
        if (abs(_5036) < 9.9999997473787516355514526367188e-05)
        {
            _23943 = 1.0 - (0.5 * _5036);
        }
        else
        {
            _23943 = (1.0 - exp(fast::min(-_5036, 60.0))) / _5036;
        }
        _23946 = 1.0 - exp((_5012 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _23943);
    }
    else
    {
        _23946 = 1.0 - exp(_5012 * _317._m7.w);
    }
    float3 _23993;
    if (_317._m34.z > 0.5)
    {
        float3 _23957;
        if (_317._m29.x > 0.5)
        {
            float _17616 = (_317._m29.z * _23167.x) - (_317._m29.w * _23167.z);
            float _17629 = (_317._m29.w * _23167.x) + (_317._m29.z * _23167.z);
            float _17647 = 1.09254801273345947265625 * _17616;
            spvUnsafeArray<float, 9> _20632 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23167.y, 0.48860299587249755859375 * _17629, 0.48860299587249755859375 * _17616, _17647 * _23167.y, (1.09254801273345947265625 * _23167.y) * _17629, 0.3153919875621795654296875 * (((3.0 * _17629) * _17629) - 1.0), _17647 * _17629, 0.546274006366729736328125 * ((_17616 * _17616) - (_23167.y * _23167.y)) });
            spvUnsafeArray<float, 9> _17561 = _20632;
            float3 _23956;
            _23956 = float3(0.0);
            for (int _23955 = 0; _23955 < 9; )
            {
                _23956 += (_2565.read(uint2((int2(496, 256) + int2(_23955, 0))), 0).xyz * _17561[_23955]);
                _23955++;
                continue;
            }
            _23957 = fast::max(_23956, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _23957 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23167.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _23962;
        if (_317._m34.y > 0.5)
        {
            int _17824 = int(_317._m34.y);
            int _17827 = int(_317._m34.x);
            float3 _23961;
            _23961 = _23957;
            float3 _24164;
            for (int _23960 = 0; _23960 < _17824; _23961 = _24164, _23960++)
            {
                int _17839 = 8 * (_17827 + _23960);
                float4 _18048 = as_type<float4>(_1315._m0[_17839 + 3]);
                float4 _18092 = as_type<float4>(_1315._m0[_17839]);
                float4 _18098 = as_type<float4>(_1315._m0[_17839 + 1]);
                float4 _18104 = as_type<float4>(_1315._m0[_17839 + 2]);
                float3 _18066 = _18092.xyz;
                float _18070 = _18092.w;
                float3 _18073 = _18098.xyz;
                float _18077 = _18098.w;
                float3 _18080 = _18104.xyz;
                float _18084 = _18104.w;
                float3 _18086 = float3(dot(_18066, in.m_3602) + _18070, dot(_18073, in.m_3602) + _18077, dot(_18080, in.m_3602) + _18084);
                float3 _17848 = _18048.xyz;
                float _17850 = _18048.w;
                float _23996;
                do
                {
                    float3 _18116 = _17848 - abs(_18086);
                    float _18124 = fast::min(_18116.x, fast::min(_18116.y, _18116.z));
                    if (_18124 <= 0.0)
                    {
                        _23996 = 0.0;
                        break;
                    }
                    if (_17850 <= 0.0)
                    {
                        _23996 = 1.0;
                        break;
                    }
                    float _18136 = fast::min(_18124 / _17850, 1.0);
                    _23996 = (_18136 * _18136) * (3.0 - (2.0 * _18136));
                    break;
                } while(false);
                if (_23996 <= 0.0)
                {
                    _24164 = _23961;
                    continue;
                }
                float3 _17859 = as_type<float4>(_1315._m0[_17839 + 4]).xyz;
                float4 _18157 = as_type<float4>(_1315._m0[_17839 + 5]);
                int _18163 = int(((device uint*)&_1315._m0[_17839 + 6])[0u]);
                float _18173 = dot(_18066, _23167);
                float _18179 = dot(_18073, _23167);
                float _18185 = dot(_18080, _23167);
                float3 _18186 = float3(_18173, _18179, _18185);
                float3 _17879 = (in.m_3602 + (_23167 * _18157.x)) + (_4224 * _18157.y);
                float3 _17898 = fast::clamp((((float3(dot(_18066, _17879) + _18070, dot(_18073, _17879) + _18077, dot(_18080, _17879) + _18084) + _17848) / fast::max(_17848 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _17859) - float3(0.5), float3(0.0), _17859 - float3(1.0));
                int3 _17900 = int3(_17859);
                int3 _17907 = min(int3(_17898), max((_17900 - int3(2)), int3(0)));
                float3 _17911 = _17898 - float3(_17907);
                float _18266 = 0.48860299587249755859375 * _18179;
                float _18269 = 0.48860299587249755859375 * _18185;
                float _18272 = 0.48860299587249755859375 * _18173;
                float _18277 = 1.09254801273345947265625 * _18173;
                float _18280 = _18277 * _18179;
                float _18286 = (1.09254801273345947265625 * _18179) * _18185;
                float _18294 = 0.3153919875621795654296875 * (((3.0 * _18185) * _18185) - 1.0);
                float _18300 = _18277 * _18185;
                float _18314 = 0.546274006366729736328125 * ((_18173 * _18173) - (_18179 * _18179));
                int3 _18333 = _17900 - int3(1);
                int3 _18334 = min(_17907, _18333);
                int _18339 = _17900.x;
                int _18343 = _17900.y;
                int _18351 = _18163 + ((_18334.x + (_18339 * (_18334.y + (_18343 * _18334.z)))) * 4);
                float3 _18354 = float3(1.0) - _17911;
                float3 _18372 = (((((float3(_18334) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _18382 = dot(_18372 * rsqrt(fast::max(dot(_18372, _18372), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                float _18385 = _18354.x;
                float _18387 = _18354.y;
                float _18388 = _18385 * _18387;
                float _18390 = _18354.z;
                int _18414 = _18351 + 3;
                float _18400 = ((_18388 * _18390) * ((0.25 * (_18382 * _18382)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18414])[1u])).y > 0.5);
                int _18444 = _18351 + 1;
                int _18448 = _18351 + 2;
                float2 _18460 = float2(as_type<half2>(_1315._m0[_18351].y));
                float2 _18469 = float2(as_type<half2>(_1315._m0[_18444].x));
                float2 _18478 = float2(as_type<half2>(_1315._m0[_18444].w));
                float2 _18487 = float2(as_type<half2>(_1315._m0[_18448].z));
                float3 _18575 = (((((((float3(float2(as_type<half2>(_1315._m0[_18351].x)), _18460.x) * 0.2820949852466583251953125) + (float3(_18460.y, float2(as_type<half2>(_1315._m0[_18351].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_18351].w)), _18469.x) * _18269)) + (float3(_18469.y, float2(as_type<half2>(_1315._m0[_18444].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_18444].z)), _18478.x) * _18280)) + (float3(_18478.y, float2(as_type<half2>(_1315._m0[_18448].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_18448].y)), _18487.x) * _18294)) + (float3(_18487.y, float2(as_type<half2>(_1315._m0[_18448].w))) * _18300);
                int3 _18603 = min((_17907 + int3(1, 0, 0)), _18333);
                int _18620 = _18163 + ((_18603.x + (_18339 * (_18603.y + (_18343 * _18603.z)))) * 4);
                float3 _18641 = (((((float3(_18603) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _18651 = dot(_18641 * rsqrt(fast::max(dot(_18641, _18641), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                float _18657 = _17911.x * _18387;
                int _18683 = _18620 + 3;
                float _18669 = ((_18657 * _18390) * ((0.25 * (_18651 * _18651)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18683])[1u])).y > 0.5);
                int _18713 = _18620 + 1;
                int _18717 = _18620 + 2;
                float2 _18729 = float2(as_type<half2>(_1315._m0[_18620].y));
                float2 _18738 = float2(as_type<half2>(_1315._m0[_18713].x));
                float2 _18747 = float2(as_type<half2>(_1315._m0[_18713].w));
                float2 _18756 = float2(as_type<half2>(_1315._m0[_18717].z));
                float3 _18844 = (((((((float3(float2(as_type<half2>(_1315._m0[_18620].x)), _18729.x) * 0.2820949852466583251953125) + (float3(_18729.y, float2(as_type<half2>(_1315._m0[_18620].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_18620].w)), _18738.x) * _18269)) + (float3(_18738.y, float2(as_type<half2>(_1315._m0[_18713].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_18713].z)), _18747.x) * _18280)) + (float3(_18747.y, float2(as_type<half2>(_1315._m0[_18717].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_18717].y)), _18756.x) * _18294)) + (float3(_18756.y, float2(as_type<half2>(_1315._m0[_18717].w))) * _18300);
                int3 _18872 = min((_17907 + int3(0, 1, 0)), _18333);
                int _18889 = _18163 + ((_18872.x + (_18339 * (_18872.y + (_18343 * _18872.z)))) * 4);
                float3 _18910 = (((((float3(_18872) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _18920 = dot(_18910 * rsqrt(fast::max(dot(_18910, _18910), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                float _18926 = _18385 * _17911.y;
                int _18952 = _18889 + 3;
                float _18938 = ((_18926 * _18390) * ((0.25 * (_18920 * _18920)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18952])[1u])).y > 0.5);
                int _18982 = _18889 + 1;
                int _18986 = _18889 + 2;
                float2 _18998 = float2(as_type<half2>(_1315._m0[_18889].y));
                float2 _19007 = float2(as_type<half2>(_1315._m0[_18982].x));
                float2 _19016 = float2(as_type<half2>(_1315._m0[_18982].w));
                float2 _19025 = float2(as_type<half2>(_1315._m0[_18986].z));
                float3 _19113 = (((((((float3(float2(as_type<half2>(_1315._m0[_18889].x)), _18998.x) * 0.2820949852466583251953125) + (float3(_18998.y, float2(as_type<half2>(_1315._m0[_18889].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_18889].w)), _19007.x) * _18269)) + (float3(_19007.y, float2(as_type<half2>(_1315._m0[_18982].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_18982].z)), _19016.x) * _18280)) + (float3(_19016.y, float2(as_type<half2>(_1315._m0[_18986].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_18986].y)), _19025.x) * _18294)) + (float3(_19025.y, float2(as_type<half2>(_1315._m0[_18986].w))) * _18300);
                int3 _19141 = min((_17907 + int3(1, 1, 0)), _18333);
                int _19158 = _18163 + ((_19141.x + (_18339 * (_19141.y + (_18343 * _19141.z)))) * 4);
                float3 _19179 = (((((float3(_19141) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _19189 = dot(_19179 * rsqrt(fast::max(dot(_19179, _19179), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                float _19195 = _17911.x * _17911.y;
                int _19221 = _19158 + 3;
                float _19207 = ((_19195 * _18390) * ((0.25 * (_19189 * _19189)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19221])[1u])).y > 0.5);
                int _19251 = _19158 + 1;
                int _19255 = _19158 + 2;
                float2 _19267 = float2(as_type<half2>(_1315._m0[_19158].y));
                float2 _19276 = float2(as_type<half2>(_1315._m0[_19251].x));
                float2 _19285 = float2(as_type<half2>(_1315._m0[_19251].w));
                float2 _19294 = float2(as_type<half2>(_1315._m0[_19255].z));
                float3 _19382 = (((((((float3(float2(as_type<half2>(_1315._m0[_19158].x)), _19267.x) * 0.2820949852466583251953125) + (float3(_19267.y, float2(as_type<half2>(_1315._m0[_19158].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_19158].w)), _19276.x) * _18269)) + (float3(_19276.y, float2(as_type<half2>(_1315._m0[_19251].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_19251].z)), _19285.x) * _18280)) + (float3(_19285.y, float2(as_type<half2>(_1315._m0[_19255].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_19255].y)), _19294.x) * _18294)) + (float3(_19294.y, float2(as_type<half2>(_1315._m0[_19255].w))) * _18300);
                int3 _19410 = min((_17907 + int3(0, 0, 1)), _18333);
                int _19427 = _18163 + ((_19410.x + (_18339 * (_19410.y + (_18343 * _19410.z)))) * 4);
                float3 _19448 = (((((float3(_19410) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _19458 = dot(_19448 * rsqrt(fast::max(dot(_19448, _19448), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                int _19490 = _19427 + 3;
                float _19476 = ((_18388 * _17911.z) * ((0.25 * (_19458 * _19458)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19490])[1u])).y > 0.5);
                int _19520 = _19427 + 1;
                int _19524 = _19427 + 2;
                float2 _19536 = float2(as_type<half2>(_1315._m0[_19427].y));
                float2 _19545 = float2(as_type<half2>(_1315._m0[_19520].x));
                float2 _19554 = float2(as_type<half2>(_1315._m0[_19520].w));
                float2 _19563 = float2(as_type<half2>(_1315._m0[_19524].z));
                float3 _19651 = (((((((float3(float2(as_type<half2>(_1315._m0[_19427].x)), _19536.x) * 0.2820949852466583251953125) + (float3(_19536.y, float2(as_type<half2>(_1315._m0[_19427].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_19427].w)), _19545.x) * _18269)) + (float3(_19545.y, float2(as_type<half2>(_1315._m0[_19520].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_19520].z)), _19554.x) * _18280)) + (float3(_19554.y, float2(as_type<half2>(_1315._m0[_19524].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_19524].y)), _19563.x) * _18294)) + (float3(_19563.y, float2(as_type<half2>(_1315._m0[_19524].w))) * _18300);
                float4 _17978 = (((float4((_18575 + (float3(float2(as_type<half2>(_1315._m0[_18414].x)), float2(as_type<half2>(_1315._m0[_18414].y)).x) * _18314)) * _18400, _18400) + float4((_18844 + (float3(float2(as_type<half2>(_1315._m0[_18683].x)), float2(as_type<half2>(_1315._m0[_18683].y)).x) * _18314)) * _18669, _18669)) + float4((_19113 + (float3(float2(as_type<half2>(_1315._m0[_18952].x)), float2(as_type<half2>(_1315._m0[_18952].y)).x) * _18314)) * _18938, _18938)) + float4((_19382 + (float3(float2(as_type<half2>(_1315._m0[_19221].x)), float2(as_type<half2>(_1315._m0[_19221].y)).x) * _18314)) * _19207, _19207)) + float4((_19651 + (float3(float2(as_type<half2>(_1315._m0[_19490].x)), float2(as_type<half2>(_1315._m0[_19490].y)).x) * _18314)) * _19476, _19476);
                int3 _19679 = min((_17907 + int3(1, 0, 1)), _18333);
                int _19696 = _18163 + ((_19679.x + (_18339 * (_19679.y + (_18343 * _19679.z)))) * 4);
                float3 _19717 = (((((float3(_19679) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _19727 = dot(_19717 * rsqrt(fast::max(dot(_19717, _19717), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                int _19759 = _19696 + 3;
                float _19745 = ((_18657 * _17911.z) * ((0.25 * (_19727 * _19727)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19759])[1u])).y > 0.5);
                int _19789 = _19696 + 1;
                int _19793 = _19696 + 2;
                float2 _19805 = float2(as_type<half2>(_1315._m0[_19696].y));
                float2 _19814 = float2(as_type<half2>(_1315._m0[_19789].x));
                float2 _19823 = float2(as_type<half2>(_1315._m0[_19789].w));
                float2 _19832 = float2(as_type<half2>(_1315._m0[_19793].z));
                float3 _19920 = (((((((float3(float2(as_type<half2>(_1315._m0[_19696].x)), _19805.x) * 0.2820949852466583251953125) + (float3(_19805.y, float2(as_type<half2>(_1315._m0[_19696].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_19696].w)), _19814.x) * _18269)) + (float3(_19814.y, float2(as_type<half2>(_1315._m0[_19789].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_19789].z)), _19823.x) * _18280)) + (float3(_19823.y, float2(as_type<half2>(_1315._m0[_19793].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_19793].y)), _19832.x) * _18294)) + (float3(_19832.y, float2(as_type<half2>(_1315._m0[_19793].w))) * _18300);
                int3 _19948 = min((_17907 + int3(0, 1, 1)), _18333);
                int _19965 = _18163 + ((_19948.x + (_18339 * (_19948.y + (_18343 * _19948.z)))) * 4);
                float3 _19986 = (((((float3(_19948) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _19996 = dot(_19986 * rsqrt(fast::max(dot(_19986, _19986), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                int _20028 = _19965 + 3;
                float _20014 = ((_18926 * _17911.z) * ((0.25 * (_19996 * _19996)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20028])[1u])).y > 0.5);
                int _20058 = _19965 + 1;
                int _20062 = _19965 + 2;
                float2 _20074 = float2(as_type<half2>(_1315._m0[_19965].y));
                float2 _20083 = float2(as_type<half2>(_1315._m0[_20058].x));
                float2 _20092 = float2(as_type<half2>(_1315._m0[_20058].w));
                float2 _20101 = float2(as_type<half2>(_1315._m0[_20062].z));
                float3 _20189 = (((((((float3(float2(as_type<half2>(_1315._m0[_19965].x)), _20074.x) * 0.2820949852466583251953125) + (float3(_20074.y, float2(as_type<half2>(_1315._m0[_19965].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_19965].w)), _20083.x) * _18269)) + (float3(_20083.y, float2(as_type<half2>(_1315._m0[_20058].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_20058].z)), _20092.x) * _18280)) + (float3(_20092.y, float2(as_type<half2>(_1315._m0[_20062].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_20062].y)), _20101.x) * _18294)) + (float3(_20101.y, float2(as_type<half2>(_1315._m0[_20062].w))) * _18300);
                int3 _20217 = min((_17907 + int3(1)), _18333);
                int _20234 = _18163 + ((_20217.x + (_18339 * (_20217.y + (_18343 * _20217.z)))) * 4);
                float3 _20255 = (((((float3(_20217) + float3(0.5)) / _17859) * _17848) * 2.0) - _17848) - _18086;
                float _20265 = dot(_20255 * rsqrt(fast::max(dot(_20255, _20255), 1.0000000133514319600180897396058e-10)), _18186) + 1.0;
                int _20297 = _20234 + 3;
                float _20283 = ((_19195 * _17911.z) * ((0.25 * (_20265 * _20265)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20297])[1u])).y > 0.5);
                int _20327 = _20234 + 1;
                int _20331 = _20234 + 2;
                float2 _20343 = float2(as_type<half2>(_1315._m0[_20234].y));
                float2 _20352 = float2(as_type<half2>(_1315._m0[_20327].x));
                float2 _20361 = float2(as_type<half2>(_1315._m0[_20327].w));
                float2 _20370 = float2(as_type<half2>(_1315._m0[_20331].z));
                float3 _20458 = (((((((float3(float2(as_type<half2>(_1315._m0[_20234].x)), _20343.x) * 0.2820949852466583251953125) + (float3(_20343.y, float2(as_type<half2>(_1315._m0[_20234].z))) * _18266)) + (float3(float2(as_type<half2>(_1315._m0[_20234].w)), _20352.x) * _18269)) + (float3(_20352.y, float2(as_type<half2>(_1315._m0[_20327].y))) * _18272)) + (float3(float2(as_type<half2>(_1315._m0[_20327].z)), _20361.x) * _18280)) + (float3(_20361.y, float2(as_type<half2>(_1315._m0[_20331].x))) * _18286)) + (float3(float2(as_type<half2>(_1315._m0[_20331].y)), _20370.x) * _18294)) + (float3(_20370.y, float2(as_type<half2>(_1315._m0[_20331].w))) * _18300);
                float4 _18017 = ((_17978 + float4((_19920 + (float3(float2(as_type<half2>(_1315._m0[_19759].x)), float2(as_type<half2>(_1315._m0[_19759].y)).x) * _18314)) * _19745, _19745)) + float4((_20189 + (float3(float2(as_type<half2>(_1315._m0[_20028].x)), float2(as_type<half2>(_1315._m0[_20028].y)).x) * _18314)) * _20014, _20014)) + float4((_20458 + (float3(float2(as_type<half2>(_1315._m0[_20297].x)), float2(as_type<half2>(_1315._m0[_20297].y)).x) * _18314)) * _20283, _20283);
                float _18021 = _18017.w;
                float3 _24165;
                if (_18021 > 9.9999997473787516355514526367188e-06)
                {
                    _24165 = mix(_23961, (fast::max(_18017.xyz, float3(0.0)) / float3(_18021)) * _18157.z, float3(_23996));
                }
                else
                {
                    _24165 = _23961;
                }
                _24164 = _24165;
            }
            _23962 = _23961;
        }
        else
        {
            _23962 = _23957;
        }
        _23993 = _23962 * _23307;
    }
    else
    {
        _23993 = mix(mix(_23860, _23153, float3(_2910._m1.y)) + ((_2910._m5.xyz * _4994.xyz) * (float3(1.0) + in.m_4237.yzw)), _317._m7.xyz, float3(_23946));
    }
    float3 _23994;
    if (_317._m33.w > 0.5)
    {
        _23994 = _23993 / (float3(1.0) + _23993);
    }
    else
    {
        _23994 = _23993;
    }
    out.m_5136 = float4(_23994, (in.m_4002.w * _2910._m0.w) * _22441.w);
    float2 _23995;
    do
    {
        if (in.m_5146.w <= 0.0)
        {
            _23995 = float2(0.0);
            break;
        }
        _23995 = ((in.m_5146.xy / float2(in.m_5146.w)) - (in.m_5145.xy / float2(in.m_5145.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5144 = _23995;
    return out;
}

