// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c36c2c46dc0ea479
// glsl-fnv1a64: 8ca1a5e24f97303a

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

struct _253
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

struct _1877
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

struct _2564
{
    float4 _m0[1024];
};

struct _2598
{
    float4 _m0[1024];
};

struct _2606
{
    float4 _m0[1024];
};

struct _2700
{
    uint4 _m0[1024];
};

struct _2721
{
    uint4 _m0[1024];
};

constant float3 _10821 = {};
constant float2 _10859 = {};
constant float4 _10874 = {};

constant spvUnsafeArray<float3, 4> _850 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1167 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1176 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1589 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4033 [[color(0)]];
    float2 m_4041 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2573 [[user(locn0)]];
    float3 m_1949 [[user(locn1)]];
    float2 m_2940 [[user(locn2)]];
    float4 m_2973 [[user(locn3)]];
    float3 m_1983 [[user(locn4)]];
    float4 m_3294 [[user(locn5)]];
    float4 m_4042 [[user(locn6)]];
    float4 m_4043 [[user(locn7)]];
    float4 m_1954 [[user(locn8)]];
    float3 m_2091 [[user(locn11)]];
    float3 m_2093 [[user(locn12)]];
    float3 m_2095 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _1877& _1879 [[buffer(2)]], constant _2564& _2566 [[buffer(3)]], constant _2598& _2600 [[buffer(4)]], constant _2606& _2608 [[buffer(5)]], constant _2700& _2702 [[buffer(6)]], constant _2721& _2723 [[buffer(7)]], constant _253& _255 [[buffer(15)]], texture2d<float> _275 [[texture(0)]], texture2d<float> _2964 [[texture(1)]], texture2d<float> _3360 [[texture(2)]], texture2d<float> _2348 [[texture(3)]], texture2d<float> _2887 [[texture(4)]], texture2d<float> _3923 [[texture(5)]], texture2d<float> _1527 [[texture(6)]], texture2d<float> _1633 [[texture(7)]], sampler _275Smplr [[sampler(0)]], sampler _1529 [[sampler(1)]], sampler _1635 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _2954 = float2(dot(_1879._m2.xy, in.m_2940) + _1879._m2.z, dot(_1879._m3.xy, in.m_2940) + _1879._m3.z);
    bool _2958 = _1879._m7.x > 0.0;
    float4 _10790;
    float3 _10808;
    float3 _10828;
    float2 _10847;
    float4 _10866;
    float2 _10891;
    float4 _10911;
    float2 _10938;
    float4 _10960;
    if (_2958)
    {
        float3 _4165 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * fast::normalize(in.m_1949));
        float3 _4171 = fast::max(abs(_4165) - float3(0.5), float3(0.0));
        float3 _4174 = _4171 * _4171;
        float3 _4186 = _4174 / float3(fast::max((_4174.x + _4174.y) + _4174.z, 9.9999999392252902907785028219223e-09));
        float3 _4189 = in.m_1983 * _1879._m7.x;
        float3 _4191 = dfdx(in.m_1983);
        float3 _4193 = _4191 * _1879._m7.x;
        float3 _4195 = dfdy(in.m_1983);
        float3 _4197 = _4195 * _1879._m7.x;
        bool _4256 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float2 _10778;
        if (_4256)
        {
            _10778 = _4189.yz;
        }
        else
        {
            _10778 = float2(_4189.z, -_4189.y);
        }
        float2 _4205 = _10778 + _1879._m7.zw;
        bool _4273 = _1879._m7.y > 1.5;
        float2 _10779;
        if (_4273)
        {
            _10779 = _4189.zx;
        }
        else
        {
            _10779 = _4189.xz;
        }
        float2 _4210 = _10779 + _1879._m7.zw;
        float2 _10780;
        if (_4256)
        {
            _10780 = _4189.yx;
        }
        else
        {
            _10780 = float2(_4189.x, -_4189.y);
        }
        float2 _4215 = _10780 + _1879._m7.zw;
        float2 _10781;
        if (_4256)
        {
            _10781 = _4193.yz;
        }
        else
        {
            _10781 = float2(_4193.z, -_4193.y);
        }
        float2 _10782;
        if (_4256)
        {
            _10782 = _4197.yz;
        }
        else
        {
            _10782 = float2(_4197.z, -_4197.y);
        }
        float4 _4226 = float4(_10781, _10782);
        float2 _10783;
        if (_4273)
        {
            _10783 = _4193.zx;
        }
        else
        {
            _10783 = _4193.xz;
        }
        float2 _10784;
        if (_4273)
        {
            _10784 = _4197.zx;
        }
        else
        {
            _10784 = _4197.xz;
        }
        float4 _4237 = float4(_10783, _10784);
        float2 _10785;
        if (_4256)
        {
            _10785 = _4193.yx;
        }
        else
        {
            _10785 = float2(_4193.x, -_4193.y);
        }
        float2 _10786;
        if (_4256)
        {
            _10786 = _4197.yx;
        }
        else
        {
            _10786 = float2(_4197.x, -_4197.y);
        }
        float4 _4248 = float4(_10785, _10786);
        float _4412 = _4186.x;
        float4 _10787;
        if (_4412 > 0.0)
        {
            _10787 = _2964.sample(_1529, _4205, gradient2d(_4226.xy, _4226.zw)) * _4412;
        }
        else
        {
            _10787 = float4(0.0);
        }
        float _4431 = _4186.y;
        float4 _10788;
        if (_4431 > 0.0)
        {
            _10788 = _10787 + (_2964.sample(_1529, _4210, gradient2d(_4237.xy, _4237.zw)) * _4431);
        }
        else
        {
            _10788 = _10787;
        }
        float _4450 = _4186.z;
        float4 _10789;
        if (_4450 > 0.0)
        {
            _10789 = _10788 + (_2964.sample(_1529, _4215, gradient2d(_4248.xy, _4248.zw)) * _4450);
        }
        else
        {
            _10789 = _10788;
        }
        _10960 = _4248;
        _10938 = _4215;
        _10911 = _4237;
        _10891 = _4210;
        _10866 = _4226;
        _10847 = _4205;
        _10828 = _4186;
        _10808 = _4165;
        _10790 = _10789;
    }
    else
    {
        _10960 = _10874;
        _10938 = _10859;
        _10911 = _10874;
        _10891 = _10859;
        _10866 = _10874;
        _10847 = _10859;
        _10828 = _10821;
        _10808 = _10821;
        _10790 = _2964.sample(_1529, _2954);
    }
    float3 _2982 = (in.m_2973.xyz * _1879._m0.xyz) * _10790.xyz;
    float3 _10793;
    if (_1879._m1.x > 0.5)
    {
        float2 _3003 = floor(in.m_2573.xz * float2(0.5));
        _10793 = _2982 * ((mod(abs(_3003.x + _3003.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _10793 = _2982;
    }
    float3 _11103;
    float _11612;
    float2 _11677;
    if (_1879._m3.w > 0.5)
    {
        float3 _4527;
        float2 _4534;
        float _10791;
        do
        {
            float3 _4498 = float4(_1879._m2.w, _1879._m3.w, 0.0, 0.0).xyy;
            float3 _4501 = floor(_4498 * float3(1.52587890625e-05));
            float3 _4506 = _4498 - (_4501 * 65536.0);
            float3 _4509 = floor(_4506 * float3(0.00390625));
            float3 _4517 = _4506 - (_4509 * 256.0);
            _4527 = (float3(_4517.x, _4509.x, _4501.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4534 = float2(_4517.y, _4509.y) * float2(0.0039215688593685626983642578125);
            float _4537 = _4501.y - 128.0;
            float _4543 = floor(_4537 * 0.03125) * 0.3333333432674407958984375;
            float3 _4549 = fast::normalize(in.m_1949);
            float _4553 = dot(_4549, in.m_1954.xyz);
            float _4565 = (_4553 / fast::max(length(in.m_1954.xyz - (_4549 * _4553)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4565) < (-2.0))
            {
                _10791 = 0.0;
                break;
            }
            float3 _4573 = in.m_1983 * (4.0 * exp2(mod(_4537, 32.0) * 0.3333333432674407958984375));
            float3 _4617 = floor(_4573);
            float3 _4620 = _4573 - _4617;
            float3 _4628 = (_4620 * _4620) * (float3(3.0) - (_4620 * 2.0));
            uint3 _4695 = uint3(int3(_4617));
            uint _4708 = (((_4695.x * 1597334677u) ^ (_4695.y * 3812015801u)) ^ (_4695.z * 2798796415u)) * 1597334677u;
            uint3 _4723 = uint3(int3(_4617 + float3(1.0, 0.0, 0.0)));
            uint _4736 = (((_4723.x * 1597334677u) ^ (_4723.y * 3812015801u)) ^ (_4723.z * 2798796415u)) * 1597334677u;
            float _4637 = _4628.x;
            uint3 _4751 = uint3(int3(_4617 + float3(0.0, 1.0, 0.0)));
            uint _4764 = (((_4751.x * 1597334677u) ^ (_4751.y * 3812015801u)) ^ (_4751.z * 2798796415u)) * 1597334677u;
            uint3 _4779 = uint3(int3(_4617 + float3(1.0, 1.0, 0.0)));
            uint _4792 = (((_4779.x * 1597334677u) ^ (_4779.y * 3812015801u)) ^ (_4779.z * 2798796415u)) * 1597334677u;
            float _4653 = _4628.y;
            uint3 _4807 = uint3(int3(_4617 + float3(0.0, 0.0, 1.0)));
            uint _4820 = (((_4807.x * 1597334677u) ^ (_4807.y * 3812015801u)) ^ (_4807.z * 2798796415u)) * 1597334677u;
            uint3 _4835 = uint3(int3(_4617 + float3(1.0, 0.0, 1.0)));
            uint _4848 = (((_4835.x * 1597334677u) ^ (_4835.y * 3812015801u)) ^ (_4835.z * 2798796415u)) * 1597334677u;
            uint3 _4863 = uint3(int3(_4617 + float3(0.0, 1.0, 1.0)));
            uint _4876 = (((_4863.x * 1597334677u) ^ (_4863.y * 3812015801u)) ^ (_4863.z * 2798796415u)) * 1597334677u;
            uint3 _4891 = uint3(int3(_4617 + float3(1.0)));
            uint _4904 = (((_4891.x * 1597334677u) ^ (_4891.y * 3812015801u)) ^ (_4891.z * 2798796415u)) * 1597334677u;
            float3 _4579 = (_4573 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _4930 = floor(_4579);
            float3 _4933 = _4579 - _4930;
            float3 _4941 = (_4933 * _4933) * (float3(3.0) - (_4933 * 2.0));
            uint3 _5008 = uint3(int3(_4930));
            uint _5021 = (((_5008.x * 1597334677u) ^ (_5008.y * 3812015801u)) ^ (_5008.z * 2798796415u)) * 1597334677u;
            uint3 _5036 = uint3(int3(_4930 + float3(1.0, 0.0, 0.0)));
            uint _5049 = (((_5036.x * 1597334677u) ^ (_5036.y * 3812015801u)) ^ (_5036.z * 2798796415u)) * 1597334677u;
            float _4950 = _4941.x;
            uint3 _5064 = uint3(int3(_4930 + float3(0.0, 1.0, 0.0)));
            uint _5077 = (((_5064.x * 1597334677u) ^ (_5064.y * 3812015801u)) ^ (_5064.z * 2798796415u)) * 1597334677u;
            uint3 _5092 = uint3(int3(_4930 + float3(1.0, 1.0, 0.0)));
            uint _5105 = (((_5092.x * 1597334677u) ^ (_5092.y * 3812015801u)) ^ (_5092.z * 2798796415u)) * 1597334677u;
            float _4966 = _4941.y;
            uint3 _5120 = uint3(int3(_4930 + float3(0.0, 0.0, 1.0)));
            uint _5133 = (((_5120.x * 1597334677u) ^ (_5120.y * 3812015801u)) ^ (_5120.z * 2798796415u)) * 1597334677u;
            uint3 _5148 = uint3(int3(_4930 + float3(1.0, 0.0, 1.0)));
            uint _5161 = (((_5148.x * 1597334677u) ^ (_5148.y * 3812015801u)) ^ (_5148.z * 2798796415u)) * 1597334677u;
            uint3 _5176 = uint3(int3(_4930 + float3(0.0, 1.0, 1.0)));
            uint _5189 = (((_5176.x * 1597334677u) ^ (_5176.y * 3812015801u)) ^ (_5176.z * 2798796415u)) * 1597334677u;
            uint3 _5204 = uint3(int3(_4930 + float3(1.0)));
            uint _5217 = (((_5204.x * 1597334677u) ^ (_5204.y * 3812015801u)) ^ (_5204.z * 2798796415u)) * 1597334677u;
            float _4584 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4543);
            float _4588 = ((mix(mix(mix(float((_4708 ^ (_4708 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4736 ^ (_4736 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4637), mix(float((_4764 ^ (_4764 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4792 ^ (_4792 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4637), _4653), mix(mix(float((_4820 ^ (_4820 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4848 ^ (_4848 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4637), mix(float((_4876 ^ (_4876 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4904 ^ (_4904 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4637), _4653), _4628.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5021 ^ (_5021 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5049 ^ (_5049 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4950), mix(float((_5077 ^ (_5077 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5105 ^ (_5105 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4950), _4966), mix(mix(float((_5133 ^ (_5133 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5161 ^ (_5161 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4950), mix(float((_5189 ^ (_5189 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5217 ^ (_5217 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4950), _4966), _4941.z) * 0.3499999940395355224609375)) - 0.5;
            _10791 = smoothstep(-_4584, _4584, (_4565 + (-24.450000762939453125)) + (_4588 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4543)));
            break;
        } while(false);
        _11677 = _4534;
        _11612 = _10791;
        _11103 = mix(_10793, (in.m_2973.xyz * _4527) * mix(float3(1.0), _10790.xyz * 2.0, float3(0.5)), float3(_10791));
    }
    else
    {
        _11677 = float2(0.0);
        _11612 = 0.0;
        _11103 = _10793;
    }
    float3 _3045 = fast::normalize(in.m_1949);
    bool _3049 = _1879._m6.w < (-0.5);
    float3 _10797;
    float3 _10805;
    float4 _11504;
    if (_3049)
    {
        float4 _3059 = _2887.sample(_1529, in.m_2940);
        float3 _3069 = in.m_1954.xyz - (_3045 * dot(_3045, in.m_1954.xyz));
        float3 _10796;
        if (dot(_3069, _3069) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3078 = fast::normalize(_3069);
            _10796 = fast::normalize(((_3078 * ((_3059.x * 2.0) - 1.0)) + ((cross(_3045, _3078) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * ((_3059.y * 2.0) - 1.0))) + (_3045 * ((_3059.z * 2.0) - 1.0)));
        }
        else
        {
            _10796 = _3045;
        }
        float3 _10823;
        if (_2958)
        {
            _10823 = fast::normalize(transpose(float3x3(in.m_2091, in.m_2093, in.m_2095)) * _10796);
        }
        else
        {
            _10823 = _10808;
        }
        _11504 = _3059;
        _10805 = _10823;
        _10797 = _10796;
    }
    else
    {
        _11504 = float4(0.5, 0.5, 1.0, 1.0);
        _10805 = _10808;
        _10797 = _3045;
    }
    bool _3134 = _1879._m6.y > 0.5;
    float3 _10983;
    if (_3134 && _2958)
    {
        bool _5264 = (_1879._m7.y > 0.5) && (_1879._m7.y < 1.5);
        float3 _5267 = sign(_10805 + float3(9.9999999747524270787835121154785e-07));
        float3 _10929;
        if (_10828.x > 0.0)
        {
            bool3 _5273 = bool3(_5264);
            float3 _5274 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5273);
            float3 _5277 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5273);
            float3 _5282 = float3(_5267.x, 0.0, 0.0);
            float4 _5395 = _2348.sample(_1529, _10847, gradient2d(_10866.xy, _10866.zw));
            float3 _10879;
            if (_1879._m6.z > 0.5)
            {
                float2 _10878;
                if (_1879._m6.z > 1.5)
                {
                    _10878 = _5395.xw;
                }
                else
                {
                    _10878 = _5395.xy;
                }
                float2 _5457 = (_10878 * 2.0) - float2(1.0);
                _10879 = float3(_5457, sqrt(fast::clamp(1.0 - dot(_5457, _5457), 0.0, 1.0)));
            }
            else
            {
                _10879 = (_5395.xyz * 2.0) - float3(1.0);
            }
            float2 _5479 = _10879.xy * _1879._m4.z;
            float3 _10502 = _10879;
            _10502.x = _5479.x;
            _10502.y = _5479.y;
            float3 _5407 = float3(dot(_10805, _5274), dot(_10805, _5277), dot(_10805, _5282)) + float3(0.0, 0.0, 1.0);
            float3 _5409 = _10502 * float3(-1.0, -1.0, 1.0);
            float3 _5420 = ((_5407 * dot(_5407, _5409)) / float3(_5407.z)) - _5409;
            _10929 = (((_5274 * _5420.x) + (_5277 * _5420.y)) + (_5282 * _5420.z)) * _10828.x;
        }
        else
        {
            _10929 = float3(0.0);
        }
        float3 _10978;
        if (_10828.y > 0.0)
        {
            bool3 _5298 = bool3(_1879._m7.y > 1.5);
            float3 _5299 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5298);
            float3 _5303 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5298);
            float3 _5308 = float3(0.0, _5267.y, 0.0);
            float4 _5500 = _2348.sample(_1529, _10891, gradient2d(_10911.xy, _10911.zw));
            float3 _10923;
            if (_1879._m6.z > 0.5)
            {
                float2 _10922;
                if (_1879._m6.z > 1.5)
                {
                    _10922 = _5500.xw;
                }
                else
                {
                    _10922 = _5500.xy;
                }
                float2 _5562 = (_10922 * 2.0) - float2(1.0);
                _10923 = float3(_5562, sqrt(fast::clamp(1.0 - dot(_5562, _5562), 0.0, 1.0)));
            }
            else
            {
                _10923 = (_5500.xyz * 2.0) - float3(1.0);
            }
            float2 _5584 = _10923.xy * _1879._m4.z;
            float3 _10513 = _10923;
            _10513.x = _5584.x;
            _10513.y = _5584.y;
            float3 _5512 = float3(dot(_10805, _5299), dot(_10805, _5303), dot(_10805, _5308)) + float3(0.0, 0.0, 1.0);
            float3 _5514 = _10513 * float3(-1.0, -1.0, 1.0);
            float3 _5525 = ((_5512 * dot(_5512, _5514)) / float3(_5512.z)) - _5514;
            _10978 = _10929 + ((((_5299 * _5525.x) + (_5303 * _5525.y)) + (_5308 * _5525.z)) * _10828.y);
        }
        else
        {
            _10978 = _10929;
        }
        float3 _10979;
        if (_10828.z > 0.0)
        {
            bool3 _5323 = bool3(_5264);
            float3 _5324 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5323);
            float3 _5327 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5323);
            float3 _5332 = float3(0.0, 0.0, _5267.z);
            float4 _5605 = _2348.sample(_1529, _10938, gradient2d(_10960.xy, _10960.zw));
            float3 _10972;
            if (_1879._m6.z > 0.5)
            {
                float2 _10971;
                if (_1879._m6.z > 1.5)
                {
                    _10971 = _5605.xw;
                }
                else
                {
                    _10971 = _5605.xy;
                }
                float2 _5667 = (_10971 * 2.0) - float2(1.0);
                _10972 = float3(_5667, sqrt(fast::clamp(1.0 - dot(_5667, _5667), 0.0, 1.0)));
            }
            else
            {
                _10972 = (_5605.xyz * 2.0) - float3(1.0);
            }
            float2 _5689 = _10972.xy * _1879._m4.z;
            float3 _10524 = _10972;
            _10524.x = _5689.x;
            _10524.y = _5689.y;
            float3 _5617 = float3(dot(_10805, _5324), dot(_10805, _5327), dot(_10805, _5332)) + float3(0.0, 0.0, 1.0);
            float3 _5619 = _10524 * float3(-1.0, -1.0, 1.0);
            float3 _5630 = ((_5617 * dot(_5617, _5619)) / float3(_5617.z)) - _5619;
            _10979 = _10978 + ((((_5324 * _5630.x) + (_5327 * _5630.y)) + (_5332 * _5630.z)) * _10828.z);
        }
        else
        {
            _10979 = _10978;
        }
        float3 _5353 = cross(in.m_2091, in.m_2093);
        _10983 = fast::normalize((float3x3(cross(in.m_2093, in.m_2095), cross(in.m_2095, in.m_2091), _5353) * _10979) * ((dot(_5353, in.m_2095) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _10984;
        if (_3134)
        {
            float3 _3155 = in.m_1954.xyz - (_10797 * dot(_10797, in.m_1954.xyz));
            float3 _10985;
            if (dot(_3155, _3155) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3163 = fast::normalize(_3155);
                float4 _3178 = _2348.sample(_1529, _2954);
                float3 _10800;
                if (_1879._m6.z > 0.5)
                {
                    float2 _10799;
                    if (_1879._m6.z > 1.5)
                    {
                        _10799 = _3178.xw;
                    }
                    else
                    {
                        _10799 = _3178.xy;
                    }
                    float2 _3199 = (_10799 * 2.0) - float2(1.0);
                    _10800 = float3(_3199, sqrt(fast::clamp(1.0 - dot(_3199, _3199), 0.0, 1.0)));
                }
                else
                {
                    _10800 = (_3178.xyz * 2.0) - float3(1.0);
                }
                float2 _3221 = _10800.xy * _1879._m4.z;
                _10985 = fast::normalize(((_3163 * _3221.x) + ((cross(_10797, _3163) * ((in.m_1954.w < 0.0) ? (-1.0) : 1.0)) * _3221.y)) + (_10797 * _10800.z));
            }
            else
            {
                _10985 = _10797;
            }
            _10984 = _10985;
        }
        else
        {
            _10984 = _10797;
        }
        _10983 = _10984;
    }
    bool _3244 = _1879._m5.w > 0.5;
    float _10980;
    if (_3244)
    {
        _10980 = fast::clamp(_1879._m1.z, 0.0, 1.0);
    }
    else
    {
        _10980 = 0.0;
    }
    bool _3262;
    if (_3244)
    {
        _3262 = !gl_FrontFacing;
    }
    else
    {
        _3262 = _3244;
    }
    float3 _11754;
    if (_3262 && (_10980 <= 0.0))
    {
        _11754 = -_10983;
    }
    else
    {
        _11754 = _10983;
    }
    float3 _3274 = fast::normalize(_255._m4.xyz);
    float3 _3280 = _255._m6.xyz - in.m_2573;
    float3 _3281 = fast::normalize(_3280);
    float3 _3286 = fast::normalize(_3274 + _3281);
    float3 _3292 = _3045 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3297 = in.m_3294.x > 0.5;
    float3 _11735;
    float _11807;
    if ((_255._m5.w > 0.5) && _3297)
    {
        float _11063;
        float3 _11064;
        do
        {
            int _5723 = int(_255._m21.x);
            float _5731 = dot(_255._m20.xyz, in.m_2573) + _255._m20.w;
            int _10986;
            _10986 = 0;
            for (;;)
            {
                bool _5737 = _10986 < (_5723 - 1);
                bool _5745;
                if (_5737)
                {
                    _5745 = _5731 > _255._m16[_10986];
                }
                else
                {
                    _5745 = _5737;
                }
                if (_5745)
                {
                    _10986++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5731 > _255._m16[_10986])
            {
                _11064 = float3(1.0);
                _11063 = 1.0;
                break;
            }
            float _5866;
            bool _5867;
            float _5763 = dot(_3292, _3274);
            float _5769 = sqrt(fast::max(1.0 - (_5763 * _5763), 0.0));
            float _10988;
            do
            {
                _5866 = _255._m25.z;
                _5867 = _5866 <= 0.0;
                if (_5867)
                {
                    _10988 = _255._m22.z;
                    break;
                }
                _10988 = fast::max(_255._m25.w * (length(float3(_255._m14[_10986][0].x, _255._m14[_10986][1].x, _255._m14[_10986][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                break;
            } while(false);
            float _11006;
            do
            {
                float4 _5924 = _255._m14[_10986] * float4(in.m_2573 + (_3292 * (_255._m18[_10986] * (1.0 + (_10988 * _5769)))), 1.0);
                float _5927 = _5924.x;
                bool _5928 = _5927 < 0.0;
                bool _5935;
                if (!_5928)
                {
                    _5935 = _5927 > 1.0;
                }
                else
                {
                    _5935 = _5928;
                }
                bool _5942;
                if (!_5935)
                {
                    _5942 = _5924.y < 0.0;
                }
                else
                {
                    _5942 = _5935;
                }
                bool _5949;
                if (!_5942)
                {
                    _5949 = _5924.y > 1.0;
                }
                else
                {
                    _5949 = _5942;
                }
                if (_5949)
                {
                    _11006 = 1.0;
                    break;
                }
                float2 _5962 = float2(float(_10986 & 1), float(_10986 >> 1)) * _255._m23.xy;
                float _5969 = fast::min(_5924.z, 1.0) - _255._m19[_10986];
                float2 _5992 = _5962 + (_5924.xy * _255._m23.xy);
                float2 _6005 = _255._m22.xy * 0.5;
                float4 _6018 = float4(_5962 + _6005, (_5962 + _255._m23.xy) - _6005);
                float _11004;
                do
                {
                    int _6035 = int(_5866);
                    if (_6035 > 0)
                    {
                        float2 _6069 = _255._m22.xy * _10988;
                        float _6071 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6079 = 1.0 / float(_6035);
                        float _11002;
                        float _11003;
                        float2 _11005;
                        _11005 = float2(cos(_6071), sin(_6071));
                        _11003 = 0.0;
                        _11002 = 0.0;
                        for (int _11001 = 0; _11001 < _6035; )
                        {
                            float _6090 = (float(_11001) + 0.5) * _6079;
                            float _6097 = 1.0 - (0.5 * _6090);
                            float2 _6107 = fast::clamp(_5992 + ((_11005 * sqrt(_6090)) * _6069), _6018.xy, _6018.zw);
                            _11005 = float2((_11005.x * (-0.7373688220977783203125)) - (_11005.y * 0.675490319728851318359375), (_11005.x * 0.675490319728851318359375) + (_11005.y * (-0.7373688220977783203125)));
                            _11003 += _6097;
                            _11002 += (_6097 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6107, _5969).xy, _5969));
                            _11001++;
                            continue;
                        }
                        _11004 = _11002 / _11003;
                        break;
                    }
                    float _11000;
                    do
                    {
                        int _6176 = int(_255._m22.z);
                        if (_6176 <= 0)
                        {
                            _11000 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_5992, _6018.xy, _6018.zw), _5969).xy, _5969);
                            break;
                        }
                        float2 _6199 = (_5992 / _255._m22.xy) + float2(0.5);
                        float2 _6200 = floor(_6199);
                        float2 _6205 = _6199 - _6200;
                        float2 _6208 = _6200 - float2(0.5);
                        bool _6212 = _6176 == 1;
                        spvUnsafeArray<float2, 3> _6160;
                        spvUnsafeArray<float2, 3> _6161;
                        if (_6212)
                        {
                            float2 _6215 = _6205 * 2.0;
                            _6160[0] = float2(3.0) - _6215;
                            _6160[1] = float2(1.0) + _6215;
                            _6161[0] = ((float2(2.0) - _6205) / _6160[0]) - float2(1.0);
                            _6161[1] = (_6205 / _6160[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6242 = _6205 * 3.0;
                            _6160[0] = float2(4.0) - _6242;
                            _6160[1] = float2(7.0);
                            _6160[2] = float2(1.0) + _6242;
                            _6161[0] = ((float2(3.0) - (_6205 * 2.0)) / _6160[0]) - float2(2.0);
                            _6161[1] = (float2(3.0) + _6205) / _6160[1];
                            _6161[2] = (_6205 / _6160[2]) + float2(2.0);
                        }
                        int _12343 = _6212 ? 2 : 3;
                        int _10990;
                        float _10993;
                        _10993 = 0.0;
                        _10990 = 0;
                        float _10999;
                        for (; _10990 < _12343; _10993 = _10999, _10990++)
                        {
                            _10999 = _10993;
                            for (int _10996 = 0; _10996 < _12343; )
                            {
                                float2 _6304 = fast::clamp(_255._m22.xy * (_6208 + float2(_6161[_10996].x, _6161[_10990].y)), _6018.xy, _6018.zw);
                                _10999 += ((_6160[_10996].x * _6160[_10990].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6304, _5969).xy, _5969));
                                _10996++;
                                continue;
                            }
                        }
                        _11000 = _10993 * (_6212 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11004 = _11000;
                    break;
                } while(false);
                _11006 = _11004;
                break;
            } while(false);
            float3 _11058;
            float _11061;
            if (_5731 > _255._m17[_10986])
            {
                float _5805 = (_5731 - _255._m17[_10986]) / (_255._m16[_10986] - _255._m17[_10986]);
                int _5807 = _10986 + 1;
                float3 _11059;
                float _11062;
                if (_5807 < _5723)
                {
                    float _11017;
                    do
                    {
                        if (_5867)
                        {
                            _11017 = _255._m22.z;
                            break;
                        }
                        _11017 = fast::max(_255._m25.w * (length(float3(_255._m14[_5807][0].x, _255._m14[_5807][1].x, _255._m14[_5807][2].x)) / length(float3(_255._m14[0][0].x, _255._m14[0][1].x, _255._m14[0][2].x))), fast::min(_255._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11036;
                    do
                    {
                        float4 _6403 = _255._m14[_5807] * float4(in.m_2573 + (_3292 * (_255._m18[_5807] * (1.0 + (_11017 * _5769)))), 1.0);
                        float _6406 = _6403.x;
                        bool _6407 = _6406 < 0.0;
                        bool _6414;
                        if (!_6407)
                        {
                            _6414 = _6406 > 1.0;
                        }
                        else
                        {
                            _6414 = _6407;
                        }
                        bool _6421;
                        if (!_6414)
                        {
                            _6421 = _6403.y < 0.0;
                        }
                        else
                        {
                            _6421 = _6414;
                        }
                        bool _6428;
                        if (!_6421)
                        {
                            _6428 = _6403.y > 1.0;
                        }
                        else
                        {
                            _6428 = _6421;
                        }
                        if (_6428)
                        {
                            _11036 = 1.0;
                            break;
                        }
                        float2 _6441 = float2(float(_5807 & 1), float(_5807 >> 1)) * _255._m23.xy;
                        float _6448 = fast::min(_6403.z, 1.0) - _255._m19[_5807];
                        float2 _6471 = _6441 + (_6403.xy * _255._m23.xy);
                        float2 _6484 = _255._m22.xy * 0.5;
                        float4 _6497 = float4(_6441 + _6484, (_6441 + _255._m23.xy) - _6484);
                        float _11034;
                        do
                        {
                            int _6514 = int(_5866);
                            if (_6514 > 0)
                            {
                                float2 _6548 = _255._m22.xy * _11017;
                                float _6550 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6558 = 1.0 / float(_6514);
                                float _11032;
                                float _11033;
                                float2 _11035;
                                _11035 = float2(cos(_6550), sin(_6550));
                                _11033 = 0.0;
                                _11032 = 0.0;
                                for (int _11031 = 0; _11031 < _6514; )
                                {
                                    float _6569 = (float(_11031) + 0.5) * _6558;
                                    float _6576 = 1.0 - (0.5 * _6569);
                                    float2 _6586 = fast::clamp(_6471 + ((_11035 * sqrt(_6569)) * _6548), _6497.xy, _6497.zw);
                                    _11035 = float2((_11035.x * (-0.7373688220977783203125)) - (_11035.y * 0.675490319728851318359375), (_11035.x * 0.675490319728851318359375) + (_11035.y * (-0.7373688220977783203125)));
                                    _11033 += _6576;
                                    _11032 += (_6576 * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6586, _6448).xy, _6448));
                                    _11031++;
                                    continue;
                                }
                                _11034 = _11032 / _11033;
                                break;
                            }
                            float _11030;
                            do
                            {
                                int _6655 = int(_255._m22.z);
                                if (_6655 <= 0)
                                {
                                    _11030 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_6471, _6497.xy, _6497.zw), _6448).xy, _6448);
                                    break;
                                }
                                float2 _6678 = (_6471 / _255._m22.xy) + float2(0.5);
                                float2 _6679 = floor(_6678);
                                float2 _6684 = _6678 - _6679;
                                float2 _6687 = _6679 - float2(0.5);
                                bool _6691 = _6655 == 1;
                                spvUnsafeArray<float2, 3> _6639;
                                spvUnsafeArray<float2, 3> _6640;
                                if (_6691)
                                {
                                    float2 _6694 = _6684 * 2.0;
                                    _6639[0] = float2(3.0) - _6694;
                                    _6639[1] = float2(1.0) + _6694;
                                    _6640[0] = ((float2(2.0) - _6684) / _6639[0]) - float2(1.0);
                                    _6640[1] = (_6684 / _6639[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6721 = _6684 * 3.0;
                                    _6639[0] = float2(4.0) - _6721;
                                    _6639[1] = float2(7.0);
                                    _6639[2] = float2(1.0) + _6721;
                                    _6640[0] = ((float2(3.0) - (_6684 * 2.0)) / _6639[0]) - float2(2.0);
                                    _6640[1] = (float2(3.0) + _6684) / _6639[1];
                                    _6640[2] = (_6684 / _6639[2]) + float2(2.0);
                                }
                                int _12345 = _6691 ? 2 : 3;
                                int _11020;
                                float _11023;
                                _11023 = 0.0;
                                _11020 = 0;
                                float _11029;
                                for (; _11020 < _12345; _11023 = _11029, _11020++)
                                {
                                    _11029 = _11023;
                                    for (int _11026 = 0; _11026 < _12345; )
                                    {
                                        float2 _6783 = fast::clamp(_255._m22.xy * (_6687 + float2(_6640[_11026].x, _6640[_11020].y)), _6497.xy, _6497.zw);
                                        _11029 += ((_6639[_11026].x * _6639[_11020].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(_6783, _6448).xy, _6448));
                                        _11026++;
                                        continue;
                                    }
                                }
                                _11030 = _11023 * (_6691 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11034 = _11030;
                            break;
                        } while(false);
                        _11036 = _11034;
                        break;
                    } while(false);
                    _11062 = mix(_11006, _11036, _5805);
                    _11059 = mix(_850[_10986], _850[_5807], float3(_5805));
                }
                else
                {
                    _11062 = mix(_11006, 1.0, _5805);
                    _11059 = _850[_10986];
                }
                _11061 = _11062;
                _11058 = _11059;
            }
            else
            {
                _11061 = _11006;
                _11058 = _850[_10986];
            }
            _11064 = select(float3(1.0), _11058, bool3(_255._m22.w > 0.5));
            _11063 = _11061;
            break;
        } while(false);
        _11807 = _11063;
        _11735 = _11103 * _11064;
    }
    else
    {
        _11807 = 1.0;
        _11735 = _11103;
    }
    float3 _3323 = _255._m5.xyz * _255._m4.w;
    bool _3327 = _1879._m6.w > 0.5;
    float _11451;
    if (_3327)
    {
        _11451 = 1.0;
    }
    else
    {
        float4 _11450;
        if (_2958)
        {
            float4 _11362;
            if (_10828.x > 0.0)
            {
                _11362 = _2887.sample(_1529, _10847, gradient2d(_10866.xy, _10866.zw)) * _10828.x;
            }
            else
            {
                _11362 = float4(0.0);
            }
            float4 _11448;
            if (_10828.y > 0.0)
            {
                _11448 = _11362 + (_2887.sample(_1529, _10891, gradient2d(_10911.xy, _10911.zw)) * _10828.y);
            }
            else
            {
                _11448 = _11362;
            }
            float4 _11449;
            if (_10828.z > 0.0)
            {
                _11449 = _11448 + (_2887.sample(_1529, _10938, gradient2d(_10960.xy, _10960.zw)) * _10828.z);
            }
            else
            {
                _11449 = _11448;
            }
            _11450 = _11449;
        }
        else
        {
            _11450 = _2887.sample(_1529, _2954);
        }
        _11451 = 1.0 + (_1879._m4.w * (_11450.x - 1.0));
    }
    float _11549;
    if (_3049)
    {
        float4 _11490;
        if (_2958)
        {
            float4 _11476;
            if (_10828.x > 0.0)
            {
                _11476 = _3360.sample(_1529, _10847, gradient2d(_10866.xy, _10866.zw)) * _10828.x;
            }
            else
            {
                _11476 = float4(0.0);
            }
            float4 _11488;
            if (_10828.y > 0.0)
            {
                _11488 = _11476 + (_3360.sample(_1529, _10891, gradient2d(_10911.xy, _10911.zw)) * _10828.y);
            }
            else
            {
                _11488 = _11476;
            }
            float4 _11489;
            if (_10828.z > 0.0)
            {
                _11489 = _11488 + (_3360.sample(_1529, _10938, gradient2d(_10960.xy, _10960.zw)) * _10828.z);
            }
            else
            {
                _11489 = _11488;
            }
            _11490 = _11489;
        }
        else
        {
            _11490 = _3360.sample(_1529, _2954);
        }
        _11549 = (1.0 + (_1879._m4.w * (_11490.x - 1.0))) * _11504.w;
    }
    else
    {
        _11549 = _11451;
    }
    float _3379 = abs(in.m_1954.w);
    float _11909;
    if (_3379 > 0.0)
    {
        _11909 = _11549 * fast::min(_3379, 1.0);
    }
    else
    {
        _11909 = _11549;
    }
    float3 _12097;
    if (!_3244)
    {
        float _3395 = dot(_11754, _3274);
        float3 _12089;
        if (_255._m29.x > 0.5)
        {
            float _6994 = (_255._m29.z * _11754.x) - (_255._m29.w * _11754.z);
            float _7007 = (_255._m29.w * _11754.x) + (_255._m29.z * _11754.z);
            float _7025 = 1.09254801273345947265625 * _6994;
            spvUnsafeArray<float, 9> _10402 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11754.y, 0.48860299587249755859375 * _7007, 0.48860299587249755859375 * _6994, _7025 * _11754.y, (1.09254801273345947265625 * _11754.y) * _7007, 0.3153919875621795654296875 * (((3.0 * _7007) * _7007) - 1.0), _7025 * _7007, 0.546274006366729736328125 * ((_6994 * _6994) - (_11754.y * _11754.y)) });
            spvUnsafeArray<float, 9> _6939 = _10402;
            float3 _12088;
            _12088 = float3(0.0);
            for (int _12087 = 0; _12087 < 9; )
            {
                _12088 += (_1527.read(uint2((int2(496, 256) + int2(_12087, 0))), 0).xyz * _6939[_12087]);
                _12087++;
                continue;
            }
            _12089 = fast::max(_12088, float3(0.0)) * _255._m29.y;
        }
        else
        {
            _12089 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11754.y * 0.5) + 0.5)) * _255._m8.w;
        }
        float3 _3445 = (_11735 * ((_12089 * _11909) + ((_3323 * fast::max(_3395, 0.0)) * _11807))) + ((_3323 * ((powr(fast::max(dot(_11754, _3286), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3395))) * _11807);
        float3 _12098;
        if (_255._m13.w > 0.5)
        {
            float2 _7110 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _7138 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _7110.y) * _255._m13.x) + _7110.x);
            uint _7140 = _7138 >> uint(2);
            uint _7142 = _7138 & 3u;
            uint _7146 = _2702._m0[_7140][_7142] & 65535u;
            uint _7148 = _2702._m0[_7140][_7142] >> uint(16);
            float3 _12099;
            _12099 = _3445;
            float3 _3526;
            spvUnsafeArray<float2, 3> _7705;
            spvUnsafeArray<float2, 3> _7706;
            spvUnsafeArray<float2, 3> _8061;
            spvUnsafeArray<float2, 3> _8062;
            for (uint _12096 = _7146; _12096 < (_7146 + _7148); _12099 = _3526, _12096++)
            {
                uint _7154 = _12096 / 3u;
                uint _7167 = (_2723._m0[_7154 >> uint(2)][_7154 & 3u] >> ((_12096 - (_7154 * 3u)) * 10u)) & 1023u;
                float3 _7184 = _2566._m0[_7167].xyz - in.m_2573;
                float _7187 = dot(_7184, _7184);
                float _7191 = _7187 * _2566._m0[_7167].w;
                float _7196 = fast::clamp(1.0 - (_7191 * _7191), 0.0, 1.0);
                float3 _7201 = _7184 * rsqrt(fast::max(_7187, 9.9999999392252902907785028219223e-09));
                float _7219 = fast::clamp((dot(-_7201, _2608._m0[_7167].xyz) * _2600._m0[_7167].w) + _2608._m0[_7167].w, 0.0, 1.0);
                float3 _7232 = _2600._m0[_7167].xyz * ((((_7196 * _7196) * _7219) * _7219) / fast::max(_7187, 9.9999997473787516355514526367188e-05));
                float3 _12251;
                if (_3297)
                {
                    float _12185;
                    do
                    {
                        uint _7270 = uint(_255._m21.z);
                        if (_7167 < _7270)
                        {
                            float _7292 = _255._m26[_7167].z * fast::max((_255._m15[_7167] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _7316 = _255._m15[_7167] * float4((in.m_2573 + (_3292 * (_7292 * _255._m25.x))) + (_7201 * (_7292 * _255._m25.y)), 1.0);
                            float _7318 = _7316.w;
                            if (_7318 <= 0.0)
                            {
                                _12185 = 1.0;
                                break;
                            }
                            float3 _7327 = _7316.xyz / float3(_7318);
                            float _7329 = _7327.x;
                            bool _7330 = _7329 < 0.0;
                            bool _7337;
                            if (!_7330)
                            {
                                _7337 = _7329 > 1.0;
                            }
                            else
                            {
                                _7337 = _7330;
                            }
                            bool _7344;
                            if (!_7337)
                            {
                                _7344 = _7327.y < 0.0;
                            }
                            else
                            {
                                _7344 = _7337;
                            }
                            bool _7351;
                            if (!_7344)
                            {
                                _7351 = _7327.y > 1.0;
                            }
                            else
                            {
                                _7351 = _7344;
                            }
                            bool _7358;
                            if (!_7351)
                            {
                                _7358 = _7327.z > 1.0;
                            }
                            else
                            {
                                _7358 = _7351;
                            }
                            if (_7358)
                            {
                                _12185 = 1.0;
                                break;
                            }
                            float _7364 = _7327.z;
                            float2 _7537 = _255._m26[_7167].xy + (_7327.xy * _255._m23.zw);
                            float2 _7550 = _255._m22.xy * 0.5;
                            float4 _7563 = float4(_255._m26[_7167].xy + _7550, (_255._m26[_7167].xy + _255._m23.zw) - _7550);
                            float _12183;
                            do
                            {
                                int _7580 = int(_255._m25.z);
                                if (_7580 > 0)
                                {
                                    float2 _7614 = _255._m22.xy * _255._m25.w;
                                    float _7616 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _7624 = 1.0 / float(_7580);
                                    float _12181;
                                    float _12182;
                                    float2 _12184;
                                    _12184 = float2(cos(_7616), sin(_7616));
                                    _12182 = 0.0;
                                    _12181 = 0.0;
                                    for (int _12180 = 0; _12180 < _7580; )
                                    {
                                        float _7635 = (float(_12180) + 0.5) * _7624;
                                        float2 _7639 = _12184 * sqrt(_7635);
                                        float _7642 = 1.0 - (0.5 * _7635);
                                        _12184 = float2((_12184.x * (-0.7373688220977783203125)) - (_12184.y * 0.675490319728851318359375), (_12184.x * 0.675490319728851318359375) + (_12184.y * (-0.7373688220977783203125)));
                                        _12182 += _7642;
                                        _12181 += (_7642 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7537 + (_7639 * _7614), _7563.xy, _7563.zw), _7364).xy, _7364));
                                        _12180++;
                                        continue;
                                    }
                                    _12183 = _12181 / _12182;
                                    break;
                                }
                                float _12179;
                                do
                                {
                                    int _7721 = int(_255._m22.z);
                                    if (_7721 <= 0)
                                    {
                                        float2 _7731 = fast::clamp(_7537, _7563.xy, _7563.zw);
                                        _12179 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_7731, _7364).xy, _7364);
                                        break;
                                    }
                                    float2 _7744 = (_7537 / _255._m22.xy) + float2(0.5);
                                    float2 _7745 = floor(_7744);
                                    float2 _7750 = _7744 - _7745;
                                    float2 _7753 = _7745 - float2(0.5);
                                    bool _7757 = _7721 == 1;
                                    if (_7757)
                                    {
                                        float2 _7760 = _7750 * 2.0;
                                        _7705[0] = float2(3.0) - _7760;
                                        _7705[1] = float2(1.0) + _7760;
                                        _7706[0] = ((float2(2.0) - _7750) / _7705[0]) - float2(1.0);
                                        _7706[1] = (_7750 / _7705[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _7787 = _7750 * 3.0;
                                        _7705[0] = float2(4.0) - _7787;
                                        _7705[1] = float2(7.0);
                                        _7705[2] = float2(1.0) + _7787;
                                        _7706[0] = ((float2(3.0) - (_7750 * 2.0)) / _7705[0]) - float2(2.0);
                                        _7706[1] = (float2(3.0) + _7750) / _7705[1];
                                        _7706[2] = (_7750 / _7705[2]) + float2(2.0);
                                    }
                                    int _12349 = _7757 ? 2 : 3;
                                    int _12169;
                                    float _12172;
                                    _12172 = 0.0;
                                    _12169 = 0;
                                    float _12178;
                                    for (; _12169 < _12349; _12172 = _12178, _12169++)
                                    {
                                        _12178 = _12172;
                                        for (int _12175 = 0; _12175 < _12349; )
                                        {
                                            _12178 += ((_7705[_12175].x * _7705[_12169].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_7753 + float2(_7706[_12175].x, _7706[_12169].y)), _7563.xy, _7563.zw), _7364).xy, _7364));
                                            _12175++;
                                            continue;
                                        }
                                    }
                                    _12179 = _12172 * (_7757 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12183 = _12179;
                                break;
                            } while(false);
                            _12185 = _12183;
                            break;
                        }
                        uint _7376 = _7167 - _7270;
                        if (_7376 >= uint(_255._m21.w))
                        {
                            _12185 = 1.0;
                            break;
                        }
                        float _7397 = _255._m27[_7376].w * length(in.m_2573 - _255._m27[_7376].xyz);
                        float3 _7415 = ((in.m_2573 + (_3292 * (_7397 * _255._m25.x))) + (_7201 * (_7397 * _255._m25.y))) - _255._m27[_7376].xyz;
                        float3 _7417 = abs(_7415);
                        float _7419 = _7417.x;
                        float _7421 = _7417.y;
                        bool _7422 = _7419 >= _7421;
                        bool _7430;
                        if (_7422)
                        {
                            _7430 = _7419 >= _7417.z;
                        }
                        else
                        {
                            _7430 = _7422;
                        }
                        float _12149;
                        int _12151;
                        if (_7430)
                        {
                            _12151 = (_7415.x > 0.0) ? 0 : 1;
                            _12149 = _7419;
                        }
                        else
                        {
                            float _7442 = _7417.z;
                            bool _7443 = _7421 >= _7442;
                            int _12152;
                            if (_7443)
                            {
                                _12152 = (_7415.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12152 = (_7415.z > 0.0) ? 4 : 5;
                            }
                            _12151 = _12152;
                            _12149 = _7443 ? _7421 : _7442;
                        }
                        if (_12149 <= 0.0)
                        {
                            _12185 = 1.0;
                            break;
                        }
                        float2 _7480 = float2(dot(_7415, _1167[_12151]), dot(_7415, _1176[_12151])) / float2(_12149 * _255._m24.z);
                        float _7487 = _255._m28[_7376].z + (_255._m28[_7376].w / _12149);
                        if (_7487 > 1.0)
                        {
                            _12185 = 1.0;
                            break;
                        }
                        float2 _7505 = _255._m28[_7376].xy + (float2(float(spvSMod(_12151, 3)), float(_12151 / 3)) * _255._m24.xy);
                        float2 _7893 = _7505 + (float2(0.5 + (0.5 * _7480.x), 0.5 - (0.5 * _7480.y)) * _255._m24.xy);
                        float2 _7906 = _255._m22.xy * 0.5;
                        float4 _7919 = float4(_7505 + _7906, (_7505 + _255._m24.xy) - _7906);
                        float _12167;
                        do
                        {
                            int _7936 = int(_255._m25.z);
                            if (_7936 > 0)
                            {
                                float2 _7970 = _255._m22.xy * _255._m25.w;
                                float _7972 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7980 = 1.0 / float(_7936);
                                float _12165;
                                float _12166;
                                float2 _12168;
                                _12168 = float2(cos(_7972), sin(_7972));
                                _12166 = 0.0;
                                _12165 = 0.0;
                                for (int _12164 = 0; _12164 < _7936; )
                                {
                                    float _7991 = (float(_12164) + 0.5) * _7980;
                                    float2 _7995 = _12168 * sqrt(_7991);
                                    float _7998 = 1.0 - (0.5 * _7991);
                                    _12168 = float2((_12168.x * (-0.7373688220977783203125)) - (_12168.y * 0.675490319728851318359375), (_12168.x * 0.675490319728851318359375) + (_12168.y * (-0.7373688220977783203125)));
                                    _12166 += _7998;
                                    _12165 += (_7998 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7893 + (_7995 * _7970), _7919.xy, _7919.zw), _7487).xy, _7487));
                                    _12164++;
                                    continue;
                                }
                                _12167 = _12165 / _12166;
                                break;
                            }
                            float _12163;
                            do
                            {
                                int _8077 = int(_255._m22.z);
                                if (_8077 <= 0)
                                {
                                    _12163 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_7893, _7919.xy, _7919.zw), _7487).xy, _7487);
                                    break;
                                }
                                float2 _8100 = (_7893 / _255._m22.xy) + float2(0.5);
                                float2 _8101 = floor(_8100);
                                float2 _8106 = _8100 - _8101;
                                float2 _8109 = _8101 - float2(0.5);
                                bool _8113 = _8077 == 1;
                                if (_8113)
                                {
                                    float2 _8116 = _8106 * 2.0;
                                    _8061[0] = float2(3.0) - _8116;
                                    _8061[1] = float2(1.0) + _8116;
                                    _8062[0] = ((float2(2.0) - _8106) / _8061[0]) - float2(1.0);
                                    _8062[1] = (_8106 / _8061[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8143 = _8106 * 3.0;
                                    _8061[0] = float2(4.0) - _8143;
                                    _8061[1] = float2(7.0);
                                    _8061[2] = float2(1.0) + _8143;
                                    _8062[0] = ((float2(3.0) - (_8106 * 2.0)) / _8061[0]) - float2(2.0);
                                    _8062[1] = (float2(3.0) + _8106) / _8061[1];
                                    _8062[2] = (_8106 / _8061[2]) + float2(2.0);
                                }
                                int _12352 = _8113 ? 2 : 3;
                                int _12153;
                                float _12156;
                                _12156 = 0.0;
                                _12153 = 0;
                                float _12162;
                                for (; _12153 < _12352; _12156 = _12162, _12153++)
                                {
                                    _12162 = _12156;
                                    for (int _12159 = 0; _12159 < _12352; )
                                    {
                                        _12162 += ((_8061[_12159].x * _8061[_12153].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_8109 + float2(_8062[_12159].x, _8062[_12153].y)), _7919.xy, _7919.zw), _7487).xy, _7487));
                                        _12159++;
                                        continue;
                                    }
                                }
                                _12163 = _12156 * (_8113 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12167 = _12163;
                            break;
                        } while(false);
                        _12185 = _12167;
                        break;
                    } while(false);
                    _12251 = _7232 * _12185;
                }
                else
                {
                    _12251 = _7232;
                }
                float _3497 = dot(_11754, _7201);
                _3526 = _12099 + (((_11735 * fast::max(_3497, 0.0)) * _12251) + (_12251 * ((powr(fast::max(dot(_11754, fast::normalize(_7201 + _3281)), 0.0), _1879._m1.w) * _1879._m1.z) * step(0.0, _3497))));
            }
            _12098 = _12099;
        }
        else
        {
            _12098 = _3445;
        }
        _12097 = _12098;
    }
    else
    {
        float4 _11595;
        if (_2958)
        {
            float4 _11579;
            if (_10828.x > 0.0)
            {
                _11579 = _3360.sample(_1529, _10847, gradient2d(_10866.xy, _10866.zw)) * _10828.x;
            }
            else
            {
                _11579 = float4(0.0);
            }
            float4 _11593;
            if (_10828.y > 0.0)
            {
                _11593 = _11579 + (_3360.sample(_1529, _10891, gradient2d(_10911.xy, _10911.zw)) * _10828.y);
            }
            else
            {
                _11593 = _11579;
            }
            float4 _11594;
            if (_10828.z > 0.0)
            {
                _11594 = _11593 + (_3360.sample(_1529, _10938, gradient2d(_10960.xy, _10960.zw)) * _10828.z);
            }
            else
            {
                _11594 = _11593;
            }
            _11595 = _11594;
        }
        else
        {
            _11595 = _3360.sample(_1529, _2954);
        }
        float _3549 = fast::clamp(_1879._m4.x * _11595.z, 0.0, 1.0);
        float _3557 = fast::clamp(_1879._m4.y * _11595.y, 0.04500000178813934326171875, 1.0);
        float _11726;
        float _11744;
        if (_11612 > 0.0)
        {
            _11744 = mix(_3549, _11677.y, _11612);
            _11726 = mix(_3557, fast::max(_11677.x, 0.04500000178813934326171875), _11612);
        }
        else
        {
            _11744 = _3549;
            _11726 = _3557;
        }
        float _3576 = _11726 * _11726;
        float3 _3581 = _11735 * (1.0 - _11744);
        float3 _3587 = mix(float3(0.039999999105930328369140625), _11735, float3(_11744));
        bool _3591 = _10980 > 0.0;
        float3 _11791;
        if (_3591)
        {
            float3 _3596 = dfdx(in.m_2573);
            float3 _3598 = dfdy(in.m_2573);
            float3 _3599 = cross(_3596, _3598);
            float3 _11792;
            if (dot(_3599, _3599) > 9.9999996826552253889678874634872e-21)
            {
                _11792 = fast::normalize((fast::normalize(_3599) * ((dot(_3599, _3281) < 0.0) ? (-1.0) : 1.0)) + (_11754 - _3045));
            }
            else
            {
                _11792 = _11754;
            }
            _11791 = _11792;
        }
        else
        {
            _11791 = _11754;
        }
        float _3625 = fast::max(dot(_11791, _3281), 9.9999997473787516355514526367188e-05);
        float _3634 = dot(_11791, _3274);
        float _3635 = fast::clamp(_3634, 0.0, 1.0);
        float _3640 = fast::clamp(dot(_11791, _3286), 0.0, 1.0);
        float _3645 = fast::clamp(dot(_3281, _3286), 0.0, 1.0);
        float _11795;
        float _11796;
        if (_3591)
        {
            _11796 = fast::max(_3625, 0.5);
            _11795 = fast::max(_3645, 0.5);
        }
        else
        {
            _11796 = _3625;
            _11795 = _3645;
        }
        float3 _8306 = float3(1.0) - _3587;
        float3 _8309 = _3587 + (_8306 * powr(1.0 - _11795, 5.0));
        float _8316 = _3576 * _3576;
        float _8321 = _8316 - 1.0;
        float _8323 = ((_3640 * _3640) * _8321) + 1.0;
        float _8343 = 1.0 - _8316;
        float _8347 = sqrt(((_11796 * _11796) * _8343) + _8316);
        float3 _3691 = (((((float3(1.0) - _8309) * _3581) * fast::clamp(dot(_11754, _3274), 0.0, 1.0)) + (((_8309 * ((_8316 / ((3.1415927410125732421875 * _8323) * _8323)) * (0.5 / fast::max((_3635 * _8347) + (_11796 * sqrt(((_3635 * _3635) * _8343) + _8316)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3635)) * _3323) * _11807;
        float3 _11923;
        if (_3591)
        {
            _11923 = _3691 + (((((_3581 * _3323) * _11807) * _10980) * fast::clamp(-_3634, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3281, _3274), 0.0, 1.0), 3.0))));
        }
        else
        {
            _11923 = _3691;
        }
        float3 _11845;
        float2 _11869;
        float3 _11881;
        if (_255._m29.x > 0.5)
        {
            float4 _8380 = _1633.sample(_1635, (((float2(_11796, _11726) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8439 = (_255._m29.z * _11754.x) - (_255._m29.w * _11754.z);
            float _8452 = (_255._m29.w * _11754.x) + (_255._m29.z * _11754.z);
            float _8470 = 1.09254801273345947265625 * _8439;
            spvUnsafeArray<float, 9> _10383 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11754.y, 0.48860299587249755859375 * _8452, 0.48860299587249755859375 * _8439, _8470 * _11754.y, (1.09254801273345947265625 * _11754.y) * _8452, 0.3153919875621795654296875 * (((3.0 * _8452) * _8452) - 1.0), _8470 * _8452, 0.546274006366729736328125 * ((_8439 * _8439) - (_11754.y * _11754.y)) });
            spvUnsafeArray<float, 9> _8384 = _10383;
            float3 _11827;
            _11827 = float3(0.0);
            for (int _11826 = 0; _11826 < 9; )
            {
                _11827 += (_1527.read(uint2((int2(496, 256) + int2(_11826, 0))), 0).xyz * _8384[_11826]);
                _11826++;
                continue;
            }
            float3 _3743 = reflect(-_3281, _11791);
            float _8565 = _3743.x;
            float _8570 = _3743.z;
            float2 _8602 = float2((precise::atan2((_255._m29.z * _8565) - (_255._m29.w * _8570), -((_255._m29.w * _8565) + (_255._m29.z * _8570))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3743.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8534 = _11726 * 5.0;
            int _8537 = min(int(_8534), 4);
            float2 _8623 = (_8602 * float2(_1589[_8537].zw)) - float2(0.5);
            float2 _8625 = floor(_8623);
            float2 _8628 = _8623 - _8625;
            int _8631 = int(_8625.x);
            int _8634 = int(_8625.y);
            int _11830;
            if (_8631 < 0)
            {
                _11830 = _8631 + _1589[_8537].z;
            }
            else
            {
                _11830 = _8631;
            }
            int _11831;
            if (_11830 >= _1589[_8537].z)
            {
                _11831 = _11830 - _1589[_8537].z;
            }
            else
            {
                _11831 = _11830;
            }
            int _8654 = _11831 + 1;
            int _12353 = (_8654 == _1589[_8537].z) ? 0 : _8654;
            int _8669 = min((_8634 + 1), (_1589[_8537].w - 1));
            int _8671 = max(_8634, 0);
            float3 _8724 = float3(_8628.x);
            int _8544 = _8537 + 1;
            float2 _8756 = (_8602 * float2(_1589[_8544].zw)) - float2(0.5);
            float2 _8758 = floor(_8756);
            float2 _8761 = _8756 - _8758;
            int _8764 = int(_8758.x);
            int _8767 = int(_8758.y);
            int _11837;
            if (_8764 < 0)
            {
                _11837 = _8764 + _1589[_8544].z;
            }
            else
            {
                _11837 = _8764;
            }
            int _11838;
            if (_11837 >= _1589[_8544].z)
            {
                _11838 = _11837 - _1589[_8544].z;
            }
            else
            {
                _11838 = _11837;
            }
            int _8787 = _11838 + 1;
            int _12354 = (_8787 == _1589[_8544].z) ? 0 : _8787;
            int _8802 = min((_8767 + 1), (_1589[_8544].w - 1));
            int _8804 = max(_8767, 0);
            float3 _8857 = float3(_8761.x);
            float3 _8559 = mix(mix(mix(_1527.read(uint2((_1589[_8537].xy + int2(_11831, _8671))), 0).xyz, _1527.read(uint2((_1589[_8537].xy + int2(_12353, _8671))), 0).xyz, _8724), mix(_1527.read(uint2((_1589[_8537].xy + int2(_11831, _8669))), 0).xyz, _1527.read(uint2((_1589[_8537].xy + int2(_12353, _8669))), 0).xyz, _8724), float3(_8628.y)), mix(mix(_1527.read(uint2((_1589[_8544].xy + int2(_11838, _8804))), 0).xyz, _1527.read(uint2((_1589[_8544].xy + int2(_12354, _8804))), 0).xyz, _8857), mix(_1527.read(uint2((_1589[_8544].xy + int2(_11838, _8802))), 0).xyz, _1527.read(uint2((_1589[_8544].xy + int2(_12354, _8802))), 0).xyz, _8857), float3(_8761.y)), float3(_8534 - float(_8537))) * _255._m29.y;
            _11881 = fast::max(_11827, float3(0.0)) * _255._m29.y;
            _11869 = _8380.xy;
            _11845 = _8559;
        }
        else
        {
            float4 _8875 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _11726) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _8877 = _8875.x;
            float3 _8912 = mix(_255._m9.xyz, _255._m8.xyz, float3((_11754.y * 0.5) + 0.5)) * _255._m8.w;
            _11881 = _8912;
            _11869 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_8877 * _8877, exp2((-9.27999973297119140625) * _11796)) * _8877) + _8875.y)) + _8875.zw;
            _11845 = mix(mix(_255._m9.xyz, _255._m8.xyz, float3((reflect(-_3281, _11791).y * 0.5) + 0.5)) * _255._m8.w, _8912, float3(_11726));
        }
        bool _3775;
        if (_3327)
        {
            _3775 = _255._m33.z > 0.5;
        }
        else
        {
            _3775 = _3327;
        }
        float3 _11890;
        if (_3775)
        {
            float3 _11866;
            do
            {
                float _8991 = ((_255._m32.x * (1.0 - smoothstep(_255._m33.x * 0.5, _255._m33.x, abs(dot(_255._m31.xyz, in.m_2573) - _255._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3292, _255._m31.xyz))) * (1.0 - smoothstep(_255._m32.y * 0.5, _255._m32.y, _11726));
                if (_8991 <= 0.0)
                {
                    _11866 = _11845;
                    break;
                }
                float4 _9016 = _255._m30 * float4(in.m_2573 + ((_11754 - (_255._m31.xyz * dot(_11754, _255._m31.xyz))) * _255._m32.w), 1.0);
                float2 _9029 = ((float2(_9016.x, -_9016.y) / float2(_9016.w)) * 0.5) + float2(0.5);
                float _9033 = _255._m32.z * _11726;
                float3 _11864;
                float _11865;
                _11865 = 0.0;
                _11864 = float3(0.0);
                for (int _11863 = 0; _11863 < 12; )
                {
                    float _9040 = float(_11863);
                    float _9048 = _9040 * 2.3999631404876708984375;
                    float2 _9060 = _9029 + (float2(cos(_9048) * _255._m33.y, sin(_9048)) * (sqrt((_9040 + 0.5) * 0.083333335816860198974609375) * _9033));
                    float2 _9065 = fast::min(_9060, float2(1.0) - _9060);
                    float _9071 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9065.x, _9065.y));
                    float4 _9079 = _2887.sample(_1529, fast::clamp(_9060, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9081 = _9079.xyz;
                    _11865 += (_9079.w * _9071);
                    _11864 += ((_9081 / (float3(1.0) - fast::min(_9081, float3(0.99500000476837158203125)))) * _9071);
                    _11863++;
                    continue;
                }
                _11866 = mix(_11845, (_11864 * float3(0.083333335816860198974609375)) + (_11845 * (1.0 - (_11865 * 0.083333335816860198974609375))), float3(_8991));
                break;
            } while(false);
            _11890 = _11866;
        }
        else
        {
            _11890 = _11845;
        }
        float3 _3795 = (_3587 * _11869.x) + float3(_11869.y);
        float3 _3811 = _11923 + (((((float3(1.0) - _3795) * _3581) * _11881) + (_3795 * _11890)) * _11909);
        float3 _12100;
        if (_255._m13.w > 0.5)
        {
            float2 _9145 = fast::clamp(floor(gl_FragCoord.xy * _255._m12.xy), float2(0.0), _255._m13.xy - float2(1.0));
            uint _9173 = uint((((fast::clamp(floor((log2(fast::max(dot(_255._m11.xyz, in.m_2573) + _255._m11.w, 9.9999999747524270787835121154785e-07)) * _255._m12.z) + _255._m12.w), 0.0, _255._m13.z - 1.0) * _255._m13.y) + _9145.y) * _255._m13.x) + _9145.x);
            uint _9175 = _9173 >> uint(2);
            uint _9177 = _9173 & 3u;
            uint _9181 = _2702._m0[_9175][_9177] & 65535u;
            uint _9183 = _2702._m0[_9175][_9177] >> uint(16);
            float3 _12045;
            _12045 = _3811;
            float3 _3911;
            spvUnsafeArray<float2, 3> _9740;
            spvUnsafeArray<float2, 3> _9741;
            spvUnsafeArray<float2, 3> _10096;
            spvUnsafeArray<float2, 3> _10097;
            for (uint _11926 = _9181; _11926 < (_9181 + _9183); _12045 = _3911, _11926++)
            {
                uint _9189 = _11926 / 3u;
                uint _9202 = (_2723._m0[_9189 >> uint(2)][_9189 & 3u] >> ((_11926 - (_9189 * 3u)) * 10u)) & 1023u;
                float3 _9219 = _2566._m0[_9202].xyz - in.m_2573;
                float _9222 = dot(_9219, _9219);
                float _9226 = _9222 * _2566._m0[_9202].w;
                float _9231 = fast::clamp(1.0 - (_9226 * _9226), 0.0, 1.0);
                float3 _9236 = _9219 * rsqrt(fast::max(_9222, 9.9999999392252902907785028219223e-09));
                float _9254 = fast::clamp((dot(-_9236, _2608._m0[_9202].xyz) * _2600._m0[_9202].w) + _2608._m0[_9202].w, 0.0, 1.0);
                float3 _9267 = _2600._m0[_9202].xyz * ((((_9231 * _9231) * _9254) * _9254) / fast::max(_9222, 9.9999997473787516355514526367188e-05));
                float3 _12043;
                if (_3297)
                {
                    float _11963;
                    do
                    {
                        uint _9305 = uint(_255._m21.z);
                        if (_9202 < _9305)
                        {
                            float _9327 = _255._m26[_9202].z * fast::max((_255._m15[_9202] * float4(in.m_2573, 1.0)).w, 0.0);
                            float4 _9351 = _255._m15[_9202] * float4((in.m_2573 + (_3292 * (_9327 * _255._m25.x))) + (_9236 * (_9327 * _255._m25.y)), 1.0);
                            float _9353 = _9351.w;
                            if (_9353 <= 0.0)
                            {
                                _11963 = 1.0;
                                break;
                            }
                            float3 _9362 = _9351.xyz / float3(_9353);
                            float _9364 = _9362.x;
                            bool _9365 = _9364 < 0.0;
                            bool _9372;
                            if (!_9365)
                            {
                                _9372 = _9364 > 1.0;
                            }
                            else
                            {
                                _9372 = _9365;
                            }
                            bool _9379;
                            if (!_9372)
                            {
                                _9379 = _9362.y < 0.0;
                            }
                            else
                            {
                                _9379 = _9372;
                            }
                            bool _9386;
                            if (!_9379)
                            {
                                _9386 = _9362.y > 1.0;
                            }
                            else
                            {
                                _9386 = _9379;
                            }
                            bool _9393;
                            if (!_9386)
                            {
                                _9393 = _9362.z > 1.0;
                            }
                            else
                            {
                                _9393 = _9386;
                            }
                            if (_9393)
                            {
                                _11963 = 1.0;
                                break;
                            }
                            float _9399 = _9362.z;
                            float2 _9572 = _255._m26[_9202].xy + (_9362.xy * _255._m23.zw);
                            float2 _9585 = _255._m22.xy * 0.5;
                            float4 _9598 = float4(_255._m26[_9202].xy + _9585, (_255._m26[_9202].xy + _255._m23.zw) - _9585);
                            float _11961;
                            do
                            {
                                int _9615 = int(_255._m25.z);
                                if (_9615 > 0)
                                {
                                    float2 _9649 = _255._m22.xy * _255._m25.w;
                                    float _9651 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _9659 = 1.0 / float(_9615);
                                    float _11959;
                                    float _11960;
                                    float2 _11962;
                                    _11962 = float2(cos(_9651), sin(_9651));
                                    _11960 = 0.0;
                                    _11959 = 0.0;
                                    for (int _11958 = 0; _11958 < _9615; )
                                    {
                                        float _9670 = (float(_11958) + 0.5) * _9659;
                                        float2 _9674 = _11962 * sqrt(_9670);
                                        float _9677 = 1.0 - (0.5 * _9670);
                                        _11962 = float2((_11962.x * (-0.7373688220977783203125)) - (_11962.y * 0.675490319728851318359375), (_11962.x * 0.675490319728851318359375) + (_11962.y * (-0.7373688220977783203125)));
                                        _11960 += _9677;
                                        _11959 += (_9677 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9572 + (_9674 * _9649), _9598.xy, _9598.zw), _9399).xy, _9399));
                                        _11958++;
                                        continue;
                                    }
                                    _11961 = _11959 / _11960;
                                    break;
                                }
                                float _11957;
                                do
                                {
                                    int _9756 = int(_255._m22.z);
                                    if (_9756 <= 0)
                                    {
                                        float2 _9766 = fast::clamp(_9572, _9598.xy, _9598.zw);
                                        _11957 = spvDepthCast(_275).sample_compare(_275Smplr, float3(_9766, _9399).xy, _9399);
                                        break;
                                    }
                                    float2 _9779 = (_9572 / _255._m22.xy) + float2(0.5);
                                    float2 _9780 = floor(_9779);
                                    float2 _9785 = _9779 - _9780;
                                    float2 _9788 = _9780 - float2(0.5);
                                    bool _9792 = _9756 == 1;
                                    if (_9792)
                                    {
                                        float2 _9795 = _9785 * 2.0;
                                        _9740[0] = float2(3.0) - _9795;
                                        _9740[1] = float2(1.0) + _9795;
                                        _9741[0] = ((float2(2.0) - _9785) / _9740[0]) - float2(1.0);
                                        _9741[1] = (_9785 / _9740[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _9822 = _9785 * 3.0;
                                        _9740[0] = float2(4.0) - _9822;
                                        _9740[1] = float2(7.0);
                                        _9740[2] = float2(1.0) + _9822;
                                        _9741[0] = ((float2(3.0) - (_9785 * 2.0)) / _9740[0]) - float2(2.0);
                                        _9741[1] = (float2(3.0) + _9785) / _9740[1];
                                        _9741[2] = (_9785 / _9740[2]) + float2(2.0);
                                    }
                                    int _12356 = _9792 ? 2 : 3;
                                    int _11947;
                                    float _11950;
                                    _11950 = 0.0;
                                    _11947 = 0;
                                    float _11956;
                                    for (; _11947 < _12356; _11950 = _11956, _11947++)
                                    {
                                        _11956 = _11950;
                                        for (int _11953 = 0; _11953 < _12356; )
                                        {
                                            _11956 += ((_9740[_11953].x * _9740[_11947].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_9788 + float2(_9741[_11953].x, _9741[_11947].y)), _9598.xy, _9598.zw), _9399).xy, _9399));
                                            _11953++;
                                            continue;
                                        }
                                    }
                                    _11957 = _11950 * (_9792 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _11961 = _11957;
                                break;
                            } while(false);
                            _11963 = _11961;
                            break;
                        }
                        uint _9411 = _9202 - _9305;
                        if (_9411 >= uint(_255._m21.w))
                        {
                            _11963 = 1.0;
                            break;
                        }
                        float _9432 = _255._m27[_9411].w * length(in.m_2573 - _255._m27[_9411].xyz);
                        float3 _9450 = ((in.m_2573 + (_3292 * (_9432 * _255._m25.x))) + (_9236 * (_9432 * _255._m25.y))) - _255._m27[_9411].xyz;
                        float3 _9452 = abs(_9450);
                        float _9454 = _9452.x;
                        float _9456 = _9452.y;
                        bool _9457 = _9454 >= _9456;
                        bool _9465;
                        if (_9457)
                        {
                            _9465 = _9454 >= _9452.z;
                        }
                        else
                        {
                            _9465 = _9457;
                        }
                        float _11927;
                        int _11929;
                        if (_9465)
                        {
                            _11929 = (_9450.x > 0.0) ? 0 : 1;
                            _11927 = _9454;
                        }
                        else
                        {
                            float _9477 = _9452.z;
                            bool _9478 = _9456 >= _9477;
                            int _11930;
                            if (_9478)
                            {
                                _11930 = (_9450.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _11930 = (_9450.z > 0.0) ? 4 : 5;
                            }
                            _11929 = _11930;
                            _11927 = _9478 ? _9456 : _9477;
                        }
                        if (_11927 <= 0.0)
                        {
                            _11963 = 1.0;
                            break;
                        }
                        float2 _9515 = float2(dot(_9450, _1167[_11929]), dot(_9450, _1176[_11929])) / float2(_11927 * _255._m24.z);
                        float _9522 = _255._m28[_9411].z + (_255._m28[_9411].w / _11927);
                        if (_9522 > 1.0)
                        {
                            _11963 = 1.0;
                            break;
                        }
                        float2 _9540 = _255._m28[_9411].xy + (float2(float(spvSMod(_11929, 3)), float(_11929 / 3)) * _255._m24.xy);
                        float2 _9928 = _9540 + (float2(0.5 + (0.5 * _9515.x), 0.5 - (0.5 * _9515.y)) * _255._m24.xy);
                        float2 _9941 = _255._m22.xy * 0.5;
                        float4 _9954 = float4(_9540 + _9941, (_9540 + _255._m24.xy) - _9941);
                        float _11945;
                        do
                        {
                            int _9971 = int(_255._m25.z);
                            if (_9971 > 0)
                            {
                                float2 _10005 = _255._m22.xy * _255._m25.w;
                                float _10007 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10015 = 1.0 / float(_9971);
                                float _11943;
                                float _11944;
                                float2 _11946;
                                _11946 = float2(cos(_10007), sin(_10007));
                                _11944 = 0.0;
                                _11943 = 0.0;
                                for (int _11942 = 0; _11942 < _9971; )
                                {
                                    float _10026 = (float(_11942) + 0.5) * _10015;
                                    float2 _10030 = _11946 * sqrt(_10026);
                                    float _10033 = 1.0 - (0.5 * _10026);
                                    _11946 = float2((_11946.x * (-0.7373688220977783203125)) - (_11946.y * 0.675490319728851318359375), (_11946.x * 0.675490319728851318359375) + (_11946.y * (-0.7373688220977783203125)));
                                    _11944 += _10033;
                                    _11943 += (_10033 * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9928 + (_10030 * _10005), _9954.xy, _9954.zw), _9522).xy, _9522));
                                    _11942++;
                                    continue;
                                }
                                _11945 = _11943 / _11944;
                                break;
                            }
                            float _11941;
                            do
                            {
                                int _10112 = int(_255._m22.z);
                                if (_10112 <= 0)
                                {
                                    _11941 = spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_9928, _9954.xy, _9954.zw), _9522).xy, _9522);
                                    break;
                                }
                                float2 _10135 = (_9928 / _255._m22.xy) + float2(0.5);
                                float2 _10136 = floor(_10135);
                                float2 _10141 = _10135 - _10136;
                                float2 _10144 = _10136 - float2(0.5);
                                bool _10148 = _10112 == 1;
                                if (_10148)
                                {
                                    float2 _10151 = _10141 * 2.0;
                                    _10096[0] = float2(3.0) - _10151;
                                    _10096[1] = float2(1.0) + _10151;
                                    _10097[0] = ((float2(2.0) - _10141) / _10096[0]) - float2(1.0);
                                    _10097[1] = (_10141 / _10096[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10178 = _10141 * 3.0;
                                    _10096[0] = float2(4.0) - _10178;
                                    _10096[1] = float2(7.0);
                                    _10096[2] = float2(1.0) + _10178;
                                    _10097[0] = ((float2(3.0) - (_10141 * 2.0)) / _10096[0]) - float2(2.0);
                                    _10097[1] = (float2(3.0) + _10141) / _10096[1];
                                    _10097[2] = (_10141 / _10096[2]) + float2(2.0);
                                }
                                int _12359 = _10148 ? 2 : 3;
                                int _11931;
                                float _11934;
                                _11934 = 0.0;
                                _11931 = 0;
                                float _11940;
                                for (; _11931 < _12359; _11934 = _11940, _11931++)
                                {
                                    _11940 = _11934;
                                    for (int _11937 = 0; _11937 < _12359; )
                                    {
                                        _11940 += ((_10096[_11937].x * _10096[_11931].y) * spvDepthCast(_275).sample_compare(_275Smplr, float3(fast::clamp(_255._m22.xy * (_10144 + float2(_10097[_11937].x, _10097[_11931].y)), _9954.xy, _9954.zw), _9522).xy, _9522));
                                        _11937++;
                                        continue;
                                    }
                                }
                                _11941 = _11934 * (_10148 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11945 = _11941;
                            break;
                        } while(false);
                        _11963 = _11945;
                        break;
                    } while(false);
                    _12043 = _9267 * _11963;
                }
                else
                {
                    _12043 = _9267;
                }
                float3 _3863 = fast::normalize(_9236 + _3281);
                float _3868 = fast::clamp(dot(_11754, _9236), 0.0, 1.0);
                float _3873 = fast::clamp(dot(_11754, _3863), 0.0, 1.0);
                float3 _10283 = _3587 + (_8306 * powr(1.0 - fast::clamp(dot(_3281, _3863), 0.0, 1.0), 5.0));
                float _10297 = ((_3873 * _3873) * _8321) + 1.0;
                _3911 = _12045 + (((((float3(1.0) - _10283) * _3581) + ((_10283 * ((_8316 / ((3.1415927410125732421875 * _10297) * _10297)) * (0.5 / fast::max((_3868 * _8347) + (_11796 * sqrt(((_3868 * _3868) * _8343) + _8316)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _3868) * _12043);
            }
            _12100 = _12045;
        }
        else
        {
            _12100 = _3811;
        }
        _12097 = _12100;
    }
    float4 _3928 = _3923.sample(_1529, _2954);
    float _3946 = -length(_3280);
    float _12146;
    if (_255._m9.w != 0.0)
    {
        float _3970 = _255._m9.w * (in.m_2573 - _255._m6.xyz).y;
        float _12143;
        if (abs(_3970) < 9.9999997473787516355514526367188e-05)
        {
            _12143 = 1.0 - (0.5 * _3970);
        }
        else
        {
            _12143 = (1.0 - exp(fast::min(-_3970, 60.0))) / _3970;
        }
        _12146 = 1.0 - exp((_3946 * (_255._m7.w * exp(fast::min((-_255._m9.w) * (_255._m6.y - _255._m6.w), 30.0)))) * _12143);
    }
    else
    {
        _12146 = 1.0 - exp(_3946 * _255._m7.w);
    }
    float3 _4021 = mix(mix(_12097, _11735, float3(_1879._m1.y)) + ((_1879._m5.xyz * _3928.xyz) * (float3(1.0) + in.m_3294.yzw)), _255._m7.xyz, float3(_12146));
    float3 _12147;
    if (_255._m33.w > 0.5)
    {
        _12147 = _4021 / (float3(1.0) + _4021);
    }
    else
    {
        _12147 = _4021;
    }
    out.m_4033 = float4(_12147, (in.m_2973.w * _1879._m0.w) * _10790.w);
    float2 _12148;
    do
    {
        if (in.m_4043.w <= 0.0)
        {
            _12148 = float2(0.0);
            break;
        }
        _12148 = ((in.m_4043.xy / float2(in.m_4043.w)) - (in.m_4042.xy / float2(in.m_4042.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4041 = _12148;
    return out;
}

