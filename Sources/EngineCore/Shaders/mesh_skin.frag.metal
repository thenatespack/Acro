// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 8bc3fc1a3921e2aa
// glsl-fnv1a64: 5f2e617ff78cfba5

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

struct _323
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

struct _1710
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

struct _2397
{
    float4 _m0[1024];
};

struct _2431
{
    float4 _m0[1024];
};

struct _2439
{
    float4 _m0[1024];
};

struct _2534
{
    uint4 _m0[1024];
};

struct _2555
{
    uint4 _m0[1024];
};

struct _2640
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _20412 = {};
constant float2 _20450 = {};
constant float4 _20465 = {};
constant float _22579 = {};

constant spvUnsafeArray<float3, 4> _699 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1003 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1012 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1422 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _2749 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_5725 [[color(0)]];
    float2 m_5733 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2406 [[user(locn0)]];
    float3 m_1782 [[user(locn1)]];
    float2 m_4343 [[user(locn2)]];
    float4 m_4939 [[user(locn3)]];
    float3 m_1817 [[user(locn4)]];
    float4 m_5258 [[user(locn5)]];
    float4 m_5734 [[user(locn6)]];
    float4 m_5735 [[user(locn7)]];
    float4 m_1788 [[user(locn8)]];
    float3 m_1925 [[user(locn11)]];
    float3 m_1927 [[user(locn12)]];
    float3 m_1929 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1710& _1712 [[buffer(2)]], constant _2397& _2399 [[buffer(3)]], constant _2431& _2433 [[buffer(4)]], constant _2439& _2441 [[buffer(5)]], constant _2534& _2536 [[buffer(6)]], constant _2555& _2557 [[buffer(7)]], constant _323& _325 [[buffer(15)]], constant _2640& _2642 [[buffer(16)]], texture2d<float> _345 [[texture(0)]], texture2d<float> _4930 [[texture(1)]], texture2d<float> _5324 [[texture(2)]], texture2d<float> _2182 [[texture(3)]], texture2d<float> _5021 [[texture(4)]], texture2d<float> _5591 [[texture(5)]], texture2d<float> _1360 [[texture(6)]], texture2d<float> _1466 [[texture(7)]], sampler _345Smplr [[sampler(0)]], sampler _1362 [[sampler(1)]], sampler _1468 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _4920 = float2(dot(_1712._m2.xy, in.m_4343) + _1712._m2.z, dot(_1712._m3.xy, in.m_4343) + _1712._m3.z);
    bool _4924 = _1712._m7.x > 0.0;
    float4 _20381;
    float3 _20399;
    float3 _20419;
    float2 _20438;
    float4 _20457;
    float2 _20482;
    float4 _20502;
    float2 _20529;
    float4 _20551;
    if (_4924)
    {
        float3 _5867 = fast::normalize(transpose(float3x3(in.m_1925, in.m_1927, in.m_1929)) * fast::normalize(in.m_1782));
        float3 _5873 = fast::max(abs(_5867) - float3(0.5), float3(0.0));
        float3 _5876 = _5873 * _5873;
        float3 _5888 = _5876 / float3(fast::max((_5876.x + _5876.y) + _5876.z, 9.9999999392252902907785028219223e-09));
        float3 _5891 = in.m_1817 * _1712._m7.x;
        float3 _5893 = dfdx(in.m_1817);
        float3 _5895 = _5893 * _1712._m7.x;
        float3 _5897 = dfdy(in.m_1817);
        float3 _5899 = _5897 * _1712._m7.x;
        bool _5958 = (_1712._m7.y > 0.5) && (_1712._m7.y < 1.5);
        float2 _20369;
        if (_5958)
        {
            _20369 = _5891.yz;
        }
        else
        {
            _20369 = float2(_5891.z, -_5891.y);
        }
        float2 _5907 = _20369 + _1712._m7.zw;
        bool _5975 = _1712._m7.y > 1.5;
        float2 _20370;
        if (_5975)
        {
            _20370 = _5891.zx;
        }
        else
        {
            _20370 = _5891.xz;
        }
        float2 _5912 = _20370 + _1712._m7.zw;
        float2 _20371;
        if (_5958)
        {
            _20371 = _5891.yx;
        }
        else
        {
            _20371 = float2(_5891.x, -_5891.y);
        }
        float2 _5917 = _20371 + _1712._m7.zw;
        float2 _20372;
        if (_5958)
        {
            _20372 = _5895.yz;
        }
        else
        {
            _20372 = float2(_5895.z, -_5895.y);
        }
        float2 _20373;
        if (_5958)
        {
            _20373 = _5899.yz;
        }
        else
        {
            _20373 = float2(_5899.z, -_5899.y);
        }
        float4 _5928 = float4(_20372, _20373);
        float2 _20374;
        if (_5975)
        {
            _20374 = _5895.zx;
        }
        else
        {
            _20374 = _5895.xz;
        }
        float2 _20375;
        if (_5975)
        {
            _20375 = _5899.zx;
        }
        else
        {
            _20375 = _5899.xz;
        }
        float4 _5939 = float4(_20374, _20375);
        float2 _20376;
        if (_5958)
        {
            _20376 = _5895.yx;
        }
        else
        {
            _20376 = float2(_5895.x, -_5895.y);
        }
        float2 _20377;
        if (_5958)
        {
            _20377 = _5899.yx;
        }
        else
        {
            _20377 = float2(_5899.x, -_5899.y);
        }
        float4 _5950 = float4(_20376, _20377);
        float _6114 = _5888.x;
        float4 _20378;
        if (_6114 > 0.0)
        {
            _20378 = _4930.sample(_1362, _5907, gradient2d(_5928.xy, _5928.zw)) * _6114;
        }
        else
        {
            _20378 = float4(0.0);
        }
        float _6133 = _5888.y;
        float4 _20379;
        if (_6133 > 0.0)
        {
            _20379 = _20378 + (_4930.sample(_1362, _5912, gradient2d(_5939.xy, _5939.zw)) * _6133);
        }
        else
        {
            _20379 = _20378;
        }
        float _6152 = _5888.z;
        float4 _20380;
        if (_6152 > 0.0)
        {
            _20380 = _20379 + (_4930.sample(_1362, _5917, gradient2d(_5950.xy, _5950.zw)) * _6152);
        }
        else
        {
            _20380 = _20379;
        }
        _20551 = _5950;
        _20529 = _5917;
        _20502 = _5939;
        _20482 = _5912;
        _20457 = _5928;
        _20438 = _5907;
        _20419 = _5888;
        _20399 = _5867;
        _20381 = _20380;
    }
    else
    {
        _20551 = _20465;
        _20529 = _20450;
        _20502 = _20465;
        _20482 = _20450;
        _20457 = _20465;
        _20438 = _20450;
        _20419 = _20412;
        _20399 = _20412;
        _20381 = _4930.sample(_1362, _4920);
    }
    float3 _4948 = (in.m_4939.xyz * _1712._m0.xyz) * _20381.xyz;
    float3 _20384;
    if (_1712._m1.x > 0.5)
    {
        float2 _4969 = floor(in.m_2406.xz * float2(0.5));
        _20384 = _4948 * ((mod(abs(_4969.x + _4969.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _20384 = _4948;
    }
    float3 _20666;
    float _21121;
    float2 _21180;
    if (_1712._m3.w > 0.5)
    {
        float3 _6229;
        float2 _6236;
        float _20382;
        do
        {
            float3 _6200 = float4(_1712._m2.w, _1712._m3.w, 0.0, 0.0).xyy;
            float3 _6203 = floor(_6200 * float3(1.52587890625e-05));
            float3 _6208 = _6200 - (_6203 * 65536.0);
            float3 _6211 = floor(_6208 * float3(0.00390625));
            float3 _6219 = _6208 - (_6211 * 256.0);
            _6229 = (float3(_6219.x, _6211.x, _6203.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6236 = float2(_6219.y, _6211.y) * float2(0.0039215688593685626983642578125);
            float _6239 = _6203.y - 128.0;
            float _6245 = floor(_6239 * 0.03125) * 0.3333333432674407958984375;
            float3 _6251 = fast::normalize(in.m_1782);
            float _6255 = dot(_6251, in.m_1788.xyz);
            float _6267 = (_6255 / fast::max(length(in.m_1788.xyz - (_6251 * _6255)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6267) < (-2.0))
            {
                _20382 = 0.0;
                break;
            }
            float3 _6275 = in.m_1817 * (4.0 * exp2(mod(_6239, 32.0) * 0.3333333432674407958984375));
            float3 _6319 = floor(_6275);
            float3 _6322 = _6275 - _6319;
            float3 _6330 = (_6322 * _6322) * (float3(3.0) - (_6322 * 2.0));
            uint3 _6397 = uint3(int3(_6319));
            uint _6410 = (((_6397.x * 1597334677u) ^ (_6397.y * 3812015801u)) ^ (_6397.z * 2798796415u)) * 1597334677u;
            uint3 _6425 = uint3(int3(_6319 + float3(1.0, 0.0, 0.0)));
            uint _6438 = (((_6425.x * 1597334677u) ^ (_6425.y * 3812015801u)) ^ (_6425.z * 2798796415u)) * 1597334677u;
            float _6339 = _6330.x;
            uint3 _6453 = uint3(int3(_6319 + float3(0.0, 1.0, 0.0)));
            uint _6466 = (((_6453.x * 1597334677u) ^ (_6453.y * 3812015801u)) ^ (_6453.z * 2798796415u)) * 1597334677u;
            uint3 _6481 = uint3(int3(_6319 + float3(1.0, 1.0, 0.0)));
            uint _6494 = (((_6481.x * 1597334677u) ^ (_6481.y * 3812015801u)) ^ (_6481.z * 2798796415u)) * 1597334677u;
            float _6355 = _6330.y;
            uint3 _6509 = uint3(int3(_6319 + float3(0.0, 0.0, 1.0)));
            uint _6522 = (((_6509.x * 1597334677u) ^ (_6509.y * 3812015801u)) ^ (_6509.z * 2798796415u)) * 1597334677u;
            uint3 _6537 = uint3(int3(_6319 + float3(1.0, 0.0, 1.0)));
            uint _6550 = (((_6537.x * 1597334677u) ^ (_6537.y * 3812015801u)) ^ (_6537.z * 2798796415u)) * 1597334677u;
            uint3 _6565 = uint3(int3(_6319 + float3(0.0, 1.0, 1.0)));
            uint _6578 = (((_6565.x * 1597334677u) ^ (_6565.y * 3812015801u)) ^ (_6565.z * 2798796415u)) * 1597334677u;
            uint3 _6593 = uint3(int3(_6319 + float3(1.0)));
            uint _6606 = (((_6593.x * 1597334677u) ^ (_6593.y * 3812015801u)) ^ (_6593.z * 2798796415u)) * 1597334677u;
            float3 _6281 = (_6275 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6632 = floor(_6281);
            float3 _6635 = _6281 - _6632;
            float3 _6643 = (_6635 * _6635) * (float3(3.0) - (_6635 * 2.0));
            uint3 _6710 = uint3(int3(_6632));
            uint _6723 = (((_6710.x * 1597334677u) ^ (_6710.y * 3812015801u)) ^ (_6710.z * 2798796415u)) * 1597334677u;
            uint3 _6738 = uint3(int3(_6632 + float3(1.0, 0.0, 0.0)));
            uint _6751 = (((_6738.x * 1597334677u) ^ (_6738.y * 3812015801u)) ^ (_6738.z * 2798796415u)) * 1597334677u;
            float _6652 = _6643.x;
            uint3 _6766 = uint3(int3(_6632 + float3(0.0, 1.0, 0.0)));
            uint _6779 = (((_6766.x * 1597334677u) ^ (_6766.y * 3812015801u)) ^ (_6766.z * 2798796415u)) * 1597334677u;
            uint3 _6794 = uint3(int3(_6632 + float3(1.0, 1.0, 0.0)));
            uint _6807 = (((_6794.x * 1597334677u) ^ (_6794.y * 3812015801u)) ^ (_6794.z * 2798796415u)) * 1597334677u;
            float _6668 = _6643.y;
            uint3 _6822 = uint3(int3(_6632 + float3(0.0, 0.0, 1.0)));
            uint _6835 = (((_6822.x * 1597334677u) ^ (_6822.y * 3812015801u)) ^ (_6822.z * 2798796415u)) * 1597334677u;
            uint3 _6850 = uint3(int3(_6632 + float3(1.0, 0.0, 1.0)));
            uint _6863 = (((_6850.x * 1597334677u) ^ (_6850.y * 3812015801u)) ^ (_6850.z * 2798796415u)) * 1597334677u;
            uint3 _6878 = uint3(int3(_6632 + float3(0.0, 1.0, 1.0)));
            uint _6891 = (((_6878.x * 1597334677u) ^ (_6878.y * 3812015801u)) ^ (_6878.z * 2798796415u)) * 1597334677u;
            uint3 _6906 = uint3(int3(_6632 + float3(1.0)));
            uint _6919 = (((_6906.x * 1597334677u) ^ (_6906.y * 3812015801u)) ^ (_6906.z * 2798796415u)) * 1597334677u;
            float _6286 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6245);
            float _6290 = ((mix(mix(mix(float((_6410 ^ (_6410 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6438 ^ (_6438 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6339), mix(float((_6466 ^ (_6466 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6494 ^ (_6494 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6339), _6355), mix(mix(float((_6522 ^ (_6522 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6550 ^ (_6550 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6339), mix(float((_6578 ^ (_6578 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6606 ^ (_6606 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6339), _6355), _6330.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6723 ^ (_6723 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6751 ^ (_6751 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6652), mix(float((_6779 ^ (_6779 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6807 ^ (_6807 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6652), _6668), mix(mix(float((_6835 ^ (_6835 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6863 ^ (_6863 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6652), mix(float((_6891 ^ (_6891 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6919 ^ (_6919 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6652), _6668), _6643.z) * 0.3499999940395355224609375)) - 0.5;
            _20382 = smoothstep(-_6286, _6286, (_6267 + (-24.450000762939453125)) + (_6290 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6245)));
            break;
        } while(false);
        _21180 = _6236;
        _21121 = _20382;
        _20666 = mix(_20384, (in.m_4939.xyz * _6229) * mix(float3(1.0), _20381.xyz * 2.0, float3(0.5)), float3(_20382));
    }
    else
    {
        _21180 = float2(0.0);
        _21121 = 0.0;
        _20666 = _20384;
    }
    float3 _5011 = fast::normalize(in.m_1782);
    bool _5015 = _1712._m6.w < (-0.5);
    float3 _20388;
    float3 _20396;
    float4 _21019;
    if (_5015)
    {
        float4 _5026 = _5021.sample(_1362, in.m_4343);
        float3 _5036 = in.m_1788.xyz - (_5011 * dot(_5011, in.m_1788.xyz));
        float3 _20387;
        if (dot(_5036, _5036) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5044 = fast::normalize(_5036);
            _20387 = fast::normalize(((_5044 * ((_5026.x * 2.0) - 1.0)) + ((cross(_5011, _5044) * ((in.m_1788.w < 0.0) ? (-1.0) : 1.0)) * ((_5026.y * 2.0) - 1.0))) + (_5011 * ((_5026.z * 2.0) - 1.0)));
        }
        else
        {
            _20387 = _5011;
        }
        float3 _20414;
        if (_4924)
        {
            _20414 = fast::normalize(transpose(float3x3(in.m_1925, in.m_1927, in.m_1929)) * _20387);
        }
        else
        {
            _20414 = _20399;
        }
        _21019 = _5026;
        _20396 = _20414;
        _20388 = _20387;
    }
    else
    {
        _21019 = float4(0.5, 0.5, 1.0, 1.0);
        _20396 = _20399;
        _20388 = _5011;
    }
    bool _5100 = _1712._m6.y > 0.5;
    float3 _20574;
    if (_5100 && _4924)
    {
        bool _6966 = (_1712._m7.y > 0.5) && (_1712._m7.y < 1.5);
        float3 _6969 = sign(_20396 + float3(9.9999999747524270787835121154785e-07));
        float3 _20520;
        if (_20419.x > 0.0)
        {
            bool3 _6975 = bool3(_6966);
            float3 _6976 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6975);
            float3 _6979 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6975);
            float3 _6984 = float3(_6969.x, 0.0, 0.0);
            float4 _7097 = _2182.sample(_1362, _20438, gradient2d(_20457.xy, _20457.zw));
            float3 _20470;
            if (_1712._m6.z > 0.5)
            {
                float2 _20469;
                if (_1712._m6.z > 1.5)
                {
                    _20469 = _7097.xw;
                }
                else
                {
                    _20469 = _7097.xy;
                }
                float2 _7159 = (_20469 * 2.0) - float2(1.0);
                _20470 = float3(_7159, sqrt(fast::clamp(1.0 - dot(_7159, _7159), 0.0, 1.0)));
            }
            else
            {
                _20470 = (_7097.xyz * 2.0) - float3(1.0);
            }
            float2 _7181 = _20470.xy * _1712._m4.z;
            float3 _19663 = _20470;
            _19663.x = _7181.x;
            _19663.y = _7181.y;
            float3 _7109 = float3(dot(_20396, _6976), dot(_20396, _6979), dot(_20396, _6984)) + float3(0.0, 0.0, 1.0);
            float3 _7111 = _19663 * float3(-1.0, -1.0, 1.0);
            float3 _7122 = ((_7109 * dot(_7109, _7111)) / float3(_7109.z)) - _7111;
            _20520 = (((_6976 * _7122.x) + (_6979 * _7122.y)) + (_6984 * _7122.z)) * _20419.x;
        }
        else
        {
            _20520 = float3(0.0);
        }
        float3 _20569;
        if (_20419.y > 0.0)
        {
            bool3 _7000 = bool3(_1712._m7.y > 1.5);
            float3 _7001 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7000);
            float3 _7005 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7000);
            float3 _7010 = float3(0.0, _6969.y, 0.0);
            float4 _7202 = _2182.sample(_1362, _20482, gradient2d(_20502.xy, _20502.zw));
            float3 _20514;
            if (_1712._m6.z > 0.5)
            {
                float2 _20513;
                if (_1712._m6.z > 1.5)
                {
                    _20513 = _7202.xw;
                }
                else
                {
                    _20513 = _7202.xy;
                }
                float2 _7264 = (_20513 * 2.0) - float2(1.0);
                _20514 = float3(_7264, sqrt(fast::clamp(1.0 - dot(_7264, _7264), 0.0, 1.0)));
            }
            else
            {
                _20514 = (_7202.xyz * 2.0) - float3(1.0);
            }
            float2 _7286 = _20514.xy * _1712._m4.z;
            float3 _19674 = _20514;
            _19674.x = _7286.x;
            _19674.y = _7286.y;
            float3 _7214 = float3(dot(_20396, _7001), dot(_20396, _7005), dot(_20396, _7010)) + float3(0.0, 0.0, 1.0);
            float3 _7216 = _19674 * float3(-1.0, -1.0, 1.0);
            float3 _7227 = ((_7214 * dot(_7214, _7216)) / float3(_7214.z)) - _7216;
            _20569 = _20520 + ((((_7001 * _7227.x) + (_7005 * _7227.y)) + (_7010 * _7227.z)) * _20419.y);
        }
        else
        {
            _20569 = _20520;
        }
        float3 _20570;
        if (_20419.z > 0.0)
        {
            bool3 _7025 = bool3(_6966);
            float3 _7026 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7025);
            float3 _7029 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7025);
            float3 _7034 = float3(0.0, 0.0, _6969.z);
            float4 _7307 = _2182.sample(_1362, _20529, gradient2d(_20551.xy, _20551.zw));
            float3 _20563;
            if (_1712._m6.z > 0.5)
            {
                float2 _20562;
                if (_1712._m6.z > 1.5)
                {
                    _20562 = _7307.xw;
                }
                else
                {
                    _20562 = _7307.xy;
                }
                float2 _7369 = (_20562 * 2.0) - float2(1.0);
                _20563 = float3(_7369, sqrt(fast::clamp(1.0 - dot(_7369, _7369), 0.0, 1.0)));
            }
            else
            {
                _20563 = (_7307.xyz * 2.0) - float3(1.0);
            }
            float2 _7391 = _20563.xy * _1712._m4.z;
            float3 _19685 = _20563;
            _19685.x = _7391.x;
            _19685.y = _7391.y;
            float3 _7319 = float3(dot(_20396, _7026), dot(_20396, _7029), dot(_20396, _7034)) + float3(0.0, 0.0, 1.0);
            float3 _7321 = _19685 * float3(-1.0, -1.0, 1.0);
            float3 _7332 = ((_7319 * dot(_7319, _7321)) / float3(_7319.z)) - _7321;
            _20570 = _20569 + ((((_7026 * _7332.x) + (_7029 * _7332.y)) + (_7034 * _7332.z)) * _20419.z);
        }
        else
        {
            _20570 = _20569;
        }
        float3 _7055 = cross(in.m_1925, in.m_1927);
        _20574 = fast::normalize((float3x3(cross(in.m_1927, in.m_1929), cross(in.m_1929, in.m_1925), _7055) * _20570) * ((dot(_7055, in.m_1929) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _20575;
        if (_5100)
        {
            float3 _5121 = in.m_1788.xyz - (_20388 * dot(_20388, in.m_1788.xyz));
            float3 _20576;
            if (dot(_5121, _5121) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5129 = fast::normalize(_5121);
                float4 _5144 = _2182.sample(_1362, _4920);
                float3 _20391;
                if (_1712._m6.z > 0.5)
                {
                    float2 _20390;
                    if (_1712._m6.z > 1.5)
                    {
                        _20390 = _5144.xw;
                    }
                    else
                    {
                        _20390 = _5144.xy;
                    }
                    float2 _5165 = (_20390 * 2.0) - float2(1.0);
                    _20391 = float3(_5165, sqrt(fast::clamp(1.0 - dot(_5165, _5165), 0.0, 1.0)));
                }
                else
                {
                    _20391 = (_5144.xyz * 2.0) - float3(1.0);
                }
                float2 _5187 = _20391.xy * _1712._m4.z;
                _20576 = fast::normalize(((_5129 * _5187.x) + ((cross(_20388, _5129) * ((in.m_1788.w < 0.0) ? (-1.0) : 1.0)) * _5187.y)) + (_20388 * _20391.z));
            }
            else
            {
                _20576 = _20388;
            }
            _20575 = _20576;
        }
        else
        {
            _20575 = _20388;
        }
        _20574 = _20575;
    }
    bool _5210 = _1712._m5.w > 0.5;
    float _20571;
    if (_5210)
    {
        _20571 = fast::clamp(_1712._m1.z, 0.0, 1.0);
    }
    else
    {
        _20571 = 0.0;
    }
    bool _5226;
    if (_5210)
    {
        _5226 = !gl_FrontFacing;
    }
    else
    {
        _5226 = _5210;
    }
    float3 _21249;
    if (_5226 && (_20571 <= 0.0))
    {
        _21249 = -_20574;
    }
    else
    {
        _21249 = _20574;
    }
    float3 _5238 = fast::normalize(_325._m4.xyz);
    float3 _5244 = _325._m6.xyz - in.m_2406;
    float3 _5245 = fast::normalize(_5244);
    float3 _5250 = fast::normalize(_5238 + _5245);
    float3 _5256 = _5011 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5261 = in.m_5258.x > 0.5;
    float3 _21231;
    float _21288;
    if ((_325._m5.w > 0.5) && _5261)
    {
        float _20632;
        float3 _20633;
        do
        {
            int _7417 = int(_325._m21.x);
            float _7425 = dot(_325._m20.xyz, in.m_2406) + _325._m20.w;
            int _20577;
            _20577 = 0;
            for (;;)
            {
                bool _7431 = _20577 < (_7417 - 1);
                bool _7439;
                if (_7431)
                {
                    _7439 = _7425 > _325._m16[_20577];
                }
                else
                {
                    _7439 = _7431;
                }
                if (_7439)
                {
                    _20577++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_7425 > _325._m16[_20577])
            {
                _20633 = float3(1.0);
                _20632 = 1.0;
                break;
            }
            float _20590;
            do
            {
                float4 _7541 = _325._m14[_20577] * float4(in.m_2406 + (_5256 * _325._m18[_20577]), 1.0);
                float _7544 = _7541.x;
                bool _7545 = _7544 < 0.0;
                bool _7552;
                if (!_7545)
                {
                    _7552 = _7544 > 1.0;
                }
                else
                {
                    _7552 = _7545;
                }
                bool _7559;
                if (!_7552)
                {
                    _7559 = _7541.y < 0.0;
                }
                else
                {
                    _7559 = _7552;
                }
                bool _7566;
                if (!_7559)
                {
                    _7566 = _7541.y > 1.0;
                }
                else
                {
                    _7566 = _7559;
                }
                if (_7566)
                {
                    _20590 = 1.0;
                    break;
                }
                float2 _7579 = float2(float(_20577 & 1), float(_20577 >> 1)) * _325._m23.xy;
                float _7586 = fast::min(_7541.z, 1.0) - _325._m19[_20577];
                float2 _7605 = _325._m22.xy * 0.5;
                float2 _7610 = _7579 + (_7541.xy * _325._m23.xy);
                float4 _7623 = float4(_7579 + _7605, (_7579 + _325._m23.xy) - _7605);
                float _20589;
                do
                {
                    int _7649 = int(_325._m22.z);
                    if (_7649 <= 0)
                    {
                        _20589 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_7610, _7623.xy, _7623.zw), _7586).xy, _7586);
                        break;
                    }
                    float2 _7672 = (_7610 / _325._m22.xy) + float2(0.5);
                    float2 _7673 = floor(_7672);
                    float2 _7678 = _7672 - _7673;
                    float2 _7681 = _7673 - float2(0.5);
                    bool _7685 = _7649 == 1;
                    spvUnsafeArray<float2, 3> _7633;
                    spvUnsafeArray<float2, 3> _7634;
                    if (_7685)
                    {
                        float2 _7688 = _7678 * 2.0;
                        _7633[0] = float2(3.0) - _7688;
                        _7633[1] = float2(1.0) + _7688;
                        _7634[0] = ((float2(2.0) - _7678) / _7633[0]) - float2(1.0);
                        _7634[1] = (_7678 / _7633[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7715 = _7678 * 3.0;
                        _7633[0] = float2(4.0) - _7715;
                        _7633[1] = float2(7.0);
                        _7633[2] = float2(1.0) + _7715;
                        _7634[0] = ((float2(3.0) - (_7678 * 2.0)) / _7633[0]) - float2(2.0);
                        _7634[1] = (float2(3.0) + _7678) / _7633[1];
                        _7634[2] = (_7678 / _7633[2]) + float2(2.0);
                    }
                    int _22590 = _7685 ? 2 : 3;
                    int _20579;
                    float _20582;
                    _20582 = 0.0;
                    _20579 = 0;
                    float _20588;
                    for (; _20579 < _22590; _20582 = _20588, _20579++)
                    {
                        _20588 = _20582;
                        for (int _20585 = 0; _20585 < _22590; )
                        {
                            _20588 += ((_7633[_20585].x * _7633[_20579].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_7681 + float2(_7634[_20585].x, _7634[_20579].y)), _7623.xy, _7623.zw), _7586).xy, _7586));
                            _20585++;
                            continue;
                        }
                    }
                    _20589 = _20582 * (_7685 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _20590 = _20589;
                break;
            } while(false);
            float3 _20627;
            float _20630;
            if (_7425 > _325._m17[_20577])
            {
                float _7479 = (_7425 - _325._m17[_20577]) / (_325._m16[_20577] - _325._m17[_20577]);
                int _7481 = _20577 + 1;
                float3 _20628;
                float _20631;
                if (_7481 < _7417)
                {
                    float _20610;
                    do
                    {
                        float4 _7828 = _325._m14[_7481] * float4(in.m_2406 + (_5256 * _325._m18[_7481]), 1.0);
                        float _7831 = _7828.x;
                        bool _7832 = _7831 < 0.0;
                        bool _7839;
                        if (!_7832)
                        {
                            _7839 = _7831 > 1.0;
                        }
                        else
                        {
                            _7839 = _7832;
                        }
                        bool _7846;
                        if (!_7839)
                        {
                            _7846 = _7828.y < 0.0;
                        }
                        else
                        {
                            _7846 = _7839;
                        }
                        bool _7853;
                        if (!_7846)
                        {
                            _7853 = _7828.y > 1.0;
                        }
                        else
                        {
                            _7853 = _7846;
                        }
                        if (_7853)
                        {
                            _20610 = 1.0;
                            break;
                        }
                        float2 _7866 = float2(float(_7481 & 1), float(_7481 >> 1)) * _325._m23.xy;
                        float _7873 = fast::min(_7828.z, 1.0) - _325._m19[_7481];
                        float2 _7892 = _325._m22.xy * 0.5;
                        float2 _7897 = _7866 + (_7828.xy * _325._m23.xy);
                        float4 _7910 = float4(_7866 + _7892, (_7866 + _325._m23.xy) - _7892);
                        float _20609;
                        do
                        {
                            int _7936 = int(_325._m22.z);
                            if (_7936 <= 0)
                            {
                                _20609 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_7897, _7910.xy, _7910.zw), _7873).xy, _7873);
                                break;
                            }
                            float2 _7959 = (_7897 / _325._m22.xy) + float2(0.5);
                            float2 _7960 = floor(_7959);
                            float2 _7965 = _7959 - _7960;
                            float2 _7968 = _7960 - float2(0.5);
                            bool _7972 = _7936 == 1;
                            spvUnsafeArray<float2, 3> _7920;
                            spvUnsafeArray<float2, 3> _7921;
                            if (_7972)
                            {
                                float2 _7975 = _7965 * 2.0;
                                _7920[0] = float2(3.0) - _7975;
                                _7920[1] = float2(1.0) + _7975;
                                _7921[0] = ((float2(2.0) - _7965) / _7920[0]) - float2(1.0);
                                _7921[1] = (_7965 / _7920[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8002 = _7965 * 3.0;
                                _7920[0] = float2(4.0) - _8002;
                                _7920[1] = float2(7.0);
                                _7920[2] = float2(1.0) + _8002;
                                _7921[0] = ((float2(3.0) - (_7965 * 2.0)) / _7920[0]) - float2(2.0);
                                _7921[1] = (float2(3.0) + _7965) / _7920[1];
                                _7921[2] = (_7965 / _7920[2]) + float2(2.0);
                            }
                            int _22592 = _7972 ? 2 : 3;
                            int _20599;
                            float _20602;
                            _20602 = 0.0;
                            _20599 = 0;
                            float _20608;
                            for (; _20599 < _22592; _20602 = _20608, _20599++)
                            {
                                _20608 = _20602;
                                for (int _20605 = 0; _20605 < _22592; )
                                {
                                    _20608 += ((_7920[_20605].x * _7920[_20599].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_7968 + float2(_7921[_20605].x, _7921[_20599].y)), _7910.xy, _7910.zw), _7873).xy, _7873));
                                    _20605++;
                                    continue;
                                }
                            }
                            _20609 = _20602 * (_7972 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _20610 = _20609;
                        break;
                    } while(false);
                    _20631 = mix(_20590, _20610, _7479);
                    _20628 = mix(_699[_20577], _699[_7481], float3(_7479));
                }
                else
                {
                    _20631 = mix(_20590, 1.0, _7479);
                    _20628 = _699[_20577];
                }
                _20630 = _20631;
                _20627 = _20628;
            }
            else
            {
                _20630 = _20590;
                _20627 = _699[_20577];
            }
            _20633 = select(float3(1.0), _20627, bool3(_325._m22.w > 0.5));
            _20632 = _20630;
            break;
        } while(false);
        _21288 = _20632;
        _21231 = _20666 * _20633;
    }
    else
    {
        _21288 = 1.0;
        _21231 = _20666;
    }
    float3 _5287 = _325._m5.xyz * _325._m4.w;
    float _20966;
    if (_1712._m6.w > 0.5)
    {
        _20966 = 1.0;
    }
    else
    {
        float4 _20965;
        if (_4924)
        {
            float4 _20889;
            if (_20419.x > 0.0)
            {
                _20889 = _5021.sample(_1362, _20438, gradient2d(_20457.xy, _20457.zw)) * _20419.x;
            }
            else
            {
                _20889 = float4(0.0);
            }
            float4 _20963;
            if (_20419.y > 0.0)
            {
                _20963 = _20889 + (_5021.sample(_1362, _20482, gradient2d(_20502.xy, _20502.zw)) * _20419.y);
            }
            else
            {
                _20963 = _20889;
            }
            float4 _20964;
            if (_20419.z > 0.0)
            {
                _20964 = _20963 + (_5021.sample(_1362, _20529, gradient2d(_20551.xy, _20551.zw)) * _20419.z);
            }
            else
            {
                _20964 = _20963;
            }
            _20965 = _20964;
        }
        else
        {
            _20965 = _5021.sample(_1362, _4920);
        }
        _20966 = 1.0 + (_1712._m4.w * (_20965.x - 1.0));
    }
    float _21058;
    if (_5015)
    {
        float4 _21005;
        if (_4924)
        {
            float4 _20991;
            if (_20419.x > 0.0)
            {
                _20991 = _5324.sample(_1362, _20438, gradient2d(_20457.xy, _20457.zw)) * _20419.x;
            }
            else
            {
                _20991 = float4(0.0);
            }
            float4 _21003;
            if (_20419.y > 0.0)
            {
                _21003 = _20991 + (_5324.sample(_1362, _20482, gradient2d(_20502.xy, _20502.zw)) * _20419.y);
            }
            else
            {
                _21003 = _20991;
            }
            float4 _21004;
            if (_20419.z > 0.0)
            {
                _21004 = _21003 + (_5324.sample(_1362, _20529, gradient2d(_20551.xy, _20551.zw)) * _20419.z);
            }
            else
            {
                _21004 = _21003;
            }
            _21005 = _21004;
        }
        else
        {
            _21005 = _5324.sample(_1362, _4920);
        }
        _21058 = (1.0 + (_1712._m4.w * (_21005.x - 1.0))) * _21019.w;
    }
    else
    {
        _21058 = _20966;
    }
    float _5343 = abs(in.m_1788.w);
    float _21302;
    if (_5343 > 0.0)
    {
        _21302 = _21058 * fast::min(_5343, 1.0);
    }
    else
    {
        _21302 = _21058;
    }
    float3 _21902;
    float3 _22042;
    if (!_5210)
    {
        float _5360 = dot(_21249, _5238);
        float3 _21894;
        if (_325._m29.x > 0.5)
        {
            float _8275 = (_325._m29.z * _21249.x) - (_325._m29.w * _21249.z);
            float _8288 = (_325._m29.w * _21249.x) + (_325._m29.z * _21249.z);
            float _8306 = 1.09254801273345947265625 * _8275;
            spvUnsafeArray<float, 9> _19563 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _21249.y, 0.48860299587249755859375 * _8288, 0.48860299587249755859375 * _8275, _8306 * _21249.y, (1.09254801273345947265625 * _21249.y) * _8288, 0.3153919875621795654296875 * (((3.0 * _8288) * _8288) - 1.0), _8306 * _8288, 0.546274006366729736328125 * ((_8275 * _8275) - (_21249.y * _21249.y)) });
            spvUnsafeArray<float, 9> _8220 = _19563;
            float3 _21893;
            _21893 = float3(0.0);
            for (int _21892 = 0; _21892 < 9; )
            {
                _21893 += (_1360.read(uint2((int2(496, 256) + int2(_21892, 0))), 0).xyz * _8220[_21892]);
                _21892++;
                continue;
            }
            _21894 = fast::max(_21893, float3(0.0)) * _325._m29.y;
        }
        else
        {
            _21894 = mix(_325._m9.xyz, _325._m8.xyz, float3((_21249.y * 0.5) + 0.5)) * _325._m8.w;
        }
        float3 _5410 = (_21231 * ((_21894 * _21302) + ((_5287 * fast::max(_5360, 0.0)) * _21288))) + ((_5287 * ((powr(fast::max(dot(_21249, _5250), 0.0), _1712._m1.w) * _1712._m1.z) * step(0.0, _5360))) * _21288);
        float3 _21903;
        if (_325._m13.w > 0.5)
        {
            float2 _8391 = fast::clamp(floor(gl_FragCoord.xy * _325._m12.xy), float2(0.0), _325._m13.xy - float2(1.0));
            uint _8419 = uint((((fast::clamp(floor((log2(fast::max(dot(_325._m11.xyz, in.m_2406) + _325._m11.w, 9.9999999747524270787835121154785e-07)) * _325._m12.z) + _325._m12.w), 0.0, _325._m13.z - 1.0) * _325._m13.y) + _8391.y) * _325._m13.x) + _8391.x);
            uint _8421 = _8419 >> uint(2);
            uint _8423 = _8419 & 3u;
            uint _8427 = _2536._m0[_8421][_8423] & 65535u;
            uint _8429 = _2536._m0[_8421][_8423] >> uint(16);
            float3 _21904;
            _21904 = _5410;
            float3 _5490;
            spvUnsafeArray<float2, 3> _8837;
            spvUnsafeArray<float2, 3> _8838;
            spvUnsafeArray<float2, 3> _9050;
            spvUnsafeArray<float2, 3> _9051;
            for (uint _21901 = _8427; _21901 < (_8427 + _8429); _21904 = _5490, _21901++)
            {
                uint _8435 = _21901 / 3u;
                uint _8448 = (_2557._m0[_8435 >> uint(2)][_8435 & 3u] >> ((_21901 - (_8435 * 3u)) * 10u)) & 1023u;
                float3 _8465 = _2399._m0[_8448].xyz - in.m_2406;
                float _8468 = dot(_8465, _8465);
                float _8472 = _8468 * _2399._m0[_8448].w;
                float _8477 = fast::clamp(1.0 - (_8472 * _8472), 0.0, 1.0);
                float3 _8482 = _8465 * rsqrt(fast::max(_8468, 9.9999999392252902907785028219223e-09));
                float _8500 = fast::clamp((dot(-_8482, _2441._m0[_8448].xyz) * _2433._m0[_8448].w) + _2441._m0[_8448].w, 0.0, 1.0);
                float3 _8513 = _2433._m0[_8448].xyz * ((((_8477 * _8477) * _8500) * _8500) / fast::max(_8468, 9.9999997473787516355514526367188e-05));
                float3 _22333;
                if (_5261)
                {
                    float _22279;
                    do
                    {
                        uint _8549 = uint(_325._m21.z);
                        if (_8448 < _8549)
                        {
                            float _8571 = _325._m26[_8448].z * fast::max((_325._m15[_8448] * float4(in.m_2406, 1.0)).w, 0.0);
                            float4 _8595 = _325._m15[_8448] * float4((in.m_2406 + (_5256 * (_8571 * _325._m25.x))) + (_8482 * (_8571 * _325._m25.y)), 1.0);
                            float _8597 = _8595.w;
                            if (_8597 <= 0.0)
                            {
                                _22279 = 1.0;
                                break;
                            }
                            float3 _8606 = _8595.xyz / float3(_8597);
                            float _8608 = _8606.x;
                            bool _8609 = _8608 < 0.0;
                            bool _8616;
                            if (!_8609)
                            {
                                _8616 = _8608 > 1.0;
                            }
                            else
                            {
                                _8616 = _8609;
                            }
                            bool _8623;
                            if (!_8616)
                            {
                                _8623 = _8606.y < 0.0;
                            }
                            else
                            {
                                _8623 = _8616;
                            }
                            bool _8630;
                            if (!_8623)
                            {
                                _8630 = _8606.y > 1.0;
                            }
                            else
                            {
                                _8630 = _8623;
                            }
                            bool _8637;
                            if (!_8630)
                            {
                                _8637 = _8606.z > 1.0;
                            }
                            else
                            {
                                _8637 = _8630;
                            }
                            if (_8637)
                            {
                                _22279 = 1.0;
                                break;
                            }
                            float _8643 = _8606.z;
                            float2 _8809 = _325._m22.xy * 0.5;
                            float2 _8814 = _325._m26[_8448].xy + (_8606.xy * _325._m23.zw);
                            float4 _8827 = float4(_325._m26[_8448].xy + _8809, (_325._m26[_8448].xy + _325._m23.zw) - _8809);
                            float _22278;
                            do
                            {
                                int _8853 = int(_325._m22.z);
                                if (_8853 <= 0)
                                {
                                    float2 _8863 = fast::clamp(_8814, _8827.xy, _8827.zw);
                                    _22278 = spvDepthCast(_345).sample_compare(_345Smplr, float3(_8863, _8643).xy, _8643);
                                    break;
                                }
                                float2 _8876 = (_8814 / _325._m22.xy) + float2(0.5);
                                float2 _8877 = floor(_8876);
                                float2 _8882 = _8876 - _8877;
                                float2 _8885 = _8877 - float2(0.5);
                                bool _8889 = _8853 == 1;
                                if (_8889)
                                {
                                    float2 _8892 = _8882 * 2.0;
                                    _8837[0] = float2(3.0) - _8892;
                                    _8837[1] = float2(1.0) + _8892;
                                    _8838[0] = ((float2(2.0) - _8882) / _8837[0]) - float2(1.0);
                                    _8838[1] = (_8882 / _8837[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8919 = _8882 * 3.0;
                                    _8837[0] = float2(4.0) - _8919;
                                    _8837[1] = float2(7.0);
                                    _8837[2] = float2(1.0) + _8919;
                                    _8838[0] = ((float2(3.0) - (_8882 * 2.0)) / _8837[0]) - float2(2.0);
                                    _8838[1] = (float2(3.0) + _8882) / _8837[1];
                                    _8838[2] = (_8882 / _8837[2]) + float2(2.0);
                                }
                                int _22596 = _8889 ? 2 : 3;
                                int _22268;
                                float _22271;
                                _22271 = 0.0;
                                _22268 = 0;
                                float _22277;
                                for (; _22268 < _22596; _22271 = _22277, _22268++)
                                {
                                    _22277 = _22271;
                                    for (int _22274 = 0; _22274 < _22596; )
                                    {
                                        _22277 += ((_8837[_22274].x * _8837[_22268].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_8885 + float2(_8838[_22274].x, _8838[_22268].y)), _8827.xy, _8827.zw), _8643).xy, _8643));
                                        _22274++;
                                        continue;
                                    }
                                }
                                _22278 = _22271 * (_8889 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _22279 = _22278;
                            break;
                        }
                        uint _8653 = _8448 - _8549;
                        if (_8653 >= uint(_325._m21.w))
                        {
                            _22279 = 1.0;
                            break;
                        }
                        float _8674 = _325._m27[_8653].w * length(in.m_2406 - _325._m27[_8653].xyz);
                        float3 _8692 = ((in.m_2406 + (_5256 * (_8674 * _325._m25.x))) + (_8482 * (_8674 * _325._m25.y))) - _325._m27[_8653].xyz;
                        float3 _8694 = abs(_8692);
                        float _8696 = _8694.x;
                        float _8698 = _8694.y;
                        bool _8699 = _8696 >= _8698;
                        bool _8707;
                        if (_8699)
                        {
                            _8707 = _8696 >= _8694.z;
                        }
                        else
                        {
                            _8707 = _8699;
                        }
                        float _22253;
                        int _22255;
                        if (_8707)
                        {
                            _22255 = (_8692.x > 0.0) ? 0 : 1;
                            _22253 = _8696;
                        }
                        else
                        {
                            float _8719 = _8694.z;
                            bool _8720 = _8698 >= _8719;
                            int _22256;
                            if (_8720)
                            {
                                _22256 = (_8692.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _22256 = (_8692.z > 0.0) ? 4 : 5;
                            }
                            _22255 = _22256;
                            _22253 = _8720 ? _8698 : _8719;
                        }
                        if (_22253 <= 0.0)
                        {
                            _22279 = 1.0;
                            break;
                        }
                        float2 _8757 = float2(dot(_8692, _1003[_22255]), dot(_8692, _1012[_22255])) / float2(_22253 * _325._m24.z);
                        float _8764 = _325._m28[_8653].z + (_325._m28[_8653].w / _22253);
                        if (_8764 > 1.0)
                        {
                            _22279 = 1.0;
                            break;
                        }
                        float2 _8782 = _325._m28[_8653].xy + (float2(float(spvSMod(_22255, 3)), float(_22255 / 3)) * _325._m24.xy);
                        float2 _9022 = _325._m22.xy * 0.5;
                        float2 _9027 = _8782 + (float2(0.5 + (0.5 * _8757.x), 0.5 - (0.5 * _8757.y)) * _325._m24.xy);
                        float4 _9040 = float4(_8782 + _9022, (_8782 + _325._m24.xy) - _9022);
                        float _22267;
                        do
                        {
                            int _9066 = int(_325._m22.z);
                            if (_9066 <= 0)
                            {
                                _22267 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_9027, _9040.xy, _9040.zw), _8764).xy, _8764);
                                break;
                            }
                            float2 _9089 = (_9027 / _325._m22.xy) + float2(0.5);
                            float2 _9090 = floor(_9089);
                            float2 _9095 = _9089 - _9090;
                            float2 _9098 = _9090 - float2(0.5);
                            bool _9102 = _9066 == 1;
                            if (_9102)
                            {
                                float2 _9105 = _9095 * 2.0;
                                _9050[0] = float2(3.0) - _9105;
                                _9050[1] = float2(1.0) + _9105;
                                _9051[0] = ((float2(2.0) - _9095) / _9050[0]) - float2(1.0);
                                _9051[1] = (_9095 / _9050[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _9132 = _9095 * 3.0;
                                _9050[0] = float2(4.0) - _9132;
                                _9050[1] = float2(7.0);
                                _9050[2] = float2(1.0) + _9132;
                                _9051[0] = ((float2(3.0) - (_9095 * 2.0)) / _9050[0]) - float2(2.0);
                                _9051[1] = (float2(3.0) + _9095) / _9050[1];
                                _9051[2] = (_9095 / _9050[2]) + float2(2.0);
                            }
                            int _22599 = _9102 ? 2 : 3;
                            int _22257;
                            float _22260;
                            _22260 = 0.0;
                            _22257 = 0;
                            float _22266;
                            for (; _22257 < _22599; _22260 = _22266, _22257++)
                            {
                                _22266 = _22260;
                                for (int _22263 = 0; _22263 < _22599; )
                                {
                                    _22266 += ((_9050[_22263].x * _9050[_22257].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_9098 + float2(_9051[_22263].x, _9051[_22257].y)), _9040.xy, _9040.zw), _8764).xy, _8764));
                                    _22263++;
                                    continue;
                                }
                            }
                            _22267 = _22260 * (_9102 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22279 = _22267;
                        break;
                    } while(false);
                    _22333 = _8513 * _22279;
                }
                else
                {
                    _22333 = _8513;
                }
                float _5461 = dot(_21249, _8482);
                _5490 = _21904 + (((_21231 * fast::max(_5461, 0.0)) * _22333) + (_22333 * ((powr(fast::max(dot(_21249, fast::normalize(_8482 + _5245)), 0.0), _1712._m1.w) * _1712._m1.z) * step(0.0, _5461))));
            }
            _21903 = _21904;
        }
        else
        {
            _21903 = _5410;
        }
        _22042 = float3(0.0);
        _21902 = _21903;
    }
    else
    {
        float4 _21104;
        if (_4924)
        {
            float4 _21088;
            if (_20419.x > 0.0)
            {
                _21088 = _5324.sample(_1362, _20438, gradient2d(_20457.xy, _20457.zw)) * _20419.x;
            }
            else
            {
                _21088 = float4(0.0);
            }
            float4 _21102;
            if (_20419.y > 0.0)
            {
                _21102 = _21088 + (_5324.sample(_1362, _20482, gradient2d(_20502.xy, _20502.zw)) * _20419.y);
            }
            else
            {
                _21102 = _21088;
            }
            float4 _21103;
            if (_20419.z > 0.0)
            {
                _21103 = _21102 + (_5324.sample(_1362, _20529, gradient2d(_20551.xy, _20551.zw)) * _20419.z);
            }
            else
            {
                _21103 = _21102;
            }
            _21104 = _21103;
        }
        else
        {
            _21104 = _5324.sample(_1362, _4920);
        }
        float _5513 = fast::clamp(_1712._m4.x * _21104.z, 0.0, 1.0);
        float _5520 = fast::clamp(_1712._m4.y * _21104.y, 0.04500000178813934326171875, 1.0);
        float _21303;
        float _21304;
        if (_21121 > 0.0)
        {
            _21304 = mix(_5513, _21180.y, _21121);
            _21303 = mix(_5520, fast::max(_21180.x, 0.04500000178813934326171875), _21121);
        }
        else
        {
            _21304 = _5513;
            _21303 = _5520;
        }
        float3 _21905;
        float3 _22047;
        if (_2642._m1.z > 0.5)
        {
            float2 _9396 = (in.m_4343 - float2(0.5)) * 2.0;
            float _9398 = length(_9396);
            bool _9404 = _9398 > 1.0;
            float2 _21794;
            if (_9404)
            {
                _21794 = _9396 / float2(_9398);
            }
            else
            {
                _21794 = _9396;
            }
            float3 _9903;
            float3 _21795;
            do
            {
                float _9863 = asin(fast::min(length(_21794), 1.0));
                float _9866 = asin(fast::clamp(_2642._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _9870 = fast::min(_9863 / _9866, 1.0);
                float _9874 = 1.0 - (_9870 * _9870);
                float _9886 = precise::atan2(_21794.y, _21794.x + 9.999999717180685365747194737196e-10);
                float _9888 = sin(_9863);
                float _9890 = cos(_9886);
                float _9895 = sin(_9886);
                float _9898 = cos(_9863);
                float3 _9899 = float3(_9888 * _9890, _9888 * _9895, _9898);
                float _9902 = 1.0 + ((0.07999999821186065673828125 * _9874) * _9874);
                _9903 = _9899 * _9902;
                if (_9863 >= _9866)
                {
                    _21795 = _9899;
                    break;
                }
                _21795 = fast::normalize(_9899 + ((float3(_9898 * _9890, _9898 * _9895, -_9888) * (((0.319999992847442626953125 * _9870) * _9874) / _9866)) / float3(_9902)));
                break;
            } while(false);
            float3 _21796;
            if (_9404)
            {
                _21796 = float3(_21795.xy, -_21795.z);
            }
            else
            {
                _21796 = _21795;
            }
            float3 _21799;
            float3 _21800;
            float3 _21801;
            if (dot(in.m_1788.xyz, in.m_1788.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _9440 = fast::normalize(cross(_5256, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _21801 = _5256;
                _21800 = _9440;
                _21799 = cross(_9440, _5256);
            }
            else
            {
                float3 _9446 = fast::normalize(in.m_1788.xyz);
                float3 _9452 = _5256 - (_9446 * _21796.x);
                float _9454 = length(_9452);
                float2 _9462 = _21796.yz / float2(fast::max(length(_21796.yz), 9.9999999747524270787835121154785e-07));
                float3 _21797;
                if (_9454 > 9.9999999747524270787835121154785e-07)
                {
                    _21797 = _9452 / float3(_9454);
                }
                else
                {
                    _21797 = _5256;
                }
                float3 _9476 = cross(_9446, _21797);
                float _9478 = _9462.x;
                float _9482 = _9462.y;
                _21801 = (_21797 * _9482) + (_9476 * _9478);
                _21800 = (_21797 * _9478) - (_9476 * _9482);
                _21799 = _9446;
            }
            float _9508 = 1.08000004291534423828125 - _2642._m6.z;
            bool _9510 = _9398 < 1.0;
            bool _9517;
            if (_9510)
            {
                _9517 = _9903.z > _9508;
            }
            else
            {
                _9517 = _9510;
            }
            float3 _21806;
            float _21810;
            float _21812;
            if (_9517)
            {
                float3 _9522 = refract(-float3(dot(_5245, _21799), dot(_5245, _21800), dot(_5245, _21801)), _21796, 0.7485029697418212890625);
                float _9525 = _9522.z;
                float2 _21805;
                if (_9525 < (-0.001000000047497451305389404296875))
                {
                    _21805 = _9903.xy + (_9522.xy * ((_9508 - _9903.z) / _9525));
                }
                else
                {
                    _21805 = _9396;
                }
                float _9547 = length(_21805);
                float _9548 = smoothstep(_2642._m4.w - 0.0350000001490116119384765625, _2642._m4.w + 0.014999999664723873138427734375, _9547);
                float _9960 = _9547 / _2642._m4.w;
                float _9966 = precise::atan2(_21805.y, _21805.x + 9.999999717180685365747194737196e-10);
                float2 _9971 = float2(cos(_9966), sin(_9966));
                float3 _9978 = float3(_9971 * 26.0, _9960 * 2.2000000476837158203125);
                float3 _10063 = floor(_9978);
                float3 _10066 = _9978 - _10063;
                float3 _10074 = (_10066 * _10066) * (float3(3.0) - (_10066 * 2.0));
                uint3 _10141 = uint3(int3(_10063));
                uint _10154 = (((_10141.x * 1597334677u) ^ (_10141.y * 3812015801u)) ^ (_10141.z * 2798796415u)) * 1597334677u;
                uint3 _10169 = uint3(int3(_10063 + float3(1.0, 0.0, 0.0)));
                uint _10182 = (((_10169.x * 1597334677u) ^ (_10169.y * 3812015801u)) ^ (_10169.z * 2798796415u)) * 1597334677u;
                float _10083 = _10074.x;
                uint3 _10197 = uint3(int3(_10063 + float3(0.0, 1.0, 0.0)));
                uint _10210 = (((_10197.x * 1597334677u) ^ (_10197.y * 3812015801u)) ^ (_10197.z * 2798796415u)) * 1597334677u;
                uint3 _10225 = uint3(int3(_10063 + float3(1.0, 1.0, 0.0)));
                uint _10238 = (((_10225.x * 1597334677u) ^ (_10225.y * 3812015801u)) ^ (_10225.z * 2798796415u)) * 1597334677u;
                float _10099 = _10074.y;
                uint3 _10253 = uint3(int3(_10063 + float3(0.0, 0.0, 1.0)));
                uint _10266 = (((_10253.x * 1597334677u) ^ (_10253.y * 3812015801u)) ^ (_10253.z * 2798796415u)) * 1597334677u;
                uint3 _10281 = uint3(int3(_10063 + float3(1.0, 0.0, 1.0)));
                uint _10294 = (((_10281.x * 1597334677u) ^ (_10281.y * 3812015801u)) ^ (_10281.z * 2798796415u)) * 1597334677u;
                uint3 _10309 = uint3(int3(_10063 + float3(0.0, 1.0, 1.0)));
                uint _10322 = (((_10309.x * 1597334677u) ^ (_10309.y * 3812015801u)) ^ (_10309.z * 2798796415u)) * 1597334677u;
                uint3 _10337 = uint3(int3(_10063 + float3(1.0)));
                uint _10350 = (((_10337.x * 1597334677u) ^ (_10337.y * 3812015801u)) ^ (_10337.z * 2798796415u)) * 1597334677u;
                float3 _9988 = float3(_9971 * 61.0, (_9960 * 4.0) + 7.0);
                float3 _10376 = floor(_9988);
                float3 _10379 = _9988 - _10376;
                float3 _10387 = (_10379 * _10379) * (float3(3.0) - (_10379 * 2.0));
                uint3 _10454 = uint3(int3(_10376));
                uint _10467 = (((_10454.x * 1597334677u) ^ (_10454.y * 3812015801u)) ^ (_10454.z * 2798796415u)) * 1597334677u;
                uint3 _10482 = uint3(int3(_10376 + float3(1.0, 0.0, 0.0)));
                uint _10495 = (((_10482.x * 1597334677u) ^ (_10482.y * 3812015801u)) ^ (_10482.z * 2798796415u)) * 1597334677u;
                float _10396 = _10387.x;
                uint3 _10510 = uint3(int3(_10376 + float3(0.0, 1.0, 0.0)));
                uint _10523 = (((_10510.x * 1597334677u) ^ (_10510.y * 3812015801u)) ^ (_10510.z * 2798796415u)) * 1597334677u;
                uint3 _10538 = uint3(int3(_10376 + float3(1.0, 1.0, 0.0)));
                uint _10551 = (((_10538.x * 1597334677u) ^ (_10538.y * 3812015801u)) ^ (_10538.z * 2798796415u)) * 1597334677u;
                float _10412 = _10387.y;
                uint3 _10566 = uint3(int3(_10376 + float3(0.0, 0.0, 1.0)));
                uint _10579 = (((_10566.x * 1597334677u) ^ (_10566.y * 3812015801u)) ^ (_10566.z * 2798796415u)) * 1597334677u;
                uint3 _10594 = uint3(int3(_10376 + float3(1.0, 0.0, 1.0)));
                uint _10607 = (((_10594.x * 1597334677u) ^ (_10594.y * 3812015801u)) ^ (_10594.z * 2798796415u)) * 1597334677u;
                uint3 _10622 = uint3(int3(_10376 + float3(0.0, 1.0, 1.0)));
                uint _10635 = (((_10622.x * 1597334677u) ^ (_10622.y * 3812015801u)) ^ (_10622.z * 2798796415u)) * 1597334677u;
                uint3 _10650 = uint3(int3(_10376 + float3(1.0)));
                uint _10663 = (((_10650.x * 1597334677u) ^ (_10650.y * 3812015801u)) ^ (_10650.z * 2798796415u)) * 1597334677u;
                float3 _9999 = float3(_9971 * 9.0, (_9960 * 7.0) + 3.0);
                float3 _10689 = floor(_9999);
                float3 _10692 = _9999 - _10689;
                float3 _10700 = (_10692 * _10692) * (float3(3.0) - (_10692 * 2.0));
                uint3 _10767 = uint3(int3(_10689));
                uint _10780 = (((_10767.x * 1597334677u) ^ (_10767.y * 3812015801u)) ^ (_10767.z * 2798796415u)) * 1597334677u;
                uint3 _10795 = uint3(int3(_10689 + float3(1.0, 0.0, 0.0)));
                uint _10808 = (((_10795.x * 1597334677u) ^ (_10795.y * 3812015801u)) ^ (_10795.z * 2798796415u)) * 1597334677u;
                float _10709 = _10700.x;
                uint3 _10823 = uint3(int3(_10689 + float3(0.0, 1.0, 0.0)));
                uint _10836 = (((_10823.x * 1597334677u) ^ (_10823.y * 3812015801u)) ^ (_10823.z * 2798796415u)) * 1597334677u;
                uint3 _10851 = uint3(int3(_10689 + float3(1.0, 1.0, 0.0)));
                uint _10864 = (((_10851.x * 1597334677u) ^ (_10851.y * 3812015801u)) ^ (_10851.z * 2798796415u)) * 1597334677u;
                float _10725 = _10700.y;
                uint3 _10879 = uint3(int3(_10689 + float3(0.0, 0.0, 1.0)));
                uint _10892 = (((_10879.x * 1597334677u) ^ (_10879.y * 3812015801u)) ^ (_10879.z * 2798796415u)) * 1597334677u;
                uint3 _10907 = uint3(int3(_10689 + float3(1.0, 0.0, 1.0)));
                uint _10920 = (((_10907.x * 1597334677u) ^ (_10907.y * 3812015801u)) ^ (_10907.z * 2798796415u)) * 1597334677u;
                uint3 _10935 = uint3(int3(_10689 + float3(0.0, 1.0, 1.0)));
                uint _10948 = (((_10935.x * 1597334677u) ^ (_10935.y * 3812015801u)) ^ (_10935.z * 2798796415u)) * 1597334677u;
                uint3 _10963 = uint3(int3(_10689 + float3(1.0)));
                uint _10976 = (((_10963.x * 1597334677u) ^ (_10963.y * 3812015801u)) ^ (_10963.z * 2798796415u)) * 1597334677u;
                float _10003 = 1.10000002384185791015625 * ((mix(mix(mix(float((_10154 ^ (_10154 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10182 ^ (_10182 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10083), mix(float((_10210 ^ (_10210 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10238 ^ (_10238 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10083), _10099), mix(mix(float((_10266 ^ (_10266 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10294 ^ (_10294 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10083), mix(float((_10322 ^ (_10322 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10350 ^ (_10350 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10083), _10099), _10074.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_10467 ^ (_10467 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10495 ^ (_10495 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10396), mix(float((_10523 ^ (_10523 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10551 ^ (_10551 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10396), _10412), mix(mix(float((_10579 ^ (_10579 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10607 ^ (_10607 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10396), mix(float((_10635 ^ (_10635 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10663 ^ (_10663 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10396), _10412), _10387.z) * 0.3499999940395355224609375));
                float3 _10026 = mix((_2642._m4.xyz * (0.449999988079071044921875 + _10003)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_10780 ^ (_10780 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10808 ^ (_10808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10709), mix(float((_10836 ^ (_10836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10864 ^ (_10864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10709), _10725), mix(mix(float((_10892 ^ (_10892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10920 ^ (_10920 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10709), mix(float((_10948 ^ (_10948 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_10976 ^ (_10976 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _10709), _10725), _10700.z))), (_2642._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_9960 - (_2642._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _11006 = _9396 / float2(fast::max(_9398, 9.9999997473787516355514526367188e-05));
                float3 _11014 = float3(_11006 * 6.0, (_9398 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _11075 = floor(_11014);
                float3 _11078 = _11014 - _11075;
                float3 _11086 = (_11078 * _11078) * (float3(3.0) - (_11078 * 2.0));
                uint3 _11153 = uint3(int3(_11075));
                uint _11166 = (((_11153.x * 1597334677u) ^ (_11153.y * 3812015801u)) ^ (_11153.z * 2798796415u)) * 1597334677u;
                uint3 _11181 = uint3(int3(_11075 + float3(1.0, 0.0, 0.0)));
                uint _11194 = (((_11181.x * 1597334677u) ^ (_11181.y * 3812015801u)) ^ (_11181.z * 2798796415u)) * 1597334677u;
                float _11095 = _11086.x;
                uint3 _11209 = uint3(int3(_11075 + float3(0.0, 1.0, 0.0)));
                uint _11222 = (((_11209.x * 1597334677u) ^ (_11209.y * 3812015801u)) ^ (_11209.z * 2798796415u)) * 1597334677u;
                uint3 _11237 = uint3(int3(_11075 + float3(1.0, 1.0, 0.0)));
                uint _11250 = (((_11237.x * 1597334677u) ^ (_11237.y * 3812015801u)) ^ (_11237.z * 2798796415u)) * 1597334677u;
                float _11111 = _11086.y;
                uint3 _11265 = uint3(int3(_11075 + float3(0.0, 0.0, 1.0)));
                uint _11278 = (((_11265.x * 1597334677u) ^ (_11265.y * 3812015801u)) ^ (_11265.z * 2798796415u)) * 1597334677u;
                uint3 _11293 = uint3(int3(_11075 + float3(1.0, 0.0, 1.0)));
                uint _11306 = (((_11293.x * 1597334677u) ^ (_11293.y * 3812015801u)) ^ (_11293.z * 2798796415u)) * 1597334677u;
                uint3 _11321 = uint3(int3(_11075 + float3(0.0, 1.0, 1.0)));
                uint _11334 = (((_11321.x * 1597334677u) ^ (_11321.y * 3812015801u)) ^ (_11321.z * 2798796415u)) * 1597334677u;
                uint3 _11349 = uint3(int3(_11075 + float3(1.0)));
                uint _11362 = (((_11349.x * 1597334677u) ^ (_11349.y * 3812015801u)) ^ (_11349.z * 2798796415u)) * 1597334677u;
                float3 _11023 = float3(_11006 * 15.0, (_9398 * 5.0) + 9.30000019073486328125);
                float3 _11388 = floor(_11023);
                float3 _11391 = _11023 - _11388;
                float3 _11399 = (_11391 * _11391) * (float3(3.0) - (_11391 * 2.0));
                uint3 _11466 = uint3(int3(_11388));
                uint _11479 = (((_11466.x * 1597334677u) ^ (_11466.y * 3812015801u)) ^ (_11466.z * 2798796415u)) * 1597334677u;
                uint3 _11494 = uint3(int3(_11388 + float3(1.0, 0.0, 0.0)));
                uint _11507 = (((_11494.x * 1597334677u) ^ (_11494.y * 3812015801u)) ^ (_11494.z * 2798796415u)) * 1597334677u;
                float _11408 = _11399.x;
                uint3 _11522 = uint3(int3(_11388 + float3(0.0, 1.0, 0.0)));
                uint _11535 = (((_11522.x * 1597334677u) ^ (_11522.y * 3812015801u)) ^ (_11522.z * 2798796415u)) * 1597334677u;
                uint3 _11550 = uint3(int3(_11388 + float3(1.0, 1.0, 0.0)));
                uint _11563 = (((_11550.x * 1597334677u) ^ (_11550.y * 3812015801u)) ^ (_11550.z * 2798796415u)) * 1597334677u;
                float _11424 = _11399.y;
                uint3 _11578 = uint3(int3(_11388 + float3(0.0, 0.0, 1.0)));
                uint _11591 = (((_11578.x * 1597334677u) ^ (_11578.y * 3812015801u)) ^ (_11578.z * 2798796415u)) * 1597334677u;
                uint3 _11606 = uint3(int3(_11388 + float3(1.0, 0.0, 1.0)));
                uint _11619 = (((_11606.x * 1597334677u) ^ (_11606.y * 3812015801u)) ^ (_11606.z * 2798796415u)) * 1597334677u;
                uint3 _11634 = uint3(int3(_11388 + float3(0.0, 1.0, 1.0)));
                uint _11647 = (((_11634.x * 1597334677u) ^ (_11634.y * 3812015801u)) ^ (_11634.z * 2798796415u)) * 1597334677u;
                uint3 _11662 = uint3(int3(_11388 + float3(1.0)));
                uint _11675 = (((_11662.x * 1597334677u) ^ (_11662.y * 3812015801u)) ^ (_11662.z * 2798796415u)) * 1597334677u;
                float _11040 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_11479 ^ (_11479 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11507 ^ (_11507 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11408), mix(float((_11535 ^ (_11535 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11563 ^ (_11563 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11408), _11424), mix(mix(float((_11591 ^ (_11591 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11619 ^ (_11619 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11408), mix(float((_11647 ^ (_11647 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11675 ^ (_11675 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11408), _11424), _11399.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _9398);
                float _11049 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_11166 ^ (_11166 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11194 ^ (_11194 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11095), mix(float((_11222 ^ (_11222 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11250 ^ (_11250 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11095), _11111), mix(mix(float((_11278 ^ (_11278 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11306 ^ (_11306 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11095), mix(float((_11334 ^ (_11334 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11362 ^ (_11362 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11095), _11111), _11086.z)) - 1.0), 24.0) + _11040) * smoothstep(_2642._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _9398);
                _21812 = _9548;
                _21810 = 1.0 - _9548;
                _21806 = mix(mix(float3(0.0040000001899898052215576171875), _10026 * (1.0 - ((_2642._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _9960))), float3(smoothstep(_2642._m5.w - 0.02500000037252902984619140625, _2642._m5.w + 0.02500000037252902984619140625, _9960))), mix(_2642._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _9398))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_11049 * _2642._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _2642._m6.x)), float3(_9548));
            }
            else
            {
                float2 _11705 = _9396 / float2(fast::max(_9398, 9.9999997473787516355514526367188e-05));
                float3 _11713 = float3(_11705 * 6.0, (_9398 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _11774 = floor(_11713);
                float3 _11777 = _11713 - _11774;
                float3 _11785 = (_11777 * _11777) * (float3(3.0) - (_11777 * 2.0));
                uint3 _11852 = uint3(int3(_11774));
                uint _11865 = (((_11852.x * 1597334677u) ^ (_11852.y * 3812015801u)) ^ (_11852.z * 2798796415u)) * 1597334677u;
                uint3 _11880 = uint3(int3(_11774 + float3(1.0, 0.0, 0.0)));
                uint _11893 = (((_11880.x * 1597334677u) ^ (_11880.y * 3812015801u)) ^ (_11880.z * 2798796415u)) * 1597334677u;
                float _11794 = _11785.x;
                uint3 _11908 = uint3(int3(_11774 + float3(0.0, 1.0, 0.0)));
                uint _11921 = (((_11908.x * 1597334677u) ^ (_11908.y * 3812015801u)) ^ (_11908.z * 2798796415u)) * 1597334677u;
                uint3 _11936 = uint3(int3(_11774 + float3(1.0, 1.0, 0.0)));
                uint _11949 = (((_11936.x * 1597334677u) ^ (_11936.y * 3812015801u)) ^ (_11936.z * 2798796415u)) * 1597334677u;
                float _11810 = _11785.y;
                uint3 _11964 = uint3(int3(_11774 + float3(0.0, 0.0, 1.0)));
                uint _11977 = (((_11964.x * 1597334677u) ^ (_11964.y * 3812015801u)) ^ (_11964.z * 2798796415u)) * 1597334677u;
                uint3 _11992 = uint3(int3(_11774 + float3(1.0, 0.0, 1.0)));
                uint _12005 = (((_11992.x * 1597334677u) ^ (_11992.y * 3812015801u)) ^ (_11992.z * 2798796415u)) * 1597334677u;
                uint3 _12020 = uint3(int3(_11774 + float3(0.0, 1.0, 1.0)));
                uint _12033 = (((_12020.x * 1597334677u) ^ (_12020.y * 3812015801u)) ^ (_12020.z * 2798796415u)) * 1597334677u;
                uint3 _12048 = uint3(int3(_11774 + float3(1.0)));
                uint _12061 = (((_12048.x * 1597334677u) ^ (_12048.y * 3812015801u)) ^ (_12048.z * 2798796415u)) * 1597334677u;
                float3 _11722 = float3(_11705 * 15.0, (_9398 * 5.0) + 9.30000019073486328125);
                float3 _12087 = floor(_11722);
                float3 _12090 = _11722 - _12087;
                float3 _12098 = (_12090 * _12090) * (float3(3.0) - (_12090 * 2.0));
                uint3 _12165 = uint3(int3(_12087));
                uint _12178 = (((_12165.x * 1597334677u) ^ (_12165.y * 3812015801u)) ^ (_12165.z * 2798796415u)) * 1597334677u;
                uint3 _12193 = uint3(int3(_12087 + float3(1.0, 0.0, 0.0)));
                uint _12206 = (((_12193.x * 1597334677u) ^ (_12193.y * 3812015801u)) ^ (_12193.z * 2798796415u)) * 1597334677u;
                float _12107 = _12098.x;
                uint3 _12221 = uint3(int3(_12087 + float3(0.0, 1.0, 0.0)));
                uint _12234 = (((_12221.x * 1597334677u) ^ (_12221.y * 3812015801u)) ^ (_12221.z * 2798796415u)) * 1597334677u;
                uint3 _12249 = uint3(int3(_12087 + float3(1.0, 1.0, 0.0)));
                uint _12262 = (((_12249.x * 1597334677u) ^ (_12249.y * 3812015801u)) ^ (_12249.z * 2798796415u)) * 1597334677u;
                float _12123 = _12098.y;
                uint3 _12277 = uint3(int3(_12087 + float3(0.0, 0.0, 1.0)));
                uint _12290 = (((_12277.x * 1597334677u) ^ (_12277.y * 3812015801u)) ^ (_12277.z * 2798796415u)) * 1597334677u;
                uint3 _12305 = uint3(int3(_12087 + float3(1.0, 0.0, 1.0)));
                uint _12318 = (((_12305.x * 1597334677u) ^ (_12305.y * 3812015801u)) ^ (_12305.z * 2798796415u)) * 1597334677u;
                uint3 _12333 = uint3(int3(_12087 + float3(0.0, 1.0, 1.0)));
                uint _12346 = (((_12333.x * 1597334677u) ^ (_12333.y * 3812015801u)) ^ (_12333.z * 2798796415u)) * 1597334677u;
                uint3 _12361 = uint3(int3(_12087 + float3(1.0)));
                uint _12374 = (((_12361.x * 1597334677u) ^ (_12361.y * 3812015801u)) ^ (_12361.z * 2798796415u)) * 1597334677u;
                float _11739 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_12178 ^ (_12178 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12206 ^ (_12206 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12107), mix(float((_12234 ^ (_12234 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12262 ^ (_12262 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12107), _12123), mix(mix(float((_12290 ^ (_12290 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12318 ^ (_12318 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12107), mix(float((_12346 ^ (_12346 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12374 ^ (_12374 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12107), _12123), _12098.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _9398);
                float _11748 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_11865 ^ (_11865 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11893 ^ (_11893 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11794), mix(float((_11921 ^ (_11921 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11949 ^ (_11949 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11794), _11810), mix(mix(float((_11977 ^ (_11977 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12005 ^ (_12005 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11794), mix(float((_12033 ^ (_12033 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12061 ^ (_12061 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11794), _11810), _11785.z)) - 1.0), 24.0) + _11739) * smoothstep(_2642._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _9398);
                _21812 = 1.0;
                _21810 = 0.0;
                _21806 = mix(_2642._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _9398))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_11748 * _2642._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_2642._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_2642._m4.w, _2642._m4.w + 0.070000000298023223876953125, _9398))));
            }
            float _9608 = _9396.y;
            float _9623 = _9404 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_9396.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _9608)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_9608))));
            float _9625 = mix(1.0, _9623, 0.60000002384185791015625);
            float _9628 = dot(_5256, _5238);
            float3 _9662 = mix(_5256, _21801, float3(_21810));
            float3 _9666 = reflect(-_5245, _5256);
            bool _12391 = _325._m29.x > 0.5;
            float3 _21830;
            float3 _21837;
            if (_12391)
            {
                float _12458 = _9662.x;
                float _12463 = _9662.z;
                float _12465 = (_325._m29.z * _12458) - (_325._m29.w * _12463);
                float _12467 = _9662.y;
                float _12478 = (_325._m29.w * _12458) + (_325._m29.z * _12463);
                float _12496 = 1.09254801273345947265625 * _12465;
                spvUnsafeArray<float, 9> _19544 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12467, 0.48860299587249755859375 * _12478, 0.48860299587249755859375 * _12465, _12496 * _12467, (1.09254801273345947265625 * _12467) * _12478, 0.3153919875621795654296875 * (((3.0 * _12478) * _12478) - 1.0), _12496 * _12478, 0.546274006366729736328125 * ((_12465 * _12465) - (_12467 * _12467)) });
                spvUnsafeArray<float, 9> _12410 = _19544;
                float3 _21815;
                _21815 = float3(0.0);
                for (int _21814 = 0; _21814 < 9; )
                {
                    _21815 += (_1360.read(uint2((int2(496, 256) + int2(_21814, 0))), 0).xyz * _12410[_21814]);
                    _21814++;
                    continue;
                }
                float _12591 = _9666.x;
                float _12596 = _9666.z;
                float2 _12628 = float2((precise::atan2((_325._m29.z * _12591) - (_325._m29.w * _12596), -((_325._m29.w * _12591) + (_325._m29.z * _12596))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_9666.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _12649 = (_12628 * float2(512.0, 256.0)) - float2(0.5);
                float2 _12651 = floor(_12649);
                float2 _12654 = _12649 - _12651;
                int _12657 = int(_12651.x);
                int _12660 = int(_12651.y);
                int _21816;
                if (_12657 < 0)
                {
                    _21816 = _12657 + 512;
                }
                else
                {
                    _21816 = _12657;
                }
                int _21817;
                if (_21816 >= 512)
                {
                    _21817 = _21816 - 512;
                }
                else
                {
                    _21817 = _21816;
                }
                int _12680 = _21817 + 1;
                int _22600 = (_12680 == 512) ? 0 : _12680;
                int _12695 = min((_12660 + 1), 255);
                int _12697 = max(_12660, 0);
                float3 _12750 = float3(_12654.x);
                float2 _12782 = (_12628 * float2(256.0, 128.0)) - float2(0.5);
                float2 _12784 = floor(_12782);
                float2 _12787 = _12782 - _12784;
                int _12790 = int(_12784.x);
                int _12793 = int(_12784.y);
                int _21823;
                if (_12790 < 0)
                {
                    _21823 = _12790 + 256;
                }
                else
                {
                    _21823 = _12790;
                }
                int _21824;
                if (_21823 >= 256)
                {
                    _21824 = _21823 - 256;
                }
                else
                {
                    _21824 = _21823;
                }
                int _12813 = _21824 + 1;
                int _22601 = (_12813 == 256) ? 0 : _12813;
                int _12828 = min((_12793 + 1), 127);
                int _12830 = max(_12793, 0);
                float3 _12883 = float3(_12787.x);
                _21837 = mix(mix(mix(_1360.read(uint2(int2(_21817, _12697)), 0).xyz, _1360.read(uint2(int2(_22600, _12697)), 0).xyz, _12750), mix(_1360.read(uint2(int2(_21817, _12695)), 0).xyz, _1360.read(uint2(int2(_22600, _12695)), 0).xyz, _12750), float3(_12654.y)), mix(mix(_1360.read(uint2((int2(0, 256) + int2(_21824, _12830))), 0).xyz, _1360.read(uint2((int2(0, 256) + int2(_22601, _12830))), 0).xyz, _12883), mix(_1360.read(uint2((int2(0, 256) + int2(_21824, _12828))), 0).xyz, _1360.read(uint2((int2(0, 256) + int2(_22601, _12828))), 0).xyz, _12883), float3(_12787.y)), float3(0.3499999940395355224609375)) * _325._m29.y;
                _21830 = fast::max(_21815, float3(0.0)) * _325._m29.y;
            }
            else
            {
                float3 _12911 = mix(_325._m9.xyz, _325._m8.xyz, float3((_9662.y * 0.5) + 0.5)) * _325._m8.w;
                _21837 = mix(mix(_325._m9.xyz, _325._m8.xyz, float3((_9666.y * 0.5) + 0.5)) * _325._m8.w, _12911, float3(0.070000000298023223876953125));
                _21830 = _12911;
            }
            float3 _9678 = (((float3((fast::max((dot(_21801, _5238) * 0.64999997615814208984375) + (_9628 * 0.3499999940395355224609375), 0.0) * _21810) + (fast::max((_9628 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _21812)) * _5287) * _21288) * _9625) + ((_21830 * _21302) * _9623);
            float _9682 = fast::max(dot(_5256, _5245), 9.9999997473787516355514526367188e-05);
            float _9688 = fast::clamp(_9628, 0.0, 1.0);
            float _9701 = fast::clamp(dot(_5256, _5250), 0.0, 1.0);
            float _12954 = ((_9701 * _9701) * (-0.999975979328155517578125)) + 1.0;
            float _12978 = sqrt(((_9682 * _9682) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _9719 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5245, _5250), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _12954) * _12954) * fast::max((_9688 * _12978) + (_9682 * sqrt(((_9688 * _9688) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _9688) * _5287) * _21288) * _9625;
            float3 _21849;
            float3 _21863;
            if (_325._m13.w > 0.5)
            {
                float2 _13023 = fast::clamp(floor(gl_FragCoord.xy * _325._m12.xy), float2(0.0), _325._m13.xy - float2(1.0));
                uint _13051 = uint((((fast::clamp(floor((log2(fast::max(dot(_325._m11.xyz, in.m_2406) + _325._m11.w, 9.9999999747524270787835121154785e-07)) * _325._m12.z) + _325._m12.w), 0.0, _325._m13.z - 1.0) * _325._m13.y) + _13023.y) * _325._m13.x) + _13023.x);
                uint _13053 = _13051 >> uint(2);
                uint _13055 = _13051 & 3u;
                uint _13059 = _2536._m0[_13053][_13055] & 65535u;
                uint _13061 = _2536._m0[_13053][_13055] >> uint(16);
                float3 _21850;
                float3 _21864;
                _21864 = _9678;
                _21850 = _9719;
                for (uint _21846 = _13059; _21846 < (_13059 + _13061); )
                {
                    uint _13067 = _21846 / 3u;
                    uint _13080 = (_2557._m0[_13067 >> uint(2)][_13067 & 3u] >> ((_21846 - (_13067 * 3u)) * 10u)) & 1023u;
                    float3 _13097 = _2399._m0[_13080].xyz - in.m_2406;
                    float _13100 = dot(_13097, _13097);
                    float _13104 = _13100 * _2399._m0[_13080].w;
                    float _13109 = fast::clamp(1.0 - (_13104 * _13104), 0.0, 1.0);
                    float3 _13114 = _13097 * rsqrt(fast::max(_13100, 9.9999999392252902907785028219223e-09));
                    float _13132 = fast::clamp((dot(-_13114, _2441._m0[_13080].xyz) * _2433._m0[_13080].w) + _2441._m0[_13080].w, 0.0, 1.0);
                    float3 _9745 = (_2433._m0[_13080].xyz * ((((_13109 * _13109) * _13132) * _13132) / fast::max(_13100, 9.9999997473787516355514526367188e-05))) * _9625;
                    float _9749 = dot(_5256, _13114);
                    float3 _9780 = fast::normalize(_13114 + _5245);
                    float _9782 = fast::clamp(_9749, 0.0, 1.0);
                    float _9795 = fast::clamp(dot(_5256, _9780), 0.0, 1.0);
                    float _13171 = ((_9795 * _9795) * (-0.999975979328155517578125)) + 1.0;
                    _21864 += (float3((fast::max((dot(_21801, _13114) * 0.64999997615814208984375) + (_9749 * 0.3499999940395355224609375), 0.0) * _21810) + (fast::max((_9749 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _21812)) * _9745);
                    _21850 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5245, _9780), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _13171) * _13171) * fast::max((_9782 * _12978) + (_9682 * sqrt(((_9782 * _9782) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _9782) * _9745);
                    _21846++;
                    continue;
                }
                _21863 = _21864;
                _21849 = _21850;
            }
            else
            {
                _21863 = _9678;
                _21849 = _9719;
            }
            float2 _21847;
            if (_12391)
            {
                _21847 = _1466.sample(_1468, (((float2(_9682, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _21847 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _9682)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _9827 = (float3(0.02500000037252902984619140625) * _21847.x) + float3(_21847.y);
            float3 _9835 = _21849 + ((_9827 * _21837) * mix(1.0, _9623, 0.699999988079071044921875));
            _22047 = _9835;
            _21905 = (((_21806 * _21231) * _21863) * (float3(1.0) - _9827)) + _9835;
        }
        else
        {
            float3 _21305;
            do
            {
                if ((_2642._m3.x <= 0.0) || (_2642._m3.y <= 0.0))
                {
                    _21305 = _21249;
                    break;
                }
                float3 _13781 = dfdx(in.m_1817);
                float3 _13783 = dfdy(in.m_1817);
                float _13790 = fast::max(length(_13781), length(_13783)) * _2642._m3.y;
                float _13793 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _13790);
                if (_13793 <= 0.0)
                {
                    _21305 = _21249;
                    break;
                }
                float3 _13801 = in.m_1817 * _2642._m3.y;
                float3 _13912 = floor(_13801);
                float3 _13915 = _13801 - _13912;
                float3 _13923 = (_13915 * _13915) * (float3(3.0) - (_13915 * 2.0));
                uint3 _14122 = uint3(int3(_13912));
                uint _14135 = (((_14122.x * 1597334677u) ^ (_14122.y * 3812015801u)) ^ (_14122.z * 2798796415u)) * 1597334677u;
                float _14142 = float((_14135 ^ (_14135 >> uint(16))) & 65535u);
                float _14143 = _14142 * 1.525902189314365386962890625e-05;
                uint3 _14150 = uint3(int3(_13912 + float3(1.0, 0.0, 0.0)));
                uint _14163 = (((_14150.x * 1597334677u) ^ (_14150.y * 3812015801u)) ^ (_14150.z * 2798796415u)) * 1597334677u;
                float _14171 = float((_14163 ^ (_14163 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14178 = uint3(int3(_13912 + float3(0.0, 1.0, 0.0)));
                uint _14191 = (((_14178.x * 1597334677u) ^ (_14178.y * 3812015801u)) ^ (_14178.z * 2798796415u)) * 1597334677u;
                float _14199 = float((_14191 ^ (_14191 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14206 = uint3(int3(_13912 + float3(1.0, 1.0, 0.0)));
                uint _14219 = (((_14206.x * 1597334677u) ^ (_14206.y * 3812015801u)) ^ (_14206.z * 2798796415u)) * 1597334677u;
                float _14227 = float((_14219 ^ (_14219 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14234 = uint3(int3(_13912 + float3(0.0, 0.0, 1.0)));
                uint _14247 = (((_14234.x * 1597334677u) ^ (_14234.y * 3812015801u)) ^ (_14234.z * 2798796415u)) * 1597334677u;
                float _14255 = float((_14247 ^ (_14247 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14262 = uint3(int3(_13912 + float3(1.0, 0.0, 1.0)));
                uint _14275 = (((_14262.x * 1597334677u) ^ (_14262.y * 3812015801u)) ^ (_14262.z * 2798796415u)) * 1597334677u;
                float _14283 = float((_14275 ^ (_14275 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14290 = uint3(int3(_13912 + float3(0.0, 1.0, 1.0)));
                uint _14303 = (((_14290.x * 1597334677u) ^ (_14290.y * 3812015801u)) ^ (_14290.z * 2798796415u)) * 1597334677u;
                float _14311 = float((_14303 ^ (_14303 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14318 = uint3(int3(_13912 + float3(1.0)));
                uint _14331 = (((_14318.x * 1597334677u) ^ (_14318.y * 3812015801u)) ^ (_14318.z * 2798796415u)) * 1597334677u;
                float _13955 = _14171 - _14143;
                float _13958 = _14199 - _14143;
                float _13961 = _14255 - _14143;
                float _13964 = _14143 - _14171;
                float _13968 = (_13964 - _14199) + _14227;
                float _13975 = ((_14143 - _14199) - _14255) + _14311;
                float _13982 = (_13964 - _14255) + _14283;
                float _13998 = (((((((_14142 * (-1.525902189314365386962890625e-05)) + _14171) + _14199) - _14227) + _14255) - _14283) - _14311) + (float((_14331 ^ (_14331 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _14002 = _13923.x;
                float _14007 = _13923.y;
                float _14012 = _13923.z;
                float _14018 = _13968 * _14002;
                float _14026 = _13975 * _14007;
                float _14034 = _13982 * _14012;
                float _14045 = (_13998 * _14002) * _14007;
                float _14049 = ((((((_14143 + (_13955 * _14002)) + (_13958 * _14007)) + (_13961 * _14012)) + (_14018 * _14007)) + (_14026 * _14012)) + (_14034 * _14002)) + (_14045 * _14012);
                float _13806 = 1.0 - _14049;
                float3 _13818 = (_13801 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _14372 = floor(_13818);
                float3 _14375 = _13818 - _14372;
                float3 _14383 = (_14375 * _14375) * (float3(3.0) - (_14375 * 2.0));
                uint3 _14582 = uint3(int3(_14372));
                uint _14595 = (((_14582.x * 1597334677u) ^ (_14582.y * 3812015801u)) ^ (_14582.z * 2798796415u)) * 1597334677u;
                float _14602 = float((_14595 ^ (_14595 >> uint(16))) & 65535u);
                float _14603 = _14602 * 1.525902189314365386962890625e-05;
                uint3 _14610 = uint3(int3(_14372 + float3(1.0, 0.0, 0.0)));
                uint _14623 = (((_14610.x * 1597334677u) ^ (_14610.y * 3812015801u)) ^ (_14610.z * 2798796415u)) * 1597334677u;
                float _14631 = float((_14623 ^ (_14623 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14638 = uint3(int3(_14372 + float3(0.0, 1.0, 0.0)));
                uint _14651 = (((_14638.x * 1597334677u) ^ (_14638.y * 3812015801u)) ^ (_14638.z * 2798796415u)) * 1597334677u;
                float _14659 = float((_14651 ^ (_14651 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14666 = uint3(int3(_14372 + float3(1.0, 1.0, 0.0)));
                uint _14679 = (((_14666.x * 1597334677u) ^ (_14666.y * 3812015801u)) ^ (_14666.z * 2798796415u)) * 1597334677u;
                float _14687 = float((_14679 ^ (_14679 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14694 = uint3(int3(_14372 + float3(0.0, 0.0, 1.0)));
                uint _14707 = (((_14694.x * 1597334677u) ^ (_14694.y * 3812015801u)) ^ (_14694.z * 2798796415u)) * 1597334677u;
                float _14715 = float((_14707 ^ (_14707 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14722 = uint3(int3(_14372 + float3(1.0, 0.0, 1.0)));
                uint _14735 = (((_14722.x * 1597334677u) ^ (_14722.y * 3812015801u)) ^ (_14722.z * 2798796415u)) * 1597334677u;
                float _14743 = float((_14735 ^ (_14735 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14750 = uint3(int3(_14372 + float3(0.0, 1.0, 1.0)));
                uint _14763 = (((_14750.x * 1597334677u) ^ (_14750.y * 3812015801u)) ^ (_14750.z * 2798796415u)) * 1597334677u;
                float _14771 = float((_14763 ^ (_14763 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _14778 = uint3(int3(_14372 + float3(1.0)));
                uint _14791 = (((_14778.x * 1597334677u) ^ (_14778.y * 3812015801u)) ^ (_14778.z * 2798796415u)) * 1597334677u;
                float _14424 = _14603 - _14631;
                float _14428 = (_14424 - _14659) + _14687;
                float _14435 = ((_14603 - _14659) - _14715) + _14771;
                float _14442 = (_14424 - _14715) + _14743;
                float _14458 = (((((((_14602 * (-1.525902189314365386962890625e-05)) + _14631) + _14659) - _14687) + _14715) - _14743) - _14771) + (float((_14791 ^ (_14791 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _14462 = _14383.x;
                float _14467 = _14383.y;
                float _14472 = _14383.z;
                float3 _13835 = ((float4(_14049, ((_13915 * 6.0) * (float3(1.0) - _13915)) * float3(((_13955 + (_13968 * _14007)) + _14034) + ((_13998 * _14007) * _14012), ((_13958 + (_13975 * _14012)) + _14018) + ((_13998 * _14012) * _14002), ((_13961 + (_13982 * _14002)) + _14026) + _14045)).yzw * (((4.0 * _13806) * _13806) * _13806)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_22579, ((_14375 * 6.0) * (float3(1.0) - _14375)) * float3((((_14631 - _14603) + (_14428 * _14467)) + (_14442 * _14472)) + ((_14458 * _14467) * _14472), (((_14659 - _14603) + (_14435 * _14472)) + (_14428 * _14462)) + ((_14458 * _14472) * _14462), (((_14715 - _14603) + (_14442 * _14462)) + (_14435 * _14467)) + ((_14458 * _14462) * _14467))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _13790 * 2.900000095367431640625)))) * ((0.25 * _2642._m3.x) * _13793);
                float3 _13843 = dfdx(in.m_2406);
                float3 _13845 = dfdy(in.m_2406);
                float3 _13848 = cross(_13845, _21249);
                float _13854 = dot(_13843, _13848);
                float _13856 = abs(_13854);
                if (_13856 < 9.9999996826552253889678874634872e-21)
                {
                    _21305 = _21249;
                    break;
                }
                _21305 = fast::normalize((_21249 * _13856) - (((_13848 * dot(_13835, _13781)) + (cross(_21249, _13843) * dot(_13835, _13783))) * sign(_13854)));
                break;
            } while(false);
            float _13379 = fast::max(dot(_21305, _5245), 9.9999997473787516355514526367188e-05);
            float3 _13387 = mix(float3(0.0280000008642673492431640625), _21231, float3(_21304));
            float3 _13393 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _2642._m0.w, float3(0.0), float3(1.0));
            bool _13396 = _2642._m0.w > 0.0;
            bool _13402;
            if (_13396)
            {
                _13402 = _2642._m1.x > 0.0;
            }
            else
            {
                _13402 = _13396;
            }
            bool _13409 = _13402 && (isunordered(_2642._m1.w, 0.5) || _2642._m1.w <= 0.5);
            float _21306;
            if (_13402)
            {
                _21306 = _2642._m1.y;
            }
            else
            {
                _21306 = 0.0;
            }
            bool _13419 = _21306 > 0.0;
            float _21307;
            if (_13409 || _13419)
            {
                _21307 = fast::clamp(length(fwidth(_5256)) / fast::max(length(fwidth(in.m_2406)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _21307 = 0.0;
            }
            float _13433 = fast::max(_21307, 2.0);
            spvUnsafeArray<float3, 2> _2896;
            spvUnsafeArray<float3, 2> _2903;
            spvUnsafeArray<float3, 2> _2909;
            spvUnsafeArray<float3, 2> _2916;
            if (_13409)
            {
                float3 _14812 = (_2642._m0.xyz * (_2642._m1.x * 0.5)) * _21307;
                for (int _21308 = 0; _21308 < 2; )
                {
                    float3 _14822 = _14812 * ((_21308 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _14825 = _14822 * 1.35562622547149658203125;
                    _2896[_21308] = cos(_14825);
                    _2903[_21308] = sin(_14825);
                    float3 _14835 = _14822 * 2.8569700717926025390625;
                    _2909[_21308] = cos(_14835);
                    _2916[_21308] = sin(_14835);
                    _21308++;
                    continue;
                }
            }
            float3 _21314;
            if (_13409)
            {
                _21314 = fast::normalize(mix(_21305, _5256, float3(_13393.x)));
            }
            else
            {
                _21314 = _21305;
            }
            float3 _21316;
            if (_13409)
            {
                _21316 = fast::normalize(mix(_21305, _5256, float3(_13393.y * 0.60000002384185791015625)));
            }
            else
            {
                _21316 = _21305;
            }
            float3 _21318;
            if (_13409)
            {
                _21318 = fast::normalize(mix(_21305, _5256, float3(_13393.z * 0.4000000059604644775390625)));
            }
            else
            {
                _21318 = _21305;
            }
            float _13486 = dot(_21316, _5238);
            float3 _13490 = float3(dot(_21314, _5238), _13486, dot(_21318, _5238));
            float3 _21321;
            if (_13409)
            {
                float3 _14857 = fast::clamp(_13490, float3(-1.0), float3(1.0));
                float3 _14864 = sqrt(fast::max(float3(1.0) - (_14857 * _14857), float3(0.0)));
                float3 _21320;
                _21320 = float3(0.0);
                for (int _21319 = 0; _21319 < 2; )
                {
                    _21320 += ((((fast::max(_14857, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_14857 * _2896[_21319]) - (_14864 * _2903[_21319]), float3(0.0)) + fast::max((_14857 * _2896[_21319]) + (_14864 * _2903[_21319]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_14857 * _2909[_21319]) - (_14864 * _2916[_21319]), float3(0.0)) + fast::max((_14857 * _2909[_21319]) + (_14864 * _2916[_21319]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_21319 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _21319++;
                    continue;
                }
                _21321 = mix(fast::max(_13490, float3(0.0)), _21320, _13393);
            }
            else
            {
                _21321 = float3(fast::max(_13486, 0.0));
            }
            float3 _13507 = (_21321 * _5287) * _21288;
            float3 _21328;
            do
            {
                float _14978 = fast::clamp(dot(_21305, _5238), 0.0, 1.0);
                if (_14978 <= 0.0)
                {
                    _21328 = float3(0.0);
                    break;
                }
                float _14986 = fast::clamp(dot(_21305, _5250), 0.0, 1.0);
                float _14997 = fast::clamp(_21303 * _2642._m2.x, 0.04500000178813934326171875, 1.0);
                float _15000 = _14997 * _14997;
                float _15060 = _15000 * _15000;
                float _15063 = _14986 * _14986;
                float _15067 = (_15063 * (_15060 - 1.0)) + 1.0;
                float _15085 = _13379 * _13379;
                float _15087 = 1.0 - _15060;
                float _15096 = _14978 * _14978;
                float _15008 = (_15060 / ((3.1415927410125732421875 * _15067) * _15067)) * (0.5 / fast::max((_14978 * sqrt((_15085 * _15087) + _15060)) + (_13379 * sqrt((_15096 * _15087) + _15060)), 9.9999997473787516355514526367188e-06));
                float _21327;
                if (_2642._m2.w > 0.5)
                {
                    float _15017 = fast::clamp(_21303 * _2642._m2.y, 0.04500000178813934326171875, 1.0);
                    float _15020 = _15017 * _15017;
                    float _15115 = _15020 * _15020;
                    float _15122 = (_15063 * (_15115 - 1.0)) + 1.0;
                    float _15142 = 1.0 - _15115;
                    _21327 = mix(_15008, (_15115 / ((3.1415927410125732421875 * _15122) * _15122)) * (0.5 / fast::max((_14978 * sqrt((_15085 * _15142) + _15115)) + (_13379 * sqrt((_15096 * _15142) + _15115)), 9.9999997473787516355514526367188e-06)), _2642._m2.z);
                }
                else
                {
                    _21327 = _15008;
                }
                _21328 = (_13387 + ((float3(1.0) - _13387) * powr(1.0 - fast::clamp(dot(_5245, _5250), 0.0, 1.0), 5.0))) * ((_21327 * 3.1415927410125732421875) * _14978);
                break;
            } while(false);
            float3 _13520 = (_21328 * _5287) * _21288;
            bool _13531;
            if (_13419)
            {
                _13531 = dot(_5256, _5238) < 0.3499999940395355224609375;
            }
            else
            {
                _13531 = _13419;
            }
            bool _13537;
            if (_13531)
            {
                _13537 = _325._m4.w > 0.0;
            }
            else
            {
                _13537 = _13531;
            }
            float3 _21478;
            if (_13537)
            {
                float3 _21388;
                if (_5261)
                {
                    float3 _21387;
                    do
                    {
                        int _15191 = int(_325._m21.x);
                        if ((_325._m5.w < 0.5) || (_15191 == 0))
                        {
                            float _15299 = (1200.0 / _13433) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _15306 = (-_15299) * _15299;
                            _21387 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15306 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15306 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15306 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15306 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15306 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15306 * 0.13495276868343353271484375));
                            break;
                        }
                        float _15210 = dot(_325._m20.xyz, in.m_2406) + _325._m20.w;
                        int _21333;
                        _21333 = 0;
                        for (;;)
                        {
                            bool _15216 = _21333 < (_15191 - 1);
                            bool _15224;
                            if (_15216)
                            {
                                _15224 = _15210 > _325._m16[_21333];
                            }
                            else
                            {
                                _15224 = _15216;
                            }
                            if (_15224)
                            {
                                _21333++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_15210 > _325._m16[_21333])
                        {
                            float _15344 = (1200.0 / _13433) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _15351 = (-_15344) * _15344;
                            _21387 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15351 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15351 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15351 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15351 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15351 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15351 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _15394;
                        float3 _15248 = in.m_2406 - (_5256 * fast::max(_325._m18[_21333] * 2.0, 0.0040000001899898052215576171875));
                        float _21346;
                        do
                        {
                            _15394 = _325._m14[_21333];
                            float4 _15400 = _15394 * float4(_15248 + (_5238 * 0.0199999995529651641845703125), 1.0);
                            float _15403 = _15400.x;
                            bool _15404 = _15403 < 0.0;
                            bool _15411;
                            if (!_15404)
                            {
                                _15411 = _15403 > 1.0;
                            }
                            else
                            {
                                _15411 = _15404;
                            }
                            bool _15418;
                            if (!_15411)
                            {
                                _15418 = _15400.y < 0.0;
                            }
                            else
                            {
                                _15418 = _15411;
                            }
                            bool _15425;
                            if (!_15418)
                            {
                                _15425 = _15400.y > 1.0;
                            }
                            else
                            {
                                _15425 = _15418;
                            }
                            if (_15425)
                            {
                                _21346 = 1.0;
                                break;
                            }
                            float2 _15438 = float2(float(_21333 & 1), float(_21333 >> 1)) * _325._m23.xy;
                            float _15445 = fast::min(_15400.z, 1.0) - _325._m19[_21333];
                            float2 _15464 = _325._m22.xy * 0.5;
                            float2 _15469 = _15438 + (_15400.xy * _325._m23.xy);
                            float4 _15482 = float4(_15438 + _15464, (_15438 + _325._m23.xy) - _15464);
                            float _21345;
                            do
                            {
                                int _15508 = int(_325._m22.z);
                                if (_15508 <= 0)
                                {
                                    _21345 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_15469, _15482.xy, _15482.zw), _15445).xy, _15445);
                                    break;
                                }
                                float2 _15531 = (_15469 / _325._m22.xy) + float2(0.5);
                                float2 _15532 = floor(_15531);
                                float2 _15537 = _15531 - _15532;
                                float2 _15540 = _15532 - float2(0.5);
                                bool _15544 = _15508 == 1;
                                spvUnsafeArray<float2, 3> _15492;
                                spvUnsafeArray<float2, 3> _15493;
                                if (_15544)
                                {
                                    float2 _15547 = _15537 * 2.0;
                                    _15492[0] = float2(3.0) - _15547;
                                    _15492[1] = float2(1.0) + _15547;
                                    _15493[0] = ((float2(2.0) - _15537) / _15492[0]) - float2(1.0);
                                    _15493[1] = (_15537 / _15492[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _15574 = _15537 * 3.0;
                                    _15492[0] = float2(4.0) - _15574;
                                    _15492[1] = float2(7.0);
                                    _15492[2] = float2(1.0) + _15574;
                                    _15493[0] = ((float2(3.0) - (_15537 * 2.0)) / _15492[0]) - float2(2.0);
                                    _15493[1] = (float2(3.0) + _15537) / _15492[1];
                                    _15493[2] = (_15537 / _15492[2]) + float2(2.0);
                                }
                                int _22603 = _15544 ? 2 : 3;
                                int _21335;
                                float _21338;
                                _21338 = 0.0;
                                _21335 = 0;
                                float _21344;
                                for (; _21335 < _22603; _21338 = _21344, _21335++)
                                {
                                    _21344 = _21338;
                                    for (int _21341 = 0; _21341 < _22603; )
                                    {
                                        _21344 += ((_15492[_21341].x * _15492[_21335].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_15540 + float2(_15493[_21341].x, _15493[_21335].y)), _15482.xy, _15482.zw), _15445).xy, _15445));
                                        _21341++;
                                        continue;
                                    }
                                }
                                _21345 = _21338 * (_15544 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _21346 = _21345;
                            break;
                        } while(false);
                        if (_21346 <= 0.0)
                        {
                            _21387 = float3(0.0);
                            break;
                        }
                        float3 _21348;
                        float3 _21349;
                        _21349 = float3(1.0);
                        _21348 = float3(0.0);
                        float3 _15282;
                        float3 _15712;
                        spvUnsafeArray<float2, 3> _15824;
                        spvUnsafeArray<float2, 3> _15825;
                        for (int _21347 = 0; _21347 < 4; _21349 = _15712, _21348 = _15282, _21347++)
                        {
                            float _15676 = (_2749[_21347] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _15683 = (-_15676) * _15676;
                            _15712 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_15683 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_15683 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_15683 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_15683 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_15683 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_15683 * 0.13495276868343353271484375));
                            float _21370;
                            do
                            {
                                float4 _15732 = _15394 * float4(_15248 + (_5238 * _2749[_21347]), 1.0);
                                float _15735 = _15732.x;
                                bool _15736 = _15735 < 0.0;
                                bool _15743;
                                if (!_15736)
                                {
                                    _15743 = _15735 > 1.0;
                                }
                                else
                                {
                                    _15743 = _15736;
                                }
                                bool _15750;
                                if (!_15743)
                                {
                                    _15750 = _15732.y < 0.0;
                                }
                                else
                                {
                                    _15750 = _15743;
                                }
                                bool _15757;
                                if (!_15750)
                                {
                                    _15757 = _15732.y > 1.0;
                                }
                                else
                                {
                                    _15757 = _15750;
                                }
                                if (_15757)
                                {
                                    _21370 = 1.0;
                                    break;
                                }
                                float2 _15770 = float2(float(_21333 & 1), float(_21333 >> 1)) * _325._m23.xy;
                                float _15777 = fast::min(_15732.z, 1.0) - _325._m19[_21333];
                                float2 _15796 = _325._m22.xy * 0.5;
                                float2 _15801 = _15770 + (_15732.xy * _325._m23.xy);
                                float4 _15814 = float4(_15770 + _15796, (_15770 + _325._m23.xy) - _15796);
                                float _21369;
                                do
                                {
                                    int _15840 = int(_325._m22.z);
                                    if (_15840 <= 0)
                                    {
                                        _21369 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_15801, _15814.xy, _15814.zw), _15777).xy, _15777);
                                        break;
                                    }
                                    float2 _15863 = (_15801 / _325._m22.xy) + float2(0.5);
                                    float2 _15864 = floor(_15863);
                                    float2 _15869 = _15863 - _15864;
                                    float2 _15872 = _15864 - float2(0.5);
                                    bool _15876 = _15840 == 1;
                                    if (_15876)
                                    {
                                        float2 _15879 = _15869 * 2.0;
                                        _15824[0] = float2(3.0) - _15879;
                                        _15824[1] = float2(1.0) + _15879;
                                        _15825[0] = ((float2(2.0) - _15869) / _15824[0]) - float2(1.0);
                                        _15825[1] = (_15869 / _15824[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _15906 = _15869 * 3.0;
                                        _15824[0] = float2(4.0) - _15906;
                                        _15824[1] = float2(7.0);
                                        _15824[2] = float2(1.0) + _15906;
                                        _15825[0] = ((float2(3.0) - (_15869 * 2.0)) / _15824[0]) - float2(2.0);
                                        _15825[1] = (float2(3.0) + _15869) / _15824[1];
                                        _15825[2] = (_15869 / _15824[2]) + float2(2.0);
                                    }
                                    int _22605 = _15876 ? 2 : 3;
                                    int _21359;
                                    float _21362;
                                    _21362 = 0.0;
                                    _21359 = 0;
                                    float _21368;
                                    for (; _21359 < _22605; _21362 = _21368, _21359++)
                                    {
                                        _21368 = _21362;
                                        for (int _21365 = 0; _21365 < _22605; )
                                        {
                                            _21368 += ((_15824[_21365].x * _15824[_21359].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_15872 + float2(_15825[_21365].x, _15825[_21359].y)), _15814.xy, _15814.zw), _15777).xy, _15777));
                                            _21365++;
                                            continue;
                                        }
                                    }
                                    _21369 = _21362 * (_15876 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _21370 = _21369;
                                break;
                            } while(false);
                            _15282 = _21348 + ((_21349 - _15712) * _21370);
                        }
                        _21387 = _21348;
                        break;
                    } while(false);
                    _21388 = _21387;
                }
                else
                {
                    float _16008 = (1200.0 / _13433) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                    float _16015 = (-_16008) * _16008;
                    _21388 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16015 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16015 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16015 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16015 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16015 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16015 * 0.13495276868343353271484375));
                }
                _21478 = _13507 + ((_21388 * _5287) * ((fast::clamp(0.300000011920928955078125 - dot(_5256, _5238), 0.0, 1.0) * _21306) * 2.0));
            }
            else
            {
                _21478 = _13507;
            }
            float3 _21477;
            float3 _21489;
            if (_325._m13.w > 0.5)
            {
                float2 _16072 = fast::clamp(floor(gl_FragCoord.xy * _325._m12.xy), float2(0.0), _325._m13.xy - float2(1.0));
                uint _16100 = uint((((fast::clamp(floor((log2(fast::max(dot(_325._m11.xyz, in.m_2406) + _325._m11.w, 9.9999999747524270787835121154785e-07)) * _325._m12.z) + _325._m12.w), 0.0, _325._m13.z - 1.0) * _325._m13.y) + _16072.y) * _325._m13.x) + _16072.x);
                uint _16102 = _16100 >> uint(2);
                uint _16104 = _16100 & 3u;
                uint _16108 = _2536._m0[_16102][_16104] & 65535u;
                uint _16110 = _2536._m0[_16102][_16104] >> uint(16);
                float3 _21479;
                float3 _21514;
                _21514 = _13520;
                _21479 = _21478;
                float3 _13641;
                spvUnsafeArray<float2, 3> _16518;
                spvUnsafeArray<float2, 3> _16519;
                spvUnsafeArray<float2, 3> _16731;
                spvUnsafeArray<float2, 3> _16732;
                spvUnsafeArray<float2, 3> _17679;
                spvUnsafeArray<float2, 3> _17680;
                spvUnsafeArray<float2, 3> _17892;
                spvUnsafeArray<float2, 3> _17893;
                spvUnsafeArray<float2, 3> _18436;
                spvUnsafeArray<float2, 3> _18437;
                spvUnsafeArray<float2, 3> _18649;
                spvUnsafeArray<float2, 3> _18650;
                float3 _22419;
                for (uint _21414 = _16108; _21414 < (_16108 + _16110); _21514 = _13641, _21479 = _22419, _21414++)
                {
                    uint _16116 = _21414 / 3u;
                    uint _16129 = (_2557._m0[_16116 >> uint(2)][_16116 & 3u] >> ((_21414 - (_16116 * 3u)) * 10u)) & 1023u;
                    float3 _16146 = _2399._m0[_16129].xyz - in.m_2406;
                    float _16149 = dot(_16146, _16146);
                    float _16153 = _16149 * _2399._m0[_16129].w;
                    float _16158 = fast::clamp(1.0 - (_16153 * _16153), 0.0, 1.0);
                    float3 _16163 = _16146 * rsqrt(fast::max(_16149, 9.9999999392252902907785028219223e-09));
                    float _16181 = fast::clamp((dot(-_16163, _2441._m0[_16129].xyz) * _2433._m0[_16129].w) + _2441._m0[_16129].w, 0.0, 1.0);
                    float3 _16194 = _2433._m0[_16129].xyz * ((((_16158 * _16158) * _16181) * _16181) / fast::max(_16149, 9.9999997473787516355514526367188e-05));
                    float _21542;
                    if (_5261)
                    {
                        float _21541;
                        do
                        {
                            uint _16230 = uint(_325._m21.z);
                            if (_16129 < _16230)
                            {
                                float _16252 = _325._m26[_16129].z * fast::max((_325._m15[_16129] * float4(in.m_2406, 1.0)).w, 0.0);
                                float4 _16276 = _325._m15[_16129] * float4((in.m_2406 + (_5256 * (_16252 * _325._m25.x))) + (_16163 * (_16252 * _325._m25.y)), 1.0);
                                float _16278 = _16276.w;
                                if (_16278 <= 0.0)
                                {
                                    _21541 = 1.0;
                                    break;
                                }
                                float3 _16287 = _16276.xyz / float3(_16278);
                                float _16289 = _16287.x;
                                bool _16290 = _16289 < 0.0;
                                bool _16297;
                                if (!_16290)
                                {
                                    _16297 = _16289 > 1.0;
                                }
                                else
                                {
                                    _16297 = _16290;
                                }
                                bool _16304;
                                if (!_16297)
                                {
                                    _16304 = _16287.y < 0.0;
                                }
                                else
                                {
                                    _16304 = _16297;
                                }
                                bool _16311;
                                if (!_16304)
                                {
                                    _16311 = _16287.y > 1.0;
                                }
                                else
                                {
                                    _16311 = _16304;
                                }
                                bool _16318;
                                if (!_16311)
                                {
                                    _16318 = _16287.z > 1.0;
                                }
                                else
                                {
                                    _16318 = _16311;
                                }
                                if (_16318)
                                {
                                    _21541 = 1.0;
                                    break;
                                }
                                float _16324 = _16287.z;
                                float2 _16490 = _325._m22.xy * 0.5;
                                float2 _16495 = _325._m26[_16129].xy + (_16287.xy * _325._m23.zw);
                                float4 _16508 = float4(_325._m26[_16129].xy + _16490, (_325._m26[_16129].xy + _325._m23.zw) - _16490);
                                float _21540;
                                do
                                {
                                    int _16534 = int(_325._m22.z);
                                    if (_16534 <= 0)
                                    {
                                        float2 _16544 = fast::clamp(_16495, _16508.xy, _16508.zw);
                                        _21540 = spvDepthCast(_345).sample_compare(_345Smplr, float3(_16544, _16324).xy, _16324);
                                        break;
                                    }
                                    float2 _16557 = (_16495 / _325._m22.xy) + float2(0.5);
                                    float2 _16558 = floor(_16557);
                                    float2 _16563 = _16557 - _16558;
                                    float2 _16566 = _16558 - float2(0.5);
                                    bool _16570 = _16534 == 1;
                                    if (_16570)
                                    {
                                        float2 _16573 = _16563 * 2.0;
                                        _16518[0] = float2(3.0) - _16573;
                                        _16518[1] = float2(1.0) + _16573;
                                        _16519[0] = ((float2(2.0) - _16563) / _16518[0]) - float2(1.0);
                                        _16519[1] = (_16563 / _16518[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _16600 = _16563 * 3.0;
                                        _16518[0] = float2(4.0) - _16600;
                                        _16518[1] = float2(7.0);
                                        _16518[2] = float2(1.0) + _16600;
                                        _16519[0] = ((float2(3.0) - (_16563 * 2.0)) / _16518[0]) - float2(2.0);
                                        _16519[1] = (float2(3.0) + _16563) / _16518[1];
                                        _16519[2] = (_16563 / _16518[2]) + float2(2.0);
                                    }
                                    int _22607 = _16570 ? 2 : 3;
                                    int _21530;
                                    float _21533;
                                    _21533 = 0.0;
                                    _21530 = 0;
                                    float _21539;
                                    for (; _21530 < _22607; _21533 = _21539, _21530++)
                                    {
                                        _21539 = _21533;
                                        for (int _21536 = 0; _21536 < _22607; )
                                        {
                                            _21539 += ((_16518[_21536].x * _16518[_21530].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_16566 + float2(_16519[_21536].x, _16519[_21530].y)), _16508.xy, _16508.zw), _16324).xy, _16324));
                                            _21536++;
                                            continue;
                                        }
                                    }
                                    _21540 = _21533 * (_16570 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _21541 = _21540;
                                break;
                            }
                            uint _16334 = _16129 - _16230;
                            if (_16334 >= uint(_325._m21.w))
                            {
                                _21541 = 1.0;
                                break;
                            }
                            float _16355 = _325._m27[_16334].w * length(in.m_2406 - _325._m27[_16334].xyz);
                            float3 _16373 = ((in.m_2406 + (_5256 * (_16355 * _325._m25.x))) + (_16163 * (_16355 * _325._m25.y))) - _325._m27[_16334].xyz;
                            float3 _16375 = abs(_16373);
                            float _16377 = _16375.x;
                            float _16379 = _16375.y;
                            bool _16380 = _16377 >= _16379;
                            bool _16388;
                            if (_16380)
                            {
                                _16388 = _16377 >= _16375.z;
                            }
                            else
                            {
                                _16388 = _16380;
                            }
                            float _21515;
                            int _21517;
                            if (_16388)
                            {
                                _21517 = (_16373.x > 0.0) ? 0 : 1;
                                _21515 = _16377;
                            }
                            else
                            {
                                float _16400 = _16375.z;
                                bool _16401 = _16379 >= _16400;
                                int _21518;
                                if (_16401)
                                {
                                    _21518 = (_16373.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _21518 = (_16373.z > 0.0) ? 4 : 5;
                                }
                                _21517 = _21518;
                                _21515 = _16401 ? _16379 : _16400;
                            }
                            if (_21515 <= 0.0)
                            {
                                _21541 = 1.0;
                                break;
                            }
                            float2 _16438 = float2(dot(_16373, _1003[_21517]), dot(_16373, _1012[_21517])) / float2(_21515 * _325._m24.z);
                            float _16445 = _325._m28[_16334].z + (_325._m28[_16334].w / _21515);
                            if (_16445 > 1.0)
                            {
                                _21541 = 1.0;
                                break;
                            }
                            float2 _16463 = _325._m28[_16334].xy + (float2(float(spvSMod(_21517, 3)), float(_21517 / 3)) * _325._m24.xy);
                            float2 _16703 = _325._m22.xy * 0.5;
                            float2 _16708 = _16463 + (float2(0.5 + (0.5 * _16438.x), 0.5 - (0.5 * _16438.y)) * _325._m24.xy);
                            float4 _16721 = float4(_16463 + _16703, (_16463 + _325._m24.xy) - _16703);
                            float _21529;
                            do
                            {
                                int _16747 = int(_325._m22.z);
                                if (_16747 <= 0)
                                {
                                    _21529 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_16708, _16721.xy, _16721.zw), _16445).xy, _16445);
                                    break;
                                }
                                float2 _16770 = (_16708 / _325._m22.xy) + float2(0.5);
                                float2 _16771 = floor(_16770);
                                float2 _16776 = _16770 - _16771;
                                float2 _16779 = _16771 - float2(0.5);
                                bool _16783 = _16747 == 1;
                                if (_16783)
                                {
                                    float2 _16786 = _16776 * 2.0;
                                    _16731[0] = float2(3.0) - _16786;
                                    _16731[1] = float2(1.0) + _16786;
                                    _16732[0] = ((float2(2.0) - _16776) / _16731[0]) - float2(1.0);
                                    _16732[1] = (_16776 / _16731[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _16813 = _16776 * 3.0;
                                    _16731[0] = float2(4.0) - _16813;
                                    _16731[1] = float2(7.0);
                                    _16731[2] = float2(1.0) + _16813;
                                    _16732[0] = ((float2(3.0) - (_16776 * 2.0)) / _16731[0]) - float2(2.0);
                                    _16732[1] = (float2(3.0) + _16776) / _16731[1];
                                    _16732[2] = (_16776 / _16731[2]) + float2(2.0);
                                }
                                int _22610 = _16783 ? 2 : 3;
                                int _21519;
                                float _21522;
                                _21522 = 0.0;
                                _21519 = 0;
                                float _21528;
                                for (; _21519 < _22610; _21522 = _21528, _21519++)
                                {
                                    _21528 = _21522;
                                    for (int _21525 = 0; _21525 < _22610; )
                                    {
                                        _21528 += ((_16731[_21525].x * _16731[_21519].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_16779 + float2(_16732[_21525].x, _16732[_21519].y)), _16721.xy, _16721.zw), _16445).xy, _16445));
                                        _21525++;
                                        continue;
                                    }
                                }
                                _21529 = _21522 * (_16783 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _21541 = _21529;
                            break;
                        } while(false);
                        _21542 = _21541;
                    }
                    else
                    {
                        _21542 = 1.0;
                    }
                    float _13605 = dot(_21316, _16163);
                    float3 _13609 = float3(dot(_21314, _16163), _13605, dot(_21318, _16163));
                    float3 _21545;
                    if (_13409)
                    {
                        float3 _16917 = fast::clamp(_13609, float3(-1.0), float3(1.0));
                        float3 _16924 = sqrt(fast::max(float3(1.0) - (_16917 * _16917), float3(0.0)));
                        float3 _21544;
                        _21544 = float3(0.0);
                        for (int _21543 = 0; _21543 < 2; )
                        {
                            _21544 += ((((fast::max(_16917, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_16917 * _2896[_21543]) - (_16924 * _2903[_21543]), float3(0.0)) + fast::max((_16917 * _2896[_21543]) + (_16924 * _2903[_21543]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_16917 * _2909[_21543]) - (_16924 * _2916[_21543]), float3(0.0)) + fast::max((_16917 * _2909[_21543]) + (_16924 * _2916[_21543]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_21543 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _21543++;
                            continue;
                        }
                        _21545 = mix(fast::max(_13609, float3(0.0)), _21544, _13393);
                    }
                    else
                    {
                        _21545 = float3(fast::max(_13605, 0.0));
                    }
                    float3 _13628 = _21479 + ((_21545 * _16194) * _21542);
                    float3 _21585;
                    do
                    {
                        float3 _17034 = fast::normalize(_16163 + _5245);
                        float _17038 = fast::clamp(dot(_21305, _16163), 0.0, 1.0);
                        if (_17038 <= 0.0)
                        {
                            _21585 = float3(0.0);
                            break;
                        }
                        float _17046 = fast::clamp(dot(_21305, _17034), 0.0, 1.0);
                        float _17057 = fast::clamp(_21303 * _2642._m2.x, 0.04500000178813934326171875, 1.0);
                        float _17060 = _17057 * _17057;
                        float _17120 = _17060 * _17060;
                        float _17123 = _17046 * _17046;
                        float _17127 = (_17123 * (_17120 - 1.0)) + 1.0;
                        float _17145 = _13379 * _13379;
                        float _17147 = 1.0 - _17120;
                        float _17156 = _17038 * _17038;
                        float _17068 = (_17120 / ((3.1415927410125732421875 * _17127) * _17127)) * (0.5 / fast::max((_17038 * sqrt((_17145 * _17147) + _17120)) + (_13379 * sqrt((_17156 * _17147) + _17120)), 9.9999997473787516355514526367188e-06));
                        float _21584;
                        if (_2642._m2.w > 0.5)
                        {
                            float _17077 = fast::clamp(_21303 * _2642._m2.y, 0.04500000178813934326171875, 1.0);
                            float _17080 = _17077 * _17077;
                            float _17175 = _17080 * _17080;
                            float _17182 = (_17123 * (_17175 - 1.0)) + 1.0;
                            float _17202 = 1.0 - _17175;
                            _21584 = mix(_17068, (_17175 / ((3.1415927410125732421875 * _17182) * _17182)) * (0.5 / fast::max((_17038 * sqrt((_17145 * _17202) + _17175)) + (_13379 * sqrt((_17156 * _17202) + _17175)), 9.9999997473787516355514526367188e-06)), _2642._m2.z);
                        }
                        else
                        {
                            _21584 = _17068;
                        }
                        _21585 = (_13387 + ((float3(1.0) - _13387) * powr(1.0 - fast::clamp(dot(_5245, _17034), 0.0, 1.0), 5.0))) * ((_21584 * 3.1415927410125732421875) * _17038);
                        break;
                    } while(false);
                    _13641 = _21514 + ((_21585 * _16194) * _21542);
                    bool _13650;
                    if (_13419)
                    {
                        _13650 = dot(_5256, _16163) < 0.3499999940395355224609375;
                    }
                    else
                    {
                        _13650 = _13419;
                    }
                    if (_13650)
                    {
                        float3 _21697;
                        if (_5261)
                        {
                            float3 _21696;
                            do
                            {
                                if (_16129 >= uint(_325._m21.z + _325._m21.w))
                                {
                                    float _17319 = (1200.0 / _13433) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                                    float _17326 = (-_17319) * _17319;
                                    _21696 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17326 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17326 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17326 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17326 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17326 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17326 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _17391;
                                bool _17394;
                                float3 _17264 = in.m_2406 - (_5256 * 0.0040000001899898052215576171875);
                                float3 _17268 = _17264 + (_16163 * 0.0199999995529651641845703125);
                                float _21633;
                                do
                                {
                                    _17391 = uint(_325._m21.z);
                                    _17394 = _16129 < _17391;
                                    if (_17394)
                                    {
                                        float _17413 = _325._m26[_16129].z * fast::max((_325._m15[_16129] * float4(_17268, 1.0)).w, 0.0);
                                        float4 _17437 = _325._m15[_16129] * float4((_17268 + (_5256 * (_17413 * _325._m25.x))) + (_16163 * (_17413 * _325._m25.y)), 1.0);
                                        float _17439 = _17437.w;
                                        if (_17439 <= 0.0)
                                        {
                                            _21633 = 1.0;
                                            break;
                                        }
                                        float3 _17448 = _17437.xyz / float3(_17439);
                                        float _17450 = _17448.x;
                                        bool _17451 = _17450 < 0.0;
                                        bool _17458;
                                        if (!_17451)
                                        {
                                            _17458 = _17450 > 1.0;
                                        }
                                        else
                                        {
                                            _17458 = _17451;
                                        }
                                        bool _17465;
                                        if (!_17458)
                                        {
                                            _17465 = _17448.y < 0.0;
                                        }
                                        else
                                        {
                                            _17465 = _17458;
                                        }
                                        bool _17472;
                                        if (!_17465)
                                        {
                                            _17472 = _17448.y > 1.0;
                                        }
                                        else
                                        {
                                            _17472 = _17465;
                                        }
                                        bool _17479;
                                        if (!_17472)
                                        {
                                            _17479 = _17448.z > 1.0;
                                        }
                                        else
                                        {
                                            _17479 = _17472;
                                        }
                                        if (_17479)
                                        {
                                            _21633 = 1.0;
                                            break;
                                        }
                                        float _17485 = _17448.z;
                                        float2 _17651 = _325._m22.xy * 0.5;
                                        float2 _17656 = _325._m26[_16129].xy + (_17448.xy * _325._m23.zw);
                                        float4 _17669 = float4(_325._m26[_16129].xy + _17651, (_325._m26[_16129].xy + _325._m23.zw) - _17651);
                                        float _21632;
                                        do
                                        {
                                            int _17695 = int(_325._m22.z);
                                            if (_17695 <= 0)
                                            {
                                                _21632 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_17656, _17669.xy, _17669.zw), _17485).xy, _17485);
                                                break;
                                            }
                                            float2 _17718 = (_17656 / _325._m22.xy) + float2(0.5);
                                            float2 _17719 = floor(_17718);
                                            float2 _17724 = _17718 - _17719;
                                            float2 _17727 = _17719 - float2(0.5);
                                            bool _17731 = _17695 == 1;
                                            if (_17731)
                                            {
                                                float2 _17734 = _17724 * 2.0;
                                                _17679[0] = float2(3.0) - _17734;
                                                _17679[1] = float2(1.0) + _17734;
                                                _17680[0] = ((float2(2.0) - _17724) / _17679[0]) - float2(1.0);
                                                _17680[1] = (_17724 / _17679[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _17761 = _17724 * 3.0;
                                                _17679[0] = float2(4.0) - _17761;
                                                _17679[1] = float2(7.0);
                                                _17679[2] = float2(1.0) + _17761;
                                                _17680[0] = ((float2(3.0) - (_17724 * 2.0)) / _17679[0]) - float2(2.0);
                                                _17680[1] = (float2(3.0) + _17724) / _17679[1];
                                                _17680[2] = (_17724 / _17679[2]) + float2(2.0);
                                            }
                                            int _22612 = _17731 ? 2 : 3;
                                            int _21622;
                                            float _21625;
                                            _21625 = 0.0;
                                            _21622 = 0;
                                            float _21631;
                                            for (; _21622 < _22612; _21625 = _21631, _21622++)
                                            {
                                                _21631 = _21625;
                                                for (int _21628 = 0; _21628 < _22612; )
                                                {
                                                    _21631 += ((_17679[_21628].x * _17679[_21622].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_17727 + float2(_17680[_21628].x, _17680[_21622].y)), _17669.xy, _17669.zw), _17485).xy, _17485));
                                                    _21628++;
                                                    continue;
                                                }
                                            }
                                            _21632 = _21625 * (_17731 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _21633 = _21632;
                                        break;
                                    }
                                    uint _17495 = _16129 - _17391;
                                    if (_17495 >= uint(_325._m21.w))
                                    {
                                        _21633 = 1.0;
                                        break;
                                    }
                                    float _17516 = _325._m27[_17495].w * length(_17268 - _325._m27[_17495].xyz);
                                    float3 _17534 = ((_17268 + (_5256 * (_17516 * _325._m25.x))) + (_16163 * (_17516 * _325._m25.y))) - _325._m27[_17495].xyz;
                                    float3 _17536 = abs(_17534);
                                    float _17538 = _17536.x;
                                    float _17540 = _17536.y;
                                    bool _17541 = _17538 >= _17540;
                                    bool _17549;
                                    if (_17541)
                                    {
                                        _17549 = _17538 >= _17536.z;
                                    }
                                    else
                                    {
                                        _17549 = _17541;
                                    }
                                    float _21607;
                                    int _21609;
                                    if (_17549)
                                    {
                                        _21609 = (_17534.x > 0.0) ? 0 : 1;
                                        _21607 = _17538;
                                    }
                                    else
                                    {
                                        float _17561 = _17536.z;
                                        bool _17562 = _17540 >= _17561;
                                        int _21610;
                                        if (_17562)
                                        {
                                            _21610 = (_17534.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _21610 = (_17534.z > 0.0) ? 4 : 5;
                                        }
                                        _21609 = _21610;
                                        _21607 = _17562 ? _17540 : _17561;
                                    }
                                    if (_21607 <= 0.0)
                                    {
                                        _21633 = 1.0;
                                        break;
                                    }
                                    float2 _17599 = float2(dot(_17534, _1003[_21609]), dot(_17534, _1012[_21609])) / float2(_21607 * _325._m24.z);
                                    float _17606 = _325._m28[_17495].z + (_325._m28[_17495].w / _21607);
                                    if (_17606 > 1.0)
                                    {
                                        _21633 = 1.0;
                                        break;
                                    }
                                    float2 _17624 = _325._m28[_17495].xy + (float2(float(spvSMod(_21609, 3)), float(_21609 / 3)) * _325._m24.xy);
                                    float2 _17864 = _325._m22.xy * 0.5;
                                    float2 _17869 = _17624 + (float2(0.5 + (0.5 * _17599.x), 0.5 - (0.5 * _17599.y)) * _325._m24.xy);
                                    float4 _17882 = float4(_17624 + _17864, (_17624 + _325._m24.xy) - _17864);
                                    float _21621;
                                    do
                                    {
                                        int _17908 = int(_325._m22.z);
                                        if (_17908 <= 0)
                                        {
                                            _21621 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_17869, _17882.xy, _17882.zw), _17606).xy, _17606);
                                            break;
                                        }
                                        float2 _17931 = (_17869 / _325._m22.xy) + float2(0.5);
                                        float2 _17932 = floor(_17931);
                                        float2 _17937 = _17931 - _17932;
                                        float2 _17940 = _17932 - float2(0.5);
                                        bool _17944 = _17908 == 1;
                                        if (_17944)
                                        {
                                            float2 _17947 = _17937 * 2.0;
                                            _17892[0] = float2(3.0) - _17947;
                                            _17892[1] = float2(1.0) + _17947;
                                            _17893[0] = ((float2(2.0) - _17937) / _17892[0]) - float2(1.0);
                                            _17893[1] = (_17937 / _17892[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17974 = _17937 * 3.0;
                                            _17892[0] = float2(4.0) - _17974;
                                            _17892[1] = float2(7.0);
                                            _17892[2] = float2(1.0) + _17974;
                                            _17893[0] = ((float2(3.0) - (_17937 * 2.0)) / _17892[0]) - float2(2.0);
                                            _17893[1] = (float2(3.0) + _17937) / _17892[1];
                                            _17893[2] = (_17937 / _17892[2]) + float2(2.0);
                                        }
                                        int _22615 = _17944 ? 2 : 3;
                                        int _21611;
                                        float _21614;
                                        _21614 = 0.0;
                                        _21611 = 0;
                                        float _21620;
                                        for (; _21611 < _22615; _21614 = _21620, _21611++)
                                        {
                                            _21620 = _21614;
                                            for (int _21617 = 0; _21617 < _22615; )
                                            {
                                                _21620 += ((_17892[_21617].x * _17892[_21611].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_17940 + float2(_17893[_21617].x, _17893[_21611].y)), _17882.xy, _17882.zw), _17606).xy, _17606));
                                                _21617++;
                                                continue;
                                            }
                                        }
                                        _21621 = _21614 * (_17944 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _21633 = _21621;
                                    break;
                                } while(false);
                                if (_21633 <= 0.0)
                                {
                                    _21696 = float3(0.0);
                                    break;
                                }
                                float3 _21635;
                                float3 _21636;
                                _21636 = float3(1.0);
                                _21635 = float3(0.0);
                                float3 _17302;
                                float3 _18112;
                                for (int _21634 = 0; _21634 < 4; _21636 = _18112, _21635 = _17302, _21634++)
                                {
                                    float _18076 = (_2749[_21634] * 1000.0) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                                    float _18083 = (-_18076) * _18076;
                                    _18112 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18083 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18083 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18083 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18083 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18083 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18083 * 0.13495276868343353271484375));
                                    float3 _17295 = _17264 + (_16163 * _2749[_21634]);
                                    float _21663;
                                    do
                                    {
                                        if (_17394)
                                        {
                                            float _18170 = _325._m26[_16129].z * fast::max((_325._m15[_16129] * float4(_17295, 1.0)).w, 0.0);
                                            float4 _18194 = _325._m15[_16129] * float4((_17295 + (_5256 * (_18170 * _325._m25.x))) + (_16163 * (_18170 * _325._m25.y)), 1.0);
                                            float _18196 = _18194.w;
                                            if (_18196 <= 0.0)
                                            {
                                                _21663 = 1.0;
                                                break;
                                            }
                                            float3 _18205 = _18194.xyz / float3(_18196);
                                            float _18207 = _18205.x;
                                            bool _18208 = _18207 < 0.0;
                                            bool _18215;
                                            if (!_18208)
                                            {
                                                _18215 = _18207 > 1.0;
                                            }
                                            else
                                            {
                                                _18215 = _18208;
                                            }
                                            bool _18222;
                                            if (!_18215)
                                            {
                                                _18222 = _18205.y < 0.0;
                                            }
                                            else
                                            {
                                                _18222 = _18215;
                                            }
                                            bool _18229;
                                            if (!_18222)
                                            {
                                                _18229 = _18205.y > 1.0;
                                            }
                                            else
                                            {
                                                _18229 = _18222;
                                            }
                                            bool _18236;
                                            if (!_18229)
                                            {
                                                _18236 = _18205.z > 1.0;
                                            }
                                            else
                                            {
                                                _18236 = _18229;
                                            }
                                            if (_18236)
                                            {
                                                _21663 = 1.0;
                                                break;
                                            }
                                            float _18242 = _18205.z;
                                            float2 _18408 = _325._m22.xy * 0.5;
                                            float2 _18413 = _325._m26[_16129].xy + (_18205.xy * _325._m23.zw);
                                            float4 _18426 = float4(_325._m26[_16129].xy + _18408, (_325._m26[_16129].xy + _325._m23.zw) - _18408);
                                            float _21662;
                                            do
                                            {
                                                int _18452 = int(_325._m22.z);
                                                if (_18452 <= 0)
                                                {
                                                    _21662 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_18413, _18426.xy, _18426.zw), _18242).xy, _18242);
                                                    break;
                                                }
                                                float2 _18475 = (_18413 / _325._m22.xy) + float2(0.5);
                                                float2 _18476 = floor(_18475);
                                                float2 _18481 = _18475 - _18476;
                                                float2 _18484 = _18476 - float2(0.5);
                                                bool _18488 = _18452 == 1;
                                                if (_18488)
                                                {
                                                    float2 _18491 = _18481 * 2.0;
                                                    _18436[0] = float2(3.0) - _18491;
                                                    _18436[1] = float2(1.0) + _18491;
                                                    _18437[0] = ((float2(2.0) - _18481) / _18436[0]) - float2(1.0);
                                                    _18437[1] = (_18481 / _18436[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _18518 = _18481 * 3.0;
                                                    _18436[0] = float2(4.0) - _18518;
                                                    _18436[1] = float2(7.0);
                                                    _18436[2] = float2(1.0) + _18518;
                                                    _18437[0] = ((float2(3.0) - (_18481 * 2.0)) / _18436[0]) - float2(2.0);
                                                    _18437[1] = (float2(3.0) + _18481) / _18436[1];
                                                    _18437[2] = (_18481 / _18436[2]) + float2(2.0);
                                                }
                                                int _22617 = _18488 ? 2 : 3;
                                                int _21652;
                                                float _21655;
                                                _21655 = 0.0;
                                                _21652 = 0;
                                                float _21661;
                                                for (; _21652 < _22617; _21655 = _21661, _21652++)
                                                {
                                                    _21661 = _21655;
                                                    for (int _21658 = 0; _21658 < _22617; )
                                                    {
                                                        _21661 += ((_18436[_21658].x * _18436[_21652].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_18484 + float2(_18437[_21658].x, _18437[_21652].y)), _18426.xy, _18426.zw), _18242).xy, _18242));
                                                        _21658++;
                                                        continue;
                                                    }
                                                }
                                                _21662 = _21655 * (_18488 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _21663 = _21662;
                                            break;
                                        }
                                        uint _18252 = _16129 - _17391;
                                        if (_18252 >= uint(_325._m21.w))
                                        {
                                            _21663 = 1.0;
                                            break;
                                        }
                                        float _18273 = _325._m27[_18252].w * length(_17295 - _325._m27[_18252].xyz);
                                        float3 _18291 = ((_17295 + (_5256 * (_18273 * _325._m25.x))) + (_16163 * (_18273 * _325._m25.y))) - _325._m27[_18252].xyz;
                                        float3 _18293 = abs(_18291);
                                        float _18295 = _18293.x;
                                        float _18297 = _18293.y;
                                        bool _18298 = _18295 >= _18297;
                                        bool _18306;
                                        if (_18298)
                                        {
                                            _18306 = _18295 >= _18293.z;
                                        }
                                        else
                                        {
                                            _18306 = _18298;
                                        }
                                        float _21637;
                                        int _21639;
                                        if (_18306)
                                        {
                                            _21639 = (_18291.x > 0.0) ? 0 : 1;
                                            _21637 = _18295;
                                        }
                                        else
                                        {
                                            float _18318 = _18293.z;
                                            bool _18319 = _18297 >= _18318;
                                            int _21640;
                                            if (_18319)
                                            {
                                                _21640 = (_18291.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _21640 = (_18291.z > 0.0) ? 4 : 5;
                                            }
                                            _21639 = _21640;
                                            _21637 = _18319 ? _18297 : _18318;
                                        }
                                        if (_21637 <= 0.0)
                                        {
                                            _21663 = 1.0;
                                            break;
                                        }
                                        float2 _18356 = float2(dot(_18291, _1003[_21639]), dot(_18291, _1012[_21639])) / float2(_21637 * _325._m24.z);
                                        float _18363 = _325._m28[_18252].z + (_325._m28[_18252].w / _21637);
                                        if (_18363 > 1.0)
                                        {
                                            _21663 = 1.0;
                                            break;
                                        }
                                        float2 _18381 = _325._m28[_18252].xy + (float2(float(spvSMod(_21639, 3)), float(_21639 / 3)) * _325._m24.xy);
                                        float2 _18621 = _325._m22.xy * 0.5;
                                        float2 _18626 = _18381 + (float2(0.5 + (0.5 * _18356.x), 0.5 - (0.5 * _18356.y)) * _325._m24.xy);
                                        float4 _18639 = float4(_18381 + _18621, (_18381 + _325._m24.xy) - _18621);
                                        float _21651;
                                        do
                                        {
                                            int _18665 = int(_325._m22.z);
                                            if (_18665 <= 0)
                                            {
                                                _21651 = spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_18626, _18639.xy, _18639.zw), _18363).xy, _18363);
                                                break;
                                            }
                                            float2 _18688 = (_18626 / _325._m22.xy) + float2(0.5);
                                            float2 _18689 = floor(_18688);
                                            float2 _18694 = _18688 - _18689;
                                            float2 _18697 = _18689 - float2(0.5);
                                            bool _18701 = _18665 == 1;
                                            if (_18701)
                                            {
                                                float2 _18704 = _18694 * 2.0;
                                                _18649[0] = float2(3.0) - _18704;
                                                _18649[1] = float2(1.0) + _18704;
                                                _18650[0] = ((float2(2.0) - _18694) / _18649[0]) - float2(1.0);
                                                _18650[1] = (_18694 / _18649[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _18731 = _18694 * 3.0;
                                                _18649[0] = float2(4.0) - _18731;
                                                _18649[1] = float2(7.0);
                                                _18649[2] = float2(1.0) + _18731;
                                                _18650[0] = ((float2(3.0) - (_18694 * 2.0)) / _18649[0]) - float2(2.0);
                                                _18650[1] = (float2(3.0) + _18694) / _18649[1];
                                                _18650[2] = (_18694 / _18649[2]) + float2(2.0);
                                            }
                                            int _22620 = _18701 ? 2 : 3;
                                            int _21641;
                                            float _21644;
                                            _21644 = 0.0;
                                            _21641 = 0;
                                            float _21650;
                                            for (; _21641 < _22620; _21644 = _21650, _21641++)
                                            {
                                                _21650 = _21644;
                                                for (int _21647 = 0; _21647 < _22620; )
                                                {
                                                    _21650 += ((_18649[_21647].x * _18649[_21641].y) * spvDepthCast(_345).sample_compare(_345Smplr, float3(fast::clamp(_325._m22.xy * (_18697 + float2(_18650[_21647].x, _18650[_21641].y)), _18639.xy, _18639.zw), _18363).xy, _18363));
                                                    _21647++;
                                                    continue;
                                                }
                                            }
                                            _21651 = _21644 * (_18701 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _21663 = _21651;
                                        break;
                                    } while(false);
                                    _17302 = _21635 + ((_21636 - _18112) * _21663);
                                }
                                _21696 = _21635;
                                break;
                            } while(false);
                            _21697 = _21696;
                        }
                        else
                        {
                            float _18833 = (1200.0 / _13433) / (0.60000002384185791015625 + (6.0 * _2642._m1.y));
                            float _18840 = (-_18833) * _18833;
                            _21697 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_18840 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_18840 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_18840 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_18840 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_18840 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_18840 * 0.13495276868343353271484375));
                        }
                        _22419 = _13628 + ((_21697 * _16194) * ((fast::clamp(0.300000011920928955078125 - dot(_5256, _16163), 0.0, 1.0) * _21306) * 2.0));
                    }
                    else
                    {
                        _22419 = _13628;
                    }
                }
                _21489 = _21514;
                _21477 = _21479;
            }
            else
            {
                _21489 = _13520;
                _21477 = _21478;
            }
            float _13696 = fast::clamp(_21303 * mix(_2642._m2.x, _2642._m2.y, _2642._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _13700 = reflect(-_5245, _21305);
            bool _18878 = _325._m29.x > 0.5;
            float3 _21459;
            float3 _21466;
            if (_18878)
            {
                float _18952 = (_325._m29.z * _21305.x) - (_325._m29.w * _21305.z);
                float _18965 = (_325._m29.w * _21305.x) + (_325._m29.z * _21305.z);
                float _18983 = 1.09254801273345947265625 * _18952;
                spvUnsafeArray<float, 9> _19525 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _21305.y, 0.48860299587249755859375 * _18965, 0.48860299587249755859375 * _18952, _18983 * _21305.y, (1.09254801273345947265625 * _21305.y) * _18965, 0.3153919875621795654296875 * (((3.0 * _18965) * _18965) - 1.0), _18983 * _18965, 0.546274006366729736328125 * ((_18952 * _18952) - (_21305.y * _21305.y)) });
                spvUnsafeArray<float, 9> _18897 = _19525;
                float3 _21444;
                _21444 = float3(0.0);
                for (int _21443 = 0; _21443 < 9; )
                {
                    _21444 += (_1360.read(uint2((int2(496, 256) + int2(_21443, 0))), 0).xyz * _18897[_21443]);
                    _21443++;
                    continue;
                }
                float _19078 = _13700.x;
                float _19083 = _13700.z;
                float2 _19115 = float2((precise::atan2((_325._m29.z * _19078) - (_325._m29.w * _19083), -((_325._m29.w * _19078) + (_325._m29.z * _19083))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_13700.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _19047 = _13696 * 5.0;
                int _19050 = min(int(_19047), 4);
                float2 _19136 = (_19115 * float2(_1422[_19050].zw)) - float2(0.5);
                float2 _19138 = floor(_19136);
                float2 _19141 = _19136 - _19138;
                int _19144 = int(_19138.x);
                int _19147 = int(_19138.y);
                int _21445;
                if (_19144 < 0)
                {
                    _21445 = _19144 + _1422[_19050].z;
                }
                else
                {
                    _21445 = _19144;
                }
                int _21446;
                if (_21445 >= _1422[_19050].z)
                {
                    _21446 = _21445 - _1422[_19050].z;
                }
                else
                {
                    _21446 = _21445;
                }
                int _19167 = _21446 + 1;
                int _22621 = (_19167 == _1422[_19050].z) ? 0 : _19167;
                int _19182 = min((_19147 + 1), (_1422[_19050].w - 1));
                int _19184 = max(_19147, 0);
                float3 _19237 = float3(_19141.x);
                int _19057 = _19050 + 1;
                float2 _19269 = (_19115 * float2(_1422[_19057].zw)) - float2(0.5);
                float2 _19271 = floor(_19269);
                float2 _19274 = _19269 - _19271;
                int _19277 = int(_19271.x);
                int _19280 = int(_19271.y);
                int _21452;
                if (_19277 < 0)
                {
                    _21452 = _19277 + _1422[_19057].z;
                }
                else
                {
                    _21452 = _19277;
                }
                int _21453;
                if (_21452 >= _1422[_19057].z)
                {
                    _21453 = _21452 - _1422[_19057].z;
                }
                else
                {
                    _21453 = _21452;
                }
                int _19300 = _21453 + 1;
                int _22622 = (_19300 == _1422[_19057].z) ? 0 : _19300;
                int _19315 = min((_19280 + 1), (_1422[_19057].w - 1));
                int _19317 = max(_19280, 0);
                float3 _19370 = float3(_19274.x);
                float3 _19072 = mix(mix(mix(_1360.read(uint2((_1422[_19050].xy + int2(_21446, _19184))), 0).xyz, _1360.read(uint2((_1422[_19050].xy + int2(_22621, _19184))), 0).xyz, _19237), mix(_1360.read(uint2((_1422[_19050].xy + int2(_21446, _19182))), 0).xyz, _1360.read(uint2((_1422[_19050].xy + int2(_22621, _19182))), 0).xyz, _19237), float3(_19141.y)), mix(mix(_1360.read(uint2((_1422[_19057].xy + int2(_21453, _19317))), 0).xyz, _1360.read(uint2((_1422[_19057].xy + int2(_22622, _19317))), 0).xyz, _19370), mix(_1360.read(uint2((_1422[_19057].xy + int2(_21453, _19315))), 0).xyz, _1360.read(uint2((_1422[_19057].xy + int2(_22622, _19315))), 0).xyz, _19370), float3(_19274.y)), float3(_19047 - float(_19050))) * _325._m29.y;
                _21466 = _19072;
                _21459 = fast::max(_21444, float3(0.0)) * _325._m29.y;
            }
            else
            {
                float3 _19398 = mix(_325._m9.xyz, _325._m8.xyz, float3((_21305.y * 0.5) + 0.5)) * _325._m8.w;
                _21466 = mix(mix(_325._m9.xyz, _325._m8.xyz, float3((_13700.y * 0.5) + 0.5)) * _325._m8.w, _19398, float3(_13696));
                _21459 = _19398;
            }
            float2 _21467;
            if (_18878)
            {
                _21467 = _1466.sample(_1468, (((float2(_13379, _13696) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _19459 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _13696) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _19461 = _19459.x;
                _21467 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_19461 * _19461, exp2((-9.27999973297119140625) * _13379)) * _19461) + _19459.y)) + _19459.zw;
            }
            float3 _13717 = (_13387 * _21467.x) + float3(_21467.y);
            float3 _13735 = _21489 + ((_13717 * _21466) * _21302);
            _22047 = _13735;
            _21905 = ((_21231 * (1.0 - _21304)) * ((_21477 * (float3(1.0) - _13387)) + (((float3(1.0) - _13717) * _21459) * _21302))) + _13735;
        }
        _22042 = _22047;
        _21902 = _21905;
    }
    float4 _5596 = _5591.sample(_1362, _4920);
    float _5614 = -length(_5244);
    float _22038;
    if (_325._m9.w != 0.0)
    {
        float _5638 = _325._m9.w * (in.m_2406 - _325._m6.xyz).y;
        float _22035;
        if (abs(_5638) < 9.9999997473787516355514526367188e-05)
        {
            _22035 = 1.0 - (0.5 * _5638);
        }
        else
        {
            _22035 = (1.0 - exp(fast::min(-_5638, 60.0))) / _5638;
        }
        _22038 = 1.0 - exp((_5614 * (_325._m7.w * exp(fast::min((-_325._m9.w) * (_325._m6.y - _325._m6.w), 30.0)))) * _22035);
    }
    else
    {
        _22038 = 1.0 - exp(_5614 * _325._m7.w);
    }
    float3 _5688 = mix(mix(_21902, _21231, float3(_1712._m1.y)) + ((_1712._m5.xyz * _5596.xyz) * (float3(1.0) + in.m_5258.yzw)), _325._m7.xyz, float3(_22038));
    float3 _22053;
    if (_325._m33.w > 0.5)
    {
        _22053 = _5688 / (float3(1.0) + _5688);
    }
    else
    {
        _22053 = _5688;
    }
    bool _5702 = _2642._m1.w > 0.5;
    bool _5708;
    if (_5702)
    {
        _5708 = _325._m33.w < 0.5;
    }
    else
    {
        _5708 = _5702;
    }
    float _22054;
    if (_5708)
    {
        _22054 = (-1.0) - fast::max(dot(_22042 * (1.0 - _22038), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _22054 = (in.m_4939.w * _1712._m0.w) * _20381.w;
    }
    out.m_5725 = float4(_22053, _22054);
    float2 _22252;
    do
    {
        if (in.m_5735.w <= 0.0)
        {
            _22252 = float2(0.0);
            break;
        }
        _22252 = ((in.m_5735.xy / float2(in.m_5735.w)) - (in.m_5734.xy / float2(in.m_5734.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5733 = _22252;
    return out;
}

