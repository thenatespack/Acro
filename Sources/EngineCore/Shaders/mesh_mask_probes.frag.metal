// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 29f67e83deb4de6a
// glsl-fnv1a64: 3f9e411b55f032e3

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

constant float3 _24410 = {};
constant float2 _24448 = {};
constant float4 _24463 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1848 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3083 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5728 [[color(0)]];
    float2 m_5736 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4060 [[user(locn0)]];
    float3 m_3440 [[user(locn1)]];
    float2 m_4426 [[user(locn2)]];
    float4 m_4459 [[user(locn3)]];
    float3 m_3473 [[user(locn4)]];
    float4 m_4792 [[user(locn5)]];
    float4 m_5737 [[user(locn6)]];
    float4 m_5738 [[user(locn7)]];
    float4 m_3445 [[user(locn8)]];
    float3 m_3580 [[user(locn11)]];
    float3 m_3582 [[user(locn12)]];
    float3 m_3584 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3369& _3371 [[buffer(2)]], constant _4051& _4053 [[buffer(3)]], constant _4085& _4087 [[buffer(4)]], constant _4093& _4095 [[buffer(5)]], constant _4186& _4188 [[buffer(6)]], constant _4207& _4209 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1775& _1777 [[buffer(21)]], const device _1468& _1470 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4450 [[texture(1)]], texture2d<float> _4871 [[texture(2)]], texture2d<float> _3836 [[texture(3)]], texture2d<float> _4373 [[texture(4)]], texture2d<float> _5581 [[texture(5)]], texture2d<float> _3026 [[texture(6)]], texture2d<float> _3127 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3028 [[sampler(1)]], sampler _3129 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4440 = float2(dot(_3371._m2.xy, in.m_4426) + _3371._m2.z, dot(_3371._m3.xy, in.m_4426) + _3371._m3.z);
    bool _4444 = _3371._m7.x > 0.0;
    float4 _24379;
    float3 _24397;
    float3 _24417;
    float2 _24436;
    float4 _24455;
    float2 _24480;
    float4 _24500;
    float2 _24527;
    float4 _24549;
    if (_4444)
    {
        float3 _5853 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * fast::normalize(in.m_3440));
        float3 _5859 = fast::max(abs(_5853) - float3(0.5), float3(0.0));
        float3 _5862 = _5859 * _5859;
        float3 _5874 = _5862 / float3(fast::max((_5862.x + _5862.y) + _5862.z, 9.9999999392252902907785028219223e-09));
        float3 _5877 = in.m_3473 * _3371._m7.x;
        float3 _5879 = dfdx(in.m_3473);
        float3 _5881 = _5879 * _3371._m7.x;
        float3 _5883 = dfdy(in.m_3473);
        float3 _5885 = _5883 * _3371._m7.x;
        bool _5944 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float2 _24367;
        if (_5944)
        {
            _24367 = _5877.yz;
        }
        else
        {
            _24367 = float2(_5877.z, -_5877.y);
        }
        float2 _5893 = _24367 + _3371._m7.zw;
        bool _5961 = _3371._m7.y > 1.5;
        float2 _24368;
        if (_5961)
        {
            _24368 = _5877.zx;
        }
        else
        {
            _24368 = _5877.xz;
        }
        float2 _5898 = _24368 + _3371._m7.zw;
        float2 _24369;
        if (_5944)
        {
            _24369 = _5877.yx;
        }
        else
        {
            _24369 = float2(_5877.x, -_5877.y);
        }
        float2 _5903 = _24369 + _3371._m7.zw;
        float2 _24370;
        if (_5944)
        {
            _24370 = _5881.yz;
        }
        else
        {
            _24370 = float2(_5881.z, -_5881.y);
        }
        float2 _24371;
        if (_5944)
        {
            _24371 = _5885.yz;
        }
        else
        {
            _24371 = float2(_5885.z, -_5885.y);
        }
        float4 _5914 = float4(_24370, _24371);
        float2 _24372;
        if (_5961)
        {
            _24372 = _5881.zx;
        }
        else
        {
            _24372 = _5881.xz;
        }
        float2 _24373;
        if (_5961)
        {
            _24373 = _5885.zx;
        }
        else
        {
            _24373 = _5885.xz;
        }
        float4 _5925 = float4(_24372, _24373);
        float2 _24374;
        if (_5944)
        {
            _24374 = _5881.yx;
        }
        else
        {
            _24374 = float2(_5881.x, -_5881.y);
        }
        float2 _24375;
        if (_5944)
        {
            _24375 = _5885.yx;
        }
        else
        {
            _24375 = float2(_5885.x, -_5885.y);
        }
        float4 _5936 = float4(_24374, _24375);
        float _6100 = _5874.x;
        float4 _24376;
        if (_6100 > 0.0)
        {
            _24376 = _4450.sample(_3028, _5893, gradient2d(_5914.xy, _5914.zw)) * _6100;
        }
        else
        {
            _24376 = float4(0.0);
        }
        float _6119 = _5874.y;
        float4 _24377;
        if (_6119 > 0.0)
        {
            _24377 = _24376 + (_4450.sample(_3028, _5898, gradient2d(_5925.xy, _5925.zw)) * _6119);
        }
        else
        {
            _24377 = _24376;
        }
        float _6138 = _5874.z;
        float4 _24378;
        if (_6138 > 0.0)
        {
            _24378 = _24377 + (_4450.sample(_3028, _5903, gradient2d(_5936.xy, _5936.zw)) * _6138);
        }
        else
        {
            _24378 = _24377;
        }
        _24549 = _5936;
        _24527 = _5903;
        _24500 = _5925;
        _24480 = _5898;
        _24455 = _5914;
        _24436 = _5893;
        _24417 = _5874;
        _24397 = _5853;
        _24379 = _24378;
    }
    else
    {
        _24549 = _24463;
        _24527 = _24448;
        _24500 = _24463;
        _24480 = _24448;
        _24455 = _24463;
        _24436 = _24448;
        _24417 = _24410;
        _24397 = _24410;
        _24379 = _4450.sample(_3028, _4440);
    }
    float3 _4468 = (in.m_4459.xyz * _3371._m0.xyz) * _24379.xyz;
    if ((_3371._m0.w * _24379.w) < _3371._m6.x)
    {
        discard_fragment();
    }
    float3 _24382;
    if (_3371._m1.x > 0.5)
    {
        float2 _4502 = floor(in.m_4060.xz * float2(0.5));
        _24382 = _4468 * ((mod(abs(_4502.x + _4502.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24382 = _4468;
    }
    float3 _24718;
    float _25298;
    float2 _25371;
    if (_3371._m3.w > 0.5)
    {
        float3 _6215;
        float2 _6222;
        float _24380;
        do
        {
            float3 _6186 = float4(_3371._m2.w, _3371._m3.w, 0.0, 0.0).xyy;
            float3 _6189 = floor(_6186 * float3(1.52587890625e-05));
            float3 _6194 = _6186 - (_6189 * 65536.0);
            float3 _6197 = floor(_6194 * float3(0.00390625));
            float3 _6205 = _6194 - (_6197 * 256.0);
            _6215 = (float3(_6205.x, _6197.x, _6189.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6222 = float2(_6205.y, _6197.y) * float2(0.0039215688593685626983642578125);
            float _6225 = _6189.y - 128.0;
            float _6231 = floor(_6225 * 0.03125) * 0.3333333432674407958984375;
            float3 _6237 = fast::normalize(in.m_3440);
            float _6241 = dot(_6237, in.m_3445.xyz);
            float _6253 = (_6241 / fast::max(length(in.m_3445.xyz - (_6237 * _6241)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6253) < (-2.0))
            {
                _24380 = 0.0;
                break;
            }
            float3 _6261 = in.m_3473 * (4.0 * exp2(mod(_6225, 32.0) * 0.3333333432674407958984375));
            float3 _6305 = floor(_6261);
            float3 _6308 = _6261 - _6305;
            float3 _6316 = (_6308 * _6308) * (float3(3.0) - (_6308 * 2.0));
            uint3 _6383 = uint3(int3(_6305));
            uint _6396 = (((_6383.x * 1597334677u) ^ (_6383.y * 3812015801u)) ^ (_6383.z * 2798796415u)) * 1597334677u;
            uint3 _6411 = uint3(int3(_6305 + float3(1.0, 0.0, 0.0)));
            uint _6424 = (((_6411.x * 1597334677u) ^ (_6411.y * 3812015801u)) ^ (_6411.z * 2798796415u)) * 1597334677u;
            float _6325 = _6316.x;
            uint3 _6439 = uint3(int3(_6305 + float3(0.0, 1.0, 0.0)));
            uint _6452 = (((_6439.x * 1597334677u) ^ (_6439.y * 3812015801u)) ^ (_6439.z * 2798796415u)) * 1597334677u;
            uint3 _6467 = uint3(int3(_6305 + float3(1.0, 1.0, 0.0)));
            uint _6480 = (((_6467.x * 1597334677u) ^ (_6467.y * 3812015801u)) ^ (_6467.z * 2798796415u)) * 1597334677u;
            float _6341 = _6316.y;
            uint3 _6495 = uint3(int3(_6305 + float3(0.0, 0.0, 1.0)));
            uint _6508 = (((_6495.x * 1597334677u) ^ (_6495.y * 3812015801u)) ^ (_6495.z * 2798796415u)) * 1597334677u;
            uint3 _6523 = uint3(int3(_6305 + float3(1.0, 0.0, 1.0)));
            uint _6536 = (((_6523.x * 1597334677u) ^ (_6523.y * 3812015801u)) ^ (_6523.z * 2798796415u)) * 1597334677u;
            uint3 _6551 = uint3(int3(_6305 + float3(0.0, 1.0, 1.0)));
            uint _6564 = (((_6551.x * 1597334677u) ^ (_6551.y * 3812015801u)) ^ (_6551.z * 2798796415u)) * 1597334677u;
            uint3 _6579 = uint3(int3(_6305 + float3(1.0)));
            uint _6592 = (((_6579.x * 1597334677u) ^ (_6579.y * 3812015801u)) ^ (_6579.z * 2798796415u)) * 1597334677u;
            float3 _6267 = (_6261 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6618 = floor(_6267);
            float3 _6621 = _6267 - _6618;
            float3 _6629 = (_6621 * _6621) * (float3(3.0) - (_6621 * 2.0));
            uint3 _6696 = uint3(int3(_6618));
            uint _6709 = (((_6696.x * 1597334677u) ^ (_6696.y * 3812015801u)) ^ (_6696.z * 2798796415u)) * 1597334677u;
            uint3 _6724 = uint3(int3(_6618 + float3(1.0, 0.0, 0.0)));
            uint _6737 = (((_6724.x * 1597334677u) ^ (_6724.y * 3812015801u)) ^ (_6724.z * 2798796415u)) * 1597334677u;
            float _6638 = _6629.x;
            uint3 _6752 = uint3(int3(_6618 + float3(0.0, 1.0, 0.0)));
            uint _6765 = (((_6752.x * 1597334677u) ^ (_6752.y * 3812015801u)) ^ (_6752.z * 2798796415u)) * 1597334677u;
            uint3 _6780 = uint3(int3(_6618 + float3(1.0, 1.0, 0.0)));
            uint _6793 = (((_6780.x * 1597334677u) ^ (_6780.y * 3812015801u)) ^ (_6780.z * 2798796415u)) * 1597334677u;
            float _6654 = _6629.y;
            uint3 _6808 = uint3(int3(_6618 + float3(0.0, 0.0, 1.0)));
            uint _6821 = (((_6808.x * 1597334677u) ^ (_6808.y * 3812015801u)) ^ (_6808.z * 2798796415u)) * 1597334677u;
            uint3 _6836 = uint3(int3(_6618 + float3(1.0, 0.0, 1.0)));
            uint _6849 = (((_6836.x * 1597334677u) ^ (_6836.y * 3812015801u)) ^ (_6836.z * 2798796415u)) * 1597334677u;
            uint3 _6864 = uint3(int3(_6618 + float3(0.0, 1.0, 1.0)));
            uint _6877 = (((_6864.x * 1597334677u) ^ (_6864.y * 3812015801u)) ^ (_6864.z * 2798796415u)) * 1597334677u;
            uint3 _6892 = uint3(int3(_6618 + float3(1.0)));
            uint _6905 = (((_6892.x * 1597334677u) ^ (_6892.y * 3812015801u)) ^ (_6892.z * 2798796415u)) * 1597334677u;
            float _6272 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6231);
            float _6276 = ((mix(mix(mix(float((_6396 ^ (_6396 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6424 ^ (_6424 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6325), mix(float((_6452 ^ (_6452 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6480 ^ (_6480 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6325), _6341), mix(mix(float((_6508 ^ (_6508 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6536 ^ (_6536 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6325), mix(float((_6564 ^ (_6564 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6592 ^ (_6592 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6325), _6341), _6316.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6709 ^ (_6709 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6737 ^ (_6737 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6638), mix(float((_6765 ^ (_6765 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6793 ^ (_6793 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6638), _6654), mix(mix(float((_6821 ^ (_6821 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6849 ^ (_6849 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6638), mix(float((_6877 ^ (_6877 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6905 ^ (_6905 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6638), _6654), _6629.z) * 0.3499999940395355224609375)) - 0.5;
            _24380 = smoothstep(-_6272, _6272, (_6253 + (-24.450000762939453125)) + (_6276 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6231)));
            break;
        } while(false);
        _25371 = _6222;
        _25298 = _24380;
        _24718 = mix(_24382, (in.m_4459.xyz * _6215) * mix(float3(1.0), _24379.xyz * 2.0, float3(0.5)), float3(_24380));
    }
    else
    {
        _25371 = float2(0.0);
        _25298 = 0.0;
        _24718 = _24382;
    }
    float3 _4544 = fast::normalize(in.m_3440);
    bool _4548 = _3371._m6.w < (-0.5);
    float3 _24386;
    float3 _24394;
    float4 _25182;
    if (_4548)
    {
        float4 _4558 = _4373.sample(_3028, in.m_4426);
        float3 _4568 = in.m_3445.xyz - (_4544 * dot(_4544, in.m_3445.xyz));
        float3 _24385;
        if (dot(_4568, _4568) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4576 = fast::normalize(_4568);
            _24385 = fast::normalize(((_4576 * ((_4558.x * 2.0) - 1.0)) + ((cross(_4544, _4576) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * ((_4558.y * 2.0) - 1.0))) + (_4544 * ((_4558.z * 2.0) - 1.0)));
        }
        else
        {
            _24385 = _4544;
        }
        float3 _24412;
        if (_4444)
        {
            _24412 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * _24385);
        }
        else
        {
            _24412 = _24397;
        }
        _25182 = _4558;
        _24394 = _24412;
        _24386 = _24385;
    }
    else
    {
        _25182 = float4(0.5, 0.5, 1.0, 1.0);
        _24394 = _24397;
        _24386 = _4544;
    }
    bool _4632 = _3371._m6.y > 0.5;
    float3 _24572;
    if (_4632 && _4444)
    {
        bool _6952 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float3 _6955 = sign(_24394 + float3(9.9999999747524270787835121154785e-07));
        float3 _24518;
        if (_24417.x > 0.0)
        {
            bool3 _6961 = bool3(_6952);
            float3 _6962 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6961);
            float3 _6965 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6961);
            float3 _6970 = float3(_6955.x, 0.0, 0.0);
            float4 _7083 = _3836.sample(_3028, _24436, gradient2d(_24455.xy, _24455.zw));
            float3 _24468;
            if (_3371._m6.z > 0.5)
            {
                float2 _24467;
                if (_3371._m6.z > 1.5)
                {
                    _24467 = _7083.xw;
                }
                else
                {
                    _24467 = _7083.xy;
                }
                float2 _7145 = (_24467 * 2.0) - float2(1.0);
                _24468 = float3(_7145, sqrt(fast::clamp(1.0 - dot(_7145, _7145), 0.0, 1.0)));
            }
            else
            {
                _24468 = (_7083.xyz * 2.0) - float3(1.0);
            }
            float2 _7167 = _24468.xy * _3371._m4.z;
            float3 _22911 = _24468;
            _22911.x = _7167.x;
            _22911.y = _7167.y;
            float3 _7095 = float3(dot(_24394, _6962), dot(_24394, _6965), dot(_24394, _6970)) + float3(0.0, 0.0, 1.0);
            float3 _7097 = _22911 * float3(-1.0, -1.0, 1.0);
            float3 _7108 = ((_7095 * dot(_7095, _7097)) / float3(_7095.z)) - _7097;
            _24518 = (((_6962 * _7108.x) + (_6965 * _7108.y)) + (_6970 * _7108.z)) * _24417.x;
        }
        else
        {
            _24518 = float3(0.0);
        }
        float3 _24567;
        if (_24417.y > 0.0)
        {
            bool3 _6986 = bool3(_3371._m7.y > 1.5);
            float3 _6987 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6986);
            float3 _6991 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6986);
            float3 _6996 = float3(0.0, _6955.y, 0.0);
            float4 _7188 = _3836.sample(_3028, _24480, gradient2d(_24500.xy, _24500.zw));
            float3 _24512;
            if (_3371._m6.z > 0.5)
            {
                float2 _24511;
                if (_3371._m6.z > 1.5)
                {
                    _24511 = _7188.xw;
                }
                else
                {
                    _24511 = _7188.xy;
                }
                float2 _7250 = (_24511 * 2.0) - float2(1.0);
                _24512 = float3(_7250, sqrt(fast::clamp(1.0 - dot(_7250, _7250), 0.0, 1.0)));
            }
            else
            {
                _24512 = (_7188.xyz * 2.0) - float3(1.0);
            }
            float2 _7272 = _24512.xy * _3371._m4.z;
            float3 _22922 = _24512;
            _22922.x = _7272.x;
            _22922.y = _7272.y;
            float3 _7200 = float3(dot(_24394, _6987), dot(_24394, _6991), dot(_24394, _6996)) + float3(0.0, 0.0, 1.0);
            float3 _7202 = _22922 * float3(-1.0, -1.0, 1.0);
            float3 _7213 = ((_7200 * dot(_7200, _7202)) / float3(_7200.z)) - _7202;
            _24567 = _24518 + ((((_6987 * _7213.x) + (_6991 * _7213.y)) + (_6996 * _7213.z)) * _24417.y);
        }
        else
        {
            _24567 = _24518;
        }
        float3 _24568;
        if (_24417.z > 0.0)
        {
            bool3 _7011 = bool3(_6952);
            float3 _7012 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7011);
            float3 _7015 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7011);
            float3 _7020 = float3(0.0, 0.0, _6955.z);
            float4 _7293 = _3836.sample(_3028, _24527, gradient2d(_24549.xy, _24549.zw));
            float3 _24561;
            if (_3371._m6.z > 0.5)
            {
                float2 _24560;
                if (_3371._m6.z > 1.5)
                {
                    _24560 = _7293.xw;
                }
                else
                {
                    _24560 = _7293.xy;
                }
                float2 _7355 = (_24560 * 2.0) - float2(1.0);
                _24561 = float3(_7355, sqrt(fast::clamp(1.0 - dot(_7355, _7355), 0.0, 1.0)));
            }
            else
            {
                _24561 = (_7293.xyz * 2.0) - float3(1.0);
            }
            float2 _7377 = _24561.xy * _3371._m4.z;
            float3 _22933 = _24561;
            _22933.x = _7377.x;
            _22933.y = _7377.y;
            float3 _7305 = float3(dot(_24394, _7012), dot(_24394, _7015), dot(_24394, _7020)) + float3(0.0, 0.0, 1.0);
            float3 _7307 = _22933 * float3(-1.0, -1.0, 1.0);
            float3 _7318 = ((_7305 * dot(_7305, _7307)) / float3(_7305.z)) - _7307;
            _24568 = _24567 + ((((_7012 * _7318.x) + (_7015 * _7318.y)) + (_7020 * _7318.z)) * _24417.z);
        }
        else
        {
            _24568 = _24567;
        }
        float3 _7041 = cross(in.m_3580, in.m_3582);
        _24572 = fast::normalize((float3x3(cross(in.m_3582, in.m_3584), cross(in.m_3584, in.m_3580), _7041) * _24568) * ((dot(_7041, in.m_3584) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24573;
        if (_4632)
        {
            float3 _4653 = in.m_3445.xyz - (_24386 * dot(_24386, in.m_3445.xyz));
            float3 _24574;
            if (dot(_4653, _4653) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4661 = fast::normalize(_4653);
                float4 _4676 = _3836.sample(_3028, _4440);
                float3 _24389;
                if (_3371._m6.z > 0.5)
                {
                    float2 _24388;
                    if (_3371._m6.z > 1.5)
                    {
                        _24388 = _4676.xw;
                    }
                    else
                    {
                        _24388 = _4676.xy;
                    }
                    float2 _4697 = (_24388 * 2.0) - float2(1.0);
                    _24389 = float3(_4697, sqrt(fast::clamp(1.0 - dot(_4697, _4697), 0.0, 1.0)));
                }
                else
                {
                    _24389 = (_4676.xyz * 2.0) - float3(1.0);
                }
                float2 _4719 = _24389.xy * _3371._m4.z;
                _24574 = fast::normalize(((_4661 * _4719.x) + ((cross(_24386, _4661) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * _4719.y)) + (_24386 * _24389.z));
            }
            else
            {
                _24574 = _24386;
            }
            _24573 = _24574;
        }
        else
        {
            _24573 = _24386;
        }
        _24572 = _24573;
    }
    bool _4742 = _3371._m5.w > 0.5;
    float _24569;
    if (_4742)
    {
        _24569 = fast::clamp(_3371._m1.z, 0.0, 1.0);
    }
    else
    {
        _24569 = 0.0;
    }
    bool _4760;
    if (_4742)
    {
        _4760 = !gl_FrontFacing;
    }
    else
    {
        _4760 = _4742;
    }
    float3 _25456;
    if (_4760 && (_24569 <= 0.0))
    {
        _25456 = -_24572;
    }
    else
    {
        _25456 = _24572;
    }
    float3 _4772 = fast::normalize(_351._m4.xyz);
    float3 _4778 = _351._m6.xyz - in.m_4060;
    float3 _4779 = fast::normalize(_4778);
    float3 _4784 = fast::normalize(_4772 + _4779);
    float3 _4790 = _4544 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4795 = in.m_4792.x > 0.5;
    float3 _25437;
    float _25517;
    if ((_351._m5.w > 0.5) && _4795)
    {
        float _7419;
        float _24652;
        float3 _24653;
        do
        {
            int _7411 = int(_351._m21.x);
            _7419 = dot(_351._m20.xyz, in.m_4060) + _351._m20.w;
            int _24575;
            _24575 = 0;
            for (;;)
            {
                bool _7425 = _24575 < (_7411 - 1);
                bool _7433;
                if (_7425)
                {
                    _7433 = _7419 > _351._m16[_24575];
                }
                else
                {
                    _7433 = _7425;
                }
                if (_7433)
                {
                    _24575++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7419 > _351._m16[_24575])
            {
                _24653 = float3(1.0);
                _24652 = 1.0;
                break;
            }
            float _7554;
            bool _7555;
            float _7451 = dot(_4790, _4772);
            float _7457 = sqrt(fast::max(1.0 - (_7451 * _7451), 0.0));
            float _24577;
            do
            {
                _7554 = _351._m25.z;
                _7555 = _7554 <= 0.0;
                if (_7555)
                {
                    _24577 = _351._m22.z;
                    break;
                }
                _24577 = fast::max(_351._m25.w * (length(float3(_351._m14[_24575][0].x, _351._m14[_24575][1].x, _351._m14[_24575][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24595;
            do
            {
                float4 _7612 = _351._m14[_24575] * float4(in.m_4060 + (_4790 * (_351._m18[_24575] * (1.0 + (_24577 * _7457)))), 1.0);
                float _7615 = _7612.x;
                bool _7616 = _7615 < 0.0;
                bool _7623;
                if (!_7616)
                {
                    _7623 = _7615 > 1.0;
                }
                else
                {
                    _7623 = _7616;
                }
                bool _7630;
                if (!_7623)
                {
                    _7630 = _7612.y < 0.0;
                }
                else
                {
                    _7630 = _7623;
                }
                bool _7637;
                if (!_7630)
                {
                    _7637 = _7612.y > 1.0;
                }
                else
                {
                    _7637 = _7630;
                }
                if (_7637)
                {
                    _24595 = 1.0;
                    break;
                }
                float2 _7650 = float2(float(_24575 & 1), float(_24575 >> 1)) * _351._m23.xy;
                float _7657 = fast::min(_7612.z, 1.0) - _351._m19[_24575];
                float2 _7680 = _7650 + (_7612.xy * _351._m23.xy);
                float2 _7693 = _351._m22.xy * 0.5;
                float4 _7706 = float4(_7650 + _7693, (_7650 + _351._m23.xy) - _7693);
                float _24593;
                do
                {
                    int _7723 = int(_7554);
                    if (_7723 > 0)
                    {
                        float2 _7757 = _351._m22.xy * _24577;
                        float _7759 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7767 = 1.0 / float(_7723);
                        float _24591;
                        float _24592;
                        float2 _24594;
                        _24594 = float2(cos(_7759), sin(_7759));
                        _24592 = 0.0;
                        _24591 = 0.0;
                        for (int _24590 = 0; _24590 < _7723; )
                        {
                            float _7778 = (float(_24590) + 0.5) * _7767;
                            float _7785 = 1.0 - (0.5 * _7778);
                            float2 _7795 = fast::clamp(_7680 + ((_24594 * sqrt(_7778)) * _7757), _7706.xy, _7706.zw);
                            _24594 = float2((_24594.x * (-0.7373688220977783203125)) - (_24594.y * 0.675490319728851318359375), (_24594.x * 0.675490319728851318359375) + (_24594.y * (-0.7373688220977783203125)));
                            _24592 += _7785;
                            _24591 += (_7785 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7795, _7657).xy, _7657));
                            _24590++;
                            continue;
                        }
                        _24593 = _24591 / _24592;
                        break;
                    }
                    float _24589;
                    do
                    {
                        int _7871 = int(_351._m22.z);
                        if (_7871 <= 0)
                        {
                            _24589 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7680, _7706.xy, _7706.zw), _7657).xy, _7657);
                            break;
                        }
                        float2 _7894 = (_7680 / _351._m22.xy) + float2(0.5);
                        float2 _7895 = floor(_7894);
                        float2 _7900 = _7894 - _7895;
                        float2 _7903 = _7895 - float2(0.5);
                        bool _7907 = _7871 == 1;
                        spvUnsafeArray<float2, 3> _7855;
                        spvUnsafeArray<float2, 3> _7856;
                        if (_7907)
                        {
                            float2 _7910 = _7900 * 2.0;
                            _7855[0] = float2(3.0) - _7910;
                            _7855[1] = float2(1.0) + _7910;
                            _7856[0] = ((float2(2.0) - _7900) / _7855[0]) - float2(1.0);
                            _7856[1] = (_7900 / _7855[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7937 = _7900 * 3.0;
                            _7855[0] = float2(4.0) - _7937;
                            _7855[1] = float2(7.0);
                            _7855[2] = float2(1.0) + _7937;
                            _7856[0] = ((float2(3.0) - (_7900 * 2.0)) / _7855[0]) - float2(2.0);
                            _7856[1] = (float2(3.0) + _7900) / _7855[1];
                            _7856[2] = (_7900 / _7855[2]) + float2(2.0);
                        }
                        int _26850 = _7907 ? 2 : 3;
                        int _24579;
                        float _24582;
                        _24582 = 0.0;
                        _24579 = 0;
                        float _24588;
                        for (; _24579 < _26850; _24582 = _24588, _24579++)
                        {
                            _24588 = _24582;
                            for (int _24585 = 0; _24585 < _26850; )
                            {
                                float2 _7999 = fast::clamp(_351._m22.xy * (_7903 + float2(_7856[_24585].x, _7856[_24579].y)), _7706.xy, _7706.zw);
                                _24588 += ((_7855[_24585].x * _7855[_24579].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7999, _7657).xy, _7657));
                                _24585++;
                                continue;
                            }
                        }
                        _24589 = _24582 * (_7907 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24593 = _24589;
                    break;
                } while(false);
                _24595 = _24593;
                break;
            } while(false);
            float3 _24647;
            float _24650;
            if (_7419 > _351._m17[_24575])
            {
                float _7493 = (_7419 - _351._m17[_24575]) / (_351._m16[_24575] - _351._m17[_24575]);
                int _7495 = _24575 + 1;
                float3 _24648;
                float _24651;
                if (_7495 < _7411)
                {
                    float _24606;
                    do
                    {
                        if (_7555)
                        {
                            _24606 = _351._m22.z;
                            break;
                        }
                        _24606 = fast::max(_351._m25.w * (length(float3(_351._m14[_7495][0].x, _351._m14[_7495][1].x, _351._m14[_7495][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24625;
                    do
                    {
                        float4 _8098 = _351._m14[_7495] * float4(in.m_4060 + (_4790 * (_351._m18[_7495] * (1.0 + (_24606 * _7457)))), 1.0);
                        float _8101 = _8098.x;
                        bool _8102 = _8101 < 0.0;
                        bool _8109;
                        if (!_8102)
                        {
                            _8109 = _8101 > 1.0;
                        }
                        else
                        {
                            _8109 = _8102;
                        }
                        bool _8116;
                        if (!_8109)
                        {
                            _8116 = _8098.y < 0.0;
                        }
                        else
                        {
                            _8116 = _8109;
                        }
                        bool _8123;
                        if (!_8116)
                        {
                            _8123 = _8098.y > 1.0;
                        }
                        else
                        {
                            _8123 = _8116;
                        }
                        if (_8123)
                        {
                            _24625 = 1.0;
                            break;
                        }
                        float2 _8136 = float2(float(_7495 & 1), float(_7495 >> 1)) * _351._m23.xy;
                        float _8143 = fast::min(_8098.z, 1.0) - _351._m19[_7495];
                        float2 _8166 = _8136 + (_8098.xy * _351._m23.xy);
                        float2 _8179 = _351._m22.xy * 0.5;
                        float4 _8192 = float4(_8136 + _8179, (_8136 + _351._m23.xy) - _8179);
                        float _24623;
                        do
                        {
                            int _8209 = int(_7554);
                            if (_8209 > 0)
                            {
                                float2 _8243 = _351._m22.xy * _24606;
                                float _8245 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8253 = 1.0 / float(_8209);
                                float _24621;
                                float _24622;
                                float2 _24624;
                                _24624 = float2(cos(_8245), sin(_8245));
                                _24622 = 0.0;
                                _24621 = 0.0;
                                for (int _24620 = 0; _24620 < _8209; )
                                {
                                    float _8264 = (float(_24620) + 0.5) * _8253;
                                    float _8271 = 1.0 - (0.5 * _8264);
                                    float2 _8281 = fast::clamp(_8166 + ((_24624 * sqrt(_8264)) * _8243), _8192.xy, _8192.zw);
                                    _24624 = float2((_24624.x * (-0.7373688220977783203125)) - (_24624.y * 0.675490319728851318359375), (_24624.x * 0.675490319728851318359375) + (_24624.y * (-0.7373688220977783203125)));
                                    _24622 += _8271;
                                    _24621 += (_8271 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8281, _8143).xy, _8143));
                                    _24620++;
                                    continue;
                                }
                                _24623 = _24621 / _24622;
                                break;
                            }
                            float _24619;
                            do
                            {
                                int _8357 = int(_351._m22.z);
                                if (_8357 <= 0)
                                {
                                    _24619 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8166, _8192.xy, _8192.zw), _8143).xy, _8143);
                                    break;
                                }
                                float2 _8380 = (_8166 / _351._m22.xy) + float2(0.5);
                                float2 _8381 = floor(_8380);
                                float2 _8386 = _8380 - _8381;
                                float2 _8389 = _8381 - float2(0.5);
                                bool _8393 = _8357 == 1;
                                spvUnsafeArray<float2, 3> _8341;
                                spvUnsafeArray<float2, 3> _8342;
                                if (_8393)
                                {
                                    float2 _8396 = _8386 * 2.0;
                                    _8341[0] = float2(3.0) - _8396;
                                    _8341[1] = float2(1.0) + _8396;
                                    _8342[0] = ((float2(2.0) - _8386) / _8341[0]) - float2(1.0);
                                    _8342[1] = (_8386 / _8341[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8423 = _8386 * 3.0;
                                    _8341[0] = float2(4.0) - _8423;
                                    _8341[1] = float2(7.0);
                                    _8341[2] = float2(1.0) + _8423;
                                    _8342[0] = ((float2(3.0) - (_8386 * 2.0)) / _8341[0]) - float2(2.0);
                                    _8342[1] = (float2(3.0) + _8386) / _8341[1];
                                    _8342[2] = (_8386 / _8341[2]) + float2(2.0);
                                }
                                int _26852 = _8393 ? 2 : 3;
                                int _24609;
                                float _24612;
                                _24612 = 0.0;
                                _24609 = 0;
                                float _24618;
                                for (; _24609 < _26852; _24612 = _24618, _24609++)
                                {
                                    _24618 = _24612;
                                    for (int _24615 = 0; _24615 < _26852; )
                                    {
                                        float2 _8485 = fast::clamp(_351._m22.xy * (_8389 + float2(_8342[_24615].x, _8342[_24609].y)), _8192.xy, _8192.zw);
                                        _24618 += ((_8341[_24615].x * _8341[_24609].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8485, _8143).xy, _8143));
                                        _24615++;
                                        continue;
                                    }
                                }
                                _24619 = _24612 * (_8393 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24623 = _24619;
                            break;
                        } while(false);
                        _24625 = _24623;
                        break;
                    } while(false);
                    _24651 = mix(_24595, _24625, _7493);
                    _24648 = mix(_955[_24575], _955[_7495], float3(_7493));
                }
                else
                {
                    _24651 = mix(_24595, 1.0, _7493);
                    _24648 = _955[_24575];
                }
                _24650 = _24651;
                _24647 = _24648;
            }
            else
            {
                _24650 = _24595;
                _24647 = _955[_24575];
            }
            _24653 = select(float3(1.0), _24647, bool3(_351._m22.w > 0.5));
            _24652 = _24650;
            break;
        } while(false);
        float _25518;
        if (_24652 > 0.0)
        {
            float _24698;
            do
            {
                float _8542 = smoothstep(0.0, 0.100000001490116119384765625, dot(_4790, _4772));
                if ((_351._m21.y < 0.5) || (_8542 <= 0.0))
                {
                    _24698 = 1.0;
                    break;
                }
                int _8553 = int(_351._m24.w);
                int2 _8556 = int2(gl_FragCoord.xy);
                float2 _8563 = float2(_8556) / float2(float(1 << _8553));
                int2 _8567 = _8556 >> int2(_8553);
                int _8570 = int(_351._m21.y);
                float _8581 = (0.00999999977648258209228515625 * _7419) + 0.00200000009499490261077880859375;
                float _24682;
                float _24683;
                _24683 = 0.0;
                _24682 = 0.0;
                float _24689;
                float _24693;
                for (int _24681 = -1; _24681 <= 1; _24683 = _24689, _24682 = _24693, _24681++)
                {
                    _24693 = _24682;
                    _24689 = _24683;
                    float _26675;
                    float _26676;
                    for (int _24684 = -1; _24684 <= 1; _24693 = _26676, _24689 = _26675, _24684++)
                    {
                        int2 _8596 = _8567 + int2(_24684, _24681);
                        int _8598 = _8596.x;
                        bool _8599 = _8598 < 0;
                        bool _8606;
                        if (!_8599)
                        {
                            _8606 = _8596.y < 0;
                        }
                        else
                        {
                            _8606 = _8599;
                        }
                        bool _8614;
                        if (!_8606)
                        {
                            _8614 = _8598 >= _8570;
                        }
                        else
                        {
                            _8614 = _8606;
                        }
                        if (_8614)
                        {
                            _26676 = _24693;
                            _26675 = _24689;
                            continue;
                        }
                        float2 _8623 = fast::max(float2(1.5) - abs(_8563 - float2(_8596)), float2(0.0));
                        float _8628 = _8623.x * _8623.y;
                        int _8635 = (_8596.y * _8570) + _8598;
                        bool _8639 = _8628 <= 0.0;
                        bool _8651;
                        if (!_8639)
                        {
                            _8651 = abs(as_type<float>(_1470._m0[_8635] & 4294967040u) - _7419) > _8581;
                        }
                        else
                        {
                            _8651 = _8639;
                        }
                        if (_8651)
                        {
                            _26676 = _24693;
                            _26675 = _24689;
                            continue;
                        }
                        _26676 = _24693 + _8628;
                        _26675 = _24689 + (_8628 * float(_1470._m0[_8635] & 255u));
                    }
                }
                if (_24682 <= 0.0)
                {
                    _24698 = 1.0;
                    break;
                }
                _24698 = mix(1.0, _24683 / (255.0 * _24682), _8542);
                break;
            } while(false);
            _25518 = _24652 * _24698;
        }
        else
        {
            _25518 = _24652;
        }
        _25517 = _25518;
        _25437 = _24718 * _24653;
    }
    else
    {
        _25517 = 1.0;
        _25437 = _24718;
    }
    float3 _4834 = _351._m5.xyz * _351._m4.w;
    bool _4838 = _3371._m6.w > 0.5;
    float _25129;
    if (_4838)
    {
        _25129 = 1.0;
    }
    else
    {
        float4 _25128;
        if (_4444)
        {
            float4 _25024;
            if (_24417.x > 0.0)
            {
                _25024 = _4373.sample(_3028, _24436, gradient2d(_24455.xy, _24455.zw)) * _24417.x;
            }
            else
            {
                _25024 = float4(0.0);
            }
            float4 _25126;
            if (_24417.y > 0.0)
            {
                _25126 = _25024 + (_4373.sample(_3028, _24480, gradient2d(_24500.xy, _24500.zw)) * _24417.y);
            }
            else
            {
                _25126 = _25024;
            }
            float4 _25127;
            if (_24417.z > 0.0)
            {
                _25127 = _25126 + (_4373.sample(_3028, _24527, gradient2d(_24549.xy, _24549.zw)) * _24417.z);
            }
            else
            {
                _25127 = _25126;
            }
            _25128 = _25127;
        }
        else
        {
            _25128 = _4373.sample(_3028, _4440);
        }
        _25129 = 1.0 + (_3371._m4.w * (_25128.x - 1.0));
    }
    float _25235;
    if (_4548)
    {
        float4 _25168;
        if (_4444)
        {
            float4 _25154;
            if (_24417.x > 0.0)
            {
                _25154 = _4871.sample(_3028, _24436, gradient2d(_24455.xy, _24455.zw)) * _24417.x;
            }
            else
            {
                _25154 = float4(0.0);
            }
            float4 _25166;
            if (_24417.y > 0.0)
            {
                _25166 = _25154 + (_4871.sample(_3028, _24480, gradient2d(_24500.xy, _24500.zw)) * _24417.y);
            }
            else
            {
                _25166 = _25154;
            }
            float4 _25167;
            if (_24417.z > 0.0)
            {
                _25167 = _25166 + (_4871.sample(_3028, _24527, gradient2d(_24549.xy, _24549.zw)) * _24417.z);
            }
            else
            {
                _25167 = _25166;
            }
            _25168 = _25167;
        }
        else
        {
            _25168 = _4871.sample(_3028, _4440);
        }
        _25235 = (1.0 + (_3371._m4.w * (_25168.x - 1.0))) * _25182.w;
    }
    else
    {
        _25235 = _25129;
    }
    float _4890 = abs(in.m_3445.w);
    float _25620;
    if (_4890 > 0.0)
    {
        _25620 = _25235 * fast::min(_4890, 1.0);
    }
    else
    {
        _25620 = _25235;
    }
    float3 _26203;
    if (!_4742)
    {
        float _4906 = dot(_25456, _4772);
        bool _4931 = _351._m29.x > 0.5;
        float3 _26178;
        if (_4931)
        {
            float _8864 = (_351._m29.z * _25456.x) - (_351._m29.w * _25456.z);
            float _8877 = (_351._m29.w * _25456.x) + (_351._m29.z * _25456.z);
            float _8895 = 1.09254801273345947265625 * _8864;
            spvUnsafeArray<float, 9> _22810 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25456.y, 0.48860299587249755859375 * _8877, 0.48860299587249755859375 * _8864, _8895 * _25456.y, (1.09254801273345947265625 * _25456.y) * _8877, 0.3153919875621795654296875 * (((3.0 * _8877) * _8877) - 1.0), _8895 * _8877, 0.546274006366729736328125 * ((_8864 * _8864) - (_25456.y * _25456.y)) });
            spvUnsafeArray<float, 9> _8809 = _22810;
            float3 _26177;
            _26177 = float3(0.0);
            for (int _26176 = 0; _26176 < 9; )
            {
                _26177 += (_3026.read(uint2((int2(496, 256) + int2(_26176, 0))), 0).xyz * _8809[_26176]);
                _26176++;
                continue;
            }
            _26178 = fast::max(_26177, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26178 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25456.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4956 = (_25437 * ((_26178 * _25620) + ((_4834 * fast::max(_4906, 0.0)) * _25517))) + ((_4834 * ((powr(fast::max(dot(_25456, _4784), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _4906))) * _25517);
        float3 _26205;
        if (_351._m34.y > 0.5)
        {
            float3 _26189;
            if (_4931)
            {
                float _9010 = (_351._m29.z * _25456.x) - (_351._m29.w * _25456.z);
                float _9023 = (_351._m29.w * _25456.x) + (_351._m29.z * _25456.z);
                float _9041 = 1.09254801273345947265625 * _9010;
                spvUnsafeArray<float, 9> _22791 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25456.y, 0.48860299587249755859375 * _9023, 0.48860299587249755859375 * _9010, _9041 * _25456.y, (1.09254801273345947265625 * _25456.y) * _9023, 0.3153919875621795654296875 * (((3.0 * _9023) * _9023) - 1.0), _9041 * _9023, 0.546274006366729736328125 * ((_9010 * _9010) - (_25456.y * _25456.y)) });
                spvUnsafeArray<float, 9> _8955 = _22791;
                float3 _26188;
                _26188 = float3(0.0);
                for (int _26187 = 0; _26187 < 9; )
                {
                    _26188 += (_3026.read(uint2((int2(496, 256) + int2(_26187, 0))), 0).xyz * _8955[_26187]);
                    _26187++;
                    continue;
                }
                _26189 = fast::max(_26188, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26189 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25456.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9218 = int(_351._m34.y);
            int _9221 = int(_351._m34.x);
            float3 _26195;
            _26195 = _26189;
            float3 _26707;
            for (int _26194 = 0; _26194 < _9218; _26195 = _26707, _26194++)
            {
                int _9233 = 8 * (_9221 + _26194);
                float4 _9442 = as_type<float4>(_1777._m0[_9233 + 3]);
                float4 _9486 = as_type<float4>(_1777._m0[_9233]);
                float4 _9492 = as_type<float4>(_1777._m0[_9233 + 1]);
                float4 _9498 = as_type<float4>(_1777._m0[_9233 + 2]);
                float3 _9460 = _9486.xyz;
                float _9464 = _9486.w;
                float3 _9467 = _9492.xyz;
                float _9471 = _9492.w;
                float3 _9474 = _9498.xyz;
                float _9478 = _9498.w;
                float3 _9480 = float3(dot(_9460, in.m_4060) + _9464, dot(_9467, in.m_4060) + _9471, dot(_9474, in.m_4060) + _9478);
                float3 _9242 = _9442.xyz;
                float _9244 = _9442.w;
                float _26664;
                do
                {
                    float3 _9510 = _9242 - abs(_9480);
                    float _9518 = fast::min(_9510.x, fast::min(_9510.y, _9510.z));
                    if (_9518 <= 0.0)
                    {
                        _26664 = 0.0;
                        break;
                    }
                    if (_9244 <= 0.0)
                    {
                        _26664 = 1.0;
                        break;
                    }
                    float _9530 = fast::min(_9518 / _9244, 1.0);
                    _26664 = (_9530 * _9530) * (3.0 - (2.0 * _9530));
                    break;
                } while(false);
                if (_26664 <= 0.0)
                {
                    _26707 = _26195;
                    continue;
                }
                float3 _9253 = as_type<float4>(_1777._m0[_9233 + 4]).xyz;
                float4 _9551 = as_type<float4>(_1777._m0[_9233 + 5]);
                int _9557 = int(((device uint*)&_1777._m0[_9233 + 6])[0u]);
                float _9567 = dot(_9460, _25456);
                float _9573 = dot(_9467, _25456);
                float _9579 = dot(_9474, _25456);
                float3 _9580 = float3(_9567, _9573, _9579);
                float3 _9273 = (in.m_4060 + (_25456 * _9551.x)) + (_4779 * _9551.y);
                float3 _9292 = fast::clamp((((float3(dot(_9460, _9273) + _9464, dot(_9467, _9273) + _9471, dot(_9474, _9273) + _9478) + _9242) / fast::max(_9242 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9253) - float3(0.5), float3(0.0), _9253 - float3(1.0));
                int3 _9294 = int3(_9253);
                int3 _9301 = min(int3(_9292), max((_9294 - int3(2)), int3(0)));
                float3 _9305 = _9292 - float3(_9301);
                float _9660 = 0.48860299587249755859375 * _9573;
                float _9663 = 0.48860299587249755859375 * _9579;
                float _9666 = 0.48860299587249755859375 * _9567;
                float _9671 = 1.09254801273345947265625 * _9567;
                float _9674 = _9671 * _9573;
                float _9680 = (1.09254801273345947265625 * _9573) * _9579;
                float _9688 = 0.3153919875621795654296875 * (((3.0 * _9579) * _9579) - 1.0);
                float _9694 = _9671 * _9579;
                float _9708 = 0.546274006366729736328125 * ((_9567 * _9567) - (_9573 * _9573));
                int3 _9727 = _9294 - int3(1);
                int3 _9728 = min(_9301, _9727);
                int _9733 = _9294.x;
                int _9737 = _9294.y;
                int _9745 = _9557 + ((_9728.x + (_9733 * (_9728.y + (_9737 * _9728.z)))) * 4);
                float3 _9748 = float3(1.0) - _9305;
                float3 _9766 = (((((float3(_9728) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _9776 = dot(_9766 * rsqrt(fast::max(dot(_9766, _9766), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                float _9779 = _9748.x;
                float _9781 = _9748.y;
                float _9782 = _9779 * _9781;
                float _9784 = _9748.z;
                int _9808 = _9745 + 3;
                float _9794 = ((_9782 * _9784) * ((0.25 * (_9776 * _9776)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_9808])[1u])).y > 0.5);
                int _9838 = _9745 + 1;
                int _9842 = _9745 + 2;
                float2 _9854 = float2(as_type<half2>(_1777._m0[_9745].y));
                float2 _9863 = float2(as_type<half2>(_1777._m0[_9838].x));
                float2 _9872 = float2(as_type<half2>(_1777._m0[_9838].w));
                float2 _9881 = float2(as_type<half2>(_1777._m0[_9842].z));
                float3 _9969 = (((((((float3(float2(as_type<half2>(_1777._m0[_9745].x)), _9854.x) * 0.2820949852466583251953125) + (float3(_9854.y, float2(as_type<half2>(_1777._m0[_9745].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_9745].w)), _9863.x) * _9663)) + (float3(_9863.y, float2(as_type<half2>(_1777._m0[_9838].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_9838].z)), _9872.x) * _9674)) + (float3(_9872.y, float2(as_type<half2>(_1777._m0[_9842].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_9842].y)), _9881.x) * _9688)) + (float3(_9881.y, float2(as_type<half2>(_1777._m0[_9842].w))) * _9694);
                int3 _9997 = min((_9301 + int3(1, 0, 0)), _9727);
                int _10014 = _9557 + ((_9997.x + (_9733 * (_9997.y + (_9737 * _9997.z)))) * 4);
                float3 _10035 = (((((float3(_9997) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _10045 = dot(_10035 * rsqrt(fast::max(dot(_10035, _10035), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                float _10051 = _9305.x * _9781;
                int _10077 = _10014 + 3;
                float _10063 = ((_10051 * _9784) * ((0.25 * (_10045 * _10045)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10077])[1u])).y > 0.5);
                int _10107 = _10014 + 1;
                int _10111 = _10014 + 2;
                float2 _10123 = float2(as_type<half2>(_1777._m0[_10014].y));
                float2 _10132 = float2(as_type<half2>(_1777._m0[_10107].x));
                float2 _10141 = float2(as_type<half2>(_1777._m0[_10107].w));
                float2 _10150 = float2(as_type<half2>(_1777._m0[_10111].z));
                float3 _10238 = (((((((float3(float2(as_type<half2>(_1777._m0[_10014].x)), _10123.x) * 0.2820949852466583251953125) + (float3(_10123.y, float2(as_type<half2>(_1777._m0[_10014].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_10014].w)), _10132.x) * _9663)) + (float3(_10132.y, float2(as_type<half2>(_1777._m0[_10107].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10107].z)), _10141.x) * _9674)) + (float3(_10141.y, float2(as_type<half2>(_1777._m0[_10111].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_10111].y)), _10150.x) * _9688)) + (float3(_10150.y, float2(as_type<half2>(_1777._m0[_10111].w))) * _9694);
                int3 _10266 = min((_9301 + int3(0, 1, 0)), _9727);
                int _10283 = _9557 + ((_10266.x + (_9733 * (_10266.y + (_9737 * _10266.z)))) * 4);
                float3 _10304 = (((((float3(_10266) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _10314 = dot(_10304 * rsqrt(fast::max(dot(_10304, _10304), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                float _10320 = _9779 * _9305.y;
                int _10346 = _10283 + 3;
                float _10332 = ((_10320 * _9784) * ((0.25 * (_10314 * _10314)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10346])[1u])).y > 0.5);
                int _10376 = _10283 + 1;
                int _10380 = _10283 + 2;
                float2 _10392 = float2(as_type<half2>(_1777._m0[_10283].y));
                float2 _10401 = float2(as_type<half2>(_1777._m0[_10376].x));
                float2 _10410 = float2(as_type<half2>(_1777._m0[_10376].w));
                float2 _10419 = float2(as_type<half2>(_1777._m0[_10380].z));
                float3 _10507 = (((((((float3(float2(as_type<half2>(_1777._m0[_10283].x)), _10392.x) * 0.2820949852466583251953125) + (float3(_10392.y, float2(as_type<half2>(_1777._m0[_10283].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_10283].w)), _10401.x) * _9663)) + (float3(_10401.y, float2(as_type<half2>(_1777._m0[_10376].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10376].z)), _10410.x) * _9674)) + (float3(_10410.y, float2(as_type<half2>(_1777._m0[_10380].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_10380].y)), _10419.x) * _9688)) + (float3(_10419.y, float2(as_type<half2>(_1777._m0[_10380].w))) * _9694);
                int3 _10535 = min((_9301 + int3(1, 1, 0)), _9727);
                int _10552 = _9557 + ((_10535.x + (_9733 * (_10535.y + (_9737 * _10535.z)))) * 4);
                float3 _10573 = (((((float3(_10535) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _10583 = dot(_10573 * rsqrt(fast::max(dot(_10573, _10573), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                float _10589 = _9305.x * _9305.y;
                int _10615 = _10552 + 3;
                float _10601 = ((_10589 * _9784) * ((0.25 * (_10583 * _10583)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10615])[1u])).y > 0.5);
                int _10645 = _10552 + 1;
                int _10649 = _10552 + 2;
                float2 _10661 = float2(as_type<half2>(_1777._m0[_10552].y));
                float2 _10670 = float2(as_type<half2>(_1777._m0[_10645].x));
                float2 _10679 = float2(as_type<half2>(_1777._m0[_10645].w));
                float2 _10688 = float2(as_type<half2>(_1777._m0[_10649].z));
                float3 _10776 = (((((((float3(float2(as_type<half2>(_1777._m0[_10552].x)), _10661.x) * 0.2820949852466583251953125) + (float3(_10661.y, float2(as_type<half2>(_1777._m0[_10552].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_10552].w)), _10670.x) * _9663)) + (float3(_10670.y, float2(as_type<half2>(_1777._m0[_10645].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10645].z)), _10679.x) * _9674)) + (float3(_10679.y, float2(as_type<half2>(_1777._m0[_10649].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_10649].y)), _10688.x) * _9688)) + (float3(_10688.y, float2(as_type<half2>(_1777._m0[_10649].w))) * _9694);
                int3 _10804 = min((_9301 + int3(0, 0, 1)), _9727);
                int _10821 = _9557 + ((_10804.x + (_9733 * (_10804.y + (_9737 * _10804.z)))) * 4);
                float3 _10842 = (((((float3(_10804) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _10852 = dot(_10842 * rsqrt(fast::max(dot(_10842, _10842), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                int _10884 = _10821 + 3;
                float _10870 = ((_9782 * _9305.z) * ((0.25 * (_10852 * _10852)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10884])[1u])).y > 0.5);
                int _10914 = _10821 + 1;
                int _10918 = _10821 + 2;
                float2 _10930 = float2(as_type<half2>(_1777._m0[_10821].y));
                float2 _10939 = float2(as_type<half2>(_1777._m0[_10914].x));
                float2 _10948 = float2(as_type<half2>(_1777._m0[_10914].w));
                float2 _10957 = float2(as_type<half2>(_1777._m0[_10918].z));
                float3 _11045 = (((((((float3(float2(as_type<half2>(_1777._m0[_10821].x)), _10930.x) * 0.2820949852466583251953125) + (float3(_10930.y, float2(as_type<half2>(_1777._m0[_10821].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_10821].w)), _10939.x) * _9663)) + (float3(_10939.y, float2(as_type<half2>(_1777._m0[_10914].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_10914].z)), _10948.x) * _9674)) + (float3(_10948.y, float2(as_type<half2>(_1777._m0[_10918].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_10918].y)), _10957.x) * _9688)) + (float3(_10957.y, float2(as_type<half2>(_1777._m0[_10918].w))) * _9694);
                float4 _9372 = (((float4((_9969 + (float3(float2(as_type<half2>(_1777._m0[_9808].x)), float2(as_type<half2>(_1777._m0[_9808].y)).x) * _9708)) * _9794, _9794) + float4((_10238 + (float3(float2(as_type<half2>(_1777._m0[_10077].x)), float2(as_type<half2>(_1777._m0[_10077].y)).x) * _9708)) * _10063, _10063)) + float4((_10507 + (float3(float2(as_type<half2>(_1777._m0[_10346].x)), float2(as_type<half2>(_1777._m0[_10346].y)).x) * _9708)) * _10332, _10332)) + float4((_10776 + (float3(float2(as_type<half2>(_1777._m0[_10615].x)), float2(as_type<half2>(_1777._m0[_10615].y)).x) * _9708)) * _10601, _10601)) + float4((_11045 + (float3(float2(as_type<half2>(_1777._m0[_10884].x)), float2(as_type<half2>(_1777._m0[_10884].y)).x) * _9708)) * _10870, _10870);
                int3 _11073 = min((_9301 + int3(1, 0, 1)), _9727);
                int _11090 = _9557 + ((_11073.x + (_9733 * (_11073.y + (_9737 * _11073.z)))) * 4);
                float3 _11111 = (((((float3(_11073) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _11121 = dot(_11111 * rsqrt(fast::max(dot(_11111, _11111), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                int _11153 = _11090 + 3;
                float _11139 = ((_10051 * _9305.z) * ((0.25 * (_11121 * _11121)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11153])[1u])).y > 0.5);
                int _11183 = _11090 + 1;
                int _11187 = _11090 + 2;
                float2 _11199 = float2(as_type<half2>(_1777._m0[_11090].y));
                float2 _11208 = float2(as_type<half2>(_1777._m0[_11183].x));
                float2 _11217 = float2(as_type<half2>(_1777._m0[_11183].w));
                float2 _11226 = float2(as_type<half2>(_1777._m0[_11187].z));
                float3 _11314 = (((((((float3(float2(as_type<half2>(_1777._m0[_11090].x)), _11199.x) * 0.2820949852466583251953125) + (float3(_11199.y, float2(as_type<half2>(_1777._m0[_11090].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_11090].w)), _11208.x) * _9663)) + (float3(_11208.y, float2(as_type<half2>(_1777._m0[_11183].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_11183].z)), _11217.x) * _9674)) + (float3(_11217.y, float2(as_type<half2>(_1777._m0[_11187].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_11187].y)), _11226.x) * _9688)) + (float3(_11226.y, float2(as_type<half2>(_1777._m0[_11187].w))) * _9694);
                int3 _11342 = min((_9301 + int3(0, 1, 1)), _9727);
                int _11359 = _9557 + ((_11342.x + (_9733 * (_11342.y + (_9737 * _11342.z)))) * 4);
                float3 _11380 = (((((float3(_11342) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _11390 = dot(_11380 * rsqrt(fast::max(dot(_11380, _11380), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                int _11422 = _11359 + 3;
                float _11408 = ((_10320 * _9305.z) * ((0.25 * (_11390 * _11390)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11422])[1u])).y > 0.5);
                int _11452 = _11359 + 1;
                int _11456 = _11359 + 2;
                float2 _11468 = float2(as_type<half2>(_1777._m0[_11359].y));
                float2 _11477 = float2(as_type<half2>(_1777._m0[_11452].x));
                float2 _11486 = float2(as_type<half2>(_1777._m0[_11452].w));
                float2 _11495 = float2(as_type<half2>(_1777._m0[_11456].z));
                float3 _11583 = (((((((float3(float2(as_type<half2>(_1777._m0[_11359].x)), _11468.x) * 0.2820949852466583251953125) + (float3(_11468.y, float2(as_type<half2>(_1777._m0[_11359].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_11359].w)), _11477.x) * _9663)) + (float3(_11477.y, float2(as_type<half2>(_1777._m0[_11452].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_11452].z)), _11486.x) * _9674)) + (float3(_11486.y, float2(as_type<half2>(_1777._m0[_11456].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_11456].y)), _11495.x) * _9688)) + (float3(_11495.y, float2(as_type<half2>(_1777._m0[_11456].w))) * _9694);
                int3 _11611 = min((_9301 + int3(1)), _9727);
                int _11628 = _9557 + ((_11611.x + (_9733 * (_11611.y + (_9737 * _11611.z)))) * 4);
                float3 _11649 = (((((float3(_11611) + float3(0.5)) / _9253) * _9242) * 2.0) - _9242) - _9480;
                float _11659 = dot(_11649 * rsqrt(fast::max(dot(_11649, _11649), 1.0000000133514319600180897396058e-10)), _9580) + 1.0;
                int _11691 = _11628 + 3;
                float _11677 = ((_10589 * _9305.z) * ((0.25 * (_11659 * _11659)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11691])[1u])).y > 0.5);
                int _11721 = _11628 + 1;
                int _11725 = _11628 + 2;
                float2 _11737 = float2(as_type<half2>(_1777._m0[_11628].y));
                float2 _11746 = float2(as_type<half2>(_1777._m0[_11721].x));
                float2 _11755 = float2(as_type<half2>(_1777._m0[_11721].w));
                float2 _11764 = float2(as_type<half2>(_1777._m0[_11725].z));
                float3 _11852 = (((((((float3(float2(as_type<half2>(_1777._m0[_11628].x)), _11737.x) * 0.2820949852466583251953125) + (float3(_11737.y, float2(as_type<half2>(_1777._m0[_11628].z))) * _9660)) + (float3(float2(as_type<half2>(_1777._m0[_11628].w)), _11746.x) * _9663)) + (float3(_11746.y, float2(as_type<half2>(_1777._m0[_11721].y))) * _9666)) + (float3(float2(as_type<half2>(_1777._m0[_11721].z)), _11755.x) * _9674)) + (float3(_11755.y, float2(as_type<half2>(_1777._m0[_11725].x))) * _9680)) + (float3(float2(as_type<half2>(_1777._m0[_11725].y)), _11764.x) * _9688)) + (float3(_11764.y, float2(as_type<half2>(_1777._m0[_11725].w))) * _9694);
                float4 _9411 = ((_9372 + float4((_11314 + (float3(float2(as_type<half2>(_1777._m0[_11153].x)), float2(as_type<half2>(_1777._m0[_11153].y)).x) * _9708)) * _11139, _11139)) + float4((_11583 + (float3(float2(as_type<half2>(_1777._m0[_11422].x)), float2(as_type<half2>(_1777._m0[_11422].y)).x) * _9708)) * _11408, _11408)) + float4((_11852 + (float3(float2(as_type<half2>(_1777._m0[_11691].x)), float2(as_type<half2>(_1777._m0[_11691].y)).x) * _9708)) * _11677, _11677);
                float _9415 = _9411.w;
                float3 _26708;
                if (_9415 > 9.9999997473787516355514526367188e-06)
                {
                    _26708 = mix(_26195, (fast::max(_9411.xyz, float3(0.0)) / float3(_9415)) * _9551.z, float3(_26664));
                }
                else
                {
                    _26708 = _26195;
                }
                _26707 = _26708;
            }
            _26205 = _4956 + ((_25437 * (_26195 - _26189)) * _25620);
        }
        else
        {
            _26205 = _4956;
        }
        float3 _26204;
        if (_351._m13.w > 0.5)
        {
            float2 _11890 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11918 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11890.y) * _351._m13.x) + _11890.x);
            uint _11920 = _11918 >> uint(2);
            uint _11922 = _11918 & 3u;
            uint _11926 = _4188._m0[_11920][_11922] & 65535u;
            uint _11928 = _4188._m0[_11920][_11922] >> uint(16);
            float3 _26206;
            _26206 = _26205;
            float3 _5073;
            spvUnsafeArray<float2, 3> _12492;
            spvUnsafeArray<float2, 3> _12493;
            spvUnsafeArray<float2, 3> _12855;
            spvUnsafeArray<float2, 3> _12856;
            for (uint _26202 = _11926; _26202 < (_11926 + _11928); _26206 = _5073, _26202++)
            {
                uint _11934 = _26202 / 3u;
                uint _11947 = (_4209._m0[_11934 >> uint(2)][_11934 & 3u] >> ((_26202 - (_11934 * 3u)) * 10u)) & 1023u;
                float3 _11964 = _4053._m0[_11947].xyz - in.m_4060;
                float _11967 = dot(_11964, _11964);
                float _11971 = _11967 * _4053._m0[_11947].w;
                float _11976 = fast::clamp(1.0 - (_11971 * _11971), 0.0, 1.0);
                float3 _11981 = _11964 * rsqrt(fast::max(_11967, 9.9999999392252902907785028219223e-09));
                float _11999 = fast::clamp((dot(-_11981, _4095._m0[_11947].xyz) * _4087._m0[_11947].w) + _4095._m0[_11947].w, 0.0, 1.0);
                float3 _12012 = _4087._m0[_11947].xyz * ((((_11976 * _11976) * _11999) * _11999) / fast::max(_11967, 9.9999997473787516355514526367188e-05));
                float3 _26621;
                if (_4795)
                {
                    float _26558;
                    do
                    {
                        uint _12050 = uint(_351._m21.z);
                        if (_11947 < _12050)
                        {
                            float _12072 = _351._m26[_11947].z * fast::max((_351._m15[_11947] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _12096 = _351._m15[_11947] * float4((in.m_4060 + (_4790 * (_12072 * _351._m25.x))) + (_11981 * (_12072 * _351._m25.y)), 1.0);
                            float _12098 = _12096.w;
                            if (_12098 <= 0.0)
                            {
                                _26558 = 1.0;
                                break;
                            }
                            float3 _12107 = _12096.xyz / float3(_12098);
                            float _12109 = _12107.x;
                            bool _12110 = _12109 < 0.0;
                            bool _12117;
                            if (!_12110)
                            {
                                _12117 = _12109 > 1.0;
                            }
                            else
                            {
                                _12117 = _12110;
                            }
                            bool _12124;
                            if (!_12117)
                            {
                                _12124 = _12107.y < 0.0;
                            }
                            else
                            {
                                _12124 = _12117;
                            }
                            bool _12131;
                            if (!_12124)
                            {
                                _12131 = _12107.y > 1.0;
                            }
                            else
                            {
                                _12131 = _12124;
                            }
                            bool _12138;
                            if (!_12131)
                            {
                                _12138 = _12107.z > 1.0;
                            }
                            else
                            {
                                _12138 = _12131;
                            }
                            if (_12138)
                            {
                                _26558 = 1.0;
                                break;
                            }
                            float _12144 = _12107.z;
                            float2 _12317 = _351._m26[_11947].xy + (_12107.xy * _351._m23.zw);
                            float2 _12330 = _351._m22.xy * 0.5;
                            float4 _12343 = float4(_351._m26[_11947].xy + _12330, (_351._m26[_11947].xy + _351._m23.zw) - _12330);
                            float _26556;
                            do
                            {
                                int _12360 = int(_351._m25.z);
                                if (_12360 > 0)
                                {
                                    float2 _12394 = _351._m22.xy * _351._m25.w;
                                    float _12396 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12404 = 1.0 / float(_12360);
                                    float _26554;
                                    float _26555;
                                    float2 _26557;
                                    _26557 = float2(cos(_12396), sin(_12396));
                                    _26555 = 0.0;
                                    _26554 = 0.0;
                                    for (int _26553 = 0; _26553 < _12360; )
                                    {
                                        float _12415 = (float(_26553) + 0.5) * _12404;
                                        float2 _12419 = _26557 * sqrt(_12415);
                                        float _12422 = 1.0 - (0.5 * _12415);
                                        _26557 = float2((_26557.x * (-0.7373688220977783203125)) - (_26557.y * 0.675490319728851318359375), (_26557.x * 0.675490319728851318359375) + (_26557.y * (-0.7373688220977783203125)));
                                        _26555 += _12422;
                                        _26554 += (_12422 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12317 + (_12419 * _12394), _12343.xy, _12343.zw), _12144).xy, _12144));
                                        _26553++;
                                        continue;
                                    }
                                    _26556 = _26554 / _26555;
                                    break;
                                }
                                float _26552;
                                do
                                {
                                    int _12508 = int(_351._m22.z);
                                    if (_12508 <= 0)
                                    {
                                        float2 _12518 = fast::clamp(_12317, _12343.xy, _12343.zw);
                                        _26552 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12518, _12144).xy, _12144);
                                        break;
                                    }
                                    float2 _12531 = (_12317 / _351._m22.xy) + float2(0.5);
                                    float2 _12532 = floor(_12531);
                                    float2 _12537 = _12531 - _12532;
                                    float2 _12540 = _12532 - float2(0.5);
                                    bool _12544 = _12508 == 1;
                                    if (_12544)
                                    {
                                        float2 _12547 = _12537 * 2.0;
                                        _12492[0] = float2(3.0) - _12547;
                                        _12492[1] = float2(1.0) + _12547;
                                        _12493[0] = ((float2(2.0) - _12537) / _12492[0]) - float2(1.0);
                                        _12493[1] = (_12537 / _12492[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12574 = _12537 * 3.0;
                                        _12492[0] = float2(4.0) - _12574;
                                        _12492[1] = float2(7.0);
                                        _12492[2] = float2(1.0) + _12574;
                                        _12493[0] = ((float2(3.0) - (_12537 * 2.0)) / _12492[0]) - float2(2.0);
                                        _12493[1] = (float2(3.0) + _12537) / _12492[1];
                                        _12493[2] = (_12537 / _12492[2]) + float2(2.0);
                                    }
                                    int _26856 = _12544 ? 2 : 3;
                                    int _26542;
                                    float _26545;
                                    _26545 = 0.0;
                                    _26542 = 0;
                                    float _26551;
                                    for (; _26542 < _26856; _26545 = _26551, _26542++)
                                    {
                                        _26551 = _26545;
                                        for (int _26548 = 0; _26548 < _26856; )
                                        {
                                            _26551 += ((_12492[_26548].x * _12492[_26542].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12540 + float2(_12493[_26548].x, _12493[_26542].y)), _12343.xy, _12343.zw), _12144).xy, _12144));
                                            _26548++;
                                            continue;
                                        }
                                    }
                                    _26552 = _26545 * (_12544 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26556 = _26552;
                                break;
                            } while(false);
                            _26558 = _26556;
                            break;
                        }
                        uint _12156 = _11947 - _12050;
                        if (_12156 >= uint(_351._m21.w))
                        {
                            _26558 = 1.0;
                            break;
                        }
                        float _12177 = _351._m27[_12156].w * length(in.m_4060 - _351._m27[_12156].xyz);
                        float3 _12195 = ((in.m_4060 + (_4790 * (_12177 * _351._m25.x))) + (_11981 * (_12177 * _351._m25.y))) - _351._m27[_12156].xyz;
                        float3 _12197 = abs(_12195);
                        float _12199 = _12197.x;
                        float _12201 = _12197.y;
                        bool _12202 = _12199 >= _12201;
                        bool _12210;
                        if (_12202)
                        {
                            _12210 = _12199 >= _12197.z;
                        }
                        else
                        {
                            _12210 = _12202;
                        }
                        float _26522;
                        int _26524;
                        if (_12210)
                        {
                            _26524 = (_12195.x > 0.0) ? 0 : 1;
                            _26522 = _12199;
                        }
                        else
                        {
                            float _12222 = _12197.z;
                            bool _12223 = _12201 >= _12222;
                            int _26525;
                            if (_12223)
                            {
                                _26525 = (_12195.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26525 = (_12195.z > 0.0) ? 4 : 5;
                            }
                            _26524 = _26525;
                            _26522 = _12223 ? _12201 : _12222;
                        }
                        if (_26522 <= 0.0)
                        {
                            _26558 = 1.0;
                            break;
                        }
                        float2 _12260 = float2(dot(_12195, _1272[_26524]), dot(_12195, _1281[_26524])) / float2(_26522 * _351._m24.z);
                        float _12267 = _351._m28[_12156].z + (_351._m28[_12156].w / _26522);
                        if (_12267 > 1.0)
                        {
                            _26558 = 1.0;
                            break;
                        }
                        float2 _12285 = _351._m28[_12156].xy + (float2(float(spvSMod(_26524, 3)), float(_26524 / 3)) * _351._m24.xy);
                        float2 _12680 = _12285 + (float2(0.5 + (0.5 * _12260.x), 0.5 - (0.5 * _12260.y)) * _351._m24.xy);
                        float2 _12693 = _351._m22.xy * 0.5;
                        float4 _12706 = float4(_12285 + _12693, (_12285 + _351._m24.xy) - _12693);
                        float _26540;
                        do
                        {
                            int _12723 = int(_351._m25.z);
                            if (_12723 > 0)
                            {
                                float2 _12757 = _351._m22.xy * _351._m25.w;
                                float _12759 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12767 = 1.0 / float(_12723);
                                float _26538;
                                float _26539;
                                float2 _26541;
                                _26541 = float2(cos(_12759), sin(_12759));
                                _26539 = 0.0;
                                _26538 = 0.0;
                                for (int _26537 = 0; _26537 < _12723; )
                                {
                                    float _12778 = (float(_26537) + 0.5) * _12767;
                                    float2 _12782 = _26541 * sqrt(_12778);
                                    float _12785 = 1.0 - (0.5 * _12778);
                                    _26541 = float2((_26541.x * (-0.7373688220977783203125)) - (_26541.y * 0.675490319728851318359375), (_26541.x * 0.675490319728851318359375) + (_26541.y * (-0.7373688220977783203125)));
                                    _26539 += _12785;
                                    _26538 += (_12785 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12680 + (_12782 * _12757), _12706.xy, _12706.zw), _12267).xy, _12267));
                                    _26537++;
                                    continue;
                                }
                                _26540 = _26538 / _26539;
                                break;
                            }
                            float _26536;
                            do
                            {
                                int _12871 = int(_351._m22.z);
                                if (_12871 <= 0)
                                {
                                    _26536 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12680, _12706.xy, _12706.zw), _12267).xy, _12267);
                                    break;
                                }
                                float2 _12894 = (_12680 / _351._m22.xy) + float2(0.5);
                                float2 _12895 = floor(_12894);
                                float2 _12900 = _12894 - _12895;
                                float2 _12903 = _12895 - float2(0.5);
                                bool _12907 = _12871 == 1;
                                if (_12907)
                                {
                                    float2 _12910 = _12900 * 2.0;
                                    _12855[0] = float2(3.0) - _12910;
                                    _12855[1] = float2(1.0) + _12910;
                                    _12856[0] = ((float2(2.0) - _12900) / _12855[0]) - float2(1.0);
                                    _12856[1] = (_12900 / _12855[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12937 = _12900 * 3.0;
                                    _12855[0] = float2(4.0) - _12937;
                                    _12855[1] = float2(7.0);
                                    _12855[2] = float2(1.0) + _12937;
                                    _12856[0] = ((float2(3.0) - (_12900 * 2.0)) / _12855[0]) - float2(2.0);
                                    _12856[1] = (float2(3.0) + _12900) / _12855[1];
                                    _12856[2] = (_12900 / _12855[2]) + float2(2.0);
                                }
                                int _26859 = _12907 ? 2 : 3;
                                int _26526;
                                float _26529;
                                _26529 = 0.0;
                                _26526 = 0;
                                float _26535;
                                for (; _26526 < _26859; _26529 = _26535, _26526++)
                                {
                                    _26535 = _26529;
                                    for (int _26532 = 0; _26532 < _26859; )
                                    {
                                        _26535 += ((_12855[_26532].x * _12855[_26526].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12903 + float2(_12856[_26532].x, _12856[_26526].y)), _12706.xy, _12706.zw), _12267).xy, _12267));
                                        _26532++;
                                        continue;
                                    }
                                }
                                _26536 = _26529 * (_12907 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26540 = _26536;
                            break;
                        } while(false);
                        _26558 = _26540;
                        break;
                    } while(false);
                    _26621 = _12012 * _26558;
                }
                else
                {
                    _26621 = _12012;
                }
                float _5044 = dot(_25456, _11981);
                _5073 = _26206 + (((_25437 * fast::max(_5044, 0.0)) * _26621) + (_26621 * ((powr(fast::max(dot(_25456, fast::normalize(_11981 + _4779)), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _5044))));
            }
            _26204 = _26206;
        }
        else
        {
            _26204 = _26205;
        }
        _26203 = _26204;
    }
    else
    {
        float4 _25281;
        if (_4444)
        {
            float4 _25265;
            if (_24417.x > 0.0)
            {
                _25265 = _4871.sample(_3028, _24436, gradient2d(_24455.xy, _24455.zw)) * _24417.x;
            }
            else
            {
                _25265 = float4(0.0);
            }
            float4 _25279;
            if (_24417.y > 0.0)
            {
                _25279 = _25265 + (_4871.sample(_3028, _24480, gradient2d(_24500.xy, _24500.zw)) * _24417.y);
            }
            else
            {
                _25279 = _25265;
            }
            float4 _25280;
            if (_24417.z > 0.0)
            {
                _25280 = _25279 + (_4871.sample(_3028, _24527, gradient2d(_24549.xy, _24549.zw)) * _24417.z);
            }
            else
            {
                _25280 = _25279;
            }
            _25281 = _25280;
        }
        else
        {
            _25281 = _4871.sample(_3028, _4440);
        }
        float _5096 = fast::clamp(_3371._m4.x * _25281.z, 0.0, 1.0);
        float _5104 = fast::clamp(_3371._m4.y * _25281.y, 0.04500000178813934326171875, 1.0);
        float _25428;
        float _25446;
        if (_25298 > 0.0)
        {
            _25446 = mix(_5096, _25371.y, _25298);
            _25428 = mix(_5104, fast::max(_25371.x, 0.04500000178813934326171875), _25298);
        }
        else
        {
            _25446 = _5096;
            _25428 = _5104;
        }
        float _5123 = _25428 * _25428;
        float3 _5128 = _25437 * (1.0 - _25446);
        float3 _5134 = mix(float3(0.039999999105930328369140625), _25437, float3(_25446));
        bool _5138 = _24569 > 0.0;
        float3 _25501;
        if (_5138)
        {
            float3 _5143 = dfdx(in.m_4060);
            float3 _5145 = dfdy(in.m_4060);
            float3 _5146 = cross(_5143, _5145);
            float3 _25502;
            if (dot(_5146, _5146) > 9.9999996826552253889678874634872e-21)
            {
                _25502 = fast::normalize((fast::normalize(_5146) * ((dot(_5146, _4779) < 0.0) ? (-1.0) : 1.0)) + (_25456 - _4544));
            }
            else
            {
                _25502 = _25456;
            }
            _25501 = _25502;
        }
        else
        {
            _25501 = _25456;
        }
        float _5172 = fast::max(dot(_25501, _4779), 9.9999997473787516355514526367188e-05);
        float _5181 = dot(_25501, _4772);
        float _5182 = fast::clamp(_5181, 0.0, 1.0);
        float _5187 = fast::clamp(dot(_25501, _4784), 0.0, 1.0);
        float _5192 = fast::clamp(dot(_4779, _4784), 0.0, 1.0);
        float _25505;
        float _25506;
        if (_5138)
        {
            _25506 = fast::max(_5172, 0.5);
            _25505 = fast::max(_5192, 0.5);
        }
        else
        {
            _25506 = _5172;
            _25505 = _5192;
        }
        float3 _13100 = float3(1.0) - _5134;
        float3 _13103 = _5134 + (_13100 * powr(1.0 - _25505, 5.0));
        float _13110 = _5123 * _5123;
        float _13115 = _13110 - 1.0;
        float _13117 = ((_5187 * _5187) * _13115) + 1.0;
        float _13137 = 1.0 - _13110;
        float _13141 = sqrt(((_25506 * _25506) * _13137) + _13110);
        float3 _5238 = (((((float3(1.0) - _13103) * _5128) * fast::clamp(dot(_25456, _4772), 0.0, 1.0)) + (((_13103 * ((_13110 / ((3.1415927410125732421875 * _13117) * _13117)) * (0.5 / fast::max((_5182 * _13141) + (_25506 * sqrt(((_5182 * _5182) * _13137) + _13110)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5182)) * _4834) * _25517;
        float3 _25634;
        if (_5138)
        {
            _25634 = _5238 + (((((_5128 * _4834) * _25517) * _24569) * fast::clamp(-_5181, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4779, _4772), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25634 = _5238;
        }
        bool _5273 = _351._m29.x > 0.5;
        float3 _25556;
        float2 _25580;
        float3 _25592;
        if (_5273)
        {
            float4 _13174 = _3127.sample(_3129, (((float2(_25506, _25428) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13233 = (_351._m29.z * _25456.x) - (_351._m29.w * _25456.z);
            float _13246 = (_351._m29.w * _25456.x) + (_351._m29.z * _25456.z);
            float _13264 = 1.09254801273345947265625 * _13233;
            spvUnsafeArray<float, 9> _22653 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25456.y, 0.48860299587249755859375 * _13246, 0.48860299587249755859375 * _13233, _13264 * _25456.y, (1.09254801273345947265625 * _25456.y) * _13246, 0.3153919875621795654296875 * (((3.0 * _13246) * _13246) - 1.0), _13264 * _13246, 0.546274006366729736328125 * ((_13233 * _13233) - (_25456.y * _25456.y)) });
            spvUnsafeArray<float, 9> _13178 = _22653;
            float3 _25538;
            _25538 = float3(0.0);
            for (int _25537 = 0; _25537 < 9; )
            {
                _25538 += (_3026.read(uint2((int2(496, 256) + int2(_25537, 0))), 0).xyz * _13178[_25537]);
                _25537++;
                continue;
            }
            float3 _5290 = reflect(-_4779, _25501);
            float _13359 = _5290.x;
            float _13364 = _5290.z;
            float2 _13396 = float2((precise::atan2((_351._m29.z * _13359) - (_351._m29.w * _13364), -((_351._m29.w * _13359) + (_351._m29.z * _13364))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5290.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13328 = _25428 * 5.0;
            int _13331 = min(int(_13328), 4);
            float2 _13417 = (_13396 * float2(_3083[_13331].zw)) - float2(0.5);
            float2 _13419 = floor(_13417);
            float2 _13422 = _13417 - _13419;
            int _13425 = int(_13419.x);
            int _13428 = int(_13419.y);
            int _25541;
            if (_13425 < 0)
            {
                _25541 = _13425 + _3083[_13331].z;
            }
            else
            {
                _25541 = _13425;
            }
            int _25542;
            if (_25541 >= _3083[_13331].z)
            {
                _25542 = _25541 - _3083[_13331].z;
            }
            else
            {
                _25542 = _25541;
            }
            int _13448 = _25542 + 1;
            int _26860 = (_13448 == _3083[_13331].z) ? 0 : _13448;
            int _13463 = min((_13428 + 1), (_3083[_13331].w - 1));
            int _13465 = max(_13428, 0);
            float3 _13518 = float3(_13422.x);
            int _13338 = _13331 + 1;
            float2 _13550 = (_13396 * float2(_3083[_13338].zw)) - float2(0.5);
            float2 _13552 = floor(_13550);
            float2 _13555 = _13550 - _13552;
            int _13558 = int(_13552.x);
            int _13561 = int(_13552.y);
            int _25548;
            if (_13558 < 0)
            {
                _25548 = _13558 + _3083[_13338].z;
            }
            else
            {
                _25548 = _13558;
            }
            int _25549;
            if (_25548 >= _3083[_13338].z)
            {
                _25549 = _25548 - _3083[_13338].z;
            }
            else
            {
                _25549 = _25548;
            }
            int _13581 = _25549 + 1;
            int _26861 = (_13581 == _3083[_13338].z) ? 0 : _13581;
            int _13596 = min((_13561 + 1), (_3083[_13338].w - 1));
            int _13598 = max(_13561, 0);
            float3 _13651 = float3(_13555.x);
            float3 _13353 = mix(mix(mix(_3026.read(uint2((_3083[_13331].xy + int2(_25542, _13465))), 0).xyz, _3026.read(uint2((_3083[_13331].xy + int2(_26860, _13465))), 0).xyz, _13518), mix(_3026.read(uint2((_3083[_13331].xy + int2(_25542, _13463))), 0).xyz, _3026.read(uint2((_3083[_13331].xy + int2(_26860, _13463))), 0).xyz, _13518), float3(_13422.y)), mix(mix(_3026.read(uint2((_3083[_13338].xy + int2(_25549, _13598))), 0).xyz, _3026.read(uint2((_3083[_13338].xy + int2(_26861, _13598))), 0).xyz, _13651), mix(_3026.read(uint2((_3083[_13338].xy + int2(_25549, _13596))), 0).xyz, _3026.read(uint2((_3083[_13338].xy + int2(_26861, _13596))), 0).xyz, _13651), float3(_13555.y)), float3(_13328 - float(_13331))) * _351._m29.y;
            _25592 = fast::max(_25538, float3(0.0)) * _351._m29.y;
            _25580 = _13174.xy;
            _25556 = _13353;
        }
        else
        {
            float4 _13669 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25428) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13671 = _13669.x;
            float3 _13706 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25456.y * 0.5) + 0.5)) * _351._m8.w;
            _25592 = _13706;
            _25580 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13671 * _13671, exp2((-9.27999973297119140625) * _25506)) * _13671) + _13669.y)) + _13669.zw;
            _25556 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4779, _25501).y * 0.5) + 0.5)) * _351._m8.w, _13706, float3(_25428));
        }
        bool _5322;
        if (_4838)
        {
            _5322 = _351._m33.z > 0.5;
        }
        else
        {
            _5322 = _4838;
        }
        float3 _25601;
        if (_5322)
        {
            float3 _25577;
            do
            {
                float _13785 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4790, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25428));
                if (_13785 <= 0.0)
                {
                    _25577 = _25556;
                    break;
                }
                float4 _13810 = _351._m30 * float4(in.m_4060 + ((_25456 - (_351._m31.xyz * dot(_25456, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13823 = ((float2(_13810.x, -_13810.y) / float2(_13810.w)) * 0.5) + float2(0.5);
                float _13827 = _351._m32.z * _25428;
                float3 _25575;
                float _25576;
                _25576 = 0.0;
                _25575 = float3(0.0);
                for (int _25574 = 0; _25574 < 12; )
                {
                    float _13834 = float(_25574);
                    float _13842 = _13834 * 2.3999631404876708984375;
                    float2 _13854 = _13823 + (float2(cos(_13842) * _351._m33.y, sin(_13842)) * (sqrt((_13834 + 0.5) * 0.083333335816860198974609375) * _13827));
                    float2 _13859 = fast::min(_13854, float2(1.0) - _13854);
                    float _13865 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13859.x, _13859.y));
                    float4 _13873 = _4373.sample(_3028, fast::clamp(_13854, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13875 = _13873.xyz;
                    _25576 += (_13873.w * _13865);
                    _25575 += ((_13875 / (float3(1.0) - fast::min(_13875, float3(0.99500000476837158203125)))) * _13865);
                    _25574++;
                    continue;
                }
                _25577 = mix(_25556, (_25575 * float3(0.083333335816860198974609375)) + (_25556 * (1.0 - (_25576 * 0.083333335816860198974609375))), float3(_13785));
                break;
            } while(false);
            _25601 = _25577;
        }
        else
        {
            _25601 = _25556;
        }
        float3 _5342 = (_5134 * _25580.x) + float3(_25580.y);
        float3 _5347 = (float3(1.0) - _5342) * _5128;
        float3 _5358 = _25634 + (((_5347 * _25592) + (_5342 * _25601)) * _25620);
        float3 _26129;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25642;
            if (_351._m34.y > 0.5)
            {
                int _14031 = int(_351._m34.y);
                int _14034 = int(_351._m34.x);
                float3 _25641;
                _25641 = _25592;
                float3 _26677;
                for (int _25640 = 0; _25640 < _14031; _25641 = _26677, _25640++)
                {
                    int _14046 = 8 * (_14034 + _25640);
                    float4 _14255 = as_type<float4>(_1777._m0[_14046 + 3]);
                    float4 _14299 = as_type<float4>(_1777._m0[_14046]);
                    float4 _14305 = as_type<float4>(_1777._m0[_14046 + 1]);
                    float4 _14311 = as_type<float4>(_1777._m0[_14046 + 2]);
                    float3 _14273 = _14299.xyz;
                    float _14277 = _14299.w;
                    float3 _14280 = _14305.xyz;
                    float _14284 = _14305.w;
                    float3 _14287 = _14311.xyz;
                    float _14291 = _14311.w;
                    float3 _14293 = float3(dot(_14273, in.m_4060) + _14277, dot(_14280, in.m_4060) + _14284, dot(_14287, in.m_4060) + _14291);
                    float3 _14055 = _14255.xyz;
                    float _14057 = _14255.w;
                    float _26171;
                    do
                    {
                        float3 _14323 = _14055 - abs(_14293);
                        float _14331 = fast::min(_14323.x, fast::min(_14323.y, _14323.z));
                        if (_14331 <= 0.0)
                        {
                            _26171 = 0.0;
                            break;
                        }
                        if (_14057 <= 0.0)
                        {
                            _26171 = 1.0;
                            break;
                        }
                        float _14343 = fast::min(_14331 / _14057, 1.0);
                        _26171 = (_14343 * _14343) * (3.0 - (2.0 * _14343));
                        break;
                    } while(false);
                    if (_26171 <= 0.0)
                    {
                        _26677 = _25641;
                        continue;
                    }
                    float3 _14066 = as_type<float4>(_1777._m0[_14046 + 4]).xyz;
                    float4 _14364 = as_type<float4>(_1777._m0[_14046 + 5]);
                    int _14370 = int(((device uint*)&_1777._m0[_14046 + 6])[0u]);
                    float _14380 = dot(_14273, _25456);
                    float _14386 = dot(_14280, _25456);
                    float _14392 = dot(_14287, _25456);
                    float3 _14393 = float3(_14380, _14386, _14392);
                    float3 _14086 = (in.m_4060 + (_25456 * _14364.x)) + (_4779 * _14364.y);
                    float3 _14105 = fast::clamp((((float3(dot(_14273, _14086) + _14277, dot(_14280, _14086) + _14284, dot(_14287, _14086) + _14291) + _14055) / fast::max(_14055 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14066) - float3(0.5), float3(0.0), _14066 - float3(1.0));
                    int3 _14107 = int3(_14066);
                    int3 _14114 = min(int3(_14105), max((_14107 - int3(2)), int3(0)));
                    float3 _14118 = _14105 - float3(_14114);
                    float _14473 = 0.48860299587249755859375 * _14386;
                    float _14476 = 0.48860299587249755859375 * _14392;
                    float _14479 = 0.48860299587249755859375 * _14380;
                    float _14484 = 1.09254801273345947265625 * _14380;
                    float _14487 = _14484 * _14386;
                    float _14493 = (1.09254801273345947265625 * _14386) * _14392;
                    float _14501 = 0.3153919875621795654296875 * (((3.0 * _14392) * _14392) - 1.0);
                    float _14507 = _14484 * _14392;
                    float _14521 = 0.546274006366729736328125 * ((_14380 * _14380) - (_14386 * _14386));
                    int3 _14540 = _14107 - int3(1);
                    int3 _14541 = min(_14114, _14540);
                    int _14546 = _14107.x;
                    int _14550 = _14107.y;
                    int _14558 = _14370 + ((_14541.x + (_14546 * (_14541.y + (_14550 * _14541.z)))) * 4);
                    float3 _14561 = float3(1.0) - _14118;
                    float3 _14579 = (((((float3(_14541) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _14589 = dot(_14579 * rsqrt(fast::max(dot(_14579, _14579), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    float _14592 = _14561.x;
                    float _14594 = _14561.y;
                    float _14595 = _14592 * _14594;
                    float _14597 = _14561.z;
                    int _14621 = _14558 + 3;
                    float _14607 = ((_14595 * _14597) * ((0.25 * (_14589 * _14589)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14621])[1u])).y > 0.5);
                    int _14651 = _14558 + 1;
                    int _14655 = _14558 + 2;
                    float2 _14667 = float2(as_type<half2>(_1777._m0[_14558].y));
                    float2 _14676 = float2(as_type<half2>(_1777._m0[_14651].x));
                    float2 _14685 = float2(as_type<half2>(_1777._m0[_14651].w));
                    float2 _14694 = float2(as_type<half2>(_1777._m0[_14655].z));
                    float3 _14782 = (((((((float3(float2(as_type<half2>(_1777._m0[_14558].x)), _14667.x) * 0.2820949852466583251953125) + (float3(_14667.y, float2(as_type<half2>(_1777._m0[_14558].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_14558].w)), _14676.x) * _14476)) + (float3(_14676.y, float2(as_type<half2>(_1777._m0[_14651].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_14651].z)), _14685.x) * _14487)) + (float3(_14685.y, float2(as_type<half2>(_1777._m0[_14655].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_14655].y)), _14694.x) * _14501)) + (float3(_14694.y, float2(as_type<half2>(_1777._m0[_14655].w))) * _14507);
                    int3 _14810 = min((_14114 + int3(1, 0, 0)), _14540);
                    int _14827 = _14370 + ((_14810.x + (_14546 * (_14810.y + (_14550 * _14810.z)))) * 4);
                    float3 _14848 = (((((float3(_14810) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _14858 = dot(_14848 * rsqrt(fast::max(dot(_14848, _14848), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    float _14864 = _14118.x * _14594;
                    int _14890 = _14827 + 3;
                    float _14876 = ((_14864 * _14597) * ((0.25 * (_14858 * _14858)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14890])[1u])).y > 0.5);
                    int _14920 = _14827 + 1;
                    int _14924 = _14827 + 2;
                    float2 _14936 = float2(as_type<half2>(_1777._m0[_14827].y));
                    float2 _14945 = float2(as_type<half2>(_1777._m0[_14920].x));
                    float2 _14954 = float2(as_type<half2>(_1777._m0[_14920].w));
                    float2 _14963 = float2(as_type<half2>(_1777._m0[_14924].z));
                    float3 _15051 = (((((((float3(float2(as_type<half2>(_1777._m0[_14827].x)), _14936.x) * 0.2820949852466583251953125) + (float3(_14936.y, float2(as_type<half2>(_1777._m0[_14827].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_14827].w)), _14945.x) * _14476)) + (float3(_14945.y, float2(as_type<half2>(_1777._m0[_14920].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_14920].z)), _14954.x) * _14487)) + (float3(_14954.y, float2(as_type<half2>(_1777._m0[_14924].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_14924].y)), _14963.x) * _14501)) + (float3(_14963.y, float2(as_type<half2>(_1777._m0[_14924].w))) * _14507);
                    int3 _15079 = min((_14114 + int3(0, 1, 0)), _14540);
                    int _15096 = _14370 + ((_15079.x + (_14546 * (_15079.y + (_14550 * _15079.z)))) * 4);
                    float3 _15117 = (((((float3(_15079) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _15127 = dot(_15117 * rsqrt(fast::max(dot(_15117, _15117), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    float _15133 = _14592 * _14118.y;
                    int _15159 = _15096 + 3;
                    float _15145 = ((_15133 * _14597) * ((0.25 * (_15127 * _15127)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15159])[1u])).y > 0.5);
                    int _15189 = _15096 + 1;
                    int _15193 = _15096 + 2;
                    float2 _15205 = float2(as_type<half2>(_1777._m0[_15096].y));
                    float2 _15214 = float2(as_type<half2>(_1777._m0[_15189].x));
                    float2 _15223 = float2(as_type<half2>(_1777._m0[_15189].w));
                    float2 _15232 = float2(as_type<half2>(_1777._m0[_15193].z));
                    float3 _15320 = (((((((float3(float2(as_type<half2>(_1777._m0[_15096].x)), _15205.x) * 0.2820949852466583251953125) + (float3(_15205.y, float2(as_type<half2>(_1777._m0[_15096].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_15096].w)), _15214.x) * _14476)) + (float3(_15214.y, float2(as_type<half2>(_1777._m0[_15189].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15189].z)), _15223.x) * _14487)) + (float3(_15223.y, float2(as_type<half2>(_1777._m0[_15193].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_15193].y)), _15232.x) * _14501)) + (float3(_15232.y, float2(as_type<half2>(_1777._m0[_15193].w))) * _14507);
                    int3 _15348 = min((_14114 + int3(1, 1, 0)), _14540);
                    int _15365 = _14370 + ((_15348.x + (_14546 * (_15348.y + (_14550 * _15348.z)))) * 4);
                    float3 _15386 = (((((float3(_15348) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _15396 = dot(_15386 * rsqrt(fast::max(dot(_15386, _15386), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    float _15402 = _14118.x * _14118.y;
                    int _15428 = _15365 + 3;
                    float _15414 = ((_15402 * _14597) * ((0.25 * (_15396 * _15396)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15428])[1u])).y > 0.5);
                    int _15458 = _15365 + 1;
                    int _15462 = _15365 + 2;
                    float2 _15474 = float2(as_type<half2>(_1777._m0[_15365].y));
                    float2 _15483 = float2(as_type<half2>(_1777._m0[_15458].x));
                    float2 _15492 = float2(as_type<half2>(_1777._m0[_15458].w));
                    float2 _15501 = float2(as_type<half2>(_1777._m0[_15462].z));
                    float3 _15589 = (((((((float3(float2(as_type<half2>(_1777._m0[_15365].x)), _15474.x) * 0.2820949852466583251953125) + (float3(_15474.y, float2(as_type<half2>(_1777._m0[_15365].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_15365].w)), _15483.x) * _14476)) + (float3(_15483.y, float2(as_type<half2>(_1777._m0[_15458].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15458].z)), _15492.x) * _14487)) + (float3(_15492.y, float2(as_type<half2>(_1777._m0[_15462].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_15462].y)), _15501.x) * _14501)) + (float3(_15501.y, float2(as_type<half2>(_1777._m0[_15462].w))) * _14507);
                    int3 _15617 = min((_14114 + int3(0, 0, 1)), _14540);
                    int _15634 = _14370 + ((_15617.x + (_14546 * (_15617.y + (_14550 * _15617.z)))) * 4);
                    float3 _15655 = (((((float3(_15617) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _15665 = dot(_15655 * rsqrt(fast::max(dot(_15655, _15655), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    int _15697 = _15634 + 3;
                    float _15683 = ((_14595 * _14118.z) * ((0.25 * (_15665 * _15665)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15697])[1u])).y > 0.5);
                    int _15727 = _15634 + 1;
                    int _15731 = _15634 + 2;
                    float2 _15743 = float2(as_type<half2>(_1777._m0[_15634].y));
                    float2 _15752 = float2(as_type<half2>(_1777._m0[_15727].x));
                    float2 _15761 = float2(as_type<half2>(_1777._m0[_15727].w));
                    float2 _15770 = float2(as_type<half2>(_1777._m0[_15731].z));
                    float3 _15858 = (((((((float3(float2(as_type<half2>(_1777._m0[_15634].x)), _15743.x) * 0.2820949852466583251953125) + (float3(_15743.y, float2(as_type<half2>(_1777._m0[_15634].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_15634].w)), _15752.x) * _14476)) + (float3(_15752.y, float2(as_type<half2>(_1777._m0[_15727].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15727].z)), _15761.x) * _14487)) + (float3(_15761.y, float2(as_type<half2>(_1777._m0[_15731].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_15731].y)), _15770.x) * _14501)) + (float3(_15770.y, float2(as_type<half2>(_1777._m0[_15731].w))) * _14507);
                    float4 _14185 = (((float4((_14782 + (float3(float2(as_type<half2>(_1777._m0[_14621].x)), float2(as_type<half2>(_1777._m0[_14621].y)).x) * _14521)) * _14607, _14607) + float4((_15051 + (float3(float2(as_type<half2>(_1777._m0[_14890].x)), float2(as_type<half2>(_1777._m0[_14890].y)).x) * _14521)) * _14876, _14876)) + float4((_15320 + (float3(float2(as_type<half2>(_1777._m0[_15159].x)), float2(as_type<half2>(_1777._m0[_15159].y)).x) * _14521)) * _15145, _15145)) + float4((_15589 + (float3(float2(as_type<half2>(_1777._m0[_15428].x)), float2(as_type<half2>(_1777._m0[_15428].y)).x) * _14521)) * _15414, _15414)) + float4((_15858 + (float3(float2(as_type<half2>(_1777._m0[_15697].x)), float2(as_type<half2>(_1777._m0[_15697].y)).x) * _14521)) * _15683, _15683);
                    int3 _15886 = min((_14114 + int3(1, 0, 1)), _14540);
                    int _15903 = _14370 + ((_15886.x + (_14546 * (_15886.y + (_14550 * _15886.z)))) * 4);
                    float3 _15924 = (((((float3(_15886) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _15934 = dot(_15924 * rsqrt(fast::max(dot(_15924, _15924), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    int _15966 = _15903 + 3;
                    float _15952 = ((_14864 * _14118.z) * ((0.25 * (_15934 * _15934)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15966])[1u])).y > 0.5);
                    int _15996 = _15903 + 1;
                    int _16000 = _15903 + 2;
                    float2 _16012 = float2(as_type<half2>(_1777._m0[_15903].y));
                    float2 _16021 = float2(as_type<half2>(_1777._m0[_15996].x));
                    float2 _16030 = float2(as_type<half2>(_1777._m0[_15996].w));
                    float2 _16039 = float2(as_type<half2>(_1777._m0[_16000].z));
                    float3 _16127 = (((((((float3(float2(as_type<half2>(_1777._m0[_15903].x)), _16012.x) * 0.2820949852466583251953125) + (float3(_16012.y, float2(as_type<half2>(_1777._m0[_15903].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_15903].w)), _16021.x) * _14476)) + (float3(_16021.y, float2(as_type<half2>(_1777._m0[_15996].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_15996].z)), _16030.x) * _14487)) + (float3(_16030.y, float2(as_type<half2>(_1777._m0[_16000].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_16000].y)), _16039.x) * _14501)) + (float3(_16039.y, float2(as_type<half2>(_1777._m0[_16000].w))) * _14507);
                    int3 _16155 = min((_14114 + int3(0, 1, 1)), _14540);
                    int _16172 = _14370 + ((_16155.x + (_14546 * (_16155.y + (_14550 * _16155.z)))) * 4);
                    float3 _16193 = (((((float3(_16155) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _16203 = dot(_16193 * rsqrt(fast::max(dot(_16193, _16193), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    int _16235 = _16172 + 3;
                    float _16221 = ((_15133 * _14118.z) * ((0.25 * (_16203 * _16203)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16235])[1u])).y > 0.5);
                    int _16265 = _16172 + 1;
                    int _16269 = _16172 + 2;
                    float2 _16281 = float2(as_type<half2>(_1777._m0[_16172].y));
                    float2 _16290 = float2(as_type<half2>(_1777._m0[_16265].x));
                    float2 _16299 = float2(as_type<half2>(_1777._m0[_16265].w));
                    float2 _16308 = float2(as_type<half2>(_1777._m0[_16269].z));
                    float3 _16396 = (((((((float3(float2(as_type<half2>(_1777._m0[_16172].x)), _16281.x) * 0.2820949852466583251953125) + (float3(_16281.y, float2(as_type<half2>(_1777._m0[_16172].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_16172].w)), _16290.x) * _14476)) + (float3(_16290.y, float2(as_type<half2>(_1777._m0[_16265].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_16265].z)), _16299.x) * _14487)) + (float3(_16299.y, float2(as_type<half2>(_1777._m0[_16269].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_16269].y)), _16308.x) * _14501)) + (float3(_16308.y, float2(as_type<half2>(_1777._m0[_16269].w))) * _14507);
                    int3 _16424 = min((_14114 + int3(1)), _14540);
                    int _16441 = _14370 + ((_16424.x + (_14546 * (_16424.y + (_14550 * _16424.z)))) * 4);
                    float3 _16462 = (((((float3(_16424) + float3(0.5)) / _14066) * _14055) * 2.0) - _14055) - _14293;
                    float _16472 = dot(_16462 * rsqrt(fast::max(dot(_16462, _16462), 1.0000000133514319600180897396058e-10)), _14393) + 1.0;
                    int _16504 = _16441 + 3;
                    float _16490 = ((_15402 * _14118.z) * ((0.25 * (_16472 * _16472)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16504])[1u])).y > 0.5);
                    int _16534 = _16441 + 1;
                    int _16538 = _16441 + 2;
                    float2 _16550 = float2(as_type<half2>(_1777._m0[_16441].y));
                    float2 _16559 = float2(as_type<half2>(_1777._m0[_16534].x));
                    float2 _16568 = float2(as_type<half2>(_1777._m0[_16534].w));
                    float2 _16577 = float2(as_type<half2>(_1777._m0[_16538].z));
                    float3 _16665 = (((((((float3(float2(as_type<half2>(_1777._m0[_16441].x)), _16550.x) * 0.2820949852466583251953125) + (float3(_16550.y, float2(as_type<half2>(_1777._m0[_16441].z))) * _14473)) + (float3(float2(as_type<half2>(_1777._m0[_16441].w)), _16559.x) * _14476)) + (float3(_16559.y, float2(as_type<half2>(_1777._m0[_16534].y))) * _14479)) + (float3(float2(as_type<half2>(_1777._m0[_16534].z)), _16568.x) * _14487)) + (float3(_16568.y, float2(as_type<half2>(_1777._m0[_16538].x))) * _14493)) + (float3(float2(as_type<half2>(_1777._m0[_16538].y)), _16577.x) * _14501)) + (float3(_16577.y, float2(as_type<half2>(_1777._m0[_16538].w))) * _14507);
                    float4 _14224 = ((_14185 + float4((_16127 + (float3(float2(as_type<half2>(_1777._m0[_15966].x)), float2(as_type<half2>(_1777._m0[_15966].y)).x) * _14521)) * _15952, _15952)) + float4((_16396 + (float3(float2(as_type<half2>(_1777._m0[_16235].x)), float2(as_type<half2>(_1777._m0[_16235].y)).x) * _14521)) * _16221, _16221)) + float4((_16665 + (float3(float2(as_type<half2>(_1777._m0[_16504].x)), float2(as_type<half2>(_1777._m0[_16504].y)).x) * _14521)) * _16490, _16490);
                    float _14228 = _14224.w;
                    float3 _26678;
                    if (_14228 > 9.9999997473787516355514526367188e-06)
                    {
                        _26678 = mix(_25641, (fast::max(_14224.xyz, float3(0.0)) / float3(_14228)) * _14364.z, float3(_26171));
                    }
                    else
                    {
                        _26678 = _25641;
                    }
                    _26677 = _26678;
                }
                _25642 = _25641;
            }
            else
            {
                _25642 = _25592;
            }
            float3 _25870;
            if (_351._m34.x > 0.5)
            {
                float3 _25679;
                if (_5273)
                {
                    float3 _5403 = reflect(-_4779, _25501);
                    float _16730 = _5403.x;
                    float _16735 = _5403.z;
                    float2 _16767 = float2((precise::atan2((_351._m29.z * _16730) - (_351._m29.w * _16735), -((_351._m29.w * _16730) + (_351._m29.z * _16735))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5403.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16699 = _25428 * 5.0;
                    int _16702 = min(int(_16699), 4);
                    float2 _16788 = (_16767 * float2(_3083[_16702].zw)) - float2(0.5);
                    float2 _16790 = floor(_16788);
                    float2 _16793 = _16788 - _16790;
                    int _16796 = int(_16790.x);
                    int _16799 = int(_16790.y);
                    int _25665;
                    if (_16796 < 0)
                    {
                        _25665 = _16796 + _3083[_16702].z;
                    }
                    else
                    {
                        _25665 = _16796;
                    }
                    int _25666;
                    if (_25665 >= _3083[_16702].z)
                    {
                        _25666 = _25665 - _3083[_16702].z;
                    }
                    else
                    {
                        _25666 = _25665;
                    }
                    int _16819 = _25666 + 1;
                    int _26862 = (_16819 == _3083[_16702].z) ? 0 : _16819;
                    int _16834 = min((_16799 + 1), (_3083[_16702].w - 1));
                    int _16836 = max(_16799, 0);
                    float3 _16889 = float3(_16793.x);
                    int _16709 = _16702 + 1;
                    float2 _16921 = (_16767 * float2(_3083[_16709].zw)) - float2(0.5);
                    float2 _16923 = floor(_16921);
                    float2 _16926 = _16921 - _16923;
                    int _16929 = int(_16923.x);
                    int _16932 = int(_16923.y);
                    int _25672;
                    if (_16929 < 0)
                    {
                        _25672 = _16929 + _3083[_16709].z;
                    }
                    else
                    {
                        _25672 = _16929;
                    }
                    int _25673;
                    if (_25672 >= _3083[_16709].z)
                    {
                        _25673 = _25672 - _3083[_16709].z;
                    }
                    else
                    {
                        _25673 = _25672;
                    }
                    int _16952 = _25673 + 1;
                    int _26863 = (_16952 == _3083[_16709].z) ? 0 : _16952;
                    int _16967 = min((_16932 + 1), (_3083[_16709].w - 1));
                    int _16969 = max(_16932, 0);
                    float3 _17022 = float3(_16926.x);
                    float3 _16724 = mix(mix(mix(_3026.read(uint2((_3083[_16702].xy + int2(_25666, _16836))), 0).xyz, _3026.read(uint2((_3083[_16702].xy + int2(_26862, _16836))), 0).xyz, _16889), mix(_3026.read(uint2((_3083[_16702].xy + int2(_25666, _16834))), 0).xyz, _3026.read(uint2((_3083[_16702].xy + int2(_26862, _16834))), 0).xyz, _16889), float3(_16793.y)), mix(mix(_3026.read(uint2((_3083[_16709].xy + int2(_25673, _16969))), 0).xyz, _3026.read(uint2((_3083[_16709].xy + int2(_26863, _16969))), 0).xyz, _17022), mix(_3026.read(uint2((_3083[_16709].xy + int2(_25673, _16967))), 0).xyz, _3026.read(uint2((_3083[_16709].xy + int2(_26863, _16967))), 0).xyz, _17022), float3(_16926.y)), float3(_16699 - float(_16702))) * _351._m29.y;
                    _25679 = _16724;
                }
                else
                {
                    _25679 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4779, _25501).y * 0.5) + 0.5)) * _351._m8.w, _25592, float3(_25428));
                }
                float3 _5423 = reflect(-_4779, _25501);
                int _17088 = int(_351._m34.x);
                float _25695;
                float3 _25761;
                _25761 = float3(0.0);
                _25695 = 0.0;
                float _26691;
                float3 _26692;
                for (int _25694 = 0; _25694 < _17088; _25761 = _26692, _25695 = _26691, _25694++)
                {
                    if (_25695 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17100 = _25694 * 8;
                    float4 _17215 = as_type<float4>(_1777._m0[_17100]);
                    float4 _17221 = as_type<float4>(_1777._m0[_17100 + 1]);
                    float4 _17227 = as_type<float4>(_1777._m0[_17100 + 2]);
                    float3 _17189 = _17215.xyz;
                    float3 _17196 = _17221.xyz;
                    float3 _17203 = _17227.xyz;
                    float3 _17209 = float3(dot(_17189, in.m_4060) + _17215.w, dot(_17196, in.m_4060) + _17221.w, dot(_17203, in.m_4060) + _17227.w);
                    float4 _17233 = as_type<float4>(_1777._m0[_17100 + 3]);
                    float _17111 = _17233.w;
                    float _25696;
                    do
                    {
                        float3 _17245 = _17233.xyz - abs(_17209);
                        float _17253 = fast::min(_17245.x, fast::min(_17245.y, _17245.z));
                        if (_17253 <= 0.0)
                        {
                            _25696 = 0.0;
                            break;
                        }
                        if (_17111 <= 0.0)
                        {
                            _25696 = 1.0;
                            break;
                        }
                        float _17265 = fast::min(_17253 / _17111, 1.0);
                        _25696 = (_17265 * _17265) * (3.0 - (2.0 * _17265));
                        break;
                    } while(false);
                    if (_25696 <= 0.0)
                    {
                        _26692 = _25761;
                        _26691 = _25695;
                        continue;
                    }
                    float4 _17280 = as_type<float4>(_1777._m0[_17100 + 4]);
                    float4 _17286 = as_type<float4>(_1777._m0[_17100 + 5]);
                    float3 _17309 = float3(dot(_17189, _5423), dot(_17196, _5423), dot(_17203, _5423));
                    float3 _25698;
                    if (_17280.w > 0.5)
                    {
                        float3 _17133 = _17280.xyz;
                        float3 _17339 = -_17133;
                        float3 _17341 = fast::clamp(_17209, _17339, _17133);
                        float3 _17351 = step(float3(9.9999999747524270787835121154785e-07), abs(_17309));
                        float3 _17361 = mix(float3(1000000015047466219876688855040.0), (mix(_17339, _17133, step(float3(0.0), _17309)) - _17341) / mix(float3(9.9999999747524270787835121154785e-07), _17309, _17351), _17351);
                        float3 _17377 = (_17341 + (_17309 * fast::max(fast::min(_17361.x, fast::min(_17361.y, _17361.z)), 0.0))) - _17286.xyz;
                        float3 _25697;
                        if (dot(_17377, _17377) > 9.9999999600419720025001879548654e-13)
                        {
                            _25697 = fast::normalize(_17377);
                        }
                        else
                        {
                            _25697 = _17309;
                        }
                        _25698 = _25697;
                    }
                    else
                    {
                        _25698 = _17309;
                    }
                    int _17394 = int(((device uint*)&_1777._m0[_17100 + 6])[0u]);
                    float2 _17444 = float2((precise::atan2(_25698.x, -_25698.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25698.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17410 = _25428 * 5.0;
                    int _17413 = min(int(_17410), 4);
                    int _17484 = _17394 + _1848[_17413].x;
                    float2 _17491 = (_17444 * float2(_1848[_17413].yz)) - float2(0.5);
                    float2 _17493 = floor(_17491);
                    float2 _17496 = _17491 - _17493;
                    int _17499 = int(_17493.x);
                    int _17502 = int(_17493.y);
                    int _25699;
                    if (_17499 < 0)
                    {
                        _25699 = _17499 + _1848[_17413].y;
                    }
                    else
                    {
                        _25699 = _17499;
                    }
                    int _25700;
                    if (_25699 >= _1848[_17413].y)
                    {
                        _25700 = _25699 - _1848[_17413].y;
                    }
                    else
                    {
                        _25700 = _25699;
                    }
                    int _17522 = _25700 + 1;
                    int _26864 = (_17522 == _1848[_17413].y) ? 0 : _17522;
                    int _17590 = _17484 + (max(_17502, 0) * _1848[_17413].y);
                    int _17592 = _17590 + _25700;
                    int _17594 = _17592 >> 1;
                    uint2 _25706;
                    if ((_17592 & 1) == 0)
                    {
                        _25706 = _1777._m0[_17594].xy;
                    }
                    else
                    {
                        _25706 = _1777._m0[_17594].zw;
                    }
                    int _17630 = _17590 + _26864;
                    int _17632 = _17630 >> 1;
                    uint2 _25708;
                    if ((_17630 & 1) == 0)
                    {
                        _25708 = _1777._m0[_17632].xy;
                    }
                    else
                    {
                        _25708 = _1777._m0[_17632].zw;
                    }
                    int _17666 = _17484 + (min((_17502 + 1), (_1848[_17413].z - 1)) * _1848[_17413].y);
                    int _17668 = _17666 + _25700;
                    int _17670 = _17668 >> 1;
                    uint2 _25711;
                    if ((_17668 & 1) == 0)
                    {
                        _25711 = _1777._m0[_17670].xy;
                    }
                    else
                    {
                        _25711 = _1777._m0[_17670].zw;
                    }
                    int _17706 = _17666 + _26864;
                    int _17708 = _17706 >> 1;
                    uint2 _25712;
                    if ((_17706 & 1) == 0)
                    {
                        _25712 = _1777._m0[_17708].xy;
                    }
                    else
                    {
                        _25712 = _1777._m0[_17708].zw;
                    }
                    float3 _17568 = float3(_17496.x);
                    int _17419 = _17413 + 1;
                    int _17771 = _17394 + _1848[_17419].x;
                    float2 _17778 = (_17444 * float2(_1848[_17419].yz)) - float2(0.5);
                    float2 _17780 = floor(_17778);
                    float2 _17783 = _17778 - _17780;
                    int _17786 = int(_17780.x);
                    int _17789 = int(_17780.y);
                    int _25713;
                    if (_17786 < 0)
                    {
                        _25713 = _17786 + _1848[_17419].y;
                    }
                    else
                    {
                        _25713 = _17786;
                    }
                    int _25714;
                    if (_25713 >= _1848[_17419].y)
                    {
                        _25714 = _25713 - _1848[_17419].y;
                    }
                    else
                    {
                        _25714 = _25713;
                    }
                    int _17809 = _25714 + 1;
                    int _26865 = (_17809 == _1848[_17419].y) ? 0 : _17809;
                    int _17877 = _17771 + (max(_17789, 0) * _1848[_17419].y);
                    int _17879 = _17877 + _25714;
                    int _17881 = _17879 >> 1;
                    uint2 _25720;
                    if ((_17879 & 1) == 0)
                    {
                        _25720 = _1777._m0[_17881].xy;
                    }
                    else
                    {
                        _25720 = _1777._m0[_17881].zw;
                    }
                    int _17917 = _17877 + _26865;
                    int _17919 = _17917 >> 1;
                    uint2 _25722;
                    if ((_17917 & 1) == 0)
                    {
                        _25722 = _1777._m0[_17919].xy;
                    }
                    else
                    {
                        _25722 = _1777._m0[_17919].zw;
                    }
                    int _17953 = _17771 + (min((_17789 + 1), (_1848[_17419].z - 1)) * _1848[_17419].y);
                    int _17955 = _17953 + _25714;
                    int _17957 = _17955 >> 1;
                    uint2 _25725;
                    if ((_17955 & 1) == 0)
                    {
                        _25725 = _1777._m0[_17957].xy;
                    }
                    else
                    {
                        _25725 = _1777._m0[_17957].zw;
                    }
                    int _17993 = _17953 + _26865;
                    int _17995 = _17993 >> 1;
                    uint2 _25726;
                    if ((_17993 & 1) == 0)
                    {
                        _25726 = _1777._m0[_17995].xy;
                    }
                    else
                    {
                        _25726 = _1777._m0[_17995].zw;
                    }
                    float3 _17855 = float3(_17783.x);
                    float3 _17149 = mix(mix(mix(float3(float2(as_type<half2>(_25706.x)), float2(as_type<half2>(_25706.y)).x), float3(float2(as_type<half2>(_25708.x)), float2(as_type<half2>(_25708.y)).x), _17568), mix(float3(float2(as_type<half2>(_25711.x)), float2(as_type<half2>(_25711.y)).x), float3(float2(as_type<half2>(_25712.x)), float2(as_type<half2>(_25712.y)).x), _17568), float3(_17496.y)), mix(mix(float3(float2(as_type<half2>(_25720.x)), float2(as_type<half2>(_25720.y)).x), float3(float2(as_type<half2>(_25722.x)), float2(as_type<half2>(_25722.y)).x), _17855), mix(float3(float2(as_type<half2>(_25725.x)), float2(as_type<half2>(_25725.y)).x), float3(float2(as_type<half2>(_25726.x)), float2(as_type<half2>(_25726.y)).x), _17855), float3(_17783.y)), float3(_17410 - float(_17413))) * _17286.w;
                    float _17153 = _25696 * (1.0 - _25695);
                    _26692 = _25761 + (_17149 * _17153);
                    _26691 = _25695 + _17153;
                }
                float3 _17171 = _25761 + (_25679 * (1.0 - _25695));
                bool _5440;
                if (_4838)
                {
                    _5440 = _351._m33.z > 0.5;
                }
                else
                {
                    _5440 = _4838;
                }
                float3 _25871;
                if (_5440)
                {
                    float3 _25837;
                    do
                    {
                        float _18080 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4790, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25428));
                        if (_18080 <= 0.0)
                        {
                            _25837 = _17171;
                            break;
                        }
                        float4 _18105 = _351._m30 * float4(in.m_4060 + ((_25456 - (_351._m31.xyz * dot(_25456, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18118 = ((float2(_18105.x, -_18105.y) / float2(_18105.w)) * 0.5) + float2(0.5);
                        float _18122 = _351._m32.z * _25428;
                        float3 _25835;
                        float _25836;
                        _25836 = 0.0;
                        _25835 = float3(0.0);
                        for (int _25834 = 0; _25834 < 12; )
                        {
                            float _18129 = float(_25834);
                            float _18137 = _18129 * 2.3999631404876708984375;
                            float2 _18149 = _18118 + (float2(cos(_18137) * _351._m33.y, sin(_18137)) * (sqrt((_18129 + 0.5) * 0.083333335816860198974609375) * _18122));
                            float2 _18154 = fast::min(_18149, float2(1.0) - _18149);
                            float _18160 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18154.x, _18154.y));
                            float4 _18168 = _4373.sample(_3028, fast::clamp(_18149, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18170 = _18168.xyz;
                            _25836 += (_18168.w * _18160);
                            _25835 += ((_18170 / (float3(1.0) - fast::min(_18170, float3(0.99500000476837158203125)))) * _18160);
                            _25834++;
                            continue;
                        }
                        _25837 = mix(_17171, (_25835 * float3(0.083333335816860198974609375)) + (_17171 * (1.0 - (_25836 * 0.083333335816860198974609375))), float3(_18080));
                        break;
                    } while(false);
                    _25871 = _25837;
                }
                else
                {
                    _25871 = _17171;
                }
                _25870 = _25871;
            }
            else
            {
                _25870 = _25601;
            }
            _26129 = _5358 + (((_5347 * (_25642 - _25592)) + (_5342 * (_25870 - _25601))) * _25620);
        }
        else
        {
            _26129 = _5358;
        }
        float3 _26207;
        if (_351._m13.w > 0.5)
        {
            float2 _18234 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18262 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18234.y) * _351._m13.x) + _18234.x);
            uint _18264 = _18262 >> uint(2);
            uint _18266 = _18262 & 3u;
            uint _18270 = _4188._m0[_18264][_18266] & 65535u;
            uint _18272 = _4188._m0[_18264][_18266] >> uint(16);
            float3 _26128;
            _26128 = _26129;
            float3 _5569;
            spvUnsafeArray<float2, 3> _18836;
            spvUnsafeArray<float2, 3> _18837;
            spvUnsafeArray<float2, 3> _19199;
            spvUnsafeArray<float2, 3> _19200;
            for (uint _25972 = _18270; _25972 < (_18270 + _18272); _26128 = _5569, _25972++)
            {
                uint _18278 = _25972 / 3u;
                uint _18291 = (_4209._m0[_18278 >> uint(2)][_18278 & 3u] >> ((_25972 - (_18278 * 3u)) * 10u)) & 1023u;
                float3 _18308 = _4053._m0[_18291].xyz - in.m_4060;
                float _18311 = dot(_18308, _18308);
                float _18315 = _18311 * _4053._m0[_18291].w;
                float _18320 = fast::clamp(1.0 - (_18315 * _18315), 0.0, 1.0);
                float3 _18325 = _18308 * rsqrt(fast::max(_18311, 9.9999999392252902907785028219223e-09));
                float _18343 = fast::clamp((dot(-_18325, _4095._m0[_18291].xyz) * _4087._m0[_18291].w) + _4095._m0[_18291].w, 0.0, 1.0);
                float3 _18356 = _4087._m0[_18291].xyz * ((((_18320 * _18320) * _18343) * _18343) / fast::max(_18311, 9.9999997473787516355514526367188e-05));
                float3 _26126;
                if (_4795)
                {
                    float _26009;
                    do
                    {
                        uint _18394 = uint(_351._m21.z);
                        if (_18291 < _18394)
                        {
                            float _18416 = _351._m26[_18291].z * fast::max((_351._m15[_18291] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _18440 = _351._m15[_18291] * float4((in.m_4060 + (_4790 * (_18416 * _351._m25.x))) + (_18325 * (_18416 * _351._m25.y)), 1.0);
                            float _18442 = _18440.w;
                            if (_18442 <= 0.0)
                            {
                                _26009 = 1.0;
                                break;
                            }
                            float3 _18451 = _18440.xyz / float3(_18442);
                            float _18453 = _18451.x;
                            bool _18454 = _18453 < 0.0;
                            bool _18461;
                            if (!_18454)
                            {
                                _18461 = _18453 > 1.0;
                            }
                            else
                            {
                                _18461 = _18454;
                            }
                            bool _18468;
                            if (!_18461)
                            {
                                _18468 = _18451.y < 0.0;
                            }
                            else
                            {
                                _18468 = _18461;
                            }
                            bool _18475;
                            if (!_18468)
                            {
                                _18475 = _18451.y > 1.0;
                            }
                            else
                            {
                                _18475 = _18468;
                            }
                            bool _18482;
                            if (!_18475)
                            {
                                _18482 = _18451.z > 1.0;
                            }
                            else
                            {
                                _18482 = _18475;
                            }
                            if (_18482)
                            {
                                _26009 = 1.0;
                                break;
                            }
                            float _18488 = _18451.z;
                            float2 _18661 = _351._m26[_18291].xy + (_18451.xy * _351._m23.zw);
                            float2 _18674 = _351._m22.xy * 0.5;
                            float4 _18687 = float4(_351._m26[_18291].xy + _18674, (_351._m26[_18291].xy + _351._m23.zw) - _18674);
                            float _26007;
                            do
                            {
                                int _18704 = int(_351._m25.z);
                                if (_18704 > 0)
                                {
                                    float2 _18738 = _351._m22.xy * _351._m25.w;
                                    float _18740 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18748 = 1.0 / float(_18704);
                                    float _26005;
                                    float _26006;
                                    float2 _26008;
                                    _26008 = float2(cos(_18740), sin(_18740));
                                    _26006 = 0.0;
                                    _26005 = 0.0;
                                    for (int _26004 = 0; _26004 < _18704; )
                                    {
                                        float _18759 = (float(_26004) + 0.5) * _18748;
                                        float2 _18763 = _26008 * sqrt(_18759);
                                        float _18766 = 1.0 - (0.5 * _18759);
                                        _26008 = float2((_26008.x * (-0.7373688220977783203125)) - (_26008.y * 0.675490319728851318359375), (_26008.x * 0.675490319728851318359375) + (_26008.y * (-0.7373688220977783203125)));
                                        _26006 += _18766;
                                        _26005 += (_18766 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18661 + (_18763 * _18738), _18687.xy, _18687.zw), _18488).xy, _18488));
                                        _26004++;
                                        continue;
                                    }
                                    _26007 = _26005 / _26006;
                                    break;
                                }
                                float _26003;
                                do
                                {
                                    int _18852 = int(_351._m22.z);
                                    if (_18852 <= 0)
                                    {
                                        float2 _18862 = fast::clamp(_18661, _18687.xy, _18687.zw);
                                        _26003 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18862, _18488).xy, _18488);
                                        break;
                                    }
                                    float2 _18875 = (_18661 / _351._m22.xy) + float2(0.5);
                                    float2 _18876 = floor(_18875);
                                    float2 _18881 = _18875 - _18876;
                                    float2 _18884 = _18876 - float2(0.5);
                                    bool _18888 = _18852 == 1;
                                    if (_18888)
                                    {
                                        float2 _18891 = _18881 * 2.0;
                                        _18836[0] = float2(3.0) - _18891;
                                        _18836[1] = float2(1.0) + _18891;
                                        _18837[0] = ((float2(2.0) - _18881) / _18836[0]) - float2(1.0);
                                        _18837[1] = (_18881 / _18836[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18918 = _18881 * 3.0;
                                        _18836[0] = float2(4.0) - _18918;
                                        _18836[1] = float2(7.0);
                                        _18836[2] = float2(1.0) + _18918;
                                        _18837[0] = ((float2(3.0) - (_18881 * 2.0)) / _18836[0]) - float2(2.0);
                                        _18837[1] = (float2(3.0) + _18881) / _18836[1];
                                        _18837[2] = (_18881 / _18836[2]) + float2(2.0);
                                    }
                                    int _26867 = _18888 ? 2 : 3;
                                    int _25993;
                                    float _25996;
                                    _25996 = 0.0;
                                    _25993 = 0;
                                    float _26002;
                                    for (; _25993 < _26867; _25996 = _26002, _25993++)
                                    {
                                        _26002 = _25996;
                                        for (int _25999 = 0; _25999 < _26867; )
                                        {
                                            _26002 += ((_18836[_25999].x * _18836[_25993].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18884 + float2(_18837[_25999].x, _18837[_25993].y)), _18687.xy, _18687.zw), _18488).xy, _18488));
                                            _25999++;
                                            continue;
                                        }
                                    }
                                    _26003 = _25996 * (_18888 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26007 = _26003;
                                break;
                            } while(false);
                            _26009 = _26007;
                            break;
                        }
                        uint _18500 = _18291 - _18394;
                        if (_18500 >= uint(_351._m21.w))
                        {
                            _26009 = 1.0;
                            break;
                        }
                        float _18521 = _351._m27[_18500].w * length(in.m_4060 - _351._m27[_18500].xyz);
                        float3 _18539 = ((in.m_4060 + (_4790 * (_18521 * _351._m25.x))) + (_18325 * (_18521 * _351._m25.y))) - _351._m27[_18500].xyz;
                        float3 _18541 = abs(_18539);
                        float _18543 = _18541.x;
                        float _18545 = _18541.y;
                        bool _18546 = _18543 >= _18545;
                        bool _18554;
                        if (_18546)
                        {
                            _18554 = _18543 >= _18541.z;
                        }
                        else
                        {
                            _18554 = _18546;
                        }
                        float _25973;
                        int _25975;
                        if (_18554)
                        {
                            _25975 = (_18539.x > 0.0) ? 0 : 1;
                            _25973 = _18543;
                        }
                        else
                        {
                            float _18566 = _18541.z;
                            bool _18567 = _18545 >= _18566;
                            int _25976;
                            if (_18567)
                            {
                                _25976 = (_18539.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25976 = (_18539.z > 0.0) ? 4 : 5;
                            }
                            _25975 = _25976;
                            _25973 = _18567 ? _18545 : _18566;
                        }
                        if (_25973 <= 0.0)
                        {
                            _26009 = 1.0;
                            break;
                        }
                        float2 _18604 = float2(dot(_18539, _1272[_25975]), dot(_18539, _1281[_25975])) / float2(_25973 * _351._m24.z);
                        float _18611 = _351._m28[_18500].z + (_351._m28[_18500].w / _25973);
                        if (_18611 > 1.0)
                        {
                            _26009 = 1.0;
                            break;
                        }
                        float2 _18629 = _351._m28[_18500].xy + (float2(float(spvSMod(_25975, 3)), float(_25975 / 3)) * _351._m24.xy);
                        float2 _19024 = _18629 + (float2(0.5 + (0.5 * _18604.x), 0.5 - (0.5 * _18604.y)) * _351._m24.xy);
                        float2 _19037 = _351._m22.xy * 0.5;
                        float4 _19050 = float4(_18629 + _19037, (_18629 + _351._m24.xy) - _19037);
                        float _25991;
                        do
                        {
                            int _19067 = int(_351._m25.z);
                            if (_19067 > 0)
                            {
                                float2 _19101 = _351._m22.xy * _351._m25.w;
                                float _19103 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19111 = 1.0 / float(_19067);
                                float _25989;
                                float _25990;
                                float2 _25992;
                                _25992 = float2(cos(_19103), sin(_19103));
                                _25990 = 0.0;
                                _25989 = 0.0;
                                for (int _25988 = 0; _25988 < _19067; )
                                {
                                    float _19122 = (float(_25988) + 0.5) * _19111;
                                    float2 _19126 = _25992 * sqrt(_19122);
                                    float _19129 = 1.0 - (0.5 * _19122);
                                    _25992 = float2((_25992.x * (-0.7373688220977783203125)) - (_25992.y * 0.675490319728851318359375), (_25992.x * 0.675490319728851318359375) + (_25992.y * (-0.7373688220977783203125)));
                                    _25990 += _19129;
                                    _25989 += (_19129 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19024 + (_19126 * _19101), _19050.xy, _19050.zw), _18611).xy, _18611));
                                    _25988++;
                                    continue;
                                }
                                _25991 = _25989 / _25990;
                                break;
                            }
                            float _25987;
                            do
                            {
                                int _19215 = int(_351._m22.z);
                                if (_19215 <= 0)
                                {
                                    _25987 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19024, _19050.xy, _19050.zw), _18611).xy, _18611);
                                    break;
                                }
                                float2 _19238 = (_19024 / _351._m22.xy) + float2(0.5);
                                float2 _19239 = floor(_19238);
                                float2 _19244 = _19238 - _19239;
                                float2 _19247 = _19239 - float2(0.5);
                                bool _19251 = _19215 == 1;
                                if (_19251)
                                {
                                    float2 _19254 = _19244 * 2.0;
                                    _19199[0] = float2(3.0) - _19254;
                                    _19199[1] = float2(1.0) + _19254;
                                    _19200[0] = ((float2(2.0) - _19244) / _19199[0]) - float2(1.0);
                                    _19200[1] = (_19244 / _19199[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19281 = _19244 * 3.0;
                                    _19199[0] = float2(4.0) - _19281;
                                    _19199[1] = float2(7.0);
                                    _19199[2] = float2(1.0) + _19281;
                                    _19200[0] = ((float2(3.0) - (_19244 * 2.0)) / _19199[0]) - float2(2.0);
                                    _19200[1] = (float2(3.0) + _19244) / _19199[1];
                                    _19200[2] = (_19244 / _19199[2]) + float2(2.0);
                                }
                                int _26870 = _19251 ? 2 : 3;
                                int _25977;
                                float _25980;
                                _25980 = 0.0;
                                _25977 = 0;
                                float _25986;
                                for (; _25977 < _26870; _25980 = _25986, _25977++)
                                {
                                    _25986 = _25980;
                                    for (int _25983 = 0; _25983 < _26870; )
                                    {
                                        _25986 += ((_19199[_25983].x * _19199[_25977].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19247 + float2(_19200[_25983].x, _19200[_25977].y)), _19050.xy, _19050.zw), _18611).xy, _18611));
                                        _25983++;
                                        continue;
                                    }
                                }
                                _25987 = _25980 * (_19251 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25991 = _25987;
                            break;
                        } while(false);
                        _26009 = _25991;
                        break;
                    } while(false);
                    _26126 = _18356 * _26009;
                }
                else
                {
                    _26126 = _18356;
                }
                float3 _5521 = fast::normalize(_18325 + _4779);
                float _5526 = fast::clamp(dot(_25456, _18325), 0.0, 1.0);
                float _5531 = fast::clamp(dot(_25456, _5521), 0.0, 1.0);
                float3 _19386 = _5134 + (_13100 * powr(1.0 - fast::clamp(dot(_4779, _5521), 0.0, 1.0), 5.0));
                float _19400 = ((_5531 * _5531) * _13115) + 1.0;
                _5569 = _26128 + (((((float3(1.0) - _19386) * _5128) + ((_19386 * ((_13110 / ((3.1415927410125732421875 * _19400) * _19400)) * (0.5 / fast::max((_5526 * _13141) + (_25506 * sqrt(((_5526 * _5526) * _13137) + _13110)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5526) * _26126);
            }
            _26207 = _26128;
        }
        else
        {
            _26207 = _26129;
        }
        _26203 = _26207;
    }
    float4 _5586 = _5581.sample(_3028, _4440);
    float _5604 = -length(_4778);
    float _26293;
    if (_351._m9.w != 0.0)
    {
        float _5628 = _351._m9.w * (in.m_4060 - _351._m6.xyz).y;
        float _26290;
        if (abs(_5628) < 9.9999997473787516355514526367188e-05)
        {
            _26290 = 1.0 - (0.5 * _5628);
        }
        else
        {
            _26290 = (1.0 - exp(fast::min(-_5628, 60.0))) / _5628;
        }
        _26293 = 1.0 - exp((_5604 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26290);
    }
    else
    {
        _26293 = 1.0 - exp(_5604 * _351._m7.w);
    }
    float3 _26344;
    if (_351._m34.z > 0.5)
    {
        float3 _26304;
        if (_351._m29.x > 0.5)
        {
            float _19499 = (_351._m29.z * _25456.x) - (_351._m29.w * _25456.z);
            float _19512 = (_351._m29.w * _25456.x) + (_351._m29.z * _25456.z);
            float _19530 = 1.09254801273345947265625 * _19499;
            spvUnsafeArray<float, 9> _22515 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25456.y, 0.48860299587249755859375 * _19512, 0.48860299587249755859375 * _19499, _19530 * _25456.y, (1.09254801273345947265625 * _25456.y) * _19512, 0.3153919875621795654296875 * (((3.0 * _19512) * _19512) - 1.0), _19530 * _19512, 0.546274006366729736328125 * ((_19499 * _19499) - (_25456.y * _25456.y)) });
            spvUnsafeArray<float, 9> _19444 = _22515;
            float3 _26303;
            _26303 = float3(0.0);
            for (int _26302 = 0; _26302 < 9; )
            {
                _26303 += (_3026.read(uint2((int2(496, 256) + int2(_26302, 0))), 0).xyz * _19444[_26302]);
                _26302++;
                continue;
            }
            _26304 = fast::max(_26303, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26304 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25456.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26309;
        if (_351._m34.y > 0.5)
        {
            int _19707 = int(_351._m34.y);
            int _19710 = int(_351._m34.x);
            float3 _26308;
            _26308 = _26304;
            float3 _26721;
            for (int _26307 = 0; _26307 < _19707; _26308 = _26721, _26307++)
            {
                int _19722 = 8 * (_19710 + _26307);
                float4 _19931 = as_type<float4>(_1777._m0[_19722 + 3]);
                float4 _19975 = as_type<float4>(_1777._m0[_19722]);
                float4 _19981 = as_type<float4>(_1777._m0[_19722 + 1]);
                float4 _19987 = as_type<float4>(_1777._m0[_19722 + 2]);
                float3 _19949 = _19975.xyz;
                float _19953 = _19975.w;
                float3 _19956 = _19981.xyz;
                float _19960 = _19981.w;
                float3 _19963 = _19987.xyz;
                float _19967 = _19987.w;
                float3 _19969 = float3(dot(_19949, in.m_4060) + _19953, dot(_19956, in.m_4060) + _19960, dot(_19963, in.m_4060) + _19967);
                float3 _19731 = _19931.xyz;
                float _19733 = _19931.w;
                float _26517;
                do
                {
                    float3 _19999 = _19731 - abs(_19969);
                    float _20007 = fast::min(_19999.x, fast::min(_19999.y, _19999.z));
                    if (_20007 <= 0.0)
                    {
                        _26517 = 0.0;
                        break;
                    }
                    if (_19733 <= 0.0)
                    {
                        _26517 = 1.0;
                        break;
                    }
                    float _20019 = fast::min(_20007 / _19733, 1.0);
                    _26517 = (_20019 * _20019) * (3.0 - (2.0 * _20019));
                    break;
                } while(false);
                if (_26517 <= 0.0)
                {
                    _26721 = _26308;
                    continue;
                }
                float3 _19742 = as_type<float4>(_1777._m0[_19722 + 4]).xyz;
                float4 _20040 = as_type<float4>(_1777._m0[_19722 + 5]);
                int _20046 = int(((device uint*)&_1777._m0[_19722 + 6])[0u]);
                float _20056 = dot(_19949, _25456);
                float _20062 = dot(_19956, _25456);
                float _20068 = dot(_19963, _25456);
                float3 _20069 = float3(_20056, _20062, _20068);
                float3 _19762 = (in.m_4060 + (_25456 * _20040.x)) + (_4779 * _20040.y);
                float3 _19781 = fast::clamp((((float3(dot(_19949, _19762) + _19953, dot(_19956, _19762) + _19960, dot(_19963, _19762) + _19967) + _19731) / fast::max(_19731 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19742) - float3(0.5), float3(0.0), _19742 - float3(1.0));
                int3 _19783 = int3(_19742);
                int3 _19790 = min(int3(_19781), max((_19783 - int3(2)), int3(0)));
                float3 _19794 = _19781 - float3(_19790);
                float _20149 = 0.48860299587249755859375 * _20062;
                float _20152 = 0.48860299587249755859375 * _20068;
                float _20155 = 0.48860299587249755859375 * _20056;
                float _20160 = 1.09254801273345947265625 * _20056;
                float _20163 = _20160 * _20062;
                float _20169 = (1.09254801273345947265625 * _20062) * _20068;
                float _20177 = 0.3153919875621795654296875 * (((3.0 * _20068) * _20068) - 1.0);
                float _20183 = _20160 * _20068;
                float _20197 = 0.546274006366729736328125 * ((_20056 * _20056) - (_20062 * _20062));
                int3 _20216 = _19783 - int3(1);
                int3 _20217 = min(_19790, _20216);
                int _20222 = _19783.x;
                int _20226 = _19783.y;
                int _20234 = _20046 + ((_20217.x + (_20222 * (_20217.y + (_20226 * _20217.z)))) * 4);
                float3 _20237 = float3(1.0) - _19794;
                float3 _20255 = (((((float3(_20217) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _20265 = dot(_20255 * rsqrt(fast::max(dot(_20255, _20255), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                float _20268 = _20237.x;
                float _20270 = _20237.y;
                float _20271 = _20268 * _20270;
                float _20273 = _20237.z;
                int _20297 = _20234 + 3;
                float _20283 = ((_20271 * _20273) * ((0.25 * (_20265 * _20265)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20297])[1u])).y > 0.5);
                int _20327 = _20234 + 1;
                int _20331 = _20234 + 2;
                float2 _20343 = float2(as_type<half2>(_1777._m0[_20234].y));
                float2 _20352 = float2(as_type<half2>(_1777._m0[_20327].x));
                float2 _20361 = float2(as_type<half2>(_1777._m0[_20327].w));
                float2 _20370 = float2(as_type<half2>(_1777._m0[_20331].z));
                float3 _20458 = (((((((float3(float2(as_type<half2>(_1777._m0[_20234].x)), _20343.x) * 0.2820949852466583251953125) + (float3(_20343.y, float2(as_type<half2>(_1777._m0[_20234].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_20234].w)), _20352.x) * _20152)) + (float3(_20352.y, float2(as_type<half2>(_1777._m0[_20327].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_20327].z)), _20361.x) * _20163)) + (float3(_20361.y, float2(as_type<half2>(_1777._m0[_20331].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_20331].y)), _20370.x) * _20177)) + (float3(_20370.y, float2(as_type<half2>(_1777._m0[_20331].w))) * _20183);
                int3 _20486 = min((_19790 + int3(1, 0, 0)), _20216);
                int _20503 = _20046 + ((_20486.x + (_20222 * (_20486.y + (_20226 * _20486.z)))) * 4);
                float3 _20524 = (((((float3(_20486) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _20534 = dot(_20524 * rsqrt(fast::max(dot(_20524, _20524), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                float _20540 = _19794.x * _20270;
                int _20566 = _20503 + 3;
                float _20552 = ((_20540 * _20273) * ((0.25 * (_20534 * _20534)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20566])[1u])).y > 0.5);
                int _20596 = _20503 + 1;
                int _20600 = _20503 + 2;
                float2 _20612 = float2(as_type<half2>(_1777._m0[_20503].y));
                float2 _20621 = float2(as_type<half2>(_1777._m0[_20596].x));
                float2 _20630 = float2(as_type<half2>(_1777._m0[_20596].w));
                float2 _20639 = float2(as_type<half2>(_1777._m0[_20600].z));
                float3 _20727 = (((((((float3(float2(as_type<half2>(_1777._m0[_20503].x)), _20612.x) * 0.2820949852466583251953125) + (float3(_20612.y, float2(as_type<half2>(_1777._m0[_20503].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_20503].w)), _20621.x) * _20152)) + (float3(_20621.y, float2(as_type<half2>(_1777._m0[_20596].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_20596].z)), _20630.x) * _20163)) + (float3(_20630.y, float2(as_type<half2>(_1777._m0[_20600].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_20600].y)), _20639.x) * _20177)) + (float3(_20639.y, float2(as_type<half2>(_1777._m0[_20600].w))) * _20183);
                int3 _20755 = min((_19790 + int3(0, 1, 0)), _20216);
                int _20772 = _20046 + ((_20755.x + (_20222 * (_20755.y + (_20226 * _20755.z)))) * 4);
                float3 _20793 = (((((float3(_20755) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _20803 = dot(_20793 * rsqrt(fast::max(dot(_20793, _20793), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                float _20809 = _20268 * _19794.y;
                int _20835 = _20772 + 3;
                float _20821 = ((_20809 * _20273) * ((0.25 * (_20803 * _20803)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20835])[1u])).y > 0.5);
                int _20865 = _20772 + 1;
                int _20869 = _20772 + 2;
                float2 _20881 = float2(as_type<half2>(_1777._m0[_20772].y));
                float2 _20890 = float2(as_type<half2>(_1777._m0[_20865].x));
                float2 _20899 = float2(as_type<half2>(_1777._m0[_20865].w));
                float2 _20908 = float2(as_type<half2>(_1777._m0[_20869].z));
                float3 _20996 = (((((((float3(float2(as_type<half2>(_1777._m0[_20772].x)), _20881.x) * 0.2820949852466583251953125) + (float3(_20881.y, float2(as_type<half2>(_1777._m0[_20772].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_20772].w)), _20890.x) * _20152)) + (float3(_20890.y, float2(as_type<half2>(_1777._m0[_20865].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_20865].z)), _20899.x) * _20163)) + (float3(_20899.y, float2(as_type<half2>(_1777._m0[_20869].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_20869].y)), _20908.x) * _20177)) + (float3(_20908.y, float2(as_type<half2>(_1777._m0[_20869].w))) * _20183);
                int3 _21024 = min((_19790 + int3(1, 1, 0)), _20216);
                int _21041 = _20046 + ((_21024.x + (_20222 * (_21024.y + (_20226 * _21024.z)))) * 4);
                float3 _21062 = (((((float3(_21024) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _21072 = dot(_21062 * rsqrt(fast::max(dot(_21062, _21062), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                float _21078 = _19794.x * _19794.y;
                int _21104 = _21041 + 3;
                float _21090 = ((_21078 * _20273) * ((0.25 * (_21072 * _21072)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21104])[1u])).y > 0.5);
                int _21134 = _21041 + 1;
                int _21138 = _21041 + 2;
                float2 _21150 = float2(as_type<half2>(_1777._m0[_21041].y));
                float2 _21159 = float2(as_type<half2>(_1777._m0[_21134].x));
                float2 _21168 = float2(as_type<half2>(_1777._m0[_21134].w));
                float2 _21177 = float2(as_type<half2>(_1777._m0[_21138].z));
                float3 _21265 = (((((((float3(float2(as_type<half2>(_1777._m0[_21041].x)), _21150.x) * 0.2820949852466583251953125) + (float3(_21150.y, float2(as_type<half2>(_1777._m0[_21041].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_21041].w)), _21159.x) * _20152)) + (float3(_21159.y, float2(as_type<half2>(_1777._m0[_21134].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21134].z)), _21168.x) * _20163)) + (float3(_21168.y, float2(as_type<half2>(_1777._m0[_21138].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_21138].y)), _21177.x) * _20177)) + (float3(_21177.y, float2(as_type<half2>(_1777._m0[_21138].w))) * _20183);
                int3 _21293 = min((_19790 + int3(0, 0, 1)), _20216);
                int _21310 = _20046 + ((_21293.x + (_20222 * (_21293.y + (_20226 * _21293.z)))) * 4);
                float3 _21331 = (((((float3(_21293) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _21341 = dot(_21331 * rsqrt(fast::max(dot(_21331, _21331), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                int _21373 = _21310 + 3;
                float _21359 = ((_20271 * _19794.z) * ((0.25 * (_21341 * _21341)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21373])[1u])).y > 0.5);
                int _21403 = _21310 + 1;
                int _21407 = _21310 + 2;
                float2 _21419 = float2(as_type<half2>(_1777._m0[_21310].y));
                float2 _21428 = float2(as_type<half2>(_1777._m0[_21403].x));
                float2 _21437 = float2(as_type<half2>(_1777._m0[_21403].w));
                float2 _21446 = float2(as_type<half2>(_1777._m0[_21407].z));
                float3 _21534 = (((((((float3(float2(as_type<half2>(_1777._m0[_21310].x)), _21419.x) * 0.2820949852466583251953125) + (float3(_21419.y, float2(as_type<half2>(_1777._m0[_21310].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_21310].w)), _21428.x) * _20152)) + (float3(_21428.y, float2(as_type<half2>(_1777._m0[_21403].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21403].z)), _21437.x) * _20163)) + (float3(_21437.y, float2(as_type<half2>(_1777._m0[_21407].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_21407].y)), _21446.x) * _20177)) + (float3(_21446.y, float2(as_type<half2>(_1777._m0[_21407].w))) * _20183);
                float4 _19861 = (((float4((_20458 + (float3(float2(as_type<half2>(_1777._m0[_20297].x)), float2(as_type<half2>(_1777._m0[_20297].y)).x) * _20197)) * _20283, _20283) + float4((_20727 + (float3(float2(as_type<half2>(_1777._m0[_20566].x)), float2(as_type<half2>(_1777._m0[_20566].y)).x) * _20197)) * _20552, _20552)) + float4((_20996 + (float3(float2(as_type<half2>(_1777._m0[_20835].x)), float2(as_type<half2>(_1777._m0[_20835].y)).x) * _20197)) * _20821, _20821)) + float4((_21265 + (float3(float2(as_type<half2>(_1777._m0[_21104].x)), float2(as_type<half2>(_1777._m0[_21104].y)).x) * _20197)) * _21090, _21090)) + float4((_21534 + (float3(float2(as_type<half2>(_1777._m0[_21373].x)), float2(as_type<half2>(_1777._m0[_21373].y)).x) * _20197)) * _21359, _21359);
                int3 _21562 = min((_19790 + int3(1, 0, 1)), _20216);
                int _21579 = _20046 + ((_21562.x + (_20222 * (_21562.y + (_20226 * _21562.z)))) * 4);
                float3 _21600 = (((((float3(_21562) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _21610 = dot(_21600 * rsqrt(fast::max(dot(_21600, _21600), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                int _21642 = _21579 + 3;
                float _21628 = ((_20540 * _19794.z) * ((0.25 * (_21610 * _21610)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21642])[1u])).y > 0.5);
                int _21672 = _21579 + 1;
                int _21676 = _21579 + 2;
                float2 _21688 = float2(as_type<half2>(_1777._m0[_21579].y));
                float2 _21697 = float2(as_type<half2>(_1777._m0[_21672].x));
                float2 _21706 = float2(as_type<half2>(_1777._m0[_21672].w));
                float2 _21715 = float2(as_type<half2>(_1777._m0[_21676].z));
                float3 _21803 = (((((((float3(float2(as_type<half2>(_1777._m0[_21579].x)), _21688.x) * 0.2820949852466583251953125) + (float3(_21688.y, float2(as_type<half2>(_1777._m0[_21579].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_21579].w)), _21697.x) * _20152)) + (float3(_21697.y, float2(as_type<half2>(_1777._m0[_21672].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21672].z)), _21706.x) * _20163)) + (float3(_21706.y, float2(as_type<half2>(_1777._m0[_21676].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_21676].y)), _21715.x) * _20177)) + (float3(_21715.y, float2(as_type<half2>(_1777._m0[_21676].w))) * _20183);
                int3 _21831 = min((_19790 + int3(0, 1, 1)), _20216);
                int _21848 = _20046 + ((_21831.x + (_20222 * (_21831.y + (_20226 * _21831.z)))) * 4);
                float3 _21869 = (((((float3(_21831) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _21879 = dot(_21869 * rsqrt(fast::max(dot(_21869, _21869), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                int _21911 = _21848 + 3;
                float _21897 = ((_20809 * _19794.z) * ((0.25 * (_21879 * _21879)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21911])[1u])).y > 0.5);
                int _21941 = _21848 + 1;
                int _21945 = _21848 + 2;
                float2 _21957 = float2(as_type<half2>(_1777._m0[_21848].y));
                float2 _21966 = float2(as_type<half2>(_1777._m0[_21941].x));
                float2 _21975 = float2(as_type<half2>(_1777._m0[_21941].w));
                float2 _21984 = float2(as_type<half2>(_1777._m0[_21945].z));
                float3 _22072 = (((((((float3(float2(as_type<half2>(_1777._m0[_21848].x)), _21957.x) * 0.2820949852466583251953125) + (float3(_21957.y, float2(as_type<half2>(_1777._m0[_21848].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_21848].w)), _21966.x) * _20152)) + (float3(_21966.y, float2(as_type<half2>(_1777._m0[_21941].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_21941].z)), _21975.x) * _20163)) + (float3(_21975.y, float2(as_type<half2>(_1777._m0[_21945].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_21945].y)), _21984.x) * _20177)) + (float3(_21984.y, float2(as_type<half2>(_1777._m0[_21945].w))) * _20183);
                int3 _22100 = min((_19790 + int3(1)), _20216);
                int _22117 = _20046 + ((_22100.x + (_20222 * (_22100.y + (_20226 * _22100.z)))) * 4);
                float3 _22138 = (((((float3(_22100) + float3(0.5)) / _19742) * _19731) * 2.0) - _19731) - _19969;
                float _22148 = dot(_22138 * rsqrt(fast::max(dot(_22138, _22138), 1.0000000133514319600180897396058e-10)), _20069) + 1.0;
                int _22180 = _22117 + 3;
                float _22166 = ((_21078 * _19794.z) * ((0.25 * (_22148 * _22148)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_22180])[1u])).y > 0.5);
                int _22210 = _22117 + 1;
                int _22214 = _22117 + 2;
                float2 _22226 = float2(as_type<half2>(_1777._m0[_22117].y));
                float2 _22235 = float2(as_type<half2>(_1777._m0[_22210].x));
                float2 _22244 = float2(as_type<half2>(_1777._m0[_22210].w));
                float2 _22253 = float2(as_type<half2>(_1777._m0[_22214].z));
                float3 _22341 = (((((((float3(float2(as_type<half2>(_1777._m0[_22117].x)), _22226.x) * 0.2820949852466583251953125) + (float3(_22226.y, float2(as_type<half2>(_1777._m0[_22117].z))) * _20149)) + (float3(float2(as_type<half2>(_1777._m0[_22117].w)), _22235.x) * _20152)) + (float3(_22235.y, float2(as_type<half2>(_1777._m0[_22210].y))) * _20155)) + (float3(float2(as_type<half2>(_1777._m0[_22210].z)), _22244.x) * _20163)) + (float3(_22244.y, float2(as_type<half2>(_1777._m0[_22214].x))) * _20169)) + (float3(float2(as_type<half2>(_1777._m0[_22214].y)), _22253.x) * _20177)) + (float3(_22253.y, float2(as_type<half2>(_1777._m0[_22214].w))) * _20183);
                float4 _19900 = ((_19861 + float4((_21803 + (float3(float2(as_type<half2>(_1777._m0[_21642].x)), float2(as_type<half2>(_1777._m0[_21642].y)).x) * _20197)) * _21628, _21628)) + float4((_22072 + (float3(float2(as_type<half2>(_1777._m0[_21911].x)), float2(as_type<half2>(_1777._m0[_21911].y)).x) * _20197)) * _21897, _21897)) + float4((_22341 + (float3(float2(as_type<half2>(_1777._m0[_22180].x)), float2(as_type<half2>(_1777._m0[_22180].y)).x) * _20197)) * _22166, _22166);
                float _19904 = _19900.w;
                float3 _26722;
                if (_19904 > 9.9999997473787516355514526367188e-06)
                {
                    _26722 = mix(_26308, (fast::max(_19900.xyz, float3(0.0)) / float3(_19904)) * _20040.z, float3(_26517));
                }
                else
                {
                    _26722 = _26308;
                }
                _26721 = _26722;
            }
            _26309 = _26308;
        }
        else
        {
            _26309 = _26304;
        }
        _26344 = _26309 * _25620;
    }
    else
    {
        _26344 = mix(mix(_26203, _25437, float3(_3371._m1.y)) + ((_3371._m5.xyz * _5586.xyz) * (float3(1.0) + in.m_4792.yzw)), _351._m7.xyz, float3(_26293));
    }
    float3 _26345;
    if (_351._m33.w > 0.5)
    {
        _26345 = _26344 / (float3(1.0) + _26344);
    }
    else
    {
        _26345 = _26344;
    }
    out.m_5728 = float4(_26345, in.m_4459.w);
    float2 _26516;
    do
    {
        if (in.m_5738.w <= 0.0)
        {
            _26516 = float2(0.0);
            break;
        }
        _26516 = ((in.m_5738.xy / float2(in.m_5738.w)) - (in.m_5737.xy / float2(in.m_5737.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5736 = _26516;
    return out;
}

