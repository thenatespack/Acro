// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: d3df088526cb9307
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

constant float3 _9520 = {};
constant float2 _9558 = {};
constant float4 _9573 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3782 [[color(0)]];
    float2 m_3790 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_3043 [[user(locn5)]];
    float4 m_3791 [[user(locn6)]];
    float4 m_3792 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3109 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3672 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9489;
    float3 _9507;
    float3 _9527;
    float2 _9546;
    float4 _9565;
    float2 _9590;
    float4 _9610;
    float2 _9637;
    float4 _9659;
    if (_2694)
    {
        float3 _3904 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3910 = fast::max(abs(_3904) - float3(0.5), float3(0.0));
        float3 _3913 = _3910 * _3910;
        float3 _3925 = _3913 / float3(fast::max((_3913.x + _3913.y) + _3913.z, 9.9999999392252902907785028219223e-09));
        float3 _3928 = in.m_1718 * _1613._m7.x;
        float3 _3930 = dfdx(in.m_1718);
        float3 _3932 = _3930 * _1613._m7.x;
        float3 _3934 = dfdy(in.m_1718);
        float3 _3936 = _3934 * _1613._m7.x;
        bool _3995 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9477;
        if (_3995)
        {
            _9477 = _3928.yz;
        }
        else
        {
            _9477 = float2(_3928.z, -_3928.y);
        }
        float2 _3944 = _9477 + _1613._m7.zw;
        bool _4012 = _1613._m7.y > 1.5;
        float2 _9478;
        if (_4012)
        {
            _9478 = _3928.zx;
        }
        else
        {
            _9478 = _3928.xz;
        }
        float2 _3949 = _9478 + _1613._m7.zw;
        float2 _9479;
        if (_3995)
        {
            _9479 = _3928.yx;
        }
        else
        {
            _9479 = float2(_3928.x, -_3928.y);
        }
        float2 _3954 = _9479 + _1613._m7.zw;
        float2 _9480;
        if (_3995)
        {
            _9480 = _3932.yz;
        }
        else
        {
            _9480 = float2(_3932.z, -_3932.y);
        }
        float2 _9481;
        if (_3995)
        {
            _9481 = _3936.yz;
        }
        else
        {
            _9481 = float2(_3936.z, -_3936.y);
        }
        float4 _3965 = float4(_9480, _9481);
        float2 _9482;
        if (_4012)
        {
            _9482 = _3932.zx;
        }
        else
        {
            _9482 = _3932.xz;
        }
        float2 _9483;
        if (_4012)
        {
            _9483 = _3936.zx;
        }
        else
        {
            _9483 = _3936.xz;
        }
        float4 _3976 = float4(_9482, _9483);
        float2 _9484;
        if (_3995)
        {
            _9484 = _3932.yx;
        }
        else
        {
            _9484 = float2(_3932.x, -_3932.y);
        }
        float2 _9485;
        if (_3995)
        {
            _9485 = _3936.yx;
        }
        else
        {
            _9485 = float2(_3936.x, -_3936.y);
        }
        float4 _3987 = float4(_9484, _9485);
        float _4151 = _3925.x;
        float4 _9486;
        if (_4151 > 0.0)
        {
            _9486 = _2700.sample(_1263, _3944, gradient2d(_3965.xy, _3965.zw)) * _4151;
        }
        else
        {
            _9486 = float4(0.0);
        }
        float _4170 = _3925.y;
        float4 _9487;
        if (_4170 > 0.0)
        {
            _9487 = _9486 + (_2700.sample(_1263, _3949, gradient2d(_3976.xy, _3976.zw)) * _4170);
        }
        else
        {
            _9487 = _9486;
        }
        float _4189 = _3925.z;
        float4 _9488;
        if (_4189 > 0.0)
        {
            _9488 = _9487 + (_2700.sample(_1263, _3954, gradient2d(_3987.xy, _3987.zw)) * _4189);
        }
        else
        {
            _9488 = _9487;
        }
        _9659 = _3987;
        _9637 = _3954;
        _9610 = _3976;
        _9590 = _3949;
        _9565 = _3965;
        _9546 = _3944;
        _9527 = _3925;
        _9507 = _3904;
        _9489 = _9488;
    }
    else
    {
        _9659 = _9573;
        _9637 = _9558;
        _9610 = _9573;
        _9590 = _9558;
        _9565 = _9573;
        _9546 = _9558;
        _9527 = _9520;
        _9507 = _9520;
        _9489 = _2700.sample(_1263, _2690);
    }
    float3 _2718 = (in.m_2709.xyz * _1613._m0.xyz) * _9489.xyz;
    if ((_1613._m0.w * _9489.w) < _1613._m6.x)
    {
        discard_fragment();
    }
    float3 _9492;
    if (_1613._m1.x > 0.5)
    {
        float2 _2752 = floor(in.m_2308.xz * float2(0.5));
        _9492 = _2718 * ((mod(abs(_2752.x + _2752.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9492 = _2718;
    }
    float3 _9774;
    float _10229;
    float2 _10288;
    if (_1613._m3.w > 0.5)
    {
        float3 _4266;
        float2 _4273;
        float _9490;
        do
        {
            float3 _4237 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4240 = floor(_4237 * float3(1.52587890625e-05));
            float3 _4245 = _4237 - (_4240 * 65536.0);
            float3 _4248 = floor(_4245 * float3(0.00390625));
            float3 _4256 = _4245 - (_4248 * 256.0);
            _4266 = (float3(_4256.x, _4248.x, _4240.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4273 = float2(_4256.y, _4248.y) * float2(0.0039215688593685626983642578125);
            float _4276 = _4240.y - 128.0;
            float _4282 = floor(_4276 * 0.03125) * 0.3333333432674407958984375;
            float3 _4288 = fast::normalize(in.m_1683);
            float _4292 = dot(_4288, in.m_1689.xyz);
            float _4304 = (_4292 / fast::max(length(in.m_1689.xyz - (_4288 * _4292)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4304) < (-2.0))
            {
                _9490 = 0.0;
                break;
            }
            float3 _4312 = in.m_1718 * (4.0 * exp2(mod(_4276, 32.0) * 0.3333333432674407958984375));
            float3 _4356 = floor(_4312);
            float3 _4359 = _4312 - _4356;
            float3 _4367 = (_4359 * _4359) * (float3(3.0) - (_4359 * 2.0));
            uint3 _4434 = uint3(int3(_4356));
            uint _4447 = (((_4434.x * 1597334677u) ^ (_4434.y * 3812015801u)) ^ (_4434.z * 2798796415u)) * 1597334677u;
            uint3 _4462 = uint3(int3(_4356 + float3(1.0, 0.0, 0.0)));
            uint _4475 = (((_4462.x * 1597334677u) ^ (_4462.y * 3812015801u)) ^ (_4462.z * 2798796415u)) * 1597334677u;
            float _4376 = _4367.x;
            uint3 _4490 = uint3(int3(_4356 + float3(0.0, 1.0, 0.0)));
            uint _4503 = (((_4490.x * 1597334677u) ^ (_4490.y * 3812015801u)) ^ (_4490.z * 2798796415u)) * 1597334677u;
            uint3 _4518 = uint3(int3(_4356 + float3(1.0, 1.0, 0.0)));
            uint _4531 = (((_4518.x * 1597334677u) ^ (_4518.y * 3812015801u)) ^ (_4518.z * 2798796415u)) * 1597334677u;
            float _4392 = _4367.y;
            uint3 _4546 = uint3(int3(_4356 + float3(0.0, 0.0, 1.0)));
            uint _4559 = (((_4546.x * 1597334677u) ^ (_4546.y * 3812015801u)) ^ (_4546.z * 2798796415u)) * 1597334677u;
            uint3 _4574 = uint3(int3(_4356 + float3(1.0, 0.0, 1.0)));
            uint _4587 = (((_4574.x * 1597334677u) ^ (_4574.y * 3812015801u)) ^ (_4574.z * 2798796415u)) * 1597334677u;
            uint3 _4602 = uint3(int3(_4356 + float3(0.0, 1.0, 1.0)));
            uint _4615 = (((_4602.x * 1597334677u) ^ (_4602.y * 3812015801u)) ^ (_4602.z * 2798796415u)) * 1597334677u;
            uint3 _4630 = uint3(int3(_4356 + float3(1.0)));
            uint _4643 = (((_4630.x * 1597334677u) ^ (_4630.y * 3812015801u)) ^ (_4630.z * 2798796415u)) * 1597334677u;
            float3 _4318 = (_4312 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4669 = floor(_4318);
            float3 _4672 = _4318 - _4669;
            float3 _4680 = (_4672 * _4672) * (float3(3.0) - (_4672 * 2.0));
            uint3 _4747 = uint3(int3(_4669));
            uint _4760 = (((_4747.x * 1597334677u) ^ (_4747.y * 3812015801u)) ^ (_4747.z * 2798796415u)) * 1597334677u;
            uint3 _4775 = uint3(int3(_4669 + float3(1.0, 0.0, 0.0)));
            uint _4788 = (((_4775.x * 1597334677u) ^ (_4775.y * 3812015801u)) ^ (_4775.z * 2798796415u)) * 1597334677u;
            float _4689 = _4680.x;
            uint3 _4803 = uint3(int3(_4669 + float3(0.0, 1.0, 0.0)));
            uint _4816 = (((_4803.x * 1597334677u) ^ (_4803.y * 3812015801u)) ^ (_4803.z * 2798796415u)) * 1597334677u;
            uint3 _4831 = uint3(int3(_4669 + float3(1.0, 1.0, 0.0)));
            uint _4844 = (((_4831.x * 1597334677u) ^ (_4831.y * 3812015801u)) ^ (_4831.z * 2798796415u)) * 1597334677u;
            float _4705 = _4680.y;
            uint3 _4859 = uint3(int3(_4669 + float3(0.0, 0.0, 1.0)));
            uint _4872 = (((_4859.x * 1597334677u) ^ (_4859.y * 3812015801u)) ^ (_4859.z * 2798796415u)) * 1597334677u;
            uint3 _4887 = uint3(int3(_4669 + float3(1.0, 0.0, 1.0)));
            uint _4900 = (((_4887.x * 1597334677u) ^ (_4887.y * 3812015801u)) ^ (_4887.z * 2798796415u)) * 1597334677u;
            uint3 _4915 = uint3(int3(_4669 + float3(0.0, 1.0, 1.0)));
            uint _4928 = (((_4915.x * 1597334677u) ^ (_4915.y * 3812015801u)) ^ (_4915.z * 2798796415u)) * 1597334677u;
            uint3 _4943 = uint3(int3(_4669 + float3(1.0)));
            uint _4956 = (((_4943.x * 1597334677u) ^ (_4943.y * 3812015801u)) ^ (_4943.z * 2798796415u)) * 1597334677u;
            float _4323 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4282);
            float _4327 = ((mix(mix(mix(float((_4447 ^ (_4447 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4475 ^ (_4475 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4376), mix(float((_4503 ^ (_4503 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4531 ^ (_4531 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4376), _4392), mix(mix(float((_4559 ^ (_4559 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4587 ^ (_4587 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4376), mix(float((_4615 ^ (_4615 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4643 ^ (_4643 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4376), _4392), _4367.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4760 ^ (_4760 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4788 ^ (_4788 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4689), mix(float((_4816 ^ (_4816 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4844 ^ (_4844 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4689), _4705), mix(mix(float((_4872 ^ (_4872 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4900 ^ (_4900 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4689), mix(float((_4928 ^ (_4928 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4956 ^ (_4956 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4689), _4705), _4680.z) * 0.3499999940395355224609375)) - 0.5;
            _9490 = smoothstep(-_4323, _4323, (_4304 + (-24.450000762939453125)) + (_4327 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4282)));
            break;
        } while(false);
        _10288 = _4273;
        _10229 = _9490;
        _9774 = mix(_9492, (in.m_2709.xyz * _4266) * mix(float3(1.0), _9489.xyz * 2.0, float3(0.5)), float3(_9490));
    }
    else
    {
        _10288 = float2(0.0);
        _10229 = 0.0;
        _9774 = _9492;
    }
    float3 _2794 = fast::normalize(in.m_1683);
    bool _2798 = _1613._m6.w < (-0.5);
    float3 _9496;
    float3 _9504;
    float4 _10127;
    if (_2798)
    {
        float4 _2808 = _2623.sample(_1263, in.m_2676);
        float3 _2818 = in.m_1689.xyz - (_2794 * dot(_2794, in.m_1689.xyz));
        float3 _9495;
        if (dot(_2818, _2818) > 9.9999999600419720025001879548654e-13)
        {
            float3 _2827 = fast::normalize(_2818);
            _9495 = fast::normalize(((_2827 * ((_2808.x * 2.0) - 1.0)) + ((cross(_2794, _2827) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * ((_2808.y * 2.0) - 1.0))) + (_2794 * ((_2808.z * 2.0) - 1.0)));
        }
        else
        {
            _9495 = _2794;
        }
        float3 _9522;
        if (_2694)
        {
            _9522 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * _9495);
        }
        else
        {
            _9522 = _9507;
        }
        _10127 = _2808;
        _9504 = _9522;
        _9496 = _9495;
    }
    else
    {
        _10127 = float4(0.5, 0.5, 1.0, 1.0);
        _9504 = _9507;
        _9496 = _2794;
    }
    bool _2883 = _1613._m6.y > 0.5;
    float3 _9682;
    if (_2883 && _2694)
    {
        bool _5003 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _5006 = sign(_9504 + float3(9.9999999747524270787835121154785e-07));
        float3 _9628;
        if (_9527.x > 0.0)
        {
            bool3 _5012 = bool3(_5003);
            float3 _5013 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5012);
            float3 _5016 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5012);
            float3 _5021 = float3(_5006.x, 0.0, 0.0);
            float4 _5134 = _2083.sample(_1263, _9546, gradient2d(_9565.xy, _9565.zw));
            float3 _9578;
            if (_1613._m6.z > 0.5)
            {
                float2 _9577;
                if (_1613._m6.z > 1.5)
                {
                    _9577 = _5134.xw;
                }
                else
                {
                    _9577 = _5134.xy;
                }
                float2 _5196 = (_9577 * 2.0) - float2(1.0);
                _9578 = float3(_5196, sqrt(fast::clamp(1.0 - dot(_5196, _5196), 0.0, 1.0)));
            }
            else
            {
                _9578 = (_5134.xyz * 2.0) - float3(1.0);
            }
            float2 _5218 = _9578.xy * _1613._m4.z;
            float3 _9237 = _9578;
            _9237.x = _5218.x;
            _9237.y = _5218.y;
            float3 _5146 = float3(dot(_9504, _5013), dot(_9504, _5016), dot(_9504, _5021)) + float3(0.0, 0.0, 1.0);
            float3 _5148 = _9237 * float3(-1.0, -1.0, 1.0);
            float3 _5159 = ((_5146 * dot(_5146, _5148)) / float3(_5146.z)) - _5148;
            _9628 = (((_5013 * _5159.x) + (_5016 * _5159.y)) + (_5021 * _5159.z)) * _9527.x;
        }
        else
        {
            _9628 = float3(0.0);
        }
        float3 _9677;
        if (_9527.y > 0.0)
        {
            bool3 _5037 = bool3(_1613._m7.y > 1.5);
            float3 _5038 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5037);
            float3 _5042 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5037);
            float3 _5047 = float3(0.0, _5006.y, 0.0);
            float4 _5239 = _2083.sample(_1263, _9590, gradient2d(_9610.xy, _9610.zw));
            float3 _9622;
            if (_1613._m6.z > 0.5)
            {
                float2 _9621;
                if (_1613._m6.z > 1.5)
                {
                    _9621 = _5239.xw;
                }
                else
                {
                    _9621 = _5239.xy;
                }
                float2 _5301 = (_9621 * 2.0) - float2(1.0);
                _9622 = float3(_5301, sqrt(fast::clamp(1.0 - dot(_5301, _5301), 0.0, 1.0)));
            }
            else
            {
                _9622 = (_5239.xyz * 2.0) - float3(1.0);
            }
            float2 _5323 = _9622.xy * _1613._m4.z;
            float3 _9248 = _9622;
            _9248.x = _5323.x;
            _9248.y = _5323.y;
            float3 _5251 = float3(dot(_9504, _5038), dot(_9504, _5042), dot(_9504, _5047)) + float3(0.0, 0.0, 1.0);
            float3 _5253 = _9248 * float3(-1.0, -1.0, 1.0);
            float3 _5264 = ((_5251 * dot(_5251, _5253)) / float3(_5251.z)) - _5253;
            _9677 = _9628 + ((((_5038 * _5264.x) + (_5042 * _5264.y)) + (_5047 * _5264.z)) * _9527.y);
        }
        else
        {
            _9677 = _9628;
        }
        float3 _9678;
        if (_9527.z > 0.0)
        {
            bool3 _5062 = bool3(_5003);
            float3 _5063 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5062);
            float3 _5066 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5062);
            float3 _5071 = float3(0.0, 0.0, _5006.z);
            float4 _5344 = _2083.sample(_1263, _9637, gradient2d(_9659.xy, _9659.zw));
            float3 _9671;
            if (_1613._m6.z > 0.5)
            {
                float2 _9670;
                if (_1613._m6.z > 1.5)
                {
                    _9670 = _5344.xw;
                }
                else
                {
                    _9670 = _5344.xy;
                }
                float2 _5406 = (_9670 * 2.0) - float2(1.0);
                _9671 = float3(_5406, sqrt(fast::clamp(1.0 - dot(_5406, _5406), 0.0, 1.0)));
            }
            else
            {
                _9671 = (_5344.xyz * 2.0) - float3(1.0);
            }
            float2 _5428 = _9671.xy * _1613._m4.z;
            float3 _9259 = _9671;
            _9259.x = _5428.x;
            _9259.y = _5428.y;
            float3 _5356 = float3(dot(_9504, _5063), dot(_9504, _5066), dot(_9504, _5071)) + float3(0.0, 0.0, 1.0);
            float3 _5358 = _9259 * float3(-1.0, -1.0, 1.0);
            float3 _5369 = ((_5356 * dot(_5356, _5358)) / float3(_5356.z)) - _5358;
            _9678 = _9677 + ((((_5063 * _5369.x) + (_5066 * _5369.y)) + (_5071 * _5369.z)) * _9527.z);
        }
        else
        {
            _9678 = _9677;
        }
        float3 _5092 = cross(in.m_1826, in.m_1828);
        _9682 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _5092) * _9678) * ((dot(_5092, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9683;
        if (_2883)
        {
            float3 _2904 = in.m_1689.xyz - (_9496 * dot(_9496, in.m_1689.xyz));
            float3 _9684;
            if (dot(_2904, _2904) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2912 = fast::normalize(_2904);
                float4 _2927 = _2083.sample(_1263, _2690);
                float3 _9499;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9498;
                    if (_1613._m6.z > 1.5)
                    {
                        _9498 = _2927.xw;
                    }
                    else
                    {
                        _9498 = _2927.xy;
                    }
                    float2 _2948 = (_9498 * 2.0) - float2(1.0);
                    _9499 = float3(_2948, sqrt(fast::clamp(1.0 - dot(_2948, _2948), 0.0, 1.0)));
                }
                else
                {
                    _9499 = (_2927.xyz * 2.0) - float3(1.0);
                }
                float2 _2970 = _9499.xy * _1613._m4.z;
                _9684 = fast::normalize(((_2912 * _2970.x) + ((cross(_9496, _2912) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2970.y)) + (_9496 * _9499.z));
            }
            else
            {
                _9684 = _9496;
            }
            _9683 = _9684;
        }
        else
        {
            _9683 = _9496;
        }
        _9682 = _9683;
    }
    bool _2993 = _1613._m5.w > 0.5;
    float _9679;
    if (_2993)
    {
        _9679 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9679 = 0.0;
    }
    bool _3011;
    if (_2993)
    {
        _3011 = !gl_FrontFacing;
    }
    else
    {
        _3011 = _2993;
    }
    float3 _10359;
    if (_3011 && (_9679 <= 0.0))
    {
        _10359 = -_9682;
    }
    else
    {
        _10359 = _9682;
    }
    float3 _3023 = fast::normalize(_226._m4.xyz);
    float3 _3029 = _226._m6.xyz - in.m_2308;
    float3 _3030 = fast::normalize(_3029);
    float3 _3035 = fast::normalize(_3023 + _3030);
    float3 _3041 = _2794 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3046 = in.m_3043.x > 0.5;
    float3 _10340;
    float _10406;
    if ((_226._m5.w > 0.5) && _3046)
    {
        float _9740;
        float3 _9741;
        do
        {
            int _5454 = int(_226._m21.x);
            float _5462 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9685;
            _9685 = 0;
            for (;;)
            {
                bool _5468 = _9685 < (_5454 - 1);
                bool _5476;
                if (_5468)
                {
                    _5476 = _5462 > _226._m16[_9685];
                }
                else
                {
                    _5476 = _5468;
                }
                if (_5476)
                {
                    _9685++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5462 > _226._m16[_9685])
            {
                _9741 = float3(1.0);
                _9740 = 1.0;
                break;
            }
            float _9698;
            do
            {
                float4 _5578 = _226._m14[_9685] * float4(in.m_2308 + (_3041 * _226._m18[_9685]), 1.0);
                float _5581 = _5578.x;
                bool _5582 = _5581 < 0.0;
                bool _5589;
                if (!_5582)
                {
                    _5589 = _5581 > 1.0;
                }
                else
                {
                    _5589 = _5582;
                }
                bool _5596;
                if (!_5589)
                {
                    _5596 = _5578.y < 0.0;
                }
                else
                {
                    _5596 = _5589;
                }
                bool _5603;
                if (!_5596)
                {
                    _5603 = _5578.y > 1.0;
                }
                else
                {
                    _5603 = _5596;
                }
                if (_5603)
                {
                    _9698 = 1.0;
                    break;
                }
                float2 _5616 = float2(float(_9685 & 1), float(_9685 >> 1)) * _226._m23.xy;
                float _5623 = fast::min(_5578.z, 1.0) - _226._m19[_9685];
                float2 _5642 = _226._m22.xy * 0.5;
                float2 _5647 = _5616 + (_5578.xy * _226._m23.xy);
                float4 _5660 = float4(_5616 + _5642, (_5616 + _226._m23.xy) - _5642);
                float _9697;
                do
                {
                    int _5686 = int(_226._m22.z);
                    if (_5686 <= 0)
                    {
                        _9697 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5647, _5660.xy, _5660.zw), _5623).xy, _5623);
                        break;
                    }
                    float2 _5709 = (_5647 / _226._m22.xy) + float2(0.5);
                    float2 _5710 = floor(_5709);
                    float2 _5715 = _5709 - _5710;
                    float2 _5718 = _5710 - float2(0.5);
                    bool _5722 = _5686 == 1;
                    spvUnsafeArray<float2, 3> _5670;
                    spvUnsafeArray<float2, 3> _5671;
                    if (_5722)
                    {
                        float2 _5725 = _5715 * 2.0;
                        _5670[0] = float2(3.0) - _5725;
                        _5670[1] = float2(1.0) + _5725;
                        _5671[0] = ((float2(2.0) - _5715) / _5670[0]) - float2(1.0);
                        _5671[1] = (_5715 / _5670[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5752 = _5715 * 3.0;
                        _5670[0] = float2(4.0) - _5752;
                        _5670[1] = float2(7.0);
                        _5670[2] = float2(1.0) + _5752;
                        _5671[0] = ((float2(3.0) - (_5715 * 2.0)) / _5670[0]) - float2(2.0);
                        _5671[1] = (float2(3.0) + _5715) / _5670[1];
                        _5671[2] = (_5715 / _5670[2]) + float2(2.0);
                    }
                    int _10999 = _5722 ? 2 : 3;
                    int _9687;
                    float _9690;
                    _9690 = 0.0;
                    _9687 = 0;
                    float _9696;
                    for (; _9687 < _10999; _9690 = _9696, _9687++)
                    {
                        _9696 = _9690;
                        for (int _9693 = 0; _9693 < _10999; )
                        {
                            _9696 += ((_5670[_9693].x * _5670[_9687].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5718 + float2(_5671[_9693].x, _5671[_9687].y)), _5660.xy, _5660.zw), _5623).xy, _5623));
                            _9693++;
                            continue;
                        }
                    }
                    _9697 = _9690 * (_5722 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9698 = _9697;
                break;
            } while(false);
            float3 _9735;
            float _9738;
            if (_5462 > _226._m17[_9685])
            {
                float _5516 = (_5462 - _226._m17[_9685]) / (_226._m16[_9685] - _226._m17[_9685]);
                int _5518 = _9685 + 1;
                float3 _9736;
                float _9739;
                if (_5518 < _5454)
                {
                    float _9718;
                    do
                    {
                        float4 _5865 = _226._m14[_5518] * float4(in.m_2308 + (_3041 * _226._m18[_5518]), 1.0);
                        float _5868 = _5865.x;
                        bool _5869 = _5868 < 0.0;
                        bool _5876;
                        if (!_5869)
                        {
                            _5876 = _5868 > 1.0;
                        }
                        else
                        {
                            _5876 = _5869;
                        }
                        bool _5883;
                        if (!_5876)
                        {
                            _5883 = _5865.y < 0.0;
                        }
                        else
                        {
                            _5883 = _5876;
                        }
                        bool _5890;
                        if (!_5883)
                        {
                            _5890 = _5865.y > 1.0;
                        }
                        else
                        {
                            _5890 = _5883;
                        }
                        if (_5890)
                        {
                            _9718 = 1.0;
                            break;
                        }
                        float2 _5903 = float2(float(_5518 & 1), float(_5518 >> 1)) * _226._m23.xy;
                        float _5910 = fast::min(_5865.z, 1.0) - _226._m19[_5518];
                        float2 _5929 = _226._m22.xy * 0.5;
                        float2 _5934 = _5903 + (_5865.xy * _226._m23.xy);
                        float4 _5947 = float4(_5903 + _5929, (_5903 + _226._m23.xy) - _5929);
                        float _9717;
                        do
                        {
                            int _5973 = int(_226._m22.z);
                            if (_5973 <= 0)
                            {
                                _9717 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5934, _5947.xy, _5947.zw), _5910).xy, _5910);
                                break;
                            }
                            float2 _5996 = (_5934 / _226._m22.xy) + float2(0.5);
                            float2 _5997 = floor(_5996);
                            float2 _6002 = _5996 - _5997;
                            float2 _6005 = _5997 - float2(0.5);
                            bool _6009 = _5973 == 1;
                            spvUnsafeArray<float2, 3> _5957;
                            spvUnsafeArray<float2, 3> _5958;
                            if (_6009)
                            {
                                float2 _6012 = _6002 * 2.0;
                                _5957[0] = float2(3.0) - _6012;
                                _5957[1] = float2(1.0) + _6012;
                                _5958[0] = ((float2(2.0) - _6002) / _5957[0]) - float2(1.0);
                                _5958[1] = (_6002 / _5957[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _6039 = _6002 * 3.0;
                                _5957[0] = float2(4.0) - _6039;
                                _5957[1] = float2(7.0);
                                _5957[2] = float2(1.0) + _6039;
                                _5958[0] = ((float2(3.0) - (_6002 * 2.0)) / _5957[0]) - float2(2.0);
                                _5958[1] = (float2(3.0) + _6002) / _5957[1];
                                _5958[2] = (_6002 / _5957[2]) + float2(2.0);
                            }
                            int _11001 = _6009 ? 2 : 3;
                            int _9707;
                            float _9710;
                            _9710 = 0.0;
                            _9707 = 0;
                            float _9716;
                            for (; _9707 < _11001; _9710 = _9716, _9707++)
                            {
                                _9716 = _9710;
                                for (int _9713 = 0; _9713 < _11001; )
                                {
                                    _9716 += ((_5957[_9713].x * _5957[_9707].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6005 + float2(_5958[_9713].x, _5958[_9707].y)), _5947.xy, _5947.zw), _5910).xy, _5910));
                                    _9713++;
                                    continue;
                                }
                            }
                            _9717 = _9710 * (_6009 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9718 = _9717;
                        break;
                    } while(false);
                    _9739 = mix(_9698, _9718, _5516);
                    _9736 = mix(_600[_9685], _600[_5518], float3(_5516));
                }
                else
                {
                    _9739 = mix(_9698, 1.0, _5516);
                    _9736 = _600[_9685];
                }
                _9738 = _9739;
                _9735 = _9736;
            }
            else
            {
                _9738 = _9698;
                _9735 = _600[_9685];
            }
            _9741 = select(float3(1.0), _9735, bool3(_226._m22.w > 0.5));
            _9740 = _9738;
            break;
        } while(false);
        _10406 = _9740;
        _10340 = _9774 * _9741;
    }
    else
    {
        _10406 = 1.0;
        _10340 = _9774;
    }
    float3 _3072 = _226._m5.xyz * _226._m4.w;
    bool _3076 = _1613._m6.w > 0.5;
    float _10074;
    if (_3076)
    {
        _10074 = 1.0;
    }
    else
    {
        float4 _10073;
        if (_2694)
        {
            float4 _9997;
            if (_9527.x > 0.0)
            {
                _9997 = _2623.sample(_1263, _9546, gradient2d(_9565.xy, _9565.zw)) * _9527.x;
            }
            else
            {
                _9997 = float4(0.0);
            }
            float4 _10071;
            if (_9527.y > 0.0)
            {
                _10071 = _9997 + (_2623.sample(_1263, _9590, gradient2d(_9610.xy, _9610.zw)) * _9527.y);
            }
            else
            {
                _10071 = _9997;
            }
            float4 _10072;
            if (_9527.z > 0.0)
            {
                _10072 = _10071 + (_2623.sample(_1263, _9637, gradient2d(_9659.xy, _9659.zw)) * _9527.z);
            }
            else
            {
                _10072 = _10071;
            }
            _10073 = _10072;
        }
        else
        {
            _10073 = _2623.sample(_1263, _2690);
        }
        _10074 = 1.0 + (_1613._m4.w * (_10073.x - 1.0));
    }
    float _10166;
    if (_2798)
    {
        float4 _10113;
        if (_2694)
        {
            float4 _10099;
            if (_9527.x > 0.0)
            {
                _10099 = _3109.sample(_1263, _9546, gradient2d(_9565.xy, _9565.zw)) * _9527.x;
            }
            else
            {
                _10099 = float4(0.0);
            }
            float4 _10111;
            if (_9527.y > 0.0)
            {
                _10111 = _10099 + (_3109.sample(_1263, _9590, gradient2d(_9610.xy, _9610.zw)) * _9527.y);
            }
            else
            {
                _10111 = _10099;
            }
            float4 _10112;
            if (_9527.z > 0.0)
            {
                _10112 = _10111 + (_3109.sample(_1263, _9637, gradient2d(_9659.xy, _9659.zw)) * _9527.z);
            }
            else
            {
                _10112 = _10111;
            }
            _10113 = _10112;
        }
        else
        {
            _10113 = _3109.sample(_1263, _2690);
        }
        _10166 = (1.0 + (_1613._m4.w * (_10113.x - 1.0))) * _10127.w;
    }
    else
    {
        _10166 = _10074;
    }
    float _3128 = abs(in.m_1689.w);
    float _10508;
    if (_3128 > 0.0)
    {
        _10508 = _10166 * fast::min(_3128, 1.0);
    }
    else
    {
        _10508 = _10166;
    }
    float3 _10666;
    if (!_2993)
    {
        float _3144 = dot(_10359, _3023);
        float3 _10658;
        if (_226._m29.x > 0.5)
        {
            float _6312 = (_226._m29.z * _10359.x) - (_226._m29.w * _10359.z);
            float _6325 = (_226._m29.w * _10359.x) + (_226._m29.z * _10359.z);
            float _6343 = 1.09254801273345947265625 * _6312;
            spvUnsafeArray<float, 9> _9136 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10359.y, 0.48860299587249755859375 * _6325, 0.48860299587249755859375 * _6312, _6343 * _10359.y, (1.09254801273345947265625 * _10359.y) * _6325, 0.3153919875621795654296875 * (((3.0 * _6325) * _6325) - 1.0), _6343 * _6325, 0.546274006366729736328125 * ((_6312 * _6312) - (_10359.y * _10359.y)) });
            spvUnsafeArray<float, 9> _6257 = _9136;
            float3 _10657;
            _10657 = float3(0.0);
            for (int _10656 = 0; _10656 < 9; )
            {
                _10657 += (_1261.read(uint2((int2(496, 256) + int2(_10656, 0))), 0).xyz * _6257[_10656]);
                _10656++;
                continue;
            }
            _10658 = fast::max(_10657, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10658 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10359.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3194 = (_10340 * ((_10658 * _10508) + ((_3072 * fast::max(_3144, 0.0)) * _10406))) + ((_3072 * ((powr(fast::max(dot(_10359, _3035), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3144))) * _10406);
        float3 _10667;
        if (_226._m13.w > 0.5)
        {
            float2 _6428 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6456 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6428.y) * _226._m13.x) + _6428.x);
            uint _6458 = _6456 >> uint(2);
            uint _6460 = _6456 & 3u;
            uint _6464 = _2438._m0[_6458][_6460] & 65535u;
            uint _6466 = _2438._m0[_6458][_6460] >> uint(16);
            float3 _10668;
            _10668 = _3194;
            float3 _3275;
            spvUnsafeArray<float2, 3> _6874;
            spvUnsafeArray<float2, 3> _6875;
            spvUnsafeArray<float2, 3> _7087;
            spvUnsafeArray<float2, 3> _7088;
            for (uint _10665 = _6464; _10665 < (_6464 + _6466); _10668 = _3275, _10665++)
            {
                uint _6472 = _10665 / 3u;
                uint _6485 = (_2459._m0[_6472 >> uint(2)][_6472 & 3u] >> ((_10665 - (_6472 * 3u)) * 10u)) & 1023u;
                float3 _6502 = _2301._m0[_6485].xyz - in.m_2308;
                float _6505 = dot(_6502, _6502);
                float _6509 = _6505 * _2301._m0[_6485].w;
                float _6514 = fast::clamp(1.0 - (_6509 * _6509), 0.0, 1.0);
                float3 _6519 = _6502 * rsqrt(fast::max(_6505, 9.9999999392252902907785028219223e-09));
                float _6537 = fast::clamp((dot(-_6519, _2343._m0[_6485].xyz) * _2335._m0[_6485].w) + _2343._m0[_6485].w, 0.0, 1.0);
                float3 _6550 = _2335._m0[_6485].xyz * ((((_6514 * _6514) * _6537) * _6537) / fast::max(_6505, 9.9999997473787516355514526367188e-05));
                float3 _10899;
                if (_3046)
                {
                    float _10845;
                    do
                    {
                        uint _6586 = uint(_226._m21.z);
                        if (_6485 < _6586)
                        {
                            float _6608 = _226._m26[_6485].z * fast::max((_226._m15[_6485] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6632 = _226._m15[_6485] * float4((in.m_2308 + (_3041 * (_6608 * _226._m25.x))) + (_6519 * (_6608 * _226._m25.y)), 1.0);
                            float _6634 = _6632.w;
                            if (_6634 <= 0.0)
                            {
                                _10845 = 1.0;
                                break;
                            }
                            float3 _6643 = _6632.xyz / float3(_6634);
                            float _6645 = _6643.x;
                            bool _6646 = _6645 < 0.0;
                            bool _6653;
                            if (!_6646)
                            {
                                _6653 = _6645 > 1.0;
                            }
                            else
                            {
                                _6653 = _6646;
                            }
                            bool _6660;
                            if (!_6653)
                            {
                                _6660 = _6643.y < 0.0;
                            }
                            else
                            {
                                _6660 = _6653;
                            }
                            bool _6667;
                            if (!_6660)
                            {
                                _6667 = _6643.y > 1.0;
                            }
                            else
                            {
                                _6667 = _6660;
                            }
                            bool _6674;
                            if (!_6667)
                            {
                                _6674 = _6643.z > 1.0;
                            }
                            else
                            {
                                _6674 = _6667;
                            }
                            if (_6674)
                            {
                                _10845 = 1.0;
                                break;
                            }
                            float _6680 = _6643.z;
                            float2 _6846 = _226._m22.xy * 0.5;
                            float2 _6851 = _226._m26[_6485].xy + (_6643.xy * _226._m23.zw);
                            float4 _6864 = float4(_226._m26[_6485].xy + _6846, (_226._m26[_6485].xy + _226._m23.zw) - _6846);
                            float _10844;
                            do
                            {
                                int _6890 = int(_226._m22.z);
                                if (_6890 <= 0)
                                {
                                    float2 _6900 = fast::clamp(_6851, _6864.xy, _6864.zw);
                                    _10844 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6900, _6680).xy, _6680);
                                    break;
                                }
                                float2 _6913 = (_6851 / _226._m22.xy) + float2(0.5);
                                float2 _6914 = floor(_6913);
                                float2 _6919 = _6913 - _6914;
                                float2 _6922 = _6914 - float2(0.5);
                                bool _6926 = _6890 == 1;
                                if (_6926)
                                {
                                    float2 _6929 = _6919 * 2.0;
                                    _6874[0] = float2(3.0) - _6929;
                                    _6874[1] = float2(1.0) + _6929;
                                    _6875[0] = ((float2(2.0) - _6919) / _6874[0]) - float2(1.0);
                                    _6875[1] = (_6919 / _6874[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6956 = _6919 * 3.0;
                                    _6874[0] = float2(4.0) - _6956;
                                    _6874[1] = float2(7.0);
                                    _6874[2] = float2(1.0) + _6956;
                                    _6875[0] = ((float2(3.0) - (_6919 * 2.0)) / _6874[0]) - float2(2.0);
                                    _6875[1] = (float2(3.0) + _6919) / _6874[1];
                                    _6875[2] = (_6919 / _6874[2]) + float2(2.0);
                                }
                                int _11005 = _6926 ? 2 : 3;
                                int _10834;
                                float _10837;
                                _10837 = 0.0;
                                _10834 = 0;
                                float _10843;
                                for (; _10834 < _11005; _10837 = _10843, _10834++)
                                {
                                    _10843 = _10837;
                                    for (int _10840 = 0; _10840 < _11005; )
                                    {
                                        _10843 += ((_6874[_10840].x * _6874[_10834].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6922 + float2(_6875[_10840].x, _6875[_10834].y)), _6864.xy, _6864.zw), _6680).xy, _6680));
                                        _10840++;
                                        continue;
                                    }
                                }
                                _10844 = _10837 * (_6926 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10845 = _10844;
                            break;
                        }
                        uint _6690 = _6485 - _6586;
                        if (_6690 >= uint(_226._m21.w))
                        {
                            _10845 = 1.0;
                            break;
                        }
                        float _6711 = _226._m27[_6690].w * length(in.m_2308 - _226._m27[_6690].xyz);
                        float3 _6729 = ((in.m_2308 + (_3041 * (_6711 * _226._m25.x))) + (_6519 * (_6711 * _226._m25.y))) - _226._m27[_6690].xyz;
                        float3 _6731 = abs(_6729);
                        float _6733 = _6731.x;
                        float _6735 = _6731.y;
                        bool _6736 = _6733 >= _6735;
                        bool _6744;
                        if (_6736)
                        {
                            _6744 = _6733 >= _6731.z;
                        }
                        else
                        {
                            _6744 = _6736;
                        }
                        float _10819;
                        int _10821;
                        if (_6744)
                        {
                            _10821 = (_6729.x > 0.0) ? 0 : 1;
                            _10819 = _6733;
                        }
                        else
                        {
                            float _6756 = _6731.z;
                            bool _6757 = _6735 >= _6756;
                            int _10822;
                            if (_6757)
                            {
                                _10822 = (_6729.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10822 = (_6729.z > 0.0) ? 4 : 5;
                            }
                            _10821 = _10822;
                            _10819 = _6757 ? _6735 : _6756;
                        }
                        if (_10819 <= 0.0)
                        {
                            _10845 = 1.0;
                            break;
                        }
                        float2 _6794 = float2(dot(_6729, _904[_10821]), dot(_6729, _913[_10821])) / float2(_10819 * _226._m24.z);
                        float _6801 = _226._m28[_6690].z + (_226._m28[_6690].w / _10819);
                        if (_6801 > 1.0)
                        {
                            _10845 = 1.0;
                            break;
                        }
                        float2 _6819 = _226._m28[_6690].xy + (float2(float(spvSMod(_10821, 3)), float(_10821 / 3)) * _226._m24.xy);
                        float2 _7059 = _226._m22.xy * 0.5;
                        float2 _7064 = _6819 + (float2(0.5 + (0.5 * _6794.x), 0.5 - (0.5 * _6794.y)) * _226._m24.xy);
                        float4 _7077 = float4(_6819 + _7059, (_6819 + _226._m24.xy) - _7059);
                        float _10833;
                        do
                        {
                            int _7103 = int(_226._m22.z);
                            if (_7103 <= 0)
                            {
                                _10833 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_7064, _7077.xy, _7077.zw), _6801).xy, _6801);
                                break;
                            }
                            float2 _7126 = (_7064 / _226._m22.xy) + float2(0.5);
                            float2 _7127 = floor(_7126);
                            float2 _7132 = _7126 - _7127;
                            float2 _7135 = _7127 - float2(0.5);
                            bool _7139 = _7103 == 1;
                            if (_7139)
                            {
                                float2 _7142 = _7132 * 2.0;
                                _7087[0] = float2(3.0) - _7142;
                                _7087[1] = float2(1.0) + _7142;
                                _7088[0] = ((float2(2.0) - _7132) / _7087[0]) - float2(1.0);
                                _7088[1] = (_7132 / _7087[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7169 = _7132 * 3.0;
                                _7087[0] = float2(4.0) - _7169;
                                _7087[1] = float2(7.0);
                                _7087[2] = float2(1.0) + _7169;
                                _7088[0] = ((float2(3.0) - (_7132 * 2.0)) / _7087[0]) - float2(2.0);
                                _7088[1] = (float2(3.0) + _7132) / _7087[1];
                                _7088[2] = (_7132 / _7087[2]) + float2(2.0);
                            }
                            int _11008 = _7139 ? 2 : 3;
                            int _10823;
                            float _10826;
                            _10826 = 0.0;
                            _10823 = 0;
                            float _10832;
                            for (; _10823 < _11008; _10826 = _10832, _10823++)
                            {
                                _10832 = _10826;
                                for (int _10829 = 0; _10829 < _11008; )
                                {
                                    _10832 += ((_7087[_10829].x * _7087[_10823].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_7135 + float2(_7088[_10829].x, _7088[_10823].y)), _7077.xy, _7077.zw), _6801).xy, _6801));
                                    _10829++;
                                    continue;
                                }
                            }
                            _10833 = _10826 * (_7139 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10845 = _10833;
                        break;
                    } while(false);
                    _10899 = _6550 * _10845;
                }
                else
                {
                    _10899 = _6550;
                }
                float _3246 = dot(_10359, _6519);
                _3275 = _10668 + (((_10340 * fast::max(_3246, 0.0)) * _10899) + (_10899 * ((powr(fast::max(dot(_10359, fast::normalize(_6519 + _3030)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3246))));
            }
            _10667 = _10668;
        }
        else
        {
            _10667 = _3194;
        }
        _10666 = _10667;
    }
    else
    {
        float4 _10212;
        if (_2694)
        {
            float4 _10196;
            if (_9527.x > 0.0)
            {
                _10196 = _3109.sample(_1263, _9546, gradient2d(_9565.xy, _9565.zw)) * _9527.x;
            }
            else
            {
                _10196 = float4(0.0);
            }
            float4 _10210;
            if (_9527.y > 0.0)
            {
                _10210 = _10196 + (_3109.sample(_1263, _9590, gradient2d(_9610.xy, _9610.zw)) * _9527.y);
            }
            else
            {
                _10210 = _10196;
            }
            float4 _10211;
            if (_9527.z > 0.0)
            {
                _10211 = _10210 + (_3109.sample(_1263, _9637, gradient2d(_9659.xy, _9659.zw)) * _9527.z);
            }
            else
            {
                _10211 = _10210;
            }
            _10212 = _10211;
        }
        else
        {
            _10212 = _3109.sample(_1263, _2690);
        }
        float _3298 = fast::clamp(_1613._m4.x * _10212.z, 0.0, 1.0);
        float _3306 = fast::clamp(_1613._m4.y * _10212.y, 0.04500000178813934326171875, 1.0);
        float _10331;
        float _10349;
        if (_10229 > 0.0)
        {
            _10349 = mix(_3298, _10288.y, _10229);
            _10331 = mix(_3306, fast::max(_10288.x, 0.04500000178813934326171875), _10229);
        }
        else
        {
            _10349 = _3298;
            _10331 = _3306;
        }
        float _3325 = _10331 * _10331;
        float3 _3330 = _10340 * (1.0 - _10349);
        float3 _3336 = mix(float3(0.039999999105930328369140625), _10340, float3(_10349));
        bool _3340 = _9679 > 0.0;
        float3 _10390;
        if (_3340)
        {
            float3 _3345 = dfdx(in.m_2308);
            float3 _3347 = dfdy(in.m_2308);
            float3 _3348 = cross(_3345, _3347);
            float3 _10391;
            if (dot(_3348, _3348) > 9.9999996826552253889678874634872e-21)
            {
                _10391 = fast::normalize((fast::normalize(_3348) * ((dot(_3348, _3030) < 0.0) ? (-1.0) : 1.0)) + (_10359 - _2794));
            }
            else
            {
                _10391 = _10359;
            }
            _10390 = _10391;
        }
        else
        {
            _10390 = _10359;
        }
        float _3374 = fast::max(dot(_10390, _3030), 9.9999997473787516355514526367188e-05);
        float _3383 = dot(_10390, _3023);
        float _3384 = fast::clamp(_3383, 0.0, 1.0);
        float _3389 = fast::clamp(dot(_10390, _3035), 0.0, 1.0);
        float _3394 = fast::clamp(dot(_3030, _3035), 0.0, 1.0);
        float _10394;
        float _10395;
        if (_3340)
        {
            _10395 = fast::max(_3374, 0.5);
            _10394 = fast::max(_3394, 0.5);
        }
        else
        {
            _10395 = _3374;
            _10394 = _3394;
        }
        float3 _7332 = float3(1.0) - _3336;
        float3 _7335 = _3336 + (_7332 * powr(1.0 - _10394, 5.0));
        float _7342 = _3325 * _3325;
        float _7347 = _7342 - 1.0;
        float _7349 = ((_3389 * _3389) * _7347) + 1.0;
        float _7369 = 1.0 - _7342;
        float _7373 = sqrt(((_10395 * _10395) * _7369) + _7342);
        float3 _3440 = (((((float3(1.0) - _7335) * _3330) * fast::clamp(dot(_10359, _3023), 0.0, 1.0)) + (((_7335 * ((_7342 / ((3.1415927410125732421875 * _7349) * _7349)) * (0.5 / fast::max((_3384 * _7373) + (_10395 * sqrt(((_3384 * _3384) * _7369) + _7342)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3384)) * _3072) * _10406;
        float3 _10522;
        if (_3340)
        {
            _10522 = _3440 + (((((_3330 * _3072) * _10406) * _9679) * fast::clamp(-_3383, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3030, _3023), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10522 = _3440;
        }
        float3 _10444;
        float2 _10468;
        float3 _10480;
        if (_226._m29.x > 0.5)
        {
            float4 _7406 = _1367.sample(_1369, (((float2(_10395, _10331) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7465 = (_226._m29.z * _10359.x) - (_226._m29.w * _10359.z);
            float _7478 = (_226._m29.w * _10359.x) + (_226._m29.z * _10359.z);
            float _7496 = 1.09254801273345947265625 * _7465;
            spvUnsafeArray<float, 9> _9117 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10359.y, 0.48860299587249755859375 * _7478, 0.48860299587249755859375 * _7465, _7496 * _10359.y, (1.09254801273345947265625 * _10359.y) * _7478, 0.3153919875621795654296875 * (((3.0 * _7478) * _7478) - 1.0), _7496 * _7478, 0.546274006366729736328125 * ((_7465 * _7465) - (_10359.y * _10359.y)) });
            spvUnsafeArray<float, 9> _7410 = _9117;
            float3 _10426;
            _10426 = float3(0.0);
            for (int _10425 = 0; _10425 < 9; )
            {
                _10426 += (_1261.read(uint2((int2(496, 256) + int2(_10425, 0))), 0).xyz * _7410[_10425]);
                _10425++;
                continue;
            }
            float3 _3492 = reflect(-_3030, _10390);
            float _7591 = _3492.x;
            float _7596 = _3492.z;
            float2 _7628 = float2((precise::atan2((_226._m29.z * _7591) - (_226._m29.w * _7596), -((_226._m29.w * _7591) + (_226._m29.z * _7596))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3492.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7560 = _10331 * 5.0;
            int _7563 = min(int(_7560), 4);
            float2 _7649 = (_7628 * float2(_1323[_7563].zw)) - float2(0.5);
            float2 _7651 = floor(_7649);
            float2 _7654 = _7649 - _7651;
            int _7657 = int(_7651.x);
            int _7660 = int(_7651.y);
            int _10429;
            if (_7657 < 0)
            {
                _10429 = _7657 + _1323[_7563].z;
            }
            else
            {
                _10429 = _7657;
            }
            int _10430;
            if (_10429 >= _1323[_7563].z)
            {
                _10430 = _10429 - _1323[_7563].z;
            }
            else
            {
                _10430 = _10429;
            }
            int _7680 = _10430 + 1;
            int _11009 = (_7680 == _1323[_7563].z) ? 0 : _7680;
            int _7695 = min((_7660 + 1), (_1323[_7563].w - 1));
            int _7697 = max(_7660, 0);
            float3 _7750 = float3(_7654.x);
            int _7570 = _7563 + 1;
            float2 _7782 = (_7628 * float2(_1323[_7570].zw)) - float2(0.5);
            float2 _7784 = floor(_7782);
            float2 _7787 = _7782 - _7784;
            int _7790 = int(_7784.x);
            int _7793 = int(_7784.y);
            int _10436;
            if (_7790 < 0)
            {
                _10436 = _7790 + _1323[_7570].z;
            }
            else
            {
                _10436 = _7790;
            }
            int _10437;
            if (_10436 >= _1323[_7570].z)
            {
                _10437 = _10436 - _1323[_7570].z;
            }
            else
            {
                _10437 = _10436;
            }
            int _7813 = _10437 + 1;
            int _11010 = (_7813 == _1323[_7570].z) ? 0 : _7813;
            int _7828 = min((_7793 + 1), (_1323[_7570].w - 1));
            int _7830 = max(_7793, 0);
            float3 _7883 = float3(_7787.x);
            float3 _7585 = mix(mix(mix(_1261.read(uint2((_1323[_7563].xy + int2(_10430, _7697))), 0).xyz, _1261.read(uint2((_1323[_7563].xy + int2(_11009, _7697))), 0).xyz, _7750), mix(_1261.read(uint2((_1323[_7563].xy + int2(_10430, _7695))), 0).xyz, _1261.read(uint2((_1323[_7563].xy + int2(_11009, _7695))), 0).xyz, _7750), float3(_7654.y)), mix(mix(_1261.read(uint2((_1323[_7570].xy + int2(_10437, _7830))), 0).xyz, _1261.read(uint2((_1323[_7570].xy + int2(_11010, _7830))), 0).xyz, _7883), mix(_1261.read(uint2((_1323[_7570].xy + int2(_10437, _7828))), 0).xyz, _1261.read(uint2((_1323[_7570].xy + int2(_11010, _7828))), 0).xyz, _7883), float3(_7787.y)), float3(_7560 - float(_7563))) * _226._m29.y;
            _10480 = fast::max(_10426, float3(0.0)) * _226._m29.y;
            _10468 = _7406.xy;
            _10444 = _7585;
        }
        else
        {
            float4 _7901 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10331) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7903 = _7901.x;
            float3 _7938 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10359.y * 0.5) + 0.5)) * _226._m8.w;
            _10480 = _7938;
            _10468 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7903 * _7903, exp2((-9.27999973297119140625) * _10395)) * _7903) + _7901.y)) + _7901.zw;
            _10444 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_3030, _10390).y * 0.5) + 0.5)) * _226._m8.w, _7938, float3(_10331));
        }
        bool _3524;
        if (_3076)
        {
            _3524 = _226._m33.z > 0.5;
        }
        else
        {
            _3524 = _3076;
        }
        float3 _10489;
        if (_3524)
        {
            float3 _10465;
            do
            {
                float _8017 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3041, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10331));
                if (_8017 <= 0.0)
                {
                    _10465 = _10444;
                    break;
                }
                float4 _8042 = _226._m30 * float4(in.m_2308 + ((_10359 - (_226._m31.xyz * dot(_10359, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _8055 = ((float2(_8042.x, -_8042.y) / float2(_8042.w)) * 0.5) + float2(0.5);
                float _8059 = _226._m32.z * _10331;
                float3 _10463;
                float _10464;
                _10464 = 0.0;
                _10463 = float3(0.0);
                for (int _10462 = 0; _10462 < 12; )
                {
                    float _8066 = float(_10462);
                    float _8074 = _8066 * 2.3999631404876708984375;
                    float2 _8086 = _8055 + (float2(cos(_8074) * _226._m33.y, sin(_8074)) * (sqrt((_8066 + 0.5) * 0.083333335816860198974609375) * _8059));
                    float2 _8091 = fast::min(_8086, float2(1.0) - _8086);
                    float _8097 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_8091.x, _8091.y));
                    float4 _8105 = _2623.sample(_1263, fast::clamp(_8086, float2(0.0), float2(1.0)), level(0.0));
                    float3 _8107 = _8105.xyz;
                    _10464 += (_8105.w * _8097);
                    _10463 += ((_8107 / (float3(1.0) - fast::min(_8107, float3(0.99500000476837158203125)))) * _8097);
                    _10462++;
                    continue;
                }
                _10465 = mix(_10444, (_10463 * float3(0.083333335816860198974609375)) + (_10444 * (1.0 - (_10464 * 0.083333335816860198974609375))), float3(_8017));
                break;
            } while(false);
            _10489 = _10465;
        }
        else
        {
            _10489 = _10444;
        }
        float3 _3544 = (_3336 * _10468.x) + float3(_10468.y);
        float3 _3560 = _10522 + (((((float3(1.0) - _3544) * _3330) * _10480) + (_3544 * _10489)) * _10508);
        float3 _10669;
        if (_226._m13.w > 0.5)
        {
            float2 _8171 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8199 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8171.y) * _226._m13.x) + _8171.x);
            uint _8201 = _8199 >> uint(2);
            uint _8203 = _8199 & 3u;
            uint _8207 = _2438._m0[_8201][_8203] & 65535u;
            uint _8209 = _2438._m0[_8201][_8203] >> uint(16);
            float3 _10622;
            _10622 = _3560;
            float3 _3660;
            spvUnsafeArray<float2, 3> _8617;
            spvUnsafeArray<float2, 3> _8618;
            spvUnsafeArray<float2, 3> _8830;
            spvUnsafeArray<float2, 3> _8831;
            for (uint _10525 = _8207; _10525 < (_8207 + _8209); _10622 = _3660, _10525++)
            {
                uint _8215 = _10525 / 3u;
                uint _8228 = (_2459._m0[_8215 >> uint(2)][_8215 & 3u] >> ((_10525 - (_8215 * 3u)) * 10u)) & 1023u;
                float3 _8245 = _2301._m0[_8228].xyz - in.m_2308;
                float _8248 = dot(_8245, _8245);
                float _8252 = _8248 * _2301._m0[_8228].w;
                float _8257 = fast::clamp(1.0 - (_8252 * _8252), 0.0, 1.0);
                float3 _8262 = _8245 * rsqrt(fast::max(_8248, 9.9999999392252902907785028219223e-09));
                float _8280 = fast::clamp((dot(-_8262, _2343._m0[_8228].xyz) * _2335._m0[_8228].w) + _2343._m0[_8228].w, 0.0, 1.0);
                float3 _8293 = _2335._m0[_8228].xyz * ((((_8257 * _8257) * _8280) * _8280) / fast::max(_8248, 9.9999997473787516355514526367188e-05));
                float3 _10620;
                if (_3046)
                {
                    float _10552;
                    do
                    {
                        uint _8329 = uint(_226._m21.z);
                        if (_8228 < _8329)
                        {
                            float _8351 = _226._m26[_8228].z * fast::max((_226._m15[_8228] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8375 = _226._m15[_8228] * float4((in.m_2308 + (_3041 * (_8351 * _226._m25.x))) + (_8262 * (_8351 * _226._m25.y)), 1.0);
                            float _8377 = _8375.w;
                            if (_8377 <= 0.0)
                            {
                                _10552 = 1.0;
                                break;
                            }
                            float3 _8386 = _8375.xyz / float3(_8377);
                            float _8388 = _8386.x;
                            bool _8389 = _8388 < 0.0;
                            bool _8396;
                            if (!_8389)
                            {
                                _8396 = _8388 > 1.0;
                            }
                            else
                            {
                                _8396 = _8389;
                            }
                            bool _8403;
                            if (!_8396)
                            {
                                _8403 = _8386.y < 0.0;
                            }
                            else
                            {
                                _8403 = _8396;
                            }
                            bool _8410;
                            if (!_8403)
                            {
                                _8410 = _8386.y > 1.0;
                            }
                            else
                            {
                                _8410 = _8403;
                            }
                            bool _8417;
                            if (!_8410)
                            {
                                _8417 = _8386.z > 1.0;
                            }
                            else
                            {
                                _8417 = _8410;
                            }
                            if (_8417)
                            {
                                _10552 = 1.0;
                                break;
                            }
                            float _8423 = _8386.z;
                            float2 _8589 = _226._m22.xy * 0.5;
                            float2 _8594 = _226._m26[_8228].xy + (_8386.xy * _226._m23.zw);
                            float4 _8607 = float4(_226._m26[_8228].xy + _8589, (_226._m26[_8228].xy + _226._m23.zw) - _8589);
                            float _10551;
                            do
                            {
                                int _8633 = int(_226._m22.z);
                                if (_8633 <= 0)
                                {
                                    float2 _8643 = fast::clamp(_8594, _8607.xy, _8607.zw);
                                    _10551 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8643, _8423).xy, _8423);
                                    break;
                                }
                                float2 _8656 = (_8594 / _226._m22.xy) + float2(0.5);
                                float2 _8657 = floor(_8656);
                                float2 _8662 = _8656 - _8657;
                                float2 _8665 = _8657 - float2(0.5);
                                bool _8669 = _8633 == 1;
                                if (_8669)
                                {
                                    float2 _8672 = _8662 * 2.0;
                                    _8617[0] = float2(3.0) - _8672;
                                    _8617[1] = float2(1.0) + _8672;
                                    _8618[0] = ((float2(2.0) - _8662) / _8617[0]) - float2(1.0);
                                    _8618[1] = (_8662 / _8617[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8699 = _8662 * 3.0;
                                    _8617[0] = float2(4.0) - _8699;
                                    _8617[1] = float2(7.0);
                                    _8617[2] = float2(1.0) + _8699;
                                    _8618[0] = ((float2(3.0) - (_8662 * 2.0)) / _8617[0]) - float2(2.0);
                                    _8618[1] = (float2(3.0) + _8662) / _8617[1];
                                    _8618[2] = (_8662 / _8617[2]) + float2(2.0);
                                }
                                int _11012 = _8669 ? 2 : 3;
                                int _10541;
                                float _10544;
                                _10544 = 0.0;
                                _10541 = 0;
                                float _10550;
                                for (; _10541 < _11012; _10544 = _10550, _10541++)
                                {
                                    _10550 = _10544;
                                    for (int _10547 = 0; _10547 < _11012; )
                                    {
                                        _10550 += ((_8617[_10547].x * _8617[_10541].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8665 + float2(_8618[_10547].x, _8618[_10541].y)), _8607.xy, _8607.zw), _8423).xy, _8423));
                                        _10547++;
                                        continue;
                                    }
                                }
                                _10551 = _10544 * (_8669 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10552 = _10551;
                            break;
                        }
                        uint _8433 = _8228 - _8329;
                        if (_8433 >= uint(_226._m21.w))
                        {
                            _10552 = 1.0;
                            break;
                        }
                        float _8454 = _226._m27[_8433].w * length(in.m_2308 - _226._m27[_8433].xyz);
                        float3 _8472 = ((in.m_2308 + (_3041 * (_8454 * _226._m25.x))) + (_8262 * (_8454 * _226._m25.y))) - _226._m27[_8433].xyz;
                        float3 _8474 = abs(_8472);
                        float _8476 = _8474.x;
                        float _8478 = _8474.y;
                        bool _8479 = _8476 >= _8478;
                        bool _8487;
                        if (_8479)
                        {
                            _8487 = _8476 >= _8474.z;
                        }
                        else
                        {
                            _8487 = _8479;
                        }
                        float _10526;
                        int _10528;
                        if (_8487)
                        {
                            _10528 = (_8472.x > 0.0) ? 0 : 1;
                            _10526 = _8476;
                        }
                        else
                        {
                            float _8499 = _8474.z;
                            bool _8500 = _8478 >= _8499;
                            int _10529;
                            if (_8500)
                            {
                                _10529 = (_8472.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10529 = (_8472.z > 0.0) ? 4 : 5;
                            }
                            _10528 = _10529;
                            _10526 = _8500 ? _8478 : _8499;
                        }
                        if (_10526 <= 0.0)
                        {
                            _10552 = 1.0;
                            break;
                        }
                        float2 _8537 = float2(dot(_8472, _904[_10528]), dot(_8472, _913[_10528])) / float2(_10526 * _226._m24.z);
                        float _8544 = _226._m28[_8433].z + (_226._m28[_8433].w / _10526);
                        if (_8544 > 1.0)
                        {
                            _10552 = 1.0;
                            break;
                        }
                        float2 _8562 = _226._m28[_8433].xy + (float2(float(spvSMod(_10528, 3)), float(_10528 / 3)) * _226._m24.xy);
                        float2 _8802 = _226._m22.xy * 0.5;
                        float2 _8807 = _8562 + (float2(0.5 + (0.5 * _8537.x), 0.5 - (0.5 * _8537.y)) * _226._m24.xy);
                        float4 _8820 = float4(_8562 + _8802, (_8562 + _226._m24.xy) - _8802);
                        float _10540;
                        do
                        {
                            int _8846 = int(_226._m22.z);
                            if (_8846 <= 0)
                            {
                                _10540 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8807, _8820.xy, _8820.zw), _8544).xy, _8544);
                                break;
                            }
                            float2 _8869 = (_8807 / _226._m22.xy) + float2(0.5);
                            float2 _8870 = floor(_8869);
                            float2 _8875 = _8869 - _8870;
                            float2 _8878 = _8870 - float2(0.5);
                            bool _8882 = _8846 == 1;
                            if (_8882)
                            {
                                float2 _8885 = _8875 * 2.0;
                                _8830[0] = float2(3.0) - _8885;
                                _8830[1] = float2(1.0) + _8885;
                                _8831[0] = ((float2(2.0) - _8875) / _8830[0]) - float2(1.0);
                                _8831[1] = (_8875 / _8830[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8912 = _8875 * 3.0;
                                _8830[0] = float2(4.0) - _8912;
                                _8830[1] = float2(7.0);
                                _8830[2] = float2(1.0) + _8912;
                                _8831[0] = ((float2(3.0) - (_8875 * 2.0)) / _8830[0]) - float2(2.0);
                                _8831[1] = (float2(3.0) + _8875) / _8830[1];
                                _8831[2] = (_8875 / _8830[2]) + float2(2.0);
                            }
                            int _11015 = _8882 ? 2 : 3;
                            int _10530;
                            float _10533;
                            _10533 = 0.0;
                            _10530 = 0;
                            float _10539;
                            for (; _10530 < _11015; _10533 = _10539, _10530++)
                            {
                                _10539 = _10533;
                                for (int _10536 = 0; _10536 < _11015; )
                                {
                                    _10539 += ((_8830[_10536].x * _8830[_10530].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8878 + float2(_8831[_10536].x, _8831[_10530].y)), _8820.xy, _8820.zw), _8544).xy, _8544));
                                    _10536++;
                                    continue;
                                }
                            }
                            _10540 = _10533 * (_8882 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10552 = _10540;
                        break;
                    } while(false);
                    _10620 = _8293 * _10552;
                }
                else
                {
                    _10620 = _8293;
                }
                float3 _3612 = fast::normalize(_8262 + _3030);
                float _3617 = fast::clamp(dot(_10359, _8262), 0.0, 1.0);
                float _3622 = fast::clamp(dot(_10359, _3612), 0.0, 1.0);
                float3 _9017 = _3336 + (_7332 * powr(1.0 - fast::clamp(dot(_3030, _3612), 0.0, 1.0), 5.0));
                float _9031 = ((_3622 * _3622) * _7347) + 1.0;
                _3660 = _10622 + (((((float3(1.0) - _9017) * _3330) + ((_9017 * ((_7342 / ((3.1415927410125732421875 * _9031) * _9031)) * (0.5 / fast::max((_3617 * _7373) + (_10395 * sqrt(((_3617 * _3617) * _7369) + _7342)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3617) * _10620);
            }
            _10669 = _10622;
        }
        else
        {
            _10669 = _3560;
        }
        _10666 = _10669;
    }
    float4 _3677 = _3672.sample(_1263, _2690);
    float _3695 = -length(_3029);
    float _10711;
    if (_226._m9.w != 0.0)
    {
        float _3719 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10708;
        if (abs(_3719) < 9.9999997473787516355514526367188e-05)
        {
            _10708 = 1.0 - (0.5 * _3719);
        }
        else
        {
            _10708 = (1.0 - exp(fast::min(-_3719, 60.0))) / _3719;
        }
        _10711 = 1.0 - exp((_3695 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10708);
    }
    else
    {
        _10711 = 1.0 - exp(_3695 * _226._m7.w);
    }
    float3 _3770 = mix(mix(_10666, _10340, float3(_1613._m1.y)) + ((_1613._m5.xyz * _3677.xyz) * (float3(1.0) + in.m_3043.yzw)), _226._m7.xyz, float3(_10711));
    float3 _10712;
    if (_226._m33.w > 0.5)
    {
        _10712 = _3770 / (float3(1.0) + _3770);
    }
    else
    {
        _10712 = _3770;
    }
    out.m_3782 = float4(_10712, in.m_2709.w);
    float2 _10818;
    do
    {
        if (in.m_3792.w <= 0.0)
        {
            _10818 = float2(0.0);
            break;
        }
        _10818 = ((in.m_3792.xy / float2(in.m_3792.w)) - (in.m_3791.xy / float2(in.m_3791.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3790 = _10818;
    return out;
}

