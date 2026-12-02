// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 68b00a0837bd24ae
// glsl-fnv1a64: 3e99cbfaaa810ad9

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

struct _456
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

struct _1645
{
    uint _m0[1];
};

struct _1952
{
    uint4 _m0[1];
};

struct _3546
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

struct _4227
{
    float4 _m0[1024];
};

struct _4261
{
    float4 _m0[1024];
};

struct _4269
{
    float4 _m0[1024];
};

struct _4362
{
    uint4 _m0[1024];
};

struct _4383
{
    uint4 _m0[1024];
};

struct _4477
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _40091 = {};
constant float2 _40129 = {};
constant float4 _40144 = {};
constant float _43809 = {};

constant spvUnsafeArray<float3, 4> _1132 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1449 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1458 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2025 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3260 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4584 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7690 [[color(0)]];
    float2 m_7698 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4236 [[user(locn0)]];
    float3 m_3617 [[user(locn1)]];
    float2 m_6203 [[user(locn2)]];
    float4 m_6798 [[user(locn3)]];
    float3 m_3650 [[user(locn4)]];
    float4 m_7126 [[user(locn5)]];
    float4 m_7699 [[user(locn6)]];
    float4 m_7700 [[user(locn7)]];
    float4 m_3622 [[user(locn8)]];
    float4 m_6818 [[user(locn9)]];
    float4 m_7431 [[user(locn10)]];
    float3 m_3757 [[user(locn11)]];
    float3 m_3759 [[user(locn12)]];
    float3 m_3761 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3546& _3548 [[buffer(2)]], constant _4227& _4229 [[buffer(3)]], constant _4261& _4263 [[buffer(4)]], constant _4269& _4271 [[buffer(5)]], constant _4362& _4364 [[buffer(6)]], constant _4383& _4385 [[buffer(7)]], constant _456& _458 [[buffer(15)]], constant _4477& _4479 [[buffer(16)]], const device _1952& _1954 [[buffer(21)]], const device _1645& _1647 [[buffer(22)]], texture2d<float> _478 [[texture(0)]], texture2d<float> _6789 [[texture(1)]], texture2d<float> _7205 [[texture(2)]], texture2d<float> _4013 [[texture(3)]], texture2d<float> _6889 [[texture(4)]], texture2d<float> _7516 [[texture(5)]], texture2d<float> _3203 [[texture(6)]], texture2d<float> _3304 [[texture(7)]], sampler _478Smplr [[sampler(0)]], sampler _3205 [[sampler(1)]], sampler _3306 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6779 = float2(dot(_3548._m2.xy, in.m_6203) + _3548._m2.z, dot(_3548._m3.xy, in.m_6203) + _3548._m3.z);
    bool _6783 = _3548._m7.x > 0.0;
    float4 _40060;
    float3 _40078;
    float3 _40098;
    float2 _40117;
    float4 _40136;
    float2 _40161;
    float4 _40181;
    float2 _40208;
    float4 _40230;
    if (_6783)
    {
        float3 _7840 = fast::normalize(transpose(float3x3(in.m_3757, in.m_3759, in.m_3761)) * fast::normalize(in.m_3617));
        float3 _7846 = fast::max(abs(_7840) - float3(0.5), float3(0.0));
        float3 _7849 = _7846 * _7846;
        float3 _7861 = _7849 / float3(fast::max((_7849.x + _7849.y) + _7849.z, 9.9999999392252902907785028219223e-09));
        float3 _7864 = in.m_3650 * _3548._m7.x;
        float3 _7866 = dfdx(in.m_3650);
        float3 _7868 = _7866 * _3548._m7.x;
        float3 _7870 = dfdy(in.m_3650);
        float3 _7872 = _7870 * _3548._m7.x;
        bool _7931 = (_3548._m7.y > 0.5) && (_3548._m7.y < 1.5);
        float2 _40048;
        if (_7931)
        {
            _40048 = _7864.yz;
        }
        else
        {
            _40048 = float2(_7864.z, -_7864.y);
        }
        float2 _7880 = _40048 + _3548._m7.zw;
        bool _7948 = _3548._m7.y > 1.5;
        float2 _40049;
        if (_7948)
        {
            _40049 = _7864.zx;
        }
        else
        {
            _40049 = _7864.xz;
        }
        float2 _7885 = _40049 + _3548._m7.zw;
        float2 _40050;
        if (_7931)
        {
            _40050 = _7864.yx;
        }
        else
        {
            _40050 = float2(_7864.x, -_7864.y);
        }
        float2 _7890 = _40050 + _3548._m7.zw;
        float2 _40051;
        if (_7931)
        {
            _40051 = _7868.yz;
        }
        else
        {
            _40051 = float2(_7868.z, -_7868.y);
        }
        float2 _40052;
        if (_7931)
        {
            _40052 = _7872.yz;
        }
        else
        {
            _40052 = float2(_7872.z, -_7872.y);
        }
        float4 _7901 = float4(_40051, _40052);
        float2 _40053;
        if (_7948)
        {
            _40053 = _7868.zx;
        }
        else
        {
            _40053 = _7868.xz;
        }
        float2 _40054;
        if (_7948)
        {
            _40054 = _7872.zx;
        }
        else
        {
            _40054 = _7872.xz;
        }
        float4 _7912 = float4(_40053, _40054);
        float2 _40055;
        if (_7931)
        {
            _40055 = _7868.yx;
        }
        else
        {
            _40055 = float2(_7868.x, -_7868.y);
        }
        float2 _40056;
        if (_7931)
        {
            _40056 = _7872.yx;
        }
        else
        {
            _40056 = float2(_7872.x, -_7872.y);
        }
        float4 _7923 = float4(_40055, _40056);
        float _8087 = _7861.x;
        float4 _40057;
        if (_8087 > 0.0)
        {
            _40057 = _6789.sample(_3205, _7880, gradient2d(_7901.xy, _7901.zw)) * _8087;
        }
        else
        {
            _40057 = float4(0.0);
        }
        float _8106 = _7861.y;
        float4 _40058;
        if (_8106 > 0.0)
        {
            _40058 = _40057 + (_6789.sample(_3205, _7885, gradient2d(_7912.xy, _7912.zw)) * _8106);
        }
        else
        {
            _40058 = _40057;
        }
        float _8125 = _7861.z;
        float4 _40059;
        if (_8125 > 0.0)
        {
            _40059 = _40058 + (_6789.sample(_3205, _7890, gradient2d(_7923.xy, _7923.zw)) * _8125);
        }
        else
        {
            _40059 = _40058;
        }
        _40230 = _7923;
        _40208 = _7890;
        _40181 = _7912;
        _40161 = _7885;
        _40136 = _7901;
        _40117 = _7880;
        _40098 = _7861;
        _40078 = _7840;
        _40060 = _40059;
    }
    else
    {
        _40230 = _40144;
        _40208 = _40129;
        _40181 = _40144;
        _40161 = _40129;
        _40136 = _40144;
        _40117 = _40129;
        _40098 = _40091;
        _40078 = _40091;
        _40060 = _6789.sample(_3205, _6779);
    }
    float3 _6822 = ((in.m_6798.xyz * _3548._m0.xyz) * _40060.xyz) * in.m_6818.xyz;
    float3 _40063;
    if (_3548._m1.x > 0.5)
    {
        float2 _6837 = floor(in.m_4236.xz * float2(0.5));
        _40063 = _6822 * ((mod(abs(_6837.x + _6837.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _40063 = _6822;
    }
    float3 _40399;
    float _40979;
    float2 _41052;
    if (_3548._m3.w > 0.5)
    {
        float3 _8202;
        float2 _8209;
        float _40061;
        do
        {
            float3 _8173 = float4(_3548._m2.w, _3548._m3.w, 0.0, 0.0).xyy;
            float3 _8176 = floor(_8173 * float3(1.52587890625e-05));
            float3 _8181 = _8173 - (_8176 * 65536.0);
            float3 _8184 = floor(_8181 * float3(0.00390625));
            float3 _8192 = _8181 - (_8184 * 256.0);
            _8202 = (float3(_8192.x, _8184.x, _8176.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8209 = float2(_8192.y, _8184.y) * float2(0.0039215688593685626983642578125);
            float _8212 = _8176.y - 128.0;
            float _8218 = floor(_8212 * 0.03125) * 0.3333333432674407958984375;
            float3 _8224 = fast::normalize(in.m_3617);
            float _8228 = dot(_8224, in.m_3622.xyz);
            float _8240 = (_8228 / fast::max(length(in.m_3622.xyz - (_8224 * _8228)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8240) < (-2.0))
            {
                _40061 = 0.0;
                break;
            }
            float3 _8248 = in.m_3650 * (4.0 * exp2(mod(_8212, 32.0) * 0.3333333432674407958984375));
            float3 _8292 = floor(_8248);
            float3 _8295 = _8248 - _8292;
            float3 _8303 = (_8295 * _8295) * (float3(3.0) - (_8295 * 2.0));
            uint3 _8370 = uint3(int3(_8292));
            uint _8383 = (((_8370.x * 1597334677u) ^ (_8370.y * 3812015801u)) ^ (_8370.z * 2798796415u)) * 1597334677u;
            uint3 _8398 = uint3(int3(_8292 + float3(1.0, 0.0, 0.0)));
            uint _8411 = (((_8398.x * 1597334677u) ^ (_8398.y * 3812015801u)) ^ (_8398.z * 2798796415u)) * 1597334677u;
            float _8312 = _8303.x;
            uint3 _8426 = uint3(int3(_8292 + float3(0.0, 1.0, 0.0)));
            uint _8439 = (((_8426.x * 1597334677u) ^ (_8426.y * 3812015801u)) ^ (_8426.z * 2798796415u)) * 1597334677u;
            uint3 _8454 = uint3(int3(_8292 + float3(1.0, 1.0, 0.0)));
            uint _8467 = (((_8454.x * 1597334677u) ^ (_8454.y * 3812015801u)) ^ (_8454.z * 2798796415u)) * 1597334677u;
            float _8328 = _8303.y;
            uint3 _8482 = uint3(int3(_8292 + float3(0.0, 0.0, 1.0)));
            uint _8495 = (((_8482.x * 1597334677u) ^ (_8482.y * 3812015801u)) ^ (_8482.z * 2798796415u)) * 1597334677u;
            uint3 _8510 = uint3(int3(_8292 + float3(1.0, 0.0, 1.0)));
            uint _8523 = (((_8510.x * 1597334677u) ^ (_8510.y * 3812015801u)) ^ (_8510.z * 2798796415u)) * 1597334677u;
            uint3 _8538 = uint3(int3(_8292 + float3(0.0, 1.0, 1.0)));
            uint _8551 = (((_8538.x * 1597334677u) ^ (_8538.y * 3812015801u)) ^ (_8538.z * 2798796415u)) * 1597334677u;
            uint3 _8566 = uint3(int3(_8292 + float3(1.0)));
            uint _8579 = (((_8566.x * 1597334677u) ^ (_8566.y * 3812015801u)) ^ (_8566.z * 2798796415u)) * 1597334677u;
            float3 _8254 = (_8248 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8605 = floor(_8254);
            float3 _8608 = _8254 - _8605;
            float3 _8616 = (_8608 * _8608) * (float3(3.0) - (_8608 * 2.0));
            uint3 _8683 = uint3(int3(_8605));
            uint _8696 = (((_8683.x * 1597334677u) ^ (_8683.y * 3812015801u)) ^ (_8683.z * 2798796415u)) * 1597334677u;
            uint3 _8711 = uint3(int3(_8605 + float3(1.0, 0.0, 0.0)));
            uint _8724 = (((_8711.x * 1597334677u) ^ (_8711.y * 3812015801u)) ^ (_8711.z * 2798796415u)) * 1597334677u;
            float _8625 = _8616.x;
            uint3 _8739 = uint3(int3(_8605 + float3(0.0, 1.0, 0.0)));
            uint _8752 = (((_8739.x * 1597334677u) ^ (_8739.y * 3812015801u)) ^ (_8739.z * 2798796415u)) * 1597334677u;
            uint3 _8767 = uint3(int3(_8605 + float3(1.0, 1.0, 0.0)));
            uint _8780 = (((_8767.x * 1597334677u) ^ (_8767.y * 3812015801u)) ^ (_8767.z * 2798796415u)) * 1597334677u;
            float _8641 = _8616.y;
            uint3 _8795 = uint3(int3(_8605 + float3(0.0, 0.0, 1.0)));
            uint _8808 = (((_8795.x * 1597334677u) ^ (_8795.y * 3812015801u)) ^ (_8795.z * 2798796415u)) * 1597334677u;
            uint3 _8823 = uint3(int3(_8605 + float3(1.0, 0.0, 1.0)));
            uint _8836 = (((_8823.x * 1597334677u) ^ (_8823.y * 3812015801u)) ^ (_8823.z * 2798796415u)) * 1597334677u;
            uint3 _8851 = uint3(int3(_8605 + float3(0.0, 1.0, 1.0)));
            uint _8864 = (((_8851.x * 1597334677u) ^ (_8851.y * 3812015801u)) ^ (_8851.z * 2798796415u)) * 1597334677u;
            uint3 _8879 = uint3(int3(_8605 + float3(1.0)));
            uint _8892 = (((_8879.x * 1597334677u) ^ (_8879.y * 3812015801u)) ^ (_8879.z * 2798796415u)) * 1597334677u;
            float _8259 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8218);
            float _8263 = ((mix(mix(mix(float((_8383 ^ (_8383 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8411 ^ (_8411 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8312), mix(float((_8439 ^ (_8439 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8467 ^ (_8467 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8312), _8328), mix(mix(float((_8495 ^ (_8495 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8523 ^ (_8523 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8312), mix(float((_8551 ^ (_8551 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8579 ^ (_8579 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8312), _8328), _8303.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8696 ^ (_8696 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8724 ^ (_8724 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8625), mix(float((_8752 ^ (_8752 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8780 ^ (_8780 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8625), _8641), mix(mix(float((_8808 ^ (_8808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8836 ^ (_8836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8625), mix(float((_8864 ^ (_8864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8892 ^ (_8892 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8625), _8641), _8616.z) * 0.3499999940395355224609375)) - 0.5;
            _40061 = smoothstep(-_8259, _8259, (_8240 + (-24.450000762939453125)) + (_8263 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8218)));
            break;
        } while(false);
        _41052 = _8209;
        _40979 = _40061;
        _40399 = mix(_40063, (in.m_6798.xyz * _8202) * mix(float3(1.0), _40060.xyz * 2.0, float3(0.5)), float3(_40061));
    }
    else
    {
        _41052 = float2(0.0);
        _40979 = 0.0;
        _40399 = _40063;
    }
    float3 _6879 = fast::normalize(in.m_3617);
    bool _6883 = _3548._m6.w < (-0.5);
    float3 _40067;
    float3 _40075;
    float4 _40863;
    if (_6883)
    {
        float4 _6894 = _6889.sample(_3205, in.m_6203);
        float3 _6904 = in.m_3622.xyz - (_6879 * dot(_6879, in.m_3622.xyz));
        float3 _40066;
        if (dot(_6904, _6904) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6912 = fast::normalize(_6904);
            _40066 = fast::normalize(((_6912 * ((_6894.x * 2.0) - 1.0)) + ((cross(_6879, _6912) * ((in.m_3622.w < 0.0) ? (-1.0) : 1.0)) * ((_6894.y * 2.0) - 1.0))) + (_6879 * ((_6894.z * 2.0) - 1.0)));
        }
        else
        {
            _40066 = _6879;
        }
        float3 _40093;
        if (_6783)
        {
            _40093 = fast::normalize(transpose(float3x3(in.m_3757, in.m_3759, in.m_3761)) * _40066);
        }
        else
        {
            _40093 = _40078;
        }
        _40863 = _6894;
        _40075 = _40093;
        _40067 = _40066;
    }
    else
    {
        _40863 = float4(0.5, 0.5, 1.0, 1.0);
        _40075 = _40078;
        _40067 = _6879;
    }
    bool _6968 = _3548._m6.y > 0.5;
    float3 _40253;
    if (_6968 && _6783)
    {
        bool _8939 = (_3548._m7.y > 0.5) && (_3548._m7.y < 1.5);
        float3 _8942 = sign(_40075 + float3(9.9999999747524270787835121154785e-07));
        float3 _40199;
        if (_40098.x > 0.0)
        {
            bool3 _8948 = bool3(_8939);
            float3 _8949 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8948);
            float3 _8952 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8948);
            float3 _8957 = float3(_8942.x, 0.0, 0.0);
            float4 _9070 = _4013.sample(_3205, _40117, gradient2d(_40136.xy, _40136.zw));
            float3 _40149;
            if (_3548._m6.z > 0.5)
            {
                float2 _40148;
                if (_3548._m6.z > 1.5)
                {
                    _40148 = _9070.xw;
                }
                else
                {
                    _40148 = _9070.xy;
                }
                float2 _9132 = (_40148 * 2.0) - float2(1.0);
                _40149 = float3(_9132, sqrt(fast::clamp(1.0 - dot(_9132, _9132), 0.0, 1.0)));
            }
            else
            {
                _40149 = (_9070.xyz * 2.0) - float3(1.0);
            }
            float2 _9154 = _40149.xy * _3548._m4.z;
            float3 _37727 = _40149;
            _37727.x = _9154.x;
            _37727.y = _9154.y;
            float3 _9082 = float3(dot(_40075, _8949), dot(_40075, _8952), dot(_40075, _8957)) + float3(0.0, 0.0, 1.0);
            float3 _9084 = _37727 * float3(-1.0, -1.0, 1.0);
            float3 _9095 = ((_9082 * dot(_9082, _9084)) / float3(_9082.z)) - _9084;
            _40199 = (((_8949 * _9095.x) + (_8952 * _9095.y)) + (_8957 * _9095.z)) * _40098.x;
        }
        else
        {
            _40199 = float3(0.0);
        }
        float3 _40248;
        if (_40098.y > 0.0)
        {
            bool3 _8973 = bool3(_3548._m7.y > 1.5);
            float3 _8974 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8973);
            float3 _8978 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8973);
            float3 _8983 = float3(0.0, _8942.y, 0.0);
            float4 _9175 = _4013.sample(_3205, _40161, gradient2d(_40181.xy, _40181.zw));
            float3 _40193;
            if (_3548._m6.z > 0.5)
            {
                float2 _40192;
                if (_3548._m6.z > 1.5)
                {
                    _40192 = _9175.xw;
                }
                else
                {
                    _40192 = _9175.xy;
                }
                float2 _9237 = (_40192 * 2.0) - float2(1.0);
                _40193 = float3(_9237, sqrt(fast::clamp(1.0 - dot(_9237, _9237), 0.0, 1.0)));
            }
            else
            {
                _40193 = (_9175.xyz * 2.0) - float3(1.0);
            }
            float2 _9259 = _40193.xy * _3548._m4.z;
            float3 _37738 = _40193;
            _37738.x = _9259.x;
            _37738.y = _9259.y;
            float3 _9187 = float3(dot(_40075, _8974), dot(_40075, _8978), dot(_40075, _8983)) + float3(0.0, 0.0, 1.0);
            float3 _9189 = _37738 * float3(-1.0, -1.0, 1.0);
            float3 _9200 = ((_9187 * dot(_9187, _9189)) / float3(_9187.z)) - _9189;
            _40248 = _40199 + ((((_8974 * _9200.x) + (_8978 * _9200.y)) + (_8983 * _9200.z)) * _40098.y);
        }
        else
        {
            _40248 = _40199;
        }
        float3 _40249;
        if (_40098.z > 0.0)
        {
            bool3 _8998 = bool3(_8939);
            float3 _8999 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8998);
            float3 _9002 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8998);
            float3 _9007 = float3(0.0, 0.0, _8942.z);
            float4 _9280 = _4013.sample(_3205, _40208, gradient2d(_40230.xy, _40230.zw));
            float3 _40242;
            if (_3548._m6.z > 0.5)
            {
                float2 _40241;
                if (_3548._m6.z > 1.5)
                {
                    _40241 = _9280.xw;
                }
                else
                {
                    _40241 = _9280.xy;
                }
                float2 _9342 = (_40241 * 2.0) - float2(1.0);
                _40242 = float3(_9342, sqrt(fast::clamp(1.0 - dot(_9342, _9342), 0.0, 1.0)));
            }
            else
            {
                _40242 = (_9280.xyz * 2.0) - float3(1.0);
            }
            float2 _9364 = _40242.xy * _3548._m4.z;
            float3 _37749 = _40242;
            _37749.x = _9364.x;
            _37749.y = _9364.y;
            float3 _9292 = float3(dot(_40075, _8999), dot(_40075, _9002), dot(_40075, _9007)) + float3(0.0, 0.0, 1.0);
            float3 _9294 = _37749 * float3(-1.0, -1.0, 1.0);
            float3 _9305 = ((_9292 * dot(_9292, _9294)) / float3(_9292.z)) - _9294;
            _40249 = _40248 + ((((_8999 * _9305.x) + (_9002 * _9305.y)) + (_9007 * _9305.z)) * _40098.z);
        }
        else
        {
            _40249 = _40248;
        }
        float3 _9028 = cross(in.m_3757, in.m_3759);
        _40253 = fast::normalize((float3x3(cross(in.m_3759, in.m_3761), cross(in.m_3761, in.m_3757), _9028) * _40249) * ((dot(_9028, in.m_3761) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _40254;
        if (_6968)
        {
            float3 _6989 = in.m_3622.xyz - (_40067 * dot(_40067, in.m_3622.xyz));
            float3 _40255;
            if (dot(_6989, _6989) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6997 = fast::normalize(_6989);
                float4 _7012 = _4013.sample(_3205, _6779);
                float3 _40070;
                if (_3548._m6.z > 0.5)
                {
                    float2 _40069;
                    if (_3548._m6.z > 1.5)
                    {
                        _40069 = _7012.xw;
                    }
                    else
                    {
                        _40069 = _7012.xy;
                    }
                    float2 _7033 = (_40069 * 2.0) - float2(1.0);
                    _40070 = float3(_7033, sqrt(fast::clamp(1.0 - dot(_7033, _7033), 0.0, 1.0)));
                }
                else
                {
                    _40070 = (_7012.xyz * 2.0) - float3(1.0);
                }
                float2 _7055 = _40070.xy * _3548._m4.z;
                _40255 = fast::normalize(((_6997 * _7055.x) + ((cross(_40067, _6997) * ((in.m_3622.w < 0.0) ? (-1.0) : 1.0)) * _7055.y)) + (_40067 * _40070.z));
            }
            else
            {
                _40255 = _40067;
            }
            _40254 = _40255;
        }
        else
        {
            _40254 = _40067;
        }
        _40253 = _40254;
    }
    bool _7078 = _3548._m5.w > 0.5;
    float _40250;
    if (_7078)
    {
        _40250 = fast::clamp(_3548._m1.z, 0.0, 1.0);
    }
    else
    {
        _40250 = 0.0;
    }
    bool _7094;
    if (_7078)
    {
        _7094 = !gl_FrontFacing;
    }
    else
    {
        _7094 = _7078;
    }
    float3 _41135;
    if (_7094 && (_40250 <= 0.0))
    {
        _41135 = -_40253;
    }
    else
    {
        _41135 = _40253;
    }
    float3 _7106 = fast::normalize(_458._m4.xyz);
    float3 _7112 = _458._m6.xyz - in.m_4236;
    float3 _7113 = fast::normalize(_7112);
    float3 _7118 = fast::normalize(_7106 + _7113);
    float3 _7124 = _6879 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _7129 = in.m_7126.x > 0.5;
    float3 _41117;
    float _41188;
    if ((_458._m5.w > 0.5) && _7129)
    {
        float _9406;
        float _40333;
        float3 _40334;
        do
        {
            int _9398 = int(_458._m21.x);
            _9406 = dot(_458._m20.xyz, in.m_4236) + _458._m20.w;
            int _40256;
            _40256 = 0;
            for (;;)
            {
                bool _9412 = _40256 < (_9398 - 1);
                bool _9420;
                if (_9412)
                {
                    _9420 = _9406 > _458._m16[_40256];
                }
                else
                {
                    _9420 = _9412;
                }
                if (_9420)
                {
                    _40256++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9406 > _458._m16[_40256])
            {
                _40334 = float3(1.0);
                _40333 = 1.0;
                break;
            }
            float _9541;
            bool _9542;
            float _9438 = dot(_7124, _7106);
            float _9444 = sqrt(fast::max(1.0 - (_9438 * _9438), 0.0));
            float _40258;
            do
            {
                _9541 = _458._m25.z;
                _9542 = _9541 <= 0.0;
                if (_9542)
                {
                    _40258 = _458._m22.z;
                    break;
                }
                _40258 = fast::max(_458._m25.w * (length(float3(_458._m14[_40256][0].x, _458._m14[_40256][1].x, _458._m14[_40256][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                break;
            } while(false);
            float _40276;
            do
            {
                float4 _9599 = _458._m14[_40256] * float4(in.m_4236 + (_7124 * (_458._m18[_40256] * (1.0 + (_40258 * _9444)))), 1.0);
                float _9602 = _9599.x;
                bool _9603 = _9602 < 0.0;
                bool _9610;
                if (!_9603)
                {
                    _9610 = _9602 > 1.0;
                }
                else
                {
                    _9610 = _9603;
                }
                bool _9617;
                if (!_9610)
                {
                    _9617 = _9599.y < 0.0;
                }
                else
                {
                    _9617 = _9610;
                }
                bool _9624;
                if (!_9617)
                {
                    _9624 = _9599.y > 1.0;
                }
                else
                {
                    _9624 = _9617;
                }
                if (_9624)
                {
                    _40276 = 1.0;
                    break;
                }
                float2 _9637 = float2(float(_40256 & 1), float(_40256 >> 1)) * _458._m23.xy;
                float _9644 = fast::min(_9599.z, 1.0) - _458._m19[_40256];
                float2 _9667 = _9637 + (_9599.xy * _458._m23.xy);
                float2 _9680 = _458._m22.xy * 0.5;
                float4 _9693 = float4(_9637 + _9680, (_9637 + _458._m23.xy) - _9680);
                float _40274;
                do
                {
                    int _9710 = int(_9541);
                    if (_9710 > 0)
                    {
                        float2 _9744 = _458._m22.xy * _40258;
                        float _9746 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _9754 = 1.0 / float(_9710);
                        float _40272;
                        float _40273;
                        float2 _40275;
                        _40275 = float2(cos(_9746), sin(_9746));
                        _40273 = 0.0;
                        _40272 = 0.0;
                        for (int _40271 = 0; _40271 < _9710; )
                        {
                            float _9765 = (float(_40271) + 0.5) * _9754;
                            float _9772 = 1.0 - (0.5 * _9765);
                            float2 _9782 = fast::clamp(_9667 + ((_40275 * sqrt(_9765)) * _9744), _9693.xy, _9693.zw);
                            _40275 = float2((_40275.x * (-0.7373688220977783203125)) - (_40275.y * 0.675490319728851318359375), (_40275.x * 0.675490319728851318359375) + (_40275.y * (-0.7373688220977783203125)));
                            _40273 += _9772;
                            _40272 += (_9772 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9782, _9644).xy, _9644));
                            _40271++;
                            continue;
                        }
                        _40274 = _40272 / _40273;
                        break;
                    }
                    float _40270;
                    do
                    {
                        int _9858 = int(_458._m22.z);
                        if (_9858 <= 0)
                        {
                            _40270 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_9667, _9693.xy, _9693.zw), _9644).xy, _9644);
                            break;
                        }
                        float2 _9881 = (_9667 / _458._m22.xy) + float2(0.5);
                        float2 _9882 = floor(_9881);
                        float2 _9887 = _9881 - _9882;
                        float2 _9890 = _9882 - float2(0.5);
                        bool _9894 = _9858 == 1;
                        spvUnsafeArray<float2, 3> _9842;
                        spvUnsafeArray<float2, 3> _9843;
                        if (_9894)
                        {
                            float2 _9897 = _9887 * 2.0;
                            _9842[0] = float2(3.0) - _9897;
                            _9842[1] = float2(1.0) + _9897;
                            _9843[0] = ((float2(2.0) - _9887) / _9842[0]) - float2(1.0);
                            _9843[1] = (_9887 / _9842[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9924 = _9887 * 3.0;
                            _9842[0] = float2(4.0) - _9924;
                            _9842[1] = float2(7.0);
                            _9842[2] = float2(1.0) + _9924;
                            _9843[0] = ((float2(3.0) - (_9887 * 2.0)) / _9842[0]) - float2(2.0);
                            _9843[1] = (float2(3.0) + _9887) / _9842[1];
                            _9843[2] = (_9887 / _9842[2]) + float2(2.0);
                        }
                        int _43824 = _9894 ? 2 : 3;
                        int _40260;
                        float _40263;
                        _40263 = 0.0;
                        _40260 = 0;
                        float _40269;
                        for (; _40260 < _43824; _40263 = _40269, _40260++)
                        {
                            _40269 = _40263;
                            for (int _40266 = 0; _40266 < _43824; )
                            {
                                float2 _9986 = fast::clamp(_458._m22.xy * (_9890 + float2(_9843[_40266].x, _9843[_40260].y)), _9693.xy, _9693.zw);
                                _40269 += ((_9842[_40266].x * _9842[_40260].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9986, _9644).xy, _9644));
                                _40266++;
                                continue;
                            }
                        }
                        _40270 = _40263 * (_9894 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _40274 = _40270;
                    break;
                } while(false);
                _40276 = _40274;
                break;
            } while(false);
            float3 _40328;
            float _40331;
            if (_9406 > _458._m17[_40256])
            {
                float _9480 = (_9406 - _458._m17[_40256]) / (_458._m16[_40256] - _458._m17[_40256]);
                int _9482 = _40256 + 1;
                float3 _40329;
                float _40332;
                if (_9482 < _9398)
                {
                    float _40287;
                    do
                    {
                        if (_9542)
                        {
                            _40287 = _458._m22.z;
                            break;
                        }
                        _40287 = fast::max(_458._m25.w * (length(float3(_458._m14[_9482][0].x, _458._m14[_9482][1].x, _458._m14[_9482][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                        break;
                    } while(false);
                    float _40306;
                    do
                    {
                        float4 _10085 = _458._m14[_9482] * float4(in.m_4236 + (_7124 * (_458._m18[_9482] * (1.0 + (_40287 * _9444)))), 1.0);
                        float _10088 = _10085.x;
                        bool _10089 = _10088 < 0.0;
                        bool _10096;
                        if (!_10089)
                        {
                            _10096 = _10088 > 1.0;
                        }
                        else
                        {
                            _10096 = _10089;
                        }
                        bool _10103;
                        if (!_10096)
                        {
                            _10103 = _10085.y < 0.0;
                        }
                        else
                        {
                            _10103 = _10096;
                        }
                        bool _10110;
                        if (!_10103)
                        {
                            _10110 = _10085.y > 1.0;
                        }
                        else
                        {
                            _10110 = _10103;
                        }
                        if (_10110)
                        {
                            _40306 = 1.0;
                            break;
                        }
                        float2 _10123 = float2(float(_9482 & 1), float(_9482 >> 1)) * _458._m23.xy;
                        float _10130 = fast::min(_10085.z, 1.0) - _458._m19[_9482];
                        float2 _10153 = _10123 + (_10085.xy * _458._m23.xy);
                        float2 _10166 = _458._m22.xy * 0.5;
                        float4 _10179 = float4(_10123 + _10166, (_10123 + _458._m23.xy) - _10166);
                        float _40304;
                        do
                        {
                            int _10196 = int(_9541);
                            if (_10196 > 0)
                            {
                                float2 _10230 = _458._m22.xy * _40287;
                                float _10232 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10240 = 1.0 / float(_10196);
                                float _40302;
                                float _40303;
                                float2 _40305;
                                _40305 = float2(cos(_10232), sin(_10232));
                                _40303 = 0.0;
                                _40302 = 0.0;
                                for (int _40301 = 0; _40301 < _10196; )
                                {
                                    float _10251 = (float(_40301) + 0.5) * _10240;
                                    float _10258 = 1.0 - (0.5 * _10251);
                                    float2 _10268 = fast::clamp(_10153 + ((_40305 * sqrt(_10251)) * _10230), _10179.xy, _10179.zw);
                                    _40305 = float2((_40305.x * (-0.7373688220977783203125)) - (_40305.y * 0.675490319728851318359375), (_40305.x * 0.675490319728851318359375) + (_40305.y * (-0.7373688220977783203125)));
                                    _40303 += _10258;
                                    _40302 += (_10258 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10268, _10130).xy, _10130));
                                    _40301++;
                                    continue;
                                }
                                _40304 = _40302 / _40303;
                                break;
                            }
                            float _40300;
                            do
                            {
                                int _10344 = int(_458._m22.z);
                                if (_10344 <= 0)
                                {
                                    _40300 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_10153, _10179.xy, _10179.zw), _10130).xy, _10130);
                                    break;
                                }
                                float2 _10367 = (_10153 / _458._m22.xy) + float2(0.5);
                                float2 _10368 = floor(_10367);
                                float2 _10373 = _10367 - _10368;
                                float2 _10376 = _10368 - float2(0.5);
                                bool _10380 = _10344 == 1;
                                spvUnsafeArray<float2, 3> _10328;
                                spvUnsafeArray<float2, 3> _10329;
                                if (_10380)
                                {
                                    float2 _10383 = _10373 * 2.0;
                                    _10328[0] = float2(3.0) - _10383;
                                    _10328[1] = float2(1.0) + _10383;
                                    _10329[0] = ((float2(2.0) - _10373) / _10328[0]) - float2(1.0);
                                    _10329[1] = (_10373 / _10328[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10410 = _10373 * 3.0;
                                    _10328[0] = float2(4.0) - _10410;
                                    _10328[1] = float2(7.0);
                                    _10328[2] = float2(1.0) + _10410;
                                    _10329[0] = ((float2(3.0) - (_10373 * 2.0)) / _10328[0]) - float2(2.0);
                                    _10329[1] = (float2(3.0) + _10373) / _10328[1];
                                    _10329[2] = (_10373 / _10328[2]) + float2(2.0);
                                }
                                int _43826 = _10380 ? 2 : 3;
                                int _40290;
                                float _40293;
                                _40293 = 0.0;
                                _40290 = 0;
                                float _40299;
                                for (; _40290 < _43826; _40293 = _40299, _40290++)
                                {
                                    _40299 = _40293;
                                    for (int _40296 = 0; _40296 < _43826; )
                                    {
                                        float2 _10472 = fast::clamp(_458._m22.xy * (_10376 + float2(_10329[_40296].x, _10329[_40290].y)), _10179.xy, _10179.zw);
                                        _40299 += ((_10328[_40296].x * _10328[_40290].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10472, _10130).xy, _10130));
                                        _40296++;
                                        continue;
                                    }
                                }
                                _40300 = _40293 * (_10380 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _40304 = _40300;
                            break;
                        } while(false);
                        _40306 = _40304;
                        break;
                    } while(false);
                    _40332 = mix(_40276, _40306, _9480);
                    _40329 = mix(_1132[_40256], _1132[_9482], float3(_9480));
                }
                else
                {
                    _40332 = mix(_40276, 1.0, _9480);
                    _40329 = _1132[_40256];
                }
                _40331 = _40332;
                _40328 = _40329;
            }
            else
            {
                _40331 = _40276;
                _40328 = _1132[_40256];
            }
            _40334 = select(float3(1.0), _40328, bool3(_458._m22.w > 0.5));
            _40333 = _40331;
            break;
        } while(false);
        float _41189;
        if (_40333 > 0.0)
        {
            float _40379;
            do
            {
                float _10529 = smoothstep(0.0, 0.100000001490116119384765625, dot(_7124, _7106));
                if ((_458._m21.y < 0.5) || (_10529 <= 0.0))
                {
                    _40379 = 1.0;
                    break;
                }
                int _10540 = int(_458._m24.w);
                int2 _10543 = int2(gl_FragCoord.xy);
                float2 _10550 = float2(_10543) / float2(float(1 << _10540));
                int2 _10554 = _10543 >> int2(_10540);
                int _10557 = int(_458._m21.y);
                float _10568 = (0.00999999977648258209228515625 * _9406) + 0.00200000009499490261077880859375;
                float _40363;
                float _40364;
                _40364 = 0.0;
                _40363 = 0.0;
                float _40370;
                float _40374;
                for (int _40362 = -1; _40362 <= 1; _40364 = _40370, _40363 = _40374, _40362++)
                {
                    _40374 = _40363;
                    _40370 = _40364;
                    float _43437;
                    float _43438;
                    for (int _40365 = -1; _40365 <= 1; _40374 = _43438, _40370 = _43437, _40365++)
                    {
                        int2 _10583 = _10554 + int2(_40365, _40362);
                        int _10585 = _10583.x;
                        bool _10586 = _10585 < 0;
                        bool _10593;
                        if (!_10586)
                        {
                            _10593 = _10583.y < 0;
                        }
                        else
                        {
                            _10593 = _10586;
                        }
                        bool _10601;
                        if (!_10593)
                        {
                            _10601 = _10585 >= _10557;
                        }
                        else
                        {
                            _10601 = _10593;
                        }
                        if (_10601)
                        {
                            _43438 = _40374;
                            _43437 = _40370;
                            continue;
                        }
                        float2 _10610 = fast::max(float2(1.5) - abs(_10550 - float2(_10583)), float2(0.0));
                        float _10615 = _10610.x * _10610.y;
                        int _10622 = (_10583.y * _10557) + _10585;
                        bool _10626 = _10615 <= 0.0;
                        bool _10638;
                        if (!_10626)
                        {
                            _10638 = abs(as_type<float>(_1647._m0[_10622] & 4294967040u) - _9406) > _10568;
                        }
                        else
                        {
                            _10638 = _10626;
                        }
                        if (_10638)
                        {
                            _43438 = _40374;
                            _43437 = _40370;
                            continue;
                        }
                        _43438 = _40374 + _10615;
                        _43437 = _40370 + (_10615 * float(_1647._m0[_10622] & 255u));
                    }
                }
                if (_40363 <= 0.0)
                {
                    _40379 = 1.0;
                    break;
                }
                _40379 = mix(1.0, _40364 / (255.0 * _40363), _10529);
                break;
            } while(false);
            _41189 = _40333 * _40379;
        }
        else
        {
            _41189 = _40333;
        }
        _41188 = _41189;
        _41117 = _40399 * _40334;
    }
    else
    {
        _41188 = 1.0;
        _41117 = _40399;
    }
    float3 _7168 = _458._m5.xyz * _458._m4.w;
    float _40810;
    if (_3548._m6.w > 0.5)
    {
        _40810 = 1.0;
    }
    else
    {
        float4 _40809;
        if (_6783)
        {
            float4 _40705;
            if (_40098.x > 0.0)
            {
                _40705 = _6889.sample(_3205, _40117, gradient2d(_40136.xy, _40136.zw)) * _40098.x;
            }
            else
            {
                _40705 = float4(0.0);
            }
            float4 _40807;
            if (_40098.y > 0.0)
            {
                _40807 = _40705 + (_6889.sample(_3205, _40161, gradient2d(_40181.xy, _40181.zw)) * _40098.y);
            }
            else
            {
                _40807 = _40705;
            }
            float4 _40808;
            if (_40098.z > 0.0)
            {
                _40808 = _40807 + (_6889.sample(_3205, _40208, gradient2d(_40230.xy, _40230.zw)) * _40098.z);
            }
            else
            {
                _40808 = _40807;
            }
            _40809 = _40808;
        }
        else
        {
            _40809 = _6889.sample(_3205, _6779);
        }
        _40810 = 1.0 + (_3548._m4.w * (_40809.x - 1.0));
    }
    float _40916;
    if (_6883)
    {
        float4 _40849;
        if (_6783)
        {
            float4 _40835;
            if (_40098.x > 0.0)
            {
                _40835 = _7205.sample(_3205, _40117, gradient2d(_40136.xy, _40136.zw)) * _40098.x;
            }
            else
            {
                _40835 = float4(0.0);
            }
            float4 _40847;
            if (_40098.y > 0.0)
            {
                _40847 = _40835 + (_7205.sample(_3205, _40161, gradient2d(_40181.xy, _40181.zw)) * _40098.y);
            }
            else
            {
                _40847 = _40835;
            }
            float4 _40848;
            if (_40098.z > 0.0)
            {
                _40848 = _40847 + (_7205.sample(_3205, _40208, gradient2d(_40230.xy, _40230.zw)) * _40098.z);
            }
            else
            {
                _40848 = _40847;
            }
            _40849 = _40848;
        }
        else
        {
            _40849 = _7205.sample(_3205, _6779);
        }
        _40916 = (1.0 + (_3548._m4.w * (_40849.x - 1.0))) * _40863.w;
    }
    else
    {
        _40916 = _40810;
    }
    float _7224 = abs(in.m_3622.w);
    float _41203;
    if (_7224 > 0.0)
    {
        _41203 = _40916 * fast::min(_7224, 1.0);
    }
    else
    {
        _41203 = _40916;
    }
    float3 _42330;
    float3 _42962;
    if (!_7078)
    {
        float _7241 = dot(_41135, _7106);
        bool _7266 = _458._m29.x > 0.5;
        float3 _42305;
        if (_7266)
        {
            float _10851 = (_458._m29.z * _41135.x) - (_458._m29.w * _41135.z);
            float _10864 = (_458._m29.w * _41135.x) + (_458._m29.z * _41135.z);
            float _10882 = 1.09254801273345947265625 * _10851;
            spvUnsafeArray<float, 9> _37627 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41135.y, 0.48860299587249755859375 * _10864, 0.48860299587249755859375 * _10851, _10882 * _41135.y, (1.09254801273345947265625 * _41135.y) * _10864, 0.3153919875621795654296875 * (((3.0 * _10864) * _10864) - 1.0), _10882 * _10864, 0.546274006366729736328125 * ((_10851 * _10851) - (_41135.y * _41135.y)) });
            spvUnsafeArray<float, 9> _10796 = _37627;
            float3 _42304;
            _42304 = float3(0.0);
            for (int _42303 = 0; _42303 < 9; )
            {
                _42304 += (_3203.read(uint2((int2(496, 256) + int2(_42303, 0))), 0).xyz * _10796[_42303]);
                _42303++;
                continue;
            }
            _42305 = fast::max(_42304, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42305 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41135.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _7291 = (_41117 * ((_42305 * _41203) + ((_7168 * fast::max(_7241, 0.0)) * _41188))) + ((_7168 * ((powr(fast::max(dot(_41135, _7118), 0.0), _3548._m1.w) * _3548._m1.z) * step(0.0, _7241))) * _41188);
        float3 _42332;
        if (_458._m34.y > 0.5)
        {
            float3 _42316;
            if (_7266)
            {
                float _10997 = (_458._m29.z * _41135.x) - (_458._m29.w * _41135.z);
                float _11010 = (_458._m29.w * _41135.x) + (_458._m29.z * _41135.z);
                float _11028 = 1.09254801273345947265625 * _10997;
                spvUnsafeArray<float, 9> _37608 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41135.y, 0.48860299587249755859375 * _11010, 0.48860299587249755859375 * _10997, _11028 * _41135.y, (1.09254801273345947265625 * _41135.y) * _11010, 0.3153919875621795654296875 * (((3.0 * _11010) * _11010) - 1.0), _11028 * _11010, 0.546274006366729736328125 * ((_10997 * _10997) - (_41135.y * _41135.y)) });
                spvUnsafeArray<float, 9> _10942 = _37608;
                float3 _42315;
                _42315 = float3(0.0);
                for (int _42314 = 0; _42314 < 9; )
                {
                    _42315 += (_3203.read(uint2((int2(496, 256) + int2(_42314, 0))), 0).xyz * _10942[_42314]);
                    _42314++;
                    continue;
                }
                _42316 = fast::max(_42315, float3(0.0)) * _458._m29.y;
            }
            else
            {
                _42316 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41135.y * 0.5) + 0.5)) * _458._m8.w;
            }
            int _11205 = int(_458._m34.y);
            int _11208 = int(_458._m34.x);
            float3 _42322;
            _42322 = _42316;
            float3 _43586;
            for (int _42321 = 0; _42321 < _11205; _42322 = _43586, _42321++)
            {
                int _11220 = 8 * (_11208 + _42321);
                float4 _11429 = as_type<float4>(_1954._m0[_11220 + 3]);
                float4 _11473 = as_type<float4>(_1954._m0[_11220]);
                float4 _11479 = as_type<float4>(_1954._m0[_11220 + 1]);
                float4 _11485 = as_type<float4>(_1954._m0[_11220 + 2]);
                float3 _11447 = _11473.xyz;
                float _11451 = _11473.w;
                float3 _11454 = _11479.xyz;
                float _11458 = _11479.w;
                float3 _11461 = _11485.xyz;
                float _11465 = _11485.w;
                float3 _11467 = float3(dot(_11447, in.m_4236) + _11451, dot(_11454, in.m_4236) + _11458, dot(_11461, in.m_4236) + _11465);
                float3 _11229 = _11429.xyz;
                float _11231 = _11429.w;
                float _43426;
                do
                {
                    float3 _11497 = _11229 - abs(_11467);
                    float _11505 = fast::min(_11497.x, fast::min(_11497.y, _11497.z));
                    if (_11505 <= 0.0)
                    {
                        _43426 = 0.0;
                        break;
                    }
                    if (_11231 <= 0.0)
                    {
                        _43426 = 1.0;
                        break;
                    }
                    float _11517 = fast::min(_11505 / _11231, 1.0);
                    _43426 = (_11517 * _11517) * (3.0 - (2.0 * _11517));
                    break;
                } while(false);
                if (_43426 <= 0.0)
                {
                    _43586 = _42322;
                    continue;
                }
                float3 _11240 = as_type<float4>(_1954._m0[_11220 + 4]).xyz;
                float4 _11538 = as_type<float4>(_1954._m0[_11220 + 5]);
                int _11544 = int(((device uint*)&_1954._m0[_11220 + 6])[0u]);
                float _11554 = dot(_11447, _41135);
                float _11560 = dot(_11454, _41135);
                float _11566 = dot(_11461, _41135);
                float3 _11567 = float3(_11554, _11560, _11566);
                float3 _11260 = (in.m_4236 + (_41135 * _11538.x)) + (_7113 * _11538.y);
                float3 _11279 = fast::clamp((((float3(dot(_11447, _11260) + _11451, dot(_11454, _11260) + _11458, dot(_11461, _11260) + _11465) + _11229) / fast::max(_11229 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _11240) - float3(0.5), float3(0.0), _11240 - float3(1.0));
                int3 _11281 = int3(_11240);
                int3 _11288 = min(int3(_11279), max((_11281 - int3(2)), int3(0)));
                float3 _11292 = _11279 - float3(_11288);
                float _11647 = 0.48860299587249755859375 * _11560;
                float _11650 = 0.48860299587249755859375 * _11566;
                float _11653 = 0.48860299587249755859375 * _11554;
                float _11658 = 1.09254801273345947265625 * _11554;
                float _11661 = _11658 * _11560;
                float _11667 = (1.09254801273345947265625 * _11560) * _11566;
                float _11675 = 0.3153919875621795654296875 * (((3.0 * _11566) * _11566) - 1.0);
                float _11681 = _11658 * _11566;
                float _11695 = 0.546274006366729736328125 * ((_11554 * _11554) - (_11560 * _11560));
                int3 _11714 = _11281 - int3(1);
                int3 _11715 = min(_11288, _11714);
                int _11720 = _11281.x;
                int _11724 = _11281.y;
                int _11732 = _11544 + ((_11715.x + (_11720 * (_11715.y + (_11724 * _11715.z)))) * 4);
                float3 _11735 = float3(1.0) - _11292;
                float3 _11753 = (((((float3(_11715) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _11763 = dot(_11753 * rsqrt(fast::max(dot(_11753, _11753), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                float _11766 = _11735.x;
                float _11768 = _11735.y;
                float _11769 = _11766 * _11768;
                float _11771 = _11735.z;
                int _11795 = _11732 + 3;
                float _11781 = ((_11769 * _11771) * ((0.25 * (_11763 * _11763)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_11795])[1u])).y > 0.5);
                int _11825 = _11732 + 1;
                int _11829 = _11732 + 2;
                float2 _11841 = float2(as_type<half2>(_1954._m0[_11732].y));
                float2 _11850 = float2(as_type<half2>(_1954._m0[_11825].x));
                float2 _11859 = float2(as_type<half2>(_1954._m0[_11825].w));
                float2 _11868 = float2(as_type<half2>(_1954._m0[_11829].z));
                float3 _11956 = (((((((float3(float2(as_type<half2>(_1954._m0[_11732].x)), _11841.x) * 0.2820949852466583251953125) + (float3(_11841.y, float2(as_type<half2>(_1954._m0[_11732].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_11732].w)), _11850.x) * _11650)) + (float3(_11850.y, float2(as_type<half2>(_1954._m0[_11825].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_11825].z)), _11859.x) * _11661)) + (float3(_11859.y, float2(as_type<half2>(_1954._m0[_11829].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_11829].y)), _11868.x) * _11675)) + (float3(_11868.y, float2(as_type<half2>(_1954._m0[_11829].w))) * _11681);
                int3 _11984 = min((_11288 + int3(1, 0, 0)), _11714);
                int _12001 = _11544 + ((_11984.x + (_11720 * (_11984.y + (_11724 * _11984.z)))) * 4);
                float3 _12022 = (((((float3(_11984) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _12032 = dot(_12022 * rsqrt(fast::max(dot(_12022, _12022), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                float _12038 = _11292.x * _11768;
                int _12064 = _12001 + 3;
                float _12050 = ((_12038 * _11771) * ((0.25 * (_12032 * _12032)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12064])[1u])).y > 0.5);
                int _12094 = _12001 + 1;
                int _12098 = _12001 + 2;
                float2 _12110 = float2(as_type<half2>(_1954._m0[_12001].y));
                float2 _12119 = float2(as_type<half2>(_1954._m0[_12094].x));
                float2 _12128 = float2(as_type<half2>(_1954._m0[_12094].w));
                float2 _12137 = float2(as_type<half2>(_1954._m0[_12098].z));
                float3 _12225 = (((((((float3(float2(as_type<half2>(_1954._m0[_12001].x)), _12110.x) * 0.2820949852466583251953125) + (float3(_12110.y, float2(as_type<half2>(_1954._m0[_12001].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_12001].w)), _12119.x) * _11650)) + (float3(_12119.y, float2(as_type<half2>(_1954._m0[_12094].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_12094].z)), _12128.x) * _11661)) + (float3(_12128.y, float2(as_type<half2>(_1954._m0[_12098].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_12098].y)), _12137.x) * _11675)) + (float3(_12137.y, float2(as_type<half2>(_1954._m0[_12098].w))) * _11681);
                int3 _12253 = min((_11288 + int3(0, 1, 0)), _11714);
                int _12270 = _11544 + ((_12253.x + (_11720 * (_12253.y + (_11724 * _12253.z)))) * 4);
                float3 _12291 = (((((float3(_12253) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _12301 = dot(_12291 * rsqrt(fast::max(dot(_12291, _12291), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                float _12307 = _11766 * _11292.y;
                int _12333 = _12270 + 3;
                float _12319 = ((_12307 * _11771) * ((0.25 * (_12301 * _12301)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12333])[1u])).y > 0.5);
                int _12363 = _12270 + 1;
                int _12367 = _12270 + 2;
                float2 _12379 = float2(as_type<half2>(_1954._m0[_12270].y));
                float2 _12388 = float2(as_type<half2>(_1954._m0[_12363].x));
                float2 _12397 = float2(as_type<half2>(_1954._m0[_12363].w));
                float2 _12406 = float2(as_type<half2>(_1954._m0[_12367].z));
                float3 _12494 = (((((((float3(float2(as_type<half2>(_1954._m0[_12270].x)), _12379.x) * 0.2820949852466583251953125) + (float3(_12379.y, float2(as_type<half2>(_1954._m0[_12270].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_12270].w)), _12388.x) * _11650)) + (float3(_12388.y, float2(as_type<half2>(_1954._m0[_12363].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_12363].z)), _12397.x) * _11661)) + (float3(_12397.y, float2(as_type<half2>(_1954._m0[_12367].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_12367].y)), _12406.x) * _11675)) + (float3(_12406.y, float2(as_type<half2>(_1954._m0[_12367].w))) * _11681);
                int3 _12522 = min((_11288 + int3(1, 1, 0)), _11714);
                int _12539 = _11544 + ((_12522.x + (_11720 * (_12522.y + (_11724 * _12522.z)))) * 4);
                float3 _12560 = (((((float3(_12522) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _12570 = dot(_12560 * rsqrt(fast::max(dot(_12560, _12560), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                float _12576 = _11292.x * _11292.y;
                int _12602 = _12539 + 3;
                float _12588 = ((_12576 * _11771) * ((0.25 * (_12570 * _12570)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12602])[1u])).y > 0.5);
                int _12632 = _12539 + 1;
                int _12636 = _12539 + 2;
                float2 _12648 = float2(as_type<half2>(_1954._m0[_12539].y));
                float2 _12657 = float2(as_type<half2>(_1954._m0[_12632].x));
                float2 _12666 = float2(as_type<half2>(_1954._m0[_12632].w));
                float2 _12675 = float2(as_type<half2>(_1954._m0[_12636].z));
                float3 _12763 = (((((((float3(float2(as_type<half2>(_1954._m0[_12539].x)), _12648.x) * 0.2820949852466583251953125) + (float3(_12648.y, float2(as_type<half2>(_1954._m0[_12539].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_12539].w)), _12657.x) * _11650)) + (float3(_12657.y, float2(as_type<half2>(_1954._m0[_12632].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_12632].z)), _12666.x) * _11661)) + (float3(_12666.y, float2(as_type<half2>(_1954._m0[_12636].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_12636].y)), _12675.x) * _11675)) + (float3(_12675.y, float2(as_type<half2>(_1954._m0[_12636].w))) * _11681);
                int3 _12791 = min((_11288 + int3(0, 0, 1)), _11714);
                int _12808 = _11544 + ((_12791.x + (_11720 * (_12791.y + (_11724 * _12791.z)))) * 4);
                float3 _12829 = (((((float3(_12791) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _12839 = dot(_12829 * rsqrt(fast::max(dot(_12829, _12829), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                int _12871 = _12808 + 3;
                float _12857 = ((_11769 * _11292.z) * ((0.25 * (_12839 * _12839)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12871])[1u])).y > 0.5);
                int _12901 = _12808 + 1;
                int _12905 = _12808 + 2;
                float2 _12917 = float2(as_type<half2>(_1954._m0[_12808].y));
                float2 _12926 = float2(as_type<half2>(_1954._m0[_12901].x));
                float2 _12935 = float2(as_type<half2>(_1954._m0[_12901].w));
                float2 _12944 = float2(as_type<half2>(_1954._m0[_12905].z));
                float3 _13032 = (((((((float3(float2(as_type<half2>(_1954._m0[_12808].x)), _12917.x) * 0.2820949852466583251953125) + (float3(_12917.y, float2(as_type<half2>(_1954._m0[_12808].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_12808].w)), _12926.x) * _11650)) + (float3(_12926.y, float2(as_type<half2>(_1954._m0[_12901].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_12901].z)), _12935.x) * _11661)) + (float3(_12935.y, float2(as_type<half2>(_1954._m0[_12905].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_12905].y)), _12944.x) * _11675)) + (float3(_12944.y, float2(as_type<half2>(_1954._m0[_12905].w))) * _11681);
                float4 _11359 = (((float4((_11956 + (float3(float2(as_type<half2>(_1954._m0[_11795].x)), float2(as_type<half2>(_1954._m0[_11795].y)).x) * _11695)) * _11781, _11781) + float4((_12225 + (float3(float2(as_type<half2>(_1954._m0[_12064].x)), float2(as_type<half2>(_1954._m0[_12064].y)).x) * _11695)) * _12050, _12050)) + float4((_12494 + (float3(float2(as_type<half2>(_1954._m0[_12333].x)), float2(as_type<half2>(_1954._m0[_12333].y)).x) * _11695)) * _12319, _12319)) + float4((_12763 + (float3(float2(as_type<half2>(_1954._m0[_12602].x)), float2(as_type<half2>(_1954._m0[_12602].y)).x) * _11695)) * _12588, _12588)) + float4((_13032 + (float3(float2(as_type<half2>(_1954._m0[_12871].x)), float2(as_type<half2>(_1954._m0[_12871].y)).x) * _11695)) * _12857, _12857);
                int3 _13060 = min((_11288 + int3(1, 0, 1)), _11714);
                int _13077 = _11544 + ((_13060.x + (_11720 * (_13060.y + (_11724 * _13060.z)))) * 4);
                float3 _13098 = (((((float3(_13060) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _13108 = dot(_13098 * rsqrt(fast::max(dot(_13098, _13098), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                int _13140 = _13077 + 3;
                float _13126 = ((_12038 * _11292.z) * ((0.25 * (_13108 * _13108)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_13140])[1u])).y > 0.5);
                int _13170 = _13077 + 1;
                int _13174 = _13077 + 2;
                float2 _13186 = float2(as_type<half2>(_1954._m0[_13077].y));
                float2 _13195 = float2(as_type<half2>(_1954._m0[_13170].x));
                float2 _13204 = float2(as_type<half2>(_1954._m0[_13170].w));
                float2 _13213 = float2(as_type<half2>(_1954._m0[_13174].z));
                float3 _13301 = (((((((float3(float2(as_type<half2>(_1954._m0[_13077].x)), _13186.x) * 0.2820949852466583251953125) + (float3(_13186.y, float2(as_type<half2>(_1954._m0[_13077].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_13077].w)), _13195.x) * _11650)) + (float3(_13195.y, float2(as_type<half2>(_1954._m0[_13170].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_13170].z)), _13204.x) * _11661)) + (float3(_13204.y, float2(as_type<half2>(_1954._m0[_13174].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_13174].y)), _13213.x) * _11675)) + (float3(_13213.y, float2(as_type<half2>(_1954._m0[_13174].w))) * _11681);
                int3 _13329 = min((_11288 + int3(0, 1, 1)), _11714);
                int _13346 = _11544 + ((_13329.x + (_11720 * (_13329.y + (_11724 * _13329.z)))) * 4);
                float3 _13367 = (((((float3(_13329) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _13377 = dot(_13367 * rsqrt(fast::max(dot(_13367, _13367), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                int _13409 = _13346 + 3;
                float _13395 = ((_12307 * _11292.z) * ((0.25 * (_13377 * _13377)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_13409])[1u])).y > 0.5);
                int _13439 = _13346 + 1;
                int _13443 = _13346 + 2;
                float2 _13455 = float2(as_type<half2>(_1954._m0[_13346].y));
                float2 _13464 = float2(as_type<half2>(_1954._m0[_13439].x));
                float2 _13473 = float2(as_type<half2>(_1954._m0[_13439].w));
                float2 _13482 = float2(as_type<half2>(_1954._m0[_13443].z));
                float3 _13570 = (((((((float3(float2(as_type<half2>(_1954._m0[_13346].x)), _13455.x) * 0.2820949852466583251953125) + (float3(_13455.y, float2(as_type<half2>(_1954._m0[_13346].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_13346].w)), _13464.x) * _11650)) + (float3(_13464.y, float2(as_type<half2>(_1954._m0[_13439].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_13439].z)), _13473.x) * _11661)) + (float3(_13473.y, float2(as_type<half2>(_1954._m0[_13443].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_13443].y)), _13482.x) * _11675)) + (float3(_13482.y, float2(as_type<half2>(_1954._m0[_13443].w))) * _11681);
                int3 _13598 = min((_11288 + int3(1)), _11714);
                int _13615 = _11544 + ((_13598.x + (_11720 * (_13598.y + (_11724 * _13598.z)))) * 4);
                float3 _13636 = (((((float3(_13598) + float3(0.5)) / _11240) * _11229) * 2.0) - _11229) - _11467;
                float _13646 = dot(_13636 * rsqrt(fast::max(dot(_13636, _13636), 1.0000000133514319600180897396058e-10)), _11567) + 1.0;
                int _13678 = _13615 + 3;
                float _13664 = ((_12576 * _11292.z) * ((0.25 * (_13646 * _13646)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_13678])[1u])).y > 0.5);
                int _13708 = _13615 + 1;
                int _13712 = _13615 + 2;
                float2 _13724 = float2(as_type<half2>(_1954._m0[_13615].y));
                float2 _13733 = float2(as_type<half2>(_1954._m0[_13708].x));
                float2 _13742 = float2(as_type<half2>(_1954._m0[_13708].w));
                float2 _13751 = float2(as_type<half2>(_1954._m0[_13712].z));
                float3 _13839 = (((((((float3(float2(as_type<half2>(_1954._m0[_13615].x)), _13724.x) * 0.2820949852466583251953125) + (float3(_13724.y, float2(as_type<half2>(_1954._m0[_13615].z))) * _11647)) + (float3(float2(as_type<half2>(_1954._m0[_13615].w)), _13733.x) * _11650)) + (float3(_13733.y, float2(as_type<half2>(_1954._m0[_13708].y))) * _11653)) + (float3(float2(as_type<half2>(_1954._m0[_13708].z)), _13742.x) * _11661)) + (float3(_13742.y, float2(as_type<half2>(_1954._m0[_13712].x))) * _11667)) + (float3(float2(as_type<half2>(_1954._m0[_13712].y)), _13751.x) * _11675)) + (float3(_13751.y, float2(as_type<half2>(_1954._m0[_13712].w))) * _11681);
                float4 _11398 = ((_11359 + float4((_13301 + (float3(float2(as_type<half2>(_1954._m0[_13140].x)), float2(as_type<half2>(_1954._m0[_13140].y)).x) * _11695)) * _13126, _13126)) + float4((_13570 + (float3(float2(as_type<half2>(_1954._m0[_13409].x)), float2(as_type<half2>(_1954._m0[_13409].y)).x) * _11695)) * _13395, _13395)) + float4((_13839 + (float3(float2(as_type<half2>(_1954._m0[_13678].x)), float2(as_type<half2>(_1954._m0[_13678].y)).x) * _11695)) * _13664, _13664);
                float _11402 = _11398.w;
                float3 _43587;
                if (_11402 > 9.9999997473787516355514526367188e-06)
                {
                    _43587 = mix(_42322, (fast::max(_11398.xyz, float3(0.0)) / float3(_11402)) * _11538.z, float3(_43426));
                }
                else
                {
                    _43587 = _42322;
                }
                _43586 = _43587;
            }
            _42332 = _7291 + ((_41117 * (_42322 - _42316)) * _41203);
        }
        else
        {
            _42332 = _7291;
        }
        float3 _42331;
        if (_458._m13.w > 0.5)
        {
            float2 _13877 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
            uint _13905 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4236) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _13877.y) * _458._m13.x) + _13877.x);
            uint _13907 = _13905 >> uint(2);
            uint _13909 = _13905 & 3u;
            uint _13913 = _4364._m0[_13907][_13909] & 65535u;
            uint _13915 = _4364._m0[_13907][_13909] >> uint(16);
            float3 _42333;
            _42333 = _42332;
            float3 _7408;
            spvUnsafeArray<float2, 3> _14479;
            spvUnsafeArray<float2, 3> _14480;
            spvUnsafeArray<float2, 3> _14842;
            spvUnsafeArray<float2, 3> _14843;
            for (uint _42329 = _13913; _42329 < (_13913 + _13915); _42333 = _7408, _42329++)
            {
                uint _13921 = _42329 / 3u;
                uint _13934 = (_4385._m0[_13921 >> uint(2)][_13921 & 3u] >> ((_42329 - (_13921 * 3u)) * 10u)) & 1023u;
                float3 _13951 = _4229._m0[_13934].xyz - in.m_4236;
                float _13954 = dot(_13951, _13951);
                float _13958 = _13954 * _4229._m0[_13934].w;
                float _13963 = fast::clamp(1.0 - (_13958 * _13958), 0.0, 1.0);
                float3 _13968 = _13951 * rsqrt(fast::max(_13954, 9.9999999392252902907785028219223e-09));
                float _13986 = fast::clamp((dot(-_13968, _4271._m0[_13934].xyz) * _4263._m0[_13934].w) + _4271._m0[_13934].w, 0.0, 1.0);
                float3 _13999 = _4263._m0[_13934].xyz * ((((_13963 * _13963) * _13986) * _13986) / fast::max(_13954, 9.9999997473787516355514526367188e-05));
                float3 _43383;
                if (_7129)
                {
                    float _43320;
                    do
                    {
                        uint _14037 = uint(_458._m21.z);
                        if (_13934 < _14037)
                        {
                            float _14059 = _458._m26[_13934].z * fast::max((_458._m15[_13934] * float4(in.m_4236, 1.0)).w, 0.0);
                            float4 _14083 = _458._m15[_13934] * float4((in.m_4236 + (_7124 * (_14059 * _458._m25.x))) + (_13968 * (_14059 * _458._m25.y)), 1.0);
                            float _14085 = _14083.w;
                            if (_14085 <= 0.0)
                            {
                                _43320 = 1.0;
                                break;
                            }
                            float3 _14094 = _14083.xyz / float3(_14085);
                            float _14096 = _14094.x;
                            bool _14097 = _14096 < 0.0;
                            bool _14104;
                            if (!_14097)
                            {
                                _14104 = _14096 > 1.0;
                            }
                            else
                            {
                                _14104 = _14097;
                            }
                            bool _14111;
                            if (!_14104)
                            {
                                _14111 = _14094.y < 0.0;
                            }
                            else
                            {
                                _14111 = _14104;
                            }
                            bool _14118;
                            if (!_14111)
                            {
                                _14118 = _14094.y > 1.0;
                            }
                            else
                            {
                                _14118 = _14111;
                            }
                            bool _14125;
                            if (!_14118)
                            {
                                _14125 = _14094.z > 1.0;
                            }
                            else
                            {
                                _14125 = _14118;
                            }
                            if (_14125)
                            {
                                _43320 = 1.0;
                                break;
                            }
                            float _14131 = _14094.z;
                            float2 _14304 = _458._m26[_13934].xy + (_14094.xy * _458._m23.zw);
                            float2 _14317 = _458._m22.xy * 0.5;
                            float4 _14330 = float4(_458._m26[_13934].xy + _14317, (_458._m26[_13934].xy + _458._m23.zw) - _14317);
                            float _43318;
                            do
                            {
                                int _14347 = int(_458._m25.z);
                                if (_14347 > 0)
                                {
                                    float2 _14381 = _458._m22.xy * _458._m25.w;
                                    float _14383 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _14391 = 1.0 / float(_14347);
                                    float _43316;
                                    float _43317;
                                    float2 _43319;
                                    _43319 = float2(cos(_14383), sin(_14383));
                                    _43317 = 0.0;
                                    _43316 = 0.0;
                                    for (int _43315 = 0; _43315 < _14347; )
                                    {
                                        float _14402 = (float(_43315) + 0.5) * _14391;
                                        float2 _14406 = _43319 * sqrt(_14402);
                                        float _14409 = 1.0 - (0.5 * _14402);
                                        _43319 = float2((_43319.x * (-0.7373688220977783203125)) - (_43319.y * 0.675490319728851318359375), (_43319.x * 0.675490319728851318359375) + (_43319.y * (-0.7373688220977783203125)));
                                        _43317 += _14409;
                                        _43316 += (_14409 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14304 + (_14406 * _14381), _14330.xy, _14330.zw), _14131).xy, _14131));
                                        _43315++;
                                        continue;
                                    }
                                    _43318 = _43316 / _43317;
                                    break;
                                }
                                float _43314;
                                do
                                {
                                    int _14495 = int(_458._m22.z);
                                    if (_14495 <= 0)
                                    {
                                        float2 _14505 = fast::clamp(_14304, _14330.xy, _14330.zw);
                                        _43314 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_14505, _14131).xy, _14131);
                                        break;
                                    }
                                    float2 _14518 = (_14304 / _458._m22.xy) + float2(0.5);
                                    float2 _14519 = floor(_14518);
                                    float2 _14524 = _14518 - _14519;
                                    float2 _14527 = _14519 - float2(0.5);
                                    bool _14531 = _14495 == 1;
                                    if (_14531)
                                    {
                                        float2 _14534 = _14524 * 2.0;
                                        _14479[0] = float2(3.0) - _14534;
                                        _14479[1] = float2(1.0) + _14534;
                                        _14480[0] = ((float2(2.0) - _14524) / _14479[0]) - float2(1.0);
                                        _14480[1] = (_14524 / _14479[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _14561 = _14524 * 3.0;
                                        _14479[0] = float2(4.0) - _14561;
                                        _14479[1] = float2(7.0);
                                        _14479[2] = float2(1.0) + _14561;
                                        _14480[0] = ((float2(3.0) - (_14524 * 2.0)) / _14479[0]) - float2(2.0);
                                        _14480[1] = (float2(3.0) + _14524) / _14479[1];
                                        _14480[2] = (_14524 / _14479[2]) + float2(2.0);
                                    }
                                    int _43830 = _14531 ? 2 : 3;
                                    int _43304;
                                    float _43307;
                                    _43307 = 0.0;
                                    _43304 = 0;
                                    float _43313;
                                    for (; _43304 < _43830; _43307 = _43313, _43304++)
                                    {
                                        _43313 = _43307;
                                        for (int _43310 = 0; _43310 < _43830; )
                                        {
                                            _43313 += ((_14479[_43310].x * _14479[_43304].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14527 + float2(_14480[_43310].x, _14480[_43304].y)), _14330.xy, _14330.zw), _14131).xy, _14131));
                                            _43310++;
                                            continue;
                                        }
                                    }
                                    _43314 = _43307 * (_14531 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _43318 = _43314;
                                break;
                            } while(false);
                            _43320 = _43318;
                            break;
                        }
                        uint _14143 = _13934 - _14037;
                        if (_14143 >= uint(_458._m21.w))
                        {
                            _43320 = 1.0;
                            break;
                        }
                        float _14164 = _458._m27[_14143].w * length(in.m_4236 - _458._m27[_14143].xyz);
                        float3 _14182 = ((in.m_4236 + (_7124 * (_14164 * _458._m25.x))) + (_13968 * (_14164 * _458._m25.y))) - _458._m27[_14143].xyz;
                        float3 _14184 = abs(_14182);
                        float _14186 = _14184.x;
                        float _14188 = _14184.y;
                        bool _14189 = _14186 >= _14188;
                        bool _14197;
                        if (_14189)
                        {
                            _14197 = _14186 >= _14184.z;
                        }
                        else
                        {
                            _14197 = _14189;
                        }
                        float _43284;
                        int _43286;
                        if (_14197)
                        {
                            _43286 = (_14182.x > 0.0) ? 0 : 1;
                            _43284 = _14186;
                        }
                        else
                        {
                            float _14209 = _14184.z;
                            bool _14210 = _14188 >= _14209;
                            int _43287;
                            if (_14210)
                            {
                                _43287 = (_14182.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _43287 = (_14182.z > 0.0) ? 4 : 5;
                            }
                            _43286 = _43287;
                            _43284 = _14210 ? _14188 : _14209;
                        }
                        if (_43284 <= 0.0)
                        {
                            _43320 = 1.0;
                            break;
                        }
                        float2 _14247 = float2(dot(_14182, _1449[_43286]), dot(_14182, _1458[_43286])) / float2(_43284 * _458._m24.z);
                        float _14254 = _458._m28[_14143].z + (_458._m28[_14143].w / _43284);
                        if (_14254 > 1.0)
                        {
                            _43320 = 1.0;
                            break;
                        }
                        float2 _14272 = _458._m28[_14143].xy + (float2(float(spvSMod(_43286, 3)), float(_43286 / 3)) * _458._m24.xy);
                        float2 _14667 = _14272 + (float2(0.5 + (0.5 * _14247.x), 0.5 - (0.5 * _14247.y)) * _458._m24.xy);
                        float2 _14680 = _458._m22.xy * 0.5;
                        float4 _14693 = float4(_14272 + _14680, (_14272 + _458._m24.xy) - _14680);
                        float _43302;
                        do
                        {
                            int _14710 = int(_458._m25.z);
                            if (_14710 > 0)
                            {
                                float2 _14744 = _458._m22.xy * _458._m25.w;
                                float _14746 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _14754 = 1.0 / float(_14710);
                                float _43300;
                                float _43301;
                                float2 _43303;
                                _43303 = float2(cos(_14746), sin(_14746));
                                _43301 = 0.0;
                                _43300 = 0.0;
                                for (int _43299 = 0; _43299 < _14710; )
                                {
                                    float _14765 = (float(_43299) + 0.5) * _14754;
                                    float2 _14769 = _43303 * sqrt(_14765);
                                    float _14772 = 1.0 - (0.5 * _14765);
                                    _43303 = float2((_43303.x * (-0.7373688220977783203125)) - (_43303.y * 0.675490319728851318359375), (_43303.x * 0.675490319728851318359375) + (_43303.y * (-0.7373688220977783203125)));
                                    _43301 += _14772;
                                    _43300 += (_14772 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14667 + (_14769 * _14744), _14693.xy, _14693.zw), _14254).xy, _14254));
                                    _43299++;
                                    continue;
                                }
                                _43302 = _43300 / _43301;
                                break;
                            }
                            float _43298;
                            do
                            {
                                int _14858 = int(_458._m22.z);
                                if (_14858 <= 0)
                                {
                                    _43298 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14667, _14693.xy, _14693.zw), _14254).xy, _14254);
                                    break;
                                }
                                float2 _14881 = (_14667 / _458._m22.xy) + float2(0.5);
                                float2 _14882 = floor(_14881);
                                float2 _14887 = _14881 - _14882;
                                float2 _14890 = _14882 - float2(0.5);
                                bool _14894 = _14858 == 1;
                                if (_14894)
                                {
                                    float2 _14897 = _14887 * 2.0;
                                    _14842[0] = float2(3.0) - _14897;
                                    _14842[1] = float2(1.0) + _14897;
                                    _14843[0] = ((float2(2.0) - _14887) / _14842[0]) - float2(1.0);
                                    _14843[1] = (_14887 / _14842[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14924 = _14887 * 3.0;
                                    _14842[0] = float2(4.0) - _14924;
                                    _14842[1] = float2(7.0);
                                    _14842[2] = float2(1.0) + _14924;
                                    _14843[0] = ((float2(3.0) - (_14887 * 2.0)) / _14842[0]) - float2(2.0);
                                    _14843[1] = (float2(3.0) + _14887) / _14842[1];
                                    _14843[2] = (_14887 / _14842[2]) + float2(2.0);
                                }
                                int _43833 = _14894 ? 2 : 3;
                                int _43288;
                                float _43291;
                                _43291 = 0.0;
                                _43288 = 0;
                                float _43297;
                                for (; _43288 < _43833; _43291 = _43297, _43288++)
                                {
                                    _43297 = _43291;
                                    for (int _43294 = 0; _43294 < _43833; )
                                    {
                                        _43297 += ((_14842[_43294].x * _14842[_43288].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14890 + float2(_14843[_43294].x, _14843[_43288].y)), _14693.xy, _14693.zw), _14254).xy, _14254));
                                        _43294++;
                                        continue;
                                    }
                                }
                                _43298 = _43291 * (_14894 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _43302 = _43298;
                            break;
                        } while(false);
                        _43320 = _43302;
                        break;
                    } while(false);
                    _43383 = _13999 * _43320;
                }
                else
                {
                    _43383 = _13999;
                }
                float _7379 = dot(_41135, _13968);
                _7408 = _42333 + (((_41117 * fast::max(_7379, 0.0)) * _43383) + (_43383 * ((powr(fast::max(dot(_41135, fast::normalize(_13968 + _7113)), 0.0), _3548._m1.w) * _3548._m1.z) * step(0.0, _7379))));
            }
            _42331 = _42333;
        }
        else
        {
            _42331 = _42332;
        }
        _42962 = float3(0.0);
        _42330 = _42331;
    }
    else
    {
        float4 _40962;
        if (_6783)
        {
            float4 _40946;
            if (_40098.x > 0.0)
            {
                _40946 = _7205.sample(_3205, _40117, gradient2d(_40136.xy, _40136.zw)) * _40098.x;
            }
            else
            {
                _40946 = float4(0.0);
            }
            float4 _40960;
            if (_40098.y > 0.0)
            {
                _40960 = _40946 + (_7205.sample(_3205, _40161, gradient2d(_40181.xy, _40181.zw)) * _40098.y);
            }
            else
            {
                _40960 = _40946;
            }
            float4 _40961;
            if (_40098.z > 0.0)
            {
                _40961 = _40960 + (_7205.sample(_3205, _40208, gradient2d(_40230.xy, _40230.zw)) * _40098.z);
            }
            else
            {
                _40961 = _40960;
            }
            _40962 = _40961;
        }
        else
        {
            _40962 = _7205.sample(_3205, _6779);
        }
        float _7435 = fast::clamp((_3548._m4.x * _40962.z) * in.m_7431.y, 0.0, 1.0);
        float _7445 = fast::clamp((_3548._m4.y * _40962.y) * in.m_7431.x, 0.04500000178813934326171875, 1.0);
        float _41204;
        float _41205;
        if (_40979 > 0.0)
        {
            _41205 = mix(_7435, _41052.y, _40979);
            _41204 = mix(_7445, fast::max(_41052.x, 0.04500000178813934326171875), _40979);
        }
        else
        {
            _41205 = _7435;
            _41204 = _7445;
        }
        float3 _42334;
        float3 _42971;
        if (_4479._m1.z > 0.5)
        {
            float2 _15188 = (in.m_6203 - float2(0.5)) * 2.0;
            float _15190 = length(_15188);
            bool _15196 = _15190 > 1.0;
            float2 _41970;
            if (_15196)
            {
                _41970 = _15188 / float2(_15190);
            }
            else
            {
                _41970 = _15188;
            }
            float3 _15695;
            float3 _41971;
            do
            {
                float _15655 = asin(fast::min(length(_41970), 1.0));
                float _15658 = asin(fast::clamp(_4479._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _15662 = fast::min(_15655 / _15658, 1.0);
                float _15666 = 1.0 - (_15662 * _15662);
                float _15678 = precise::atan2(_41970.y, _41970.x + 9.999999717180685365747194737196e-10);
                float _15680 = sin(_15655);
                float _15682 = cos(_15678);
                float _15687 = sin(_15678);
                float _15690 = cos(_15655);
                float3 _15691 = float3(_15680 * _15682, _15680 * _15687, _15690);
                float _15694 = 1.0 + ((0.07999999821186065673828125 * _15666) * _15666);
                _15695 = _15691 * _15694;
                if (_15655 >= _15658)
                {
                    _41971 = _15691;
                    break;
                }
                _41971 = fast::normalize(_15691 + ((float3(_15690 * _15682, _15690 * _15687, -_15680) * (((0.319999992847442626953125 * _15662) * _15666) / _15658)) / float3(_15694)));
                break;
            } while(false);
            float3 _41972;
            if (_15196)
            {
                _41972 = float3(_41971.xy, -_41971.z);
            }
            else
            {
                _41972 = _41971;
            }
            float3 _41975;
            float3 _41976;
            float3 _41977;
            if (dot(in.m_3622.xyz, in.m_3622.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _15232 = fast::normalize(cross(_7124, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _41977 = _7124;
                _41976 = _15232;
                _41975 = cross(_15232, _7124);
            }
            else
            {
                float3 _15238 = fast::normalize(in.m_3622.xyz);
                float3 _15244 = _7124 - (_15238 * _41972.x);
                float _15246 = length(_15244);
                float2 _15254 = _41972.yz / float2(fast::max(length(_41972.yz), 9.9999999747524270787835121154785e-07));
                float3 _41973;
                if (_15246 > 9.9999999747524270787835121154785e-07)
                {
                    _41973 = _15244 / float3(_15246);
                }
                else
                {
                    _41973 = _7124;
                }
                float3 _15268 = cross(_15238, _41973);
                float _15270 = _15254.x;
                float _15274 = _15254.y;
                _41977 = (_41973 * _15274) + (_15268 * _15270);
                _41976 = (_41973 * _15270) - (_15268 * _15274);
                _41975 = _15238;
            }
            float _15300 = 1.08000004291534423828125 - _4479._m6.z;
            bool _15302 = _15190 < 1.0;
            bool _15309;
            if (_15302)
            {
                _15309 = _15695.z > _15300;
            }
            else
            {
                _15309 = _15302;
            }
            float3 _41982;
            float _41986;
            float _41988;
            if (_15309)
            {
                float3 _15314 = refract(-float3(dot(_7113, _41975), dot(_7113, _41976), dot(_7113, _41977)), _41972, 0.7485029697418212890625);
                float _15317 = _15314.z;
                float2 _41981;
                if (_15317 < (-0.001000000047497451305389404296875))
                {
                    _41981 = _15695.xy + (_15314.xy * ((_15300 - _15695.z) / _15317));
                }
                else
                {
                    _41981 = _15188;
                }
                float _15339 = length(_41981);
                float _15340 = smoothstep(_4479._m4.w - 0.0350000001490116119384765625, _4479._m4.w + 0.014999999664723873138427734375, _15339);
                float _15752 = _15339 / _4479._m4.w;
                float _15758 = precise::atan2(_41981.y, _41981.x + 9.999999717180685365747194737196e-10);
                float2 _15763 = float2(cos(_15758), sin(_15758));
                float3 _15770 = float3(_15763 * 26.0, _15752 * 2.2000000476837158203125);
                float3 _15855 = floor(_15770);
                float3 _15858 = _15770 - _15855;
                float3 _15866 = (_15858 * _15858) * (float3(3.0) - (_15858 * 2.0));
                uint3 _15933 = uint3(int3(_15855));
                uint _15946 = (((_15933.x * 1597334677u) ^ (_15933.y * 3812015801u)) ^ (_15933.z * 2798796415u)) * 1597334677u;
                uint3 _15961 = uint3(int3(_15855 + float3(1.0, 0.0, 0.0)));
                uint _15974 = (((_15961.x * 1597334677u) ^ (_15961.y * 3812015801u)) ^ (_15961.z * 2798796415u)) * 1597334677u;
                float _15875 = _15866.x;
                uint3 _15989 = uint3(int3(_15855 + float3(0.0, 1.0, 0.0)));
                uint _16002 = (((_15989.x * 1597334677u) ^ (_15989.y * 3812015801u)) ^ (_15989.z * 2798796415u)) * 1597334677u;
                uint3 _16017 = uint3(int3(_15855 + float3(1.0, 1.0, 0.0)));
                uint _16030 = (((_16017.x * 1597334677u) ^ (_16017.y * 3812015801u)) ^ (_16017.z * 2798796415u)) * 1597334677u;
                float _15891 = _15866.y;
                uint3 _16045 = uint3(int3(_15855 + float3(0.0, 0.0, 1.0)));
                uint _16058 = (((_16045.x * 1597334677u) ^ (_16045.y * 3812015801u)) ^ (_16045.z * 2798796415u)) * 1597334677u;
                uint3 _16073 = uint3(int3(_15855 + float3(1.0, 0.0, 1.0)));
                uint _16086 = (((_16073.x * 1597334677u) ^ (_16073.y * 3812015801u)) ^ (_16073.z * 2798796415u)) * 1597334677u;
                uint3 _16101 = uint3(int3(_15855 + float3(0.0, 1.0, 1.0)));
                uint _16114 = (((_16101.x * 1597334677u) ^ (_16101.y * 3812015801u)) ^ (_16101.z * 2798796415u)) * 1597334677u;
                uint3 _16129 = uint3(int3(_15855 + float3(1.0)));
                uint _16142 = (((_16129.x * 1597334677u) ^ (_16129.y * 3812015801u)) ^ (_16129.z * 2798796415u)) * 1597334677u;
                float3 _15780 = float3(_15763 * 61.0, (_15752 * 4.0) + 7.0);
                float3 _16168 = floor(_15780);
                float3 _16171 = _15780 - _16168;
                float3 _16179 = (_16171 * _16171) * (float3(3.0) - (_16171 * 2.0));
                uint3 _16246 = uint3(int3(_16168));
                uint _16259 = (((_16246.x * 1597334677u) ^ (_16246.y * 3812015801u)) ^ (_16246.z * 2798796415u)) * 1597334677u;
                uint3 _16274 = uint3(int3(_16168 + float3(1.0, 0.0, 0.0)));
                uint _16287 = (((_16274.x * 1597334677u) ^ (_16274.y * 3812015801u)) ^ (_16274.z * 2798796415u)) * 1597334677u;
                float _16188 = _16179.x;
                uint3 _16302 = uint3(int3(_16168 + float3(0.0, 1.0, 0.0)));
                uint _16315 = (((_16302.x * 1597334677u) ^ (_16302.y * 3812015801u)) ^ (_16302.z * 2798796415u)) * 1597334677u;
                uint3 _16330 = uint3(int3(_16168 + float3(1.0, 1.0, 0.0)));
                uint _16343 = (((_16330.x * 1597334677u) ^ (_16330.y * 3812015801u)) ^ (_16330.z * 2798796415u)) * 1597334677u;
                float _16204 = _16179.y;
                uint3 _16358 = uint3(int3(_16168 + float3(0.0, 0.0, 1.0)));
                uint _16371 = (((_16358.x * 1597334677u) ^ (_16358.y * 3812015801u)) ^ (_16358.z * 2798796415u)) * 1597334677u;
                uint3 _16386 = uint3(int3(_16168 + float3(1.0, 0.0, 1.0)));
                uint _16399 = (((_16386.x * 1597334677u) ^ (_16386.y * 3812015801u)) ^ (_16386.z * 2798796415u)) * 1597334677u;
                uint3 _16414 = uint3(int3(_16168 + float3(0.0, 1.0, 1.0)));
                uint _16427 = (((_16414.x * 1597334677u) ^ (_16414.y * 3812015801u)) ^ (_16414.z * 2798796415u)) * 1597334677u;
                uint3 _16442 = uint3(int3(_16168 + float3(1.0)));
                uint _16455 = (((_16442.x * 1597334677u) ^ (_16442.y * 3812015801u)) ^ (_16442.z * 2798796415u)) * 1597334677u;
                float3 _15791 = float3(_15763 * 9.0, (_15752 * 7.0) + 3.0);
                float3 _16481 = floor(_15791);
                float3 _16484 = _15791 - _16481;
                float3 _16492 = (_16484 * _16484) * (float3(3.0) - (_16484 * 2.0));
                uint3 _16559 = uint3(int3(_16481));
                uint _16572 = (((_16559.x * 1597334677u) ^ (_16559.y * 3812015801u)) ^ (_16559.z * 2798796415u)) * 1597334677u;
                uint3 _16587 = uint3(int3(_16481 + float3(1.0, 0.0, 0.0)));
                uint _16600 = (((_16587.x * 1597334677u) ^ (_16587.y * 3812015801u)) ^ (_16587.z * 2798796415u)) * 1597334677u;
                float _16501 = _16492.x;
                uint3 _16615 = uint3(int3(_16481 + float3(0.0, 1.0, 0.0)));
                uint _16628 = (((_16615.x * 1597334677u) ^ (_16615.y * 3812015801u)) ^ (_16615.z * 2798796415u)) * 1597334677u;
                uint3 _16643 = uint3(int3(_16481 + float3(1.0, 1.0, 0.0)));
                uint _16656 = (((_16643.x * 1597334677u) ^ (_16643.y * 3812015801u)) ^ (_16643.z * 2798796415u)) * 1597334677u;
                float _16517 = _16492.y;
                uint3 _16671 = uint3(int3(_16481 + float3(0.0, 0.0, 1.0)));
                uint _16684 = (((_16671.x * 1597334677u) ^ (_16671.y * 3812015801u)) ^ (_16671.z * 2798796415u)) * 1597334677u;
                uint3 _16699 = uint3(int3(_16481 + float3(1.0, 0.0, 1.0)));
                uint _16712 = (((_16699.x * 1597334677u) ^ (_16699.y * 3812015801u)) ^ (_16699.z * 2798796415u)) * 1597334677u;
                uint3 _16727 = uint3(int3(_16481 + float3(0.0, 1.0, 1.0)));
                uint _16740 = (((_16727.x * 1597334677u) ^ (_16727.y * 3812015801u)) ^ (_16727.z * 2798796415u)) * 1597334677u;
                uint3 _16755 = uint3(int3(_16481 + float3(1.0)));
                uint _16768 = (((_16755.x * 1597334677u) ^ (_16755.y * 3812015801u)) ^ (_16755.z * 2798796415u)) * 1597334677u;
                float _15795 = 1.10000002384185791015625 * ((mix(mix(mix(float((_15946 ^ (_15946 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15974 ^ (_15974 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15875), mix(float((_16002 ^ (_16002 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16030 ^ (_16030 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15875), _15891), mix(mix(float((_16058 ^ (_16058 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16086 ^ (_16086 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15875), mix(float((_16114 ^ (_16114 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16142 ^ (_16142 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15875), _15891), _15866.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_16259 ^ (_16259 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16287 ^ (_16287 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16188), mix(float((_16315 ^ (_16315 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16343 ^ (_16343 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16188), _16204), mix(mix(float((_16371 ^ (_16371 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16399 ^ (_16399 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16188), mix(float((_16427 ^ (_16427 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16455 ^ (_16455 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16188), _16204), _16179.z) * 0.3499999940395355224609375));
                float3 _15818 = mix((_4479._m4.xyz * (0.449999988079071044921875 + _15795)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_16572 ^ (_16572 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16600 ^ (_16600 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16501), mix(float((_16628 ^ (_16628 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16656 ^ (_16656 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16501), _16517), mix(mix(float((_16684 ^ (_16684 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16712 ^ (_16712 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16501), mix(float((_16740 ^ (_16740 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16768 ^ (_16768 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16501), _16517), _16492.z))), (_4479._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_15752 - (_4479._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _16798 = _15188 / float2(fast::max(_15190, 9.9999997473787516355514526367188e-05));
                float3 _16806 = float3(_16798 * 6.0, (_15190 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16867 = floor(_16806);
                float3 _16870 = _16806 - _16867;
                float3 _16878 = (_16870 * _16870) * (float3(3.0) - (_16870 * 2.0));
                uint3 _16945 = uint3(int3(_16867));
                uint _16958 = (((_16945.x * 1597334677u) ^ (_16945.y * 3812015801u)) ^ (_16945.z * 2798796415u)) * 1597334677u;
                uint3 _16973 = uint3(int3(_16867 + float3(1.0, 0.0, 0.0)));
                uint _16986 = (((_16973.x * 1597334677u) ^ (_16973.y * 3812015801u)) ^ (_16973.z * 2798796415u)) * 1597334677u;
                float _16887 = _16878.x;
                uint3 _17001 = uint3(int3(_16867 + float3(0.0, 1.0, 0.0)));
                uint _17014 = (((_17001.x * 1597334677u) ^ (_17001.y * 3812015801u)) ^ (_17001.z * 2798796415u)) * 1597334677u;
                uint3 _17029 = uint3(int3(_16867 + float3(1.0, 1.0, 0.0)));
                uint _17042 = (((_17029.x * 1597334677u) ^ (_17029.y * 3812015801u)) ^ (_17029.z * 2798796415u)) * 1597334677u;
                float _16903 = _16878.y;
                uint3 _17057 = uint3(int3(_16867 + float3(0.0, 0.0, 1.0)));
                uint _17070 = (((_17057.x * 1597334677u) ^ (_17057.y * 3812015801u)) ^ (_17057.z * 2798796415u)) * 1597334677u;
                uint3 _17085 = uint3(int3(_16867 + float3(1.0, 0.0, 1.0)));
                uint _17098 = (((_17085.x * 1597334677u) ^ (_17085.y * 3812015801u)) ^ (_17085.z * 2798796415u)) * 1597334677u;
                uint3 _17113 = uint3(int3(_16867 + float3(0.0, 1.0, 1.0)));
                uint _17126 = (((_17113.x * 1597334677u) ^ (_17113.y * 3812015801u)) ^ (_17113.z * 2798796415u)) * 1597334677u;
                uint3 _17141 = uint3(int3(_16867 + float3(1.0)));
                uint _17154 = (((_17141.x * 1597334677u) ^ (_17141.y * 3812015801u)) ^ (_17141.z * 2798796415u)) * 1597334677u;
                float3 _16815 = float3(_16798 * 15.0, (_15190 * 5.0) + 9.30000019073486328125);
                float3 _17180 = floor(_16815);
                float3 _17183 = _16815 - _17180;
                float3 _17191 = (_17183 * _17183) * (float3(3.0) - (_17183 * 2.0));
                uint3 _17258 = uint3(int3(_17180));
                uint _17271 = (((_17258.x * 1597334677u) ^ (_17258.y * 3812015801u)) ^ (_17258.z * 2798796415u)) * 1597334677u;
                uint3 _17286 = uint3(int3(_17180 + float3(1.0, 0.0, 0.0)));
                uint _17299 = (((_17286.x * 1597334677u) ^ (_17286.y * 3812015801u)) ^ (_17286.z * 2798796415u)) * 1597334677u;
                float _17200 = _17191.x;
                uint3 _17314 = uint3(int3(_17180 + float3(0.0, 1.0, 0.0)));
                uint _17327 = (((_17314.x * 1597334677u) ^ (_17314.y * 3812015801u)) ^ (_17314.z * 2798796415u)) * 1597334677u;
                uint3 _17342 = uint3(int3(_17180 + float3(1.0, 1.0, 0.0)));
                uint _17355 = (((_17342.x * 1597334677u) ^ (_17342.y * 3812015801u)) ^ (_17342.z * 2798796415u)) * 1597334677u;
                float _17216 = _17191.y;
                uint3 _17370 = uint3(int3(_17180 + float3(0.0, 0.0, 1.0)));
                uint _17383 = (((_17370.x * 1597334677u) ^ (_17370.y * 3812015801u)) ^ (_17370.z * 2798796415u)) * 1597334677u;
                uint3 _17398 = uint3(int3(_17180 + float3(1.0, 0.0, 1.0)));
                uint _17411 = (((_17398.x * 1597334677u) ^ (_17398.y * 3812015801u)) ^ (_17398.z * 2798796415u)) * 1597334677u;
                uint3 _17426 = uint3(int3(_17180 + float3(0.0, 1.0, 1.0)));
                uint _17439 = (((_17426.x * 1597334677u) ^ (_17426.y * 3812015801u)) ^ (_17426.z * 2798796415u)) * 1597334677u;
                uint3 _17454 = uint3(int3(_17180 + float3(1.0)));
                uint _17467 = (((_17454.x * 1597334677u) ^ (_17454.y * 3812015801u)) ^ (_17454.z * 2798796415u)) * 1597334677u;
                float _16832 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17271 ^ (_17271 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17299 ^ (_17299 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17200), mix(float((_17327 ^ (_17327 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17355 ^ (_17355 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17200), _17216), mix(mix(float((_17383 ^ (_17383 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17411 ^ (_17411 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17200), mix(float((_17439 ^ (_17439 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17467 ^ (_17467 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17200), _17216), _17191.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15190);
                float _16841 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16958 ^ (_16958 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16986 ^ (_16986 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16887), mix(float((_17014 ^ (_17014 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17042 ^ (_17042 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16887), _16903), mix(mix(float((_17070 ^ (_17070 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17098 ^ (_17098 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16887), mix(float((_17126 ^ (_17126 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17154 ^ (_17154 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16887), _16903), _16878.z)) - 1.0), 24.0) + _16832) * smoothstep(_4479._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15190);
                _41988 = _15340;
                _41986 = 1.0 - _15340;
                _41982 = mix(mix(float3(0.0040000001899898052215576171875), _15818 * (1.0 - ((_4479._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _15752))), float3(smoothstep(_4479._m5.w - 0.02500000037252902984619140625, _4479._m5.w + 0.02500000037252902984619140625, _15752))), mix(_4479._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15190))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16841 * _4479._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4479._m6.x)), float3(_15340));
            }
            else
            {
                float2 _17497 = _15188 / float2(fast::max(_15190, 9.9999997473787516355514526367188e-05));
                float3 _17505 = float3(_17497 * 6.0, (_15190 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17566 = floor(_17505);
                float3 _17569 = _17505 - _17566;
                float3 _17577 = (_17569 * _17569) * (float3(3.0) - (_17569 * 2.0));
                uint3 _17644 = uint3(int3(_17566));
                uint _17657 = (((_17644.x * 1597334677u) ^ (_17644.y * 3812015801u)) ^ (_17644.z * 2798796415u)) * 1597334677u;
                uint3 _17672 = uint3(int3(_17566 + float3(1.0, 0.0, 0.0)));
                uint _17685 = (((_17672.x * 1597334677u) ^ (_17672.y * 3812015801u)) ^ (_17672.z * 2798796415u)) * 1597334677u;
                float _17586 = _17577.x;
                uint3 _17700 = uint3(int3(_17566 + float3(0.0, 1.0, 0.0)));
                uint _17713 = (((_17700.x * 1597334677u) ^ (_17700.y * 3812015801u)) ^ (_17700.z * 2798796415u)) * 1597334677u;
                uint3 _17728 = uint3(int3(_17566 + float3(1.0, 1.0, 0.0)));
                uint _17741 = (((_17728.x * 1597334677u) ^ (_17728.y * 3812015801u)) ^ (_17728.z * 2798796415u)) * 1597334677u;
                float _17602 = _17577.y;
                uint3 _17756 = uint3(int3(_17566 + float3(0.0, 0.0, 1.0)));
                uint _17769 = (((_17756.x * 1597334677u) ^ (_17756.y * 3812015801u)) ^ (_17756.z * 2798796415u)) * 1597334677u;
                uint3 _17784 = uint3(int3(_17566 + float3(1.0, 0.0, 1.0)));
                uint _17797 = (((_17784.x * 1597334677u) ^ (_17784.y * 3812015801u)) ^ (_17784.z * 2798796415u)) * 1597334677u;
                uint3 _17812 = uint3(int3(_17566 + float3(0.0, 1.0, 1.0)));
                uint _17825 = (((_17812.x * 1597334677u) ^ (_17812.y * 3812015801u)) ^ (_17812.z * 2798796415u)) * 1597334677u;
                uint3 _17840 = uint3(int3(_17566 + float3(1.0)));
                uint _17853 = (((_17840.x * 1597334677u) ^ (_17840.y * 3812015801u)) ^ (_17840.z * 2798796415u)) * 1597334677u;
                float3 _17514 = float3(_17497 * 15.0, (_15190 * 5.0) + 9.30000019073486328125);
                float3 _17879 = floor(_17514);
                float3 _17882 = _17514 - _17879;
                float3 _17890 = (_17882 * _17882) * (float3(3.0) - (_17882 * 2.0));
                uint3 _17957 = uint3(int3(_17879));
                uint _17970 = (((_17957.x * 1597334677u) ^ (_17957.y * 3812015801u)) ^ (_17957.z * 2798796415u)) * 1597334677u;
                uint3 _17985 = uint3(int3(_17879 + float3(1.0, 0.0, 0.0)));
                uint _17998 = (((_17985.x * 1597334677u) ^ (_17985.y * 3812015801u)) ^ (_17985.z * 2798796415u)) * 1597334677u;
                float _17899 = _17890.x;
                uint3 _18013 = uint3(int3(_17879 + float3(0.0, 1.0, 0.0)));
                uint _18026 = (((_18013.x * 1597334677u) ^ (_18013.y * 3812015801u)) ^ (_18013.z * 2798796415u)) * 1597334677u;
                uint3 _18041 = uint3(int3(_17879 + float3(1.0, 1.0, 0.0)));
                uint _18054 = (((_18041.x * 1597334677u) ^ (_18041.y * 3812015801u)) ^ (_18041.z * 2798796415u)) * 1597334677u;
                float _17915 = _17890.y;
                uint3 _18069 = uint3(int3(_17879 + float3(0.0, 0.0, 1.0)));
                uint _18082 = (((_18069.x * 1597334677u) ^ (_18069.y * 3812015801u)) ^ (_18069.z * 2798796415u)) * 1597334677u;
                uint3 _18097 = uint3(int3(_17879 + float3(1.0, 0.0, 1.0)));
                uint _18110 = (((_18097.x * 1597334677u) ^ (_18097.y * 3812015801u)) ^ (_18097.z * 2798796415u)) * 1597334677u;
                uint3 _18125 = uint3(int3(_17879 + float3(0.0, 1.0, 1.0)));
                uint _18138 = (((_18125.x * 1597334677u) ^ (_18125.y * 3812015801u)) ^ (_18125.z * 2798796415u)) * 1597334677u;
                uint3 _18153 = uint3(int3(_17879 + float3(1.0)));
                uint _18166 = (((_18153.x * 1597334677u) ^ (_18153.y * 3812015801u)) ^ (_18153.z * 2798796415u)) * 1597334677u;
                float _17531 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17970 ^ (_17970 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17998 ^ (_17998 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17899), mix(float((_18026 ^ (_18026 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18054 ^ (_18054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17899), _17915), mix(mix(float((_18082 ^ (_18082 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18110 ^ (_18110 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17899), mix(float((_18138 ^ (_18138 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18166 ^ (_18166 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17899), _17915), _17890.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15190);
                float _17540 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17657 ^ (_17657 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17685 ^ (_17685 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17586), mix(float((_17713 ^ (_17713 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17741 ^ (_17741 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17586), _17602), mix(mix(float((_17769 ^ (_17769 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17797 ^ (_17797 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17586), mix(float((_17825 ^ (_17825 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17853 ^ (_17853 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17586), _17602), _17577.z)) - 1.0), 24.0) + _17531) * smoothstep(_4479._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15190);
                _41988 = 1.0;
                _41986 = 0.0;
                _41982 = mix(_4479._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15190))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17540 * _4479._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4479._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4479._m4.w, _4479._m4.w + 0.070000000298023223876953125, _15190))));
            }
            float _15400 = _15188.y;
            float _15415 = _15196 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_15188.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _15400)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_15400))));
            float _15417 = mix(1.0, _15415, 0.60000002384185791015625);
            float _15420 = dot(_7124, _7106);
            float3 _15454 = mix(_7124, _41977, float3(_41986));
            float3 _15458 = reflect(-_7113, _7124);
            bool _18191 = _458._m29.x > 0.5;
            float3 _42006;
            float3 _42016;
            if (_18191)
            {
                float _18278 = _15454.x;
                float _18283 = _15454.z;
                float _18285 = (_458._m29.z * _18278) - (_458._m29.w * _18283);
                float _18287 = _15454.y;
                float _18298 = (_458._m29.w * _18278) + (_458._m29.z * _18283);
                float _18316 = 1.09254801273345947265625 * _18285;
                spvUnsafeArray<float, 9> _37470 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _18287, 0.48860299587249755859375 * _18298, 0.48860299587249755859375 * _18285, _18316 * _18287, (1.09254801273345947265625 * _18287) * _18298, 0.3153919875621795654296875 * (((3.0 * _18298) * _18298) - 1.0), _18316 * _18298, 0.546274006366729736328125 * ((_18285 * _18285) - (_18287 * _18287)) });
                spvUnsafeArray<float, 9> _18230 = _37470;
                float3 _41991;
                _41991 = float3(0.0);
                for (int _41990 = 0; _41990 < 9; )
                {
                    _41991 += (_3203.read(uint2((int2(496, 256) + int2(_41990, 0))), 0).xyz * _18230[_41990]);
                    _41990++;
                    continue;
                }
                float _18411 = _15458.x;
                float _18416 = _15458.z;
                float2 _18448 = float2((precise::atan2((_458._m29.z * _18411) - (_458._m29.w * _18416), -((_458._m29.w * _18411) + (_458._m29.z * _18416))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15458.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _18469 = (_18448 * float2(512.0, 256.0)) - float2(0.5);
                float2 _18471 = floor(_18469);
                float2 _18474 = _18469 - _18471;
                int _18477 = int(_18471.x);
                int _18480 = int(_18471.y);
                int _41992;
                if (_18477 < 0)
                {
                    _41992 = _18477 + 512;
                }
                else
                {
                    _41992 = _18477;
                }
                int _41993;
                if (_41992 >= 512)
                {
                    _41993 = _41992 - 512;
                }
                else
                {
                    _41993 = _41992;
                }
                int _18500 = _41993 + 1;
                int _43834 = (_18500 == 512) ? 0 : _18500;
                int _18515 = min((_18480 + 1), 255);
                int _18517 = max(_18480, 0);
                float3 _18570 = float3(_18474.x);
                float2 _18602 = (_18448 * float2(256.0, 128.0)) - float2(0.5);
                float2 _18604 = floor(_18602);
                float2 _18607 = _18602 - _18604;
                int _18610 = int(_18604.x);
                int _18613 = int(_18604.y);
                int _41999;
                if (_18610 < 0)
                {
                    _41999 = _18610 + 256;
                }
                else
                {
                    _41999 = _18610;
                }
                int _42000;
                if (_41999 >= 256)
                {
                    _42000 = _41999 - 256;
                }
                else
                {
                    _42000 = _41999;
                }
                int _18633 = _42000 + 1;
                int _43835 = (_18633 == 256) ? 0 : _18633;
                int _18648 = min((_18613 + 1), 127);
                int _18650 = max(_18613, 0);
                float3 _18703 = float3(_18607.x);
                _42016 = mix(mix(mix(_3203.read(uint2(int2(_41993, _18517)), 0).xyz, _3203.read(uint2(int2(_43834, _18517)), 0).xyz, _18570), mix(_3203.read(uint2(int2(_41993, _18515)), 0).xyz, _3203.read(uint2(int2(_43834, _18515)), 0).xyz, _18570), float3(_18474.y)), mix(mix(_3203.read(uint2((int2(0, 256) + int2(_42000, _18650))), 0).xyz, _3203.read(uint2((int2(0, 256) + int2(_43835, _18650))), 0).xyz, _18703), mix(_3203.read(uint2((int2(0, 256) + int2(_42000, _18648))), 0).xyz, _3203.read(uint2((int2(0, 256) + int2(_43835, _18648))), 0).xyz, _18703), float3(_18607.y)), float3(0.3499999940395355224609375)) * _458._m29.y;
                _42006 = fast::max(_41991, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _18731 = mix(_458._m9.xyz, _458._m8.xyz, float3((_15454.y * 0.5) + 0.5)) * _458._m8.w;
                _42016 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_15458.y * 0.5) + 0.5)) * _458._m8.w, _18731, float3(0.070000000298023223876953125));
                _42006 = _18731;
            }
            float3 _42107;
            if (_458._m34.y > 0.5)
            {
                int _18868 = int(_458._m34.y);
                int _18871 = int(_458._m34.x);
                float3 _42014;
                _42014 = _42006;
                float3 _43564;
                for (int _42013 = 0; _42013 < _18868; _42014 = _43564, _42013++)
                {
                    int _18883 = 8 * (_18871 + _42013);
                    float4 _19092 = as_type<float4>(_1954._m0[_18883 + 3]);
                    float4 _19136 = as_type<float4>(_1954._m0[_18883]);
                    float4 _19142 = as_type<float4>(_1954._m0[_18883 + 1]);
                    float4 _19148 = as_type<float4>(_1954._m0[_18883 + 2]);
                    float3 _19110 = _19136.xyz;
                    float _19114 = _19136.w;
                    float3 _19117 = _19142.xyz;
                    float _19121 = _19142.w;
                    float3 _19124 = _19148.xyz;
                    float _19128 = _19148.w;
                    float3 _19130 = float3(dot(_19110, in.m_4236) + _19114, dot(_19117, in.m_4236) + _19121, dot(_19124, in.m_4236) + _19128);
                    float3 _18892 = _19092.xyz;
                    float _18894 = _19092.w;
                    float _42298;
                    do
                    {
                        float3 _19160 = _18892 - abs(_19130);
                        float _19168 = fast::min(_19160.x, fast::min(_19160.y, _19160.z));
                        if (_19168 <= 0.0)
                        {
                            _42298 = 0.0;
                            break;
                        }
                        if (_18894 <= 0.0)
                        {
                            _42298 = 1.0;
                            break;
                        }
                        float _19180 = fast::min(_19168 / _18894, 1.0);
                        _42298 = (_19180 * _19180) * (3.0 - (2.0 * _19180));
                        break;
                    } while(false);
                    if (_42298 <= 0.0)
                    {
                        _43564 = _42014;
                        continue;
                    }
                    float3 _18903 = as_type<float4>(_1954._m0[_18883 + 4]).xyz;
                    float4 _19201 = as_type<float4>(_1954._m0[_18883 + 5]);
                    int _19207 = int(((device uint*)&_1954._m0[_18883 + 6])[0u]);
                    float _19217 = dot(_19110, _15454);
                    float _19223 = dot(_19117, _15454);
                    float _19229 = dot(_19124, _15454);
                    float3 _19230 = float3(_19217, _19223, _19229);
                    float3 _18923 = (in.m_4236 + (_15454 * _19201.x)) + (_7113 * _19201.y);
                    float3 _18942 = fast::clamp((((float3(dot(_19110, _18923) + _19114, dot(_19117, _18923) + _19121, dot(_19124, _18923) + _19128) + _18892) / fast::max(_18892 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18903) - float3(0.5), float3(0.0), _18903 - float3(1.0));
                    int3 _18944 = int3(_18903);
                    int3 _18951 = min(int3(_18942), max((_18944 - int3(2)), int3(0)));
                    float3 _18955 = _18942 - float3(_18951);
                    float _19310 = 0.48860299587249755859375 * _19223;
                    float _19313 = 0.48860299587249755859375 * _19229;
                    float _19316 = 0.48860299587249755859375 * _19217;
                    float _19321 = 1.09254801273345947265625 * _19217;
                    float _19324 = _19321 * _19223;
                    float _19330 = (1.09254801273345947265625 * _19223) * _19229;
                    float _19338 = 0.3153919875621795654296875 * (((3.0 * _19229) * _19229) - 1.0);
                    float _19344 = _19321 * _19229;
                    float _19358 = 0.546274006366729736328125 * ((_19217 * _19217) - (_19223 * _19223));
                    int3 _19377 = _18944 - int3(1);
                    int3 _19378 = min(_18951, _19377);
                    int _19383 = _18944.x;
                    int _19387 = _18944.y;
                    int _19395 = _19207 + ((_19378.x + (_19383 * (_19378.y + (_19387 * _19378.z)))) * 4);
                    float3 _19398 = float3(1.0) - _18955;
                    float3 _19416 = (((((float3(_19378) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _19426 = dot(_19416 * rsqrt(fast::max(dot(_19416, _19416), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    float _19429 = _19398.x;
                    float _19431 = _19398.y;
                    float _19432 = _19429 * _19431;
                    float _19434 = _19398.z;
                    int _19458 = _19395 + 3;
                    float _19444 = ((_19432 * _19434) * ((0.25 * (_19426 * _19426)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_19458])[1u])).y > 0.5);
                    int _19488 = _19395 + 1;
                    int _19492 = _19395 + 2;
                    float2 _19504 = float2(as_type<half2>(_1954._m0[_19395].y));
                    float2 _19513 = float2(as_type<half2>(_1954._m0[_19488].x));
                    float2 _19522 = float2(as_type<half2>(_1954._m0[_19488].w));
                    float2 _19531 = float2(as_type<half2>(_1954._m0[_19492].z));
                    float3 _19619 = (((((((float3(float2(as_type<half2>(_1954._m0[_19395].x)), _19504.x) * 0.2820949852466583251953125) + (float3(_19504.y, float2(as_type<half2>(_1954._m0[_19395].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_19395].w)), _19513.x) * _19313)) + (float3(_19513.y, float2(as_type<half2>(_1954._m0[_19488].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_19488].z)), _19522.x) * _19324)) + (float3(_19522.y, float2(as_type<half2>(_1954._m0[_19492].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_19492].y)), _19531.x) * _19338)) + (float3(_19531.y, float2(as_type<half2>(_1954._m0[_19492].w))) * _19344);
                    int3 _19647 = min((_18951 + int3(1, 0, 0)), _19377);
                    int _19664 = _19207 + ((_19647.x + (_19383 * (_19647.y + (_19387 * _19647.z)))) * 4);
                    float3 _19685 = (((((float3(_19647) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _19695 = dot(_19685 * rsqrt(fast::max(dot(_19685, _19685), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    float _19698 = _18955.x;
                    float _19701 = _19698 * _19431;
                    int _19727 = _19664 + 3;
                    float _19713 = ((_19701 * _19434) * ((0.25 * (_19695 * _19695)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_19727])[1u])).y > 0.5);
                    int _19757 = _19664 + 1;
                    int _19761 = _19664 + 2;
                    float2 _19773 = float2(as_type<half2>(_1954._m0[_19664].y));
                    float2 _19782 = float2(as_type<half2>(_1954._m0[_19757].x));
                    float2 _19791 = float2(as_type<half2>(_1954._m0[_19757].w));
                    float2 _19800 = float2(as_type<half2>(_1954._m0[_19761].z));
                    float3 _19888 = (((((((float3(float2(as_type<half2>(_1954._m0[_19664].x)), _19773.x) * 0.2820949852466583251953125) + (float3(_19773.y, float2(as_type<half2>(_1954._m0[_19664].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_19664].w)), _19782.x) * _19313)) + (float3(_19782.y, float2(as_type<half2>(_1954._m0[_19757].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_19757].z)), _19791.x) * _19324)) + (float3(_19791.y, float2(as_type<half2>(_1954._m0[_19761].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_19761].y)), _19800.x) * _19338)) + (float3(_19800.y, float2(as_type<half2>(_1954._m0[_19761].w))) * _19344);
                    int3 _19916 = min((_18951 + int3(0, 1, 0)), _19377);
                    int _19933 = _19207 + ((_19916.x + (_19383 * (_19916.y + (_19387 * _19916.z)))) * 4);
                    float3 _19954 = (((((float3(_19916) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _19964 = dot(_19954 * rsqrt(fast::max(dot(_19954, _19954), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    float _19969 = _18955.y;
                    float _19970 = _19429 * _19969;
                    int _19996 = _19933 + 3;
                    float _19982 = ((_19970 * _19434) * ((0.25 * (_19964 * _19964)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_19996])[1u])).y > 0.5);
                    int _20026 = _19933 + 1;
                    int _20030 = _19933 + 2;
                    float2 _20042 = float2(as_type<half2>(_1954._m0[_19933].y));
                    float2 _20051 = float2(as_type<half2>(_1954._m0[_20026].x));
                    float2 _20060 = float2(as_type<half2>(_1954._m0[_20026].w));
                    float2 _20069 = float2(as_type<half2>(_1954._m0[_20030].z));
                    float3 _20157 = (((((((float3(float2(as_type<half2>(_1954._m0[_19933].x)), _20042.x) * 0.2820949852466583251953125) + (float3(_20042.y, float2(as_type<half2>(_1954._m0[_19933].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_19933].w)), _20051.x) * _19313)) + (float3(_20051.y, float2(as_type<half2>(_1954._m0[_20026].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_20026].z)), _20060.x) * _19324)) + (float3(_20060.y, float2(as_type<half2>(_1954._m0[_20030].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_20030].y)), _20069.x) * _19338)) + (float3(_20069.y, float2(as_type<half2>(_1954._m0[_20030].w))) * _19344);
                    int3 _20185 = min((_18951 + int3(1, 1, 0)), _19377);
                    int _20202 = _19207 + ((_20185.x + (_19383 * (_20185.y + (_19387 * _20185.z)))) * 4);
                    float3 _20223 = (((((float3(_20185) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _20233 = dot(_20223 * rsqrt(fast::max(dot(_20223, _20223), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    float _20239 = _19698 * _19969;
                    int _20265 = _20202 + 3;
                    float _20251 = ((_20239 * _19434) * ((0.25 * (_20233 * _20233)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_20265])[1u])).y > 0.5);
                    int _20295 = _20202 + 1;
                    int _20299 = _20202 + 2;
                    float2 _20311 = float2(as_type<half2>(_1954._m0[_20202].y));
                    float2 _20320 = float2(as_type<half2>(_1954._m0[_20295].x));
                    float2 _20329 = float2(as_type<half2>(_1954._m0[_20295].w));
                    float2 _20338 = float2(as_type<half2>(_1954._m0[_20299].z));
                    float3 _20426 = (((((((float3(float2(as_type<half2>(_1954._m0[_20202].x)), _20311.x) * 0.2820949852466583251953125) + (float3(_20311.y, float2(as_type<half2>(_1954._m0[_20202].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_20202].w)), _20320.x) * _19313)) + (float3(_20320.y, float2(as_type<half2>(_1954._m0[_20295].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_20295].z)), _20329.x) * _19324)) + (float3(_20329.y, float2(as_type<half2>(_1954._m0[_20299].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_20299].y)), _20338.x) * _19338)) + (float3(_20338.y, float2(as_type<half2>(_1954._m0[_20299].w))) * _19344);
                    int3 _20454 = min((_18951 + int3(0, 0, 1)), _19377);
                    int _20471 = _19207 + ((_20454.x + (_19383 * (_20454.y + (_19387 * _20454.z)))) * 4);
                    float3 _20492 = (((((float3(_20454) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _20502 = dot(_20492 * rsqrt(fast::max(dot(_20492, _20492), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    float _20510 = _18955.z;
                    int _20534 = _20471 + 3;
                    float _20520 = ((_19432 * _20510) * ((0.25 * (_20502 * _20502)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_20534])[1u])).y > 0.5);
                    int _20564 = _20471 + 1;
                    int _20568 = _20471 + 2;
                    float2 _20580 = float2(as_type<half2>(_1954._m0[_20471].y));
                    float2 _20589 = float2(as_type<half2>(_1954._m0[_20564].x));
                    float2 _20598 = float2(as_type<half2>(_1954._m0[_20564].w));
                    float2 _20607 = float2(as_type<half2>(_1954._m0[_20568].z));
                    float3 _20695 = (((((((float3(float2(as_type<half2>(_1954._m0[_20471].x)), _20580.x) * 0.2820949852466583251953125) + (float3(_20580.y, float2(as_type<half2>(_1954._m0[_20471].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_20471].w)), _20589.x) * _19313)) + (float3(_20589.y, float2(as_type<half2>(_1954._m0[_20564].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_20564].z)), _20598.x) * _19324)) + (float3(_20598.y, float2(as_type<half2>(_1954._m0[_20568].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_20568].y)), _20607.x) * _19338)) + (float3(_20607.y, float2(as_type<half2>(_1954._m0[_20568].w))) * _19344);
                    float4 _19022 = (((float4((_19619 + (float3(float2(as_type<half2>(_1954._m0[_19458].x)), float2(as_type<half2>(_1954._m0[_19458].y)).x) * _19358)) * _19444, _19444) + float4((_19888 + (float3(float2(as_type<half2>(_1954._m0[_19727].x)), float2(as_type<half2>(_1954._m0[_19727].y)).x) * _19358)) * _19713, _19713)) + float4((_20157 + (float3(float2(as_type<half2>(_1954._m0[_19996].x)), float2(as_type<half2>(_1954._m0[_19996].y)).x) * _19358)) * _19982, _19982)) + float4((_20426 + (float3(float2(as_type<half2>(_1954._m0[_20265].x)), float2(as_type<half2>(_1954._m0[_20265].y)).x) * _19358)) * _20251, _20251)) + float4((_20695 + (float3(float2(as_type<half2>(_1954._m0[_20534].x)), float2(as_type<half2>(_1954._m0[_20534].y)).x) * _19358)) * _20520, _20520);
                    int3 _20723 = min((_18951 + int3(1, 0, 1)), _19377);
                    int _20740 = _19207 + ((_20723.x + (_19383 * (_20723.y + (_19387 * _20723.z)))) * 4);
                    float3 _20761 = (((((float3(_20723) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _20771 = dot(_20761 * rsqrt(fast::max(dot(_20761, _20761), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    int _20803 = _20740 + 3;
                    float _20789 = ((_19701 * _20510) * ((0.25 * (_20771 * _20771)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_20803])[1u])).y > 0.5);
                    int _20833 = _20740 + 1;
                    int _20837 = _20740 + 2;
                    float2 _20849 = float2(as_type<half2>(_1954._m0[_20740].y));
                    float2 _20858 = float2(as_type<half2>(_1954._m0[_20833].x));
                    float2 _20867 = float2(as_type<half2>(_1954._m0[_20833].w));
                    float2 _20876 = float2(as_type<half2>(_1954._m0[_20837].z));
                    float3 _20964 = (((((((float3(float2(as_type<half2>(_1954._m0[_20740].x)), _20849.x) * 0.2820949852466583251953125) + (float3(_20849.y, float2(as_type<half2>(_1954._m0[_20740].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_20740].w)), _20858.x) * _19313)) + (float3(_20858.y, float2(as_type<half2>(_1954._m0[_20833].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_20833].z)), _20867.x) * _19324)) + (float3(_20867.y, float2(as_type<half2>(_1954._m0[_20837].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_20837].y)), _20876.x) * _19338)) + (float3(_20876.y, float2(as_type<half2>(_1954._m0[_20837].w))) * _19344);
                    int3 _20992 = min((_18951 + int3(0, 1, 1)), _19377);
                    int _21009 = _19207 + ((_20992.x + (_19383 * (_20992.y + (_19387 * _20992.z)))) * 4);
                    float3 _21030 = (((((float3(_20992) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _21040 = dot(_21030 * rsqrt(fast::max(dot(_21030, _21030), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    int _21072 = _21009 + 3;
                    float _21058 = ((_19970 * _20510) * ((0.25 * (_21040 * _21040)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_21072])[1u])).y > 0.5);
                    int _21102 = _21009 + 1;
                    int _21106 = _21009 + 2;
                    float2 _21118 = float2(as_type<half2>(_1954._m0[_21009].y));
                    float2 _21127 = float2(as_type<half2>(_1954._m0[_21102].x));
                    float2 _21136 = float2(as_type<half2>(_1954._m0[_21102].w));
                    float2 _21145 = float2(as_type<half2>(_1954._m0[_21106].z));
                    float3 _21233 = (((((((float3(float2(as_type<half2>(_1954._m0[_21009].x)), _21118.x) * 0.2820949852466583251953125) + (float3(_21118.y, float2(as_type<half2>(_1954._m0[_21009].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_21009].w)), _21127.x) * _19313)) + (float3(_21127.y, float2(as_type<half2>(_1954._m0[_21102].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_21102].z)), _21136.x) * _19324)) + (float3(_21136.y, float2(as_type<half2>(_1954._m0[_21106].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_21106].y)), _21145.x) * _19338)) + (float3(_21145.y, float2(as_type<half2>(_1954._m0[_21106].w))) * _19344);
                    int3 _21261 = min((_18951 + int3(1)), _19377);
                    int _21278 = _19207 + ((_21261.x + (_19383 * (_21261.y + (_19387 * _21261.z)))) * 4);
                    float3 _21299 = (((((float3(_21261) + float3(0.5)) / _18903) * _18892) * 2.0) - _18892) - _19130;
                    float _21309 = dot(_21299 * rsqrt(fast::max(dot(_21299, _21299), 1.0000000133514319600180897396058e-10)), _19230) + 1.0;
                    int _21341 = _21278 + 3;
                    float _21327 = ((_20239 * _20510) * ((0.25 * (_21309 * _21309)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_21341])[1u])).y > 0.5);
                    int _21371 = _21278 + 1;
                    int _21375 = _21278 + 2;
                    float2 _21387 = float2(as_type<half2>(_1954._m0[_21278].y));
                    float2 _21396 = float2(as_type<half2>(_1954._m0[_21371].x));
                    float2 _21405 = float2(as_type<half2>(_1954._m0[_21371].w));
                    float2 _21414 = float2(as_type<half2>(_1954._m0[_21375].z));
                    float3 _21502 = (((((((float3(float2(as_type<half2>(_1954._m0[_21278].x)), _21387.x) * 0.2820949852466583251953125) + (float3(_21387.y, float2(as_type<half2>(_1954._m0[_21278].z))) * _19310)) + (float3(float2(as_type<half2>(_1954._m0[_21278].w)), _21396.x) * _19313)) + (float3(_21396.y, float2(as_type<half2>(_1954._m0[_21371].y))) * _19316)) + (float3(float2(as_type<half2>(_1954._m0[_21371].z)), _21405.x) * _19324)) + (float3(_21405.y, float2(as_type<half2>(_1954._m0[_21375].x))) * _19330)) + (float3(float2(as_type<half2>(_1954._m0[_21375].y)), _21414.x) * _19338)) + (float3(_21414.y, float2(as_type<half2>(_1954._m0[_21375].w))) * _19344);
                    float4 _19061 = ((_19022 + float4((_20964 + (float3(float2(as_type<half2>(_1954._m0[_20803].x)), float2(as_type<half2>(_1954._m0[_20803].y)).x) * _19358)) * _20789, _20789)) + float4((_21233 + (float3(float2(as_type<half2>(_1954._m0[_21072].x)), float2(as_type<half2>(_1954._m0[_21072].y)).x) * _19358)) * _21058, _21058)) + float4((_21502 + (float3(float2(as_type<half2>(_1954._m0[_21341].x)), float2(as_type<half2>(_1954._m0[_21341].y)).x) * _19358)) * _21327, _21327);
                    float _19065 = _19061.w;
                    float3 _43565;
                    if (_19065 > 9.9999997473787516355514526367188e-06)
                    {
                        _43565 = mix(_42014, (fast::max(_19061.xyz, float3(0.0)) / float3(_19065)) * _19201.z, float3(_42298));
                    }
                    else
                    {
                        _43565 = _42014;
                    }
                    _43564 = _43565;
                }
                _42107 = _42014;
            }
            else
            {
                _42107 = _42006;
            }
            float3 _42128;
            if (_458._m34.x > 0.5)
            {
                int _21550 = int(_458._m34.x);
                float _42019;
                float3 _42085;
                _42085 = float3(0.0);
                _42019 = 0.0;
                float _43569;
                float3 _43570;
                for (int _42018 = 0; _42018 < _21550; _42085 = _43570, _42019 = _43569, _42018++)
                {
                    if (_42019 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _21562 = _42018 * 8;
                    float4 _21677 = as_type<float4>(_1954._m0[_21562]);
                    float4 _21683 = as_type<float4>(_1954._m0[_21562 + 1]);
                    float4 _21689 = as_type<float4>(_1954._m0[_21562 + 2]);
                    float3 _21651 = _21677.xyz;
                    float3 _21658 = _21683.xyz;
                    float3 _21665 = _21689.xyz;
                    float3 _21671 = float3(dot(_21651, in.m_4236) + _21677.w, dot(_21658, in.m_4236) + _21683.w, dot(_21665, in.m_4236) + _21689.w);
                    float4 _21695 = as_type<float4>(_1954._m0[_21562 + 3]);
                    float _21573 = _21695.w;
                    float _42020;
                    do
                    {
                        float3 _21707 = _21695.xyz - abs(_21671);
                        float _21715 = fast::min(_21707.x, fast::min(_21707.y, _21707.z));
                        if (_21715 <= 0.0)
                        {
                            _42020 = 0.0;
                            break;
                        }
                        if (_21573 <= 0.0)
                        {
                            _42020 = 1.0;
                            break;
                        }
                        float _21727 = fast::min(_21715 / _21573, 1.0);
                        _42020 = (_21727 * _21727) * (3.0 - (2.0 * _21727));
                        break;
                    } while(false);
                    if (_42020 <= 0.0)
                    {
                        _43570 = _42085;
                        _43569 = _42019;
                        continue;
                    }
                    float4 _21742 = as_type<float4>(_1954._m0[_21562 + 4]);
                    float4 _21748 = as_type<float4>(_1954._m0[_21562 + 5]);
                    float3 _21771 = float3(dot(_21651, _15458), dot(_21658, _15458), dot(_21665, _15458));
                    float3 _42022;
                    if (_21742.w > 0.5)
                    {
                        float3 _21595 = _21742.xyz;
                        float3 _21801 = -_21595;
                        float3 _21803 = fast::clamp(_21671, _21801, _21595);
                        float3 _21813 = step(float3(9.9999999747524270787835121154785e-07), abs(_21771));
                        float3 _21823 = mix(float3(1000000015047466219876688855040.0), (mix(_21801, _21595, step(float3(0.0), _21771)) - _21803) / mix(float3(9.9999999747524270787835121154785e-07), _21771, _21813), _21813);
                        float3 _21839 = (_21803 + (_21771 * fast::max(fast::min(_21823.x, fast::min(_21823.y, _21823.z)), 0.0))) - _21748.xyz;
                        float3 _42021;
                        if (dot(_21839, _21839) > 9.9999999600419720025001879548654e-13)
                        {
                            _42021 = fast::normalize(_21839);
                        }
                        else
                        {
                            _42021 = _21771;
                        }
                        _42022 = _42021;
                    }
                    else
                    {
                        _42022 = _21771;
                    }
                    int _21856 = int(((device uint*)&_1954._m0[_21562 + 6])[0u]);
                    float2 _21906 = float2((precise::atan2(_42022.x, -_42022.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42022.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _21953 = (_21906 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _21955 = floor(_21953);
                    float2 _21958 = _21953 - _21955;
                    int _21961 = int(_21955.x);
                    int _21964 = int(_21955.y);
                    int _42023;
                    if (_21961 < 0)
                    {
                        _42023 = _21961 + 256;
                    }
                    else
                    {
                        _42023 = _21961;
                    }
                    int _42024;
                    if (_42023 >= 256)
                    {
                        _42024 = _42023 - 256;
                    }
                    else
                    {
                        _42024 = _42023;
                    }
                    int _21984 = _42024 + 1;
                    int _43836 = (_21984 == 256) ? 0 : _21984;
                    int _22052 = _21856 + (max(_21964, 0) * 256);
                    int _22054 = _22052 + _42024;
                    int _22056 = _22054 >> 1;
                    uint2 _42030;
                    if ((_22054 & 1) == 0)
                    {
                        _42030 = _1954._m0[_22056].xy;
                    }
                    else
                    {
                        _42030 = _1954._m0[_22056].zw;
                    }
                    int _22092 = _22052 + _43836;
                    int _22094 = _22092 >> 1;
                    uint2 _42032;
                    if ((_22092 & 1) == 0)
                    {
                        _42032 = _1954._m0[_22094].xy;
                    }
                    else
                    {
                        _42032 = _1954._m0[_22094].zw;
                    }
                    int _22128 = _21856 + (min((_21964 + 1), 127) * 256);
                    int _22130 = _22128 + _42024;
                    int _22132 = _22130 >> 1;
                    uint2 _42035;
                    if ((_22130 & 1) == 0)
                    {
                        _42035 = _1954._m0[_22132].xy;
                    }
                    else
                    {
                        _42035 = _1954._m0[_22132].zw;
                    }
                    int _22168 = _22128 + _43836;
                    int _22170 = _22168 >> 1;
                    uint2 _42036;
                    if ((_22168 & 1) == 0)
                    {
                        _42036 = _1954._m0[_22170].xy;
                    }
                    else
                    {
                        _42036 = _1954._m0[_22170].zw;
                    }
                    float3 _22030 = float3(_21958.x);
                    int _22233 = _21856 + 32768;
                    float2 _22240 = (_21906 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _22242 = floor(_22240);
                    float2 _22245 = _22240 - _22242;
                    int _22248 = int(_22242.x);
                    int _22251 = int(_22242.y);
                    int _42037;
                    if (_22248 < 0)
                    {
                        _42037 = _22248 + 128;
                    }
                    else
                    {
                        _42037 = _22248;
                    }
                    int _42038;
                    if (_42037 >= 128)
                    {
                        _42038 = _42037 - 128;
                    }
                    else
                    {
                        _42038 = _42037;
                    }
                    int _22271 = _42038 + 1;
                    int _43837 = (_22271 == 128) ? 0 : _22271;
                    int _22339 = _22233 + (max(_22251, 0) * 128);
                    int _22341 = _22339 + _42038;
                    int _22343 = _22341 >> 1;
                    uint2 _42044;
                    if ((_22341 & 1) == 0)
                    {
                        _42044 = _1954._m0[_22343].xy;
                    }
                    else
                    {
                        _42044 = _1954._m0[_22343].zw;
                    }
                    int _22379 = _22339 + _43837;
                    int _22381 = _22379 >> 1;
                    uint2 _42046;
                    if ((_22379 & 1) == 0)
                    {
                        _42046 = _1954._m0[_22381].xy;
                    }
                    else
                    {
                        _42046 = _1954._m0[_22381].zw;
                    }
                    int _22415 = _22233 + (min((_22251 + 1), 63) * 128);
                    int _22417 = _22415 + _42038;
                    int _22419 = _22417 >> 1;
                    uint2 _42049;
                    if ((_22417 & 1) == 0)
                    {
                        _42049 = _1954._m0[_22419].xy;
                    }
                    else
                    {
                        _42049 = _1954._m0[_22419].zw;
                    }
                    int _22455 = _22415 + _43837;
                    int _22457 = _22455 >> 1;
                    uint2 _42050;
                    if ((_22455 & 1) == 0)
                    {
                        _42050 = _1954._m0[_22457].xy;
                    }
                    else
                    {
                        _42050 = _1954._m0[_22457].zw;
                    }
                    float3 _22317 = float3(_22245.x);
                    float3 _21611 = mix(mix(mix(float3(float2(as_type<half2>(_42030.x)), float2(as_type<half2>(_42030.y)).x), float3(float2(as_type<half2>(_42032.x)), float2(as_type<half2>(_42032.y)).x), _22030), mix(float3(float2(as_type<half2>(_42035.x)), float2(as_type<half2>(_42035.y)).x), float3(float2(as_type<half2>(_42036.x)), float2(as_type<half2>(_42036.y)).x), _22030), float3(_21958.y)), mix(mix(float3(float2(as_type<half2>(_42044.x)), float2(as_type<half2>(_42044.y)).x), float3(float2(as_type<half2>(_42046.x)), float2(as_type<half2>(_42046.y)).x), _22317), mix(float3(float2(as_type<half2>(_42049.x)), float2(as_type<half2>(_42049.y)).x), float3(float2(as_type<half2>(_42050.x)), float2(as_type<half2>(_42050.y)).x), _22317), float3(_22245.y)), float3(0.3499999940395355224609375)) * _21748.w;
                    float _21615 = _42020 * (1.0 - _42019);
                    _43570 = _42085 + (_21611 * _21615);
                    _43569 = _42019 + _21615;
                }
                _42128 = _42085 + (_42016 * (1.0 - _42019));
            }
            else
            {
                _42128 = _42016;
            }
            float3 _15470 = (((float3((fast::max((dot(_41977, _7106) * 0.64999997615814208984375) + (_15420 * 0.3499999940395355224609375), 0.0) * _41986) + (fast::max((_15420 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41988)) * _7168) * _41188) * _15417) + ((_42107 * _41203) * _15415);
            float _15474 = fast::max(dot(_7124, _7113), 9.9999997473787516355514526367188e-05);
            float _15480 = fast::clamp(_15420, 0.0, 1.0);
            float _15493 = fast::clamp(dot(_7124, _7118), 0.0, 1.0);
            float _22506 = ((_15493 * _15493) * (-0.999975979328155517578125)) + 1.0;
            float _22530 = sqrt(((_15474 * _15474) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _15511 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7113, _7118), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22506) * _22506) * fast::max((_15480 * _22530) + (_15474 * sqrt(((_15480 * _15480) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15480) * _7168) * _41188) * _15417;
            float3 _42163;
            float3 _42200;
            if (_458._m13.w > 0.5)
            {
                float2 _22575 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _22603 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4236) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _22575.y) * _458._m13.x) + _22575.x);
                uint _22605 = _22603 >> uint(2);
                uint _22607 = _22603 & 3u;
                uint _22611 = _4364._m0[_22605][_22607] & 65535u;
                uint _22613 = _4364._m0[_22605][_22607] >> uint(16);
                float3 _42164;
                float3 _42201;
                _42201 = _15470;
                _42164 = _15511;
                for (uint _42160 = _22611; _42160 < (_22611 + _22613); )
                {
                    uint _22619 = _42160 / 3u;
                    uint _22632 = (_4385._m0[_22619 >> uint(2)][_22619 & 3u] >> ((_42160 - (_22619 * 3u)) * 10u)) & 1023u;
                    float3 _22649 = _4229._m0[_22632].xyz - in.m_4236;
                    float _22652 = dot(_22649, _22649);
                    float _22656 = _22652 * _4229._m0[_22632].w;
                    float _22661 = fast::clamp(1.0 - (_22656 * _22656), 0.0, 1.0);
                    float3 _22666 = _22649 * rsqrt(fast::max(_22652, 9.9999999392252902907785028219223e-09));
                    float _22684 = fast::clamp((dot(-_22666, _4271._m0[_22632].xyz) * _4263._m0[_22632].w) + _4271._m0[_22632].w, 0.0, 1.0);
                    float3 _15537 = (_4263._m0[_22632].xyz * ((((_22661 * _22661) * _22684) * _22684) / fast::max(_22652, 9.9999997473787516355514526367188e-05))) * _15417;
                    float _15541 = dot(_7124, _22666);
                    float3 _15572 = fast::normalize(_22666 + _7113);
                    float _15574 = fast::clamp(_15541, 0.0, 1.0);
                    float _15587 = fast::clamp(dot(_7124, _15572), 0.0, 1.0);
                    float _22723 = ((_15587 * _15587) * (-0.999975979328155517578125)) + 1.0;
                    _42201 += (float3((fast::max((dot(_41977, _22666) * 0.64999997615814208984375) + (_15541 * 0.3499999940395355224609375), 0.0) * _41986) + (fast::max((_15541 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41988)) * _15537);
                    _42164 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7113, _15572), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22723) * _22723) * fast::max((_15574 * _22530) + (_15474 * sqrt(((_15574 * _15574) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15574) * _15537);
                    _42160++;
                    continue;
                }
                _42200 = _42201;
                _42163 = _42164;
            }
            else
            {
                _42200 = _15470;
                _42163 = _15511;
            }
            float2 _42161;
            if (_18191)
            {
                _42161 = _3304.sample(_3306, (((float2(_15474, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _42161 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _15474)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _15619 = (float3(0.02500000037252902984619140625) * _42161.x) + float3(_42161.y);
            float3 _15627 = _42163 + ((_15619 * _42128) * mix(1.0, _15415, 0.699999988079071044921875));
            _42971 = _15627;
            _42334 = (((_41982 * _41117) * _42200) * (float3(1.0) - _15619)) + _15627;
        }
        else
        {
            float3 _41206;
            do
            {
                if ((_4479._m3.x <= 0.0) || (_4479._m3.y <= 0.0))
                {
                    _41206 = _41135;
                    break;
                }
                float3 _23333 = dfdx(in.m_3650);
                float3 _23335 = dfdy(in.m_3650);
                float _23342 = fast::max(length(_23333), length(_23335)) * _4479._m3.y;
                float _23345 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _23342);
                if (_23345 <= 0.0)
                {
                    _41206 = _41135;
                    break;
                }
                float3 _23353 = in.m_3650 * _4479._m3.y;
                float3 _23464 = floor(_23353);
                float3 _23467 = _23353 - _23464;
                float3 _23475 = (_23467 * _23467) * (float3(3.0) - (_23467 * 2.0));
                uint3 _23674 = uint3(int3(_23464));
                uint _23687 = (((_23674.x * 1597334677u) ^ (_23674.y * 3812015801u)) ^ (_23674.z * 2798796415u)) * 1597334677u;
                float _23694 = float((_23687 ^ (_23687 >> uint(16))) & 65535u);
                float _23695 = _23694 * 1.525902189314365386962890625e-05;
                uint3 _23702 = uint3(int3(_23464 + float3(1.0, 0.0, 0.0)));
                uint _23715 = (((_23702.x * 1597334677u) ^ (_23702.y * 3812015801u)) ^ (_23702.z * 2798796415u)) * 1597334677u;
                float _23723 = float((_23715 ^ (_23715 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23730 = uint3(int3(_23464 + float3(0.0, 1.0, 0.0)));
                uint _23743 = (((_23730.x * 1597334677u) ^ (_23730.y * 3812015801u)) ^ (_23730.z * 2798796415u)) * 1597334677u;
                float _23751 = float((_23743 ^ (_23743 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23758 = uint3(int3(_23464 + float3(1.0, 1.0, 0.0)));
                uint _23771 = (((_23758.x * 1597334677u) ^ (_23758.y * 3812015801u)) ^ (_23758.z * 2798796415u)) * 1597334677u;
                float _23779 = float((_23771 ^ (_23771 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23786 = uint3(int3(_23464 + float3(0.0, 0.0, 1.0)));
                uint _23799 = (((_23786.x * 1597334677u) ^ (_23786.y * 3812015801u)) ^ (_23786.z * 2798796415u)) * 1597334677u;
                float _23807 = float((_23799 ^ (_23799 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23814 = uint3(int3(_23464 + float3(1.0, 0.0, 1.0)));
                uint _23827 = (((_23814.x * 1597334677u) ^ (_23814.y * 3812015801u)) ^ (_23814.z * 2798796415u)) * 1597334677u;
                float _23835 = float((_23827 ^ (_23827 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23842 = uint3(int3(_23464 + float3(0.0, 1.0, 1.0)));
                uint _23855 = (((_23842.x * 1597334677u) ^ (_23842.y * 3812015801u)) ^ (_23842.z * 2798796415u)) * 1597334677u;
                float _23863 = float((_23855 ^ (_23855 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23870 = uint3(int3(_23464 + float3(1.0)));
                uint _23883 = (((_23870.x * 1597334677u) ^ (_23870.y * 3812015801u)) ^ (_23870.z * 2798796415u)) * 1597334677u;
                float _23507 = _23723 - _23695;
                float _23510 = _23751 - _23695;
                float _23513 = _23807 - _23695;
                float _23516 = _23695 - _23723;
                float _23520 = (_23516 - _23751) + _23779;
                float _23527 = ((_23695 - _23751) - _23807) + _23863;
                float _23534 = (_23516 - _23807) + _23835;
                float _23550 = (((((((_23694 * (-1.525902189314365386962890625e-05)) + _23723) + _23751) - _23779) + _23807) - _23835) - _23863) + (float((_23883 ^ (_23883 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23554 = _23475.x;
                float _23559 = _23475.y;
                float _23564 = _23475.z;
                float _23570 = _23520 * _23554;
                float _23578 = _23527 * _23559;
                float _23586 = _23534 * _23564;
                float _23597 = (_23550 * _23554) * _23559;
                float _23601 = ((((((_23695 + (_23507 * _23554)) + (_23510 * _23559)) + (_23513 * _23564)) + (_23570 * _23559)) + (_23578 * _23564)) + (_23586 * _23554)) + (_23597 * _23564);
                float _23358 = 1.0 - _23601;
                float3 _23370 = (_23353 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _23924 = floor(_23370);
                float3 _23927 = _23370 - _23924;
                float3 _23935 = (_23927 * _23927) * (float3(3.0) - (_23927 * 2.0));
                uint3 _24134 = uint3(int3(_23924));
                uint _24147 = (((_24134.x * 1597334677u) ^ (_24134.y * 3812015801u)) ^ (_24134.z * 2798796415u)) * 1597334677u;
                float _24154 = float((_24147 ^ (_24147 >> uint(16))) & 65535u);
                float _24155 = _24154 * 1.525902189314365386962890625e-05;
                uint3 _24162 = uint3(int3(_23924 + float3(1.0, 0.0, 0.0)));
                uint _24175 = (((_24162.x * 1597334677u) ^ (_24162.y * 3812015801u)) ^ (_24162.z * 2798796415u)) * 1597334677u;
                float _24183 = float((_24175 ^ (_24175 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24190 = uint3(int3(_23924 + float3(0.0, 1.0, 0.0)));
                uint _24203 = (((_24190.x * 1597334677u) ^ (_24190.y * 3812015801u)) ^ (_24190.z * 2798796415u)) * 1597334677u;
                float _24211 = float((_24203 ^ (_24203 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24218 = uint3(int3(_23924 + float3(1.0, 1.0, 0.0)));
                uint _24231 = (((_24218.x * 1597334677u) ^ (_24218.y * 3812015801u)) ^ (_24218.z * 2798796415u)) * 1597334677u;
                float _24239 = float((_24231 ^ (_24231 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24246 = uint3(int3(_23924 + float3(0.0, 0.0, 1.0)));
                uint _24259 = (((_24246.x * 1597334677u) ^ (_24246.y * 3812015801u)) ^ (_24246.z * 2798796415u)) * 1597334677u;
                float _24267 = float((_24259 ^ (_24259 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24274 = uint3(int3(_23924 + float3(1.0, 0.0, 1.0)));
                uint _24287 = (((_24274.x * 1597334677u) ^ (_24274.y * 3812015801u)) ^ (_24274.z * 2798796415u)) * 1597334677u;
                float _24295 = float((_24287 ^ (_24287 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24302 = uint3(int3(_23924 + float3(0.0, 1.0, 1.0)));
                uint _24315 = (((_24302.x * 1597334677u) ^ (_24302.y * 3812015801u)) ^ (_24302.z * 2798796415u)) * 1597334677u;
                float _24323 = float((_24315 ^ (_24315 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24330 = uint3(int3(_23924 + float3(1.0)));
                uint _24343 = (((_24330.x * 1597334677u) ^ (_24330.y * 3812015801u)) ^ (_24330.z * 2798796415u)) * 1597334677u;
                float _23976 = _24155 - _24183;
                float _23980 = (_23976 - _24211) + _24239;
                float _23987 = ((_24155 - _24211) - _24267) + _24323;
                float _23994 = (_23976 - _24267) + _24295;
                float _24010 = (((((((_24154 * (-1.525902189314365386962890625e-05)) + _24183) + _24211) - _24239) + _24267) - _24295) - _24323) + (float((_24343 ^ (_24343 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _24014 = _23935.x;
                float _24019 = _23935.y;
                float _24024 = _23935.z;
                float3 _23387 = ((float4(_23601, ((_23467 * 6.0) * (float3(1.0) - _23467)) * float3(((_23507 + (_23520 * _23559)) + _23586) + ((_23550 * _23559) * _23564), ((_23510 + (_23527 * _23564)) + _23570) + ((_23550 * _23564) * _23554), ((_23513 + (_23534 * _23554)) + _23578) + _23597)).yzw * (((4.0 * _23358) * _23358) * _23358)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_43809, ((_23927 * 6.0) * (float3(1.0) - _23927)) * float3((((_24183 - _24155) + (_23980 * _24019)) + (_23994 * _24024)) + ((_24010 * _24019) * _24024), (((_24211 - _24155) + (_23987 * _24024)) + (_23980 * _24014)) + ((_24010 * _24024) * _24014), (((_24267 - _24155) + (_23994 * _24014)) + (_23987 * _24019)) + ((_24010 * _24014) * _24019))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _23342 * 2.900000095367431640625)))) * ((0.25 * _4479._m3.x) * _23345);
                float3 _23395 = dfdx(in.m_4236);
                float3 _23397 = dfdy(in.m_4236);
                float3 _23400 = cross(_23397, _41135);
                float _23406 = dot(_23395, _23400);
                float _23408 = abs(_23406);
                if (_23408 < 9.9999996826552253889678874634872e-21)
                {
                    _41206 = _41135;
                    break;
                }
                _41206 = fast::normalize((_41135 * _23408) - (((_23400 * dot(_23387, _23333)) + (cross(_41135, _23395) * dot(_23387, _23335))) * sign(_23406)));
                break;
            } while(false);
            float _22933 = fast::max(dot(_41206, _7113), 9.9999997473787516355514526367188e-05);
            float3 _22941 = mix(float3(0.0280000008642673492431640625), _41117, float3(_41205));
            float3 _22947 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4479._m0.w, float3(0.0), float3(1.0));
            bool _22950 = _4479._m0.w > 0.0;
            bool _22956;
            if (_22950)
            {
                _22956 = _4479._m1.x > 0.0;
            }
            else
            {
                _22956 = _22950;
            }
            bool _22963 = _22956 && (isunordered(_4479._m1.w, 0.5) || _4479._m1.w <= 0.5);
            float _41207;
            if (_22956)
            {
                _41207 = _4479._m1.y;
            }
            else
            {
                _41207 = 0.0;
            }
            bool _22973 = _41207 > 0.0;
            float _41208;
            if (_22963 || _22973)
            {
                _41208 = fast::clamp(length(fwidth(_7124)) / fast::max(length(fwidth(in.m_4236)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _41208 = 0.0;
            }
            float _22987 = fast::max(_41208, 2.0);
            spvUnsafeArray<float3, 2> _4731;
            spvUnsafeArray<float3, 2> _4738;
            spvUnsafeArray<float3, 2> _4744;
            spvUnsafeArray<float3, 2> _4751;
            if (_22963)
            {
                float3 _24364 = (_4479._m0.xyz * (_4479._m1.x * 0.5)) * _41208;
                for (int _41209 = 0; _41209 < 2; )
                {
                    float3 _24374 = _24364 * ((_41209 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _24377 = _24374 * 1.35562622547149658203125;
                    _4731[_41209] = cos(_24377);
                    _4738[_41209] = sin(_24377);
                    float3 _24387 = _24374 * 2.8569700717926025390625;
                    _4744[_41209] = cos(_24387);
                    _4751[_41209] = sin(_24387);
                    _41209++;
                    continue;
                }
            }
            float3 _41215;
            if (_22963)
            {
                _41215 = fast::normalize(mix(_41206, _7124, float3(_22947.x)));
            }
            else
            {
                _41215 = _41206;
            }
            float3 _41217;
            if (_22963)
            {
                _41217 = fast::normalize(mix(_41206, _7124, float3(_22947.y * 0.60000002384185791015625)));
            }
            else
            {
                _41217 = _41206;
            }
            float3 _41219;
            if (_22963)
            {
                _41219 = fast::normalize(mix(_41206, _7124, float3(_22947.z * 0.4000000059604644775390625)));
            }
            else
            {
                _41219 = _41206;
            }
            float _23040 = dot(_41217, _7106);
            float3 _23044 = float3(dot(_41215, _7106), _23040, dot(_41219, _7106));
            float3 _41222;
            if (_22963)
            {
                float3 _24409 = fast::clamp(_23044, float3(-1.0), float3(1.0));
                float3 _24416 = sqrt(fast::max(float3(1.0) - (_24409 * _24409), float3(0.0)));
                float3 _41221;
                _41221 = float3(0.0);
                for (int _41220 = 0; _41220 < 2; )
                {
                    _41221 += ((((fast::max(_24409, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24409 * _4731[_41220]) - (_24416 * _4738[_41220]), float3(0.0)) + fast::max((_24409 * _4731[_41220]) + (_24416 * _4738[_41220]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24409 * _4744[_41220]) - (_24416 * _4751[_41220]), float3(0.0)) + fast::max((_24409 * _4744[_41220]) + (_24416 * _4751[_41220]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41220 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _41220++;
                    continue;
                }
                _41222 = mix(fast::max(_23044, float3(0.0)), _41221, _22947);
            }
            else
            {
                _41222 = float3(fast::max(_23040, 0.0));
            }
            float3 _23061 = (_41222 * _7168) * _41188;
            float3 _41229;
            do
            {
                float _24530 = fast::clamp(dot(_41206, _7106), 0.0, 1.0);
                if (_24530 <= 0.0)
                {
                    _41229 = float3(0.0);
                    break;
                }
                float _24538 = fast::clamp(dot(_41206, _7118), 0.0, 1.0);
                float _24549 = fast::clamp(_41204 * _4479._m2.x, 0.04500000178813934326171875, 1.0);
                float _24552 = _24549 * _24549;
                float _24612 = _24552 * _24552;
                float _24615 = _24538 * _24538;
                float _24619 = (_24615 * (_24612 - 1.0)) + 1.0;
                float _24637 = _22933 * _22933;
                float _24639 = 1.0 - _24612;
                float _24648 = _24530 * _24530;
                float _24560 = (_24612 / ((3.1415927410125732421875 * _24619) * _24619)) * (0.5 / fast::max((_24530 * sqrt((_24637 * _24639) + _24612)) + (_22933 * sqrt((_24648 * _24639) + _24612)), 9.9999997473787516355514526367188e-06));
                float _41228;
                if (_4479._m2.w > 0.5)
                {
                    float _24569 = fast::clamp(_41204 * _4479._m2.y, 0.04500000178813934326171875, 1.0);
                    float _24572 = _24569 * _24569;
                    float _24667 = _24572 * _24572;
                    float _24674 = (_24615 * (_24667 - 1.0)) + 1.0;
                    float _24694 = 1.0 - _24667;
                    _41228 = mix(_24560, (_24667 / ((3.1415927410125732421875 * _24674) * _24674)) * (0.5 / fast::max((_24530 * sqrt((_24637 * _24694) + _24667)) + (_22933 * sqrt((_24648 * _24694) + _24667)), 9.9999997473787516355514526367188e-06)), _4479._m2.z);
                }
                else
                {
                    _41228 = _24560;
                }
                _41229 = (_22941 + ((float3(1.0) - _22941) * powr(1.0 - fast::clamp(dot(_7113, _7118), 0.0, 1.0), 5.0))) * ((_41228 * 3.1415927410125732421875) * _24530);
                break;
            } while(false);
            float3 _23074 = (_41229 * _7168) * _41188;
            bool _23085;
            if (_22973)
            {
                _23085 = dot(_7124, _7106) < 0.100000001490116119384765625;
            }
            else
            {
                _23085 = _22973;
            }
            bool _23091;
            if (_23085)
            {
                _23091 = _458._m4.w > 0.0;
            }
            else
            {
                _23091 = _23085;
            }
            float3 _41529;
            if (_23091)
            {
                float3 _41310;
                if (_7129)
                {
                    float3 _41309;
                    do
                    {
                        int _24743 = int(_458._m21.x);
                        if ((_458._m5.w < 0.5) || (_24743 == 0))
                        {
                            float _24851 = (1200.0 / _22987) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _24858 = (-_24851) * _24851;
                            _41309 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24858 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24858 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24858 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24858 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24858 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24858 * 0.13495276868343353271484375));
                            break;
                        }
                        float _24762 = dot(_458._m20.xyz, in.m_4236) + _458._m20.w;
                        int _41234;
                        _41234 = 0;
                        for (;;)
                        {
                            bool _24768 = _41234 < (_24743 - 1);
                            bool _24776;
                            if (_24768)
                            {
                                _24776 = _24762 > _458._m16[_41234];
                            }
                            else
                            {
                                _24776 = _24768;
                            }
                            if (_24776)
                            {
                                _41234++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_24762 > _458._m16[_41234])
                        {
                            float _24896 = (1200.0 / _22987) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _24903 = (-_24896) * _24896;
                            _41309 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24903 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24903 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24903 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24903 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24903 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24903 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _24948;
                        float3 _24800 = in.m_4236 - (_7124 * fast::max(_458._m18[_41234] * 2.0, 0.0040000001899898052215576171875));
                        float _41253;
                        do
                        {
                            _24948 = _458._m14[_41234];
                            float4 _24954 = _24948 * float4(_24800 + (_7106 * 0.0199999995529651641845703125), 1.0);
                            float _24957 = _24954.x;
                            bool _24958 = _24957 < 0.0;
                            bool _24965;
                            if (!_24958)
                            {
                                _24965 = _24957 > 1.0;
                            }
                            else
                            {
                                _24965 = _24958;
                            }
                            bool _24972;
                            if (!_24965)
                            {
                                _24972 = _24954.y < 0.0;
                            }
                            else
                            {
                                _24972 = _24965;
                            }
                            bool _24979;
                            if (!_24972)
                            {
                                _24979 = _24954.y > 1.0;
                            }
                            else
                            {
                                _24979 = _24972;
                            }
                            if (_24979)
                            {
                                _41253 = 1.0;
                                break;
                            }
                            float _25016;
                            float2 _24992 = float2(float(_41234 & 1), float(_41234 >> 1)) * _458._m23.xy;
                            float _24995 = fast::min(_24954.z, 1.0);
                            float _41236;
                            do
                            {
                                _25016 = _458._m25.z;
                                if (_25016 <= 0.0)
                                {
                                    _41236 = _458._m22.z;
                                    break;
                                }
                                _41236 = fast::max(_458._m25.w * (length(float3(_24948[0].x, _24948[1].x, _24948[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _25066 = _24992 + (_24954.xy * _458._m23.xy);
                            float2 _25079 = _458._m22.xy * 0.5;
                            float4 _25092 = float4(_24992 + _25079, (_24992 + _458._m23.xy) - _25079);
                            float _41251;
                            do
                            {
                                int _25109 = int(_25016);
                                if (_25109 > 0)
                                {
                                    float2 _25143 = _458._m22.xy * _41236;
                                    float _25145 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _25153 = 1.0 / float(_25109);
                                    float _41249;
                                    float _41250;
                                    float2 _41252;
                                    _41252 = float2(cos(_25145), sin(_25145));
                                    _41250 = 0.0;
                                    _41249 = 0.0;
                                    for (int _41248 = 0; _41248 < _25109; )
                                    {
                                        float _25164 = (float(_41248) + 0.5) * _25153;
                                        float2 _25168 = _41252 * sqrt(_25164);
                                        float _25171 = 1.0 - (0.5 * _25164);
                                        _41252 = float2((_41252.x * (-0.7373688220977783203125)) - (_41252.y * 0.675490319728851318359375), (_41252.x * 0.675490319728851318359375) + (_41252.y * (-0.7373688220977783203125)));
                                        _41250 += _25171;
                                        _41249 += (_25171 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25066 + (_25168 * _25143), _25092.xy, _25092.zw), _24995).xy, _24995));
                                        _41248++;
                                        continue;
                                    }
                                    _41251 = _41249 / _41250;
                                    break;
                                }
                                float _41247;
                                do
                                {
                                    int _25257 = int(_458._m22.z);
                                    if (_25257 <= 0)
                                    {
                                        _41247 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25066, _25092.xy, _25092.zw), _24995).xy, _24995);
                                        break;
                                    }
                                    float2 _25280 = (_25066 / _458._m22.xy) + float2(0.5);
                                    float2 _25281 = floor(_25280);
                                    float2 _25286 = _25280 - _25281;
                                    float2 _25289 = _25281 - float2(0.5);
                                    bool _25293 = _25257 == 1;
                                    spvUnsafeArray<float2, 3> _25241;
                                    spvUnsafeArray<float2, 3> _25242;
                                    if (_25293)
                                    {
                                        float2 _25296 = _25286 * 2.0;
                                        _25241[0] = float2(3.0) - _25296;
                                        _25241[1] = float2(1.0) + _25296;
                                        _25242[0] = ((float2(2.0) - _25286) / _25241[0]) - float2(1.0);
                                        _25242[1] = (_25286 / _25241[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _25323 = _25286 * 3.0;
                                        _25241[0] = float2(4.0) - _25323;
                                        _25241[1] = float2(7.0);
                                        _25241[2] = float2(1.0) + _25323;
                                        _25242[0] = ((float2(3.0) - (_25286 * 2.0)) / _25241[0]) - float2(2.0);
                                        _25242[1] = (float2(3.0) + _25286) / _25241[1];
                                        _25242[2] = (_25286 / _25241[2]) + float2(2.0);
                                    }
                                    int _43839 = _25293 ? 2 : 3;
                                    int _41237;
                                    float _41240;
                                    _41240 = 0.0;
                                    _41237 = 0;
                                    float _41246;
                                    for (; _41237 < _43839; _41240 = _41246, _41237++)
                                    {
                                        _41246 = _41240;
                                        for (int _41243 = 0; _41243 < _43839; )
                                        {
                                            _41246 += ((_25241[_41243].x * _25241[_41237].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25289 + float2(_25242[_41243].x, _25242[_41237].y)), _25092.xy, _25092.zw), _24995).xy, _24995));
                                            _41243++;
                                            continue;
                                        }
                                    }
                                    _41247 = _41240 * (_25293 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41251 = _41247;
                                break;
                            } while(false);
                            _41253 = _41251;
                            break;
                        } while(false);
                        if (_41253 <= 0.0)
                        {
                            _41309 = float3(0.0);
                            break;
                        }
                        float3 _41255;
                        float3 _41256;
                        _41256 = float3(1.0);
                        _41255 = float3(0.0);
                        float3 _24834;
                        float3 _25461;
                        spvUnsafeArray<float2, 3> _25770;
                        spvUnsafeArray<float2, 3> _25771;
                        for (int _41254 = 0; _41254 < 4; _41256 = _25461, _41255 = _24834, _41254++)
                        {
                            float _25425 = (_4584[_41254] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _25432 = (-_25425) * _25425;
                            _25461 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25432 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25432 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25432 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25432 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25432 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25432 * 0.13495276868343353271484375));
                            float _41286;
                            do
                            {
                                float4 _25483 = _24948 * float4(_24800 + (_7106 * _4584[_41254]), 1.0);
                                float _25486 = _25483.x;
                                bool _25487 = _25486 < 0.0;
                                bool _25494;
                                if (!_25487)
                                {
                                    _25494 = _25486 > 1.0;
                                }
                                else
                                {
                                    _25494 = _25487;
                                }
                                bool _25501;
                                if (!_25494)
                                {
                                    _25501 = _25483.y < 0.0;
                                }
                                else
                                {
                                    _25501 = _25494;
                                }
                                bool _25508;
                                if (!_25501)
                                {
                                    _25508 = _25483.y > 1.0;
                                }
                                else
                                {
                                    _25508 = _25501;
                                }
                                if (_25508)
                                {
                                    _41286 = 1.0;
                                    break;
                                }
                                float _25545;
                                float2 _25521 = float2(float(_41234 & 1), float(_41234 >> 1)) * _458._m23.xy;
                                float _25524 = fast::min(_25483.z, 1.0);
                                float _41269;
                                do
                                {
                                    _25545 = _458._m25.z;
                                    if (_25545 <= 0.0)
                                    {
                                        _41269 = _458._m22.z;
                                        break;
                                    }
                                    _41269 = fast::max(_458._m25.w * (length(float3(_24948[0].x, _24948[1].x, _24948[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _25595 = _25521 + (_25483.xy * _458._m23.xy);
                                float2 _25608 = _458._m22.xy * 0.5;
                                float4 _25621 = float4(_25521 + _25608, (_25521 + _458._m23.xy) - _25608);
                                float _41284;
                                do
                                {
                                    int _25638 = int(_25545);
                                    if (_25638 > 0)
                                    {
                                        float2 _25672 = _458._m22.xy * _41269;
                                        float _25674 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _25682 = 1.0 / float(_25638);
                                        float _41282;
                                        float _41283;
                                        float2 _41285;
                                        _41285 = float2(cos(_25674), sin(_25674));
                                        _41283 = 0.0;
                                        _41282 = 0.0;
                                        for (int _41281 = 0; _41281 < _25638; )
                                        {
                                            float _25693 = (float(_41281) + 0.5) * _25682;
                                            float _25700 = 1.0 - (0.5 * _25693);
                                            float2 _25710 = fast::clamp(_25595 + ((_41285 * sqrt(_25693)) * _25672), _25621.xy, _25621.zw);
                                            _41285 = float2((_41285.x * (-0.7373688220977783203125)) - (_41285.y * 0.675490319728851318359375), (_41285.x * 0.675490319728851318359375) + (_41285.y * (-0.7373688220977783203125)));
                                            _41283 += _25700;
                                            _41282 += (_25700 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_25710, _25524).xy, _25524));
                                            _41281++;
                                            continue;
                                        }
                                        _41284 = _41282 / _41283;
                                        break;
                                    }
                                    float _41280;
                                    do
                                    {
                                        int _25786 = int(_458._m22.z);
                                        if (_25786 <= 0)
                                        {
                                            _41280 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25595, _25621.xy, _25621.zw), _25524).xy, _25524);
                                            break;
                                        }
                                        float2 _25809 = (_25595 / _458._m22.xy) + float2(0.5);
                                        float2 _25810 = floor(_25809);
                                        float2 _25815 = _25809 - _25810;
                                        float2 _25818 = _25810 - float2(0.5);
                                        bool _25822 = _25786 == 1;
                                        if (_25822)
                                        {
                                            float2 _25825 = _25815 * 2.0;
                                            _25770[0] = float2(3.0) - _25825;
                                            _25770[1] = float2(1.0) + _25825;
                                            _25771[0] = ((float2(2.0) - _25815) / _25770[0]) - float2(1.0);
                                            _25771[1] = (_25815 / _25770[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25852 = _25815 * 3.0;
                                            _25770[0] = float2(4.0) - _25852;
                                            _25770[1] = float2(7.0);
                                            _25770[2] = float2(1.0) + _25852;
                                            _25771[0] = ((float2(3.0) - (_25815 * 2.0)) / _25770[0]) - float2(2.0);
                                            _25771[1] = (float2(3.0) + _25815) / _25770[1];
                                            _25771[2] = (_25815 / _25770[2]) + float2(2.0);
                                        }
                                        int _43841 = _25822 ? 2 : 3;
                                        int _41270;
                                        float _41273;
                                        _41273 = 0.0;
                                        _41270 = 0;
                                        float _41279;
                                        for (; _41270 < _43841; _41273 = _41279, _41270++)
                                        {
                                            _41279 = _41273;
                                            for (int _41276 = 0; _41276 < _43841; )
                                            {
                                                _41279 += ((_25770[_41276].x * _25770[_41270].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25818 + float2(_25771[_41276].x, _25771[_41270].y)), _25621.xy, _25621.zw), _25524).xy, _25524));
                                                _41276++;
                                                continue;
                                            }
                                        }
                                        _41280 = _41273 * (_25822 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41284 = _41280;
                                    break;
                                } while(false);
                                _41286 = _41284;
                                break;
                            } while(false);
                            _24834 = _41255 + ((_41256 - _25461) * _41286);
                        }
                        _41309 = _41255;
                        break;
                    } while(false);
                    _41310 = _41309;
                }
                else
                {
                    float _25954 = (1200.0 / _22987) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                    float _25961 = (-_25954) * _25954;
                    _41310 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25961 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25961 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25961 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25961 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25961 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25961 * 0.13495276868343353271484375));
                }
                float _23108 = dot(_7124, _7106);
                _41529 = _23061 + ((_41310 * _7168) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23108) * fast::clamp(0.300000011920928955078125 - _23108, 0.0, 1.0)) * _41207) * 2.0));
            }
            else
            {
                _41529 = _23061;
            }
            float3 _41528;
            float3 _41563;
            if (_458._m13.w > 0.5)
            {
                float2 _26026 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _26054 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4236) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _26026.y) * _458._m13.x) + _26026.x);
                uint _26056 = _26054 >> uint(2);
                uint _26058 = _26054 & 3u;
                uint _26062 = _4364._m0[_26056][_26058] & 65535u;
                uint _26064 = _4364._m0[_26056][_26058] >> uint(16);
                float3 _41530;
                float3 _41594;
                _41594 = _23074;
                _41530 = _41529;
                float3 _23194;
                spvUnsafeArray<float2, 3> _26628;
                spvUnsafeArray<float2, 3> _26629;
                spvUnsafeArray<float2, 3> _26991;
                spvUnsafeArray<float2, 3> _26992;
                spvUnsafeArray<float2, 3> _28095;
                spvUnsafeArray<float2, 3> _28096;
                spvUnsafeArray<float2, 3> _28458;
                spvUnsafeArray<float2, 3> _28459;
                spvUnsafeArray<float2, 3> _29158;
                spvUnsafeArray<float2, 3> _29159;
                spvUnsafeArray<float2, 3> _29521;
                spvUnsafeArray<float2, 3> _29522;
                float3 _43506;
                for (uint _41342 = _26062; _41342 < (_26062 + _26064); _41594 = _23194, _41530 = _43506, _41342++)
                {
                    uint _26070 = _41342 / 3u;
                    uint _26083 = (_4385._m0[_26070 >> uint(2)][_26070 & 3u] >> ((_41342 - (_26070 * 3u)) * 10u)) & 1023u;
                    float3 _26100 = _4229._m0[_26083].xyz - in.m_4236;
                    float _26103 = dot(_26100, _26100);
                    float _26107 = _26103 * _4229._m0[_26083].w;
                    float _26112 = fast::clamp(1.0 - (_26107 * _26107), 0.0, 1.0);
                    float3 _26117 = _26100 * rsqrt(fast::max(_26103, 9.9999999392252902907785028219223e-09));
                    float _26135 = fast::clamp((dot(-_26117, _4271._m0[_26083].xyz) * _4263._m0[_26083].w) + _4271._m0[_26083].w, 0.0, 1.0);
                    float3 _26148 = _4263._m0[_26083].xyz * ((((_26112 * _26112) * _26135) * _26135) / fast::max(_26103, 9.9999997473787516355514526367188e-05));
                    float _41658;
                    if (_7129)
                    {
                        float _41657;
                        do
                        {
                            uint _26186 = uint(_458._m21.z);
                            if (_26083 < _26186)
                            {
                                float _26208 = _458._m26[_26083].z * fast::max((_458._m15[_26083] * float4(in.m_4236, 1.0)).w, 0.0);
                                float4 _26232 = _458._m15[_26083] * float4((in.m_4236 + (_7124 * (_26208 * _458._m25.x))) + (_26117 * (_26208 * _458._m25.y)), 1.0);
                                float _26234 = _26232.w;
                                if (_26234 <= 0.0)
                                {
                                    _41657 = 1.0;
                                    break;
                                }
                                float3 _26243 = _26232.xyz / float3(_26234);
                                float _26245 = _26243.x;
                                bool _26246 = _26245 < 0.0;
                                bool _26253;
                                if (!_26246)
                                {
                                    _26253 = _26245 > 1.0;
                                }
                                else
                                {
                                    _26253 = _26246;
                                }
                                bool _26260;
                                if (!_26253)
                                {
                                    _26260 = _26243.y < 0.0;
                                }
                                else
                                {
                                    _26260 = _26253;
                                }
                                bool _26267;
                                if (!_26260)
                                {
                                    _26267 = _26243.y > 1.0;
                                }
                                else
                                {
                                    _26267 = _26260;
                                }
                                bool _26274;
                                if (!_26267)
                                {
                                    _26274 = _26243.z > 1.0;
                                }
                                else
                                {
                                    _26274 = _26267;
                                }
                                if (_26274)
                                {
                                    _41657 = 1.0;
                                    break;
                                }
                                float _26280 = _26243.z;
                                float2 _26453 = _458._m26[_26083].xy + (_26243.xy * _458._m23.zw);
                                float2 _26466 = _458._m22.xy * 0.5;
                                float4 _26479 = float4(_458._m26[_26083].xy + _26466, (_458._m26[_26083].xy + _458._m23.zw) - _26466);
                                float _41655;
                                do
                                {
                                    int _26496 = int(_458._m25.z);
                                    if (_26496 > 0)
                                    {
                                        float2 _26530 = _458._m22.xy * _458._m25.w;
                                        float _26532 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26540 = 1.0 / float(_26496);
                                        float _41653;
                                        float _41654;
                                        float2 _41656;
                                        _41656 = float2(cos(_26532), sin(_26532));
                                        _41654 = 0.0;
                                        _41653 = 0.0;
                                        for (int _41652 = 0; _41652 < _26496; )
                                        {
                                            float _26551 = (float(_41652) + 0.5) * _26540;
                                            float2 _26555 = _41656 * sqrt(_26551);
                                            float _26558 = 1.0 - (0.5 * _26551);
                                            _41656 = float2((_41656.x * (-0.7373688220977783203125)) - (_41656.y * 0.675490319728851318359375), (_41656.x * 0.675490319728851318359375) + (_41656.y * (-0.7373688220977783203125)));
                                            _41654 += _26558;
                                            _41653 += (_26558 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26453 + (_26555 * _26530), _26479.xy, _26479.zw), _26280).xy, _26280));
                                            _41652++;
                                            continue;
                                        }
                                        _41655 = _41653 / _41654;
                                        break;
                                    }
                                    float _41651;
                                    do
                                    {
                                        int _26644 = int(_458._m22.z);
                                        if (_26644 <= 0)
                                        {
                                            float2 _26654 = fast::clamp(_26453, _26479.xy, _26479.zw);
                                            _41651 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_26654, _26280).xy, _26280);
                                            break;
                                        }
                                        float2 _26667 = (_26453 / _458._m22.xy) + float2(0.5);
                                        float2 _26668 = floor(_26667);
                                        float2 _26673 = _26667 - _26668;
                                        float2 _26676 = _26668 - float2(0.5);
                                        bool _26680 = _26644 == 1;
                                        if (_26680)
                                        {
                                            float2 _26683 = _26673 * 2.0;
                                            _26628[0] = float2(3.0) - _26683;
                                            _26628[1] = float2(1.0) + _26683;
                                            _26629[0] = ((float2(2.0) - _26673) / _26628[0]) - float2(1.0);
                                            _26629[1] = (_26673 / _26628[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26710 = _26673 * 3.0;
                                            _26628[0] = float2(4.0) - _26710;
                                            _26628[1] = float2(7.0);
                                            _26628[2] = float2(1.0) + _26710;
                                            _26629[0] = ((float2(3.0) - (_26673 * 2.0)) / _26628[0]) - float2(2.0);
                                            _26629[1] = (float2(3.0) + _26673) / _26628[1];
                                            _26629[2] = (_26673 / _26628[2]) + float2(2.0);
                                        }
                                        int _43843 = _26680 ? 2 : 3;
                                        int _41641;
                                        float _41644;
                                        _41644 = 0.0;
                                        _41641 = 0;
                                        float _41650;
                                        for (; _41641 < _43843; _41644 = _41650, _41641++)
                                        {
                                            _41650 = _41644;
                                            for (int _41647 = 0; _41647 < _43843; )
                                            {
                                                _41650 += ((_26628[_41647].x * _26628[_41641].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_26676 + float2(_26629[_41647].x, _26629[_41641].y)), _26479.xy, _26479.zw), _26280).xy, _26280));
                                                _41647++;
                                                continue;
                                            }
                                        }
                                        _41651 = _41644 * (_26680 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41655 = _41651;
                                    break;
                                } while(false);
                                _41657 = _41655;
                                break;
                            }
                            uint _26292 = _26083 - _26186;
                            if (_26292 >= uint(_458._m21.w))
                            {
                                _41657 = 1.0;
                                break;
                            }
                            float _26313 = _458._m27[_26292].w * length(in.m_4236 - _458._m27[_26292].xyz);
                            float3 _26331 = ((in.m_4236 + (_7124 * (_26313 * _458._m25.x))) + (_26117 * (_26313 * _458._m25.y))) - _458._m27[_26292].xyz;
                            float3 _26333 = abs(_26331);
                            float _26335 = _26333.x;
                            float _26337 = _26333.y;
                            bool _26338 = _26335 >= _26337;
                            bool _26346;
                            if (_26338)
                            {
                                _26346 = _26335 >= _26333.z;
                            }
                            else
                            {
                                _26346 = _26338;
                            }
                            float _41621;
                            int _41623;
                            if (_26346)
                            {
                                _41623 = (_26331.x > 0.0) ? 0 : 1;
                                _41621 = _26335;
                            }
                            else
                            {
                                float _26358 = _26333.z;
                                bool _26359 = _26337 >= _26358;
                                int _41624;
                                if (_26359)
                                {
                                    _41624 = (_26331.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _41624 = (_26331.z > 0.0) ? 4 : 5;
                                }
                                _41623 = _41624;
                                _41621 = _26359 ? _26337 : _26358;
                            }
                            if (_41621 <= 0.0)
                            {
                                _41657 = 1.0;
                                break;
                            }
                            float2 _26396 = float2(dot(_26331, _1449[_41623]), dot(_26331, _1458[_41623])) / float2(_41621 * _458._m24.z);
                            float _26403 = _458._m28[_26292].z + (_458._m28[_26292].w / _41621);
                            if (_26403 > 1.0)
                            {
                                _41657 = 1.0;
                                break;
                            }
                            float2 _26421 = _458._m28[_26292].xy + (float2(float(spvSMod(_41623, 3)), float(_41623 / 3)) * _458._m24.xy);
                            float2 _26816 = _26421 + (float2(0.5 + (0.5 * _26396.x), 0.5 - (0.5 * _26396.y)) * _458._m24.xy);
                            float2 _26829 = _458._m22.xy * 0.5;
                            float4 _26842 = float4(_26421 + _26829, (_26421 + _458._m24.xy) - _26829);
                            float _41639;
                            do
                            {
                                int _26859 = int(_458._m25.z);
                                if (_26859 > 0)
                                {
                                    float2 _26893 = _458._m22.xy * _458._m25.w;
                                    float _26895 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26903 = 1.0 / float(_26859);
                                    float _41637;
                                    float _41638;
                                    float2 _41640;
                                    _41640 = float2(cos(_26895), sin(_26895));
                                    _41638 = 0.0;
                                    _41637 = 0.0;
                                    for (int _41636 = 0; _41636 < _26859; )
                                    {
                                        float _26914 = (float(_41636) + 0.5) * _26903;
                                        float2 _26918 = _41640 * sqrt(_26914);
                                        float _26921 = 1.0 - (0.5 * _26914);
                                        _41640 = float2((_41640.x * (-0.7373688220977783203125)) - (_41640.y * 0.675490319728851318359375), (_41640.x * 0.675490319728851318359375) + (_41640.y * (-0.7373688220977783203125)));
                                        _41638 += _26921;
                                        _41637 += (_26921 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26816 + (_26918 * _26893), _26842.xy, _26842.zw), _26403).xy, _26403));
                                        _41636++;
                                        continue;
                                    }
                                    _41639 = _41637 / _41638;
                                    break;
                                }
                                float _41635;
                                do
                                {
                                    int _27007 = int(_458._m22.z);
                                    if (_27007 <= 0)
                                    {
                                        _41635 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26816, _26842.xy, _26842.zw), _26403).xy, _26403);
                                        break;
                                    }
                                    float2 _27030 = (_26816 / _458._m22.xy) + float2(0.5);
                                    float2 _27031 = floor(_27030);
                                    float2 _27036 = _27030 - _27031;
                                    float2 _27039 = _27031 - float2(0.5);
                                    bool _27043 = _27007 == 1;
                                    if (_27043)
                                    {
                                        float2 _27046 = _27036 * 2.0;
                                        _26991[0] = float2(3.0) - _27046;
                                        _26991[1] = float2(1.0) + _27046;
                                        _26992[0] = ((float2(2.0) - _27036) / _26991[0]) - float2(1.0);
                                        _26992[1] = (_27036 / _26991[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _27073 = _27036 * 3.0;
                                        _26991[0] = float2(4.0) - _27073;
                                        _26991[1] = float2(7.0);
                                        _26991[2] = float2(1.0) + _27073;
                                        _26992[0] = ((float2(3.0) - (_27036 * 2.0)) / _26991[0]) - float2(2.0);
                                        _26992[1] = (float2(3.0) + _27036) / _26991[1];
                                        _26992[2] = (_27036 / _26991[2]) + float2(2.0);
                                    }
                                    int _43846 = _27043 ? 2 : 3;
                                    int _41625;
                                    float _41628;
                                    _41628 = 0.0;
                                    _41625 = 0;
                                    float _41634;
                                    for (; _41625 < _43846; _41628 = _41634, _41625++)
                                    {
                                        _41634 = _41628;
                                        for (int _41631 = 0; _41631 < _43846; )
                                        {
                                            _41634 += ((_26991[_41631].x * _26991[_41625].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_27039 + float2(_26992[_41631].x, _26992[_41625].y)), _26842.xy, _26842.zw), _26403).xy, _26403));
                                            _41631++;
                                            continue;
                                        }
                                    }
                                    _41635 = _41628 * (_27043 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41639 = _41635;
                                break;
                            } while(false);
                            _41657 = _41639;
                            break;
                        } while(false);
                        _41658 = _41657;
                    }
                    else
                    {
                        _41658 = 1.0;
                    }
                    float _23158 = dot(_41217, _26117);
                    float3 _23162 = float3(dot(_41215, _26117), _23158, dot(_41219, _26117));
                    float3 _41661;
                    if (_22963)
                    {
                        float3 _27177 = fast::clamp(_23162, float3(-1.0), float3(1.0));
                        float3 _27184 = sqrt(fast::max(float3(1.0) - (_27177 * _27177), float3(0.0)));
                        float3 _41660;
                        _41660 = float3(0.0);
                        for (int _41659 = 0; _41659 < 2; )
                        {
                            _41660 += ((((fast::max(_27177, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_27177 * _4731[_41659]) - (_27184 * _4738[_41659]), float3(0.0)) + fast::max((_27177 * _4731[_41659]) + (_27184 * _4738[_41659]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_27177 * _4744[_41659]) - (_27184 * _4751[_41659]), float3(0.0)) + fast::max((_27177 * _4744[_41659]) + (_27184 * _4751[_41659]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41659 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _41659++;
                            continue;
                        }
                        _41661 = mix(fast::max(_23162, float3(0.0)), _41660, _22947);
                    }
                    else
                    {
                        _41661 = float3(fast::max(_23158, 0.0));
                    }
                    float3 _23181 = _41530 + ((_41661 * _26148) * _41658);
                    float3 _41709;
                    do
                    {
                        float3 _27294 = fast::normalize(_26117 + _7113);
                        float _27298 = fast::clamp(dot(_41206, _26117), 0.0, 1.0);
                        if (_27298 <= 0.0)
                        {
                            _41709 = float3(0.0);
                            break;
                        }
                        float _27306 = fast::clamp(dot(_41206, _27294), 0.0, 1.0);
                        float _27317 = fast::clamp(_41204 * _4479._m2.x, 0.04500000178813934326171875, 1.0);
                        float _27320 = _27317 * _27317;
                        float _27380 = _27320 * _27320;
                        float _27383 = _27306 * _27306;
                        float _27387 = (_27383 * (_27380 - 1.0)) + 1.0;
                        float _27405 = _22933 * _22933;
                        float _27407 = 1.0 - _27380;
                        float _27416 = _27298 * _27298;
                        float _27328 = (_27380 / ((3.1415927410125732421875 * _27387) * _27387)) * (0.5 / fast::max((_27298 * sqrt((_27405 * _27407) + _27380)) + (_22933 * sqrt((_27416 * _27407) + _27380)), 9.9999997473787516355514526367188e-06));
                        float _41708;
                        if (_4479._m2.w > 0.5)
                        {
                            float _27337 = fast::clamp(_41204 * _4479._m2.y, 0.04500000178813934326171875, 1.0);
                            float _27340 = _27337 * _27337;
                            float _27435 = _27340 * _27340;
                            float _27442 = (_27383 * (_27435 - 1.0)) + 1.0;
                            float _27462 = 1.0 - _27435;
                            _41708 = mix(_27328, (_27435 / ((3.1415927410125732421875 * _27442) * _27442)) * (0.5 / fast::max((_27298 * sqrt((_27405 * _27462) + _27435)) + (_22933 * sqrt((_27416 * _27462) + _27435)), 9.9999997473787516355514526367188e-06)), _4479._m2.z);
                        }
                        else
                        {
                            _41708 = _27328;
                        }
                        _41709 = (_22941 + ((float3(1.0) - _22941) * powr(1.0 - fast::clamp(dot(_7113, _27294), 0.0, 1.0), 5.0))) * ((_41708 * 3.1415927410125732421875) * _27298);
                        break;
                    } while(false);
                    _23194 = _41594 + ((_41709 * _26148) * _41658);
                    bool _23203;
                    if (_22973)
                    {
                        _23203 = dot(_7124, _26117) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _23203 = _22973;
                    }
                    if (_23203)
                    {
                        float3 _41853;
                        if (_7129)
                        {
                            float3 _41852;
                            do
                            {
                                if (_26083 >= uint(_458._m21.z + _458._m21.w))
                                {
                                    float _27579 = (1200.0 / _22987) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                                    float _27586 = (-_27579) * _27579;
                                    _41852 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27586 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27586 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27586 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27586 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27586 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27586 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _27653;
                                bool _27656;
                                float3 _27524 = in.m_4236 - (_7124 * 0.0040000001899898052215576171875);
                                float3 _27528 = _27524 + (_26117 * 0.0199999995529651641845703125);
                                float _41771;
                                do
                                {
                                    _27653 = uint(_458._m21.z);
                                    _27656 = _26083 < _27653;
                                    if (_27656)
                                    {
                                        float _27675 = _458._m26[_26083].z * fast::max((_458._m15[_26083] * float4(_27528, 1.0)).w, 0.0);
                                        float4 _27699 = _458._m15[_26083] * float4((_27528 + (_7124 * (_27675 * _458._m25.x))) + (_26117 * (_27675 * _458._m25.y)), 1.0);
                                        float _27701 = _27699.w;
                                        if (_27701 <= 0.0)
                                        {
                                            _41771 = 1.0;
                                            break;
                                        }
                                        float3 _27710 = _27699.xyz / float3(_27701);
                                        float _27712 = _27710.x;
                                        bool _27713 = _27712 < 0.0;
                                        bool _27720;
                                        if (!_27713)
                                        {
                                            _27720 = _27712 > 1.0;
                                        }
                                        else
                                        {
                                            _27720 = _27713;
                                        }
                                        bool _27727;
                                        if (!_27720)
                                        {
                                            _27727 = _27710.y < 0.0;
                                        }
                                        else
                                        {
                                            _27727 = _27720;
                                        }
                                        bool _27734;
                                        if (!_27727)
                                        {
                                            _27734 = _27710.y > 1.0;
                                        }
                                        else
                                        {
                                            _27734 = _27727;
                                        }
                                        bool _27741;
                                        if (!_27734)
                                        {
                                            _27741 = _27710.z > 1.0;
                                        }
                                        else
                                        {
                                            _27741 = _27734;
                                        }
                                        if (_27741)
                                        {
                                            _41771 = 1.0;
                                            break;
                                        }
                                        float _27747 = _27710.z;
                                        float2 _27920 = _458._m26[_26083].xy + (_27710.xy * _458._m23.zw);
                                        float2 _27933 = _458._m22.xy * 0.5;
                                        float4 _27946 = float4(_458._m26[_26083].xy + _27933, (_458._m26[_26083].xy + _458._m23.zw) - _27933);
                                        float _41769;
                                        do
                                        {
                                            int _27963 = int(_458._m25.z);
                                            if (_27963 > 0)
                                            {
                                                float2 _27997 = _458._m22.xy * _458._m25.w;
                                                float _27999 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _28007 = 1.0 / float(_27963);
                                                float _41767;
                                                float _41768;
                                                float2 _41770;
                                                _41770 = float2(cos(_27999), sin(_27999));
                                                _41768 = 0.0;
                                                _41767 = 0.0;
                                                for (int _41766 = 0; _41766 < _27963; )
                                                {
                                                    float _28018 = (float(_41766) + 0.5) * _28007;
                                                    float2 _28022 = _41770 * sqrt(_28018);
                                                    float _28025 = 1.0 - (0.5 * _28018);
                                                    _41770 = float2((_41770.x * (-0.7373688220977783203125)) - (_41770.y * 0.675490319728851318359375), (_41770.x * 0.675490319728851318359375) + (_41770.y * (-0.7373688220977783203125)));
                                                    _41768 += _28025;
                                                    _41767 += (_28025 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27920 + (_28022 * _27997), _27946.xy, _27946.zw), _27747).xy, _27747));
                                                    _41766++;
                                                    continue;
                                                }
                                                _41769 = _41767 / _41768;
                                                break;
                                            }
                                            float _41765;
                                            do
                                            {
                                                int _28111 = int(_458._m22.z);
                                                if (_28111 <= 0)
                                                {
                                                    _41765 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27920, _27946.xy, _27946.zw), _27747).xy, _27747);
                                                    break;
                                                }
                                                float2 _28134 = (_27920 / _458._m22.xy) + float2(0.5);
                                                float2 _28135 = floor(_28134);
                                                float2 _28140 = _28134 - _28135;
                                                float2 _28143 = _28135 - float2(0.5);
                                                bool _28147 = _28111 == 1;
                                                if (_28147)
                                                {
                                                    float2 _28150 = _28140 * 2.0;
                                                    _28095[0] = float2(3.0) - _28150;
                                                    _28095[1] = float2(1.0) + _28150;
                                                    _28096[0] = ((float2(2.0) - _28140) / _28095[0]) - float2(1.0);
                                                    _28096[1] = (_28140 / _28095[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _28177 = _28140 * 3.0;
                                                    _28095[0] = float2(4.0) - _28177;
                                                    _28095[1] = float2(7.0);
                                                    _28095[2] = float2(1.0) + _28177;
                                                    _28096[0] = ((float2(3.0) - (_28140 * 2.0)) / _28095[0]) - float2(2.0);
                                                    _28096[1] = (float2(3.0) + _28140) / _28095[1];
                                                    _28096[2] = (_28140 / _28095[2]) + float2(2.0);
                                                }
                                                int _43848 = _28147 ? 2 : 3;
                                                int _41755;
                                                float _41758;
                                                _41758 = 0.0;
                                                _41755 = 0;
                                                float _41764;
                                                for (; _41755 < _43848; _41758 = _41764, _41755++)
                                                {
                                                    _41764 = _41758;
                                                    for (int _41761 = 0; _41761 < _43848; )
                                                    {
                                                        _41764 += ((_28095[_41761].x * _28095[_41755].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28143 + float2(_28096[_41761].x, _28096[_41755].y)), _27946.xy, _27946.zw), _27747).xy, _27747));
                                                        _41761++;
                                                        continue;
                                                    }
                                                }
                                                _41765 = _41758 * (_28147 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41769 = _41765;
                                            break;
                                        } while(false);
                                        _41771 = _41769;
                                        break;
                                    }
                                    uint _27759 = _26083 - _27653;
                                    if (_27759 >= uint(_458._m21.w))
                                    {
                                        _41771 = 1.0;
                                        break;
                                    }
                                    float _27780 = _458._m27[_27759].w * length(_27528 - _458._m27[_27759].xyz);
                                    float3 _27798 = ((_27528 + (_7124 * (_27780 * _458._m25.x))) + (_26117 * (_27780 * _458._m25.y))) - _458._m27[_27759].xyz;
                                    float3 _27800 = abs(_27798);
                                    float _27802 = _27800.x;
                                    float _27804 = _27800.y;
                                    bool _27805 = _27802 >= _27804;
                                    bool _27813;
                                    if (_27805)
                                    {
                                        _27813 = _27802 >= _27800.z;
                                    }
                                    else
                                    {
                                        _27813 = _27805;
                                    }
                                    float _41735;
                                    int _41737;
                                    if (_27813)
                                    {
                                        _41737 = (_27798.x > 0.0) ? 0 : 1;
                                        _41735 = _27802;
                                    }
                                    else
                                    {
                                        float _27825 = _27800.z;
                                        bool _27826 = _27804 >= _27825;
                                        int _41738;
                                        if (_27826)
                                        {
                                            _41738 = (_27798.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _41738 = (_27798.z > 0.0) ? 4 : 5;
                                        }
                                        _41737 = _41738;
                                        _41735 = _27826 ? _27804 : _27825;
                                    }
                                    if (_41735 <= 0.0)
                                    {
                                        _41771 = 1.0;
                                        break;
                                    }
                                    float2 _27863 = float2(dot(_27798, _1449[_41737]), dot(_27798, _1458[_41737])) / float2(_41735 * _458._m24.z);
                                    float _27870 = _458._m28[_27759].z + (_458._m28[_27759].w / _41735);
                                    if (_27870 > 1.0)
                                    {
                                        _41771 = 1.0;
                                        break;
                                    }
                                    float2 _27888 = _458._m28[_27759].xy + (float2(float(spvSMod(_41737, 3)), float(_41737 / 3)) * _458._m24.xy);
                                    float2 _28283 = _27888 + (float2(0.5 + (0.5 * _27863.x), 0.5 - (0.5 * _27863.y)) * _458._m24.xy);
                                    float2 _28296 = _458._m22.xy * 0.5;
                                    float4 _28309 = float4(_27888 + _28296, (_27888 + _458._m24.xy) - _28296);
                                    float _41753;
                                    do
                                    {
                                        int _28326 = int(_458._m25.z);
                                        if (_28326 > 0)
                                        {
                                            float2 _28360 = _458._m22.xy * _458._m25.w;
                                            float _28362 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _28370 = 1.0 / float(_28326);
                                            float _41751;
                                            float _41752;
                                            float2 _41754;
                                            _41754 = float2(cos(_28362), sin(_28362));
                                            _41752 = 0.0;
                                            _41751 = 0.0;
                                            for (int _41750 = 0; _41750 < _28326; )
                                            {
                                                float _28381 = (float(_41750) + 0.5) * _28370;
                                                float2 _28385 = _41754 * sqrt(_28381);
                                                float _28388 = 1.0 - (0.5 * _28381);
                                                _41754 = float2((_41754.x * (-0.7373688220977783203125)) - (_41754.y * 0.675490319728851318359375), (_41754.x * 0.675490319728851318359375) + (_41754.y * (-0.7373688220977783203125)));
                                                _41752 += _28388;
                                                _41751 += (_28388 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28283 + (_28385 * _28360), _28309.xy, _28309.zw), _27870).xy, _27870));
                                                _41750++;
                                                continue;
                                            }
                                            _41753 = _41751 / _41752;
                                            break;
                                        }
                                        float _41749;
                                        do
                                        {
                                            int _28474 = int(_458._m22.z);
                                            if (_28474 <= 0)
                                            {
                                                _41749 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28283, _28309.xy, _28309.zw), _27870).xy, _27870);
                                                break;
                                            }
                                            float2 _28497 = (_28283 / _458._m22.xy) + float2(0.5);
                                            float2 _28498 = floor(_28497);
                                            float2 _28503 = _28497 - _28498;
                                            float2 _28506 = _28498 - float2(0.5);
                                            bool _28510 = _28474 == 1;
                                            if (_28510)
                                            {
                                                float2 _28513 = _28503 * 2.0;
                                                _28458[0] = float2(3.0) - _28513;
                                                _28458[1] = float2(1.0) + _28513;
                                                _28459[0] = ((float2(2.0) - _28503) / _28458[0]) - float2(1.0);
                                                _28459[1] = (_28503 / _28458[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _28540 = _28503 * 3.0;
                                                _28458[0] = float2(4.0) - _28540;
                                                _28458[1] = float2(7.0);
                                                _28458[2] = float2(1.0) + _28540;
                                                _28459[0] = ((float2(3.0) - (_28503 * 2.0)) / _28458[0]) - float2(2.0);
                                                _28459[1] = (float2(3.0) + _28503) / _28458[1];
                                                _28459[2] = (_28503 / _28458[2]) + float2(2.0);
                                            }
                                            int _43851 = _28510 ? 2 : 3;
                                            int _41739;
                                            float _41742;
                                            _41742 = 0.0;
                                            _41739 = 0;
                                            float _41748;
                                            for (; _41739 < _43851; _41742 = _41748, _41739++)
                                            {
                                                _41748 = _41742;
                                                for (int _41745 = 0; _41745 < _43851; )
                                                {
                                                    _41748 += ((_28458[_41745].x * _28458[_41739].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28506 + float2(_28459[_41745].x, _28459[_41739].y)), _28309.xy, _28309.zw), _27870).xy, _27870));
                                                    _41745++;
                                                    continue;
                                                }
                                            }
                                            _41749 = _41742 * (_28510 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _41753 = _41749;
                                        break;
                                    } while(false);
                                    _41771 = _41753;
                                    break;
                                } while(false);
                                if (_41771 <= 0.0)
                                {
                                    _41852 = float3(0.0);
                                    break;
                                }
                                float3 _41773;
                                float3 _41774;
                                _41774 = float3(1.0);
                                _41773 = float3(0.0);
                                float3 _27562;
                                float3 _28678;
                                for (int _41772 = 0; _41772 < 4; _41774 = _28678, _41773 = _27562, _41772++)
                                {
                                    float _28642 = (_4584[_41772] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                                    float _28649 = (-_28642) * _28642;
                                    _28678 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28649 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28649 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28649 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28649 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28649 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28649 * 0.13495276868343353271484375));
                                    float3 _27555 = _27524 + (_26117 * _4584[_41772]);
                                    float _41811;
                                    do
                                    {
                                        if (_27656)
                                        {
                                            float _28738 = _458._m26[_26083].z * fast::max((_458._m15[_26083] * float4(_27555, 1.0)).w, 0.0);
                                            float4 _28762 = _458._m15[_26083] * float4((_27555 + (_7124 * (_28738 * _458._m25.x))) + (_26117 * (_28738 * _458._m25.y)), 1.0);
                                            float _28764 = _28762.w;
                                            if (_28764 <= 0.0)
                                            {
                                                _41811 = 1.0;
                                                break;
                                            }
                                            float3 _28773 = _28762.xyz / float3(_28764);
                                            float _28775 = _28773.x;
                                            bool _28776 = _28775 < 0.0;
                                            bool _28783;
                                            if (!_28776)
                                            {
                                                _28783 = _28775 > 1.0;
                                            }
                                            else
                                            {
                                                _28783 = _28776;
                                            }
                                            bool _28790;
                                            if (!_28783)
                                            {
                                                _28790 = _28773.y < 0.0;
                                            }
                                            else
                                            {
                                                _28790 = _28783;
                                            }
                                            bool _28797;
                                            if (!_28790)
                                            {
                                                _28797 = _28773.y > 1.0;
                                            }
                                            else
                                            {
                                                _28797 = _28790;
                                            }
                                            bool _28804;
                                            if (!_28797)
                                            {
                                                _28804 = _28773.z > 1.0;
                                            }
                                            else
                                            {
                                                _28804 = _28797;
                                            }
                                            if (_28804)
                                            {
                                                _41811 = 1.0;
                                                break;
                                            }
                                            float _28810 = _28773.z;
                                            float2 _28983 = _458._m26[_26083].xy + (_28773.xy * _458._m23.zw);
                                            float2 _28996 = _458._m22.xy * 0.5;
                                            float4 _29009 = float4(_458._m26[_26083].xy + _28996, (_458._m26[_26083].xy + _458._m23.zw) - _28996);
                                            float _41809;
                                            do
                                            {
                                                int _29026 = int(_458._m25.z);
                                                if (_29026 > 0)
                                                {
                                                    float2 _29060 = _458._m22.xy * _458._m25.w;
                                                    float _29062 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _29070 = 1.0 / float(_29026);
                                                    float _41807;
                                                    float _41808;
                                                    float2 _41810;
                                                    _41810 = float2(cos(_29062), sin(_29062));
                                                    _41808 = 0.0;
                                                    _41807 = 0.0;
                                                    for (int _41806 = 0; _41806 < _29026; )
                                                    {
                                                        float _29081 = (float(_41806) + 0.5) * _29070;
                                                        float2 _29085 = _41810 * sqrt(_29081);
                                                        float _29088 = 1.0 - (0.5 * _29081);
                                                        _41810 = float2((_41810.x * (-0.7373688220977783203125)) - (_41810.y * 0.675490319728851318359375), (_41810.x * 0.675490319728851318359375) + (_41810.y * (-0.7373688220977783203125)));
                                                        _41808 += _29088;
                                                        _41807 += (_29088 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28983 + (_29085 * _29060), _29009.xy, _29009.zw), _28810).xy, _28810));
                                                        _41806++;
                                                        continue;
                                                    }
                                                    _41809 = _41807 / _41808;
                                                    break;
                                                }
                                                float _41805;
                                                do
                                                {
                                                    int _29174 = int(_458._m22.z);
                                                    if (_29174 <= 0)
                                                    {
                                                        _41805 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28983, _29009.xy, _29009.zw), _28810).xy, _28810);
                                                        break;
                                                    }
                                                    float2 _29197 = (_28983 / _458._m22.xy) + float2(0.5);
                                                    float2 _29198 = floor(_29197);
                                                    float2 _29203 = _29197 - _29198;
                                                    float2 _29206 = _29198 - float2(0.5);
                                                    bool _29210 = _29174 == 1;
                                                    if (_29210)
                                                    {
                                                        float2 _29213 = _29203 * 2.0;
                                                        _29158[0] = float2(3.0) - _29213;
                                                        _29158[1] = float2(1.0) + _29213;
                                                        _29159[0] = ((float2(2.0) - _29203) / _29158[0]) - float2(1.0);
                                                        _29159[1] = (_29203 / _29158[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _29240 = _29203 * 3.0;
                                                        _29158[0] = float2(4.0) - _29240;
                                                        _29158[1] = float2(7.0);
                                                        _29158[2] = float2(1.0) + _29240;
                                                        _29159[0] = ((float2(3.0) - (_29203 * 2.0)) / _29158[0]) - float2(2.0);
                                                        _29159[1] = (float2(3.0) + _29203) / _29158[1];
                                                        _29159[2] = (_29203 / _29158[2]) + float2(2.0);
                                                    }
                                                    int _43853 = _29210 ? 2 : 3;
                                                    int _41795;
                                                    float _41798;
                                                    _41798 = 0.0;
                                                    _41795 = 0;
                                                    float _41804;
                                                    for (; _41795 < _43853; _41798 = _41804, _41795++)
                                                    {
                                                        _41804 = _41798;
                                                        for (int _41801 = 0; _41801 < _43853; )
                                                        {
                                                            _41804 += ((_29158[_41801].x * _29158[_41795].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29206 + float2(_29159[_41801].x, _29159[_41795].y)), _29009.xy, _29009.zw), _28810).xy, _28810));
                                                            _41801++;
                                                            continue;
                                                        }
                                                    }
                                                    _41805 = _41798 * (_29210 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _41809 = _41805;
                                                break;
                                            } while(false);
                                            _41811 = _41809;
                                            break;
                                        }
                                        uint _28822 = _26083 - _27653;
                                        if (_28822 >= uint(_458._m21.w))
                                        {
                                            _41811 = 1.0;
                                            break;
                                        }
                                        float _28843 = _458._m27[_28822].w * length(_27555 - _458._m27[_28822].xyz);
                                        float3 _28861 = ((_27555 + (_7124 * (_28843 * _458._m25.x))) + (_26117 * (_28843 * _458._m25.y))) - _458._m27[_28822].xyz;
                                        float3 _28863 = abs(_28861);
                                        float _28865 = _28863.x;
                                        float _28867 = _28863.y;
                                        bool _28868 = _28865 >= _28867;
                                        bool _28876;
                                        if (_28868)
                                        {
                                            _28876 = _28865 >= _28863.z;
                                        }
                                        else
                                        {
                                            _28876 = _28868;
                                        }
                                        float _41775;
                                        int _41777;
                                        if (_28876)
                                        {
                                            _41777 = (_28861.x > 0.0) ? 0 : 1;
                                            _41775 = _28865;
                                        }
                                        else
                                        {
                                            float _28888 = _28863.z;
                                            bool _28889 = _28867 >= _28888;
                                            int _41778;
                                            if (_28889)
                                            {
                                                _41778 = (_28861.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _41778 = (_28861.z > 0.0) ? 4 : 5;
                                            }
                                            _41777 = _41778;
                                            _41775 = _28889 ? _28867 : _28888;
                                        }
                                        if (_41775 <= 0.0)
                                        {
                                            _41811 = 1.0;
                                            break;
                                        }
                                        float2 _28926 = float2(dot(_28861, _1449[_41777]), dot(_28861, _1458[_41777])) / float2(_41775 * _458._m24.z);
                                        float _28933 = _458._m28[_28822].z + (_458._m28[_28822].w / _41775);
                                        if (_28933 > 1.0)
                                        {
                                            _41811 = 1.0;
                                            break;
                                        }
                                        float2 _28951 = _458._m28[_28822].xy + (float2(float(spvSMod(_41777, 3)), float(_41777 / 3)) * _458._m24.xy);
                                        float2 _29346 = _28951 + (float2(0.5 + (0.5 * _28926.x), 0.5 - (0.5 * _28926.y)) * _458._m24.xy);
                                        float2 _29359 = _458._m22.xy * 0.5;
                                        float4 _29372 = float4(_28951 + _29359, (_28951 + _458._m24.xy) - _29359);
                                        float _41793;
                                        do
                                        {
                                            int _29389 = int(_458._m25.z);
                                            if (_29389 > 0)
                                            {
                                                float2 _29423 = _458._m22.xy * _458._m25.w;
                                                float _29425 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _29433 = 1.0 / float(_29389);
                                                float _41791;
                                                float _41792;
                                                float2 _41794;
                                                _41794 = float2(cos(_29425), sin(_29425));
                                                _41792 = 0.0;
                                                _41791 = 0.0;
                                                for (int _41790 = 0; _41790 < _29389; )
                                                {
                                                    float _29444 = (float(_41790) + 0.5) * _29433;
                                                    float2 _29448 = _41794 * sqrt(_29444);
                                                    float _29451 = 1.0 - (0.5 * _29444);
                                                    _41794 = float2((_41794.x * (-0.7373688220977783203125)) - (_41794.y * 0.675490319728851318359375), (_41794.x * 0.675490319728851318359375) + (_41794.y * (-0.7373688220977783203125)));
                                                    _41792 += _29451;
                                                    _41791 += (_29451 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29346 + (_29448 * _29423), _29372.xy, _29372.zw), _28933).xy, _28933));
                                                    _41790++;
                                                    continue;
                                                }
                                                _41793 = _41791 / _41792;
                                                break;
                                            }
                                            float _41789;
                                            do
                                            {
                                                int _29537 = int(_458._m22.z);
                                                if (_29537 <= 0)
                                                {
                                                    _41789 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29346, _29372.xy, _29372.zw), _28933).xy, _28933);
                                                    break;
                                                }
                                                float2 _29560 = (_29346 / _458._m22.xy) + float2(0.5);
                                                float2 _29561 = floor(_29560);
                                                float2 _29566 = _29560 - _29561;
                                                float2 _29569 = _29561 - float2(0.5);
                                                bool _29573 = _29537 == 1;
                                                if (_29573)
                                                {
                                                    float2 _29576 = _29566 * 2.0;
                                                    _29521[0] = float2(3.0) - _29576;
                                                    _29521[1] = float2(1.0) + _29576;
                                                    _29522[0] = ((float2(2.0) - _29566) / _29521[0]) - float2(1.0);
                                                    _29522[1] = (_29566 / _29521[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29603 = _29566 * 3.0;
                                                    _29521[0] = float2(4.0) - _29603;
                                                    _29521[1] = float2(7.0);
                                                    _29521[2] = float2(1.0) + _29603;
                                                    _29522[0] = ((float2(3.0) - (_29566 * 2.0)) / _29521[0]) - float2(2.0);
                                                    _29522[1] = (float2(3.0) + _29566) / _29521[1];
                                                    _29522[2] = (_29566 / _29521[2]) + float2(2.0);
                                                }
                                                int _43856 = _29573 ? 2 : 3;
                                                int _41779;
                                                float _41782;
                                                _41782 = 0.0;
                                                _41779 = 0;
                                                float _41788;
                                                for (; _41779 < _43856; _41782 = _41788, _41779++)
                                                {
                                                    _41788 = _41782;
                                                    for (int _41785 = 0; _41785 < _43856; )
                                                    {
                                                        _41788 += ((_29521[_41785].x * _29521[_41779].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29569 + float2(_29522[_41785].x, _29522[_41779].y)), _29372.xy, _29372.zw), _28933).xy, _28933));
                                                        _41785++;
                                                        continue;
                                                    }
                                                }
                                                _41789 = _41782 * (_29573 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41793 = _41789;
                                            break;
                                        } while(false);
                                        _41811 = _41793;
                                        break;
                                    } while(false);
                                    _27562 = _41773 + ((_41774 - _28678) * _41811);
                                }
                                _41852 = _41773;
                                break;
                            } while(false);
                            _41853 = _41852;
                        }
                        else
                        {
                            float _29705 = (1200.0 / _22987) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _29712 = (-_29705) * _29705;
                            _41853 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29712 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29712 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29712 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29712 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29712 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29712 * 0.13495276868343353271484375));
                        }
                        float _23221 = dot(_7124, _26117);
                        _43506 = _23181 + ((_41853 * _26148) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23221) * fast::clamp(0.300000011920928955078125 - _23221, 0.0, 1.0)) * _41207) * 2.0));
                    }
                    else
                    {
                        _43506 = _23181;
                    }
                }
                _41563 = _41594;
                _41528 = _41530;
            }
            else
            {
                _41563 = _23074;
                _41528 = _41529;
            }
            float _23248 = fast::clamp(_41204 * mix(_4479._m2.x, _4479._m2.y, _4479._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _23252 = reflect(-_7113, _41206);
            bool _29766 = _458._m29.x > 0.5;
            float3 _41393;
            float3 _41403;
            if (_29766)
            {
                float _29860 = (_458._m29.z * _41206.x) - (_458._m29.w * _41206.z);
                float _29873 = (_458._m29.w * _41206.x) + (_458._m29.z * _41206.z);
                float _29891 = 1.09254801273345947265625 * _29860;
                spvUnsafeArray<float, 9> _37332 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41206.y, 0.48860299587249755859375 * _29873, 0.48860299587249755859375 * _29860, _29891 * _41206.y, (1.09254801273345947265625 * _41206.y) * _29873, 0.3153919875621795654296875 * (((3.0 * _29873) * _29873) - 1.0), _29891 * _29873, 0.546274006366729736328125 * ((_29860 * _29860) - (_41206.y * _41206.y)) });
                spvUnsafeArray<float, 9> _29805 = _37332;
                float3 _41378;
                _41378 = float3(0.0);
                for (int _41377 = 0; _41377 < 9; )
                {
                    _41378 += (_3203.read(uint2((int2(496, 256) + int2(_41377, 0))), 0).xyz * _29805[_41377]);
                    _41377++;
                    continue;
                }
                float _29986 = _23252.x;
                float _29991 = _23252.z;
                float2 _30023 = float2((precise::atan2((_458._m29.z * _29986) - (_458._m29.w * _29991), -((_458._m29.w * _29986) + (_458._m29.z * _29991))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23252.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _29955 = _23248 * 5.0;
                int _29958 = min(int(_29955), 4);
                float2 _30044 = (_30023 * float2(_3260[_29958].zw)) - float2(0.5);
                float2 _30046 = floor(_30044);
                float2 _30049 = _30044 - _30046;
                int _30052 = int(_30046.x);
                int _30055 = int(_30046.y);
                int _41379;
                if (_30052 < 0)
                {
                    _41379 = _30052 + _3260[_29958].z;
                }
                else
                {
                    _41379 = _30052;
                }
                int _41380;
                if (_41379 >= _3260[_29958].z)
                {
                    _41380 = _41379 - _3260[_29958].z;
                }
                else
                {
                    _41380 = _41379;
                }
                int _30075 = _41380 + 1;
                int _43857 = (_30075 == _3260[_29958].z) ? 0 : _30075;
                int _30090 = min((_30055 + 1), (_3260[_29958].w - 1));
                int _30092 = max(_30055, 0);
                float3 _30145 = float3(_30049.x);
                int _29965 = _29958 + 1;
                float2 _30177 = (_30023 * float2(_3260[_29965].zw)) - float2(0.5);
                float2 _30179 = floor(_30177);
                float2 _30182 = _30177 - _30179;
                int _30185 = int(_30179.x);
                int _30188 = int(_30179.y);
                int _41386;
                if (_30185 < 0)
                {
                    _41386 = _30185 + _3260[_29965].z;
                }
                else
                {
                    _41386 = _30185;
                }
                int _41387;
                if (_41386 >= _3260[_29965].z)
                {
                    _41387 = _41386 - _3260[_29965].z;
                }
                else
                {
                    _41387 = _41386;
                }
                int _30208 = _41387 + 1;
                int _43858 = (_30208 == _3260[_29965].z) ? 0 : _30208;
                int _30223 = min((_30188 + 1), (_3260[_29965].w - 1));
                int _30225 = max(_30188, 0);
                float3 _30278 = float3(_30182.x);
                float3 _29980 = mix(mix(mix(_3203.read(uint2((_3260[_29958].xy + int2(_41380, _30092))), 0).xyz, _3203.read(uint2((_3260[_29958].xy + int2(_43857, _30092))), 0).xyz, _30145), mix(_3203.read(uint2((_3260[_29958].xy + int2(_41380, _30090))), 0).xyz, _3203.read(uint2((_3260[_29958].xy + int2(_43857, _30090))), 0).xyz, _30145), float3(_30049.y)), mix(mix(_3203.read(uint2((_3260[_29965].xy + int2(_41387, _30225))), 0).xyz, _3203.read(uint2((_3260[_29965].xy + int2(_43858, _30225))), 0).xyz, _30278), mix(_3203.read(uint2((_3260[_29965].xy + int2(_41387, _30223))), 0).xyz, _3203.read(uint2((_3260[_29965].xy + int2(_43858, _30223))), 0).xyz, _30278), float3(_30182.y)), float3(_29955 - float(_29958))) * _458._m29.y;
                _41403 = _29980;
                _41393 = fast::max(_41378, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _30306 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41206.y * 0.5) + 0.5)) * _458._m8.w;
                _41403 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_23252.y * 0.5) + 0.5)) * _458._m8.w, _30306, float3(_23248));
                _41393 = _30306;
            }
            float3 _41494;
            if (_458._m34.y > 0.5)
            {
                int _30443 = int(_458._m34.y);
                int _30446 = int(_458._m34.x);
                float3 _41401;
                _41401 = _41393;
                float3 _43499;
                for (int _41400 = 0; _41400 < _30443; _41401 = _43499, _41400++)
                {
                    int _30458 = 8 * (_30446 + _41400);
                    float4 _30667 = as_type<float4>(_1954._m0[_30458 + 3]);
                    float4 _30711 = as_type<float4>(_1954._m0[_30458]);
                    float4 _30717 = as_type<float4>(_1954._m0[_30458 + 1]);
                    float4 _30723 = as_type<float4>(_1954._m0[_30458 + 2]);
                    float3 _30685 = _30711.xyz;
                    float _30689 = _30711.w;
                    float3 _30692 = _30717.xyz;
                    float _30696 = _30717.w;
                    float3 _30699 = _30723.xyz;
                    float _30703 = _30723.w;
                    float3 _30705 = float3(dot(_30685, in.m_4236) + _30689, dot(_30692, in.m_4236) + _30696, dot(_30699, in.m_4236) + _30703);
                    float3 _30467 = _30667.xyz;
                    float _30469 = _30667.w;
                    float _41616;
                    do
                    {
                        float3 _30735 = _30467 - abs(_30705);
                        float _30743 = fast::min(_30735.x, fast::min(_30735.y, _30735.z));
                        if (_30743 <= 0.0)
                        {
                            _41616 = 0.0;
                            break;
                        }
                        if (_30469 <= 0.0)
                        {
                            _41616 = 1.0;
                            break;
                        }
                        float _30755 = fast::min(_30743 / _30469, 1.0);
                        _41616 = (_30755 * _30755) * (3.0 - (2.0 * _30755));
                        break;
                    } while(false);
                    if (_41616 <= 0.0)
                    {
                        _43499 = _41401;
                        continue;
                    }
                    float3 _30478 = as_type<float4>(_1954._m0[_30458 + 4]).xyz;
                    float4 _30776 = as_type<float4>(_1954._m0[_30458 + 5]);
                    int _30782 = int(((device uint*)&_1954._m0[_30458 + 6])[0u]);
                    float _30792 = dot(_30685, _41206);
                    float _30798 = dot(_30692, _41206);
                    float _30804 = dot(_30699, _41206);
                    float3 _30805 = float3(_30792, _30798, _30804);
                    float3 _30498 = (in.m_4236 + (_41206 * _30776.x)) + (_7113 * _30776.y);
                    float3 _30517 = fast::clamp((((float3(dot(_30685, _30498) + _30689, dot(_30692, _30498) + _30696, dot(_30699, _30498) + _30703) + _30467) / fast::max(_30467 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _30478) - float3(0.5), float3(0.0), _30478 - float3(1.0));
                    int3 _30519 = int3(_30478);
                    int3 _30526 = min(int3(_30517), max((_30519 - int3(2)), int3(0)));
                    float3 _30530 = _30517 - float3(_30526);
                    float _30885 = 0.48860299587249755859375 * _30798;
                    float _30888 = 0.48860299587249755859375 * _30804;
                    float _30891 = 0.48860299587249755859375 * _30792;
                    float _30896 = 1.09254801273345947265625 * _30792;
                    float _30899 = _30896 * _30798;
                    float _30905 = (1.09254801273345947265625 * _30798) * _30804;
                    float _30913 = 0.3153919875621795654296875 * (((3.0 * _30804) * _30804) - 1.0);
                    float _30919 = _30896 * _30804;
                    float _30933 = 0.546274006366729736328125 * ((_30792 * _30792) - (_30798 * _30798));
                    int3 _30952 = _30519 - int3(1);
                    int3 _30953 = min(_30526, _30952);
                    int _30958 = _30519.x;
                    int _30962 = _30519.y;
                    int _30970 = _30782 + ((_30953.x + (_30958 * (_30953.y + (_30962 * _30953.z)))) * 4);
                    float3 _30973 = float3(1.0) - _30530;
                    float3 _30991 = (((((float3(_30953) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _31001 = dot(_30991 * rsqrt(fast::max(dot(_30991, _30991), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    float _31004 = _30973.x;
                    float _31006 = _30973.y;
                    float _31007 = _31004 * _31006;
                    float _31009 = _30973.z;
                    int _31033 = _30970 + 3;
                    float _31019 = ((_31007 * _31009) * ((0.25 * (_31001 * _31001)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31033])[1u])).y > 0.5);
                    int _31063 = _30970 + 1;
                    int _31067 = _30970 + 2;
                    float2 _31079 = float2(as_type<half2>(_1954._m0[_30970].y));
                    float2 _31088 = float2(as_type<half2>(_1954._m0[_31063].x));
                    float2 _31097 = float2(as_type<half2>(_1954._m0[_31063].w));
                    float2 _31106 = float2(as_type<half2>(_1954._m0[_31067].z));
                    float3 _31194 = (((((((float3(float2(as_type<half2>(_1954._m0[_30970].x)), _31079.x) * 0.2820949852466583251953125) + (float3(_31079.y, float2(as_type<half2>(_1954._m0[_30970].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_30970].w)), _31088.x) * _30888)) + (float3(_31088.y, float2(as_type<half2>(_1954._m0[_31063].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_31063].z)), _31097.x) * _30899)) + (float3(_31097.y, float2(as_type<half2>(_1954._m0[_31067].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_31067].y)), _31106.x) * _30913)) + (float3(_31106.y, float2(as_type<half2>(_1954._m0[_31067].w))) * _30919);
                    int3 _31222 = min((_30526 + int3(1, 0, 0)), _30952);
                    int _31239 = _30782 + ((_31222.x + (_30958 * (_31222.y + (_30962 * _31222.z)))) * 4);
                    float3 _31260 = (((((float3(_31222) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _31270 = dot(_31260 * rsqrt(fast::max(dot(_31260, _31260), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    float _31276 = _30530.x * _31006;
                    int _31302 = _31239 + 3;
                    float _31288 = ((_31276 * _31009) * ((0.25 * (_31270 * _31270)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31302])[1u])).y > 0.5);
                    int _31332 = _31239 + 1;
                    int _31336 = _31239 + 2;
                    float2 _31348 = float2(as_type<half2>(_1954._m0[_31239].y));
                    float2 _31357 = float2(as_type<half2>(_1954._m0[_31332].x));
                    float2 _31366 = float2(as_type<half2>(_1954._m0[_31332].w));
                    float2 _31375 = float2(as_type<half2>(_1954._m0[_31336].z));
                    float3 _31463 = (((((((float3(float2(as_type<half2>(_1954._m0[_31239].x)), _31348.x) * 0.2820949852466583251953125) + (float3(_31348.y, float2(as_type<half2>(_1954._m0[_31239].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_31239].w)), _31357.x) * _30888)) + (float3(_31357.y, float2(as_type<half2>(_1954._m0[_31332].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_31332].z)), _31366.x) * _30899)) + (float3(_31366.y, float2(as_type<half2>(_1954._m0[_31336].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_31336].y)), _31375.x) * _30913)) + (float3(_31375.y, float2(as_type<half2>(_1954._m0[_31336].w))) * _30919);
                    int3 _31491 = min((_30526 + int3(0, 1, 0)), _30952);
                    int _31508 = _30782 + ((_31491.x + (_30958 * (_31491.y + (_30962 * _31491.z)))) * 4);
                    float3 _31529 = (((((float3(_31491) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _31539 = dot(_31529 * rsqrt(fast::max(dot(_31529, _31529), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    float _31545 = _31004 * _30530.y;
                    int _31571 = _31508 + 3;
                    float _31557 = ((_31545 * _31009) * ((0.25 * (_31539 * _31539)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31571])[1u])).y > 0.5);
                    int _31601 = _31508 + 1;
                    int _31605 = _31508 + 2;
                    float2 _31617 = float2(as_type<half2>(_1954._m0[_31508].y));
                    float2 _31626 = float2(as_type<half2>(_1954._m0[_31601].x));
                    float2 _31635 = float2(as_type<half2>(_1954._m0[_31601].w));
                    float2 _31644 = float2(as_type<half2>(_1954._m0[_31605].z));
                    float3 _31732 = (((((((float3(float2(as_type<half2>(_1954._m0[_31508].x)), _31617.x) * 0.2820949852466583251953125) + (float3(_31617.y, float2(as_type<half2>(_1954._m0[_31508].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_31508].w)), _31626.x) * _30888)) + (float3(_31626.y, float2(as_type<half2>(_1954._m0[_31601].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_31601].z)), _31635.x) * _30899)) + (float3(_31635.y, float2(as_type<half2>(_1954._m0[_31605].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_31605].y)), _31644.x) * _30913)) + (float3(_31644.y, float2(as_type<half2>(_1954._m0[_31605].w))) * _30919);
                    int3 _31760 = min((_30526 + int3(1, 1, 0)), _30952);
                    int _31777 = _30782 + ((_31760.x + (_30958 * (_31760.y + (_30962 * _31760.z)))) * 4);
                    float3 _31798 = (((((float3(_31760) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _31808 = dot(_31798 * rsqrt(fast::max(dot(_31798, _31798), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    float _31814 = _30530.x * _30530.y;
                    int _31840 = _31777 + 3;
                    float _31826 = ((_31814 * _31009) * ((0.25 * (_31808 * _31808)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31840])[1u])).y > 0.5);
                    int _31870 = _31777 + 1;
                    int _31874 = _31777 + 2;
                    float2 _31886 = float2(as_type<half2>(_1954._m0[_31777].y));
                    float2 _31895 = float2(as_type<half2>(_1954._m0[_31870].x));
                    float2 _31904 = float2(as_type<half2>(_1954._m0[_31870].w));
                    float2 _31913 = float2(as_type<half2>(_1954._m0[_31874].z));
                    float3 _32001 = (((((((float3(float2(as_type<half2>(_1954._m0[_31777].x)), _31886.x) * 0.2820949852466583251953125) + (float3(_31886.y, float2(as_type<half2>(_1954._m0[_31777].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_31777].w)), _31895.x) * _30888)) + (float3(_31895.y, float2(as_type<half2>(_1954._m0[_31870].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_31870].z)), _31904.x) * _30899)) + (float3(_31904.y, float2(as_type<half2>(_1954._m0[_31874].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_31874].y)), _31913.x) * _30913)) + (float3(_31913.y, float2(as_type<half2>(_1954._m0[_31874].w))) * _30919);
                    int3 _32029 = min((_30526 + int3(0, 0, 1)), _30952);
                    int _32046 = _30782 + ((_32029.x + (_30958 * (_32029.y + (_30962 * _32029.z)))) * 4);
                    float3 _32067 = (((((float3(_32029) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _32077 = dot(_32067 * rsqrt(fast::max(dot(_32067, _32067), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    int _32109 = _32046 + 3;
                    float _32095 = ((_31007 * _30530.z) * ((0.25 * (_32077 * _32077)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32109])[1u])).y > 0.5);
                    int _32139 = _32046 + 1;
                    int _32143 = _32046 + 2;
                    float2 _32155 = float2(as_type<half2>(_1954._m0[_32046].y));
                    float2 _32164 = float2(as_type<half2>(_1954._m0[_32139].x));
                    float2 _32173 = float2(as_type<half2>(_1954._m0[_32139].w));
                    float2 _32182 = float2(as_type<half2>(_1954._m0[_32143].z));
                    float3 _32270 = (((((((float3(float2(as_type<half2>(_1954._m0[_32046].x)), _32155.x) * 0.2820949852466583251953125) + (float3(_32155.y, float2(as_type<half2>(_1954._m0[_32046].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_32046].w)), _32164.x) * _30888)) + (float3(_32164.y, float2(as_type<half2>(_1954._m0[_32139].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_32139].z)), _32173.x) * _30899)) + (float3(_32173.y, float2(as_type<half2>(_1954._m0[_32143].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_32143].y)), _32182.x) * _30913)) + (float3(_32182.y, float2(as_type<half2>(_1954._m0[_32143].w))) * _30919);
                    float4 _30597 = (((float4((_31194 + (float3(float2(as_type<half2>(_1954._m0[_31033].x)), float2(as_type<half2>(_1954._m0[_31033].y)).x) * _30933)) * _31019, _31019) + float4((_31463 + (float3(float2(as_type<half2>(_1954._m0[_31302].x)), float2(as_type<half2>(_1954._m0[_31302].y)).x) * _30933)) * _31288, _31288)) + float4((_31732 + (float3(float2(as_type<half2>(_1954._m0[_31571].x)), float2(as_type<half2>(_1954._m0[_31571].y)).x) * _30933)) * _31557, _31557)) + float4((_32001 + (float3(float2(as_type<half2>(_1954._m0[_31840].x)), float2(as_type<half2>(_1954._m0[_31840].y)).x) * _30933)) * _31826, _31826)) + float4((_32270 + (float3(float2(as_type<half2>(_1954._m0[_32109].x)), float2(as_type<half2>(_1954._m0[_32109].y)).x) * _30933)) * _32095, _32095);
                    int3 _32298 = min((_30526 + int3(1, 0, 1)), _30952);
                    int _32315 = _30782 + ((_32298.x + (_30958 * (_32298.y + (_30962 * _32298.z)))) * 4);
                    float3 _32336 = (((((float3(_32298) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _32346 = dot(_32336 * rsqrt(fast::max(dot(_32336, _32336), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    int _32378 = _32315 + 3;
                    float _32364 = ((_31276 * _30530.z) * ((0.25 * (_32346 * _32346)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32378])[1u])).y > 0.5);
                    int _32408 = _32315 + 1;
                    int _32412 = _32315 + 2;
                    float2 _32424 = float2(as_type<half2>(_1954._m0[_32315].y));
                    float2 _32433 = float2(as_type<half2>(_1954._m0[_32408].x));
                    float2 _32442 = float2(as_type<half2>(_1954._m0[_32408].w));
                    float2 _32451 = float2(as_type<half2>(_1954._m0[_32412].z));
                    float3 _32539 = (((((((float3(float2(as_type<half2>(_1954._m0[_32315].x)), _32424.x) * 0.2820949852466583251953125) + (float3(_32424.y, float2(as_type<half2>(_1954._m0[_32315].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_32315].w)), _32433.x) * _30888)) + (float3(_32433.y, float2(as_type<half2>(_1954._m0[_32408].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_32408].z)), _32442.x) * _30899)) + (float3(_32442.y, float2(as_type<half2>(_1954._m0[_32412].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_32412].y)), _32451.x) * _30913)) + (float3(_32451.y, float2(as_type<half2>(_1954._m0[_32412].w))) * _30919);
                    int3 _32567 = min((_30526 + int3(0, 1, 1)), _30952);
                    int _32584 = _30782 + ((_32567.x + (_30958 * (_32567.y + (_30962 * _32567.z)))) * 4);
                    float3 _32605 = (((((float3(_32567) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _32615 = dot(_32605 * rsqrt(fast::max(dot(_32605, _32605), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    int _32647 = _32584 + 3;
                    float _32633 = ((_31545 * _30530.z) * ((0.25 * (_32615 * _32615)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32647])[1u])).y > 0.5);
                    int _32677 = _32584 + 1;
                    int _32681 = _32584 + 2;
                    float2 _32693 = float2(as_type<half2>(_1954._m0[_32584].y));
                    float2 _32702 = float2(as_type<half2>(_1954._m0[_32677].x));
                    float2 _32711 = float2(as_type<half2>(_1954._m0[_32677].w));
                    float2 _32720 = float2(as_type<half2>(_1954._m0[_32681].z));
                    float3 _32808 = (((((((float3(float2(as_type<half2>(_1954._m0[_32584].x)), _32693.x) * 0.2820949852466583251953125) + (float3(_32693.y, float2(as_type<half2>(_1954._m0[_32584].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_32584].w)), _32702.x) * _30888)) + (float3(_32702.y, float2(as_type<half2>(_1954._m0[_32677].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_32677].z)), _32711.x) * _30899)) + (float3(_32711.y, float2(as_type<half2>(_1954._m0[_32681].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_32681].y)), _32720.x) * _30913)) + (float3(_32720.y, float2(as_type<half2>(_1954._m0[_32681].w))) * _30919);
                    int3 _32836 = min((_30526 + int3(1)), _30952);
                    int _32853 = _30782 + ((_32836.x + (_30958 * (_32836.y + (_30962 * _32836.z)))) * 4);
                    float3 _32874 = (((((float3(_32836) + float3(0.5)) / _30478) * _30467) * 2.0) - _30467) - _30705;
                    float _32884 = dot(_32874 * rsqrt(fast::max(dot(_32874, _32874), 1.0000000133514319600180897396058e-10)), _30805) + 1.0;
                    int _32916 = _32853 + 3;
                    float _32902 = ((_31814 * _30530.z) * ((0.25 * (_32884 * _32884)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32916])[1u])).y > 0.5);
                    int _32946 = _32853 + 1;
                    int _32950 = _32853 + 2;
                    float2 _32962 = float2(as_type<half2>(_1954._m0[_32853].y));
                    float2 _32971 = float2(as_type<half2>(_1954._m0[_32946].x));
                    float2 _32980 = float2(as_type<half2>(_1954._m0[_32946].w));
                    float2 _32989 = float2(as_type<half2>(_1954._m0[_32950].z));
                    float3 _33077 = (((((((float3(float2(as_type<half2>(_1954._m0[_32853].x)), _32962.x) * 0.2820949852466583251953125) + (float3(_32962.y, float2(as_type<half2>(_1954._m0[_32853].z))) * _30885)) + (float3(float2(as_type<half2>(_1954._m0[_32853].w)), _32971.x) * _30888)) + (float3(_32971.y, float2(as_type<half2>(_1954._m0[_32946].y))) * _30891)) + (float3(float2(as_type<half2>(_1954._m0[_32946].z)), _32980.x) * _30899)) + (float3(_32980.y, float2(as_type<half2>(_1954._m0[_32950].x))) * _30905)) + (float3(float2(as_type<half2>(_1954._m0[_32950].y)), _32989.x) * _30913)) + (float3(_32989.y, float2(as_type<half2>(_1954._m0[_32950].w))) * _30919);
                    float4 _30636 = ((_30597 + float4((_32539 + (float3(float2(as_type<half2>(_1954._m0[_32378].x)), float2(as_type<half2>(_1954._m0[_32378].y)).x) * _30933)) * _32364, _32364)) + float4((_32808 + (float3(float2(as_type<half2>(_1954._m0[_32647].x)), float2(as_type<half2>(_1954._m0[_32647].y)).x) * _30933)) * _32633, _32633)) + float4((_33077 + (float3(float2(as_type<half2>(_1954._m0[_32916].x)), float2(as_type<half2>(_1954._m0[_32916].y)).x) * _30933)) * _32902, _32902);
                    float _30640 = _30636.w;
                    float3 _43500;
                    if (_30640 > 9.9999997473787516355514526367188e-06)
                    {
                        _43500 = mix(_41401, (fast::max(_30636.xyz, float3(0.0)) / float3(_30640)) * _30776.z, float3(_41616));
                    }
                    else
                    {
                        _43500 = _41401;
                    }
                    _43499 = _43500;
                }
                _41494 = _41401;
            }
            else
            {
                _41494 = _41393;
            }
            float3 _41515;
            if (_458._m34.x > 0.5)
            {
                int _33125 = int(_458._m34.x);
                float _41406;
                float3 _41472;
                _41472 = float3(0.0);
                _41406 = 0.0;
                float _43504;
                float3 _43505;
                for (int _41405 = 0; _41405 < _33125; _41472 = _43505, _41406 = _43504, _41405++)
                {
                    if (_41406 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _33137 = _41405 * 8;
                    float4 _33252 = as_type<float4>(_1954._m0[_33137]);
                    float4 _33258 = as_type<float4>(_1954._m0[_33137 + 1]);
                    float4 _33264 = as_type<float4>(_1954._m0[_33137 + 2]);
                    float3 _33226 = _33252.xyz;
                    float3 _33233 = _33258.xyz;
                    float3 _33240 = _33264.xyz;
                    float3 _33246 = float3(dot(_33226, in.m_4236) + _33252.w, dot(_33233, in.m_4236) + _33258.w, dot(_33240, in.m_4236) + _33264.w);
                    float4 _33270 = as_type<float4>(_1954._m0[_33137 + 3]);
                    float _33148 = _33270.w;
                    float _41407;
                    do
                    {
                        float3 _33282 = _33270.xyz - abs(_33246);
                        float _33290 = fast::min(_33282.x, fast::min(_33282.y, _33282.z));
                        if (_33290 <= 0.0)
                        {
                            _41407 = 0.0;
                            break;
                        }
                        if (_33148 <= 0.0)
                        {
                            _41407 = 1.0;
                            break;
                        }
                        float _33302 = fast::min(_33290 / _33148, 1.0);
                        _41407 = (_33302 * _33302) * (3.0 - (2.0 * _33302));
                        break;
                    } while(false);
                    if (_41407 <= 0.0)
                    {
                        _43505 = _41472;
                        _43504 = _41406;
                        continue;
                    }
                    float4 _33317 = as_type<float4>(_1954._m0[_33137 + 4]);
                    float4 _33323 = as_type<float4>(_1954._m0[_33137 + 5]);
                    float3 _33346 = float3(dot(_33226, _23252), dot(_33233, _23252), dot(_33240, _23252));
                    float3 _41409;
                    if (_33317.w > 0.5)
                    {
                        float3 _33170 = _33317.xyz;
                        float3 _33376 = -_33170;
                        float3 _33378 = fast::clamp(_33246, _33376, _33170);
                        float3 _33388 = step(float3(9.9999999747524270787835121154785e-07), abs(_33346));
                        float3 _33398 = mix(float3(1000000015047466219876688855040.0), (mix(_33376, _33170, step(float3(0.0), _33346)) - _33378) / mix(float3(9.9999999747524270787835121154785e-07), _33346, _33388), _33388);
                        float3 _33414 = (_33378 + (_33346 * fast::max(fast::min(_33398.x, fast::min(_33398.y, _33398.z)), 0.0))) - _33323.xyz;
                        float3 _41408;
                        if (dot(_33414, _33414) > 9.9999999600419720025001879548654e-13)
                        {
                            _41408 = fast::normalize(_33414);
                        }
                        else
                        {
                            _41408 = _33346;
                        }
                        _41409 = _41408;
                    }
                    else
                    {
                        _41409 = _33346;
                    }
                    int _33431 = int(((device uint*)&_1954._m0[_33137 + 6])[0u]);
                    float2 _33481 = float2((precise::atan2(_41409.x, -_41409.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_41409.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _33447 = _23248 * 5.0;
                    int _33450 = min(int(_33447), 4);
                    int _33521 = _33431 + _2025[_33450].x;
                    float2 _33528 = (_33481 * float2(_2025[_33450].yz)) - float2(0.5);
                    float2 _33530 = floor(_33528);
                    float2 _33533 = _33528 - _33530;
                    int _33536 = int(_33530.x);
                    int _33539 = int(_33530.y);
                    int _41410;
                    if (_33536 < 0)
                    {
                        _41410 = _33536 + _2025[_33450].y;
                    }
                    else
                    {
                        _41410 = _33536;
                    }
                    int _41411;
                    if (_41410 >= _2025[_33450].y)
                    {
                        _41411 = _41410 - _2025[_33450].y;
                    }
                    else
                    {
                        _41411 = _41410;
                    }
                    int _33559 = _41411 + 1;
                    int _43859 = (_33559 == _2025[_33450].y) ? 0 : _33559;
                    int _33627 = _33521 + (max(_33539, 0) * _2025[_33450].y);
                    int _33629 = _33627 + _41411;
                    int _33631 = _33629 >> 1;
                    uint2 _41417;
                    if ((_33629 & 1) == 0)
                    {
                        _41417 = _1954._m0[_33631].xy;
                    }
                    else
                    {
                        _41417 = _1954._m0[_33631].zw;
                    }
                    int _33667 = _33627 + _43859;
                    int _33669 = _33667 >> 1;
                    uint2 _41419;
                    if ((_33667 & 1) == 0)
                    {
                        _41419 = _1954._m0[_33669].xy;
                    }
                    else
                    {
                        _41419 = _1954._m0[_33669].zw;
                    }
                    int _33703 = _33521 + (min((_33539 + 1), (_2025[_33450].z - 1)) * _2025[_33450].y);
                    int _33705 = _33703 + _41411;
                    int _33707 = _33705 >> 1;
                    uint2 _41422;
                    if ((_33705 & 1) == 0)
                    {
                        _41422 = _1954._m0[_33707].xy;
                    }
                    else
                    {
                        _41422 = _1954._m0[_33707].zw;
                    }
                    int _33743 = _33703 + _43859;
                    int _33745 = _33743 >> 1;
                    uint2 _41423;
                    if ((_33743 & 1) == 0)
                    {
                        _41423 = _1954._m0[_33745].xy;
                    }
                    else
                    {
                        _41423 = _1954._m0[_33745].zw;
                    }
                    float3 _33605 = float3(_33533.x);
                    int _33456 = _33450 + 1;
                    int _33808 = _33431 + _2025[_33456].x;
                    float2 _33815 = (_33481 * float2(_2025[_33456].yz)) - float2(0.5);
                    float2 _33817 = floor(_33815);
                    float2 _33820 = _33815 - _33817;
                    int _33823 = int(_33817.x);
                    int _33826 = int(_33817.y);
                    int _41424;
                    if (_33823 < 0)
                    {
                        _41424 = _33823 + _2025[_33456].y;
                    }
                    else
                    {
                        _41424 = _33823;
                    }
                    int _41425;
                    if (_41424 >= _2025[_33456].y)
                    {
                        _41425 = _41424 - _2025[_33456].y;
                    }
                    else
                    {
                        _41425 = _41424;
                    }
                    int _33846 = _41425 + 1;
                    int _43860 = (_33846 == _2025[_33456].y) ? 0 : _33846;
                    int _33914 = _33808 + (max(_33826, 0) * _2025[_33456].y);
                    int _33916 = _33914 + _41425;
                    int _33918 = _33916 >> 1;
                    uint2 _41431;
                    if ((_33916 & 1) == 0)
                    {
                        _41431 = _1954._m0[_33918].xy;
                    }
                    else
                    {
                        _41431 = _1954._m0[_33918].zw;
                    }
                    int _33954 = _33914 + _43860;
                    int _33956 = _33954 >> 1;
                    uint2 _41433;
                    if ((_33954 & 1) == 0)
                    {
                        _41433 = _1954._m0[_33956].xy;
                    }
                    else
                    {
                        _41433 = _1954._m0[_33956].zw;
                    }
                    int _33990 = _33808 + (min((_33826 + 1), (_2025[_33456].z - 1)) * _2025[_33456].y);
                    int _33992 = _33990 + _41425;
                    int _33994 = _33992 >> 1;
                    uint2 _41436;
                    if ((_33992 & 1) == 0)
                    {
                        _41436 = _1954._m0[_33994].xy;
                    }
                    else
                    {
                        _41436 = _1954._m0[_33994].zw;
                    }
                    int _34030 = _33990 + _43860;
                    int _34032 = _34030 >> 1;
                    uint2 _41437;
                    if ((_34030 & 1) == 0)
                    {
                        _41437 = _1954._m0[_34032].xy;
                    }
                    else
                    {
                        _41437 = _1954._m0[_34032].zw;
                    }
                    float3 _33892 = float3(_33820.x);
                    float3 _33186 = mix(mix(mix(float3(float2(as_type<half2>(_41417.x)), float2(as_type<half2>(_41417.y)).x), float3(float2(as_type<half2>(_41419.x)), float2(as_type<half2>(_41419.y)).x), _33605), mix(float3(float2(as_type<half2>(_41422.x)), float2(as_type<half2>(_41422.y)).x), float3(float2(as_type<half2>(_41423.x)), float2(as_type<half2>(_41423.y)).x), _33605), float3(_33533.y)), mix(mix(float3(float2(as_type<half2>(_41431.x)), float2(as_type<half2>(_41431.y)).x), float3(float2(as_type<half2>(_41433.x)), float2(as_type<half2>(_41433.y)).x), _33892), mix(float3(float2(as_type<half2>(_41436.x)), float2(as_type<half2>(_41436.y)).x), float3(float2(as_type<half2>(_41437.x)), float2(as_type<half2>(_41437.y)).x), _33892), float3(_33820.y)), float3(_33447 - float(_33450))) * _33323.w;
                    float _33190 = _41407 * (1.0 - _41406);
                    _43505 = _41472 + (_33186 * _33190);
                    _43504 = _41406 + _33190;
                }
                _41515 = _41472 + (_41403 * (1.0 - _41406));
            }
            else
            {
                _41515 = _41403;
            }
            float2 _41516;
            if (_29766)
            {
                _41516 = _3304.sample(_3306, (((float2(_22933, _23248) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _34099 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23248) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _34101 = _34099.x;
                _41516 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_34101 * _34101, exp2((-9.27999973297119140625) * _22933)) * _34101) + _34099.y)) + _34099.zw;
            }
            float3 _23269 = (_22941 * _41516.x) + float3(_41516.y);
            float3 _23287 = _41563 + ((_23269 * _41515) * _41203);
            _42971 = _23287;
            _42334 = ((_41117 * (1.0 - _41205)) * ((_41528 * (float3(1.0) - _22941)) + (((float3(1.0) - _23269) * _41494) * _41203))) + _23287;
        }
        _42962 = _42971;
        _42330 = _42334;
    }
    float4 _7521 = _7516.sample(_3205, _6779);
    float _7542 = -length(_7112);
    float _42539;
    if (_458._m9.w != 0.0)
    {
        float _7566 = _458._m9.w * (in.m_4236 - _458._m6.xyz).y;
        float _42536;
        if (abs(_7566) < 9.9999997473787516355514526367188e-05)
        {
            _42536 = 1.0 - (0.5 * _7566);
        }
        else
        {
            _42536 = (1.0 - exp(fast::min(-_7566, 60.0))) / _7566;
        }
        _42539 = 1.0 - exp((_7542 * (_458._m7.w * exp(fast::min((-_458._m9.w) * (_458._m6.y - _458._m6.w), 30.0)))) * _42536);
    }
    else
    {
        _42539 = 1.0 - exp(_7542 * _458._m7.w);
    }
    float3 _42957;
    if (_458._m34.z > 0.5)
    {
        float3 _42745;
        if (_458._m29.x > 0.5)
        {
            float _34177 = (_458._m29.z * _41135.x) - (_458._m29.w * _41135.z);
            float _34190 = (_458._m29.w * _41135.x) + (_458._m29.z * _41135.z);
            float _34208 = 1.09254801273345947265625 * _34177;
            spvUnsafeArray<float, 9> _37194 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41135.y, 0.48860299587249755859375 * _34190, 0.48860299587249755859375 * _34177, _34208 * _41135.y, (1.09254801273345947265625 * _41135.y) * _34190, 0.3153919875621795654296875 * (((3.0 * _34190) * _34190) - 1.0), _34208 * _34190, 0.546274006366729736328125 * ((_34177 * _34177) - (_41135.y * _41135.y)) });
            spvUnsafeArray<float, 9> _34122 = _37194;
            float3 _42744;
            _42744 = float3(0.0);
            for (int _42743 = 0; _42743 < 9; )
            {
                _42744 += (_3203.read(uint2((int2(496, 256) + int2(_42743, 0))), 0).xyz * _34122[_42743]);
                _42743++;
                continue;
            }
            _42745 = fast::max(_42744, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42745 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41135.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _42750;
        if (_458._m34.y > 0.5)
        {
            int _34385 = int(_458._m34.y);
            int _34388 = int(_458._m34.x);
            float3 _42749;
            _42749 = _42745;
            float3 _43600;
            for (int _42748 = 0; _42748 < _34385; _42749 = _43600, _42748++)
            {
                int _34400 = 8 * (_34388 + _42748);
                float4 _34609 = as_type<float4>(_1954._m0[_34400 + 3]);
                float4 _34653 = as_type<float4>(_1954._m0[_34400]);
                float4 _34659 = as_type<float4>(_1954._m0[_34400 + 1]);
                float4 _34665 = as_type<float4>(_1954._m0[_34400 + 2]);
                float3 _34627 = _34653.xyz;
                float _34631 = _34653.w;
                float3 _34634 = _34659.xyz;
                float _34638 = _34659.w;
                float3 _34641 = _34665.xyz;
                float _34645 = _34665.w;
                float3 _34647 = float3(dot(_34627, in.m_4236) + _34631, dot(_34634, in.m_4236) + _34638, dot(_34641, in.m_4236) + _34645);
                float3 _34409 = _34609.xyz;
                float _34411 = _34609.w;
                float _43279;
                do
                {
                    float3 _34677 = _34409 - abs(_34647);
                    float _34685 = fast::min(_34677.x, fast::min(_34677.y, _34677.z));
                    if (_34685 <= 0.0)
                    {
                        _43279 = 0.0;
                        break;
                    }
                    if (_34411 <= 0.0)
                    {
                        _43279 = 1.0;
                        break;
                    }
                    float _34697 = fast::min(_34685 / _34411, 1.0);
                    _43279 = (_34697 * _34697) * (3.0 - (2.0 * _34697));
                    break;
                } while(false);
                if (_43279 <= 0.0)
                {
                    _43600 = _42749;
                    continue;
                }
                float3 _34420 = as_type<float4>(_1954._m0[_34400 + 4]).xyz;
                float4 _34718 = as_type<float4>(_1954._m0[_34400 + 5]);
                int _34724 = int(((device uint*)&_1954._m0[_34400 + 6])[0u]);
                float _34734 = dot(_34627, _41135);
                float _34740 = dot(_34634, _41135);
                float _34746 = dot(_34641, _41135);
                float3 _34747 = float3(_34734, _34740, _34746);
                float3 _34440 = (in.m_4236 + (_41135 * _34718.x)) + (_7113 * _34718.y);
                float3 _34459 = fast::clamp((((float3(dot(_34627, _34440) + _34631, dot(_34634, _34440) + _34638, dot(_34641, _34440) + _34645) + _34409) / fast::max(_34409 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _34420) - float3(0.5), float3(0.0), _34420 - float3(1.0));
                int3 _34461 = int3(_34420);
                int3 _34468 = min(int3(_34459), max((_34461 - int3(2)), int3(0)));
                float3 _34472 = _34459 - float3(_34468);
                float _34827 = 0.48860299587249755859375 * _34740;
                float _34830 = 0.48860299587249755859375 * _34746;
                float _34833 = 0.48860299587249755859375 * _34734;
                float _34838 = 1.09254801273345947265625 * _34734;
                float _34841 = _34838 * _34740;
                float _34847 = (1.09254801273345947265625 * _34740) * _34746;
                float _34855 = 0.3153919875621795654296875 * (((3.0 * _34746) * _34746) - 1.0);
                float _34861 = _34838 * _34746;
                float _34875 = 0.546274006366729736328125 * ((_34734 * _34734) - (_34740 * _34740));
                int3 _34894 = _34461 - int3(1);
                int3 _34895 = min(_34468, _34894);
                int _34900 = _34461.x;
                int _34904 = _34461.y;
                int _34912 = _34724 + ((_34895.x + (_34900 * (_34895.y + (_34904 * _34895.z)))) * 4);
                float3 _34915 = float3(1.0) - _34472;
                float3 _34933 = (((((float3(_34895) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _34943 = dot(_34933 * rsqrt(fast::max(dot(_34933, _34933), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                float _34946 = _34915.x;
                float _34948 = _34915.y;
                float _34949 = _34946 * _34948;
                float _34951 = _34915.z;
                int _34975 = _34912 + 3;
                float _34961 = ((_34949 * _34951) * ((0.25 * (_34943 * _34943)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_34975])[1u])).y > 0.5);
                int _35005 = _34912 + 1;
                int _35009 = _34912 + 2;
                float2 _35021 = float2(as_type<half2>(_1954._m0[_34912].y));
                float2 _35030 = float2(as_type<half2>(_1954._m0[_35005].x));
                float2 _35039 = float2(as_type<half2>(_1954._m0[_35005].w));
                float2 _35048 = float2(as_type<half2>(_1954._m0[_35009].z));
                float3 _35136 = (((((((float3(float2(as_type<half2>(_1954._m0[_34912].x)), _35021.x) * 0.2820949852466583251953125) + (float3(_35021.y, float2(as_type<half2>(_1954._m0[_34912].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_34912].w)), _35030.x) * _34830)) + (float3(_35030.y, float2(as_type<half2>(_1954._m0[_35005].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_35005].z)), _35039.x) * _34841)) + (float3(_35039.y, float2(as_type<half2>(_1954._m0[_35009].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_35009].y)), _35048.x) * _34855)) + (float3(_35048.y, float2(as_type<half2>(_1954._m0[_35009].w))) * _34861);
                int3 _35164 = min((_34468 + int3(1, 0, 0)), _34894);
                int _35181 = _34724 + ((_35164.x + (_34900 * (_35164.y + (_34904 * _35164.z)))) * 4);
                float3 _35202 = (((((float3(_35164) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _35212 = dot(_35202 * rsqrt(fast::max(dot(_35202, _35202), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                float _35218 = _34472.x * _34948;
                int _35244 = _35181 + 3;
                float _35230 = ((_35218 * _34951) * ((0.25 * (_35212 * _35212)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_35244])[1u])).y > 0.5);
                int _35274 = _35181 + 1;
                int _35278 = _35181 + 2;
                float2 _35290 = float2(as_type<half2>(_1954._m0[_35181].y));
                float2 _35299 = float2(as_type<half2>(_1954._m0[_35274].x));
                float2 _35308 = float2(as_type<half2>(_1954._m0[_35274].w));
                float2 _35317 = float2(as_type<half2>(_1954._m0[_35278].z));
                float3 _35405 = (((((((float3(float2(as_type<half2>(_1954._m0[_35181].x)), _35290.x) * 0.2820949852466583251953125) + (float3(_35290.y, float2(as_type<half2>(_1954._m0[_35181].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_35181].w)), _35299.x) * _34830)) + (float3(_35299.y, float2(as_type<half2>(_1954._m0[_35274].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_35274].z)), _35308.x) * _34841)) + (float3(_35308.y, float2(as_type<half2>(_1954._m0[_35278].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_35278].y)), _35317.x) * _34855)) + (float3(_35317.y, float2(as_type<half2>(_1954._m0[_35278].w))) * _34861);
                int3 _35433 = min((_34468 + int3(0, 1, 0)), _34894);
                int _35450 = _34724 + ((_35433.x + (_34900 * (_35433.y + (_34904 * _35433.z)))) * 4);
                float3 _35471 = (((((float3(_35433) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _35481 = dot(_35471 * rsqrt(fast::max(dot(_35471, _35471), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                float _35487 = _34946 * _34472.y;
                int _35513 = _35450 + 3;
                float _35499 = ((_35487 * _34951) * ((0.25 * (_35481 * _35481)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_35513])[1u])).y > 0.5);
                int _35543 = _35450 + 1;
                int _35547 = _35450 + 2;
                float2 _35559 = float2(as_type<half2>(_1954._m0[_35450].y));
                float2 _35568 = float2(as_type<half2>(_1954._m0[_35543].x));
                float2 _35577 = float2(as_type<half2>(_1954._m0[_35543].w));
                float2 _35586 = float2(as_type<half2>(_1954._m0[_35547].z));
                float3 _35674 = (((((((float3(float2(as_type<half2>(_1954._m0[_35450].x)), _35559.x) * 0.2820949852466583251953125) + (float3(_35559.y, float2(as_type<half2>(_1954._m0[_35450].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_35450].w)), _35568.x) * _34830)) + (float3(_35568.y, float2(as_type<half2>(_1954._m0[_35543].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_35543].z)), _35577.x) * _34841)) + (float3(_35577.y, float2(as_type<half2>(_1954._m0[_35547].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_35547].y)), _35586.x) * _34855)) + (float3(_35586.y, float2(as_type<half2>(_1954._m0[_35547].w))) * _34861);
                int3 _35702 = min((_34468 + int3(1, 1, 0)), _34894);
                int _35719 = _34724 + ((_35702.x + (_34900 * (_35702.y + (_34904 * _35702.z)))) * 4);
                float3 _35740 = (((((float3(_35702) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _35750 = dot(_35740 * rsqrt(fast::max(dot(_35740, _35740), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                float _35756 = _34472.x * _34472.y;
                int _35782 = _35719 + 3;
                float _35768 = ((_35756 * _34951) * ((0.25 * (_35750 * _35750)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_35782])[1u])).y > 0.5);
                int _35812 = _35719 + 1;
                int _35816 = _35719 + 2;
                float2 _35828 = float2(as_type<half2>(_1954._m0[_35719].y));
                float2 _35837 = float2(as_type<half2>(_1954._m0[_35812].x));
                float2 _35846 = float2(as_type<half2>(_1954._m0[_35812].w));
                float2 _35855 = float2(as_type<half2>(_1954._m0[_35816].z));
                float3 _35943 = (((((((float3(float2(as_type<half2>(_1954._m0[_35719].x)), _35828.x) * 0.2820949852466583251953125) + (float3(_35828.y, float2(as_type<half2>(_1954._m0[_35719].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_35719].w)), _35837.x) * _34830)) + (float3(_35837.y, float2(as_type<half2>(_1954._m0[_35812].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_35812].z)), _35846.x) * _34841)) + (float3(_35846.y, float2(as_type<half2>(_1954._m0[_35816].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_35816].y)), _35855.x) * _34855)) + (float3(_35855.y, float2(as_type<half2>(_1954._m0[_35816].w))) * _34861);
                int3 _35971 = min((_34468 + int3(0, 0, 1)), _34894);
                int _35988 = _34724 + ((_35971.x + (_34900 * (_35971.y + (_34904 * _35971.z)))) * 4);
                float3 _36009 = (((((float3(_35971) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _36019 = dot(_36009 * rsqrt(fast::max(dot(_36009, _36009), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                int _36051 = _35988 + 3;
                float _36037 = ((_34949 * _34472.z) * ((0.25 * (_36019 * _36019)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36051])[1u])).y > 0.5);
                int _36081 = _35988 + 1;
                int _36085 = _35988 + 2;
                float2 _36097 = float2(as_type<half2>(_1954._m0[_35988].y));
                float2 _36106 = float2(as_type<half2>(_1954._m0[_36081].x));
                float2 _36115 = float2(as_type<half2>(_1954._m0[_36081].w));
                float2 _36124 = float2(as_type<half2>(_1954._m0[_36085].z));
                float3 _36212 = (((((((float3(float2(as_type<half2>(_1954._m0[_35988].x)), _36097.x) * 0.2820949852466583251953125) + (float3(_36097.y, float2(as_type<half2>(_1954._m0[_35988].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_35988].w)), _36106.x) * _34830)) + (float3(_36106.y, float2(as_type<half2>(_1954._m0[_36081].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_36081].z)), _36115.x) * _34841)) + (float3(_36115.y, float2(as_type<half2>(_1954._m0[_36085].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_36085].y)), _36124.x) * _34855)) + (float3(_36124.y, float2(as_type<half2>(_1954._m0[_36085].w))) * _34861);
                float4 _34539 = (((float4((_35136 + (float3(float2(as_type<half2>(_1954._m0[_34975].x)), float2(as_type<half2>(_1954._m0[_34975].y)).x) * _34875)) * _34961, _34961) + float4((_35405 + (float3(float2(as_type<half2>(_1954._m0[_35244].x)), float2(as_type<half2>(_1954._m0[_35244].y)).x) * _34875)) * _35230, _35230)) + float4((_35674 + (float3(float2(as_type<half2>(_1954._m0[_35513].x)), float2(as_type<half2>(_1954._m0[_35513].y)).x) * _34875)) * _35499, _35499)) + float4((_35943 + (float3(float2(as_type<half2>(_1954._m0[_35782].x)), float2(as_type<half2>(_1954._m0[_35782].y)).x) * _34875)) * _35768, _35768)) + float4((_36212 + (float3(float2(as_type<half2>(_1954._m0[_36051].x)), float2(as_type<half2>(_1954._m0[_36051].y)).x) * _34875)) * _36037, _36037);
                int3 _36240 = min((_34468 + int3(1, 0, 1)), _34894);
                int _36257 = _34724 + ((_36240.x + (_34900 * (_36240.y + (_34904 * _36240.z)))) * 4);
                float3 _36278 = (((((float3(_36240) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _36288 = dot(_36278 * rsqrt(fast::max(dot(_36278, _36278), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                int _36320 = _36257 + 3;
                float _36306 = ((_35218 * _34472.z) * ((0.25 * (_36288 * _36288)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36320])[1u])).y > 0.5);
                int _36350 = _36257 + 1;
                int _36354 = _36257 + 2;
                float2 _36366 = float2(as_type<half2>(_1954._m0[_36257].y));
                float2 _36375 = float2(as_type<half2>(_1954._m0[_36350].x));
                float2 _36384 = float2(as_type<half2>(_1954._m0[_36350].w));
                float2 _36393 = float2(as_type<half2>(_1954._m0[_36354].z));
                float3 _36481 = (((((((float3(float2(as_type<half2>(_1954._m0[_36257].x)), _36366.x) * 0.2820949852466583251953125) + (float3(_36366.y, float2(as_type<half2>(_1954._m0[_36257].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_36257].w)), _36375.x) * _34830)) + (float3(_36375.y, float2(as_type<half2>(_1954._m0[_36350].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_36350].z)), _36384.x) * _34841)) + (float3(_36384.y, float2(as_type<half2>(_1954._m0[_36354].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_36354].y)), _36393.x) * _34855)) + (float3(_36393.y, float2(as_type<half2>(_1954._m0[_36354].w))) * _34861);
                int3 _36509 = min((_34468 + int3(0, 1, 1)), _34894);
                int _36526 = _34724 + ((_36509.x + (_34900 * (_36509.y + (_34904 * _36509.z)))) * 4);
                float3 _36547 = (((((float3(_36509) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _36557 = dot(_36547 * rsqrt(fast::max(dot(_36547, _36547), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                int _36589 = _36526 + 3;
                float _36575 = ((_35487 * _34472.z) * ((0.25 * (_36557 * _36557)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36589])[1u])).y > 0.5);
                int _36619 = _36526 + 1;
                int _36623 = _36526 + 2;
                float2 _36635 = float2(as_type<half2>(_1954._m0[_36526].y));
                float2 _36644 = float2(as_type<half2>(_1954._m0[_36619].x));
                float2 _36653 = float2(as_type<half2>(_1954._m0[_36619].w));
                float2 _36662 = float2(as_type<half2>(_1954._m0[_36623].z));
                float3 _36750 = (((((((float3(float2(as_type<half2>(_1954._m0[_36526].x)), _36635.x) * 0.2820949852466583251953125) + (float3(_36635.y, float2(as_type<half2>(_1954._m0[_36526].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_36526].w)), _36644.x) * _34830)) + (float3(_36644.y, float2(as_type<half2>(_1954._m0[_36619].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_36619].z)), _36653.x) * _34841)) + (float3(_36653.y, float2(as_type<half2>(_1954._m0[_36623].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_36623].y)), _36662.x) * _34855)) + (float3(_36662.y, float2(as_type<half2>(_1954._m0[_36623].w))) * _34861);
                int3 _36778 = min((_34468 + int3(1)), _34894);
                int _36795 = _34724 + ((_36778.x + (_34900 * (_36778.y + (_34904 * _36778.z)))) * 4);
                float3 _36816 = (((((float3(_36778) + float3(0.5)) / _34420) * _34409) * 2.0) - _34409) - _34647;
                float _36826 = dot(_36816 * rsqrt(fast::max(dot(_36816, _36816), 1.0000000133514319600180897396058e-10)), _34747) + 1.0;
                int _36858 = _36795 + 3;
                float _36844 = ((_35756 * _34472.z) * ((0.25 * (_36826 * _36826)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36858])[1u])).y > 0.5);
                int _36888 = _36795 + 1;
                int _36892 = _36795 + 2;
                float2 _36904 = float2(as_type<half2>(_1954._m0[_36795].y));
                float2 _36913 = float2(as_type<half2>(_1954._m0[_36888].x));
                float2 _36922 = float2(as_type<half2>(_1954._m0[_36888].w));
                float2 _36931 = float2(as_type<half2>(_1954._m0[_36892].z));
                float3 _37019 = (((((((float3(float2(as_type<half2>(_1954._m0[_36795].x)), _36904.x) * 0.2820949852466583251953125) + (float3(_36904.y, float2(as_type<half2>(_1954._m0[_36795].z))) * _34827)) + (float3(float2(as_type<half2>(_1954._m0[_36795].w)), _36913.x) * _34830)) + (float3(_36913.y, float2(as_type<half2>(_1954._m0[_36888].y))) * _34833)) + (float3(float2(as_type<half2>(_1954._m0[_36888].z)), _36922.x) * _34841)) + (float3(_36922.y, float2(as_type<half2>(_1954._m0[_36892].x))) * _34847)) + (float3(float2(as_type<half2>(_1954._m0[_36892].y)), _36931.x) * _34855)) + (float3(_36931.y, float2(as_type<half2>(_1954._m0[_36892].w))) * _34861);
                float4 _34578 = ((_34539 + float4((_36481 + (float3(float2(as_type<half2>(_1954._m0[_36320].x)), float2(as_type<half2>(_1954._m0[_36320].y)).x) * _34875)) * _36306, _36306)) + float4((_36750 + (float3(float2(as_type<half2>(_1954._m0[_36589].x)), float2(as_type<half2>(_1954._m0[_36589].y)).x) * _34875)) * _36575, _36575)) + float4((_37019 + (float3(float2(as_type<half2>(_1954._m0[_36858].x)), float2(as_type<half2>(_1954._m0[_36858].y)).x) * _34875)) * _36844, _36844);
                float _34582 = _34578.w;
                float3 _43601;
                if (_34582 > 9.9999997473787516355514526367188e-06)
                {
                    _43601 = mix(_42749, (fast::max(_34578.xyz, float3(0.0)) / float3(_34582)) * _34718.z, float3(_43279));
                }
                else
                {
                    _43601 = _42749;
                }
                _43600 = _43601;
            }
            _42750 = _42749;
        }
        else
        {
            _42750 = _42745;
        }
        _42957 = _42750 * _41203;
    }
    else
    {
        _42957 = mix(mix(_42330, _41117, float3(_3548._m1.y)) + (((_3548._m5.xyz * _7521.xyz) * (float3(1.0) + in.m_7126.yzw)) * in.m_7431.z), _458._m7.xyz, float3(_42539));
    }
    float3 _42986;
    if (_458._m33.w > 0.5)
    {
        _42986 = _42957 / (float3(1.0) + _42957);
    }
    else
    {
        _42986 = _42957;
    }
    bool _7667 = _4479._m1.w > 0.5;
    bool _7673;
    if (_7667)
    {
        _7673 = _458._m33.w < 0.5;
    }
    else
    {
        _7673 = _7667;
    }
    float _42987;
    if (_7673)
    {
        _42987 = (-1.0) - fast::max(dot(_42962 * (1.0 - _42539), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _42987 = ((in.m_6798.w * _3548._m0.w) * _40060.w) * in.m_6818.w;
    }
    out.m_7690 = float4(_42986, _42987);
    float2 _43278;
    do
    {
        if (in.m_7700.w <= 0.0)
        {
            _43278 = float2(0.0);
            break;
        }
        _43278 = ((in.m_7700.xy / float2(in.m_7700.w)) - (in.m_7699.xy / float2(in.m_7699.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7698 = _43278;
    return out;
}

