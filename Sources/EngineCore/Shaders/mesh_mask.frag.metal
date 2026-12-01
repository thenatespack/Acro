// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: e270a90cd0cff020
// glsl-fnv1a64: 4f56061c7a0a3fa1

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

struct _224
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

struct _1611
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

struct _2299
{
    float4 _m0[1024];
};

struct _2333
{
    float4 _m0[1024];
};

struct _2341
{
    float4 _m0[1024];
};

struct _2436
{
    uint4 _m0[1024];
};

struct _2457
{
    uint4 _m0[1024];
};

constant float3 _9335 = {};
constant float2 _9367 = {};
constant float4 _9379 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3673 [[color(0)]];
    float2 m_3681 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_2958 [[user(locn5)]];
    float4 m_3682 [[user(locn6)]];
    float4 m_3683 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3174 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3563 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9308;
    float3 _9322;
    float3 _9339;
    float2 _9355;
    float4 _9371;
    float2 _9393;
    float4 _9410;
    float2 _9434;
    float4 _9453;
    if (_2694)
    {
        float3 _3795 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3801 = fast::max(abs(_3795) - float3(0.5), float3(0.0));
        float3 _3804 = _3801 * _3801;
        float3 _3816 = _3804 / float3(fast::max((_3804.x + _3804.y) + _3804.z, 9.9999999392252902907785028219223e-09));
        float3 _3819 = in.m_1718 * _1613._m7.x;
        float3 _3821 = dfdx(in.m_1718);
        float3 _3823 = _3821 * _1613._m7.x;
        float3 _3825 = dfdy(in.m_1718);
        float3 _3827 = _3825 * _1613._m7.x;
        bool _3886 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9296;
        if (_3886)
        {
            _9296 = _3819.yz;
        }
        else
        {
            _9296 = float2(_3819.z, -_3819.y);
        }
        float2 _3835 = _9296 + _1613._m7.zw;
        bool _3903 = _1613._m7.y > 1.5;
        float2 _9297;
        if (_3903)
        {
            _9297 = _3819.zx;
        }
        else
        {
            _9297 = _3819.xz;
        }
        float2 _3840 = _9297 + _1613._m7.zw;
        float2 _9298;
        if (_3886)
        {
            _9298 = _3819.yx;
        }
        else
        {
            _9298 = float2(_3819.x, -_3819.y);
        }
        float2 _3845 = _9298 + _1613._m7.zw;
        float2 _9299;
        if (_3886)
        {
            _9299 = _3823.yz;
        }
        else
        {
            _9299 = float2(_3823.z, -_3823.y);
        }
        float2 _9300;
        if (_3886)
        {
            _9300 = _3827.yz;
        }
        else
        {
            _9300 = float2(_3827.z, -_3827.y);
        }
        float4 _3856 = float4(_9299, _9300);
        float2 _9301;
        if (_3903)
        {
            _9301 = _3823.zx;
        }
        else
        {
            _9301 = _3823.xz;
        }
        float2 _9302;
        if (_3903)
        {
            _9302 = _3827.zx;
        }
        else
        {
            _9302 = _3827.xz;
        }
        float4 _3867 = float4(_9301, _9302);
        float2 _9303;
        if (_3886)
        {
            _9303 = _3823.yx;
        }
        else
        {
            _9303 = float2(_3823.x, -_3823.y);
        }
        float2 _9304;
        if (_3886)
        {
            _9304 = _3827.yx;
        }
        else
        {
            _9304 = float2(_3827.x, -_3827.y);
        }
        float4 _3878 = float4(_9303, _9304);
        float _4042 = _3816.x;
        float4 _9305;
        if (_4042 > 0.0)
        {
            _9305 = _2700.sample(_1263, _3835, gradient2d(_3856.xy, _3856.zw)) * _4042;
        }
        else
        {
            _9305 = float4(0.0);
        }
        float _4061 = _3816.y;
        float4 _9306;
        if (_4061 > 0.0)
        {
            _9306 = _9305 + (_2700.sample(_1263, _3840, gradient2d(_3867.xy, _3867.zw)) * _4061);
        }
        else
        {
            _9306 = _9305;
        }
        float _4080 = _3816.z;
        float4 _9307;
        if (_4080 > 0.0)
        {
            _9307 = _9306 + (_2700.sample(_1263, _3845, gradient2d(_3878.xy, _3878.zw)) * _4080);
        }
        else
        {
            _9307 = _9306;
        }
        _9453 = _3878;
        _9434 = _3845;
        _9410 = _3867;
        _9393 = _3840;
        _9371 = _3856;
        _9355 = _3835;
        _9339 = _3816;
        _9322 = _3795;
        _9308 = _9307;
    }
    else
    {
        _9453 = _9379;
        _9434 = _9367;
        _9410 = _9379;
        _9393 = _9367;
        _9371 = _9379;
        _9355 = _9367;
        _9339 = _9335;
        _9322 = _9335;
        _9308 = _2700.sample(_1263, _2690);
    }
    float3 _2718 = (in.m_2709.xyz * _1613._m0.xyz) * _9308.xyz;
    if ((_1613._m0.w * _9308.w) < _1613._m6.x)
    {
        discard_fragment();
    }
    float3 _9311;
    if (_1613._m1.x > 0.5)
    {
        float2 _2752 = floor(in.m_2308.xz * float2(0.5));
        _9311 = _2718 * ((mod(abs(_2752.x + _2752.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9311 = _2718;
    }
    float3 _9565;
    float _9924;
    float2 _9975;
    if (_1613._m3.w > 0.5)
    {
        float3 _4157;
        float2 _4164;
        float _9309;
        do
        {
            float3 _4128 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4131 = floor(_4128 * float3(1.52587890625e-05));
            float3 _4136 = _4128 - (_4131 * 65536.0);
            float3 _4139 = floor(_4136 * float3(0.00390625));
            float3 _4147 = _4136 - (_4139 * 256.0);
            _4157 = (float3(_4147.x, _4139.x, _4131.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4164 = float2(_4147.y, _4139.y) * float2(0.0039215688593685626983642578125);
            float _4167 = _4131.y - 128.0;
            float _4173 = floor(_4167 * 0.03125) * 0.3333333432674407958984375;
            float3 _4179 = fast::normalize(in.m_1683);
            float _4183 = dot(_4179, in.m_1689.xyz);
            float _4195 = (_4183 / fast::max(length(in.m_1689.xyz - (_4179 * _4183)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4195) < (-2.0))
            {
                _9309 = 0.0;
                break;
            }
            float3 _4203 = in.m_1718 * (4.0 * exp2(mod(_4167, 32.0) * 0.3333333432674407958984375));
            float3 _4247 = floor(_4203);
            float3 _4250 = _4203 - _4247;
            float3 _4258 = (_4250 * _4250) * (float3(3.0) - (_4250 * 2.0));
            uint3 _4325 = uint3(int3(_4247));
            uint _4338 = (((_4325.x * 1597334677u) ^ (_4325.y * 3812015801u)) ^ (_4325.z * 2798796415u)) * 1597334677u;
            uint3 _4353 = uint3(int3(_4247 + float3(1.0, 0.0, 0.0)));
            uint _4366 = (((_4353.x * 1597334677u) ^ (_4353.y * 3812015801u)) ^ (_4353.z * 2798796415u)) * 1597334677u;
            float _4267 = _4258.x;
            uint3 _4381 = uint3(int3(_4247 + float3(0.0, 1.0, 0.0)));
            uint _4394 = (((_4381.x * 1597334677u) ^ (_4381.y * 3812015801u)) ^ (_4381.z * 2798796415u)) * 1597334677u;
            uint3 _4409 = uint3(int3(_4247 + float3(1.0, 1.0, 0.0)));
            uint _4422 = (((_4409.x * 1597334677u) ^ (_4409.y * 3812015801u)) ^ (_4409.z * 2798796415u)) * 1597334677u;
            float _4283 = _4258.y;
            uint3 _4437 = uint3(int3(_4247 + float3(0.0, 0.0, 1.0)));
            uint _4450 = (((_4437.x * 1597334677u) ^ (_4437.y * 3812015801u)) ^ (_4437.z * 2798796415u)) * 1597334677u;
            uint3 _4465 = uint3(int3(_4247 + float3(1.0, 0.0, 1.0)));
            uint _4478 = (((_4465.x * 1597334677u) ^ (_4465.y * 3812015801u)) ^ (_4465.z * 2798796415u)) * 1597334677u;
            uint3 _4493 = uint3(int3(_4247 + float3(0.0, 1.0, 1.0)));
            uint _4506 = (((_4493.x * 1597334677u) ^ (_4493.y * 3812015801u)) ^ (_4493.z * 2798796415u)) * 1597334677u;
            uint3 _4521 = uint3(int3(_4247 + float3(1.0)));
            uint _4534 = (((_4521.x * 1597334677u) ^ (_4521.y * 3812015801u)) ^ (_4521.z * 2798796415u)) * 1597334677u;
            float3 _4209 = (_4203 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4560 = floor(_4209);
            float3 _4563 = _4209 - _4560;
            float3 _4571 = (_4563 * _4563) * (float3(3.0) - (_4563 * 2.0));
            uint3 _4638 = uint3(int3(_4560));
            uint _4651 = (((_4638.x * 1597334677u) ^ (_4638.y * 3812015801u)) ^ (_4638.z * 2798796415u)) * 1597334677u;
            uint3 _4666 = uint3(int3(_4560 + float3(1.0, 0.0, 0.0)));
            uint _4679 = (((_4666.x * 1597334677u) ^ (_4666.y * 3812015801u)) ^ (_4666.z * 2798796415u)) * 1597334677u;
            float _4580 = _4571.x;
            uint3 _4694 = uint3(int3(_4560 + float3(0.0, 1.0, 0.0)));
            uint _4707 = (((_4694.x * 1597334677u) ^ (_4694.y * 3812015801u)) ^ (_4694.z * 2798796415u)) * 1597334677u;
            uint3 _4722 = uint3(int3(_4560 + float3(1.0, 1.0, 0.0)));
            uint _4735 = (((_4722.x * 1597334677u) ^ (_4722.y * 3812015801u)) ^ (_4722.z * 2798796415u)) * 1597334677u;
            float _4596 = _4571.y;
            uint3 _4750 = uint3(int3(_4560 + float3(0.0, 0.0, 1.0)));
            uint _4763 = (((_4750.x * 1597334677u) ^ (_4750.y * 3812015801u)) ^ (_4750.z * 2798796415u)) * 1597334677u;
            uint3 _4778 = uint3(int3(_4560 + float3(1.0, 0.0, 1.0)));
            uint _4791 = (((_4778.x * 1597334677u) ^ (_4778.y * 3812015801u)) ^ (_4778.z * 2798796415u)) * 1597334677u;
            uint3 _4806 = uint3(int3(_4560 + float3(0.0, 1.0, 1.0)));
            uint _4819 = (((_4806.x * 1597334677u) ^ (_4806.y * 3812015801u)) ^ (_4806.z * 2798796415u)) * 1597334677u;
            uint3 _4834 = uint3(int3(_4560 + float3(1.0)));
            uint _4847 = (((_4834.x * 1597334677u) ^ (_4834.y * 3812015801u)) ^ (_4834.z * 2798796415u)) * 1597334677u;
            float _4214 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4173);
            float _4218 = ((mix(mix(mix(float((_4338 ^ (_4338 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4366 ^ (_4366 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4267), mix(float((_4394 ^ (_4394 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4422 ^ (_4422 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4267), _4283), mix(mix(float((_4450 ^ (_4450 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4478 ^ (_4478 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4267), mix(float((_4506 ^ (_4506 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4534 ^ (_4534 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4267), _4283), _4258.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4651 ^ (_4651 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4679 ^ (_4679 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4580), mix(float((_4707 ^ (_4707 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4735 ^ (_4735 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4580), _4596), mix(mix(float((_4763 ^ (_4763 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4791 ^ (_4791 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4580), mix(float((_4819 ^ (_4819 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4847 ^ (_4847 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4580), _4596), _4571.z) * 0.3499999940395355224609375)) - 0.5;
            _9309 = smoothstep(-_4214, _4214, (_4195 + (-24.450000762939453125)) + (_4218 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4173)));
            break;
        } while(false);
        _9975 = _4164;
        _9924 = _9309;
        _9565 = mix(_9311, (in.m_2709.xyz * _4157) * mix(float3(1.0), _9308.xyz * 2.0, float3(0.5)), float3(_9309));
    }
    else
    {
        _9975 = float2(0.0);
        _9924 = 0.0;
        _9565 = _9311;
    }
    float3 _2794 = fast::normalize(in.m_1683);
    bool _2797 = _1613._m6.y > 0.5;
    float3 _9474;
    if (_2797 && _2694)
    {
        bool _4894 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _4897 = sign(_9322 + float3(9.9999999747524270787835121154785e-07));
        float3 _9426;
        if (_9339.x > 0.0)
        {
            bool3 _4903 = bool3(_4894);
            float3 _4904 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _4903);
            float3 _4907 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _4903);
            float3 _4912 = float3(_4897.x, 0.0, 0.0);
            float4 _5025 = _2083.sample(_1263, _9355, gradient2d(_9371.xy, _9371.zw));
            float3 _9382;
            if (_1613._m6.z > 0.5)
            {
                float2 _9381;
                if (_1613._m6.z > 1.5)
                {
                    _9381 = _5025.xw;
                }
                else
                {
                    _9381 = _5025.xy;
                }
                float2 _5087 = (_9381 * 2.0) - float2(1.0);
                _9382 = float3(_5087, sqrt(fast::clamp(1.0 - dot(_5087, _5087), 0.0, 1.0)));
            }
            else
            {
                _9382 = (_5025.xyz * 2.0) - float3(1.0);
            }
            float2 _5109 = _9382.xy * _1613._m4.z;
            float3 _9064 = _9382;
            _9064.x = _5109.x;
            _9064.y = _5109.y;
            float3 _5037 = float3(dot(_9322, _4904), dot(_9322, _4907), dot(_9322, _4912)) + float3(0.0, 0.0, 1.0);
            float3 _5039 = _9064 * float3(-1.0, -1.0, 1.0);
            float3 _5050 = ((_5037 * dot(_5037, _5039)) / float3(_5037.z)) - _5039;
            _9426 = (((_4904 * _5050.x) + (_4907 * _5050.y)) + (_4912 * _5050.z)) * _9339.x;
        }
        else
        {
            _9426 = float3(0.0);
        }
        float3 _9469;
        if (_9339.y > 0.0)
        {
            bool3 _4928 = bool3(_1613._m7.y > 1.5);
            float3 _4929 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _4928);
            float3 _4933 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _4928);
            float3 _4938 = float3(0.0, _4897.y, 0.0);
            float4 _5130 = _2083.sample(_1263, _9393, gradient2d(_9410.xy, _9410.zw));
            float3 _9420;
            if (_1613._m6.z > 0.5)
            {
                float2 _9419;
                if (_1613._m6.z > 1.5)
                {
                    _9419 = _5130.xw;
                }
                else
                {
                    _9419 = _5130.xy;
                }
                float2 _5192 = (_9419 * 2.0) - float2(1.0);
                _9420 = float3(_5192, sqrt(fast::clamp(1.0 - dot(_5192, _5192), 0.0, 1.0)));
            }
            else
            {
                _9420 = (_5130.xyz * 2.0) - float3(1.0);
            }
            float2 _5214 = _9420.xy * _1613._m4.z;
            float3 _9075 = _9420;
            _9075.x = _5214.x;
            _9075.y = _5214.y;
            float3 _5142 = float3(dot(_9322, _4929), dot(_9322, _4933), dot(_9322, _4938)) + float3(0.0, 0.0, 1.0);
            float3 _5144 = _9075 * float3(-1.0, -1.0, 1.0);
            float3 _5155 = ((_5142 * dot(_5142, _5144)) / float3(_5142.z)) - _5144;
            _9469 = _9426 + ((((_4929 * _5155.x) + (_4933 * _5155.y)) + (_4938 * _5155.z)) * _9339.y);
        }
        else
        {
            _9469 = _9426;
        }
        float3 _9470;
        if (_9339.z > 0.0)
        {
            bool3 _4953 = bool3(_4894);
            float3 _4954 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _4953);
            float3 _4957 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _4953);
            float3 _4962 = float3(0.0, 0.0, _4897.z);
            float4 _5235 = _2083.sample(_1263, _9434, gradient2d(_9453.xy, _9453.zw));
            float3 _9463;
            if (_1613._m6.z > 0.5)
            {
                float2 _9462;
                if (_1613._m6.z > 1.5)
                {
                    _9462 = _5235.xw;
                }
                else
                {
                    _9462 = _5235.xy;
                }
                float2 _5297 = (_9462 * 2.0) - float2(1.0);
                _9463 = float3(_5297, sqrt(fast::clamp(1.0 - dot(_5297, _5297), 0.0, 1.0)));
            }
            else
            {
                _9463 = (_5235.xyz * 2.0) - float3(1.0);
            }
            float2 _5319 = _9463.xy * _1613._m4.z;
            float3 _9086 = _9463;
            _9086.x = _5319.x;
            _9086.y = _5319.y;
            float3 _5247 = float3(dot(_9322, _4954), dot(_9322, _4957), dot(_9322, _4962)) + float3(0.0, 0.0, 1.0);
            float3 _5249 = _9086 * float3(-1.0, -1.0, 1.0);
            float3 _5260 = ((_5247 * dot(_5247, _5249)) / float3(_5247.z)) - _5249;
            _9470 = _9469 + ((((_4954 * _5260.x) + (_4957 * _5260.y)) + (_4962 * _5260.z)) * _9339.z);
        }
        else
        {
            _9470 = _9469;
        }
        float3 _4983 = cross(in.m_1826, in.m_1828);
        _9474 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _4983) * _9470) * ((dot(_4983, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9475;
        if (_2797)
        {
            float3 _2818 = in.m_1689.xyz - (_2794 * dot(_2794, in.m_1689.xyz));
            float3 _9476;
            if (dot(_2818, _2818) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2827 = fast::normalize(_2818);
                float4 _2842 = _2083.sample(_1263, _2690);
                float3 _9315;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9314;
                    if (_1613._m6.z > 1.5)
                    {
                        _9314 = _2842.xw;
                    }
                    else
                    {
                        _9314 = _2842.xy;
                    }
                    float2 _2863 = (_9314 * 2.0) - float2(1.0);
                    _9315 = float3(_2863, sqrt(fast::clamp(1.0 - dot(_2863, _2863), 0.0, 1.0)));
                }
                else
                {
                    _9315 = (_2842.xyz * 2.0) - float3(1.0);
                }
                float2 _2885 = _9315.xy * _1613._m4.z;
                _9476 = fast::normalize(((_2827 * _2885.x) + ((cross(_2794, _2827) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2885.y)) + (_2794 * _9315.z));
            }
            else
            {
                _9476 = _2794;
            }
            _9475 = _9476;
        }
        else
        {
            _9475 = _2794;
        }
        _9474 = _9475;
    }
    bool _2908 = _1613._m5.w > 0.5;
    float _9471;
    if (_2908)
    {
        _9471 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9471 = 0.0;
    }
    bool _2926;
    if (_2908)
    {
        _2926 = !gl_FrontFacing;
    }
    else
    {
        _2926 = _2908;
    }
    float3 _10034;
    if (_2926 && (_9471 <= 0.0))
    {
        _10034 = -_9474;
    }
    else
    {
        _10034 = _9474;
    }
    float3 _2938 = fast::normalize(_226._m4.xyz);
    float3 _2944 = _226._m6.xyz - in.m_2308;
    float3 _2945 = fast::normalize(_2944);
    float3 _2950 = fast::normalize(_2938 + _2945);
    float3 _2956 = _2794 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2961 = in.m_2958.x > 0.5;
    float3 _10020;
    float _10076;
    if ((_226._m5.w > 0.5) && _2961)
    {
        float _9532;
        float3 _9533;
        do
        {
            int _5345 = int(_226._m21.x);
            float _5353 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9477;
            _9477 = 0;
            for (;;)
            {
                bool _5359 = _9477 < (_5345 - 1);
                bool _5367;
                if (_5359)
                {
                    _5367 = _5353 > _226._m16[_9477];
                }
                else
                {
                    _5367 = _5359;
                }
                if (_5367)
                {
                    _9477++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5353 > _226._m16[_9477])
            {
                _9533 = float3(1.0);
                _9532 = 1.0;
                break;
            }
            float _9490;
            do
            {
                float4 _5469 = _226._m14[_9477] * float4(in.m_2308 + (_2956 * _226._m18[_9477]), 1.0);
                float _5472 = _5469.x;
                bool _5473 = _5472 < 0.0;
                bool _5480;
                if (!_5473)
                {
                    _5480 = _5472 > 1.0;
                }
                else
                {
                    _5480 = _5473;
                }
                bool _5487;
                if (!_5480)
                {
                    _5487 = _5469.y < 0.0;
                }
                else
                {
                    _5487 = _5480;
                }
                bool _5494;
                if (!_5487)
                {
                    _5494 = _5469.y > 1.0;
                }
                else
                {
                    _5494 = _5487;
                }
                if (_5494)
                {
                    _9490 = 1.0;
                    break;
                }
                float2 _5507 = float2(float(_9477 & 1), float(_9477 >> 1)) * _226._m23.xy;
                float _5514 = fast::min(_5469.z, 1.0) - _226._m19[_9477];
                float2 _5533 = _226._m22.xy * 0.5;
                float2 _5538 = _5507 + (_5469.xy * _226._m23.xy);
                float4 _5551 = float4(_5507 + _5533, (_5507 + _226._m23.xy) - _5533);
                float _9489;
                do
                {
                    int _5577 = int(_226._m22.z);
                    if (_5577 <= 0)
                    {
                        _9489 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5538, _5551.xy, _5551.zw), _5514).xy, _5514);
                        break;
                    }
                    float2 _5600 = (_5538 / _226._m22.xy) + float2(0.5);
                    float2 _5601 = floor(_5600);
                    float2 _5606 = _5600 - _5601;
                    float2 _5609 = _5601 - float2(0.5);
                    bool _5613 = _5577 == 1;
                    spvUnsafeArray<float2, 3> _5561;
                    spvUnsafeArray<float2, 3> _5562;
                    if (_5613)
                    {
                        float2 _5616 = _5606 * 2.0;
                        _5561[0] = float2(3.0) - _5616;
                        _5561[1] = float2(1.0) + _5616;
                        _5562[0] = ((float2(2.0) - _5606) / _5561[0]) - float2(1.0);
                        _5562[1] = (_5606 / _5561[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5643 = _5606 * 3.0;
                        _5561[0] = float2(4.0) - _5643;
                        _5561[1] = float2(7.0);
                        _5561[2] = float2(1.0) + _5643;
                        _5562[0] = ((float2(3.0) - (_5606 * 2.0)) / _5561[0]) - float2(2.0);
                        _5562[1] = (float2(3.0) + _5606) / _5561[1];
                        _5562[2] = (_5606 / _5561[2]) + float2(2.0);
                    }
                    int _10657 = _5613 ? 2 : 3;
                    int _9479;
                    float _9482;
                    _9482 = 0.0;
                    _9479 = 0;
                    float _9488;
                    for (; _9479 < _10657; _9482 = _9488, _9479++)
                    {
                        _9488 = _9482;
                        for (int _9485 = 0; _9485 < _10657; )
                        {
                            _9488 += ((_5561[_9485].x * _5561[_9479].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5609 + float2(_5562[_9485].x, _5562[_9479].y)), _5551.xy, _5551.zw), _5514).xy, _5514));
                            _9485++;
                            continue;
                        }
                    }
                    _9489 = _9482 * (_5613 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9490 = _9489;
                break;
            } while(false);
            float3 _9527;
            float _9530;
            if (_5353 > _226._m17[_9477])
            {
                float _5407 = (_5353 - _226._m17[_9477]) / (_226._m16[_9477] - _226._m17[_9477]);
                int _5409 = _9477 + 1;
                float3 _9528;
                float _9531;
                if (_5409 < _5345)
                {
                    float _9510;
                    do
                    {
                        float4 _5756 = _226._m14[_5409] * float4(in.m_2308 + (_2956 * _226._m18[_5409]), 1.0);
                        float _5759 = _5756.x;
                        bool _5760 = _5759 < 0.0;
                        bool _5767;
                        if (!_5760)
                        {
                            _5767 = _5759 > 1.0;
                        }
                        else
                        {
                            _5767 = _5760;
                        }
                        bool _5774;
                        if (!_5767)
                        {
                            _5774 = _5756.y < 0.0;
                        }
                        else
                        {
                            _5774 = _5767;
                        }
                        bool _5781;
                        if (!_5774)
                        {
                            _5781 = _5756.y > 1.0;
                        }
                        else
                        {
                            _5781 = _5774;
                        }
                        if (_5781)
                        {
                            _9510 = 1.0;
                            break;
                        }
                        float2 _5794 = float2(float(_5409 & 1), float(_5409 >> 1)) * _226._m23.xy;
                        float _5801 = fast::min(_5756.z, 1.0) - _226._m19[_5409];
                        float2 _5820 = _226._m22.xy * 0.5;
                        float2 _5825 = _5794 + (_5756.xy * _226._m23.xy);
                        float4 _5838 = float4(_5794 + _5820, (_5794 + _226._m23.xy) - _5820);
                        float _9509;
                        do
                        {
                            int _5864 = int(_226._m22.z);
                            if (_5864 <= 0)
                            {
                                _9509 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5825, _5838.xy, _5838.zw), _5801).xy, _5801);
                                break;
                            }
                            float2 _5887 = (_5825 / _226._m22.xy) + float2(0.5);
                            float2 _5888 = floor(_5887);
                            float2 _5893 = _5887 - _5888;
                            float2 _5896 = _5888 - float2(0.5);
                            bool _5900 = _5864 == 1;
                            spvUnsafeArray<float2, 3> _5848;
                            spvUnsafeArray<float2, 3> _5849;
                            if (_5900)
                            {
                                float2 _5903 = _5893 * 2.0;
                                _5848[0] = float2(3.0) - _5903;
                                _5848[1] = float2(1.0) + _5903;
                                _5849[0] = ((float2(2.0) - _5893) / _5848[0]) - float2(1.0);
                                _5849[1] = (_5893 / _5848[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _5930 = _5893 * 3.0;
                                _5848[0] = float2(4.0) - _5930;
                                _5848[1] = float2(7.0);
                                _5848[2] = float2(1.0) + _5930;
                                _5849[0] = ((float2(3.0) - (_5893 * 2.0)) / _5848[0]) - float2(2.0);
                                _5849[1] = (float2(3.0) + _5893) / _5848[1];
                                _5849[2] = (_5893 / _5848[2]) + float2(2.0);
                            }
                            int _10659 = _5900 ? 2 : 3;
                            int _9499;
                            float _9502;
                            _9502 = 0.0;
                            _9499 = 0;
                            float _9508;
                            for (; _9499 < _10659; _9502 = _9508, _9499++)
                            {
                                _9508 = _9502;
                                for (int _9505 = 0; _9505 < _10659; )
                                {
                                    _9508 += ((_5848[_9505].x * _5848[_9499].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5896 + float2(_5849[_9505].x, _5849[_9499].y)), _5838.xy, _5838.zw), _5801).xy, _5801));
                                    _9505++;
                                    continue;
                                }
                            }
                            _9509 = _9502 * (_5900 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9510 = _9509;
                        break;
                    } while(false);
                    _9531 = mix(_9490, _9510, _5407);
                    _9528 = mix(_600[_9477], _600[_5409], float3(_5407));
                }
                else
                {
                    _9531 = mix(_9490, 1.0, _5407);
                    _9528 = _600[_9477];
                }
                _9530 = _9531;
                _9527 = _9528;
            }
            else
            {
                _9530 = _9490;
                _9527 = _600[_9477];
            }
            _9533 = select(float3(1.0), _9527, bool3(_226._m22.w > 0.5));
            _9532 = _9530;
            break;
        } while(false);
        _10076 = _9532;
        _10020 = _9565 * _9533;
    }
    else
    {
        _10076 = 1.0;
        _10020 = _9565;
    }
    float3 _2987 = _226._m5.xyz * _226._m4.w;
    bool _2991 = _1613._m6.w > 0.5;
    float _9863;
    if (_2991)
    {
        _9863 = 1.0;
    }
    else
    {
        float4 _9862;
        if (_2694)
        {
            float4 _9786;
            if (_9339.x > 0.0)
            {
                _9786 = _2623.sample(_1263, _9355, gradient2d(_9371.xy, _9371.zw)) * _9339.x;
            }
            else
            {
                _9786 = float4(0.0);
            }
            float4 _9860;
            if (_9339.y > 0.0)
            {
                _9860 = _9786 + (_2623.sample(_1263, _9393, gradient2d(_9410.xy, _9410.zw)) * _9339.y);
            }
            else
            {
                _9860 = _9786;
            }
            float4 _9861;
            if (_9339.z > 0.0)
            {
                _9861 = _9860 + (_2623.sample(_1263, _9434, gradient2d(_9453.xy, _9453.zw)) * _9339.z);
            }
            else
            {
                _9861 = _9860;
            }
            _9862 = _9861;
        }
        else
        {
            _9862 = _2623.sample(_1263, _2690);
        }
        _9863 = 1.0 + (_1613._m4.w * (_9862.x - 1.0));
    }
    float _3018 = abs(in.m_1689.w);
    float _10174;
    if (_3018 > 0.0)
    {
        _10174 = _9863 * fast::min(_3018, 1.0);
    }
    else
    {
        _10174 = _9863;
    }
    float3 _10332;
    if (!_2908)
    {
        float _3034 = dot(_10034, _2938);
        float3 _10324;
        if (_226._m29.x > 0.5)
        {
            float _6142 = (_226._m29.z * _10034.x) - (_226._m29.w * _10034.z);
            float _6155 = (_226._m29.w * _10034.x) + (_226._m29.z * _10034.z);
            float _6173 = 1.09254801273345947265625 * _6142;
            spvUnsafeArray<float, 9> _8966 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10034.y, 0.48860299587249755859375 * _6155, 0.48860299587249755859375 * _6142, _6173 * _10034.y, (1.09254801273345947265625 * _10034.y) * _6155, 0.3153919875621795654296875 * (((3.0 * _6155) * _6155) - 1.0), _6173 * _6155, 0.546274006366729736328125 * ((_6142 * _6142) - (_10034.y * _10034.y)) });
            spvUnsafeArray<float, 9> _6087 = _8966;
            float3 _10323;
            _10323 = float3(0.0);
            for (int _10322 = 0; _10322 < 9; )
            {
                _10323 += (_1261.read(uint2((int2(496, 256) + int2(_10322, 0))), 0).xyz * _6087[_10322]);
                _10322++;
                continue;
            }
            _10324 = fast::max(_10323, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10324 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10034.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3084 = (_10020 * ((_10324 * _10174) + ((_2987 * fast::max(_3034, 0.0)) * _10076))) + ((_2987 * ((powr(fast::max(dot(_10034, _2950), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3034))) * _10076);
        float3 _10333;
        if (_226._m13.w > 0.5)
        {
            float2 _6258 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6286 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6258.y) * _226._m13.x) + _6258.x);
            uint _6288 = _6286 >> uint(2);
            uint _6290 = _6286 & 3u;
            uint _6294 = _2438._m0[_6288][_6290] & 65535u;
            uint _6296 = _2438._m0[_6288][_6290] >> uint(16);
            float3 _10334;
            _10334 = _3084;
            float3 _3165;
            spvUnsafeArray<float2, 3> _6704;
            spvUnsafeArray<float2, 3> _6705;
            spvUnsafeArray<float2, 3> _6917;
            spvUnsafeArray<float2, 3> _6918;
            for (uint _10331 = _6294; _10331 < (_6294 + _6296); _10334 = _3165, _10331++)
            {
                uint _6302 = _10331 / 3u;
                uint _6315 = (_2459._m0[_6302 >> uint(2)][_6302 & 3u] >> ((_10331 - (_6302 * 3u)) * 10u)) & 1023u;
                float3 _6332 = _2301._m0[_6315].xyz - in.m_2308;
                float _6335 = dot(_6332, _6332);
                float _6339 = _6335 * _2301._m0[_6315].w;
                float _6344 = fast::clamp(1.0 - (_6339 * _6339), 0.0, 1.0);
                float3 _6349 = _6332 * rsqrt(fast::max(_6335, 9.9999999392252902907785028219223e-09));
                float _6367 = fast::clamp((dot(-_6349, _2343._m0[_6315].xyz) * _2335._m0[_6315].w) + _2343._m0[_6315].w, 0.0, 1.0);
                float3 _6380 = _2335._m0[_6315].xyz * ((((_6344 * _6344) * _6367) * _6367) / fast::max(_6335, 9.9999997473787516355514526367188e-05));
                float3 _10557;
                if (_2961)
                {
                    float _10503;
                    do
                    {
                        uint _6416 = uint(_226._m21.z);
                        if (_6315 < _6416)
                        {
                            float _6438 = _226._m26[_6315].z * fast::max((_226._m15[_6315] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6462 = _226._m15[_6315] * float4((in.m_2308 + (_2956 * (_6438 * _226._m25.x))) + (_6349 * (_6438 * _226._m25.y)), 1.0);
                            float _6464 = _6462.w;
                            if (_6464 <= 0.0)
                            {
                                _10503 = 1.0;
                                break;
                            }
                            float3 _6473 = _6462.xyz / float3(_6464);
                            float _6475 = _6473.x;
                            bool _6476 = _6475 < 0.0;
                            bool _6483;
                            if (!_6476)
                            {
                                _6483 = _6475 > 1.0;
                            }
                            else
                            {
                                _6483 = _6476;
                            }
                            bool _6490;
                            if (!_6483)
                            {
                                _6490 = _6473.y < 0.0;
                            }
                            else
                            {
                                _6490 = _6483;
                            }
                            bool _6497;
                            if (!_6490)
                            {
                                _6497 = _6473.y > 1.0;
                            }
                            else
                            {
                                _6497 = _6490;
                            }
                            bool _6504;
                            if (!_6497)
                            {
                                _6504 = _6473.z > 1.0;
                            }
                            else
                            {
                                _6504 = _6497;
                            }
                            if (_6504)
                            {
                                _10503 = 1.0;
                                break;
                            }
                            float _6510 = _6473.z;
                            float2 _6676 = _226._m22.xy * 0.5;
                            float2 _6681 = _226._m26[_6315].xy + (_6473.xy * _226._m23.zw);
                            float4 _6694 = float4(_226._m26[_6315].xy + _6676, (_226._m26[_6315].xy + _226._m23.zw) - _6676);
                            float _10502;
                            do
                            {
                                int _6720 = int(_226._m22.z);
                                if (_6720 <= 0)
                                {
                                    float2 _6730 = fast::clamp(_6681, _6694.xy, _6694.zw);
                                    _10502 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6730, _6510).xy, _6510);
                                    break;
                                }
                                float2 _6743 = (_6681 / _226._m22.xy) + float2(0.5);
                                float2 _6744 = floor(_6743);
                                float2 _6749 = _6743 - _6744;
                                float2 _6752 = _6744 - float2(0.5);
                                bool _6756 = _6720 == 1;
                                if (_6756)
                                {
                                    float2 _6759 = _6749 * 2.0;
                                    _6704[0] = float2(3.0) - _6759;
                                    _6704[1] = float2(1.0) + _6759;
                                    _6705[0] = ((float2(2.0) - _6749) / _6704[0]) - float2(1.0);
                                    _6705[1] = (_6749 / _6704[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6786 = _6749 * 3.0;
                                    _6704[0] = float2(4.0) - _6786;
                                    _6704[1] = float2(7.0);
                                    _6704[2] = float2(1.0) + _6786;
                                    _6705[0] = ((float2(3.0) - (_6749 * 2.0)) / _6704[0]) - float2(2.0);
                                    _6705[1] = (float2(3.0) + _6749) / _6704[1];
                                    _6705[2] = (_6749 / _6704[2]) + float2(2.0);
                                }
                                int _10663 = _6756 ? 2 : 3;
                                int _10492;
                                float _10495;
                                _10495 = 0.0;
                                _10492 = 0;
                                float _10501;
                                for (; _10492 < _10663; _10495 = _10501, _10492++)
                                {
                                    _10501 = _10495;
                                    for (int _10498 = 0; _10498 < _10663; )
                                    {
                                        _10501 += ((_6704[_10498].x * _6704[_10492].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6752 + float2(_6705[_10498].x, _6705[_10492].y)), _6694.xy, _6694.zw), _6510).xy, _6510));
                                        _10498++;
                                        continue;
                                    }
                                }
                                _10502 = _10495 * (_6756 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10503 = _10502;
                            break;
                        }
                        uint _6520 = _6315 - _6416;
                        if (_6520 >= uint(_226._m21.w))
                        {
                            _10503 = 1.0;
                            break;
                        }
                        float _6541 = _226._m27[_6520].w * length(in.m_2308 - _226._m27[_6520].xyz);
                        float3 _6559 = ((in.m_2308 + (_2956 * (_6541 * _226._m25.x))) + (_6349 * (_6541 * _226._m25.y))) - _226._m27[_6520].xyz;
                        float3 _6561 = abs(_6559);
                        float _6563 = _6561.x;
                        float _6565 = _6561.y;
                        bool _6566 = _6563 >= _6565;
                        bool _6574;
                        if (_6566)
                        {
                            _6574 = _6563 >= _6561.z;
                        }
                        else
                        {
                            _6574 = _6566;
                        }
                        float _10477;
                        int _10479;
                        if (_6574)
                        {
                            _10479 = (_6559.x > 0.0) ? 0 : 1;
                            _10477 = _6563;
                        }
                        else
                        {
                            float _6586 = _6561.z;
                            bool _6587 = _6565 >= _6586;
                            int _10480;
                            if (_6587)
                            {
                                _10480 = (_6559.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10480 = (_6559.z > 0.0) ? 4 : 5;
                            }
                            _10479 = _10480;
                            _10477 = _6587 ? _6565 : _6586;
                        }
                        if (_10477 <= 0.0)
                        {
                            _10503 = 1.0;
                            break;
                        }
                        float2 _6624 = float2(dot(_6559, _904[_10479]), dot(_6559, _913[_10479])) / float2(_10477 * _226._m24.z);
                        float _6631 = _226._m28[_6520].z + (_226._m28[_6520].w / _10477);
                        if (_6631 > 1.0)
                        {
                            _10503 = 1.0;
                            break;
                        }
                        float2 _6649 = _226._m28[_6520].xy + (float2(float(spvSMod(_10479, 3)), float(_10479 / 3)) * _226._m24.xy);
                        float2 _6889 = _226._m22.xy * 0.5;
                        float2 _6894 = _6649 + (float2(0.5 + (0.5 * _6624.x), 0.5 - (0.5 * _6624.y)) * _226._m24.xy);
                        float4 _6907 = float4(_6649 + _6889, (_6649 + _226._m24.xy) - _6889);
                        float _10491;
                        do
                        {
                            int _6933 = int(_226._m22.z);
                            if (_6933 <= 0)
                            {
                                _10491 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_6894, _6907.xy, _6907.zw), _6631).xy, _6631);
                                break;
                            }
                            float2 _6956 = (_6894 / _226._m22.xy) + float2(0.5);
                            float2 _6957 = floor(_6956);
                            float2 _6962 = _6956 - _6957;
                            float2 _6965 = _6957 - float2(0.5);
                            bool _6969 = _6933 == 1;
                            if (_6969)
                            {
                                float2 _6972 = _6962 * 2.0;
                                _6917[0] = float2(3.0) - _6972;
                                _6917[1] = float2(1.0) + _6972;
                                _6918[0] = ((float2(2.0) - _6962) / _6917[0]) - float2(1.0);
                                _6918[1] = (_6962 / _6917[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _6999 = _6962 * 3.0;
                                _6917[0] = float2(4.0) - _6999;
                                _6917[1] = float2(7.0);
                                _6917[2] = float2(1.0) + _6999;
                                _6918[0] = ((float2(3.0) - (_6962 * 2.0)) / _6917[0]) - float2(2.0);
                                _6918[1] = (float2(3.0) + _6962) / _6917[1];
                                _6918[2] = (_6962 / _6917[2]) + float2(2.0);
                            }
                            int _10666 = _6969 ? 2 : 3;
                            int _10481;
                            float _10484;
                            _10484 = 0.0;
                            _10481 = 0;
                            float _10490;
                            for (; _10481 < _10666; _10484 = _10490, _10481++)
                            {
                                _10490 = _10484;
                                for (int _10487 = 0; _10487 < _10666; )
                                {
                                    _10490 += ((_6917[_10487].x * _6917[_10481].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6965 + float2(_6918[_10487].x, _6918[_10481].y)), _6907.xy, _6907.zw), _6631).xy, _6631));
                                    _10487++;
                                    continue;
                                }
                            }
                            _10491 = _10484 * (_6969 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10503 = _10491;
                        break;
                    } while(false);
                    _10557 = _6380 * _10503;
                }
                else
                {
                    _10557 = _6380;
                }
                float _3136 = dot(_10034, _6349);
                _3165 = _10334 + (((_10020 * fast::max(_3136, 0.0)) * _10557) + (_10557 * ((powr(fast::max(dot(_10034, fast::normalize(_6349 + _2945)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3136))));
            }
            _10333 = _10334;
        }
        else
        {
            _10333 = _3084;
        }
        _10332 = _10333;
    }
    else
    {
        float4 _9909;
        if (_2694)
        {
            float4 _9893;
            if (_9339.x > 0.0)
            {
                _9893 = _3174.sample(_1263, _9355, gradient2d(_9371.xy, _9371.zw)) * _9339.x;
            }
            else
            {
                _9893 = float4(0.0);
            }
            float4 _9907;
            if (_9339.y > 0.0)
            {
                _9907 = _9893 + (_3174.sample(_1263, _9393, gradient2d(_9410.xy, _9410.zw)) * _9339.y);
            }
            else
            {
                _9907 = _9893;
            }
            float4 _9908;
            if (_9339.z > 0.0)
            {
                _9908 = _9907 + (_3174.sample(_1263, _9434, gradient2d(_9453.xy, _9453.zw)) * _9339.z);
            }
            else
            {
                _9908 = _9907;
            }
            _9909 = _9908;
        }
        else
        {
            _9909 = _3174.sample(_1263, _2690);
        }
        float _3189 = fast::clamp(_1613._m4.x * _9909.z, 0.0, 1.0);
        float _3197 = fast::clamp(_1613._m4.y * _9909.y, 0.04500000178813934326171875, 1.0);
        float _10012;
        float _10025;
        if (_9924 > 0.0)
        {
            _10025 = mix(_3189, _9975.y, _9924);
            _10012 = mix(_3197, fast::max(_9975.x, 0.04500000178813934326171875), _9924);
        }
        else
        {
            _10025 = _3189;
            _10012 = _3197;
        }
        float _3216 = _10012 * _10012;
        float3 _3221 = _10020 * (1.0 - _10025);
        float3 _3227 = mix(float3(0.039999999105930328369140625), _10020, float3(_10025));
        bool _3231 = _9471 > 0.0;
        float3 _10061;
        if (_3231)
        {
            float3 _3236 = dfdx(in.m_2308);
            float3 _3238 = dfdy(in.m_2308);
            float3 _3239 = cross(_3236, _3238);
            float3 _10062;
            if (dot(_3239, _3239) > 9.9999996826552253889678874634872e-21)
            {
                _10062 = fast::normalize((fast::normalize(_3239) * ((dot(_3239, _2945) < 0.0) ? (-1.0) : 1.0)) + (_10034 - _2794));
            }
            else
            {
                _10062 = _10034;
            }
            _10061 = _10062;
        }
        else
        {
            _10061 = _10034;
        }
        float _3265 = fast::max(dot(_10061, _2945), 9.9999997473787516355514526367188e-05);
        float _3274 = dot(_10061, _2938);
        float _3275 = fast::clamp(_3274, 0.0, 1.0);
        float _3280 = fast::clamp(dot(_10061, _2950), 0.0, 1.0);
        float _3285 = fast::clamp(dot(_2945, _2950), 0.0, 1.0);
        float _10065;
        float _10066;
        if (_3231)
        {
            _10066 = fast::max(_3265, 0.5);
            _10065 = fast::max(_3285, 0.5);
        }
        else
        {
            _10066 = _3265;
            _10065 = _3285;
        }
        float3 _7162 = float3(1.0) - _3227;
        float3 _7165 = _3227 + (_7162 * powr(1.0 - _10065, 5.0));
        float _7172 = _3216 * _3216;
        float _7177 = _7172 - 1.0;
        float _7179 = ((_3280 * _3280) * _7177) + 1.0;
        float _7199 = 1.0 - _7172;
        float _7203 = sqrt(((_10066 * _10066) * _7199) + _7172);
        float3 _3331 = (((((float3(1.0) - _7165) * _3221) * fast::clamp(dot(_10034, _2938), 0.0, 1.0)) + (((_7165 * ((_7172 / ((3.1415927410125732421875 * _7179) * _7179)) * (0.5 / fast::max((_3275 * _7203) + (_10066 * sqrt(((_3275 * _3275) * _7199) + _7172)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3275)) * _2987) * _10076;
        float3 _10188;
        if (_3231)
        {
            _10188 = _3331 + (((((_3221 * _2987) * _10076) * _9471) * fast::clamp(-_3274, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2945, _2938), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10188 = _3331;
        }
        float3 _10110;
        float2 _10134;
        float3 _10146;
        if (_226._m29.x > 0.5)
        {
            float4 _7236 = _1367.sample(_1369, (((float2(_10066, _10012) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7295 = (_226._m29.z * _10034.x) - (_226._m29.w * _10034.z);
            float _7308 = (_226._m29.w * _10034.x) + (_226._m29.z * _10034.z);
            float _7326 = 1.09254801273345947265625 * _7295;
            spvUnsafeArray<float, 9> _8947 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10034.y, 0.48860299587249755859375 * _7308, 0.48860299587249755859375 * _7295, _7326 * _10034.y, (1.09254801273345947265625 * _10034.y) * _7308, 0.3153919875621795654296875 * (((3.0 * _7308) * _7308) - 1.0), _7326 * _7308, 0.546274006366729736328125 * ((_7295 * _7295) - (_10034.y * _10034.y)) });
            spvUnsafeArray<float, 9> _7240 = _8947;
            float3 _10092;
            _10092 = float3(0.0);
            for (int _10091 = 0; _10091 < 9; )
            {
                _10092 += (_1261.read(uint2((int2(496, 256) + int2(_10091, 0))), 0).xyz * _7240[_10091]);
                _10091++;
                continue;
            }
            float3 _3383 = reflect(-_2945, _10061);
            float _7421 = _3383.x;
            float _7426 = _3383.z;
            float2 _7458 = float2((precise::atan2((_226._m29.z * _7421) - (_226._m29.w * _7426), -((_226._m29.w * _7421) + (_226._m29.z * _7426))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3383.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7390 = _10012 * 5.0;
            int _7393 = min(int(_7390), 4);
            float2 _7479 = (_7458 * float2(_1323[_7393].zw)) - float2(0.5);
            float2 _7481 = floor(_7479);
            float2 _7484 = _7479 - _7481;
            int _7487 = int(_7481.x);
            int _7490 = int(_7481.y);
            int _10095;
            if (_7487 < 0)
            {
                _10095 = _7487 + _1323[_7393].z;
            }
            else
            {
                _10095 = _7487;
            }
            int _10096;
            if (_10095 >= _1323[_7393].z)
            {
                _10096 = _10095 - _1323[_7393].z;
            }
            else
            {
                _10096 = _10095;
            }
            int _7510 = _10096 + 1;
            int _10667 = (_7510 == _1323[_7393].z) ? 0 : _7510;
            int _7525 = min((_7490 + 1), (_1323[_7393].w - 1));
            int _7527 = max(_7490, 0);
            float3 _7580 = float3(_7484.x);
            int _7400 = _7393 + 1;
            float2 _7612 = (_7458 * float2(_1323[_7400].zw)) - float2(0.5);
            float2 _7614 = floor(_7612);
            float2 _7617 = _7612 - _7614;
            int _7620 = int(_7614.x);
            int _7623 = int(_7614.y);
            int _10102;
            if (_7620 < 0)
            {
                _10102 = _7620 + _1323[_7400].z;
            }
            else
            {
                _10102 = _7620;
            }
            int _10103;
            if (_10102 >= _1323[_7400].z)
            {
                _10103 = _10102 - _1323[_7400].z;
            }
            else
            {
                _10103 = _10102;
            }
            int _7643 = _10103 + 1;
            int _10668 = (_7643 == _1323[_7400].z) ? 0 : _7643;
            int _7658 = min((_7623 + 1), (_1323[_7400].w - 1));
            int _7660 = max(_7623, 0);
            float3 _7713 = float3(_7617.x);
            float3 _7415 = mix(mix(mix(_1261.read(uint2((_1323[_7393].xy + int2(_10096, _7527))), 0).xyz, _1261.read(uint2((_1323[_7393].xy + int2(_10667, _7527))), 0).xyz, _7580), mix(_1261.read(uint2((_1323[_7393].xy + int2(_10096, _7525))), 0).xyz, _1261.read(uint2((_1323[_7393].xy + int2(_10667, _7525))), 0).xyz, _7580), float3(_7484.y)), mix(mix(_1261.read(uint2((_1323[_7400].xy + int2(_10103, _7660))), 0).xyz, _1261.read(uint2((_1323[_7400].xy + int2(_10668, _7660))), 0).xyz, _7713), mix(_1261.read(uint2((_1323[_7400].xy + int2(_10103, _7658))), 0).xyz, _1261.read(uint2((_1323[_7400].xy + int2(_10668, _7658))), 0).xyz, _7713), float3(_7617.y)), float3(_7390 - float(_7393))) * _226._m29.y;
            _10146 = fast::max(_10092, float3(0.0)) * _226._m29.y;
            _10134 = _7236.xy;
            _10110 = _7415;
        }
        else
        {
            float4 _7731 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10012) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7733 = _7731.x;
            float3 _7768 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10034.y * 0.5) + 0.5)) * _226._m8.w;
            _10146 = _7768;
            _10134 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7733 * _7733, exp2((-9.27999973297119140625) * _10066)) * _7733) + _7731.y)) + _7731.zw;
            _10110 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_2945, _10061).y * 0.5) + 0.5)) * _226._m8.w, _7768, float3(_10012));
        }
        bool _3415;
        if (_2991)
        {
            _3415 = _226._m33.z > 0.5;
        }
        else
        {
            _3415 = _2991;
        }
        float3 _10155;
        if (_3415)
        {
            float3 _10131;
            do
            {
                float _7847 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2956, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10012));
                if (_7847 <= 0.0)
                {
                    _10131 = _10110;
                    break;
                }
                float4 _7872 = _226._m30 * float4(in.m_2308 + ((_10034 - (_226._m31.xyz * dot(_10034, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _7885 = ((float2(_7872.x, -_7872.y) / float2(_7872.w)) * 0.5) + float2(0.5);
                float _7889 = _226._m32.z * _10012;
                float3 _10129;
                float _10130;
                _10130 = 0.0;
                _10129 = float3(0.0);
                for (int _10128 = 0; _10128 < 12; )
                {
                    float _7896 = float(_10128);
                    float _7904 = _7896 * 2.3999631404876708984375;
                    float2 _7916 = _7885 + (float2(cos(_7904) * _226._m33.y, sin(_7904)) * (sqrt((_7896 + 0.5) * 0.083333335816860198974609375) * _7889));
                    float2 _7921 = fast::min(_7916, float2(1.0) - _7916);
                    float _7927 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_7921.x, _7921.y));
                    float4 _7935 = _2623.sample(_1263, fast::clamp(_7916, float2(0.0), float2(1.0)), level(0.0));
                    float3 _7937 = _7935.xyz;
                    _10130 += (_7935.w * _7927);
                    _10129 += ((_7937 / (float3(1.0) - fast::min(_7937, float3(0.99500000476837158203125)))) * _7927);
                    _10128++;
                    continue;
                }
                _10131 = mix(_10110, (_10129 * float3(0.083333335816860198974609375)) + (_10110 * (1.0 - (_10130 * 0.083333335816860198974609375))), float3(_7847));
                break;
            } while(false);
            _10155 = _10131;
        }
        else
        {
            _10155 = _10110;
        }
        float3 _3435 = (_3227 * _10134.x) + float3(_10134.y);
        float3 _3451 = _10188 + (((((float3(1.0) - _3435) * _3221) * _10146) + (_3435 * _10155)) * _10174);
        float3 _10335;
        if (_226._m13.w > 0.5)
        {
            float2 _8001 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8029 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8001.y) * _226._m13.x) + _8001.x);
            uint _8031 = _8029 >> uint(2);
            uint _8033 = _8029 & 3u;
            uint _8037 = _2438._m0[_8031][_8033] & 65535u;
            uint _8039 = _2438._m0[_8031][_8033] >> uint(16);
            float3 _10288;
            _10288 = _3451;
            float3 _3551;
            spvUnsafeArray<float2, 3> _8447;
            spvUnsafeArray<float2, 3> _8448;
            spvUnsafeArray<float2, 3> _8660;
            spvUnsafeArray<float2, 3> _8661;
            for (uint _10191 = _8037; _10191 < (_8037 + _8039); _10288 = _3551, _10191++)
            {
                uint _8045 = _10191 / 3u;
                uint _8058 = (_2459._m0[_8045 >> uint(2)][_8045 & 3u] >> ((_10191 - (_8045 * 3u)) * 10u)) & 1023u;
                float3 _8075 = _2301._m0[_8058].xyz - in.m_2308;
                float _8078 = dot(_8075, _8075);
                float _8082 = _8078 * _2301._m0[_8058].w;
                float _8087 = fast::clamp(1.0 - (_8082 * _8082), 0.0, 1.0);
                float3 _8092 = _8075 * rsqrt(fast::max(_8078, 9.9999999392252902907785028219223e-09));
                float _8110 = fast::clamp((dot(-_8092, _2343._m0[_8058].xyz) * _2335._m0[_8058].w) + _2343._m0[_8058].w, 0.0, 1.0);
                float3 _8123 = _2335._m0[_8058].xyz * ((((_8087 * _8087) * _8110) * _8110) / fast::max(_8078, 9.9999997473787516355514526367188e-05));
                float3 _10286;
                if (_2961)
                {
                    float _10218;
                    do
                    {
                        uint _8159 = uint(_226._m21.z);
                        if (_8058 < _8159)
                        {
                            float _8181 = _226._m26[_8058].z * fast::max((_226._m15[_8058] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8205 = _226._m15[_8058] * float4((in.m_2308 + (_2956 * (_8181 * _226._m25.x))) + (_8092 * (_8181 * _226._m25.y)), 1.0);
                            float _8207 = _8205.w;
                            if (_8207 <= 0.0)
                            {
                                _10218 = 1.0;
                                break;
                            }
                            float3 _8216 = _8205.xyz / float3(_8207);
                            float _8218 = _8216.x;
                            bool _8219 = _8218 < 0.0;
                            bool _8226;
                            if (!_8219)
                            {
                                _8226 = _8218 > 1.0;
                            }
                            else
                            {
                                _8226 = _8219;
                            }
                            bool _8233;
                            if (!_8226)
                            {
                                _8233 = _8216.y < 0.0;
                            }
                            else
                            {
                                _8233 = _8226;
                            }
                            bool _8240;
                            if (!_8233)
                            {
                                _8240 = _8216.y > 1.0;
                            }
                            else
                            {
                                _8240 = _8233;
                            }
                            bool _8247;
                            if (!_8240)
                            {
                                _8247 = _8216.z > 1.0;
                            }
                            else
                            {
                                _8247 = _8240;
                            }
                            if (_8247)
                            {
                                _10218 = 1.0;
                                break;
                            }
                            float _8253 = _8216.z;
                            float2 _8419 = _226._m22.xy * 0.5;
                            float2 _8424 = _226._m26[_8058].xy + (_8216.xy * _226._m23.zw);
                            float4 _8437 = float4(_226._m26[_8058].xy + _8419, (_226._m26[_8058].xy + _226._m23.zw) - _8419);
                            float _10217;
                            do
                            {
                                int _8463 = int(_226._m22.z);
                                if (_8463 <= 0)
                                {
                                    float2 _8473 = fast::clamp(_8424, _8437.xy, _8437.zw);
                                    _10217 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8473, _8253).xy, _8253);
                                    break;
                                }
                                float2 _8486 = (_8424 / _226._m22.xy) + float2(0.5);
                                float2 _8487 = floor(_8486);
                                float2 _8492 = _8486 - _8487;
                                float2 _8495 = _8487 - float2(0.5);
                                bool _8499 = _8463 == 1;
                                if (_8499)
                                {
                                    float2 _8502 = _8492 * 2.0;
                                    _8447[0] = float2(3.0) - _8502;
                                    _8447[1] = float2(1.0) + _8502;
                                    _8448[0] = ((float2(2.0) - _8492) / _8447[0]) - float2(1.0);
                                    _8448[1] = (_8492 / _8447[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8529 = _8492 * 3.0;
                                    _8447[0] = float2(4.0) - _8529;
                                    _8447[1] = float2(7.0);
                                    _8447[2] = float2(1.0) + _8529;
                                    _8448[0] = ((float2(3.0) - (_8492 * 2.0)) / _8447[0]) - float2(2.0);
                                    _8448[1] = (float2(3.0) + _8492) / _8447[1];
                                    _8448[2] = (_8492 / _8447[2]) + float2(2.0);
                                }
                                int _10670 = _8499 ? 2 : 3;
                                int _10207;
                                float _10210;
                                _10210 = 0.0;
                                _10207 = 0;
                                float _10216;
                                for (; _10207 < _10670; _10210 = _10216, _10207++)
                                {
                                    _10216 = _10210;
                                    for (int _10213 = 0; _10213 < _10670; )
                                    {
                                        _10216 += ((_8447[_10213].x * _8447[_10207].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8495 + float2(_8448[_10213].x, _8448[_10207].y)), _8437.xy, _8437.zw), _8253).xy, _8253));
                                        _10213++;
                                        continue;
                                    }
                                }
                                _10217 = _10210 * (_8499 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10218 = _10217;
                            break;
                        }
                        uint _8263 = _8058 - _8159;
                        if (_8263 >= uint(_226._m21.w))
                        {
                            _10218 = 1.0;
                            break;
                        }
                        float _8284 = _226._m27[_8263].w * length(in.m_2308 - _226._m27[_8263].xyz);
                        float3 _8302 = ((in.m_2308 + (_2956 * (_8284 * _226._m25.x))) + (_8092 * (_8284 * _226._m25.y))) - _226._m27[_8263].xyz;
                        float3 _8304 = abs(_8302);
                        float _8306 = _8304.x;
                        float _8308 = _8304.y;
                        bool _8309 = _8306 >= _8308;
                        bool _8317;
                        if (_8309)
                        {
                            _8317 = _8306 >= _8304.z;
                        }
                        else
                        {
                            _8317 = _8309;
                        }
                        float _10192;
                        int _10194;
                        if (_8317)
                        {
                            _10194 = (_8302.x > 0.0) ? 0 : 1;
                            _10192 = _8306;
                        }
                        else
                        {
                            float _8329 = _8304.z;
                            bool _8330 = _8308 >= _8329;
                            int _10195;
                            if (_8330)
                            {
                                _10195 = (_8302.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10195 = (_8302.z > 0.0) ? 4 : 5;
                            }
                            _10194 = _10195;
                            _10192 = _8330 ? _8308 : _8329;
                        }
                        if (_10192 <= 0.0)
                        {
                            _10218 = 1.0;
                            break;
                        }
                        float2 _8367 = float2(dot(_8302, _904[_10194]), dot(_8302, _913[_10194])) / float2(_10192 * _226._m24.z);
                        float _8374 = _226._m28[_8263].z + (_226._m28[_8263].w / _10192);
                        if (_8374 > 1.0)
                        {
                            _10218 = 1.0;
                            break;
                        }
                        float2 _8392 = _226._m28[_8263].xy + (float2(float(spvSMod(_10194, 3)), float(_10194 / 3)) * _226._m24.xy);
                        float2 _8632 = _226._m22.xy * 0.5;
                        float2 _8637 = _8392 + (float2(0.5 + (0.5 * _8367.x), 0.5 - (0.5 * _8367.y)) * _226._m24.xy);
                        float4 _8650 = float4(_8392 + _8632, (_8392 + _226._m24.xy) - _8632);
                        float _10206;
                        do
                        {
                            int _8676 = int(_226._m22.z);
                            if (_8676 <= 0)
                            {
                                _10206 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8637, _8650.xy, _8650.zw), _8374).xy, _8374);
                                break;
                            }
                            float2 _8699 = (_8637 / _226._m22.xy) + float2(0.5);
                            float2 _8700 = floor(_8699);
                            float2 _8705 = _8699 - _8700;
                            float2 _8708 = _8700 - float2(0.5);
                            bool _8712 = _8676 == 1;
                            if (_8712)
                            {
                                float2 _8715 = _8705 * 2.0;
                                _8660[0] = float2(3.0) - _8715;
                                _8660[1] = float2(1.0) + _8715;
                                _8661[0] = ((float2(2.0) - _8705) / _8660[0]) - float2(1.0);
                                _8661[1] = (_8705 / _8660[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8742 = _8705 * 3.0;
                                _8660[0] = float2(4.0) - _8742;
                                _8660[1] = float2(7.0);
                                _8660[2] = float2(1.0) + _8742;
                                _8661[0] = ((float2(3.0) - (_8705 * 2.0)) / _8660[0]) - float2(2.0);
                                _8661[1] = (float2(3.0) + _8705) / _8660[1];
                                _8661[2] = (_8705 / _8660[2]) + float2(2.0);
                            }
                            int _10673 = _8712 ? 2 : 3;
                            int _10196;
                            float _10199;
                            _10199 = 0.0;
                            _10196 = 0;
                            float _10205;
                            for (; _10196 < _10673; _10199 = _10205, _10196++)
                            {
                                _10205 = _10199;
                                for (int _10202 = 0; _10202 < _10673; )
                                {
                                    _10205 += ((_8660[_10202].x * _8660[_10196].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8708 + float2(_8661[_10202].x, _8661[_10196].y)), _8650.xy, _8650.zw), _8374).xy, _8374));
                                    _10202++;
                                    continue;
                                }
                            }
                            _10206 = _10199 * (_8712 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10218 = _10206;
                        break;
                    } while(false);
                    _10286 = _8123 * _10218;
                }
                else
                {
                    _10286 = _8123;
                }
                float3 _3503 = fast::normalize(_8092 + _2945);
                float _3508 = fast::clamp(dot(_10034, _8092), 0.0, 1.0);
                float _3513 = fast::clamp(dot(_10034, _3503), 0.0, 1.0);
                float3 _8847 = _3227 + (_7162 * powr(1.0 - fast::clamp(dot(_2945, _3503), 0.0, 1.0), 5.0));
                float _8861 = ((_3513 * _3513) * _7177) + 1.0;
                _3551 = _10288 + (((((float3(1.0) - _8847) * _3221) + ((_8847 * ((_7172 / ((3.1415927410125732421875 * _8861) * _8861)) * (0.5 / fast::max((_3508 * _7203) + (_10066 * sqrt(((_3508 * _3508) * _7199) + _7172)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3508) * _10286);
            }
            _10335 = _10288;
        }
        else
        {
            _10335 = _3451;
        }
        _10332 = _10335;
    }
    float4 _3568 = _3563.sample(_1263, _2690);
    float _3586 = -length(_2944);
    float _10377;
    if (_226._m9.w != 0.0)
    {
        float _3610 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10374;
        if (abs(_3610) < 9.9999997473787516355514526367188e-05)
        {
            _10374 = 1.0 - (0.5 * _3610);
        }
        else
        {
            _10374 = (1.0 - exp(fast::min(-_3610, 60.0))) / _3610;
        }
        _10377 = 1.0 - exp((_3586 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10374);
    }
    else
    {
        _10377 = 1.0 - exp(_3586 * _226._m7.w);
    }
    float3 _3661 = mix(mix(_10332, _10020, float3(_1613._m1.y)) + ((_1613._m5.xyz * _3568.xyz) * (float3(1.0) + in.m_2958.yzw)), _226._m7.xyz, float3(_10377));
    float3 _10378;
    if (_226._m33.w > 0.5)
    {
        _10378 = _3661 / (float3(1.0) + _3661);
    }
    else
    {
        _10378 = _3661;
    }
    out.m_3673 = float4(_10378, in.m_2709.w);
    float2 _10476;
    do
    {
        if (in.m_3683.w <= 0.0)
        {
            _10476 = float2(0.0);
            break;
        }
        _10476 = ((in.m_3683.xy / float2(in.m_3683.w)) - (in.m_3682.xy / float2(in.m_3682.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3681 = _10476;
    return out;
}

