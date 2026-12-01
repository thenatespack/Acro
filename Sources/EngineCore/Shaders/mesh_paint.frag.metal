// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c207ee4acc01d8c4
// glsl-fnv1a64: a46ad71f169736b6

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

constant float3 _9340 = {};
constant float2 _9372 = {};
constant float4 _9384 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3679 [[color(0)]];
    float2 m_3687 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_2954 [[user(locn5)]];
    float4 m_3688 [[user(locn6)]];
    float4 m_3689 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float4 m_2729 [[user(locn9)]];
    float4 m_3185 [[user(locn10)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3170 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3566 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9313;
    float3 _9327;
    float3 _9344;
    float2 _9360;
    float4 _9376;
    float2 _9398;
    float4 _9415;
    float2 _9439;
    float4 _9458;
    if (_2694)
    {
        float3 _3801 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3807 = fast::max(abs(_3801) - float3(0.5), float3(0.0));
        float3 _3810 = _3807 * _3807;
        float3 _3822 = _3810 / float3(fast::max((_3810.x + _3810.y) + _3810.z, 9.9999999392252902907785028219223e-09));
        float3 _3825 = in.m_1718 * _1613._m7.x;
        float3 _3827 = dfdx(in.m_1718);
        float3 _3829 = _3827 * _1613._m7.x;
        float3 _3831 = dfdy(in.m_1718);
        float3 _3833 = _3831 * _1613._m7.x;
        bool _3892 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9301;
        if (_3892)
        {
            _9301 = _3825.yz;
        }
        else
        {
            _9301 = float2(_3825.z, -_3825.y);
        }
        float2 _3841 = _9301 + _1613._m7.zw;
        bool _3909 = _1613._m7.y > 1.5;
        float2 _9302;
        if (_3909)
        {
            _9302 = _3825.zx;
        }
        else
        {
            _9302 = _3825.xz;
        }
        float2 _3846 = _9302 + _1613._m7.zw;
        float2 _9303;
        if (_3892)
        {
            _9303 = _3825.yx;
        }
        else
        {
            _9303 = float2(_3825.x, -_3825.y);
        }
        float2 _3851 = _9303 + _1613._m7.zw;
        float2 _9304;
        if (_3892)
        {
            _9304 = _3829.yz;
        }
        else
        {
            _9304 = float2(_3829.z, -_3829.y);
        }
        float2 _9305;
        if (_3892)
        {
            _9305 = _3833.yz;
        }
        else
        {
            _9305 = float2(_3833.z, -_3833.y);
        }
        float4 _3862 = float4(_9304, _9305);
        float2 _9306;
        if (_3909)
        {
            _9306 = _3829.zx;
        }
        else
        {
            _9306 = _3829.xz;
        }
        float2 _9307;
        if (_3909)
        {
            _9307 = _3833.zx;
        }
        else
        {
            _9307 = _3833.xz;
        }
        float4 _3873 = float4(_9306, _9307);
        float2 _9308;
        if (_3892)
        {
            _9308 = _3829.yx;
        }
        else
        {
            _9308 = float2(_3829.x, -_3829.y);
        }
        float2 _9309;
        if (_3892)
        {
            _9309 = _3833.yx;
        }
        else
        {
            _9309 = float2(_3833.x, -_3833.y);
        }
        float4 _3884 = float4(_9308, _9309);
        float _4048 = _3822.x;
        float4 _9310;
        if (_4048 > 0.0)
        {
            _9310 = _2700.sample(_1263, _3841, gradient2d(_3862.xy, _3862.zw)) * _4048;
        }
        else
        {
            _9310 = float4(0.0);
        }
        float _4067 = _3822.y;
        float4 _9311;
        if (_4067 > 0.0)
        {
            _9311 = _9310 + (_2700.sample(_1263, _3846, gradient2d(_3873.xy, _3873.zw)) * _4067);
        }
        else
        {
            _9311 = _9310;
        }
        float _4086 = _3822.z;
        float4 _9312;
        if (_4086 > 0.0)
        {
            _9312 = _9311 + (_2700.sample(_1263, _3851, gradient2d(_3884.xy, _3884.zw)) * _4086);
        }
        else
        {
            _9312 = _9311;
        }
        _9458 = _3884;
        _9439 = _3851;
        _9415 = _3873;
        _9398 = _3846;
        _9376 = _3862;
        _9360 = _3841;
        _9344 = _3822;
        _9327 = _3801;
        _9313 = _9312;
    }
    else
    {
        _9458 = _9384;
        _9439 = _9372;
        _9415 = _9384;
        _9398 = _9372;
        _9376 = _9384;
        _9360 = _9372;
        _9344 = _9340;
        _9327 = _9340;
        _9313 = _2700.sample(_1263, _2690);
    }
    float3 _2733 = ((in.m_2709.xyz * _1613._m0.xyz) * _9313.xyz) * in.m_2729.xyz;
    float3 _9316;
    if (_1613._m1.x > 0.5)
    {
        float2 _2748 = floor(in.m_2308.xz * float2(0.5));
        _9316 = _2733 * ((mod(abs(_2748.x + _2748.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9316 = _2733;
    }
    float3 _9570;
    float _9929;
    float2 _9980;
    if (_1613._m3.w > 0.5)
    {
        float3 _4163;
        float2 _4170;
        float _9314;
        do
        {
            float3 _4134 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4137 = floor(_4134 * float3(1.52587890625e-05));
            float3 _4142 = _4134 - (_4137 * 65536.0);
            float3 _4145 = floor(_4142 * float3(0.00390625));
            float3 _4153 = _4142 - (_4145 * 256.0);
            _4163 = (float3(_4153.x, _4145.x, _4137.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4170 = float2(_4153.y, _4145.y) * float2(0.0039215688593685626983642578125);
            float _4173 = _4137.y - 128.0;
            float _4179 = floor(_4173 * 0.03125) * 0.3333333432674407958984375;
            float3 _4185 = fast::normalize(in.m_1683);
            float _4189 = dot(_4185, in.m_1689.xyz);
            float _4201 = (_4189 / fast::max(length(in.m_1689.xyz - (_4185 * _4189)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4201) < (-2.0))
            {
                _9314 = 0.0;
                break;
            }
            float3 _4209 = in.m_1718 * (4.0 * exp2(mod(_4173, 32.0) * 0.3333333432674407958984375));
            float3 _4253 = floor(_4209);
            float3 _4256 = _4209 - _4253;
            float3 _4264 = (_4256 * _4256) * (float3(3.0) - (_4256 * 2.0));
            uint3 _4331 = uint3(int3(_4253));
            uint _4344 = (((_4331.x * 1597334677u) ^ (_4331.y * 3812015801u)) ^ (_4331.z * 2798796415u)) * 1597334677u;
            uint3 _4359 = uint3(int3(_4253 + float3(1.0, 0.0, 0.0)));
            uint _4372 = (((_4359.x * 1597334677u) ^ (_4359.y * 3812015801u)) ^ (_4359.z * 2798796415u)) * 1597334677u;
            float _4273 = _4264.x;
            uint3 _4387 = uint3(int3(_4253 + float3(0.0, 1.0, 0.0)));
            uint _4400 = (((_4387.x * 1597334677u) ^ (_4387.y * 3812015801u)) ^ (_4387.z * 2798796415u)) * 1597334677u;
            uint3 _4415 = uint3(int3(_4253 + float3(1.0, 1.0, 0.0)));
            uint _4428 = (((_4415.x * 1597334677u) ^ (_4415.y * 3812015801u)) ^ (_4415.z * 2798796415u)) * 1597334677u;
            float _4289 = _4264.y;
            uint3 _4443 = uint3(int3(_4253 + float3(0.0, 0.0, 1.0)));
            uint _4456 = (((_4443.x * 1597334677u) ^ (_4443.y * 3812015801u)) ^ (_4443.z * 2798796415u)) * 1597334677u;
            uint3 _4471 = uint3(int3(_4253 + float3(1.0, 0.0, 1.0)));
            uint _4484 = (((_4471.x * 1597334677u) ^ (_4471.y * 3812015801u)) ^ (_4471.z * 2798796415u)) * 1597334677u;
            uint3 _4499 = uint3(int3(_4253 + float3(0.0, 1.0, 1.0)));
            uint _4512 = (((_4499.x * 1597334677u) ^ (_4499.y * 3812015801u)) ^ (_4499.z * 2798796415u)) * 1597334677u;
            uint3 _4527 = uint3(int3(_4253 + float3(1.0)));
            uint _4540 = (((_4527.x * 1597334677u) ^ (_4527.y * 3812015801u)) ^ (_4527.z * 2798796415u)) * 1597334677u;
            float3 _4215 = (_4209 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4566 = floor(_4215);
            float3 _4569 = _4215 - _4566;
            float3 _4577 = (_4569 * _4569) * (float3(3.0) - (_4569 * 2.0));
            uint3 _4644 = uint3(int3(_4566));
            uint _4657 = (((_4644.x * 1597334677u) ^ (_4644.y * 3812015801u)) ^ (_4644.z * 2798796415u)) * 1597334677u;
            uint3 _4672 = uint3(int3(_4566 + float3(1.0, 0.0, 0.0)));
            uint _4685 = (((_4672.x * 1597334677u) ^ (_4672.y * 3812015801u)) ^ (_4672.z * 2798796415u)) * 1597334677u;
            float _4586 = _4577.x;
            uint3 _4700 = uint3(int3(_4566 + float3(0.0, 1.0, 0.0)));
            uint _4713 = (((_4700.x * 1597334677u) ^ (_4700.y * 3812015801u)) ^ (_4700.z * 2798796415u)) * 1597334677u;
            uint3 _4728 = uint3(int3(_4566 + float3(1.0, 1.0, 0.0)));
            uint _4741 = (((_4728.x * 1597334677u) ^ (_4728.y * 3812015801u)) ^ (_4728.z * 2798796415u)) * 1597334677u;
            float _4602 = _4577.y;
            uint3 _4756 = uint3(int3(_4566 + float3(0.0, 0.0, 1.0)));
            uint _4769 = (((_4756.x * 1597334677u) ^ (_4756.y * 3812015801u)) ^ (_4756.z * 2798796415u)) * 1597334677u;
            uint3 _4784 = uint3(int3(_4566 + float3(1.0, 0.0, 1.0)));
            uint _4797 = (((_4784.x * 1597334677u) ^ (_4784.y * 3812015801u)) ^ (_4784.z * 2798796415u)) * 1597334677u;
            uint3 _4812 = uint3(int3(_4566 + float3(0.0, 1.0, 1.0)));
            uint _4825 = (((_4812.x * 1597334677u) ^ (_4812.y * 3812015801u)) ^ (_4812.z * 2798796415u)) * 1597334677u;
            uint3 _4840 = uint3(int3(_4566 + float3(1.0)));
            uint _4853 = (((_4840.x * 1597334677u) ^ (_4840.y * 3812015801u)) ^ (_4840.z * 2798796415u)) * 1597334677u;
            float _4220 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4179);
            float _4224 = ((mix(mix(mix(float((_4344 ^ (_4344 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4372 ^ (_4372 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4273), mix(float((_4400 ^ (_4400 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4428 ^ (_4428 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4273), _4289), mix(mix(float((_4456 ^ (_4456 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4484 ^ (_4484 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4273), mix(float((_4512 ^ (_4512 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4540 ^ (_4540 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4273), _4289), _4264.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4657 ^ (_4657 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4685 ^ (_4685 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4586), mix(float((_4713 ^ (_4713 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4741 ^ (_4741 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4586), _4602), mix(mix(float((_4769 ^ (_4769 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4797 ^ (_4797 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4586), mix(float((_4825 ^ (_4825 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4853 ^ (_4853 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4586), _4602), _4577.z) * 0.3499999940395355224609375)) - 0.5;
            _9314 = smoothstep(-_4220, _4220, (_4201 + (-24.450000762939453125)) + (_4224 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4179)));
            break;
        } while(false);
        _9980 = _4170;
        _9929 = _9314;
        _9570 = mix(_9316, (in.m_2709.xyz * _4163) * mix(float3(1.0), _9313.xyz * 2.0, float3(0.5)), float3(_9314));
    }
    else
    {
        _9980 = float2(0.0);
        _9929 = 0.0;
        _9570 = _9316;
    }
    float3 _2790 = fast::normalize(in.m_1683);
    bool _2793 = _1613._m6.y > 0.5;
    float3 _9479;
    if (_2793 && _2694)
    {
        bool _4900 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _4903 = sign(_9327 + float3(9.9999999747524270787835121154785e-07));
        float3 _9431;
        if (_9344.x > 0.0)
        {
            bool3 _4909 = bool3(_4900);
            float3 _4910 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _4909);
            float3 _4913 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _4909);
            float3 _4918 = float3(_4903.x, 0.0, 0.0);
            float4 _5031 = _2083.sample(_1263, _9360, gradient2d(_9376.xy, _9376.zw));
            float3 _9387;
            if (_1613._m6.z > 0.5)
            {
                float2 _9386;
                if (_1613._m6.z > 1.5)
                {
                    _9386 = _5031.xw;
                }
                else
                {
                    _9386 = _5031.xy;
                }
                float2 _5093 = (_9386 * 2.0) - float2(1.0);
                _9387 = float3(_5093, sqrt(fast::clamp(1.0 - dot(_5093, _5093), 0.0, 1.0)));
            }
            else
            {
                _9387 = (_5031.xyz * 2.0) - float3(1.0);
            }
            float2 _5115 = _9387.xy * _1613._m4.z;
            float3 _9069 = _9387;
            _9069.x = _5115.x;
            _9069.y = _5115.y;
            float3 _5043 = float3(dot(_9327, _4910), dot(_9327, _4913), dot(_9327, _4918)) + float3(0.0, 0.0, 1.0);
            float3 _5045 = _9069 * float3(-1.0, -1.0, 1.0);
            float3 _5056 = ((_5043 * dot(_5043, _5045)) / float3(_5043.z)) - _5045;
            _9431 = (((_4910 * _5056.x) + (_4913 * _5056.y)) + (_4918 * _5056.z)) * _9344.x;
        }
        else
        {
            _9431 = float3(0.0);
        }
        float3 _9474;
        if (_9344.y > 0.0)
        {
            bool3 _4934 = bool3(_1613._m7.y > 1.5);
            float3 _4935 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _4934);
            float3 _4939 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _4934);
            float3 _4944 = float3(0.0, _4903.y, 0.0);
            float4 _5136 = _2083.sample(_1263, _9398, gradient2d(_9415.xy, _9415.zw));
            float3 _9425;
            if (_1613._m6.z > 0.5)
            {
                float2 _9424;
                if (_1613._m6.z > 1.5)
                {
                    _9424 = _5136.xw;
                }
                else
                {
                    _9424 = _5136.xy;
                }
                float2 _5198 = (_9424 * 2.0) - float2(1.0);
                _9425 = float3(_5198, sqrt(fast::clamp(1.0 - dot(_5198, _5198), 0.0, 1.0)));
            }
            else
            {
                _9425 = (_5136.xyz * 2.0) - float3(1.0);
            }
            float2 _5220 = _9425.xy * _1613._m4.z;
            float3 _9080 = _9425;
            _9080.x = _5220.x;
            _9080.y = _5220.y;
            float3 _5148 = float3(dot(_9327, _4935), dot(_9327, _4939), dot(_9327, _4944)) + float3(0.0, 0.0, 1.0);
            float3 _5150 = _9080 * float3(-1.0, -1.0, 1.0);
            float3 _5161 = ((_5148 * dot(_5148, _5150)) / float3(_5148.z)) - _5150;
            _9474 = _9431 + ((((_4935 * _5161.x) + (_4939 * _5161.y)) + (_4944 * _5161.z)) * _9344.y);
        }
        else
        {
            _9474 = _9431;
        }
        float3 _9475;
        if (_9344.z > 0.0)
        {
            bool3 _4959 = bool3(_4900);
            float3 _4960 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _4959);
            float3 _4963 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _4959);
            float3 _4968 = float3(0.0, 0.0, _4903.z);
            float4 _5241 = _2083.sample(_1263, _9439, gradient2d(_9458.xy, _9458.zw));
            float3 _9468;
            if (_1613._m6.z > 0.5)
            {
                float2 _9467;
                if (_1613._m6.z > 1.5)
                {
                    _9467 = _5241.xw;
                }
                else
                {
                    _9467 = _5241.xy;
                }
                float2 _5303 = (_9467 * 2.0) - float2(1.0);
                _9468 = float3(_5303, sqrt(fast::clamp(1.0 - dot(_5303, _5303), 0.0, 1.0)));
            }
            else
            {
                _9468 = (_5241.xyz * 2.0) - float3(1.0);
            }
            float2 _5325 = _9468.xy * _1613._m4.z;
            float3 _9091 = _9468;
            _9091.x = _5325.x;
            _9091.y = _5325.y;
            float3 _5253 = float3(dot(_9327, _4960), dot(_9327, _4963), dot(_9327, _4968)) + float3(0.0, 0.0, 1.0);
            float3 _5255 = _9091 * float3(-1.0, -1.0, 1.0);
            float3 _5266 = ((_5253 * dot(_5253, _5255)) / float3(_5253.z)) - _5255;
            _9475 = _9474 + ((((_4960 * _5266.x) + (_4963 * _5266.y)) + (_4968 * _5266.z)) * _9344.z);
        }
        else
        {
            _9475 = _9474;
        }
        float3 _4989 = cross(in.m_1826, in.m_1828);
        _9479 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _4989) * _9475) * ((dot(_4989, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9480;
        if (_2793)
        {
            float3 _2814 = in.m_1689.xyz - (_2790 * dot(_2790, in.m_1689.xyz));
            float3 _9481;
            if (dot(_2814, _2814) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2823 = fast::normalize(_2814);
                float4 _2838 = _2083.sample(_1263, _2690);
                float3 _9320;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9319;
                    if (_1613._m6.z > 1.5)
                    {
                        _9319 = _2838.xw;
                    }
                    else
                    {
                        _9319 = _2838.xy;
                    }
                    float2 _2859 = (_9319 * 2.0) - float2(1.0);
                    _9320 = float3(_2859, sqrt(fast::clamp(1.0 - dot(_2859, _2859), 0.0, 1.0)));
                }
                else
                {
                    _9320 = (_2838.xyz * 2.0) - float3(1.0);
                }
                float2 _2881 = _9320.xy * _1613._m4.z;
                _9481 = fast::normalize(((_2823 * _2881.x) + ((cross(_2790, _2823) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2881.y)) + (_2790 * _9320.z));
            }
            else
            {
                _9481 = _2790;
            }
            _9480 = _9481;
        }
        else
        {
            _9480 = _2790;
        }
        _9479 = _9480;
    }
    bool _2904 = _1613._m5.w > 0.5;
    float _9476;
    if (_2904)
    {
        _9476 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9476 = 0.0;
    }
    bool _2922;
    if (_2904)
    {
        _2922 = !gl_FrontFacing;
    }
    else
    {
        _2922 = _2904;
    }
    float3 _10039;
    if (_2922 && (_9476 <= 0.0))
    {
        _10039 = -_9479;
    }
    else
    {
        _10039 = _9479;
    }
    float3 _2934 = fast::normalize(_226._m4.xyz);
    float3 _2940 = _226._m6.xyz - in.m_2308;
    float3 _2941 = fast::normalize(_2940);
    float3 _2946 = fast::normalize(_2934 + _2941);
    float3 _2952 = _2790 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2957 = in.m_2954.x > 0.5;
    float3 _10025;
    float _10081;
    if ((_226._m5.w > 0.5) && _2957)
    {
        float _9537;
        float3 _9538;
        do
        {
            int _5351 = int(_226._m21.x);
            float _5359 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9482;
            _9482 = 0;
            for (;;)
            {
                bool _5365 = _9482 < (_5351 - 1);
                bool _5373;
                if (_5365)
                {
                    _5373 = _5359 > _226._m16[_9482];
                }
                else
                {
                    _5373 = _5365;
                }
                if (_5373)
                {
                    _9482++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5359 > _226._m16[_9482])
            {
                _9538 = float3(1.0);
                _9537 = 1.0;
                break;
            }
            float _9495;
            do
            {
                float4 _5475 = _226._m14[_9482] * float4(in.m_2308 + (_2952 * _226._m18[_9482]), 1.0);
                float _5478 = _5475.x;
                bool _5479 = _5478 < 0.0;
                bool _5486;
                if (!_5479)
                {
                    _5486 = _5478 > 1.0;
                }
                else
                {
                    _5486 = _5479;
                }
                bool _5493;
                if (!_5486)
                {
                    _5493 = _5475.y < 0.0;
                }
                else
                {
                    _5493 = _5486;
                }
                bool _5500;
                if (!_5493)
                {
                    _5500 = _5475.y > 1.0;
                }
                else
                {
                    _5500 = _5493;
                }
                if (_5500)
                {
                    _9495 = 1.0;
                    break;
                }
                float2 _5513 = float2(float(_9482 & 1), float(_9482 >> 1)) * _226._m23.xy;
                float _5520 = fast::min(_5475.z, 1.0) - _226._m19[_9482];
                float2 _5539 = _226._m22.xy * 0.5;
                float2 _5544 = _5513 + (_5475.xy * _226._m23.xy);
                float4 _5557 = float4(_5513 + _5539, (_5513 + _226._m23.xy) - _5539);
                float _9494;
                do
                {
                    int _5583 = int(_226._m22.z);
                    if (_5583 <= 0)
                    {
                        _9494 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5544, _5557.xy, _5557.zw), _5520).xy, _5520);
                        break;
                    }
                    float2 _5606 = (_5544 / _226._m22.xy) + float2(0.5);
                    float2 _5607 = floor(_5606);
                    float2 _5612 = _5606 - _5607;
                    float2 _5615 = _5607 - float2(0.5);
                    bool _5619 = _5583 == 1;
                    spvUnsafeArray<float2, 3> _5567;
                    spvUnsafeArray<float2, 3> _5568;
                    if (_5619)
                    {
                        float2 _5622 = _5612 * 2.0;
                        _5567[0] = float2(3.0) - _5622;
                        _5567[1] = float2(1.0) + _5622;
                        _5568[0] = ((float2(2.0) - _5612) / _5567[0]) - float2(1.0);
                        _5568[1] = (_5612 / _5567[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5649 = _5612 * 3.0;
                        _5567[0] = float2(4.0) - _5649;
                        _5567[1] = float2(7.0);
                        _5567[2] = float2(1.0) + _5649;
                        _5568[0] = ((float2(3.0) - (_5612 * 2.0)) / _5567[0]) - float2(2.0);
                        _5568[1] = (float2(3.0) + _5612) / _5567[1];
                        _5568[2] = (_5612 / _5567[2]) + float2(2.0);
                    }
                    int _10548 = _5619 ? 2 : 3;
                    int _9484;
                    float _9487;
                    _9487 = 0.0;
                    _9484 = 0;
                    float _9493;
                    for (; _9484 < _10548; _9487 = _9493, _9484++)
                    {
                        _9493 = _9487;
                        for (int _9490 = 0; _9490 < _10548; )
                        {
                            _9493 += ((_5567[_9490].x * _5567[_9484].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5615 + float2(_5568[_9490].x, _5568[_9484].y)), _5557.xy, _5557.zw), _5520).xy, _5520));
                            _9490++;
                            continue;
                        }
                    }
                    _9494 = _9487 * (_5619 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9495 = _9494;
                break;
            } while(false);
            float3 _9532;
            float _9535;
            if (_5359 > _226._m17[_9482])
            {
                float _5413 = (_5359 - _226._m17[_9482]) / (_226._m16[_9482] - _226._m17[_9482]);
                int _5415 = _9482 + 1;
                float3 _9533;
                float _9536;
                if (_5415 < _5351)
                {
                    float _9515;
                    do
                    {
                        float4 _5762 = _226._m14[_5415] * float4(in.m_2308 + (_2952 * _226._m18[_5415]), 1.0);
                        float _5765 = _5762.x;
                        bool _5766 = _5765 < 0.0;
                        bool _5773;
                        if (!_5766)
                        {
                            _5773 = _5765 > 1.0;
                        }
                        else
                        {
                            _5773 = _5766;
                        }
                        bool _5780;
                        if (!_5773)
                        {
                            _5780 = _5762.y < 0.0;
                        }
                        else
                        {
                            _5780 = _5773;
                        }
                        bool _5787;
                        if (!_5780)
                        {
                            _5787 = _5762.y > 1.0;
                        }
                        else
                        {
                            _5787 = _5780;
                        }
                        if (_5787)
                        {
                            _9515 = 1.0;
                            break;
                        }
                        float2 _5800 = float2(float(_5415 & 1), float(_5415 >> 1)) * _226._m23.xy;
                        float _5807 = fast::min(_5762.z, 1.0) - _226._m19[_5415];
                        float2 _5826 = _226._m22.xy * 0.5;
                        float2 _5831 = _5800 + (_5762.xy * _226._m23.xy);
                        float4 _5844 = float4(_5800 + _5826, (_5800 + _226._m23.xy) - _5826);
                        float _9514;
                        do
                        {
                            int _5870 = int(_226._m22.z);
                            if (_5870 <= 0)
                            {
                                _9514 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5831, _5844.xy, _5844.zw), _5807).xy, _5807);
                                break;
                            }
                            float2 _5893 = (_5831 / _226._m22.xy) + float2(0.5);
                            float2 _5894 = floor(_5893);
                            float2 _5899 = _5893 - _5894;
                            float2 _5902 = _5894 - float2(0.5);
                            bool _5906 = _5870 == 1;
                            spvUnsafeArray<float2, 3> _5854;
                            spvUnsafeArray<float2, 3> _5855;
                            if (_5906)
                            {
                                float2 _5909 = _5899 * 2.0;
                                _5854[0] = float2(3.0) - _5909;
                                _5854[1] = float2(1.0) + _5909;
                                _5855[0] = ((float2(2.0) - _5899) / _5854[0]) - float2(1.0);
                                _5855[1] = (_5899 / _5854[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _5936 = _5899 * 3.0;
                                _5854[0] = float2(4.0) - _5936;
                                _5854[1] = float2(7.0);
                                _5854[2] = float2(1.0) + _5936;
                                _5855[0] = ((float2(3.0) - (_5899 * 2.0)) / _5854[0]) - float2(2.0);
                                _5855[1] = (float2(3.0) + _5899) / _5854[1];
                                _5855[2] = (_5899 / _5854[2]) + float2(2.0);
                            }
                            int _10550 = _5906 ? 2 : 3;
                            int _9504;
                            float _9507;
                            _9507 = 0.0;
                            _9504 = 0;
                            float _9513;
                            for (; _9504 < _10550; _9507 = _9513, _9504++)
                            {
                                _9513 = _9507;
                                for (int _9510 = 0; _9510 < _10550; )
                                {
                                    _9513 += ((_5854[_9510].x * _5854[_9504].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5902 + float2(_5855[_9510].x, _5855[_9504].y)), _5844.xy, _5844.zw), _5807).xy, _5807));
                                    _9510++;
                                    continue;
                                }
                            }
                            _9514 = _9507 * (_5906 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9515 = _9514;
                        break;
                    } while(false);
                    _9536 = mix(_9495, _9515, _5413);
                    _9533 = mix(_600[_9482], _600[_5415], float3(_5413));
                }
                else
                {
                    _9536 = mix(_9495, 1.0, _5413);
                    _9533 = _600[_9482];
                }
                _9535 = _9536;
                _9532 = _9533;
            }
            else
            {
                _9535 = _9495;
                _9532 = _600[_9482];
            }
            _9538 = select(float3(1.0), _9532, bool3(_226._m22.w > 0.5));
            _9537 = _9535;
            break;
        } while(false);
        _10081 = _9537;
        _10025 = _9570 * _9538;
    }
    else
    {
        _10081 = 1.0;
        _10025 = _9570;
    }
    float3 _2983 = _226._m5.xyz * _226._m4.w;
    bool _2987 = _1613._m6.w > 0.5;
    float _9868;
    if (_2987)
    {
        _9868 = 1.0;
    }
    else
    {
        float4 _9867;
        if (_2694)
        {
            float4 _9791;
            if (_9344.x > 0.0)
            {
                _9791 = _2623.sample(_1263, _9360, gradient2d(_9376.xy, _9376.zw)) * _9344.x;
            }
            else
            {
                _9791 = float4(0.0);
            }
            float4 _9865;
            if (_9344.y > 0.0)
            {
                _9865 = _9791 + (_2623.sample(_1263, _9398, gradient2d(_9415.xy, _9415.zw)) * _9344.y);
            }
            else
            {
                _9865 = _9791;
            }
            float4 _9866;
            if (_9344.z > 0.0)
            {
                _9866 = _9865 + (_2623.sample(_1263, _9439, gradient2d(_9458.xy, _9458.zw)) * _9344.z);
            }
            else
            {
                _9866 = _9865;
            }
            _9867 = _9866;
        }
        else
        {
            _9867 = _2623.sample(_1263, _2690);
        }
        _9868 = 1.0 + (_1613._m4.w * (_9867.x - 1.0));
    }
    float _3014 = abs(in.m_1689.w);
    float _10179;
    if (_3014 > 0.0)
    {
        _10179 = _9868 * fast::min(_3014, 1.0);
    }
    else
    {
        _10179 = _9868;
    }
    float3 _10337;
    if (!_2904)
    {
        float _3030 = dot(_10039, _2934);
        float3 _10329;
        if (_226._m29.x > 0.5)
        {
            float _6148 = (_226._m29.z * _10039.x) - (_226._m29.w * _10039.z);
            float _6161 = (_226._m29.w * _10039.x) + (_226._m29.z * _10039.z);
            float _6179 = 1.09254801273345947265625 * _6148;
            spvUnsafeArray<float, 9> _8972 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10039.y, 0.48860299587249755859375 * _6161, 0.48860299587249755859375 * _6148, _6179 * _10039.y, (1.09254801273345947265625 * _10039.y) * _6161, 0.3153919875621795654296875 * (((3.0 * _6161) * _6161) - 1.0), _6179 * _6161, 0.546274006366729736328125 * ((_6148 * _6148) - (_10039.y * _10039.y)) });
            spvUnsafeArray<float, 9> _6093 = _8972;
            float3 _10328;
            _10328 = float3(0.0);
            for (int _10327 = 0; _10327 < 9; )
            {
                _10328 += (_1261.read(uint2((int2(496, 256) + int2(_10327, 0))), 0).xyz * _6093[_10327]);
                _10327++;
                continue;
            }
            _10329 = fast::max(_10328, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10329 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10039.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3080 = (_10025 * ((_10329 * _10179) + ((_2983 * fast::max(_3030, 0.0)) * _10081))) + ((_2983 * ((powr(fast::max(dot(_10039, _2946), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3030))) * _10081);
        float3 _10338;
        if (_226._m13.w > 0.5)
        {
            float2 _6264 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6292 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6264.y) * _226._m13.x) + _6264.x);
            uint _6294 = _6292 >> uint(2);
            uint _6296 = _6292 & 3u;
            uint _6300 = _2438._m0[_6294][_6296] & 65535u;
            uint _6302 = _2438._m0[_6294][_6296] >> uint(16);
            float3 _10339;
            _10339 = _3080;
            float3 _3161;
            spvUnsafeArray<float2, 3> _6710;
            spvUnsafeArray<float2, 3> _6711;
            spvUnsafeArray<float2, 3> _6923;
            spvUnsafeArray<float2, 3> _6924;
            for (uint _10336 = _6300; _10336 < (_6300 + _6302); _10339 = _3161, _10336++)
            {
                uint _6308 = _10336 / 3u;
                uint _6321 = (_2459._m0[_6308 >> uint(2)][_6308 & 3u] >> ((_10336 - (_6308 * 3u)) * 10u)) & 1023u;
                float3 _6338 = _2301._m0[_6321].xyz - in.m_2308;
                float _6341 = dot(_6338, _6338);
                float _6345 = _6341 * _2301._m0[_6321].w;
                float _6350 = fast::clamp(1.0 - (_6345 * _6345), 0.0, 1.0);
                float3 _6355 = _6338 * rsqrt(fast::max(_6341, 9.9999999392252902907785028219223e-09));
                float _6373 = fast::clamp((dot(-_6355, _2343._m0[_6321].xyz) * _2335._m0[_6321].w) + _2343._m0[_6321].w, 0.0, 1.0);
                float3 _6386 = _2335._m0[_6321].xyz * ((((_6350 * _6350) * _6373) * _6373) / fast::max(_6341, 9.9999997473787516355514526367188e-05));
                float3 _10465;
                if (_2957)
                {
                    float _10411;
                    do
                    {
                        uint _6422 = uint(_226._m21.z);
                        if (_6321 < _6422)
                        {
                            float _6444 = _226._m26[_6321].z * fast::max((_226._m15[_6321] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6468 = _226._m15[_6321] * float4((in.m_2308 + (_2952 * (_6444 * _226._m25.x))) + (_6355 * (_6444 * _226._m25.y)), 1.0);
                            float _6470 = _6468.w;
                            if (_6470 <= 0.0)
                            {
                                _10411 = 1.0;
                                break;
                            }
                            float3 _6479 = _6468.xyz / float3(_6470);
                            float _6481 = _6479.x;
                            bool _6482 = _6481 < 0.0;
                            bool _6489;
                            if (!_6482)
                            {
                                _6489 = _6481 > 1.0;
                            }
                            else
                            {
                                _6489 = _6482;
                            }
                            bool _6496;
                            if (!_6489)
                            {
                                _6496 = _6479.y < 0.0;
                            }
                            else
                            {
                                _6496 = _6489;
                            }
                            bool _6503;
                            if (!_6496)
                            {
                                _6503 = _6479.y > 1.0;
                            }
                            else
                            {
                                _6503 = _6496;
                            }
                            bool _6510;
                            if (!_6503)
                            {
                                _6510 = _6479.z > 1.0;
                            }
                            else
                            {
                                _6510 = _6503;
                            }
                            if (_6510)
                            {
                                _10411 = 1.0;
                                break;
                            }
                            float _6516 = _6479.z;
                            float2 _6682 = _226._m22.xy * 0.5;
                            float2 _6687 = _226._m26[_6321].xy + (_6479.xy * _226._m23.zw);
                            float4 _6700 = float4(_226._m26[_6321].xy + _6682, (_226._m26[_6321].xy + _226._m23.zw) - _6682);
                            float _10410;
                            do
                            {
                                int _6726 = int(_226._m22.z);
                                if (_6726 <= 0)
                                {
                                    float2 _6736 = fast::clamp(_6687, _6700.xy, _6700.zw);
                                    _10410 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6736, _6516).xy, _6516);
                                    break;
                                }
                                float2 _6749 = (_6687 / _226._m22.xy) + float2(0.5);
                                float2 _6750 = floor(_6749);
                                float2 _6755 = _6749 - _6750;
                                float2 _6758 = _6750 - float2(0.5);
                                bool _6762 = _6726 == 1;
                                if (_6762)
                                {
                                    float2 _6765 = _6755 * 2.0;
                                    _6710[0] = float2(3.0) - _6765;
                                    _6710[1] = float2(1.0) + _6765;
                                    _6711[0] = ((float2(2.0) - _6755) / _6710[0]) - float2(1.0);
                                    _6711[1] = (_6755 / _6710[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6792 = _6755 * 3.0;
                                    _6710[0] = float2(4.0) - _6792;
                                    _6710[1] = float2(7.0);
                                    _6710[2] = float2(1.0) + _6792;
                                    _6711[0] = ((float2(3.0) - (_6755 * 2.0)) / _6710[0]) - float2(2.0);
                                    _6711[1] = (float2(3.0) + _6755) / _6710[1];
                                    _6711[2] = (_6755 / _6710[2]) + float2(2.0);
                                }
                                int _10554 = _6762 ? 2 : 3;
                                int _10400;
                                float _10403;
                                _10403 = 0.0;
                                _10400 = 0;
                                float _10409;
                                for (; _10400 < _10554; _10403 = _10409, _10400++)
                                {
                                    _10409 = _10403;
                                    for (int _10406 = 0; _10406 < _10554; )
                                    {
                                        _10409 += ((_6710[_10406].x * _6710[_10400].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6758 + float2(_6711[_10406].x, _6711[_10400].y)), _6700.xy, _6700.zw), _6516).xy, _6516));
                                        _10406++;
                                        continue;
                                    }
                                }
                                _10410 = _10403 * (_6762 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10411 = _10410;
                            break;
                        }
                        uint _6526 = _6321 - _6422;
                        if (_6526 >= uint(_226._m21.w))
                        {
                            _10411 = 1.0;
                            break;
                        }
                        float _6547 = _226._m27[_6526].w * length(in.m_2308 - _226._m27[_6526].xyz);
                        float3 _6565 = ((in.m_2308 + (_2952 * (_6547 * _226._m25.x))) + (_6355 * (_6547 * _226._m25.y))) - _226._m27[_6526].xyz;
                        float3 _6567 = abs(_6565);
                        float _6569 = _6567.x;
                        float _6571 = _6567.y;
                        bool _6572 = _6569 >= _6571;
                        bool _6580;
                        if (_6572)
                        {
                            _6580 = _6569 >= _6567.z;
                        }
                        else
                        {
                            _6580 = _6572;
                        }
                        float _10385;
                        int _10387;
                        if (_6580)
                        {
                            _10387 = (_6565.x > 0.0) ? 0 : 1;
                            _10385 = _6569;
                        }
                        else
                        {
                            float _6592 = _6567.z;
                            bool _6593 = _6571 >= _6592;
                            int _10388;
                            if (_6593)
                            {
                                _10388 = (_6565.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10388 = (_6565.z > 0.0) ? 4 : 5;
                            }
                            _10387 = _10388;
                            _10385 = _6593 ? _6571 : _6592;
                        }
                        if (_10385 <= 0.0)
                        {
                            _10411 = 1.0;
                            break;
                        }
                        float2 _6630 = float2(dot(_6565, _904[_10387]), dot(_6565, _913[_10387])) / float2(_10385 * _226._m24.z);
                        float _6637 = _226._m28[_6526].z + (_226._m28[_6526].w / _10385);
                        if (_6637 > 1.0)
                        {
                            _10411 = 1.0;
                            break;
                        }
                        float2 _6655 = _226._m28[_6526].xy + (float2(float(spvSMod(_10387, 3)), float(_10387 / 3)) * _226._m24.xy);
                        float2 _6895 = _226._m22.xy * 0.5;
                        float2 _6900 = _6655 + (float2(0.5 + (0.5 * _6630.x), 0.5 - (0.5 * _6630.y)) * _226._m24.xy);
                        float4 _6913 = float4(_6655 + _6895, (_6655 + _226._m24.xy) - _6895);
                        float _10399;
                        do
                        {
                            int _6939 = int(_226._m22.z);
                            if (_6939 <= 0)
                            {
                                _10399 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_6900, _6913.xy, _6913.zw), _6637).xy, _6637);
                                break;
                            }
                            float2 _6962 = (_6900 / _226._m22.xy) + float2(0.5);
                            float2 _6963 = floor(_6962);
                            float2 _6968 = _6962 - _6963;
                            float2 _6971 = _6963 - float2(0.5);
                            bool _6975 = _6939 == 1;
                            if (_6975)
                            {
                                float2 _6978 = _6968 * 2.0;
                                _6923[0] = float2(3.0) - _6978;
                                _6923[1] = float2(1.0) + _6978;
                                _6924[0] = ((float2(2.0) - _6968) / _6923[0]) - float2(1.0);
                                _6924[1] = (_6968 / _6923[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7005 = _6968 * 3.0;
                                _6923[0] = float2(4.0) - _7005;
                                _6923[1] = float2(7.0);
                                _6923[2] = float2(1.0) + _7005;
                                _6924[0] = ((float2(3.0) - (_6968 * 2.0)) / _6923[0]) - float2(2.0);
                                _6924[1] = (float2(3.0) + _6968) / _6923[1];
                                _6924[2] = (_6968 / _6923[2]) + float2(2.0);
                            }
                            int _10557 = _6975 ? 2 : 3;
                            int _10389;
                            float _10392;
                            _10392 = 0.0;
                            _10389 = 0;
                            float _10398;
                            for (; _10389 < _10557; _10392 = _10398, _10389++)
                            {
                                _10398 = _10392;
                                for (int _10395 = 0; _10395 < _10557; )
                                {
                                    _10398 += ((_6923[_10395].x * _6923[_10389].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6971 + float2(_6924[_10395].x, _6924[_10389].y)), _6913.xy, _6913.zw), _6637).xy, _6637));
                                    _10395++;
                                    continue;
                                }
                            }
                            _10399 = _10392 * (_6975 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10411 = _10399;
                        break;
                    } while(false);
                    _10465 = _6386 * _10411;
                }
                else
                {
                    _10465 = _6386;
                }
                float _3132 = dot(_10039, _6355);
                _3161 = _10339 + (((_10025 * fast::max(_3132, 0.0)) * _10465) + (_10465 * ((powr(fast::max(dot(_10039, fast::normalize(_6355 + _2941)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3132))));
            }
            _10338 = _10339;
        }
        else
        {
            _10338 = _3080;
        }
        _10337 = _10338;
    }
    else
    {
        float4 _9914;
        if (_2694)
        {
            float4 _9898;
            if (_9344.x > 0.0)
            {
                _9898 = _3170.sample(_1263, _9360, gradient2d(_9376.xy, _9376.zw)) * _9344.x;
            }
            else
            {
                _9898 = float4(0.0);
            }
            float4 _9912;
            if (_9344.y > 0.0)
            {
                _9912 = _9898 + (_3170.sample(_1263, _9398, gradient2d(_9415.xy, _9415.zw)) * _9344.y);
            }
            else
            {
                _9912 = _9898;
            }
            float4 _9913;
            if (_9344.z > 0.0)
            {
                _9913 = _9912 + (_3170.sample(_1263, _9439, gradient2d(_9458.xy, _9458.zw)) * _9344.z);
            }
            else
            {
                _9913 = _9912;
            }
            _9914 = _9913;
        }
        else
        {
            _9914 = _3170.sample(_1263, _2690);
        }
        float _3189 = fast::clamp((_1613._m4.x * _9914.z) * in.m_3185.y, 0.0, 1.0);
        float _3200 = fast::clamp((_1613._m4.y * _9914.y) * in.m_3185.x, 0.04500000178813934326171875, 1.0);
        float _10017;
        float _10030;
        if (_9929 > 0.0)
        {
            _10030 = mix(_3189, _9980.y, _9929);
            _10017 = mix(_3200, fast::max(_9980.x, 0.04500000178813934326171875), _9929);
        }
        else
        {
            _10030 = _3189;
            _10017 = _3200;
        }
        float _3219 = _10017 * _10017;
        float3 _3224 = _10025 * (1.0 - _10030);
        float3 _3230 = mix(float3(0.039999999105930328369140625), _10025, float3(_10030));
        bool _3234 = _9476 > 0.0;
        float3 _10066;
        if (_3234)
        {
            float3 _3239 = dfdx(in.m_2308);
            float3 _3241 = dfdy(in.m_2308);
            float3 _3242 = cross(_3239, _3241);
            float3 _10067;
            if (dot(_3242, _3242) > 9.9999996826552253889678874634872e-21)
            {
                _10067 = fast::normalize((fast::normalize(_3242) * ((dot(_3242, _2941) < 0.0) ? (-1.0) : 1.0)) + (_10039 - _2790));
            }
            else
            {
                _10067 = _10039;
            }
            _10066 = _10067;
        }
        else
        {
            _10066 = _10039;
        }
        float _3268 = fast::max(dot(_10066, _2941), 9.9999997473787516355514526367188e-05);
        float _3277 = dot(_10066, _2934);
        float _3278 = fast::clamp(_3277, 0.0, 1.0);
        float _3283 = fast::clamp(dot(_10066, _2946), 0.0, 1.0);
        float _3288 = fast::clamp(dot(_2941, _2946), 0.0, 1.0);
        float _10070;
        float _10071;
        if (_3234)
        {
            _10071 = fast::max(_3268, 0.5);
            _10070 = fast::max(_3288, 0.5);
        }
        else
        {
            _10071 = _3268;
            _10070 = _3288;
        }
        float3 _7168 = float3(1.0) - _3230;
        float3 _7171 = _3230 + (_7168 * powr(1.0 - _10070, 5.0));
        float _7178 = _3219 * _3219;
        float _7183 = _7178 - 1.0;
        float _7185 = ((_3283 * _3283) * _7183) + 1.0;
        float _7205 = 1.0 - _7178;
        float _7209 = sqrt(((_10071 * _10071) * _7205) + _7178);
        float3 _3334 = (((((float3(1.0) - _7171) * _3224) * fast::clamp(dot(_10039, _2934), 0.0, 1.0)) + (((_7171 * ((_7178 / ((3.1415927410125732421875 * _7185) * _7185)) * (0.5 / fast::max((_3278 * _7209) + (_10071 * sqrt(((_3278 * _3278) * _7205) + _7178)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3278)) * _2983) * _10081;
        float3 _10193;
        if (_3234)
        {
            _10193 = _3334 + (((((_3224 * _2983) * _10081) * _9476) * fast::clamp(-_3277, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2941, _2934), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10193 = _3334;
        }
        float3 _10115;
        float2 _10139;
        float3 _10151;
        if (_226._m29.x > 0.5)
        {
            float4 _7242 = _1367.sample(_1369, (((float2(_10071, _10017) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7301 = (_226._m29.z * _10039.x) - (_226._m29.w * _10039.z);
            float _7314 = (_226._m29.w * _10039.x) + (_226._m29.z * _10039.z);
            float _7332 = 1.09254801273345947265625 * _7301;
            spvUnsafeArray<float, 9> _8953 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10039.y, 0.48860299587249755859375 * _7314, 0.48860299587249755859375 * _7301, _7332 * _10039.y, (1.09254801273345947265625 * _10039.y) * _7314, 0.3153919875621795654296875 * (((3.0 * _7314) * _7314) - 1.0), _7332 * _7314, 0.546274006366729736328125 * ((_7301 * _7301) - (_10039.y * _10039.y)) });
            spvUnsafeArray<float, 9> _7246 = _8953;
            float3 _10097;
            _10097 = float3(0.0);
            for (int _10096 = 0; _10096 < 9; )
            {
                _10097 += (_1261.read(uint2((int2(496, 256) + int2(_10096, 0))), 0).xyz * _7246[_10096]);
                _10096++;
                continue;
            }
            float3 _3386 = reflect(-_2941, _10066);
            float _7427 = _3386.x;
            float _7432 = _3386.z;
            float2 _7464 = float2((precise::atan2((_226._m29.z * _7427) - (_226._m29.w * _7432), -((_226._m29.w * _7427) + (_226._m29.z * _7432))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3386.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7396 = _10017 * 5.0;
            int _7399 = min(int(_7396), 4);
            float2 _7485 = (_7464 * float2(_1323[_7399].zw)) - float2(0.5);
            float2 _7487 = floor(_7485);
            float2 _7490 = _7485 - _7487;
            int _7493 = int(_7487.x);
            int _7496 = int(_7487.y);
            int _10100;
            if (_7493 < 0)
            {
                _10100 = _7493 + _1323[_7399].z;
            }
            else
            {
                _10100 = _7493;
            }
            int _10101;
            if (_10100 >= _1323[_7399].z)
            {
                _10101 = _10100 - _1323[_7399].z;
            }
            else
            {
                _10101 = _10100;
            }
            int _7516 = _10101 + 1;
            int _10558 = (_7516 == _1323[_7399].z) ? 0 : _7516;
            int _7531 = min((_7496 + 1), (_1323[_7399].w - 1));
            int _7533 = max(_7496, 0);
            float3 _7586 = float3(_7490.x);
            int _7406 = _7399 + 1;
            float2 _7618 = (_7464 * float2(_1323[_7406].zw)) - float2(0.5);
            float2 _7620 = floor(_7618);
            float2 _7623 = _7618 - _7620;
            int _7626 = int(_7620.x);
            int _7629 = int(_7620.y);
            int _10107;
            if (_7626 < 0)
            {
                _10107 = _7626 + _1323[_7406].z;
            }
            else
            {
                _10107 = _7626;
            }
            int _10108;
            if (_10107 >= _1323[_7406].z)
            {
                _10108 = _10107 - _1323[_7406].z;
            }
            else
            {
                _10108 = _10107;
            }
            int _7649 = _10108 + 1;
            int _10559 = (_7649 == _1323[_7406].z) ? 0 : _7649;
            int _7664 = min((_7629 + 1), (_1323[_7406].w - 1));
            int _7666 = max(_7629, 0);
            float3 _7719 = float3(_7623.x);
            float3 _7421 = mix(mix(mix(_1261.read(uint2((_1323[_7399].xy + int2(_10101, _7533))), 0).xyz, _1261.read(uint2((_1323[_7399].xy + int2(_10558, _7533))), 0).xyz, _7586), mix(_1261.read(uint2((_1323[_7399].xy + int2(_10101, _7531))), 0).xyz, _1261.read(uint2((_1323[_7399].xy + int2(_10558, _7531))), 0).xyz, _7586), float3(_7490.y)), mix(mix(_1261.read(uint2((_1323[_7406].xy + int2(_10108, _7666))), 0).xyz, _1261.read(uint2((_1323[_7406].xy + int2(_10559, _7666))), 0).xyz, _7719), mix(_1261.read(uint2((_1323[_7406].xy + int2(_10108, _7664))), 0).xyz, _1261.read(uint2((_1323[_7406].xy + int2(_10559, _7664))), 0).xyz, _7719), float3(_7623.y)), float3(_7396 - float(_7399))) * _226._m29.y;
            _10151 = fast::max(_10097, float3(0.0)) * _226._m29.y;
            _10139 = _7242.xy;
            _10115 = _7421;
        }
        else
        {
            float4 _7737 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10017) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7739 = _7737.x;
            float3 _7774 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10039.y * 0.5) + 0.5)) * _226._m8.w;
            _10151 = _7774;
            _10139 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7739 * _7739, exp2((-9.27999973297119140625) * _10071)) * _7739) + _7737.y)) + _7737.zw;
            _10115 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_2941, _10066).y * 0.5) + 0.5)) * _226._m8.w, _7774, float3(_10017));
        }
        bool _3418;
        if (_2987)
        {
            _3418 = _226._m33.z > 0.5;
        }
        else
        {
            _3418 = _2987;
        }
        float3 _10160;
        if (_3418)
        {
            float3 _10136;
            do
            {
                float _7853 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2952, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10017));
                if (_7853 <= 0.0)
                {
                    _10136 = _10115;
                    break;
                }
                float4 _7878 = _226._m30 * float4(in.m_2308 + ((_10039 - (_226._m31.xyz * dot(_10039, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _7891 = ((float2(_7878.x, -_7878.y) / float2(_7878.w)) * 0.5) + float2(0.5);
                float _7895 = _226._m32.z * _10017;
                float3 _10134;
                float _10135;
                _10135 = 0.0;
                _10134 = float3(0.0);
                for (int _10133 = 0; _10133 < 12; )
                {
                    float _7902 = float(_10133);
                    float _7910 = _7902 * 2.3999631404876708984375;
                    float2 _7922 = _7891 + (float2(cos(_7910) * _226._m33.y, sin(_7910)) * (sqrt((_7902 + 0.5) * 0.083333335816860198974609375) * _7895));
                    float2 _7927 = fast::min(_7922, float2(1.0) - _7922);
                    float _7933 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_7927.x, _7927.y));
                    float4 _7941 = _2623.sample(_1263, fast::clamp(_7922, float2(0.0), float2(1.0)), level(0.0));
                    float3 _7943 = _7941.xyz;
                    _10135 += (_7941.w * _7933);
                    _10134 += ((_7943 / (float3(1.0) - fast::min(_7943, float3(0.99500000476837158203125)))) * _7933);
                    _10133++;
                    continue;
                }
                _10136 = mix(_10115, (_10134 * float3(0.083333335816860198974609375)) + (_10115 * (1.0 - (_10135 * 0.083333335816860198974609375))), float3(_7853));
                break;
            } while(false);
            _10160 = _10136;
        }
        else
        {
            _10160 = _10115;
        }
        float3 _3438 = (_3230 * _10139.x) + float3(_10139.y);
        float3 _3454 = _10193 + (((((float3(1.0) - _3438) * _3224) * _10151) + (_3438 * _10160)) * _10179);
        float3 _10340;
        if (_226._m13.w > 0.5)
        {
            float2 _8007 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8035 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8007.y) * _226._m13.x) + _8007.x);
            uint _8037 = _8035 >> uint(2);
            uint _8039 = _8035 & 3u;
            uint _8043 = _2438._m0[_8037][_8039] & 65535u;
            uint _8045 = _2438._m0[_8037][_8039] >> uint(16);
            float3 _10293;
            _10293 = _3454;
            float3 _3554;
            spvUnsafeArray<float2, 3> _8453;
            spvUnsafeArray<float2, 3> _8454;
            spvUnsafeArray<float2, 3> _8666;
            spvUnsafeArray<float2, 3> _8667;
            for (uint _10196 = _8043; _10196 < (_8043 + _8045); _10293 = _3554, _10196++)
            {
                uint _8051 = _10196 / 3u;
                uint _8064 = (_2459._m0[_8051 >> uint(2)][_8051 & 3u] >> ((_10196 - (_8051 * 3u)) * 10u)) & 1023u;
                float3 _8081 = _2301._m0[_8064].xyz - in.m_2308;
                float _8084 = dot(_8081, _8081);
                float _8088 = _8084 * _2301._m0[_8064].w;
                float _8093 = fast::clamp(1.0 - (_8088 * _8088), 0.0, 1.0);
                float3 _8098 = _8081 * rsqrt(fast::max(_8084, 9.9999999392252902907785028219223e-09));
                float _8116 = fast::clamp((dot(-_8098, _2343._m0[_8064].xyz) * _2335._m0[_8064].w) + _2343._m0[_8064].w, 0.0, 1.0);
                float3 _8129 = _2335._m0[_8064].xyz * ((((_8093 * _8093) * _8116) * _8116) / fast::max(_8084, 9.9999997473787516355514526367188e-05));
                float3 _10291;
                if (_2957)
                {
                    float _10223;
                    do
                    {
                        uint _8165 = uint(_226._m21.z);
                        if (_8064 < _8165)
                        {
                            float _8187 = _226._m26[_8064].z * fast::max((_226._m15[_8064] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8211 = _226._m15[_8064] * float4((in.m_2308 + (_2952 * (_8187 * _226._m25.x))) + (_8098 * (_8187 * _226._m25.y)), 1.0);
                            float _8213 = _8211.w;
                            if (_8213 <= 0.0)
                            {
                                _10223 = 1.0;
                                break;
                            }
                            float3 _8222 = _8211.xyz / float3(_8213);
                            float _8224 = _8222.x;
                            bool _8225 = _8224 < 0.0;
                            bool _8232;
                            if (!_8225)
                            {
                                _8232 = _8224 > 1.0;
                            }
                            else
                            {
                                _8232 = _8225;
                            }
                            bool _8239;
                            if (!_8232)
                            {
                                _8239 = _8222.y < 0.0;
                            }
                            else
                            {
                                _8239 = _8232;
                            }
                            bool _8246;
                            if (!_8239)
                            {
                                _8246 = _8222.y > 1.0;
                            }
                            else
                            {
                                _8246 = _8239;
                            }
                            bool _8253;
                            if (!_8246)
                            {
                                _8253 = _8222.z > 1.0;
                            }
                            else
                            {
                                _8253 = _8246;
                            }
                            if (_8253)
                            {
                                _10223 = 1.0;
                                break;
                            }
                            float _8259 = _8222.z;
                            float2 _8425 = _226._m22.xy * 0.5;
                            float2 _8430 = _226._m26[_8064].xy + (_8222.xy * _226._m23.zw);
                            float4 _8443 = float4(_226._m26[_8064].xy + _8425, (_226._m26[_8064].xy + _226._m23.zw) - _8425);
                            float _10222;
                            do
                            {
                                int _8469 = int(_226._m22.z);
                                if (_8469 <= 0)
                                {
                                    float2 _8479 = fast::clamp(_8430, _8443.xy, _8443.zw);
                                    _10222 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8479, _8259).xy, _8259);
                                    break;
                                }
                                float2 _8492 = (_8430 / _226._m22.xy) + float2(0.5);
                                float2 _8493 = floor(_8492);
                                float2 _8498 = _8492 - _8493;
                                float2 _8501 = _8493 - float2(0.5);
                                bool _8505 = _8469 == 1;
                                if (_8505)
                                {
                                    float2 _8508 = _8498 * 2.0;
                                    _8453[0] = float2(3.0) - _8508;
                                    _8453[1] = float2(1.0) + _8508;
                                    _8454[0] = ((float2(2.0) - _8498) / _8453[0]) - float2(1.0);
                                    _8454[1] = (_8498 / _8453[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8535 = _8498 * 3.0;
                                    _8453[0] = float2(4.0) - _8535;
                                    _8453[1] = float2(7.0);
                                    _8453[2] = float2(1.0) + _8535;
                                    _8454[0] = ((float2(3.0) - (_8498 * 2.0)) / _8453[0]) - float2(2.0);
                                    _8454[1] = (float2(3.0) + _8498) / _8453[1];
                                    _8454[2] = (_8498 / _8453[2]) + float2(2.0);
                                }
                                int _10561 = _8505 ? 2 : 3;
                                int _10212;
                                float _10215;
                                _10215 = 0.0;
                                _10212 = 0;
                                float _10221;
                                for (; _10212 < _10561; _10215 = _10221, _10212++)
                                {
                                    _10221 = _10215;
                                    for (int _10218 = 0; _10218 < _10561; )
                                    {
                                        _10221 += ((_8453[_10218].x * _8453[_10212].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8501 + float2(_8454[_10218].x, _8454[_10212].y)), _8443.xy, _8443.zw), _8259).xy, _8259));
                                        _10218++;
                                        continue;
                                    }
                                }
                                _10222 = _10215 * (_8505 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10223 = _10222;
                            break;
                        }
                        uint _8269 = _8064 - _8165;
                        if (_8269 >= uint(_226._m21.w))
                        {
                            _10223 = 1.0;
                            break;
                        }
                        float _8290 = _226._m27[_8269].w * length(in.m_2308 - _226._m27[_8269].xyz);
                        float3 _8308 = ((in.m_2308 + (_2952 * (_8290 * _226._m25.x))) + (_8098 * (_8290 * _226._m25.y))) - _226._m27[_8269].xyz;
                        float3 _8310 = abs(_8308);
                        float _8312 = _8310.x;
                        float _8314 = _8310.y;
                        bool _8315 = _8312 >= _8314;
                        bool _8323;
                        if (_8315)
                        {
                            _8323 = _8312 >= _8310.z;
                        }
                        else
                        {
                            _8323 = _8315;
                        }
                        float _10197;
                        int _10199;
                        if (_8323)
                        {
                            _10199 = (_8308.x > 0.0) ? 0 : 1;
                            _10197 = _8312;
                        }
                        else
                        {
                            float _8335 = _8310.z;
                            bool _8336 = _8314 >= _8335;
                            int _10200;
                            if (_8336)
                            {
                                _10200 = (_8308.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10200 = (_8308.z > 0.0) ? 4 : 5;
                            }
                            _10199 = _10200;
                            _10197 = _8336 ? _8314 : _8335;
                        }
                        if (_10197 <= 0.0)
                        {
                            _10223 = 1.0;
                            break;
                        }
                        float2 _8373 = float2(dot(_8308, _904[_10199]), dot(_8308, _913[_10199])) / float2(_10197 * _226._m24.z);
                        float _8380 = _226._m28[_8269].z + (_226._m28[_8269].w / _10197);
                        if (_8380 > 1.0)
                        {
                            _10223 = 1.0;
                            break;
                        }
                        float2 _8398 = _226._m28[_8269].xy + (float2(float(spvSMod(_10199, 3)), float(_10199 / 3)) * _226._m24.xy);
                        float2 _8638 = _226._m22.xy * 0.5;
                        float2 _8643 = _8398 + (float2(0.5 + (0.5 * _8373.x), 0.5 - (0.5 * _8373.y)) * _226._m24.xy);
                        float4 _8656 = float4(_8398 + _8638, (_8398 + _226._m24.xy) - _8638);
                        float _10211;
                        do
                        {
                            int _8682 = int(_226._m22.z);
                            if (_8682 <= 0)
                            {
                                _10211 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8643, _8656.xy, _8656.zw), _8380).xy, _8380);
                                break;
                            }
                            float2 _8705 = (_8643 / _226._m22.xy) + float2(0.5);
                            float2 _8706 = floor(_8705);
                            float2 _8711 = _8705 - _8706;
                            float2 _8714 = _8706 - float2(0.5);
                            bool _8718 = _8682 == 1;
                            if (_8718)
                            {
                                float2 _8721 = _8711 * 2.0;
                                _8666[0] = float2(3.0) - _8721;
                                _8666[1] = float2(1.0) + _8721;
                                _8667[0] = ((float2(2.0) - _8711) / _8666[0]) - float2(1.0);
                                _8667[1] = (_8711 / _8666[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8748 = _8711 * 3.0;
                                _8666[0] = float2(4.0) - _8748;
                                _8666[1] = float2(7.0);
                                _8666[2] = float2(1.0) + _8748;
                                _8667[0] = ((float2(3.0) - (_8711 * 2.0)) / _8666[0]) - float2(2.0);
                                _8667[1] = (float2(3.0) + _8711) / _8666[1];
                                _8667[2] = (_8711 / _8666[2]) + float2(2.0);
                            }
                            int _10564 = _8718 ? 2 : 3;
                            int _10201;
                            float _10204;
                            _10204 = 0.0;
                            _10201 = 0;
                            float _10210;
                            for (; _10201 < _10564; _10204 = _10210, _10201++)
                            {
                                _10210 = _10204;
                                for (int _10207 = 0; _10207 < _10564; )
                                {
                                    _10210 += ((_8666[_10207].x * _8666[_10201].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8714 + float2(_8667[_10207].x, _8667[_10201].y)), _8656.xy, _8656.zw), _8380).xy, _8380));
                                    _10207++;
                                    continue;
                                }
                            }
                            _10211 = _10204 * (_8718 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10223 = _10211;
                        break;
                    } while(false);
                    _10291 = _8129 * _10223;
                }
                else
                {
                    _10291 = _8129;
                }
                float3 _3506 = fast::normalize(_8098 + _2941);
                float _3511 = fast::clamp(dot(_10039, _8098), 0.0, 1.0);
                float _3516 = fast::clamp(dot(_10039, _3506), 0.0, 1.0);
                float3 _8853 = _3230 + (_7168 * powr(1.0 - fast::clamp(dot(_2941, _3506), 0.0, 1.0), 5.0));
                float _8867 = ((_3516 * _3516) * _7183) + 1.0;
                _3554 = _10293 + (((((float3(1.0) - _8853) * _3224) + ((_8853 * ((_7178 / ((3.1415927410125732421875 * _8867) * _8867)) * (0.5 / fast::max((_3511 * _7209) + (_10071 * sqrt(((_3511 * _3511) * _7205) + _7178)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3511) * _10291);
            }
            _10340 = _10293;
        }
        else
        {
            _10340 = _3454;
        }
        _10337 = _10340;
    }
    float4 _3571 = _3566.sample(_1263, _2690);
    float _3592 = -length(_2940);
    float _10382;
    if (_226._m9.w != 0.0)
    {
        float _3616 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10379;
        if (abs(_3616) < 9.9999997473787516355514526367188e-05)
        {
            _10379 = 1.0 - (0.5 * _3616);
        }
        else
        {
            _10379 = (1.0 - exp(fast::min(-_3616, 60.0))) / _3616;
        }
        _10382 = 1.0 - exp((_3592 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10379);
    }
    else
    {
        _10382 = 1.0 - exp(_3592 * _226._m7.w);
    }
    float3 _3667 = mix(mix(_10337, _10025, float3(_1613._m1.y)) + (((_1613._m5.xyz * _3571.xyz) * (float3(1.0) + in.m_2954.yzw)) * in.m_3185.z), _226._m7.xyz, float3(_10382));
    float3 _10383;
    if (_226._m33.w > 0.5)
    {
        _10383 = _3667 / (float3(1.0) + _3667);
    }
    else
    {
        _10383 = _3667;
    }
    out.m_3679 = float4(_10383, ((in.m_2709.w * _1613._m0.w) * _9313.w) * in.m_2729.w);
    float2 _10384;
    do
    {
        if (in.m_3689.w <= 0.0)
        {
            _10384 = float2(0.0);
            break;
        }
        _10384 = ((in.m_3689.xy / float2(in.m_3689.w)) - (in.m_3688.xy / float2(in.m_3688.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3687 = _10384;
    return out;
}

