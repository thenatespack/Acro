// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 60a2315a3b007bd4
// glsl-fnv1a64: 10e7c9d13b14d0cb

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

struct _258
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

struct _1377
{
    uint _m0[1];
};

struct _2073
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

struct _2758
{
    float4 _m0[1024];
};

struct _2792
{
    float4 _m0[1024];
};

struct _2800
{
    float4 _m0[1024];
};

struct _2894
{
    uint4 _m0[1024];
};

struct _2915
{
    uint4 _m0[1024];
};

constant float3 _11283 = {};
constant float2 _11321 = {};
constant float4 _11336 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1785 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4272 [[color(0)]];
    float2 m_4280 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2767 [[user(locn0)]];
    float3 m_2144 [[user(locn1)]];
    float2 m_3134 [[user(locn2)]];
    float4 m_3167 [[user(locn3)]];
    float3 m_2178 [[user(locn4)]];
    float4 m_3510 [[user(locn5)]];
    float4 m_4281 [[user(locn6)]];
    float4 m_4282 [[user(locn7)]];
    float4 m_2149 [[user(locn8)]];
    float4 m_3200 [[user(locn9)]];
    float4 m_3778 [[user(locn10)]];
    float3 m_2285 [[user(locn11)]];
    float3 m_2287 [[user(locn12)]];
    float3 m_2289 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2073& _2075 [[buffer(2)]], constant _2758& _2760 [[buffer(3)]], constant _2792& _2794 [[buffer(4)]], constant _2800& _2802 [[buffer(5)]], constant _2894& _2896 [[buffer(6)]], constant _2915& _2917 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1377& _1379 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3158 [[texture(1)]], texture2d<float> _3589 [[texture(2)]], texture2d<float> _2542 [[texture(3)]], texture2d<float> _3081 [[texture(4)]], texture2d<float> _4159 [[texture(5)]], texture2d<float> _1723 [[texture(6)]], texture2d<float> _1829 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1725 [[sampler(1)]], sampler _1831 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3148 = float2(dot(_2075._m2.xy, in.m_3134) + _2075._m2.z, dot(_2075._m3.xy, in.m_3134) + _2075._m3.z);
    bool _3152 = _2075._m7.x > 0.0;
    float4 _11252;
    float3 _11270;
    float3 _11290;
    float2 _11309;
    float4 _11328;
    float2 _11353;
    float4 _11373;
    float2 _11400;
    float4 _11422;
    if (_3152)
    {
        float3 _4409 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * fast::normalize(in.m_2144));
        float3 _4415 = fast::max(abs(_4409) - float3(0.5), float3(0.0));
        float3 _4418 = _4415 * _4415;
        float3 _4430 = _4418 / float3(fast::max((_4418.x + _4418.y) + _4418.z, 9.9999999392252902907785028219223e-09));
        float3 _4433 = in.m_2178 * _2075._m7.x;
        float3 _4435 = dfdx(in.m_2178);
        float3 _4437 = _4435 * _2075._m7.x;
        float3 _4439 = dfdy(in.m_2178);
        float3 _4441 = _4439 * _2075._m7.x;
        bool _4500 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float2 _11240;
        if (_4500)
        {
            _11240 = _4433.yz;
        }
        else
        {
            _11240 = float2(_4433.z, -_4433.y);
        }
        float2 _4449 = _11240 + _2075._m7.zw;
        bool _4517 = _2075._m7.y > 1.5;
        float2 _11241;
        if (_4517)
        {
            _11241 = _4433.zx;
        }
        else
        {
            _11241 = _4433.xz;
        }
        float2 _4454 = _11241 + _2075._m7.zw;
        float2 _11242;
        if (_4500)
        {
            _11242 = _4433.yx;
        }
        else
        {
            _11242 = float2(_4433.x, -_4433.y);
        }
        float2 _4459 = _11242 + _2075._m7.zw;
        float2 _11243;
        if (_4500)
        {
            _11243 = _4437.yz;
        }
        else
        {
            _11243 = float2(_4437.z, -_4437.y);
        }
        float2 _11244;
        if (_4500)
        {
            _11244 = _4441.yz;
        }
        else
        {
            _11244 = float2(_4441.z, -_4441.y);
        }
        float4 _4470 = float4(_11243, _11244);
        float2 _11245;
        if (_4517)
        {
            _11245 = _4437.zx;
        }
        else
        {
            _11245 = _4437.xz;
        }
        float2 _11246;
        if (_4517)
        {
            _11246 = _4441.zx;
        }
        else
        {
            _11246 = _4441.xz;
        }
        float4 _4481 = float4(_11245, _11246);
        float2 _11247;
        if (_4500)
        {
            _11247 = _4437.yx;
        }
        else
        {
            _11247 = float2(_4437.x, -_4437.y);
        }
        float2 _11248;
        if (_4500)
        {
            _11248 = _4441.yx;
        }
        else
        {
            _11248 = float2(_4441.x, -_4441.y);
        }
        float4 _4492 = float4(_11247, _11248);
        float _4656 = _4430.x;
        float4 _11249;
        if (_4656 > 0.0)
        {
            _11249 = _3158.sample(_1725, _4449, gradient2d(_4470.xy, _4470.zw)) * _4656;
        }
        else
        {
            _11249 = float4(0.0);
        }
        float _4675 = _4430.y;
        float4 _11250;
        if (_4675 > 0.0)
        {
            _11250 = _11249 + (_3158.sample(_1725, _4454, gradient2d(_4481.xy, _4481.zw)) * _4675);
        }
        else
        {
            _11250 = _11249;
        }
        float _4694 = _4430.z;
        float4 _11251;
        if (_4694 > 0.0)
        {
            _11251 = _11250 + (_3158.sample(_1725, _4459, gradient2d(_4492.xy, _4492.zw)) * _4694);
        }
        else
        {
            _11251 = _11250;
        }
        _11422 = _4492;
        _11400 = _4459;
        _11373 = _4481;
        _11353 = _4454;
        _11328 = _4470;
        _11309 = _4449;
        _11290 = _4430;
        _11270 = _4409;
        _11252 = _11251;
    }
    else
    {
        _11422 = _11336;
        _11400 = _11321;
        _11373 = _11336;
        _11353 = _11321;
        _11328 = _11336;
        _11309 = _11321;
        _11290 = _11283;
        _11270 = _11283;
        _11252 = _3158.sample(_1725, _3148);
    }
    if ((_2075._m0.w * _11252.w) < _2075._m6.x)
    {
        discard_fragment();
    }
    float3 _3204 = ((in.m_3167.xyz * _2075._m0.xyz) * _11252.xyz) * in.m_3200.xyz;
    float3 _11255;
    if (_2075._m1.x > 0.5)
    {
        float2 _3219 = floor(in.m_2767.xz * float2(0.5));
        _11255 = _3204 * ((mod(abs(_3219.x + _3219.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11255 = _3204;
    }
    float3 _11591;
    float _12171;
    float2 _12244;
    if (_2075._m3.w > 0.5)
    {
        float3 _4771;
        float2 _4778;
        float _11253;
        do
        {
            float3 _4742 = float4(_2075._m2.w, _2075._m3.w, 0.0, 0.0).xyy;
            float3 _4745 = floor(_4742 * float3(1.52587890625e-05));
            float3 _4750 = _4742 - (_4745 * 65536.0);
            float3 _4753 = floor(_4750 * float3(0.00390625));
            float3 _4761 = _4750 - (_4753 * 256.0);
            _4771 = (float3(_4761.x, _4753.x, _4745.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4778 = float2(_4761.y, _4753.y) * float2(0.0039215688593685626983642578125);
            float _4781 = _4745.y - 128.0;
            float _4787 = floor(_4781 * 0.03125) * 0.3333333432674407958984375;
            float3 _4793 = fast::normalize(in.m_2144);
            float _4797 = dot(_4793, in.m_2149.xyz);
            float _4809 = (_4797 / fast::max(length(in.m_2149.xyz - (_4793 * _4797)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4809) < (-2.0))
            {
                _11253 = 0.0;
                break;
            }
            float3 _4817 = in.m_2178 * (4.0 * exp2(mod(_4781, 32.0) * 0.3333333432674407958984375));
            float3 _4861 = floor(_4817);
            float3 _4864 = _4817 - _4861;
            float3 _4872 = (_4864 * _4864) * (float3(3.0) - (_4864 * 2.0));
            uint3 _4939 = uint3(int3(_4861));
            uint _4952 = (((_4939.x * 1597334677u) ^ (_4939.y * 3812015801u)) ^ (_4939.z * 2798796415u)) * 1597334677u;
            uint3 _4967 = uint3(int3(_4861 + float3(1.0, 0.0, 0.0)));
            uint _4980 = (((_4967.x * 1597334677u) ^ (_4967.y * 3812015801u)) ^ (_4967.z * 2798796415u)) * 1597334677u;
            float _4881 = _4872.x;
            uint3 _4995 = uint3(int3(_4861 + float3(0.0, 1.0, 0.0)));
            uint _5008 = (((_4995.x * 1597334677u) ^ (_4995.y * 3812015801u)) ^ (_4995.z * 2798796415u)) * 1597334677u;
            uint3 _5023 = uint3(int3(_4861 + float3(1.0, 1.0, 0.0)));
            uint _5036 = (((_5023.x * 1597334677u) ^ (_5023.y * 3812015801u)) ^ (_5023.z * 2798796415u)) * 1597334677u;
            float _4897 = _4872.y;
            uint3 _5051 = uint3(int3(_4861 + float3(0.0, 0.0, 1.0)));
            uint _5064 = (((_5051.x * 1597334677u) ^ (_5051.y * 3812015801u)) ^ (_5051.z * 2798796415u)) * 1597334677u;
            uint3 _5079 = uint3(int3(_4861 + float3(1.0, 0.0, 1.0)));
            uint _5092 = (((_5079.x * 1597334677u) ^ (_5079.y * 3812015801u)) ^ (_5079.z * 2798796415u)) * 1597334677u;
            uint3 _5107 = uint3(int3(_4861 + float3(0.0, 1.0, 1.0)));
            uint _5120 = (((_5107.x * 1597334677u) ^ (_5107.y * 3812015801u)) ^ (_5107.z * 2798796415u)) * 1597334677u;
            uint3 _5135 = uint3(int3(_4861 + float3(1.0)));
            uint _5148 = (((_5135.x * 1597334677u) ^ (_5135.y * 3812015801u)) ^ (_5135.z * 2798796415u)) * 1597334677u;
            float3 _4823 = (_4817 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5174 = floor(_4823);
            float3 _5177 = _4823 - _5174;
            float3 _5185 = (_5177 * _5177) * (float3(3.0) - (_5177 * 2.0));
            uint3 _5252 = uint3(int3(_5174));
            uint _5265 = (((_5252.x * 1597334677u) ^ (_5252.y * 3812015801u)) ^ (_5252.z * 2798796415u)) * 1597334677u;
            uint3 _5280 = uint3(int3(_5174 + float3(1.0, 0.0, 0.0)));
            uint _5293 = (((_5280.x * 1597334677u) ^ (_5280.y * 3812015801u)) ^ (_5280.z * 2798796415u)) * 1597334677u;
            float _5194 = _5185.x;
            uint3 _5308 = uint3(int3(_5174 + float3(0.0, 1.0, 0.0)));
            uint _5321 = (((_5308.x * 1597334677u) ^ (_5308.y * 3812015801u)) ^ (_5308.z * 2798796415u)) * 1597334677u;
            uint3 _5336 = uint3(int3(_5174 + float3(1.0, 1.0, 0.0)));
            uint _5349 = (((_5336.x * 1597334677u) ^ (_5336.y * 3812015801u)) ^ (_5336.z * 2798796415u)) * 1597334677u;
            float _5210 = _5185.y;
            uint3 _5364 = uint3(int3(_5174 + float3(0.0, 0.0, 1.0)));
            uint _5377 = (((_5364.x * 1597334677u) ^ (_5364.y * 3812015801u)) ^ (_5364.z * 2798796415u)) * 1597334677u;
            uint3 _5392 = uint3(int3(_5174 + float3(1.0, 0.0, 1.0)));
            uint _5405 = (((_5392.x * 1597334677u) ^ (_5392.y * 3812015801u)) ^ (_5392.z * 2798796415u)) * 1597334677u;
            uint3 _5420 = uint3(int3(_5174 + float3(0.0, 1.0, 1.0)));
            uint _5433 = (((_5420.x * 1597334677u) ^ (_5420.y * 3812015801u)) ^ (_5420.z * 2798796415u)) * 1597334677u;
            uint3 _5448 = uint3(int3(_5174 + float3(1.0)));
            uint _5461 = (((_5448.x * 1597334677u) ^ (_5448.y * 3812015801u)) ^ (_5448.z * 2798796415u)) * 1597334677u;
            float _4828 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4787);
            float _4832 = ((mix(mix(mix(float((_4952 ^ (_4952 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4980 ^ (_4980 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4881), mix(float((_5008 ^ (_5008 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5036 ^ (_5036 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4881), _4897), mix(mix(float((_5064 ^ (_5064 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5092 ^ (_5092 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4881), mix(float((_5120 ^ (_5120 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5148 ^ (_5148 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4881), _4897), _4872.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5265 ^ (_5265 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5293 ^ (_5293 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5194), mix(float((_5321 ^ (_5321 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5349 ^ (_5349 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5194), _5210), mix(mix(float((_5377 ^ (_5377 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5405 ^ (_5405 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5194), mix(float((_5433 ^ (_5433 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5461 ^ (_5461 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5194), _5210), _5185.z) * 0.3499999940395355224609375)) - 0.5;
            _11253 = smoothstep(-_4828, _4828, (_4809 + (-24.450000762939453125)) + (_4832 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4787)));
            break;
        } while(false);
        _12244 = _4778;
        _12171 = _11253;
        _11591 = mix(_11255, (in.m_3167.xyz * _4771) * mix(float3(1.0), _11252.xyz * 2.0, float3(0.5)), float3(_11253));
    }
    else
    {
        _12244 = float2(0.0);
        _12171 = 0.0;
        _11591 = _11255;
    }
    float3 _3261 = fast::normalize(in.m_2144);
    bool _3265 = _2075._m6.w < (-0.5);
    float3 _11259;
    float3 _11267;
    float4 _12055;
    if (_3265)
    {
        float4 _3275 = _3081.sample(_1725, in.m_3134);
        float3 _3285 = in.m_2149.xyz - (_3261 * dot(_3261, in.m_2149.xyz));
        float3 _11258;
        if (dot(_3285, _3285) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3294 = fast::normalize(_3285);
            _11258 = fast::normalize(((_3294 * ((_3275.x * 2.0) - 1.0)) + ((cross(_3261, _3294) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * ((_3275.y * 2.0) - 1.0))) + (_3261 * ((_3275.z * 2.0) - 1.0)));
        }
        else
        {
            _11258 = _3261;
        }
        float3 _11285;
        if (_3152)
        {
            _11285 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * _11258);
        }
        else
        {
            _11285 = _11270;
        }
        _12055 = _3275;
        _11267 = _11285;
        _11259 = _11258;
    }
    else
    {
        _12055 = float4(0.5, 0.5, 1.0, 1.0);
        _11267 = _11270;
        _11259 = _3261;
    }
    bool _3350 = _2075._m6.y > 0.5;
    float3 _11445;
    if (_3350 && _3152)
    {
        bool _5508 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float3 _5511 = sign(_11267 + float3(9.9999999747524270787835121154785e-07));
        float3 _11391;
        if (_11290.x > 0.0)
        {
            bool3 _5517 = bool3(_5508);
            float3 _5518 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5517);
            float3 _5521 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5517);
            float3 _5526 = float3(_5511.x, 0.0, 0.0);
            float4 _5639 = _2542.sample(_1725, _11309, gradient2d(_11328.xy, _11328.zw));
            float3 _11341;
            if (_2075._m6.z > 0.5)
            {
                float2 _11340;
                if (_2075._m6.z > 1.5)
                {
                    _11340 = _5639.xw;
                }
                else
                {
                    _11340 = _5639.xy;
                }
                float2 _5701 = (_11340 * 2.0) - float2(1.0);
                _11341 = float3(_5701, sqrt(fast::clamp(1.0 - dot(_5701, _5701), 0.0, 1.0)));
            }
            else
            {
                _11341 = (_5639.xyz * 2.0) - float3(1.0);
            }
            float2 _5723 = _11341.xy * _2075._m4.z;
            float3 _10957 = _11341;
            _10957.x = _5723.x;
            _10957.y = _5723.y;
            float3 _5651 = float3(dot(_11267, _5518), dot(_11267, _5521), dot(_11267, _5526)) + float3(0.0, 0.0, 1.0);
            float3 _5653 = _10957 * float3(-1.0, -1.0, 1.0);
            float3 _5664 = ((_5651 * dot(_5651, _5653)) / float3(_5651.z)) - _5653;
            _11391 = (((_5518 * _5664.x) + (_5521 * _5664.y)) + (_5526 * _5664.z)) * _11290.x;
        }
        else
        {
            _11391 = float3(0.0);
        }
        float3 _11440;
        if (_11290.y > 0.0)
        {
            bool3 _5542 = bool3(_2075._m7.y > 1.5);
            float3 _5543 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5542);
            float3 _5547 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5542);
            float3 _5552 = float3(0.0, _5511.y, 0.0);
            float4 _5744 = _2542.sample(_1725, _11353, gradient2d(_11373.xy, _11373.zw));
            float3 _11385;
            if (_2075._m6.z > 0.5)
            {
                float2 _11384;
                if (_2075._m6.z > 1.5)
                {
                    _11384 = _5744.xw;
                }
                else
                {
                    _11384 = _5744.xy;
                }
                float2 _5806 = (_11384 * 2.0) - float2(1.0);
                _11385 = float3(_5806, sqrt(fast::clamp(1.0 - dot(_5806, _5806), 0.0, 1.0)));
            }
            else
            {
                _11385 = (_5744.xyz * 2.0) - float3(1.0);
            }
            float2 _5828 = _11385.xy * _2075._m4.z;
            float3 _10968 = _11385;
            _10968.x = _5828.x;
            _10968.y = _5828.y;
            float3 _5756 = float3(dot(_11267, _5543), dot(_11267, _5547), dot(_11267, _5552)) + float3(0.0, 0.0, 1.0);
            float3 _5758 = _10968 * float3(-1.0, -1.0, 1.0);
            float3 _5769 = ((_5756 * dot(_5756, _5758)) / float3(_5756.z)) - _5758;
            _11440 = _11391 + ((((_5543 * _5769.x) + (_5547 * _5769.y)) + (_5552 * _5769.z)) * _11290.y);
        }
        else
        {
            _11440 = _11391;
        }
        float3 _11441;
        if (_11290.z > 0.0)
        {
            bool3 _5567 = bool3(_5508);
            float3 _5568 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5567);
            float3 _5571 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5567);
            float3 _5576 = float3(0.0, 0.0, _5511.z);
            float4 _5849 = _2542.sample(_1725, _11400, gradient2d(_11422.xy, _11422.zw));
            float3 _11434;
            if (_2075._m6.z > 0.5)
            {
                float2 _11433;
                if (_2075._m6.z > 1.5)
                {
                    _11433 = _5849.xw;
                }
                else
                {
                    _11433 = _5849.xy;
                }
                float2 _5911 = (_11433 * 2.0) - float2(1.0);
                _11434 = float3(_5911, sqrt(fast::clamp(1.0 - dot(_5911, _5911), 0.0, 1.0)));
            }
            else
            {
                _11434 = (_5849.xyz * 2.0) - float3(1.0);
            }
            float2 _5933 = _11434.xy * _2075._m4.z;
            float3 _10979 = _11434;
            _10979.x = _5933.x;
            _10979.y = _5933.y;
            float3 _5861 = float3(dot(_11267, _5568), dot(_11267, _5571), dot(_11267, _5576)) + float3(0.0, 0.0, 1.0);
            float3 _5863 = _10979 * float3(-1.0, -1.0, 1.0);
            float3 _5874 = ((_5861 * dot(_5861, _5863)) / float3(_5861.z)) - _5863;
            _11441 = _11440 + ((((_5568 * _5874.x) + (_5571 * _5874.y)) + (_5576 * _5874.z)) * _11290.z);
        }
        else
        {
            _11441 = _11440;
        }
        float3 _5597 = cross(in.m_2285, in.m_2287);
        _11445 = fast::normalize((float3x3(cross(in.m_2287, in.m_2289), cross(in.m_2289, in.m_2285), _5597) * _11441) * ((dot(_5597, in.m_2289) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11446;
        if (_3350)
        {
            float3 _3371 = in.m_2149.xyz - (_11259 * dot(_11259, in.m_2149.xyz));
            float3 _11447;
            if (dot(_3371, _3371) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3379 = fast::normalize(_3371);
                float4 _3394 = _2542.sample(_1725, _3148);
                float3 _11262;
                if (_2075._m6.z > 0.5)
                {
                    float2 _11261;
                    if (_2075._m6.z > 1.5)
                    {
                        _11261 = _3394.xw;
                    }
                    else
                    {
                        _11261 = _3394.xy;
                    }
                    float2 _3415 = (_11261 * 2.0) - float2(1.0);
                    _11262 = float3(_3415, sqrt(fast::clamp(1.0 - dot(_3415, _3415), 0.0, 1.0)));
                }
                else
                {
                    _11262 = (_3394.xyz * 2.0) - float3(1.0);
                }
                float2 _3437 = _11262.xy * _2075._m4.z;
                _11447 = fast::normalize(((_3379 * _3437.x) + ((cross(_11259, _3379) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * _3437.y)) + (_11259 * _11262.z));
            }
            else
            {
                _11447 = _11259;
            }
            _11446 = _11447;
        }
        else
        {
            _11446 = _11259;
        }
        _11445 = _11446;
    }
    bool _3460 = _2075._m5.w > 0.5;
    float _11442;
    if (_3460)
    {
        _11442 = fast::clamp(_2075._m1.z, 0.0, 1.0);
    }
    else
    {
        _11442 = 0.0;
    }
    bool _3478;
    if (_3460)
    {
        _3478 = !gl_FrontFacing;
    }
    else
    {
        _3478 = _3460;
    }
    float3 _12329;
    if (_3478 && (_11442 <= 0.0))
    {
        _12329 = -_11445;
    }
    else
    {
        _12329 = _11445;
    }
    float3 _3490 = fast::normalize(_260._m4.xyz);
    float3 _3496 = _260._m6.xyz - in.m_2767;
    float3 _3497 = fast::normalize(_3496);
    float3 _3502 = fast::normalize(_3490 + _3497);
    float3 _3508 = _3261 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3513 = in.m_3510.x > 0.5;
    float3 _12310;
    float _12390;
    if ((_260._m5.w > 0.5) && _3513)
    {
        float _5975;
        float _11525;
        float3 _11526;
        do
        {
            int _5967 = int(_260._m21.x);
            _5975 = dot(_260._m20.xyz, in.m_2767) + _260._m20.w;
            int _11448;
            _11448 = 0;
            for (;;)
            {
                bool _5981 = _11448 < (_5967 - 1);
                bool _5989;
                if (_5981)
                {
                    _5989 = _5975 > _260._m16[_11448];
                }
                else
                {
                    _5989 = _5981;
                }
                if (_5989)
                {
                    _11448++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5975 > _260._m16[_11448])
            {
                _11526 = float3(1.0);
                _11525 = 1.0;
                break;
            }
            float _6110;
            bool _6111;
            float _6007 = dot(_3508, _3490);
            float _6013 = sqrt(fast::max(1.0 - (_6007 * _6007), 0.0));
            float _11450;
            do
            {
                _6110 = _260._m25.z;
                _6111 = _6110 <= 0.0;
                if (_6111)
                {
                    _11450 = _260._m22.z;
                    break;
                }
                _11450 = fast::max(_260._m25.w * (length(float3(_260._m14[_11448][0].x, _260._m14[_11448][1].x, _260._m14[_11448][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11468;
            do
            {
                float4 _6168 = _260._m14[_11448] * float4(in.m_2767 + (_3508 * (_260._m18[_11448] * (1.0 + (_11450 * _6013)))), 1.0);
                float _6171 = _6168.x;
                bool _6172 = _6171 < 0.0;
                bool _6179;
                if (!_6172)
                {
                    _6179 = _6171 > 1.0;
                }
                else
                {
                    _6179 = _6172;
                }
                bool _6186;
                if (!_6179)
                {
                    _6186 = _6168.y < 0.0;
                }
                else
                {
                    _6186 = _6179;
                }
                bool _6193;
                if (!_6186)
                {
                    _6193 = _6168.y > 1.0;
                }
                else
                {
                    _6193 = _6186;
                }
                if (_6193)
                {
                    _11468 = 1.0;
                    break;
                }
                float2 _6206 = float2(float(_11448 & 1), float(_11448 >> 1)) * _260._m23.xy;
                float _6213 = fast::min(_6168.z, 1.0) - _260._m19[_11448];
                float2 _6236 = _6206 + (_6168.xy * _260._m23.xy);
                float2 _6249 = _260._m22.xy * 0.5;
                float4 _6262 = float4(_6206 + _6249, (_6206 + _260._m23.xy) - _6249);
                float _11466;
                do
                {
                    int _6279 = int(_6110);
                    if (_6279 > 0)
                    {
                        float2 _6313 = _260._m22.xy * _11450;
                        float _6315 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6323 = 1.0 / float(_6279);
                        float _11464;
                        float _11465;
                        float2 _11467;
                        _11467 = float2(cos(_6315), sin(_6315));
                        _11465 = 0.0;
                        _11464 = 0.0;
                        for (int _11463 = 0; _11463 < _6279; )
                        {
                            float _6334 = (float(_11463) + 0.5) * _6323;
                            float _6341 = 1.0 - (0.5 * _6334);
                            float2 _6351 = fast::clamp(_6236 + ((_11467 * sqrt(_6334)) * _6313), _6262.xy, _6262.zw);
                            _11467 = float2((_11467.x * (-0.7373688220977783203125)) - (_11467.y * 0.675490319728851318359375), (_11467.x * 0.675490319728851318359375) + (_11467.y * (-0.7373688220977783203125)));
                            _11465 += _6341;
                            _11464 += (_6341 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6351, _6213).xy, _6213));
                            _11463++;
                            continue;
                        }
                        _11466 = _11464 / _11465;
                        break;
                    }
                    float _11462;
                    do
                    {
                        int _6427 = int(_260._m22.z);
                        if (_6427 <= 0)
                        {
                            _11462 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6236, _6262.xy, _6262.zw), _6213).xy, _6213);
                            break;
                        }
                        float2 _6450 = (_6236 / _260._m22.xy) + float2(0.5);
                        float2 _6451 = floor(_6450);
                        float2 _6456 = _6450 - _6451;
                        float2 _6459 = _6451 - float2(0.5);
                        bool _6463 = _6427 == 1;
                        spvUnsafeArray<float2, 3> _6411;
                        spvUnsafeArray<float2, 3> _6412;
                        if (_6463)
                        {
                            float2 _6466 = _6456 * 2.0;
                            _6411[0] = float2(3.0) - _6466;
                            _6411[1] = float2(1.0) + _6466;
                            _6412[0] = ((float2(2.0) - _6456) / _6411[0]) - float2(1.0);
                            _6412[1] = (_6456 / _6411[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6493 = _6456 * 3.0;
                            _6411[0] = float2(4.0) - _6493;
                            _6411[1] = float2(7.0);
                            _6411[2] = float2(1.0) + _6493;
                            _6412[0] = ((float2(3.0) - (_6456 * 2.0)) / _6411[0]) - float2(2.0);
                            _6412[1] = (float2(3.0) + _6456) / _6411[1];
                            _6412[2] = (_6456 / _6411[2]) + float2(2.0);
                        }
                        int _13078 = _6463 ? 2 : 3;
                        int _11452;
                        float _11455;
                        _11455 = 0.0;
                        _11452 = 0;
                        float _11461;
                        for (; _11452 < _13078; _11455 = _11461, _11452++)
                        {
                            _11461 = _11455;
                            for (int _11458 = 0; _11458 < _13078; )
                            {
                                float2 _6555 = fast::clamp(_260._m22.xy * (_6459 + float2(_6412[_11458].x, _6412[_11452].y)), _6262.xy, _6262.zw);
                                _11461 += ((_6411[_11458].x * _6411[_11452].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6555, _6213).xy, _6213));
                                _11458++;
                                continue;
                            }
                        }
                        _11462 = _11455 * (_6463 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11466 = _11462;
                    break;
                } while(false);
                _11468 = _11466;
                break;
            } while(false);
            float3 _11520;
            float _11523;
            if (_5975 > _260._m17[_11448])
            {
                float _6049 = (_5975 - _260._m17[_11448]) / (_260._m16[_11448] - _260._m17[_11448]);
                int _6051 = _11448 + 1;
                float3 _11521;
                float _11524;
                if (_6051 < _5967)
                {
                    float _11479;
                    do
                    {
                        if (_6111)
                        {
                            _11479 = _260._m22.z;
                            break;
                        }
                        _11479 = fast::max(_260._m25.w * (length(float3(_260._m14[_6051][0].x, _260._m14[_6051][1].x, _260._m14[_6051][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11498;
                    do
                    {
                        float4 _6654 = _260._m14[_6051] * float4(in.m_2767 + (_3508 * (_260._m18[_6051] * (1.0 + (_11479 * _6013)))), 1.0);
                        float _6657 = _6654.x;
                        bool _6658 = _6657 < 0.0;
                        bool _6665;
                        if (!_6658)
                        {
                            _6665 = _6657 > 1.0;
                        }
                        else
                        {
                            _6665 = _6658;
                        }
                        bool _6672;
                        if (!_6665)
                        {
                            _6672 = _6654.y < 0.0;
                        }
                        else
                        {
                            _6672 = _6665;
                        }
                        bool _6679;
                        if (!_6672)
                        {
                            _6679 = _6654.y > 1.0;
                        }
                        else
                        {
                            _6679 = _6672;
                        }
                        if (_6679)
                        {
                            _11498 = 1.0;
                            break;
                        }
                        float2 _6692 = float2(float(_6051 & 1), float(_6051 >> 1)) * _260._m23.xy;
                        float _6699 = fast::min(_6654.z, 1.0) - _260._m19[_6051];
                        float2 _6722 = _6692 + (_6654.xy * _260._m23.xy);
                        float2 _6735 = _260._m22.xy * 0.5;
                        float4 _6748 = float4(_6692 + _6735, (_6692 + _260._m23.xy) - _6735);
                        float _11496;
                        do
                        {
                            int _6765 = int(_6110);
                            if (_6765 > 0)
                            {
                                float2 _6799 = _260._m22.xy * _11479;
                                float _6801 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6809 = 1.0 / float(_6765);
                                float _11494;
                                float _11495;
                                float2 _11497;
                                _11497 = float2(cos(_6801), sin(_6801));
                                _11495 = 0.0;
                                _11494 = 0.0;
                                for (int _11493 = 0; _11493 < _6765; )
                                {
                                    float _6820 = (float(_11493) + 0.5) * _6809;
                                    float _6827 = 1.0 - (0.5 * _6820);
                                    float2 _6837 = fast::clamp(_6722 + ((_11497 * sqrt(_6820)) * _6799), _6748.xy, _6748.zw);
                                    _11497 = float2((_11497.x * (-0.7373688220977783203125)) - (_11497.y * 0.675490319728851318359375), (_11497.x * 0.675490319728851318359375) + (_11497.y * (-0.7373688220977783203125)));
                                    _11495 += _6827;
                                    _11494 += (_6827 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6837, _6699).xy, _6699));
                                    _11493++;
                                    continue;
                                }
                                _11496 = _11494 / _11495;
                                break;
                            }
                            float _11492;
                            do
                            {
                                int _6913 = int(_260._m22.z);
                                if (_6913 <= 0)
                                {
                                    _11492 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6722, _6748.xy, _6748.zw), _6699).xy, _6699);
                                    break;
                                }
                                float2 _6936 = (_6722 / _260._m22.xy) + float2(0.5);
                                float2 _6937 = floor(_6936);
                                float2 _6942 = _6936 - _6937;
                                float2 _6945 = _6937 - float2(0.5);
                                bool _6949 = _6913 == 1;
                                spvUnsafeArray<float2, 3> _6897;
                                spvUnsafeArray<float2, 3> _6898;
                                if (_6949)
                                {
                                    float2 _6952 = _6942 * 2.0;
                                    _6897[0] = float2(3.0) - _6952;
                                    _6897[1] = float2(1.0) + _6952;
                                    _6898[0] = ((float2(2.0) - _6942) / _6897[0]) - float2(1.0);
                                    _6898[1] = (_6942 / _6897[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6979 = _6942 * 3.0;
                                    _6897[0] = float2(4.0) - _6979;
                                    _6897[1] = float2(7.0);
                                    _6897[2] = float2(1.0) + _6979;
                                    _6898[0] = ((float2(3.0) - (_6942 * 2.0)) / _6897[0]) - float2(2.0);
                                    _6898[1] = (float2(3.0) + _6942) / _6897[1];
                                    _6898[2] = (_6942 / _6897[2]) + float2(2.0);
                                }
                                int _13080 = _6949 ? 2 : 3;
                                int _11482;
                                float _11485;
                                _11485 = 0.0;
                                _11482 = 0;
                                float _11491;
                                for (; _11482 < _13080; _11485 = _11491, _11482++)
                                {
                                    _11491 = _11485;
                                    for (int _11488 = 0; _11488 < _13080; )
                                    {
                                        float2 _7041 = fast::clamp(_260._m22.xy * (_6945 + float2(_6898[_11488].x, _6898[_11482].y)), _6748.xy, _6748.zw);
                                        _11491 += ((_6897[_11488].x * _6897[_11482].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7041, _6699).xy, _6699));
                                        _11488++;
                                        continue;
                                    }
                                }
                                _11492 = _11485 * (_6949 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11496 = _11492;
                            break;
                        } while(false);
                        _11498 = _11496;
                        break;
                    } while(false);
                    _11524 = mix(_11468, _11498, _6049);
                    _11521 = mix(_864[_11448], _864[_6051], float3(_6049));
                }
                else
                {
                    _11524 = mix(_11468, 1.0, _6049);
                    _11521 = _864[_11448];
                }
                _11523 = _11524;
                _11520 = _11521;
            }
            else
            {
                _11523 = _11468;
                _11520 = _864[_11448];
            }
            _11526 = select(float3(1.0), _11520, bool3(_260._m22.w > 0.5));
            _11525 = _11523;
            break;
        } while(false);
        float _12391;
        if (_11525 > 0.0)
        {
            float _11571;
            do
            {
                float _7098 = smoothstep(0.0, 0.100000001490116119384765625, dot(_3508, _3490));
                if ((_260._m21.y < 0.5) || (_7098 <= 0.0))
                {
                    _11571 = 1.0;
                    break;
                }
                int _7109 = int(_260._m24.w);
                int2 _7112 = int2(gl_FragCoord.xy);
                float2 _7119 = float2(_7112) / float2(float(1 << _7109));
                int2 _7123 = _7112 >> int2(_7109);
                int _7126 = int(_260._m21.y);
                float _7137 = (0.00999999977648258209228515625 * _5975) + 0.00200000009499490261077880859375;
                float _11555;
                float _11556;
                _11556 = 0.0;
                _11555 = 0.0;
                float _11562;
                float _11566;
                for (int _11554 = -1; _11554 <= 1; _11556 = _11562, _11555 = _11566, _11554++)
                {
                    _11566 = _11555;
                    _11562 = _11556;
                    float _13007;
                    float _13008;
                    for (int _11557 = -1; _11557 <= 1; _11566 = _13008, _11562 = _13007, _11557++)
                    {
                        int2 _7152 = _7123 + int2(_11557, _11554);
                        int _7154 = _7152.x;
                        bool _7155 = _7154 < 0;
                        bool _7162;
                        if (!_7155)
                        {
                            _7162 = _7152.y < 0;
                        }
                        else
                        {
                            _7162 = _7155;
                        }
                        bool _7170;
                        if (!_7162)
                        {
                            _7170 = _7154 >= _7126;
                        }
                        else
                        {
                            _7170 = _7162;
                        }
                        if (_7170)
                        {
                            _13008 = _11566;
                            _13007 = _11562;
                            continue;
                        }
                        float2 _7179 = fast::max(float2(1.5) - abs(_7119 - float2(_7152)), float2(0.0));
                        float _7184 = _7179.x * _7179.y;
                        int _7191 = (_7152.y * _7126) + _7154;
                        bool _7195 = _7184 <= 0.0;
                        bool _7207;
                        if (!_7195)
                        {
                            _7207 = abs(as_type<float>(_1379._m0[_7191] & 4294967040u) - _5975) > _7137;
                        }
                        else
                        {
                            _7207 = _7195;
                        }
                        if (_7207)
                        {
                            _13008 = _11566;
                            _13007 = _11562;
                            continue;
                        }
                        _13008 = _11566 + _7184;
                        _13007 = _11562 + (_7184 * float(_1379._m0[_7191] & 255u));
                    }
                }
                if (_11555 <= 0.0)
                {
                    _11571 = 1.0;
                    break;
                }
                _11571 = mix(1.0, _11556 / (255.0 * _11555), _7098);
                break;
            } while(false);
            _12391 = _11525 * _11571;
        }
        else
        {
            _12391 = _11525;
        }
        _12390 = _12391;
        _12310 = _11591 * _11526;
    }
    else
    {
        _12390 = 1.0;
        _12310 = _11591;
    }
    float3 _3552 = _260._m5.xyz * _260._m4.w;
    bool _3556 = _2075._m6.w > 0.5;
    float _12002;
    if (_3556)
    {
        _12002 = 1.0;
    }
    else
    {
        float4 _12001;
        if (_3152)
        {
            float4 _11897;
            if (_11290.x > 0.0)
            {
                _11897 = _3081.sample(_1725, _11309, gradient2d(_11328.xy, _11328.zw)) * _11290.x;
            }
            else
            {
                _11897 = float4(0.0);
            }
            float4 _11999;
            if (_11290.y > 0.0)
            {
                _11999 = _11897 + (_3081.sample(_1725, _11353, gradient2d(_11373.xy, _11373.zw)) * _11290.y);
            }
            else
            {
                _11999 = _11897;
            }
            float4 _12000;
            if (_11290.z > 0.0)
            {
                _12000 = _11999 + (_3081.sample(_1725, _11400, gradient2d(_11422.xy, _11422.zw)) * _11290.z);
            }
            else
            {
                _12000 = _11999;
            }
            _12001 = _12000;
        }
        else
        {
            _12001 = _3081.sample(_1725, _3148);
        }
        _12002 = 1.0 + (_2075._m4.w * (_12001.x - 1.0));
    }
    float _12108;
    if (_3265)
    {
        float4 _12041;
        if (_3152)
        {
            float4 _12027;
            if (_11290.x > 0.0)
            {
                _12027 = _3589.sample(_1725, _11309, gradient2d(_11328.xy, _11328.zw)) * _11290.x;
            }
            else
            {
                _12027 = float4(0.0);
            }
            float4 _12039;
            if (_11290.y > 0.0)
            {
                _12039 = _12027 + (_3589.sample(_1725, _11353, gradient2d(_11373.xy, _11373.zw)) * _11290.y);
            }
            else
            {
                _12039 = _12027;
            }
            float4 _12040;
            if (_11290.z > 0.0)
            {
                _12040 = _12039 + (_3589.sample(_1725, _11400, gradient2d(_11422.xy, _11422.zw)) * _11290.z);
            }
            else
            {
                _12040 = _12039;
            }
            _12041 = _12040;
        }
        else
        {
            _12041 = _3589.sample(_1725, _3148);
        }
        _12108 = (1.0 + (_2075._m4.w * (_12041.x - 1.0))) * _12055.w;
    }
    else
    {
        _12108 = _12002;
    }
    float _3608 = abs(in.m_2149.w);
    float _12493;
    if (_3608 > 0.0)
    {
        _12493 = _12108 * fast::min(_3608, 1.0);
    }
    else
    {
        _12493 = _12108;
    }
    float3 _12681;
    if (!_3460)
    {
        float _3624 = dot(_12329, _3490);
        float3 _12673;
        if (_260._m29.x > 0.5)
        {
            float _7420 = (_260._m29.z * _12329.x) - (_260._m29.w * _12329.z);
            float _7433 = (_260._m29.w * _12329.x) + (_260._m29.z * _12329.z);
            float _7451 = 1.09254801273345947265625 * _7420;
            spvUnsafeArray<float, 9> _10856 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12329.y, 0.48860299587249755859375 * _7433, 0.48860299587249755859375 * _7420, _7451 * _12329.y, (1.09254801273345947265625 * _12329.y) * _7433, 0.3153919875621795654296875 * (((3.0 * _7433) * _7433) - 1.0), _7451 * _7433, 0.546274006366729736328125 * ((_7420 * _7420) - (_12329.y * _12329.y)) });
            spvUnsafeArray<float, 9> _7365 = _10856;
            float3 _12672;
            _12672 = float3(0.0);
            for (int _12671 = 0; _12671 < 9; )
            {
                _12672 += (_1723.read(uint2((int2(496, 256) + int2(_12671, 0))), 0).xyz * _7365[_12671]);
                _12671++;
                continue;
            }
            _12673 = fast::max(_12672, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12673 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12329.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3674 = (_12310 * ((_12673 * _12493) + ((_3552 * fast::max(_3624, 0.0)) * _12390))) + ((_3552 * ((powr(fast::max(dot(_12329, _3502), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3624))) * _12390);
        float3 _12682;
        if (_260._m13.w > 0.5)
        {
            float2 _7536 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7564 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7536.y) * _260._m13.x) + _7536.x);
            uint _7566 = _7564 >> uint(2);
            uint _7568 = _7564 & 3u;
            uint _7572 = _2896._m0[_7566][_7568] & 65535u;
            uint _7574 = _2896._m0[_7566][_7568] >> uint(16);
            float3 _12683;
            _12683 = _3674;
            float3 _3755;
            spvUnsafeArray<float2, 3> _8138;
            spvUnsafeArray<float2, 3> _8139;
            spvUnsafeArray<float2, 3> _8501;
            spvUnsafeArray<float2, 3> _8502;
            for (uint _12680 = _7572; _12680 < (_7572 + _7574); _12683 = _3755, _12680++)
            {
                uint _7580 = _12680 / 3u;
                uint _7593 = (_2917._m0[_7580 >> uint(2)][_7580 & 3u] >> ((_12680 - (_7580 * 3u)) * 10u)) & 1023u;
                float3 _7610 = _2760._m0[_7593].xyz - in.m_2767;
                float _7613 = dot(_7610, _7610);
                float _7617 = _7613 * _2760._m0[_7593].w;
                float _7622 = fast::clamp(1.0 - (_7617 * _7617), 0.0, 1.0);
                float3 _7627 = _7610 * rsqrt(fast::max(_7613, 9.9999999392252902907785028219223e-09));
                float _7645 = fast::clamp((dot(-_7627, _2802._m0[_7593].xyz) * _2794._m0[_7593].w) + _2802._m0[_7593].w, 0.0, 1.0);
                float3 _7658 = _2794._m0[_7593].xyz * ((((_7622 * _7622) * _7645) * _7645) / fast::max(_7613, 9.9999997473787516355514526367188e-05));
                float3 _12958;
                if (_3513)
                {
                    float _12892;
                    do
                    {
                        uint _7696 = uint(_260._m21.z);
                        if (_7593 < _7696)
                        {
                            float _7718 = _260._m26[_7593].z * fast::max((_260._m15[_7593] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _7742 = _260._m15[_7593] * float4((in.m_2767 + (_3508 * (_7718 * _260._m25.x))) + (_7627 * (_7718 * _260._m25.y)), 1.0);
                            float _7744 = _7742.w;
                            if (_7744 <= 0.0)
                            {
                                _12892 = 1.0;
                                break;
                            }
                            float3 _7753 = _7742.xyz / float3(_7744);
                            float _7755 = _7753.x;
                            bool _7756 = _7755 < 0.0;
                            bool _7763;
                            if (!_7756)
                            {
                                _7763 = _7755 > 1.0;
                            }
                            else
                            {
                                _7763 = _7756;
                            }
                            bool _7770;
                            if (!_7763)
                            {
                                _7770 = _7753.y < 0.0;
                            }
                            else
                            {
                                _7770 = _7763;
                            }
                            bool _7777;
                            if (!_7770)
                            {
                                _7777 = _7753.y > 1.0;
                            }
                            else
                            {
                                _7777 = _7770;
                            }
                            bool _7784;
                            if (!_7777)
                            {
                                _7784 = _7753.z > 1.0;
                            }
                            else
                            {
                                _7784 = _7777;
                            }
                            if (_7784)
                            {
                                _12892 = 1.0;
                                break;
                            }
                            float _7790 = _7753.z;
                            float2 _7963 = _260._m26[_7593].xy + (_7753.xy * _260._m23.zw);
                            float2 _7976 = _260._m22.xy * 0.5;
                            float4 _7989 = float4(_260._m26[_7593].xy + _7976, (_260._m26[_7593].xy + _260._m23.zw) - _7976);
                            float _12890;
                            do
                            {
                                int _8006 = int(_260._m25.z);
                                if (_8006 > 0)
                                {
                                    float2 _8040 = _260._m22.xy * _260._m25.w;
                                    float _8042 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8050 = 1.0 / float(_8006);
                                    float _12888;
                                    float _12889;
                                    float2 _12891;
                                    _12891 = float2(cos(_8042), sin(_8042));
                                    _12889 = 0.0;
                                    _12888 = 0.0;
                                    for (int _12887 = 0; _12887 < _8006; )
                                    {
                                        float _8061 = (float(_12887) + 0.5) * _8050;
                                        float2 _8065 = _12891 * sqrt(_8061);
                                        float _8068 = 1.0 - (0.5 * _8061);
                                        _12891 = float2((_12891.x * (-0.7373688220977783203125)) - (_12891.y * 0.675490319728851318359375), (_12891.x * 0.675490319728851318359375) + (_12891.y * (-0.7373688220977783203125)));
                                        _12889 += _8068;
                                        _12888 += (_8068 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7963 + (_8065 * _8040), _7989.xy, _7989.zw), _7790).xy, _7790));
                                        _12887++;
                                        continue;
                                    }
                                    _12890 = _12888 / _12889;
                                    break;
                                }
                                float _12886;
                                do
                                {
                                    int _8154 = int(_260._m22.z);
                                    if (_8154 <= 0)
                                    {
                                        float2 _8164 = fast::clamp(_7963, _7989.xy, _7989.zw);
                                        _12886 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8164, _7790).xy, _7790);
                                        break;
                                    }
                                    float2 _8177 = (_7963 / _260._m22.xy) + float2(0.5);
                                    float2 _8178 = floor(_8177);
                                    float2 _8183 = _8177 - _8178;
                                    float2 _8186 = _8178 - float2(0.5);
                                    bool _8190 = _8154 == 1;
                                    if (_8190)
                                    {
                                        float2 _8193 = _8183 * 2.0;
                                        _8138[0] = float2(3.0) - _8193;
                                        _8138[1] = float2(1.0) + _8193;
                                        _8139[0] = ((float2(2.0) - _8183) / _8138[0]) - float2(1.0);
                                        _8139[1] = (_8183 / _8138[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8220 = _8183 * 3.0;
                                        _8138[0] = float2(4.0) - _8220;
                                        _8138[1] = float2(7.0);
                                        _8138[2] = float2(1.0) + _8220;
                                        _8139[0] = ((float2(3.0) - (_8183 * 2.0)) / _8138[0]) - float2(2.0);
                                        _8139[1] = (float2(3.0) + _8183) / _8138[1];
                                        _8139[2] = (_8183 / _8138[2]) + float2(2.0);
                                    }
                                    int _13084 = _8190 ? 2 : 3;
                                    int _12876;
                                    float _12879;
                                    _12879 = 0.0;
                                    _12876 = 0;
                                    float _12885;
                                    for (; _12876 < _13084; _12879 = _12885, _12876++)
                                    {
                                        _12885 = _12879;
                                        for (int _12882 = 0; _12882 < _13084; )
                                        {
                                            _12885 += ((_8138[_12882].x * _8138[_12876].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8186 + float2(_8139[_12882].x, _8139[_12876].y)), _7989.xy, _7989.zw), _7790).xy, _7790));
                                            _12882++;
                                            continue;
                                        }
                                    }
                                    _12886 = _12879 * (_8190 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12890 = _12886;
                                break;
                            } while(false);
                            _12892 = _12890;
                            break;
                        }
                        uint _7802 = _7593 - _7696;
                        if (_7802 >= uint(_260._m21.w))
                        {
                            _12892 = 1.0;
                            break;
                        }
                        float _7823 = _260._m27[_7802].w * length(in.m_2767 - _260._m27[_7802].xyz);
                        float3 _7841 = ((in.m_2767 + (_3508 * (_7823 * _260._m25.x))) + (_7627 * (_7823 * _260._m25.y))) - _260._m27[_7802].xyz;
                        float3 _7843 = abs(_7841);
                        float _7845 = _7843.x;
                        float _7847 = _7843.y;
                        bool _7848 = _7845 >= _7847;
                        bool _7856;
                        if (_7848)
                        {
                            _7856 = _7845 >= _7843.z;
                        }
                        else
                        {
                            _7856 = _7848;
                        }
                        float _12856;
                        int _12858;
                        if (_7856)
                        {
                            _12858 = (_7841.x > 0.0) ? 0 : 1;
                            _12856 = _7845;
                        }
                        else
                        {
                            float _7868 = _7843.z;
                            bool _7869 = _7847 >= _7868;
                            int _12859;
                            if (_7869)
                            {
                                _12859 = (_7841.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12859 = (_7841.z > 0.0) ? 4 : 5;
                            }
                            _12858 = _12859;
                            _12856 = _7869 ? _7847 : _7868;
                        }
                        if (_12856 <= 0.0)
                        {
                            _12892 = 1.0;
                            break;
                        }
                        float2 _7906 = float2(dot(_7841, _1181[_12858]), dot(_7841, _1190[_12858])) / float2(_12856 * _260._m24.z);
                        float _7913 = _260._m28[_7802].z + (_260._m28[_7802].w / _12856);
                        if (_7913 > 1.0)
                        {
                            _12892 = 1.0;
                            break;
                        }
                        float2 _7931 = _260._m28[_7802].xy + (float2(float(spvSMod(_12858, 3)), float(_12858 / 3)) * _260._m24.xy);
                        float2 _8326 = _7931 + (float2(0.5 + (0.5 * _7906.x), 0.5 - (0.5 * _7906.y)) * _260._m24.xy);
                        float2 _8339 = _260._m22.xy * 0.5;
                        float4 _8352 = float4(_7931 + _8339, (_7931 + _260._m24.xy) - _8339);
                        float _12874;
                        do
                        {
                            int _8369 = int(_260._m25.z);
                            if (_8369 > 0)
                            {
                                float2 _8403 = _260._m22.xy * _260._m25.w;
                                float _8405 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8413 = 1.0 / float(_8369);
                                float _12872;
                                float _12873;
                                float2 _12875;
                                _12875 = float2(cos(_8405), sin(_8405));
                                _12873 = 0.0;
                                _12872 = 0.0;
                                for (int _12871 = 0; _12871 < _8369; )
                                {
                                    float _8424 = (float(_12871) + 0.5) * _8413;
                                    float2 _8428 = _12875 * sqrt(_8424);
                                    float _8431 = 1.0 - (0.5 * _8424);
                                    _12875 = float2((_12875.x * (-0.7373688220977783203125)) - (_12875.y * 0.675490319728851318359375), (_12875.x * 0.675490319728851318359375) + (_12875.y * (-0.7373688220977783203125)));
                                    _12873 += _8431;
                                    _12872 += (_8431 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8326 + (_8428 * _8403), _8352.xy, _8352.zw), _7913).xy, _7913));
                                    _12871++;
                                    continue;
                                }
                                _12874 = _12872 / _12873;
                                break;
                            }
                            float _12870;
                            do
                            {
                                int _8517 = int(_260._m22.z);
                                if (_8517 <= 0)
                                {
                                    _12870 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8326, _8352.xy, _8352.zw), _7913).xy, _7913);
                                    break;
                                }
                                float2 _8540 = (_8326 / _260._m22.xy) + float2(0.5);
                                float2 _8541 = floor(_8540);
                                float2 _8546 = _8540 - _8541;
                                float2 _8549 = _8541 - float2(0.5);
                                bool _8553 = _8517 == 1;
                                if (_8553)
                                {
                                    float2 _8556 = _8546 * 2.0;
                                    _8501[0] = float2(3.0) - _8556;
                                    _8501[1] = float2(1.0) + _8556;
                                    _8502[0] = ((float2(2.0) - _8546) / _8501[0]) - float2(1.0);
                                    _8502[1] = (_8546 / _8501[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8583 = _8546 * 3.0;
                                    _8501[0] = float2(4.0) - _8583;
                                    _8501[1] = float2(7.0);
                                    _8501[2] = float2(1.0) + _8583;
                                    _8502[0] = ((float2(3.0) - (_8546 * 2.0)) / _8501[0]) - float2(2.0);
                                    _8502[1] = (float2(3.0) + _8546) / _8501[1];
                                    _8502[2] = (_8546 / _8501[2]) + float2(2.0);
                                }
                                int _13087 = _8553 ? 2 : 3;
                                int _12860;
                                float _12863;
                                _12863 = 0.0;
                                _12860 = 0;
                                float _12869;
                                for (; _12860 < _13087; _12863 = _12869, _12860++)
                                {
                                    _12869 = _12863;
                                    for (int _12866 = 0; _12866 < _13087; )
                                    {
                                        _12869 += ((_8501[_12866].x * _8501[_12860].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8549 + float2(_8502[_12866].x, _8502[_12860].y)), _8352.xy, _8352.zw), _7913).xy, _7913));
                                        _12866++;
                                        continue;
                                    }
                                }
                                _12870 = _12863 * (_8553 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12874 = _12870;
                            break;
                        } while(false);
                        _12892 = _12874;
                        break;
                    } while(false);
                    _12958 = _7658 * _12892;
                }
                else
                {
                    _12958 = _7658;
                }
                float _3726 = dot(_12329, _7627);
                _3755 = _12683 + (((_12310 * fast::max(_3726, 0.0)) * _12958) + (_12958 * ((powr(fast::max(dot(_12329, fast::normalize(_7627 + _3497)), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3726))));
            }
            _12682 = _12683;
        }
        else
        {
            _12682 = _3674;
        }
        _12681 = _12682;
    }
    else
    {
        float4 _12154;
        if (_3152)
        {
            float4 _12138;
            if (_11290.x > 0.0)
            {
                _12138 = _3589.sample(_1725, _11309, gradient2d(_11328.xy, _11328.zw)) * _11290.x;
            }
            else
            {
                _12138 = float4(0.0);
            }
            float4 _12152;
            if (_11290.y > 0.0)
            {
                _12152 = _12138 + (_3589.sample(_1725, _11353, gradient2d(_11373.xy, _11373.zw)) * _11290.y);
            }
            else
            {
                _12152 = _12138;
            }
            float4 _12153;
            if (_11290.z > 0.0)
            {
                _12153 = _12152 + (_3589.sample(_1725, _11400, gradient2d(_11422.xy, _11422.zw)) * _11290.z);
            }
            else
            {
                _12153 = _12152;
            }
            _12154 = _12153;
        }
        else
        {
            _12154 = _3589.sample(_1725, _3148);
        }
        float _3782 = fast::clamp((_2075._m4.x * _12154.z) * in.m_3778.y, 0.0, 1.0);
        float _3793 = fast::clamp((_2075._m4.y * _12154.y) * in.m_3778.x, 0.04500000178813934326171875, 1.0);
        float _12301;
        float _12319;
        if (_12171 > 0.0)
        {
            _12319 = mix(_3782, _12244.y, _12171);
            _12301 = mix(_3793, fast::max(_12244.x, 0.04500000178813934326171875), _12171);
        }
        else
        {
            _12319 = _3782;
            _12301 = _3793;
        }
        float _3812 = _12301 * _12301;
        float3 _3817 = _12310 * (1.0 - _12319);
        float3 _3823 = mix(float3(0.039999999105930328369140625), _12310, float3(_12319));
        bool _3827 = _11442 > 0.0;
        float3 _12374;
        if (_3827)
        {
            float3 _3832 = dfdx(in.m_2767);
            float3 _3834 = dfdy(in.m_2767);
            float3 _3835 = cross(_3832, _3834);
            float3 _12375;
            if (dot(_3835, _3835) > 9.9999996826552253889678874634872e-21)
            {
                _12375 = fast::normalize((fast::normalize(_3835) * ((dot(_3835, _3497) < 0.0) ? (-1.0) : 1.0)) + (_12329 - _3261));
            }
            else
            {
                _12375 = _12329;
            }
            _12374 = _12375;
        }
        else
        {
            _12374 = _12329;
        }
        float _3861 = fast::max(dot(_12374, _3497), 9.9999997473787516355514526367188e-05);
        float _3870 = dot(_12374, _3490);
        float _3871 = fast::clamp(_3870, 0.0, 1.0);
        float _3876 = fast::clamp(dot(_12374, _3502), 0.0, 1.0);
        float _3881 = fast::clamp(dot(_3497, _3502), 0.0, 1.0);
        float _12378;
        float _12379;
        if (_3827)
        {
            _12379 = fast::max(_3861, 0.5);
            _12378 = fast::max(_3881, 0.5);
        }
        else
        {
            _12379 = _3861;
            _12378 = _3881;
        }
        float3 _8746 = float3(1.0) - _3823;
        float3 _8749 = _3823 + (_8746 * powr(1.0 - _12378, 5.0));
        float _8756 = _3812 * _3812;
        float _8761 = _8756 - 1.0;
        float _8763 = ((_3876 * _3876) * _8761) + 1.0;
        float _8783 = 1.0 - _8756;
        float _8787 = sqrt(((_12379 * _12379) * _8783) + _8756);
        float3 _3927 = (((((float3(1.0) - _8749) * _3817) * fast::clamp(dot(_12329, _3490), 0.0, 1.0)) + (((_8749 * ((_8756 / ((3.1415927410125732421875 * _8763) * _8763)) * (0.5 / fast::max((_3871 * _8787) + (_12379 * sqrt(((_3871 * _3871) * _8783) + _8756)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3871)) * _3552) * _12390;
        float3 _12507;
        if (_3827)
        {
            _12507 = _3927 + (((((_3817 * _3552) * _12390) * _11442) * fast::clamp(-_3870, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3497, _3490), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12507 = _3927;
        }
        float3 _12429;
        float2 _12453;
        float3 _12465;
        if (_260._m29.x > 0.5)
        {
            float4 _8820 = _1829.sample(_1831, (((float2(_12379, _12301) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8879 = (_260._m29.z * _12329.x) - (_260._m29.w * _12329.z);
            float _8892 = (_260._m29.w * _12329.x) + (_260._m29.z * _12329.z);
            float _8910 = 1.09254801273345947265625 * _8879;
            spvUnsafeArray<float, 9> _10837 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12329.y, 0.48860299587249755859375 * _8892, 0.48860299587249755859375 * _8879, _8910 * _12329.y, (1.09254801273345947265625 * _12329.y) * _8892, 0.3153919875621795654296875 * (((3.0 * _8892) * _8892) - 1.0), _8910 * _8892, 0.546274006366729736328125 * ((_8879 * _8879) - (_12329.y * _12329.y)) });
            spvUnsafeArray<float, 9> _8824 = _10837;
            float3 _12411;
            _12411 = float3(0.0);
            for (int _12410 = 0; _12410 < 9; )
            {
                _12411 += (_1723.read(uint2((int2(496, 256) + int2(_12410, 0))), 0).xyz * _8824[_12410]);
                _12410++;
                continue;
            }
            float3 _3979 = reflect(-_3497, _12374);
            float _9005 = _3979.x;
            float _9010 = _3979.z;
            float2 _9042 = float2((precise::atan2((_260._m29.z * _9005) - (_260._m29.w * _9010), -((_260._m29.w * _9005) + (_260._m29.z * _9010))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3979.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8974 = _12301 * 5.0;
            int _8977 = min(int(_8974), 4);
            float2 _9063 = (_9042 * float2(_1785[_8977].zw)) - float2(0.5);
            float2 _9065 = floor(_9063);
            float2 _9068 = _9063 - _9065;
            int _9071 = int(_9065.x);
            int _9074 = int(_9065.y);
            int _12414;
            if (_9071 < 0)
            {
                _12414 = _9071 + _1785[_8977].z;
            }
            else
            {
                _12414 = _9071;
            }
            int _12415;
            if (_12414 >= _1785[_8977].z)
            {
                _12415 = _12414 - _1785[_8977].z;
            }
            else
            {
                _12415 = _12414;
            }
            int _9094 = _12415 + 1;
            int _13088 = (_9094 == _1785[_8977].z) ? 0 : _9094;
            int _9109 = min((_9074 + 1), (_1785[_8977].w - 1));
            int _9111 = max(_9074, 0);
            float3 _9164 = float3(_9068.x);
            int _8984 = _8977 + 1;
            float2 _9196 = (_9042 * float2(_1785[_8984].zw)) - float2(0.5);
            float2 _9198 = floor(_9196);
            float2 _9201 = _9196 - _9198;
            int _9204 = int(_9198.x);
            int _9207 = int(_9198.y);
            int _12421;
            if (_9204 < 0)
            {
                _12421 = _9204 + _1785[_8984].z;
            }
            else
            {
                _12421 = _9204;
            }
            int _12422;
            if (_12421 >= _1785[_8984].z)
            {
                _12422 = _12421 - _1785[_8984].z;
            }
            else
            {
                _12422 = _12421;
            }
            int _9227 = _12422 + 1;
            int _13089 = (_9227 == _1785[_8984].z) ? 0 : _9227;
            int _9242 = min((_9207 + 1), (_1785[_8984].w - 1));
            int _9244 = max(_9207, 0);
            float3 _9297 = float3(_9201.x);
            float3 _8999 = mix(mix(mix(_1723.read(uint2((_1785[_8977].xy + int2(_12415, _9111))), 0).xyz, _1723.read(uint2((_1785[_8977].xy + int2(_13088, _9111))), 0).xyz, _9164), mix(_1723.read(uint2((_1785[_8977].xy + int2(_12415, _9109))), 0).xyz, _1723.read(uint2((_1785[_8977].xy + int2(_13088, _9109))), 0).xyz, _9164), float3(_9068.y)), mix(mix(_1723.read(uint2((_1785[_8984].xy + int2(_12422, _9244))), 0).xyz, _1723.read(uint2((_1785[_8984].xy + int2(_13089, _9244))), 0).xyz, _9297), mix(_1723.read(uint2((_1785[_8984].xy + int2(_12422, _9242))), 0).xyz, _1723.read(uint2((_1785[_8984].xy + int2(_13089, _9242))), 0).xyz, _9297), float3(_9201.y)), float3(_8974 - float(_8977))) * _260._m29.y;
            _12465 = fast::max(_12411, float3(0.0)) * _260._m29.y;
            _12453 = _8820.xy;
            _12429 = _8999;
        }
        else
        {
            float4 _9315 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12301) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9317 = _9315.x;
            float3 _9352 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12329.y * 0.5) + 0.5)) * _260._m8.w;
            _12465 = _9352;
            _12453 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9317 * _9317, exp2((-9.27999973297119140625) * _12379)) * _9317) + _9315.y)) + _9315.zw;
            _12429 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3497, _12374).y * 0.5) + 0.5)) * _260._m8.w, _9352, float3(_12301));
        }
        bool _4011;
        if (_3556)
        {
            _4011 = _260._m33.z > 0.5;
        }
        else
        {
            _4011 = _3556;
        }
        float3 _12474;
        if (_4011)
        {
            float3 _12450;
            do
            {
                float _9431 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2767) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3508, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12301));
                if (_9431 <= 0.0)
                {
                    _12450 = _12429;
                    break;
                }
                float4 _9456 = _260._m30 * float4(in.m_2767 + ((_12329 - (_260._m31.xyz * dot(_12329, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9469 = ((float2(_9456.x, -_9456.y) / float2(_9456.w)) * 0.5) + float2(0.5);
                float _9473 = _260._m32.z * _12301;
                float3 _12448;
                float _12449;
                _12449 = 0.0;
                _12448 = float3(0.0);
                for (int _12447 = 0; _12447 < 12; )
                {
                    float _9480 = float(_12447);
                    float _9488 = _9480 * 2.3999631404876708984375;
                    float2 _9500 = _9469 + (float2(cos(_9488) * _260._m33.y, sin(_9488)) * (sqrt((_9480 + 0.5) * 0.083333335816860198974609375) * _9473));
                    float2 _9505 = fast::min(_9500, float2(1.0) - _9500);
                    float _9511 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9505.x, _9505.y));
                    float4 _9519 = _3081.sample(_1725, fast::clamp(_9500, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9521 = _9519.xyz;
                    _12449 += (_9519.w * _9511);
                    _12448 += ((_9521 / (float3(1.0) - fast::min(_9521, float3(0.99500000476837158203125)))) * _9511);
                    _12447++;
                    continue;
                }
                _12450 = mix(_12429, (_12448 * float3(0.083333335816860198974609375)) + (_12429 * (1.0 - (_12449 * 0.083333335816860198974609375))), float3(_9431));
                break;
            } while(false);
            _12474 = _12450;
        }
        else
        {
            _12474 = _12429;
        }
        float3 _4031 = (_3823 * _12453.x) + float3(_12453.y);
        float3 _4047 = _12507 + (((((float3(1.0) - _4031) * _3817) * _12465) + (_4031 * _12474)) * _12493);
        float3 _12684;
        if (_260._m13.w > 0.5)
        {
            float2 _9585 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9613 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9585.y) * _260._m13.x) + _9585.x);
            uint _9615 = _9613 >> uint(2);
            uint _9617 = _9613 & 3u;
            uint _9621 = _2896._m0[_9615][_9617] & 65535u;
            uint _9623 = _2896._m0[_9615][_9617] >> uint(16);
            float3 _12629;
            _12629 = _4047;
            float3 _4147;
            spvUnsafeArray<float2, 3> _10187;
            spvUnsafeArray<float2, 3> _10188;
            spvUnsafeArray<float2, 3> _10550;
            spvUnsafeArray<float2, 3> _10551;
            for (uint _12510 = _9621; _12510 < (_9621 + _9623); _12629 = _4147, _12510++)
            {
                uint _9629 = _12510 / 3u;
                uint _9642 = (_2917._m0[_9629 >> uint(2)][_9629 & 3u] >> ((_12510 - (_9629 * 3u)) * 10u)) & 1023u;
                float3 _9659 = _2760._m0[_9642].xyz - in.m_2767;
                float _9662 = dot(_9659, _9659);
                float _9666 = _9662 * _2760._m0[_9642].w;
                float _9671 = fast::clamp(1.0 - (_9666 * _9666), 0.0, 1.0);
                float3 _9676 = _9659 * rsqrt(fast::max(_9662, 9.9999999392252902907785028219223e-09));
                float _9694 = fast::clamp((dot(-_9676, _2802._m0[_9642].xyz) * _2794._m0[_9642].w) + _2802._m0[_9642].w, 0.0, 1.0);
                float3 _9707 = _2794._m0[_9642].xyz * ((((_9671 * _9671) * _9694) * _9694) / fast::max(_9662, 9.9999997473787516355514526367188e-05));
                float3 _12627;
                if (_3513)
                {
                    float _12547;
                    do
                    {
                        uint _9745 = uint(_260._m21.z);
                        if (_9642 < _9745)
                        {
                            float _9767 = _260._m26[_9642].z * fast::max((_260._m15[_9642] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _9791 = _260._m15[_9642] * float4((in.m_2767 + (_3508 * (_9767 * _260._m25.x))) + (_9676 * (_9767 * _260._m25.y)), 1.0);
                            float _9793 = _9791.w;
                            if (_9793 <= 0.0)
                            {
                                _12547 = 1.0;
                                break;
                            }
                            float3 _9802 = _9791.xyz / float3(_9793);
                            float _9804 = _9802.x;
                            bool _9805 = _9804 < 0.0;
                            bool _9812;
                            if (!_9805)
                            {
                                _9812 = _9804 > 1.0;
                            }
                            else
                            {
                                _9812 = _9805;
                            }
                            bool _9819;
                            if (!_9812)
                            {
                                _9819 = _9802.y < 0.0;
                            }
                            else
                            {
                                _9819 = _9812;
                            }
                            bool _9826;
                            if (!_9819)
                            {
                                _9826 = _9802.y > 1.0;
                            }
                            else
                            {
                                _9826 = _9819;
                            }
                            bool _9833;
                            if (!_9826)
                            {
                                _9833 = _9802.z > 1.0;
                            }
                            else
                            {
                                _9833 = _9826;
                            }
                            if (_9833)
                            {
                                _12547 = 1.0;
                                break;
                            }
                            float _9839 = _9802.z;
                            float2 _10012 = _260._m26[_9642].xy + (_9802.xy * _260._m23.zw);
                            float2 _10025 = _260._m22.xy * 0.5;
                            float4 _10038 = float4(_260._m26[_9642].xy + _10025, (_260._m26[_9642].xy + _260._m23.zw) - _10025);
                            float _12545;
                            do
                            {
                                int _10055 = int(_260._m25.z);
                                if (_10055 > 0)
                                {
                                    float2 _10089 = _260._m22.xy * _260._m25.w;
                                    float _10091 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10099 = 1.0 / float(_10055);
                                    float _12543;
                                    float _12544;
                                    float2 _12546;
                                    _12546 = float2(cos(_10091), sin(_10091));
                                    _12544 = 0.0;
                                    _12543 = 0.0;
                                    for (int _12542 = 0; _12542 < _10055; )
                                    {
                                        float _10110 = (float(_12542) + 0.5) * _10099;
                                        float2 _10114 = _12546 * sqrt(_10110);
                                        float _10117 = 1.0 - (0.5 * _10110);
                                        _12546 = float2((_12546.x * (-0.7373688220977783203125)) - (_12546.y * 0.675490319728851318359375), (_12546.x * 0.675490319728851318359375) + (_12546.y * (-0.7373688220977783203125)));
                                        _12544 += _10117;
                                        _12543 += (_10117 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10012 + (_10114 * _10089), _10038.xy, _10038.zw), _9839).xy, _9839));
                                        _12542++;
                                        continue;
                                    }
                                    _12545 = _12543 / _12544;
                                    break;
                                }
                                float _12541;
                                do
                                {
                                    int _10203 = int(_260._m22.z);
                                    if (_10203 <= 0)
                                    {
                                        float2 _10213 = fast::clamp(_10012, _10038.xy, _10038.zw);
                                        _12541 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10213, _9839).xy, _9839);
                                        break;
                                    }
                                    float2 _10226 = (_10012 / _260._m22.xy) + float2(0.5);
                                    float2 _10227 = floor(_10226);
                                    float2 _10232 = _10226 - _10227;
                                    float2 _10235 = _10227 - float2(0.5);
                                    bool _10239 = _10203 == 1;
                                    if (_10239)
                                    {
                                        float2 _10242 = _10232 * 2.0;
                                        _10187[0] = float2(3.0) - _10242;
                                        _10187[1] = float2(1.0) + _10242;
                                        _10188[0] = ((float2(2.0) - _10232) / _10187[0]) - float2(1.0);
                                        _10188[1] = (_10232 / _10187[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10269 = _10232 * 3.0;
                                        _10187[0] = float2(4.0) - _10269;
                                        _10187[1] = float2(7.0);
                                        _10187[2] = float2(1.0) + _10269;
                                        _10188[0] = ((float2(3.0) - (_10232 * 2.0)) / _10187[0]) - float2(2.0);
                                        _10188[1] = (float2(3.0) + _10232) / _10187[1];
                                        _10188[2] = (_10232 / _10187[2]) + float2(2.0);
                                    }
                                    int _13091 = _10239 ? 2 : 3;
                                    int _12531;
                                    float _12534;
                                    _12534 = 0.0;
                                    _12531 = 0;
                                    float _12540;
                                    for (; _12531 < _13091; _12534 = _12540, _12531++)
                                    {
                                        _12540 = _12534;
                                        for (int _12537 = 0; _12537 < _13091; )
                                        {
                                            _12540 += ((_10187[_12537].x * _10187[_12531].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10235 + float2(_10188[_12537].x, _10188[_12531].y)), _10038.xy, _10038.zw), _9839).xy, _9839));
                                            _12537++;
                                            continue;
                                        }
                                    }
                                    _12541 = _12534 * (_10239 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12545 = _12541;
                                break;
                            } while(false);
                            _12547 = _12545;
                            break;
                        }
                        uint _9851 = _9642 - _9745;
                        if (_9851 >= uint(_260._m21.w))
                        {
                            _12547 = 1.0;
                            break;
                        }
                        float _9872 = _260._m27[_9851].w * length(in.m_2767 - _260._m27[_9851].xyz);
                        float3 _9890 = ((in.m_2767 + (_3508 * (_9872 * _260._m25.x))) + (_9676 * (_9872 * _260._m25.y))) - _260._m27[_9851].xyz;
                        float3 _9892 = abs(_9890);
                        float _9894 = _9892.x;
                        float _9896 = _9892.y;
                        bool _9897 = _9894 >= _9896;
                        bool _9905;
                        if (_9897)
                        {
                            _9905 = _9894 >= _9892.z;
                        }
                        else
                        {
                            _9905 = _9897;
                        }
                        float _12511;
                        int _12513;
                        if (_9905)
                        {
                            _12513 = (_9890.x > 0.0) ? 0 : 1;
                            _12511 = _9894;
                        }
                        else
                        {
                            float _9917 = _9892.z;
                            bool _9918 = _9896 >= _9917;
                            int _12514;
                            if (_9918)
                            {
                                _12514 = (_9890.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12514 = (_9890.z > 0.0) ? 4 : 5;
                            }
                            _12513 = _12514;
                            _12511 = _9918 ? _9896 : _9917;
                        }
                        if (_12511 <= 0.0)
                        {
                            _12547 = 1.0;
                            break;
                        }
                        float2 _9955 = float2(dot(_9890, _1181[_12513]), dot(_9890, _1190[_12513])) / float2(_12511 * _260._m24.z);
                        float _9962 = _260._m28[_9851].z + (_260._m28[_9851].w / _12511);
                        if (_9962 > 1.0)
                        {
                            _12547 = 1.0;
                            break;
                        }
                        float2 _9980 = _260._m28[_9851].xy + (float2(float(spvSMod(_12513, 3)), float(_12513 / 3)) * _260._m24.xy);
                        float2 _10375 = _9980 + (float2(0.5 + (0.5 * _9955.x), 0.5 - (0.5 * _9955.y)) * _260._m24.xy);
                        float2 _10388 = _260._m22.xy * 0.5;
                        float4 _10401 = float4(_9980 + _10388, (_9980 + _260._m24.xy) - _10388);
                        float _12529;
                        do
                        {
                            int _10418 = int(_260._m25.z);
                            if (_10418 > 0)
                            {
                                float2 _10452 = _260._m22.xy * _260._m25.w;
                                float _10454 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10462 = 1.0 / float(_10418);
                                float _12527;
                                float _12528;
                                float2 _12530;
                                _12530 = float2(cos(_10454), sin(_10454));
                                _12528 = 0.0;
                                _12527 = 0.0;
                                for (int _12526 = 0; _12526 < _10418; )
                                {
                                    float _10473 = (float(_12526) + 0.5) * _10462;
                                    float2 _10477 = _12530 * sqrt(_10473);
                                    float _10480 = 1.0 - (0.5 * _10473);
                                    _12530 = float2((_12530.x * (-0.7373688220977783203125)) - (_12530.y * 0.675490319728851318359375), (_12530.x * 0.675490319728851318359375) + (_12530.y * (-0.7373688220977783203125)));
                                    _12528 += _10480;
                                    _12527 += (_10480 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10375 + (_10477 * _10452), _10401.xy, _10401.zw), _9962).xy, _9962));
                                    _12526++;
                                    continue;
                                }
                                _12529 = _12527 / _12528;
                                break;
                            }
                            float _12525;
                            do
                            {
                                int _10566 = int(_260._m22.z);
                                if (_10566 <= 0)
                                {
                                    _12525 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10375, _10401.xy, _10401.zw), _9962).xy, _9962);
                                    break;
                                }
                                float2 _10589 = (_10375 / _260._m22.xy) + float2(0.5);
                                float2 _10590 = floor(_10589);
                                float2 _10595 = _10589 - _10590;
                                float2 _10598 = _10590 - float2(0.5);
                                bool _10602 = _10566 == 1;
                                if (_10602)
                                {
                                    float2 _10605 = _10595 * 2.0;
                                    _10550[0] = float2(3.0) - _10605;
                                    _10550[1] = float2(1.0) + _10605;
                                    _10551[0] = ((float2(2.0) - _10595) / _10550[0]) - float2(1.0);
                                    _10551[1] = (_10595 / _10550[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10632 = _10595 * 3.0;
                                    _10550[0] = float2(4.0) - _10632;
                                    _10550[1] = float2(7.0);
                                    _10550[2] = float2(1.0) + _10632;
                                    _10551[0] = ((float2(3.0) - (_10595 * 2.0)) / _10550[0]) - float2(2.0);
                                    _10551[1] = (float2(3.0) + _10595) / _10550[1];
                                    _10551[2] = (_10595 / _10550[2]) + float2(2.0);
                                }
                                int _13094 = _10602 ? 2 : 3;
                                int _12515;
                                float _12518;
                                _12518 = 0.0;
                                _12515 = 0;
                                float _12524;
                                for (; _12515 < _13094; _12518 = _12524, _12515++)
                                {
                                    _12524 = _12518;
                                    for (int _12521 = 0; _12521 < _13094; )
                                    {
                                        _12524 += ((_10550[_12521].x * _10550[_12515].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10598 + float2(_10551[_12521].x, _10551[_12515].y)), _10401.xy, _10401.zw), _9962).xy, _9962));
                                        _12521++;
                                        continue;
                                    }
                                }
                                _12525 = _12518 * (_10602 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12529 = _12525;
                            break;
                        } while(false);
                        _12547 = _12529;
                        break;
                    } while(false);
                    _12627 = _9707 * _12547;
                }
                else
                {
                    _12627 = _9707;
                }
                float3 _4099 = fast::normalize(_9676 + _3497);
                float _4104 = fast::clamp(dot(_12329, _9676), 0.0, 1.0);
                float _4109 = fast::clamp(dot(_12329, _4099), 0.0, 1.0);
                float3 _10737 = _3823 + (_8746 * powr(1.0 - fast::clamp(dot(_3497, _4099), 0.0, 1.0), 5.0));
                float _10751 = ((_4109 * _4109) * _8761) + 1.0;
                _4147 = _12629 + (((((float3(1.0) - _10737) * _3817) + ((_10737 * ((_8756 / ((3.1415927410125732421875 * _10751) * _10751)) * (0.5 / fast::max((_4104 * _8787) + (_12379 * sqrt(((_4104 * _4104) * _8783) + _8756)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4104) * _12627);
            }
            _12684 = _12629;
        }
        else
        {
            _12684 = _4047;
        }
        _12681 = _12684;
    }
    float4 _4164 = _4159.sample(_1725, _3148);
    float _4185 = -length(_3496);
    float _12730;
    if (_260._m9.w != 0.0)
    {
        float _4209 = _260._m9.w * (in.m_2767 - _260._m6.xyz).y;
        float _12727;
        if (abs(_4209) < 9.9999997473787516355514526367188e-05)
        {
            _12727 = 1.0 - (0.5 * _4209);
        }
        else
        {
            _12727 = (1.0 - exp(fast::min(-_4209, 60.0))) / _4209;
        }
        _12730 = 1.0 - exp((_4185 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12727);
    }
    else
    {
        _12730 = 1.0 - exp(_4185 * _260._m7.w);
    }
    float3 _4260 = mix(mix(_12681, _12310, float3(_2075._m1.y)) + (((_2075._m5.xyz * _4164.xyz) * (float3(1.0) + in.m_3510.yzw)) * in.m_3778.z), _260._m7.xyz, float3(_12730));
    float3 _12731;
    if (_260._m33.w > 0.5)
    {
        _12731 = _4260 / (float3(1.0) + _4260);
    }
    else
    {
        _12731 = _4260;
    }
    out.m_4272 = float4(_12731, in.m_3167.w * in.m_3200.w);
    float2 _12855;
    do
    {
        if (in.m_4282.w <= 0.0)
        {
            _12855 = float2(0.0);
            break;
        }
        _12855 = ((in.m_4282.xy / float2(in.m_4282.w)) - (in.m_4281.xy / float2(in.m_4281.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4280 = _12855;
    return out;
}

