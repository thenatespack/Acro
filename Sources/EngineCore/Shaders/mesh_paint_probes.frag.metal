// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 5bd22b84330150ec
// glsl-fnv1a64: 2d33f3637186cf8f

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

struct _349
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

struct _1468
{
    uint _m0[1];
};

struct _1775
{
    uint4 _m0[1];
};

struct _3369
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

struct _4051
{
    float4 _m0[1024];
};

struct _4085
{
    float4 _m0[1024];
};

struct _4093
{
    float4 _m0[1024];
};

struct _4186
{
    uint4 _m0[1024];
};

struct _4207
{
    uint4 _m0[1024];
};

constant float3 _24415 = {};
constant float2 _24453 = {};
constant float4 _24468 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1848 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3083 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5734 [[color(0)]];
    float2 m_5742 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4060 [[user(locn0)]];
    float3 m_3440 [[user(locn1)]];
    float2 m_4426 [[user(locn2)]];
    float4 m_4459 [[user(locn3)]];
    float3 m_3473 [[user(locn4)]];
    float4 m_4788 [[user(locn5)]];
    float4 m_5743 [[user(locn6)]];
    float4 m_5744 [[user(locn7)]];
    float4 m_3445 [[user(locn8)]];
    float4 m_4479 [[user(locn9)]];
    float4 m_5092 [[user(locn10)]];
    float3 m_3580 [[user(locn11)]];
    float3 m_3582 [[user(locn12)]];
    float3 m_3584 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3369& _3371 [[buffer(2)]], constant _4051& _4053 [[buffer(3)]], constant _4085& _4087 [[buffer(4)]], constant _4093& _4095 [[buffer(5)]], constant _4186& _4188 [[buffer(6)]], constant _4207& _4209 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1775& _1777 [[buffer(21)]], const device _1468& _1470 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4450 [[texture(1)]], texture2d<float> _4867 [[texture(2)]], texture2d<float> _3836 [[texture(3)]], texture2d<float> _4373 [[texture(4)]], texture2d<float> _5584 [[texture(5)]], texture2d<float> _3026 [[texture(6)]], texture2d<float> _3127 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3028 [[sampler(1)]], sampler _3129 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4440 = float2(dot(_3371._m2.xy, in.m_4426) + _3371._m2.z, dot(_3371._m3.xy, in.m_4426) + _3371._m3.z);
    bool _4444 = _3371._m7.x > 0.0;
    float4 _24384;
    float3 _24402;
    float3 _24422;
    float2 _24441;
    float4 _24460;
    float2 _24485;
    float4 _24505;
    float2 _24532;
    float4 _24554;
    if (_4444)
    {
        float3 _5859 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * fast::normalize(in.m_3440));
        float3 _5865 = fast::max(abs(_5859) - float3(0.5), float3(0.0));
        float3 _5868 = _5865 * _5865;
        float3 _5880 = _5868 / float3(fast::max((_5868.x + _5868.y) + _5868.z, 9.9999999392252902907785028219223e-09));
        float3 _5883 = in.m_3473 * _3371._m7.x;
        float3 _5885 = dfdx(in.m_3473);
        float3 _5887 = _5885 * _3371._m7.x;
        float3 _5889 = dfdy(in.m_3473);
        float3 _5891 = _5889 * _3371._m7.x;
        bool _5950 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float2 _24372;
        if (_5950)
        {
            _24372 = _5883.yz;
        }
        else
        {
            _24372 = float2(_5883.z, -_5883.y);
        }
        float2 _5899 = _24372 + _3371._m7.zw;
        bool _5967 = _3371._m7.y > 1.5;
        float2 _24373;
        if (_5967)
        {
            _24373 = _5883.zx;
        }
        else
        {
            _24373 = _5883.xz;
        }
        float2 _5904 = _24373 + _3371._m7.zw;
        float2 _24374;
        if (_5950)
        {
            _24374 = _5883.yx;
        }
        else
        {
            _24374 = float2(_5883.x, -_5883.y);
        }
        float2 _5909 = _24374 + _3371._m7.zw;
        float2 _24375;
        if (_5950)
        {
            _24375 = _5887.yz;
        }
        else
        {
            _24375 = float2(_5887.z, -_5887.y);
        }
        float2 _24376;
        if (_5950)
        {
            _24376 = _5891.yz;
        }
        else
        {
            _24376 = float2(_5891.z, -_5891.y);
        }
        float4 _5920 = float4(_24375, _24376);
        float2 _24377;
        if (_5967)
        {
            _24377 = _5887.zx;
        }
        else
        {
            _24377 = _5887.xz;
        }
        float2 _24378;
        if (_5967)
        {
            _24378 = _5891.zx;
        }
        else
        {
            _24378 = _5891.xz;
        }
        float4 _5931 = float4(_24377, _24378);
        float2 _24379;
        if (_5950)
        {
            _24379 = _5887.yx;
        }
        else
        {
            _24379 = float2(_5887.x, -_5887.y);
        }
        float2 _24380;
        if (_5950)
        {
            _24380 = _5891.yx;
        }
        else
        {
            _24380 = float2(_5891.x, -_5891.y);
        }
        float4 _5942 = float4(_24379, _24380);
        float _6106 = _5880.x;
        float4 _24381;
        if (_6106 > 0.0)
        {
            _24381 = _4450.sample(_3028, _5899, gradient2d(_5920.xy, _5920.zw)) * _6106;
        }
        else
        {
            _24381 = float4(0.0);
        }
        float _6125 = _5880.y;
        float4 _24382;
        if (_6125 > 0.0)
        {
            _24382 = _24381 + (_4450.sample(_3028, _5904, gradient2d(_5931.xy, _5931.zw)) * _6125);
        }
        else
        {
            _24382 = _24381;
        }
        float _6144 = _5880.z;
        float4 _24383;
        if (_6144 > 0.0)
        {
            _24383 = _24382 + (_4450.sample(_3028, _5909, gradient2d(_5942.xy, _5942.zw)) * _6144);
        }
        else
        {
            _24383 = _24382;
        }
        _24554 = _5942;
        _24532 = _5909;
        _24505 = _5931;
        _24485 = _5904;
        _24460 = _5920;
        _24441 = _5899;
        _24422 = _5880;
        _24402 = _5859;
        _24384 = _24383;
    }
    else
    {
        _24554 = _24468;
        _24532 = _24453;
        _24505 = _24468;
        _24485 = _24453;
        _24460 = _24468;
        _24441 = _24453;
        _24422 = _24415;
        _24402 = _24415;
        _24384 = _4450.sample(_3028, _4440);
    }
    float3 _4483 = ((in.m_4459.xyz * _3371._m0.xyz) * _24384.xyz) * in.m_4479.xyz;
    float3 _24387;
    if (_3371._m1.x > 0.5)
    {
        float2 _4498 = floor(in.m_4060.xz * float2(0.5));
        _24387 = _4483 * ((mod(abs(_4498.x + _4498.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24387 = _4483;
    }
    float3 _24723;
    float _25303;
    float2 _25376;
    if (_3371._m3.w > 0.5)
    {
        float3 _6221;
        float2 _6228;
        float _24385;
        do
        {
            float3 _6192 = float4(_3371._m2.w, _3371._m3.w, 0.0, 0.0).xyy;
            float3 _6195 = floor(_6192 * float3(1.52587890625e-05));
            float3 _6200 = _6192 - (_6195 * 65536.0);
            float3 _6203 = floor(_6200 * float3(0.00390625));
            float3 _6211 = _6200 - (_6203 * 256.0);
            _6221 = (float3(_6211.x, _6203.x, _6195.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6228 = float2(_6211.y, _6203.y) * float2(0.0039215688593685626983642578125);
            float _6231 = _6195.y - 128.0;
            float _6237 = floor(_6231 * 0.03125) * 0.3333333432674407958984375;
            float3 _6243 = fast::normalize(in.m_3440);
            float _6247 = dot(_6243, in.m_3445.xyz);
            float _6259 = (_6247 / fast::max(length(in.m_3445.xyz - (_6243 * _6247)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6259) < (-2.0))
            {
                _24385 = 0.0;
                break;
            }
            float3 _6267 = in.m_3473 * (4.0 * exp2(mod(_6231, 32.0) * 0.3333333432674407958984375));
            float3 _6311 = floor(_6267);
            float3 _6314 = _6267 - _6311;
            float3 _6322 = (_6314 * _6314) * (float3(3.0) - (_6314 * 2.0));
            uint3 _6389 = uint3(int3(_6311));
            uint _6402 = (((_6389.x * 1597334677u) ^ (_6389.y * 3812015801u)) ^ (_6389.z * 2798796415u)) * 1597334677u;
            uint3 _6417 = uint3(int3(_6311 + float3(1.0, 0.0, 0.0)));
            uint _6430 = (((_6417.x * 1597334677u) ^ (_6417.y * 3812015801u)) ^ (_6417.z * 2798796415u)) * 1597334677u;
            float _6331 = _6322.x;
            uint3 _6445 = uint3(int3(_6311 + float3(0.0, 1.0, 0.0)));
            uint _6458 = (((_6445.x * 1597334677u) ^ (_6445.y * 3812015801u)) ^ (_6445.z * 2798796415u)) * 1597334677u;
            uint3 _6473 = uint3(int3(_6311 + float3(1.0, 1.0, 0.0)));
            uint _6486 = (((_6473.x * 1597334677u) ^ (_6473.y * 3812015801u)) ^ (_6473.z * 2798796415u)) * 1597334677u;
            float _6347 = _6322.y;
            uint3 _6501 = uint3(int3(_6311 + float3(0.0, 0.0, 1.0)));
            uint _6514 = (((_6501.x * 1597334677u) ^ (_6501.y * 3812015801u)) ^ (_6501.z * 2798796415u)) * 1597334677u;
            uint3 _6529 = uint3(int3(_6311 + float3(1.0, 0.0, 1.0)));
            uint _6542 = (((_6529.x * 1597334677u) ^ (_6529.y * 3812015801u)) ^ (_6529.z * 2798796415u)) * 1597334677u;
            uint3 _6557 = uint3(int3(_6311 + float3(0.0, 1.0, 1.0)));
            uint _6570 = (((_6557.x * 1597334677u) ^ (_6557.y * 3812015801u)) ^ (_6557.z * 2798796415u)) * 1597334677u;
            uint3 _6585 = uint3(int3(_6311 + float3(1.0)));
            uint _6598 = (((_6585.x * 1597334677u) ^ (_6585.y * 3812015801u)) ^ (_6585.z * 2798796415u)) * 1597334677u;
            float3 _6273 = (_6267 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6624 = floor(_6273);
            float3 _6627 = _6273 - _6624;
            float3 _6635 = (_6627 * _6627) * (float3(3.0) - (_6627 * 2.0));
            uint3 _6702 = uint3(int3(_6624));
            uint _6715 = (((_6702.x * 1597334677u) ^ (_6702.y * 3812015801u)) ^ (_6702.z * 2798796415u)) * 1597334677u;
            uint3 _6730 = uint3(int3(_6624 + float3(1.0, 0.0, 0.0)));
            uint _6743 = (((_6730.x * 1597334677u) ^ (_6730.y * 3812015801u)) ^ (_6730.z * 2798796415u)) * 1597334677u;
            float _6644 = _6635.x;
            uint3 _6758 = uint3(int3(_6624 + float3(0.0, 1.0, 0.0)));
            uint _6771 = (((_6758.x * 1597334677u) ^ (_6758.y * 3812015801u)) ^ (_6758.z * 2798796415u)) * 1597334677u;
            uint3 _6786 = uint3(int3(_6624 + float3(1.0, 1.0, 0.0)));
            uint _6799 = (((_6786.x * 1597334677u) ^ (_6786.y * 3812015801u)) ^ (_6786.z * 2798796415u)) * 1597334677u;
            float _6660 = _6635.y;
            uint3 _6814 = uint3(int3(_6624 + float3(0.0, 0.0, 1.0)));
            uint _6827 = (((_6814.x * 1597334677u) ^ (_6814.y * 3812015801u)) ^ (_6814.z * 2798796415u)) * 1597334677u;
            uint3 _6842 = uint3(int3(_6624 + float3(1.0, 0.0, 1.0)));
            uint _6855 = (((_6842.x * 1597334677u) ^ (_6842.y * 3812015801u)) ^ (_6842.z * 2798796415u)) * 1597334677u;
            uint3 _6870 = uint3(int3(_6624 + float3(0.0, 1.0, 1.0)));
            uint _6883 = (((_6870.x * 1597334677u) ^ (_6870.y * 3812015801u)) ^ (_6870.z * 2798796415u)) * 1597334677u;
            uint3 _6898 = uint3(int3(_6624 + float3(1.0)));
            uint _6911 = (((_6898.x * 1597334677u) ^ (_6898.y * 3812015801u)) ^ (_6898.z * 2798796415u)) * 1597334677u;
            float _6278 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6237);
            float _6282 = ((mix(mix(mix(float((_6402 ^ (_6402 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6430 ^ (_6430 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6331), mix(float((_6458 ^ (_6458 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6486 ^ (_6486 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6331), _6347), mix(mix(float((_6514 ^ (_6514 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6542 ^ (_6542 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6331), mix(float((_6570 ^ (_6570 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6598 ^ (_6598 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6331), _6347), _6322.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6715 ^ (_6715 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6743 ^ (_6743 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6644), mix(float((_6771 ^ (_6771 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6799 ^ (_6799 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6644), _6660), mix(mix(float((_6827 ^ (_6827 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6855 ^ (_6855 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6644), mix(float((_6883 ^ (_6883 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6911 ^ (_6911 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6644), _6660), _6635.z) * 0.3499999940395355224609375)) - 0.5;
            _24385 = smoothstep(-_6278, _6278, (_6259 + (-24.450000762939453125)) + (_6282 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6237)));
            break;
        } while(false);
        _25376 = _6228;
        _25303 = _24385;
        _24723 = mix(_24387, (in.m_4459.xyz * _6221) * mix(float3(1.0), _24384.xyz * 2.0, float3(0.5)), float3(_24385));
    }
    else
    {
        _25376 = float2(0.0);
        _25303 = 0.0;
        _24723 = _24387;
    }
    float3 _4540 = fast::normalize(in.m_3440);
    bool _4544 = _3371._m6.w < (-0.5);
    float3 _24391;
    float3 _24399;
    float4 _25187;
    if (_4544)
    {
        float4 _4554 = _4373.sample(_3028, in.m_4426);
        float3 _4564 = in.m_3445.xyz - (_4540 * dot(_4540, in.m_3445.xyz));
        float3 _24390;
        if (dot(_4564, _4564) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4572 = fast::normalize(_4564);
            _24390 = fast::normalize(((_4572 * ((_4554.x * 2.0) - 1.0)) + ((cross(_4540, _4572) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * ((_4554.y * 2.0) - 1.0))) + (_4540 * ((_4554.z * 2.0) - 1.0)));
        }
        else
        {
            _24390 = _4540;
        }
        float3 _24417;
        if (_4444)
        {
            _24417 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * _24390);
        }
        else
        {
            _24417 = _24402;
        }
        _25187 = _4554;
        _24399 = _24417;
        _24391 = _24390;
    }
    else
    {
        _25187 = float4(0.5, 0.5, 1.0, 1.0);
        _24399 = _24402;
        _24391 = _4540;
    }
    bool _4628 = _3371._m6.y > 0.5;
    float3 _24577;
    if (_4628 && _4444)
    {
        bool _6958 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float3 _6961 = sign(_24399 + float3(9.9999999747524270787835121154785e-07));
        float3 _24523;
        if (_24422.x > 0.0)
        {
            bool3 _6967 = bool3(_6958);
            float3 _6968 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6967);
            float3 _6971 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6967);
            float3 _6976 = float3(_6961.x, 0.0, 0.0);
            float4 _7089 = _3836.sample(_3028, _24441, gradient2d(_24460.xy, _24460.zw));
            float3 _24473;
            if (_3371._m6.z > 0.5)
            {
                float2 _24472;
                if (_3371._m6.z > 1.5)
                {
                    _24472 = _7089.xw;
                }
                else
                {
                    _24472 = _7089.xy;
                }
                float2 _7151 = (_24472 * 2.0) - float2(1.0);
                _24473 = float3(_7151, sqrt(fast::clamp(1.0 - dot(_7151, _7151), 0.0, 1.0)));
            }
            else
            {
                _24473 = (_7089.xyz * 2.0) - float3(1.0);
            }
            float2 _7173 = _24473.xy * _3371._m4.z;
            float3 _22916 = _24473;
            _22916.x = _7173.x;
            _22916.y = _7173.y;
            float3 _7101 = float3(dot(_24399, _6968), dot(_24399, _6971), dot(_24399, _6976)) + float3(0.0, 0.0, 1.0);
            float3 _7103 = _22916 * float3(-1.0, -1.0, 1.0);
            float3 _7114 = ((_7101 * dot(_7101, _7103)) / float3(_7101.z)) - _7103;
            _24523 = (((_6968 * _7114.x) + (_6971 * _7114.y)) + (_6976 * _7114.z)) * _24422.x;
        }
        else
        {
            _24523 = float3(0.0);
        }
        float3 _24572;
        if (_24422.y > 0.0)
        {
            bool3 _6992 = bool3(_3371._m7.y > 1.5);
            float3 _6993 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6992);
            float3 _6997 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6992);
            float3 _7002 = float3(0.0, _6961.y, 0.0);
            float4 _7194 = _3836.sample(_3028, _24485, gradient2d(_24505.xy, _24505.zw));
            float3 _24517;
            if (_3371._m6.z > 0.5)
            {
                float2 _24516;
                if (_3371._m6.z > 1.5)
                {
                    _24516 = _7194.xw;
                }
                else
                {
                    _24516 = _7194.xy;
                }
                float2 _7256 = (_24516 * 2.0) - float2(1.0);
                _24517 = float3(_7256, sqrt(fast::clamp(1.0 - dot(_7256, _7256), 0.0, 1.0)));
            }
            else
            {
                _24517 = (_7194.xyz * 2.0) - float3(1.0);
            }
            float2 _7278 = _24517.xy * _3371._m4.z;
            float3 _22927 = _24517;
            _22927.x = _7278.x;
            _22927.y = _7278.y;
            float3 _7206 = float3(dot(_24399, _6993), dot(_24399, _6997), dot(_24399, _7002)) + float3(0.0, 0.0, 1.0);
            float3 _7208 = _22927 * float3(-1.0, -1.0, 1.0);
            float3 _7219 = ((_7206 * dot(_7206, _7208)) / float3(_7206.z)) - _7208;
            _24572 = _24523 + ((((_6993 * _7219.x) + (_6997 * _7219.y)) + (_7002 * _7219.z)) * _24422.y);
        }
        else
        {
            _24572 = _24523;
        }
        float3 _24573;
        if (_24422.z > 0.0)
        {
            bool3 _7017 = bool3(_6958);
            float3 _7018 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7017);
            float3 _7021 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7017);
            float3 _7026 = float3(0.0, 0.0, _6961.z);
            float4 _7299 = _3836.sample(_3028, _24532, gradient2d(_24554.xy, _24554.zw));
            float3 _24566;
            if (_3371._m6.z > 0.5)
            {
                float2 _24565;
                if (_3371._m6.z > 1.5)
                {
                    _24565 = _7299.xw;
                }
                else
                {
                    _24565 = _7299.xy;
                }
                float2 _7361 = (_24565 * 2.0) - float2(1.0);
                _24566 = float3(_7361, sqrt(fast::clamp(1.0 - dot(_7361, _7361), 0.0, 1.0)));
            }
            else
            {
                _24566 = (_7299.xyz * 2.0) - float3(1.0);
            }
            float2 _7383 = _24566.xy * _3371._m4.z;
            float3 _22938 = _24566;
            _22938.x = _7383.x;
            _22938.y = _7383.y;
            float3 _7311 = float3(dot(_24399, _7018), dot(_24399, _7021), dot(_24399, _7026)) + float3(0.0, 0.0, 1.0);
            float3 _7313 = _22938 * float3(-1.0, -1.0, 1.0);
            float3 _7324 = ((_7311 * dot(_7311, _7313)) / float3(_7311.z)) - _7313;
            _24573 = _24572 + ((((_7018 * _7324.x) + (_7021 * _7324.y)) + (_7026 * _7324.z)) * _24422.z);
        }
        else
        {
            _24573 = _24572;
        }
        float3 _7047 = cross(in.m_3580, in.m_3582);
        _24577 = fast::normalize((float3x3(cross(in.m_3582, in.m_3584), cross(in.m_3584, in.m_3580), _7047) * _24573) * ((dot(_7047, in.m_3584) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24578;
        if (_4628)
        {
            float3 _4649 = in.m_3445.xyz - (_24391 * dot(_24391, in.m_3445.xyz));
            float3 _24579;
            if (dot(_4649, _4649) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4657 = fast::normalize(_4649);
                float4 _4672 = _3836.sample(_3028, _4440);
                float3 _24394;
                if (_3371._m6.z > 0.5)
                {
                    float2 _24393;
                    if (_3371._m6.z > 1.5)
                    {
                        _24393 = _4672.xw;
                    }
                    else
                    {
                        _24393 = _4672.xy;
                    }
                    float2 _4693 = (_24393 * 2.0) - float2(1.0);
                    _24394 = float3(_4693, sqrt(fast::clamp(1.0 - dot(_4693, _4693), 0.0, 1.0)));
                }
                else
                {
                    _24394 = (_4672.xyz * 2.0) - float3(1.0);
                }
                float2 _4715 = _24394.xy * _3371._m4.z;
                _24579 = fast::normalize(((_4657 * _4715.x) + ((cross(_24391, _4657) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * _4715.y)) + (_24391 * _24394.z));
            }
            else
            {
                _24579 = _24391;
            }
            _24578 = _24579;
        }
        else
        {
            _24578 = _24391;
        }
        _24577 = _24578;
    }
    bool _4738 = _3371._m5.w > 0.5;
    float _24574;
    if (_4738)
    {
        _24574 = fast::clamp(_3371._m1.z, 0.0, 1.0);
    }
    else
    {
        _24574 = 0.0;
    }
    bool _4756;
    if (_4738)
    {
        _4756 = !gl_FrontFacing;
    }
    else
    {
        _4756 = _4738;
    }
    float3 _25461;
    if (_4756 && (_24574 <= 0.0))
    {
        _25461 = -_24577;
    }
    else
    {
        _25461 = _24577;
    }
    float3 _4768 = fast::normalize(_351._m4.xyz);
    float3 _4774 = _351._m6.xyz - in.m_4060;
    float3 _4775 = fast::normalize(_4774);
    float3 _4780 = fast::normalize(_4768 + _4775);
    float3 _4786 = _4540 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4791 = in.m_4788.x > 0.5;
    float3 _25442;
    float _25522;
    if ((_351._m5.w > 0.5) && _4791)
    {
        float _7425;
        float _24657;
        float3 _24658;
        do
        {
            int _7417 = int(_351._m21.x);
            _7425 = dot(_351._m20.xyz, in.m_4060) + _351._m20.w;
            int _24580;
            _24580 = 0;
            for (;;)
            {
                bool _7431 = _24580 < (_7417 - 1);
                bool _7439;
                if (_7431)
                {
                    _7439 = _7425 > _351._m16[_24580];
                }
                else
                {
                    _7439 = _7431;
                }
                if (_7439)
                {
                    _24580++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7425 > _351._m16[_24580])
            {
                _24658 = float3(1.0);
                _24657 = 1.0;
                break;
            }
            float _7560;
            bool _7561;
            float _7457 = dot(_4786, _4768);
            float _7463 = sqrt(fast::max(1.0 - (_7457 * _7457), 0.0));
            float _24582;
            do
            {
                _7560 = _351._m25.z;
                _7561 = _7560 <= 0.0;
                if (_7561)
                {
                    _24582 = _351._m22.z;
                    break;
                }
                _24582 = fast::max(_351._m25.w * (length(float3(_351._m14[_24580][0].x, _351._m14[_24580][1].x, _351._m14[_24580][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24600;
            do
            {
                float4 _7618 = _351._m14[_24580] * float4(in.m_4060 + (_4786 * (_351._m18[_24580] * (1.0 + (_24582 * _7463)))), 1.0);
                float _7621 = _7618.x;
                bool _7622 = _7621 < 0.0;
                bool _7629;
                if (!_7622)
                {
                    _7629 = _7621 > 1.0;
                }
                else
                {
                    _7629 = _7622;
                }
                bool _7636;
                if (!_7629)
                {
                    _7636 = _7618.y < 0.0;
                }
                else
                {
                    _7636 = _7629;
                }
                bool _7643;
                if (!_7636)
                {
                    _7643 = _7618.y > 1.0;
                }
                else
                {
                    _7643 = _7636;
                }
                if (_7643)
                {
                    _24600 = 1.0;
                    break;
                }
                float2 _7656 = float2(float(_24580 & 1), float(_24580 >> 1)) * _351._m23.xy;
                float _7663 = fast::min(_7618.z, 1.0) - _351._m19[_24580];
                float2 _7686 = _7656 + (_7618.xy * _351._m23.xy);
                float2 _7699 = _351._m22.xy * 0.5;
                float4 _7712 = float4(_7656 + _7699, (_7656 + _351._m23.xy) - _7699);
                float _24598;
                do
                {
                    int _7729 = int(_7560);
                    if (_7729 > 0)
                    {
                        float2 _7763 = _351._m22.xy * _24582;
                        float _7765 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7773 = 1.0 / float(_7729);
                        float _24596;
                        float _24597;
                        float2 _24599;
                        _24599 = float2(cos(_7765), sin(_7765));
                        _24597 = 0.0;
                        _24596 = 0.0;
                        for (int _24595 = 0; _24595 < _7729; )
                        {
                            float _7784 = (float(_24595) + 0.5) * _7773;
                            float _7791 = 1.0 - (0.5 * _7784);
                            float2 _7801 = fast::clamp(_7686 + ((_24599 * sqrt(_7784)) * _7763), _7712.xy, _7712.zw);
                            _24599 = float2((_24599.x * (-0.7373688220977783203125)) - (_24599.y * 0.675490319728851318359375), (_24599.x * 0.675490319728851318359375) + (_24599.y * (-0.7373688220977783203125)));
                            _24597 += _7791;
                            _24596 += (_7791 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7801, _7663).xy, _7663));
                            _24595++;
                            continue;
                        }
                        _24598 = _24596 / _24597;
                        break;
                    }
                    float _24594;
                    do
                    {
                        int _7877 = int(_351._m22.z);
                        if (_7877 <= 0)
                        {
                            _24594 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7686, _7712.xy, _7712.zw), _7663).xy, _7663);
                            break;
                        }
                        float2 _7900 = (_7686 / _351._m22.xy) + float2(0.5);
                        float2 _7901 = floor(_7900);
                        float2 _7906 = _7900 - _7901;
                        float2 _7909 = _7901 - float2(0.5);
                        bool _7913 = _7877 == 1;
                        spvUnsafeArray<float2, 3> _7861;
                        spvUnsafeArray<float2, 3> _7862;
                        if (_7913)
                        {
                            float2 _7916 = _7906 * 2.0;
                            _7861[0] = float2(3.0) - _7916;
                            _7861[1] = float2(1.0) + _7916;
                            _7862[0] = ((float2(2.0) - _7906) / _7861[0]) - float2(1.0);
                            _7862[1] = (_7906 / _7861[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7943 = _7906 * 3.0;
                            _7861[0] = float2(4.0) - _7943;
                            _7861[1] = float2(7.0);
                            _7861[2] = float2(1.0) + _7943;
                            _7862[0] = ((float2(3.0) - (_7906 * 2.0)) / _7861[0]) - float2(2.0);
                            _7862[1] = (float2(3.0) + _7906) / _7861[1];
                            _7862[2] = (_7906 / _7861[2]) + float2(2.0);
                        }
                        int _26658 = _7913 ? 2 : 3;
                        int _24584;
                        float _24587;
                        _24587 = 0.0;
                        _24584 = 0;
                        float _24593;
                        for (; _24584 < _26658; _24587 = _24593, _24584++)
                        {
                            _24593 = _24587;
                            for (int _24590 = 0; _24590 < _26658; )
                            {
                                float2 _8005 = fast::clamp(_351._m22.xy * (_7909 + float2(_7862[_24590].x, _7862[_24584].y)), _7712.xy, _7712.zw);
                                _24593 += ((_7861[_24590].x * _7861[_24584].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8005, _7663).xy, _7663));
                                _24590++;
                                continue;
                            }
                        }
                        _24594 = _24587 * (_7913 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24598 = _24594;
                    break;
                } while(false);
                _24600 = _24598;
                break;
            } while(false);
            float3 _24652;
            float _24655;
            if (_7425 > _351._m17[_24580])
            {
                float _7499 = (_7425 - _351._m17[_24580]) / (_351._m16[_24580] - _351._m17[_24580]);
                int _7501 = _24580 + 1;
                float3 _24653;
                float _24656;
                if (_7501 < _7417)
                {
                    float _24611;
                    do
                    {
                        if (_7561)
                        {
                            _24611 = _351._m22.z;
                            break;
                        }
                        _24611 = fast::max(_351._m25.w * (length(float3(_351._m14[_7501][0].x, _351._m14[_7501][1].x, _351._m14[_7501][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24630;
                    do
                    {
                        float4 _8104 = _351._m14[_7501] * float4(in.m_4060 + (_4786 * (_351._m18[_7501] * (1.0 + (_24611 * _7463)))), 1.0);
                        float _8107 = _8104.x;
                        bool _8108 = _8107 < 0.0;
                        bool _8115;
                        if (!_8108)
                        {
                            _8115 = _8107 > 1.0;
                        }
                        else
                        {
                            _8115 = _8108;
                        }
                        bool _8122;
                        if (!_8115)
                        {
                            _8122 = _8104.y < 0.0;
                        }
                        else
                        {
                            _8122 = _8115;
                        }
                        bool _8129;
                        if (!_8122)
                        {
                            _8129 = _8104.y > 1.0;
                        }
                        else
                        {
                            _8129 = _8122;
                        }
                        if (_8129)
                        {
                            _24630 = 1.0;
                            break;
                        }
                        float2 _8142 = float2(float(_7501 & 1), float(_7501 >> 1)) * _351._m23.xy;
                        float _8149 = fast::min(_8104.z, 1.0) - _351._m19[_7501];
                        float2 _8172 = _8142 + (_8104.xy * _351._m23.xy);
                        float2 _8185 = _351._m22.xy * 0.5;
                        float4 _8198 = float4(_8142 + _8185, (_8142 + _351._m23.xy) - _8185);
                        float _24628;
                        do
                        {
                            int _8215 = int(_7560);
                            if (_8215 > 0)
                            {
                                float2 _8249 = _351._m22.xy * _24611;
                                float _8251 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8259 = 1.0 / float(_8215);
                                float _24626;
                                float _24627;
                                float2 _24629;
                                _24629 = float2(cos(_8251), sin(_8251));
                                _24627 = 0.0;
                                _24626 = 0.0;
                                for (int _24625 = 0; _24625 < _8215; )
                                {
                                    float _8270 = (float(_24625) + 0.5) * _8259;
                                    float _8277 = 1.0 - (0.5 * _8270);
                                    float2 _8287 = fast::clamp(_8172 + ((_24629 * sqrt(_8270)) * _8249), _8198.xy, _8198.zw);
                                    _24629 = float2((_24629.x * (-0.7373688220977783203125)) - (_24629.y * 0.675490319728851318359375), (_24629.x * 0.675490319728851318359375) + (_24629.y * (-0.7373688220977783203125)));
                                    _24627 += _8277;
                                    _24626 += (_8277 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8287, _8149).xy, _8149));
                                    _24625++;
                                    continue;
                                }
                                _24628 = _24626 / _24627;
                                break;
                            }
                            float _24624;
                            do
                            {
                                int _8363 = int(_351._m22.z);
                                if (_8363 <= 0)
                                {
                                    _24624 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8172, _8198.xy, _8198.zw), _8149).xy, _8149);
                                    break;
                                }
                                float2 _8386 = (_8172 / _351._m22.xy) + float2(0.5);
                                float2 _8387 = floor(_8386);
                                float2 _8392 = _8386 - _8387;
                                float2 _8395 = _8387 - float2(0.5);
                                bool _8399 = _8363 == 1;
                                spvUnsafeArray<float2, 3> _8347;
                                spvUnsafeArray<float2, 3> _8348;
                                if (_8399)
                                {
                                    float2 _8402 = _8392 * 2.0;
                                    _8347[0] = float2(3.0) - _8402;
                                    _8347[1] = float2(1.0) + _8402;
                                    _8348[0] = ((float2(2.0) - _8392) / _8347[0]) - float2(1.0);
                                    _8348[1] = (_8392 / _8347[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8429 = _8392 * 3.0;
                                    _8347[0] = float2(4.0) - _8429;
                                    _8347[1] = float2(7.0);
                                    _8347[2] = float2(1.0) + _8429;
                                    _8348[0] = ((float2(3.0) - (_8392 * 2.0)) / _8347[0]) - float2(2.0);
                                    _8348[1] = (float2(3.0) + _8392) / _8347[1];
                                    _8348[2] = (_8392 / _8347[2]) + float2(2.0);
                                }
                                int _26660 = _8399 ? 2 : 3;
                                int _24614;
                                float _24617;
                                _24617 = 0.0;
                                _24614 = 0;
                                float _24623;
                                for (; _24614 < _26660; _24617 = _24623, _24614++)
                                {
                                    _24623 = _24617;
                                    for (int _24620 = 0; _24620 < _26660; )
                                    {
                                        float2 _8491 = fast::clamp(_351._m22.xy * (_8395 + float2(_8348[_24620].x, _8348[_24614].y)), _8198.xy, _8198.zw);
                                        _24623 += ((_8347[_24620].x * _8347[_24614].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8491, _8149).xy, _8149));
                                        _24620++;
                                        continue;
                                    }
                                }
                                _24624 = _24617 * (_8399 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24628 = _24624;
                            break;
                        } while(false);
                        _24630 = _24628;
                        break;
                    } while(false);
                    _24656 = mix(_24600, _24630, _7499);
                    _24653 = mix(_955[_24580], _955[_7501], float3(_7499));
                }
                else
                {
                    _24656 = mix(_24600, 1.0, _7499);
                    _24653 = _955[_24580];
                }
                _24655 = _24656;
                _24652 = _24653;
            }
            else
            {
                _24655 = _24600;
                _24652 = _955[_24580];
            }
            _24658 = select(float3(1.0), _24652, bool3(_351._m22.w > 0.5));
            _24657 = _24655;
            break;
        } while(false);
        float _25523;
        if (_24657 > 0.0)
        {
            float _24703;
            do
            {
                float _8548 = smoothstep(0.0, 0.100000001490116119384765625, dot(_4786, _4768));
                if ((_351._m21.y < 0.5) || (_8548 <= 0.0))
                {
                    _24703 = 1.0;
                    break;
                }
                int _8559 = int(_351._m24.w);
                int2 _8562 = int2(gl_FragCoord.xy);
                float2 _8569 = float2(_8562) / float2(float(1 << _8559));
                int2 _8573 = _8562 >> int2(_8559);
                int _8576 = int(_351._m21.y);
                float _8587 = (0.00999999977648258209228515625 * _7425) + 0.00200000009499490261077880859375;
                float _24687;
                float _24688;
                _24688 = 0.0;
                _24687 = 0.0;
                float _24694;
                float _24698;
                for (int _24686 = -1; _24686 <= 1; _24688 = _24694, _24687 = _24698, _24686++)
                {
                    _24698 = _24687;
                    _24694 = _24688;
                    float _26510;
                    float _26511;
                    for (int _24689 = -1; _24689 <= 1; _24698 = _26511, _24694 = _26510, _24689++)
                    {
                        int2 _8602 = _8573 + int2(_24689, _24686);
                        int _8604 = _8602.x;
                        bool _8605 = _8604 < 0;
                        bool _8612;
                        if (!_8605)
                        {
                            _8612 = _8602.y < 0;
                        }
                        else
                        {
                            _8612 = _8605;
                        }
                        bool _8620;
                        if (!_8612)
                        {
                            _8620 = _8604 >= _8576;
                        }
                        else
                        {
                            _8620 = _8612;
                        }
                        if (_8620)
                        {
                            _26511 = _24698;
                            _26510 = _24694;
                            continue;
                        }
                        float2 _8629 = fast::max(float2(1.5) - abs(_8569 - float2(_8602)), float2(0.0));
                        float _8634 = _8629.x * _8629.y;
                        int _8641 = (_8602.y * _8576) + _8604;
                        bool _8645 = _8634 <= 0.0;
                        bool _8657;
                        if (!_8645)
                        {
                            _8657 = abs(as_type<float>(_1470._m0[_8641] & 4294967040u) - _7425) > _8587;
                        }
                        else
                        {
                            _8657 = _8645;
                        }
                        if (_8657)
                        {
                            _26511 = _24698;
                            _26510 = _24694;
                            continue;
                        }
                        _26511 = _24698 + _8634;
                        _26510 = _24694 + (_8634 * float(_1470._m0[_8641] & 255u));
                    }
                }
                if (_24687 <= 0.0)
                {
                    _24703 = 1.0;
                    break;
                }
                _24703 = mix(1.0, _24688 / (255.0 * _24687), _8548);
                break;
            } while(false);
            _25523 = _24657 * _24703;
        }
        else
        {
            _25523 = _24657;
        }
        _25522 = _25523;
        _25442 = _24723 * _24658;
    }
    else
    {
        _25522 = 1.0;
        _25442 = _24723;
    }
    float3 _4830 = _351._m5.xyz * _351._m4.w;
    bool _4834 = _3371._m6.w > 0.5;
    float _25134;
    if (_4834)
    {
        _25134 = 1.0;
    }
    else
    {
        float4 _25133;
        if (_4444)
        {
            float4 _25029;
            if (_24422.x > 0.0)
            {
                _25029 = _4373.sample(_3028, _24441, gradient2d(_24460.xy, _24460.zw)) * _24422.x;
            }
            else
            {
                _25029 = float4(0.0);
            }
            float4 _25131;
            if (_24422.y > 0.0)
            {
                _25131 = _25029 + (_4373.sample(_3028, _24485, gradient2d(_24505.xy, _24505.zw)) * _24422.y);
            }
            else
            {
                _25131 = _25029;
            }
            float4 _25132;
            if (_24422.z > 0.0)
            {
                _25132 = _25131 + (_4373.sample(_3028, _24532, gradient2d(_24554.xy, _24554.zw)) * _24422.z);
            }
            else
            {
                _25132 = _25131;
            }
            _25133 = _25132;
        }
        else
        {
            _25133 = _4373.sample(_3028, _4440);
        }
        _25134 = 1.0 + (_3371._m4.w * (_25133.x - 1.0));
    }
    float _25240;
    if (_4544)
    {
        float4 _25173;
        if (_4444)
        {
            float4 _25159;
            if (_24422.x > 0.0)
            {
                _25159 = _4867.sample(_3028, _24441, gradient2d(_24460.xy, _24460.zw)) * _24422.x;
            }
            else
            {
                _25159 = float4(0.0);
            }
            float4 _25171;
            if (_24422.y > 0.0)
            {
                _25171 = _25159 + (_4867.sample(_3028, _24485, gradient2d(_24505.xy, _24505.zw)) * _24422.y);
            }
            else
            {
                _25171 = _25159;
            }
            float4 _25172;
            if (_24422.z > 0.0)
            {
                _25172 = _25171 + (_4867.sample(_3028, _24532, gradient2d(_24554.xy, _24554.zw)) * _24422.z);
            }
            else
            {
                _25172 = _25171;
            }
            _25173 = _25172;
        }
        else
        {
            _25173 = _4867.sample(_3028, _4440);
        }
        _25240 = (1.0 + (_3371._m4.w * (_25173.x - 1.0))) * _25187.w;
    }
    else
    {
        _25240 = _25134;
    }
    float _4886 = abs(in.m_3445.w);
    float _25625;
    if (_4886 > 0.0)
    {
        _25625 = _25240 * fast::min(_4886, 1.0);
    }
    else
    {
        _25625 = _25240;
    }
    float3 _26208;
    if (!_4738)
    {
        float _4902 = dot(_25461, _4768);
        bool _4927 = _351._m29.x > 0.5;
        float3 _26183;
        if (_4927)
        {
            float _8870 = (_351._m29.z * _25461.x) - (_351._m29.w * _25461.z);
            float _8883 = (_351._m29.w * _25461.x) + (_351._m29.z * _25461.z);
            float _8901 = 1.09254801273345947265625 * _8870;
            spvUnsafeArray<float, 9> _22816 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25461.y, 0.48860299587249755859375 * _8883, 0.48860299587249755859375 * _8870, _8901 * _25461.y, (1.09254801273345947265625 * _25461.y) * _8883, 0.3153919875621795654296875 * (((3.0 * _8883) * _8883) - 1.0), _8901 * _8883, 0.546274006366729736328125 * ((_8870 * _8870) - (_25461.y * _25461.y)) });
            spvUnsafeArray<float, 9> _8815 = _22816;
            float3 _26182;
            _26182 = float3(0.0);
            for (int _26181 = 0; _26181 < 9; )
            {
                _26182 += (_3026.read(uint2((int2(496, 256) + int2(_26181, 0))), 0).xyz * _8815[_26181]);
                _26181++;
                continue;
            }
            _26183 = fast::max(_26182, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26183 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25461.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4952 = (_25442 * ((_26183 * _25625) + ((_4830 * fast::max(_4902, 0.0)) * _25522))) + ((_4830 * ((powr(fast::max(dot(_25461, _4780), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _4902))) * _25522);
        float3 _26210;
        if (_351._m34.y > 0.5)
        {
            float3 _26194;
            if (_4927)
            {
                float _9016 = (_351._m29.z * _25461.x) - (_351._m29.w * _25461.z);
                float _9029 = (_351._m29.w * _25461.x) + (_351._m29.z * _25461.z);
                float _9047 = 1.09254801273345947265625 * _9016;
                spvUnsafeArray<float, 9> _22797 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25461.y, 0.48860299587249755859375 * _9029, 0.48860299587249755859375 * _9016, _9047 * _25461.y, (1.09254801273345947265625 * _25461.y) * _9029, 0.3153919875621795654296875 * (((3.0 * _9029) * _9029) - 1.0), _9047 * _9029, 0.546274006366729736328125 * ((_9016 * _9016) - (_25461.y * _25461.y)) });
                spvUnsafeArray<float, 9> _8961 = _22797;
                float3 _26193;
                _26193 = float3(0.0);
                for (int _26192 = 0; _26192 < 9; )
                {
                    _26193 += (_3026.read(uint2((int2(496, 256) + int2(_26192, 0))), 0).xyz * _8961[_26192]);
                    _26192++;
                    continue;
                }
                _26194 = fast::max(_26193, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26194 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25461.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9224 = int(_351._m34.y);
            int _9227 = int(_351._m34.x);
            float3 _26200;
            _26200 = _26194;
            float3 _26542;
            for (int _26199 = 0; _26199 < _9224; _26200 = _26542, _26199++)
            {
                int _9239 = 8 * (_9227 + _26199);
                float4 _9448 = as_type<float4>(_1777._m0[_9239 + 3]);
                float4 _9492 = as_type<float4>(_1777._m0[_9239]);
                float4 _9498 = as_type<float4>(_1777._m0[_9239 + 1]);
                float4 _9504 = as_type<float4>(_1777._m0[_9239 + 2]);
                float3 _9466 = _9492.xyz;
                float _9470 = _9492.w;
                float3 _9473 = _9498.xyz;
                float _9477 = _9498.w;
                float3 _9480 = _9504.xyz;
                float _9484 = _9504.w;
                float3 _9486 = float3(dot(_9466, in.m_4060) + _9470, dot(_9473, in.m_4060) + _9477, dot(_9480, in.m_4060) + _9484);
                float3 _9248 = _9448.xyz;
                float _9250 = _9448.w;
                float _26499;
                do
                {
                    float3 _9516 = _9248 - abs(_9486);
                    float _9524 = fast::min(_9516.x, fast::min(_9516.y, _9516.z));
                    if (_9524 <= 0.0)
                    {
                        _26499 = 0.0;
                        break;
                    }
                    if (_9250 <= 0.0)
                    {
                        _26499 = 1.0;
                        break;
                    }
                    float _9536 = fast::min(_9524 / _9250, 1.0);
                    _26499 = (_9536 * _9536) * (3.0 - (2.0 * _9536));
                    break;
                } while(false);
                if (_26499 <= 0.0)
                {
                    _26542 = _26200;
                    continue;
                }
                float3 _9259 = as_type<float4>(_1777._m0[_9239 + 4]).xyz;
                float4 _9557 = as_type<float4>(_1777._m0[_9239 + 5]);
                int _9563 = int(((device uint*)&_1777._m0[_9239 + 6])[0u]);
                float _9573 = dot(_9466, _25461);
                float _9579 = dot(_9473, _25461);
                float _9585 = dot(_9480, _25461);
                float3 _9586 = float3(_9573, _9579, _9585);
                float3 _9279 = (in.m_4060 + (_25461 * _9557.x)) + (_4775 * _9557.y);
                float3 _9298 = fast::clamp((((float3(dot(_9466, _9279) + _9470, dot(_9473, _9279) + _9477, dot(_9480, _9279) + _9484) + _9248) / fast::max(_9248 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9259) - float3(0.5), float3(0.0), _9259 - float3(1.0));
                int3 _9300 = int3(_9259);
                int3 _9307 = min(int3(_9298), max((_9300 - int3(2)), int3(0)));
                float3 _9311 = _9298 - float3(_9307);
                float _9666 = 0.48860299587249755859375 * _9579;
                float _9669 = 0.48860299587249755859375 * _9585;
                float _9672 = 0.48860299587249755859375 * _9573;
                float _9677 = 1.09254801273345947265625 * _9573;
                float _9680 = _9677 * _9579;
                float _9686 = (1.09254801273345947265625 * _9579) * _9585;
                float _9694 = 0.3153919875621795654296875 * (((3.0 * _9585) * _9585) - 1.0);
                float _9700 = _9677 * _9585;
                float _9714 = 0.546274006366729736328125 * ((_9573 * _9573) - (_9579 * _9579));
                int3 _9733 = _9300 - int3(1);
                int3 _9734 = min(_9307, _9733);
                int _9739 = _9300.x;
                int _9743 = _9300.y;
                int _9751 = _9563 + ((_9734.x + (_9739 * (_9734.y + (_9743 * _9734.z)))) * 4);
                float3 _9754 = float3(1.0) - _9311;
                float3 _9772 = (((((float3(_9734) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _9782 = dot(_9772 * rsqrt(fast::max(dot(_9772, _9772), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                float _9785 = _9754.x;
                float _9787 = _9754.y;
                float _9788 = _9785 * _9787;
                float _9790 = _9754.z;
                int _9814 = _9751 + 3;
                float _9800 = ((_9788 * _9790) * ((0.25 * (_9782 * _9782)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_9814])[1u])).y > 0.5);
                int _9844 = _9751 + 1;
                int _9848 = _9751 + 2;
                float2 _9860 = float2(as_type<half2>(_1777._m0[_9751].y));
                float2 _9869 = float2(as_type<half2>(_1777._m0[_9844].x));
                float2 _9878 = float2(as_type<half2>(_1777._m0[_9844].w));
                float2 _9887 = float2(as_type<half2>(_1777._m0[_9848].z));
                float3 _9975 = (((((((float3(float2(as_type<half2>(_1777._m0[_9751].x)), _9860.x) * 0.2820949852466583251953125) + (float3(_9860.y, float2(as_type<half2>(_1777._m0[_9751].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_9751].w)), _9869.x) * _9669)) + (float3(_9869.y, float2(as_type<half2>(_1777._m0[_9844].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_9844].z)), _9878.x) * _9680)) + (float3(_9878.y, float2(as_type<half2>(_1777._m0[_9848].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_9848].y)), _9887.x) * _9694)) + (float3(_9887.y, float2(as_type<half2>(_1777._m0[_9848].w))) * _9700);
                int3 _10003 = min((_9307 + int3(1, 0, 0)), _9733);
                int _10020 = _9563 + ((_10003.x + (_9739 * (_10003.y + (_9743 * _10003.z)))) * 4);
                float3 _10041 = (((((float3(_10003) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _10051 = dot(_10041 * rsqrt(fast::max(dot(_10041, _10041), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                float _10057 = _9311.x * _9787;
                int _10083 = _10020 + 3;
                float _10069 = ((_10057 * _9790) * ((0.25 * (_10051 * _10051)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10083])[1u])).y > 0.5);
                int _10113 = _10020 + 1;
                int _10117 = _10020 + 2;
                float2 _10129 = float2(as_type<half2>(_1777._m0[_10020].y));
                float2 _10138 = float2(as_type<half2>(_1777._m0[_10113].x));
                float2 _10147 = float2(as_type<half2>(_1777._m0[_10113].w));
                float2 _10156 = float2(as_type<half2>(_1777._m0[_10117].z));
                float3 _10244 = (((((((float3(float2(as_type<half2>(_1777._m0[_10020].x)), _10129.x) * 0.2820949852466583251953125) + (float3(_10129.y, float2(as_type<half2>(_1777._m0[_10020].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10020].w)), _10138.x) * _9669)) + (float3(_10138.y, float2(as_type<half2>(_1777._m0[_10113].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_10113].z)), _10147.x) * _9680)) + (float3(_10147.y, float2(as_type<half2>(_1777._m0[_10117].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_10117].y)), _10156.x) * _9694)) + (float3(_10156.y, float2(as_type<half2>(_1777._m0[_10117].w))) * _9700);
                int3 _10272 = min((_9307 + int3(0, 1, 0)), _9733);
                int _10289 = _9563 + ((_10272.x + (_9739 * (_10272.y + (_9743 * _10272.z)))) * 4);
                float3 _10310 = (((((float3(_10272) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _10320 = dot(_10310 * rsqrt(fast::max(dot(_10310, _10310), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                float _10326 = _9785 * _9311.y;
                int _10352 = _10289 + 3;
                float _10338 = ((_10326 * _9790) * ((0.25 * (_10320 * _10320)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10352])[1u])).y > 0.5);
                int _10382 = _10289 + 1;
                int _10386 = _10289 + 2;
                float2 _10398 = float2(as_type<half2>(_1777._m0[_10289].y));
                float2 _10407 = float2(as_type<half2>(_1777._m0[_10382].x));
                float2 _10416 = float2(as_type<half2>(_1777._m0[_10382].w));
                float2 _10425 = float2(as_type<half2>(_1777._m0[_10386].z));
                float3 _10513 = (((((((float3(float2(as_type<half2>(_1777._m0[_10289].x)), _10398.x) * 0.2820949852466583251953125) + (float3(_10398.y, float2(as_type<half2>(_1777._m0[_10289].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10289].w)), _10407.x) * _9669)) + (float3(_10407.y, float2(as_type<half2>(_1777._m0[_10382].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_10382].z)), _10416.x) * _9680)) + (float3(_10416.y, float2(as_type<half2>(_1777._m0[_10386].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_10386].y)), _10425.x) * _9694)) + (float3(_10425.y, float2(as_type<half2>(_1777._m0[_10386].w))) * _9700);
                int3 _10541 = min((_9307 + int3(1, 1, 0)), _9733);
                int _10558 = _9563 + ((_10541.x + (_9739 * (_10541.y + (_9743 * _10541.z)))) * 4);
                float3 _10579 = (((((float3(_10541) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _10589 = dot(_10579 * rsqrt(fast::max(dot(_10579, _10579), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                float _10595 = _9311.x * _9311.y;
                int _10621 = _10558 + 3;
                float _10607 = ((_10595 * _9790) * ((0.25 * (_10589 * _10589)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10621])[1u])).y > 0.5);
                int _10651 = _10558 + 1;
                int _10655 = _10558 + 2;
                float2 _10667 = float2(as_type<half2>(_1777._m0[_10558].y));
                float2 _10676 = float2(as_type<half2>(_1777._m0[_10651].x));
                float2 _10685 = float2(as_type<half2>(_1777._m0[_10651].w));
                float2 _10694 = float2(as_type<half2>(_1777._m0[_10655].z));
                float3 _10782 = (((((((float3(float2(as_type<half2>(_1777._m0[_10558].x)), _10667.x) * 0.2820949852466583251953125) + (float3(_10667.y, float2(as_type<half2>(_1777._m0[_10558].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10558].w)), _10676.x) * _9669)) + (float3(_10676.y, float2(as_type<half2>(_1777._m0[_10651].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_10651].z)), _10685.x) * _9680)) + (float3(_10685.y, float2(as_type<half2>(_1777._m0[_10655].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_10655].y)), _10694.x) * _9694)) + (float3(_10694.y, float2(as_type<half2>(_1777._m0[_10655].w))) * _9700);
                int3 _10810 = min((_9307 + int3(0, 0, 1)), _9733);
                int _10827 = _9563 + ((_10810.x + (_9739 * (_10810.y + (_9743 * _10810.z)))) * 4);
                float3 _10848 = (((((float3(_10810) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _10858 = dot(_10848 * rsqrt(fast::max(dot(_10848, _10848), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                int _10890 = _10827 + 3;
                float _10876 = ((_9788 * _9311.z) * ((0.25 * (_10858 * _10858)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10890])[1u])).y > 0.5);
                int _10920 = _10827 + 1;
                int _10924 = _10827 + 2;
                float2 _10936 = float2(as_type<half2>(_1777._m0[_10827].y));
                float2 _10945 = float2(as_type<half2>(_1777._m0[_10920].x));
                float2 _10954 = float2(as_type<half2>(_1777._m0[_10920].w));
                float2 _10963 = float2(as_type<half2>(_1777._m0[_10924].z));
                float3 _11051 = (((((((float3(float2(as_type<half2>(_1777._m0[_10827].x)), _10936.x) * 0.2820949852466583251953125) + (float3(_10936.y, float2(as_type<half2>(_1777._m0[_10827].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10827].w)), _10945.x) * _9669)) + (float3(_10945.y, float2(as_type<half2>(_1777._m0[_10920].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_10920].z)), _10954.x) * _9680)) + (float3(_10954.y, float2(as_type<half2>(_1777._m0[_10924].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_10924].y)), _10963.x) * _9694)) + (float3(_10963.y, float2(as_type<half2>(_1777._m0[_10924].w))) * _9700);
                float4 _9378 = (((float4((_9975 + (float3(float2(as_type<half2>(_1777._m0[_9814].x)), float2(as_type<half2>(_1777._m0[_9814].y)).x) * _9714)) * _9800, _9800) + float4((_10244 + (float3(float2(as_type<half2>(_1777._m0[_10083].x)), float2(as_type<half2>(_1777._m0[_10083].y)).x) * _9714)) * _10069, _10069)) + float4((_10513 + (float3(float2(as_type<half2>(_1777._m0[_10352].x)), float2(as_type<half2>(_1777._m0[_10352].y)).x) * _9714)) * _10338, _10338)) + float4((_10782 + (float3(float2(as_type<half2>(_1777._m0[_10621].x)), float2(as_type<half2>(_1777._m0[_10621].y)).x) * _9714)) * _10607, _10607)) + float4((_11051 + (float3(float2(as_type<half2>(_1777._m0[_10890].x)), float2(as_type<half2>(_1777._m0[_10890].y)).x) * _9714)) * _10876, _10876);
                int3 _11079 = min((_9307 + int3(1, 0, 1)), _9733);
                int _11096 = _9563 + ((_11079.x + (_9739 * (_11079.y + (_9743 * _11079.z)))) * 4);
                float3 _11117 = (((((float3(_11079) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _11127 = dot(_11117 * rsqrt(fast::max(dot(_11117, _11117), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                int _11159 = _11096 + 3;
                float _11145 = ((_10057 * _9311.z) * ((0.25 * (_11127 * _11127)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11159])[1u])).y > 0.5);
                int _11189 = _11096 + 1;
                int _11193 = _11096 + 2;
                float2 _11205 = float2(as_type<half2>(_1777._m0[_11096].y));
                float2 _11214 = float2(as_type<half2>(_1777._m0[_11189].x));
                float2 _11223 = float2(as_type<half2>(_1777._m0[_11189].w));
                float2 _11232 = float2(as_type<half2>(_1777._m0[_11193].z));
                float3 _11320 = (((((((float3(float2(as_type<half2>(_1777._m0[_11096].x)), _11205.x) * 0.2820949852466583251953125) + (float3(_11205.y, float2(as_type<half2>(_1777._m0[_11096].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_11096].w)), _11214.x) * _9669)) + (float3(_11214.y, float2(as_type<half2>(_1777._m0[_11189].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_11189].z)), _11223.x) * _9680)) + (float3(_11223.y, float2(as_type<half2>(_1777._m0[_11193].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_11193].y)), _11232.x) * _9694)) + (float3(_11232.y, float2(as_type<half2>(_1777._m0[_11193].w))) * _9700);
                int3 _11348 = min((_9307 + int3(0, 1, 1)), _9733);
                int _11365 = _9563 + ((_11348.x + (_9739 * (_11348.y + (_9743 * _11348.z)))) * 4);
                float3 _11386 = (((((float3(_11348) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _11396 = dot(_11386 * rsqrt(fast::max(dot(_11386, _11386), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                int _11428 = _11365 + 3;
                float _11414 = ((_10326 * _9311.z) * ((0.25 * (_11396 * _11396)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11428])[1u])).y > 0.5);
                int _11458 = _11365 + 1;
                int _11462 = _11365 + 2;
                float2 _11474 = float2(as_type<half2>(_1777._m0[_11365].y));
                float2 _11483 = float2(as_type<half2>(_1777._m0[_11458].x));
                float2 _11492 = float2(as_type<half2>(_1777._m0[_11458].w));
                float2 _11501 = float2(as_type<half2>(_1777._m0[_11462].z));
                float3 _11589 = (((((((float3(float2(as_type<half2>(_1777._m0[_11365].x)), _11474.x) * 0.2820949852466583251953125) + (float3(_11474.y, float2(as_type<half2>(_1777._m0[_11365].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_11365].w)), _11483.x) * _9669)) + (float3(_11483.y, float2(as_type<half2>(_1777._m0[_11458].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_11458].z)), _11492.x) * _9680)) + (float3(_11492.y, float2(as_type<half2>(_1777._m0[_11462].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_11462].y)), _11501.x) * _9694)) + (float3(_11501.y, float2(as_type<half2>(_1777._m0[_11462].w))) * _9700);
                int3 _11617 = min((_9307 + int3(1)), _9733);
                int _11634 = _9563 + ((_11617.x + (_9739 * (_11617.y + (_9743 * _11617.z)))) * 4);
                float3 _11655 = (((((float3(_11617) + float3(0.5)) / _9259) * _9248) * 2.0) - _9248) - _9486;
                float _11665 = dot(_11655 * rsqrt(fast::max(dot(_11655, _11655), 1.0000000133514319600180897396058e-10)), _9586) + 1.0;
                int _11697 = _11634 + 3;
                float _11683 = ((_10595 * _9311.z) * ((0.25 * (_11665 * _11665)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11697])[1u])).y > 0.5);
                int _11727 = _11634 + 1;
                int _11731 = _11634 + 2;
                float2 _11743 = float2(as_type<half2>(_1777._m0[_11634].y));
                float2 _11752 = float2(as_type<half2>(_1777._m0[_11727].x));
                float2 _11761 = float2(as_type<half2>(_1777._m0[_11727].w));
                float2 _11770 = float2(as_type<half2>(_1777._m0[_11731].z));
                float3 _11858 = (((((((float3(float2(as_type<half2>(_1777._m0[_11634].x)), _11743.x) * 0.2820949852466583251953125) + (float3(_11743.y, float2(as_type<half2>(_1777._m0[_11634].z))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_11634].w)), _11752.x) * _9669)) + (float3(_11752.y, float2(as_type<half2>(_1777._m0[_11727].y))) * _9672)) + (float3(float2(as_type<half2>(_1777._m0[_11727].z)), _11761.x) * _9680)) + (float3(_11761.y, float2(as_type<half2>(_1777._m0[_11731].x))) * _9686)) + (float3(float2(as_type<half2>(_1777._m0[_11731].y)), _11770.x) * _9694)) + (float3(_11770.y, float2(as_type<half2>(_1777._m0[_11731].w))) * _9700);
                float4 _9417 = ((_9378 + float4((_11320 + (float3(float2(as_type<half2>(_1777._m0[_11159].x)), float2(as_type<half2>(_1777._m0[_11159].y)).x) * _9714)) * _11145, _11145)) + float4((_11589 + (float3(float2(as_type<half2>(_1777._m0[_11428].x)), float2(as_type<half2>(_1777._m0[_11428].y)).x) * _9714)) * _11414, _11414)) + float4((_11858 + (float3(float2(as_type<half2>(_1777._m0[_11697].x)), float2(as_type<half2>(_1777._m0[_11697].y)).x) * _9714)) * _11683, _11683);
                float _9421 = _9417.w;
                float3 _26543;
                if (_9421 > 9.9999997473787516355514526367188e-06)
                {
                    _26543 = mix(_26200, (fast::max(_9417.xyz, float3(0.0)) / float3(_9421)) * _9557.z, float3(_26499));
                }
                else
                {
                    _26543 = _26200;
                }
                _26542 = _26543;
            }
            _26210 = _4952 + ((_25442 * (_26200 - _26194)) * _25625);
        }
        else
        {
            _26210 = _4952;
        }
        float3 _26209;
        if (_351._m13.w > 0.5)
        {
            float2 _11896 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11924 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11896.y) * _351._m13.x) + _11896.x);
            uint _11926 = _11924 >> uint(2);
            uint _11928 = _11924 & 3u;
            uint _11932 = _4188._m0[_11926][_11928] & 65535u;
            uint _11934 = _4188._m0[_11926][_11928] >> uint(16);
            float3 _26211;
            _26211 = _26210;
            float3 _5069;
            spvUnsafeArray<float2, 3> _12498;
            spvUnsafeArray<float2, 3> _12499;
            spvUnsafeArray<float2, 3> _12861;
            spvUnsafeArray<float2, 3> _12862;
            for (uint _26207 = _11932; _26207 < (_11932 + _11934); _26211 = _5069, _26207++)
            {
                uint _11940 = _26207 / 3u;
                uint _11953 = (_4209._m0[_11940 >> uint(2)][_11940 & 3u] >> ((_26207 - (_11940 * 3u)) * 10u)) & 1023u;
                float3 _11970 = _4053._m0[_11953].xyz - in.m_4060;
                float _11973 = dot(_11970, _11970);
                float _11977 = _11973 * _4053._m0[_11953].w;
                float _11982 = fast::clamp(1.0 - (_11977 * _11977), 0.0, 1.0);
                float3 _11987 = _11970 * rsqrt(fast::max(_11973, 9.9999999392252902907785028219223e-09));
                float _12005 = fast::clamp((dot(-_11987, _4095._m0[_11953].xyz) * _4087._m0[_11953].w) + _4095._m0[_11953].w, 0.0, 1.0);
                float3 _12018 = _4087._m0[_11953].xyz * ((((_11982 * _11982) * _12005) * _12005) / fast::max(_11973, 9.9999997473787516355514526367188e-05));
                float3 _26456;
                if (_4791)
                {
                    float _26393;
                    do
                    {
                        uint _12056 = uint(_351._m21.z);
                        if (_11953 < _12056)
                        {
                            float _12078 = _351._m26[_11953].z * fast::max((_351._m15[_11953] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _12102 = _351._m15[_11953] * float4((in.m_4060 + (_4786 * (_12078 * _351._m25.x))) + (_11987 * (_12078 * _351._m25.y)), 1.0);
                            float _12104 = _12102.w;
                            if (_12104 <= 0.0)
                            {
                                _26393 = 1.0;
                                break;
                            }
                            float3 _12113 = _12102.xyz / float3(_12104);
                            float _12115 = _12113.x;
                            bool _12116 = _12115 < 0.0;
                            bool _12123;
                            if (!_12116)
                            {
                                _12123 = _12115 > 1.0;
                            }
                            else
                            {
                                _12123 = _12116;
                            }
                            bool _12130;
                            if (!_12123)
                            {
                                _12130 = _12113.y < 0.0;
                            }
                            else
                            {
                                _12130 = _12123;
                            }
                            bool _12137;
                            if (!_12130)
                            {
                                _12137 = _12113.y > 1.0;
                            }
                            else
                            {
                                _12137 = _12130;
                            }
                            bool _12144;
                            if (!_12137)
                            {
                                _12144 = _12113.z > 1.0;
                            }
                            else
                            {
                                _12144 = _12137;
                            }
                            if (_12144)
                            {
                                _26393 = 1.0;
                                break;
                            }
                            float _12150 = _12113.z;
                            float2 _12323 = _351._m26[_11953].xy + (_12113.xy * _351._m23.zw);
                            float2 _12336 = _351._m22.xy * 0.5;
                            float4 _12349 = float4(_351._m26[_11953].xy + _12336, (_351._m26[_11953].xy + _351._m23.zw) - _12336);
                            float _26391;
                            do
                            {
                                int _12366 = int(_351._m25.z);
                                if (_12366 > 0)
                                {
                                    float2 _12400 = _351._m22.xy * _351._m25.w;
                                    float _12402 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12410 = 1.0 / float(_12366);
                                    float _26389;
                                    float _26390;
                                    float2 _26392;
                                    _26392 = float2(cos(_12402), sin(_12402));
                                    _26390 = 0.0;
                                    _26389 = 0.0;
                                    for (int _26388 = 0; _26388 < _12366; )
                                    {
                                        float _12421 = (float(_26388) + 0.5) * _12410;
                                        float2 _12425 = _26392 * sqrt(_12421);
                                        float _12428 = 1.0 - (0.5 * _12421);
                                        _26392 = float2((_26392.x * (-0.7373688220977783203125)) - (_26392.y * 0.675490319728851318359375), (_26392.x * 0.675490319728851318359375) + (_26392.y * (-0.7373688220977783203125)));
                                        _26390 += _12428;
                                        _26389 += (_12428 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12323 + (_12425 * _12400), _12349.xy, _12349.zw), _12150).xy, _12150));
                                        _26388++;
                                        continue;
                                    }
                                    _26391 = _26389 / _26390;
                                    break;
                                }
                                float _26387;
                                do
                                {
                                    int _12514 = int(_351._m22.z);
                                    if (_12514 <= 0)
                                    {
                                        float2 _12524 = fast::clamp(_12323, _12349.xy, _12349.zw);
                                        _26387 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12524, _12150).xy, _12150);
                                        break;
                                    }
                                    float2 _12537 = (_12323 / _351._m22.xy) + float2(0.5);
                                    float2 _12538 = floor(_12537);
                                    float2 _12543 = _12537 - _12538;
                                    float2 _12546 = _12538 - float2(0.5);
                                    bool _12550 = _12514 == 1;
                                    if (_12550)
                                    {
                                        float2 _12553 = _12543 * 2.0;
                                        _12498[0] = float2(3.0) - _12553;
                                        _12498[1] = float2(1.0) + _12553;
                                        _12499[0] = ((float2(2.0) - _12543) / _12498[0]) - float2(1.0);
                                        _12499[1] = (_12543 / _12498[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12580 = _12543 * 3.0;
                                        _12498[0] = float2(4.0) - _12580;
                                        _12498[1] = float2(7.0);
                                        _12498[2] = float2(1.0) + _12580;
                                        _12499[0] = ((float2(3.0) - (_12543 * 2.0)) / _12498[0]) - float2(2.0);
                                        _12499[1] = (float2(3.0) + _12543) / _12498[1];
                                        _12499[2] = (_12543 / _12498[2]) + float2(2.0);
                                    }
                                    int _26664 = _12550 ? 2 : 3;
                                    int _26377;
                                    float _26380;
                                    _26380 = 0.0;
                                    _26377 = 0;
                                    float _26386;
                                    for (; _26377 < _26664; _26380 = _26386, _26377++)
                                    {
                                        _26386 = _26380;
                                        for (int _26383 = 0; _26383 < _26664; )
                                        {
                                            _26386 += ((_12498[_26383].x * _12498[_26377].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12546 + float2(_12499[_26383].x, _12499[_26377].y)), _12349.xy, _12349.zw), _12150).xy, _12150));
                                            _26383++;
                                            continue;
                                        }
                                    }
                                    _26387 = _26380 * (_12550 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26391 = _26387;
                                break;
                            } while(false);
                            _26393 = _26391;
                            break;
                        }
                        uint _12162 = _11953 - _12056;
                        if (_12162 >= uint(_351._m21.w))
                        {
                            _26393 = 1.0;
                            break;
                        }
                        float _12183 = _351._m27[_12162].w * length(in.m_4060 - _351._m27[_12162].xyz);
                        float3 _12201 = ((in.m_4060 + (_4786 * (_12183 * _351._m25.x))) + (_11987 * (_12183 * _351._m25.y))) - _351._m27[_12162].xyz;
                        float3 _12203 = abs(_12201);
                        float _12205 = _12203.x;
                        float _12207 = _12203.y;
                        bool _12208 = _12205 >= _12207;
                        bool _12216;
                        if (_12208)
                        {
                            _12216 = _12205 >= _12203.z;
                        }
                        else
                        {
                            _12216 = _12208;
                        }
                        float _26357;
                        int _26359;
                        if (_12216)
                        {
                            _26359 = (_12201.x > 0.0) ? 0 : 1;
                            _26357 = _12205;
                        }
                        else
                        {
                            float _12228 = _12203.z;
                            bool _12229 = _12207 >= _12228;
                            int _26360;
                            if (_12229)
                            {
                                _26360 = (_12201.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26360 = (_12201.z > 0.0) ? 4 : 5;
                            }
                            _26359 = _26360;
                            _26357 = _12229 ? _12207 : _12228;
                        }
                        if (_26357 <= 0.0)
                        {
                            _26393 = 1.0;
                            break;
                        }
                        float2 _12266 = float2(dot(_12201, _1272[_26359]), dot(_12201, _1281[_26359])) / float2(_26357 * _351._m24.z);
                        float _12273 = _351._m28[_12162].z + (_351._m28[_12162].w / _26357);
                        if (_12273 > 1.0)
                        {
                            _26393 = 1.0;
                            break;
                        }
                        float2 _12291 = _351._m28[_12162].xy + (float2(float(spvSMod(_26359, 3)), float(_26359 / 3)) * _351._m24.xy);
                        float2 _12686 = _12291 + (float2(0.5 + (0.5 * _12266.x), 0.5 - (0.5 * _12266.y)) * _351._m24.xy);
                        float2 _12699 = _351._m22.xy * 0.5;
                        float4 _12712 = float4(_12291 + _12699, (_12291 + _351._m24.xy) - _12699);
                        float _26375;
                        do
                        {
                            int _12729 = int(_351._m25.z);
                            if (_12729 > 0)
                            {
                                float2 _12763 = _351._m22.xy * _351._m25.w;
                                float _12765 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12773 = 1.0 / float(_12729);
                                float _26373;
                                float _26374;
                                float2 _26376;
                                _26376 = float2(cos(_12765), sin(_12765));
                                _26374 = 0.0;
                                _26373 = 0.0;
                                for (int _26372 = 0; _26372 < _12729; )
                                {
                                    float _12784 = (float(_26372) + 0.5) * _12773;
                                    float2 _12788 = _26376 * sqrt(_12784);
                                    float _12791 = 1.0 - (0.5 * _12784);
                                    _26376 = float2((_26376.x * (-0.7373688220977783203125)) - (_26376.y * 0.675490319728851318359375), (_26376.x * 0.675490319728851318359375) + (_26376.y * (-0.7373688220977783203125)));
                                    _26374 += _12791;
                                    _26373 += (_12791 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12686 + (_12788 * _12763), _12712.xy, _12712.zw), _12273).xy, _12273));
                                    _26372++;
                                    continue;
                                }
                                _26375 = _26373 / _26374;
                                break;
                            }
                            float _26371;
                            do
                            {
                                int _12877 = int(_351._m22.z);
                                if (_12877 <= 0)
                                {
                                    _26371 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12686, _12712.xy, _12712.zw), _12273).xy, _12273);
                                    break;
                                }
                                float2 _12900 = (_12686 / _351._m22.xy) + float2(0.5);
                                float2 _12901 = floor(_12900);
                                float2 _12906 = _12900 - _12901;
                                float2 _12909 = _12901 - float2(0.5);
                                bool _12913 = _12877 == 1;
                                if (_12913)
                                {
                                    float2 _12916 = _12906 * 2.0;
                                    _12861[0] = float2(3.0) - _12916;
                                    _12861[1] = float2(1.0) + _12916;
                                    _12862[0] = ((float2(2.0) - _12906) / _12861[0]) - float2(1.0);
                                    _12862[1] = (_12906 / _12861[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12943 = _12906 * 3.0;
                                    _12861[0] = float2(4.0) - _12943;
                                    _12861[1] = float2(7.0);
                                    _12861[2] = float2(1.0) + _12943;
                                    _12862[0] = ((float2(3.0) - (_12906 * 2.0)) / _12861[0]) - float2(2.0);
                                    _12862[1] = (float2(3.0) + _12906) / _12861[1];
                                    _12862[2] = (_12906 / _12861[2]) + float2(2.0);
                                }
                                int _26667 = _12913 ? 2 : 3;
                                int _26361;
                                float _26364;
                                _26364 = 0.0;
                                _26361 = 0;
                                float _26370;
                                for (; _26361 < _26667; _26364 = _26370, _26361++)
                                {
                                    _26370 = _26364;
                                    for (int _26367 = 0; _26367 < _26667; )
                                    {
                                        _26370 += ((_12861[_26367].x * _12861[_26361].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12909 + float2(_12862[_26367].x, _12862[_26361].y)), _12712.xy, _12712.zw), _12273).xy, _12273));
                                        _26367++;
                                        continue;
                                    }
                                }
                                _26371 = _26364 * (_12913 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26375 = _26371;
                            break;
                        } while(false);
                        _26393 = _26375;
                        break;
                    } while(false);
                    _26456 = _12018 * _26393;
                }
                else
                {
                    _26456 = _12018;
                }
                float _5040 = dot(_25461, _11987);
                _5069 = _26211 + (((_25442 * fast::max(_5040, 0.0)) * _26456) + (_26456 * ((powr(fast::max(dot(_25461, fast::normalize(_11987 + _4775)), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _5040))));
            }
            _26209 = _26211;
        }
        else
        {
            _26209 = _26210;
        }
        _26208 = _26209;
    }
    else
    {
        float4 _25286;
        if (_4444)
        {
            float4 _25270;
            if (_24422.x > 0.0)
            {
                _25270 = _4867.sample(_3028, _24441, gradient2d(_24460.xy, _24460.zw)) * _24422.x;
            }
            else
            {
                _25270 = float4(0.0);
            }
            float4 _25284;
            if (_24422.y > 0.0)
            {
                _25284 = _25270 + (_4867.sample(_3028, _24485, gradient2d(_24505.xy, _24505.zw)) * _24422.y);
            }
            else
            {
                _25284 = _25270;
            }
            float4 _25285;
            if (_24422.z > 0.0)
            {
                _25285 = _25284 + (_4867.sample(_3028, _24532, gradient2d(_24554.xy, _24554.zw)) * _24422.z);
            }
            else
            {
                _25285 = _25284;
            }
            _25286 = _25285;
        }
        else
        {
            _25286 = _4867.sample(_3028, _4440);
        }
        float _5096 = fast::clamp((_3371._m4.x * _25286.z) * in.m_5092.y, 0.0, 1.0);
        float _5107 = fast::clamp((_3371._m4.y * _25286.y) * in.m_5092.x, 0.04500000178813934326171875, 1.0);
        float _25433;
        float _25451;
        if (_25303 > 0.0)
        {
            _25451 = mix(_5096, _25376.y, _25303);
            _25433 = mix(_5107, fast::max(_25376.x, 0.04500000178813934326171875), _25303);
        }
        else
        {
            _25451 = _5096;
            _25433 = _5107;
        }
        float _5126 = _25433 * _25433;
        float3 _5131 = _25442 * (1.0 - _25451);
        float3 _5137 = mix(float3(0.039999999105930328369140625), _25442, float3(_25451));
        bool _5141 = _24574 > 0.0;
        float3 _25506;
        if (_5141)
        {
            float3 _5146 = dfdx(in.m_4060);
            float3 _5148 = dfdy(in.m_4060);
            float3 _5149 = cross(_5146, _5148);
            float3 _25507;
            if (dot(_5149, _5149) > 9.9999996826552253889678874634872e-21)
            {
                _25507 = fast::normalize((fast::normalize(_5149) * ((dot(_5149, _4775) < 0.0) ? (-1.0) : 1.0)) + (_25461 - _4540));
            }
            else
            {
                _25507 = _25461;
            }
            _25506 = _25507;
        }
        else
        {
            _25506 = _25461;
        }
        float _5175 = fast::max(dot(_25506, _4775), 9.9999997473787516355514526367188e-05);
        float _5184 = dot(_25506, _4768);
        float _5185 = fast::clamp(_5184, 0.0, 1.0);
        float _5190 = fast::clamp(dot(_25506, _4780), 0.0, 1.0);
        float _5195 = fast::clamp(dot(_4775, _4780), 0.0, 1.0);
        float _25510;
        float _25511;
        if (_5141)
        {
            _25511 = fast::max(_5175, 0.5);
            _25510 = fast::max(_5195, 0.5);
        }
        else
        {
            _25511 = _5175;
            _25510 = _5195;
        }
        float3 _13106 = float3(1.0) - _5137;
        float3 _13109 = _5137 + (_13106 * powr(1.0 - _25510, 5.0));
        float _13116 = _5126 * _5126;
        float _13121 = _13116 - 1.0;
        float _13123 = ((_5190 * _5190) * _13121) + 1.0;
        float _13143 = 1.0 - _13116;
        float _13147 = sqrt(((_25511 * _25511) * _13143) + _13116);
        float3 _5241 = (((((float3(1.0) - _13109) * _5131) * fast::clamp(dot(_25461, _4768), 0.0, 1.0)) + (((_13109 * ((_13116 / ((3.1415927410125732421875 * _13123) * _13123)) * (0.5 / fast::max((_5185 * _13147) + (_25511 * sqrt(((_5185 * _5185) * _13143) + _13116)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5185)) * _4830) * _25522;
        float3 _25639;
        if (_5141)
        {
            _25639 = _5241 + (((((_5131 * _4830) * _25522) * _24574) * fast::clamp(-_5184, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4775, _4768), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25639 = _5241;
        }
        bool _5276 = _351._m29.x > 0.5;
        float3 _25561;
        float2 _25585;
        float3 _25597;
        if (_5276)
        {
            float4 _13180 = _3127.sample(_3129, (((float2(_25511, _25433) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13239 = (_351._m29.z * _25461.x) - (_351._m29.w * _25461.z);
            float _13252 = (_351._m29.w * _25461.x) + (_351._m29.z * _25461.z);
            float _13270 = 1.09254801273345947265625 * _13239;
            spvUnsafeArray<float, 9> _22659 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25461.y, 0.48860299587249755859375 * _13252, 0.48860299587249755859375 * _13239, _13270 * _25461.y, (1.09254801273345947265625 * _25461.y) * _13252, 0.3153919875621795654296875 * (((3.0 * _13252) * _13252) - 1.0), _13270 * _13252, 0.546274006366729736328125 * ((_13239 * _13239) - (_25461.y * _25461.y)) });
            spvUnsafeArray<float, 9> _13184 = _22659;
            float3 _25543;
            _25543 = float3(0.0);
            for (int _25542 = 0; _25542 < 9; )
            {
                _25543 += (_3026.read(uint2((int2(496, 256) + int2(_25542, 0))), 0).xyz * _13184[_25542]);
                _25542++;
                continue;
            }
            float3 _5293 = reflect(-_4775, _25506);
            float _13365 = _5293.x;
            float _13370 = _5293.z;
            float2 _13402 = float2((precise::atan2((_351._m29.z * _13365) - (_351._m29.w * _13370), -((_351._m29.w * _13365) + (_351._m29.z * _13370))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5293.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13334 = _25433 * 5.0;
            int _13337 = min(int(_13334), 4);
            float2 _13423 = (_13402 * float2(_3083[_13337].zw)) - float2(0.5);
            float2 _13425 = floor(_13423);
            float2 _13428 = _13423 - _13425;
            int _13431 = int(_13425.x);
            int _13434 = int(_13425.y);
            int _25546;
            if (_13431 < 0)
            {
                _25546 = _13431 + _3083[_13337].z;
            }
            else
            {
                _25546 = _13431;
            }
            int _25547;
            if (_25546 >= _3083[_13337].z)
            {
                _25547 = _25546 - _3083[_13337].z;
            }
            else
            {
                _25547 = _25546;
            }
            int _13454 = _25547 + 1;
            int _26668 = (_13454 == _3083[_13337].z) ? 0 : _13454;
            int _13469 = min((_13434 + 1), (_3083[_13337].w - 1));
            int _13471 = max(_13434, 0);
            float3 _13524 = float3(_13428.x);
            int _13344 = _13337 + 1;
            float2 _13556 = (_13402 * float2(_3083[_13344].zw)) - float2(0.5);
            float2 _13558 = floor(_13556);
            float2 _13561 = _13556 - _13558;
            int _13564 = int(_13558.x);
            int _13567 = int(_13558.y);
            int _25553;
            if (_13564 < 0)
            {
                _25553 = _13564 + _3083[_13344].z;
            }
            else
            {
                _25553 = _13564;
            }
            int _25554;
            if (_25553 >= _3083[_13344].z)
            {
                _25554 = _25553 - _3083[_13344].z;
            }
            else
            {
                _25554 = _25553;
            }
            int _13587 = _25554 + 1;
            int _26669 = (_13587 == _3083[_13344].z) ? 0 : _13587;
            int _13602 = min((_13567 + 1), (_3083[_13344].w - 1));
            int _13604 = max(_13567, 0);
            float3 _13657 = float3(_13561.x);
            float3 _13359 = mix(mix(mix(_3026.read(uint2((_3083[_13337].xy + int2(_25547, _13471))), 0).xyz, _3026.read(uint2((_3083[_13337].xy + int2(_26668, _13471))), 0).xyz, _13524), mix(_3026.read(uint2((_3083[_13337].xy + int2(_25547, _13469))), 0).xyz, _3026.read(uint2((_3083[_13337].xy + int2(_26668, _13469))), 0).xyz, _13524), float3(_13428.y)), mix(mix(_3026.read(uint2((_3083[_13344].xy + int2(_25554, _13604))), 0).xyz, _3026.read(uint2((_3083[_13344].xy + int2(_26669, _13604))), 0).xyz, _13657), mix(_3026.read(uint2((_3083[_13344].xy + int2(_25554, _13602))), 0).xyz, _3026.read(uint2((_3083[_13344].xy + int2(_26669, _13602))), 0).xyz, _13657), float3(_13561.y)), float3(_13334 - float(_13337))) * _351._m29.y;
            _25597 = fast::max(_25543, float3(0.0)) * _351._m29.y;
            _25585 = _13180.xy;
            _25561 = _13359;
        }
        else
        {
            float4 _13675 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25433) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13677 = _13675.x;
            float3 _13712 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25461.y * 0.5) + 0.5)) * _351._m8.w;
            _25597 = _13712;
            _25585 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13677 * _13677, exp2((-9.27999973297119140625) * _25511)) * _13677) + _13675.y)) + _13675.zw;
            _25561 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4775, _25506).y * 0.5) + 0.5)) * _351._m8.w, _13712, float3(_25433));
        }
        bool _5325;
        if (_4834)
        {
            _5325 = _351._m33.z > 0.5;
        }
        else
        {
            _5325 = _4834;
        }
        float3 _25606;
        if (_5325)
        {
            float3 _25582;
            do
            {
                float _13791 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4786, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25433));
                if (_13791 <= 0.0)
                {
                    _25582 = _25561;
                    break;
                }
                float4 _13816 = _351._m30 * float4(in.m_4060 + ((_25461 - (_351._m31.xyz * dot(_25461, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13829 = ((float2(_13816.x, -_13816.y) / float2(_13816.w)) * 0.5) + float2(0.5);
                float _13833 = _351._m32.z * _25433;
                float3 _25580;
                float _25581;
                _25581 = 0.0;
                _25580 = float3(0.0);
                for (int _25579 = 0; _25579 < 12; )
                {
                    float _13840 = float(_25579);
                    float _13848 = _13840 * 2.3999631404876708984375;
                    float2 _13860 = _13829 + (float2(cos(_13848) * _351._m33.y, sin(_13848)) * (sqrt((_13840 + 0.5) * 0.083333335816860198974609375) * _13833));
                    float2 _13865 = fast::min(_13860, float2(1.0) - _13860);
                    float _13871 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13865.x, _13865.y));
                    float4 _13879 = _4373.sample(_3028, fast::clamp(_13860, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13881 = _13879.xyz;
                    _25581 += (_13879.w * _13871);
                    _25580 += ((_13881 / (float3(1.0) - fast::min(_13881, float3(0.99500000476837158203125)))) * _13871);
                    _25579++;
                    continue;
                }
                _25582 = mix(_25561, (_25580 * float3(0.083333335816860198974609375)) + (_25561 * (1.0 - (_25581 * 0.083333335816860198974609375))), float3(_13791));
                break;
            } while(false);
            _25606 = _25582;
        }
        else
        {
            _25606 = _25561;
        }
        float3 _5345 = (_5137 * _25585.x) + float3(_25585.y);
        float3 _5350 = (float3(1.0) - _5345) * _5131;
        float3 _5361 = _25639 + (((_5350 * _25597) + (_5345 * _25606)) * _25625);
        float3 _26134;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25647;
            if (_351._m34.y > 0.5)
            {
                int _14037 = int(_351._m34.y);
                int _14040 = int(_351._m34.x);
                float3 _25646;
                _25646 = _25597;
                float3 _26512;
                for (int _25645 = 0; _25645 < _14037; _25646 = _26512, _25645++)
                {
                    int _14052 = 8 * (_14040 + _25645);
                    float4 _14261 = as_type<float4>(_1777._m0[_14052 + 3]);
                    float4 _14305 = as_type<float4>(_1777._m0[_14052]);
                    float4 _14311 = as_type<float4>(_1777._m0[_14052 + 1]);
                    float4 _14317 = as_type<float4>(_1777._m0[_14052 + 2]);
                    float3 _14279 = _14305.xyz;
                    float _14283 = _14305.w;
                    float3 _14286 = _14311.xyz;
                    float _14290 = _14311.w;
                    float3 _14293 = _14317.xyz;
                    float _14297 = _14317.w;
                    float3 _14299 = float3(dot(_14279, in.m_4060) + _14283, dot(_14286, in.m_4060) + _14290, dot(_14293, in.m_4060) + _14297);
                    float3 _14061 = _14261.xyz;
                    float _14063 = _14261.w;
                    float _26176;
                    do
                    {
                        float3 _14329 = _14061 - abs(_14299);
                        float _14337 = fast::min(_14329.x, fast::min(_14329.y, _14329.z));
                        if (_14337 <= 0.0)
                        {
                            _26176 = 0.0;
                            break;
                        }
                        if (_14063 <= 0.0)
                        {
                            _26176 = 1.0;
                            break;
                        }
                        float _14349 = fast::min(_14337 / _14063, 1.0);
                        _26176 = (_14349 * _14349) * (3.0 - (2.0 * _14349));
                        break;
                    } while(false);
                    if (_26176 <= 0.0)
                    {
                        _26512 = _25646;
                        continue;
                    }
                    float3 _14072 = as_type<float4>(_1777._m0[_14052 + 4]).xyz;
                    float4 _14370 = as_type<float4>(_1777._m0[_14052 + 5]);
                    int _14376 = int(((device uint*)&_1777._m0[_14052 + 6])[0u]);
                    float _14386 = dot(_14279, _25461);
                    float _14392 = dot(_14286, _25461);
                    float _14398 = dot(_14293, _25461);
                    float3 _14399 = float3(_14386, _14392, _14398);
                    float3 _14092 = (in.m_4060 + (_25461 * _14370.x)) + (_4775 * _14370.y);
                    float3 _14111 = fast::clamp((((float3(dot(_14279, _14092) + _14283, dot(_14286, _14092) + _14290, dot(_14293, _14092) + _14297) + _14061) / fast::max(_14061 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14072) - float3(0.5), float3(0.0), _14072 - float3(1.0));
                    int3 _14113 = int3(_14072);
                    int3 _14120 = min(int3(_14111), max((_14113 - int3(2)), int3(0)));
                    float3 _14124 = _14111 - float3(_14120);
                    float _14479 = 0.48860299587249755859375 * _14392;
                    float _14482 = 0.48860299587249755859375 * _14398;
                    float _14485 = 0.48860299587249755859375 * _14386;
                    float _14490 = 1.09254801273345947265625 * _14386;
                    float _14493 = _14490 * _14392;
                    float _14499 = (1.09254801273345947265625 * _14392) * _14398;
                    float _14507 = 0.3153919875621795654296875 * (((3.0 * _14398) * _14398) - 1.0);
                    float _14513 = _14490 * _14398;
                    float _14527 = 0.546274006366729736328125 * ((_14386 * _14386) - (_14392 * _14392));
                    int3 _14546 = _14113 - int3(1);
                    int3 _14547 = min(_14120, _14546);
                    int _14552 = _14113.x;
                    int _14556 = _14113.y;
                    int _14564 = _14376 + ((_14547.x + (_14552 * (_14547.y + (_14556 * _14547.z)))) * 4);
                    float3 _14567 = float3(1.0) - _14124;
                    float3 _14585 = (((((float3(_14547) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _14595 = dot(_14585 * rsqrt(fast::max(dot(_14585, _14585), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    float _14598 = _14567.x;
                    float _14600 = _14567.y;
                    float _14601 = _14598 * _14600;
                    float _14603 = _14567.z;
                    int _14627 = _14564 + 3;
                    float _14613 = ((_14601 * _14603) * ((0.25 * (_14595 * _14595)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14627])[1u])).y > 0.5);
                    int _14657 = _14564 + 1;
                    int _14661 = _14564 + 2;
                    float2 _14673 = float2(as_type<half2>(_1777._m0[_14564].y));
                    float2 _14682 = float2(as_type<half2>(_1777._m0[_14657].x));
                    float2 _14691 = float2(as_type<half2>(_1777._m0[_14657].w));
                    float2 _14700 = float2(as_type<half2>(_1777._m0[_14661].z));
                    float3 _14788 = (((((((float3(float2(as_type<half2>(_1777._m0[_14564].x)), _14673.x) * 0.2820949852466583251953125) + (float3(_14673.y, float2(as_type<half2>(_1777._m0[_14564].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_14564].w)), _14682.x) * _14482)) + (float3(_14682.y, float2(as_type<half2>(_1777._m0[_14657].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_14657].z)), _14691.x) * _14493)) + (float3(_14691.y, float2(as_type<half2>(_1777._m0[_14661].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_14661].y)), _14700.x) * _14507)) + (float3(_14700.y, float2(as_type<half2>(_1777._m0[_14661].w))) * _14513);
                    int3 _14816 = min((_14120 + int3(1, 0, 0)), _14546);
                    int _14833 = _14376 + ((_14816.x + (_14552 * (_14816.y + (_14556 * _14816.z)))) * 4);
                    float3 _14854 = (((((float3(_14816) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _14864 = dot(_14854 * rsqrt(fast::max(dot(_14854, _14854), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    float _14870 = _14124.x * _14600;
                    int _14896 = _14833 + 3;
                    float _14882 = ((_14870 * _14603) * ((0.25 * (_14864 * _14864)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14896])[1u])).y > 0.5);
                    int _14926 = _14833 + 1;
                    int _14930 = _14833 + 2;
                    float2 _14942 = float2(as_type<half2>(_1777._m0[_14833].y));
                    float2 _14951 = float2(as_type<half2>(_1777._m0[_14926].x));
                    float2 _14960 = float2(as_type<half2>(_1777._m0[_14926].w));
                    float2 _14969 = float2(as_type<half2>(_1777._m0[_14930].z));
                    float3 _15057 = (((((((float3(float2(as_type<half2>(_1777._m0[_14833].x)), _14942.x) * 0.2820949852466583251953125) + (float3(_14942.y, float2(as_type<half2>(_1777._m0[_14833].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_14833].w)), _14951.x) * _14482)) + (float3(_14951.y, float2(as_type<half2>(_1777._m0[_14926].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_14926].z)), _14960.x) * _14493)) + (float3(_14960.y, float2(as_type<half2>(_1777._m0[_14930].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_14930].y)), _14969.x) * _14507)) + (float3(_14969.y, float2(as_type<half2>(_1777._m0[_14930].w))) * _14513);
                    int3 _15085 = min((_14120 + int3(0, 1, 0)), _14546);
                    int _15102 = _14376 + ((_15085.x + (_14552 * (_15085.y + (_14556 * _15085.z)))) * 4);
                    float3 _15123 = (((((float3(_15085) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _15133 = dot(_15123 * rsqrt(fast::max(dot(_15123, _15123), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    float _15139 = _14598 * _14124.y;
                    int _15165 = _15102 + 3;
                    float _15151 = ((_15139 * _14603) * ((0.25 * (_15133 * _15133)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15165])[1u])).y > 0.5);
                    int _15195 = _15102 + 1;
                    int _15199 = _15102 + 2;
                    float2 _15211 = float2(as_type<half2>(_1777._m0[_15102].y));
                    float2 _15220 = float2(as_type<half2>(_1777._m0[_15195].x));
                    float2 _15229 = float2(as_type<half2>(_1777._m0[_15195].w));
                    float2 _15238 = float2(as_type<half2>(_1777._m0[_15199].z));
                    float3 _15326 = (((((((float3(float2(as_type<half2>(_1777._m0[_15102].x)), _15211.x) * 0.2820949852466583251953125) + (float3(_15211.y, float2(as_type<half2>(_1777._m0[_15102].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15102].w)), _15220.x) * _14482)) + (float3(_15220.y, float2(as_type<half2>(_1777._m0[_15195].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_15195].z)), _15229.x) * _14493)) + (float3(_15229.y, float2(as_type<half2>(_1777._m0[_15199].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_15199].y)), _15238.x) * _14507)) + (float3(_15238.y, float2(as_type<half2>(_1777._m0[_15199].w))) * _14513);
                    int3 _15354 = min((_14120 + int3(1, 1, 0)), _14546);
                    int _15371 = _14376 + ((_15354.x + (_14552 * (_15354.y + (_14556 * _15354.z)))) * 4);
                    float3 _15392 = (((((float3(_15354) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _15402 = dot(_15392 * rsqrt(fast::max(dot(_15392, _15392), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    float _15408 = _14124.x * _14124.y;
                    int _15434 = _15371 + 3;
                    float _15420 = ((_15408 * _14603) * ((0.25 * (_15402 * _15402)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15434])[1u])).y > 0.5);
                    int _15464 = _15371 + 1;
                    int _15468 = _15371 + 2;
                    float2 _15480 = float2(as_type<half2>(_1777._m0[_15371].y));
                    float2 _15489 = float2(as_type<half2>(_1777._m0[_15464].x));
                    float2 _15498 = float2(as_type<half2>(_1777._m0[_15464].w));
                    float2 _15507 = float2(as_type<half2>(_1777._m0[_15468].z));
                    float3 _15595 = (((((((float3(float2(as_type<half2>(_1777._m0[_15371].x)), _15480.x) * 0.2820949852466583251953125) + (float3(_15480.y, float2(as_type<half2>(_1777._m0[_15371].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15371].w)), _15489.x) * _14482)) + (float3(_15489.y, float2(as_type<half2>(_1777._m0[_15464].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_15464].z)), _15498.x) * _14493)) + (float3(_15498.y, float2(as_type<half2>(_1777._m0[_15468].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_15468].y)), _15507.x) * _14507)) + (float3(_15507.y, float2(as_type<half2>(_1777._m0[_15468].w))) * _14513);
                    int3 _15623 = min((_14120 + int3(0, 0, 1)), _14546);
                    int _15640 = _14376 + ((_15623.x + (_14552 * (_15623.y + (_14556 * _15623.z)))) * 4);
                    float3 _15661 = (((((float3(_15623) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _15671 = dot(_15661 * rsqrt(fast::max(dot(_15661, _15661), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    int _15703 = _15640 + 3;
                    float _15689 = ((_14601 * _14124.z) * ((0.25 * (_15671 * _15671)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15703])[1u])).y > 0.5);
                    int _15733 = _15640 + 1;
                    int _15737 = _15640 + 2;
                    float2 _15749 = float2(as_type<half2>(_1777._m0[_15640].y));
                    float2 _15758 = float2(as_type<half2>(_1777._m0[_15733].x));
                    float2 _15767 = float2(as_type<half2>(_1777._m0[_15733].w));
                    float2 _15776 = float2(as_type<half2>(_1777._m0[_15737].z));
                    float3 _15864 = (((((((float3(float2(as_type<half2>(_1777._m0[_15640].x)), _15749.x) * 0.2820949852466583251953125) + (float3(_15749.y, float2(as_type<half2>(_1777._m0[_15640].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15640].w)), _15758.x) * _14482)) + (float3(_15758.y, float2(as_type<half2>(_1777._m0[_15733].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_15733].z)), _15767.x) * _14493)) + (float3(_15767.y, float2(as_type<half2>(_1777._m0[_15737].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_15737].y)), _15776.x) * _14507)) + (float3(_15776.y, float2(as_type<half2>(_1777._m0[_15737].w))) * _14513);
                    float4 _14191 = (((float4((_14788 + (float3(float2(as_type<half2>(_1777._m0[_14627].x)), float2(as_type<half2>(_1777._m0[_14627].y)).x) * _14527)) * _14613, _14613) + float4((_15057 + (float3(float2(as_type<half2>(_1777._m0[_14896].x)), float2(as_type<half2>(_1777._m0[_14896].y)).x) * _14527)) * _14882, _14882)) + float4((_15326 + (float3(float2(as_type<half2>(_1777._m0[_15165].x)), float2(as_type<half2>(_1777._m0[_15165].y)).x) * _14527)) * _15151, _15151)) + float4((_15595 + (float3(float2(as_type<half2>(_1777._m0[_15434].x)), float2(as_type<half2>(_1777._m0[_15434].y)).x) * _14527)) * _15420, _15420)) + float4((_15864 + (float3(float2(as_type<half2>(_1777._m0[_15703].x)), float2(as_type<half2>(_1777._m0[_15703].y)).x) * _14527)) * _15689, _15689);
                    int3 _15892 = min((_14120 + int3(1, 0, 1)), _14546);
                    int _15909 = _14376 + ((_15892.x + (_14552 * (_15892.y + (_14556 * _15892.z)))) * 4);
                    float3 _15930 = (((((float3(_15892) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _15940 = dot(_15930 * rsqrt(fast::max(dot(_15930, _15930), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    int _15972 = _15909 + 3;
                    float _15958 = ((_14870 * _14124.z) * ((0.25 * (_15940 * _15940)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15972])[1u])).y > 0.5);
                    int _16002 = _15909 + 1;
                    int _16006 = _15909 + 2;
                    float2 _16018 = float2(as_type<half2>(_1777._m0[_15909].y));
                    float2 _16027 = float2(as_type<half2>(_1777._m0[_16002].x));
                    float2 _16036 = float2(as_type<half2>(_1777._m0[_16002].w));
                    float2 _16045 = float2(as_type<half2>(_1777._m0[_16006].z));
                    float3 _16133 = (((((((float3(float2(as_type<half2>(_1777._m0[_15909].x)), _16018.x) * 0.2820949852466583251953125) + (float3(_16018.y, float2(as_type<half2>(_1777._m0[_15909].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15909].w)), _16027.x) * _14482)) + (float3(_16027.y, float2(as_type<half2>(_1777._m0[_16002].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_16002].z)), _16036.x) * _14493)) + (float3(_16036.y, float2(as_type<half2>(_1777._m0[_16006].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_16006].y)), _16045.x) * _14507)) + (float3(_16045.y, float2(as_type<half2>(_1777._m0[_16006].w))) * _14513);
                    int3 _16161 = min((_14120 + int3(0, 1, 1)), _14546);
                    int _16178 = _14376 + ((_16161.x + (_14552 * (_16161.y + (_14556 * _16161.z)))) * 4);
                    float3 _16199 = (((((float3(_16161) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _16209 = dot(_16199 * rsqrt(fast::max(dot(_16199, _16199), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    int _16241 = _16178 + 3;
                    float _16227 = ((_15139 * _14124.z) * ((0.25 * (_16209 * _16209)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16241])[1u])).y > 0.5);
                    int _16271 = _16178 + 1;
                    int _16275 = _16178 + 2;
                    float2 _16287 = float2(as_type<half2>(_1777._m0[_16178].y));
                    float2 _16296 = float2(as_type<half2>(_1777._m0[_16271].x));
                    float2 _16305 = float2(as_type<half2>(_1777._m0[_16271].w));
                    float2 _16314 = float2(as_type<half2>(_1777._m0[_16275].z));
                    float3 _16402 = (((((((float3(float2(as_type<half2>(_1777._m0[_16178].x)), _16287.x) * 0.2820949852466583251953125) + (float3(_16287.y, float2(as_type<half2>(_1777._m0[_16178].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_16178].w)), _16296.x) * _14482)) + (float3(_16296.y, float2(as_type<half2>(_1777._m0[_16271].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_16271].z)), _16305.x) * _14493)) + (float3(_16305.y, float2(as_type<half2>(_1777._m0[_16275].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_16275].y)), _16314.x) * _14507)) + (float3(_16314.y, float2(as_type<half2>(_1777._m0[_16275].w))) * _14513);
                    int3 _16430 = min((_14120 + int3(1)), _14546);
                    int _16447 = _14376 + ((_16430.x + (_14552 * (_16430.y + (_14556 * _16430.z)))) * 4);
                    float3 _16468 = (((((float3(_16430) + float3(0.5)) / _14072) * _14061) * 2.0) - _14061) - _14299;
                    float _16478 = dot(_16468 * rsqrt(fast::max(dot(_16468, _16468), 1.0000000133514319600180897396058e-10)), _14399) + 1.0;
                    int _16510 = _16447 + 3;
                    float _16496 = ((_15408 * _14124.z) * ((0.25 * (_16478 * _16478)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16510])[1u])).y > 0.5);
                    int _16540 = _16447 + 1;
                    int _16544 = _16447 + 2;
                    float2 _16556 = float2(as_type<half2>(_1777._m0[_16447].y));
                    float2 _16565 = float2(as_type<half2>(_1777._m0[_16540].x));
                    float2 _16574 = float2(as_type<half2>(_1777._m0[_16540].w));
                    float2 _16583 = float2(as_type<half2>(_1777._m0[_16544].z));
                    float3 _16671 = (((((((float3(float2(as_type<half2>(_1777._m0[_16447].x)), _16556.x) * 0.2820949852466583251953125) + (float3(_16556.y, float2(as_type<half2>(_1777._m0[_16447].z))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_16447].w)), _16565.x) * _14482)) + (float3(_16565.y, float2(as_type<half2>(_1777._m0[_16540].y))) * _14485)) + (float3(float2(as_type<half2>(_1777._m0[_16540].z)), _16574.x) * _14493)) + (float3(_16574.y, float2(as_type<half2>(_1777._m0[_16544].x))) * _14499)) + (float3(float2(as_type<half2>(_1777._m0[_16544].y)), _16583.x) * _14507)) + (float3(_16583.y, float2(as_type<half2>(_1777._m0[_16544].w))) * _14513);
                    float4 _14230 = ((_14191 + float4((_16133 + (float3(float2(as_type<half2>(_1777._m0[_15972].x)), float2(as_type<half2>(_1777._m0[_15972].y)).x) * _14527)) * _15958, _15958)) + float4((_16402 + (float3(float2(as_type<half2>(_1777._m0[_16241].x)), float2(as_type<half2>(_1777._m0[_16241].y)).x) * _14527)) * _16227, _16227)) + float4((_16671 + (float3(float2(as_type<half2>(_1777._m0[_16510].x)), float2(as_type<half2>(_1777._m0[_16510].y)).x) * _14527)) * _16496, _16496);
                    float _14234 = _14230.w;
                    float3 _26513;
                    if (_14234 > 9.9999997473787516355514526367188e-06)
                    {
                        _26513 = mix(_25646, (fast::max(_14230.xyz, float3(0.0)) / float3(_14234)) * _14370.z, float3(_26176));
                    }
                    else
                    {
                        _26513 = _25646;
                    }
                    _26512 = _26513;
                }
                _25647 = _25646;
            }
            else
            {
                _25647 = _25597;
            }
            float3 _25875;
            if (_351._m34.x > 0.5)
            {
                float3 _25684;
                if (_5276)
                {
                    float3 _5406 = reflect(-_4775, _25506);
                    float _16736 = _5406.x;
                    float _16741 = _5406.z;
                    float2 _16773 = float2((precise::atan2((_351._m29.z * _16736) - (_351._m29.w * _16741), -((_351._m29.w * _16736) + (_351._m29.z * _16741))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5406.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16705 = _25433 * 5.0;
                    int _16708 = min(int(_16705), 4);
                    float2 _16794 = (_16773 * float2(_3083[_16708].zw)) - float2(0.5);
                    float2 _16796 = floor(_16794);
                    float2 _16799 = _16794 - _16796;
                    int _16802 = int(_16796.x);
                    int _16805 = int(_16796.y);
                    int _25670;
                    if (_16802 < 0)
                    {
                        _25670 = _16802 + _3083[_16708].z;
                    }
                    else
                    {
                        _25670 = _16802;
                    }
                    int _25671;
                    if (_25670 >= _3083[_16708].z)
                    {
                        _25671 = _25670 - _3083[_16708].z;
                    }
                    else
                    {
                        _25671 = _25670;
                    }
                    int _16825 = _25671 + 1;
                    int _26670 = (_16825 == _3083[_16708].z) ? 0 : _16825;
                    int _16840 = min((_16805 + 1), (_3083[_16708].w - 1));
                    int _16842 = max(_16805, 0);
                    float3 _16895 = float3(_16799.x);
                    int _16715 = _16708 + 1;
                    float2 _16927 = (_16773 * float2(_3083[_16715].zw)) - float2(0.5);
                    float2 _16929 = floor(_16927);
                    float2 _16932 = _16927 - _16929;
                    int _16935 = int(_16929.x);
                    int _16938 = int(_16929.y);
                    int _25677;
                    if (_16935 < 0)
                    {
                        _25677 = _16935 + _3083[_16715].z;
                    }
                    else
                    {
                        _25677 = _16935;
                    }
                    int _25678;
                    if (_25677 >= _3083[_16715].z)
                    {
                        _25678 = _25677 - _3083[_16715].z;
                    }
                    else
                    {
                        _25678 = _25677;
                    }
                    int _16958 = _25678 + 1;
                    int _26671 = (_16958 == _3083[_16715].z) ? 0 : _16958;
                    int _16973 = min((_16938 + 1), (_3083[_16715].w - 1));
                    int _16975 = max(_16938, 0);
                    float3 _17028 = float3(_16932.x);
                    float3 _16730 = mix(mix(mix(_3026.read(uint2((_3083[_16708].xy + int2(_25671, _16842))), 0).xyz, _3026.read(uint2((_3083[_16708].xy + int2(_26670, _16842))), 0).xyz, _16895), mix(_3026.read(uint2((_3083[_16708].xy + int2(_25671, _16840))), 0).xyz, _3026.read(uint2((_3083[_16708].xy + int2(_26670, _16840))), 0).xyz, _16895), float3(_16799.y)), mix(mix(_3026.read(uint2((_3083[_16715].xy + int2(_25678, _16975))), 0).xyz, _3026.read(uint2((_3083[_16715].xy + int2(_26671, _16975))), 0).xyz, _17028), mix(_3026.read(uint2((_3083[_16715].xy + int2(_25678, _16973))), 0).xyz, _3026.read(uint2((_3083[_16715].xy + int2(_26671, _16973))), 0).xyz, _17028), float3(_16932.y)), float3(_16705 - float(_16708))) * _351._m29.y;
                    _25684 = _16730;
                }
                else
                {
                    _25684 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4775, _25506).y * 0.5) + 0.5)) * _351._m8.w, _25597, float3(_25433));
                }
                float3 _5426 = reflect(-_4775, _25506);
                int _17094 = int(_351._m34.x);
                float _25700;
                float3 _25766;
                _25766 = float3(0.0);
                _25700 = 0.0;
                float _26526;
                float3 _26527;
                for (int _25699 = 0; _25699 < _17094; _25766 = _26527, _25700 = _26526, _25699++)
                {
                    if (_25700 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17106 = _25699 * 8;
                    float4 _17221 = as_type<float4>(_1777._m0[_17106]);
                    float4 _17227 = as_type<float4>(_1777._m0[_17106 + 1]);
                    float4 _17233 = as_type<float4>(_1777._m0[_17106 + 2]);
                    float3 _17195 = _17221.xyz;
                    float3 _17202 = _17227.xyz;
                    float3 _17209 = _17233.xyz;
                    float3 _17215 = float3(dot(_17195, in.m_4060) + _17221.w, dot(_17202, in.m_4060) + _17227.w, dot(_17209, in.m_4060) + _17233.w);
                    float4 _17239 = as_type<float4>(_1777._m0[_17106 + 3]);
                    float _17117 = _17239.w;
                    float _25701;
                    do
                    {
                        float3 _17251 = _17239.xyz - abs(_17215);
                        float _17259 = fast::min(_17251.x, fast::min(_17251.y, _17251.z));
                        if (_17259 <= 0.0)
                        {
                            _25701 = 0.0;
                            break;
                        }
                        if (_17117 <= 0.0)
                        {
                            _25701 = 1.0;
                            break;
                        }
                        float _17271 = fast::min(_17259 / _17117, 1.0);
                        _25701 = (_17271 * _17271) * (3.0 - (2.0 * _17271));
                        break;
                    } while(false);
                    if (_25701 <= 0.0)
                    {
                        _26527 = _25766;
                        _26526 = _25700;
                        continue;
                    }
                    float4 _17286 = as_type<float4>(_1777._m0[_17106 + 4]);
                    float4 _17292 = as_type<float4>(_1777._m0[_17106 + 5]);
                    float3 _17315 = float3(dot(_17195, _5426), dot(_17202, _5426), dot(_17209, _5426));
                    float3 _25703;
                    if (_17286.w > 0.5)
                    {
                        float3 _17139 = _17286.xyz;
                        float3 _17345 = -_17139;
                        float3 _17347 = fast::clamp(_17215, _17345, _17139);
                        float3 _17357 = step(float3(9.9999999747524270787835121154785e-07), abs(_17315));
                        float3 _17367 = mix(float3(1000000015047466219876688855040.0), (mix(_17345, _17139, step(float3(0.0), _17315)) - _17347) / mix(float3(9.9999999747524270787835121154785e-07), _17315, _17357), _17357);
                        float3 _17383 = (_17347 + (_17315 * fast::max(fast::min(_17367.x, fast::min(_17367.y, _17367.z)), 0.0))) - _17292.xyz;
                        float3 _25702;
                        if (dot(_17383, _17383) > 9.9999999600419720025001879548654e-13)
                        {
                            _25702 = fast::normalize(_17383);
                        }
                        else
                        {
                            _25702 = _17315;
                        }
                        _25703 = _25702;
                    }
                    else
                    {
                        _25703 = _17315;
                    }
                    int _17400 = int(((device uint*)&_1777._m0[_17106 + 6])[0u]);
                    float2 _17450 = float2((precise::atan2(_25703.x, -_25703.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25703.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17416 = _25433 * 5.0;
                    int _17419 = min(int(_17416), 4);
                    int _17490 = _17400 + _1848[_17419].x;
                    float2 _17497 = (_17450 * float2(_1848[_17419].yz)) - float2(0.5);
                    float2 _17499 = floor(_17497);
                    float2 _17502 = _17497 - _17499;
                    int _17505 = int(_17499.x);
                    int _17508 = int(_17499.y);
                    int _25704;
                    if (_17505 < 0)
                    {
                        _25704 = _17505 + _1848[_17419].y;
                    }
                    else
                    {
                        _25704 = _17505;
                    }
                    int _25705;
                    if (_25704 >= _1848[_17419].y)
                    {
                        _25705 = _25704 - _1848[_17419].y;
                    }
                    else
                    {
                        _25705 = _25704;
                    }
                    int _17528 = _25705 + 1;
                    int _26672 = (_17528 == _1848[_17419].y) ? 0 : _17528;
                    int _17596 = _17490 + (max(_17508, 0) * _1848[_17419].y);
                    int _17598 = _17596 + _25705;
                    int _17600 = _17598 >> 1;
                    uint2 _25711;
                    if ((_17598 & 1) == 0)
                    {
                        _25711 = _1777._m0[_17600].xy;
                    }
                    else
                    {
                        _25711 = _1777._m0[_17600].zw;
                    }
                    int _17636 = _17596 + _26672;
                    int _17638 = _17636 >> 1;
                    uint2 _25713;
                    if ((_17636 & 1) == 0)
                    {
                        _25713 = _1777._m0[_17638].xy;
                    }
                    else
                    {
                        _25713 = _1777._m0[_17638].zw;
                    }
                    int _17672 = _17490 + (min((_17508 + 1), (_1848[_17419].z - 1)) * _1848[_17419].y);
                    int _17674 = _17672 + _25705;
                    int _17676 = _17674 >> 1;
                    uint2 _25716;
                    if ((_17674 & 1) == 0)
                    {
                        _25716 = _1777._m0[_17676].xy;
                    }
                    else
                    {
                        _25716 = _1777._m0[_17676].zw;
                    }
                    int _17712 = _17672 + _26672;
                    int _17714 = _17712 >> 1;
                    uint2 _25717;
                    if ((_17712 & 1) == 0)
                    {
                        _25717 = _1777._m0[_17714].xy;
                    }
                    else
                    {
                        _25717 = _1777._m0[_17714].zw;
                    }
                    float3 _17574 = float3(_17502.x);
                    int _17425 = _17419 + 1;
                    int _17777 = _17400 + _1848[_17425].x;
                    float2 _17784 = (_17450 * float2(_1848[_17425].yz)) - float2(0.5);
                    float2 _17786 = floor(_17784);
                    float2 _17789 = _17784 - _17786;
                    int _17792 = int(_17786.x);
                    int _17795 = int(_17786.y);
                    int _25718;
                    if (_17792 < 0)
                    {
                        _25718 = _17792 + _1848[_17425].y;
                    }
                    else
                    {
                        _25718 = _17792;
                    }
                    int _25719;
                    if (_25718 >= _1848[_17425].y)
                    {
                        _25719 = _25718 - _1848[_17425].y;
                    }
                    else
                    {
                        _25719 = _25718;
                    }
                    int _17815 = _25719 + 1;
                    int _26673 = (_17815 == _1848[_17425].y) ? 0 : _17815;
                    int _17883 = _17777 + (max(_17795, 0) * _1848[_17425].y);
                    int _17885 = _17883 + _25719;
                    int _17887 = _17885 >> 1;
                    uint2 _25725;
                    if ((_17885 & 1) == 0)
                    {
                        _25725 = _1777._m0[_17887].xy;
                    }
                    else
                    {
                        _25725 = _1777._m0[_17887].zw;
                    }
                    int _17923 = _17883 + _26673;
                    int _17925 = _17923 >> 1;
                    uint2 _25727;
                    if ((_17923 & 1) == 0)
                    {
                        _25727 = _1777._m0[_17925].xy;
                    }
                    else
                    {
                        _25727 = _1777._m0[_17925].zw;
                    }
                    int _17959 = _17777 + (min((_17795 + 1), (_1848[_17425].z - 1)) * _1848[_17425].y);
                    int _17961 = _17959 + _25719;
                    int _17963 = _17961 >> 1;
                    uint2 _25730;
                    if ((_17961 & 1) == 0)
                    {
                        _25730 = _1777._m0[_17963].xy;
                    }
                    else
                    {
                        _25730 = _1777._m0[_17963].zw;
                    }
                    int _17999 = _17959 + _26673;
                    int _18001 = _17999 >> 1;
                    uint2 _25731;
                    if ((_17999 & 1) == 0)
                    {
                        _25731 = _1777._m0[_18001].xy;
                    }
                    else
                    {
                        _25731 = _1777._m0[_18001].zw;
                    }
                    float3 _17861 = float3(_17789.x);
                    float3 _17155 = mix(mix(mix(float3(float2(as_type<half2>(_25711.x)), float2(as_type<half2>(_25711.y)).x), float3(float2(as_type<half2>(_25713.x)), float2(as_type<half2>(_25713.y)).x), _17574), mix(float3(float2(as_type<half2>(_25716.x)), float2(as_type<half2>(_25716.y)).x), float3(float2(as_type<half2>(_25717.x)), float2(as_type<half2>(_25717.y)).x), _17574), float3(_17502.y)), mix(mix(float3(float2(as_type<half2>(_25725.x)), float2(as_type<half2>(_25725.y)).x), float3(float2(as_type<half2>(_25727.x)), float2(as_type<half2>(_25727.y)).x), _17861), mix(float3(float2(as_type<half2>(_25730.x)), float2(as_type<half2>(_25730.y)).x), float3(float2(as_type<half2>(_25731.x)), float2(as_type<half2>(_25731.y)).x), _17861), float3(_17789.y)), float3(_17416 - float(_17419))) * _17292.w;
                    float _17159 = _25701 * (1.0 - _25700);
                    _26527 = _25766 + (_17155 * _17159);
                    _26526 = _25700 + _17159;
                }
                float3 _17177 = _25766 + (_25684 * (1.0 - _25700));
                bool _5443;
                if (_4834)
                {
                    _5443 = _351._m33.z > 0.5;
                }
                else
                {
                    _5443 = _4834;
                }
                float3 _25876;
                if (_5443)
                {
                    float3 _25842;
                    do
                    {
                        float _18086 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4786, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25433));
                        if (_18086 <= 0.0)
                        {
                            _25842 = _17177;
                            break;
                        }
                        float4 _18111 = _351._m30 * float4(in.m_4060 + ((_25461 - (_351._m31.xyz * dot(_25461, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18124 = ((float2(_18111.x, -_18111.y) / float2(_18111.w)) * 0.5) + float2(0.5);
                        float _18128 = _351._m32.z * _25433;
                        float3 _25840;
                        float _25841;
                        _25841 = 0.0;
                        _25840 = float3(0.0);
                        for (int _25839 = 0; _25839 < 12; )
                        {
                            float _18135 = float(_25839);
                            float _18143 = _18135 * 2.3999631404876708984375;
                            float2 _18155 = _18124 + (float2(cos(_18143) * _351._m33.y, sin(_18143)) * (sqrt((_18135 + 0.5) * 0.083333335816860198974609375) * _18128));
                            float2 _18160 = fast::min(_18155, float2(1.0) - _18155);
                            float _18166 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18160.x, _18160.y));
                            float4 _18174 = _4373.sample(_3028, fast::clamp(_18155, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18176 = _18174.xyz;
                            _25841 += (_18174.w * _18166);
                            _25840 += ((_18176 / (float3(1.0) - fast::min(_18176, float3(0.99500000476837158203125)))) * _18166);
                            _25839++;
                            continue;
                        }
                        _25842 = mix(_17177, (_25840 * float3(0.083333335816860198974609375)) + (_17177 * (1.0 - (_25841 * 0.083333335816860198974609375))), float3(_18086));
                        break;
                    } while(false);
                    _25876 = _25842;
                }
                else
                {
                    _25876 = _17177;
                }
                _25875 = _25876;
            }
            else
            {
                _25875 = _25606;
            }
            _26134 = _5361 + (((_5350 * (_25647 - _25597)) + (_5345 * (_25875 - _25606))) * _25625);
        }
        else
        {
            _26134 = _5361;
        }
        float3 _26212;
        if (_351._m13.w > 0.5)
        {
            float2 _18240 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18268 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18240.y) * _351._m13.x) + _18240.x);
            uint _18270 = _18268 >> uint(2);
            uint _18272 = _18268 & 3u;
            uint _18276 = _4188._m0[_18270][_18272] & 65535u;
            uint _18278 = _4188._m0[_18270][_18272] >> uint(16);
            float3 _26133;
            _26133 = _26134;
            float3 _5572;
            spvUnsafeArray<float2, 3> _18842;
            spvUnsafeArray<float2, 3> _18843;
            spvUnsafeArray<float2, 3> _19205;
            spvUnsafeArray<float2, 3> _19206;
            for (uint _25977 = _18276; _25977 < (_18276 + _18278); _26133 = _5572, _25977++)
            {
                uint _18284 = _25977 / 3u;
                uint _18297 = (_4209._m0[_18284 >> uint(2)][_18284 & 3u] >> ((_25977 - (_18284 * 3u)) * 10u)) & 1023u;
                float3 _18314 = _4053._m0[_18297].xyz - in.m_4060;
                float _18317 = dot(_18314, _18314);
                float _18321 = _18317 * _4053._m0[_18297].w;
                float _18326 = fast::clamp(1.0 - (_18321 * _18321), 0.0, 1.0);
                float3 _18331 = _18314 * rsqrt(fast::max(_18317, 9.9999999392252902907785028219223e-09));
                float _18349 = fast::clamp((dot(-_18331, _4095._m0[_18297].xyz) * _4087._m0[_18297].w) + _4095._m0[_18297].w, 0.0, 1.0);
                float3 _18362 = _4087._m0[_18297].xyz * ((((_18326 * _18326) * _18349) * _18349) / fast::max(_18317, 9.9999997473787516355514526367188e-05));
                float3 _26131;
                if (_4791)
                {
                    float _26014;
                    do
                    {
                        uint _18400 = uint(_351._m21.z);
                        if (_18297 < _18400)
                        {
                            float _18422 = _351._m26[_18297].z * fast::max((_351._m15[_18297] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _18446 = _351._m15[_18297] * float4((in.m_4060 + (_4786 * (_18422 * _351._m25.x))) + (_18331 * (_18422 * _351._m25.y)), 1.0);
                            float _18448 = _18446.w;
                            if (_18448 <= 0.0)
                            {
                                _26014 = 1.0;
                                break;
                            }
                            float3 _18457 = _18446.xyz / float3(_18448);
                            float _18459 = _18457.x;
                            bool _18460 = _18459 < 0.0;
                            bool _18467;
                            if (!_18460)
                            {
                                _18467 = _18459 > 1.0;
                            }
                            else
                            {
                                _18467 = _18460;
                            }
                            bool _18474;
                            if (!_18467)
                            {
                                _18474 = _18457.y < 0.0;
                            }
                            else
                            {
                                _18474 = _18467;
                            }
                            bool _18481;
                            if (!_18474)
                            {
                                _18481 = _18457.y > 1.0;
                            }
                            else
                            {
                                _18481 = _18474;
                            }
                            bool _18488;
                            if (!_18481)
                            {
                                _18488 = _18457.z > 1.0;
                            }
                            else
                            {
                                _18488 = _18481;
                            }
                            if (_18488)
                            {
                                _26014 = 1.0;
                                break;
                            }
                            float _18494 = _18457.z;
                            float2 _18667 = _351._m26[_18297].xy + (_18457.xy * _351._m23.zw);
                            float2 _18680 = _351._m22.xy * 0.5;
                            float4 _18693 = float4(_351._m26[_18297].xy + _18680, (_351._m26[_18297].xy + _351._m23.zw) - _18680);
                            float _26012;
                            do
                            {
                                int _18710 = int(_351._m25.z);
                                if (_18710 > 0)
                                {
                                    float2 _18744 = _351._m22.xy * _351._m25.w;
                                    float _18746 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18754 = 1.0 / float(_18710);
                                    float _26010;
                                    float _26011;
                                    float2 _26013;
                                    _26013 = float2(cos(_18746), sin(_18746));
                                    _26011 = 0.0;
                                    _26010 = 0.0;
                                    for (int _26009 = 0; _26009 < _18710; )
                                    {
                                        float _18765 = (float(_26009) + 0.5) * _18754;
                                        float2 _18769 = _26013 * sqrt(_18765);
                                        float _18772 = 1.0 - (0.5 * _18765);
                                        _26013 = float2((_26013.x * (-0.7373688220977783203125)) - (_26013.y * 0.675490319728851318359375), (_26013.x * 0.675490319728851318359375) + (_26013.y * (-0.7373688220977783203125)));
                                        _26011 += _18772;
                                        _26010 += (_18772 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18667 + (_18769 * _18744), _18693.xy, _18693.zw), _18494).xy, _18494));
                                        _26009++;
                                        continue;
                                    }
                                    _26012 = _26010 / _26011;
                                    break;
                                }
                                float _26008;
                                do
                                {
                                    int _18858 = int(_351._m22.z);
                                    if (_18858 <= 0)
                                    {
                                        float2 _18868 = fast::clamp(_18667, _18693.xy, _18693.zw);
                                        _26008 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18868, _18494).xy, _18494);
                                        break;
                                    }
                                    float2 _18881 = (_18667 / _351._m22.xy) + float2(0.5);
                                    float2 _18882 = floor(_18881);
                                    float2 _18887 = _18881 - _18882;
                                    float2 _18890 = _18882 - float2(0.5);
                                    bool _18894 = _18858 == 1;
                                    if (_18894)
                                    {
                                        float2 _18897 = _18887 * 2.0;
                                        _18842[0] = float2(3.0) - _18897;
                                        _18842[1] = float2(1.0) + _18897;
                                        _18843[0] = ((float2(2.0) - _18887) / _18842[0]) - float2(1.0);
                                        _18843[1] = (_18887 / _18842[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18924 = _18887 * 3.0;
                                        _18842[0] = float2(4.0) - _18924;
                                        _18842[1] = float2(7.0);
                                        _18842[2] = float2(1.0) + _18924;
                                        _18843[0] = ((float2(3.0) - (_18887 * 2.0)) / _18842[0]) - float2(2.0);
                                        _18843[1] = (float2(3.0) + _18887) / _18842[1];
                                        _18843[2] = (_18887 / _18842[2]) + float2(2.0);
                                    }
                                    int _26675 = _18894 ? 2 : 3;
                                    int _25998;
                                    float _26001;
                                    _26001 = 0.0;
                                    _25998 = 0;
                                    float _26007;
                                    for (; _25998 < _26675; _26001 = _26007, _25998++)
                                    {
                                        _26007 = _26001;
                                        for (int _26004 = 0; _26004 < _26675; )
                                        {
                                            _26007 += ((_18842[_26004].x * _18842[_25998].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18890 + float2(_18843[_26004].x, _18843[_25998].y)), _18693.xy, _18693.zw), _18494).xy, _18494));
                                            _26004++;
                                            continue;
                                        }
                                    }
                                    _26008 = _26001 * (_18894 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26012 = _26008;
                                break;
                            } while(false);
                            _26014 = _26012;
                            break;
                        }
                        uint _18506 = _18297 - _18400;
                        if (_18506 >= uint(_351._m21.w))
                        {
                            _26014 = 1.0;
                            break;
                        }
                        float _18527 = _351._m27[_18506].w * length(in.m_4060 - _351._m27[_18506].xyz);
                        float3 _18545 = ((in.m_4060 + (_4786 * (_18527 * _351._m25.x))) + (_18331 * (_18527 * _351._m25.y))) - _351._m27[_18506].xyz;
                        float3 _18547 = abs(_18545);
                        float _18549 = _18547.x;
                        float _18551 = _18547.y;
                        bool _18552 = _18549 >= _18551;
                        bool _18560;
                        if (_18552)
                        {
                            _18560 = _18549 >= _18547.z;
                        }
                        else
                        {
                            _18560 = _18552;
                        }
                        float _25978;
                        int _25980;
                        if (_18560)
                        {
                            _25980 = (_18545.x > 0.0) ? 0 : 1;
                            _25978 = _18549;
                        }
                        else
                        {
                            float _18572 = _18547.z;
                            bool _18573 = _18551 >= _18572;
                            int _25981;
                            if (_18573)
                            {
                                _25981 = (_18545.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25981 = (_18545.z > 0.0) ? 4 : 5;
                            }
                            _25980 = _25981;
                            _25978 = _18573 ? _18551 : _18572;
                        }
                        if (_25978 <= 0.0)
                        {
                            _26014 = 1.0;
                            break;
                        }
                        float2 _18610 = float2(dot(_18545, _1272[_25980]), dot(_18545, _1281[_25980])) / float2(_25978 * _351._m24.z);
                        float _18617 = _351._m28[_18506].z + (_351._m28[_18506].w / _25978);
                        if (_18617 > 1.0)
                        {
                            _26014 = 1.0;
                            break;
                        }
                        float2 _18635 = _351._m28[_18506].xy + (float2(float(spvSMod(_25980, 3)), float(_25980 / 3)) * _351._m24.xy);
                        float2 _19030 = _18635 + (float2(0.5 + (0.5 * _18610.x), 0.5 - (0.5 * _18610.y)) * _351._m24.xy);
                        float2 _19043 = _351._m22.xy * 0.5;
                        float4 _19056 = float4(_18635 + _19043, (_18635 + _351._m24.xy) - _19043);
                        float _25996;
                        do
                        {
                            int _19073 = int(_351._m25.z);
                            if (_19073 > 0)
                            {
                                float2 _19107 = _351._m22.xy * _351._m25.w;
                                float _19109 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19117 = 1.0 / float(_19073);
                                float _25994;
                                float _25995;
                                float2 _25997;
                                _25997 = float2(cos(_19109), sin(_19109));
                                _25995 = 0.0;
                                _25994 = 0.0;
                                for (int _25993 = 0; _25993 < _19073; )
                                {
                                    float _19128 = (float(_25993) + 0.5) * _19117;
                                    float2 _19132 = _25997 * sqrt(_19128);
                                    float _19135 = 1.0 - (0.5 * _19128);
                                    _25997 = float2((_25997.x * (-0.7373688220977783203125)) - (_25997.y * 0.675490319728851318359375), (_25997.x * 0.675490319728851318359375) + (_25997.y * (-0.7373688220977783203125)));
                                    _25995 += _19135;
                                    _25994 += (_19135 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19030 + (_19132 * _19107), _19056.xy, _19056.zw), _18617).xy, _18617));
                                    _25993++;
                                    continue;
                                }
                                _25996 = _25994 / _25995;
                                break;
                            }
                            float _25992;
                            do
                            {
                                int _19221 = int(_351._m22.z);
                                if (_19221 <= 0)
                                {
                                    _25992 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19030, _19056.xy, _19056.zw), _18617).xy, _18617);
                                    break;
                                }
                                float2 _19244 = (_19030 / _351._m22.xy) + float2(0.5);
                                float2 _19245 = floor(_19244);
                                float2 _19250 = _19244 - _19245;
                                float2 _19253 = _19245 - float2(0.5);
                                bool _19257 = _19221 == 1;
                                if (_19257)
                                {
                                    float2 _19260 = _19250 * 2.0;
                                    _19205[0] = float2(3.0) - _19260;
                                    _19205[1] = float2(1.0) + _19260;
                                    _19206[0] = ((float2(2.0) - _19250) / _19205[0]) - float2(1.0);
                                    _19206[1] = (_19250 / _19205[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19287 = _19250 * 3.0;
                                    _19205[0] = float2(4.0) - _19287;
                                    _19205[1] = float2(7.0);
                                    _19205[2] = float2(1.0) + _19287;
                                    _19206[0] = ((float2(3.0) - (_19250 * 2.0)) / _19205[0]) - float2(2.0);
                                    _19206[1] = (float2(3.0) + _19250) / _19205[1];
                                    _19206[2] = (_19250 / _19205[2]) + float2(2.0);
                                }
                                int _26678 = _19257 ? 2 : 3;
                                int _25982;
                                float _25985;
                                _25985 = 0.0;
                                _25982 = 0;
                                float _25991;
                                for (; _25982 < _26678; _25985 = _25991, _25982++)
                                {
                                    _25991 = _25985;
                                    for (int _25988 = 0; _25988 < _26678; )
                                    {
                                        _25991 += ((_19205[_25988].x * _19205[_25982].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19253 + float2(_19206[_25988].x, _19206[_25982].y)), _19056.xy, _19056.zw), _18617).xy, _18617));
                                        _25988++;
                                        continue;
                                    }
                                }
                                _25992 = _25985 * (_19257 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25996 = _25992;
                            break;
                        } while(false);
                        _26014 = _25996;
                        break;
                    } while(false);
                    _26131 = _18362 * _26014;
                }
                else
                {
                    _26131 = _18362;
                }
                float3 _5524 = fast::normalize(_18331 + _4775);
                float _5529 = fast::clamp(dot(_25461, _18331), 0.0, 1.0);
                float _5534 = fast::clamp(dot(_25461, _5524), 0.0, 1.0);
                float3 _19392 = _5137 + (_13106 * powr(1.0 - fast::clamp(dot(_4775, _5524), 0.0, 1.0), 5.0));
                float _19406 = ((_5534 * _5534) * _13121) + 1.0;
                _5572 = _26133 + (((((float3(1.0) - _19392) * _5131) + ((_19392 * ((_13116 / ((3.1415927410125732421875 * _19406) * _19406)) * (0.5 / fast::max((_5529 * _13147) + (_25511 * sqrt(((_5529 * _5529) * _13143) + _13116)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5529) * _26131);
            }
            _26212 = _26133;
        }
        else
        {
            _26212 = _26134;
        }
        _26208 = _26212;
    }
    float4 _5589 = _5584.sample(_3028, _4440);
    float _5610 = -length(_4774);
    float _26298;
    if (_351._m9.w != 0.0)
    {
        float _5634 = _351._m9.w * (in.m_4060 - _351._m6.xyz).y;
        float _26295;
        if (abs(_5634) < 9.9999997473787516355514526367188e-05)
        {
            _26295 = 1.0 - (0.5 * _5634);
        }
        else
        {
            _26295 = (1.0 - exp(fast::min(-_5634, 60.0))) / _5634;
        }
        _26298 = 1.0 - exp((_5610 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26295);
    }
    else
    {
        _26298 = 1.0 - exp(_5610 * _351._m7.w);
    }
    float3 _26349;
    if (_351._m34.z > 0.5)
    {
        float3 _26309;
        if (_351._m29.x > 0.5)
        {
            float _19505 = (_351._m29.z * _25461.x) - (_351._m29.w * _25461.z);
            float _19518 = (_351._m29.w * _25461.x) + (_351._m29.z * _25461.z);
            float _19536 = 1.09254801273345947265625 * _19505;
            spvUnsafeArray<float, 9> _22521 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25461.y, 0.48860299587249755859375 * _19518, 0.48860299587249755859375 * _19505, _19536 * _25461.y, (1.09254801273345947265625 * _25461.y) * _19518, 0.3153919875621795654296875 * (((3.0 * _19518) * _19518) - 1.0), _19536 * _19518, 0.546274006366729736328125 * ((_19505 * _19505) - (_25461.y * _25461.y)) });
            spvUnsafeArray<float, 9> _19450 = _22521;
            float3 _26308;
            _26308 = float3(0.0);
            for (int _26307 = 0; _26307 < 9; )
            {
                _26308 += (_3026.read(uint2((int2(496, 256) + int2(_26307, 0))), 0).xyz * _19450[_26307]);
                _26307++;
                continue;
            }
            _26309 = fast::max(_26308, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26309 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25461.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26314;
        if (_351._m34.y > 0.5)
        {
            int _19713 = int(_351._m34.y);
            int _19716 = int(_351._m34.x);
            float3 _26313;
            _26313 = _26309;
            float3 _26556;
            for (int _26312 = 0; _26312 < _19713; _26313 = _26556, _26312++)
            {
                int _19728 = 8 * (_19716 + _26312);
                float4 _19937 = as_type<float4>(_1777._m0[_19728 + 3]);
                float4 _19981 = as_type<float4>(_1777._m0[_19728]);
                float4 _19987 = as_type<float4>(_1777._m0[_19728 + 1]);
                float4 _19993 = as_type<float4>(_1777._m0[_19728 + 2]);
                float3 _19955 = _19981.xyz;
                float _19959 = _19981.w;
                float3 _19962 = _19987.xyz;
                float _19966 = _19987.w;
                float3 _19969 = _19993.xyz;
                float _19973 = _19993.w;
                float3 _19975 = float3(dot(_19955, in.m_4060) + _19959, dot(_19962, in.m_4060) + _19966, dot(_19969, in.m_4060) + _19973);
                float3 _19737 = _19937.xyz;
                float _19739 = _19937.w;
                float _26352;
                do
                {
                    float3 _20005 = _19737 - abs(_19975);
                    float _20013 = fast::min(_20005.x, fast::min(_20005.y, _20005.z));
                    if (_20013 <= 0.0)
                    {
                        _26352 = 0.0;
                        break;
                    }
                    if (_19739 <= 0.0)
                    {
                        _26352 = 1.0;
                        break;
                    }
                    float _20025 = fast::min(_20013 / _19739, 1.0);
                    _26352 = (_20025 * _20025) * (3.0 - (2.0 * _20025));
                    break;
                } while(false);
                if (_26352 <= 0.0)
                {
                    _26556 = _26313;
                    continue;
                }
                float3 _19748 = as_type<float4>(_1777._m0[_19728 + 4]).xyz;
                float4 _20046 = as_type<float4>(_1777._m0[_19728 + 5]);
                int _20052 = int(((device uint*)&_1777._m0[_19728 + 6])[0u]);
                float _20062 = dot(_19955, _25461);
                float _20068 = dot(_19962, _25461);
                float _20074 = dot(_19969, _25461);
                float3 _20075 = float3(_20062, _20068, _20074);
                float3 _19768 = (in.m_4060 + (_25461 * _20046.x)) + (_4775 * _20046.y);
                float3 _19787 = fast::clamp((((float3(dot(_19955, _19768) + _19959, dot(_19962, _19768) + _19966, dot(_19969, _19768) + _19973) + _19737) / fast::max(_19737 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19748) - float3(0.5), float3(0.0), _19748 - float3(1.0));
                int3 _19789 = int3(_19748);
                int3 _19796 = min(int3(_19787), max((_19789 - int3(2)), int3(0)));
                float3 _19800 = _19787 - float3(_19796);
                float _20155 = 0.48860299587249755859375 * _20068;
                float _20158 = 0.48860299587249755859375 * _20074;
                float _20161 = 0.48860299587249755859375 * _20062;
                float _20166 = 1.09254801273345947265625 * _20062;
                float _20169 = _20166 * _20068;
                float _20175 = (1.09254801273345947265625 * _20068) * _20074;
                float _20183 = 0.3153919875621795654296875 * (((3.0 * _20074) * _20074) - 1.0);
                float _20189 = _20166 * _20074;
                float _20203 = 0.546274006366729736328125 * ((_20062 * _20062) - (_20068 * _20068));
                int3 _20222 = _19789 - int3(1);
                int3 _20223 = min(_19796, _20222);
                int _20228 = _19789.x;
                int _20232 = _19789.y;
                int _20240 = _20052 + ((_20223.x + (_20228 * (_20223.y + (_20232 * _20223.z)))) * 4);
                float3 _20243 = float3(1.0) - _19800;
                float3 _20261 = (((((float3(_20223) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _20271 = dot(_20261 * rsqrt(fast::max(dot(_20261, _20261), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                float _20274 = _20243.x;
                float _20276 = _20243.y;
                float _20277 = _20274 * _20276;
                float _20279 = _20243.z;
                int _20303 = _20240 + 3;
                float _20289 = ((_20277 * _20279) * ((0.25 * (_20271 * _20271)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20303])[1u])).y > 0.5);
                int _20333 = _20240 + 1;
                int _20337 = _20240 + 2;
                float2 _20349 = float2(as_type<half2>(_1777._m0[_20240].y));
                float2 _20358 = float2(as_type<half2>(_1777._m0[_20333].x));
                float2 _20367 = float2(as_type<half2>(_1777._m0[_20333].w));
                float2 _20376 = float2(as_type<half2>(_1777._m0[_20337].z));
                float3 _20464 = (((((((float3(float2(as_type<half2>(_1777._m0[_20240].x)), _20349.x) * 0.2820949852466583251953125) + (float3(_20349.y, float2(as_type<half2>(_1777._m0[_20240].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_20240].w)), _20358.x) * _20158)) + (float3(_20358.y, float2(as_type<half2>(_1777._m0[_20333].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_20333].z)), _20367.x) * _20169)) + (float3(_20367.y, float2(as_type<half2>(_1777._m0[_20337].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_20337].y)), _20376.x) * _20183)) + (float3(_20376.y, float2(as_type<half2>(_1777._m0[_20337].w))) * _20189);
                int3 _20492 = min((_19796 + int3(1, 0, 0)), _20222);
                int _20509 = _20052 + ((_20492.x + (_20228 * (_20492.y + (_20232 * _20492.z)))) * 4);
                float3 _20530 = (((((float3(_20492) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _20540 = dot(_20530 * rsqrt(fast::max(dot(_20530, _20530), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                float _20546 = _19800.x * _20276;
                int _20572 = _20509 + 3;
                float _20558 = ((_20546 * _20279) * ((0.25 * (_20540 * _20540)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20572])[1u])).y > 0.5);
                int _20602 = _20509 + 1;
                int _20606 = _20509 + 2;
                float2 _20618 = float2(as_type<half2>(_1777._m0[_20509].y));
                float2 _20627 = float2(as_type<half2>(_1777._m0[_20602].x));
                float2 _20636 = float2(as_type<half2>(_1777._m0[_20602].w));
                float2 _20645 = float2(as_type<half2>(_1777._m0[_20606].z));
                float3 _20733 = (((((((float3(float2(as_type<half2>(_1777._m0[_20509].x)), _20618.x) * 0.2820949852466583251953125) + (float3(_20618.y, float2(as_type<half2>(_1777._m0[_20509].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_20509].w)), _20627.x) * _20158)) + (float3(_20627.y, float2(as_type<half2>(_1777._m0[_20602].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_20602].z)), _20636.x) * _20169)) + (float3(_20636.y, float2(as_type<half2>(_1777._m0[_20606].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_20606].y)), _20645.x) * _20183)) + (float3(_20645.y, float2(as_type<half2>(_1777._m0[_20606].w))) * _20189);
                int3 _20761 = min((_19796 + int3(0, 1, 0)), _20222);
                int _20778 = _20052 + ((_20761.x + (_20228 * (_20761.y + (_20232 * _20761.z)))) * 4);
                float3 _20799 = (((((float3(_20761) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _20809 = dot(_20799 * rsqrt(fast::max(dot(_20799, _20799), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                float _20815 = _20274 * _19800.y;
                int _20841 = _20778 + 3;
                float _20827 = ((_20815 * _20279) * ((0.25 * (_20809 * _20809)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20841])[1u])).y > 0.5);
                int _20871 = _20778 + 1;
                int _20875 = _20778 + 2;
                float2 _20887 = float2(as_type<half2>(_1777._m0[_20778].y));
                float2 _20896 = float2(as_type<half2>(_1777._m0[_20871].x));
                float2 _20905 = float2(as_type<half2>(_1777._m0[_20871].w));
                float2 _20914 = float2(as_type<half2>(_1777._m0[_20875].z));
                float3 _21002 = (((((((float3(float2(as_type<half2>(_1777._m0[_20778].x)), _20887.x) * 0.2820949852466583251953125) + (float3(_20887.y, float2(as_type<half2>(_1777._m0[_20778].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_20778].w)), _20896.x) * _20158)) + (float3(_20896.y, float2(as_type<half2>(_1777._m0[_20871].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_20871].z)), _20905.x) * _20169)) + (float3(_20905.y, float2(as_type<half2>(_1777._m0[_20875].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_20875].y)), _20914.x) * _20183)) + (float3(_20914.y, float2(as_type<half2>(_1777._m0[_20875].w))) * _20189);
                int3 _21030 = min((_19796 + int3(1, 1, 0)), _20222);
                int _21047 = _20052 + ((_21030.x + (_20228 * (_21030.y + (_20232 * _21030.z)))) * 4);
                float3 _21068 = (((((float3(_21030) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _21078 = dot(_21068 * rsqrt(fast::max(dot(_21068, _21068), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                float _21084 = _19800.x * _19800.y;
                int _21110 = _21047 + 3;
                float _21096 = ((_21084 * _20279) * ((0.25 * (_21078 * _21078)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21110])[1u])).y > 0.5);
                int _21140 = _21047 + 1;
                int _21144 = _21047 + 2;
                float2 _21156 = float2(as_type<half2>(_1777._m0[_21047].y));
                float2 _21165 = float2(as_type<half2>(_1777._m0[_21140].x));
                float2 _21174 = float2(as_type<half2>(_1777._m0[_21140].w));
                float2 _21183 = float2(as_type<half2>(_1777._m0[_21144].z));
                float3 _21271 = (((((((float3(float2(as_type<half2>(_1777._m0[_21047].x)), _21156.x) * 0.2820949852466583251953125) + (float3(_21156.y, float2(as_type<half2>(_1777._m0[_21047].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21047].w)), _21165.x) * _20158)) + (float3(_21165.y, float2(as_type<half2>(_1777._m0[_21140].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_21140].z)), _21174.x) * _20169)) + (float3(_21174.y, float2(as_type<half2>(_1777._m0[_21144].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_21144].y)), _21183.x) * _20183)) + (float3(_21183.y, float2(as_type<half2>(_1777._m0[_21144].w))) * _20189);
                int3 _21299 = min((_19796 + int3(0, 0, 1)), _20222);
                int _21316 = _20052 + ((_21299.x + (_20228 * (_21299.y + (_20232 * _21299.z)))) * 4);
                float3 _21337 = (((((float3(_21299) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _21347 = dot(_21337 * rsqrt(fast::max(dot(_21337, _21337), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                int _21379 = _21316 + 3;
                float _21365 = ((_20277 * _19800.z) * ((0.25 * (_21347 * _21347)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21379])[1u])).y > 0.5);
                int _21409 = _21316 + 1;
                int _21413 = _21316 + 2;
                float2 _21425 = float2(as_type<half2>(_1777._m0[_21316].y));
                float2 _21434 = float2(as_type<half2>(_1777._m0[_21409].x));
                float2 _21443 = float2(as_type<half2>(_1777._m0[_21409].w));
                float2 _21452 = float2(as_type<half2>(_1777._m0[_21413].z));
                float3 _21540 = (((((((float3(float2(as_type<half2>(_1777._m0[_21316].x)), _21425.x) * 0.2820949852466583251953125) + (float3(_21425.y, float2(as_type<half2>(_1777._m0[_21316].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21316].w)), _21434.x) * _20158)) + (float3(_21434.y, float2(as_type<half2>(_1777._m0[_21409].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_21409].z)), _21443.x) * _20169)) + (float3(_21443.y, float2(as_type<half2>(_1777._m0[_21413].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_21413].y)), _21452.x) * _20183)) + (float3(_21452.y, float2(as_type<half2>(_1777._m0[_21413].w))) * _20189);
                float4 _19867 = (((float4((_20464 + (float3(float2(as_type<half2>(_1777._m0[_20303].x)), float2(as_type<half2>(_1777._m0[_20303].y)).x) * _20203)) * _20289, _20289) + float4((_20733 + (float3(float2(as_type<half2>(_1777._m0[_20572].x)), float2(as_type<half2>(_1777._m0[_20572].y)).x) * _20203)) * _20558, _20558)) + float4((_21002 + (float3(float2(as_type<half2>(_1777._m0[_20841].x)), float2(as_type<half2>(_1777._m0[_20841].y)).x) * _20203)) * _20827, _20827)) + float4((_21271 + (float3(float2(as_type<half2>(_1777._m0[_21110].x)), float2(as_type<half2>(_1777._m0[_21110].y)).x) * _20203)) * _21096, _21096)) + float4((_21540 + (float3(float2(as_type<half2>(_1777._m0[_21379].x)), float2(as_type<half2>(_1777._m0[_21379].y)).x) * _20203)) * _21365, _21365);
                int3 _21568 = min((_19796 + int3(1, 0, 1)), _20222);
                int _21585 = _20052 + ((_21568.x + (_20228 * (_21568.y + (_20232 * _21568.z)))) * 4);
                float3 _21606 = (((((float3(_21568) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _21616 = dot(_21606 * rsqrt(fast::max(dot(_21606, _21606), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                int _21648 = _21585 + 3;
                float _21634 = ((_20546 * _19800.z) * ((0.25 * (_21616 * _21616)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21648])[1u])).y > 0.5);
                int _21678 = _21585 + 1;
                int _21682 = _21585 + 2;
                float2 _21694 = float2(as_type<half2>(_1777._m0[_21585].y));
                float2 _21703 = float2(as_type<half2>(_1777._m0[_21678].x));
                float2 _21712 = float2(as_type<half2>(_1777._m0[_21678].w));
                float2 _21721 = float2(as_type<half2>(_1777._m0[_21682].z));
                float3 _21809 = (((((((float3(float2(as_type<half2>(_1777._m0[_21585].x)), _21694.x) * 0.2820949852466583251953125) + (float3(_21694.y, float2(as_type<half2>(_1777._m0[_21585].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21585].w)), _21703.x) * _20158)) + (float3(_21703.y, float2(as_type<half2>(_1777._m0[_21678].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_21678].z)), _21712.x) * _20169)) + (float3(_21712.y, float2(as_type<half2>(_1777._m0[_21682].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_21682].y)), _21721.x) * _20183)) + (float3(_21721.y, float2(as_type<half2>(_1777._m0[_21682].w))) * _20189);
                int3 _21837 = min((_19796 + int3(0, 1, 1)), _20222);
                int _21854 = _20052 + ((_21837.x + (_20228 * (_21837.y + (_20232 * _21837.z)))) * 4);
                float3 _21875 = (((((float3(_21837) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _21885 = dot(_21875 * rsqrt(fast::max(dot(_21875, _21875), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                int _21917 = _21854 + 3;
                float _21903 = ((_20815 * _19800.z) * ((0.25 * (_21885 * _21885)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21917])[1u])).y > 0.5);
                int _21947 = _21854 + 1;
                int _21951 = _21854 + 2;
                float2 _21963 = float2(as_type<half2>(_1777._m0[_21854].y));
                float2 _21972 = float2(as_type<half2>(_1777._m0[_21947].x));
                float2 _21981 = float2(as_type<half2>(_1777._m0[_21947].w));
                float2 _21990 = float2(as_type<half2>(_1777._m0[_21951].z));
                float3 _22078 = (((((((float3(float2(as_type<half2>(_1777._m0[_21854].x)), _21963.x) * 0.2820949852466583251953125) + (float3(_21963.y, float2(as_type<half2>(_1777._m0[_21854].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21854].w)), _21972.x) * _20158)) + (float3(_21972.y, float2(as_type<half2>(_1777._m0[_21947].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_21947].z)), _21981.x) * _20169)) + (float3(_21981.y, float2(as_type<half2>(_1777._m0[_21951].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_21951].y)), _21990.x) * _20183)) + (float3(_21990.y, float2(as_type<half2>(_1777._m0[_21951].w))) * _20189);
                int3 _22106 = min((_19796 + int3(1)), _20222);
                int _22123 = _20052 + ((_22106.x + (_20228 * (_22106.y + (_20232 * _22106.z)))) * 4);
                float3 _22144 = (((((float3(_22106) + float3(0.5)) / _19748) * _19737) * 2.0) - _19737) - _19975;
                float _22154 = dot(_22144 * rsqrt(fast::max(dot(_22144, _22144), 1.0000000133514319600180897396058e-10)), _20075) + 1.0;
                int _22186 = _22123 + 3;
                float _22172 = ((_21084 * _19800.z) * ((0.25 * (_22154 * _22154)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_22186])[1u])).y > 0.5);
                int _22216 = _22123 + 1;
                int _22220 = _22123 + 2;
                float2 _22232 = float2(as_type<half2>(_1777._m0[_22123].y));
                float2 _22241 = float2(as_type<half2>(_1777._m0[_22216].x));
                float2 _22250 = float2(as_type<half2>(_1777._m0[_22216].w));
                float2 _22259 = float2(as_type<half2>(_1777._m0[_22220].z));
                float3 _22347 = (((((((float3(float2(as_type<half2>(_1777._m0[_22123].x)), _22232.x) * 0.2820949852466583251953125) + (float3(_22232.y, float2(as_type<half2>(_1777._m0[_22123].z))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_22123].w)), _22241.x) * _20158)) + (float3(_22241.y, float2(as_type<half2>(_1777._m0[_22216].y))) * _20161)) + (float3(float2(as_type<half2>(_1777._m0[_22216].z)), _22250.x) * _20169)) + (float3(_22250.y, float2(as_type<half2>(_1777._m0[_22220].x))) * _20175)) + (float3(float2(as_type<half2>(_1777._m0[_22220].y)), _22259.x) * _20183)) + (float3(_22259.y, float2(as_type<half2>(_1777._m0[_22220].w))) * _20189);
                float4 _19906 = ((_19867 + float4((_21809 + (float3(float2(as_type<half2>(_1777._m0[_21648].x)), float2(as_type<half2>(_1777._m0[_21648].y)).x) * _20203)) * _21634, _21634)) + float4((_22078 + (float3(float2(as_type<half2>(_1777._m0[_21917].x)), float2(as_type<half2>(_1777._m0[_21917].y)).x) * _20203)) * _21903, _21903)) + float4((_22347 + (float3(float2(as_type<half2>(_1777._m0[_22186].x)), float2(as_type<half2>(_1777._m0[_22186].y)).x) * _20203)) * _22172, _22172);
                float _19910 = _19906.w;
                float3 _26557;
                if (_19910 > 9.9999997473787516355514526367188e-06)
                {
                    _26557 = mix(_26313, (fast::max(_19906.xyz, float3(0.0)) / float3(_19910)) * _20046.z, float3(_26352));
                }
                else
                {
                    _26557 = _26313;
                }
                _26556 = _26557;
            }
            _26314 = _26313;
        }
        else
        {
            _26314 = _26309;
        }
        _26349 = _26314 * _25625;
    }
    else
    {
        _26349 = mix(mix(_26208, _25442, float3(_3371._m1.y)) + (((_3371._m5.xyz * _5589.xyz) * (float3(1.0) + in.m_4788.yzw)) * in.m_5092.z), _351._m7.xyz, float3(_26298));
    }
    float3 _26350;
    if (_351._m33.w > 0.5)
    {
        _26350 = _26349 / (float3(1.0) + _26349);
    }
    else
    {
        _26350 = _26349;
    }
    out.m_5734 = float4(_26350, ((in.m_4459.w * _3371._m0.w) * _24384.w) * in.m_4479.w);
    float2 _26351;
    do
    {
        if (in.m_5744.w <= 0.0)
        {
            _26351 = float2(0.0);
            break;
        }
        _26351 = ((in.m_5744.xy / float2(in.m_5744.w)) - (in.m_5743.xy / float2(in.m_5743.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5742 = _26351;
    return out;
}

