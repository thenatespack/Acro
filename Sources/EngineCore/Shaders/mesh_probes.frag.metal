// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d0c727bc4f18b233
// glsl-fnv1a64: cb0126831d9ecb2b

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

constant float3 _24396 = {};
constant float2 _24434 = {};
constant float4 _24449 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1848 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3083 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5715 [[color(0)]];
    float2 m_5723 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4060 [[user(locn0)]];
    float3 m_3440 [[user(locn1)]];
    float2 m_4426 [[user(locn2)]];
    float4 m_4459 [[user(locn3)]];
    float3 m_3473 [[user(locn4)]];
    float4 m_4779 [[user(locn5)]];
    float4 m_5724 [[user(locn6)]];
    float4 m_5725 [[user(locn7)]];
    float4 m_3445 [[user(locn8)]];
    float3 m_3580 [[user(locn11)]];
    float3 m_3582 [[user(locn12)]];
    float3 m_3584 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3369& _3371 [[buffer(2)]], constant _4051& _4053 [[buffer(3)]], constant _4085& _4087 [[buffer(4)]], constant _4093& _4095 [[buffer(5)]], constant _4186& _4188 [[buffer(6)]], constant _4207& _4209 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1775& _1777 [[buffer(21)]], const device _1468& _1470 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4450 [[texture(1)]], texture2d<float> _4858 [[texture(2)]], texture2d<float> _3836 [[texture(3)]], texture2d<float> _4373 [[texture(4)]], texture2d<float> _5568 [[texture(5)]], texture2d<float> _3026 [[texture(6)]], texture2d<float> _3127 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3028 [[sampler(1)]], sampler _3129 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4440 = float2(dot(_3371._m2.xy, in.m_4426) + _3371._m2.z, dot(_3371._m3.xy, in.m_4426) + _3371._m3.z);
    bool _4444 = _3371._m7.x > 0.0;
    float4 _24365;
    float3 _24383;
    float3 _24403;
    float2 _24422;
    float4 _24441;
    float2 _24466;
    float4 _24486;
    float2 _24513;
    float4 _24535;
    if (_4444)
    {
        float3 _5840 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * fast::normalize(in.m_3440));
        float3 _5846 = fast::max(abs(_5840) - float3(0.5), float3(0.0));
        float3 _5849 = _5846 * _5846;
        float3 _5861 = _5849 / float3(fast::max((_5849.x + _5849.y) + _5849.z, 9.9999999392252902907785028219223e-09));
        float3 _5864 = in.m_3473 * _3371._m7.x;
        float3 _5866 = dfdx(in.m_3473);
        float3 _5868 = _5866 * _3371._m7.x;
        float3 _5870 = dfdy(in.m_3473);
        float3 _5872 = _5870 * _3371._m7.x;
        bool _5931 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float2 _24353;
        if (_5931)
        {
            _24353 = _5864.yz;
        }
        else
        {
            _24353 = float2(_5864.z, -_5864.y);
        }
        float2 _5880 = _24353 + _3371._m7.zw;
        bool _5948 = _3371._m7.y > 1.5;
        float2 _24354;
        if (_5948)
        {
            _24354 = _5864.zx;
        }
        else
        {
            _24354 = _5864.xz;
        }
        float2 _5885 = _24354 + _3371._m7.zw;
        float2 _24355;
        if (_5931)
        {
            _24355 = _5864.yx;
        }
        else
        {
            _24355 = float2(_5864.x, -_5864.y);
        }
        float2 _5890 = _24355 + _3371._m7.zw;
        float2 _24356;
        if (_5931)
        {
            _24356 = _5868.yz;
        }
        else
        {
            _24356 = float2(_5868.z, -_5868.y);
        }
        float2 _24357;
        if (_5931)
        {
            _24357 = _5872.yz;
        }
        else
        {
            _24357 = float2(_5872.z, -_5872.y);
        }
        float4 _5901 = float4(_24356, _24357);
        float2 _24358;
        if (_5948)
        {
            _24358 = _5868.zx;
        }
        else
        {
            _24358 = _5868.xz;
        }
        float2 _24359;
        if (_5948)
        {
            _24359 = _5872.zx;
        }
        else
        {
            _24359 = _5872.xz;
        }
        float4 _5912 = float4(_24358, _24359);
        float2 _24360;
        if (_5931)
        {
            _24360 = _5868.yx;
        }
        else
        {
            _24360 = float2(_5868.x, -_5868.y);
        }
        float2 _24361;
        if (_5931)
        {
            _24361 = _5872.yx;
        }
        else
        {
            _24361 = float2(_5872.x, -_5872.y);
        }
        float4 _5923 = float4(_24360, _24361);
        float _6087 = _5861.x;
        float4 _24362;
        if (_6087 > 0.0)
        {
            _24362 = _4450.sample(_3028, _5880, gradient2d(_5901.xy, _5901.zw)) * _6087;
        }
        else
        {
            _24362 = float4(0.0);
        }
        float _6106 = _5861.y;
        float4 _24363;
        if (_6106 > 0.0)
        {
            _24363 = _24362 + (_4450.sample(_3028, _5885, gradient2d(_5912.xy, _5912.zw)) * _6106);
        }
        else
        {
            _24363 = _24362;
        }
        float _6125 = _5861.z;
        float4 _24364;
        if (_6125 > 0.0)
        {
            _24364 = _24363 + (_4450.sample(_3028, _5890, gradient2d(_5923.xy, _5923.zw)) * _6125);
        }
        else
        {
            _24364 = _24363;
        }
        _24535 = _5923;
        _24513 = _5890;
        _24486 = _5912;
        _24466 = _5885;
        _24441 = _5901;
        _24422 = _5880;
        _24403 = _5861;
        _24383 = _5840;
        _24365 = _24364;
    }
    else
    {
        _24535 = _24449;
        _24513 = _24434;
        _24486 = _24449;
        _24466 = _24434;
        _24441 = _24449;
        _24422 = _24434;
        _24403 = _24396;
        _24383 = _24396;
        _24365 = _4450.sample(_3028, _4440);
    }
    float3 _4468 = (in.m_4459.xyz * _3371._m0.xyz) * _24365.xyz;
    float3 _24368;
    if (_3371._m1.x > 0.5)
    {
        float2 _4489 = floor(in.m_4060.xz * float2(0.5));
        _24368 = _4468 * ((mod(abs(_4489.x + _4489.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24368 = _4468;
    }
    float3 _24704;
    float _25284;
    float2 _25357;
    if (_3371._m3.w > 0.5)
    {
        float3 _6202;
        float2 _6209;
        float _24366;
        do
        {
            float3 _6173 = float4(_3371._m2.w, _3371._m3.w, 0.0, 0.0).xyy;
            float3 _6176 = floor(_6173 * float3(1.52587890625e-05));
            float3 _6181 = _6173 - (_6176 * 65536.0);
            float3 _6184 = floor(_6181 * float3(0.00390625));
            float3 _6192 = _6181 - (_6184 * 256.0);
            _6202 = (float3(_6192.x, _6184.x, _6176.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6209 = float2(_6192.y, _6184.y) * float2(0.0039215688593685626983642578125);
            float _6212 = _6176.y - 128.0;
            float _6218 = floor(_6212 * 0.03125) * 0.3333333432674407958984375;
            float3 _6224 = fast::normalize(in.m_3440);
            float _6228 = dot(_6224, in.m_3445.xyz);
            float _6240 = (_6228 / fast::max(length(in.m_3445.xyz - (_6224 * _6228)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6240) < (-2.0))
            {
                _24366 = 0.0;
                break;
            }
            float3 _6248 = in.m_3473 * (4.0 * exp2(mod(_6212, 32.0) * 0.3333333432674407958984375));
            float3 _6292 = floor(_6248);
            float3 _6295 = _6248 - _6292;
            float3 _6303 = (_6295 * _6295) * (float3(3.0) - (_6295 * 2.0));
            uint3 _6370 = uint3(int3(_6292));
            uint _6383 = (((_6370.x * 1597334677u) ^ (_6370.y * 3812015801u)) ^ (_6370.z * 2798796415u)) * 1597334677u;
            uint3 _6398 = uint3(int3(_6292 + float3(1.0, 0.0, 0.0)));
            uint _6411 = (((_6398.x * 1597334677u) ^ (_6398.y * 3812015801u)) ^ (_6398.z * 2798796415u)) * 1597334677u;
            float _6312 = _6303.x;
            uint3 _6426 = uint3(int3(_6292 + float3(0.0, 1.0, 0.0)));
            uint _6439 = (((_6426.x * 1597334677u) ^ (_6426.y * 3812015801u)) ^ (_6426.z * 2798796415u)) * 1597334677u;
            uint3 _6454 = uint3(int3(_6292 + float3(1.0, 1.0, 0.0)));
            uint _6467 = (((_6454.x * 1597334677u) ^ (_6454.y * 3812015801u)) ^ (_6454.z * 2798796415u)) * 1597334677u;
            float _6328 = _6303.y;
            uint3 _6482 = uint3(int3(_6292 + float3(0.0, 0.0, 1.0)));
            uint _6495 = (((_6482.x * 1597334677u) ^ (_6482.y * 3812015801u)) ^ (_6482.z * 2798796415u)) * 1597334677u;
            uint3 _6510 = uint3(int3(_6292 + float3(1.0, 0.0, 1.0)));
            uint _6523 = (((_6510.x * 1597334677u) ^ (_6510.y * 3812015801u)) ^ (_6510.z * 2798796415u)) * 1597334677u;
            uint3 _6538 = uint3(int3(_6292 + float3(0.0, 1.0, 1.0)));
            uint _6551 = (((_6538.x * 1597334677u) ^ (_6538.y * 3812015801u)) ^ (_6538.z * 2798796415u)) * 1597334677u;
            uint3 _6566 = uint3(int3(_6292 + float3(1.0)));
            uint _6579 = (((_6566.x * 1597334677u) ^ (_6566.y * 3812015801u)) ^ (_6566.z * 2798796415u)) * 1597334677u;
            float3 _6254 = (_6248 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6605 = floor(_6254);
            float3 _6608 = _6254 - _6605;
            float3 _6616 = (_6608 * _6608) * (float3(3.0) - (_6608 * 2.0));
            uint3 _6683 = uint3(int3(_6605));
            uint _6696 = (((_6683.x * 1597334677u) ^ (_6683.y * 3812015801u)) ^ (_6683.z * 2798796415u)) * 1597334677u;
            uint3 _6711 = uint3(int3(_6605 + float3(1.0, 0.0, 0.0)));
            uint _6724 = (((_6711.x * 1597334677u) ^ (_6711.y * 3812015801u)) ^ (_6711.z * 2798796415u)) * 1597334677u;
            float _6625 = _6616.x;
            uint3 _6739 = uint3(int3(_6605 + float3(0.0, 1.0, 0.0)));
            uint _6752 = (((_6739.x * 1597334677u) ^ (_6739.y * 3812015801u)) ^ (_6739.z * 2798796415u)) * 1597334677u;
            uint3 _6767 = uint3(int3(_6605 + float3(1.0, 1.0, 0.0)));
            uint _6780 = (((_6767.x * 1597334677u) ^ (_6767.y * 3812015801u)) ^ (_6767.z * 2798796415u)) * 1597334677u;
            float _6641 = _6616.y;
            uint3 _6795 = uint3(int3(_6605 + float3(0.0, 0.0, 1.0)));
            uint _6808 = (((_6795.x * 1597334677u) ^ (_6795.y * 3812015801u)) ^ (_6795.z * 2798796415u)) * 1597334677u;
            uint3 _6823 = uint3(int3(_6605 + float3(1.0, 0.0, 1.0)));
            uint _6836 = (((_6823.x * 1597334677u) ^ (_6823.y * 3812015801u)) ^ (_6823.z * 2798796415u)) * 1597334677u;
            uint3 _6851 = uint3(int3(_6605 + float3(0.0, 1.0, 1.0)));
            uint _6864 = (((_6851.x * 1597334677u) ^ (_6851.y * 3812015801u)) ^ (_6851.z * 2798796415u)) * 1597334677u;
            uint3 _6879 = uint3(int3(_6605 + float3(1.0)));
            uint _6892 = (((_6879.x * 1597334677u) ^ (_6879.y * 3812015801u)) ^ (_6879.z * 2798796415u)) * 1597334677u;
            float _6259 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6218);
            float _6263 = ((mix(mix(mix(float((_6383 ^ (_6383 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6411 ^ (_6411 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6312), mix(float((_6439 ^ (_6439 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6467 ^ (_6467 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6312), _6328), mix(mix(float((_6495 ^ (_6495 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6523 ^ (_6523 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6312), mix(float((_6551 ^ (_6551 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6579 ^ (_6579 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6312), _6328), _6303.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6696 ^ (_6696 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6724 ^ (_6724 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6625), mix(float((_6752 ^ (_6752 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6780 ^ (_6780 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6625), _6641), mix(mix(float((_6808 ^ (_6808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6836 ^ (_6836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6625), mix(float((_6864 ^ (_6864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6892 ^ (_6892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6625), _6641), _6616.z) * 0.3499999940395355224609375)) - 0.5;
            _24366 = smoothstep(-_6259, _6259, (_6240 + (-24.450000762939453125)) + (_6263 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6218)));
            break;
        } while(false);
        _25357 = _6209;
        _25284 = _24366;
        _24704 = mix(_24368, (in.m_4459.xyz * _6202) * mix(float3(1.0), _24365.xyz * 2.0, float3(0.5)), float3(_24366));
    }
    else
    {
        _25357 = float2(0.0);
        _25284 = 0.0;
        _24704 = _24368;
    }
    float3 _4531 = fast::normalize(in.m_3440);
    bool _4535 = _3371._m6.w < (-0.5);
    float3 _24372;
    float3 _24380;
    float4 _25168;
    if (_4535)
    {
        float4 _4545 = _4373.sample(_3028, in.m_4426);
        float3 _4555 = in.m_3445.xyz - (_4531 * dot(_4531, in.m_3445.xyz));
        float3 _24371;
        if (dot(_4555, _4555) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4563 = fast::normalize(_4555);
            _24371 = fast::normalize(((_4563 * ((_4545.x * 2.0) - 1.0)) + ((cross(_4531, _4563) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * ((_4545.y * 2.0) - 1.0))) + (_4531 * ((_4545.z * 2.0) - 1.0)));
        }
        else
        {
            _24371 = _4531;
        }
        float3 _24398;
        if (_4444)
        {
            _24398 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * _24371);
        }
        else
        {
            _24398 = _24383;
        }
        _25168 = _4545;
        _24380 = _24398;
        _24372 = _24371;
    }
    else
    {
        _25168 = float4(0.5, 0.5, 1.0, 1.0);
        _24380 = _24383;
        _24372 = _4531;
    }
    bool _4619 = _3371._m6.y > 0.5;
    float3 _24558;
    if (_4619 && _4444)
    {
        bool _6939 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float3 _6942 = sign(_24380 + float3(9.9999999747524270787835121154785e-07));
        float3 _24504;
        if (_24403.x > 0.0)
        {
            bool3 _6948 = bool3(_6939);
            float3 _6949 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6948);
            float3 _6952 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6948);
            float3 _6957 = float3(_6942.x, 0.0, 0.0);
            float4 _7070 = _3836.sample(_3028, _24422, gradient2d(_24441.xy, _24441.zw));
            float3 _24454;
            if (_3371._m6.z > 0.5)
            {
                float2 _24453;
                if (_3371._m6.z > 1.5)
                {
                    _24453 = _7070.xw;
                }
                else
                {
                    _24453 = _7070.xy;
                }
                float2 _7132 = (_24453 * 2.0) - float2(1.0);
                _24454 = float3(_7132, sqrt(fast::clamp(1.0 - dot(_7132, _7132), 0.0, 1.0)));
            }
            else
            {
                _24454 = (_7070.xyz * 2.0) - float3(1.0);
            }
            float2 _7154 = _24454.xy * _3371._m4.z;
            float3 _22897 = _24454;
            _22897.x = _7154.x;
            _22897.y = _7154.y;
            float3 _7082 = float3(dot(_24380, _6949), dot(_24380, _6952), dot(_24380, _6957)) + float3(0.0, 0.0, 1.0);
            float3 _7084 = _22897 * float3(-1.0, -1.0, 1.0);
            float3 _7095 = ((_7082 * dot(_7082, _7084)) / float3(_7082.z)) - _7084;
            _24504 = (((_6949 * _7095.x) + (_6952 * _7095.y)) + (_6957 * _7095.z)) * _24403.x;
        }
        else
        {
            _24504 = float3(0.0);
        }
        float3 _24553;
        if (_24403.y > 0.0)
        {
            bool3 _6973 = bool3(_3371._m7.y > 1.5);
            float3 _6974 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6973);
            float3 _6978 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6973);
            float3 _6983 = float3(0.0, _6942.y, 0.0);
            float4 _7175 = _3836.sample(_3028, _24466, gradient2d(_24486.xy, _24486.zw));
            float3 _24498;
            if (_3371._m6.z > 0.5)
            {
                float2 _24497;
                if (_3371._m6.z > 1.5)
                {
                    _24497 = _7175.xw;
                }
                else
                {
                    _24497 = _7175.xy;
                }
                float2 _7237 = (_24497 * 2.0) - float2(1.0);
                _24498 = float3(_7237, sqrt(fast::clamp(1.0 - dot(_7237, _7237), 0.0, 1.0)));
            }
            else
            {
                _24498 = (_7175.xyz * 2.0) - float3(1.0);
            }
            float2 _7259 = _24498.xy * _3371._m4.z;
            float3 _22908 = _24498;
            _22908.x = _7259.x;
            _22908.y = _7259.y;
            float3 _7187 = float3(dot(_24380, _6974), dot(_24380, _6978), dot(_24380, _6983)) + float3(0.0, 0.0, 1.0);
            float3 _7189 = _22908 * float3(-1.0, -1.0, 1.0);
            float3 _7200 = ((_7187 * dot(_7187, _7189)) / float3(_7187.z)) - _7189;
            _24553 = _24504 + ((((_6974 * _7200.x) + (_6978 * _7200.y)) + (_6983 * _7200.z)) * _24403.y);
        }
        else
        {
            _24553 = _24504;
        }
        float3 _24554;
        if (_24403.z > 0.0)
        {
            bool3 _6998 = bool3(_6939);
            float3 _6999 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6998);
            float3 _7002 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6998);
            float3 _7007 = float3(0.0, 0.0, _6942.z);
            float4 _7280 = _3836.sample(_3028, _24513, gradient2d(_24535.xy, _24535.zw));
            float3 _24547;
            if (_3371._m6.z > 0.5)
            {
                float2 _24546;
                if (_3371._m6.z > 1.5)
                {
                    _24546 = _7280.xw;
                }
                else
                {
                    _24546 = _7280.xy;
                }
                float2 _7342 = (_24546 * 2.0) - float2(1.0);
                _24547 = float3(_7342, sqrt(fast::clamp(1.0 - dot(_7342, _7342), 0.0, 1.0)));
            }
            else
            {
                _24547 = (_7280.xyz * 2.0) - float3(1.0);
            }
            float2 _7364 = _24547.xy * _3371._m4.z;
            float3 _22919 = _24547;
            _22919.x = _7364.x;
            _22919.y = _7364.y;
            float3 _7292 = float3(dot(_24380, _6999), dot(_24380, _7002), dot(_24380, _7007)) + float3(0.0, 0.0, 1.0);
            float3 _7294 = _22919 * float3(-1.0, -1.0, 1.0);
            float3 _7305 = ((_7292 * dot(_7292, _7294)) / float3(_7292.z)) - _7294;
            _24554 = _24553 + ((((_6999 * _7305.x) + (_7002 * _7305.y)) + (_7007 * _7305.z)) * _24403.z);
        }
        else
        {
            _24554 = _24553;
        }
        float3 _7028 = cross(in.m_3580, in.m_3582);
        _24558 = fast::normalize((float3x3(cross(in.m_3582, in.m_3584), cross(in.m_3584, in.m_3580), _7028) * _24554) * ((dot(_7028, in.m_3584) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24559;
        if (_4619)
        {
            float3 _4640 = in.m_3445.xyz - (_24372 * dot(_24372, in.m_3445.xyz));
            float3 _24560;
            if (dot(_4640, _4640) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4648 = fast::normalize(_4640);
                float4 _4663 = _3836.sample(_3028, _4440);
                float3 _24375;
                if (_3371._m6.z > 0.5)
                {
                    float2 _24374;
                    if (_3371._m6.z > 1.5)
                    {
                        _24374 = _4663.xw;
                    }
                    else
                    {
                        _24374 = _4663.xy;
                    }
                    float2 _4684 = (_24374 * 2.0) - float2(1.0);
                    _24375 = float3(_4684, sqrt(fast::clamp(1.0 - dot(_4684, _4684), 0.0, 1.0)));
                }
                else
                {
                    _24375 = (_4663.xyz * 2.0) - float3(1.0);
                }
                float2 _4706 = _24375.xy * _3371._m4.z;
                _24560 = fast::normalize(((_4648 * _4706.x) + ((cross(_24372, _4648) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * _4706.y)) + (_24372 * _24375.z));
            }
            else
            {
                _24560 = _24372;
            }
            _24559 = _24560;
        }
        else
        {
            _24559 = _24372;
        }
        _24558 = _24559;
    }
    bool _4729 = _3371._m5.w > 0.5;
    float _24555;
    if (_4729)
    {
        _24555 = fast::clamp(_3371._m1.z, 0.0, 1.0);
    }
    else
    {
        _24555 = 0.0;
    }
    bool _4747;
    if (_4729)
    {
        _4747 = !gl_FrontFacing;
    }
    else
    {
        _4747 = _4729;
    }
    float3 _25442;
    if (_4747 && (_24555 <= 0.0))
    {
        _25442 = -_24558;
    }
    else
    {
        _25442 = _24558;
    }
    float3 _4759 = fast::normalize(_351._m4.xyz);
    float3 _4765 = _351._m6.xyz - in.m_4060;
    float3 _4766 = fast::normalize(_4765);
    float3 _4771 = fast::normalize(_4759 + _4766);
    float3 _4777 = _4531 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4782 = in.m_4779.x > 0.5;
    float3 _25423;
    float _25503;
    if ((_351._m5.w > 0.5) && _4782)
    {
        float _7406;
        float _24638;
        float3 _24639;
        do
        {
            int _7398 = int(_351._m21.x);
            _7406 = dot(_351._m20.xyz, in.m_4060) + _351._m20.w;
            int _24561;
            _24561 = 0;
            for (;;)
            {
                bool _7412 = _24561 < (_7398 - 1);
                bool _7420;
                if (_7412)
                {
                    _7420 = _7406 > _351._m16[_24561];
                }
                else
                {
                    _7420 = _7412;
                }
                if (_7420)
                {
                    _24561++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7406 > _351._m16[_24561])
            {
                _24639 = float3(1.0);
                _24638 = 1.0;
                break;
            }
            float _7541;
            bool _7542;
            float _7438 = dot(_4777, _4759);
            float _7444 = sqrt(fast::max(1.0 - (_7438 * _7438), 0.0));
            float _24563;
            do
            {
                _7541 = _351._m25.z;
                _7542 = _7541 <= 0.0;
                if (_7542)
                {
                    _24563 = _351._m22.z;
                    break;
                }
                _24563 = fast::max(_351._m25.w * (length(float3(_351._m14[_24561][0].x, _351._m14[_24561][1].x, _351._m14[_24561][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24581;
            do
            {
                float4 _7599 = _351._m14[_24561] * float4(in.m_4060 + (_4777 * (_351._m18[_24561] * (1.0 + (_24563 * _7444)))), 1.0);
                float _7602 = _7599.x;
                bool _7603 = _7602 < 0.0;
                bool _7610;
                if (!_7603)
                {
                    _7610 = _7602 > 1.0;
                }
                else
                {
                    _7610 = _7603;
                }
                bool _7617;
                if (!_7610)
                {
                    _7617 = _7599.y < 0.0;
                }
                else
                {
                    _7617 = _7610;
                }
                bool _7624;
                if (!_7617)
                {
                    _7624 = _7599.y > 1.0;
                }
                else
                {
                    _7624 = _7617;
                }
                if (_7624)
                {
                    _24581 = 1.0;
                    break;
                }
                float2 _7637 = float2(float(_24561 & 1), float(_24561 >> 1)) * _351._m23.xy;
                float _7644 = fast::min(_7599.z, 1.0) - _351._m19[_24561];
                float2 _7667 = _7637 + (_7599.xy * _351._m23.xy);
                float2 _7680 = _351._m22.xy * 0.5;
                float4 _7693 = float4(_7637 + _7680, (_7637 + _351._m23.xy) - _7680);
                float _24579;
                do
                {
                    int _7710 = int(_7541);
                    if (_7710 > 0)
                    {
                        float2 _7744 = _351._m22.xy * _24563;
                        float _7746 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7754 = 1.0 / float(_7710);
                        float _24577;
                        float _24578;
                        float2 _24580;
                        _24580 = float2(cos(_7746), sin(_7746));
                        _24578 = 0.0;
                        _24577 = 0.0;
                        for (int _24576 = 0; _24576 < _7710; )
                        {
                            float _7765 = (float(_24576) + 0.5) * _7754;
                            float _7772 = 1.0 - (0.5 * _7765);
                            float2 _7782 = fast::clamp(_7667 + ((_24580 * sqrt(_7765)) * _7744), _7693.xy, _7693.zw);
                            _24580 = float2((_24580.x * (-0.7373688220977783203125)) - (_24580.y * 0.675490319728851318359375), (_24580.x * 0.675490319728851318359375) + (_24580.y * (-0.7373688220977783203125)));
                            _24578 += _7772;
                            _24577 += (_7772 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7782, _7644).xy, _7644));
                            _24576++;
                            continue;
                        }
                        _24579 = _24577 / _24578;
                        break;
                    }
                    float _24575;
                    do
                    {
                        int _7858 = int(_351._m22.z);
                        if (_7858 <= 0)
                        {
                            _24575 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7667, _7693.xy, _7693.zw), _7644).xy, _7644);
                            break;
                        }
                        float2 _7881 = (_7667 / _351._m22.xy) + float2(0.5);
                        float2 _7882 = floor(_7881);
                        float2 _7887 = _7881 - _7882;
                        float2 _7890 = _7882 - float2(0.5);
                        bool _7894 = _7858 == 1;
                        spvUnsafeArray<float2, 3> _7842;
                        spvUnsafeArray<float2, 3> _7843;
                        if (_7894)
                        {
                            float2 _7897 = _7887 * 2.0;
                            _7842[0] = float2(3.0) - _7897;
                            _7842[1] = float2(1.0) + _7897;
                            _7843[0] = ((float2(2.0) - _7887) / _7842[0]) - float2(1.0);
                            _7843[1] = (_7887 / _7842[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7924 = _7887 * 3.0;
                            _7842[0] = float2(4.0) - _7924;
                            _7842[1] = float2(7.0);
                            _7842[2] = float2(1.0) + _7924;
                            _7843[0] = ((float2(3.0) - (_7887 * 2.0)) / _7842[0]) - float2(2.0);
                            _7843[1] = (float2(3.0) + _7887) / _7842[1];
                            _7843[2] = (_7887 / _7842[2]) + float2(2.0);
                        }
                        int _26639 = _7894 ? 2 : 3;
                        int _24565;
                        float _24568;
                        _24568 = 0.0;
                        _24565 = 0;
                        float _24574;
                        for (; _24565 < _26639; _24568 = _24574, _24565++)
                        {
                            _24574 = _24568;
                            for (int _24571 = 0; _24571 < _26639; )
                            {
                                float2 _7986 = fast::clamp(_351._m22.xy * (_7890 + float2(_7843[_24571].x, _7843[_24565].y)), _7693.xy, _7693.zw);
                                _24574 += ((_7842[_24571].x * _7842[_24565].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7986, _7644).xy, _7644));
                                _24571++;
                                continue;
                            }
                        }
                        _24575 = _24568 * (_7894 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24579 = _24575;
                    break;
                } while(false);
                _24581 = _24579;
                break;
            } while(false);
            float3 _24633;
            float _24636;
            if (_7406 > _351._m17[_24561])
            {
                float _7480 = (_7406 - _351._m17[_24561]) / (_351._m16[_24561] - _351._m17[_24561]);
                int _7482 = _24561 + 1;
                float3 _24634;
                float _24637;
                if (_7482 < _7398)
                {
                    float _24592;
                    do
                    {
                        if (_7542)
                        {
                            _24592 = _351._m22.z;
                            break;
                        }
                        _24592 = fast::max(_351._m25.w * (length(float3(_351._m14[_7482][0].x, _351._m14[_7482][1].x, _351._m14[_7482][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24611;
                    do
                    {
                        float4 _8085 = _351._m14[_7482] * float4(in.m_4060 + (_4777 * (_351._m18[_7482] * (1.0 + (_24592 * _7444)))), 1.0);
                        float _8088 = _8085.x;
                        bool _8089 = _8088 < 0.0;
                        bool _8096;
                        if (!_8089)
                        {
                            _8096 = _8088 > 1.0;
                        }
                        else
                        {
                            _8096 = _8089;
                        }
                        bool _8103;
                        if (!_8096)
                        {
                            _8103 = _8085.y < 0.0;
                        }
                        else
                        {
                            _8103 = _8096;
                        }
                        bool _8110;
                        if (!_8103)
                        {
                            _8110 = _8085.y > 1.0;
                        }
                        else
                        {
                            _8110 = _8103;
                        }
                        if (_8110)
                        {
                            _24611 = 1.0;
                            break;
                        }
                        float2 _8123 = float2(float(_7482 & 1), float(_7482 >> 1)) * _351._m23.xy;
                        float _8130 = fast::min(_8085.z, 1.0) - _351._m19[_7482];
                        float2 _8153 = _8123 + (_8085.xy * _351._m23.xy);
                        float2 _8166 = _351._m22.xy * 0.5;
                        float4 _8179 = float4(_8123 + _8166, (_8123 + _351._m23.xy) - _8166);
                        float _24609;
                        do
                        {
                            int _8196 = int(_7541);
                            if (_8196 > 0)
                            {
                                float2 _8230 = _351._m22.xy * _24592;
                                float _8232 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8240 = 1.0 / float(_8196);
                                float _24607;
                                float _24608;
                                float2 _24610;
                                _24610 = float2(cos(_8232), sin(_8232));
                                _24608 = 0.0;
                                _24607 = 0.0;
                                for (int _24606 = 0; _24606 < _8196; )
                                {
                                    float _8251 = (float(_24606) + 0.5) * _8240;
                                    float _8258 = 1.0 - (0.5 * _8251);
                                    float2 _8268 = fast::clamp(_8153 + ((_24610 * sqrt(_8251)) * _8230), _8179.xy, _8179.zw);
                                    _24610 = float2((_24610.x * (-0.7373688220977783203125)) - (_24610.y * 0.675490319728851318359375), (_24610.x * 0.675490319728851318359375) + (_24610.y * (-0.7373688220977783203125)));
                                    _24608 += _8258;
                                    _24607 += (_8258 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8268, _8130).xy, _8130));
                                    _24606++;
                                    continue;
                                }
                                _24609 = _24607 / _24608;
                                break;
                            }
                            float _24605;
                            do
                            {
                                int _8344 = int(_351._m22.z);
                                if (_8344 <= 0)
                                {
                                    _24605 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8153, _8179.xy, _8179.zw), _8130).xy, _8130);
                                    break;
                                }
                                float2 _8367 = (_8153 / _351._m22.xy) + float2(0.5);
                                float2 _8368 = floor(_8367);
                                float2 _8373 = _8367 - _8368;
                                float2 _8376 = _8368 - float2(0.5);
                                bool _8380 = _8344 == 1;
                                spvUnsafeArray<float2, 3> _8328;
                                spvUnsafeArray<float2, 3> _8329;
                                if (_8380)
                                {
                                    float2 _8383 = _8373 * 2.0;
                                    _8328[0] = float2(3.0) - _8383;
                                    _8328[1] = float2(1.0) + _8383;
                                    _8329[0] = ((float2(2.0) - _8373) / _8328[0]) - float2(1.0);
                                    _8329[1] = (_8373 / _8328[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8410 = _8373 * 3.0;
                                    _8328[0] = float2(4.0) - _8410;
                                    _8328[1] = float2(7.0);
                                    _8328[2] = float2(1.0) + _8410;
                                    _8329[0] = ((float2(3.0) - (_8373 * 2.0)) / _8328[0]) - float2(2.0);
                                    _8329[1] = (float2(3.0) + _8373) / _8328[1];
                                    _8329[2] = (_8373 / _8328[2]) + float2(2.0);
                                }
                                int _26641 = _8380 ? 2 : 3;
                                int _24595;
                                float _24598;
                                _24598 = 0.0;
                                _24595 = 0;
                                float _24604;
                                for (; _24595 < _26641; _24598 = _24604, _24595++)
                                {
                                    _24604 = _24598;
                                    for (int _24601 = 0; _24601 < _26641; )
                                    {
                                        float2 _8472 = fast::clamp(_351._m22.xy * (_8376 + float2(_8329[_24601].x, _8329[_24595].y)), _8179.xy, _8179.zw);
                                        _24604 += ((_8328[_24601].x * _8328[_24595].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8472, _8130).xy, _8130));
                                        _24601++;
                                        continue;
                                    }
                                }
                                _24605 = _24598 * (_8380 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24609 = _24605;
                            break;
                        } while(false);
                        _24611 = _24609;
                        break;
                    } while(false);
                    _24637 = mix(_24581, _24611, _7480);
                    _24634 = mix(_955[_24561], _955[_7482], float3(_7480));
                }
                else
                {
                    _24637 = mix(_24581, 1.0, _7480);
                    _24634 = _955[_24561];
                }
                _24636 = _24637;
                _24633 = _24634;
            }
            else
            {
                _24636 = _24581;
                _24633 = _955[_24561];
            }
            _24639 = select(float3(1.0), _24633, bool3(_351._m22.w > 0.5));
            _24638 = _24636;
            break;
        } while(false);
        float _25504;
        if (_24638 > 0.0)
        {
            float _24684;
            do
            {
                float _8529 = smoothstep(0.0, 0.100000001490116119384765625, dot(_4777, _4759));
                if ((_351._m21.y < 0.5) || (_8529 <= 0.0))
                {
                    _24684 = 1.0;
                    break;
                }
                int _8540 = int(_351._m24.w);
                int2 _8543 = int2(gl_FragCoord.xy);
                float2 _8550 = float2(_8543) / float2(float(1 << _8540));
                int2 _8554 = _8543 >> int2(_8540);
                int _8557 = int(_351._m21.y);
                float _8568 = (0.00999999977648258209228515625 * _7406) + 0.00200000009499490261077880859375;
                float _24668;
                float _24669;
                _24669 = 0.0;
                _24668 = 0.0;
                float _24675;
                float _24679;
                for (int _24667 = -1; _24667 <= 1; _24669 = _24675, _24668 = _24679, _24667++)
                {
                    _24679 = _24668;
                    _24675 = _24669;
                    float _26491;
                    float _26492;
                    for (int _24670 = -1; _24670 <= 1; _24679 = _26492, _24675 = _26491, _24670++)
                    {
                        int2 _8583 = _8554 + int2(_24670, _24667);
                        int _8585 = _8583.x;
                        bool _8586 = _8585 < 0;
                        bool _8593;
                        if (!_8586)
                        {
                            _8593 = _8583.y < 0;
                        }
                        else
                        {
                            _8593 = _8586;
                        }
                        bool _8601;
                        if (!_8593)
                        {
                            _8601 = _8585 >= _8557;
                        }
                        else
                        {
                            _8601 = _8593;
                        }
                        if (_8601)
                        {
                            _26492 = _24679;
                            _26491 = _24675;
                            continue;
                        }
                        float2 _8610 = fast::max(float2(1.5) - abs(_8550 - float2(_8583)), float2(0.0));
                        float _8615 = _8610.x * _8610.y;
                        int _8622 = (_8583.y * _8557) + _8585;
                        bool _8626 = _8615 <= 0.0;
                        bool _8638;
                        if (!_8626)
                        {
                            _8638 = abs(as_type<float>(_1470._m0[_8622] & 4294967040u) - _7406) > _8568;
                        }
                        else
                        {
                            _8638 = _8626;
                        }
                        if (_8638)
                        {
                            _26492 = _24679;
                            _26491 = _24675;
                            continue;
                        }
                        _26492 = _24679 + _8615;
                        _26491 = _24675 + (_8615 * float(_1470._m0[_8622] & 255u));
                    }
                }
                if (_24668 <= 0.0)
                {
                    _24684 = 1.0;
                    break;
                }
                _24684 = mix(1.0, _24669 / (255.0 * _24668), _8529);
                break;
            } while(false);
            _25504 = _24638 * _24684;
        }
        else
        {
            _25504 = _24638;
        }
        _25503 = _25504;
        _25423 = _24704 * _24639;
    }
    else
    {
        _25503 = 1.0;
        _25423 = _24704;
    }
    float3 _4821 = _351._m5.xyz * _351._m4.w;
    bool _4825 = _3371._m6.w > 0.5;
    float _25115;
    if (_4825)
    {
        _25115 = 1.0;
    }
    else
    {
        float4 _25114;
        if (_4444)
        {
            float4 _25010;
            if (_24403.x > 0.0)
            {
                _25010 = _4373.sample(_3028, _24422, gradient2d(_24441.xy, _24441.zw)) * _24403.x;
            }
            else
            {
                _25010 = float4(0.0);
            }
            float4 _25112;
            if (_24403.y > 0.0)
            {
                _25112 = _25010 + (_4373.sample(_3028, _24466, gradient2d(_24486.xy, _24486.zw)) * _24403.y);
            }
            else
            {
                _25112 = _25010;
            }
            float4 _25113;
            if (_24403.z > 0.0)
            {
                _25113 = _25112 + (_4373.sample(_3028, _24513, gradient2d(_24535.xy, _24535.zw)) * _24403.z);
            }
            else
            {
                _25113 = _25112;
            }
            _25114 = _25113;
        }
        else
        {
            _25114 = _4373.sample(_3028, _4440);
        }
        _25115 = 1.0 + (_3371._m4.w * (_25114.x - 1.0));
    }
    float _25221;
    if (_4535)
    {
        float4 _25154;
        if (_4444)
        {
            float4 _25140;
            if (_24403.x > 0.0)
            {
                _25140 = _4858.sample(_3028, _24422, gradient2d(_24441.xy, _24441.zw)) * _24403.x;
            }
            else
            {
                _25140 = float4(0.0);
            }
            float4 _25152;
            if (_24403.y > 0.0)
            {
                _25152 = _25140 + (_4858.sample(_3028, _24466, gradient2d(_24486.xy, _24486.zw)) * _24403.y);
            }
            else
            {
                _25152 = _25140;
            }
            float4 _25153;
            if (_24403.z > 0.0)
            {
                _25153 = _25152 + (_4858.sample(_3028, _24513, gradient2d(_24535.xy, _24535.zw)) * _24403.z);
            }
            else
            {
                _25153 = _25152;
            }
            _25154 = _25153;
        }
        else
        {
            _25154 = _4858.sample(_3028, _4440);
        }
        _25221 = (1.0 + (_3371._m4.w * (_25154.x - 1.0))) * _25168.w;
    }
    else
    {
        _25221 = _25115;
    }
    float _4877 = abs(in.m_3445.w);
    float _25606;
    if (_4877 > 0.0)
    {
        _25606 = _25221 * fast::min(_4877, 1.0);
    }
    else
    {
        _25606 = _25221;
    }
    float3 _26189;
    if (!_4729)
    {
        float _4893 = dot(_25442, _4759);
        bool _4918 = _351._m29.x > 0.5;
        float3 _26164;
        if (_4918)
        {
            float _8851 = (_351._m29.z * _25442.x) - (_351._m29.w * _25442.z);
            float _8864 = (_351._m29.w * _25442.x) + (_351._m29.z * _25442.z);
            float _8882 = 1.09254801273345947265625 * _8851;
            spvUnsafeArray<float, 9> _22797 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25442.y, 0.48860299587249755859375 * _8864, 0.48860299587249755859375 * _8851, _8882 * _25442.y, (1.09254801273345947265625 * _25442.y) * _8864, 0.3153919875621795654296875 * (((3.0 * _8864) * _8864) - 1.0), _8882 * _8864, 0.546274006366729736328125 * ((_8851 * _8851) - (_25442.y * _25442.y)) });
            spvUnsafeArray<float, 9> _8796 = _22797;
            float3 _26163;
            _26163 = float3(0.0);
            for (int _26162 = 0; _26162 < 9; )
            {
                _26163 += (_3026.read(uint2((int2(496, 256) + int2(_26162, 0))), 0).xyz * _8796[_26162]);
                _26162++;
                continue;
            }
            _26164 = fast::max(_26163, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26164 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25442.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4943 = (_25423 * ((_26164 * _25606) + ((_4821 * fast::max(_4893, 0.0)) * _25503))) + ((_4821 * ((powr(fast::max(dot(_25442, _4771), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _4893))) * _25503);
        float3 _26191;
        if (_351._m34.y > 0.5)
        {
            float3 _26175;
            if (_4918)
            {
                float _8997 = (_351._m29.z * _25442.x) - (_351._m29.w * _25442.z);
                float _9010 = (_351._m29.w * _25442.x) + (_351._m29.z * _25442.z);
                float _9028 = 1.09254801273345947265625 * _8997;
                spvUnsafeArray<float, 9> _22778 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25442.y, 0.48860299587249755859375 * _9010, 0.48860299587249755859375 * _8997, _9028 * _25442.y, (1.09254801273345947265625 * _25442.y) * _9010, 0.3153919875621795654296875 * (((3.0 * _9010) * _9010) - 1.0), _9028 * _9010, 0.546274006366729736328125 * ((_8997 * _8997) - (_25442.y * _25442.y)) });
                spvUnsafeArray<float, 9> _8942 = _22778;
                float3 _26174;
                _26174 = float3(0.0);
                for (int _26173 = 0; _26173 < 9; )
                {
                    _26174 += (_3026.read(uint2((int2(496, 256) + int2(_26173, 0))), 0).xyz * _8942[_26173]);
                    _26173++;
                    continue;
                }
                _26175 = fast::max(_26174, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26175 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25442.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9205 = int(_351._m34.y);
            int _9208 = int(_351._m34.x);
            float3 _26181;
            _26181 = _26175;
            float3 _26523;
            for (int _26180 = 0; _26180 < _9205; _26181 = _26523, _26180++)
            {
                int _9220 = 8 * (_9208 + _26180);
                float4 _9429 = as_type<float4>(_1777._m0[_9220 + 3]);
                float4 _9473 = as_type<float4>(_1777._m0[_9220]);
                float4 _9479 = as_type<float4>(_1777._m0[_9220 + 1]);
                float4 _9485 = as_type<float4>(_1777._m0[_9220 + 2]);
                float3 _9447 = _9473.xyz;
                float _9451 = _9473.w;
                float3 _9454 = _9479.xyz;
                float _9458 = _9479.w;
                float3 _9461 = _9485.xyz;
                float _9465 = _9485.w;
                float3 _9467 = float3(dot(_9447, in.m_4060) + _9451, dot(_9454, in.m_4060) + _9458, dot(_9461, in.m_4060) + _9465);
                float3 _9229 = _9429.xyz;
                float _9231 = _9429.w;
                float _26480;
                do
                {
                    float3 _9497 = _9229 - abs(_9467);
                    float _9505 = fast::min(_9497.x, fast::min(_9497.y, _9497.z));
                    if (_9505 <= 0.0)
                    {
                        _26480 = 0.0;
                        break;
                    }
                    if (_9231 <= 0.0)
                    {
                        _26480 = 1.0;
                        break;
                    }
                    float _9517 = fast::min(_9505 / _9231, 1.0);
                    _26480 = (_9517 * _9517) * (3.0 - (2.0 * _9517));
                    break;
                } while(false);
                if (_26480 <= 0.0)
                {
                    _26523 = _26181;
                    continue;
                }
                float3 _9240 = as_type<float4>(_1777._m0[_9220 + 4]).xyz;
                float4 _9538 = as_type<float4>(_1777._m0[_9220 + 5]);
                int _9544 = int(((device uint*)&_1777._m0[_9220 + 6])[0u]);
                float _9554 = dot(_9447, _25442);
                float _9560 = dot(_9454, _25442);
                float _9566 = dot(_9461, _25442);
                float3 _9567 = float3(_9554, _9560, _9566);
                float3 _9260 = (in.m_4060 + (_25442 * _9538.x)) + (_4766 * _9538.y);
                float3 _9279 = fast::clamp((((float3(dot(_9447, _9260) + _9451, dot(_9454, _9260) + _9458, dot(_9461, _9260) + _9465) + _9229) / fast::max(_9229 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9240) - float3(0.5), float3(0.0), _9240 - float3(1.0));
                int3 _9281 = int3(_9240);
                int3 _9288 = min(int3(_9279), max((_9281 - int3(2)), int3(0)));
                float3 _9292 = _9279 - float3(_9288);
                float _9647 = 0.48860299587249755859375 * _9560;
                float _9650 = 0.48860299587249755859375 * _9566;
                float _9653 = 0.48860299587249755859375 * _9554;
                float _9658 = 1.09254801273345947265625 * _9554;
                float _9661 = _9658 * _9560;
                float _9667 = (1.09254801273345947265625 * _9560) * _9566;
                float _9675 = 0.3153919875621795654296875 * (((3.0 * _9566) * _9566) - 1.0);
                float _9681 = _9658 * _9566;
                float _9695 = 0.546274006366729736328125 * ((_9554 * _9554) - (_9560 * _9560));
                int3 _9714 = _9281 - int3(1);
                int3 _9715 = min(_9288, _9714);
                int _9720 = _9281.x;
                int _9724 = _9281.y;
                int _9732 = _9544 + ((_9715.x + (_9720 * (_9715.y + (_9724 * _9715.z)))) * 4);
                float3 _9735 = float3(1.0) - _9292;
                float3 _9753 = (((((float3(_9715) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _9763 = dot(_9753 * rsqrt(fast::max(dot(_9753, _9753), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                float _9766 = _9735.x;
                float _9768 = _9735.y;
                float _9769 = _9766 * _9768;
                float _9771 = _9735.z;
                int _9795 = _9732 + 3;
                float _9781 = ((_9769 * _9771) * ((0.25 * (_9763 * _9763)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_9795])[1u])).y > 0.5);
                int _9825 = _9732 + 1;
                int _9829 = _9732 + 2;
                float2 _9841 = float2(as_type<half2>(_1777._m0[_9732].y));
                float2 _9850 = float2(as_type<half2>(_1777._m0[_9825].x));
                float2 _9859 = float2(as_type<half2>(_1777._m0[_9825].w));
                float2 _9868 = float2(as_type<half2>(_1777._m0[_9829].z));
                float3 _9956 = (((((((float3(float2(as_type<half2>(_1777._m0[_9732].x)), _9841.x) * 0.2820949852466583251953125) + (float3(_9841.y, float2(as_type<half2>(_1777._m0[_9732].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_9732].w)), _9850.x) * _9650)) + (float3(_9850.y, float2(as_type<half2>(_1777._m0[_9825].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_9825].z)), _9859.x) * _9661)) + (float3(_9859.y, float2(as_type<half2>(_1777._m0[_9829].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_9829].y)), _9868.x) * _9675)) + (float3(_9868.y, float2(as_type<half2>(_1777._m0[_9829].w))) * _9681);
                int3 _9984 = min((_9288 + int3(1, 0, 0)), _9714);
                int _10001 = _9544 + ((_9984.x + (_9720 * (_9984.y + (_9724 * _9984.z)))) * 4);
                float3 _10022 = (((((float3(_9984) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _10032 = dot(_10022 * rsqrt(fast::max(dot(_10022, _10022), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                float _10038 = _9292.x * _9768;
                int _10064 = _10001 + 3;
                float _10050 = ((_10038 * _9771) * ((0.25 * (_10032 * _10032)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10064])[1u])).y > 0.5);
                int _10094 = _10001 + 1;
                int _10098 = _10001 + 2;
                float2 _10110 = float2(as_type<half2>(_1777._m0[_10001].y));
                float2 _10119 = float2(as_type<half2>(_1777._m0[_10094].x));
                float2 _10128 = float2(as_type<half2>(_1777._m0[_10094].w));
                float2 _10137 = float2(as_type<half2>(_1777._m0[_10098].z));
                float3 _10225 = (((((((float3(float2(as_type<half2>(_1777._m0[_10001].x)), _10110.x) * 0.2820949852466583251953125) + (float3(_10110.y, float2(as_type<half2>(_1777._m0[_10001].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_10001].w)), _10119.x) * _9650)) + (float3(_10119.y, float2(as_type<half2>(_1777._m0[_10094].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_10094].z)), _10128.x) * _9661)) + (float3(_10128.y, float2(as_type<half2>(_1777._m0[_10098].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_10098].y)), _10137.x) * _9675)) + (float3(_10137.y, float2(as_type<half2>(_1777._m0[_10098].w))) * _9681);
                int3 _10253 = min((_9288 + int3(0, 1, 0)), _9714);
                int _10270 = _9544 + ((_10253.x + (_9720 * (_10253.y + (_9724 * _10253.z)))) * 4);
                float3 _10291 = (((((float3(_10253) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _10301 = dot(_10291 * rsqrt(fast::max(dot(_10291, _10291), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                float _10307 = _9766 * _9292.y;
                int _10333 = _10270 + 3;
                float _10319 = ((_10307 * _9771) * ((0.25 * (_10301 * _10301)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10333])[1u])).y > 0.5);
                int _10363 = _10270 + 1;
                int _10367 = _10270 + 2;
                float2 _10379 = float2(as_type<half2>(_1777._m0[_10270].y));
                float2 _10388 = float2(as_type<half2>(_1777._m0[_10363].x));
                float2 _10397 = float2(as_type<half2>(_1777._m0[_10363].w));
                float2 _10406 = float2(as_type<half2>(_1777._m0[_10367].z));
                float3 _10494 = (((((((float3(float2(as_type<half2>(_1777._m0[_10270].x)), _10379.x) * 0.2820949852466583251953125) + (float3(_10379.y, float2(as_type<half2>(_1777._m0[_10270].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_10270].w)), _10388.x) * _9650)) + (float3(_10388.y, float2(as_type<half2>(_1777._m0[_10363].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_10363].z)), _10397.x) * _9661)) + (float3(_10397.y, float2(as_type<half2>(_1777._m0[_10367].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_10367].y)), _10406.x) * _9675)) + (float3(_10406.y, float2(as_type<half2>(_1777._m0[_10367].w))) * _9681);
                int3 _10522 = min((_9288 + int3(1, 1, 0)), _9714);
                int _10539 = _9544 + ((_10522.x + (_9720 * (_10522.y + (_9724 * _10522.z)))) * 4);
                float3 _10560 = (((((float3(_10522) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _10570 = dot(_10560 * rsqrt(fast::max(dot(_10560, _10560), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                float _10576 = _9292.x * _9292.y;
                int _10602 = _10539 + 3;
                float _10588 = ((_10576 * _9771) * ((0.25 * (_10570 * _10570)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10602])[1u])).y > 0.5);
                int _10632 = _10539 + 1;
                int _10636 = _10539 + 2;
                float2 _10648 = float2(as_type<half2>(_1777._m0[_10539].y));
                float2 _10657 = float2(as_type<half2>(_1777._m0[_10632].x));
                float2 _10666 = float2(as_type<half2>(_1777._m0[_10632].w));
                float2 _10675 = float2(as_type<half2>(_1777._m0[_10636].z));
                float3 _10763 = (((((((float3(float2(as_type<half2>(_1777._m0[_10539].x)), _10648.x) * 0.2820949852466583251953125) + (float3(_10648.y, float2(as_type<half2>(_1777._m0[_10539].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_10539].w)), _10657.x) * _9650)) + (float3(_10657.y, float2(as_type<half2>(_1777._m0[_10632].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_10632].z)), _10666.x) * _9661)) + (float3(_10666.y, float2(as_type<half2>(_1777._m0[_10636].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_10636].y)), _10675.x) * _9675)) + (float3(_10675.y, float2(as_type<half2>(_1777._m0[_10636].w))) * _9681);
                int3 _10791 = min((_9288 + int3(0, 0, 1)), _9714);
                int _10808 = _9544 + ((_10791.x + (_9720 * (_10791.y + (_9724 * _10791.z)))) * 4);
                float3 _10829 = (((((float3(_10791) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _10839 = dot(_10829 * rsqrt(fast::max(dot(_10829, _10829), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                int _10871 = _10808 + 3;
                float _10857 = ((_9769 * _9292.z) * ((0.25 * (_10839 * _10839)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10871])[1u])).y > 0.5);
                int _10901 = _10808 + 1;
                int _10905 = _10808 + 2;
                float2 _10917 = float2(as_type<half2>(_1777._m0[_10808].y));
                float2 _10926 = float2(as_type<half2>(_1777._m0[_10901].x));
                float2 _10935 = float2(as_type<half2>(_1777._m0[_10901].w));
                float2 _10944 = float2(as_type<half2>(_1777._m0[_10905].z));
                float3 _11032 = (((((((float3(float2(as_type<half2>(_1777._m0[_10808].x)), _10917.x) * 0.2820949852466583251953125) + (float3(_10917.y, float2(as_type<half2>(_1777._m0[_10808].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_10808].w)), _10926.x) * _9650)) + (float3(_10926.y, float2(as_type<half2>(_1777._m0[_10901].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_10901].z)), _10935.x) * _9661)) + (float3(_10935.y, float2(as_type<half2>(_1777._m0[_10905].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_10905].y)), _10944.x) * _9675)) + (float3(_10944.y, float2(as_type<half2>(_1777._m0[_10905].w))) * _9681);
                float4 _9359 = (((float4((_9956 + (float3(float2(as_type<half2>(_1777._m0[_9795].x)), float2(as_type<half2>(_1777._m0[_9795].y)).x) * _9695)) * _9781, _9781) + float4((_10225 + (float3(float2(as_type<half2>(_1777._m0[_10064].x)), float2(as_type<half2>(_1777._m0[_10064].y)).x) * _9695)) * _10050, _10050)) + float4((_10494 + (float3(float2(as_type<half2>(_1777._m0[_10333].x)), float2(as_type<half2>(_1777._m0[_10333].y)).x) * _9695)) * _10319, _10319)) + float4((_10763 + (float3(float2(as_type<half2>(_1777._m0[_10602].x)), float2(as_type<half2>(_1777._m0[_10602].y)).x) * _9695)) * _10588, _10588)) + float4((_11032 + (float3(float2(as_type<half2>(_1777._m0[_10871].x)), float2(as_type<half2>(_1777._m0[_10871].y)).x) * _9695)) * _10857, _10857);
                int3 _11060 = min((_9288 + int3(1, 0, 1)), _9714);
                int _11077 = _9544 + ((_11060.x + (_9720 * (_11060.y + (_9724 * _11060.z)))) * 4);
                float3 _11098 = (((((float3(_11060) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _11108 = dot(_11098 * rsqrt(fast::max(dot(_11098, _11098), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                int _11140 = _11077 + 3;
                float _11126 = ((_10038 * _9292.z) * ((0.25 * (_11108 * _11108)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11140])[1u])).y > 0.5);
                int _11170 = _11077 + 1;
                int _11174 = _11077 + 2;
                float2 _11186 = float2(as_type<half2>(_1777._m0[_11077].y));
                float2 _11195 = float2(as_type<half2>(_1777._m0[_11170].x));
                float2 _11204 = float2(as_type<half2>(_1777._m0[_11170].w));
                float2 _11213 = float2(as_type<half2>(_1777._m0[_11174].z));
                float3 _11301 = (((((((float3(float2(as_type<half2>(_1777._m0[_11077].x)), _11186.x) * 0.2820949852466583251953125) + (float3(_11186.y, float2(as_type<half2>(_1777._m0[_11077].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_11077].w)), _11195.x) * _9650)) + (float3(_11195.y, float2(as_type<half2>(_1777._m0[_11170].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_11170].z)), _11204.x) * _9661)) + (float3(_11204.y, float2(as_type<half2>(_1777._m0[_11174].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_11174].y)), _11213.x) * _9675)) + (float3(_11213.y, float2(as_type<half2>(_1777._m0[_11174].w))) * _9681);
                int3 _11329 = min((_9288 + int3(0, 1, 1)), _9714);
                int _11346 = _9544 + ((_11329.x + (_9720 * (_11329.y + (_9724 * _11329.z)))) * 4);
                float3 _11367 = (((((float3(_11329) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _11377 = dot(_11367 * rsqrt(fast::max(dot(_11367, _11367), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                int _11409 = _11346 + 3;
                float _11395 = ((_10307 * _9292.z) * ((0.25 * (_11377 * _11377)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11409])[1u])).y > 0.5);
                int _11439 = _11346 + 1;
                int _11443 = _11346 + 2;
                float2 _11455 = float2(as_type<half2>(_1777._m0[_11346].y));
                float2 _11464 = float2(as_type<half2>(_1777._m0[_11439].x));
                float2 _11473 = float2(as_type<half2>(_1777._m0[_11439].w));
                float2 _11482 = float2(as_type<half2>(_1777._m0[_11443].z));
                float3 _11570 = (((((((float3(float2(as_type<half2>(_1777._m0[_11346].x)), _11455.x) * 0.2820949852466583251953125) + (float3(_11455.y, float2(as_type<half2>(_1777._m0[_11346].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_11346].w)), _11464.x) * _9650)) + (float3(_11464.y, float2(as_type<half2>(_1777._m0[_11439].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_11439].z)), _11473.x) * _9661)) + (float3(_11473.y, float2(as_type<half2>(_1777._m0[_11443].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_11443].y)), _11482.x) * _9675)) + (float3(_11482.y, float2(as_type<half2>(_1777._m0[_11443].w))) * _9681);
                int3 _11598 = min((_9288 + int3(1)), _9714);
                int _11615 = _9544 + ((_11598.x + (_9720 * (_11598.y + (_9724 * _11598.z)))) * 4);
                float3 _11636 = (((((float3(_11598) + float3(0.5)) / _9240) * _9229) * 2.0) - _9229) - _9467;
                float _11646 = dot(_11636 * rsqrt(fast::max(dot(_11636, _11636), 1.0000000133514319600180897396058e-10)), _9567) + 1.0;
                int _11678 = _11615 + 3;
                float _11664 = ((_10576 * _9292.z) * ((0.25 * (_11646 * _11646)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11678])[1u])).y > 0.5);
                int _11708 = _11615 + 1;
                int _11712 = _11615 + 2;
                float2 _11724 = float2(as_type<half2>(_1777._m0[_11615].y));
                float2 _11733 = float2(as_type<half2>(_1777._m0[_11708].x));
                float2 _11742 = float2(as_type<half2>(_1777._m0[_11708].w));
                float2 _11751 = float2(as_type<half2>(_1777._m0[_11712].z));
                float3 _11839 = (((((((float3(float2(as_type<half2>(_1777._m0[_11615].x)), _11724.x) * 0.2820949852466583251953125) + (float3(_11724.y, float2(as_type<half2>(_1777._m0[_11615].z))) * _9647)) + (float3(float2(as_type<half2>(_1777._m0[_11615].w)), _11733.x) * _9650)) + (float3(_11733.y, float2(as_type<half2>(_1777._m0[_11708].y))) * _9653)) + (float3(float2(as_type<half2>(_1777._m0[_11708].z)), _11742.x) * _9661)) + (float3(_11742.y, float2(as_type<half2>(_1777._m0[_11712].x))) * _9667)) + (float3(float2(as_type<half2>(_1777._m0[_11712].y)), _11751.x) * _9675)) + (float3(_11751.y, float2(as_type<half2>(_1777._m0[_11712].w))) * _9681);
                float4 _9398 = ((_9359 + float4((_11301 + (float3(float2(as_type<half2>(_1777._m0[_11140].x)), float2(as_type<half2>(_1777._m0[_11140].y)).x) * _9695)) * _11126, _11126)) + float4((_11570 + (float3(float2(as_type<half2>(_1777._m0[_11409].x)), float2(as_type<half2>(_1777._m0[_11409].y)).x) * _9695)) * _11395, _11395)) + float4((_11839 + (float3(float2(as_type<half2>(_1777._m0[_11678].x)), float2(as_type<half2>(_1777._m0[_11678].y)).x) * _9695)) * _11664, _11664);
                float _9402 = _9398.w;
                float3 _26524;
                if (_9402 > 9.9999997473787516355514526367188e-06)
                {
                    _26524 = mix(_26181, (fast::max(_9398.xyz, float3(0.0)) / float3(_9402)) * _9538.z, float3(_26480));
                }
                else
                {
                    _26524 = _26181;
                }
                _26523 = _26524;
            }
            _26191 = _4943 + ((_25423 * (_26181 - _26175)) * _25606);
        }
        else
        {
            _26191 = _4943;
        }
        float3 _26190;
        if (_351._m13.w > 0.5)
        {
            float2 _11877 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11905 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11877.y) * _351._m13.x) + _11877.x);
            uint _11907 = _11905 >> uint(2);
            uint _11909 = _11905 & 3u;
            uint _11913 = _4188._m0[_11907][_11909] & 65535u;
            uint _11915 = _4188._m0[_11907][_11909] >> uint(16);
            float3 _26192;
            _26192 = _26191;
            float3 _5060;
            spvUnsafeArray<float2, 3> _12479;
            spvUnsafeArray<float2, 3> _12480;
            spvUnsafeArray<float2, 3> _12842;
            spvUnsafeArray<float2, 3> _12843;
            for (uint _26188 = _11913; _26188 < (_11913 + _11915); _26192 = _5060, _26188++)
            {
                uint _11921 = _26188 / 3u;
                uint _11934 = (_4209._m0[_11921 >> uint(2)][_11921 & 3u] >> ((_26188 - (_11921 * 3u)) * 10u)) & 1023u;
                float3 _11951 = _4053._m0[_11934].xyz - in.m_4060;
                float _11954 = dot(_11951, _11951);
                float _11958 = _11954 * _4053._m0[_11934].w;
                float _11963 = fast::clamp(1.0 - (_11958 * _11958), 0.0, 1.0);
                float3 _11968 = _11951 * rsqrt(fast::max(_11954, 9.9999999392252902907785028219223e-09));
                float _11986 = fast::clamp((dot(-_11968, _4095._m0[_11934].xyz) * _4087._m0[_11934].w) + _4095._m0[_11934].w, 0.0, 1.0);
                float3 _11999 = _4087._m0[_11934].xyz * ((((_11963 * _11963) * _11986) * _11986) / fast::max(_11954, 9.9999997473787516355514526367188e-05));
                float3 _26437;
                if (_4782)
                {
                    float _26374;
                    do
                    {
                        uint _12037 = uint(_351._m21.z);
                        if (_11934 < _12037)
                        {
                            float _12059 = _351._m26[_11934].z * fast::max((_351._m15[_11934] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _12083 = _351._m15[_11934] * float4((in.m_4060 + (_4777 * (_12059 * _351._m25.x))) + (_11968 * (_12059 * _351._m25.y)), 1.0);
                            float _12085 = _12083.w;
                            if (_12085 <= 0.0)
                            {
                                _26374 = 1.0;
                                break;
                            }
                            float3 _12094 = _12083.xyz / float3(_12085);
                            float _12096 = _12094.x;
                            bool _12097 = _12096 < 0.0;
                            bool _12104;
                            if (!_12097)
                            {
                                _12104 = _12096 > 1.0;
                            }
                            else
                            {
                                _12104 = _12097;
                            }
                            bool _12111;
                            if (!_12104)
                            {
                                _12111 = _12094.y < 0.0;
                            }
                            else
                            {
                                _12111 = _12104;
                            }
                            bool _12118;
                            if (!_12111)
                            {
                                _12118 = _12094.y > 1.0;
                            }
                            else
                            {
                                _12118 = _12111;
                            }
                            bool _12125;
                            if (!_12118)
                            {
                                _12125 = _12094.z > 1.0;
                            }
                            else
                            {
                                _12125 = _12118;
                            }
                            if (_12125)
                            {
                                _26374 = 1.0;
                                break;
                            }
                            float _12131 = _12094.z;
                            float2 _12304 = _351._m26[_11934].xy + (_12094.xy * _351._m23.zw);
                            float2 _12317 = _351._m22.xy * 0.5;
                            float4 _12330 = float4(_351._m26[_11934].xy + _12317, (_351._m26[_11934].xy + _351._m23.zw) - _12317);
                            float _26372;
                            do
                            {
                                int _12347 = int(_351._m25.z);
                                if (_12347 > 0)
                                {
                                    float2 _12381 = _351._m22.xy * _351._m25.w;
                                    float _12383 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12391 = 1.0 / float(_12347);
                                    float _26370;
                                    float _26371;
                                    float2 _26373;
                                    _26373 = float2(cos(_12383), sin(_12383));
                                    _26371 = 0.0;
                                    _26370 = 0.0;
                                    for (int _26369 = 0; _26369 < _12347; )
                                    {
                                        float _12402 = (float(_26369) + 0.5) * _12391;
                                        float2 _12406 = _26373 * sqrt(_12402);
                                        float _12409 = 1.0 - (0.5 * _12402);
                                        _26373 = float2((_26373.x * (-0.7373688220977783203125)) - (_26373.y * 0.675490319728851318359375), (_26373.x * 0.675490319728851318359375) + (_26373.y * (-0.7373688220977783203125)));
                                        _26371 += _12409;
                                        _26370 += (_12409 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12304 + (_12406 * _12381), _12330.xy, _12330.zw), _12131).xy, _12131));
                                        _26369++;
                                        continue;
                                    }
                                    _26372 = _26370 / _26371;
                                    break;
                                }
                                float _26368;
                                do
                                {
                                    int _12495 = int(_351._m22.z);
                                    if (_12495 <= 0)
                                    {
                                        float2 _12505 = fast::clamp(_12304, _12330.xy, _12330.zw);
                                        _26368 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12505, _12131).xy, _12131);
                                        break;
                                    }
                                    float2 _12518 = (_12304 / _351._m22.xy) + float2(0.5);
                                    float2 _12519 = floor(_12518);
                                    float2 _12524 = _12518 - _12519;
                                    float2 _12527 = _12519 - float2(0.5);
                                    bool _12531 = _12495 == 1;
                                    if (_12531)
                                    {
                                        float2 _12534 = _12524 * 2.0;
                                        _12479[0] = float2(3.0) - _12534;
                                        _12479[1] = float2(1.0) + _12534;
                                        _12480[0] = ((float2(2.0) - _12524) / _12479[0]) - float2(1.0);
                                        _12480[1] = (_12524 / _12479[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12561 = _12524 * 3.0;
                                        _12479[0] = float2(4.0) - _12561;
                                        _12479[1] = float2(7.0);
                                        _12479[2] = float2(1.0) + _12561;
                                        _12480[0] = ((float2(3.0) - (_12524 * 2.0)) / _12479[0]) - float2(2.0);
                                        _12480[1] = (float2(3.0) + _12524) / _12479[1];
                                        _12480[2] = (_12524 / _12479[2]) + float2(2.0);
                                    }
                                    int _26645 = _12531 ? 2 : 3;
                                    int _26358;
                                    float _26361;
                                    _26361 = 0.0;
                                    _26358 = 0;
                                    float _26367;
                                    for (; _26358 < _26645; _26361 = _26367, _26358++)
                                    {
                                        _26367 = _26361;
                                        for (int _26364 = 0; _26364 < _26645; )
                                        {
                                            _26367 += ((_12479[_26364].x * _12479[_26358].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12527 + float2(_12480[_26364].x, _12480[_26358].y)), _12330.xy, _12330.zw), _12131).xy, _12131));
                                            _26364++;
                                            continue;
                                        }
                                    }
                                    _26368 = _26361 * (_12531 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26372 = _26368;
                                break;
                            } while(false);
                            _26374 = _26372;
                            break;
                        }
                        uint _12143 = _11934 - _12037;
                        if (_12143 >= uint(_351._m21.w))
                        {
                            _26374 = 1.0;
                            break;
                        }
                        float _12164 = _351._m27[_12143].w * length(in.m_4060 - _351._m27[_12143].xyz);
                        float3 _12182 = ((in.m_4060 + (_4777 * (_12164 * _351._m25.x))) + (_11968 * (_12164 * _351._m25.y))) - _351._m27[_12143].xyz;
                        float3 _12184 = abs(_12182);
                        float _12186 = _12184.x;
                        float _12188 = _12184.y;
                        bool _12189 = _12186 >= _12188;
                        bool _12197;
                        if (_12189)
                        {
                            _12197 = _12186 >= _12184.z;
                        }
                        else
                        {
                            _12197 = _12189;
                        }
                        float _26338;
                        int _26340;
                        if (_12197)
                        {
                            _26340 = (_12182.x > 0.0) ? 0 : 1;
                            _26338 = _12186;
                        }
                        else
                        {
                            float _12209 = _12184.z;
                            bool _12210 = _12188 >= _12209;
                            int _26341;
                            if (_12210)
                            {
                                _26341 = (_12182.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26341 = (_12182.z > 0.0) ? 4 : 5;
                            }
                            _26340 = _26341;
                            _26338 = _12210 ? _12188 : _12209;
                        }
                        if (_26338 <= 0.0)
                        {
                            _26374 = 1.0;
                            break;
                        }
                        float2 _12247 = float2(dot(_12182, _1272[_26340]), dot(_12182, _1281[_26340])) / float2(_26338 * _351._m24.z);
                        float _12254 = _351._m28[_12143].z + (_351._m28[_12143].w / _26338);
                        if (_12254 > 1.0)
                        {
                            _26374 = 1.0;
                            break;
                        }
                        float2 _12272 = _351._m28[_12143].xy + (float2(float(spvSMod(_26340, 3)), float(_26340 / 3)) * _351._m24.xy);
                        float2 _12667 = _12272 + (float2(0.5 + (0.5 * _12247.x), 0.5 - (0.5 * _12247.y)) * _351._m24.xy);
                        float2 _12680 = _351._m22.xy * 0.5;
                        float4 _12693 = float4(_12272 + _12680, (_12272 + _351._m24.xy) - _12680);
                        float _26356;
                        do
                        {
                            int _12710 = int(_351._m25.z);
                            if (_12710 > 0)
                            {
                                float2 _12744 = _351._m22.xy * _351._m25.w;
                                float _12746 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12754 = 1.0 / float(_12710);
                                float _26354;
                                float _26355;
                                float2 _26357;
                                _26357 = float2(cos(_12746), sin(_12746));
                                _26355 = 0.0;
                                _26354 = 0.0;
                                for (int _26353 = 0; _26353 < _12710; )
                                {
                                    float _12765 = (float(_26353) + 0.5) * _12754;
                                    float2 _12769 = _26357 * sqrt(_12765);
                                    float _12772 = 1.0 - (0.5 * _12765);
                                    _26357 = float2((_26357.x * (-0.7373688220977783203125)) - (_26357.y * 0.675490319728851318359375), (_26357.x * 0.675490319728851318359375) + (_26357.y * (-0.7373688220977783203125)));
                                    _26355 += _12772;
                                    _26354 += (_12772 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12667 + (_12769 * _12744), _12693.xy, _12693.zw), _12254).xy, _12254));
                                    _26353++;
                                    continue;
                                }
                                _26356 = _26354 / _26355;
                                break;
                            }
                            float _26352;
                            do
                            {
                                int _12858 = int(_351._m22.z);
                                if (_12858 <= 0)
                                {
                                    _26352 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12667, _12693.xy, _12693.zw), _12254).xy, _12254);
                                    break;
                                }
                                float2 _12881 = (_12667 / _351._m22.xy) + float2(0.5);
                                float2 _12882 = floor(_12881);
                                float2 _12887 = _12881 - _12882;
                                float2 _12890 = _12882 - float2(0.5);
                                bool _12894 = _12858 == 1;
                                if (_12894)
                                {
                                    float2 _12897 = _12887 * 2.0;
                                    _12842[0] = float2(3.0) - _12897;
                                    _12842[1] = float2(1.0) + _12897;
                                    _12843[0] = ((float2(2.0) - _12887) / _12842[0]) - float2(1.0);
                                    _12843[1] = (_12887 / _12842[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12924 = _12887 * 3.0;
                                    _12842[0] = float2(4.0) - _12924;
                                    _12842[1] = float2(7.0);
                                    _12842[2] = float2(1.0) + _12924;
                                    _12843[0] = ((float2(3.0) - (_12887 * 2.0)) / _12842[0]) - float2(2.0);
                                    _12843[1] = (float2(3.0) + _12887) / _12842[1];
                                    _12843[2] = (_12887 / _12842[2]) + float2(2.0);
                                }
                                int _26648 = _12894 ? 2 : 3;
                                int _26342;
                                float _26345;
                                _26345 = 0.0;
                                _26342 = 0;
                                float _26351;
                                for (; _26342 < _26648; _26345 = _26351, _26342++)
                                {
                                    _26351 = _26345;
                                    for (int _26348 = 0; _26348 < _26648; )
                                    {
                                        _26351 += ((_12842[_26348].x * _12842[_26342].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12890 + float2(_12843[_26348].x, _12843[_26342].y)), _12693.xy, _12693.zw), _12254).xy, _12254));
                                        _26348++;
                                        continue;
                                    }
                                }
                                _26352 = _26345 * (_12894 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26356 = _26352;
                            break;
                        } while(false);
                        _26374 = _26356;
                        break;
                    } while(false);
                    _26437 = _11999 * _26374;
                }
                else
                {
                    _26437 = _11999;
                }
                float _5031 = dot(_25442, _11968);
                _5060 = _26192 + (((_25423 * fast::max(_5031, 0.0)) * _26437) + (_26437 * ((powr(fast::max(dot(_25442, fast::normalize(_11968 + _4766)), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _5031))));
            }
            _26190 = _26192;
        }
        else
        {
            _26190 = _26191;
        }
        _26189 = _26190;
    }
    else
    {
        float4 _25267;
        if (_4444)
        {
            float4 _25251;
            if (_24403.x > 0.0)
            {
                _25251 = _4858.sample(_3028, _24422, gradient2d(_24441.xy, _24441.zw)) * _24403.x;
            }
            else
            {
                _25251 = float4(0.0);
            }
            float4 _25265;
            if (_24403.y > 0.0)
            {
                _25265 = _25251 + (_4858.sample(_3028, _24466, gradient2d(_24486.xy, _24486.zw)) * _24403.y);
            }
            else
            {
                _25265 = _25251;
            }
            float4 _25266;
            if (_24403.z > 0.0)
            {
                _25266 = _25265 + (_4858.sample(_3028, _24513, gradient2d(_24535.xy, _24535.zw)) * _24403.z);
            }
            else
            {
                _25266 = _25265;
            }
            _25267 = _25266;
        }
        else
        {
            _25267 = _4858.sample(_3028, _4440);
        }
        float _5083 = fast::clamp(_3371._m4.x * _25267.z, 0.0, 1.0);
        float _5091 = fast::clamp(_3371._m4.y * _25267.y, 0.04500000178813934326171875, 1.0);
        float _25414;
        float _25432;
        if (_25284 > 0.0)
        {
            _25432 = mix(_5083, _25357.y, _25284);
            _25414 = mix(_5091, fast::max(_25357.x, 0.04500000178813934326171875), _25284);
        }
        else
        {
            _25432 = _5083;
            _25414 = _5091;
        }
        float _5110 = _25414 * _25414;
        float3 _5115 = _25423 * (1.0 - _25432);
        float3 _5121 = mix(float3(0.039999999105930328369140625), _25423, float3(_25432));
        bool _5125 = _24555 > 0.0;
        float3 _25487;
        if (_5125)
        {
            float3 _5130 = dfdx(in.m_4060);
            float3 _5132 = dfdy(in.m_4060);
            float3 _5133 = cross(_5130, _5132);
            float3 _25488;
            if (dot(_5133, _5133) > 9.9999996826552253889678874634872e-21)
            {
                _25488 = fast::normalize((fast::normalize(_5133) * ((dot(_5133, _4766) < 0.0) ? (-1.0) : 1.0)) + (_25442 - _4531));
            }
            else
            {
                _25488 = _25442;
            }
            _25487 = _25488;
        }
        else
        {
            _25487 = _25442;
        }
        float _5159 = fast::max(dot(_25487, _4766), 9.9999997473787516355514526367188e-05);
        float _5168 = dot(_25487, _4759);
        float _5169 = fast::clamp(_5168, 0.0, 1.0);
        float _5174 = fast::clamp(dot(_25487, _4771), 0.0, 1.0);
        float _5179 = fast::clamp(dot(_4766, _4771), 0.0, 1.0);
        float _25491;
        float _25492;
        if (_5125)
        {
            _25492 = fast::max(_5159, 0.5);
            _25491 = fast::max(_5179, 0.5);
        }
        else
        {
            _25492 = _5159;
            _25491 = _5179;
        }
        float3 _13087 = float3(1.0) - _5121;
        float3 _13090 = _5121 + (_13087 * powr(1.0 - _25491, 5.0));
        float _13097 = _5110 * _5110;
        float _13102 = _13097 - 1.0;
        float _13104 = ((_5174 * _5174) * _13102) + 1.0;
        float _13124 = 1.0 - _13097;
        float _13128 = sqrt(((_25492 * _25492) * _13124) + _13097);
        float3 _5225 = (((((float3(1.0) - _13090) * _5115) * fast::clamp(dot(_25442, _4759), 0.0, 1.0)) + (((_13090 * ((_13097 / ((3.1415927410125732421875 * _13104) * _13104)) * (0.5 / fast::max((_5169 * _13128) + (_25492 * sqrt(((_5169 * _5169) * _13124) + _13097)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5169)) * _4821) * _25503;
        float3 _25620;
        if (_5125)
        {
            _25620 = _5225 + (((((_5115 * _4821) * _25503) * _24555) * fast::clamp(-_5168, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4766, _4759), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25620 = _5225;
        }
        bool _5260 = _351._m29.x > 0.5;
        float3 _25542;
        float2 _25566;
        float3 _25578;
        if (_5260)
        {
            float4 _13161 = _3127.sample(_3129, (((float2(_25492, _25414) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13220 = (_351._m29.z * _25442.x) - (_351._m29.w * _25442.z);
            float _13233 = (_351._m29.w * _25442.x) + (_351._m29.z * _25442.z);
            float _13251 = 1.09254801273345947265625 * _13220;
            spvUnsafeArray<float, 9> _22640 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25442.y, 0.48860299587249755859375 * _13233, 0.48860299587249755859375 * _13220, _13251 * _25442.y, (1.09254801273345947265625 * _25442.y) * _13233, 0.3153919875621795654296875 * (((3.0 * _13233) * _13233) - 1.0), _13251 * _13233, 0.546274006366729736328125 * ((_13220 * _13220) - (_25442.y * _25442.y)) });
            spvUnsafeArray<float, 9> _13165 = _22640;
            float3 _25524;
            _25524 = float3(0.0);
            for (int _25523 = 0; _25523 < 9; )
            {
                _25524 += (_3026.read(uint2((int2(496, 256) + int2(_25523, 0))), 0).xyz * _13165[_25523]);
                _25523++;
                continue;
            }
            float3 _5277 = reflect(-_4766, _25487);
            float _13346 = _5277.x;
            float _13351 = _5277.z;
            float2 _13383 = float2((precise::atan2((_351._m29.z * _13346) - (_351._m29.w * _13351), -((_351._m29.w * _13346) + (_351._m29.z * _13351))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5277.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13315 = _25414 * 5.0;
            int _13318 = min(int(_13315), 4);
            float2 _13404 = (_13383 * float2(_3083[_13318].zw)) - float2(0.5);
            float2 _13406 = floor(_13404);
            float2 _13409 = _13404 - _13406;
            int _13412 = int(_13406.x);
            int _13415 = int(_13406.y);
            int _25527;
            if (_13412 < 0)
            {
                _25527 = _13412 + _3083[_13318].z;
            }
            else
            {
                _25527 = _13412;
            }
            int _25528;
            if (_25527 >= _3083[_13318].z)
            {
                _25528 = _25527 - _3083[_13318].z;
            }
            else
            {
                _25528 = _25527;
            }
            int _13435 = _25528 + 1;
            int _26649 = (_13435 == _3083[_13318].z) ? 0 : _13435;
            int _13450 = min((_13415 + 1), (_3083[_13318].w - 1));
            int _13452 = max(_13415, 0);
            float3 _13505 = float3(_13409.x);
            int _13325 = _13318 + 1;
            float2 _13537 = (_13383 * float2(_3083[_13325].zw)) - float2(0.5);
            float2 _13539 = floor(_13537);
            float2 _13542 = _13537 - _13539;
            int _13545 = int(_13539.x);
            int _13548 = int(_13539.y);
            int _25534;
            if (_13545 < 0)
            {
                _25534 = _13545 + _3083[_13325].z;
            }
            else
            {
                _25534 = _13545;
            }
            int _25535;
            if (_25534 >= _3083[_13325].z)
            {
                _25535 = _25534 - _3083[_13325].z;
            }
            else
            {
                _25535 = _25534;
            }
            int _13568 = _25535 + 1;
            int _26650 = (_13568 == _3083[_13325].z) ? 0 : _13568;
            int _13583 = min((_13548 + 1), (_3083[_13325].w - 1));
            int _13585 = max(_13548, 0);
            float3 _13638 = float3(_13542.x);
            float3 _13340 = mix(mix(mix(_3026.read(uint2((_3083[_13318].xy + int2(_25528, _13452))), 0).xyz, _3026.read(uint2((_3083[_13318].xy + int2(_26649, _13452))), 0).xyz, _13505), mix(_3026.read(uint2((_3083[_13318].xy + int2(_25528, _13450))), 0).xyz, _3026.read(uint2((_3083[_13318].xy + int2(_26649, _13450))), 0).xyz, _13505), float3(_13409.y)), mix(mix(_3026.read(uint2((_3083[_13325].xy + int2(_25535, _13585))), 0).xyz, _3026.read(uint2((_3083[_13325].xy + int2(_26650, _13585))), 0).xyz, _13638), mix(_3026.read(uint2((_3083[_13325].xy + int2(_25535, _13583))), 0).xyz, _3026.read(uint2((_3083[_13325].xy + int2(_26650, _13583))), 0).xyz, _13638), float3(_13542.y)), float3(_13315 - float(_13318))) * _351._m29.y;
            _25578 = fast::max(_25524, float3(0.0)) * _351._m29.y;
            _25566 = _13161.xy;
            _25542 = _13340;
        }
        else
        {
            float4 _13656 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25414) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13658 = _13656.x;
            float3 _13693 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25442.y * 0.5) + 0.5)) * _351._m8.w;
            _25578 = _13693;
            _25566 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13658 * _13658, exp2((-9.27999973297119140625) * _25492)) * _13658) + _13656.y)) + _13656.zw;
            _25542 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4766, _25487).y * 0.5) + 0.5)) * _351._m8.w, _13693, float3(_25414));
        }
        bool _5309;
        if (_4825)
        {
            _5309 = _351._m33.z > 0.5;
        }
        else
        {
            _5309 = _4825;
        }
        float3 _25587;
        if (_5309)
        {
            float3 _25563;
            do
            {
                float _13772 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4777, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25414));
                if (_13772 <= 0.0)
                {
                    _25563 = _25542;
                    break;
                }
                float4 _13797 = _351._m30 * float4(in.m_4060 + ((_25442 - (_351._m31.xyz * dot(_25442, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13810 = ((float2(_13797.x, -_13797.y) / float2(_13797.w)) * 0.5) + float2(0.5);
                float _13814 = _351._m32.z * _25414;
                float3 _25561;
                float _25562;
                _25562 = 0.0;
                _25561 = float3(0.0);
                for (int _25560 = 0; _25560 < 12; )
                {
                    float _13821 = float(_25560);
                    float _13829 = _13821 * 2.3999631404876708984375;
                    float2 _13841 = _13810 + (float2(cos(_13829) * _351._m33.y, sin(_13829)) * (sqrt((_13821 + 0.5) * 0.083333335816860198974609375) * _13814));
                    float2 _13846 = fast::min(_13841, float2(1.0) - _13841);
                    float _13852 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13846.x, _13846.y));
                    float4 _13860 = _4373.sample(_3028, fast::clamp(_13841, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13862 = _13860.xyz;
                    _25562 += (_13860.w * _13852);
                    _25561 += ((_13862 / (float3(1.0) - fast::min(_13862, float3(0.99500000476837158203125)))) * _13852);
                    _25560++;
                    continue;
                }
                _25563 = mix(_25542, (_25561 * float3(0.083333335816860198974609375)) + (_25542 * (1.0 - (_25562 * 0.083333335816860198974609375))), float3(_13772));
                break;
            } while(false);
            _25587 = _25563;
        }
        else
        {
            _25587 = _25542;
        }
        float3 _5329 = (_5121 * _25566.x) + float3(_25566.y);
        float3 _5334 = (float3(1.0) - _5329) * _5115;
        float3 _5345 = _25620 + (((_5334 * _25578) + (_5329 * _25587)) * _25606);
        float3 _26115;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25628;
            if (_351._m34.y > 0.5)
            {
                int _14018 = int(_351._m34.y);
                int _14021 = int(_351._m34.x);
                float3 _25627;
                _25627 = _25578;
                float3 _26493;
                for (int _25626 = 0; _25626 < _14018; _25627 = _26493, _25626++)
                {
                    int _14033 = 8 * (_14021 + _25626);
                    float4 _14242 = as_type<float4>(_1777._m0[_14033 + 3]);
                    float4 _14286 = as_type<float4>(_1777._m0[_14033]);
                    float4 _14292 = as_type<float4>(_1777._m0[_14033 + 1]);
                    float4 _14298 = as_type<float4>(_1777._m0[_14033 + 2]);
                    float3 _14260 = _14286.xyz;
                    float _14264 = _14286.w;
                    float3 _14267 = _14292.xyz;
                    float _14271 = _14292.w;
                    float3 _14274 = _14298.xyz;
                    float _14278 = _14298.w;
                    float3 _14280 = float3(dot(_14260, in.m_4060) + _14264, dot(_14267, in.m_4060) + _14271, dot(_14274, in.m_4060) + _14278);
                    float3 _14042 = _14242.xyz;
                    float _14044 = _14242.w;
                    float _26157;
                    do
                    {
                        float3 _14310 = _14042 - abs(_14280);
                        float _14318 = fast::min(_14310.x, fast::min(_14310.y, _14310.z));
                        if (_14318 <= 0.0)
                        {
                            _26157 = 0.0;
                            break;
                        }
                        if (_14044 <= 0.0)
                        {
                            _26157 = 1.0;
                            break;
                        }
                        float _14330 = fast::min(_14318 / _14044, 1.0);
                        _26157 = (_14330 * _14330) * (3.0 - (2.0 * _14330));
                        break;
                    } while(false);
                    if (_26157 <= 0.0)
                    {
                        _26493 = _25627;
                        continue;
                    }
                    float3 _14053 = as_type<float4>(_1777._m0[_14033 + 4]).xyz;
                    float4 _14351 = as_type<float4>(_1777._m0[_14033 + 5]);
                    int _14357 = int(((device uint*)&_1777._m0[_14033 + 6])[0u]);
                    float _14367 = dot(_14260, _25442);
                    float _14373 = dot(_14267, _25442);
                    float _14379 = dot(_14274, _25442);
                    float3 _14380 = float3(_14367, _14373, _14379);
                    float3 _14073 = (in.m_4060 + (_25442 * _14351.x)) + (_4766 * _14351.y);
                    float3 _14092 = fast::clamp((((float3(dot(_14260, _14073) + _14264, dot(_14267, _14073) + _14271, dot(_14274, _14073) + _14278) + _14042) / fast::max(_14042 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14053) - float3(0.5), float3(0.0), _14053 - float3(1.0));
                    int3 _14094 = int3(_14053);
                    int3 _14101 = min(int3(_14092), max((_14094 - int3(2)), int3(0)));
                    float3 _14105 = _14092 - float3(_14101);
                    float _14460 = 0.48860299587249755859375 * _14373;
                    float _14463 = 0.48860299587249755859375 * _14379;
                    float _14466 = 0.48860299587249755859375 * _14367;
                    float _14471 = 1.09254801273345947265625 * _14367;
                    float _14474 = _14471 * _14373;
                    float _14480 = (1.09254801273345947265625 * _14373) * _14379;
                    float _14488 = 0.3153919875621795654296875 * (((3.0 * _14379) * _14379) - 1.0);
                    float _14494 = _14471 * _14379;
                    float _14508 = 0.546274006366729736328125 * ((_14367 * _14367) - (_14373 * _14373));
                    int3 _14527 = _14094 - int3(1);
                    int3 _14528 = min(_14101, _14527);
                    int _14533 = _14094.x;
                    int _14537 = _14094.y;
                    int _14545 = _14357 + ((_14528.x + (_14533 * (_14528.y + (_14537 * _14528.z)))) * 4);
                    float3 _14548 = float3(1.0) - _14105;
                    float3 _14566 = (((((float3(_14528) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _14576 = dot(_14566 * rsqrt(fast::max(dot(_14566, _14566), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    float _14579 = _14548.x;
                    float _14581 = _14548.y;
                    float _14582 = _14579 * _14581;
                    float _14584 = _14548.z;
                    int _14608 = _14545 + 3;
                    float _14594 = ((_14582 * _14584) * ((0.25 * (_14576 * _14576)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14608])[1u])).y > 0.5);
                    int _14638 = _14545 + 1;
                    int _14642 = _14545 + 2;
                    float2 _14654 = float2(as_type<half2>(_1777._m0[_14545].y));
                    float2 _14663 = float2(as_type<half2>(_1777._m0[_14638].x));
                    float2 _14672 = float2(as_type<half2>(_1777._m0[_14638].w));
                    float2 _14681 = float2(as_type<half2>(_1777._m0[_14642].z));
                    float3 _14769 = (((((((float3(float2(as_type<half2>(_1777._m0[_14545].x)), _14654.x) * 0.2820949852466583251953125) + (float3(_14654.y, float2(as_type<half2>(_1777._m0[_14545].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_14545].w)), _14663.x) * _14463)) + (float3(_14663.y, float2(as_type<half2>(_1777._m0[_14638].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_14638].z)), _14672.x) * _14474)) + (float3(_14672.y, float2(as_type<half2>(_1777._m0[_14642].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_14642].y)), _14681.x) * _14488)) + (float3(_14681.y, float2(as_type<half2>(_1777._m0[_14642].w))) * _14494);
                    int3 _14797 = min((_14101 + int3(1, 0, 0)), _14527);
                    int _14814 = _14357 + ((_14797.x + (_14533 * (_14797.y + (_14537 * _14797.z)))) * 4);
                    float3 _14835 = (((((float3(_14797) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _14845 = dot(_14835 * rsqrt(fast::max(dot(_14835, _14835), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    float _14851 = _14105.x * _14581;
                    int _14877 = _14814 + 3;
                    float _14863 = ((_14851 * _14584) * ((0.25 * (_14845 * _14845)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14877])[1u])).y > 0.5);
                    int _14907 = _14814 + 1;
                    int _14911 = _14814 + 2;
                    float2 _14923 = float2(as_type<half2>(_1777._m0[_14814].y));
                    float2 _14932 = float2(as_type<half2>(_1777._m0[_14907].x));
                    float2 _14941 = float2(as_type<half2>(_1777._m0[_14907].w));
                    float2 _14950 = float2(as_type<half2>(_1777._m0[_14911].z));
                    float3 _15038 = (((((((float3(float2(as_type<half2>(_1777._m0[_14814].x)), _14923.x) * 0.2820949852466583251953125) + (float3(_14923.y, float2(as_type<half2>(_1777._m0[_14814].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_14814].w)), _14932.x) * _14463)) + (float3(_14932.y, float2(as_type<half2>(_1777._m0[_14907].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_14907].z)), _14941.x) * _14474)) + (float3(_14941.y, float2(as_type<half2>(_1777._m0[_14911].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_14911].y)), _14950.x) * _14488)) + (float3(_14950.y, float2(as_type<half2>(_1777._m0[_14911].w))) * _14494);
                    int3 _15066 = min((_14101 + int3(0, 1, 0)), _14527);
                    int _15083 = _14357 + ((_15066.x + (_14533 * (_15066.y + (_14537 * _15066.z)))) * 4);
                    float3 _15104 = (((((float3(_15066) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _15114 = dot(_15104 * rsqrt(fast::max(dot(_15104, _15104), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    float _15120 = _14579 * _14105.y;
                    int _15146 = _15083 + 3;
                    float _15132 = ((_15120 * _14584) * ((0.25 * (_15114 * _15114)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15146])[1u])).y > 0.5);
                    int _15176 = _15083 + 1;
                    int _15180 = _15083 + 2;
                    float2 _15192 = float2(as_type<half2>(_1777._m0[_15083].y));
                    float2 _15201 = float2(as_type<half2>(_1777._m0[_15176].x));
                    float2 _15210 = float2(as_type<half2>(_1777._m0[_15176].w));
                    float2 _15219 = float2(as_type<half2>(_1777._m0[_15180].z));
                    float3 _15307 = (((((((float3(float2(as_type<half2>(_1777._m0[_15083].x)), _15192.x) * 0.2820949852466583251953125) + (float3(_15192.y, float2(as_type<half2>(_1777._m0[_15083].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_15083].w)), _15201.x) * _14463)) + (float3(_15201.y, float2(as_type<half2>(_1777._m0[_15176].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_15176].z)), _15210.x) * _14474)) + (float3(_15210.y, float2(as_type<half2>(_1777._m0[_15180].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_15180].y)), _15219.x) * _14488)) + (float3(_15219.y, float2(as_type<half2>(_1777._m0[_15180].w))) * _14494);
                    int3 _15335 = min((_14101 + int3(1, 1, 0)), _14527);
                    int _15352 = _14357 + ((_15335.x + (_14533 * (_15335.y + (_14537 * _15335.z)))) * 4);
                    float3 _15373 = (((((float3(_15335) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _15383 = dot(_15373 * rsqrt(fast::max(dot(_15373, _15373), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    float _15389 = _14105.x * _14105.y;
                    int _15415 = _15352 + 3;
                    float _15401 = ((_15389 * _14584) * ((0.25 * (_15383 * _15383)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15415])[1u])).y > 0.5);
                    int _15445 = _15352 + 1;
                    int _15449 = _15352 + 2;
                    float2 _15461 = float2(as_type<half2>(_1777._m0[_15352].y));
                    float2 _15470 = float2(as_type<half2>(_1777._m0[_15445].x));
                    float2 _15479 = float2(as_type<half2>(_1777._m0[_15445].w));
                    float2 _15488 = float2(as_type<half2>(_1777._m0[_15449].z));
                    float3 _15576 = (((((((float3(float2(as_type<half2>(_1777._m0[_15352].x)), _15461.x) * 0.2820949852466583251953125) + (float3(_15461.y, float2(as_type<half2>(_1777._m0[_15352].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_15352].w)), _15470.x) * _14463)) + (float3(_15470.y, float2(as_type<half2>(_1777._m0[_15445].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_15445].z)), _15479.x) * _14474)) + (float3(_15479.y, float2(as_type<half2>(_1777._m0[_15449].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_15449].y)), _15488.x) * _14488)) + (float3(_15488.y, float2(as_type<half2>(_1777._m0[_15449].w))) * _14494);
                    int3 _15604 = min((_14101 + int3(0, 0, 1)), _14527);
                    int _15621 = _14357 + ((_15604.x + (_14533 * (_15604.y + (_14537 * _15604.z)))) * 4);
                    float3 _15642 = (((((float3(_15604) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _15652 = dot(_15642 * rsqrt(fast::max(dot(_15642, _15642), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    int _15684 = _15621 + 3;
                    float _15670 = ((_14582 * _14105.z) * ((0.25 * (_15652 * _15652)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15684])[1u])).y > 0.5);
                    int _15714 = _15621 + 1;
                    int _15718 = _15621 + 2;
                    float2 _15730 = float2(as_type<half2>(_1777._m0[_15621].y));
                    float2 _15739 = float2(as_type<half2>(_1777._m0[_15714].x));
                    float2 _15748 = float2(as_type<half2>(_1777._m0[_15714].w));
                    float2 _15757 = float2(as_type<half2>(_1777._m0[_15718].z));
                    float3 _15845 = (((((((float3(float2(as_type<half2>(_1777._m0[_15621].x)), _15730.x) * 0.2820949852466583251953125) + (float3(_15730.y, float2(as_type<half2>(_1777._m0[_15621].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_15621].w)), _15739.x) * _14463)) + (float3(_15739.y, float2(as_type<half2>(_1777._m0[_15714].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_15714].z)), _15748.x) * _14474)) + (float3(_15748.y, float2(as_type<half2>(_1777._m0[_15718].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_15718].y)), _15757.x) * _14488)) + (float3(_15757.y, float2(as_type<half2>(_1777._m0[_15718].w))) * _14494);
                    float4 _14172 = (((float4((_14769 + (float3(float2(as_type<half2>(_1777._m0[_14608].x)), float2(as_type<half2>(_1777._m0[_14608].y)).x) * _14508)) * _14594, _14594) + float4((_15038 + (float3(float2(as_type<half2>(_1777._m0[_14877].x)), float2(as_type<half2>(_1777._m0[_14877].y)).x) * _14508)) * _14863, _14863)) + float4((_15307 + (float3(float2(as_type<half2>(_1777._m0[_15146].x)), float2(as_type<half2>(_1777._m0[_15146].y)).x) * _14508)) * _15132, _15132)) + float4((_15576 + (float3(float2(as_type<half2>(_1777._m0[_15415].x)), float2(as_type<half2>(_1777._m0[_15415].y)).x) * _14508)) * _15401, _15401)) + float4((_15845 + (float3(float2(as_type<half2>(_1777._m0[_15684].x)), float2(as_type<half2>(_1777._m0[_15684].y)).x) * _14508)) * _15670, _15670);
                    int3 _15873 = min((_14101 + int3(1, 0, 1)), _14527);
                    int _15890 = _14357 + ((_15873.x + (_14533 * (_15873.y + (_14537 * _15873.z)))) * 4);
                    float3 _15911 = (((((float3(_15873) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _15921 = dot(_15911 * rsqrt(fast::max(dot(_15911, _15911), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    int _15953 = _15890 + 3;
                    float _15939 = ((_14851 * _14105.z) * ((0.25 * (_15921 * _15921)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15953])[1u])).y > 0.5);
                    int _15983 = _15890 + 1;
                    int _15987 = _15890 + 2;
                    float2 _15999 = float2(as_type<half2>(_1777._m0[_15890].y));
                    float2 _16008 = float2(as_type<half2>(_1777._m0[_15983].x));
                    float2 _16017 = float2(as_type<half2>(_1777._m0[_15983].w));
                    float2 _16026 = float2(as_type<half2>(_1777._m0[_15987].z));
                    float3 _16114 = (((((((float3(float2(as_type<half2>(_1777._m0[_15890].x)), _15999.x) * 0.2820949852466583251953125) + (float3(_15999.y, float2(as_type<half2>(_1777._m0[_15890].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_15890].w)), _16008.x) * _14463)) + (float3(_16008.y, float2(as_type<half2>(_1777._m0[_15983].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_15983].z)), _16017.x) * _14474)) + (float3(_16017.y, float2(as_type<half2>(_1777._m0[_15987].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_15987].y)), _16026.x) * _14488)) + (float3(_16026.y, float2(as_type<half2>(_1777._m0[_15987].w))) * _14494);
                    int3 _16142 = min((_14101 + int3(0, 1, 1)), _14527);
                    int _16159 = _14357 + ((_16142.x + (_14533 * (_16142.y + (_14537 * _16142.z)))) * 4);
                    float3 _16180 = (((((float3(_16142) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _16190 = dot(_16180 * rsqrt(fast::max(dot(_16180, _16180), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    int _16222 = _16159 + 3;
                    float _16208 = ((_15120 * _14105.z) * ((0.25 * (_16190 * _16190)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16222])[1u])).y > 0.5);
                    int _16252 = _16159 + 1;
                    int _16256 = _16159 + 2;
                    float2 _16268 = float2(as_type<half2>(_1777._m0[_16159].y));
                    float2 _16277 = float2(as_type<half2>(_1777._m0[_16252].x));
                    float2 _16286 = float2(as_type<half2>(_1777._m0[_16252].w));
                    float2 _16295 = float2(as_type<half2>(_1777._m0[_16256].z));
                    float3 _16383 = (((((((float3(float2(as_type<half2>(_1777._m0[_16159].x)), _16268.x) * 0.2820949852466583251953125) + (float3(_16268.y, float2(as_type<half2>(_1777._m0[_16159].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_16159].w)), _16277.x) * _14463)) + (float3(_16277.y, float2(as_type<half2>(_1777._m0[_16252].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_16252].z)), _16286.x) * _14474)) + (float3(_16286.y, float2(as_type<half2>(_1777._m0[_16256].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_16256].y)), _16295.x) * _14488)) + (float3(_16295.y, float2(as_type<half2>(_1777._m0[_16256].w))) * _14494);
                    int3 _16411 = min((_14101 + int3(1)), _14527);
                    int _16428 = _14357 + ((_16411.x + (_14533 * (_16411.y + (_14537 * _16411.z)))) * 4);
                    float3 _16449 = (((((float3(_16411) + float3(0.5)) / _14053) * _14042) * 2.0) - _14042) - _14280;
                    float _16459 = dot(_16449 * rsqrt(fast::max(dot(_16449, _16449), 1.0000000133514319600180897396058e-10)), _14380) + 1.0;
                    int _16491 = _16428 + 3;
                    float _16477 = ((_15389 * _14105.z) * ((0.25 * (_16459 * _16459)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16491])[1u])).y > 0.5);
                    int _16521 = _16428 + 1;
                    int _16525 = _16428 + 2;
                    float2 _16537 = float2(as_type<half2>(_1777._m0[_16428].y));
                    float2 _16546 = float2(as_type<half2>(_1777._m0[_16521].x));
                    float2 _16555 = float2(as_type<half2>(_1777._m0[_16521].w));
                    float2 _16564 = float2(as_type<half2>(_1777._m0[_16525].z));
                    float3 _16652 = (((((((float3(float2(as_type<half2>(_1777._m0[_16428].x)), _16537.x) * 0.2820949852466583251953125) + (float3(_16537.y, float2(as_type<half2>(_1777._m0[_16428].z))) * _14460)) + (float3(float2(as_type<half2>(_1777._m0[_16428].w)), _16546.x) * _14463)) + (float3(_16546.y, float2(as_type<half2>(_1777._m0[_16521].y))) * _14466)) + (float3(float2(as_type<half2>(_1777._m0[_16521].z)), _16555.x) * _14474)) + (float3(_16555.y, float2(as_type<half2>(_1777._m0[_16525].x))) * _14480)) + (float3(float2(as_type<half2>(_1777._m0[_16525].y)), _16564.x) * _14488)) + (float3(_16564.y, float2(as_type<half2>(_1777._m0[_16525].w))) * _14494);
                    float4 _14211 = ((_14172 + float4((_16114 + (float3(float2(as_type<half2>(_1777._m0[_15953].x)), float2(as_type<half2>(_1777._m0[_15953].y)).x) * _14508)) * _15939, _15939)) + float4((_16383 + (float3(float2(as_type<half2>(_1777._m0[_16222].x)), float2(as_type<half2>(_1777._m0[_16222].y)).x) * _14508)) * _16208, _16208)) + float4((_16652 + (float3(float2(as_type<half2>(_1777._m0[_16491].x)), float2(as_type<half2>(_1777._m0[_16491].y)).x) * _14508)) * _16477, _16477);
                    float _14215 = _14211.w;
                    float3 _26494;
                    if (_14215 > 9.9999997473787516355514526367188e-06)
                    {
                        _26494 = mix(_25627, (fast::max(_14211.xyz, float3(0.0)) / float3(_14215)) * _14351.z, float3(_26157));
                    }
                    else
                    {
                        _26494 = _25627;
                    }
                    _26493 = _26494;
                }
                _25628 = _25627;
            }
            else
            {
                _25628 = _25578;
            }
            float3 _25856;
            if (_351._m34.x > 0.5)
            {
                float3 _25665;
                if (_5260)
                {
                    float3 _5390 = reflect(-_4766, _25487);
                    float _16717 = _5390.x;
                    float _16722 = _5390.z;
                    float2 _16754 = float2((precise::atan2((_351._m29.z * _16717) - (_351._m29.w * _16722), -((_351._m29.w * _16717) + (_351._m29.z * _16722))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5390.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16686 = _25414 * 5.0;
                    int _16689 = min(int(_16686), 4);
                    float2 _16775 = (_16754 * float2(_3083[_16689].zw)) - float2(0.5);
                    float2 _16777 = floor(_16775);
                    float2 _16780 = _16775 - _16777;
                    int _16783 = int(_16777.x);
                    int _16786 = int(_16777.y);
                    int _25651;
                    if (_16783 < 0)
                    {
                        _25651 = _16783 + _3083[_16689].z;
                    }
                    else
                    {
                        _25651 = _16783;
                    }
                    int _25652;
                    if (_25651 >= _3083[_16689].z)
                    {
                        _25652 = _25651 - _3083[_16689].z;
                    }
                    else
                    {
                        _25652 = _25651;
                    }
                    int _16806 = _25652 + 1;
                    int _26651 = (_16806 == _3083[_16689].z) ? 0 : _16806;
                    int _16821 = min((_16786 + 1), (_3083[_16689].w - 1));
                    int _16823 = max(_16786, 0);
                    float3 _16876 = float3(_16780.x);
                    int _16696 = _16689 + 1;
                    float2 _16908 = (_16754 * float2(_3083[_16696].zw)) - float2(0.5);
                    float2 _16910 = floor(_16908);
                    float2 _16913 = _16908 - _16910;
                    int _16916 = int(_16910.x);
                    int _16919 = int(_16910.y);
                    int _25658;
                    if (_16916 < 0)
                    {
                        _25658 = _16916 + _3083[_16696].z;
                    }
                    else
                    {
                        _25658 = _16916;
                    }
                    int _25659;
                    if (_25658 >= _3083[_16696].z)
                    {
                        _25659 = _25658 - _3083[_16696].z;
                    }
                    else
                    {
                        _25659 = _25658;
                    }
                    int _16939 = _25659 + 1;
                    int _26652 = (_16939 == _3083[_16696].z) ? 0 : _16939;
                    int _16954 = min((_16919 + 1), (_3083[_16696].w - 1));
                    int _16956 = max(_16919, 0);
                    float3 _17009 = float3(_16913.x);
                    float3 _16711 = mix(mix(mix(_3026.read(uint2((_3083[_16689].xy + int2(_25652, _16823))), 0).xyz, _3026.read(uint2((_3083[_16689].xy + int2(_26651, _16823))), 0).xyz, _16876), mix(_3026.read(uint2((_3083[_16689].xy + int2(_25652, _16821))), 0).xyz, _3026.read(uint2((_3083[_16689].xy + int2(_26651, _16821))), 0).xyz, _16876), float3(_16780.y)), mix(mix(_3026.read(uint2((_3083[_16696].xy + int2(_25659, _16956))), 0).xyz, _3026.read(uint2((_3083[_16696].xy + int2(_26652, _16956))), 0).xyz, _17009), mix(_3026.read(uint2((_3083[_16696].xy + int2(_25659, _16954))), 0).xyz, _3026.read(uint2((_3083[_16696].xy + int2(_26652, _16954))), 0).xyz, _17009), float3(_16913.y)), float3(_16686 - float(_16689))) * _351._m29.y;
                    _25665 = _16711;
                }
                else
                {
                    _25665 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4766, _25487).y * 0.5) + 0.5)) * _351._m8.w, _25578, float3(_25414));
                }
                float3 _5410 = reflect(-_4766, _25487);
                int _17075 = int(_351._m34.x);
                float _25681;
                float3 _25747;
                _25747 = float3(0.0);
                _25681 = 0.0;
                float _26507;
                float3 _26508;
                for (int _25680 = 0; _25680 < _17075; _25747 = _26508, _25681 = _26507, _25680++)
                {
                    if (_25681 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17087 = _25680 * 8;
                    float4 _17202 = as_type<float4>(_1777._m0[_17087]);
                    float4 _17208 = as_type<float4>(_1777._m0[_17087 + 1]);
                    float4 _17214 = as_type<float4>(_1777._m0[_17087 + 2]);
                    float3 _17176 = _17202.xyz;
                    float3 _17183 = _17208.xyz;
                    float3 _17190 = _17214.xyz;
                    float3 _17196 = float3(dot(_17176, in.m_4060) + _17202.w, dot(_17183, in.m_4060) + _17208.w, dot(_17190, in.m_4060) + _17214.w);
                    float4 _17220 = as_type<float4>(_1777._m0[_17087 + 3]);
                    float _17098 = _17220.w;
                    float _25682;
                    do
                    {
                        float3 _17232 = _17220.xyz - abs(_17196);
                        float _17240 = fast::min(_17232.x, fast::min(_17232.y, _17232.z));
                        if (_17240 <= 0.0)
                        {
                            _25682 = 0.0;
                            break;
                        }
                        if (_17098 <= 0.0)
                        {
                            _25682 = 1.0;
                            break;
                        }
                        float _17252 = fast::min(_17240 / _17098, 1.0);
                        _25682 = (_17252 * _17252) * (3.0 - (2.0 * _17252));
                        break;
                    } while(false);
                    if (_25682 <= 0.0)
                    {
                        _26508 = _25747;
                        _26507 = _25681;
                        continue;
                    }
                    float4 _17267 = as_type<float4>(_1777._m0[_17087 + 4]);
                    float4 _17273 = as_type<float4>(_1777._m0[_17087 + 5]);
                    float3 _17296 = float3(dot(_17176, _5410), dot(_17183, _5410), dot(_17190, _5410));
                    float3 _25684;
                    if (_17267.w > 0.5)
                    {
                        float3 _17120 = _17267.xyz;
                        float3 _17326 = -_17120;
                        float3 _17328 = fast::clamp(_17196, _17326, _17120);
                        float3 _17338 = step(float3(9.9999999747524270787835121154785e-07), abs(_17296));
                        float3 _17348 = mix(float3(1000000015047466219876688855040.0), (mix(_17326, _17120, step(float3(0.0), _17296)) - _17328) / mix(float3(9.9999999747524270787835121154785e-07), _17296, _17338), _17338);
                        float3 _17364 = (_17328 + (_17296 * fast::max(fast::min(_17348.x, fast::min(_17348.y, _17348.z)), 0.0))) - _17273.xyz;
                        float3 _25683;
                        if (dot(_17364, _17364) > 9.9999999600419720025001879548654e-13)
                        {
                            _25683 = fast::normalize(_17364);
                        }
                        else
                        {
                            _25683 = _17296;
                        }
                        _25684 = _25683;
                    }
                    else
                    {
                        _25684 = _17296;
                    }
                    int _17381 = int(((device uint*)&_1777._m0[_17087 + 6])[0u]);
                    float2 _17431 = float2((precise::atan2(_25684.x, -_25684.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25684.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17397 = _25414 * 5.0;
                    int _17400 = min(int(_17397), 4);
                    int _17471 = _17381 + _1848[_17400].x;
                    float2 _17478 = (_17431 * float2(_1848[_17400].yz)) - float2(0.5);
                    float2 _17480 = floor(_17478);
                    float2 _17483 = _17478 - _17480;
                    int _17486 = int(_17480.x);
                    int _17489 = int(_17480.y);
                    int _25685;
                    if (_17486 < 0)
                    {
                        _25685 = _17486 + _1848[_17400].y;
                    }
                    else
                    {
                        _25685 = _17486;
                    }
                    int _25686;
                    if (_25685 >= _1848[_17400].y)
                    {
                        _25686 = _25685 - _1848[_17400].y;
                    }
                    else
                    {
                        _25686 = _25685;
                    }
                    int _17509 = _25686 + 1;
                    int _26653 = (_17509 == _1848[_17400].y) ? 0 : _17509;
                    int _17577 = _17471 + (max(_17489, 0) * _1848[_17400].y);
                    int _17579 = _17577 + _25686;
                    int _17581 = _17579 >> 1;
                    uint2 _25692;
                    if ((_17579 & 1) == 0)
                    {
                        _25692 = _1777._m0[_17581].xy;
                    }
                    else
                    {
                        _25692 = _1777._m0[_17581].zw;
                    }
                    int _17617 = _17577 + _26653;
                    int _17619 = _17617 >> 1;
                    uint2 _25694;
                    if ((_17617 & 1) == 0)
                    {
                        _25694 = _1777._m0[_17619].xy;
                    }
                    else
                    {
                        _25694 = _1777._m0[_17619].zw;
                    }
                    int _17653 = _17471 + (min((_17489 + 1), (_1848[_17400].z - 1)) * _1848[_17400].y);
                    int _17655 = _17653 + _25686;
                    int _17657 = _17655 >> 1;
                    uint2 _25697;
                    if ((_17655 & 1) == 0)
                    {
                        _25697 = _1777._m0[_17657].xy;
                    }
                    else
                    {
                        _25697 = _1777._m0[_17657].zw;
                    }
                    int _17693 = _17653 + _26653;
                    int _17695 = _17693 >> 1;
                    uint2 _25698;
                    if ((_17693 & 1) == 0)
                    {
                        _25698 = _1777._m0[_17695].xy;
                    }
                    else
                    {
                        _25698 = _1777._m0[_17695].zw;
                    }
                    float3 _17555 = float3(_17483.x);
                    int _17406 = _17400 + 1;
                    int _17758 = _17381 + _1848[_17406].x;
                    float2 _17765 = (_17431 * float2(_1848[_17406].yz)) - float2(0.5);
                    float2 _17767 = floor(_17765);
                    float2 _17770 = _17765 - _17767;
                    int _17773 = int(_17767.x);
                    int _17776 = int(_17767.y);
                    int _25699;
                    if (_17773 < 0)
                    {
                        _25699 = _17773 + _1848[_17406].y;
                    }
                    else
                    {
                        _25699 = _17773;
                    }
                    int _25700;
                    if (_25699 >= _1848[_17406].y)
                    {
                        _25700 = _25699 - _1848[_17406].y;
                    }
                    else
                    {
                        _25700 = _25699;
                    }
                    int _17796 = _25700 + 1;
                    int _26654 = (_17796 == _1848[_17406].y) ? 0 : _17796;
                    int _17864 = _17758 + (max(_17776, 0) * _1848[_17406].y);
                    int _17866 = _17864 + _25700;
                    int _17868 = _17866 >> 1;
                    uint2 _25706;
                    if ((_17866 & 1) == 0)
                    {
                        _25706 = _1777._m0[_17868].xy;
                    }
                    else
                    {
                        _25706 = _1777._m0[_17868].zw;
                    }
                    int _17904 = _17864 + _26654;
                    int _17906 = _17904 >> 1;
                    uint2 _25708;
                    if ((_17904 & 1) == 0)
                    {
                        _25708 = _1777._m0[_17906].xy;
                    }
                    else
                    {
                        _25708 = _1777._m0[_17906].zw;
                    }
                    int _17940 = _17758 + (min((_17776 + 1), (_1848[_17406].z - 1)) * _1848[_17406].y);
                    int _17942 = _17940 + _25700;
                    int _17944 = _17942 >> 1;
                    uint2 _25711;
                    if ((_17942 & 1) == 0)
                    {
                        _25711 = _1777._m0[_17944].xy;
                    }
                    else
                    {
                        _25711 = _1777._m0[_17944].zw;
                    }
                    int _17980 = _17940 + _26654;
                    int _17982 = _17980 >> 1;
                    uint2 _25712;
                    if ((_17980 & 1) == 0)
                    {
                        _25712 = _1777._m0[_17982].xy;
                    }
                    else
                    {
                        _25712 = _1777._m0[_17982].zw;
                    }
                    float3 _17842 = float3(_17770.x);
                    float3 _17136 = mix(mix(mix(float3(float2(as_type<half2>(_25692.x)), float2(as_type<half2>(_25692.y)).x), float3(float2(as_type<half2>(_25694.x)), float2(as_type<half2>(_25694.y)).x), _17555), mix(float3(float2(as_type<half2>(_25697.x)), float2(as_type<half2>(_25697.y)).x), float3(float2(as_type<half2>(_25698.x)), float2(as_type<half2>(_25698.y)).x), _17555), float3(_17483.y)), mix(mix(float3(float2(as_type<half2>(_25706.x)), float2(as_type<half2>(_25706.y)).x), float3(float2(as_type<half2>(_25708.x)), float2(as_type<half2>(_25708.y)).x), _17842), mix(float3(float2(as_type<half2>(_25711.x)), float2(as_type<half2>(_25711.y)).x), float3(float2(as_type<half2>(_25712.x)), float2(as_type<half2>(_25712.y)).x), _17842), float3(_17770.y)), float3(_17397 - float(_17400))) * _17273.w;
                    float _17140 = _25682 * (1.0 - _25681);
                    _26508 = _25747 + (_17136 * _17140);
                    _26507 = _25681 + _17140;
                }
                float3 _17158 = _25747 + (_25665 * (1.0 - _25681));
                bool _5427;
                if (_4825)
                {
                    _5427 = _351._m33.z > 0.5;
                }
                else
                {
                    _5427 = _4825;
                }
                float3 _25857;
                if (_5427)
                {
                    float3 _25823;
                    do
                    {
                        float _18067 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4777, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25414));
                        if (_18067 <= 0.0)
                        {
                            _25823 = _17158;
                            break;
                        }
                        float4 _18092 = _351._m30 * float4(in.m_4060 + ((_25442 - (_351._m31.xyz * dot(_25442, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18105 = ((float2(_18092.x, -_18092.y) / float2(_18092.w)) * 0.5) + float2(0.5);
                        float _18109 = _351._m32.z * _25414;
                        float3 _25821;
                        float _25822;
                        _25822 = 0.0;
                        _25821 = float3(0.0);
                        for (int _25820 = 0; _25820 < 12; )
                        {
                            float _18116 = float(_25820);
                            float _18124 = _18116 * 2.3999631404876708984375;
                            float2 _18136 = _18105 + (float2(cos(_18124) * _351._m33.y, sin(_18124)) * (sqrt((_18116 + 0.5) * 0.083333335816860198974609375) * _18109));
                            float2 _18141 = fast::min(_18136, float2(1.0) - _18136);
                            float _18147 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18141.x, _18141.y));
                            float4 _18155 = _4373.sample(_3028, fast::clamp(_18136, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18157 = _18155.xyz;
                            _25822 += (_18155.w * _18147);
                            _25821 += ((_18157 / (float3(1.0) - fast::min(_18157, float3(0.99500000476837158203125)))) * _18147);
                            _25820++;
                            continue;
                        }
                        _25823 = mix(_17158, (_25821 * float3(0.083333335816860198974609375)) + (_17158 * (1.0 - (_25822 * 0.083333335816860198974609375))), float3(_18067));
                        break;
                    } while(false);
                    _25857 = _25823;
                }
                else
                {
                    _25857 = _17158;
                }
                _25856 = _25857;
            }
            else
            {
                _25856 = _25587;
            }
            _26115 = _5345 + (((_5334 * (_25628 - _25578)) + (_5329 * (_25856 - _25587))) * _25606);
        }
        else
        {
            _26115 = _5345;
        }
        float3 _26193;
        if (_351._m13.w > 0.5)
        {
            float2 _18221 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18249 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18221.y) * _351._m13.x) + _18221.x);
            uint _18251 = _18249 >> uint(2);
            uint _18253 = _18249 & 3u;
            uint _18257 = _4188._m0[_18251][_18253] & 65535u;
            uint _18259 = _4188._m0[_18251][_18253] >> uint(16);
            float3 _26114;
            _26114 = _26115;
            float3 _5556;
            spvUnsafeArray<float2, 3> _18823;
            spvUnsafeArray<float2, 3> _18824;
            spvUnsafeArray<float2, 3> _19186;
            spvUnsafeArray<float2, 3> _19187;
            for (uint _25958 = _18257; _25958 < (_18257 + _18259); _26114 = _5556, _25958++)
            {
                uint _18265 = _25958 / 3u;
                uint _18278 = (_4209._m0[_18265 >> uint(2)][_18265 & 3u] >> ((_25958 - (_18265 * 3u)) * 10u)) & 1023u;
                float3 _18295 = _4053._m0[_18278].xyz - in.m_4060;
                float _18298 = dot(_18295, _18295);
                float _18302 = _18298 * _4053._m0[_18278].w;
                float _18307 = fast::clamp(1.0 - (_18302 * _18302), 0.0, 1.0);
                float3 _18312 = _18295 * rsqrt(fast::max(_18298, 9.9999999392252902907785028219223e-09));
                float _18330 = fast::clamp((dot(-_18312, _4095._m0[_18278].xyz) * _4087._m0[_18278].w) + _4095._m0[_18278].w, 0.0, 1.0);
                float3 _18343 = _4087._m0[_18278].xyz * ((((_18307 * _18307) * _18330) * _18330) / fast::max(_18298, 9.9999997473787516355514526367188e-05));
                float3 _26112;
                if (_4782)
                {
                    float _25995;
                    do
                    {
                        uint _18381 = uint(_351._m21.z);
                        if (_18278 < _18381)
                        {
                            float _18403 = _351._m26[_18278].z * fast::max((_351._m15[_18278] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _18427 = _351._m15[_18278] * float4((in.m_4060 + (_4777 * (_18403 * _351._m25.x))) + (_18312 * (_18403 * _351._m25.y)), 1.0);
                            float _18429 = _18427.w;
                            if (_18429 <= 0.0)
                            {
                                _25995 = 1.0;
                                break;
                            }
                            float3 _18438 = _18427.xyz / float3(_18429);
                            float _18440 = _18438.x;
                            bool _18441 = _18440 < 0.0;
                            bool _18448;
                            if (!_18441)
                            {
                                _18448 = _18440 > 1.0;
                            }
                            else
                            {
                                _18448 = _18441;
                            }
                            bool _18455;
                            if (!_18448)
                            {
                                _18455 = _18438.y < 0.0;
                            }
                            else
                            {
                                _18455 = _18448;
                            }
                            bool _18462;
                            if (!_18455)
                            {
                                _18462 = _18438.y > 1.0;
                            }
                            else
                            {
                                _18462 = _18455;
                            }
                            bool _18469;
                            if (!_18462)
                            {
                                _18469 = _18438.z > 1.0;
                            }
                            else
                            {
                                _18469 = _18462;
                            }
                            if (_18469)
                            {
                                _25995 = 1.0;
                                break;
                            }
                            float _18475 = _18438.z;
                            float2 _18648 = _351._m26[_18278].xy + (_18438.xy * _351._m23.zw);
                            float2 _18661 = _351._m22.xy * 0.5;
                            float4 _18674 = float4(_351._m26[_18278].xy + _18661, (_351._m26[_18278].xy + _351._m23.zw) - _18661);
                            float _25993;
                            do
                            {
                                int _18691 = int(_351._m25.z);
                                if (_18691 > 0)
                                {
                                    float2 _18725 = _351._m22.xy * _351._m25.w;
                                    float _18727 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18735 = 1.0 / float(_18691);
                                    float _25991;
                                    float _25992;
                                    float2 _25994;
                                    _25994 = float2(cos(_18727), sin(_18727));
                                    _25992 = 0.0;
                                    _25991 = 0.0;
                                    for (int _25990 = 0; _25990 < _18691; )
                                    {
                                        float _18746 = (float(_25990) + 0.5) * _18735;
                                        float2 _18750 = _25994 * sqrt(_18746);
                                        float _18753 = 1.0 - (0.5 * _18746);
                                        _25994 = float2((_25994.x * (-0.7373688220977783203125)) - (_25994.y * 0.675490319728851318359375), (_25994.x * 0.675490319728851318359375) + (_25994.y * (-0.7373688220977783203125)));
                                        _25992 += _18753;
                                        _25991 += (_18753 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18648 + (_18750 * _18725), _18674.xy, _18674.zw), _18475).xy, _18475));
                                        _25990++;
                                        continue;
                                    }
                                    _25993 = _25991 / _25992;
                                    break;
                                }
                                float _25989;
                                do
                                {
                                    int _18839 = int(_351._m22.z);
                                    if (_18839 <= 0)
                                    {
                                        float2 _18849 = fast::clamp(_18648, _18674.xy, _18674.zw);
                                        _25989 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18849, _18475).xy, _18475);
                                        break;
                                    }
                                    float2 _18862 = (_18648 / _351._m22.xy) + float2(0.5);
                                    float2 _18863 = floor(_18862);
                                    float2 _18868 = _18862 - _18863;
                                    float2 _18871 = _18863 - float2(0.5);
                                    bool _18875 = _18839 == 1;
                                    if (_18875)
                                    {
                                        float2 _18878 = _18868 * 2.0;
                                        _18823[0] = float2(3.0) - _18878;
                                        _18823[1] = float2(1.0) + _18878;
                                        _18824[0] = ((float2(2.0) - _18868) / _18823[0]) - float2(1.0);
                                        _18824[1] = (_18868 / _18823[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18905 = _18868 * 3.0;
                                        _18823[0] = float2(4.0) - _18905;
                                        _18823[1] = float2(7.0);
                                        _18823[2] = float2(1.0) + _18905;
                                        _18824[0] = ((float2(3.0) - (_18868 * 2.0)) / _18823[0]) - float2(2.0);
                                        _18824[1] = (float2(3.0) + _18868) / _18823[1];
                                        _18824[2] = (_18868 / _18823[2]) + float2(2.0);
                                    }
                                    int _26656 = _18875 ? 2 : 3;
                                    int _25979;
                                    float _25982;
                                    _25982 = 0.0;
                                    _25979 = 0;
                                    float _25988;
                                    for (; _25979 < _26656; _25982 = _25988, _25979++)
                                    {
                                        _25988 = _25982;
                                        for (int _25985 = 0; _25985 < _26656; )
                                        {
                                            _25988 += ((_18823[_25985].x * _18823[_25979].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18871 + float2(_18824[_25985].x, _18824[_25979].y)), _18674.xy, _18674.zw), _18475).xy, _18475));
                                            _25985++;
                                            continue;
                                        }
                                    }
                                    _25989 = _25982 * (_18875 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25993 = _25989;
                                break;
                            } while(false);
                            _25995 = _25993;
                            break;
                        }
                        uint _18487 = _18278 - _18381;
                        if (_18487 >= uint(_351._m21.w))
                        {
                            _25995 = 1.0;
                            break;
                        }
                        float _18508 = _351._m27[_18487].w * length(in.m_4060 - _351._m27[_18487].xyz);
                        float3 _18526 = ((in.m_4060 + (_4777 * (_18508 * _351._m25.x))) + (_18312 * (_18508 * _351._m25.y))) - _351._m27[_18487].xyz;
                        float3 _18528 = abs(_18526);
                        float _18530 = _18528.x;
                        float _18532 = _18528.y;
                        bool _18533 = _18530 >= _18532;
                        bool _18541;
                        if (_18533)
                        {
                            _18541 = _18530 >= _18528.z;
                        }
                        else
                        {
                            _18541 = _18533;
                        }
                        float _25959;
                        int _25961;
                        if (_18541)
                        {
                            _25961 = (_18526.x > 0.0) ? 0 : 1;
                            _25959 = _18530;
                        }
                        else
                        {
                            float _18553 = _18528.z;
                            bool _18554 = _18532 >= _18553;
                            int _25962;
                            if (_18554)
                            {
                                _25962 = (_18526.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25962 = (_18526.z > 0.0) ? 4 : 5;
                            }
                            _25961 = _25962;
                            _25959 = _18554 ? _18532 : _18553;
                        }
                        if (_25959 <= 0.0)
                        {
                            _25995 = 1.0;
                            break;
                        }
                        float2 _18591 = float2(dot(_18526, _1272[_25961]), dot(_18526, _1281[_25961])) / float2(_25959 * _351._m24.z);
                        float _18598 = _351._m28[_18487].z + (_351._m28[_18487].w / _25959);
                        if (_18598 > 1.0)
                        {
                            _25995 = 1.0;
                            break;
                        }
                        float2 _18616 = _351._m28[_18487].xy + (float2(float(spvSMod(_25961, 3)), float(_25961 / 3)) * _351._m24.xy);
                        float2 _19011 = _18616 + (float2(0.5 + (0.5 * _18591.x), 0.5 - (0.5 * _18591.y)) * _351._m24.xy);
                        float2 _19024 = _351._m22.xy * 0.5;
                        float4 _19037 = float4(_18616 + _19024, (_18616 + _351._m24.xy) - _19024);
                        float _25977;
                        do
                        {
                            int _19054 = int(_351._m25.z);
                            if (_19054 > 0)
                            {
                                float2 _19088 = _351._m22.xy * _351._m25.w;
                                float _19090 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19098 = 1.0 / float(_19054);
                                float _25975;
                                float _25976;
                                float2 _25978;
                                _25978 = float2(cos(_19090), sin(_19090));
                                _25976 = 0.0;
                                _25975 = 0.0;
                                for (int _25974 = 0; _25974 < _19054; )
                                {
                                    float _19109 = (float(_25974) + 0.5) * _19098;
                                    float2 _19113 = _25978 * sqrt(_19109);
                                    float _19116 = 1.0 - (0.5 * _19109);
                                    _25978 = float2((_25978.x * (-0.7373688220977783203125)) - (_25978.y * 0.675490319728851318359375), (_25978.x * 0.675490319728851318359375) + (_25978.y * (-0.7373688220977783203125)));
                                    _25976 += _19116;
                                    _25975 += (_19116 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19011 + (_19113 * _19088), _19037.xy, _19037.zw), _18598).xy, _18598));
                                    _25974++;
                                    continue;
                                }
                                _25977 = _25975 / _25976;
                                break;
                            }
                            float _25973;
                            do
                            {
                                int _19202 = int(_351._m22.z);
                                if (_19202 <= 0)
                                {
                                    _25973 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19011, _19037.xy, _19037.zw), _18598).xy, _18598);
                                    break;
                                }
                                float2 _19225 = (_19011 / _351._m22.xy) + float2(0.5);
                                float2 _19226 = floor(_19225);
                                float2 _19231 = _19225 - _19226;
                                float2 _19234 = _19226 - float2(0.5);
                                bool _19238 = _19202 == 1;
                                if (_19238)
                                {
                                    float2 _19241 = _19231 * 2.0;
                                    _19186[0] = float2(3.0) - _19241;
                                    _19186[1] = float2(1.0) + _19241;
                                    _19187[0] = ((float2(2.0) - _19231) / _19186[0]) - float2(1.0);
                                    _19187[1] = (_19231 / _19186[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19268 = _19231 * 3.0;
                                    _19186[0] = float2(4.0) - _19268;
                                    _19186[1] = float2(7.0);
                                    _19186[2] = float2(1.0) + _19268;
                                    _19187[0] = ((float2(3.0) - (_19231 * 2.0)) / _19186[0]) - float2(2.0);
                                    _19187[1] = (float2(3.0) + _19231) / _19186[1];
                                    _19187[2] = (_19231 / _19186[2]) + float2(2.0);
                                }
                                int _26659 = _19238 ? 2 : 3;
                                int _25963;
                                float _25966;
                                _25966 = 0.0;
                                _25963 = 0;
                                float _25972;
                                for (; _25963 < _26659; _25966 = _25972, _25963++)
                                {
                                    _25972 = _25966;
                                    for (int _25969 = 0; _25969 < _26659; )
                                    {
                                        _25972 += ((_19186[_25969].x * _19186[_25963].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19234 + float2(_19187[_25969].x, _19187[_25963].y)), _19037.xy, _19037.zw), _18598).xy, _18598));
                                        _25969++;
                                        continue;
                                    }
                                }
                                _25973 = _25966 * (_19238 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25977 = _25973;
                            break;
                        } while(false);
                        _25995 = _25977;
                        break;
                    } while(false);
                    _26112 = _18343 * _25995;
                }
                else
                {
                    _26112 = _18343;
                }
                float3 _5508 = fast::normalize(_18312 + _4766);
                float _5513 = fast::clamp(dot(_25442, _18312), 0.0, 1.0);
                float _5518 = fast::clamp(dot(_25442, _5508), 0.0, 1.0);
                float3 _19373 = _5121 + (_13087 * powr(1.0 - fast::clamp(dot(_4766, _5508), 0.0, 1.0), 5.0));
                float _19387 = ((_5518 * _5518) * _13102) + 1.0;
                _5556 = _26114 + (((((float3(1.0) - _19373) * _5115) + ((_19373 * ((_13097 / ((3.1415927410125732421875 * _19387) * _19387)) * (0.5 / fast::max((_5513 * _13128) + (_25492 * sqrt(((_5513 * _5513) * _13124) + _13097)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5513) * _26112);
            }
            _26193 = _26114;
        }
        else
        {
            _26193 = _26115;
        }
        _26189 = _26193;
    }
    float4 _5573 = _5568.sample(_3028, _4440);
    float _5591 = -length(_4765);
    float _26279;
    if (_351._m9.w != 0.0)
    {
        float _5615 = _351._m9.w * (in.m_4060 - _351._m6.xyz).y;
        float _26276;
        if (abs(_5615) < 9.9999997473787516355514526367188e-05)
        {
            _26276 = 1.0 - (0.5 * _5615);
        }
        else
        {
            _26276 = (1.0 - exp(fast::min(-_5615, 60.0))) / _5615;
        }
        _26279 = 1.0 - exp((_5591 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26276);
    }
    else
    {
        _26279 = 1.0 - exp(_5591 * _351._m7.w);
    }
    float3 _26330;
    if (_351._m34.z > 0.5)
    {
        float3 _26290;
        if (_351._m29.x > 0.5)
        {
            float _19486 = (_351._m29.z * _25442.x) - (_351._m29.w * _25442.z);
            float _19499 = (_351._m29.w * _25442.x) + (_351._m29.z * _25442.z);
            float _19517 = 1.09254801273345947265625 * _19486;
            spvUnsafeArray<float, 9> _22502 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25442.y, 0.48860299587249755859375 * _19499, 0.48860299587249755859375 * _19486, _19517 * _25442.y, (1.09254801273345947265625 * _25442.y) * _19499, 0.3153919875621795654296875 * (((3.0 * _19499) * _19499) - 1.0), _19517 * _19499, 0.546274006366729736328125 * ((_19486 * _19486) - (_25442.y * _25442.y)) });
            spvUnsafeArray<float, 9> _19431 = _22502;
            float3 _26289;
            _26289 = float3(0.0);
            for (int _26288 = 0; _26288 < 9; )
            {
                _26289 += (_3026.read(uint2((int2(496, 256) + int2(_26288, 0))), 0).xyz * _19431[_26288]);
                _26288++;
                continue;
            }
            _26290 = fast::max(_26289, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26290 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25442.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26295;
        if (_351._m34.y > 0.5)
        {
            int _19694 = int(_351._m34.y);
            int _19697 = int(_351._m34.x);
            float3 _26294;
            _26294 = _26290;
            float3 _26537;
            for (int _26293 = 0; _26293 < _19694; _26294 = _26537, _26293++)
            {
                int _19709 = 8 * (_19697 + _26293);
                float4 _19918 = as_type<float4>(_1777._m0[_19709 + 3]);
                float4 _19962 = as_type<float4>(_1777._m0[_19709]);
                float4 _19968 = as_type<float4>(_1777._m0[_19709 + 1]);
                float4 _19974 = as_type<float4>(_1777._m0[_19709 + 2]);
                float3 _19936 = _19962.xyz;
                float _19940 = _19962.w;
                float3 _19943 = _19968.xyz;
                float _19947 = _19968.w;
                float3 _19950 = _19974.xyz;
                float _19954 = _19974.w;
                float3 _19956 = float3(dot(_19936, in.m_4060) + _19940, dot(_19943, in.m_4060) + _19947, dot(_19950, in.m_4060) + _19954);
                float3 _19718 = _19918.xyz;
                float _19720 = _19918.w;
                float _26333;
                do
                {
                    float3 _19986 = _19718 - abs(_19956);
                    float _19994 = fast::min(_19986.x, fast::min(_19986.y, _19986.z));
                    if (_19994 <= 0.0)
                    {
                        _26333 = 0.0;
                        break;
                    }
                    if (_19720 <= 0.0)
                    {
                        _26333 = 1.0;
                        break;
                    }
                    float _20006 = fast::min(_19994 / _19720, 1.0);
                    _26333 = (_20006 * _20006) * (3.0 - (2.0 * _20006));
                    break;
                } while(false);
                if (_26333 <= 0.0)
                {
                    _26537 = _26294;
                    continue;
                }
                float3 _19729 = as_type<float4>(_1777._m0[_19709 + 4]).xyz;
                float4 _20027 = as_type<float4>(_1777._m0[_19709 + 5]);
                int _20033 = int(((device uint*)&_1777._m0[_19709 + 6])[0u]);
                float _20043 = dot(_19936, _25442);
                float _20049 = dot(_19943, _25442);
                float _20055 = dot(_19950, _25442);
                float3 _20056 = float3(_20043, _20049, _20055);
                float3 _19749 = (in.m_4060 + (_25442 * _20027.x)) + (_4766 * _20027.y);
                float3 _19768 = fast::clamp((((float3(dot(_19936, _19749) + _19940, dot(_19943, _19749) + _19947, dot(_19950, _19749) + _19954) + _19718) / fast::max(_19718 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19729) - float3(0.5), float3(0.0), _19729 - float3(1.0));
                int3 _19770 = int3(_19729);
                int3 _19777 = min(int3(_19768), max((_19770 - int3(2)), int3(0)));
                float3 _19781 = _19768 - float3(_19777);
                float _20136 = 0.48860299587249755859375 * _20049;
                float _20139 = 0.48860299587249755859375 * _20055;
                float _20142 = 0.48860299587249755859375 * _20043;
                float _20147 = 1.09254801273345947265625 * _20043;
                float _20150 = _20147 * _20049;
                float _20156 = (1.09254801273345947265625 * _20049) * _20055;
                float _20164 = 0.3153919875621795654296875 * (((3.0 * _20055) * _20055) - 1.0);
                float _20170 = _20147 * _20055;
                float _20184 = 0.546274006366729736328125 * ((_20043 * _20043) - (_20049 * _20049));
                int3 _20203 = _19770 - int3(1);
                int3 _20204 = min(_19777, _20203);
                int _20209 = _19770.x;
                int _20213 = _19770.y;
                int _20221 = _20033 + ((_20204.x + (_20209 * (_20204.y + (_20213 * _20204.z)))) * 4);
                float3 _20224 = float3(1.0) - _19781;
                float3 _20242 = (((((float3(_20204) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _20252 = dot(_20242 * rsqrt(fast::max(dot(_20242, _20242), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                float _20255 = _20224.x;
                float _20257 = _20224.y;
                float _20258 = _20255 * _20257;
                float _20260 = _20224.z;
                int _20284 = _20221 + 3;
                float _20270 = ((_20258 * _20260) * ((0.25 * (_20252 * _20252)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20284])[1u])).y > 0.5);
                int _20314 = _20221 + 1;
                int _20318 = _20221 + 2;
                float2 _20330 = float2(as_type<half2>(_1777._m0[_20221].y));
                float2 _20339 = float2(as_type<half2>(_1777._m0[_20314].x));
                float2 _20348 = float2(as_type<half2>(_1777._m0[_20314].w));
                float2 _20357 = float2(as_type<half2>(_1777._m0[_20318].z));
                float3 _20445 = (((((((float3(float2(as_type<half2>(_1777._m0[_20221].x)), _20330.x) * 0.2820949852466583251953125) + (float3(_20330.y, float2(as_type<half2>(_1777._m0[_20221].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_20221].w)), _20339.x) * _20139)) + (float3(_20339.y, float2(as_type<half2>(_1777._m0[_20314].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_20314].z)), _20348.x) * _20150)) + (float3(_20348.y, float2(as_type<half2>(_1777._m0[_20318].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_20318].y)), _20357.x) * _20164)) + (float3(_20357.y, float2(as_type<half2>(_1777._m0[_20318].w))) * _20170);
                int3 _20473 = min((_19777 + int3(1, 0, 0)), _20203);
                int _20490 = _20033 + ((_20473.x + (_20209 * (_20473.y + (_20213 * _20473.z)))) * 4);
                float3 _20511 = (((((float3(_20473) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _20521 = dot(_20511 * rsqrt(fast::max(dot(_20511, _20511), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                float _20527 = _19781.x * _20257;
                int _20553 = _20490 + 3;
                float _20539 = ((_20527 * _20260) * ((0.25 * (_20521 * _20521)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20553])[1u])).y > 0.5);
                int _20583 = _20490 + 1;
                int _20587 = _20490 + 2;
                float2 _20599 = float2(as_type<half2>(_1777._m0[_20490].y));
                float2 _20608 = float2(as_type<half2>(_1777._m0[_20583].x));
                float2 _20617 = float2(as_type<half2>(_1777._m0[_20583].w));
                float2 _20626 = float2(as_type<half2>(_1777._m0[_20587].z));
                float3 _20714 = (((((((float3(float2(as_type<half2>(_1777._m0[_20490].x)), _20599.x) * 0.2820949852466583251953125) + (float3(_20599.y, float2(as_type<half2>(_1777._m0[_20490].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_20490].w)), _20608.x) * _20139)) + (float3(_20608.y, float2(as_type<half2>(_1777._m0[_20583].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_20583].z)), _20617.x) * _20150)) + (float3(_20617.y, float2(as_type<half2>(_1777._m0[_20587].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_20587].y)), _20626.x) * _20164)) + (float3(_20626.y, float2(as_type<half2>(_1777._m0[_20587].w))) * _20170);
                int3 _20742 = min((_19777 + int3(0, 1, 0)), _20203);
                int _20759 = _20033 + ((_20742.x + (_20209 * (_20742.y + (_20213 * _20742.z)))) * 4);
                float3 _20780 = (((((float3(_20742) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _20790 = dot(_20780 * rsqrt(fast::max(dot(_20780, _20780), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                float _20796 = _20255 * _19781.y;
                int _20822 = _20759 + 3;
                float _20808 = ((_20796 * _20260) * ((0.25 * (_20790 * _20790)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20822])[1u])).y > 0.5);
                int _20852 = _20759 + 1;
                int _20856 = _20759 + 2;
                float2 _20868 = float2(as_type<half2>(_1777._m0[_20759].y));
                float2 _20877 = float2(as_type<half2>(_1777._m0[_20852].x));
                float2 _20886 = float2(as_type<half2>(_1777._m0[_20852].w));
                float2 _20895 = float2(as_type<half2>(_1777._m0[_20856].z));
                float3 _20983 = (((((((float3(float2(as_type<half2>(_1777._m0[_20759].x)), _20868.x) * 0.2820949852466583251953125) + (float3(_20868.y, float2(as_type<half2>(_1777._m0[_20759].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_20759].w)), _20877.x) * _20139)) + (float3(_20877.y, float2(as_type<half2>(_1777._m0[_20852].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_20852].z)), _20886.x) * _20150)) + (float3(_20886.y, float2(as_type<half2>(_1777._m0[_20856].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_20856].y)), _20895.x) * _20164)) + (float3(_20895.y, float2(as_type<half2>(_1777._m0[_20856].w))) * _20170);
                int3 _21011 = min((_19777 + int3(1, 1, 0)), _20203);
                int _21028 = _20033 + ((_21011.x + (_20209 * (_21011.y + (_20213 * _21011.z)))) * 4);
                float3 _21049 = (((((float3(_21011) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _21059 = dot(_21049 * rsqrt(fast::max(dot(_21049, _21049), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                float _21065 = _19781.x * _19781.y;
                int _21091 = _21028 + 3;
                float _21077 = ((_21065 * _20260) * ((0.25 * (_21059 * _21059)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21091])[1u])).y > 0.5);
                int _21121 = _21028 + 1;
                int _21125 = _21028 + 2;
                float2 _21137 = float2(as_type<half2>(_1777._m0[_21028].y));
                float2 _21146 = float2(as_type<half2>(_1777._m0[_21121].x));
                float2 _21155 = float2(as_type<half2>(_1777._m0[_21121].w));
                float2 _21164 = float2(as_type<half2>(_1777._m0[_21125].z));
                float3 _21252 = (((((((float3(float2(as_type<half2>(_1777._m0[_21028].x)), _21137.x) * 0.2820949852466583251953125) + (float3(_21137.y, float2(as_type<half2>(_1777._m0[_21028].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_21028].w)), _21146.x) * _20139)) + (float3(_21146.y, float2(as_type<half2>(_1777._m0[_21121].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_21121].z)), _21155.x) * _20150)) + (float3(_21155.y, float2(as_type<half2>(_1777._m0[_21125].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_21125].y)), _21164.x) * _20164)) + (float3(_21164.y, float2(as_type<half2>(_1777._m0[_21125].w))) * _20170);
                int3 _21280 = min((_19777 + int3(0, 0, 1)), _20203);
                int _21297 = _20033 + ((_21280.x + (_20209 * (_21280.y + (_20213 * _21280.z)))) * 4);
                float3 _21318 = (((((float3(_21280) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _21328 = dot(_21318 * rsqrt(fast::max(dot(_21318, _21318), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                int _21360 = _21297 + 3;
                float _21346 = ((_20258 * _19781.z) * ((0.25 * (_21328 * _21328)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21360])[1u])).y > 0.5);
                int _21390 = _21297 + 1;
                int _21394 = _21297 + 2;
                float2 _21406 = float2(as_type<half2>(_1777._m0[_21297].y));
                float2 _21415 = float2(as_type<half2>(_1777._m0[_21390].x));
                float2 _21424 = float2(as_type<half2>(_1777._m0[_21390].w));
                float2 _21433 = float2(as_type<half2>(_1777._m0[_21394].z));
                float3 _21521 = (((((((float3(float2(as_type<half2>(_1777._m0[_21297].x)), _21406.x) * 0.2820949852466583251953125) + (float3(_21406.y, float2(as_type<half2>(_1777._m0[_21297].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_21297].w)), _21415.x) * _20139)) + (float3(_21415.y, float2(as_type<half2>(_1777._m0[_21390].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_21390].z)), _21424.x) * _20150)) + (float3(_21424.y, float2(as_type<half2>(_1777._m0[_21394].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_21394].y)), _21433.x) * _20164)) + (float3(_21433.y, float2(as_type<half2>(_1777._m0[_21394].w))) * _20170);
                float4 _19848 = (((float4((_20445 + (float3(float2(as_type<half2>(_1777._m0[_20284].x)), float2(as_type<half2>(_1777._m0[_20284].y)).x) * _20184)) * _20270, _20270) + float4((_20714 + (float3(float2(as_type<half2>(_1777._m0[_20553].x)), float2(as_type<half2>(_1777._m0[_20553].y)).x) * _20184)) * _20539, _20539)) + float4((_20983 + (float3(float2(as_type<half2>(_1777._m0[_20822].x)), float2(as_type<half2>(_1777._m0[_20822].y)).x) * _20184)) * _20808, _20808)) + float4((_21252 + (float3(float2(as_type<half2>(_1777._m0[_21091].x)), float2(as_type<half2>(_1777._m0[_21091].y)).x) * _20184)) * _21077, _21077)) + float4((_21521 + (float3(float2(as_type<half2>(_1777._m0[_21360].x)), float2(as_type<half2>(_1777._m0[_21360].y)).x) * _20184)) * _21346, _21346);
                int3 _21549 = min((_19777 + int3(1, 0, 1)), _20203);
                int _21566 = _20033 + ((_21549.x + (_20209 * (_21549.y + (_20213 * _21549.z)))) * 4);
                float3 _21587 = (((((float3(_21549) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _21597 = dot(_21587 * rsqrt(fast::max(dot(_21587, _21587), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                int _21629 = _21566 + 3;
                float _21615 = ((_20527 * _19781.z) * ((0.25 * (_21597 * _21597)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21629])[1u])).y > 0.5);
                int _21659 = _21566 + 1;
                int _21663 = _21566 + 2;
                float2 _21675 = float2(as_type<half2>(_1777._m0[_21566].y));
                float2 _21684 = float2(as_type<half2>(_1777._m0[_21659].x));
                float2 _21693 = float2(as_type<half2>(_1777._m0[_21659].w));
                float2 _21702 = float2(as_type<half2>(_1777._m0[_21663].z));
                float3 _21790 = (((((((float3(float2(as_type<half2>(_1777._m0[_21566].x)), _21675.x) * 0.2820949852466583251953125) + (float3(_21675.y, float2(as_type<half2>(_1777._m0[_21566].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_21566].w)), _21684.x) * _20139)) + (float3(_21684.y, float2(as_type<half2>(_1777._m0[_21659].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_21659].z)), _21693.x) * _20150)) + (float3(_21693.y, float2(as_type<half2>(_1777._m0[_21663].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_21663].y)), _21702.x) * _20164)) + (float3(_21702.y, float2(as_type<half2>(_1777._m0[_21663].w))) * _20170);
                int3 _21818 = min((_19777 + int3(0, 1, 1)), _20203);
                int _21835 = _20033 + ((_21818.x + (_20209 * (_21818.y + (_20213 * _21818.z)))) * 4);
                float3 _21856 = (((((float3(_21818) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _21866 = dot(_21856 * rsqrt(fast::max(dot(_21856, _21856), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                int _21898 = _21835 + 3;
                float _21884 = ((_20796 * _19781.z) * ((0.25 * (_21866 * _21866)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21898])[1u])).y > 0.5);
                int _21928 = _21835 + 1;
                int _21932 = _21835 + 2;
                float2 _21944 = float2(as_type<half2>(_1777._m0[_21835].y));
                float2 _21953 = float2(as_type<half2>(_1777._m0[_21928].x));
                float2 _21962 = float2(as_type<half2>(_1777._m0[_21928].w));
                float2 _21971 = float2(as_type<half2>(_1777._m0[_21932].z));
                float3 _22059 = (((((((float3(float2(as_type<half2>(_1777._m0[_21835].x)), _21944.x) * 0.2820949852466583251953125) + (float3(_21944.y, float2(as_type<half2>(_1777._m0[_21835].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_21835].w)), _21953.x) * _20139)) + (float3(_21953.y, float2(as_type<half2>(_1777._m0[_21928].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_21928].z)), _21962.x) * _20150)) + (float3(_21962.y, float2(as_type<half2>(_1777._m0[_21932].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_21932].y)), _21971.x) * _20164)) + (float3(_21971.y, float2(as_type<half2>(_1777._m0[_21932].w))) * _20170);
                int3 _22087 = min((_19777 + int3(1)), _20203);
                int _22104 = _20033 + ((_22087.x + (_20209 * (_22087.y + (_20213 * _22087.z)))) * 4);
                float3 _22125 = (((((float3(_22087) + float3(0.5)) / _19729) * _19718) * 2.0) - _19718) - _19956;
                float _22135 = dot(_22125 * rsqrt(fast::max(dot(_22125, _22125), 1.0000000133514319600180897396058e-10)), _20056) + 1.0;
                int _22167 = _22104 + 3;
                float _22153 = ((_21065 * _19781.z) * ((0.25 * (_22135 * _22135)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_22167])[1u])).y > 0.5);
                int _22197 = _22104 + 1;
                int _22201 = _22104 + 2;
                float2 _22213 = float2(as_type<half2>(_1777._m0[_22104].y));
                float2 _22222 = float2(as_type<half2>(_1777._m0[_22197].x));
                float2 _22231 = float2(as_type<half2>(_1777._m0[_22197].w));
                float2 _22240 = float2(as_type<half2>(_1777._m0[_22201].z));
                float3 _22328 = (((((((float3(float2(as_type<half2>(_1777._m0[_22104].x)), _22213.x) * 0.2820949852466583251953125) + (float3(_22213.y, float2(as_type<half2>(_1777._m0[_22104].z))) * _20136)) + (float3(float2(as_type<half2>(_1777._m0[_22104].w)), _22222.x) * _20139)) + (float3(_22222.y, float2(as_type<half2>(_1777._m0[_22197].y))) * _20142)) + (float3(float2(as_type<half2>(_1777._m0[_22197].z)), _22231.x) * _20150)) + (float3(_22231.y, float2(as_type<half2>(_1777._m0[_22201].x))) * _20156)) + (float3(float2(as_type<half2>(_1777._m0[_22201].y)), _22240.x) * _20164)) + (float3(_22240.y, float2(as_type<half2>(_1777._m0[_22201].w))) * _20170);
                float4 _19887 = ((_19848 + float4((_21790 + (float3(float2(as_type<half2>(_1777._m0[_21629].x)), float2(as_type<half2>(_1777._m0[_21629].y)).x) * _20184)) * _21615, _21615)) + float4((_22059 + (float3(float2(as_type<half2>(_1777._m0[_21898].x)), float2(as_type<half2>(_1777._m0[_21898].y)).x) * _20184)) * _21884, _21884)) + float4((_22328 + (float3(float2(as_type<half2>(_1777._m0[_22167].x)), float2(as_type<half2>(_1777._m0[_22167].y)).x) * _20184)) * _22153, _22153);
                float _19891 = _19887.w;
                float3 _26538;
                if (_19891 > 9.9999997473787516355514526367188e-06)
                {
                    _26538 = mix(_26294, (fast::max(_19887.xyz, float3(0.0)) / float3(_19891)) * _20027.z, float3(_26333));
                }
                else
                {
                    _26538 = _26294;
                }
                _26537 = _26538;
            }
            _26295 = _26294;
        }
        else
        {
            _26295 = _26290;
        }
        _26330 = _26295 * _25606;
    }
    else
    {
        _26330 = mix(mix(_26189, _25423, float3(_3371._m1.y)) + ((_3371._m5.xyz * _5573.xyz) * (float3(1.0) + in.m_4779.yzw)), _351._m7.xyz, float3(_26279));
    }
    float3 _26331;
    if (_351._m33.w > 0.5)
    {
        _26331 = _26330 / (float3(1.0) + _26330);
    }
    else
    {
        _26331 = _26330;
    }
    out.m_5715 = float4(_26331, (in.m_4459.w * _3371._m0.w) * _24365.w);
    float2 _26332;
    do
    {
        if (in.m_5725.w <= 0.0)
        {
            _26332 = float2(0.0);
            break;
        }
        _26332 = ((in.m_5725.xy / float2(in.m_5725.w)) - (in.m_5724.xy / float2(in.m_5724.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5723 = _26332;
    return out;
}

