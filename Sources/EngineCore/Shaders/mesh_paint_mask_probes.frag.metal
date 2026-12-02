// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 831cf285db7aced2
// glsl-fnv1a64: f3a42055fb35704b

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

constant float3 _24429 = {};
constant float2 _24467 = {};
constant float4 _24482 = {};

constant spvUnsafeArray<float3, 4> _955 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1272 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1281 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1848 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3083 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5747 [[color(0)]];
    float2 m_5755 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4060 [[user(locn0)]];
    float3 m_3440 [[user(locn1)]];
    float2 m_4426 [[user(locn2)]];
    float4 m_4459 [[user(locn3)]];
    float3 m_3473 [[user(locn4)]];
    float4 m_4801 [[user(locn5)]];
    float4 m_5756 [[user(locn6)]];
    float4 m_5757 [[user(locn7)]];
    float4 m_3445 [[user(locn8)]];
    float4 m_4492 [[user(locn9)]];
    float4 m_5105 [[user(locn10)]];
    float3 m_3580 [[user(locn11)]];
    float3 m_3582 [[user(locn12)]];
    float3 m_3584 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3369& _3371 [[buffer(2)]], constant _4051& _4053 [[buffer(3)]], constant _4085& _4087 [[buffer(4)]], constant _4093& _4095 [[buffer(5)]], constant _4186& _4188 [[buffer(6)]], constant _4207& _4209 [[buffer(7)]], constant _349& _351 [[buffer(15)]], const device _1775& _1777 [[buffer(21)]], const device _1468& _1470 [[buffer(22)]], texture2d<float> _371 [[texture(0)]], texture2d<float> _4450 [[texture(1)]], texture2d<float> _4880 [[texture(2)]], texture2d<float> _3836 [[texture(3)]], texture2d<float> _4373 [[texture(4)]], texture2d<float> _5597 [[texture(5)]], texture2d<float> _3026 [[texture(6)]], texture2d<float> _3127 [[texture(7)]], sampler _371Smplr [[sampler(0)]], sampler _3028 [[sampler(1)]], sampler _3129 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4440 = float2(dot(_3371._m2.xy, in.m_4426) + _3371._m2.z, dot(_3371._m3.xy, in.m_4426) + _3371._m3.z);
    bool _4444 = _3371._m7.x > 0.0;
    float4 _24398;
    float3 _24416;
    float3 _24436;
    float2 _24455;
    float4 _24474;
    float2 _24499;
    float4 _24519;
    float2 _24546;
    float4 _24568;
    if (_4444)
    {
        float3 _5872 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * fast::normalize(in.m_3440));
        float3 _5878 = fast::max(abs(_5872) - float3(0.5), float3(0.0));
        float3 _5881 = _5878 * _5878;
        float3 _5893 = _5881 / float3(fast::max((_5881.x + _5881.y) + _5881.z, 9.9999999392252902907785028219223e-09));
        float3 _5896 = in.m_3473 * _3371._m7.x;
        float3 _5898 = dfdx(in.m_3473);
        float3 _5900 = _5898 * _3371._m7.x;
        float3 _5902 = dfdy(in.m_3473);
        float3 _5904 = _5902 * _3371._m7.x;
        bool _5963 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float2 _24386;
        if (_5963)
        {
            _24386 = _5896.yz;
        }
        else
        {
            _24386 = float2(_5896.z, -_5896.y);
        }
        float2 _5912 = _24386 + _3371._m7.zw;
        bool _5980 = _3371._m7.y > 1.5;
        float2 _24387;
        if (_5980)
        {
            _24387 = _5896.zx;
        }
        else
        {
            _24387 = _5896.xz;
        }
        float2 _5917 = _24387 + _3371._m7.zw;
        float2 _24388;
        if (_5963)
        {
            _24388 = _5896.yx;
        }
        else
        {
            _24388 = float2(_5896.x, -_5896.y);
        }
        float2 _5922 = _24388 + _3371._m7.zw;
        float2 _24389;
        if (_5963)
        {
            _24389 = _5900.yz;
        }
        else
        {
            _24389 = float2(_5900.z, -_5900.y);
        }
        float2 _24390;
        if (_5963)
        {
            _24390 = _5904.yz;
        }
        else
        {
            _24390 = float2(_5904.z, -_5904.y);
        }
        float4 _5933 = float4(_24389, _24390);
        float2 _24391;
        if (_5980)
        {
            _24391 = _5900.zx;
        }
        else
        {
            _24391 = _5900.xz;
        }
        float2 _24392;
        if (_5980)
        {
            _24392 = _5904.zx;
        }
        else
        {
            _24392 = _5904.xz;
        }
        float4 _5944 = float4(_24391, _24392);
        float2 _24393;
        if (_5963)
        {
            _24393 = _5900.yx;
        }
        else
        {
            _24393 = float2(_5900.x, -_5900.y);
        }
        float2 _24394;
        if (_5963)
        {
            _24394 = _5904.yx;
        }
        else
        {
            _24394 = float2(_5904.x, -_5904.y);
        }
        float4 _5955 = float4(_24393, _24394);
        float _6119 = _5893.x;
        float4 _24395;
        if (_6119 > 0.0)
        {
            _24395 = _4450.sample(_3028, _5912, gradient2d(_5933.xy, _5933.zw)) * _6119;
        }
        else
        {
            _24395 = float4(0.0);
        }
        float _6138 = _5893.y;
        float4 _24396;
        if (_6138 > 0.0)
        {
            _24396 = _24395 + (_4450.sample(_3028, _5917, gradient2d(_5944.xy, _5944.zw)) * _6138);
        }
        else
        {
            _24396 = _24395;
        }
        float _6157 = _5893.z;
        float4 _24397;
        if (_6157 > 0.0)
        {
            _24397 = _24396 + (_4450.sample(_3028, _5922, gradient2d(_5955.xy, _5955.zw)) * _6157);
        }
        else
        {
            _24397 = _24396;
        }
        _24568 = _5955;
        _24546 = _5922;
        _24519 = _5944;
        _24499 = _5917;
        _24474 = _5933;
        _24455 = _5912;
        _24436 = _5893;
        _24416 = _5872;
        _24398 = _24397;
    }
    else
    {
        _24568 = _24482;
        _24546 = _24467;
        _24519 = _24482;
        _24499 = _24467;
        _24474 = _24482;
        _24455 = _24467;
        _24436 = _24429;
        _24416 = _24429;
        _24398 = _4450.sample(_3028, _4440);
    }
    if ((_3371._m0.w * _24398.w) < _3371._m6.x)
    {
        discard_fragment();
    }
    float3 _4496 = ((in.m_4459.xyz * _3371._m0.xyz) * _24398.xyz) * in.m_4492.xyz;
    float3 _24401;
    if (_3371._m1.x > 0.5)
    {
        float2 _4511 = floor(in.m_4060.xz * float2(0.5));
        _24401 = _4496 * ((mod(abs(_4511.x + _4511.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _24401 = _4496;
    }
    float3 _24737;
    float _25317;
    float2 _25390;
    if (_3371._m3.w > 0.5)
    {
        float3 _6234;
        float2 _6241;
        float _24399;
        do
        {
            float3 _6205 = float4(_3371._m2.w, _3371._m3.w, 0.0, 0.0).xyy;
            float3 _6208 = floor(_6205 * float3(1.52587890625e-05));
            float3 _6213 = _6205 - (_6208 * 65536.0);
            float3 _6216 = floor(_6213 * float3(0.00390625));
            float3 _6224 = _6213 - (_6216 * 256.0);
            _6234 = (float3(_6224.x, _6216.x, _6208.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6241 = float2(_6224.y, _6216.y) * float2(0.0039215688593685626983642578125);
            float _6244 = _6208.y - 128.0;
            float _6250 = floor(_6244 * 0.03125) * 0.3333333432674407958984375;
            float3 _6256 = fast::normalize(in.m_3440);
            float _6260 = dot(_6256, in.m_3445.xyz);
            float _6272 = (_6260 / fast::max(length(in.m_3445.xyz - (_6256 * _6260)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6272) < (-2.0))
            {
                _24399 = 0.0;
                break;
            }
            float3 _6280 = in.m_3473 * (4.0 * exp2(mod(_6244, 32.0) * 0.3333333432674407958984375));
            float3 _6324 = floor(_6280);
            float3 _6327 = _6280 - _6324;
            float3 _6335 = (_6327 * _6327) * (float3(3.0) - (_6327 * 2.0));
            uint3 _6402 = uint3(int3(_6324));
            uint _6415 = (((_6402.x * 1597334677u) ^ (_6402.y * 3812015801u)) ^ (_6402.z * 2798796415u)) * 1597334677u;
            uint3 _6430 = uint3(int3(_6324 + float3(1.0, 0.0, 0.0)));
            uint _6443 = (((_6430.x * 1597334677u) ^ (_6430.y * 3812015801u)) ^ (_6430.z * 2798796415u)) * 1597334677u;
            float _6344 = _6335.x;
            uint3 _6458 = uint3(int3(_6324 + float3(0.0, 1.0, 0.0)));
            uint _6471 = (((_6458.x * 1597334677u) ^ (_6458.y * 3812015801u)) ^ (_6458.z * 2798796415u)) * 1597334677u;
            uint3 _6486 = uint3(int3(_6324 + float3(1.0, 1.0, 0.0)));
            uint _6499 = (((_6486.x * 1597334677u) ^ (_6486.y * 3812015801u)) ^ (_6486.z * 2798796415u)) * 1597334677u;
            float _6360 = _6335.y;
            uint3 _6514 = uint3(int3(_6324 + float3(0.0, 0.0, 1.0)));
            uint _6527 = (((_6514.x * 1597334677u) ^ (_6514.y * 3812015801u)) ^ (_6514.z * 2798796415u)) * 1597334677u;
            uint3 _6542 = uint3(int3(_6324 + float3(1.0, 0.0, 1.0)));
            uint _6555 = (((_6542.x * 1597334677u) ^ (_6542.y * 3812015801u)) ^ (_6542.z * 2798796415u)) * 1597334677u;
            uint3 _6570 = uint3(int3(_6324 + float3(0.0, 1.0, 1.0)));
            uint _6583 = (((_6570.x * 1597334677u) ^ (_6570.y * 3812015801u)) ^ (_6570.z * 2798796415u)) * 1597334677u;
            uint3 _6598 = uint3(int3(_6324 + float3(1.0)));
            uint _6611 = (((_6598.x * 1597334677u) ^ (_6598.y * 3812015801u)) ^ (_6598.z * 2798796415u)) * 1597334677u;
            float3 _6286 = (_6280 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6637 = floor(_6286);
            float3 _6640 = _6286 - _6637;
            float3 _6648 = (_6640 * _6640) * (float3(3.0) - (_6640 * 2.0));
            uint3 _6715 = uint3(int3(_6637));
            uint _6728 = (((_6715.x * 1597334677u) ^ (_6715.y * 3812015801u)) ^ (_6715.z * 2798796415u)) * 1597334677u;
            uint3 _6743 = uint3(int3(_6637 + float3(1.0, 0.0, 0.0)));
            uint _6756 = (((_6743.x * 1597334677u) ^ (_6743.y * 3812015801u)) ^ (_6743.z * 2798796415u)) * 1597334677u;
            float _6657 = _6648.x;
            uint3 _6771 = uint3(int3(_6637 + float3(0.0, 1.0, 0.0)));
            uint _6784 = (((_6771.x * 1597334677u) ^ (_6771.y * 3812015801u)) ^ (_6771.z * 2798796415u)) * 1597334677u;
            uint3 _6799 = uint3(int3(_6637 + float3(1.0, 1.0, 0.0)));
            uint _6812 = (((_6799.x * 1597334677u) ^ (_6799.y * 3812015801u)) ^ (_6799.z * 2798796415u)) * 1597334677u;
            float _6673 = _6648.y;
            uint3 _6827 = uint3(int3(_6637 + float3(0.0, 0.0, 1.0)));
            uint _6840 = (((_6827.x * 1597334677u) ^ (_6827.y * 3812015801u)) ^ (_6827.z * 2798796415u)) * 1597334677u;
            uint3 _6855 = uint3(int3(_6637 + float3(1.0, 0.0, 1.0)));
            uint _6868 = (((_6855.x * 1597334677u) ^ (_6855.y * 3812015801u)) ^ (_6855.z * 2798796415u)) * 1597334677u;
            uint3 _6883 = uint3(int3(_6637 + float3(0.0, 1.0, 1.0)));
            uint _6896 = (((_6883.x * 1597334677u) ^ (_6883.y * 3812015801u)) ^ (_6883.z * 2798796415u)) * 1597334677u;
            uint3 _6911 = uint3(int3(_6637 + float3(1.0)));
            uint _6924 = (((_6911.x * 1597334677u) ^ (_6911.y * 3812015801u)) ^ (_6911.z * 2798796415u)) * 1597334677u;
            float _6291 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6250);
            float _6295 = ((mix(mix(mix(float((_6415 ^ (_6415 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6443 ^ (_6443 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6344), mix(float((_6471 ^ (_6471 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6499 ^ (_6499 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6344), _6360), mix(mix(float((_6527 ^ (_6527 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6555 ^ (_6555 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6344), mix(float((_6583 ^ (_6583 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6611 ^ (_6611 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6344), _6360), _6335.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6728 ^ (_6728 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6756 ^ (_6756 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6657), mix(float((_6784 ^ (_6784 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6812 ^ (_6812 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6657), _6673), mix(mix(float((_6840 ^ (_6840 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6868 ^ (_6868 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6657), mix(float((_6896 ^ (_6896 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6924 ^ (_6924 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6657), _6673), _6648.z) * 0.3499999940395355224609375)) - 0.5;
            _24399 = smoothstep(-_6291, _6291, (_6272 + (-24.450000762939453125)) + (_6295 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6250)));
            break;
        } while(false);
        _25390 = _6241;
        _25317 = _24399;
        _24737 = mix(_24401, (in.m_4459.xyz * _6234) * mix(float3(1.0), _24398.xyz * 2.0, float3(0.5)), float3(_24399));
    }
    else
    {
        _25390 = float2(0.0);
        _25317 = 0.0;
        _24737 = _24401;
    }
    float3 _4553 = fast::normalize(in.m_3440);
    bool _4557 = _3371._m6.w < (-0.5);
    float3 _24405;
    float3 _24413;
    float4 _25201;
    if (_4557)
    {
        float4 _4567 = _4373.sample(_3028, in.m_4426);
        float3 _4577 = in.m_3445.xyz - (_4553 * dot(_4553, in.m_3445.xyz));
        float3 _24404;
        if (dot(_4577, _4577) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4585 = fast::normalize(_4577);
            _24404 = fast::normalize(((_4585 * ((_4567.x * 2.0) - 1.0)) + ((cross(_4553, _4585) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * ((_4567.y * 2.0) - 1.0))) + (_4553 * ((_4567.z * 2.0) - 1.0)));
        }
        else
        {
            _24404 = _4553;
        }
        float3 _24431;
        if (_4444)
        {
            _24431 = fast::normalize(transpose(float3x3(in.m_3580, in.m_3582, in.m_3584)) * _24404);
        }
        else
        {
            _24431 = _24416;
        }
        _25201 = _4567;
        _24413 = _24431;
        _24405 = _24404;
    }
    else
    {
        _25201 = float4(0.5, 0.5, 1.0, 1.0);
        _24413 = _24416;
        _24405 = _4553;
    }
    bool _4641 = _3371._m6.y > 0.5;
    float3 _24591;
    if (_4641 && _4444)
    {
        bool _6971 = (_3371._m7.y > 0.5) && (_3371._m7.y < 1.5);
        float3 _6974 = sign(_24413 + float3(9.9999999747524270787835121154785e-07));
        float3 _24537;
        if (_24436.x > 0.0)
        {
            bool3 _6980 = bool3(_6971);
            float3 _6981 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6980);
            float3 _6984 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6980);
            float3 _6989 = float3(_6974.x, 0.0, 0.0);
            float4 _7102 = _3836.sample(_3028, _24455, gradient2d(_24474.xy, _24474.zw));
            float3 _24487;
            if (_3371._m6.z > 0.5)
            {
                float2 _24486;
                if (_3371._m6.z > 1.5)
                {
                    _24486 = _7102.xw;
                }
                else
                {
                    _24486 = _7102.xy;
                }
                float2 _7164 = (_24486 * 2.0) - float2(1.0);
                _24487 = float3(_7164, sqrt(fast::clamp(1.0 - dot(_7164, _7164), 0.0, 1.0)));
            }
            else
            {
                _24487 = (_7102.xyz * 2.0) - float3(1.0);
            }
            float2 _7186 = _24487.xy * _3371._m4.z;
            float3 _22930 = _24487;
            _22930.x = _7186.x;
            _22930.y = _7186.y;
            float3 _7114 = float3(dot(_24413, _6981), dot(_24413, _6984), dot(_24413, _6989)) + float3(0.0, 0.0, 1.0);
            float3 _7116 = _22930 * float3(-1.0, -1.0, 1.0);
            float3 _7127 = ((_7114 * dot(_7114, _7116)) / float3(_7114.z)) - _7116;
            _24537 = (((_6981 * _7127.x) + (_6984 * _7127.y)) + (_6989 * _7127.z)) * _24436.x;
        }
        else
        {
            _24537 = float3(0.0);
        }
        float3 _24586;
        if (_24436.y > 0.0)
        {
            bool3 _7005 = bool3(_3371._m7.y > 1.5);
            float3 _7006 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7005);
            float3 _7010 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7005);
            float3 _7015 = float3(0.0, _6974.y, 0.0);
            float4 _7207 = _3836.sample(_3028, _24499, gradient2d(_24519.xy, _24519.zw));
            float3 _24531;
            if (_3371._m6.z > 0.5)
            {
                float2 _24530;
                if (_3371._m6.z > 1.5)
                {
                    _24530 = _7207.xw;
                }
                else
                {
                    _24530 = _7207.xy;
                }
                float2 _7269 = (_24530 * 2.0) - float2(1.0);
                _24531 = float3(_7269, sqrt(fast::clamp(1.0 - dot(_7269, _7269), 0.0, 1.0)));
            }
            else
            {
                _24531 = (_7207.xyz * 2.0) - float3(1.0);
            }
            float2 _7291 = _24531.xy * _3371._m4.z;
            float3 _22941 = _24531;
            _22941.x = _7291.x;
            _22941.y = _7291.y;
            float3 _7219 = float3(dot(_24413, _7006), dot(_24413, _7010), dot(_24413, _7015)) + float3(0.0, 0.0, 1.0);
            float3 _7221 = _22941 * float3(-1.0, -1.0, 1.0);
            float3 _7232 = ((_7219 * dot(_7219, _7221)) / float3(_7219.z)) - _7221;
            _24586 = _24537 + ((((_7006 * _7232.x) + (_7010 * _7232.y)) + (_7015 * _7232.z)) * _24436.y);
        }
        else
        {
            _24586 = _24537;
        }
        float3 _24587;
        if (_24436.z > 0.0)
        {
            bool3 _7030 = bool3(_6971);
            float3 _7031 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7030);
            float3 _7034 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7030);
            float3 _7039 = float3(0.0, 0.0, _6974.z);
            float4 _7312 = _3836.sample(_3028, _24546, gradient2d(_24568.xy, _24568.zw));
            float3 _24580;
            if (_3371._m6.z > 0.5)
            {
                float2 _24579;
                if (_3371._m6.z > 1.5)
                {
                    _24579 = _7312.xw;
                }
                else
                {
                    _24579 = _7312.xy;
                }
                float2 _7374 = (_24579 * 2.0) - float2(1.0);
                _24580 = float3(_7374, sqrt(fast::clamp(1.0 - dot(_7374, _7374), 0.0, 1.0)));
            }
            else
            {
                _24580 = (_7312.xyz * 2.0) - float3(1.0);
            }
            float2 _7396 = _24580.xy * _3371._m4.z;
            float3 _22952 = _24580;
            _22952.x = _7396.x;
            _22952.y = _7396.y;
            float3 _7324 = float3(dot(_24413, _7031), dot(_24413, _7034), dot(_24413, _7039)) + float3(0.0, 0.0, 1.0);
            float3 _7326 = _22952 * float3(-1.0, -1.0, 1.0);
            float3 _7337 = ((_7324 * dot(_7324, _7326)) / float3(_7324.z)) - _7326;
            _24587 = _24586 + ((((_7031 * _7337.x) + (_7034 * _7337.y)) + (_7039 * _7337.z)) * _24436.z);
        }
        else
        {
            _24587 = _24586;
        }
        float3 _7060 = cross(in.m_3580, in.m_3582);
        _24591 = fast::normalize((float3x3(cross(in.m_3582, in.m_3584), cross(in.m_3584, in.m_3580), _7060) * _24587) * ((dot(_7060, in.m_3584) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _24592;
        if (_4641)
        {
            float3 _4662 = in.m_3445.xyz - (_24405 * dot(_24405, in.m_3445.xyz));
            float3 _24593;
            if (dot(_4662, _4662) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4670 = fast::normalize(_4662);
                float4 _4685 = _3836.sample(_3028, _4440);
                float3 _24408;
                if (_3371._m6.z > 0.5)
                {
                    float2 _24407;
                    if (_3371._m6.z > 1.5)
                    {
                        _24407 = _4685.xw;
                    }
                    else
                    {
                        _24407 = _4685.xy;
                    }
                    float2 _4706 = (_24407 * 2.0) - float2(1.0);
                    _24408 = float3(_4706, sqrt(fast::clamp(1.0 - dot(_4706, _4706), 0.0, 1.0)));
                }
                else
                {
                    _24408 = (_4685.xyz * 2.0) - float3(1.0);
                }
                float2 _4728 = _24408.xy * _3371._m4.z;
                _24593 = fast::normalize(((_4670 * _4728.x) + ((cross(_24405, _4670) * ((in.m_3445.w < 0.0) ? (-1.0) : 1.0)) * _4728.y)) + (_24405 * _24408.z));
            }
            else
            {
                _24593 = _24405;
            }
            _24592 = _24593;
        }
        else
        {
            _24592 = _24405;
        }
        _24591 = _24592;
    }
    bool _4751 = _3371._m5.w > 0.5;
    float _24588;
    if (_4751)
    {
        _24588 = fast::clamp(_3371._m1.z, 0.0, 1.0);
    }
    else
    {
        _24588 = 0.0;
    }
    bool _4769;
    if (_4751)
    {
        _4769 = !gl_FrontFacing;
    }
    else
    {
        _4769 = _4751;
    }
    float3 _25475;
    if (_4769 && (_24588 <= 0.0))
    {
        _25475 = -_24591;
    }
    else
    {
        _25475 = _24591;
    }
    float3 _4781 = fast::normalize(_351._m4.xyz);
    float3 _4787 = _351._m6.xyz - in.m_4060;
    float3 _4788 = fast::normalize(_4787);
    float3 _4793 = fast::normalize(_4781 + _4788);
    float3 _4799 = _4553 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4804 = in.m_4801.x > 0.5;
    float3 _25456;
    float _25536;
    if ((_351._m5.w > 0.5) && _4804)
    {
        float _7438;
        float _24671;
        float3 _24672;
        do
        {
            int _7430 = int(_351._m21.x);
            _7438 = dot(_351._m20.xyz, in.m_4060) + _351._m20.w;
            int _24594;
            _24594 = 0;
            for (;;)
            {
                bool _7444 = _24594 < (_7430 - 1);
                bool _7452;
                if (_7444)
                {
                    _7452 = _7438 > _351._m16[_24594];
                }
                else
                {
                    _7452 = _7444;
                }
                if (_7452)
                {
                    _24594++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7438 > _351._m16[_24594])
            {
                _24672 = float3(1.0);
                _24671 = 1.0;
                break;
            }
            float _7573;
            bool _7574;
            float _7470 = dot(_4799, _4781);
            float _7476 = sqrt(fast::max(1.0 - (_7470 * _7470), 0.0));
            float _24596;
            do
            {
                _7573 = _351._m25.z;
                _7574 = _7573 <= 0.0;
                if (_7574)
                {
                    _24596 = _351._m22.z;
                    break;
                }
                _24596 = fast::max(_351._m25.w * (length(float3(_351._m14[_24594][0].x, _351._m14[_24594][1].x, _351._m14[_24594][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                break;
            } while(false);
            float _24614;
            do
            {
                float4 _7631 = _351._m14[_24594] * float4(in.m_4060 + (_4799 * (_351._m18[_24594] * (1.0 + (_24596 * _7476)))), 1.0);
                float _7634 = _7631.x;
                bool _7635 = _7634 < 0.0;
                bool _7642;
                if (!_7635)
                {
                    _7642 = _7634 > 1.0;
                }
                else
                {
                    _7642 = _7635;
                }
                bool _7649;
                if (!_7642)
                {
                    _7649 = _7631.y < 0.0;
                }
                else
                {
                    _7649 = _7642;
                }
                bool _7656;
                if (!_7649)
                {
                    _7656 = _7631.y > 1.0;
                }
                else
                {
                    _7656 = _7649;
                }
                if (_7656)
                {
                    _24614 = 1.0;
                    break;
                }
                float2 _7669 = float2(float(_24594 & 1), float(_24594 >> 1)) * _351._m23.xy;
                float _7676 = fast::min(_7631.z, 1.0) - _351._m19[_24594];
                float2 _7699 = _7669 + (_7631.xy * _351._m23.xy);
                float2 _7712 = _351._m22.xy * 0.5;
                float4 _7725 = float4(_7669 + _7712, (_7669 + _351._m23.xy) - _7712);
                float _24612;
                do
                {
                    int _7742 = int(_7573);
                    if (_7742 > 0)
                    {
                        float2 _7776 = _351._m22.xy * _24596;
                        float _7778 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _7786 = 1.0 / float(_7742);
                        float _24610;
                        float _24611;
                        float2 _24613;
                        _24613 = float2(cos(_7778), sin(_7778));
                        _24611 = 0.0;
                        _24610 = 0.0;
                        for (int _24609 = 0; _24609 < _7742; )
                        {
                            float _7797 = (float(_24609) + 0.5) * _7786;
                            float _7804 = 1.0 - (0.5 * _7797);
                            float2 _7814 = fast::clamp(_7699 + ((_24613 * sqrt(_7797)) * _7776), _7725.xy, _7725.zw);
                            _24613 = float2((_24613.x * (-0.7373688220977783203125)) - (_24613.y * 0.675490319728851318359375), (_24613.x * 0.675490319728851318359375) + (_24613.y * (-0.7373688220977783203125)));
                            _24611 += _7804;
                            _24610 += (_7804 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_7814, _7676).xy, _7676));
                            _24609++;
                            continue;
                        }
                        _24612 = _24610 / _24611;
                        break;
                    }
                    float _24608;
                    do
                    {
                        int _7890 = int(_351._m22.z);
                        if (_7890 <= 0)
                        {
                            _24608 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_7699, _7725.xy, _7725.zw), _7676).xy, _7676);
                            break;
                        }
                        float2 _7913 = (_7699 / _351._m22.xy) + float2(0.5);
                        float2 _7914 = floor(_7913);
                        float2 _7919 = _7913 - _7914;
                        float2 _7922 = _7914 - float2(0.5);
                        bool _7926 = _7890 == 1;
                        spvUnsafeArray<float2, 3> _7874;
                        spvUnsafeArray<float2, 3> _7875;
                        if (_7926)
                        {
                            float2 _7929 = _7919 * 2.0;
                            _7874[0] = float2(3.0) - _7929;
                            _7874[1] = float2(1.0) + _7929;
                            _7875[0] = ((float2(2.0) - _7919) / _7874[0]) - float2(1.0);
                            _7875[1] = (_7919 / _7874[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _7956 = _7919 * 3.0;
                            _7874[0] = float2(4.0) - _7956;
                            _7874[1] = float2(7.0);
                            _7874[2] = float2(1.0) + _7956;
                            _7875[0] = ((float2(3.0) - (_7919 * 2.0)) / _7874[0]) - float2(2.0);
                            _7875[1] = (float2(3.0) + _7919) / _7874[1];
                            _7875[2] = (_7919 / _7874[2]) + float2(2.0);
                        }
                        int _26869 = _7926 ? 2 : 3;
                        int _24598;
                        float _24601;
                        _24601 = 0.0;
                        _24598 = 0;
                        float _24607;
                        for (; _24598 < _26869; _24601 = _24607, _24598++)
                        {
                            _24607 = _24601;
                            for (int _24604 = 0; _24604 < _26869; )
                            {
                                float2 _8018 = fast::clamp(_351._m22.xy * (_7922 + float2(_7875[_24604].x, _7875[_24598].y)), _7725.xy, _7725.zw);
                                _24607 += ((_7874[_24604].x * _7874[_24598].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8018, _7676).xy, _7676));
                                _24604++;
                                continue;
                            }
                        }
                        _24608 = _24601 * (_7926 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _24612 = _24608;
                    break;
                } while(false);
                _24614 = _24612;
                break;
            } while(false);
            float3 _24666;
            float _24669;
            if (_7438 > _351._m17[_24594])
            {
                float _7512 = (_7438 - _351._m17[_24594]) / (_351._m16[_24594] - _351._m17[_24594]);
                int _7514 = _24594 + 1;
                float3 _24667;
                float _24670;
                if (_7514 < _7430)
                {
                    float _24625;
                    do
                    {
                        if (_7574)
                        {
                            _24625 = _351._m22.z;
                            break;
                        }
                        _24625 = fast::max(_351._m25.w * (length(float3(_351._m14[_7514][0].x, _351._m14[_7514][1].x, _351._m14[_7514][2].x)) / length(float3(_351._m14[0][0].x, _351._m14[0][1].x, _351._m14[0][2].x))), fast::min(_351._m25.w, 1.0));
                        break;
                    } while(false);
                    float _24644;
                    do
                    {
                        float4 _8117 = _351._m14[_7514] * float4(in.m_4060 + (_4799 * (_351._m18[_7514] * (1.0 + (_24625 * _7476)))), 1.0);
                        float _8120 = _8117.x;
                        bool _8121 = _8120 < 0.0;
                        bool _8128;
                        if (!_8121)
                        {
                            _8128 = _8120 > 1.0;
                        }
                        else
                        {
                            _8128 = _8121;
                        }
                        bool _8135;
                        if (!_8128)
                        {
                            _8135 = _8117.y < 0.0;
                        }
                        else
                        {
                            _8135 = _8128;
                        }
                        bool _8142;
                        if (!_8135)
                        {
                            _8142 = _8117.y > 1.0;
                        }
                        else
                        {
                            _8142 = _8135;
                        }
                        if (_8142)
                        {
                            _24644 = 1.0;
                            break;
                        }
                        float2 _8155 = float2(float(_7514 & 1), float(_7514 >> 1)) * _351._m23.xy;
                        float _8162 = fast::min(_8117.z, 1.0) - _351._m19[_7514];
                        float2 _8185 = _8155 + (_8117.xy * _351._m23.xy);
                        float2 _8198 = _351._m22.xy * 0.5;
                        float4 _8211 = float4(_8155 + _8198, (_8155 + _351._m23.xy) - _8198);
                        float _24642;
                        do
                        {
                            int _8228 = int(_7573);
                            if (_8228 > 0)
                            {
                                float2 _8262 = _351._m22.xy * _24625;
                                float _8264 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8272 = 1.0 / float(_8228);
                                float _24640;
                                float _24641;
                                float2 _24643;
                                _24643 = float2(cos(_8264), sin(_8264));
                                _24641 = 0.0;
                                _24640 = 0.0;
                                for (int _24639 = 0; _24639 < _8228; )
                                {
                                    float _8283 = (float(_24639) + 0.5) * _8272;
                                    float _8290 = 1.0 - (0.5 * _8283);
                                    float2 _8300 = fast::clamp(_8185 + ((_24643 * sqrt(_8283)) * _8262), _8211.xy, _8211.zw);
                                    _24643 = float2((_24643.x * (-0.7373688220977783203125)) - (_24643.y * 0.675490319728851318359375), (_24643.x * 0.675490319728851318359375) + (_24643.y * (-0.7373688220977783203125)));
                                    _24641 += _8290;
                                    _24640 += (_8290 * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8300, _8162).xy, _8162));
                                    _24639++;
                                    continue;
                                }
                                _24642 = _24640 / _24641;
                                break;
                            }
                            float _24638;
                            do
                            {
                                int _8376 = int(_351._m22.z);
                                if (_8376 <= 0)
                                {
                                    _24638 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_8185, _8211.xy, _8211.zw), _8162).xy, _8162);
                                    break;
                                }
                                float2 _8399 = (_8185 / _351._m22.xy) + float2(0.5);
                                float2 _8400 = floor(_8399);
                                float2 _8405 = _8399 - _8400;
                                float2 _8408 = _8400 - float2(0.5);
                                bool _8412 = _8376 == 1;
                                spvUnsafeArray<float2, 3> _8360;
                                spvUnsafeArray<float2, 3> _8361;
                                if (_8412)
                                {
                                    float2 _8415 = _8405 * 2.0;
                                    _8360[0] = float2(3.0) - _8415;
                                    _8360[1] = float2(1.0) + _8415;
                                    _8361[0] = ((float2(2.0) - _8405) / _8360[0]) - float2(1.0);
                                    _8361[1] = (_8405 / _8360[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8442 = _8405 * 3.0;
                                    _8360[0] = float2(4.0) - _8442;
                                    _8360[1] = float2(7.0);
                                    _8360[2] = float2(1.0) + _8442;
                                    _8361[0] = ((float2(3.0) - (_8405 * 2.0)) / _8360[0]) - float2(2.0);
                                    _8361[1] = (float2(3.0) + _8405) / _8360[1];
                                    _8361[2] = (_8405 / _8360[2]) + float2(2.0);
                                }
                                int _26871 = _8412 ? 2 : 3;
                                int _24628;
                                float _24631;
                                _24631 = 0.0;
                                _24628 = 0;
                                float _24637;
                                for (; _24628 < _26871; _24631 = _24637, _24628++)
                                {
                                    _24637 = _24631;
                                    for (int _24634 = 0; _24634 < _26871; )
                                    {
                                        float2 _8504 = fast::clamp(_351._m22.xy * (_8408 + float2(_8361[_24634].x, _8361[_24628].y)), _8211.xy, _8211.zw);
                                        _24637 += ((_8360[_24634].x * _8360[_24628].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(_8504, _8162).xy, _8162));
                                        _24634++;
                                        continue;
                                    }
                                }
                                _24638 = _24631 * (_8412 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24642 = _24638;
                            break;
                        } while(false);
                        _24644 = _24642;
                        break;
                    } while(false);
                    _24670 = mix(_24614, _24644, _7512);
                    _24667 = mix(_955[_24594], _955[_7514], float3(_7512));
                }
                else
                {
                    _24670 = mix(_24614, 1.0, _7512);
                    _24667 = _955[_24594];
                }
                _24669 = _24670;
                _24666 = _24667;
            }
            else
            {
                _24669 = _24614;
                _24666 = _955[_24594];
            }
            _24672 = select(float3(1.0), _24666, bool3(_351._m22.w > 0.5));
            _24671 = _24669;
            break;
        } while(false);
        float _25537;
        if (_24671 > 0.0)
        {
            float _24717;
            do
            {
                float _8561 = smoothstep(0.0, 0.100000001490116119384765625, dot(_4799, _4781));
                if ((_351._m21.y < 0.5) || (_8561 <= 0.0))
                {
                    _24717 = 1.0;
                    break;
                }
                int _8572 = int(_351._m24.w);
                int2 _8575 = int2(gl_FragCoord.xy);
                float2 _8582 = float2(_8575) / float2(float(1 << _8572));
                int2 _8586 = _8575 >> int2(_8572);
                int _8589 = int(_351._m21.y);
                float _8600 = (0.00999999977648258209228515625 * _7438) + 0.00200000009499490261077880859375;
                float _24701;
                float _24702;
                _24702 = 0.0;
                _24701 = 0.0;
                float _24708;
                float _24712;
                for (int _24700 = -1; _24700 <= 1; _24702 = _24708, _24701 = _24712, _24700++)
                {
                    _24712 = _24701;
                    _24708 = _24702;
                    float _26694;
                    float _26695;
                    for (int _24703 = -1; _24703 <= 1; _24712 = _26695, _24708 = _26694, _24703++)
                    {
                        int2 _8615 = _8586 + int2(_24703, _24700);
                        int _8617 = _8615.x;
                        bool _8618 = _8617 < 0;
                        bool _8625;
                        if (!_8618)
                        {
                            _8625 = _8615.y < 0;
                        }
                        else
                        {
                            _8625 = _8618;
                        }
                        bool _8633;
                        if (!_8625)
                        {
                            _8633 = _8617 >= _8589;
                        }
                        else
                        {
                            _8633 = _8625;
                        }
                        if (_8633)
                        {
                            _26695 = _24712;
                            _26694 = _24708;
                            continue;
                        }
                        float2 _8642 = fast::max(float2(1.5) - abs(_8582 - float2(_8615)), float2(0.0));
                        float _8647 = _8642.x * _8642.y;
                        int _8654 = (_8615.y * _8589) + _8617;
                        bool _8658 = _8647 <= 0.0;
                        bool _8670;
                        if (!_8658)
                        {
                            _8670 = abs(as_type<float>(_1470._m0[_8654] & 4294967040u) - _7438) > _8600;
                        }
                        else
                        {
                            _8670 = _8658;
                        }
                        if (_8670)
                        {
                            _26695 = _24712;
                            _26694 = _24708;
                            continue;
                        }
                        _26695 = _24712 + _8647;
                        _26694 = _24708 + (_8647 * float(_1470._m0[_8654] & 255u));
                    }
                }
                if (_24701 <= 0.0)
                {
                    _24717 = 1.0;
                    break;
                }
                _24717 = mix(1.0, _24702 / (255.0 * _24701), _8561);
                break;
            } while(false);
            _25537 = _24671 * _24717;
        }
        else
        {
            _25537 = _24671;
        }
        _25536 = _25537;
        _25456 = _24737 * _24672;
    }
    else
    {
        _25536 = 1.0;
        _25456 = _24737;
    }
    float3 _4843 = _351._m5.xyz * _351._m4.w;
    bool _4847 = _3371._m6.w > 0.5;
    float _25148;
    if (_4847)
    {
        _25148 = 1.0;
    }
    else
    {
        float4 _25147;
        if (_4444)
        {
            float4 _25043;
            if (_24436.x > 0.0)
            {
                _25043 = _4373.sample(_3028, _24455, gradient2d(_24474.xy, _24474.zw)) * _24436.x;
            }
            else
            {
                _25043 = float4(0.0);
            }
            float4 _25145;
            if (_24436.y > 0.0)
            {
                _25145 = _25043 + (_4373.sample(_3028, _24499, gradient2d(_24519.xy, _24519.zw)) * _24436.y);
            }
            else
            {
                _25145 = _25043;
            }
            float4 _25146;
            if (_24436.z > 0.0)
            {
                _25146 = _25145 + (_4373.sample(_3028, _24546, gradient2d(_24568.xy, _24568.zw)) * _24436.z);
            }
            else
            {
                _25146 = _25145;
            }
            _25147 = _25146;
        }
        else
        {
            _25147 = _4373.sample(_3028, _4440);
        }
        _25148 = 1.0 + (_3371._m4.w * (_25147.x - 1.0));
    }
    float _25254;
    if (_4557)
    {
        float4 _25187;
        if (_4444)
        {
            float4 _25173;
            if (_24436.x > 0.0)
            {
                _25173 = _4880.sample(_3028, _24455, gradient2d(_24474.xy, _24474.zw)) * _24436.x;
            }
            else
            {
                _25173 = float4(0.0);
            }
            float4 _25185;
            if (_24436.y > 0.0)
            {
                _25185 = _25173 + (_4880.sample(_3028, _24499, gradient2d(_24519.xy, _24519.zw)) * _24436.y);
            }
            else
            {
                _25185 = _25173;
            }
            float4 _25186;
            if (_24436.z > 0.0)
            {
                _25186 = _25185 + (_4880.sample(_3028, _24546, gradient2d(_24568.xy, _24568.zw)) * _24436.z);
            }
            else
            {
                _25186 = _25185;
            }
            _25187 = _25186;
        }
        else
        {
            _25187 = _4880.sample(_3028, _4440);
        }
        _25254 = (1.0 + (_3371._m4.w * (_25187.x - 1.0))) * _25201.w;
    }
    else
    {
        _25254 = _25148;
    }
    float _4899 = abs(in.m_3445.w);
    float _25639;
    if (_4899 > 0.0)
    {
        _25639 = _25254 * fast::min(_4899, 1.0);
    }
    else
    {
        _25639 = _25254;
    }
    float3 _26222;
    if (!_4751)
    {
        float _4915 = dot(_25475, _4781);
        bool _4940 = _351._m29.x > 0.5;
        float3 _26197;
        if (_4940)
        {
            float _8883 = (_351._m29.z * _25475.x) - (_351._m29.w * _25475.z);
            float _8896 = (_351._m29.w * _25475.x) + (_351._m29.z * _25475.z);
            float _8914 = 1.09254801273345947265625 * _8883;
            spvUnsafeArray<float, 9> _22829 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25475.y, 0.48860299587249755859375 * _8896, 0.48860299587249755859375 * _8883, _8914 * _25475.y, (1.09254801273345947265625 * _25475.y) * _8896, 0.3153919875621795654296875 * (((3.0 * _8896) * _8896) - 1.0), _8914 * _8896, 0.546274006366729736328125 * ((_8883 * _8883) - (_25475.y * _25475.y)) });
            spvUnsafeArray<float, 9> _8828 = _22829;
            float3 _26196;
            _26196 = float3(0.0);
            for (int _26195 = 0; _26195 < 9; )
            {
                _26196 += (_3026.read(uint2((int2(496, 256) + int2(_26195, 0))), 0).xyz * _8828[_26195]);
                _26195++;
                continue;
            }
            _26197 = fast::max(_26196, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26197 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25475.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _4965 = (_25456 * ((_26197 * _25639) + ((_4843 * fast::max(_4915, 0.0)) * _25536))) + ((_4843 * ((powr(fast::max(dot(_25475, _4793), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _4915))) * _25536);
        float3 _26224;
        if (_351._m34.y > 0.5)
        {
            float3 _26208;
            if (_4940)
            {
                float _9029 = (_351._m29.z * _25475.x) - (_351._m29.w * _25475.z);
                float _9042 = (_351._m29.w * _25475.x) + (_351._m29.z * _25475.z);
                float _9060 = 1.09254801273345947265625 * _9029;
                spvUnsafeArray<float, 9> _22810 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25475.y, 0.48860299587249755859375 * _9042, 0.48860299587249755859375 * _9029, _9060 * _25475.y, (1.09254801273345947265625 * _25475.y) * _9042, 0.3153919875621795654296875 * (((3.0 * _9042) * _9042) - 1.0), _9060 * _9042, 0.546274006366729736328125 * ((_9029 * _9029) - (_25475.y * _25475.y)) });
                spvUnsafeArray<float, 9> _8974 = _22810;
                float3 _26207;
                _26207 = float3(0.0);
                for (int _26206 = 0; _26206 < 9; )
                {
                    _26207 += (_3026.read(uint2((int2(496, 256) + int2(_26206, 0))), 0).xyz * _8974[_26206]);
                    _26206++;
                    continue;
                }
                _26208 = fast::max(_26207, float3(0.0)) * _351._m29.y;
            }
            else
            {
                _26208 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25475.y * 0.5) + 0.5)) * _351._m8.w;
            }
            int _9237 = int(_351._m34.y);
            int _9240 = int(_351._m34.x);
            float3 _26214;
            _26214 = _26208;
            float3 _26726;
            for (int _26213 = 0; _26213 < _9237; _26214 = _26726, _26213++)
            {
                int _9252 = 8 * (_9240 + _26213);
                float4 _9461 = as_type<float4>(_1777._m0[_9252 + 3]);
                float4 _9505 = as_type<float4>(_1777._m0[_9252]);
                float4 _9511 = as_type<float4>(_1777._m0[_9252 + 1]);
                float4 _9517 = as_type<float4>(_1777._m0[_9252 + 2]);
                float3 _9479 = _9505.xyz;
                float _9483 = _9505.w;
                float3 _9486 = _9511.xyz;
                float _9490 = _9511.w;
                float3 _9493 = _9517.xyz;
                float _9497 = _9517.w;
                float3 _9499 = float3(dot(_9479, in.m_4060) + _9483, dot(_9486, in.m_4060) + _9490, dot(_9493, in.m_4060) + _9497);
                float3 _9261 = _9461.xyz;
                float _9263 = _9461.w;
                float _26683;
                do
                {
                    float3 _9529 = _9261 - abs(_9499);
                    float _9537 = fast::min(_9529.x, fast::min(_9529.y, _9529.z));
                    if (_9537 <= 0.0)
                    {
                        _26683 = 0.0;
                        break;
                    }
                    if (_9263 <= 0.0)
                    {
                        _26683 = 1.0;
                        break;
                    }
                    float _9549 = fast::min(_9537 / _9263, 1.0);
                    _26683 = (_9549 * _9549) * (3.0 - (2.0 * _9549));
                    break;
                } while(false);
                if (_26683 <= 0.0)
                {
                    _26726 = _26214;
                    continue;
                }
                float3 _9272 = as_type<float4>(_1777._m0[_9252 + 4]).xyz;
                float4 _9570 = as_type<float4>(_1777._m0[_9252 + 5]);
                int _9576 = int(((device uint*)&_1777._m0[_9252 + 6])[0u]);
                float _9586 = dot(_9479, _25475);
                float _9592 = dot(_9486, _25475);
                float _9598 = dot(_9493, _25475);
                float3 _9599 = float3(_9586, _9592, _9598);
                float3 _9292 = (in.m_4060 + (_25475 * _9570.x)) + (_4788 * _9570.y);
                float3 _9311 = fast::clamp((((float3(dot(_9479, _9292) + _9483, dot(_9486, _9292) + _9490, dot(_9493, _9292) + _9497) + _9261) / fast::max(_9261 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _9272) - float3(0.5), float3(0.0), _9272 - float3(1.0));
                int3 _9313 = int3(_9272);
                int3 _9320 = min(int3(_9311), max((_9313 - int3(2)), int3(0)));
                float3 _9324 = _9311 - float3(_9320);
                float _9679 = 0.48860299587249755859375 * _9592;
                float _9682 = 0.48860299587249755859375 * _9598;
                float _9685 = 0.48860299587249755859375 * _9586;
                float _9690 = 1.09254801273345947265625 * _9586;
                float _9693 = _9690 * _9592;
                float _9699 = (1.09254801273345947265625 * _9592) * _9598;
                float _9707 = 0.3153919875621795654296875 * (((3.0 * _9598) * _9598) - 1.0);
                float _9713 = _9690 * _9598;
                float _9727 = 0.546274006366729736328125 * ((_9586 * _9586) - (_9592 * _9592));
                int3 _9746 = _9313 - int3(1);
                int3 _9747 = min(_9320, _9746);
                int _9752 = _9313.x;
                int _9756 = _9313.y;
                int _9764 = _9576 + ((_9747.x + (_9752 * (_9747.y + (_9756 * _9747.z)))) * 4);
                float3 _9767 = float3(1.0) - _9324;
                float3 _9785 = (((((float3(_9747) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _9795 = dot(_9785 * rsqrt(fast::max(dot(_9785, _9785), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                float _9798 = _9767.x;
                float _9800 = _9767.y;
                float _9801 = _9798 * _9800;
                float _9803 = _9767.z;
                int _9827 = _9764 + 3;
                float _9813 = ((_9801 * _9803) * ((0.25 * (_9795 * _9795)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_9827])[1u])).y > 0.5);
                int _9857 = _9764 + 1;
                int _9861 = _9764 + 2;
                float2 _9873 = float2(as_type<half2>(_1777._m0[_9764].y));
                float2 _9882 = float2(as_type<half2>(_1777._m0[_9857].x));
                float2 _9891 = float2(as_type<half2>(_1777._m0[_9857].w));
                float2 _9900 = float2(as_type<half2>(_1777._m0[_9861].z));
                float3 _9988 = (((((((float3(float2(as_type<half2>(_1777._m0[_9764].x)), _9873.x) * 0.2820949852466583251953125) + (float3(_9873.y, float2(as_type<half2>(_1777._m0[_9764].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_9764].w)), _9882.x) * _9682)) + (float3(_9882.y, float2(as_type<half2>(_1777._m0[_9857].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_9857].z)), _9891.x) * _9693)) + (float3(_9891.y, float2(as_type<half2>(_1777._m0[_9861].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_9861].y)), _9900.x) * _9707)) + (float3(_9900.y, float2(as_type<half2>(_1777._m0[_9861].w))) * _9713);
                int3 _10016 = min((_9320 + int3(1, 0, 0)), _9746);
                int _10033 = _9576 + ((_10016.x + (_9752 * (_10016.y + (_9756 * _10016.z)))) * 4);
                float3 _10054 = (((((float3(_10016) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _10064 = dot(_10054 * rsqrt(fast::max(dot(_10054, _10054), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                float _10070 = _9324.x * _9800;
                int _10096 = _10033 + 3;
                float _10082 = ((_10070 * _9803) * ((0.25 * (_10064 * _10064)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10096])[1u])).y > 0.5);
                int _10126 = _10033 + 1;
                int _10130 = _10033 + 2;
                float2 _10142 = float2(as_type<half2>(_1777._m0[_10033].y));
                float2 _10151 = float2(as_type<half2>(_1777._m0[_10126].x));
                float2 _10160 = float2(as_type<half2>(_1777._m0[_10126].w));
                float2 _10169 = float2(as_type<half2>(_1777._m0[_10130].z));
                float3 _10257 = (((((((float3(float2(as_type<half2>(_1777._m0[_10033].x)), _10142.x) * 0.2820949852466583251953125) + (float3(_10142.y, float2(as_type<half2>(_1777._m0[_10033].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_10033].w)), _10151.x) * _9682)) + (float3(_10151.y, float2(as_type<half2>(_1777._m0[_10126].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_10126].z)), _10160.x) * _9693)) + (float3(_10160.y, float2(as_type<half2>(_1777._m0[_10130].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_10130].y)), _10169.x) * _9707)) + (float3(_10169.y, float2(as_type<half2>(_1777._m0[_10130].w))) * _9713);
                int3 _10285 = min((_9320 + int3(0, 1, 0)), _9746);
                int _10302 = _9576 + ((_10285.x + (_9752 * (_10285.y + (_9756 * _10285.z)))) * 4);
                float3 _10323 = (((((float3(_10285) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _10333 = dot(_10323 * rsqrt(fast::max(dot(_10323, _10323), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                float _10339 = _9798 * _9324.y;
                int _10365 = _10302 + 3;
                float _10351 = ((_10339 * _9803) * ((0.25 * (_10333 * _10333)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10365])[1u])).y > 0.5);
                int _10395 = _10302 + 1;
                int _10399 = _10302 + 2;
                float2 _10411 = float2(as_type<half2>(_1777._m0[_10302].y));
                float2 _10420 = float2(as_type<half2>(_1777._m0[_10395].x));
                float2 _10429 = float2(as_type<half2>(_1777._m0[_10395].w));
                float2 _10438 = float2(as_type<half2>(_1777._m0[_10399].z));
                float3 _10526 = (((((((float3(float2(as_type<half2>(_1777._m0[_10302].x)), _10411.x) * 0.2820949852466583251953125) + (float3(_10411.y, float2(as_type<half2>(_1777._m0[_10302].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_10302].w)), _10420.x) * _9682)) + (float3(_10420.y, float2(as_type<half2>(_1777._m0[_10395].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_10395].z)), _10429.x) * _9693)) + (float3(_10429.y, float2(as_type<half2>(_1777._m0[_10399].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_10399].y)), _10438.x) * _9707)) + (float3(_10438.y, float2(as_type<half2>(_1777._m0[_10399].w))) * _9713);
                int3 _10554 = min((_9320 + int3(1, 1, 0)), _9746);
                int _10571 = _9576 + ((_10554.x + (_9752 * (_10554.y + (_9756 * _10554.z)))) * 4);
                float3 _10592 = (((((float3(_10554) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _10602 = dot(_10592 * rsqrt(fast::max(dot(_10592, _10592), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                float _10608 = _9324.x * _9324.y;
                int _10634 = _10571 + 3;
                float _10620 = ((_10608 * _9803) * ((0.25 * (_10602 * _10602)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10634])[1u])).y > 0.5);
                int _10664 = _10571 + 1;
                int _10668 = _10571 + 2;
                float2 _10680 = float2(as_type<half2>(_1777._m0[_10571].y));
                float2 _10689 = float2(as_type<half2>(_1777._m0[_10664].x));
                float2 _10698 = float2(as_type<half2>(_1777._m0[_10664].w));
                float2 _10707 = float2(as_type<half2>(_1777._m0[_10668].z));
                float3 _10795 = (((((((float3(float2(as_type<half2>(_1777._m0[_10571].x)), _10680.x) * 0.2820949852466583251953125) + (float3(_10680.y, float2(as_type<half2>(_1777._m0[_10571].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_10571].w)), _10689.x) * _9682)) + (float3(_10689.y, float2(as_type<half2>(_1777._m0[_10664].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_10664].z)), _10698.x) * _9693)) + (float3(_10698.y, float2(as_type<half2>(_1777._m0[_10668].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_10668].y)), _10707.x) * _9707)) + (float3(_10707.y, float2(as_type<half2>(_1777._m0[_10668].w))) * _9713);
                int3 _10823 = min((_9320 + int3(0, 0, 1)), _9746);
                int _10840 = _9576 + ((_10823.x + (_9752 * (_10823.y + (_9756 * _10823.z)))) * 4);
                float3 _10861 = (((((float3(_10823) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _10871 = dot(_10861 * rsqrt(fast::max(dot(_10861, _10861), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                int _10903 = _10840 + 3;
                float _10889 = ((_9801 * _9324.z) * ((0.25 * (_10871 * _10871)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_10903])[1u])).y > 0.5);
                int _10933 = _10840 + 1;
                int _10937 = _10840 + 2;
                float2 _10949 = float2(as_type<half2>(_1777._m0[_10840].y));
                float2 _10958 = float2(as_type<half2>(_1777._m0[_10933].x));
                float2 _10967 = float2(as_type<half2>(_1777._m0[_10933].w));
                float2 _10976 = float2(as_type<half2>(_1777._m0[_10937].z));
                float3 _11064 = (((((((float3(float2(as_type<half2>(_1777._m0[_10840].x)), _10949.x) * 0.2820949852466583251953125) + (float3(_10949.y, float2(as_type<half2>(_1777._m0[_10840].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_10840].w)), _10958.x) * _9682)) + (float3(_10958.y, float2(as_type<half2>(_1777._m0[_10933].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_10933].z)), _10967.x) * _9693)) + (float3(_10967.y, float2(as_type<half2>(_1777._m0[_10937].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_10937].y)), _10976.x) * _9707)) + (float3(_10976.y, float2(as_type<half2>(_1777._m0[_10937].w))) * _9713);
                float4 _9391 = (((float4((_9988 + (float3(float2(as_type<half2>(_1777._m0[_9827].x)), float2(as_type<half2>(_1777._m0[_9827].y)).x) * _9727)) * _9813, _9813) + float4((_10257 + (float3(float2(as_type<half2>(_1777._m0[_10096].x)), float2(as_type<half2>(_1777._m0[_10096].y)).x) * _9727)) * _10082, _10082)) + float4((_10526 + (float3(float2(as_type<half2>(_1777._m0[_10365].x)), float2(as_type<half2>(_1777._m0[_10365].y)).x) * _9727)) * _10351, _10351)) + float4((_10795 + (float3(float2(as_type<half2>(_1777._m0[_10634].x)), float2(as_type<half2>(_1777._m0[_10634].y)).x) * _9727)) * _10620, _10620)) + float4((_11064 + (float3(float2(as_type<half2>(_1777._m0[_10903].x)), float2(as_type<half2>(_1777._m0[_10903].y)).x) * _9727)) * _10889, _10889);
                int3 _11092 = min((_9320 + int3(1, 0, 1)), _9746);
                int _11109 = _9576 + ((_11092.x + (_9752 * (_11092.y + (_9756 * _11092.z)))) * 4);
                float3 _11130 = (((((float3(_11092) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _11140 = dot(_11130 * rsqrt(fast::max(dot(_11130, _11130), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                int _11172 = _11109 + 3;
                float _11158 = ((_10070 * _9324.z) * ((0.25 * (_11140 * _11140)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11172])[1u])).y > 0.5);
                int _11202 = _11109 + 1;
                int _11206 = _11109 + 2;
                float2 _11218 = float2(as_type<half2>(_1777._m0[_11109].y));
                float2 _11227 = float2(as_type<half2>(_1777._m0[_11202].x));
                float2 _11236 = float2(as_type<half2>(_1777._m0[_11202].w));
                float2 _11245 = float2(as_type<half2>(_1777._m0[_11206].z));
                float3 _11333 = (((((((float3(float2(as_type<half2>(_1777._m0[_11109].x)), _11218.x) * 0.2820949852466583251953125) + (float3(_11218.y, float2(as_type<half2>(_1777._m0[_11109].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_11109].w)), _11227.x) * _9682)) + (float3(_11227.y, float2(as_type<half2>(_1777._m0[_11202].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_11202].z)), _11236.x) * _9693)) + (float3(_11236.y, float2(as_type<half2>(_1777._m0[_11206].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_11206].y)), _11245.x) * _9707)) + (float3(_11245.y, float2(as_type<half2>(_1777._m0[_11206].w))) * _9713);
                int3 _11361 = min((_9320 + int3(0, 1, 1)), _9746);
                int _11378 = _9576 + ((_11361.x + (_9752 * (_11361.y + (_9756 * _11361.z)))) * 4);
                float3 _11399 = (((((float3(_11361) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _11409 = dot(_11399 * rsqrt(fast::max(dot(_11399, _11399), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                int _11441 = _11378 + 3;
                float _11427 = ((_10339 * _9324.z) * ((0.25 * (_11409 * _11409)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11441])[1u])).y > 0.5);
                int _11471 = _11378 + 1;
                int _11475 = _11378 + 2;
                float2 _11487 = float2(as_type<half2>(_1777._m0[_11378].y));
                float2 _11496 = float2(as_type<half2>(_1777._m0[_11471].x));
                float2 _11505 = float2(as_type<half2>(_1777._m0[_11471].w));
                float2 _11514 = float2(as_type<half2>(_1777._m0[_11475].z));
                float3 _11602 = (((((((float3(float2(as_type<half2>(_1777._m0[_11378].x)), _11487.x) * 0.2820949852466583251953125) + (float3(_11487.y, float2(as_type<half2>(_1777._m0[_11378].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_11378].w)), _11496.x) * _9682)) + (float3(_11496.y, float2(as_type<half2>(_1777._m0[_11471].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_11471].z)), _11505.x) * _9693)) + (float3(_11505.y, float2(as_type<half2>(_1777._m0[_11475].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_11475].y)), _11514.x) * _9707)) + (float3(_11514.y, float2(as_type<half2>(_1777._m0[_11475].w))) * _9713);
                int3 _11630 = min((_9320 + int3(1)), _9746);
                int _11647 = _9576 + ((_11630.x + (_9752 * (_11630.y + (_9756 * _11630.z)))) * 4);
                float3 _11668 = (((((float3(_11630) + float3(0.5)) / _9272) * _9261) * 2.0) - _9261) - _9499;
                float _11678 = dot(_11668 * rsqrt(fast::max(dot(_11668, _11668), 1.0000000133514319600180897396058e-10)), _9599) + 1.0;
                int _11710 = _11647 + 3;
                float _11696 = ((_10608 * _9324.z) * ((0.25 * (_11678 * _11678)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_11710])[1u])).y > 0.5);
                int _11740 = _11647 + 1;
                int _11744 = _11647 + 2;
                float2 _11756 = float2(as_type<half2>(_1777._m0[_11647].y));
                float2 _11765 = float2(as_type<half2>(_1777._m0[_11740].x));
                float2 _11774 = float2(as_type<half2>(_1777._m0[_11740].w));
                float2 _11783 = float2(as_type<half2>(_1777._m0[_11744].z));
                float3 _11871 = (((((((float3(float2(as_type<half2>(_1777._m0[_11647].x)), _11756.x) * 0.2820949852466583251953125) + (float3(_11756.y, float2(as_type<half2>(_1777._m0[_11647].z))) * _9679)) + (float3(float2(as_type<half2>(_1777._m0[_11647].w)), _11765.x) * _9682)) + (float3(_11765.y, float2(as_type<half2>(_1777._m0[_11740].y))) * _9685)) + (float3(float2(as_type<half2>(_1777._m0[_11740].z)), _11774.x) * _9693)) + (float3(_11774.y, float2(as_type<half2>(_1777._m0[_11744].x))) * _9699)) + (float3(float2(as_type<half2>(_1777._m0[_11744].y)), _11783.x) * _9707)) + (float3(_11783.y, float2(as_type<half2>(_1777._m0[_11744].w))) * _9713);
                float4 _9430 = ((_9391 + float4((_11333 + (float3(float2(as_type<half2>(_1777._m0[_11172].x)), float2(as_type<half2>(_1777._m0[_11172].y)).x) * _9727)) * _11158, _11158)) + float4((_11602 + (float3(float2(as_type<half2>(_1777._m0[_11441].x)), float2(as_type<half2>(_1777._m0[_11441].y)).x) * _9727)) * _11427, _11427)) + float4((_11871 + (float3(float2(as_type<half2>(_1777._m0[_11710].x)), float2(as_type<half2>(_1777._m0[_11710].y)).x) * _9727)) * _11696, _11696);
                float _9434 = _9430.w;
                float3 _26727;
                if (_9434 > 9.9999997473787516355514526367188e-06)
                {
                    _26727 = mix(_26214, (fast::max(_9430.xyz, float3(0.0)) / float3(_9434)) * _9570.z, float3(_26683));
                }
                else
                {
                    _26727 = _26214;
                }
                _26726 = _26727;
            }
            _26224 = _4965 + ((_25456 * (_26214 - _26208)) * _25639);
        }
        else
        {
            _26224 = _4965;
        }
        float3 _26223;
        if (_351._m13.w > 0.5)
        {
            float2 _11909 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _11937 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _11909.y) * _351._m13.x) + _11909.x);
            uint _11939 = _11937 >> uint(2);
            uint _11941 = _11937 & 3u;
            uint _11945 = _4188._m0[_11939][_11941] & 65535u;
            uint _11947 = _4188._m0[_11939][_11941] >> uint(16);
            float3 _26225;
            _26225 = _26224;
            float3 _5082;
            spvUnsafeArray<float2, 3> _12511;
            spvUnsafeArray<float2, 3> _12512;
            spvUnsafeArray<float2, 3> _12874;
            spvUnsafeArray<float2, 3> _12875;
            for (uint _26221 = _11945; _26221 < (_11945 + _11947); _26225 = _5082, _26221++)
            {
                uint _11953 = _26221 / 3u;
                uint _11966 = (_4209._m0[_11953 >> uint(2)][_11953 & 3u] >> ((_26221 - (_11953 * 3u)) * 10u)) & 1023u;
                float3 _11983 = _4053._m0[_11966].xyz - in.m_4060;
                float _11986 = dot(_11983, _11983);
                float _11990 = _11986 * _4053._m0[_11966].w;
                float _11995 = fast::clamp(1.0 - (_11990 * _11990), 0.0, 1.0);
                float3 _12000 = _11983 * rsqrt(fast::max(_11986, 9.9999999392252902907785028219223e-09));
                float _12018 = fast::clamp((dot(-_12000, _4095._m0[_11966].xyz) * _4087._m0[_11966].w) + _4095._m0[_11966].w, 0.0, 1.0);
                float3 _12031 = _4087._m0[_11966].xyz * ((((_11995 * _11995) * _12018) * _12018) / fast::max(_11986, 9.9999997473787516355514526367188e-05));
                float3 _26640;
                if (_4804)
                {
                    float _26577;
                    do
                    {
                        uint _12069 = uint(_351._m21.z);
                        if (_11966 < _12069)
                        {
                            float _12091 = _351._m26[_11966].z * fast::max((_351._m15[_11966] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _12115 = _351._m15[_11966] * float4((in.m_4060 + (_4799 * (_12091 * _351._m25.x))) + (_12000 * (_12091 * _351._m25.y)), 1.0);
                            float _12117 = _12115.w;
                            if (_12117 <= 0.0)
                            {
                                _26577 = 1.0;
                                break;
                            }
                            float3 _12126 = _12115.xyz / float3(_12117);
                            float _12128 = _12126.x;
                            bool _12129 = _12128 < 0.0;
                            bool _12136;
                            if (!_12129)
                            {
                                _12136 = _12128 > 1.0;
                            }
                            else
                            {
                                _12136 = _12129;
                            }
                            bool _12143;
                            if (!_12136)
                            {
                                _12143 = _12126.y < 0.0;
                            }
                            else
                            {
                                _12143 = _12136;
                            }
                            bool _12150;
                            if (!_12143)
                            {
                                _12150 = _12126.y > 1.0;
                            }
                            else
                            {
                                _12150 = _12143;
                            }
                            bool _12157;
                            if (!_12150)
                            {
                                _12157 = _12126.z > 1.0;
                            }
                            else
                            {
                                _12157 = _12150;
                            }
                            if (_12157)
                            {
                                _26577 = 1.0;
                                break;
                            }
                            float _12163 = _12126.z;
                            float2 _12336 = _351._m26[_11966].xy + (_12126.xy * _351._m23.zw);
                            float2 _12349 = _351._m22.xy * 0.5;
                            float4 _12362 = float4(_351._m26[_11966].xy + _12349, (_351._m26[_11966].xy + _351._m23.zw) - _12349);
                            float _26575;
                            do
                            {
                                int _12379 = int(_351._m25.z);
                                if (_12379 > 0)
                                {
                                    float2 _12413 = _351._m22.xy * _351._m25.w;
                                    float _12415 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _12423 = 1.0 / float(_12379);
                                    float _26573;
                                    float _26574;
                                    float2 _26576;
                                    _26576 = float2(cos(_12415), sin(_12415));
                                    _26574 = 0.0;
                                    _26573 = 0.0;
                                    for (int _26572 = 0; _26572 < _12379; )
                                    {
                                        float _12434 = (float(_26572) + 0.5) * _12423;
                                        float2 _12438 = _26576 * sqrt(_12434);
                                        float _12441 = 1.0 - (0.5 * _12434);
                                        _26576 = float2((_26576.x * (-0.7373688220977783203125)) - (_26576.y * 0.675490319728851318359375), (_26576.x * 0.675490319728851318359375) + (_26576.y * (-0.7373688220977783203125)));
                                        _26574 += _12441;
                                        _26573 += (_12441 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12336 + (_12438 * _12413), _12362.xy, _12362.zw), _12163).xy, _12163));
                                        _26572++;
                                        continue;
                                    }
                                    _26575 = _26573 / _26574;
                                    break;
                                }
                                float _26571;
                                do
                                {
                                    int _12527 = int(_351._m22.z);
                                    if (_12527 <= 0)
                                    {
                                        float2 _12537 = fast::clamp(_12336, _12362.xy, _12362.zw);
                                        _26571 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_12537, _12163).xy, _12163);
                                        break;
                                    }
                                    float2 _12550 = (_12336 / _351._m22.xy) + float2(0.5);
                                    float2 _12551 = floor(_12550);
                                    float2 _12556 = _12550 - _12551;
                                    float2 _12559 = _12551 - float2(0.5);
                                    bool _12563 = _12527 == 1;
                                    if (_12563)
                                    {
                                        float2 _12566 = _12556 * 2.0;
                                        _12511[0] = float2(3.0) - _12566;
                                        _12511[1] = float2(1.0) + _12566;
                                        _12512[0] = ((float2(2.0) - _12556) / _12511[0]) - float2(1.0);
                                        _12512[1] = (_12556 / _12511[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _12593 = _12556 * 3.0;
                                        _12511[0] = float2(4.0) - _12593;
                                        _12511[1] = float2(7.0);
                                        _12511[2] = float2(1.0) + _12593;
                                        _12512[0] = ((float2(3.0) - (_12556 * 2.0)) / _12511[0]) - float2(2.0);
                                        _12512[1] = (float2(3.0) + _12556) / _12511[1];
                                        _12512[2] = (_12556 / _12511[2]) + float2(2.0);
                                    }
                                    int _26875 = _12563 ? 2 : 3;
                                    int _26561;
                                    float _26564;
                                    _26564 = 0.0;
                                    _26561 = 0;
                                    float _26570;
                                    for (; _26561 < _26875; _26564 = _26570, _26561++)
                                    {
                                        _26570 = _26564;
                                        for (int _26567 = 0; _26567 < _26875; )
                                        {
                                            _26570 += ((_12511[_26567].x * _12511[_26561].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12559 + float2(_12512[_26567].x, _12512[_26561].y)), _12362.xy, _12362.zw), _12163).xy, _12163));
                                            _26567++;
                                            continue;
                                        }
                                    }
                                    _26571 = _26564 * (_12563 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26575 = _26571;
                                break;
                            } while(false);
                            _26577 = _26575;
                            break;
                        }
                        uint _12175 = _11966 - _12069;
                        if (_12175 >= uint(_351._m21.w))
                        {
                            _26577 = 1.0;
                            break;
                        }
                        float _12196 = _351._m27[_12175].w * length(in.m_4060 - _351._m27[_12175].xyz);
                        float3 _12214 = ((in.m_4060 + (_4799 * (_12196 * _351._m25.x))) + (_12000 * (_12196 * _351._m25.y))) - _351._m27[_12175].xyz;
                        float3 _12216 = abs(_12214);
                        float _12218 = _12216.x;
                        float _12220 = _12216.y;
                        bool _12221 = _12218 >= _12220;
                        bool _12229;
                        if (_12221)
                        {
                            _12229 = _12218 >= _12216.z;
                        }
                        else
                        {
                            _12229 = _12221;
                        }
                        float _26541;
                        int _26543;
                        if (_12229)
                        {
                            _26543 = (_12214.x > 0.0) ? 0 : 1;
                            _26541 = _12218;
                        }
                        else
                        {
                            float _12241 = _12216.z;
                            bool _12242 = _12220 >= _12241;
                            int _26544;
                            if (_12242)
                            {
                                _26544 = (_12214.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _26544 = (_12214.z > 0.0) ? 4 : 5;
                            }
                            _26543 = _26544;
                            _26541 = _12242 ? _12220 : _12241;
                        }
                        if (_26541 <= 0.0)
                        {
                            _26577 = 1.0;
                            break;
                        }
                        float2 _12279 = float2(dot(_12214, _1272[_26543]), dot(_12214, _1281[_26543])) / float2(_26541 * _351._m24.z);
                        float _12286 = _351._m28[_12175].z + (_351._m28[_12175].w / _26541);
                        if (_12286 > 1.0)
                        {
                            _26577 = 1.0;
                            break;
                        }
                        float2 _12304 = _351._m28[_12175].xy + (float2(float(spvSMod(_26543, 3)), float(_26543 / 3)) * _351._m24.xy);
                        float2 _12699 = _12304 + (float2(0.5 + (0.5 * _12279.x), 0.5 - (0.5 * _12279.y)) * _351._m24.xy);
                        float2 _12712 = _351._m22.xy * 0.5;
                        float4 _12725 = float4(_12304 + _12712, (_12304 + _351._m24.xy) - _12712);
                        float _26559;
                        do
                        {
                            int _12742 = int(_351._m25.z);
                            if (_12742 > 0)
                            {
                                float2 _12776 = _351._m22.xy * _351._m25.w;
                                float _12778 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _12786 = 1.0 / float(_12742);
                                float _26557;
                                float _26558;
                                float2 _26560;
                                _26560 = float2(cos(_12778), sin(_12778));
                                _26558 = 0.0;
                                _26557 = 0.0;
                                for (int _26556 = 0; _26556 < _12742; )
                                {
                                    float _12797 = (float(_26556) + 0.5) * _12786;
                                    float2 _12801 = _26560 * sqrt(_12797);
                                    float _12804 = 1.0 - (0.5 * _12797);
                                    _26560 = float2((_26560.x * (-0.7373688220977783203125)) - (_26560.y * 0.675490319728851318359375), (_26560.x * 0.675490319728851318359375) + (_26560.y * (-0.7373688220977783203125)));
                                    _26558 += _12804;
                                    _26557 += (_12804 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12699 + (_12801 * _12776), _12725.xy, _12725.zw), _12286).xy, _12286));
                                    _26556++;
                                    continue;
                                }
                                _26559 = _26557 / _26558;
                                break;
                            }
                            float _26555;
                            do
                            {
                                int _12890 = int(_351._m22.z);
                                if (_12890 <= 0)
                                {
                                    _26555 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_12699, _12725.xy, _12725.zw), _12286).xy, _12286);
                                    break;
                                }
                                float2 _12913 = (_12699 / _351._m22.xy) + float2(0.5);
                                float2 _12914 = floor(_12913);
                                float2 _12919 = _12913 - _12914;
                                float2 _12922 = _12914 - float2(0.5);
                                bool _12926 = _12890 == 1;
                                if (_12926)
                                {
                                    float2 _12929 = _12919 * 2.0;
                                    _12874[0] = float2(3.0) - _12929;
                                    _12874[1] = float2(1.0) + _12929;
                                    _12875[0] = ((float2(2.0) - _12919) / _12874[0]) - float2(1.0);
                                    _12875[1] = (_12919 / _12874[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _12956 = _12919 * 3.0;
                                    _12874[0] = float2(4.0) - _12956;
                                    _12874[1] = float2(7.0);
                                    _12874[2] = float2(1.0) + _12956;
                                    _12875[0] = ((float2(3.0) - (_12919 * 2.0)) / _12874[0]) - float2(2.0);
                                    _12875[1] = (float2(3.0) + _12919) / _12874[1];
                                    _12875[2] = (_12919 / _12874[2]) + float2(2.0);
                                }
                                int _26878 = _12926 ? 2 : 3;
                                int _26545;
                                float _26548;
                                _26548 = 0.0;
                                _26545 = 0;
                                float _26554;
                                for (; _26545 < _26878; _26548 = _26554, _26545++)
                                {
                                    _26554 = _26548;
                                    for (int _26551 = 0; _26551 < _26878; )
                                    {
                                        _26554 += ((_12874[_26551].x * _12874[_26545].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_12922 + float2(_12875[_26551].x, _12875[_26545].y)), _12725.xy, _12725.zw), _12286).xy, _12286));
                                        _26551++;
                                        continue;
                                    }
                                }
                                _26555 = _26548 * (_12926 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26559 = _26555;
                            break;
                        } while(false);
                        _26577 = _26559;
                        break;
                    } while(false);
                    _26640 = _12031 * _26577;
                }
                else
                {
                    _26640 = _12031;
                }
                float _5053 = dot(_25475, _12000);
                _5082 = _26225 + (((_25456 * fast::max(_5053, 0.0)) * _26640) + (_26640 * ((powr(fast::max(dot(_25475, fast::normalize(_12000 + _4788)), 0.0), _3371._m1.w) * _3371._m1.z) * step(0.0, _5053))));
            }
            _26223 = _26225;
        }
        else
        {
            _26223 = _26224;
        }
        _26222 = _26223;
    }
    else
    {
        float4 _25300;
        if (_4444)
        {
            float4 _25284;
            if (_24436.x > 0.0)
            {
                _25284 = _4880.sample(_3028, _24455, gradient2d(_24474.xy, _24474.zw)) * _24436.x;
            }
            else
            {
                _25284 = float4(0.0);
            }
            float4 _25298;
            if (_24436.y > 0.0)
            {
                _25298 = _25284 + (_4880.sample(_3028, _24499, gradient2d(_24519.xy, _24519.zw)) * _24436.y);
            }
            else
            {
                _25298 = _25284;
            }
            float4 _25299;
            if (_24436.z > 0.0)
            {
                _25299 = _25298 + (_4880.sample(_3028, _24546, gradient2d(_24568.xy, _24568.zw)) * _24436.z);
            }
            else
            {
                _25299 = _25298;
            }
            _25300 = _25299;
        }
        else
        {
            _25300 = _4880.sample(_3028, _4440);
        }
        float _5109 = fast::clamp((_3371._m4.x * _25300.z) * in.m_5105.y, 0.0, 1.0);
        float _5120 = fast::clamp((_3371._m4.y * _25300.y) * in.m_5105.x, 0.04500000178813934326171875, 1.0);
        float _25447;
        float _25465;
        if (_25317 > 0.0)
        {
            _25465 = mix(_5109, _25390.y, _25317);
            _25447 = mix(_5120, fast::max(_25390.x, 0.04500000178813934326171875), _25317);
        }
        else
        {
            _25465 = _5109;
            _25447 = _5120;
        }
        float _5139 = _25447 * _25447;
        float3 _5144 = _25456 * (1.0 - _25465);
        float3 _5150 = mix(float3(0.039999999105930328369140625), _25456, float3(_25465));
        bool _5154 = _24588 > 0.0;
        float3 _25520;
        if (_5154)
        {
            float3 _5159 = dfdx(in.m_4060);
            float3 _5161 = dfdy(in.m_4060);
            float3 _5162 = cross(_5159, _5161);
            float3 _25521;
            if (dot(_5162, _5162) > 9.9999996826552253889678874634872e-21)
            {
                _25521 = fast::normalize((fast::normalize(_5162) * ((dot(_5162, _4788) < 0.0) ? (-1.0) : 1.0)) + (_25475 - _4553));
            }
            else
            {
                _25521 = _25475;
            }
            _25520 = _25521;
        }
        else
        {
            _25520 = _25475;
        }
        float _5188 = fast::max(dot(_25520, _4788), 9.9999997473787516355514526367188e-05);
        float _5197 = dot(_25520, _4781);
        float _5198 = fast::clamp(_5197, 0.0, 1.0);
        float _5203 = fast::clamp(dot(_25520, _4793), 0.0, 1.0);
        float _5208 = fast::clamp(dot(_4788, _4793), 0.0, 1.0);
        float _25524;
        float _25525;
        if (_5154)
        {
            _25525 = fast::max(_5188, 0.5);
            _25524 = fast::max(_5208, 0.5);
        }
        else
        {
            _25525 = _5188;
            _25524 = _5208;
        }
        float3 _13119 = float3(1.0) - _5150;
        float3 _13122 = _5150 + (_13119 * powr(1.0 - _25524, 5.0));
        float _13129 = _5139 * _5139;
        float _13134 = _13129 - 1.0;
        float _13136 = ((_5203 * _5203) * _13134) + 1.0;
        float _13156 = 1.0 - _13129;
        float _13160 = sqrt(((_25525 * _25525) * _13156) + _13129);
        float3 _5254 = (((((float3(1.0) - _13122) * _5144) * fast::clamp(dot(_25475, _4781), 0.0, 1.0)) + (((_13122 * ((_13129 / ((3.1415927410125732421875 * _13136) * _13136)) * (0.5 / fast::max((_5198 * _13160) + (_25525 * sqrt(((_5198 * _5198) * _13156) + _13129)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _5198)) * _4843) * _25536;
        float3 _25653;
        if (_5154)
        {
            _25653 = _5254 + (((((_5144 * _4843) * _25536) * _24588) * fast::clamp(-_5197, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4788, _4781), 0.0, 1.0), 3.0))));
        }
        else
        {
            _25653 = _5254;
        }
        bool _5289 = _351._m29.x > 0.5;
        float3 _25575;
        float2 _25599;
        float3 _25611;
        if (_5289)
        {
            float4 _13193 = _3127.sample(_3129, (((float2(_25525, _25447) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _13252 = (_351._m29.z * _25475.x) - (_351._m29.w * _25475.z);
            float _13265 = (_351._m29.w * _25475.x) + (_351._m29.z * _25475.z);
            float _13283 = 1.09254801273345947265625 * _13252;
            spvUnsafeArray<float, 9> _22672 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25475.y, 0.48860299587249755859375 * _13265, 0.48860299587249755859375 * _13252, _13283 * _25475.y, (1.09254801273345947265625 * _25475.y) * _13265, 0.3153919875621795654296875 * (((3.0 * _13265) * _13265) - 1.0), _13283 * _13265, 0.546274006366729736328125 * ((_13252 * _13252) - (_25475.y * _25475.y)) });
            spvUnsafeArray<float, 9> _13197 = _22672;
            float3 _25557;
            _25557 = float3(0.0);
            for (int _25556 = 0; _25556 < 9; )
            {
                _25557 += (_3026.read(uint2((int2(496, 256) + int2(_25556, 0))), 0).xyz * _13197[_25556]);
                _25556++;
                continue;
            }
            float3 _5306 = reflect(-_4788, _25520);
            float _13378 = _5306.x;
            float _13383 = _5306.z;
            float2 _13415 = float2((precise::atan2((_351._m29.z * _13378) - (_351._m29.w * _13383), -((_351._m29.w * _13378) + (_351._m29.z * _13383))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5306.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _13347 = _25447 * 5.0;
            int _13350 = min(int(_13347), 4);
            float2 _13436 = (_13415 * float2(_3083[_13350].zw)) - float2(0.5);
            float2 _13438 = floor(_13436);
            float2 _13441 = _13436 - _13438;
            int _13444 = int(_13438.x);
            int _13447 = int(_13438.y);
            int _25560;
            if (_13444 < 0)
            {
                _25560 = _13444 + _3083[_13350].z;
            }
            else
            {
                _25560 = _13444;
            }
            int _25561;
            if (_25560 >= _3083[_13350].z)
            {
                _25561 = _25560 - _3083[_13350].z;
            }
            else
            {
                _25561 = _25560;
            }
            int _13467 = _25561 + 1;
            int _26879 = (_13467 == _3083[_13350].z) ? 0 : _13467;
            int _13482 = min((_13447 + 1), (_3083[_13350].w - 1));
            int _13484 = max(_13447, 0);
            float3 _13537 = float3(_13441.x);
            int _13357 = _13350 + 1;
            float2 _13569 = (_13415 * float2(_3083[_13357].zw)) - float2(0.5);
            float2 _13571 = floor(_13569);
            float2 _13574 = _13569 - _13571;
            int _13577 = int(_13571.x);
            int _13580 = int(_13571.y);
            int _25567;
            if (_13577 < 0)
            {
                _25567 = _13577 + _3083[_13357].z;
            }
            else
            {
                _25567 = _13577;
            }
            int _25568;
            if (_25567 >= _3083[_13357].z)
            {
                _25568 = _25567 - _3083[_13357].z;
            }
            else
            {
                _25568 = _25567;
            }
            int _13600 = _25568 + 1;
            int _26880 = (_13600 == _3083[_13357].z) ? 0 : _13600;
            int _13615 = min((_13580 + 1), (_3083[_13357].w - 1));
            int _13617 = max(_13580, 0);
            float3 _13670 = float3(_13574.x);
            float3 _13372 = mix(mix(mix(_3026.read(uint2((_3083[_13350].xy + int2(_25561, _13484))), 0).xyz, _3026.read(uint2((_3083[_13350].xy + int2(_26879, _13484))), 0).xyz, _13537), mix(_3026.read(uint2((_3083[_13350].xy + int2(_25561, _13482))), 0).xyz, _3026.read(uint2((_3083[_13350].xy + int2(_26879, _13482))), 0).xyz, _13537), float3(_13441.y)), mix(mix(_3026.read(uint2((_3083[_13357].xy + int2(_25568, _13617))), 0).xyz, _3026.read(uint2((_3083[_13357].xy + int2(_26880, _13617))), 0).xyz, _13670), mix(_3026.read(uint2((_3083[_13357].xy + int2(_25568, _13615))), 0).xyz, _3026.read(uint2((_3083[_13357].xy + int2(_26880, _13615))), 0).xyz, _13670), float3(_13574.y)), float3(_13347 - float(_13350))) * _351._m29.y;
            _25611 = fast::max(_25557, float3(0.0)) * _351._m29.y;
            _25599 = _13193.xy;
            _25575 = _13372;
        }
        else
        {
            float4 _13688 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _25447) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _13690 = _13688.x;
            float3 _13725 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25475.y * 0.5) + 0.5)) * _351._m8.w;
            _25611 = _13725;
            _25599 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_13690 * _13690, exp2((-9.27999973297119140625) * _25525)) * _13690) + _13688.y)) + _13688.zw;
            _25575 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4788, _25520).y * 0.5) + 0.5)) * _351._m8.w, _13725, float3(_25447));
        }
        bool _5338;
        if (_4847)
        {
            _5338 = _351._m33.z > 0.5;
        }
        else
        {
            _5338 = _4847;
        }
        float3 _25620;
        if (_5338)
        {
            float3 _25596;
            do
            {
                float _13804 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4799, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25447));
                if (_13804 <= 0.0)
                {
                    _25596 = _25575;
                    break;
                }
                float4 _13829 = _351._m30 * float4(in.m_4060 + ((_25475 - (_351._m31.xyz * dot(_25475, _351._m31.xyz))) * _351._m32.w), 1.0);
                float2 _13842 = ((float2(_13829.x, -_13829.y) / float2(_13829.w)) * 0.5) + float2(0.5);
                float _13846 = _351._m32.z * _25447;
                float3 _25594;
                float _25595;
                _25595 = 0.0;
                _25594 = float3(0.0);
                for (int _25593 = 0; _25593 < 12; )
                {
                    float _13853 = float(_25593);
                    float _13861 = _13853 * 2.3999631404876708984375;
                    float2 _13873 = _13842 + (float2(cos(_13861) * _351._m33.y, sin(_13861)) * (sqrt((_13853 + 0.5) * 0.083333335816860198974609375) * _13846));
                    float2 _13878 = fast::min(_13873, float2(1.0) - _13873);
                    float _13884 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_13878.x, _13878.y));
                    float4 _13892 = _4373.sample(_3028, fast::clamp(_13873, float2(0.0), float2(1.0)), level(0.0));
                    float3 _13894 = _13892.xyz;
                    _25595 += (_13892.w * _13884);
                    _25594 += ((_13894 / (float3(1.0) - fast::min(_13894, float3(0.99500000476837158203125)))) * _13884);
                    _25593++;
                    continue;
                }
                _25596 = mix(_25575, (_25594 * float3(0.083333335816860198974609375)) + (_25575 * (1.0 - (_25595 * 0.083333335816860198974609375))), float3(_13804));
                break;
            } while(false);
            _25620 = _25596;
        }
        else
        {
            _25620 = _25575;
        }
        float3 _5358 = (_5150 * _25599.x) + float3(_25599.y);
        float3 _5363 = (float3(1.0) - _5358) * _5144;
        float3 _5374 = _25653 + (((_5363 * _25611) + (_5358 * _25620)) * _25639);
        float3 _26148;
        if ((_351._m34.x + _351._m34.y) > 0.5)
        {
            float3 _25661;
            if (_351._m34.y > 0.5)
            {
                int _14050 = int(_351._m34.y);
                int _14053 = int(_351._m34.x);
                float3 _25660;
                _25660 = _25611;
                float3 _26696;
                for (int _25659 = 0; _25659 < _14050; _25660 = _26696, _25659++)
                {
                    int _14065 = 8 * (_14053 + _25659);
                    float4 _14274 = as_type<float4>(_1777._m0[_14065 + 3]);
                    float4 _14318 = as_type<float4>(_1777._m0[_14065]);
                    float4 _14324 = as_type<float4>(_1777._m0[_14065 + 1]);
                    float4 _14330 = as_type<float4>(_1777._m0[_14065 + 2]);
                    float3 _14292 = _14318.xyz;
                    float _14296 = _14318.w;
                    float3 _14299 = _14324.xyz;
                    float _14303 = _14324.w;
                    float3 _14306 = _14330.xyz;
                    float _14310 = _14330.w;
                    float3 _14312 = float3(dot(_14292, in.m_4060) + _14296, dot(_14299, in.m_4060) + _14303, dot(_14306, in.m_4060) + _14310);
                    float3 _14074 = _14274.xyz;
                    float _14076 = _14274.w;
                    float _26190;
                    do
                    {
                        float3 _14342 = _14074 - abs(_14312);
                        float _14350 = fast::min(_14342.x, fast::min(_14342.y, _14342.z));
                        if (_14350 <= 0.0)
                        {
                            _26190 = 0.0;
                            break;
                        }
                        if (_14076 <= 0.0)
                        {
                            _26190 = 1.0;
                            break;
                        }
                        float _14362 = fast::min(_14350 / _14076, 1.0);
                        _26190 = (_14362 * _14362) * (3.0 - (2.0 * _14362));
                        break;
                    } while(false);
                    if (_26190 <= 0.0)
                    {
                        _26696 = _25660;
                        continue;
                    }
                    float3 _14085 = as_type<float4>(_1777._m0[_14065 + 4]).xyz;
                    float4 _14383 = as_type<float4>(_1777._m0[_14065 + 5]);
                    int _14389 = int(((device uint*)&_1777._m0[_14065 + 6])[0u]);
                    float _14399 = dot(_14292, _25475);
                    float _14405 = dot(_14299, _25475);
                    float _14411 = dot(_14306, _25475);
                    float3 _14412 = float3(_14399, _14405, _14411);
                    float3 _14105 = (in.m_4060 + (_25475 * _14383.x)) + (_4788 * _14383.y);
                    float3 _14124 = fast::clamp((((float3(dot(_14292, _14105) + _14296, dot(_14299, _14105) + _14303, dot(_14306, _14105) + _14310) + _14074) / fast::max(_14074 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _14085) - float3(0.5), float3(0.0), _14085 - float3(1.0));
                    int3 _14126 = int3(_14085);
                    int3 _14133 = min(int3(_14124), max((_14126 - int3(2)), int3(0)));
                    float3 _14137 = _14124 - float3(_14133);
                    float _14492 = 0.48860299587249755859375 * _14405;
                    float _14495 = 0.48860299587249755859375 * _14411;
                    float _14498 = 0.48860299587249755859375 * _14399;
                    float _14503 = 1.09254801273345947265625 * _14399;
                    float _14506 = _14503 * _14405;
                    float _14512 = (1.09254801273345947265625 * _14405) * _14411;
                    float _14520 = 0.3153919875621795654296875 * (((3.0 * _14411) * _14411) - 1.0);
                    float _14526 = _14503 * _14411;
                    float _14540 = 0.546274006366729736328125 * ((_14399 * _14399) - (_14405 * _14405));
                    int3 _14559 = _14126 - int3(1);
                    int3 _14560 = min(_14133, _14559);
                    int _14565 = _14126.x;
                    int _14569 = _14126.y;
                    int _14577 = _14389 + ((_14560.x + (_14565 * (_14560.y + (_14569 * _14560.z)))) * 4);
                    float3 _14580 = float3(1.0) - _14137;
                    float3 _14598 = (((((float3(_14560) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _14608 = dot(_14598 * rsqrt(fast::max(dot(_14598, _14598), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    float _14611 = _14580.x;
                    float _14613 = _14580.y;
                    float _14614 = _14611 * _14613;
                    float _14616 = _14580.z;
                    int _14640 = _14577 + 3;
                    float _14626 = ((_14614 * _14616) * ((0.25 * (_14608 * _14608)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14640])[1u])).y > 0.5);
                    int _14670 = _14577 + 1;
                    int _14674 = _14577 + 2;
                    float2 _14686 = float2(as_type<half2>(_1777._m0[_14577].y));
                    float2 _14695 = float2(as_type<half2>(_1777._m0[_14670].x));
                    float2 _14704 = float2(as_type<half2>(_1777._m0[_14670].w));
                    float2 _14713 = float2(as_type<half2>(_1777._m0[_14674].z));
                    float3 _14801 = (((((((float3(float2(as_type<half2>(_1777._m0[_14577].x)), _14686.x) * 0.2820949852466583251953125) + (float3(_14686.y, float2(as_type<half2>(_1777._m0[_14577].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_14577].w)), _14695.x) * _14495)) + (float3(_14695.y, float2(as_type<half2>(_1777._m0[_14670].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_14670].z)), _14704.x) * _14506)) + (float3(_14704.y, float2(as_type<half2>(_1777._m0[_14674].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_14674].y)), _14713.x) * _14520)) + (float3(_14713.y, float2(as_type<half2>(_1777._m0[_14674].w))) * _14526);
                    int3 _14829 = min((_14133 + int3(1, 0, 0)), _14559);
                    int _14846 = _14389 + ((_14829.x + (_14565 * (_14829.y + (_14569 * _14829.z)))) * 4);
                    float3 _14867 = (((((float3(_14829) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _14877 = dot(_14867 * rsqrt(fast::max(dot(_14867, _14867), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    float _14883 = _14137.x * _14613;
                    int _14909 = _14846 + 3;
                    float _14895 = ((_14883 * _14616) * ((0.25 * (_14877 * _14877)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_14909])[1u])).y > 0.5);
                    int _14939 = _14846 + 1;
                    int _14943 = _14846 + 2;
                    float2 _14955 = float2(as_type<half2>(_1777._m0[_14846].y));
                    float2 _14964 = float2(as_type<half2>(_1777._m0[_14939].x));
                    float2 _14973 = float2(as_type<half2>(_1777._m0[_14939].w));
                    float2 _14982 = float2(as_type<half2>(_1777._m0[_14943].z));
                    float3 _15070 = (((((((float3(float2(as_type<half2>(_1777._m0[_14846].x)), _14955.x) * 0.2820949852466583251953125) + (float3(_14955.y, float2(as_type<half2>(_1777._m0[_14846].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_14846].w)), _14964.x) * _14495)) + (float3(_14964.y, float2(as_type<half2>(_1777._m0[_14939].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_14939].z)), _14973.x) * _14506)) + (float3(_14973.y, float2(as_type<half2>(_1777._m0[_14943].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_14943].y)), _14982.x) * _14520)) + (float3(_14982.y, float2(as_type<half2>(_1777._m0[_14943].w))) * _14526);
                    int3 _15098 = min((_14133 + int3(0, 1, 0)), _14559);
                    int _15115 = _14389 + ((_15098.x + (_14565 * (_15098.y + (_14569 * _15098.z)))) * 4);
                    float3 _15136 = (((((float3(_15098) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _15146 = dot(_15136 * rsqrt(fast::max(dot(_15136, _15136), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    float _15152 = _14611 * _14137.y;
                    int _15178 = _15115 + 3;
                    float _15164 = ((_15152 * _14616) * ((0.25 * (_15146 * _15146)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15178])[1u])).y > 0.5);
                    int _15208 = _15115 + 1;
                    int _15212 = _15115 + 2;
                    float2 _15224 = float2(as_type<half2>(_1777._m0[_15115].y));
                    float2 _15233 = float2(as_type<half2>(_1777._m0[_15208].x));
                    float2 _15242 = float2(as_type<half2>(_1777._m0[_15208].w));
                    float2 _15251 = float2(as_type<half2>(_1777._m0[_15212].z));
                    float3 _15339 = (((((((float3(float2(as_type<half2>(_1777._m0[_15115].x)), _15224.x) * 0.2820949852466583251953125) + (float3(_15224.y, float2(as_type<half2>(_1777._m0[_15115].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_15115].w)), _15233.x) * _14495)) + (float3(_15233.y, float2(as_type<half2>(_1777._m0[_15208].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_15208].z)), _15242.x) * _14506)) + (float3(_15242.y, float2(as_type<half2>(_1777._m0[_15212].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_15212].y)), _15251.x) * _14520)) + (float3(_15251.y, float2(as_type<half2>(_1777._m0[_15212].w))) * _14526);
                    int3 _15367 = min((_14133 + int3(1, 1, 0)), _14559);
                    int _15384 = _14389 + ((_15367.x + (_14565 * (_15367.y + (_14569 * _15367.z)))) * 4);
                    float3 _15405 = (((((float3(_15367) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _15415 = dot(_15405 * rsqrt(fast::max(dot(_15405, _15405), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    float _15421 = _14137.x * _14137.y;
                    int _15447 = _15384 + 3;
                    float _15433 = ((_15421 * _14616) * ((0.25 * (_15415 * _15415)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15447])[1u])).y > 0.5);
                    int _15477 = _15384 + 1;
                    int _15481 = _15384 + 2;
                    float2 _15493 = float2(as_type<half2>(_1777._m0[_15384].y));
                    float2 _15502 = float2(as_type<half2>(_1777._m0[_15477].x));
                    float2 _15511 = float2(as_type<half2>(_1777._m0[_15477].w));
                    float2 _15520 = float2(as_type<half2>(_1777._m0[_15481].z));
                    float3 _15608 = (((((((float3(float2(as_type<half2>(_1777._m0[_15384].x)), _15493.x) * 0.2820949852466583251953125) + (float3(_15493.y, float2(as_type<half2>(_1777._m0[_15384].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_15384].w)), _15502.x) * _14495)) + (float3(_15502.y, float2(as_type<half2>(_1777._m0[_15477].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_15477].z)), _15511.x) * _14506)) + (float3(_15511.y, float2(as_type<half2>(_1777._m0[_15481].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_15481].y)), _15520.x) * _14520)) + (float3(_15520.y, float2(as_type<half2>(_1777._m0[_15481].w))) * _14526);
                    int3 _15636 = min((_14133 + int3(0, 0, 1)), _14559);
                    int _15653 = _14389 + ((_15636.x + (_14565 * (_15636.y + (_14569 * _15636.z)))) * 4);
                    float3 _15674 = (((((float3(_15636) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _15684 = dot(_15674 * rsqrt(fast::max(dot(_15674, _15674), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    int _15716 = _15653 + 3;
                    float _15702 = ((_14614 * _14137.z) * ((0.25 * (_15684 * _15684)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15716])[1u])).y > 0.5);
                    int _15746 = _15653 + 1;
                    int _15750 = _15653 + 2;
                    float2 _15762 = float2(as_type<half2>(_1777._m0[_15653].y));
                    float2 _15771 = float2(as_type<half2>(_1777._m0[_15746].x));
                    float2 _15780 = float2(as_type<half2>(_1777._m0[_15746].w));
                    float2 _15789 = float2(as_type<half2>(_1777._m0[_15750].z));
                    float3 _15877 = (((((((float3(float2(as_type<half2>(_1777._m0[_15653].x)), _15762.x) * 0.2820949852466583251953125) + (float3(_15762.y, float2(as_type<half2>(_1777._m0[_15653].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_15653].w)), _15771.x) * _14495)) + (float3(_15771.y, float2(as_type<half2>(_1777._m0[_15746].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_15746].z)), _15780.x) * _14506)) + (float3(_15780.y, float2(as_type<half2>(_1777._m0[_15750].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_15750].y)), _15789.x) * _14520)) + (float3(_15789.y, float2(as_type<half2>(_1777._m0[_15750].w))) * _14526);
                    float4 _14204 = (((float4((_14801 + (float3(float2(as_type<half2>(_1777._m0[_14640].x)), float2(as_type<half2>(_1777._m0[_14640].y)).x) * _14540)) * _14626, _14626) + float4((_15070 + (float3(float2(as_type<half2>(_1777._m0[_14909].x)), float2(as_type<half2>(_1777._m0[_14909].y)).x) * _14540)) * _14895, _14895)) + float4((_15339 + (float3(float2(as_type<half2>(_1777._m0[_15178].x)), float2(as_type<half2>(_1777._m0[_15178].y)).x) * _14540)) * _15164, _15164)) + float4((_15608 + (float3(float2(as_type<half2>(_1777._m0[_15447].x)), float2(as_type<half2>(_1777._m0[_15447].y)).x) * _14540)) * _15433, _15433)) + float4((_15877 + (float3(float2(as_type<half2>(_1777._m0[_15716].x)), float2(as_type<half2>(_1777._m0[_15716].y)).x) * _14540)) * _15702, _15702);
                    int3 _15905 = min((_14133 + int3(1, 0, 1)), _14559);
                    int _15922 = _14389 + ((_15905.x + (_14565 * (_15905.y + (_14569 * _15905.z)))) * 4);
                    float3 _15943 = (((((float3(_15905) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _15953 = dot(_15943 * rsqrt(fast::max(dot(_15943, _15943), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    int _15985 = _15922 + 3;
                    float _15971 = ((_14883 * _14137.z) * ((0.25 * (_15953 * _15953)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_15985])[1u])).y > 0.5);
                    int _16015 = _15922 + 1;
                    int _16019 = _15922 + 2;
                    float2 _16031 = float2(as_type<half2>(_1777._m0[_15922].y));
                    float2 _16040 = float2(as_type<half2>(_1777._m0[_16015].x));
                    float2 _16049 = float2(as_type<half2>(_1777._m0[_16015].w));
                    float2 _16058 = float2(as_type<half2>(_1777._m0[_16019].z));
                    float3 _16146 = (((((((float3(float2(as_type<half2>(_1777._m0[_15922].x)), _16031.x) * 0.2820949852466583251953125) + (float3(_16031.y, float2(as_type<half2>(_1777._m0[_15922].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_15922].w)), _16040.x) * _14495)) + (float3(_16040.y, float2(as_type<half2>(_1777._m0[_16015].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_16015].z)), _16049.x) * _14506)) + (float3(_16049.y, float2(as_type<half2>(_1777._m0[_16019].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_16019].y)), _16058.x) * _14520)) + (float3(_16058.y, float2(as_type<half2>(_1777._m0[_16019].w))) * _14526);
                    int3 _16174 = min((_14133 + int3(0, 1, 1)), _14559);
                    int _16191 = _14389 + ((_16174.x + (_14565 * (_16174.y + (_14569 * _16174.z)))) * 4);
                    float3 _16212 = (((((float3(_16174) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _16222 = dot(_16212 * rsqrt(fast::max(dot(_16212, _16212), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    int _16254 = _16191 + 3;
                    float _16240 = ((_15152 * _14137.z) * ((0.25 * (_16222 * _16222)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16254])[1u])).y > 0.5);
                    int _16284 = _16191 + 1;
                    int _16288 = _16191 + 2;
                    float2 _16300 = float2(as_type<half2>(_1777._m0[_16191].y));
                    float2 _16309 = float2(as_type<half2>(_1777._m0[_16284].x));
                    float2 _16318 = float2(as_type<half2>(_1777._m0[_16284].w));
                    float2 _16327 = float2(as_type<half2>(_1777._m0[_16288].z));
                    float3 _16415 = (((((((float3(float2(as_type<half2>(_1777._m0[_16191].x)), _16300.x) * 0.2820949852466583251953125) + (float3(_16300.y, float2(as_type<half2>(_1777._m0[_16191].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_16191].w)), _16309.x) * _14495)) + (float3(_16309.y, float2(as_type<half2>(_1777._m0[_16284].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_16284].z)), _16318.x) * _14506)) + (float3(_16318.y, float2(as_type<half2>(_1777._m0[_16288].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_16288].y)), _16327.x) * _14520)) + (float3(_16327.y, float2(as_type<half2>(_1777._m0[_16288].w))) * _14526);
                    int3 _16443 = min((_14133 + int3(1)), _14559);
                    int _16460 = _14389 + ((_16443.x + (_14565 * (_16443.y + (_14569 * _16443.z)))) * 4);
                    float3 _16481 = (((((float3(_16443) + float3(0.5)) / _14085) * _14074) * 2.0) - _14074) - _14312;
                    float _16491 = dot(_16481 * rsqrt(fast::max(dot(_16481, _16481), 1.0000000133514319600180897396058e-10)), _14412) + 1.0;
                    int _16523 = _16460 + 3;
                    float _16509 = ((_15421 * _14137.z) * ((0.25 * (_16491 * _16491)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_16523])[1u])).y > 0.5);
                    int _16553 = _16460 + 1;
                    int _16557 = _16460 + 2;
                    float2 _16569 = float2(as_type<half2>(_1777._m0[_16460].y));
                    float2 _16578 = float2(as_type<half2>(_1777._m0[_16553].x));
                    float2 _16587 = float2(as_type<half2>(_1777._m0[_16553].w));
                    float2 _16596 = float2(as_type<half2>(_1777._m0[_16557].z));
                    float3 _16684 = (((((((float3(float2(as_type<half2>(_1777._m0[_16460].x)), _16569.x) * 0.2820949852466583251953125) + (float3(_16569.y, float2(as_type<half2>(_1777._m0[_16460].z))) * _14492)) + (float3(float2(as_type<half2>(_1777._m0[_16460].w)), _16578.x) * _14495)) + (float3(_16578.y, float2(as_type<half2>(_1777._m0[_16553].y))) * _14498)) + (float3(float2(as_type<half2>(_1777._m0[_16553].z)), _16587.x) * _14506)) + (float3(_16587.y, float2(as_type<half2>(_1777._m0[_16557].x))) * _14512)) + (float3(float2(as_type<half2>(_1777._m0[_16557].y)), _16596.x) * _14520)) + (float3(_16596.y, float2(as_type<half2>(_1777._m0[_16557].w))) * _14526);
                    float4 _14243 = ((_14204 + float4((_16146 + (float3(float2(as_type<half2>(_1777._m0[_15985].x)), float2(as_type<half2>(_1777._m0[_15985].y)).x) * _14540)) * _15971, _15971)) + float4((_16415 + (float3(float2(as_type<half2>(_1777._m0[_16254].x)), float2(as_type<half2>(_1777._m0[_16254].y)).x) * _14540)) * _16240, _16240)) + float4((_16684 + (float3(float2(as_type<half2>(_1777._m0[_16523].x)), float2(as_type<half2>(_1777._m0[_16523].y)).x) * _14540)) * _16509, _16509);
                    float _14247 = _14243.w;
                    float3 _26697;
                    if (_14247 > 9.9999997473787516355514526367188e-06)
                    {
                        _26697 = mix(_25660, (fast::max(_14243.xyz, float3(0.0)) / float3(_14247)) * _14383.z, float3(_26190));
                    }
                    else
                    {
                        _26697 = _25660;
                    }
                    _26696 = _26697;
                }
                _25661 = _25660;
            }
            else
            {
                _25661 = _25611;
            }
            float3 _25889;
            if (_351._m34.x > 0.5)
            {
                float3 _25698;
                if (_5289)
                {
                    float3 _5419 = reflect(-_4788, _25520);
                    float _16749 = _5419.x;
                    float _16754 = _5419.z;
                    float2 _16786 = float2((precise::atan2((_351._m29.z * _16749) - (_351._m29.w * _16754), -((_351._m29.w * _16749) + (_351._m29.z * _16754))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_5419.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16718 = _25447 * 5.0;
                    int _16721 = min(int(_16718), 4);
                    float2 _16807 = (_16786 * float2(_3083[_16721].zw)) - float2(0.5);
                    float2 _16809 = floor(_16807);
                    float2 _16812 = _16807 - _16809;
                    int _16815 = int(_16809.x);
                    int _16818 = int(_16809.y);
                    int _25684;
                    if (_16815 < 0)
                    {
                        _25684 = _16815 + _3083[_16721].z;
                    }
                    else
                    {
                        _25684 = _16815;
                    }
                    int _25685;
                    if (_25684 >= _3083[_16721].z)
                    {
                        _25685 = _25684 - _3083[_16721].z;
                    }
                    else
                    {
                        _25685 = _25684;
                    }
                    int _16838 = _25685 + 1;
                    int _26881 = (_16838 == _3083[_16721].z) ? 0 : _16838;
                    int _16853 = min((_16818 + 1), (_3083[_16721].w - 1));
                    int _16855 = max(_16818, 0);
                    float3 _16908 = float3(_16812.x);
                    int _16728 = _16721 + 1;
                    float2 _16940 = (_16786 * float2(_3083[_16728].zw)) - float2(0.5);
                    float2 _16942 = floor(_16940);
                    float2 _16945 = _16940 - _16942;
                    int _16948 = int(_16942.x);
                    int _16951 = int(_16942.y);
                    int _25691;
                    if (_16948 < 0)
                    {
                        _25691 = _16948 + _3083[_16728].z;
                    }
                    else
                    {
                        _25691 = _16948;
                    }
                    int _25692;
                    if (_25691 >= _3083[_16728].z)
                    {
                        _25692 = _25691 - _3083[_16728].z;
                    }
                    else
                    {
                        _25692 = _25691;
                    }
                    int _16971 = _25692 + 1;
                    int _26882 = (_16971 == _3083[_16728].z) ? 0 : _16971;
                    int _16986 = min((_16951 + 1), (_3083[_16728].w - 1));
                    int _16988 = max(_16951, 0);
                    float3 _17041 = float3(_16945.x);
                    float3 _16743 = mix(mix(mix(_3026.read(uint2((_3083[_16721].xy + int2(_25685, _16855))), 0).xyz, _3026.read(uint2((_3083[_16721].xy + int2(_26881, _16855))), 0).xyz, _16908), mix(_3026.read(uint2((_3083[_16721].xy + int2(_25685, _16853))), 0).xyz, _3026.read(uint2((_3083[_16721].xy + int2(_26881, _16853))), 0).xyz, _16908), float3(_16812.y)), mix(mix(_3026.read(uint2((_3083[_16728].xy + int2(_25692, _16988))), 0).xyz, _3026.read(uint2((_3083[_16728].xy + int2(_26882, _16988))), 0).xyz, _17041), mix(_3026.read(uint2((_3083[_16728].xy + int2(_25692, _16986))), 0).xyz, _3026.read(uint2((_3083[_16728].xy + int2(_26882, _16986))), 0).xyz, _17041), float3(_16945.y)), float3(_16718 - float(_16721))) * _351._m29.y;
                    _25698 = _16743;
                }
                else
                {
                    _25698 = mix(mix(_351._m9.xyz, _351._m8.xyz, float3((reflect(-_4788, _25520).y * 0.5) + 0.5)) * _351._m8.w, _25611, float3(_25447));
                }
                float3 _5439 = reflect(-_4788, _25520);
                int _17107 = int(_351._m34.x);
                float _25714;
                float3 _25780;
                _25780 = float3(0.0);
                _25714 = 0.0;
                float _26710;
                float3 _26711;
                for (int _25713 = 0; _25713 < _17107; _25780 = _26711, _25714 = _26710, _25713++)
                {
                    if (_25714 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _17119 = _25713 * 8;
                    float4 _17234 = as_type<float4>(_1777._m0[_17119]);
                    float4 _17240 = as_type<float4>(_1777._m0[_17119 + 1]);
                    float4 _17246 = as_type<float4>(_1777._m0[_17119 + 2]);
                    float3 _17208 = _17234.xyz;
                    float3 _17215 = _17240.xyz;
                    float3 _17222 = _17246.xyz;
                    float3 _17228 = float3(dot(_17208, in.m_4060) + _17234.w, dot(_17215, in.m_4060) + _17240.w, dot(_17222, in.m_4060) + _17246.w);
                    float4 _17252 = as_type<float4>(_1777._m0[_17119 + 3]);
                    float _17130 = _17252.w;
                    float _25715;
                    do
                    {
                        float3 _17264 = _17252.xyz - abs(_17228);
                        float _17272 = fast::min(_17264.x, fast::min(_17264.y, _17264.z));
                        if (_17272 <= 0.0)
                        {
                            _25715 = 0.0;
                            break;
                        }
                        if (_17130 <= 0.0)
                        {
                            _25715 = 1.0;
                            break;
                        }
                        float _17284 = fast::min(_17272 / _17130, 1.0);
                        _25715 = (_17284 * _17284) * (3.0 - (2.0 * _17284));
                        break;
                    } while(false);
                    if (_25715 <= 0.0)
                    {
                        _26711 = _25780;
                        _26710 = _25714;
                        continue;
                    }
                    float4 _17299 = as_type<float4>(_1777._m0[_17119 + 4]);
                    float4 _17305 = as_type<float4>(_1777._m0[_17119 + 5]);
                    float3 _17328 = float3(dot(_17208, _5439), dot(_17215, _5439), dot(_17222, _5439));
                    float3 _25717;
                    if (_17299.w > 0.5)
                    {
                        float3 _17152 = _17299.xyz;
                        float3 _17358 = -_17152;
                        float3 _17360 = fast::clamp(_17228, _17358, _17152);
                        float3 _17370 = step(float3(9.9999999747524270787835121154785e-07), abs(_17328));
                        float3 _17380 = mix(float3(1000000015047466219876688855040.0), (mix(_17358, _17152, step(float3(0.0), _17328)) - _17360) / mix(float3(9.9999999747524270787835121154785e-07), _17328, _17370), _17370);
                        float3 _17396 = (_17360 + (_17328 * fast::max(fast::min(_17380.x, fast::min(_17380.y, _17380.z)), 0.0))) - _17305.xyz;
                        float3 _25716;
                        if (dot(_17396, _17396) > 9.9999999600419720025001879548654e-13)
                        {
                            _25716 = fast::normalize(_17396);
                        }
                        else
                        {
                            _25716 = _17328;
                        }
                        _25717 = _25716;
                    }
                    else
                    {
                        _25717 = _17328;
                    }
                    int _17413 = int(((device uint*)&_1777._m0[_17119 + 6])[0u]);
                    float2 _17463 = float2((precise::atan2(_25717.x, -_25717.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_25717.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _17429 = _25447 * 5.0;
                    int _17432 = min(int(_17429), 4);
                    int _17503 = _17413 + _1848[_17432].x;
                    float2 _17510 = (_17463 * float2(_1848[_17432].yz)) - float2(0.5);
                    float2 _17512 = floor(_17510);
                    float2 _17515 = _17510 - _17512;
                    int _17518 = int(_17512.x);
                    int _17521 = int(_17512.y);
                    int _25718;
                    if (_17518 < 0)
                    {
                        _25718 = _17518 + _1848[_17432].y;
                    }
                    else
                    {
                        _25718 = _17518;
                    }
                    int _25719;
                    if (_25718 >= _1848[_17432].y)
                    {
                        _25719 = _25718 - _1848[_17432].y;
                    }
                    else
                    {
                        _25719 = _25718;
                    }
                    int _17541 = _25719 + 1;
                    int _26883 = (_17541 == _1848[_17432].y) ? 0 : _17541;
                    int _17609 = _17503 + (max(_17521, 0) * _1848[_17432].y);
                    int _17611 = _17609 + _25719;
                    int _17613 = _17611 >> 1;
                    uint2 _25725;
                    if ((_17611 & 1) == 0)
                    {
                        _25725 = _1777._m0[_17613].xy;
                    }
                    else
                    {
                        _25725 = _1777._m0[_17613].zw;
                    }
                    int _17649 = _17609 + _26883;
                    int _17651 = _17649 >> 1;
                    uint2 _25727;
                    if ((_17649 & 1) == 0)
                    {
                        _25727 = _1777._m0[_17651].xy;
                    }
                    else
                    {
                        _25727 = _1777._m0[_17651].zw;
                    }
                    int _17685 = _17503 + (min((_17521 + 1), (_1848[_17432].z - 1)) * _1848[_17432].y);
                    int _17687 = _17685 + _25719;
                    int _17689 = _17687 >> 1;
                    uint2 _25730;
                    if ((_17687 & 1) == 0)
                    {
                        _25730 = _1777._m0[_17689].xy;
                    }
                    else
                    {
                        _25730 = _1777._m0[_17689].zw;
                    }
                    int _17725 = _17685 + _26883;
                    int _17727 = _17725 >> 1;
                    uint2 _25731;
                    if ((_17725 & 1) == 0)
                    {
                        _25731 = _1777._m0[_17727].xy;
                    }
                    else
                    {
                        _25731 = _1777._m0[_17727].zw;
                    }
                    float3 _17587 = float3(_17515.x);
                    int _17438 = _17432 + 1;
                    int _17790 = _17413 + _1848[_17438].x;
                    float2 _17797 = (_17463 * float2(_1848[_17438].yz)) - float2(0.5);
                    float2 _17799 = floor(_17797);
                    float2 _17802 = _17797 - _17799;
                    int _17805 = int(_17799.x);
                    int _17808 = int(_17799.y);
                    int _25732;
                    if (_17805 < 0)
                    {
                        _25732 = _17805 + _1848[_17438].y;
                    }
                    else
                    {
                        _25732 = _17805;
                    }
                    int _25733;
                    if (_25732 >= _1848[_17438].y)
                    {
                        _25733 = _25732 - _1848[_17438].y;
                    }
                    else
                    {
                        _25733 = _25732;
                    }
                    int _17828 = _25733 + 1;
                    int _26884 = (_17828 == _1848[_17438].y) ? 0 : _17828;
                    int _17896 = _17790 + (max(_17808, 0) * _1848[_17438].y);
                    int _17898 = _17896 + _25733;
                    int _17900 = _17898 >> 1;
                    uint2 _25739;
                    if ((_17898 & 1) == 0)
                    {
                        _25739 = _1777._m0[_17900].xy;
                    }
                    else
                    {
                        _25739 = _1777._m0[_17900].zw;
                    }
                    int _17936 = _17896 + _26884;
                    int _17938 = _17936 >> 1;
                    uint2 _25741;
                    if ((_17936 & 1) == 0)
                    {
                        _25741 = _1777._m0[_17938].xy;
                    }
                    else
                    {
                        _25741 = _1777._m0[_17938].zw;
                    }
                    int _17972 = _17790 + (min((_17808 + 1), (_1848[_17438].z - 1)) * _1848[_17438].y);
                    int _17974 = _17972 + _25733;
                    int _17976 = _17974 >> 1;
                    uint2 _25744;
                    if ((_17974 & 1) == 0)
                    {
                        _25744 = _1777._m0[_17976].xy;
                    }
                    else
                    {
                        _25744 = _1777._m0[_17976].zw;
                    }
                    int _18012 = _17972 + _26884;
                    int _18014 = _18012 >> 1;
                    uint2 _25745;
                    if ((_18012 & 1) == 0)
                    {
                        _25745 = _1777._m0[_18014].xy;
                    }
                    else
                    {
                        _25745 = _1777._m0[_18014].zw;
                    }
                    float3 _17874 = float3(_17802.x);
                    float3 _17168 = mix(mix(mix(float3(float2(as_type<half2>(_25725.x)), float2(as_type<half2>(_25725.y)).x), float3(float2(as_type<half2>(_25727.x)), float2(as_type<half2>(_25727.y)).x), _17587), mix(float3(float2(as_type<half2>(_25730.x)), float2(as_type<half2>(_25730.y)).x), float3(float2(as_type<half2>(_25731.x)), float2(as_type<half2>(_25731.y)).x), _17587), float3(_17515.y)), mix(mix(float3(float2(as_type<half2>(_25739.x)), float2(as_type<half2>(_25739.y)).x), float3(float2(as_type<half2>(_25741.x)), float2(as_type<half2>(_25741.y)).x), _17874), mix(float3(float2(as_type<half2>(_25744.x)), float2(as_type<half2>(_25744.y)).x), float3(float2(as_type<half2>(_25745.x)), float2(as_type<half2>(_25745.y)).x), _17874), float3(_17802.y)), float3(_17429 - float(_17432))) * _17305.w;
                    float _17172 = _25715 * (1.0 - _25714);
                    _26711 = _25780 + (_17168 * _17172);
                    _26710 = _25714 + _17172;
                }
                float3 _17190 = _25780 + (_25698 * (1.0 - _25714));
                bool _5456;
                if (_4847)
                {
                    _5456 = _351._m33.z > 0.5;
                }
                else
                {
                    _5456 = _4847;
                }
                float3 _25890;
                if (_5456)
                {
                    float3 _25856;
                    do
                    {
                        float _18099 = ((_351._m32.x * (1.0 - smoothstep(_351._m33.x * 0.5, _351._m33.x, abs(dot(_351._m31.xyz, in.m_4060) - _351._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4799, _351._m31.xyz))) * (1.0 - smoothstep(_351._m32.y * 0.5, _351._m32.y, _25447));
                        if (_18099 <= 0.0)
                        {
                            _25856 = _17190;
                            break;
                        }
                        float4 _18124 = _351._m30 * float4(in.m_4060 + ((_25475 - (_351._m31.xyz * dot(_25475, _351._m31.xyz))) * _351._m32.w), 1.0);
                        float2 _18137 = ((float2(_18124.x, -_18124.y) / float2(_18124.w)) * 0.5) + float2(0.5);
                        float _18141 = _351._m32.z * _25447;
                        float3 _25854;
                        float _25855;
                        _25855 = 0.0;
                        _25854 = float3(0.0);
                        for (int _25853 = 0; _25853 < 12; )
                        {
                            float _18148 = float(_25853);
                            float _18156 = _18148 * 2.3999631404876708984375;
                            float2 _18168 = _18137 + (float2(cos(_18156) * _351._m33.y, sin(_18156)) * (sqrt((_18148 + 0.5) * 0.083333335816860198974609375) * _18141));
                            float2 _18173 = fast::min(_18168, float2(1.0) - _18168);
                            float _18179 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_18173.x, _18173.y));
                            float4 _18187 = _4373.sample(_3028, fast::clamp(_18168, float2(0.0), float2(1.0)), level(0.0));
                            float3 _18189 = _18187.xyz;
                            _25855 += (_18187.w * _18179);
                            _25854 += ((_18189 / (float3(1.0) - fast::min(_18189, float3(0.99500000476837158203125)))) * _18179);
                            _25853++;
                            continue;
                        }
                        _25856 = mix(_17190, (_25854 * float3(0.083333335816860198974609375)) + (_17190 * (1.0 - (_25855 * 0.083333335816860198974609375))), float3(_18099));
                        break;
                    } while(false);
                    _25890 = _25856;
                }
                else
                {
                    _25890 = _17190;
                }
                _25889 = _25890;
            }
            else
            {
                _25889 = _25620;
            }
            _26148 = _5374 + (((_5363 * (_25661 - _25611)) + (_5358 * (_25889 - _25620))) * _25639);
        }
        else
        {
            _26148 = _5374;
        }
        float3 _26226;
        if (_351._m13.w > 0.5)
        {
            float2 _18253 = fast::clamp(floor(gl_FragCoord.xy * _351._m12.xy), float2(0.0), _351._m13.xy - float2(1.0));
            uint _18281 = uint((((fast::clamp(floor((log2(fast::max(dot(_351._m11.xyz, in.m_4060) + _351._m11.w, 9.9999999747524270787835121154785e-07)) * _351._m12.z) + _351._m12.w), 0.0, _351._m13.z - 1.0) * _351._m13.y) + _18253.y) * _351._m13.x) + _18253.x);
            uint _18283 = _18281 >> uint(2);
            uint _18285 = _18281 & 3u;
            uint _18289 = _4188._m0[_18283][_18285] & 65535u;
            uint _18291 = _4188._m0[_18283][_18285] >> uint(16);
            float3 _26147;
            _26147 = _26148;
            float3 _5585;
            spvUnsafeArray<float2, 3> _18855;
            spvUnsafeArray<float2, 3> _18856;
            spvUnsafeArray<float2, 3> _19218;
            spvUnsafeArray<float2, 3> _19219;
            for (uint _25991 = _18289; _25991 < (_18289 + _18291); _26147 = _5585, _25991++)
            {
                uint _18297 = _25991 / 3u;
                uint _18310 = (_4209._m0[_18297 >> uint(2)][_18297 & 3u] >> ((_25991 - (_18297 * 3u)) * 10u)) & 1023u;
                float3 _18327 = _4053._m0[_18310].xyz - in.m_4060;
                float _18330 = dot(_18327, _18327);
                float _18334 = _18330 * _4053._m0[_18310].w;
                float _18339 = fast::clamp(1.0 - (_18334 * _18334), 0.0, 1.0);
                float3 _18344 = _18327 * rsqrt(fast::max(_18330, 9.9999999392252902907785028219223e-09));
                float _18362 = fast::clamp((dot(-_18344, _4095._m0[_18310].xyz) * _4087._m0[_18310].w) + _4095._m0[_18310].w, 0.0, 1.0);
                float3 _18375 = _4087._m0[_18310].xyz * ((((_18339 * _18339) * _18362) * _18362) / fast::max(_18330, 9.9999997473787516355514526367188e-05));
                float3 _26145;
                if (_4804)
                {
                    float _26028;
                    do
                    {
                        uint _18413 = uint(_351._m21.z);
                        if (_18310 < _18413)
                        {
                            float _18435 = _351._m26[_18310].z * fast::max((_351._m15[_18310] * float4(in.m_4060, 1.0)).w, 0.0);
                            float4 _18459 = _351._m15[_18310] * float4((in.m_4060 + (_4799 * (_18435 * _351._m25.x))) + (_18344 * (_18435 * _351._m25.y)), 1.0);
                            float _18461 = _18459.w;
                            if (_18461 <= 0.0)
                            {
                                _26028 = 1.0;
                                break;
                            }
                            float3 _18470 = _18459.xyz / float3(_18461);
                            float _18472 = _18470.x;
                            bool _18473 = _18472 < 0.0;
                            bool _18480;
                            if (!_18473)
                            {
                                _18480 = _18472 > 1.0;
                            }
                            else
                            {
                                _18480 = _18473;
                            }
                            bool _18487;
                            if (!_18480)
                            {
                                _18487 = _18470.y < 0.0;
                            }
                            else
                            {
                                _18487 = _18480;
                            }
                            bool _18494;
                            if (!_18487)
                            {
                                _18494 = _18470.y > 1.0;
                            }
                            else
                            {
                                _18494 = _18487;
                            }
                            bool _18501;
                            if (!_18494)
                            {
                                _18501 = _18470.z > 1.0;
                            }
                            else
                            {
                                _18501 = _18494;
                            }
                            if (_18501)
                            {
                                _26028 = 1.0;
                                break;
                            }
                            float _18507 = _18470.z;
                            float2 _18680 = _351._m26[_18310].xy + (_18470.xy * _351._m23.zw);
                            float2 _18693 = _351._m22.xy * 0.5;
                            float4 _18706 = float4(_351._m26[_18310].xy + _18693, (_351._m26[_18310].xy + _351._m23.zw) - _18693);
                            float _26026;
                            do
                            {
                                int _18723 = int(_351._m25.z);
                                if (_18723 > 0)
                                {
                                    float2 _18757 = _351._m22.xy * _351._m25.w;
                                    float _18759 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18767 = 1.0 / float(_18723);
                                    float _26024;
                                    float _26025;
                                    float2 _26027;
                                    _26027 = float2(cos(_18759), sin(_18759));
                                    _26025 = 0.0;
                                    _26024 = 0.0;
                                    for (int _26023 = 0; _26023 < _18723; )
                                    {
                                        float _18778 = (float(_26023) + 0.5) * _18767;
                                        float2 _18782 = _26027 * sqrt(_18778);
                                        float _18785 = 1.0 - (0.5 * _18778);
                                        _26027 = float2((_26027.x * (-0.7373688220977783203125)) - (_26027.y * 0.675490319728851318359375), (_26027.x * 0.675490319728851318359375) + (_26027.y * (-0.7373688220977783203125)));
                                        _26025 += _18785;
                                        _26024 += (_18785 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_18680 + (_18782 * _18757), _18706.xy, _18706.zw), _18507).xy, _18507));
                                        _26023++;
                                        continue;
                                    }
                                    _26026 = _26024 / _26025;
                                    break;
                                }
                                float _26022;
                                do
                                {
                                    int _18871 = int(_351._m22.z);
                                    if (_18871 <= 0)
                                    {
                                        float2 _18881 = fast::clamp(_18680, _18706.xy, _18706.zw);
                                        _26022 = spvDepthCast(_371).sample_compare(_371Smplr, float3(_18881, _18507).xy, _18507);
                                        break;
                                    }
                                    float2 _18894 = (_18680 / _351._m22.xy) + float2(0.5);
                                    float2 _18895 = floor(_18894);
                                    float2 _18900 = _18894 - _18895;
                                    float2 _18903 = _18895 - float2(0.5);
                                    bool _18907 = _18871 == 1;
                                    if (_18907)
                                    {
                                        float2 _18910 = _18900 * 2.0;
                                        _18855[0] = float2(3.0) - _18910;
                                        _18855[1] = float2(1.0) + _18910;
                                        _18856[0] = ((float2(2.0) - _18900) / _18855[0]) - float2(1.0);
                                        _18856[1] = (_18900 / _18855[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _18937 = _18900 * 3.0;
                                        _18855[0] = float2(4.0) - _18937;
                                        _18855[1] = float2(7.0);
                                        _18855[2] = float2(1.0) + _18937;
                                        _18856[0] = ((float2(3.0) - (_18900 * 2.0)) / _18855[0]) - float2(2.0);
                                        _18856[1] = (float2(3.0) + _18900) / _18855[1];
                                        _18856[2] = (_18900 / _18855[2]) + float2(2.0);
                                    }
                                    int _26886 = _18907 ? 2 : 3;
                                    int _26012;
                                    float _26015;
                                    _26015 = 0.0;
                                    _26012 = 0;
                                    float _26021;
                                    for (; _26012 < _26886; _26015 = _26021, _26012++)
                                    {
                                        _26021 = _26015;
                                        for (int _26018 = 0; _26018 < _26886; )
                                        {
                                            _26021 += ((_18855[_26018].x * _18855[_26012].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_18903 + float2(_18856[_26018].x, _18856[_26012].y)), _18706.xy, _18706.zw), _18507).xy, _18507));
                                            _26018++;
                                            continue;
                                        }
                                    }
                                    _26022 = _26015 * (_18907 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _26026 = _26022;
                                break;
                            } while(false);
                            _26028 = _26026;
                            break;
                        }
                        uint _18519 = _18310 - _18413;
                        if (_18519 >= uint(_351._m21.w))
                        {
                            _26028 = 1.0;
                            break;
                        }
                        float _18540 = _351._m27[_18519].w * length(in.m_4060 - _351._m27[_18519].xyz);
                        float3 _18558 = ((in.m_4060 + (_4799 * (_18540 * _351._m25.x))) + (_18344 * (_18540 * _351._m25.y))) - _351._m27[_18519].xyz;
                        float3 _18560 = abs(_18558);
                        float _18562 = _18560.x;
                        float _18564 = _18560.y;
                        bool _18565 = _18562 >= _18564;
                        bool _18573;
                        if (_18565)
                        {
                            _18573 = _18562 >= _18560.z;
                        }
                        else
                        {
                            _18573 = _18565;
                        }
                        float _25992;
                        int _25994;
                        if (_18573)
                        {
                            _25994 = (_18558.x > 0.0) ? 0 : 1;
                            _25992 = _18562;
                        }
                        else
                        {
                            float _18585 = _18560.z;
                            bool _18586 = _18564 >= _18585;
                            int _25995;
                            if (_18586)
                            {
                                _25995 = (_18558.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25995 = (_18558.z > 0.0) ? 4 : 5;
                            }
                            _25994 = _25995;
                            _25992 = _18586 ? _18564 : _18585;
                        }
                        if (_25992 <= 0.0)
                        {
                            _26028 = 1.0;
                            break;
                        }
                        float2 _18623 = float2(dot(_18558, _1272[_25994]), dot(_18558, _1281[_25994])) / float2(_25992 * _351._m24.z);
                        float _18630 = _351._m28[_18519].z + (_351._m28[_18519].w / _25992);
                        if (_18630 > 1.0)
                        {
                            _26028 = 1.0;
                            break;
                        }
                        float2 _18648 = _351._m28[_18519].xy + (float2(float(spvSMod(_25994, 3)), float(_25994 / 3)) * _351._m24.xy);
                        float2 _19043 = _18648 + (float2(0.5 + (0.5 * _18623.x), 0.5 - (0.5 * _18623.y)) * _351._m24.xy);
                        float2 _19056 = _351._m22.xy * 0.5;
                        float4 _19069 = float4(_18648 + _19056, (_18648 + _351._m24.xy) - _19056);
                        float _26010;
                        do
                        {
                            int _19086 = int(_351._m25.z);
                            if (_19086 > 0)
                            {
                                float2 _19120 = _351._m22.xy * _351._m25.w;
                                float _19122 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _351._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _19130 = 1.0 / float(_19086);
                                float _26008;
                                float _26009;
                                float2 _26011;
                                _26011 = float2(cos(_19122), sin(_19122));
                                _26009 = 0.0;
                                _26008 = 0.0;
                                for (int _26007 = 0; _26007 < _19086; )
                                {
                                    float _19141 = (float(_26007) + 0.5) * _19130;
                                    float2 _19145 = _26011 * sqrt(_19141);
                                    float _19148 = 1.0 - (0.5 * _19141);
                                    _26011 = float2((_26011.x * (-0.7373688220977783203125)) - (_26011.y * 0.675490319728851318359375), (_26011.x * 0.675490319728851318359375) + (_26011.y * (-0.7373688220977783203125)));
                                    _26009 += _19148;
                                    _26008 += (_19148 * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19043 + (_19145 * _19120), _19069.xy, _19069.zw), _18630).xy, _18630));
                                    _26007++;
                                    continue;
                                }
                                _26010 = _26008 / _26009;
                                break;
                            }
                            float _26006;
                            do
                            {
                                int _19234 = int(_351._m22.z);
                                if (_19234 <= 0)
                                {
                                    _26006 = spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_19043, _19069.xy, _19069.zw), _18630).xy, _18630);
                                    break;
                                }
                                float2 _19257 = (_19043 / _351._m22.xy) + float2(0.5);
                                float2 _19258 = floor(_19257);
                                float2 _19263 = _19257 - _19258;
                                float2 _19266 = _19258 - float2(0.5);
                                bool _19270 = _19234 == 1;
                                if (_19270)
                                {
                                    float2 _19273 = _19263 * 2.0;
                                    _19218[0] = float2(3.0) - _19273;
                                    _19218[1] = float2(1.0) + _19273;
                                    _19219[0] = ((float2(2.0) - _19263) / _19218[0]) - float2(1.0);
                                    _19219[1] = (_19263 / _19218[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _19300 = _19263 * 3.0;
                                    _19218[0] = float2(4.0) - _19300;
                                    _19218[1] = float2(7.0);
                                    _19218[2] = float2(1.0) + _19300;
                                    _19219[0] = ((float2(3.0) - (_19263 * 2.0)) / _19218[0]) - float2(2.0);
                                    _19219[1] = (float2(3.0) + _19263) / _19218[1];
                                    _19219[2] = (_19263 / _19218[2]) + float2(2.0);
                                }
                                int _26889 = _19270 ? 2 : 3;
                                int _25996;
                                float _25999;
                                _25999 = 0.0;
                                _25996 = 0;
                                float _26005;
                                for (; _25996 < _26889; _25999 = _26005, _25996++)
                                {
                                    _26005 = _25999;
                                    for (int _26002 = 0; _26002 < _26889; )
                                    {
                                        _26005 += ((_19218[_26002].x * _19218[_25996].y) * spvDepthCast(_371).sample_compare(_371Smplr, float3(fast::clamp(_351._m22.xy * (_19266 + float2(_19219[_26002].x, _19219[_25996].y)), _19069.xy, _19069.zw), _18630).xy, _18630));
                                        _26002++;
                                        continue;
                                    }
                                }
                                _26006 = _25999 * (_19270 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _26010 = _26006;
                            break;
                        } while(false);
                        _26028 = _26010;
                        break;
                    } while(false);
                    _26145 = _18375 * _26028;
                }
                else
                {
                    _26145 = _18375;
                }
                float3 _5537 = fast::normalize(_18344 + _4788);
                float _5542 = fast::clamp(dot(_25475, _18344), 0.0, 1.0);
                float _5547 = fast::clamp(dot(_25475, _5537), 0.0, 1.0);
                float3 _19405 = _5150 + (_13119 * powr(1.0 - fast::clamp(dot(_4788, _5537), 0.0, 1.0), 5.0));
                float _19419 = ((_5547 * _5547) * _13134) + 1.0;
                _5585 = _26147 + (((((float3(1.0) - _19405) * _5144) + ((_19405 * ((_13129 / ((3.1415927410125732421875 * _19419) * _19419)) * (0.5 / fast::max((_5542 * _13160) + (_25525 * sqrt(((_5542 * _5542) * _13156) + _13129)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5542) * _26145);
            }
            _26226 = _26147;
        }
        else
        {
            _26226 = _26148;
        }
        _26222 = _26226;
    }
    float4 _5602 = _5597.sample(_3028, _4440);
    float _5623 = -length(_4787);
    float _26312;
    if (_351._m9.w != 0.0)
    {
        float _5647 = _351._m9.w * (in.m_4060 - _351._m6.xyz).y;
        float _26309;
        if (abs(_5647) < 9.9999997473787516355514526367188e-05)
        {
            _26309 = 1.0 - (0.5 * _5647);
        }
        else
        {
            _26309 = (1.0 - exp(fast::min(-_5647, 60.0))) / _5647;
        }
        _26312 = 1.0 - exp((_5623 * (_351._m7.w * exp(fast::min((-_351._m9.w) * (_351._m6.y - _351._m6.w), 30.0)))) * _26309);
    }
    else
    {
        _26312 = 1.0 - exp(_5623 * _351._m7.w);
    }
    float3 _26363;
    if (_351._m34.z > 0.5)
    {
        float3 _26323;
        if (_351._m29.x > 0.5)
        {
            float _19518 = (_351._m29.z * _25475.x) - (_351._m29.w * _25475.z);
            float _19531 = (_351._m29.w * _25475.x) + (_351._m29.z * _25475.z);
            float _19549 = 1.09254801273345947265625 * _19518;
            spvUnsafeArray<float, 9> _22534 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _25475.y, 0.48860299587249755859375 * _19531, 0.48860299587249755859375 * _19518, _19549 * _25475.y, (1.09254801273345947265625 * _25475.y) * _19531, 0.3153919875621795654296875 * (((3.0 * _19531) * _19531) - 1.0), _19549 * _19531, 0.546274006366729736328125 * ((_19518 * _19518) - (_25475.y * _25475.y)) });
            spvUnsafeArray<float, 9> _19463 = _22534;
            float3 _26322;
            _26322 = float3(0.0);
            for (int _26321 = 0; _26321 < 9; )
            {
                _26322 += (_3026.read(uint2((int2(496, 256) + int2(_26321, 0))), 0).xyz * _19463[_26321]);
                _26321++;
                continue;
            }
            _26323 = fast::max(_26322, float3(0.0)) * _351._m29.y;
        }
        else
        {
            _26323 = mix(_351._m9.xyz, _351._m8.xyz, float3((_25475.y * 0.5) + 0.5)) * _351._m8.w;
        }
        float3 _26328;
        if (_351._m34.y > 0.5)
        {
            int _19726 = int(_351._m34.y);
            int _19729 = int(_351._m34.x);
            float3 _26327;
            _26327 = _26323;
            float3 _26740;
            for (int _26326 = 0; _26326 < _19726; _26327 = _26740, _26326++)
            {
                int _19741 = 8 * (_19729 + _26326);
                float4 _19950 = as_type<float4>(_1777._m0[_19741 + 3]);
                float4 _19994 = as_type<float4>(_1777._m0[_19741]);
                float4 _20000 = as_type<float4>(_1777._m0[_19741 + 1]);
                float4 _20006 = as_type<float4>(_1777._m0[_19741 + 2]);
                float3 _19968 = _19994.xyz;
                float _19972 = _19994.w;
                float3 _19975 = _20000.xyz;
                float _19979 = _20000.w;
                float3 _19982 = _20006.xyz;
                float _19986 = _20006.w;
                float3 _19988 = float3(dot(_19968, in.m_4060) + _19972, dot(_19975, in.m_4060) + _19979, dot(_19982, in.m_4060) + _19986);
                float3 _19750 = _19950.xyz;
                float _19752 = _19950.w;
                float _26536;
                do
                {
                    float3 _20018 = _19750 - abs(_19988);
                    float _20026 = fast::min(_20018.x, fast::min(_20018.y, _20018.z));
                    if (_20026 <= 0.0)
                    {
                        _26536 = 0.0;
                        break;
                    }
                    if (_19752 <= 0.0)
                    {
                        _26536 = 1.0;
                        break;
                    }
                    float _20038 = fast::min(_20026 / _19752, 1.0);
                    _26536 = (_20038 * _20038) * (3.0 - (2.0 * _20038));
                    break;
                } while(false);
                if (_26536 <= 0.0)
                {
                    _26740 = _26327;
                    continue;
                }
                float3 _19761 = as_type<float4>(_1777._m0[_19741 + 4]).xyz;
                float4 _20059 = as_type<float4>(_1777._m0[_19741 + 5]);
                int _20065 = int(((device uint*)&_1777._m0[_19741 + 6])[0u]);
                float _20075 = dot(_19968, _25475);
                float _20081 = dot(_19975, _25475);
                float _20087 = dot(_19982, _25475);
                float3 _20088 = float3(_20075, _20081, _20087);
                float3 _19781 = (in.m_4060 + (_25475 * _20059.x)) + (_4788 * _20059.y);
                float3 _19800 = fast::clamp((((float3(dot(_19968, _19781) + _19972, dot(_19975, _19781) + _19979, dot(_19982, _19781) + _19986) + _19750) / fast::max(_19750 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _19761) - float3(0.5), float3(0.0), _19761 - float3(1.0));
                int3 _19802 = int3(_19761);
                int3 _19809 = min(int3(_19800), max((_19802 - int3(2)), int3(0)));
                float3 _19813 = _19800 - float3(_19809);
                float _20168 = 0.48860299587249755859375 * _20081;
                float _20171 = 0.48860299587249755859375 * _20087;
                float _20174 = 0.48860299587249755859375 * _20075;
                float _20179 = 1.09254801273345947265625 * _20075;
                float _20182 = _20179 * _20081;
                float _20188 = (1.09254801273345947265625 * _20081) * _20087;
                float _20196 = 0.3153919875621795654296875 * (((3.0 * _20087) * _20087) - 1.0);
                float _20202 = _20179 * _20087;
                float _20216 = 0.546274006366729736328125 * ((_20075 * _20075) - (_20081 * _20081));
                int3 _20235 = _19802 - int3(1);
                int3 _20236 = min(_19809, _20235);
                int _20241 = _19802.x;
                int _20245 = _19802.y;
                int _20253 = _20065 + ((_20236.x + (_20241 * (_20236.y + (_20245 * _20236.z)))) * 4);
                float3 _20256 = float3(1.0) - _19813;
                float3 _20274 = (((((float3(_20236) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _20284 = dot(_20274 * rsqrt(fast::max(dot(_20274, _20274), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                float _20287 = _20256.x;
                float _20289 = _20256.y;
                float _20290 = _20287 * _20289;
                float _20292 = _20256.z;
                int _20316 = _20253 + 3;
                float _20302 = ((_20290 * _20292) * ((0.25 * (_20284 * _20284)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20316])[1u])).y > 0.5);
                int _20346 = _20253 + 1;
                int _20350 = _20253 + 2;
                float2 _20362 = float2(as_type<half2>(_1777._m0[_20253].y));
                float2 _20371 = float2(as_type<half2>(_1777._m0[_20346].x));
                float2 _20380 = float2(as_type<half2>(_1777._m0[_20346].w));
                float2 _20389 = float2(as_type<half2>(_1777._m0[_20350].z));
                float3 _20477 = (((((((float3(float2(as_type<half2>(_1777._m0[_20253].x)), _20362.x) * 0.2820949852466583251953125) + (float3(_20362.y, float2(as_type<half2>(_1777._m0[_20253].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_20253].w)), _20371.x) * _20171)) + (float3(_20371.y, float2(as_type<half2>(_1777._m0[_20346].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_20346].z)), _20380.x) * _20182)) + (float3(_20380.y, float2(as_type<half2>(_1777._m0[_20350].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_20350].y)), _20389.x) * _20196)) + (float3(_20389.y, float2(as_type<half2>(_1777._m0[_20350].w))) * _20202);
                int3 _20505 = min((_19809 + int3(1, 0, 0)), _20235);
                int _20522 = _20065 + ((_20505.x + (_20241 * (_20505.y + (_20245 * _20505.z)))) * 4);
                float3 _20543 = (((((float3(_20505) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _20553 = dot(_20543 * rsqrt(fast::max(dot(_20543, _20543), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                float _20559 = _19813.x * _20289;
                int _20585 = _20522 + 3;
                float _20571 = ((_20559 * _20292) * ((0.25 * (_20553 * _20553)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20585])[1u])).y > 0.5);
                int _20615 = _20522 + 1;
                int _20619 = _20522 + 2;
                float2 _20631 = float2(as_type<half2>(_1777._m0[_20522].y));
                float2 _20640 = float2(as_type<half2>(_1777._m0[_20615].x));
                float2 _20649 = float2(as_type<half2>(_1777._m0[_20615].w));
                float2 _20658 = float2(as_type<half2>(_1777._m0[_20619].z));
                float3 _20746 = (((((((float3(float2(as_type<half2>(_1777._m0[_20522].x)), _20631.x) * 0.2820949852466583251953125) + (float3(_20631.y, float2(as_type<half2>(_1777._m0[_20522].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_20522].w)), _20640.x) * _20171)) + (float3(_20640.y, float2(as_type<half2>(_1777._m0[_20615].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_20615].z)), _20649.x) * _20182)) + (float3(_20649.y, float2(as_type<half2>(_1777._m0[_20619].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_20619].y)), _20658.x) * _20196)) + (float3(_20658.y, float2(as_type<half2>(_1777._m0[_20619].w))) * _20202);
                int3 _20774 = min((_19809 + int3(0, 1, 0)), _20235);
                int _20791 = _20065 + ((_20774.x + (_20241 * (_20774.y + (_20245 * _20774.z)))) * 4);
                float3 _20812 = (((((float3(_20774) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _20822 = dot(_20812 * rsqrt(fast::max(dot(_20812, _20812), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                float _20828 = _20287 * _19813.y;
                int _20854 = _20791 + 3;
                float _20840 = ((_20828 * _20292) * ((0.25 * (_20822 * _20822)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_20854])[1u])).y > 0.5);
                int _20884 = _20791 + 1;
                int _20888 = _20791 + 2;
                float2 _20900 = float2(as_type<half2>(_1777._m0[_20791].y));
                float2 _20909 = float2(as_type<half2>(_1777._m0[_20884].x));
                float2 _20918 = float2(as_type<half2>(_1777._m0[_20884].w));
                float2 _20927 = float2(as_type<half2>(_1777._m0[_20888].z));
                float3 _21015 = (((((((float3(float2(as_type<half2>(_1777._m0[_20791].x)), _20900.x) * 0.2820949852466583251953125) + (float3(_20900.y, float2(as_type<half2>(_1777._m0[_20791].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_20791].w)), _20909.x) * _20171)) + (float3(_20909.y, float2(as_type<half2>(_1777._m0[_20884].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_20884].z)), _20918.x) * _20182)) + (float3(_20918.y, float2(as_type<half2>(_1777._m0[_20888].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_20888].y)), _20927.x) * _20196)) + (float3(_20927.y, float2(as_type<half2>(_1777._m0[_20888].w))) * _20202);
                int3 _21043 = min((_19809 + int3(1, 1, 0)), _20235);
                int _21060 = _20065 + ((_21043.x + (_20241 * (_21043.y + (_20245 * _21043.z)))) * 4);
                float3 _21081 = (((((float3(_21043) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _21091 = dot(_21081 * rsqrt(fast::max(dot(_21081, _21081), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                float _21097 = _19813.x * _19813.y;
                int _21123 = _21060 + 3;
                float _21109 = ((_21097 * _20292) * ((0.25 * (_21091 * _21091)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21123])[1u])).y > 0.5);
                int _21153 = _21060 + 1;
                int _21157 = _21060 + 2;
                float2 _21169 = float2(as_type<half2>(_1777._m0[_21060].y));
                float2 _21178 = float2(as_type<half2>(_1777._m0[_21153].x));
                float2 _21187 = float2(as_type<half2>(_1777._m0[_21153].w));
                float2 _21196 = float2(as_type<half2>(_1777._m0[_21157].z));
                float3 _21284 = (((((((float3(float2(as_type<half2>(_1777._m0[_21060].x)), _21169.x) * 0.2820949852466583251953125) + (float3(_21169.y, float2(as_type<half2>(_1777._m0[_21060].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_21060].w)), _21178.x) * _20171)) + (float3(_21178.y, float2(as_type<half2>(_1777._m0[_21153].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_21153].z)), _21187.x) * _20182)) + (float3(_21187.y, float2(as_type<half2>(_1777._m0[_21157].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_21157].y)), _21196.x) * _20196)) + (float3(_21196.y, float2(as_type<half2>(_1777._m0[_21157].w))) * _20202);
                int3 _21312 = min((_19809 + int3(0, 0, 1)), _20235);
                int _21329 = _20065 + ((_21312.x + (_20241 * (_21312.y + (_20245 * _21312.z)))) * 4);
                float3 _21350 = (((((float3(_21312) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _21360 = dot(_21350 * rsqrt(fast::max(dot(_21350, _21350), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                int _21392 = _21329 + 3;
                float _21378 = ((_20290 * _19813.z) * ((0.25 * (_21360 * _21360)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21392])[1u])).y > 0.5);
                int _21422 = _21329 + 1;
                int _21426 = _21329 + 2;
                float2 _21438 = float2(as_type<half2>(_1777._m0[_21329].y));
                float2 _21447 = float2(as_type<half2>(_1777._m0[_21422].x));
                float2 _21456 = float2(as_type<half2>(_1777._m0[_21422].w));
                float2 _21465 = float2(as_type<half2>(_1777._m0[_21426].z));
                float3 _21553 = (((((((float3(float2(as_type<half2>(_1777._m0[_21329].x)), _21438.x) * 0.2820949852466583251953125) + (float3(_21438.y, float2(as_type<half2>(_1777._m0[_21329].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_21329].w)), _21447.x) * _20171)) + (float3(_21447.y, float2(as_type<half2>(_1777._m0[_21422].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_21422].z)), _21456.x) * _20182)) + (float3(_21456.y, float2(as_type<half2>(_1777._m0[_21426].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_21426].y)), _21465.x) * _20196)) + (float3(_21465.y, float2(as_type<half2>(_1777._m0[_21426].w))) * _20202);
                float4 _19880 = (((float4((_20477 + (float3(float2(as_type<half2>(_1777._m0[_20316].x)), float2(as_type<half2>(_1777._m0[_20316].y)).x) * _20216)) * _20302, _20302) + float4((_20746 + (float3(float2(as_type<half2>(_1777._m0[_20585].x)), float2(as_type<half2>(_1777._m0[_20585].y)).x) * _20216)) * _20571, _20571)) + float4((_21015 + (float3(float2(as_type<half2>(_1777._m0[_20854].x)), float2(as_type<half2>(_1777._m0[_20854].y)).x) * _20216)) * _20840, _20840)) + float4((_21284 + (float3(float2(as_type<half2>(_1777._m0[_21123].x)), float2(as_type<half2>(_1777._m0[_21123].y)).x) * _20216)) * _21109, _21109)) + float4((_21553 + (float3(float2(as_type<half2>(_1777._m0[_21392].x)), float2(as_type<half2>(_1777._m0[_21392].y)).x) * _20216)) * _21378, _21378);
                int3 _21581 = min((_19809 + int3(1, 0, 1)), _20235);
                int _21598 = _20065 + ((_21581.x + (_20241 * (_21581.y + (_20245 * _21581.z)))) * 4);
                float3 _21619 = (((((float3(_21581) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _21629 = dot(_21619 * rsqrt(fast::max(dot(_21619, _21619), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                int _21661 = _21598 + 3;
                float _21647 = ((_20559 * _19813.z) * ((0.25 * (_21629 * _21629)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21661])[1u])).y > 0.5);
                int _21691 = _21598 + 1;
                int _21695 = _21598 + 2;
                float2 _21707 = float2(as_type<half2>(_1777._m0[_21598].y));
                float2 _21716 = float2(as_type<half2>(_1777._m0[_21691].x));
                float2 _21725 = float2(as_type<half2>(_1777._m0[_21691].w));
                float2 _21734 = float2(as_type<half2>(_1777._m0[_21695].z));
                float3 _21822 = (((((((float3(float2(as_type<half2>(_1777._m0[_21598].x)), _21707.x) * 0.2820949852466583251953125) + (float3(_21707.y, float2(as_type<half2>(_1777._m0[_21598].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_21598].w)), _21716.x) * _20171)) + (float3(_21716.y, float2(as_type<half2>(_1777._m0[_21691].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_21691].z)), _21725.x) * _20182)) + (float3(_21725.y, float2(as_type<half2>(_1777._m0[_21695].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_21695].y)), _21734.x) * _20196)) + (float3(_21734.y, float2(as_type<half2>(_1777._m0[_21695].w))) * _20202);
                int3 _21850 = min((_19809 + int3(0, 1, 1)), _20235);
                int _21867 = _20065 + ((_21850.x + (_20241 * (_21850.y + (_20245 * _21850.z)))) * 4);
                float3 _21888 = (((((float3(_21850) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _21898 = dot(_21888 * rsqrt(fast::max(dot(_21888, _21888), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                int _21930 = _21867 + 3;
                float _21916 = ((_20828 * _19813.z) * ((0.25 * (_21898 * _21898)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_21930])[1u])).y > 0.5);
                int _21960 = _21867 + 1;
                int _21964 = _21867 + 2;
                float2 _21976 = float2(as_type<half2>(_1777._m0[_21867].y));
                float2 _21985 = float2(as_type<half2>(_1777._m0[_21960].x));
                float2 _21994 = float2(as_type<half2>(_1777._m0[_21960].w));
                float2 _22003 = float2(as_type<half2>(_1777._m0[_21964].z));
                float3 _22091 = (((((((float3(float2(as_type<half2>(_1777._m0[_21867].x)), _21976.x) * 0.2820949852466583251953125) + (float3(_21976.y, float2(as_type<half2>(_1777._m0[_21867].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_21867].w)), _21985.x) * _20171)) + (float3(_21985.y, float2(as_type<half2>(_1777._m0[_21960].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_21960].z)), _21994.x) * _20182)) + (float3(_21994.y, float2(as_type<half2>(_1777._m0[_21964].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_21964].y)), _22003.x) * _20196)) + (float3(_22003.y, float2(as_type<half2>(_1777._m0[_21964].w))) * _20202);
                int3 _22119 = min((_19809 + int3(1)), _20235);
                int _22136 = _20065 + ((_22119.x + (_20241 * (_22119.y + (_20245 * _22119.z)))) * 4);
                float3 _22157 = (((((float3(_22119) + float3(0.5)) / _19761) * _19750) * 2.0) - _19750) - _19988;
                float _22167 = dot(_22157 * rsqrt(fast::max(dot(_22157, _22157), 1.0000000133514319600180897396058e-10)), _20088) + 1.0;
                int _22199 = _22136 + 3;
                float _22185 = ((_21097 * _19813.z) * ((0.25 * (_22167 * _22167)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1777._m0[_22199])[1u])).y > 0.5);
                int _22229 = _22136 + 1;
                int _22233 = _22136 + 2;
                float2 _22245 = float2(as_type<half2>(_1777._m0[_22136].y));
                float2 _22254 = float2(as_type<half2>(_1777._m0[_22229].x));
                float2 _22263 = float2(as_type<half2>(_1777._m0[_22229].w));
                float2 _22272 = float2(as_type<half2>(_1777._m0[_22233].z));
                float3 _22360 = (((((((float3(float2(as_type<half2>(_1777._m0[_22136].x)), _22245.x) * 0.2820949852466583251953125) + (float3(_22245.y, float2(as_type<half2>(_1777._m0[_22136].z))) * _20168)) + (float3(float2(as_type<half2>(_1777._m0[_22136].w)), _22254.x) * _20171)) + (float3(_22254.y, float2(as_type<half2>(_1777._m0[_22229].y))) * _20174)) + (float3(float2(as_type<half2>(_1777._m0[_22229].z)), _22263.x) * _20182)) + (float3(_22263.y, float2(as_type<half2>(_1777._m0[_22233].x))) * _20188)) + (float3(float2(as_type<half2>(_1777._m0[_22233].y)), _22272.x) * _20196)) + (float3(_22272.y, float2(as_type<half2>(_1777._m0[_22233].w))) * _20202);
                float4 _19919 = ((_19880 + float4((_21822 + (float3(float2(as_type<half2>(_1777._m0[_21661].x)), float2(as_type<half2>(_1777._m0[_21661].y)).x) * _20216)) * _21647, _21647)) + float4((_22091 + (float3(float2(as_type<half2>(_1777._m0[_21930].x)), float2(as_type<half2>(_1777._m0[_21930].y)).x) * _20216)) * _21916, _21916)) + float4((_22360 + (float3(float2(as_type<half2>(_1777._m0[_22199].x)), float2(as_type<half2>(_1777._m0[_22199].y)).x) * _20216)) * _22185, _22185);
                float _19923 = _19919.w;
                float3 _26741;
                if (_19923 > 9.9999997473787516355514526367188e-06)
                {
                    _26741 = mix(_26327, (fast::max(_19919.xyz, float3(0.0)) / float3(_19923)) * _20059.z, float3(_26536));
                }
                else
                {
                    _26741 = _26327;
                }
                _26740 = _26741;
            }
            _26328 = _26327;
        }
        else
        {
            _26328 = _26323;
        }
        _26363 = _26328 * _25639;
    }
    else
    {
        _26363 = mix(mix(_26222, _25456, float3(_3371._m1.y)) + (((_3371._m5.xyz * _5602.xyz) * (float3(1.0) + in.m_4801.yzw)) * in.m_5105.z), _351._m7.xyz, float3(_26312));
    }
    float3 _26364;
    if (_351._m33.w > 0.5)
    {
        _26364 = _26363 / (float3(1.0) + _26363);
    }
    else
    {
        _26364 = _26363;
    }
    out.m_5747 = float4(_26364, in.m_4459.w * in.m_4492.w);
    float2 _26535;
    do
    {
        if (in.m_5757.w <= 0.0)
        {
            _26535 = float2(0.0);
            break;
        }
        _26535 = ((in.m_5757.xy / float2(in.m_5757.w)) - (in.m_5756.xy / float2(in.m_5756.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5755 = _26535;
    return out;
}

