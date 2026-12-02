// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ef64c87589c4098a
// glsl-fnv1a64: e309292037e28414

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

constant float3 _22686 = {};
constant float2 _22724 = {};
constant float4 _22739 = {};

constant spvUnsafeArray<float3, 4> _691 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _995 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1004 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _1387 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _2622 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_5277 [[color(0)]];
    float2 m_5285 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3602 [[user(locn0)]];
    float3 m_2980 [[user(locn1)]];
    float2 m_3969 [[user(locn2)]];
    float4 m_4002 [[user(locn3)]];
    float3 m_3014 [[user(locn4)]];
    float4 m_4344 [[user(locn5)]];
    float4 m_5286 [[user(locn6)]];
    float4 m_5287 [[user(locn7)]];
    float4 m_2986 [[user(locn8)]];
    float4 m_4035 [[user(locn9)]];
    float4 m_4635 [[user(locn10)]];
    float3 m_3122 [[user(locn11)]];
    float3 m_3124 [[user(locn12)]];
    float3 m_3126 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2908& _2910 [[buffer(2)]], constant _3593& _3595 [[buffer(3)]], constant _3627& _3629 [[buffer(4)]], constant _3635& _3637 [[buffer(5)]], constant _3729& _3731 [[buffer(6)]], constant _3750& _3752 [[buffer(7)]], constant _315& _317 [[buffer(15)]], const device _1313& _1315 [[buffer(21)]], texture2d<float> _337 [[texture(0)]], texture2d<float> _3993 [[texture(1)]], texture2d<float> _4410 [[texture(2)]], texture2d<float> _3378 [[texture(3)]], texture2d<float> _3916 [[texture(4)]], texture2d<float> _5127 [[texture(5)]], texture2d<float> _2565 [[texture(6)]], texture2d<float> _2666 [[texture(7)]], sampler _337Smplr [[sampler(0)]], sampler _2567 [[sampler(1)]], sampler _2668 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3983 = float2(dot(_2910._m2.xy, in.m_3969) + _2910._m2.z, dot(_2910._m3.xy, in.m_3969) + _2910._m3.z);
    bool _3987 = _2910._m7.x > 0.0;
    float4 _22655;
    float3 _22673;
    float3 _22693;
    float2 _22712;
    float4 _22731;
    float2 _22756;
    float4 _22776;
    float2 _22803;
    float4 _22825;
    if (_3987)
    {
        float3 _5387 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * fast::normalize(in.m_2980));
        float3 _5393 = fast::max(abs(_5387) - float3(0.5), float3(0.0));
        float3 _5396 = _5393 * _5393;
        float3 _5408 = _5396 / float3(fast::max((_5396.x + _5396.y) + _5396.z, 9.9999999392252902907785028219223e-09));
        float3 _5411 = in.m_3014 * _2910._m7.x;
        float3 _5413 = dfdx(in.m_3014);
        float3 _5415 = _5413 * _2910._m7.x;
        float3 _5417 = dfdy(in.m_3014);
        float3 _5419 = _5417 * _2910._m7.x;
        bool _5478 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float2 _22643;
        if (_5478)
        {
            _22643 = _5411.yz;
        }
        else
        {
            _22643 = float2(_5411.z, -_5411.y);
        }
        float2 _5427 = _22643 + _2910._m7.zw;
        bool _5495 = _2910._m7.y > 1.5;
        float2 _22644;
        if (_5495)
        {
            _22644 = _5411.zx;
        }
        else
        {
            _22644 = _5411.xz;
        }
        float2 _5432 = _22644 + _2910._m7.zw;
        float2 _22645;
        if (_5478)
        {
            _22645 = _5411.yx;
        }
        else
        {
            _22645 = float2(_5411.x, -_5411.y);
        }
        float2 _5437 = _22645 + _2910._m7.zw;
        float2 _22646;
        if (_5478)
        {
            _22646 = _5415.yz;
        }
        else
        {
            _22646 = float2(_5415.z, -_5415.y);
        }
        float2 _22647;
        if (_5478)
        {
            _22647 = _5419.yz;
        }
        else
        {
            _22647 = float2(_5419.z, -_5419.y);
        }
        float4 _5448 = float4(_22646, _22647);
        float2 _22648;
        if (_5495)
        {
            _22648 = _5415.zx;
        }
        else
        {
            _22648 = _5415.xz;
        }
        float2 _22649;
        if (_5495)
        {
            _22649 = _5419.zx;
        }
        else
        {
            _22649 = _5419.xz;
        }
        float4 _5459 = float4(_22648, _22649);
        float2 _22650;
        if (_5478)
        {
            _22650 = _5415.yx;
        }
        else
        {
            _22650 = float2(_5415.x, -_5415.y);
        }
        float2 _22651;
        if (_5478)
        {
            _22651 = _5419.yx;
        }
        else
        {
            _22651 = float2(_5419.x, -_5419.y);
        }
        float4 _5470 = float4(_22650, _22651);
        float _5634 = _5408.x;
        float4 _22652;
        if (_5634 > 0.0)
        {
            _22652 = _3993.sample(_2567, _5427, gradient2d(_5448.xy, _5448.zw)) * _5634;
        }
        else
        {
            _22652 = float4(0.0);
        }
        float _5653 = _5408.y;
        float4 _22653;
        if (_5653 > 0.0)
        {
            _22653 = _22652 + (_3993.sample(_2567, _5432, gradient2d(_5459.xy, _5459.zw)) * _5653);
        }
        else
        {
            _22653 = _22652;
        }
        float _5672 = _5408.z;
        float4 _22654;
        if (_5672 > 0.0)
        {
            _22654 = _22653 + (_3993.sample(_2567, _5437, gradient2d(_5470.xy, _5470.zw)) * _5672);
        }
        else
        {
            _22654 = _22653;
        }
        _22825 = _5470;
        _22803 = _5437;
        _22776 = _5459;
        _22756 = _5432;
        _22731 = _5448;
        _22712 = _5427;
        _22693 = _5408;
        _22673 = _5387;
        _22655 = _22654;
    }
    else
    {
        _22825 = _22739;
        _22803 = _22724;
        _22776 = _22739;
        _22756 = _22724;
        _22731 = _22739;
        _22712 = _22724;
        _22693 = _22686;
        _22673 = _22686;
        _22655 = _3993.sample(_2567, _3983);
    }
    if ((_2910._m0.w * _22655.w) < _2910._m6.x)
    {
        discard_fragment();
    }
    float3 _4039 = ((in.m_4002.xyz * _2910._m0.xyz) * _22655.xyz) * in.m_4035.xyz;
    float3 _22658;
    if (_2910._m1.x > 0.5)
    {
        float2 _4054 = floor(in.m_3602.xz * float2(0.5));
        _22658 = _4039 * ((mod(abs(_4054.x + _4054.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _22658 = _4039;
    }
    float3 _22940;
    float _23395;
    float2 _23454;
    if (_2910._m3.w > 0.5)
    {
        float3 _5749;
        float2 _5756;
        float _22656;
        do
        {
            float3 _5720 = float4(_2910._m2.w, _2910._m3.w, 0.0, 0.0).xyy;
            float3 _5723 = floor(_5720 * float3(1.52587890625e-05));
            float3 _5728 = _5720 - (_5723 * 65536.0);
            float3 _5731 = floor(_5728 * float3(0.00390625));
            float3 _5739 = _5728 - (_5731 * 256.0);
            _5749 = (float3(_5739.x, _5731.x, _5723.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5756 = float2(_5739.y, _5731.y) * float2(0.0039215688593685626983642578125);
            float _5759 = _5723.y - 128.0;
            float _5765 = floor(_5759 * 0.03125) * 0.3333333432674407958984375;
            float3 _5771 = fast::normalize(in.m_2980);
            float _5775 = dot(_5771, in.m_2986.xyz);
            float _5787 = (_5775 / fast::max(length(in.m_2986.xyz - (_5771 * _5775)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5787) < (-2.0))
            {
                _22656 = 0.0;
                break;
            }
            float3 _5795 = in.m_3014 * (4.0 * exp2(mod(_5759, 32.0) * 0.3333333432674407958984375));
            float3 _5839 = floor(_5795);
            float3 _5842 = _5795 - _5839;
            float3 _5850 = (_5842 * _5842) * (float3(3.0) - (_5842 * 2.0));
            uint3 _5917 = uint3(int3(_5839));
            uint _5930 = (((_5917.x * 1597334677u) ^ (_5917.y * 3812015801u)) ^ (_5917.z * 2798796415u)) * 1597334677u;
            uint3 _5945 = uint3(int3(_5839 + float3(1.0, 0.0, 0.0)));
            uint _5958 = (((_5945.x * 1597334677u) ^ (_5945.y * 3812015801u)) ^ (_5945.z * 2798796415u)) * 1597334677u;
            float _5859 = _5850.x;
            uint3 _5973 = uint3(int3(_5839 + float3(0.0, 1.0, 0.0)));
            uint _5986 = (((_5973.x * 1597334677u) ^ (_5973.y * 3812015801u)) ^ (_5973.z * 2798796415u)) * 1597334677u;
            uint3 _6001 = uint3(int3(_5839 + float3(1.0, 1.0, 0.0)));
            uint _6014 = (((_6001.x * 1597334677u) ^ (_6001.y * 3812015801u)) ^ (_6001.z * 2798796415u)) * 1597334677u;
            float _5875 = _5850.y;
            uint3 _6029 = uint3(int3(_5839 + float3(0.0, 0.0, 1.0)));
            uint _6042 = (((_6029.x * 1597334677u) ^ (_6029.y * 3812015801u)) ^ (_6029.z * 2798796415u)) * 1597334677u;
            uint3 _6057 = uint3(int3(_5839 + float3(1.0, 0.0, 1.0)));
            uint _6070 = (((_6057.x * 1597334677u) ^ (_6057.y * 3812015801u)) ^ (_6057.z * 2798796415u)) * 1597334677u;
            uint3 _6085 = uint3(int3(_5839 + float3(0.0, 1.0, 1.0)));
            uint _6098 = (((_6085.x * 1597334677u) ^ (_6085.y * 3812015801u)) ^ (_6085.z * 2798796415u)) * 1597334677u;
            uint3 _6113 = uint3(int3(_5839 + float3(1.0)));
            uint _6126 = (((_6113.x * 1597334677u) ^ (_6113.y * 3812015801u)) ^ (_6113.z * 2798796415u)) * 1597334677u;
            float3 _5801 = (_5795 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _6152 = floor(_5801);
            float3 _6155 = _5801 - _6152;
            float3 _6163 = (_6155 * _6155) * (float3(3.0) - (_6155 * 2.0));
            uint3 _6230 = uint3(int3(_6152));
            uint _6243 = (((_6230.x * 1597334677u) ^ (_6230.y * 3812015801u)) ^ (_6230.z * 2798796415u)) * 1597334677u;
            uint3 _6258 = uint3(int3(_6152 + float3(1.0, 0.0, 0.0)));
            uint _6271 = (((_6258.x * 1597334677u) ^ (_6258.y * 3812015801u)) ^ (_6258.z * 2798796415u)) * 1597334677u;
            float _6172 = _6163.x;
            uint3 _6286 = uint3(int3(_6152 + float3(0.0, 1.0, 0.0)));
            uint _6299 = (((_6286.x * 1597334677u) ^ (_6286.y * 3812015801u)) ^ (_6286.z * 2798796415u)) * 1597334677u;
            uint3 _6314 = uint3(int3(_6152 + float3(1.0, 1.0, 0.0)));
            uint _6327 = (((_6314.x * 1597334677u) ^ (_6314.y * 3812015801u)) ^ (_6314.z * 2798796415u)) * 1597334677u;
            float _6188 = _6163.y;
            uint3 _6342 = uint3(int3(_6152 + float3(0.0, 0.0, 1.0)));
            uint _6355 = (((_6342.x * 1597334677u) ^ (_6342.y * 3812015801u)) ^ (_6342.z * 2798796415u)) * 1597334677u;
            uint3 _6370 = uint3(int3(_6152 + float3(1.0, 0.0, 1.0)));
            uint _6383 = (((_6370.x * 1597334677u) ^ (_6370.y * 3812015801u)) ^ (_6370.z * 2798796415u)) * 1597334677u;
            uint3 _6398 = uint3(int3(_6152 + float3(0.0, 1.0, 1.0)));
            uint _6411 = (((_6398.x * 1597334677u) ^ (_6398.y * 3812015801u)) ^ (_6398.z * 2798796415u)) * 1597334677u;
            uint3 _6426 = uint3(int3(_6152 + float3(1.0)));
            uint _6439 = (((_6426.x * 1597334677u) ^ (_6426.y * 3812015801u)) ^ (_6426.z * 2798796415u)) * 1597334677u;
            float _5806 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5765);
            float _5810 = ((mix(mix(mix(float((_5930 ^ (_5930 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5958 ^ (_5958 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5859), mix(float((_5986 ^ (_5986 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6014 ^ (_6014 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5859), _5875), mix(mix(float((_6042 ^ (_6042 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6070 ^ (_6070 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5859), mix(float((_6098 ^ (_6098 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6126 ^ (_6126 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5859), _5875), _5850.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_6243 ^ (_6243 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6271 ^ (_6271 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6172), mix(float((_6299 ^ (_6299 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6327 ^ (_6327 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6172), _6188), mix(mix(float((_6355 ^ (_6355 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6383 ^ (_6383 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6172), mix(float((_6411 ^ (_6411 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_6439 ^ (_6439 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6172), _6188), _6163.z) * 0.3499999940395355224609375)) - 0.5;
            _22656 = smoothstep(-_5806, _5806, (_5787 + (-24.450000762939453125)) + (_5810 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5765)));
            break;
        } while(false);
        _23454 = _5756;
        _23395 = _22656;
        _22940 = mix(_22658, (in.m_4002.xyz * _5749) * mix(float3(1.0), _22655.xyz * 2.0, float3(0.5)), float3(_22656));
    }
    else
    {
        _23454 = float2(0.0);
        _23395 = 0.0;
        _22940 = _22658;
    }
    float3 _4096 = fast::normalize(in.m_2980);
    bool _4100 = _2910._m6.w < (-0.5);
    float3 _22662;
    float3 _22670;
    float4 _23293;
    if (_4100)
    {
        float4 _4110 = _3916.sample(_2567, in.m_3969);
        float3 _4120 = in.m_2986.xyz - (_4096 * dot(_4096, in.m_2986.xyz));
        float3 _22661;
        if (dot(_4120, _4120) > 9.9999999600419720025001879548654e-13)
        {
            float3 _4128 = fast::normalize(_4120);
            _22661 = fast::normalize(((_4128 * ((_4110.x * 2.0) - 1.0)) + ((cross(_4096, _4128) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * ((_4110.y * 2.0) - 1.0))) + (_4096 * ((_4110.z * 2.0) - 1.0)));
        }
        else
        {
            _22661 = _4096;
        }
        float3 _22688;
        if (_3987)
        {
            _22688 = fast::normalize(transpose(float3x3(in.m_3122, in.m_3124, in.m_3126)) * _22661);
        }
        else
        {
            _22688 = _22673;
        }
        _23293 = _4110;
        _22670 = _22688;
        _22662 = _22661;
    }
    else
    {
        _23293 = float4(0.5, 0.5, 1.0, 1.0);
        _22670 = _22673;
        _22662 = _4096;
    }
    bool _4184 = _2910._m6.y > 0.5;
    float3 _22848;
    if (_4184 && _3987)
    {
        bool _6486 = (_2910._m7.y > 0.5) && (_2910._m7.y < 1.5);
        float3 _6489 = sign(_22670 + float3(9.9999999747524270787835121154785e-07));
        float3 _22794;
        if (_22693.x > 0.0)
        {
            bool3 _6495 = bool3(_6486);
            float3 _6496 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _6495);
            float3 _6499 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _6495);
            float3 _6504 = float3(_6489.x, 0.0, 0.0);
            float4 _6617 = _3378.sample(_2567, _22712, gradient2d(_22731.xy, _22731.zw));
            float3 _22744;
            if (_2910._m6.z > 0.5)
            {
                float2 _22743;
                if (_2910._m6.z > 1.5)
                {
                    _22743 = _6617.xw;
                }
                else
                {
                    _22743 = _6617.xy;
                }
                float2 _6679 = (_22743 * 2.0) - float2(1.0);
                _22744 = float3(_6679, sqrt(fast::clamp(1.0 - dot(_6679, _6679), 0.0, 1.0)));
            }
            else
            {
                _22744 = (_6617.xyz * 2.0) - float3(1.0);
            }
            float2 _6701 = _22744.xy * _2910._m4.z;
            float3 _21230 = _22744;
            _21230.x = _6701.x;
            _21230.y = _6701.y;
            float3 _6629 = float3(dot(_22670, _6496), dot(_22670, _6499), dot(_22670, _6504)) + float3(0.0, 0.0, 1.0);
            float3 _6631 = _21230 * float3(-1.0, -1.0, 1.0);
            float3 _6642 = ((_6629 * dot(_6629, _6631)) / float3(_6629.z)) - _6631;
            _22794 = (((_6496 * _6642.x) + (_6499 * _6642.y)) + (_6504 * _6642.z)) * _22693.x;
        }
        else
        {
            _22794 = float3(0.0);
        }
        float3 _22843;
        if (_22693.y > 0.0)
        {
            bool3 _6520 = bool3(_2910._m7.y > 1.5);
            float3 _6521 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _6520);
            float3 _6525 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _6520);
            float3 _6530 = float3(0.0, _6489.y, 0.0);
            float4 _6722 = _3378.sample(_2567, _22756, gradient2d(_22776.xy, _22776.zw));
            float3 _22788;
            if (_2910._m6.z > 0.5)
            {
                float2 _22787;
                if (_2910._m6.z > 1.5)
                {
                    _22787 = _6722.xw;
                }
                else
                {
                    _22787 = _6722.xy;
                }
                float2 _6784 = (_22787 * 2.0) - float2(1.0);
                _22788 = float3(_6784, sqrt(fast::clamp(1.0 - dot(_6784, _6784), 0.0, 1.0)));
            }
            else
            {
                _22788 = (_6722.xyz * 2.0) - float3(1.0);
            }
            float2 _6806 = _22788.xy * _2910._m4.z;
            float3 _21241 = _22788;
            _21241.x = _6806.x;
            _21241.y = _6806.y;
            float3 _6734 = float3(dot(_22670, _6521), dot(_22670, _6525), dot(_22670, _6530)) + float3(0.0, 0.0, 1.0);
            float3 _6736 = _21241 * float3(-1.0, -1.0, 1.0);
            float3 _6747 = ((_6734 * dot(_6734, _6736)) / float3(_6734.z)) - _6736;
            _22843 = _22794 + ((((_6521 * _6747.x) + (_6525 * _6747.y)) + (_6530 * _6747.z)) * _22693.y);
        }
        else
        {
            _22843 = _22794;
        }
        float3 _22844;
        if (_22693.z > 0.0)
        {
            bool3 _6545 = bool3(_6486);
            float3 _6546 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _6545);
            float3 _6549 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _6545);
            float3 _6554 = float3(0.0, 0.0, _6489.z);
            float4 _6827 = _3378.sample(_2567, _22803, gradient2d(_22825.xy, _22825.zw));
            float3 _22837;
            if (_2910._m6.z > 0.5)
            {
                float2 _22836;
                if (_2910._m6.z > 1.5)
                {
                    _22836 = _6827.xw;
                }
                else
                {
                    _22836 = _6827.xy;
                }
                float2 _6889 = (_22836 * 2.0) - float2(1.0);
                _22837 = float3(_6889, sqrt(fast::clamp(1.0 - dot(_6889, _6889), 0.0, 1.0)));
            }
            else
            {
                _22837 = (_6827.xyz * 2.0) - float3(1.0);
            }
            float2 _6911 = _22837.xy * _2910._m4.z;
            float3 _21252 = _22837;
            _21252.x = _6911.x;
            _21252.y = _6911.y;
            float3 _6839 = float3(dot(_22670, _6546), dot(_22670, _6549), dot(_22670, _6554)) + float3(0.0, 0.0, 1.0);
            float3 _6841 = _21252 * float3(-1.0, -1.0, 1.0);
            float3 _6852 = ((_6839 * dot(_6839, _6841)) / float3(_6839.z)) - _6841;
            _22844 = _22843 + ((((_6546 * _6852.x) + (_6549 * _6852.y)) + (_6554 * _6852.z)) * _22693.z);
        }
        else
        {
            _22844 = _22843;
        }
        float3 _6575 = cross(in.m_3122, in.m_3124);
        _22848 = fast::normalize((float3x3(cross(in.m_3124, in.m_3126), cross(in.m_3126, in.m_3122), _6575) * _22844) * ((dot(_6575, in.m_3126) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _22849;
        if (_4184)
        {
            float3 _4205 = in.m_2986.xyz - (_22662 * dot(_22662, in.m_2986.xyz));
            float3 _22850;
            if (dot(_4205, _4205) > 9.9999999600419720025001879548654e-13)
            {
                float3 _4213 = fast::normalize(_4205);
                float4 _4228 = _3378.sample(_2567, _3983);
                float3 _22665;
                if (_2910._m6.z > 0.5)
                {
                    float2 _22664;
                    if (_2910._m6.z > 1.5)
                    {
                        _22664 = _4228.xw;
                    }
                    else
                    {
                        _22664 = _4228.xy;
                    }
                    float2 _4249 = (_22664 * 2.0) - float2(1.0);
                    _22665 = float3(_4249, sqrt(fast::clamp(1.0 - dot(_4249, _4249), 0.0, 1.0)));
                }
                else
                {
                    _22665 = (_4228.xyz * 2.0) - float3(1.0);
                }
                float2 _4271 = _22665.xy * _2910._m4.z;
                _22850 = fast::normalize(((_4213 * _4271.x) + ((cross(_22662, _4213) * ((in.m_2986.w < 0.0) ? (-1.0) : 1.0)) * _4271.y)) + (_22662 * _22665.z));
            }
            else
            {
                _22850 = _22662;
            }
            _22849 = _22850;
        }
        else
        {
            _22849 = _22662;
        }
        _22848 = _22849;
    }
    bool _4294 = _2910._m5.w > 0.5;
    float _22845;
    if (_4294)
    {
        _22845 = fast::clamp(_2910._m1.z, 0.0, 1.0);
    }
    else
    {
        _22845 = 0.0;
    }
    bool _4312;
    if (_4294)
    {
        _4312 = !gl_FrontFacing;
    }
    else
    {
        _4312 = _4294;
    }
    float3 _23525;
    if (_4312 && (_22845 <= 0.0))
    {
        _23525 = -_22848;
    }
    else
    {
        _23525 = _22848;
    }
    float3 _4324 = fast::normalize(_317._m4.xyz);
    float3 _4330 = _317._m6.xyz - in.m_3602;
    float3 _4331 = fast::normalize(_4330);
    float3 _4336 = fast::normalize(_4324 + _4331);
    float3 _4342 = _4096 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _4347 = in.m_4344.x > 0.5;
    float3 _23506;
    float _23572;
    if ((_317._m5.w > 0.5) && _4347)
    {
        float _22906;
        float3 _22907;
        do
        {
            int _6937 = int(_317._m21.x);
            float _6945 = dot(_317._m20.xyz, in.m_3602) + _317._m20.w;
            int _22851;
            _22851 = 0;
            for (;;)
            {
                bool _6951 = _22851 < (_6937 - 1);
                bool _6959;
                if (_6951)
                {
                    _6959 = _6945 > _317._m16[_22851];
                }
                else
                {
                    _6959 = _6951;
                }
                if (_6959)
                {
                    _22851++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6945 > _317._m16[_22851])
            {
                _22907 = float3(1.0);
                _22906 = 1.0;
                break;
            }
            float _22864;
            do
            {
                float4 _7061 = _317._m14[_22851] * float4(in.m_3602 + (_4342 * _317._m18[_22851]), 1.0);
                float _7064 = _7061.x;
                bool _7065 = _7064 < 0.0;
                bool _7072;
                if (!_7065)
                {
                    _7072 = _7064 > 1.0;
                }
                else
                {
                    _7072 = _7065;
                }
                bool _7079;
                if (!_7072)
                {
                    _7079 = _7061.y < 0.0;
                }
                else
                {
                    _7079 = _7072;
                }
                bool _7086;
                if (!_7079)
                {
                    _7086 = _7061.y > 1.0;
                }
                else
                {
                    _7086 = _7079;
                }
                if (_7086)
                {
                    _22864 = 1.0;
                    break;
                }
                float2 _7099 = float2(float(_22851 & 1), float(_22851 >> 1)) * _317._m23.xy;
                float _7106 = fast::min(_7061.z, 1.0) - _317._m19[_22851];
                float2 _7125 = _317._m22.xy * 0.5;
                float2 _7130 = _7099 + (_7061.xy * _317._m23.xy);
                float4 _7143 = float4(_7099 + _7125, (_7099 + _317._m23.xy) - _7125);
                float _22863;
                do
                {
                    int _7169 = int(_317._m22.z);
                    if (_7169 <= 0)
                    {
                        _22863 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7130, _7143.xy, _7143.zw), _7106).xy, _7106);
                        break;
                    }
                    float2 _7192 = (_7130 / _317._m22.xy) + float2(0.5);
                    float2 _7193 = floor(_7192);
                    float2 _7198 = _7192 - _7193;
                    float2 _7201 = _7193 - float2(0.5);
                    bool _7205 = _7169 == 1;
                    spvUnsafeArray<float2, 3> _7153;
                    spvUnsafeArray<float2, 3> _7154;
                    if (_7205)
                    {
                        float2 _7208 = _7198 * 2.0;
                        _7153[0] = float2(3.0) - _7208;
                        _7153[1] = float2(1.0) + _7208;
                        _7154[0] = ((float2(2.0) - _7198) / _7153[0]) - float2(1.0);
                        _7154[1] = (_7198 / _7153[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _7235 = _7198 * 3.0;
                        _7153[0] = float2(4.0) - _7235;
                        _7153[1] = float2(7.0);
                        _7153[2] = float2(1.0) + _7235;
                        _7154[0] = ((float2(3.0) - (_7198 * 2.0)) / _7153[0]) - float2(2.0);
                        _7154[1] = (float2(3.0) + _7198) / _7153[1];
                        _7154[2] = (_7198 / _7153[2]) + float2(2.0);
                    }
                    int _24802 = _7205 ? 2 : 3;
                    int _22853;
                    float _22856;
                    _22856 = 0.0;
                    _22853 = 0;
                    float _22862;
                    for (; _22853 < _24802; _22856 = _22862, _22853++)
                    {
                        _22862 = _22856;
                        for (int _22859 = 0; _22859 < _24802; )
                        {
                            _22862 += ((_7153[_22859].x * _7153[_22853].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7201 + float2(_7154[_22859].x, _7154[_22853].y)), _7143.xy, _7143.zw), _7106).xy, _7106));
                            _22859++;
                            continue;
                        }
                    }
                    _22863 = _22856 * (_7205 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _22864 = _22863;
                break;
            } while(false);
            float3 _22901;
            float _22904;
            if (_6945 > _317._m17[_22851])
            {
                float _6999 = (_6945 - _317._m17[_22851]) / (_317._m16[_22851] - _317._m17[_22851]);
                int _7001 = _22851 + 1;
                float3 _22902;
                float _22905;
                if (_7001 < _6937)
                {
                    float _22884;
                    do
                    {
                        float4 _7348 = _317._m14[_7001] * float4(in.m_3602 + (_4342 * _317._m18[_7001]), 1.0);
                        float _7351 = _7348.x;
                        bool _7352 = _7351 < 0.0;
                        bool _7359;
                        if (!_7352)
                        {
                            _7359 = _7351 > 1.0;
                        }
                        else
                        {
                            _7359 = _7352;
                        }
                        bool _7366;
                        if (!_7359)
                        {
                            _7366 = _7348.y < 0.0;
                        }
                        else
                        {
                            _7366 = _7359;
                        }
                        bool _7373;
                        if (!_7366)
                        {
                            _7373 = _7348.y > 1.0;
                        }
                        else
                        {
                            _7373 = _7366;
                        }
                        if (_7373)
                        {
                            _22884 = 1.0;
                            break;
                        }
                        float2 _7386 = float2(float(_7001 & 1), float(_7001 >> 1)) * _317._m23.xy;
                        float _7393 = fast::min(_7348.z, 1.0) - _317._m19[_7001];
                        float2 _7412 = _317._m22.xy * 0.5;
                        float2 _7417 = _7386 + (_7348.xy * _317._m23.xy);
                        float4 _7430 = float4(_7386 + _7412, (_7386 + _317._m23.xy) - _7412);
                        float _22883;
                        do
                        {
                            int _7456 = int(_317._m22.z);
                            if (_7456 <= 0)
                            {
                                _22883 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_7417, _7430.xy, _7430.zw), _7393).xy, _7393);
                                break;
                            }
                            float2 _7479 = (_7417 / _317._m22.xy) + float2(0.5);
                            float2 _7480 = floor(_7479);
                            float2 _7485 = _7479 - _7480;
                            float2 _7488 = _7480 - float2(0.5);
                            bool _7492 = _7456 == 1;
                            spvUnsafeArray<float2, 3> _7440;
                            spvUnsafeArray<float2, 3> _7441;
                            if (_7492)
                            {
                                float2 _7495 = _7485 * 2.0;
                                _7440[0] = float2(3.0) - _7495;
                                _7440[1] = float2(1.0) + _7495;
                                _7441[0] = ((float2(2.0) - _7485) / _7440[0]) - float2(1.0);
                                _7441[1] = (_7485 / _7440[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7522 = _7485 * 3.0;
                                _7440[0] = float2(4.0) - _7522;
                                _7440[1] = float2(7.0);
                                _7440[2] = float2(1.0) + _7522;
                                _7441[0] = ((float2(3.0) - (_7485 * 2.0)) / _7440[0]) - float2(2.0);
                                _7441[1] = (float2(3.0) + _7485) / _7440[1];
                                _7441[2] = (_7485 / _7440[2]) + float2(2.0);
                            }
                            int _24804 = _7492 ? 2 : 3;
                            int _22873;
                            float _22876;
                            _22876 = 0.0;
                            _22873 = 0;
                            float _22882;
                            for (; _22873 < _24804; _22876 = _22882, _22873++)
                            {
                                _22882 = _22876;
                                for (int _22879 = 0; _22879 < _24804; )
                                {
                                    _22882 += ((_7440[_22879].x * _7440[_22873].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_7488 + float2(_7441[_22879].x, _7441[_22873].y)), _7430.xy, _7430.zw), _7393).xy, _7393));
                                    _22879++;
                                    continue;
                                }
                            }
                            _22883 = _22876 * (_7492 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _22884 = _22883;
                        break;
                    } while(false);
                    _22905 = mix(_22864, _22884, _6999);
                    _22902 = mix(_691[_22851], _691[_7001], float3(_6999));
                }
                else
                {
                    _22905 = mix(_22864, 1.0, _6999);
                    _22902 = _691[_22851];
                }
                _22904 = _22905;
                _22901 = _22902;
            }
            else
            {
                _22904 = _22864;
                _22901 = _691[_22851];
            }
            _22907 = select(float3(1.0), _22901, bool3(_317._m22.w > 0.5));
            _22906 = _22904;
            break;
        } while(false);
        _23572 = _22906;
        _23506 = _22940 * _22907;
    }
    else
    {
        _23572 = 1.0;
        _23506 = _22940;
    }
    float3 _4373 = _317._m5.xyz * _317._m4.w;
    bool _4377 = _2910._m6.w > 0.5;
    float _23240;
    if (_4377)
    {
        _23240 = 1.0;
    }
    else
    {
        float4 _23239;
        if (_3987)
        {
            float4 _23163;
            if (_22693.x > 0.0)
            {
                _23163 = _3916.sample(_2567, _22712, gradient2d(_22731.xy, _22731.zw)) * _22693.x;
            }
            else
            {
                _23163 = float4(0.0);
            }
            float4 _23237;
            if (_22693.y > 0.0)
            {
                _23237 = _23163 + (_3916.sample(_2567, _22756, gradient2d(_22776.xy, _22776.zw)) * _22693.y);
            }
            else
            {
                _23237 = _23163;
            }
            float4 _23238;
            if (_22693.z > 0.0)
            {
                _23238 = _23237 + (_3916.sample(_2567, _22803, gradient2d(_22825.xy, _22825.zw)) * _22693.z);
            }
            else
            {
                _23238 = _23237;
            }
            _23239 = _23238;
        }
        else
        {
            _23239 = _3916.sample(_2567, _3983);
        }
        _23240 = 1.0 + (_2910._m4.w * (_23239.x - 1.0));
    }
    float _23332;
    if (_4100)
    {
        float4 _23279;
        if (_3987)
        {
            float4 _23265;
            if (_22693.x > 0.0)
            {
                _23265 = _4410.sample(_2567, _22712, gradient2d(_22731.xy, _22731.zw)) * _22693.x;
            }
            else
            {
                _23265 = float4(0.0);
            }
            float4 _23277;
            if (_22693.y > 0.0)
            {
                _23277 = _23265 + (_4410.sample(_2567, _22756, gradient2d(_22776.xy, _22776.zw)) * _22693.y);
            }
            else
            {
                _23277 = _23265;
            }
            float4 _23278;
            if (_22693.z > 0.0)
            {
                _23278 = _23277 + (_4410.sample(_2567, _22803, gradient2d(_22825.xy, _22825.zw)) * _22693.z);
            }
            else
            {
                _23278 = _23277;
            }
            _23279 = _23278;
        }
        else
        {
            _23279 = _4410.sample(_2567, _3983);
        }
        _23332 = (1.0 + (_2910._m4.w * (_23279.x - 1.0))) * _23293.w;
    }
    else
    {
        _23332 = _23240;
    }
    float _4429 = abs(in.m_2986.w);
    float _23674;
    if (_4429 > 0.0)
    {
        _23674 = _23332 * fast::min(_4429, 1.0);
    }
    else
    {
        _23674 = _23332;
    }
    float3 _24227;
    if (!_4294)
    {
        float _4445 = dot(_23525, _4324);
        bool _4470 = _317._m29.x > 0.5;
        float3 _24202;
        if (_4470)
        {
            float _7795 = (_317._m29.z * _23525.x) - (_317._m29.w * _23525.z);
            float _7808 = (_317._m29.w * _23525.x) + (_317._m29.z * _23525.z);
            float _7826 = 1.09254801273345947265625 * _7795;
            spvUnsafeArray<float, 9> _21129 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23525.y, 0.48860299587249755859375 * _7808, 0.48860299587249755859375 * _7795, _7826 * _23525.y, (1.09254801273345947265625 * _23525.y) * _7808, 0.3153919875621795654296875 * (((3.0 * _7808) * _7808) - 1.0), _7826 * _7808, 0.546274006366729736328125 * ((_7795 * _7795) - (_23525.y * _23525.y)) });
            spvUnsafeArray<float, 9> _7740 = _21129;
            float3 _24201;
            _24201 = float3(0.0);
            for (int _24200 = 0; _24200 < 9; )
            {
                _24201 += (_2565.read(uint2((int2(496, 256) + int2(_24200, 0))), 0).xyz * _7740[_24200]);
                _24200++;
                continue;
            }
            _24202 = fast::max(_24201, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24202 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23525.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _4495 = (_23506 * ((_24202 * _23674) + ((_4373 * fast::max(_4445, 0.0)) * _23572))) + ((_4373 * ((powr(fast::max(dot(_23525, _4336), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4445))) * _23572);
        float3 _24229;
        if (_317._m34.y > 0.5)
        {
            float3 _24213;
            if (_4470)
            {
                float _7941 = (_317._m29.z * _23525.x) - (_317._m29.w * _23525.z);
                float _7954 = (_317._m29.w * _23525.x) + (_317._m29.z * _23525.z);
                float _7972 = 1.09254801273345947265625 * _7941;
                spvUnsafeArray<float, 9> _21110 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23525.y, 0.48860299587249755859375 * _7954, 0.48860299587249755859375 * _7941, _7972 * _23525.y, (1.09254801273345947265625 * _23525.y) * _7954, 0.3153919875621795654296875 * (((3.0 * _7954) * _7954) - 1.0), _7972 * _7954, 0.546274006366729736328125 * ((_7941 * _7941) - (_23525.y * _23525.y)) });
                spvUnsafeArray<float, 9> _7886 = _21110;
                float3 _24212;
                _24212 = float3(0.0);
                for (int _24211 = 0; _24211 < 9; )
                {
                    _24212 += (_2565.read(uint2((int2(496, 256) + int2(_24211, 0))), 0).xyz * _7886[_24211]);
                    _24211++;
                    continue;
                }
                _24213 = fast::max(_24212, float3(0.0)) * _317._m29.y;
            }
            else
            {
                _24213 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23525.y * 0.5) + 0.5)) * _317._m8.w;
            }
            int _8149 = int(_317._m34.y);
            int _8152 = int(_317._m34.x);
            float3 _24219;
            _24219 = _24213;
            float3 _24669;
            for (int _24218 = 0; _24218 < _8149; _24219 = _24669, _24218++)
            {
                int _8164 = 8 * (_8152 + _24218);
                float4 _8373 = as_type<float4>(_1315._m0[_8164 + 3]);
                float4 _8417 = as_type<float4>(_1315._m0[_8164]);
                float4 _8423 = as_type<float4>(_1315._m0[_8164 + 1]);
                float4 _8429 = as_type<float4>(_1315._m0[_8164 + 2]);
                float3 _8391 = _8417.xyz;
                float _8395 = _8417.w;
                float3 _8398 = _8423.xyz;
                float _8402 = _8423.w;
                float3 _8405 = _8429.xyz;
                float _8409 = _8429.w;
                float3 _8411 = float3(dot(_8391, in.m_3602) + _8395, dot(_8398, in.m_3602) + _8402, dot(_8405, in.m_3602) + _8409);
                float3 _8173 = _8373.xyz;
                float _8175 = _8373.w;
                float _24632;
                do
                {
                    float3 _8441 = _8173 - abs(_8411);
                    float _8449 = fast::min(_8441.x, fast::min(_8441.y, _8441.z));
                    if (_8449 <= 0.0)
                    {
                        _24632 = 0.0;
                        break;
                    }
                    if (_8175 <= 0.0)
                    {
                        _24632 = 1.0;
                        break;
                    }
                    float _8461 = fast::min(_8449 / _8175, 1.0);
                    _24632 = (_8461 * _8461) * (3.0 - (2.0 * _8461));
                    break;
                } while(false);
                if (_24632 <= 0.0)
                {
                    _24669 = _24219;
                    continue;
                }
                float3 _8184 = as_type<float4>(_1315._m0[_8164 + 4]).xyz;
                float4 _8482 = as_type<float4>(_1315._m0[_8164 + 5]);
                int _8488 = int(((device uint*)&_1315._m0[_8164 + 6])[0u]);
                float _8498 = dot(_8391, _23525);
                float _8504 = dot(_8398, _23525);
                float _8510 = dot(_8405, _23525);
                float3 _8511 = float3(_8498, _8504, _8510);
                float3 _8204 = (in.m_3602 + (_23525 * _8482.x)) + (_4331 * _8482.y);
                float3 _8223 = fast::clamp((((float3(dot(_8391, _8204) + _8395, dot(_8398, _8204) + _8402, dot(_8405, _8204) + _8409) + _8173) / fast::max(_8173 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _8184) - float3(0.5), float3(0.0), _8184 - float3(1.0));
                int3 _8225 = int3(_8184);
                int3 _8232 = min(int3(_8223), max((_8225 - int3(2)), int3(0)));
                float3 _8236 = _8223 - float3(_8232);
                float _8591 = 0.48860299587249755859375 * _8504;
                float _8594 = 0.48860299587249755859375 * _8510;
                float _8597 = 0.48860299587249755859375 * _8498;
                float _8602 = 1.09254801273345947265625 * _8498;
                float _8605 = _8602 * _8504;
                float _8611 = (1.09254801273345947265625 * _8504) * _8510;
                float _8619 = 0.3153919875621795654296875 * (((3.0 * _8510) * _8510) - 1.0);
                float _8625 = _8602 * _8510;
                float _8639 = 0.546274006366729736328125 * ((_8498 * _8498) - (_8504 * _8504));
                int3 _8658 = _8225 - int3(1);
                int3 _8659 = min(_8232, _8658);
                int _8664 = _8225.x;
                int _8668 = _8225.y;
                int _8676 = _8488 + ((_8659.x + (_8664 * (_8659.y + (_8668 * _8659.z)))) * 4);
                float3 _8679 = float3(1.0) - _8236;
                float3 _8697 = (((((float3(_8659) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _8707 = dot(_8697 * rsqrt(fast::max(dot(_8697, _8697), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                float _8710 = _8679.x;
                float _8712 = _8679.y;
                float _8713 = _8710 * _8712;
                float _8715 = _8679.z;
                int _8739 = _8676 + 3;
                float _8725 = ((_8713 * _8715) * ((0.25 * (_8707 * _8707)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_8739])[1u])).y > 0.5);
                int _8769 = _8676 + 1;
                int _8773 = _8676 + 2;
                float2 _8785 = float2(as_type<half2>(_1315._m0[_8676].y));
                float2 _8794 = float2(as_type<half2>(_1315._m0[_8769].x));
                float2 _8803 = float2(as_type<half2>(_1315._m0[_8769].w));
                float2 _8812 = float2(as_type<half2>(_1315._m0[_8773].z));
                float3 _8900 = (((((((float3(float2(as_type<half2>(_1315._m0[_8676].x)), _8785.x) * 0.2820949852466583251953125) + (float3(_8785.y, float2(as_type<half2>(_1315._m0[_8676].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_8676].w)), _8794.x) * _8594)) + (float3(_8794.y, float2(as_type<half2>(_1315._m0[_8769].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_8769].z)), _8803.x) * _8605)) + (float3(_8803.y, float2(as_type<half2>(_1315._m0[_8773].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_8773].y)), _8812.x) * _8619)) + (float3(_8812.y, float2(as_type<half2>(_1315._m0[_8773].w))) * _8625);
                int3 _8928 = min((_8232 + int3(1, 0, 0)), _8658);
                int _8945 = _8488 + ((_8928.x + (_8664 * (_8928.y + (_8668 * _8928.z)))) * 4);
                float3 _8966 = (((((float3(_8928) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _8976 = dot(_8966 * rsqrt(fast::max(dot(_8966, _8966), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                float _8982 = _8236.x * _8712;
                int _9008 = _8945 + 3;
                float _8994 = ((_8982 * _8715) * ((0.25 * (_8976 * _8976)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9008])[1u])).y > 0.5);
                int _9038 = _8945 + 1;
                int _9042 = _8945 + 2;
                float2 _9054 = float2(as_type<half2>(_1315._m0[_8945].y));
                float2 _9063 = float2(as_type<half2>(_1315._m0[_9038].x));
                float2 _9072 = float2(as_type<half2>(_1315._m0[_9038].w));
                float2 _9081 = float2(as_type<half2>(_1315._m0[_9042].z));
                float3 _9169 = (((((((float3(float2(as_type<half2>(_1315._m0[_8945].x)), _9054.x) * 0.2820949852466583251953125) + (float3(_9054.y, float2(as_type<half2>(_1315._m0[_8945].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_8945].w)), _9063.x) * _8594)) + (float3(_9063.y, float2(as_type<half2>(_1315._m0[_9038].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_9038].z)), _9072.x) * _8605)) + (float3(_9072.y, float2(as_type<half2>(_1315._m0[_9042].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_9042].y)), _9081.x) * _8619)) + (float3(_9081.y, float2(as_type<half2>(_1315._m0[_9042].w))) * _8625);
                int3 _9197 = min((_8232 + int3(0, 1, 0)), _8658);
                int _9214 = _8488 + ((_9197.x + (_8664 * (_9197.y + (_8668 * _9197.z)))) * 4);
                float3 _9235 = (((((float3(_9197) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _9245 = dot(_9235 * rsqrt(fast::max(dot(_9235, _9235), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                float _9251 = _8710 * _8236.y;
                int _9277 = _9214 + 3;
                float _9263 = ((_9251 * _8715) * ((0.25 * (_9245 * _9245)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9277])[1u])).y > 0.5);
                int _9307 = _9214 + 1;
                int _9311 = _9214 + 2;
                float2 _9323 = float2(as_type<half2>(_1315._m0[_9214].y));
                float2 _9332 = float2(as_type<half2>(_1315._m0[_9307].x));
                float2 _9341 = float2(as_type<half2>(_1315._m0[_9307].w));
                float2 _9350 = float2(as_type<half2>(_1315._m0[_9311].z));
                float3 _9438 = (((((((float3(float2(as_type<half2>(_1315._m0[_9214].x)), _9323.x) * 0.2820949852466583251953125) + (float3(_9323.y, float2(as_type<half2>(_1315._m0[_9214].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_9214].w)), _9332.x) * _8594)) + (float3(_9332.y, float2(as_type<half2>(_1315._m0[_9307].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_9307].z)), _9341.x) * _8605)) + (float3(_9341.y, float2(as_type<half2>(_1315._m0[_9311].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_9311].y)), _9350.x) * _8619)) + (float3(_9350.y, float2(as_type<half2>(_1315._m0[_9311].w))) * _8625);
                int3 _9466 = min((_8232 + int3(1, 1, 0)), _8658);
                int _9483 = _8488 + ((_9466.x + (_8664 * (_9466.y + (_8668 * _9466.z)))) * 4);
                float3 _9504 = (((((float3(_9466) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _9514 = dot(_9504 * rsqrt(fast::max(dot(_9504, _9504), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                float _9520 = _8236.x * _8236.y;
                int _9546 = _9483 + 3;
                float _9532 = ((_9520 * _8715) * ((0.25 * (_9514 * _9514)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9546])[1u])).y > 0.5);
                int _9576 = _9483 + 1;
                int _9580 = _9483 + 2;
                float2 _9592 = float2(as_type<half2>(_1315._m0[_9483].y));
                float2 _9601 = float2(as_type<half2>(_1315._m0[_9576].x));
                float2 _9610 = float2(as_type<half2>(_1315._m0[_9576].w));
                float2 _9619 = float2(as_type<half2>(_1315._m0[_9580].z));
                float3 _9707 = (((((((float3(float2(as_type<half2>(_1315._m0[_9483].x)), _9592.x) * 0.2820949852466583251953125) + (float3(_9592.y, float2(as_type<half2>(_1315._m0[_9483].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_9483].w)), _9601.x) * _8594)) + (float3(_9601.y, float2(as_type<half2>(_1315._m0[_9576].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_9576].z)), _9610.x) * _8605)) + (float3(_9610.y, float2(as_type<half2>(_1315._m0[_9580].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_9580].y)), _9619.x) * _8619)) + (float3(_9619.y, float2(as_type<half2>(_1315._m0[_9580].w))) * _8625);
                int3 _9735 = min((_8232 + int3(0, 0, 1)), _8658);
                int _9752 = _8488 + ((_9735.x + (_8664 * (_9735.y + (_8668 * _9735.z)))) * 4);
                float3 _9773 = (((((float3(_9735) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _9783 = dot(_9773 * rsqrt(fast::max(dot(_9773, _9773), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                int _9815 = _9752 + 3;
                float _9801 = ((_8713 * _8236.z) * ((0.25 * (_9783 * _9783)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_9815])[1u])).y > 0.5);
                int _9845 = _9752 + 1;
                int _9849 = _9752 + 2;
                float2 _9861 = float2(as_type<half2>(_1315._m0[_9752].y));
                float2 _9870 = float2(as_type<half2>(_1315._m0[_9845].x));
                float2 _9879 = float2(as_type<half2>(_1315._m0[_9845].w));
                float2 _9888 = float2(as_type<half2>(_1315._m0[_9849].z));
                float3 _9976 = (((((((float3(float2(as_type<half2>(_1315._m0[_9752].x)), _9861.x) * 0.2820949852466583251953125) + (float3(_9861.y, float2(as_type<half2>(_1315._m0[_9752].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_9752].w)), _9870.x) * _8594)) + (float3(_9870.y, float2(as_type<half2>(_1315._m0[_9845].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_9845].z)), _9879.x) * _8605)) + (float3(_9879.y, float2(as_type<half2>(_1315._m0[_9849].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_9849].y)), _9888.x) * _8619)) + (float3(_9888.y, float2(as_type<half2>(_1315._m0[_9849].w))) * _8625);
                float4 _8303 = (((float4((_8900 + (float3(float2(as_type<half2>(_1315._m0[_8739].x)), float2(as_type<half2>(_1315._m0[_8739].y)).x) * _8639)) * _8725, _8725) + float4((_9169 + (float3(float2(as_type<half2>(_1315._m0[_9008].x)), float2(as_type<half2>(_1315._m0[_9008].y)).x) * _8639)) * _8994, _8994)) + float4((_9438 + (float3(float2(as_type<half2>(_1315._m0[_9277].x)), float2(as_type<half2>(_1315._m0[_9277].y)).x) * _8639)) * _9263, _9263)) + float4((_9707 + (float3(float2(as_type<half2>(_1315._m0[_9546].x)), float2(as_type<half2>(_1315._m0[_9546].y)).x) * _8639)) * _9532, _9532)) + float4((_9976 + (float3(float2(as_type<half2>(_1315._m0[_9815].x)), float2(as_type<half2>(_1315._m0[_9815].y)).x) * _8639)) * _9801, _9801);
                int3 _10004 = min((_8232 + int3(1, 0, 1)), _8658);
                int _10021 = _8488 + ((_10004.x + (_8664 * (_10004.y + (_8668 * _10004.z)))) * 4);
                float3 _10042 = (((((float3(_10004) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _10052 = dot(_10042 * rsqrt(fast::max(dot(_10042, _10042), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                int _10084 = _10021 + 3;
                float _10070 = ((_8982 * _8236.z) * ((0.25 * (_10052 * _10052)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10084])[1u])).y > 0.5);
                int _10114 = _10021 + 1;
                int _10118 = _10021 + 2;
                float2 _10130 = float2(as_type<half2>(_1315._m0[_10021].y));
                float2 _10139 = float2(as_type<half2>(_1315._m0[_10114].x));
                float2 _10148 = float2(as_type<half2>(_1315._m0[_10114].w));
                float2 _10157 = float2(as_type<half2>(_1315._m0[_10118].z));
                float3 _10245 = (((((((float3(float2(as_type<half2>(_1315._m0[_10021].x)), _10130.x) * 0.2820949852466583251953125) + (float3(_10130.y, float2(as_type<half2>(_1315._m0[_10021].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_10021].w)), _10139.x) * _8594)) + (float3(_10139.y, float2(as_type<half2>(_1315._m0[_10114].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_10114].z)), _10148.x) * _8605)) + (float3(_10148.y, float2(as_type<half2>(_1315._m0[_10118].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_10118].y)), _10157.x) * _8619)) + (float3(_10157.y, float2(as_type<half2>(_1315._m0[_10118].w))) * _8625);
                int3 _10273 = min((_8232 + int3(0, 1, 1)), _8658);
                int _10290 = _8488 + ((_10273.x + (_8664 * (_10273.y + (_8668 * _10273.z)))) * 4);
                float3 _10311 = (((((float3(_10273) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _10321 = dot(_10311 * rsqrt(fast::max(dot(_10311, _10311), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                int _10353 = _10290 + 3;
                float _10339 = ((_9251 * _8236.z) * ((0.25 * (_10321 * _10321)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10353])[1u])).y > 0.5);
                int _10383 = _10290 + 1;
                int _10387 = _10290 + 2;
                float2 _10399 = float2(as_type<half2>(_1315._m0[_10290].y));
                float2 _10408 = float2(as_type<half2>(_1315._m0[_10383].x));
                float2 _10417 = float2(as_type<half2>(_1315._m0[_10383].w));
                float2 _10426 = float2(as_type<half2>(_1315._m0[_10387].z));
                float3 _10514 = (((((((float3(float2(as_type<half2>(_1315._m0[_10290].x)), _10399.x) * 0.2820949852466583251953125) + (float3(_10399.y, float2(as_type<half2>(_1315._m0[_10290].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_10290].w)), _10408.x) * _8594)) + (float3(_10408.y, float2(as_type<half2>(_1315._m0[_10383].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_10383].z)), _10417.x) * _8605)) + (float3(_10417.y, float2(as_type<half2>(_1315._m0[_10387].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_10387].y)), _10426.x) * _8619)) + (float3(_10426.y, float2(as_type<half2>(_1315._m0[_10387].w))) * _8625);
                int3 _10542 = min((_8232 + int3(1)), _8658);
                int _10559 = _8488 + ((_10542.x + (_8664 * (_10542.y + (_8668 * _10542.z)))) * 4);
                float3 _10580 = (((((float3(_10542) + float3(0.5)) / _8184) * _8173) * 2.0) - _8173) - _8411;
                float _10590 = dot(_10580 * rsqrt(fast::max(dot(_10580, _10580), 1.0000000133514319600180897396058e-10)), _8511) + 1.0;
                int _10622 = _10559 + 3;
                float _10608 = ((_9520 * _8236.z) * ((0.25 * (_10590 * _10590)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_10622])[1u])).y > 0.5);
                int _10652 = _10559 + 1;
                int _10656 = _10559 + 2;
                float2 _10668 = float2(as_type<half2>(_1315._m0[_10559].y));
                float2 _10677 = float2(as_type<half2>(_1315._m0[_10652].x));
                float2 _10686 = float2(as_type<half2>(_1315._m0[_10652].w));
                float2 _10695 = float2(as_type<half2>(_1315._m0[_10656].z));
                float3 _10783 = (((((((float3(float2(as_type<half2>(_1315._m0[_10559].x)), _10668.x) * 0.2820949852466583251953125) + (float3(_10668.y, float2(as_type<half2>(_1315._m0[_10559].z))) * _8591)) + (float3(float2(as_type<half2>(_1315._m0[_10559].w)), _10677.x) * _8594)) + (float3(_10677.y, float2(as_type<half2>(_1315._m0[_10652].y))) * _8597)) + (float3(float2(as_type<half2>(_1315._m0[_10652].z)), _10686.x) * _8605)) + (float3(_10686.y, float2(as_type<half2>(_1315._m0[_10656].x))) * _8611)) + (float3(float2(as_type<half2>(_1315._m0[_10656].y)), _10695.x) * _8619)) + (float3(_10695.y, float2(as_type<half2>(_1315._m0[_10656].w))) * _8625);
                float4 _8342 = ((_8303 + float4((_10245 + (float3(float2(as_type<half2>(_1315._m0[_10084].x)), float2(as_type<half2>(_1315._m0[_10084].y)).x) * _8639)) * _10070, _10070)) + float4((_10514 + (float3(float2(as_type<half2>(_1315._m0[_10353].x)), float2(as_type<half2>(_1315._m0[_10353].y)).x) * _8639)) * _10339, _10339)) + float4((_10783 + (float3(float2(as_type<half2>(_1315._m0[_10622].x)), float2(as_type<half2>(_1315._m0[_10622].y)).x) * _8639)) * _10608, _10608);
                float _8346 = _8342.w;
                float3 _24670;
                if (_8346 > 9.9999997473787516355514526367188e-06)
                {
                    _24670 = mix(_24219, (fast::max(_8342.xyz, float3(0.0)) / float3(_8346)) * _8482.z, float3(_24632));
                }
                else
                {
                    _24670 = _24219;
                }
                _24669 = _24670;
            }
            _24229 = _4495 + ((_23506 * (_24219 - _24213)) * _23674);
        }
        else
        {
            _24229 = _4495;
        }
        float3 _24228;
        if (_317._m13.w > 0.5)
        {
            float2 _10821 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _10849 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _10821.y) * _317._m13.x) + _10821.x);
            uint _10851 = _10849 >> uint(2);
            uint _10853 = _10849 & 3u;
            uint _10857 = _3731._m0[_10851][_10853] & 65535u;
            uint _10859 = _3731._m0[_10851][_10853] >> uint(16);
            float3 _24230;
            _24230 = _24229;
            float3 _4612;
            spvUnsafeArray<float2, 3> _11267;
            spvUnsafeArray<float2, 3> _11268;
            spvUnsafeArray<float2, 3> _11480;
            spvUnsafeArray<float2, 3> _11481;
            for (uint _24226 = _10857; _24226 < (_10857 + _10859); _24230 = _4612, _24226++)
            {
                uint _10865 = _24226 / 3u;
                uint _10878 = (_3752._m0[_10865 >> uint(2)][_10865 & 3u] >> ((_24226 - (_10865 * 3u)) * 10u)) & 1023u;
                float3 _10895 = _3595._m0[_10878].xyz - in.m_3602;
                float _10898 = dot(_10895, _10895);
                float _10902 = _10898 * _3595._m0[_10878].w;
                float _10907 = fast::clamp(1.0 - (_10902 * _10902), 0.0, 1.0);
                float3 _10912 = _10895 * rsqrt(fast::max(_10898, 9.9999999392252902907785028219223e-09));
                float _10930 = fast::clamp((dot(-_10912, _3637._m0[_10878].xyz) * _3629._m0[_10878].w) + _3637._m0[_10878].w, 0.0, 1.0);
                float3 _10943 = _3629._m0[_10878].xyz * ((((_10907 * _10907) * _10930) * _10930) / fast::max(_10898, 9.9999997473787516355514526367188e-05));
                float3 _24597;
                if (_4347)
                {
                    float _24546;
                    do
                    {
                        uint _10979 = uint(_317._m21.z);
                        if (_10878 < _10979)
                        {
                            float _11001 = _317._m26[_10878].z * fast::max((_317._m15[_10878] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _11025 = _317._m15[_10878] * float4((in.m_3602 + (_4342 * (_11001 * _317._m25.x))) + (_10912 * (_11001 * _317._m25.y)), 1.0);
                            float _11027 = _11025.w;
                            if (_11027 <= 0.0)
                            {
                                _24546 = 1.0;
                                break;
                            }
                            float3 _11036 = _11025.xyz / float3(_11027);
                            float _11038 = _11036.x;
                            bool _11039 = _11038 < 0.0;
                            bool _11046;
                            if (!_11039)
                            {
                                _11046 = _11038 > 1.0;
                            }
                            else
                            {
                                _11046 = _11039;
                            }
                            bool _11053;
                            if (!_11046)
                            {
                                _11053 = _11036.y < 0.0;
                            }
                            else
                            {
                                _11053 = _11046;
                            }
                            bool _11060;
                            if (!_11053)
                            {
                                _11060 = _11036.y > 1.0;
                            }
                            else
                            {
                                _11060 = _11053;
                            }
                            bool _11067;
                            if (!_11060)
                            {
                                _11067 = _11036.z > 1.0;
                            }
                            else
                            {
                                _11067 = _11060;
                            }
                            if (_11067)
                            {
                                _24546 = 1.0;
                                break;
                            }
                            float _11073 = _11036.z;
                            float2 _11239 = _317._m22.xy * 0.5;
                            float2 _11244 = _317._m26[_10878].xy + (_11036.xy * _317._m23.zw);
                            float4 _11257 = float4(_317._m26[_10878].xy + _11239, (_317._m26[_10878].xy + _317._m23.zw) - _11239);
                            float _24545;
                            do
                            {
                                int _11283 = int(_317._m22.z);
                                if (_11283 <= 0)
                                {
                                    float2 _11293 = fast::clamp(_11244, _11257.xy, _11257.zw);
                                    _24545 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_11293, _11073).xy, _11073);
                                    break;
                                }
                                float2 _11306 = (_11244 / _317._m22.xy) + float2(0.5);
                                float2 _11307 = floor(_11306);
                                float2 _11312 = _11306 - _11307;
                                float2 _11315 = _11307 - float2(0.5);
                                bool _11319 = _11283 == 1;
                                if (_11319)
                                {
                                    float2 _11322 = _11312 * 2.0;
                                    _11267[0] = float2(3.0) - _11322;
                                    _11267[1] = float2(1.0) + _11322;
                                    _11268[0] = ((float2(2.0) - _11312) / _11267[0]) - float2(1.0);
                                    _11268[1] = (_11312 / _11267[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _11349 = _11312 * 3.0;
                                    _11267[0] = float2(4.0) - _11349;
                                    _11267[1] = float2(7.0);
                                    _11267[2] = float2(1.0) + _11349;
                                    _11268[0] = ((float2(3.0) - (_11312 * 2.0)) / _11267[0]) - float2(2.0);
                                    _11268[1] = (float2(3.0) + _11312) / _11267[1];
                                    _11268[2] = (_11312 / _11267[2]) + float2(2.0);
                                }
                                int _24808 = _11319 ? 2 : 3;
                                int _24535;
                                float _24538;
                                _24538 = 0.0;
                                _24535 = 0;
                                float _24544;
                                for (; _24535 < _24808; _24538 = _24544, _24535++)
                                {
                                    _24544 = _24538;
                                    for (int _24541 = 0; _24541 < _24808; )
                                    {
                                        _24544 += ((_11267[_24541].x * _11267[_24535].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11315 + float2(_11268[_24541].x, _11268[_24535].y)), _11257.xy, _11257.zw), _11073).xy, _11073));
                                        _24541++;
                                        continue;
                                    }
                                }
                                _24545 = _24538 * (_11319 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24546 = _24545;
                            break;
                        }
                        uint _11083 = _10878 - _10979;
                        if (_11083 >= uint(_317._m21.w))
                        {
                            _24546 = 1.0;
                            break;
                        }
                        float _11104 = _317._m27[_11083].w * length(in.m_3602 - _317._m27[_11083].xyz);
                        float3 _11122 = ((in.m_3602 + (_4342 * (_11104 * _317._m25.x))) + (_10912 * (_11104 * _317._m25.y))) - _317._m27[_11083].xyz;
                        float3 _11124 = abs(_11122);
                        float _11126 = _11124.x;
                        float _11128 = _11124.y;
                        bool _11129 = _11126 >= _11128;
                        bool _11137;
                        if (_11129)
                        {
                            _11137 = _11126 >= _11124.z;
                        }
                        else
                        {
                            _11137 = _11129;
                        }
                        float _24520;
                        int _24522;
                        if (_11137)
                        {
                            _24522 = (_11122.x > 0.0) ? 0 : 1;
                            _24520 = _11126;
                        }
                        else
                        {
                            float _11149 = _11124.z;
                            bool _11150 = _11128 >= _11149;
                            int _24523;
                            if (_11150)
                            {
                                _24523 = (_11122.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24523 = (_11122.z > 0.0) ? 4 : 5;
                            }
                            _24522 = _24523;
                            _24520 = _11150 ? _11128 : _11149;
                        }
                        if (_24520 <= 0.0)
                        {
                            _24546 = 1.0;
                            break;
                        }
                        float2 _11187 = float2(dot(_11122, _995[_24522]), dot(_11122, _1004[_24522])) / float2(_24520 * _317._m24.z);
                        float _11194 = _317._m28[_11083].z + (_317._m28[_11083].w / _24520);
                        if (_11194 > 1.0)
                        {
                            _24546 = 1.0;
                            break;
                        }
                        float2 _11212 = _317._m28[_11083].xy + (float2(float(spvSMod(_24522, 3)), float(_24522 / 3)) * _317._m24.xy);
                        float2 _11452 = _317._m22.xy * 0.5;
                        float2 _11457 = _11212 + (float2(0.5 + (0.5 * _11187.x), 0.5 - (0.5 * _11187.y)) * _317._m24.xy);
                        float4 _11470 = float4(_11212 + _11452, (_11212 + _317._m24.xy) - _11452);
                        float _24534;
                        do
                        {
                            int _11496 = int(_317._m22.z);
                            if (_11496 <= 0)
                            {
                                _24534 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_11457, _11470.xy, _11470.zw), _11194).xy, _11194);
                                break;
                            }
                            float2 _11519 = (_11457 / _317._m22.xy) + float2(0.5);
                            float2 _11520 = floor(_11519);
                            float2 _11525 = _11519 - _11520;
                            float2 _11528 = _11520 - float2(0.5);
                            bool _11532 = _11496 == 1;
                            if (_11532)
                            {
                                float2 _11535 = _11525 * 2.0;
                                _11480[0] = float2(3.0) - _11535;
                                _11480[1] = float2(1.0) + _11535;
                                _11481[0] = ((float2(2.0) - _11525) / _11480[0]) - float2(1.0);
                                _11481[1] = (_11525 / _11480[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _11562 = _11525 * 3.0;
                                _11480[0] = float2(4.0) - _11562;
                                _11480[1] = float2(7.0);
                                _11480[2] = float2(1.0) + _11562;
                                _11481[0] = ((float2(3.0) - (_11525 * 2.0)) / _11480[0]) - float2(2.0);
                                _11481[1] = (float2(3.0) + _11525) / _11480[1];
                                _11481[2] = (_11525 / _11480[2]) + float2(2.0);
                            }
                            int _24811 = _11532 ? 2 : 3;
                            int _24524;
                            float _24527;
                            _24527 = 0.0;
                            _24524 = 0;
                            float _24533;
                            for (; _24524 < _24811; _24527 = _24533, _24524++)
                            {
                                _24533 = _24527;
                                for (int _24530 = 0; _24530 < _24811; )
                                {
                                    _24533 += ((_11480[_24530].x * _11480[_24524].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_11528 + float2(_11481[_24530].x, _11481[_24524].y)), _11470.xy, _11470.zw), _11194).xy, _11194));
                                    _24530++;
                                    continue;
                                }
                            }
                            _24534 = _24527 * (_11532 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24546 = _24534;
                        break;
                    } while(false);
                    _24597 = _10943 * _24546;
                }
                else
                {
                    _24597 = _10943;
                }
                float _4583 = dot(_23525, _10912);
                _4612 = _24230 + (((_23506 * fast::max(_4583, 0.0)) * _24597) + (_24597 * ((powr(fast::max(dot(_23525, fast::normalize(_10912 + _4331)), 0.0), _2910._m1.w) * _2910._m1.z) * step(0.0, _4583))));
            }
            _24228 = _24230;
        }
        else
        {
            _24228 = _24229;
        }
        _24227 = _24228;
    }
    else
    {
        float4 _23378;
        if (_3987)
        {
            float4 _23362;
            if (_22693.x > 0.0)
            {
                _23362 = _4410.sample(_2567, _22712, gradient2d(_22731.xy, _22731.zw)) * _22693.x;
            }
            else
            {
                _23362 = float4(0.0);
            }
            float4 _23376;
            if (_22693.y > 0.0)
            {
                _23376 = _23362 + (_4410.sample(_2567, _22756, gradient2d(_22776.xy, _22776.zw)) * _22693.y);
            }
            else
            {
                _23376 = _23362;
            }
            float4 _23377;
            if (_22693.z > 0.0)
            {
                _23377 = _23376 + (_4410.sample(_2567, _22803, gradient2d(_22825.xy, _22825.zw)) * _22693.z);
            }
            else
            {
                _23377 = _23376;
            }
            _23378 = _23377;
        }
        else
        {
            _23378 = _4410.sample(_2567, _3983);
        }
        float _4639 = fast::clamp((_2910._m4.x * _23378.z) * in.m_4635.y, 0.0, 1.0);
        float _4650 = fast::clamp((_2910._m4.y * _23378.y) * in.m_4635.x, 0.04500000178813934326171875, 1.0);
        float _23497;
        float _23515;
        if (_23395 > 0.0)
        {
            _23515 = mix(_4639, _23454.y, _23395);
            _23497 = mix(_4650, fast::max(_23454.x, 0.04500000178813934326171875), _23395);
        }
        else
        {
            _23515 = _4639;
            _23497 = _4650;
        }
        float _4669 = _23497 * _23497;
        float3 _4674 = _23506 * (1.0 - _23515);
        float3 _4680 = mix(float3(0.039999999105930328369140625), _23506, float3(_23515));
        bool _4684 = _22845 > 0.0;
        float3 _23556;
        if (_4684)
        {
            float3 _4689 = dfdx(in.m_3602);
            float3 _4691 = dfdy(in.m_3602);
            float3 _4692 = cross(_4689, _4691);
            float3 _23557;
            if (dot(_4692, _4692) > 9.9999996826552253889678874634872e-21)
            {
                _23557 = fast::normalize((fast::normalize(_4692) * ((dot(_4692, _4331) < 0.0) ? (-1.0) : 1.0)) + (_23525 - _4096));
            }
            else
            {
                _23557 = _23525;
            }
            _23556 = _23557;
        }
        else
        {
            _23556 = _23525;
        }
        float _4718 = fast::max(dot(_23556, _4331), 9.9999997473787516355514526367188e-05);
        float _4727 = dot(_23556, _4324);
        float _4728 = fast::clamp(_4727, 0.0, 1.0);
        float _4733 = fast::clamp(dot(_23556, _4336), 0.0, 1.0);
        float _4738 = fast::clamp(dot(_4331, _4336), 0.0, 1.0);
        float _23560;
        float _23561;
        if (_4684)
        {
            _23561 = fast::max(_4718, 0.5);
            _23560 = fast::max(_4738, 0.5);
        }
        else
        {
            _23561 = _4718;
            _23560 = _4738;
        }
        float3 _11725 = float3(1.0) - _4680;
        float3 _11728 = _4680 + (_11725 * powr(1.0 - _23560, 5.0));
        float _11735 = _4669 * _4669;
        float _11740 = _11735 - 1.0;
        float _11742 = ((_4733 * _4733) * _11740) + 1.0;
        float _11762 = 1.0 - _11735;
        float _11766 = sqrt(((_23561 * _23561) * _11762) + _11735);
        float3 _4784 = (((((float3(1.0) - _11728) * _4674) * fast::clamp(dot(_23525, _4324), 0.0, 1.0)) + (((_11728 * ((_11735 / ((3.1415927410125732421875 * _11742) * _11742)) * (0.5 / fast::max((_4728 * _11766) + (_23561 * sqrt(((_4728 * _4728) * _11762) + _11735)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4728)) * _4373) * _23572;
        float3 _23688;
        if (_4684)
        {
            _23688 = _4784 + (((((_4674 * _4373) * _23572) * _22845) * fast::clamp(-_4727, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_4331, _4324), 0.0, 1.0), 3.0))));
        }
        else
        {
            _23688 = _4784;
        }
        bool _4819 = _317._m29.x > 0.5;
        float3 _23610;
        float2 _23634;
        float3 _23646;
        if (_4819)
        {
            float4 _11799 = _2666.sample(_2668, (((float2(_23561, _23497) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _11858 = (_317._m29.z * _23525.x) - (_317._m29.w * _23525.z);
            float _11871 = (_317._m29.w * _23525.x) + (_317._m29.z * _23525.z);
            float _11889 = 1.09254801273345947265625 * _11858;
            spvUnsafeArray<float, 9> _20972 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23525.y, 0.48860299587249755859375 * _11871, 0.48860299587249755859375 * _11858, _11889 * _23525.y, (1.09254801273345947265625 * _23525.y) * _11871, 0.3153919875621795654296875 * (((3.0 * _11871) * _11871) - 1.0), _11889 * _11871, 0.546274006366729736328125 * ((_11858 * _11858) - (_23525.y * _23525.y)) });
            spvUnsafeArray<float, 9> _11803 = _20972;
            float3 _23592;
            _23592 = float3(0.0);
            for (int _23591 = 0; _23591 < 9; )
            {
                _23592 += (_2565.read(uint2((int2(496, 256) + int2(_23591, 0))), 0).xyz * _11803[_23591]);
                _23591++;
                continue;
            }
            float3 _4836 = reflect(-_4331, _23556);
            float _11984 = _4836.x;
            float _11989 = _4836.z;
            float2 _12021 = float2((precise::atan2((_317._m29.z * _11984) - (_317._m29.w * _11989), -((_317._m29.w * _11984) + (_317._m29.z * _11989))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4836.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _11953 = _23497 * 5.0;
            int _11956 = min(int(_11953), 4);
            float2 _12042 = (_12021 * float2(_2622[_11956].zw)) - float2(0.5);
            float2 _12044 = floor(_12042);
            float2 _12047 = _12042 - _12044;
            int _12050 = int(_12044.x);
            int _12053 = int(_12044.y);
            int _23595;
            if (_12050 < 0)
            {
                _23595 = _12050 + _2622[_11956].z;
            }
            else
            {
                _23595 = _12050;
            }
            int _23596;
            if (_23595 >= _2622[_11956].z)
            {
                _23596 = _23595 - _2622[_11956].z;
            }
            else
            {
                _23596 = _23595;
            }
            int _12073 = _23596 + 1;
            int _24812 = (_12073 == _2622[_11956].z) ? 0 : _12073;
            int _12088 = min((_12053 + 1), (_2622[_11956].w - 1));
            int _12090 = max(_12053, 0);
            float3 _12143 = float3(_12047.x);
            int _11963 = _11956 + 1;
            float2 _12175 = (_12021 * float2(_2622[_11963].zw)) - float2(0.5);
            float2 _12177 = floor(_12175);
            float2 _12180 = _12175 - _12177;
            int _12183 = int(_12177.x);
            int _12186 = int(_12177.y);
            int _23602;
            if (_12183 < 0)
            {
                _23602 = _12183 + _2622[_11963].z;
            }
            else
            {
                _23602 = _12183;
            }
            int _23603;
            if (_23602 >= _2622[_11963].z)
            {
                _23603 = _23602 - _2622[_11963].z;
            }
            else
            {
                _23603 = _23602;
            }
            int _12206 = _23603 + 1;
            int _24813 = (_12206 == _2622[_11963].z) ? 0 : _12206;
            int _12221 = min((_12186 + 1), (_2622[_11963].w - 1));
            int _12223 = max(_12186, 0);
            float3 _12276 = float3(_12180.x);
            float3 _11978 = mix(mix(mix(_2565.read(uint2((_2622[_11956].xy + int2(_23596, _12090))), 0).xyz, _2565.read(uint2((_2622[_11956].xy + int2(_24812, _12090))), 0).xyz, _12143), mix(_2565.read(uint2((_2622[_11956].xy + int2(_23596, _12088))), 0).xyz, _2565.read(uint2((_2622[_11956].xy + int2(_24812, _12088))), 0).xyz, _12143), float3(_12047.y)), mix(mix(_2565.read(uint2((_2622[_11963].xy + int2(_23603, _12223))), 0).xyz, _2565.read(uint2((_2622[_11963].xy + int2(_24813, _12223))), 0).xyz, _12276), mix(_2565.read(uint2((_2622[_11963].xy + int2(_23603, _12221))), 0).xyz, _2565.read(uint2((_2622[_11963].xy + int2(_24813, _12221))), 0).xyz, _12276), float3(_12180.y)), float3(_11953 - float(_11956))) * _317._m29.y;
            _23646 = fast::max(_23592, float3(0.0)) * _317._m29.y;
            _23634 = _11799.xy;
            _23610 = _11978;
        }
        else
        {
            float4 _12294 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23497) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _12296 = _12294.x;
            float3 _12331 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23525.y * 0.5) + 0.5)) * _317._m8.w;
            _23646 = _12331;
            _23634 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_12296 * _12296, exp2((-9.27999973297119140625) * _23561)) * _12296) + _12294.y)) + _12294.zw;
            _23610 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4331, _23556).y * 0.5) + 0.5)) * _317._m8.w, _12331, float3(_23497));
        }
        bool _4868;
        if (_4377)
        {
            _4868 = _317._m33.z > 0.5;
        }
        else
        {
            _4868 = _4377;
        }
        float3 _23655;
        if (_4868)
        {
            float3 _23631;
            do
            {
                float _12410 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4342, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23497));
                if (_12410 <= 0.0)
                {
                    _23631 = _23610;
                    break;
                }
                float4 _12435 = _317._m30 * float4(in.m_3602 + ((_23525 - (_317._m31.xyz * dot(_23525, _317._m31.xyz))) * _317._m32.w), 1.0);
                float2 _12448 = ((float2(_12435.x, -_12435.y) / float2(_12435.w)) * 0.5) + float2(0.5);
                float _12452 = _317._m32.z * _23497;
                float3 _23629;
                float _23630;
                _23630 = 0.0;
                _23629 = float3(0.0);
                for (int _23628 = 0; _23628 < 12; )
                {
                    float _12459 = float(_23628);
                    float _12467 = _12459 * 2.3999631404876708984375;
                    float2 _12479 = _12448 + (float2(cos(_12467) * _317._m33.y, sin(_12467)) * (sqrt((_12459 + 0.5) * 0.083333335816860198974609375) * _12452));
                    float2 _12484 = fast::min(_12479, float2(1.0) - _12479);
                    float _12490 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_12484.x, _12484.y));
                    float4 _12498 = _3916.sample(_2567, fast::clamp(_12479, float2(0.0), float2(1.0)), level(0.0));
                    float3 _12500 = _12498.xyz;
                    _23630 += (_12498.w * _12490);
                    _23629 += ((_12500 / (float3(1.0) - fast::min(_12500, float3(0.99500000476837158203125)))) * _12490);
                    _23628++;
                    continue;
                }
                _23631 = mix(_23610, (_23629 * float3(0.083333335816860198974609375)) + (_23610 * (1.0 - (_23630 * 0.083333335816860198974609375))), float3(_12410));
                break;
            } while(false);
            _23655 = _23631;
        }
        else
        {
            _23655 = _23610;
        }
        float3 _4888 = (_4680 * _23634.x) + float3(_23634.y);
        float3 _4893 = (float3(1.0) - _4888) * _4674;
        float3 _4904 = _23688 + (((_4893 * _23646) + (_4888 * _23655)) * _23674);
        float3 _24161;
        if ((_317._m34.x + _317._m34.y) > 0.5)
        {
            float3 _23696;
            if (_317._m34.y > 0.5)
            {
                int _12656 = int(_317._m34.y);
                int _12659 = int(_317._m34.x);
                float3 _23695;
                _23695 = _23646;
                float3 _24639;
                for (int _23694 = 0; _23694 < _12656; _23695 = _24639, _23694++)
                {
                    int _12671 = 8 * (_12659 + _23694);
                    float4 _12880 = as_type<float4>(_1315._m0[_12671 + 3]);
                    float4 _12924 = as_type<float4>(_1315._m0[_12671]);
                    float4 _12930 = as_type<float4>(_1315._m0[_12671 + 1]);
                    float4 _12936 = as_type<float4>(_1315._m0[_12671 + 2]);
                    float3 _12898 = _12924.xyz;
                    float _12902 = _12924.w;
                    float3 _12905 = _12930.xyz;
                    float _12909 = _12930.w;
                    float3 _12912 = _12936.xyz;
                    float _12916 = _12936.w;
                    float3 _12918 = float3(dot(_12898, in.m_3602) + _12902, dot(_12905, in.m_3602) + _12909, dot(_12912, in.m_3602) + _12916);
                    float3 _12680 = _12880.xyz;
                    float _12682 = _12880.w;
                    float _24195;
                    do
                    {
                        float3 _12948 = _12680 - abs(_12918);
                        float _12956 = fast::min(_12948.x, fast::min(_12948.y, _12948.z));
                        if (_12956 <= 0.0)
                        {
                            _24195 = 0.0;
                            break;
                        }
                        if (_12682 <= 0.0)
                        {
                            _24195 = 1.0;
                            break;
                        }
                        float _12968 = fast::min(_12956 / _12682, 1.0);
                        _24195 = (_12968 * _12968) * (3.0 - (2.0 * _12968));
                        break;
                    } while(false);
                    if (_24195 <= 0.0)
                    {
                        _24639 = _23695;
                        continue;
                    }
                    float3 _12691 = as_type<float4>(_1315._m0[_12671 + 4]).xyz;
                    float4 _12989 = as_type<float4>(_1315._m0[_12671 + 5]);
                    int _12995 = int(((device uint*)&_1315._m0[_12671 + 6])[0u]);
                    float _13005 = dot(_12898, _23525);
                    float _13011 = dot(_12905, _23525);
                    float _13017 = dot(_12912, _23525);
                    float3 _13018 = float3(_13005, _13011, _13017);
                    float3 _12711 = (in.m_3602 + (_23525 * _12989.x)) + (_4331 * _12989.y);
                    float3 _12730 = fast::clamp((((float3(dot(_12898, _12711) + _12902, dot(_12905, _12711) + _12909, dot(_12912, _12711) + _12916) + _12680) / fast::max(_12680 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _12691) - float3(0.5), float3(0.0), _12691 - float3(1.0));
                    int3 _12732 = int3(_12691);
                    int3 _12739 = min(int3(_12730), max((_12732 - int3(2)), int3(0)));
                    float3 _12743 = _12730 - float3(_12739);
                    float _13098 = 0.48860299587249755859375 * _13011;
                    float _13101 = 0.48860299587249755859375 * _13017;
                    float _13104 = 0.48860299587249755859375 * _13005;
                    float _13109 = 1.09254801273345947265625 * _13005;
                    float _13112 = _13109 * _13011;
                    float _13118 = (1.09254801273345947265625 * _13011) * _13017;
                    float _13126 = 0.3153919875621795654296875 * (((3.0 * _13017) * _13017) - 1.0);
                    float _13132 = _13109 * _13017;
                    float _13146 = 0.546274006366729736328125 * ((_13005 * _13005) - (_13011 * _13011));
                    int3 _13165 = _12732 - int3(1);
                    int3 _13166 = min(_12739, _13165);
                    int _13171 = _12732.x;
                    int _13175 = _12732.y;
                    int _13183 = _12995 + ((_13166.x + (_13171 * (_13166.y + (_13175 * _13166.z)))) * 4);
                    float3 _13186 = float3(1.0) - _12743;
                    float3 _13204 = (((((float3(_13166) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _13214 = dot(_13204 * rsqrt(fast::max(dot(_13204, _13204), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    float _13217 = _13186.x;
                    float _13219 = _13186.y;
                    float _13220 = _13217 * _13219;
                    float _13222 = _13186.z;
                    int _13246 = _13183 + 3;
                    float _13232 = ((_13220 * _13222) * ((0.25 * (_13214 * _13214)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13246])[1u])).y > 0.5);
                    int _13276 = _13183 + 1;
                    int _13280 = _13183 + 2;
                    float2 _13292 = float2(as_type<half2>(_1315._m0[_13183].y));
                    float2 _13301 = float2(as_type<half2>(_1315._m0[_13276].x));
                    float2 _13310 = float2(as_type<half2>(_1315._m0[_13276].w));
                    float2 _13319 = float2(as_type<half2>(_1315._m0[_13280].z));
                    float3 _13407 = (((((((float3(float2(as_type<half2>(_1315._m0[_13183].x)), _13292.x) * 0.2820949852466583251953125) + (float3(_13292.y, float2(as_type<half2>(_1315._m0[_13183].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_13183].w)), _13301.x) * _13101)) + (float3(_13301.y, float2(as_type<half2>(_1315._m0[_13276].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_13276].z)), _13310.x) * _13112)) + (float3(_13310.y, float2(as_type<half2>(_1315._m0[_13280].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_13280].y)), _13319.x) * _13126)) + (float3(_13319.y, float2(as_type<half2>(_1315._m0[_13280].w))) * _13132);
                    int3 _13435 = min((_12739 + int3(1, 0, 0)), _13165);
                    int _13452 = _12995 + ((_13435.x + (_13171 * (_13435.y + (_13175 * _13435.z)))) * 4);
                    float3 _13473 = (((((float3(_13435) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _13483 = dot(_13473 * rsqrt(fast::max(dot(_13473, _13473), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    float _13489 = _12743.x * _13219;
                    int _13515 = _13452 + 3;
                    float _13501 = ((_13489 * _13222) * ((0.25 * (_13483 * _13483)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13515])[1u])).y > 0.5);
                    int _13545 = _13452 + 1;
                    int _13549 = _13452 + 2;
                    float2 _13561 = float2(as_type<half2>(_1315._m0[_13452].y));
                    float2 _13570 = float2(as_type<half2>(_1315._m0[_13545].x));
                    float2 _13579 = float2(as_type<half2>(_1315._m0[_13545].w));
                    float2 _13588 = float2(as_type<half2>(_1315._m0[_13549].z));
                    float3 _13676 = (((((((float3(float2(as_type<half2>(_1315._m0[_13452].x)), _13561.x) * 0.2820949852466583251953125) + (float3(_13561.y, float2(as_type<half2>(_1315._m0[_13452].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_13452].w)), _13570.x) * _13101)) + (float3(_13570.y, float2(as_type<half2>(_1315._m0[_13545].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_13545].z)), _13579.x) * _13112)) + (float3(_13579.y, float2(as_type<half2>(_1315._m0[_13549].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_13549].y)), _13588.x) * _13126)) + (float3(_13588.y, float2(as_type<half2>(_1315._m0[_13549].w))) * _13132);
                    int3 _13704 = min((_12739 + int3(0, 1, 0)), _13165);
                    int _13721 = _12995 + ((_13704.x + (_13171 * (_13704.y + (_13175 * _13704.z)))) * 4);
                    float3 _13742 = (((((float3(_13704) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _13752 = dot(_13742 * rsqrt(fast::max(dot(_13742, _13742), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    float _13758 = _13217 * _12743.y;
                    int _13784 = _13721 + 3;
                    float _13770 = ((_13758 * _13222) * ((0.25 * (_13752 * _13752)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_13784])[1u])).y > 0.5);
                    int _13814 = _13721 + 1;
                    int _13818 = _13721 + 2;
                    float2 _13830 = float2(as_type<half2>(_1315._m0[_13721].y));
                    float2 _13839 = float2(as_type<half2>(_1315._m0[_13814].x));
                    float2 _13848 = float2(as_type<half2>(_1315._m0[_13814].w));
                    float2 _13857 = float2(as_type<half2>(_1315._m0[_13818].z));
                    float3 _13945 = (((((((float3(float2(as_type<half2>(_1315._m0[_13721].x)), _13830.x) * 0.2820949852466583251953125) + (float3(_13830.y, float2(as_type<half2>(_1315._m0[_13721].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_13721].w)), _13839.x) * _13101)) + (float3(_13839.y, float2(as_type<half2>(_1315._m0[_13814].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_13814].z)), _13848.x) * _13112)) + (float3(_13848.y, float2(as_type<half2>(_1315._m0[_13818].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_13818].y)), _13857.x) * _13126)) + (float3(_13857.y, float2(as_type<half2>(_1315._m0[_13818].w))) * _13132);
                    int3 _13973 = min((_12739 + int3(1, 1, 0)), _13165);
                    int _13990 = _12995 + ((_13973.x + (_13171 * (_13973.y + (_13175 * _13973.z)))) * 4);
                    float3 _14011 = (((((float3(_13973) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _14021 = dot(_14011 * rsqrt(fast::max(dot(_14011, _14011), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    float _14027 = _12743.x * _12743.y;
                    int _14053 = _13990 + 3;
                    float _14039 = ((_14027 * _13222) * ((0.25 * (_14021 * _14021)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14053])[1u])).y > 0.5);
                    int _14083 = _13990 + 1;
                    int _14087 = _13990 + 2;
                    float2 _14099 = float2(as_type<half2>(_1315._m0[_13990].y));
                    float2 _14108 = float2(as_type<half2>(_1315._m0[_14083].x));
                    float2 _14117 = float2(as_type<half2>(_1315._m0[_14083].w));
                    float2 _14126 = float2(as_type<half2>(_1315._m0[_14087].z));
                    float3 _14214 = (((((((float3(float2(as_type<half2>(_1315._m0[_13990].x)), _14099.x) * 0.2820949852466583251953125) + (float3(_14099.y, float2(as_type<half2>(_1315._m0[_13990].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_13990].w)), _14108.x) * _13101)) + (float3(_14108.y, float2(as_type<half2>(_1315._m0[_14083].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_14083].z)), _14117.x) * _13112)) + (float3(_14117.y, float2(as_type<half2>(_1315._m0[_14087].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_14087].y)), _14126.x) * _13126)) + (float3(_14126.y, float2(as_type<half2>(_1315._m0[_14087].w))) * _13132);
                    int3 _14242 = min((_12739 + int3(0, 0, 1)), _13165);
                    int _14259 = _12995 + ((_14242.x + (_13171 * (_14242.y + (_13175 * _14242.z)))) * 4);
                    float3 _14280 = (((((float3(_14242) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _14290 = dot(_14280 * rsqrt(fast::max(dot(_14280, _14280), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    int _14322 = _14259 + 3;
                    float _14308 = ((_13220 * _12743.z) * ((0.25 * (_14290 * _14290)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14322])[1u])).y > 0.5);
                    int _14352 = _14259 + 1;
                    int _14356 = _14259 + 2;
                    float2 _14368 = float2(as_type<half2>(_1315._m0[_14259].y));
                    float2 _14377 = float2(as_type<half2>(_1315._m0[_14352].x));
                    float2 _14386 = float2(as_type<half2>(_1315._m0[_14352].w));
                    float2 _14395 = float2(as_type<half2>(_1315._m0[_14356].z));
                    float3 _14483 = (((((((float3(float2(as_type<half2>(_1315._m0[_14259].x)), _14368.x) * 0.2820949852466583251953125) + (float3(_14368.y, float2(as_type<half2>(_1315._m0[_14259].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_14259].w)), _14377.x) * _13101)) + (float3(_14377.y, float2(as_type<half2>(_1315._m0[_14352].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_14352].z)), _14386.x) * _13112)) + (float3(_14386.y, float2(as_type<half2>(_1315._m0[_14356].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_14356].y)), _14395.x) * _13126)) + (float3(_14395.y, float2(as_type<half2>(_1315._m0[_14356].w))) * _13132);
                    float4 _12810 = (((float4((_13407 + (float3(float2(as_type<half2>(_1315._m0[_13246].x)), float2(as_type<half2>(_1315._m0[_13246].y)).x) * _13146)) * _13232, _13232) + float4((_13676 + (float3(float2(as_type<half2>(_1315._m0[_13515].x)), float2(as_type<half2>(_1315._m0[_13515].y)).x) * _13146)) * _13501, _13501)) + float4((_13945 + (float3(float2(as_type<half2>(_1315._m0[_13784].x)), float2(as_type<half2>(_1315._m0[_13784].y)).x) * _13146)) * _13770, _13770)) + float4((_14214 + (float3(float2(as_type<half2>(_1315._m0[_14053].x)), float2(as_type<half2>(_1315._m0[_14053].y)).x) * _13146)) * _14039, _14039)) + float4((_14483 + (float3(float2(as_type<half2>(_1315._m0[_14322].x)), float2(as_type<half2>(_1315._m0[_14322].y)).x) * _13146)) * _14308, _14308);
                    int3 _14511 = min((_12739 + int3(1, 0, 1)), _13165);
                    int _14528 = _12995 + ((_14511.x + (_13171 * (_14511.y + (_13175 * _14511.z)))) * 4);
                    float3 _14549 = (((((float3(_14511) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _14559 = dot(_14549 * rsqrt(fast::max(dot(_14549, _14549), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    int _14591 = _14528 + 3;
                    float _14577 = ((_13489 * _12743.z) * ((0.25 * (_14559 * _14559)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14591])[1u])).y > 0.5);
                    int _14621 = _14528 + 1;
                    int _14625 = _14528 + 2;
                    float2 _14637 = float2(as_type<half2>(_1315._m0[_14528].y));
                    float2 _14646 = float2(as_type<half2>(_1315._m0[_14621].x));
                    float2 _14655 = float2(as_type<half2>(_1315._m0[_14621].w));
                    float2 _14664 = float2(as_type<half2>(_1315._m0[_14625].z));
                    float3 _14752 = (((((((float3(float2(as_type<half2>(_1315._m0[_14528].x)), _14637.x) * 0.2820949852466583251953125) + (float3(_14637.y, float2(as_type<half2>(_1315._m0[_14528].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_14528].w)), _14646.x) * _13101)) + (float3(_14646.y, float2(as_type<half2>(_1315._m0[_14621].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_14621].z)), _14655.x) * _13112)) + (float3(_14655.y, float2(as_type<half2>(_1315._m0[_14625].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_14625].y)), _14664.x) * _13126)) + (float3(_14664.y, float2(as_type<half2>(_1315._m0[_14625].w))) * _13132);
                    int3 _14780 = min((_12739 + int3(0, 1, 1)), _13165);
                    int _14797 = _12995 + ((_14780.x + (_13171 * (_14780.y + (_13175 * _14780.z)))) * 4);
                    float3 _14818 = (((((float3(_14780) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _14828 = dot(_14818 * rsqrt(fast::max(dot(_14818, _14818), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    int _14860 = _14797 + 3;
                    float _14846 = ((_13758 * _12743.z) * ((0.25 * (_14828 * _14828)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_14860])[1u])).y > 0.5);
                    int _14890 = _14797 + 1;
                    int _14894 = _14797 + 2;
                    float2 _14906 = float2(as_type<half2>(_1315._m0[_14797].y));
                    float2 _14915 = float2(as_type<half2>(_1315._m0[_14890].x));
                    float2 _14924 = float2(as_type<half2>(_1315._m0[_14890].w));
                    float2 _14933 = float2(as_type<half2>(_1315._m0[_14894].z));
                    float3 _15021 = (((((((float3(float2(as_type<half2>(_1315._m0[_14797].x)), _14906.x) * 0.2820949852466583251953125) + (float3(_14906.y, float2(as_type<half2>(_1315._m0[_14797].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_14797].w)), _14915.x) * _13101)) + (float3(_14915.y, float2(as_type<half2>(_1315._m0[_14890].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_14890].z)), _14924.x) * _13112)) + (float3(_14924.y, float2(as_type<half2>(_1315._m0[_14894].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_14894].y)), _14933.x) * _13126)) + (float3(_14933.y, float2(as_type<half2>(_1315._m0[_14894].w))) * _13132);
                    int3 _15049 = min((_12739 + int3(1)), _13165);
                    int _15066 = _12995 + ((_15049.x + (_13171 * (_15049.y + (_13175 * _15049.z)))) * 4);
                    float3 _15087 = (((((float3(_15049) + float3(0.5)) / _12691) * _12680) * 2.0) - _12680) - _12918;
                    float _15097 = dot(_15087 * rsqrt(fast::max(dot(_15087, _15087), 1.0000000133514319600180897396058e-10)), _13018) + 1.0;
                    int _15129 = _15066 + 3;
                    float _15115 = ((_14027 * _12743.z) * ((0.25 * (_15097 * _15097)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_15129])[1u])).y > 0.5);
                    int _15159 = _15066 + 1;
                    int _15163 = _15066 + 2;
                    float2 _15175 = float2(as_type<half2>(_1315._m0[_15066].y));
                    float2 _15184 = float2(as_type<half2>(_1315._m0[_15159].x));
                    float2 _15193 = float2(as_type<half2>(_1315._m0[_15159].w));
                    float2 _15202 = float2(as_type<half2>(_1315._m0[_15163].z));
                    float3 _15290 = (((((((float3(float2(as_type<half2>(_1315._m0[_15066].x)), _15175.x) * 0.2820949852466583251953125) + (float3(_15175.y, float2(as_type<half2>(_1315._m0[_15066].z))) * _13098)) + (float3(float2(as_type<half2>(_1315._m0[_15066].w)), _15184.x) * _13101)) + (float3(_15184.y, float2(as_type<half2>(_1315._m0[_15159].y))) * _13104)) + (float3(float2(as_type<half2>(_1315._m0[_15159].z)), _15193.x) * _13112)) + (float3(_15193.y, float2(as_type<half2>(_1315._m0[_15163].x))) * _13118)) + (float3(float2(as_type<half2>(_1315._m0[_15163].y)), _15202.x) * _13126)) + (float3(_15202.y, float2(as_type<half2>(_1315._m0[_15163].w))) * _13132);
                    float4 _12849 = ((_12810 + float4((_14752 + (float3(float2(as_type<half2>(_1315._m0[_14591].x)), float2(as_type<half2>(_1315._m0[_14591].y)).x) * _13146)) * _14577, _14577)) + float4((_15021 + (float3(float2(as_type<half2>(_1315._m0[_14860].x)), float2(as_type<half2>(_1315._m0[_14860].y)).x) * _13146)) * _14846, _14846)) + float4((_15290 + (float3(float2(as_type<half2>(_1315._m0[_15129].x)), float2(as_type<half2>(_1315._m0[_15129].y)).x) * _13146)) * _15115, _15115);
                    float _12853 = _12849.w;
                    float3 _24640;
                    if (_12853 > 9.9999997473787516355514526367188e-06)
                    {
                        _24640 = mix(_23695, (fast::max(_12849.xyz, float3(0.0)) / float3(_12853)) * _12989.z, float3(_24195));
                    }
                    else
                    {
                        _24640 = _23695;
                    }
                    _24639 = _24640;
                }
                _23696 = _23695;
            }
            else
            {
                _23696 = _23646;
            }
            float3 _23924;
            if (_317._m34.x > 0.5)
            {
                float3 _23733;
                if (_4819)
                {
                    float3 _4949 = reflect(-_4331, _23556);
                    float _15355 = _4949.x;
                    float _15360 = _4949.z;
                    float2 _15392 = float2((precise::atan2((_317._m29.z * _15355) - (_317._m29.w * _15360), -((_317._m29.w * _15355) + (_317._m29.z * _15360))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4949.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _15324 = _23497 * 5.0;
                    int _15327 = min(int(_15324), 4);
                    float2 _15413 = (_15392 * float2(_2622[_15327].zw)) - float2(0.5);
                    float2 _15415 = floor(_15413);
                    float2 _15418 = _15413 - _15415;
                    int _15421 = int(_15415.x);
                    int _15424 = int(_15415.y);
                    int _23719;
                    if (_15421 < 0)
                    {
                        _23719 = _15421 + _2622[_15327].z;
                    }
                    else
                    {
                        _23719 = _15421;
                    }
                    int _23720;
                    if (_23719 >= _2622[_15327].z)
                    {
                        _23720 = _23719 - _2622[_15327].z;
                    }
                    else
                    {
                        _23720 = _23719;
                    }
                    int _15444 = _23720 + 1;
                    int _24814 = (_15444 == _2622[_15327].z) ? 0 : _15444;
                    int _15459 = min((_15424 + 1), (_2622[_15327].w - 1));
                    int _15461 = max(_15424, 0);
                    float3 _15514 = float3(_15418.x);
                    int _15334 = _15327 + 1;
                    float2 _15546 = (_15392 * float2(_2622[_15334].zw)) - float2(0.5);
                    float2 _15548 = floor(_15546);
                    float2 _15551 = _15546 - _15548;
                    int _15554 = int(_15548.x);
                    int _15557 = int(_15548.y);
                    int _23726;
                    if (_15554 < 0)
                    {
                        _23726 = _15554 + _2622[_15334].z;
                    }
                    else
                    {
                        _23726 = _15554;
                    }
                    int _23727;
                    if (_23726 >= _2622[_15334].z)
                    {
                        _23727 = _23726 - _2622[_15334].z;
                    }
                    else
                    {
                        _23727 = _23726;
                    }
                    int _15577 = _23727 + 1;
                    int _24815 = (_15577 == _2622[_15334].z) ? 0 : _15577;
                    int _15592 = min((_15557 + 1), (_2622[_15334].w - 1));
                    int _15594 = max(_15557, 0);
                    float3 _15647 = float3(_15551.x);
                    float3 _15349 = mix(mix(mix(_2565.read(uint2((_2622[_15327].xy + int2(_23720, _15461))), 0).xyz, _2565.read(uint2((_2622[_15327].xy + int2(_24814, _15461))), 0).xyz, _15514), mix(_2565.read(uint2((_2622[_15327].xy + int2(_23720, _15459))), 0).xyz, _2565.read(uint2((_2622[_15327].xy + int2(_24814, _15459))), 0).xyz, _15514), float3(_15418.y)), mix(mix(_2565.read(uint2((_2622[_15334].xy + int2(_23727, _15594))), 0).xyz, _2565.read(uint2((_2622[_15334].xy + int2(_24815, _15594))), 0).xyz, _15647), mix(_2565.read(uint2((_2622[_15334].xy + int2(_23727, _15592))), 0).xyz, _2565.read(uint2((_2622[_15334].xy + int2(_24815, _15592))), 0).xyz, _15647), float3(_15551.y)), float3(_15324 - float(_15327))) * _317._m29.y;
                    _23733 = _15349;
                }
                else
                {
                    _23733 = mix(mix(_317._m9.xyz, _317._m8.xyz, float3((reflect(-_4331, _23556).y * 0.5) + 0.5)) * _317._m8.w, _23646, float3(_23497));
                }
                float3 _4969 = reflect(-_4331, _23556);
                int _15713 = int(_317._m34.x);
                float _23749;
                float3 _23815;
                _23815 = float3(0.0);
                _23749 = 0.0;
                float _24653;
                float3 _24654;
                for (int _23748 = 0; _23748 < _15713; _23815 = _24654, _23749 = _24653, _23748++)
                {
                    if (_23749 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _15725 = _23748 * 8;
                    float4 _15840 = as_type<float4>(_1315._m0[_15725]);
                    float4 _15846 = as_type<float4>(_1315._m0[_15725 + 1]);
                    float4 _15852 = as_type<float4>(_1315._m0[_15725 + 2]);
                    float3 _15814 = _15840.xyz;
                    float3 _15821 = _15846.xyz;
                    float3 _15828 = _15852.xyz;
                    float3 _15834 = float3(dot(_15814, in.m_3602) + _15840.w, dot(_15821, in.m_3602) + _15846.w, dot(_15828, in.m_3602) + _15852.w);
                    float4 _15858 = as_type<float4>(_1315._m0[_15725 + 3]);
                    float _15736 = _15858.w;
                    float _23750;
                    do
                    {
                        float3 _15870 = _15858.xyz - abs(_15834);
                        float _15878 = fast::min(_15870.x, fast::min(_15870.y, _15870.z));
                        if (_15878 <= 0.0)
                        {
                            _23750 = 0.0;
                            break;
                        }
                        if (_15736 <= 0.0)
                        {
                            _23750 = 1.0;
                            break;
                        }
                        float _15890 = fast::min(_15878 / _15736, 1.0);
                        _23750 = (_15890 * _15890) * (3.0 - (2.0 * _15890));
                        break;
                    } while(false);
                    if (_23750 <= 0.0)
                    {
                        _24654 = _23815;
                        _24653 = _23749;
                        continue;
                    }
                    float4 _15905 = as_type<float4>(_1315._m0[_15725 + 4]);
                    float4 _15911 = as_type<float4>(_1315._m0[_15725 + 5]);
                    float3 _15934 = float3(dot(_15814, _4969), dot(_15821, _4969), dot(_15828, _4969));
                    float3 _23752;
                    if (_15905.w > 0.5)
                    {
                        float3 _15758 = _15905.xyz;
                        float3 _15964 = -_15758;
                        float3 _15966 = fast::clamp(_15834, _15964, _15758);
                        float3 _15976 = step(float3(9.9999999747524270787835121154785e-07), abs(_15934));
                        float3 _15986 = mix(float3(1000000015047466219876688855040.0), (mix(_15964, _15758, step(float3(0.0), _15934)) - _15966) / mix(float3(9.9999999747524270787835121154785e-07), _15934, _15976), _15976);
                        float3 _16002 = (_15966 + (_15934 * fast::max(fast::min(_15986.x, fast::min(_15986.y, _15986.z)), 0.0))) - _15911.xyz;
                        float3 _23751;
                        if (dot(_16002, _16002) > 9.9999999600419720025001879548654e-13)
                        {
                            _23751 = fast::normalize(_16002);
                        }
                        else
                        {
                            _23751 = _15934;
                        }
                        _23752 = _23751;
                    }
                    else
                    {
                        _23752 = _15934;
                    }
                    int _16019 = int(((device uint*)&_1315._m0[_15725 + 6])[0u]);
                    float2 _16069 = float2((precise::atan2(_23752.x, -_23752.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23752.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _16035 = _23497 * 5.0;
                    int _16038 = min(int(_16035), 4);
                    int _16109 = _16019 + _1387[_16038].x;
                    float2 _16116 = (_16069 * float2(_1387[_16038].yz)) - float2(0.5);
                    float2 _16118 = floor(_16116);
                    float2 _16121 = _16116 - _16118;
                    int _16124 = int(_16118.x);
                    int _16127 = int(_16118.y);
                    int _23753;
                    if (_16124 < 0)
                    {
                        _23753 = _16124 + _1387[_16038].y;
                    }
                    else
                    {
                        _23753 = _16124;
                    }
                    int _23754;
                    if (_23753 >= _1387[_16038].y)
                    {
                        _23754 = _23753 - _1387[_16038].y;
                    }
                    else
                    {
                        _23754 = _23753;
                    }
                    int _16147 = _23754 + 1;
                    int _24816 = (_16147 == _1387[_16038].y) ? 0 : _16147;
                    int _16215 = _16109 + (max(_16127, 0) * _1387[_16038].y);
                    int _16217 = _16215 + _23754;
                    int _16219 = _16217 >> 1;
                    uint2 _23760;
                    if ((_16217 & 1) == 0)
                    {
                        _23760 = _1315._m0[_16219].xy;
                    }
                    else
                    {
                        _23760 = _1315._m0[_16219].zw;
                    }
                    int _16255 = _16215 + _24816;
                    int _16257 = _16255 >> 1;
                    uint2 _23762;
                    if ((_16255 & 1) == 0)
                    {
                        _23762 = _1315._m0[_16257].xy;
                    }
                    else
                    {
                        _23762 = _1315._m0[_16257].zw;
                    }
                    int _16291 = _16109 + (min((_16127 + 1), (_1387[_16038].z - 1)) * _1387[_16038].y);
                    int _16293 = _16291 + _23754;
                    int _16295 = _16293 >> 1;
                    uint2 _23765;
                    if ((_16293 & 1) == 0)
                    {
                        _23765 = _1315._m0[_16295].xy;
                    }
                    else
                    {
                        _23765 = _1315._m0[_16295].zw;
                    }
                    int _16331 = _16291 + _24816;
                    int _16333 = _16331 >> 1;
                    uint2 _23766;
                    if ((_16331 & 1) == 0)
                    {
                        _23766 = _1315._m0[_16333].xy;
                    }
                    else
                    {
                        _23766 = _1315._m0[_16333].zw;
                    }
                    float3 _16193 = float3(_16121.x);
                    int _16044 = _16038 + 1;
                    int _16396 = _16019 + _1387[_16044].x;
                    float2 _16403 = (_16069 * float2(_1387[_16044].yz)) - float2(0.5);
                    float2 _16405 = floor(_16403);
                    float2 _16408 = _16403 - _16405;
                    int _16411 = int(_16405.x);
                    int _16414 = int(_16405.y);
                    int _23767;
                    if (_16411 < 0)
                    {
                        _23767 = _16411 + _1387[_16044].y;
                    }
                    else
                    {
                        _23767 = _16411;
                    }
                    int _23768;
                    if (_23767 >= _1387[_16044].y)
                    {
                        _23768 = _23767 - _1387[_16044].y;
                    }
                    else
                    {
                        _23768 = _23767;
                    }
                    int _16434 = _23768 + 1;
                    int _24817 = (_16434 == _1387[_16044].y) ? 0 : _16434;
                    int _16502 = _16396 + (max(_16414, 0) * _1387[_16044].y);
                    int _16504 = _16502 + _23768;
                    int _16506 = _16504 >> 1;
                    uint2 _23774;
                    if ((_16504 & 1) == 0)
                    {
                        _23774 = _1315._m0[_16506].xy;
                    }
                    else
                    {
                        _23774 = _1315._m0[_16506].zw;
                    }
                    int _16542 = _16502 + _24817;
                    int _16544 = _16542 >> 1;
                    uint2 _23776;
                    if ((_16542 & 1) == 0)
                    {
                        _23776 = _1315._m0[_16544].xy;
                    }
                    else
                    {
                        _23776 = _1315._m0[_16544].zw;
                    }
                    int _16578 = _16396 + (min((_16414 + 1), (_1387[_16044].z - 1)) * _1387[_16044].y);
                    int _16580 = _16578 + _23768;
                    int _16582 = _16580 >> 1;
                    uint2 _23779;
                    if ((_16580 & 1) == 0)
                    {
                        _23779 = _1315._m0[_16582].xy;
                    }
                    else
                    {
                        _23779 = _1315._m0[_16582].zw;
                    }
                    int _16618 = _16578 + _24817;
                    int _16620 = _16618 >> 1;
                    uint2 _23780;
                    if ((_16618 & 1) == 0)
                    {
                        _23780 = _1315._m0[_16620].xy;
                    }
                    else
                    {
                        _23780 = _1315._m0[_16620].zw;
                    }
                    float3 _16480 = float3(_16408.x);
                    float3 _15774 = mix(mix(mix(float3(float2(as_type<half2>(_23760.x)), float2(as_type<half2>(_23760.y)).x), float3(float2(as_type<half2>(_23762.x)), float2(as_type<half2>(_23762.y)).x), _16193), mix(float3(float2(as_type<half2>(_23765.x)), float2(as_type<half2>(_23765.y)).x), float3(float2(as_type<half2>(_23766.x)), float2(as_type<half2>(_23766.y)).x), _16193), float3(_16121.y)), mix(mix(float3(float2(as_type<half2>(_23774.x)), float2(as_type<half2>(_23774.y)).x), float3(float2(as_type<half2>(_23776.x)), float2(as_type<half2>(_23776.y)).x), _16480), mix(float3(float2(as_type<half2>(_23779.x)), float2(as_type<half2>(_23779.y)).x), float3(float2(as_type<half2>(_23780.x)), float2(as_type<half2>(_23780.y)).x), _16480), float3(_16408.y)), float3(_16035 - float(_16038))) * _15911.w;
                    float _15778 = _23750 * (1.0 - _23749);
                    _24654 = _23815 + (_15774 * _15778);
                    _24653 = _23749 + _15778;
                }
                float3 _15796 = _23815 + (_23733 * (1.0 - _23749));
                bool _4986;
                if (_4377)
                {
                    _4986 = _317._m33.z > 0.5;
                }
                else
                {
                    _4986 = _4377;
                }
                float3 _23925;
                if (_4986)
                {
                    float3 _23891;
                    do
                    {
                        float _16705 = ((_317._m32.x * (1.0 - smoothstep(_317._m33.x * 0.5, _317._m33.x, abs(dot(_317._m31.xyz, in.m_3602) - _317._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_4342, _317._m31.xyz))) * (1.0 - smoothstep(_317._m32.y * 0.5, _317._m32.y, _23497));
                        if (_16705 <= 0.0)
                        {
                            _23891 = _15796;
                            break;
                        }
                        float4 _16730 = _317._m30 * float4(in.m_3602 + ((_23525 - (_317._m31.xyz * dot(_23525, _317._m31.xyz))) * _317._m32.w), 1.0);
                        float2 _16743 = ((float2(_16730.x, -_16730.y) / float2(_16730.w)) * 0.5) + float2(0.5);
                        float _16747 = _317._m32.z * _23497;
                        float3 _23889;
                        float _23890;
                        _23890 = 0.0;
                        _23889 = float3(0.0);
                        for (int _23888 = 0; _23888 < 12; )
                        {
                            float _16754 = float(_23888);
                            float _16762 = _16754 * 2.3999631404876708984375;
                            float2 _16774 = _16743 + (float2(cos(_16762) * _317._m33.y, sin(_16762)) * (sqrt((_16754 + 0.5) * 0.083333335816860198974609375) * _16747));
                            float2 _16779 = fast::min(_16774, float2(1.0) - _16774);
                            float _16785 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_16779.x, _16779.y));
                            float4 _16793 = _3916.sample(_2567, fast::clamp(_16774, float2(0.0), float2(1.0)), level(0.0));
                            float3 _16795 = _16793.xyz;
                            _23890 += (_16793.w * _16785);
                            _23889 += ((_16795 / (float3(1.0) - fast::min(_16795, float3(0.99500000476837158203125)))) * _16785);
                            _23888++;
                            continue;
                        }
                        _23891 = mix(_15796, (_23889 * float3(0.083333335816860198974609375)) + (_15796 * (1.0 - (_23890 * 0.083333335816860198974609375))), float3(_16705));
                        break;
                    } while(false);
                    _23925 = _23891;
                }
                else
                {
                    _23925 = _15796;
                }
                _23924 = _23925;
            }
            else
            {
                _23924 = _23655;
            }
            _24161 = _4904 + (((_4893 * (_23696 - _23646)) + (_4888 * (_23924 - _23655))) * _23674);
        }
        else
        {
            _24161 = _4904;
        }
        float3 _24231;
        if (_317._m13.w > 0.5)
        {
            float2 _16859 = fast::clamp(floor(gl_FragCoord.xy * _317._m12.xy), float2(0.0), _317._m13.xy - float2(1.0));
            uint _16887 = uint((((fast::clamp(floor((log2(fast::max(dot(_317._m11.xyz, in.m_3602) + _317._m11.w, 9.9999999747524270787835121154785e-07)) * _317._m12.z) + _317._m12.w), 0.0, _317._m13.z - 1.0) * _317._m13.y) + _16859.y) * _317._m13.x) + _16859.x);
            uint _16889 = _16887 >> uint(2);
            uint _16891 = _16887 & 3u;
            uint _16895 = _3731._m0[_16889][_16891] & 65535u;
            uint _16897 = _3731._m0[_16889][_16891] >> uint(16);
            float3 _24160;
            _24160 = _24161;
            float3 _5115;
            spvUnsafeArray<float2, 3> _17305;
            spvUnsafeArray<float2, 3> _17306;
            spvUnsafeArray<float2, 3> _17518;
            spvUnsafeArray<float2, 3> _17519;
            for (uint _24026 = _16895; _24026 < (_16895 + _16897); _24160 = _5115, _24026++)
            {
                uint _16903 = _24026 / 3u;
                uint _16916 = (_3752._m0[_16903 >> uint(2)][_16903 & 3u] >> ((_24026 - (_16903 * 3u)) * 10u)) & 1023u;
                float3 _16933 = _3595._m0[_16916].xyz - in.m_3602;
                float _16936 = dot(_16933, _16933);
                float _16940 = _16936 * _3595._m0[_16916].w;
                float _16945 = fast::clamp(1.0 - (_16940 * _16940), 0.0, 1.0);
                float3 _16950 = _16933 * rsqrt(fast::max(_16936, 9.9999999392252902907785028219223e-09));
                float _16968 = fast::clamp((dot(-_16950, _3637._m0[_16916].xyz) * _3629._m0[_16916].w) + _3637._m0[_16916].w, 0.0, 1.0);
                float3 _16981 = _3629._m0[_16916].xyz * ((((_16945 * _16945) * _16968) * _16968) / fast::max(_16936, 9.9999997473787516355514526367188e-05));
                float3 _24158;
                if (_4347)
                {
                    float _24053;
                    do
                    {
                        uint _17017 = uint(_317._m21.z);
                        if (_16916 < _17017)
                        {
                            float _17039 = _317._m26[_16916].z * fast::max((_317._m15[_16916] * float4(in.m_3602, 1.0)).w, 0.0);
                            float4 _17063 = _317._m15[_16916] * float4((in.m_3602 + (_4342 * (_17039 * _317._m25.x))) + (_16950 * (_17039 * _317._m25.y)), 1.0);
                            float _17065 = _17063.w;
                            if (_17065 <= 0.0)
                            {
                                _24053 = 1.0;
                                break;
                            }
                            float3 _17074 = _17063.xyz / float3(_17065);
                            float _17076 = _17074.x;
                            bool _17077 = _17076 < 0.0;
                            bool _17084;
                            if (!_17077)
                            {
                                _17084 = _17076 > 1.0;
                            }
                            else
                            {
                                _17084 = _17077;
                            }
                            bool _17091;
                            if (!_17084)
                            {
                                _17091 = _17074.y < 0.0;
                            }
                            else
                            {
                                _17091 = _17084;
                            }
                            bool _17098;
                            if (!_17091)
                            {
                                _17098 = _17074.y > 1.0;
                            }
                            else
                            {
                                _17098 = _17091;
                            }
                            bool _17105;
                            if (!_17098)
                            {
                                _17105 = _17074.z > 1.0;
                            }
                            else
                            {
                                _17105 = _17098;
                            }
                            if (_17105)
                            {
                                _24053 = 1.0;
                                break;
                            }
                            float _17111 = _17074.z;
                            float2 _17277 = _317._m22.xy * 0.5;
                            float2 _17282 = _317._m26[_16916].xy + (_17074.xy * _317._m23.zw);
                            float4 _17295 = float4(_317._m26[_16916].xy + _17277, (_317._m26[_16916].xy + _317._m23.zw) - _17277);
                            float _24052;
                            do
                            {
                                int _17321 = int(_317._m22.z);
                                if (_17321 <= 0)
                                {
                                    float2 _17331 = fast::clamp(_17282, _17295.xy, _17295.zw);
                                    _24052 = spvDepthCast(_337).sample_compare(_337Smplr, float3(_17331, _17111).xy, _17111);
                                    break;
                                }
                                float2 _17344 = (_17282 / _317._m22.xy) + float2(0.5);
                                float2 _17345 = floor(_17344);
                                float2 _17350 = _17344 - _17345;
                                float2 _17353 = _17345 - float2(0.5);
                                bool _17357 = _17321 == 1;
                                if (_17357)
                                {
                                    float2 _17360 = _17350 * 2.0;
                                    _17305[0] = float2(3.0) - _17360;
                                    _17305[1] = float2(1.0) + _17360;
                                    _17306[0] = ((float2(2.0) - _17350) / _17305[0]) - float2(1.0);
                                    _17306[1] = (_17350 / _17305[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _17387 = _17350 * 3.0;
                                    _17305[0] = float2(4.0) - _17387;
                                    _17305[1] = float2(7.0);
                                    _17305[2] = float2(1.0) + _17387;
                                    _17306[0] = ((float2(3.0) - (_17350 * 2.0)) / _17305[0]) - float2(2.0);
                                    _17306[1] = (float2(3.0) + _17350) / _17305[1];
                                    _17306[2] = (_17350 / _17305[2]) + float2(2.0);
                                }
                                int _24819 = _17357 ? 2 : 3;
                                int _24042;
                                float _24045;
                                _24045 = 0.0;
                                _24042 = 0;
                                float _24051;
                                for (; _24042 < _24819; _24045 = _24051, _24042++)
                                {
                                    _24051 = _24045;
                                    for (int _24048 = 0; _24048 < _24819; )
                                    {
                                        _24051 += ((_17305[_24048].x * _17305[_24042].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17353 + float2(_17306[_24048].x, _17306[_24042].y)), _17295.xy, _17295.zw), _17111).xy, _17111));
                                        _24048++;
                                        continue;
                                    }
                                }
                                _24052 = _24045 * (_17357 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _24053 = _24052;
                            break;
                        }
                        uint _17121 = _16916 - _17017;
                        if (_17121 >= uint(_317._m21.w))
                        {
                            _24053 = 1.0;
                            break;
                        }
                        float _17142 = _317._m27[_17121].w * length(in.m_3602 - _317._m27[_17121].xyz);
                        float3 _17160 = ((in.m_3602 + (_4342 * (_17142 * _317._m25.x))) + (_16950 * (_17142 * _317._m25.y))) - _317._m27[_17121].xyz;
                        float3 _17162 = abs(_17160);
                        float _17164 = _17162.x;
                        float _17166 = _17162.y;
                        bool _17167 = _17164 >= _17166;
                        bool _17175;
                        if (_17167)
                        {
                            _17175 = _17164 >= _17162.z;
                        }
                        else
                        {
                            _17175 = _17167;
                        }
                        float _24027;
                        int _24029;
                        if (_17175)
                        {
                            _24029 = (_17160.x > 0.0) ? 0 : 1;
                            _24027 = _17164;
                        }
                        else
                        {
                            float _17187 = _17162.z;
                            bool _17188 = _17166 >= _17187;
                            int _24030;
                            if (_17188)
                            {
                                _24030 = (_17160.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _24030 = (_17160.z > 0.0) ? 4 : 5;
                            }
                            _24029 = _24030;
                            _24027 = _17188 ? _17166 : _17187;
                        }
                        if (_24027 <= 0.0)
                        {
                            _24053 = 1.0;
                            break;
                        }
                        float2 _17225 = float2(dot(_17160, _995[_24029]), dot(_17160, _1004[_24029])) / float2(_24027 * _317._m24.z);
                        float _17232 = _317._m28[_17121].z + (_317._m28[_17121].w / _24027);
                        if (_17232 > 1.0)
                        {
                            _24053 = 1.0;
                            break;
                        }
                        float2 _17250 = _317._m28[_17121].xy + (float2(float(spvSMod(_24029, 3)), float(_24029 / 3)) * _317._m24.xy);
                        float2 _17490 = _317._m22.xy * 0.5;
                        float2 _17495 = _17250 + (float2(0.5 + (0.5 * _17225.x), 0.5 - (0.5 * _17225.y)) * _317._m24.xy);
                        float4 _17508 = float4(_17250 + _17490, (_17250 + _317._m24.xy) - _17490);
                        float _24041;
                        do
                        {
                            int _17534 = int(_317._m22.z);
                            if (_17534 <= 0)
                            {
                                _24041 = spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_17495, _17508.xy, _17508.zw), _17232).xy, _17232);
                                break;
                            }
                            float2 _17557 = (_17495 / _317._m22.xy) + float2(0.5);
                            float2 _17558 = floor(_17557);
                            float2 _17563 = _17557 - _17558;
                            float2 _17566 = _17558 - float2(0.5);
                            bool _17570 = _17534 == 1;
                            if (_17570)
                            {
                                float2 _17573 = _17563 * 2.0;
                                _17518[0] = float2(3.0) - _17573;
                                _17518[1] = float2(1.0) + _17573;
                                _17519[0] = ((float2(2.0) - _17563) / _17518[0]) - float2(1.0);
                                _17519[1] = (_17563 / _17518[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _17600 = _17563 * 3.0;
                                _17518[0] = float2(4.0) - _17600;
                                _17518[1] = float2(7.0);
                                _17518[2] = float2(1.0) + _17600;
                                _17519[0] = ((float2(3.0) - (_17563 * 2.0)) / _17518[0]) - float2(2.0);
                                _17519[1] = (float2(3.0) + _17563) / _17518[1];
                                _17519[2] = (_17563 / _17518[2]) + float2(2.0);
                            }
                            int _24822 = _17570 ? 2 : 3;
                            int _24031;
                            float _24034;
                            _24034 = 0.0;
                            _24031 = 0;
                            float _24040;
                            for (; _24031 < _24822; _24034 = _24040, _24031++)
                            {
                                _24040 = _24034;
                                for (int _24037 = 0; _24037 < _24822; )
                                {
                                    _24040 += ((_17518[_24037].x * _17518[_24031].y) * spvDepthCast(_337).sample_compare(_337Smplr, float3(fast::clamp(_317._m22.xy * (_17566 + float2(_17519[_24037].x, _17519[_24031].y)), _17508.xy, _17508.zw), _17232).xy, _17232));
                                    _24037++;
                                    continue;
                                }
                            }
                            _24041 = _24034 * (_17570 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _24053 = _24041;
                        break;
                    } while(false);
                    _24158 = _16981 * _24053;
                }
                else
                {
                    _24158 = _16981;
                }
                float3 _5067 = fast::normalize(_16950 + _4331);
                float _5072 = fast::clamp(dot(_23525, _16950), 0.0, 1.0);
                float _5077 = fast::clamp(dot(_23525, _5067), 0.0, 1.0);
                float3 _17705 = _4680 + (_11725 * powr(1.0 - fast::clamp(dot(_4331, _5067), 0.0, 1.0), 5.0));
                float _17719 = ((_5077 * _5077) * _11740) + 1.0;
                _5115 = _24160 + (((((float3(1.0) - _17705) * _4674) + ((_17705 * ((_11735 / ((3.1415927410125732421875 * _17719) * _17719)) * (0.5 / fast::max((_5072 * _11766) + (_23561 * sqrt(((_5072 * _5072) * _11762) + _11735)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _5072) * _24158);
            }
            _24231 = _24160;
        }
        else
        {
            _24231 = _24161;
        }
        _24227 = _24231;
    }
    float4 _5132 = _5127.sample(_2567, _3983);
    float _5153 = -length(_4330);
    float _24313;
    if (_317._m9.w != 0.0)
    {
        float _5177 = _317._m9.w * (in.m_3602 - _317._m6.xyz).y;
        float _24310;
        if (abs(_5177) < 9.9999997473787516355514526367188e-05)
        {
            _24310 = 1.0 - (0.5 * _5177);
        }
        else
        {
            _24310 = (1.0 - exp(fast::min(-_5177, 60.0))) / _5177;
        }
        _24313 = 1.0 - exp((_5153 * (_317._m7.w * exp(fast::min((-_317._m9.w) * (_317._m6.y - _317._m6.w), 30.0)))) * _24310);
    }
    else
    {
        _24313 = 1.0 - exp(_5153 * _317._m7.w);
    }
    float3 _24360;
    if (_317._m34.z > 0.5)
    {
        float3 _24324;
        if (_317._m29.x > 0.5)
        {
            float _17818 = (_317._m29.z * _23525.x) - (_317._m29.w * _23525.z);
            float _17831 = (_317._m29.w * _23525.x) + (_317._m29.z * _23525.z);
            float _17849 = 1.09254801273345947265625 * _17818;
            spvUnsafeArray<float, 9> _20834 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23525.y, 0.48860299587249755859375 * _17831, 0.48860299587249755859375 * _17818, _17849 * _23525.y, (1.09254801273345947265625 * _23525.y) * _17831, 0.3153919875621795654296875 * (((3.0 * _17831) * _17831) - 1.0), _17849 * _17831, 0.546274006366729736328125 * ((_17818 * _17818) - (_23525.y * _23525.y)) });
            spvUnsafeArray<float, 9> _17763 = _20834;
            float3 _24323;
            _24323 = float3(0.0);
            for (int _24322 = 0; _24322 < 9; )
            {
                _24323 += (_2565.read(uint2((int2(496, 256) + int2(_24322, 0))), 0).xyz * _17763[_24322]);
                _24322++;
                continue;
            }
            _24324 = fast::max(_24323, float3(0.0)) * _317._m29.y;
        }
        else
        {
            _24324 = mix(_317._m9.xyz, _317._m8.xyz, float3((_23525.y * 0.5) + 0.5)) * _317._m8.w;
        }
        float3 _24329;
        if (_317._m34.y > 0.5)
        {
            int _18026 = int(_317._m34.y);
            int _18029 = int(_317._m34.x);
            float3 _24328;
            _24328 = _24324;
            float3 _24683;
            for (int _24327 = 0; _24327 < _18026; _24328 = _24683, _24327++)
            {
                int _18041 = 8 * (_18029 + _24327);
                float4 _18250 = as_type<float4>(_1315._m0[_18041 + 3]);
                float4 _18294 = as_type<float4>(_1315._m0[_18041]);
                float4 _18300 = as_type<float4>(_1315._m0[_18041 + 1]);
                float4 _18306 = as_type<float4>(_1315._m0[_18041 + 2]);
                float3 _18268 = _18294.xyz;
                float _18272 = _18294.w;
                float3 _18275 = _18300.xyz;
                float _18279 = _18300.w;
                float3 _18282 = _18306.xyz;
                float _18286 = _18306.w;
                float3 _18288 = float3(dot(_18268, in.m_3602) + _18272, dot(_18275, in.m_3602) + _18279, dot(_18282, in.m_3602) + _18286);
                float3 _18050 = _18250.xyz;
                float _18052 = _18250.w;
                float _24515;
                do
                {
                    float3 _18318 = _18050 - abs(_18288);
                    float _18326 = fast::min(_18318.x, fast::min(_18318.y, _18318.z));
                    if (_18326 <= 0.0)
                    {
                        _24515 = 0.0;
                        break;
                    }
                    if (_18052 <= 0.0)
                    {
                        _24515 = 1.0;
                        break;
                    }
                    float _18338 = fast::min(_18326 / _18052, 1.0);
                    _24515 = (_18338 * _18338) * (3.0 - (2.0 * _18338));
                    break;
                } while(false);
                if (_24515 <= 0.0)
                {
                    _24683 = _24328;
                    continue;
                }
                float3 _18061 = as_type<float4>(_1315._m0[_18041 + 4]).xyz;
                float4 _18359 = as_type<float4>(_1315._m0[_18041 + 5]);
                int _18365 = int(((device uint*)&_1315._m0[_18041 + 6])[0u]);
                float _18375 = dot(_18268, _23525);
                float _18381 = dot(_18275, _23525);
                float _18387 = dot(_18282, _23525);
                float3 _18388 = float3(_18375, _18381, _18387);
                float3 _18081 = (in.m_3602 + (_23525 * _18359.x)) + (_4331 * _18359.y);
                float3 _18100 = fast::clamp((((float3(dot(_18268, _18081) + _18272, dot(_18275, _18081) + _18279, dot(_18282, _18081) + _18286) + _18050) / fast::max(_18050 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18061) - float3(0.5), float3(0.0), _18061 - float3(1.0));
                int3 _18102 = int3(_18061);
                int3 _18109 = min(int3(_18100), max((_18102 - int3(2)), int3(0)));
                float3 _18113 = _18100 - float3(_18109);
                float _18468 = 0.48860299587249755859375 * _18381;
                float _18471 = 0.48860299587249755859375 * _18387;
                float _18474 = 0.48860299587249755859375 * _18375;
                float _18479 = 1.09254801273345947265625 * _18375;
                float _18482 = _18479 * _18381;
                float _18488 = (1.09254801273345947265625 * _18381) * _18387;
                float _18496 = 0.3153919875621795654296875 * (((3.0 * _18387) * _18387) - 1.0);
                float _18502 = _18479 * _18387;
                float _18516 = 0.546274006366729736328125 * ((_18375 * _18375) - (_18381 * _18381));
                int3 _18535 = _18102 - int3(1);
                int3 _18536 = min(_18109, _18535);
                int _18541 = _18102.x;
                int _18545 = _18102.y;
                int _18553 = _18365 + ((_18536.x + (_18541 * (_18536.y + (_18545 * _18536.z)))) * 4);
                float3 _18556 = float3(1.0) - _18113;
                float3 _18574 = (((((float3(_18536) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _18584 = dot(_18574 * rsqrt(fast::max(dot(_18574, _18574), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                float _18587 = _18556.x;
                float _18589 = _18556.y;
                float _18590 = _18587 * _18589;
                float _18592 = _18556.z;
                int _18616 = _18553 + 3;
                float _18602 = ((_18590 * _18592) * ((0.25 * (_18584 * _18584)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18616])[1u])).y > 0.5);
                int _18646 = _18553 + 1;
                int _18650 = _18553 + 2;
                float2 _18662 = float2(as_type<half2>(_1315._m0[_18553].y));
                float2 _18671 = float2(as_type<half2>(_1315._m0[_18646].x));
                float2 _18680 = float2(as_type<half2>(_1315._m0[_18646].w));
                float2 _18689 = float2(as_type<half2>(_1315._m0[_18650].z));
                float3 _18777 = (((((((float3(float2(as_type<half2>(_1315._m0[_18553].x)), _18662.x) * 0.2820949852466583251953125) + (float3(_18662.y, float2(as_type<half2>(_1315._m0[_18553].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_18553].w)), _18671.x) * _18471)) + (float3(_18671.y, float2(as_type<half2>(_1315._m0[_18646].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_18646].z)), _18680.x) * _18482)) + (float3(_18680.y, float2(as_type<half2>(_1315._m0[_18650].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_18650].y)), _18689.x) * _18496)) + (float3(_18689.y, float2(as_type<half2>(_1315._m0[_18650].w))) * _18502);
                int3 _18805 = min((_18109 + int3(1, 0, 0)), _18535);
                int _18822 = _18365 + ((_18805.x + (_18541 * (_18805.y + (_18545 * _18805.z)))) * 4);
                float3 _18843 = (((((float3(_18805) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _18853 = dot(_18843 * rsqrt(fast::max(dot(_18843, _18843), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                float _18859 = _18113.x * _18589;
                int _18885 = _18822 + 3;
                float _18871 = ((_18859 * _18592) * ((0.25 * (_18853 * _18853)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_18885])[1u])).y > 0.5);
                int _18915 = _18822 + 1;
                int _18919 = _18822 + 2;
                float2 _18931 = float2(as_type<half2>(_1315._m0[_18822].y));
                float2 _18940 = float2(as_type<half2>(_1315._m0[_18915].x));
                float2 _18949 = float2(as_type<half2>(_1315._m0[_18915].w));
                float2 _18958 = float2(as_type<half2>(_1315._m0[_18919].z));
                float3 _19046 = (((((((float3(float2(as_type<half2>(_1315._m0[_18822].x)), _18931.x) * 0.2820949852466583251953125) + (float3(_18931.y, float2(as_type<half2>(_1315._m0[_18822].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_18822].w)), _18940.x) * _18471)) + (float3(_18940.y, float2(as_type<half2>(_1315._m0[_18915].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_18915].z)), _18949.x) * _18482)) + (float3(_18949.y, float2(as_type<half2>(_1315._m0[_18919].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_18919].y)), _18958.x) * _18496)) + (float3(_18958.y, float2(as_type<half2>(_1315._m0[_18919].w))) * _18502);
                int3 _19074 = min((_18109 + int3(0, 1, 0)), _18535);
                int _19091 = _18365 + ((_19074.x + (_18541 * (_19074.y + (_18545 * _19074.z)))) * 4);
                float3 _19112 = (((((float3(_19074) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _19122 = dot(_19112 * rsqrt(fast::max(dot(_19112, _19112), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                float _19128 = _18587 * _18113.y;
                int _19154 = _19091 + 3;
                float _19140 = ((_19128 * _18592) * ((0.25 * (_19122 * _19122)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19154])[1u])).y > 0.5);
                int _19184 = _19091 + 1;
                int _19188 = _19091 + 2;
                float2 _19200 = float2(as_type<half2>(_1315._m0[_19091].y));
                float2 _19209 = float2(as_type<half2>(_1315._m0[_19184].x));
                float2 _19218 = float2(as_type<half2>(_1315._m0[_19184].w));
                float2 _19227 = float2(as_type<half2>(_1315._m0[_19188].z));
                float3 _19315 = (((((((float3(float2(as_type<half2>(_1315._m0[_19091].x)), _19200.x) * 0.2820949852466583251953125) + (float3(_19200.y, float2(as_type<half2>(_1315._m0[_19091].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_19091].w)), _19209.x) * _18471)) + (float3(_19209.y, float2(as_type<half2>(_1315._m0[_19184].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_19184].z)), _19218.x) * _18482)) + (float3(_19218.y, float2(as_type<half2>(_1315._m0[_19188].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_19188].y)), _19227.x) * _18496)) + (float3(_19227.y, float2(as_type<half2>(_1315._m0[_19188].w))) * _18502);
                int3 _19343 = min((_18109 + int3(1, 1, 0)), _18535);
                int _19360 = _18365 + ((_19343.x + (_18541 * (_19343.y + (_18545 * _19343.z)))) * 4);
                float3 _19381 = (((((float3(_19343) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _19391 = dot(_19381 * rsqrt(fast::max(dot(_19381, _19381), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                float _19397 = _18113.x * _18113.y;
                int _19423 = _19360 + 3;
                float _19409 = ((_19397 * _18592) * ((0.25 * (_19391 * _19391)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19423])[1u])).y > 0.5);
                int _19453 = _19360 + 1;
                int _19457 = _19360 + 2;
                float2 _19469 = float2(as_type<half2>(_1315._m0[_19360].y));
                float2 _19478 = float2(as_type<half2>(_1315._m0[_19453].x));
                float2 _19487 = float2(as_type<half2>(_1315._m0[_19453].w));
                float2 _19496 = float2(as_type<half2>(_1315._m0[_19457].z));
                float3 _19584 = (((((((float3(float2(as_type<half2>(_1315._m0[_19360].x)), _19469.x) * 0.2820949852466583251953125) + (float3(_19469.y, float2(as_type<half2>(_1315._m0[_19360].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_19360].w)), _19478.x) * _18471)) + (float3(_19478.y, float2(as_type<half2>(_1315._m0[_19453].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_19453].z)), _19487.x) * _18482)) + (float3(_19487.y, float2(as_type<half2>(_1315._m0[_19457].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_19457].y)), _19496.x) * _18496)) + (float3(_19496.y, float2(as_type<half2>(_1315._m0[_19457].w))) * _18502);
                int3 _19612 = min((_18109 + int3(0, 0, 1)), _18535);
                int _19629 = _18365 + ((_19612.x + (_18541 * (_19612.y + (_18545 * _19612.z)))) * 4);
                float3 _19650 = (((((float3(_19612) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _19660 = dot(_19650 * rsqrt(fast::max(dot(_19650, _19650), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                int _19692 = _19629 + 3;
                float _19678 = ((_18590 * _18113.z) * ((0.25 * (_19660 * _19660)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19692])[1u])).y > 0.5);
                int _19722 = _19629 + 1;
                int _19726 = _19629 + 2;
                float2 _19738 = float2(as_type<half2>(_1315._m0[_19629].y));
                float2 _19747 = float2(as_type<half2>(_1315._m0[_19722].x));
                float2 _19756 = float2(as_type<half2>(_1315._m0[_19722].w));
                float2 _19765 = float2(as_type<half2>(_1315._m0[_19726].z));
                float3 _19853 = (((((((float3(float2(as_type<half2>(_1315._m0[_19629].x)), _19738.x) * 0.2820949852466583251953125) + (float3(_19738.y, float2(as_type<half2>(_1315._m0[_19629].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_19629].w)), _19747.x) * _18471)) + (float3(_19747.y, float2(as_type<half2>(_1315._m0[_19722].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_19722].z)), _19756.x) * _18482)) + (float3(_19756.y, float2(as_type<half2>(_1315._m0[_19726].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_19726].y)), _19765.x) * _18496)) + (float3(_19765.y, float2(as_type<half2>(_1315._m0[_19726].w))) * _18502);
                float4 _18180 = (((float4((_18777 + (float3(float2(as_type<half2>(_1315._m0[_18616].x)), float2(as_type<half2>(_1315._m0[_18616].y)).x) * _18516)) * _18602, _18602) + float4((_19046 + (float3(float2(as_type<half2>(_1315._m0[_18885].x)), float2(as_type<half2>(_1315._m0[_18885].y)).x) * _18516)) * _18871, _18871)) + float4((_19315 + (float3(float2(as_type<half2>(_1315._m0[_19154].x)), float2(as_type<half2>(_1315._m0[_19154].y)).x) * _18516)) * _19140, _19140)) + float4((_19584 + (float3(float2(as_type<half2>(_1315._m0[_19423].x)), float2(as_type<half2>(_1315._m0[_19423].y)).x) * _18516)) * _19409, _19409)) + float4((_19853 + (float3(float2(as_type<half2>(_1315._m0[_19692].x)), float2(as_type<half2>(_1315._m0[_19692].y)).x) * _18516)) * _19678, _19678);
                int3 _19881 = min((_18109 + int3(1, 0, 1)), _18535);
                int _19898 = _18365 + ((_19881.x + (_18541 * (_19881.y + (_18545 * _19881.z)))) * 4);
                float3 _19919 = (((((float3(_19881) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _19929 = dot(_19919 * rsqrt(fast::max(dot(_19919, _19919), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                int _19961 = _19898 + 3;
                float _19947 = ((_18859 * _18113.z) * ((0.25 * (_19929 * _19929)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_19961])[1u])).y > 0.5);
                int _19991 = _19898 + 1;
                int _19995 = _19898 + 2;
                float2 _20007 = float2(as_type<half2>(_1315._m0[_19898].y));
                float2 _20016 = float2(as_type<half2>(_1315._m0[_19991].x));
                float2 _20025 = float2(as_type<half2>(_1315._m0[_19991].w));
                float2 _20034 = float2(as_type<half2>(_1315._m0[_19995].z));
                float3 _20122 = (((((((float3(float2(as_type<half2>(_1315._m0[_19898].x)), _20007.x) * 0.2820949852466583251953125) + (float3(_20007.y, float2(as_type<half2>(_1315._m0[_19898].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_19898].w)), _20016.x) * _18471)) + (float3(_20016.y, float2(as_type<half2>(_1315._m0[_19991].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_19991].z)), _20025.x) * _18482)) + (float3(_20025.y, float2(as_type<half2>(_1315._m0[_19995].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_19995].y)), _20034.x) * _18496)) + (float3(_20034.y, float2(as_type<half2>(_1315._m0[_19995].w))) * _18502);
                int3 _20150 = min((_18109 + int3(0, 1, 1)), _18535);
                int _20167 = _18365 + ((_20150.x + (_18541 * (_20150.y + (_18545 * _20150.z)))) * 4);
                float3 _20188 = (((((float3(_20150) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _20198 = dot(_20188 * rsqrt(fast::max(dot(_20188, _20188), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                int _20230 = _20167 + 3;
                float _20216 = ((_19128 * _18113.z) * ((0.25 * (_20198 * _20198)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20230])[1u])).y > 0.5);
                int _20260 = _20167 + 1;
                int _20264 = _20167 + 2;
                float2 _20276 = float2(as_type<half2>(_1315._m0[_20167].y));
                float2 _20285 = float2(as_type<half2>(_1315._m0[_20260].x));
                float2 _20294 = float2(as_type<half2>(_1315._m0[_20260].w));
                float2 _20303 = float2(as_type<half2>(_1315._m0[_20264].z));
                float3 _20391 = (((((((float3(float2(as_type<half2>(_1315._m0[_20167].x)), _20276.x) * 0.2820949852466583251953125) + (float3(_20276.y, float2(as_type<half2>(_1315._m0[_20167].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_20167].w)), _20285.x) * _18471)) + (float3(_20285.y, float2(as_type<half2>(_1315._m0[_20260].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_20260].z)), _20294.x) * _18482)) + (float3(_20294.y, float2(as_type<half2>(_1315._m0[_20264].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_20264].y)), _20303.x) * _18496)) + (float3(_20303.y, float2(as_type<half2>(_1315._m0[_20264].w))) * _18502);
                int3 _20419 = min((_18109 + int3(1)), _18535);
                int _20436 = _18365 + ((_20419.x + (_18541 * (_20419.y + (_18545 * _20419.z)))) * 4);
                float3 _20457 = (((((float3(_20419) + float3(0.5)) / _18061) * _18050) * 2.0) - _18050) - _18288;
                float _20467 = dot(_20457 * rsqrt(fast::max(dot(_20457, _20457), 1.0000000133514319600180897396058e-10)), _18388) + 1.0;
                int _20499 = _20436 + 3;
                float _20485 = ((_19397 * _18113.z) * ((0.25 * (_20467 * _20467)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1315._m0[_20499])[1u])).y > 0.5);
                int _20529 = _20436 + 1;
                int _20533 = _20436 + 2;
                float2 _20545 = float2(as_type<half2>(_1315._m0[_20436].y));
                float2 _20554 = float2(as_type<half2>(_1315._m0[_20529].x));
                float2 _20563 = float2(as_type<half2>(_1315._m0[_20529].w));
                float2 _20572 = float2(as_type<half2>(_1315._m0[_20533].z));
                float3 _20660 = (((((((float3(float2(as_type<half2>(_1315._m0[_20436].x)), _20545.x) * 0.2820949852466583251953125) + (float3(_20545.y, float2(as_type<half2>(_1315._m0[_20436].z))) * _18468)) + (float3(float2(as_type<half2>(_1315._m0[_20436].w)), _20554.x) * _18471)) + (float3(_20554.y, float2(as_type<half2>(_1315._m0[_20529].y))) * _18474)) + (float3(float2(as_type<half2>(_1315._m0[_20529].z)), _20563.x) * _18482)) + (float3(_20563.y, float2(as_type<half2>(_1315._m0[_20533].x))) * _18488)) + (float3(float2(as_type<half2>(_1315._m0[_20533].y)), _20572.x) * _18496)) + (float3(_20572.y, float2(as_type<half2>(_1315._m0[_20533].w))) * _18502);
                float4 _18219 = ((_18180 + float4((_20122 + (float3(float2(as_type<half2>(_1315._m0[_19961].x)), float2(as_type<half2>(_1315._m0[_19961].y)).x) * _18516)) * _19947, _19947)) + float4((_20391 + (float3(float2(as_type<half2>(_1315._m0[_20230].x)), float2(as_type<half2>(_1315._m0[_20230].y)).x) * _18516)) * _20216, _20216)) + float4((_20660 + (float3(float2(as_type<half2>(_1315._m0[_20499].x)), float2(as_type<half2>(_1315._m0[_20499].y)).x) * _18516)) * _20485, _20485);
                float _18223 = _18219.w;
                float3 _24684;
                if (_18223 > 9.9999997473787516355514526367188e-06)
                {
                    _24684 = mix(_24328, (fast::max(_18219.xyz, float3(0.0)) / float3(_18223)) * _18359.z, float3(_24515));
                }
                else
                {
                    _24684 = _24328;
                }
                _24683 = _24684;
            }
            _24329 = _24328;
        }
        else
        {
            _24329 = _24324;
        }
        _24360 = _24329 * _23674;
    }
    else
    {
        _24360 = mix(mix(_24227, _23506, float3(_2910._m1.y)) + (((_2910._m5.xyz * _5132.xyz) * (float3(1.0) + in.m_4344.yzw)) * in.m_4635.z), _317._m7.xyz, float3(_24313));
    }
    float3 _24361;
    if (_317._m33.w > 0.5)
    {
        _24361 = _24360 / (float3(1.0) + _24360);
    }
    else
    {
        _24361 = _24360;
    }
    out.m_5277 = float4(_24361, in.m_4002.w * in.m_4035.w);
    float2 _24514;
    do
    {
        if (in.m_5287.w <= 0.0)
        {
            _24514 = float2(0.0);
            break;
        }
        _24514 = ((in.m_5287.xy / float2(in.m_5287.w)) - (in.m_5286.xy / float2(in.m_5286.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_5285 = _24514;
    return out;
}

