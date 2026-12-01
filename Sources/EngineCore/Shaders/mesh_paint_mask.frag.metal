// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 8cba06b291fdb384
// glsl-fnv1a64: 72efd934e73050e1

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

constant float3 _9354 = {};
constant float2 _9386 = {};
constant float4 _9398 = {};

constant spvUnsafeArray<float3, 4> _600 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _904 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _913 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1323 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_3692 [[color(0)]];
    float2 m_3700 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2308 [[user(locn0)]];
    float3 m_1683 [[user(locn1)]];
    float2 m_2676 [[user(locn2)]];
    float4 m_2709 [[user(locn3)]];
    float3 m_1718 [[user(locn4)]];
    float4 m_2967 [[user(locn5)]];
    float4 m_3701 [[user(locn6)]];
    float4 m_3702 [[user(locn7)]];
    float4 m_1689 [[user(locn8)]];
    float4 m_2742 [[user(locn9)]];
    float4 m_3198 [[user(locn10)]];
    float3 m_1826 [[user(locn11)]];
    float3 m_1828 [[user(locn12)]];
    float3 m_1830 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1611& _1613 [[buffer(2)]], constant _2299& _2301 [[buffer(3)]], constant _2333& _2335 [[buffer(4)]], constant _2341& _2343 [[buffer(5)]], constant _2436& _2438 [[buffer(6)]], constant _2457& _2459 [[buffer(7)]], constant _224& _226 [[buffer(15)]], texture2d<float> _246 [[texture(0)]], texture2d<float> _2700 [[texture(1)]], texture2d<float> _3183 [[texture(2)]], texture2d<float> _2083 [[texture(3)]], texture2d<float> _2623 [[texture(4)]], texture2d<float> _3579 [[texture(5)]], texture2d<float> _1261 [[texture(6)]], texture2d<float> _1367 [[texture(7)]], sampler _246Smplr [[sampler(0)]], sampler _1263 [[sampler(1)]], sampler _1369 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2690 = float2(dot(_1613._m2.xy, in.m_2676) + _1613._m2.z, dot(_1613._m3.xy, in.m_2676) + _1613._m3.z);
    bool _2694 = _1613._m7.x > 0.0;
    float4 _9327;
    float3 _9341;
    float3 _9358;
    float2 _9374;
    float4 _9390;
    float2 _9412;
    float4 _9429;
    float2 _9453;
    float4 _9472;
    if (_2694)
    {
        float3 _3814 = fast::normalize(transpose(float3x3(in.m_1826, in.m_1828, in.m_1830)) * fast::normalize(in.m_1683));
        float3 _3820 = fast::max(abs(_3814) - float3(0.5), float3(0.0));
        float3 _3823 = _3820 * _3820;
        float3 _3835 = _3823 / float3(fast::max((_3823.x + _3823.y) + _3823.z, 9.9999999392252902907785028219223e-09));
        float3 _3838 = in.m_1718 * _1613._m7.x;
        float3 _3840 = dfdx(in.m_1718);
        float3 _3842 = _3840 * _1613._m7.x;
        float3 _3844 = dfdy(in.m_1718);
        float3 _3846 = _3844 * _1613._m7.x;
        bool _3905 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float2 _9315;
        if (_3905)
        {
            _9315 = _3838.yz;
        }
        else
        {
            _9315 = float2(_3838.z, -_3838.y);
        }
        float2 _3854 = _9315 + _1613._m7.zw;
        bool _3922 = _1613._m7.y > 1.5;
        float2 _9316;
        if (_3922)
        {
            _9316 = _3838.zx;
        }
        else
        {
            _9316 = _3838.xz;
        }
        float2 _3859 = _9316 + _1613._m7.zw;
        float2 _9317;
        if (_3905)
        {
            _9317 = _3838.yx;
        }
        else
        {
            _9317 = float2(_3838.x, -_3838.y);
        }
        float2 _3864 = _9317 + _1613._m7.zw;
        float2 _9318;
        if (_3905)
        {
            _9318 = _3842.yz;
        }
        else
        {
            _9318 = float2(_3842.z, -_3842.y);
        }
        float2 _9319;
        if (_3905)
        {
            _9319 = _3846.yz;
        }
        else
        {
            _9319 = float2(_3846.z, -_3846.y);
        }
        float4 _3875 = float4(_9318, _9319);
        float2 _9320;
        if (_3922)
        {
            _9320 = _3842.zx;
        }
        else
        {
            _9320 = _3842.xz;
        }
        float2 _9321;
        if (_3922)
        {
            _9321 = _3846.zx;
        }
        else
        {
            _9321 = _3846.xz;
        }
        float4 _3886 = float4(_9320, _9321);
        float2 _9322;
        if (_3905)
        {
            _9322 = _3842.yx;
        }
        else
        {
            _9322 = float2(_3842.x, -_3842.y);
        }
        float2 _9323;
        if (_3905)
        {
            _9323 = _3846.yx;
        }
        else
        {
            _9323 = float2(_3846.x, -_3846.y);
        }
        float4 _3897 = float4(_9322, _9323);
        float _4061 = _3835.x;
        float4 _9324;
        if (_4061 > 0.0)
        {
            _9324 = _2700.sample(_1263, _3854, gradient2d(_3875.xy, _3875.zw)) * _4061;
        }
        else
        {
            _9324 = float4(0.0);
        }
        float _4080 = _3835.y;
        float4 _9325;
        if (_4080 > 0.0)
        {
            _9325 = _9324 + (_2700.sample(_1263, _3859, gradient2d(_3886.xy, _3886.zw)) * _4080);
        }
        else
        {
            _9325 = _9324;
        }
        float _4099 = _3835.z;
        float4 _9326;
        if (_4099 > 0.0)
        {
            _9326 = _9325 + (_2700.sample(_1263, _3864, gradient2d(_3897.xy, _3897.zw)) * _4099);
        }
        else
        {
            _9326 = _9325;
        }
        _9472 = _3897;
        _9453 = _3864;
        _9429 = _3886;
        _9412 = _3859;
        _9390 = _3875;
        _9374 = _3854;
        _9358 = _3835;
        _9341 = _3814;
        _9327 = _9326;
    }
    else
    {
        _9472 = _9398;
        _9453 = _9386;
        _9429 = _9398;
        _9412 = _9386;
        _9390 = _9398;
        _9374 = _9386;
        _9358 = _9354;
        _9341 = _9354;
        _9327 = _2700.sample(_1263, _2690);
    }
    if ((_1613._m0.w * _9327.w) < _1613._m6.x)
    {
        discard_fragment();
    }
    float3 _2746 = ((in.m_2709.xyz * _1613._m0.xyz) * _9327.xyz) * in.m_2742.xyz;
    float3 _9330;
    if (_1613._m1.x > 0.5)
    {
        float2 _2761 = floor(in.m_2308.xz * float2(0.5));
        _9330 = _2746 * ((mod(abs(_2761.x + _2761.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _9330 = _2746;
    }
    float3 _9584;
    float _9943;
    float2 _9994;
    if (_1613._m3.w > 0.5)
    {
        float3 _4176;
        float2 _4183;
        float _9328;
        do
        {
            float3 _4147 = float4(_1613._m2.w, _1613._m3.w, 0.0, 0.0).xyy;
            float3 _4150 = floor(_4147 * float3(1.52587890625e-05));
            float3 _4155 = _4147 - (_4150 * 65536.0);
            float3 _4158 = floor(_4155 * float3(0.00390625));
            float3 _4166 = _4155 - (_4158 * 256.0);
            _4176 = (float3(_4166.x, _4158.x, _4150.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4183 = float2(_4166.y, _4158.y) * float2(0.0039215688593685626983642578125);
            float _4186 = _4150.y - 128.0;
            float _4192 = floor(_4186 * 0.03125) * 0.3333333432674407958984375;
            float3 _4198 = fast::normalize(in.m_1683);
            float _4202 = dot(_4198, in.m_1689.xyz);
            float _4214 = (_4202 / fast::max(length(in.m_1689.xyz - (_4198 * _4202)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4214) < (-2.0))
            {
                _9328 = 0.0;
                break;
            }
            float3 _4222 = in.m_1718 * (4.0 * exp2(mod(_4186, 32.0) * 0.3333333432674407958984375));
            float3 _4266 = floor(_4222);
            float3 _4269 = _4222 - _4266;
            float3 _4277 = (_4269 * _4269) * (float3(3.0) - (_4269 * 2.0));
            uint3 _4344 = uint3(int3(_4266));
            uint _4357 = (((_4344.x * 1597334677u) ^ (_4344.y * 3812015801u)) ^ (_4344.z * 2798796415u)) * 1597334677u;
            uint3 _4372 = uint3(int3(_4266 + float3(1.0, 0.0, 0.0)));
            uint _4385 = (((_4372.x * 1597334677u) ^ (_4372.y * 3812015801u)) ^ (_4372.z * 2798796415u)) * 1597334677u;
            float _4286 = _4277.x;
            uint3 _4400 = uint3(int3(_4266 + float3(0.0, 1.0, 0.0)));
            uint _4413 = (((_4400.x * 1597334677u) ^ (_4400.y * 3812015801u)) ^ (_4400.z * 2798796415u)) * 1597334677u;
            uint3 _4428 = uint3(int3(_4266 + float3(1.0, 1.0, 0.0)));
            uint _4441 = (((_4428.x * 1597334677u) ^ (_4428.y * 3812015801u)) ^ (_4428.z * 2798796415u)) * 1597334677u;
            float _4302 = _4277.y;
            uint3 _4456 = uint3(int3(_4266 + float3(0.0, 0.0, 1.0)));
            uint _4469 = (((_4456.x * 1597334677u) ^ (_4456.y * 3812015801u)) ^ (_4456.z * 2798796415u)) * 1597334677u;
            uint3 _4484 = uint3(int3(_4266 + float3(1.0, 0.0, 1.0)));
            uint _4497 = (((_4484.x * 1597334677u) ^ (_4484.y * 3812015801u)) ^ (_4484.z * 2798796415u)) * 1597334677u;
            uint3 _4512 = uint3(int3(_4266 + float3(0.0, 1.0, 1.0)));
            uint _4525 = (((_4512.x * 1597334677u) ^ (_4512.y * 3812015801u)) ^ (_4512.z * 2798796415u)) * 1597334677u;
            uint3 _4540 = uint3(int3(_4266 + float3(1.0)));
            uint _4553 = (((_4540.x * 1597334677u) ^ (_4540.y * 3812015801u)) ^ (_4540.z * 2798796415u)) * 1597334677u;
            float3 _4228 = (_4222 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4579 = floor(_4228);
            float3 _4582 = _4228 - _4579;
            float3 _4590 = (_4582 * _4582) * (float3(3.0) - (_4582 * 2.0));
            uint3 _4657 = uint3(int3(_4579));
            uint _4670 = (((_4657.x * 1597334677u) ^ (_4657.y * 3812015801u)) ^ (_4657.z * 2798796415u)) * 1597334677u;
            uint3 _4685 = uint3(int3(_4579 + float3(1.0, 0.0, 0.0)));
            uint _4698 = (((_4685.x * 1597334677u) ^ (_4685.y * 3812015801u)) ^ (_4685.z * 2798796415u)) * 1597334677u;
            float _4599 = _4590.x;
            uint3 _4713 = uint3(int3(_4579 + float3(0.0, 1.0, 0.0)));
            uint _4726 = (((_4713.x * 1597334677u) ^ (_4713.y * 3812015801u)) ^ (_4713.z * 2798796415u)) * 1597334677u;
            uint3 _4741 = uint3(int3(_4579 + float3(1.0, 1.0, 0.0)));
            uint _4754 = (((_4741.x * 1597334677u) ^ (_4741.y * 3812015801u)) ^ (_4741.z * 2798796415u)) * 1597334677u;
            float _4615 = _4590.y;
            uint3 _4769 = uint3(int3(_4579 + float3(0.0, 0.0, 1.0)));
            uint _4782 = (((_4769.x * 1597334677u) ^ (_4769.y * 3812015801u)) ^ (_4769.z * 2798796415u)) * 1597334677u;
            uint3 _4797 = uint3(int3(_4579 + float3(1.0, 0.0, 1.0)));
            uint _4810 = (((_4797.x * 1597334677u) ^ (_4797.y * 3812015801u)) ^ (_4797.z * 2798796415u)) * 1597334677u;
            uint3 _4825 = uint3(int3(_4579 + float3(0.0, 1.0, 1.0)));
            uint _4838 = (((_4825.x * 1597334677u) ^ (_4825.y * 3812015801u)) ^ (_4825.z * 2798796415u)) * 1597334677u;
            uint3 _4853 = uint3(int3(_4579 + float3(1.0)));
            uint _4866 = (((_4853.x * 1597334677u) ^ (_4853.y * 3812015801u)) ^ (_4853.z * 2798796415u)) * 1597334677u;
            float _4233 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4192);
            float _4237 = ((mix(mix(mix(float((_4357 ^ (_4357 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4385 ^ (_4385 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4286), mix(float((_4413 ^ (_4413 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4441 ^ (_4441 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4286), _4302), mix(mix(float((_4469 ^ (_4469 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4497 ^ (_4497 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4286), mix(float((_4525 ^ (_4525 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4553 ^ (_4553 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4286), _4302), _4277.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_4670 ^ (_4670 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4698 ^ (_4698 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4599), mix(float((_4726 ^ (_4726 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4754 ^ (_4754 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4599), _4615), mix(mix(float((_4782 ^ (_4782 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4810 ^ (_4810 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4599), mix(float((_4838 ^ (_4838 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4866 ^ (_4866 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4599), _4615), _4590.z) * 0.3499999940395355224609375)) - 0.5;
            _9328 = smoothstep(-_4233, _4233, (_4214 + (-24.450000762939453125)) + (_4237 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4192)));
            break;
        } while(false);
        _9994 = _4183;
        _9943 = _9328;
        _9584 = mix(_9330, (in.m_2709.xyz * _4176) * mix(float3(1.0), _9327.xyz * 2.0, float3(0.5)), float3(_9328));
    }
    else
    {
        _9994 = float2(0.0);
        _9943 = 0.0;
        _9584 = _9330;
    }
    float3 _2803 = fast::normalize(in.m_1683);
    bool _2806 = _1613._m6.y > 0.5;
    float3 _9493;
    if (_2806 && _2694)
    {
        bool _4913 = (_1613._m7.y > 0.5) && (_1613._m7.y < 1.5);
        float3 _4916 = sign(_9341 + float3(9.9999999747524270787835121154785e-07));
        float3 _9445;
        if (_9358.x > 0.0)
        {
            bool3 _4922 = bool3(_4913);
            float3 _4923 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _4922);
            float3 _4926 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _4922);
            float3 _4931 = float3(_4916.x, 0.0, 0.0);
            float4 _5044 = _2083.sample(_1263, _9374, gradient2d(_9390.xy, _9390.zw));
            float3 _9401;
            if (_1613._m6.z > 0.5)
            {
                float2 _9400;
                if (_1613._m6.z > 1.5)
                {
                    _9400 = _5044.xw;
                }
                else
                {
                    _9400 = _5044.xy;
                }
                float2 _5106 = (_9400 * 2.0) - float2(1.0);
                _9401 = float3(_5106, sqrt(fast::clamp(1.0 - dot(_5106, _5106), 0.0, 1.0)));
            }
            else
            {
                _9401 = (_5044.xyz * 2.0) - float3(1.0);
            }
            float2 _5128 = _9401.xy * _1613._m4.z;
            float3 _9083 = _9401;
            _9083.x = _5128.x;
            _9083.y = _5128.y;
            float3 _5056 = float3(dot(_9341, _4923), dot(_9341, _4926), dot(_9341, _4931)) + float3(0.0, 0.0, 1.0);
            float3 _5058 = _9083 * float3(-1.0, -1.0, 1.0);
            float3 _5069 = ((_5056 * dot(_5056, _5058)) / float3(_5056.z)) - _5058;
            _9445 = (((_4923 * _5069.x) + (_4926 * _5069.y)) + (_4931 * _5069.z)) * _9358.x;
        }
        else
        {
            _9445 = float3(0.0);
        }
        float3 _9488;
        if (_9358.y > 0.0)
        {
            bool3 _4947 = bool3(_1613._m7.y > 1.5);
            float3 _4948 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _4947);
            float3 _4952 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _4947);
            float3 _4957 = float3(0.0, _4916.y, 0.0);
            float4 _5149 = _2083.sample(_1263, _9412, gradient2d(_9429.xy, _9429.zw));
            float3 _9439;
            if (_1613._m6.z > 0.5)
            {
                float2 _9438;
                if (_1613._m6.z > 1.5)
                {
                    _9438 = _5149.xw;
                }
                else
                {
                    _9438 = _5149.xy;
                }
                float2 _5211 = (_9438 * 2.0) - float2(1.0);
                _9439 = float3(_5211, sqrt(fast::clamp(1.0 - dot(_5211, _5211), 0.0, 1.0)));
            }
            else
            {
                _9439 = (_5149.xyz * 2.0) - float3(1.0);
            }
            float2 _5233 = _9439.xy * _1613._m4.z;
            float3 _9094 = _9439;
            _9094.x = _5233.x;
            _9094.y = _5233.y;
            float3 _5161 = float3(dot(_9341, _4948), dot(_9341, _4952), dot(_9341, _4957)) + float3(0.0, 0.0, 1.0);
            float3 _5163 = _9094 * float3(-1.0, -1.0, 1.0);
            float3 _5174 = ((_5161 * dot(_5161, _5163)) / float3(_5161.z)) - _5163;
            _9488 = _9445 + ((((_4948 * _5174.x) + (_4952 * _5174.y)) + (_4957 * _5174.z)) * _9358.y);
        }
        else
        {
            _9488 = _9445;
        }
        float3 _9489;
        if (_9358.z > 0.0)
        {
            bool3 _4972 = bool3(_4913);
            float3 _4973 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _4972);
            float3 _4976 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _4972);
            float3 _4981 = float3(0.0, 0.0, _4916.z);
            float4 _5254 = _2083.sample(_1263, _9453, gradient2d(_9472.xy, _9472.zw));
            float3 _9482;
            if (_1613._m6.z > 0.5)
            {
                float2 _9481;
                if (_1613._m6.z > 1.5)
                {
                    _9481 = _5254.xw;
                }
                else
                {
                    _9481 = _5254.xy;
                }
                float2 _5316 = (_9481 * 2.0) - float2(1.0);
                _9482 = float3(_5316, sqrt(fast::clamp(1.0 - dot(_5316, _5316), 0.0, 1.0)));
            }
            else
            {
                _9482 = (_5254.xyz * 2.0) - float3(1.0);
            }
            float2 _5338 = _9482.xy * _1613._m4.z;
            float3 _9105 = _9482;
            _9105.x = _5338.x;
            _9105.y = _5338.y;
            float3 _5266 = float3(dot(_9341, _4973), dot(_9341, _4976), dot(_9341, _4981)) + float3(0.0, 0.0, 1.0);
            float3 _5268 = _9105 * float3(-1.0, -1.0, 1.0);
            float3 _5279 = ((_5266 * dot(_5266, _5268)) / float3(_5266.z)) - _5268;
            _9489 = _9488 + ((((_4973 * _5279.x) + (_4976 * _5279.y)) + (_4981 * _5279.z)) * _9358.z);
        }
        else
        {
            _9489 = _9488;
        }
        float3 _5002 = cross(in.m_1826, in.m_1828);
        _9493 = fast::normalize((float3x3(cross(in.m_1828, in.m_1830), cross(in.m_1830, in.m_1826), _5002) * _9489) * ((dot(_5002, in.m_1830) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _9494;
        if (_2806)
        {
            float3 _2827 = in.m_1689.xyz - (_2803 * dot(_2803, in.m_1689.xyz));
            float3 _9495;
            if (dot(_2827, _2827) > 9.9999999600419720025001879548654e-13)
            {
                float3 _2836 = fast::normalize(_2827);
                float4 _2851 = _2083.sample(_1263, _2690);
                float3 _9334;
                if (_1613._m6.z > 0.5)
                {
                    float2 _9333;
                    if (_1613._m6.z > 1.5)
                    {
                        _9333 = _2851.xw;
                    }
                    else
                    {
                        _9333 = _2851.xy;
                    }
                    float2 _2872 = (_9333 * 2.0) - float2(1.0);
                    _9334 = float3(_2872, sqrt(fast::clamp(1.0 - dot(_2872, _2872), 0.0, 1.0)));
                }
                else
                {
                    _9334 = (_2851.xyz * 2.0) - float3(1.0);
                }
                float2 _2894 = _9334.xy * _1613._m4.z;
                _9495 = fast::normalize(((_2836 * _2894.x) + ((cross(_2803, _2836) * ((in.m_1689.w < 0.0) ? (-1.0) : 1.0)) * _2894.y)) + (_2803 * _9334.z));
            }
            else
            {
                _9495 = _2803;
            }
            _9494 = _9495;
        }
        else
        {
            _9494 = _2803;
        }
        _9493 = _9494;
    }
    bool _2917 = _1613._m5.w > 0.5;
    float _9490;
    if (_2917)
    {
        _9490 = fast::clamp(_1613._m1.z, 0.0, 1.0);
    }
    else
    {
        _9490 = 0.0;
    }
    bool _2935;
    if (_2917)
    {
        _2935 = !gl_FrontFacing;
    }
    else
    {
        _2935 = _2917;
    }
    float3 _10053;
    if (_2935 && (_9490 <= 0.0))
    {
        _10053 = -_9493;
    }
    else
    {
        _10053 = _9493;
    }
    float3 _2947 = fast::normalize(_226._m4.xyz);
    float3 _2953 = _226._m6.xyz - in.m_2308;
    float3 _2954 = fast::normalize(_2953);
    float3 _2959 = fast::normalize(_2947 + _2954);
    float3 _2965 = _2803 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _2970 = in.m_2967.x > 0.5;
    float3 _10039;
    float _10095;
    if ((_226._m5.w > 0.5) && _2970)
    {
        float _9551;
        float3 _9552;
        do
        {
            int _5364 = int(_226._m21.x);
            float _5372 = dot(_226._m20.xyz, in.m_2308) + _226._m20.w;
            int _9496;
            _9496 = 0;
            for (;;)
            {
                bool _5378 = _9496 < (_5364 - 1);
                bool _5386;
                if (_5378)
                {
                    _5386 = _5372 > _226._m16[_9496];
                }
                else
                {
                    _5386 = _5378;
                }
                if (_5386)
                {
                    _9496++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5372 > _226._m16[_9496])
            {
                _9552 = float3(1.0);
                _9551 = 1.0;
                break;
            }
            float _9509;
            do
            {
                float4 _5488 = _226._m14[_9496] * float4(in.m_2308 + (_2965 * _226._m18[_9496]), 1.0);
                float _5491 = _5488.x;
                bool _5492 = _5491 < 0.0;
                bool _5499;
                if (!_5492)
                {
                    _5499 = _5491 > 1.0;
                }
                else
                {
                    _5499 = _5492;
                }
                bool _5506;
                if (!_5499)
                {
                    _5506 = _5488.y < 0.0;
                }
                else
                {
                    _5506 = _5499;
                }
                bool _5513;
                if (!_5506)
                {
                    _5513 = _5488.y > 1.0;
                }
                else
                {
                    _5513 = _5506;
                }
                if (_5513)
                {
                    _9509 = 1.0;
                    break;
                }
                float2 _5526 = float2(float(_9496 & 1), float(_9496 >> 1)) * _226._m23.xy;
                float _5533 = fast::min(_5488.z, 1.0) - _226._m19[_9496];
                float2 _5552 = _226._m22.xy * 0.5;
                float2 _5557 = _5526 + (_5488.xy * _226._m23.xy);
                float4 _5570 = float4(_5526 + _5552, (_5526 + _226._m23.xy) - _5552);
                float _9508;
                do
                {
                    int _5596 = int(_226._m22.z);
                    if (_5596 <= 0)
                    {
                        _9508 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5557, _5570.xy, _5570.zw), _5533).xy, _5533);
                        break;
                    }
                    float2 _5619 = (_5557 / _226._m22.xy) + float2(0.5);
                    float2 _5620 = floor(_5619);
                    float2 _5625 = _5619 - _5620;
                    float2 _5628 = _5620 - float2(0.5);
                    bool _5632 = _5596 == 1;
                    spvUnsafeArray<float2, 3> _5580;
                    spvUnsafeArray<float2, 3> _5581;
                    if (_5632)
                    {
                        float2 _5635 = _5625 * 2.0;
                        _5580[0] = float2(3.0) - _5635;
                        _5580[1] = float2(1.0) + _5635;
                        _5581[0] = ((float2(2.0) - _5625) / _5580[0]) - float2(1.0);
                        _5581[1] = (_5625 / _5580[1]) + float2(1.0);
                    }
                    else
                    {
                        float2 _5662 = _5625 * 3.0;
                        _5580[0] = float2(4.0) - _5662;
                        _5580[1] = float2(7.0);
                        _5580[2] = float2(1.0) + _5662;
                        _5581[0] = ((float2(3.0) - (_5625 * 2.0)) / _5580[0]) - float2(2.0);
                        _5581[1] = (float2(3.0) + _5625) / _5580[1];
                        _5581[2] = (_5625 / _5580[2]) + float2(2.0);
                    }
                    int _10676 = _5632 ? 2 : 3;
                    int _9498;
                    float _9501;
                    _9501 = 0.0;
                    _9498 = 0;
                    float _9507;
                    for (; _9498 < _10676; _9501 = _9507, _9498++)
                    {
                        _9507 = _9501;
                        for (int _9504 = 0; _9504 < _10676; )
                        {
                            _9507 += ((_5580[_9504].x * _5580[_9498].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5628 + float2(_5581[_9504].x, _5581[_9498].y)), _5570.xy, _5570.zw), _5533).xy, _5533));
                            _9504++;
                            continue;
                        }
                    }
                    _9508 = _9501 * (_5632 ? 0.0625 : 0.0069444444961845874786376953125);
                    break;
                } while(false);
                _9509 = _9508;
                break;
            } while(false);
            float3 _9546;
            float _9549;
            if (_5372 > _226._m17[_9496])
            {
                float _5426 = (_5372 - _226._m17[_9496]) / (_226._m16[_9496] - _226._m17[_9496]);
                int _5428 = _9496 + 1;
                float3 _9547;
                float _9550;
                if (_5428 < _5364)
                {
                    float _9529;
                    do
                    {
                        float4 _5775 = _226._m14[_5428] * float4(in.m_2308 + (_2965 * _226._m18[_5428]), 1.0);
                        float _5778 = _5775.x;
                        bool _5779 = _5778 < 0.0;
                        bool _5786;
                        if (!_5779)
                        {
                            _5786 = _5778 > 1.0;
                        }
                        else
                        {
                            _5786 = _5779;
                        }
                        bool _5793;
                        if (!_5786)
                        {
                            _5793 = _5775.y < 0.0;
                        }
                        else
                        {
                            _5793 = _5786;
                        }
                        bool _5800;
                        if (!_5793)
                        {
                            _5800 = _5775.y > 1.0;
                        }
                        else
                        {
                            _5800 = _5793;
                        }
                        if (_5800)
                        {
                            _9529 = 1.0;
                            break;
                        }
                        float2 _5813 = float2(float(_5428 & 1), float(_5428 >> 1)) * _226._m23.xy;
                        float _5820 = fast::min(_5775.z, 1.0) - _226._m19[_5428];
                        float2 _5839 = _226._m22.xy * 0.5;
                        float2 _5844 = _5813 + (_5775.xy * _226._m23.xy);
                        float4 _5857 = float4(_5813 + _5839, (_5813 + _226._m23.xy) - _5839);
                        float _9528;
                        do
                        {
                            int _5883 = int(_226._m22.z);
                            if (_5883 <= 0)
                            {
                                _9528 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_5844, _5857.xy, _5857.zw), _5820).xy, _5820);
                                break;
                            }
                            float2 _5906 = (_5844 / _226._m22.xy) + float2(0.5);
                            float2 _5907 = floor(_5906);
                            float2 _5912 = _5906 - _5907;
                            float2 _5915 = _5907 - float2(0.5);
                            bool _5919 = _5883 == 1;
                            spvUnsafeArray<float2, 3> _5867;
                            spvUnsafeArray<float2, 3> _5868;
                            if (_5919)
                            {
                                float2 _5922 = _5912 * 2.0;
                                _5867[0] = float2(3.0) - _5922;
                                _5867[1] = float2(1.0) + _5922;
                                _5868[0] = ((float2(2.0) - _5912) / _5867[0]) - float2(1.0);
                                _5868[1] = (_5912 / _5867[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _5949 = _5912 * 3.0;
                                _5867[0] = float2(4.0) - _5949;
                                _5867[1] = float2(7.0);
                                _5867[2] = float2(1.0) + _5949;
                                _5868[0] = ((float2(3.0) - (_5912 * 2.0)) / _5867[0]) - float2(2.0);
                                _5868[1] = (float2(3.0) + _5912) / _5867[1];
                                _5868[2] = (_5912 / _5867[2]) + float2(2.0);
                            }
                            int _10678 = _5919 ? 2 : 3;
                            int _9518;
                            float _9521;
                            _9521 = 0.0;
                            _9518 = 0;
                            float _9527;
                            for (; _9518 < _10678; _9521 = _9527, _9518++)
                            {
                                _9527 = _9521;
                                for (int _9524 = 0; _9524 < _10678; )
                                {
                                    _9527 += ((_5867[_9524].x * _5867[_9518].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_5915 + float2(_5868[_9524].x, _5868[_9518].y)), _5857.xy, _5857.zw), _5820).xy, _5820));
                                    _9524++;
                                    continue;
                                }
                            }
                            _9528 = _9521 * (_5919 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _9529 = _9528;
                        break;
                    } while(false);
                    _9550 = mix(_9509, _9529, _5426);
                    _9547 = mix(_600[_9496], _600[_5428], float3(_5426));
                }
                else
                {
                    _9550 = mix(_9509, 1.0, _5426);
                    _9547 = _600[_9496];
                }
                _9549 = _9550;
                _9546 = _9547;
            }
            else
            {
                _9549 = _9509;
                _9546 = _600[_9496];
            }
            _9552 = select(float3(1.0), _9546, bool3(_226._m22.w > 0.5));
            _9551 = _9549;
            break;
        } while(false);
        _10095 = _9551;
        _10039 = _9584 * _9552;
    }
    else
    {
        _10095 = 1.0;
        _10039 = _9584;
    }
    float3 _2996 = _226._m5.xyz * _226._m4.w;
    bool _3000 = _1613._m6.w > 0.5;
    float _9882;
    if (_3000)
    {
        _9882 = 1.0;
    }
    else
    {
        float4 _9881;
        if (_2694)
        {
            float4 _9805;
            if (_9358.x > 0.0)
            {
                _9805 = _2623.sample(_1263, _9374, gradient2d(_9390.xy, _9390.zw)) * _9358.x;
            }
            else
            {
                _9805 = float4(0.0);
            }
            float4 _9879;
            if (_9358.y > 0.0)
            {
                _9879 = _9805 + (_2623.sample(_1263, _9412, gradient2d(_9429.xy, _9429.zw)) * _9358.y);
            }
            else
            {
                _9879 = _9805;
            }
            float4 _9880;
            if (_9358.z > 0.0)
            {
                _9880 = _9879 + (_2623.sample(_1263, _9453, gradient2d(_9472.xy, _9472.zw)) * _9358.z);
            }
            else
            {
                _9880 = _9879;
            }
            _9881 = _9880;
        }
        else
        {
            _9881 = _2623.sample(_1263, _2690);
        }
        _9882 = 1.0 + (_1613._m4.w * (_9881.x - 1.0));
    }
    float _3027 = abs(in.m_1689.w);
    float _10193;
    if (_3027 > 0.0)
    {
        _10193 = _9882 * fast::min(_3027, 1.0);
    }
    else
    {
        _10193 = _9882;
    }
    float3 _10351;
    if (!_2917)
    {
        float _3043 = dot(_10053, _2947);
        float3 _10343;
        if (_226._m29.x > 0.5)
        {
            float _6161 = (_226._m29.z * _10053.x) - (_226._m29.w * _10053.z);
            float _6174 = (_226._m29.w * _10053.x) + (_226._m29.z * _10053.z);
            float _6192 = 1.09254801273345947265625 * _6161;
            spvUnsafeArray<float, 9> _8985 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10053.y, 0.48860299587249755859375 * _6174, 0.48860299587249755859375 * _6161, _6192 * _10053.y, (1.09254801273345947265625 * _10053.y) * _6174, 0.3153919875621795654296875 * (((3.0 * _6174) * _6174) - 1.0), _6192 * _6174, 0.546274006366729736328125 * ((_6161 * _6161) - (_10053.y * _10053.y)) });
            spvUnsafeArray<float, 9> _6106 = _8985;
            float3 _10342;
            _10342 = float3(0.0);
            for (int _10341 = 0; _10341 < 9; )
            {
                _10342 += (_1261.read(uint2((int2(496, 256) + int2(_10341, 0))), 0).xyz * _6106[_10341]);
                _10341++;
                continue;
            }
            _10343 = fast::max(_10342, float3(0.0)) * _226._m29.y;
        }
        else
        {
            _10343 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10053.y * 0.5) + 0.5)) * _226._m8.w;
        }
        float3 _3093 = (_10039 * ((_10343 * _10193) + ((_2996 * fast::max(_3043, 0.0)) * _10095))) + ((_2996 * ((powr(fast::max(dot(_10053, _2959), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3043))) * _10095);
        float3 _10352;
        if (_226._m13.w > 0.5)
        {
            float2 _6277 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _6305 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _6277.y) * _226._m13.x) + _6277.x);
            uint _6307 = _6305 >> uint(2);
            uint _6309 = _6305 & 3u;
            uint _6313 = _2438._m0[_6307][_6309] & 65535u;
            uint _6315 = _2438._m0[_6307][_6309] >> uint(16);
            float3 _10353;
            _10353 = _3093;
            float3 _3174;
            spvUnsafeArray<float2, 3> _6723;
            spvUnsafeArray<float2, 3> _6724;
            spvUnsafeArray<float2, 3> _6936;
            spvUnsafeArray<float2, 3> _6937;
            for (uint _10350 = _6313; _10350 < (_6313 + _6315); _10353 = _3174, _10350++)
            {
                uint _6321 = _10350 / 3u;
                uint _6334 = (_2459._m0[_6321 >> uint(2)][_6321 & 3u] >> ((_10350 - (_6321 * 3u)) * 10u)) & 1023u;
                float3 _6351 = _2301._m0[_6334].xyz - in.m_2308;
                float _6354 = dot(_6351, _6351);
                float _6358 = _6354 * _2301._m0[_6334].w;
                float _6363 = fast::clamp(1.0 - (_6358 * _6358), 0.0, 1.0);
                float3 _6368 = _6351 * rsqrt(fast::max(_6354, 9.9999999392252902907785028219223e-09));
                float _6386 = fast::clamp((dot(-_6368, _2343._m0[_6334].xyz) * _2335._m0[_6334].w) + _2343._m0[_6334].w, 0.0, 1.0);
                float3 _6399 = _2335._m0[_6334].xyz * ((((_6363 * _6363) * _6386) * _6386) / fast::max(_6354, 9.9999997473787516355514526367188e-05));
                float3 _10576;
                if (_2970)
                {
                    float _10522;
                    do
                    {
                        uint _6435 = uint(_226._m21.z);
                        if (_6334 < _6435)
                        {
                            float _6457 = _226._m26[_6334].z * fast::max((_226._m15[_6334] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _6481 = _226._m15[_6334] * float4((in.m_2308 + (_2965 * (_6457 * _226._m25.x))) + (_6368 * (_6457 * _226._m25.y)), 1.0);
                            float _6483 = _6481.w;
                            if (_6483 <= 0.0)
                            {
                                _10522 = 1.0;
                                break;
                            }
                            float3 _6492 = _6481.xyz / float3(_6483);
                            float _6494 = _6492.x;
                            bool _6495 = _6494 < 0.0;
                            bool _6502;
                            if (!_6495)
                            {
                                _6502 = _6494 > 1.0;
                            }
                            else
                            {
                                _6502 = _6495;
                            }
                            bool _6509;
                            if (!_6502)
                            {
                                _6509 = _6492.y < 0.0;
                            }
                            else
                            {
                                _6509 = _6502;
                            }
                            bool _6516;
                            if (!_6509)
                            {
                                _6516 = _6492.y > 1.0;
                            }
                            else
                            {
                                _6516 = _6509;
                            }
                            bool _6523;
                            if (!_6516)
                            {
                                _6523 = _6492.z > 1.0;
                            }
                            else
                            {
                                _6523 = _6516;
                            }
                            if (_6523)
                            {
                                _10522 = 1.0;
                                break;
                            }
                            float _6529 = _6492.z;
                            float2 _6695 = _226._m22.xy * 0.5;
                            float2 _6700 = _226._m26[_6334].xy + (_6492.xy * _226._m23.zw);
                            float4 _6713 = float4(_226._m26[_6334].xy + _6695, (_226._m26[_6334].xy + _226._m23.zw) - _6695);
                            float _10521;
                            do
                            {
                                int _6739 = int(_226._m22.z);
                                if (_6739 <= 0)
                                {
                                    float2 _6749 = fast::clamp(_6700, _6713.xy, _6713.zw);
                                    _10521 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_6749, _6529).xy, _6529);
                                    break;
                                }
                                float2 _6762 = (_6700 / _226._m22.xy) + float2(0.5);
                                float2 _6763 = floor(_6762);
                                float2 _6768 = _6762 - _6763;
                                float2 _6771 = _6763 - float2(0.5);
                                bool _6775 = _6739 == 1;
                                if (_6775)
                                {
                                    float2 _6778 = _6768 * 2.0;
                                    _6723[0] = float2(3.0) - _6778;
                                    _6723[1] = float2(1.0) + _6778;
                                    _6724[0] = ((float2(2.0) - _6768) / _6723[0]) - float2(1.0);
                                    _6724[1] = (_6768 / _6723[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6805 = _6768 * 3.0;
                                    _6723[0] = float2(4.0) - _6805;
                                    _6723[1] = float2(7.0);
                                    _6723[2] = float2(1.0) + _6805;
                                    _6724[0] = ((float2(3.0) - (_6768 * 2.0)) / _6723[0]) - float2(2.0);
                                    _6724[1] = (float2(3.0) + _6768) / _6723[1];
                                    _6724[2] = (_6768 / _6723[2]) + float2(2.0);
                                }
                                int _10682 = _6775 ? 2 : 3;
                                int _10511;
                                float _10514;
                                _10514 = 0.0;
                                _10511 = 0;
                                float _10520;
                                for (; _10511 < _10682; _10514 = _10520, _10511++)
                                {
                                    _10520 = _10514;
                                    for (int _10517 = 0; _10517 < _10682; )
                                    {
                                        _10520 += ((_6723[_10517].x * _6723[_10511].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6771 + float2(_6724[_10517].x, _6724[_10511].y)), _6713.xy, _6713.zw), _6529).xy, _6529));
                                        _10517++;
                                        continue;
                                    }
                                }
                                _10521 = _10514 * (_6775 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10522 = _10521;
                            break;
                        }
                        uint _6539 = _6334 - _6435;
                        if (_6539 >= uint(_226._m21.w))
                        {
                            _10522 = 1.0;
                            break;
                        }
                        float _6560 = _226._m27[_6539].w * length(in.m_2308 - _226._m27[_6539].xyz);
                        float3 _6578 = ((in.m_2308 + (_2965 * (_6560 * _226._m25.x))) + (_6368 * (_6560 * _226._m25.y))) - _226._m27[_6539].xyz;
                        float3 _6580 = abs(_6578);
                        float _6582 = _6580.x;
                        float _6584 = _6580.y;
                        bool _6585 = _6582 >= _6584;
                        bool _6593;
                        if (_6585)
                        {
                            _6593 = _6582 >= _6580.z;
                        }
                        else
                        {
                            _6593 = _6585;
                        }
                        float _10496;
                        int _10498;
                        if (_6593)
                        {
                            _10498 = (_6578.x > 0.0) ? 0 : 1;
                            _10496 = _6582;
                        }
                        else
                        {
                            float _6605 = _6580.z;
                            bool _6606 = _6584 >= _6605;
                            int _10499;
                            if (_6606)
                            {
                                _10499 = (_6578.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10499 = (_6578.z > 0.0) ? 4 : 5;
                            }
                            _10498 = _10499;
                            _10496 = _6606 ? _6584 : _6605;
                        }
                        if (_10496 <= 0.0)
                        {
                            _10522 = 1.0;
                            break;
                        }
                        float2 _6643 = float2(dot(_6578, _904[_10498]), dot(_6578, _913[_10498])) / float2(_10496 * _226._m24.z);
                        float _6650 = _226._m28[_6539].z + (_226._m28[_6539].w / _10496);
                        if (_6650 > 1.0)
                        {
                            _10522 = 1.0;
                            break;
                        }
                        float2 _6668 = _226._m28[_6539].xy + (float2(float(spvSMod(_10498, 3)), float(_10498 / 3)) * _226._m24.xy);
                        float2 _6908 = _226._m22.xy * 0.5;
                        float2 _6913 = _6668 + (float2(0.5 + (0.5 * _6643.x), 0.5 - (0.5 * _6643.y)) * _226._m24.xy);
                        float4 _6926 = float4(_6668 + _6908, (_6668 + _226._m24.xy) - _6908);
                        float _10510;
                        do
                        {
                            int _6952 = int(_226._m22.z);
                            if (_6952 <= 0)
                            {
                                _10510 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_6913, _6926.xy, _6926.zw), _6650).xy, _6650);
                                break;
                            }
                            float2 _6975 = (_6913 / _226._m22.xy) + float2(0.5);
                            float2 _6976 = floor(_6975);
                            float2 _6981 = _6975 - _6976;
                            float2 _6984 = _6976 - float2(0.5);
                            bool _6988 = _6952 == 1;
                            if (_6988)
                            {
                                float2 _6991 = _6981 * 2.0;
                                _6936[0] = float2(3.0) - _6991;
                                _6936[1] = float2(1.0) + _6991;
                                _6937[0] = ((float2(2.0) - _6981) / _6936[0]) - float2(1.0);
                                _6937[1] = (_6981 / _6936[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _7018 = _6981 * 3.0;
                                _6936[0] = float2(4.0) - _7018;
                                _6936[1] = float2(7.0);
                                _6936[2] = float2(1.0) + _7018;
                                _6937[0] = ((float2(3.0) - (_6981 * 2.0)) / _6936[0]) - float2(2.0);
                                _6937[1] = (float2(3.0) + _6981) / _6936[1];
                                _6937[2] = (_6981 / _6936[2]) + float2(2.0);
                            }
                            int _10685 = _6988 ? 2 : 3;
                            int _10500;
                            float _10503;
                            _10503 = 0.0;
                            _10500 = 0;
                            float _10509;
                            for (; _10500 < _10685; _10503 = _10509, _10500++)
                            {
                                _10509 = _10503;
                                for (int _10506 = 0; _10506 < _10685; )
                                {
                                    _10509 += ((_6936[_10506].x * _6936[_10500].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_6984 + float2(_6937[_10506].x, _6937[_10500].y)), _6926.xy, _6926.zw), _6650).xy, _6650));
                                    _10506++;
                                    continue;
                                }
                            }
                            _10510 = _10503 * (_6988 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10522 = _10510;
                        break;
                    } while(false);
                    _10576 = _6399 * _10522;
                }
                else
                {
                    _10576 = _6399;
                }
                float _3145 = dot(_10053, _6368);
                _3174 = _10353 + (((_10039 * fast::max(_3145, 0.0)) * _10576) + (_10576 * ((powr(fast::max(dot(_10053, fast::normalize(_6368 + _2954)), 0.0), _1613._m1.w) * _1613._m1.z) * step(0.0, _3145))));
            }
            _10352 = _10353;
        }
        else
        {
            _10352 = _3093;
        }
        _10351 = _10352;
    }
    else
    {
        float4 _9928;
        if (_2694)
        {
            float4 _9912;
            if (_9358.x > 0.0)
            {
                _9912 = _3183.sample(_1263, _9374, gradient2d(_9390.xy, _9390.zw)) * _9358.x;
            }
            else
            {
                _9912 = float4(0.0);
            }
            float4 _9926;
            if (_9358.y > 0.0)
            {
                _9926 = _9912 + (_3183.sample(_1263, _9412, gradient2d(_9429.xy, _9429.zw)) * _9358.y);
            }
            else
            {
                _9926 = _9912;
            }
            float4 _9927;
            if (_9358.z > 0.0)
            {
                _9927 = _9926 + (_3183.sample(_1263, _9453, gradient2d(_9472.xy, _9472.zw)) * _9358.z);
            }
            else
            {
                _9927 = _9926;
            }
            _9928 = _9927;
        }
        else
        {
            _9928 = _3183.sample(_1263, _2690);
        }
        float _3202 = fast::clamp((_1613._m4.x * _9928.z) * in.m_3198.y, 0.0, 1.0);
        float _3213 = fast::clamp((_1613._m4.y * _9928.y) * in.m_3198.x, 0.04500000178813934326171875, 1.0);
        float _10031;
        float _10044;
        if (_9943 > 0.0)
        {
            _10044 = mix(_3202, _9994.y, _9943);
            _10031 = mix(_3213, fast::max(_9994.x, 0.04500000178813934326171875), _9943);
        }
        else
        {
            _10044 = _3202;
            _10031 = _3213;
        }
        float _3232 = _10031 * _10031;
        float3 _3237 = _10039 * (1.0 - _10044);
        float3 _3243 = mix(float3(0.039999999105930328369140625), _10039, float3(_10044));
        bool _3247 = _9490 > 0.0;
        float3 _10080;
        if (_3247)
        {
            float3 _3252 = dfdx(in.m_2308);
            float3 _3254 = dfdy(in.m_2308);
            float3 _3255 = cross(_3252, _3254);
            float3 _10081;
            if (dot(_3255, _3255) > 9.9999996826552253889678874634872e-21)
            {
                _10081 = fast::normalize((fast::normalize(_3255) * ((dot(_3255, _2954) < 0.0) ? (-1.0) : 1.0)) + (_10053 - _2803));
            }
            else
            {
                _10081 = _10053;
            }
            _10080 = _10081;
        }
        else
        {
            _10080 = _10053;
        }
        float _3281 = fast::max(dot(_10080, _2954), 9.9999997473787516355514526367188e-05);
        float _3290 = dot(_10080, _2947);
        float _3291 = fast::clamp(_3290, 0.0, 1.0);
        float _3296 = fast::clamp(dot(_10080, _2959), 0.0, 1.0);
        float _3301 = fast::clamp(dot(_2954, _2959), 0.0, 1.0);
        float _10084;
        float _10085;
        if (_3247)
        {
            _10085 = fast::max(_3281, 0.5);
            _10084 = fast::max(_3301, 0.5);
        }
        else
        {
            _10085 = _3281;
            _10084 = _3301;
        }
        float3 _7181 = float3(1.0) - _3243;
        float3 _7184 = _3243 + (_7181 * powr(1.0 - _10084, 5.0));
        float _7191 = _3232 * _3232;
        float _7196 = _7191 - 1.0;
        float _7198 = ((_3296 * _3296) * _7196) + 1.0;
        float _7218 = 1.0 - _7191;
        float _7222 = sqrt(((_10085 * _10085) * _7218) + _7191);
        float3 _3347 = (((((float3(1.0) - _7184) * _3237) * fast::clamp(dot(_10053, _2947), 0.0, 1.0)) + (((_7184 * ((_7191 / ((3.1415927410125732421875 * _7198) * _7198)) * (0.5 / fast::max((_3291 * _7222) + (_10085 * sqrt(((_3291 * _3291) * _7218) + _7191)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3291)) * _2996) * _10095;
        float3 _10207;
        if (_3247)
        {
            _10207 = _3347 + (((((_3237 * _2996) * _10095) * _9490) * fast::clamp(-_3290, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_2954, _2947), 0.0, 1.0), 3.0))));
        }
        else
        {
            _10207 = _3347;
        }
        float3 _10129;
        float2 _10153;
        float3 _10165;
        if (_226._m29.x > 0.5)
        {
            float4 _7255 = _1367.sample(_1369, (((float2(_10085, _10031) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _7314 = (_226._m29.z * _10053.x) - (_226._m29.w * _10053.z);
            float _7327 = (_226._m29.w * _10053.x) + (_226._m29.z * _10053.z);
            float _7345 = 1.09254801273345947265625 * _7314;
            spvUnsafeArray<float, 9> _8966 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _10053.y, 0.48860299587249755859375 * _7327, 0.48860299587249755859375 * _7314, _7345 * _10053.y, (1.09254801273345947265625 * _10053.y) * _7327, 0.3153919875621795654296875 * (((3.0 * _7327) * _7327) - 1.0), _7345 * _7327, 0.546274006366729736328125 * ((_7314 * _7314) - (_10053.y * _10053.y)) });
            spvUnsafeArray<float, 9> _7259 = _8966;
            float3 _10111;
            _10111 = float3(0.0);
            for (int _10110 = 0; _10110 < 9; )
            {
                _10111 += (_1261.read(uint2((int2(496, 256) + int2(_10110, 0))), 0).xyz * _7259[_10110]);
                _10110++;
                continue;
            }
            float3 _3399 = reflect(-_2954, _10080);
            float _7440 = _3399.x;
            float _7445 = _3399.z;
            float2 _7477 = float2((precise::atan2((_226._m29.z * _7440) - (_226._m29.w * _7445), -((_226._m29.w * _7440) + (_226._m29.z * _7445))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3399.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _7409 = _10031 * 5.0;
            int _7412 = min(int(_7409), 4);
            float2 _7498 = (_7477 * float2(_1323[_7412].zw)) - float2(0.5);
            float2 _7500 = floor(_7498);
            float2 _7503 = _7498 - _7500;
            int _7506 = int(_7500.x);
            int _7509 = int(_7500.y);
            int _10114;
            if (_7506 < 0)
            {
                _10114 = _7506 + _1323[_7412].z;
            }
            else
            {
                _10114 = _7506;
            }
            int _10115;
            if (_10114 >= _1323[_7412].z)
            {
                _10115 = _10114 - _1323[_7412].z;
            }
            else
            {
                _10115 = _10114;
            }
            int _7529 = _10115 + 1;
            int _10686 = (_7529 == _1323[_7412].z) ? 0 : _7529;
            int _7544 = min((_7509 + 1), (_1323[_7412].w - 1));
            int _7546 = max(_7509, 0);
            float3 _7599 = float3(_7503.x);
            int _7419 = _7412 + 1;
            float2 _7631 = (_7477 * float2(_1323[_7419].zw)) - float2(0.5);
            float2 _7633 = floor(_7631);
            float2 _7636 = _7631 - _7633;
            int _7639 = int(_7633.x);
            int _7642 = int(_7633.y);
            int _10121;
            if (_7639 < 0)
            {
                _10121 = _7639 + _1323[_7419].z;
            }
            else
            {
                _10121 = _7639;
            }
            int _10122;
            if (_10121 >= _1323[_7419].z)
            {
                _10122 = _10121 - _1323[_7419].z;
            }
            else
            {
                _10122 = _10121;
            }
            int _7662 = _10122 + 1;
            int _10687 = (_7662 == _1323[_7419].z) ? 0 : _7662;
            int _7677 = min((_7642 + 1), (_1323[_7419].w - 1));
            int _7679 = max(_7642, 0);
            float3 _7732 = float3(_7636.x);
            float3 _7434 = mix(mix(mix(_1261.read(uint2((_1323[_7412].xy + int2(_10115, _7546))), 0).xyz, _1261.read(uint2((_1323[_7412].xy + int2(_10686, _7546))), 0).xyz, _7599), mix(_1261.read(uint2((_1323[_7412].xy + int2(_10115, _7544))), 0).xyz, _1261.read(uint2((_1323[_7412].xy + int2(_10686, _7544))), 0).xyz, _7599), float3(_7503.y)), mix(mix(_1261.read(uint2((_1323[_7419].xy + int2(_10122, _7679))), 0).xyz, _1261.read(uint2((_1323[_7419].xy + int2(_10687, _7679))), 0).xyz, _7732), mix(_1261.read(uint2((_1323[_7419].xy + int2(_10122, _7677))), 0).xyz, _1261.read(uint2((_1323[_7419].xy + int2(_10687, _7677))), 0).xyz, _7732), float3(_7636.y)), float3(_7409 - float(_7412))) * _226._m29.y;
            _10165 = fast::max(_10111, float3(0.0)) * _226._m29.y;
            _10153 = _7255.xy;
            _10129 = _7434;
        }
        else
        {
            float4 _7750 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _10031) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _7752 = _7750.x;
            float3 _7787 = mix(_226._m9.xyz, _226._m8.xyz, float3((_10053.y * 0.5) + 0.5)) * _226._m8.w;
            _10165 = _7787;
            _10153 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_7752 * _7752, exp2((-9.27999973297119140625) * _10085)) * _7752) + _7750.y)) + _7750.zw;
            _10129 = mix(mix(_226._m9.xyz, _226._m8.xyz, float3((reflect(-_2954, _10080).y * 0.5) + 0.5)) * _226._m8.w, _7787, float3(_10031));
        }
        bool _3431;
        if (_3000)
        {
            _3431 = _226._m33.z > 0.5;
        }
        else
        {
            _3431 = _3000;
        }
        float3 _10174;
        if (_3431)
        {
            float3 _10150;
            do
            {
                float _7866 = ((_226._m32.x * (1.0 - smoothstep(_226._m33.x * 0.5, _226._m33.x, abs(dot(_226._m31.xyz, in.m_2308) - _226._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_2965, _226._m31.xyz))) * (1.0 - smoothstep(_226._m32.y * 0.5, _226._m32.y, _10031));
                if (_7866 <= 0.0)
                {
                    _10150 = _10129;
                    break;
                }
                float4 _7891 = _226._m30 * float4(in.m_2308 + ((_10053 - (_226._m31.xyz * dot(_10053, _226._m31.xyz))) * _226._m32.w), 1.0);
                float2 _7904 = ((float2(_7891.x, -_7891.y) / float2(_7891.w)) * 0.5) + float2(0.5);
                float _7908 = _226._m32.z * _10031;
                float3 _10148;
                float _10149;
                _10149 = 0.0;
                _10148 = float3(0.0);
                for (int _10147 = 0; _10147 < 12; )
                {
                    float _7915 = float(_10147);
                    float _7923 = _7915 * 2.3999631404876708984375;
                    float2 _7935 = _7904 + (float2(cos(_7923) * _226._m33.y, sin(_7923)) * (sqrt((_7915 + 0.5) * 0.083333335816860198974609375) * _7908));
                    float2 _7940 = fast::min(_7935, float2(1.0) - _7935);
                    float _7946 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_7940.x, _7940.y));
                    float4 _7954 = _2623.sample(_1263, fast::clamp(_7935, float2(0.0), float2(1.0)), level(0.0));
                    float3 _7956 = _7954.xyz;
                    _10149 += (_7954.w * _7946);
                    _10148 += ((_7956 / (float3(1.0) - fast::min(_7956, float3(0.99500000476837158203125)))) * _7946);
                    _10147++;
                    continue;
                }
                _10150 = mix(_10129, (_10148 * float3(0.083333335816860198974609375)) + (_10129 * (1.0 - (_10149 * 0.083333335816860198974609375))), float3(_7866));
                break;
            } while(false);
            _10174 = _10150;
        }
        else
        {
            _10174 = _10129;
        }
        float3 _3451 = (_3243 * _10153.x) + float3(_10153.y);
        float3 _3467 = _10207 + (((((float3(1.0) - _3451) * _3237) * _10165) + (_3451 * _10174)) * _10193);
        float3 _10354;
        if (_226._m13.w > 0.5)
        {
            float2 _8020 = fast::clamp(floor(gl_FragCoord.xy * _226._m12.xy), float2(0.0), _226._m13.xy - float2(1.0));
            uint _8048 = uint((((fast::clamp(floor((log2(fast::max(dot(_226._m11.xyz, in.m_2308) + _226._m11.w, 9.9999999747524270787835121154785e-07)) * _226._m12.z) + _226._m12.w), 0.0, _226._m13.z - 1.0) * _226._m13.y) + _8020.y) * _226._m13.x) + _8020.x);
            uint _8050 = _8048 >> uint(2);
            uint _8052 = _8048 & 3u;
            uint _8056 = _2438._m0[_8050][_8052] & 65535u;
            uint _8058 = _2438._m0[_8050][_8052] >> uint(16);
            float3 _10307;
            _10307 = _3467;
            float3 _3567;
            spvUnsafeArray<float2, 3> _8466;
            spvUnsafeArray<float2, 3> _8467;
            spvUnsafeArray<float2, 3> _8679;
            spvUnsafeArray<float2, 3> _8680;
            for (uint _10210 = _8056; _10210 < (_8056 + _8058); _10307 = _3567, _10210++)
            {
                uint _8064 = _10210 / 3u;
                uint _8077 = (_2459._m0[_8064 >> uint(2)][_8064 & 3u] >> ((_10210 - (_8064 * 3u)) * 10u)) & 1023u;
                float3 _8094 = _2301._m0[_8077].xyz - in.m_2308;
                float _8097 = dot(_8094, _8094);
                float _8101 = _8097 * _2301._m0[_8077].w;
                float _8106 = fast::clamp(1.0 - (_8101 * _8101), 0.0, 1.0);
                float3 _8111 = _8094 * rsqrt(fast::max(_8097, 9.9999999392252902907785028219223e-09));
                float _8129 = fast::clamp((dot(-_8111, _2343._m0[_8077].xyz) * _2335._m0[_8077].w) + _2343._m0[_8077].w, 0.0, 1.0);
                float3 _8142 = _2335._m0[_8077].xyz * ((((_8106 * _8106) * _8129) * _8129) / fast::max(_8097, 9.9999997473787516355514526367188e-05));
                float3 _10305;
                if (_2970)
                {
                    float _10237;
                    do
                    {
                        uint _8178 = uint(_226._m21.z);
                        if (_8077 < _8178)
                        {
                            float _8200 = _226._m26[_8077].z * fast::max((_226._m15[_8077] * float4(in.m_2308, 1.0)).w, 0.0);
                            float4 _8224 = _226._m15[_8077] * float4((in.m_2308 + (_2965 * (_8200 * _226._m25.x))) + (_8111 * (_8200 * _226._m25.y)), 1.0);
                            float _8226 = _8224.w;
                            if (_8226 <= 0.0)
                            {
                                _10237 = 1.0;
                                break;
                            }
                            float3 _8235 = _8224.xyz / float3(_8226);
                            float _8237 = _8235.x;
                            bool _8238 = _8237 < 0.0;
                            bool _8245;
                            if (!_8238)
                            {
                                _8245 = _8237 > 1.0;
                            }
                            else
                            {
                                _8245 = _8238;
                            }
                            bool _8252;
                            if (!_8245)
                            {
                                _8252 = _8235.y < 0.0;
                            }
                            else
                            {
                                _8252 = _8245;
                            }
                            bool _8259;
                            if (!_8252)
                            {
                                _8259 = _8235.y > 1.0;
                            }
                            else
                            {
                                _8259 = _8252;
                            }
                            bool _8266;
                            if (!_8259)
                            {
                                _8266 = _8235.z > 1.0;
                            }
                            else
                            {
                                _8266 = _8259;
                            }
                            if (_8266)
                            {
                                _10237 = 1.0;
                                break;
                            }
                            float _8272 = _8235.z;
                            float2 _8438 = _226._m22.xy * 0.5;
                            float2 _8443 = _226._m26[_8077].xy + (_8235.xy * _226._m23.zw);
                            float4 _8456 = float4(_226._m26[_8077].xy + _8438, (_226._m26[_8077].xy + _226._m23.zw) - _8438);
                            float _10236;
                            do
                            {
                                int _8482 = int(_226._m22.z);
                                if (_8482 <= 0)
                                {
                                    float2 _8492 = fast::clamp(_8443, _8456.xy, _8456.zw);
                                    _10236 = spvDepthCast(_246).sample_compare(_246Smplr, float3(_8492, _8272).xy, _8272);
                                    break;
                                }
                                float2 _8505 = (_8443 / _226._m22.xy) + float2(0.5);
                                float2 _8506 = floor(_8505);
                                float2 _8511 = _8505 - _8506;
                                float2 _8514 = _8506 - float2(0.5);
                                bool _8518 = _8482 == 1;
                                if (_8518)
                                {
                                    float2 _8521 = _8511 * 2.0;
                                    _8466[0] = float2(3.0) - _8521;
                                    _8466[1] = float2(1.0) + _8521;
                                    _8467[0] = ((float2(2.0) - _8511) / _8466[0]) - float2(1.0);
                                    _8467[1] = (_8511 / _8466[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8548 = _8511 * 3.0;
                                    _8466[0] = float2(4.0) - _8548;
                                    _8466[1] = float2(7.0);
                                    _8466[2] = float2(1.0) + _8548;
                                    _8467[0] = ((float2(3.0) - (_8511 * 2.0)) / _8466[0]) - float2(2.0);
                                    _8467[1] = (float2(3.0) + _8511) / _8466[1];
                                    _8467[2] = (_8511 / _8466[2]) + float2(2.0);
                                }
                                int _10689 = _8518 ? 2 : 3;
                                int _10226;
                                float _10229;
                                _10229 = 0.0;
                                _10226 = 0;
                                float _10235;
                                for (; _10226 < _10689; _10229 = _10235, _10226++)
                                {
                                    _10235 = _10229;
                                    for (int _10232 = 0; _10232 < _10689; )
                                    {
                                        _10235 += ((_8466[_10232].x * _8466[_10226].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8514 + float2(_8467[_10232].x, _8467[_10226].y)), _8456.xy, _8456.zw), _8272).xy, _8272));
                                        _10232++;
                                        continue;
                                    }
                                }
                                _10236 = _10229 * (_8518 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _10237 = _10236;
                            break;
                        }
                        uint _8282 = _8077 - _8178;
                        if (_8282 >= uint(_226._m21.w))
                        {
                            _10237 = 1.0;
                            break;
                        }
                        float _8303 = _226._m27[_8282].w * length(in.m_2308 - _226._m27[_8282].xyz);
                        float3 _8321 = ((in.m_2308 + (_2965 * (_8303 * _226._m25.x))) + (_8111 * (_8303 * _226._m25.y))) - _226._m27[_8282].xyz;
                        float3 _8323 = abs(_8321);
                        float _8325 = _8323.x;
                        float _8327 = _8323.y;
                        bool _8328 = _8325 >= _8327;
                        bool _8336;
                        if (_8328)
                        {
                            _8336 = _8325 >= _8323.z;
                        }
                        else
                        {
                            _8336 = _8328;
                        }
                        float _10211;
                        int _10213;
                        if (_8336)
                        {
                            _10213 = (_8321.x > 0.0) ? 0 : 1;
                            _10211 = _8325;
                        }
                        else
                        {
                            float _8348 = _8323.z;
                            bool _8349 = _8327 >= _8348;
                            int _10214;
                            if (_8349)
                            {
                                _10214 = (_8321.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _10214 = (_8321.z > 0.0) ? 4 : 5;
                            }
                            _10213 = _10214;
                            _10211 = _8349 ? _8327 : _8348;
                        }
                        if (_10211 <= 0.0)
                        {
                            _10237 = 1.0;
                            break;
                        }
                        float2 _8386 = float2(dot(_8321, _904[_10213]), dot(_8321, _913[_10213])) / float2(_10211 * _226._m24.z);
                        float _8393 = _226._m28[_8282].z + (_226._m28[_8282].w / _10211);
                        if (_8393 > 1.0)
                        {
                            _10237 = 1.0;
                            break;
                        }
                        float2 _8411 = _226._m28[_8282].xy + (float2(float(spvSMod(_10213, 3)), float(_10213 / 3)) * _226._m24.xy);
                        float2 _8651 = _226._m22.xy * 0.5;
                        float2 _8656 = _8411 + (float2(0.5 + (0.5 * _8386.x), 0.5 - (0.5 * _8386.y)) * _226._m24.xy);
                        float4 _8669 = float4(_8411 + _8651, (_8411 + _226._m24.xy) - _8651);
                        float _10225;
                        do
                        {
                            int _8695 = int(_226._m22.z);
                            if (_8695 <= 0)
                            {
                                _10225 = spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_8656, _8669.xy, _8669.zw), _8393).xy, _8393);
                                break;
                            }
                            float2 _8718 = (_8656 / _226._m22.xy) + float2(0.5);
                            float2 _8719 = floor(_8718);
                            float2 _8724 = _8718 - _8719;
                            float2 _8727 = _8719 - float2(0.5);
                            bool _8731 = _8695 == 1;
                            if (_8731)
                            {
                                float2 _8734 = _8724 * 2.0;
                                _8679[0] = float2(3.0) - _8734;
                                _8679[1] = float2(1.0) + _8734;
                                _8680[0] = ((float2(2.0) - _8724) / _8679[0]) - float2(1.0);
                                _8680[1] = (_8724 / _8679[1]) + float2(1.0);
                            }
                            else
                            {
                                float2 _8761 = _8724 * 3.0;
                                _8679[0] = float2(4.0) - _8761;
                                _8679[1] = float2(7.0);
                                _8679[2] = float2(1.0) + _8761;
                                _8680[0] = ((float2(3.0) - (_8724 * 2.0)) / _8679[0]) - float2(2.0);
                                _8680[1] = (float2(3.0) + _8724) / _8679[1];
                                _8680[2] = (_8724 / _8679[2]) + float2(2.0);
                            }
                            int _10692 = _8731 ? 2 : 3;
                            int _10215;
                            float _10218;
                            _10218 = 0.0;
                            _10215 = 0;
                            float _10224;
                            for (; _10215 < _10692; _10218 = _10224, _10215++)
                            {
                                _10224 = _10218;
                                for (int _10221 = 0; _10221 < _10692; )
                                {
                                    _10224 += ((_8679[_10221].x * _8679[_10215].y) * spvDepthCast(_246).sample_compare(_246Smplr, float3(fast::clamp(_226._m22.xy * (_8727 + float2(_8680[_10221].x, _8680[_10215].y)), _8669.xy, _8669.zw), _8393).xy, _8393));
                                    _10221++;
                                    continue;
                                }
                            }
                            _10225 = _10218 * (_8731 ? 0.0625 : 0.0069444444961845874786376953125);
                            break;
                        } while(false);
                        _10237 = _10225;
                        break;
                    } while(false);
                    _10305 = _8142 * _10237;
                }
                else
                {
                    _10305 = _8142;
                }
                float3 _3519 = fast::normalize(_8111 + _2954);
                float _3524 = fast::clamp(dot(_10053, _8111), 0.0, 1.0);
                float _3529 = fast::clamp(dot(_10053, _3519), 0.0, 1.0);
                float3 _8866 = _3243 + (_7181 * powr(1.0 - fast::clamp(dot(_2954, _3519), 0.0, 1.0), 5.0));
                float _8880 = ((_3529 * _3529) * _7196) + 1.0;
                _3567 = _10307 + (((((float3(1.0) - _8866) * _3237) + ((_8866 * ((_7191 / ((3.1415927410125732421875 * _8880) * _8880)) * (0.5 / fast::max((_3524 * _7222) + (_10085 * sqrt(((_3524 * _3524) * _7218) + _7191)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3524) * _10305);
            }
            _10354 = _10307;
        }
        else
        {
            _10354 = _3467;
        }
        _10351 = _10354;
    }
    float4 _3584 = _3579.sample(_1263, _2690);
    float _3605 = -length(_2953);
    float _10396;
    if (_226._m9.w != 0.0)
    {
        float _3629 = _226._m9.w * (in.m_2308 - _226._m6.xyz).y;
        float _10393;
        if (abs(_3629) < 9.9999997473787516355514526367188e-05)
        {
            _10393 = 1.0 - (0.5 * _3629);
        }
        else
        {
            _10393 = (1.0 - exp(fast::min(-_3629, 60.0))) / _3629;
        }
        _10396 = 1.0 - exp((_3605 * (_226._m7.w * exp(fast::min((-_226._m9.w) * (_226._m6.y - _226._m6.w), 30.0)))) * _10393);
    }
    else
    {
        _10396 = 1.0 - exp(_3605 * _226._m7.w);
    }
    float3 _3680 = mix(mix(_10351, _10039, float3(_1613._m1.y)) + (((_1613._m5.xyz * _3584.xyz) * (float3(1.0) + in.m_2967.yzw)) * in.m_3198.z), _226._m7.xyz, float3(_10396));
    float3 _10397;
    if (_226._m33.w > 0.5)
    {
        _10397 = _3680 / (float3(1.0) + _3680);
    }
    else
    {
        _10397 = _3680;
    }
    out.m_3692 = float4(_10397, in.m_2709.w * in.m_2742.w);
    float2 _10495;
    do
    {
        if (in.m_3702.w <= 0.0)
        {
            _10495 = float2(0.0);
            break;
        }
        _10495 = ((in.m_3702.xy / float2(in.m_3702.w)) - (in.m_3701.xy / float2(in.m_3701.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3700 = _10495;
    return out;
}

