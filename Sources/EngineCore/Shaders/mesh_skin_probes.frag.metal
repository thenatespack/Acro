// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 7bfae7ba9a056edd
// glsl-fnv1a64: 85dc6b26f875615b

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

constant float3 _40072 = {};
constant float2 _40110 = {};
constant float4 _40125 = {};
constant float _43790 = {};

constant spvUnsafeArray<float3, 4> _1132 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1449 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1458 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int3, 6> _2025 = spvUnsafeArray<int3, 6>({ int3(0, 256, 128), int3(32768, 128, 64), int3(40960, 64, 32), int3(43008, 32, 16), int3(43520, 16, 8), int3(43648, 8, 4) });
constant spvUnsafeArray<int4, 6> _3260 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _4584 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_7671 [[color(0)]];
    float2 m_7679 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_4236 [[user(locn0)]];
    float3 m_3617 [[user(locn1)]];
    float2 m_6203 [[user(locn2)]];
    float4 m_6798 [[user(locn3)]];
    float3 m_3650 [[user(locn4)]];
    float4 m_7117 [[user(locn5)]];
    float4 m_7680 [[user(locn6)]];
    float4 m_7681 [[user(locn7)]];
    float4 m_3622 [[user(locn8)]];
    float3 m_3757 [[user(locn11)]];
    float3 m_3759 [[user(locn12)]];
    float3 m_3761 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _3546& _3548 [[buffer(2)]], constant _4227& _4229 [[buffer(3)]], constant _4261& _4263 [[buffer(4)]], constant _4269& _4271 [[buffer(5)]], constant _4362& _4364 [[buffer(6)]], constant _4383& _4385 [[buffer(7)]], constant _456& _458 [[buffer(15)]], constant _4477& _4479 [[buffer(16)]], const device _1952& _1954 [[buffer(21)]], const device _1645& _1647 [[buffer(22)]], texture2d<float> _478 [[texture(0)]], texture2d<float> _6789 [[texture(1)]], texture2d<float> _7196 [[texture(2)]], texture2d<float> _4013 [[texture(3)]], texture2d<float> _6880 [[texture(4)]], texture2d<float> _7500 [[texture(5)]], texture2d<float> _3203 [[texture(6)]], texture2d<float> _3304 [[texture(7)]], sampler _478Smplr [[sampler(0)]], sampler _3205 [[sampler(1)]], sampler _3306 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _6779 = float2(dot(_3548._m2.xy, in.m_6203) + _3548._m2.z, dot(_3548._m3.xy, in.m_6203) + _3548._m3.z);
    bool _6783 = _3548._m7.x > 0.0;
    float4 _40041;
    float3 _40059;
    float3 _40079;
    float2 _40098;
    float4 _40117;
    float2 _40142;
    float4 _40162;
    float2 _40189;
    float4 _40211;
    if (_6783)
    {
        float3 _7821 = fast::normalize(transpose(float3x3(in.m_3757, in.m_3759, in.m_3761)) * fast::normalize(in.m_3617));
        float3 _7827 = fast::max(abs(_7821) - float3(0.5), float3(0.0));
        float3 _7830 = _7827 * _7827;
        float3 _7842 = _7830 / float3(fast::max((_7830.x + _7830.y) + _7830.z, 9.9999999392252902907785028219223e-09));
        float3 _7845 = in.m_3650 * _3548._m7.x;
        float3 _7847 = dfdx(in.m_3650);
        float3 _7849 = _7847 * _3548._m7.x;
        float3 _7851 = dfdy(in.m_3650);
        float3 _7853 = _7851 * _3548._m7.x;
        bool _7912 = (_3548._m7.y > 0.5) && (_3548._m7.y < 1.5);
        float2 _40029;
        if (_7912)
        {
            _40029 = _7845.yz;
        }
        else
        {
            _40029 = float2(_7845.z, -_7845.y);
        }
        float2 _7861 = _40029 + _3548._m7.zw;
        bool _7929 = _3548._m7.y > 1.5;
        float2 _40030;
        if (_7929)
        {
            _40030 = _7845.zx;
        }
        else
        {
            _40030 = _7845.xz;
        }
        float2 _7866 = _40030 + _3548._m7.zw;
        float2 _40031;
        if (_7912)
        {
            _40031 = _7845.yx;
        }
        else
        {
            _40031 = float2(_7845.x, -_7845.y);
        }
        float2 _7871 = _40031 + _3548._m7.zw;
        float2 _40032;
        if (_7912)
        {
            _40032 = _7849.yz;
        }
        else
        {
            _40032 = float2(_7849.z, -_7849.y);
        }
        float2 _40033;
        if (_7912)
        {
            _40033 = _7853.yz;
        }
        else
        {
            _40033 = float2(_7853.z, -_7853.y);
        }
        float4 _7882 = float4(_40032, _40033);
        float2 _40034;
        if (_7929)
        {
            _40034 = _7849.zx;
        }
        else
        {
            _40034 = _7849.xz;
        }
        float2 _40035;
        if (_7929)
        {
            _40035 = _7853.zx;
        }
        else
        {
            _40035 = _7853.xz;
        }
        float4 _7893 = float4(_40034, _40035);
        float2 _40036;
        if (_7912)
        {
            _40036 = _7849.yx;
        }
        else
        {
            _40036 = float2(_7849.x, -_7849.y);
        }
        float2 _40037;
        if (_7912)
        {
            _40037 = _7853.yx;
        }
        else
        {
            _40037 = float2(_7853.x, -_7853.y);
        }
        float4 _7904 = float4(_40036, _40037);
        float _8068 = _7842.x;
        float4 _40038;
        if (_8068 > 0.0)
        {
            _40038 = _6789.sample(_3205, _7861, gradient2d(_7882.xy, _7882.zw)) * _8068;
        }
        else
        {
            _40038 = float4(0.0);
        }
        float _8087 = _7842.y;
        float4 _40039;
        if (_8087 > 0.0)
        {
            _40039 = _40038 + (_6789.sample(_3205, _7866, gradient2d(_7893.xy, _7893.zw)) * _8087);
        }
        else
        {
            _40039 = _40038;
        }
        float _8106 = _7842.z;
        float4 _40040;
        if (_8106 > 0.0)
        {
            _40040 = _40039 + (_6789.sample(_3205, _7871, gradient2d(_7904.xy, _7904.zw)) * _8106);
        }
        else
        {
            _40040 = _40039;
        }
        _40211 = _7904;
        _40189 = _7871;
        _40162 = _7893;
        _40142 = _7866;
        _40117 = _7882;
        _40098 = _7861;
        _40079 = _7842;
        _40059 = _7821;
        _40041 = _40040;
    }
    else
    {
        _40211 = _40125;
        _40189 = _40110;
        _40162 = _40125;
        _40142 = _40110;
        _40117 = _40125;
        _40098 = _40110;
        _40079 = _40072;
        _40059 = _40072;
        _40041 = _6789.sample(_3205, _6779);
    }
    float3 _6807 = (in.m_6798.xyz * _3548._m0.xyz) * _40041.xyz;
    float3 _40044;
    if (_3548._m1.x > 0.5)
    {
        float2 _6828 = floor(in.m_4236.xz * float2(0.5));
        _40044 = _6807 * ((mod(abs(_6828.x + _6828.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _40044 = _6807;
    }
    float3 _40380;
    float _40960;
    float2 _41033;
    if (_3548._m3.w > 0.5)
    {
        float3 _8183;
        float2 _8190;
        float _40042;
        do
        {
            float3 _8154 = float4(_3548._m2.w, _3548._m3.w, 0.0, 0.0).xyy;
            float3 _8157 = floor(_8154 * float3(1.52587890625e-05));
            float3 _8162 = _8154 - (_8157 * 65536.0);
            float3 _8165 = floor(_8162 * float3(0.00390625));
            float3 _8173 = _8162 - (_8165 * 256.0);
            _8183 = (float3(_8173.x, _8165.x, _8157.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _8190 = float2(_8173.y, _8165.y) * float2(0.0039215688593685626983642578125);
            float _8193 = _8157.y - 128.0;
            float _8199 = floor(_8193 * 0.03125) * 0.3333333432674407958984375;
            float3 _8205 = fast::normalize(in.m_3617);
            float _8209 = dot(_8205, in.m_3622.xyz);
            float _8221 = (_8209 / fast::max(length(in.m_3622.xyz - (_8205 * _8209)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _8221) < (-2.0))
            {
                _40042 = 0.0;
                break;
            }
            float3 _8229 = in.m_3650 * (4.0 * exp2(mod(_8193, 32.0) * 0.3333333432674407958984375));
            float3 _8273 = floor(_8229);
            float3 _8276 = _8229 - _8273;
            float3 _8284 = (_8276 * _8276) * (float3(3.0) - (_8276 * 2.0));
            uint3 _8351 = uint3(int3(_8273));
            uint _8364 = (((_8351.x * 1597334677u) ^ (_8351.y * 3812015801u)) ^ (_8351.z * 2798796415u)) * 1597334677u;
            uint3 _8379 = uint3(int3(_8273 + float3(1.0, 0.0, 0.0)));
            uint _8392 = (((_8379.x * 1597334677u) ^ (_8379.y * 3812015801u)) ^ (_8379.z * 2798796415u)) * 1597334677u;
            float _8293 = _8284.x;
            uint3 _8407 = uint3(int3(_8273 + float3(0.0, 1.0, 0.0)));
            uint _8420 = (((_8407.x * 1597334677u) ^ (_8407.y * 3812015801u)) ^ (_8407.z * 2798796415u)) * 1597334677u;
            uint3 _8435 = uint3(int3(_8273 + float3(1.0, 1.0, 0.0)));
            uint _8448 = (((_8435.x * 1597334677u) ^ (_8435.y * 3812015801u)) ^ (_8435.z * 2798796415u)) * 1597334677u;
            float _8309 = _8284.y;
            uint3 _8463 = uint3(int3(_8273 + float3(0.0, 0.0, 1.0)));
            uint _8476 = (((_8463.x * 1597334677u) ^ (_8463.y * 3812015801u)) ^ (_8463.z * 2798796415u)) * 1597334677u;
            uint3 _8491 = uint3(int3(_8273 + float3(1.0, 0.0, 1.0)));
            uint _8504 = (((_8491.x * 1597334677u) ^ (_8491.y * 3812015801u)) ^ (_8491.z * 2798796415u)) * 1597334677u;
            uint3 _8519 = uint3(int3(_8273 + float3(0.0, 1.0, 1.0)));
            uint _8532 = (((_8519.x * 1597334677u) ^ (_8519.y * 3812015801u)) ^ (_8519.z * 2798796415u)) * 1597334677u;
            uint3 _8547 = uint3(int3(_8273 + float3(1.0)));
            uint _8560 = (((_8547.x * 1597334677u) ^ (_8547.y * 3812015801u)) ^ (_8547.z * 2798796415u)) * 1597334677u;
            float3 _8235 = (_8229 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _8586 = floor(_8235);
            float3 _8589 = _8235 - _8586;
            float3 _8597 = (_8589 * _8589) * (float3(3.0) - (_8589 * 2.0));
            uint3 _8664 = uint3(int3(_8586));
            uint _8677 = (((_8664.x * 1597334677u) ^ (_8664.y * 3812015801u)) ^ (_8664.z * 2798796415u)) * 1597334677u;
            uint3 _8692 = uint3(int3(_8586 + float3(1.0, 0.0, 0.0)));
            uint _8705 = (((_8692.x * 1597334677u) ^ (_8692.y * 3812015801u)) ^ (_8692.z * 2798796415u)) * 1597334677u;
            float _8606 = _8597.x;
            uint3 _8720 = uint3(int3(_8586 + float3(0.0, 1.0, 0.0)));
            uint _8733 = (((_8720.x * 1597334677u) ^ (_8720.y * 3812015801u)) ^ (_8720.z * 2798796415u)) * 1597334677u;
            uint3 _8748 = uint3(int3(_8586 + float3(1.0, 1.0, 0.0)));
            uint _8761 = (((_8748.x * 1597334677u) ^ (_8748.y * 3812015801u)) ^ (_8748.z * 2798796415u)) * 1597334677u;
            float _8622 = _8597.y;
            uint3 _8776 = uint3(int3(_8586 + float3(0.0, 0.0, 1.0)));
            uint _8789 = (((_8776.x * 1597334677u) ^ (_8776.y * 3812015801u)) ^ (_8776.z * 2798796415u)) * 1597334677u;
            uint3 _8804 = uint3(int3(_8586 + float3(1.0, 0.0, 1.0)));
            uint _8817 = (((_8804.x * 1597334677u) ^ (_8804.y * 3812015801u)) ^ (_8804.z * 2798796415u)) * 1597334677u;
            uint3 _8832 = uint3(int3(_8586 + float3(0.0, 1.0, 1.0)));
            uint _8845 = (((_8832.x * 1597334677u) ^ (_8832.y * 3812015801u)) ^ (_8832.z * 2798796415u)) * 1597334677u;
            uint3 _8860 = uint3(int3(_8586 + float3(1.0)));
            uint _8873 = (((_8860.x * 1597334677u) ^ (_8860.y * 3812015801u)) ^ (_8860.z * 2798796415u)) * 1597334677u;
            float _8240 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _8199);
            float _8244 = ((mix(mix(mix(float((_8364 ^ (_8364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8392 ^ (_8392 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8293), mix(float((_8420 ^ (_8420 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8448 ^ (_8448 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8293), _8309), mix(mix(float((_8476 ^ (_8476 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8504 ^ (_8504 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8293), mix(float((_8532 ^ (_8532 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8560 ^ (_8560 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8293), _8309), _8284.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_8677 ^ (_8677 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8705 ^ (_8705 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8606), mix(float((_8733 ^ (_8733 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8761 ^ (_8761 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8606), _8622), mix(mix(float((_8789 ^ (_8789 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8817 ^ (_8817 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8606), mix(float((_8845 ^ (_8845 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_8873 ^ (_8873 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _8606), _8622), _8597.z) * 0.3499999940395355224609375)) - 0.5;
            _40042 = smoothstep(-_8240, _8240, (_8221 + (-24.450000762939453125)) + (_8244 * mix(0.800000011920928955078125, 2.2000000476837158203125, _8199)));
            break;
        } while(false);
        _41033 = _8190;
        _40960 = _40042;
        _40380 = mix(_40044, (in.m_6798.xyz * _8183) * mix(float3(1.0), _40041.xyz * 2.0, float3(0.5)), float3(_40042));
    }
    else
    {
        _41033 = float2(0.0);
        _40960 = 0.0;
        _40380 = _40044;
    }
    float3 _6870 = fast::normalize(in.m_3617);
    bool _6874 = _3548._m6.w < (-0.5);
    float3 _40048;
    float3 _40056;
    float4 _40844;
    if (_6874)
    {
        float4 _6885 = _6880.sample(_3205, in.m_6203);
        float3 _6895 = in.m_3622.xyz - (_6870 * dot(_6870, in.m_3622.xyz));
        float3 _40047;
        if (dot(_6895, _6895) > 9.9999999600419720025001879548654e-13)
        {
            float3 _6903 = fast::normalize(_6895);
            _40047 = fast::normalize(((_6903 * ((_6885.x * 2.0) - 1.0)) + ((cross(_6870, _6903) * ((in.m_3622.w < 0.0) ? (-1.0) : 1.0)) * ((_6885.y * 2.0) - 1.0))) + (_6870 * ((_6885.z * 2.0) - 1.0)));
        }
        else
        {
            _40047 = _6870;
        }
        float3 _40074;
        if (_6783)
        {
            _40074 = fast::normalize(transpose(float3x3(in.m_3757, in.m_3759, in.m_3761)) * _40047);
        }
        else
        {
            _40074 = _40059;
        }
        _40844 = _6885;
        _40056 = _40074;
        _40048 = _40047;
    }
    else
    {
        _40844 = float4(0.5, 0.5, 1.0, 1.0);
        _40056 = _40059;
        _40048 = _6870;
    }
    bool _6959 = _3548._m6.y > 0.5;
    float3 _40234;
    if (_6959 && _6783)
    {
        bool _8920 = (_3548._m7.y > 0.5) && (_3548._m7.y < 1.5);
        float3 _8923 = sign(_40056 + float3(9.9999999747524270787835121154785e-07));
        float3 _40180;
        if (_40079.x > 0.0)
        {
            bool3 _8929 = bool3(_8920);
            float3 _8930 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _8929);
            float3 _8933 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _8929);
            float3 _8938 = float3(_8923.x, 0.0, 0.0);
            float4 _9051 = _4013.sample(_3205, _40098, gradient2d(_40117.xy, _40117.zw));
            float3 _40130;
            if (_3548._m6.z > 0.5)
            {
                float2 _40129;
                if (_3548._m6.z > 1.5)
                {
                    _40129 = _9051.xw;
                }
                else
                {
                    _40129 = _9051.xy;
                }
                float2 _9113 = (_40129 * 2.0) - float2(1.0);
                _40130 = float3(_9113, sqrt(fast::clamp(1.0 - dot(_9113, _9113), 0.0, 1.0)));
            }
            else
            {
                _40130 = (_9051.xyz * 2.0) - float3(1.0);
            }
            float2 _9135 = _40130.xy * _3548._m4.z;
            float3 _37708 = _40130;
            _37708.x = _9135.x;
            _37708.y = _9135.y;
            float3 _9063 = float3(dot(_40056, _8930), dot(_40056, _8933), dot(_40056, _8938)) + float3(0.0, 0.0, 1.0);
            float3 _9065 = _37708 * float3(-1.0, -1.0, 1.0);
            float3 _9076 = ((_9063 * dot(_9063, _9065)) / float3(_9063.z)) - _9065;
            _40180 = (((_8930 * _9076.x) + (_8933 * _9076.y)) + (_8938 * _9076.z)) * _40079.x;
        }
        else
        {
            _40180 = float3(0.0);
        }
        float3 _40229;
        if (_40079.y > 0.0)
        {
            bool3 _8954 = bool3(_3548._m7.y > 1.5);
            float3 _8955 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _8954);
            float3 _8959 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _8954);
            float3 _8964 = float3(0.0, _8923.y, 0.0);
            float4 _9156 = _4013.sample(_3205, _40142, gradient2d(_40162.xy, _40162.zw));
            float3 _40174;
            if (_3548._m6.z > 0.5)
            {
                float2 _40173;
                if (_3548._m6.z > 1.5)
                {
                    _40173 = _9156.xw;
                }
                else
                {
                    _40173 = _9156.xy;
                }
                float2 _9218 = (_40173 * 2.0) - float2(1.0);
                _40174 = float3(_9218, sqrt(fast::clamp(1.0 - dot(_9218, _9218), 0.0, 1.0)));
            }
            else
            {
                _40174 = (_9156.xyz * 2.0) - float3(1.0);
            }
            float2 _9240 = _40174.xy * _3548._m4.z;
            float3 _37719 = _40174;
            _37719.x = _9240.x;
            _37719.y = _9240.y;
            float3 _9168 = float3(dot(_40056, _8955), dot(_40056, _8959), dot(_40056, _8964)) + float3(0.0, 0.0, 1.0);
            float3 _9170 = _37719 * float3(-1.0, -1.0, 1.0);
            float3 _9181 = ((_9168 * dot(_9168, _9170)) / float3(_9168.z)) - _9170;
            _40229 = _40180 + ((((_8955 * _9181.x) + (_8959 * _9181.y)) + (_8964 * _9181.z)) * _40079.y);
        }
        else
        {
            _40229 = _40180;
        }
        float3 _40230;
        if (_40079.z > 0.0)
        {
            bool3 _8979 = bool3(_8920);
            float3 _8980 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _8979);
            float3 _8983 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _8979);
            float3 _8988 = float3(0.0, 0.0, _8923.z);
            float4 _9261 = _4013.sample(_3205, _40189, gradient2d(_40211.xy, _40211.zw));
            float3 _40223;
            if (_3548._m6.z > 0.5)
            {
                float2 _40222;
                if (_3548._m6.z > 1.5)
                {
                    _40222 = _9261.xw;
                }
                else
                {
                    _40222 = _9261.xy;
                }
                float2 _9323 = (_40222 * 2.0) - float2(1.0);
                _40223 = float3(_9323, sqrt(fast::clamp(1.0 - dot(_9323, _9323), 0.0, 1.0)));
            }
            else
            {
                _40223 = (_9261.xyz * 2.0) - float3(1.0);
            }
            float2 _9345 = _40223.xy * _3548._m4.z;
            float3 _37730 = _40223;
            _37730.x = _9345.x;
            _37730.y = _9345.y;
            float3 _9273 = float3(dot(_40056, _8980), dot(_40056, _8983), dot(_40056, _8988)) + float3(0.0, 0.0, 1.0);
            float3 _9275 = _37730 * float3(-1.0, -1.0, 1.0);
            float3 _9286 = ((_9273 * dot(_9273, _9275)) / float3(_9273.z)) - _9275;
            _40230 = _40229 + ((((_8980 * _9286.x) + (_8983 * _9286.y)) + (_8988 * _9286.z)) * _40079.z);
        }
        else
        {
            _40230 = _40229;
        }
        float3 _9009 = cross(in.m_3757, in.m_3759);
        _40234 = fast::normalize((float3x3(cross(in.m_3759, in.m_3761), cross(in.m_3761, in.m_3757), _9009) * _40230) * ((dot(_9009, in.m_3761) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _40235;
        if (_6959)
        {
            float3 _6980 = in.m_3622.xyz - (_40048 * dot(_40048, in.m_3622.xyz));
            float3 _40236;
            if (dot(_6980, _6980) > 9.9999999600419720025001879548654e-13)
            {
                float3 _6988 = fast::normalize(_6980);
                float4 _7003 = _4013.sample(_3205, _6779);
                float3 _40051;
                if (_3548._m6.z > 0.5)
                {
                    float2 _40050;
                    if (_3548._m6.z > 1.5)
                    {
                        _40050 = _7003.xw;
                    }
                    else
                    {
                        _40050 = _7003.xy;
                    }
                    float2 _7024 = (_40050 * 2.0) - float2(1.0);
                    _40051 = float3(_7024, sqrt(fast::clamp(1.0 - dot(_7024, _7024), 0.0, 1.0)));
                }
                else
                {
                    _40051 = (_7003.xyz * 2.0) - float3(1.0);
                }
                float2 _7046 = _40051.xy * _3548._m4.z;
                _40236 = fast::normalize(((_6988 * _7046.x) + ((cross(_40048, _6988) * ((in.m_3622.w < 0.0) ? (-1.0) : 1.0)) * _7046.y)) + (_40048 * _40051.z));
            }
            else
            {
                _40236 = _40048;
            }
            _40235 = _40236;
        }
        else
        {
            _40235 = _40048;
        }
        _40234 = _40235;
    }
    bool _7069 = _3548._m5.w > 0.5;
    float _40231;
    if (_7069)
    {
        _40231 = fast::clamp(_3548._m1.z, 0.0, 1.0);
    }
    else
    {
        _40231 = 0.0;
    }
    bool _7085;
    if (_7069)
    {
        _7085 = !gl_FrontFacing;
    }
    else
    {
        _7085 = _7069;
    }
    float3 _41116;
    if (_7085 && (_40231 <= 0.0))
    {
        _41116 = -_40234;
    }
    else
    {
        _41116 = _40234;
    }
    float3 _7097 = fast::normalize(_458._m4.xyz);
    float3 _7103 = _458._m6.xyz - in.m_4236;
    float3 _7104 = fast::normalize(_7103);
    float3 _7109 = fast::normalize(_7097 + _7104);
    float3 _7115 = _6870 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _7120 = in.m_7117.x > 0.5;
    float3 _41098;
    float _41169;
    if ((_458._m5.w > 0.5) && _7120)
    {
        float _9387;
        float _40314;
        float3 _40315;
        do
        {
            int _9379 = int(_458._m21.x);
            _9387 = dot(_458._m20.xyz, in.m_4236) + _458._m20.w;
            int _40237;
            _40237 = 0;
            for (;;)
            {
                bool _9393 = _40237 < (_9379 - 1);
                bool _9401;
                if (_9393)
                {
                    _9401 = _9387 > _458._m16[_40237];
                }
                else
                {
                    _9401 = _9393;
                }
                if (_9401)
                {
                    _40237++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_9387 > _458._m16[_40237])
            {
                _40315 = float3(1.0);
                _40314 = 1.0;
                break;
            }
            float _9522;
            bool _9523;
            float _9419 = dot(_7115, _7097);
            float _9425 = sqrt(fast::max(1.0 - (_9419 * _9419), 0.0));
            float _40239;
            do
            {
                _9522 = _458._m25.z;
                _9523 = _9522 <= 0.0;
                if (_9523)
                {
                    _40239 = _458._m22.z;
                    break;
                }
                _40239 = fast::max(_458._m25.w * (length(float3(_458._m14[_40237][0].x, _458._m14[_40237][1].x, _458._m14[_40237][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                break;
            } while(false);
            float _40257;
            do
            {
                float4 _9580 = _458._m14[_40237] * float4(in.m_4236 + (_7115 * (_458._m18[_40237] * (1.0 + (_40239 * _9425)))), 1.0);
                float _9583 = _9580.x;
                bool _9584 = _9583 < 0.0;
                bool _9591;
                if (!_9584)
                {
                    _9591 = _9583 > 1.0;
                }
                else
                {
                    _9591 = _9584;
                }
                bool _9598;
                if (!_9591)
                {
                    _9598 = _9580.y < 0.0;
                }
                else
                {
                    _9598 = _9591;
                }
                bool _9605;
                if (!_9598)
                {
                    _9605 = _9580.y > 1.0;
                }
                else
                {
                    _9605 = _9598;
                }
                if (_9605)
                {
                    _40257 = 1.0;
                    break;
                }
                float2 _9618 = float2(float(_40237 & 1), float(_40237 >> 1)) * _458._m23.xy;
                float _9625 = fast::min(_9580.z, 1.0) - _458._m19[_40237];
                float2 _9648 = _9618 + (_9580.xy * _458._m23.xy);
                float2 _9661 = _458._m22.xy * 0.5;
                float4 _9674 = float4(_9618 + _9661, (_9618 + _458._m23.xy) - _9661);
                float _40255;
                do
                {
                    int _9691 = int(_9522);
                    if (_9691 > 0)
                    {
                        float2 _9725 = _458._m22.xy * _40239;
                        float _9727 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _9735 = 1.0 / float(_9691);
                        float _40253;
                        float _40254;
                        float2 _40256;
                        _40256 = float2(cos(_9727), sin(_9727));
                        _40254 = 0.0;
                        _40253 = 0.0;
                        for (int _40252 = 0; _40252 < _9691; )
                        {
                            float _9746 = (float(_40252) + 0.5) * _9735;
                            float _9753 = 1.0 - (0.5 * _9746);
                            float2 _9763 = fast::clamp(_9648 + ((_40256 * sqrt(_9746)) * _9725), _9674.xy, _9674.zw);
                            _40256 = float2((_40256.x * (-0.7373688220977783203125)) - (_40256.y * 0.675490319728851318359375), (_40256.x * 0.675490319728851318359375) + (_40256.y * (-0.7373688220977783203125)));
                            _40254 += _9753;
                            _40253 += (_9753 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9763, _9625).xy, _9625));
                            _40252++;
                            continue;
                        }
                        _40255 = _40253 / _40254;
                        break;
                    }
                    float _40251;
                    do
                    {
                        int _9839 = int(_458._m22.z);
                        if (_9839 <= 0)
                        {
                            _40251 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_9648, _9674.xy, _9674.zw), _9625).xy, _9625);
                            break;
                        }
                        float2 _9862 = (_9648 / _458._m22.xy) + float2(0.5);
                        float2 _9863 = floor(_9862);
                        float2 _9868 = _9862 - _9863;
                        float2 _9871 = _9863 - float2(0.5);
                        bool _9875 = _9839 == 1;
                        spvUnsafeArray<float2, 3> _9823;
                        spvUnsafeArray<float2, 3> _9824;
                        if (_9875)
                        {
                            float2 _9878 = _9868 * 2.0;
                            _9823[0] = float2(3.0) - _9878;
                            _9823[1] = float2(1.0) + _9878;
                            _9824[0] = ((float2(2.0) - _9868) / _9823[0]) - float2(1.0);
                            _9824[1] = (_9868 / _9823[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _9905 = _9868 * 3.0;
                            _9823[0] = float2(4.0) - _9905;
                            _9823[1] = float2(7.0);
                            _9823[2] = float2(1.0) + _9905;
                            _9824[0] = ((float2(3.0) - (_9868 * 2.0)) / _9823[0]) - float2(2.0);
                            _9824[1] = (float2(3.0) + _9868) / _9823[1];
                            _9824[2] = (_9868 / _9823[2]) + float2(2.0);
                        }
                        int _43805 = _9875 ? 2 : 3;
                        int _40241;
                        float _40244;
                        _40244 = 0.0;
                        _40241 = 0;
                        float _40250;
                        for (; _40241 < _43805; _40244 = _40250, _40241++)
                        {
                            _40250 = _40244;
                            for (int _40247 = 0; _40247 < _43805; )
                            {
                                float2 _9967 = fast::clamp(_458._m22.xy * (_9871 + float2(_9824[_40247].x, _9824[_40241].y)), _9674.xy, _9674.zw);
                                _40250 += ((_9823[_40247].x * _9823[_40241].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_9967, _9625).xy, _9625));
                                _40247++;
                                continue;
                            }
                        }
                        _40251 = _40244 * (_9875 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _40255 = _40251;
                    break;
                } while(false);
                _40257 = _40255;
                break;
            } while(false);
            float3 _40309;
            float _40312;
            if (_9387 > _458._m17[_40237])
            {
                float _9461 = (_9387 - _458._m17[_40237]) / (_458._m16[_40237] - _458._m17[_40237]);
                int _9463 = _40237 + 1;
                float3 _40310;
                float _40313;
                if (_9463 < _9379)
                {
                    float _40268;
                    do
                    {
                        if (_9523)
                        {
                            _40268 = _458._m22.z;
                            break;
                        }
                        _40268 = fast::max(_458._m25.w * (length(float3(_458._m14[_9463][0].x, _458._m14[_9463][1].x, _458._m14[_9463][2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                        break;
                    } while(false);
                    float _40287;
                    do
                    {
                        float4 _10066 = _458._m14[_9463] * float4(in.m_4236 + (_7115 * (_458._m18[_9463] * (1.0 + (_40268 * _9425)))), 1.0);
                        float _10069 = _10066.x;
                        bool _10070 = _10069 < 0.0;
                        bool _10077;
                        if (!_10070)
                        {
                            _10077 = _10069 > 1.0;
                        }
                        else
                        {
                            _10077 = _10070;
                        }
                        bool _10084;
                        if (!_10077)
                        {
                            _10084 = _10066.y < 0.0;
                        }
                        else
                        {
                            _10084 = _10077;
                        }
                        bool _10091;
                        if (!_10084)
                        {
                            _10091 = _10066.y > 1.0;
                        }
                        else
                        {
                            _10091 = _10084;
                        }
                        if (_10091)
                        {
                            _40287 = 1.0;
                            break;
                        }
                        float2 _10104 = float2(float(_9463 & 1), float(_9463 >> 1)) * _458._m23.xy;
                        float _10111 = fast::min(_10066.z, 1.0) - _458._m19[_9463];
                        float2 _10134 = _10104 + (_10066.xy * _458._m23.xy);
                        float2 _10147 = _458._m22.xy * 0.5;
                        float4 _10160 = float4(_10104 + _10147, (_10104 + _458._m23.xy) - _10147);
                        float _40285;
                        do
                        {
                            int _10177 = int(_9522);
                            if (_10177 > 0)
                            {
                                float2 _10211 = _458._m22.xy * _40268;
                                float _10213 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10221 = 1.0 / float(_10177);
                                float _40283;
                                float _40284;
                                float2 _40286;
                                _40286 = float2(cos(_10213), sin(_10213));
                                _40284 = 0.0;
                                _40283 = 0.0;
                                for (int _40282 = 0; _40282 < _10177; )
                                {
                                    float _10232 = (float(_40282) + 0.5) * _10221;
                                    float _10239 = 1.0 - (0.5 * _10232);
                                    float2 _10249 = fast::clamp(_10134 + ((_40286 * sqrt(_10232)) * _10211), _10160.xy, _10160.zw);
                                    _40286 = float2((_40286.x * (-0.7373688220977783203125)) - (_40286.y * 0.675490319728851318359375), (_40286.x * 0.675490319728851318359375) + (_40286.y * (-0.7373688220977783203125)));
                                    _40284 += _10239;
                                    _40283 += (_10239 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10249, _10111).xy, _10111));
                                    _40282++;
                                    continue;
                                }
                                _40285 = _40283 / _40284;
                                break;
                            }
                            float _40281;
                            do
                            {
                                int _10325 = int(_458._m22.z);
                                if (_10325 <= 0)
                                {
                                    _40281 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_10134, _10160.xy, _10160.zw), _10111).xy, _10111);
                                    break;
                                }
                                float2 _10348 = (_10134 / _458._m22.xy) + float2(0.5);
                                float2 _10349 = floor(_10348);
                                float2 _10354 = _10348 - _10349;
                                float2 _10357 = _10349 - float2(0.5);
                                bool _10361 = _10325 == 1;
                                spvUnsafeArray<float2, 3> _10309;
                                spvUnsafeArray<float2, 3> _10310;
                                if (_10361)
                                {
                                    float2 _10364 = _10354 * 2.0;
                                    _10309[0] = float2(3.0) - _10364;
                                    _10309[1] = float2(1.0) + _10364;
                                    _10310[0] = ((float2(2.0) - _10354) / _10309[0]) - float2(1.0);
                                    _10310[1] = (_10354 / _10309[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10391 = _10354 * 3.0;
                                    _10309[0] = float2(4.0) - _10391;
                                    _10309[1] = float2(7.0);
                                    _10309[2] = float2(1.0) + _10391;
                                    _10310[0] = ((float2(3.0) - (_10354 * 2.0)) / _10309[0]) - float2(2.0);
                                    _10310[1] = (float2(3.0) + _10354) / _10309[1];
                                    _10310[2] = (_10354 / _10309[2]) + float2(2.0);
                                }
                                int _43807 = _10361 ? 2 : 3;
                                int _40271;
                                float _40274;
                                _40274 = 0.0;
                                _40271 = 0;
                                float _40280;
                                for (; _40271 < _43807; _40274 = _40280, _40271++)
                                {
                                    _40280 = _40274;
                                    for (int _40277 = 0; _40277 < _43807; )
                                    {
                                        float2 _10453 = fast::clamp(_458._m22.xy * (_10357 + float2(_10310[_40277].x, _10310[_40271].y)), _10160.xy, _10160.zw);
                                        _40280 += ((_10309[_40277].x * _10309[_40271].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(_10453, _10111).xy, _10111));
                                        _40277++;
                                        continue;
                                    }
                                }
                                _40281 = _40274 * (_10361 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _40285 = _40281;
                            break;
                        } while(false);
                        _40287 = _40285;
                        break;
                    } while(false);
                    _40313 = mix(_40257, _40287, _9461);
                    _40310 = mix(_1132[_40237], _1132[_9463], float3(_9461));
                }
                else
                {
                    _40313 = mix(_40257, 1.0, _9461);
                    _40310 = _1132[_40237];
                }
                _40312 = _40313;
                _40309 = _40310;
            }
            else
            {
                _40312 = _40257;
                _40309 = _1132[_40237];
            }
            _40315 = select(float3(1.0), _40309, bool3(_458._m22.w > 0.5));
            _40314 = _40312;
            break;
        } while(false);
        float _41170;
        if (_40314 > 0.0)
        {
            float _40360;
            do
            {
                float _10510 = smoothstep(0.0, 0.100000001490116119384765625, dot(_7115, _7097));
                if ((_458._m21.y < 0.5) || (_10510 <= 0.0))
                {
                    _40360 = 1.0;
                    break;
                }
                int _10521 = int(_458._m24.w);
                int2 _10524 = int2(gl_FragCoord.xy);
                float2 _10531 = float2(_10524) / float2(float(1 << _10521));
                int2 _10535 = _10524 >> int2(_10521);
                int _10538 = int(_458._m21.y);
                float _10549 = (0.00999999977648258209228515625 * _9387) + 0.00200000009499490261077880859375;
                float _40344;
                float _40345;
                _40345 = 0.0;
                _40344 = 0.0;
                float _40351;
                float _40355;
                for (int _40343 = -1; _40343 <= 1; _40345 = _40351, _40344 = _40355, _40343++)
                {
                    _40355 = _40344;
                    _40351 = _40345;
                    float _43418;
                    float _43419;
                    for (int _40346 = -1; _40346 <= 1; _40355 = _43419, _40351 = _43418, _40346++)
                    {
                        int2 _10564 = _10535 + int2(_40346, _40343);
                        int _10566 = _10564.x;
                        bool _10567 = _10566 < 0;
                        bool _10574;
                        if (!_10567)
                        {
                            _10574 = _10564.y < 0;
                        }
                        else
                        {
                            _10574 = _10567;
                        }
                        bool _10582;
                        if (!_10574)
                        {
                            _10582 = _10566 >= _10538;
                        }
                        else
                        {
                            _10582 = _10574;
                        }
                        if (_10582)
                        {
                            _43419 = _40355;
                            _43418 = _40351;
                            continue;
                        }
                        float2 _10591 = fast::max(float2(1.5) - abs(_10531 - float2(_10564)), float2(0.0));
                        float _10596 = _10591.x * _10591.y;
                        int _10603 = (_10564.y * _10538) + _10566;
                        bool _10607 = _10596 <= 0.0;
                        bool _10619;
                        if (!_10607)
                        {
                            _10619 = abs(as_type<float>(_1647._m0[_10603] & 4294967040u) - _9387) > _10549;
                        }
                        else
                        {
                            _10619 = _10607;
                        }
                        if (_10619)
                        {
                            _43419 = _40355;
                            _43418 = _40351;
                            continue;
                        }
                        _43419 = _40355 + _10596;
                        _43418 = _40351 + (_10596 * float(_1647._m0[_10603] & 255u));
                    }
                }
                if (_40344 <= 0.0)
                {
                    _40360 = 1.0;
                    break;
                }
                _40360 = mix(1.0, _40345 / (255.0 * _40344), _10510);
                break;
            } while(false);
            _41170 = _40314 * _40360;
        }
        else
        {
            _41170 = _40314;
        }
        _41169 = _41170;
        _41098 = _40380 * _40315;
    }
    else
    {
        _41169 = 1.0;
        _41098 = _40380;
    }
    float3 _7159 = _458._m5.xyz * _458._m4.w;
    float _40791;
    if (_3548._m6.w > 0.5)
    {
        _40791 = 1.0;
    }
    else
    {
        float4 _40790;
        if (_6783)
        {
            float4 _40686;
            if (_40079.x > 0.0)
            {
                _40686 = _6880.sample(_3205, _40098, gradient2d(_40117.xy, _40117.zw)) * _40079.x;
            }
            else
            {
                _40686 = float4(0.0);
            }
            float4 _40788;
            if (_40079.y > 0.0)
            {
                _40788 = _40686 + (_6880.sample(_3205, _40142, gradient2d(_40162.xy, _40162.zw)) * _40079.y);
            }
            else
            {
                _40788 = _40686;
            }
            float4 _40789;
            if (_40079.z > 0.0)
            {
                _40789 = _40788 + (_6880.sample(_3205, _40189, gradient2d(_40211.xy, _40211.zw)) * _40079.z);
            }
            else
            {
                _40789 = _40788;
            }
            _40790 = _40789;
        }
        else
        {
            _40790 = _6880.sample(_3205, _6779);
        }
        _40791 = 1.0 + (_3548._m4.w * (_40790.x - 1.0));
    }
    float _40897;
    if (_6874)
    {
        float4 _40830;
        if (_6783)
        {
            float4 _40816;
            if (_40079.x > 0.0)
            {
                _40816 = _7196.sample(_3205, _40098, gradient2d(_40117.xy, _40117.zw)) * _40079.x;
            }
            else
            {
                _40816 = float4(0.0);
            }
            float4 _40828;
            if (_40079.y > 0.0)
            {
                _40828 = _40816 + (_7196.sample(_3205, _40142, gradient2d(_40162.xy, _40162.zw)) * _40079.y);
            }
            else
            {
                _40828 = _40816;
            }
            float4 _40829;
            if (_40079.z > 0.0)
            {
                _40829 = _40828 + (_7196.sample(_3205, _40189, gradient2d(_40211.xy, _40211.zw)) * _40079.z);
            }
            else
            {
                _40829 = _40828;
            }
            _40830 = _40829;
        }
        else
        {
            _40830 = _7196.sample(_3205, _6779);
        }
        _40897 = (1.0 + (_3548._m4.w * (_40830.x - 1.0))) * _40844.w;
    }
    else
    {
        _40897 = _40791;
    }
    float _7215 = abs(in.m_3622.w);
    float _41184;
    if (_7215 > 0.0)
    {
        _41184 = _40897 * fast::min(_7215, 1.0);
    }
    else
    {
        _41184 = _40897;
    }
    float3 _42311;
    float3 _42943;
    if (!_7069)
    {
        float _7232 = dot(_41116, _7097);
        bool _7257 = _458._m29.x > 0.5;
        float3 _42286;
        if (_7257)
        {
            float _10832 = (_458._m29.z * _41116.x) - (_458._m29.w * _41116.z);
            float _10845 = (_458._m29.w * _41116.x) + (_458._m29.z * _41116.z);
            float _10863 = 1.09254801273345947265625 * _10832;
            spvUnsafeArray<float, 9> _37608 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41116.y, 0.48860299587249755859375 * _10845, 0.48860299587249755859375 * _10832, _10863 * _41116.y, (1.09254801273345947265625 * _41116.y) * _10845, 0.3153919875621795654296875 * (((3.0 * _10845) * _10845) - 1.0), _10863 * _10845, 0.546274006366729736328125 * ((_10832 * _10832) - (_41116.y * _41116.y)) });
            spvUnsafeArray<float, 9> _10777 = _37608;
            float3 _42285;
            _42285 = float3(0.0);
            for (int _42284 = 0; _42284 < 9; )
            {
                _42285 += (_3203.read(uint2((int2(496, 256) + int2(_42284, 0))), 0).xyz * _10777[_42284]);
                _42284++;
                continue;
            }
            _42286 = fast::max(_42285, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42286 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41116.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _7282 = (_41098 * ((_42286 * _41184) + ((_7159 * fast::max(_7232, 0.0)) * _41169))) + ((_7159 * ((powr(fast::max(dot(_41116, _7109), 0.0), _3548._m1.w) * _3548._m1.z) * step(0.0, _7232))) * _41169);
        float3 _42313;
        if (_458._m34.y > 0.5)
        {
            float3 _42297;
            if (_7257)
            {
                float _10978 = (_458._m29.z * _41116.x) - (_458._m29.w * _41116.z);
                float _10991 = (_458._m29.w * _41116.x) + (_458._m29.z * _41116.z);
                float _11009 = 1.09254801273345947265625 * _10978;
                spvUnsafeArray<float, 9> _37589 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41116.y, 0.48860299587249755859375 * _10991, 0.48860299587249755859375 * _10978, _11009 * _41116.y, (1.09254801273345947265625 * _41116.y) * _10991, 0.3153919875621795654296875 * (((3.0 * _10991) * _10991) - 1.0), _11009 * _10991, 0.546274006366729736328125 * ((_10978 * _10978) - (_41116.y * _41116.y)) });
                spvUnsafeArray<float, 9> _10923 = _37589;
                float3 _42296;
                _42296 = float3(0.0);
                for (int _42295 = 0; _42295 < 9; )
                {
                    _42296 += (_3203.read(uint2((int2(496, 256) + int2(_42295, 0))), 0).xyz * _10923[_42295]);
                    _42295++;
                    continue;
                }
                _42297 = fast::max(_42296, float3(0.0)) * _458._m29.y;
            }
            else
            {
                _42297 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41116.y * 0.5) + 0.5)) * _458._m8.w;
            }
            int _11186 = int(_458._m34.y);
            int _11189 = int(_458._m34.x);
            float3 _42303;
            _42303 = _42297;
            float3 _43567;
            for (int _42302 = 0; _42302 < _11186; _42303 = _43567, _42302++)
            {
                int _11201 = 8 * (_11189 + _42302);
                float4 _11410 = as_type<float4>(_1954._m0[_11201 + 3]);
                float4 _11454 = as_type<float4>(_1954._m0[_11201]);
                float4 _11460 = as_type<float4>(_1954._m0[_11201 + 1]);
                float4 _11466 = as_type<float4>(_1954._m0[_11201 + 2]);
                float3 _11428 = _11454.xyz;
                float _11432 = _11454.w;
                float3 _11435 = _11460.xyz;
                float _11439 = _11460.w;
                float3 _11442 = _11466.xyz;
                float _11446 = _11466.w;
                float3 _11448 = float3(dot(_11428, in.m_4236) + _11432, dot(_11435, in.m_4236) + _11439, dot(_11442, in.m_4236) + _11446);
                float3 _11210 = _11410.xyz;
                float _11212 = _11410.w;
                float _43407;
                do
                {
                    float3 _11478 = _11210 - abs(_11448);
                    float _11486 = fast::min(_11478.x, fast::min(_11478.y, _11478.z));
                    if (_11486 <= 0.0)
                    {
                        _43407 = 0.0;
                        break;
                    }
                    if (_11212 <= 0.0)
                    {
                        _43407 = 1.0;
                        break;
                    }
                    float _11498 = fast::min(_11486 / _11212, 1.0);
                    _43407 = (_11498 * _11498) * (3.0 - (2.0 * _11498));
                    break;
                } while(false);
                if (_43407 <= 0.0)
                {
                    _43567 = _42303;
                    continue;
                }
                float3 _11221 = as_type<float4>(_1954._m0[_11201 + 4]).xyz;
                float4 _11519 = as_type<float4>(_1954._m0[_11201 + 5]);
                int _11525 = int(((device uint*)&_1954._m0[_11201 + 6])[0u]);
                float _11535 = dot(_11428, _41116);
                float _11541 = dot(_11435, _41116);
                float _11547 = dot(_11442, _41116);
                float3 _11548 = float3(_11535, _11541, _11547);
                float3 _11241 = (in.m_4236 + (_41116 * _11519.x)) + (_7104 * _11519.y);
                float3 _11260 = fast::clamp((((float3(dot(_11428, _11241) + _11432, dot(_11435, _11241) + _11439, dot(_11442, _11241) + _11446) + _11210) / fast::max(_11210 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _11221) - float3(0.5), float3(0.0), _11221 - float3(1.0));
                int3 _11262 = int3(_11221);
                int3 _11269 = min(int3(_11260), max((_11262 - int3(2)), int3(0)));
                float3 _11273 = _11260 - float3(_11269);
                float _11628 = 0.48860299587249755859375 * _11541;
                float _11631 = 0.48860299587249755859375 * _11547;
                float _11634 = 0.48860299587249755859375 * _11535;
                float _11639 = 1.09254801273345947265625 * _11535;
                float _11642 = _11639 * _11541;
                float _11648 = (1.09254801273345947265625 * _11541) * _11547;
                float _11656 = 0.3153919875621795654296875 * (((3.0 * _11547) * _11547) - 1.0);
                float _11662 = _11639 * _11547;
                float _11676 = 0.546274006366729736328125 * ((_11535 * _11535) - (_11541 * _11541));
                int3 _11695 = _11262 - int3(1);
                int3 _11696 = min(_11269, _11695);
                int _11701 = _11262.x;
                int _11705 = _11262.y;
                int _11713 = _11525 + ((_11696.x + (_11701 * (_11696.y + (_11705 * _11696.z)))) * 4);
                float3 _11716 = float3(1.0) - _11273;
                float3 _11734 = (((((float3(_11696) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _11744 = dot(_11734 * rsqrt(fast::max(dot(_11734, _11734), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                float _11747 = _11716.x;
                float _11749 = _11716.y;
                float _11750 = _11747 * _11749;
                float _11752 = _11716.z;
                int _11776 = _11713 + 3;
                float _11762 = ((_11750 * _11752) * ((0.25 * (_11744 * _11744)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_11776])[1u])).y > 0.5);
                int _11806 = _11713 + 1;
                int _11810 = _11713 + 2;
                float2 _11822 = float2(as_type<half2>(_1954._m0[_11713].y));
                float2 _11831 = float2(as_type<half2>(_1954._m0[_11806].x));
                float2 _11840 = float2(as_type<half2>(_1954._m0[_11806].w));
                float2 _11849 = float2(as_type<half2>(_1954._m0[_11810].z));
                float3 _11937 = (((((((float3(float2(as_type<half2>(_1954._m0[_11713].x)), _11822.x) * 0.2820949852466583251953125) + (float3(_11822.y, float2(as_type<half2>(_1954._m0[_11713].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_11713].w)), _11831.x) * _11631)) + (float3(_11831.y, float2(as_type<half2>(_1954._m0[_11806].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_11806].z)), _11840.x) * _11642)) + (float3(_11840.y, float2(as_type<half2>(_1954._m0[_11810].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_11810].y)), _11849.x) * _11656)) + (float3(_11849.y, float2(as_type<half2>(_1954._m0[_11810].w))) * _11662);
                int3 _11965 = min((_11269 + int3(1, 0, 0)), _11695);
                int _11982 = _11525 + ((_11965.x + (_11701 * (_11965.y + (_11705 * _11965.z)))) * 4);
                float3 _12003 = (((((float3(_11965) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _12013 = dot(_12003 * rsqrt(fast::max(dot(_12003, _12003), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                float _12019 = _11273.x * _11749;
                int _12045 = _11982 + 3;
                float _12031 = ((_12019 * _11752) * ((0.25 * (_12013 * _12013)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12045])[1u])).y > 0.5);
                int _12075 = _11982 + 1;
                int _12079 = _11982 + 2;
                float2 _12091 = float2(as_type<half2>(_1954._m0[_11982].y));
                float2 _12100 = float2(as_type<half2>(_1954._m0[_12075].x));
                float2 _12109 = float2(as_type<half2>(_1954._m0[_12075].w));
                float2 _12118 = float2(as_type<half2>(_1954._m0[_12079].z));
                float3 _12206 = (((((((float3(float2(as_type<half2>(_1954._m0[_11982].x)), _12091.x) * 0.2820949852466583251953125) + (float3(_12091.y, float2(as_type<half2>(_1954._m0[_11982].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_11982].w)), _12100.x) * _11631)) + (float3(_12100.y, float2(as_type<half2>(_1954._m0[_12075].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_12075].z)), _12109.x) * _11642)) + (float3(_12109.y, float2(as_type<half2>(_1954._m0[_12079].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_12079].y)), _12118.x) * _11656)) + (float3(_12118.y, float2(as_type<half2>(_1954._m0[_12079].w))) * _11662);
                int3 _12234 = min((_11269 + int3(0, 1, 0)), _11695);
                int _12251 = _11525 + ((_12234.x + (_11701 * (_12234.y + (_11705 * _12234.z)))) * 4);
                float3 _12272 = (((((float3(_12234) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _12282 = dot(_12272 * rsqrt(fast::max(dot(_12272, _12272), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                float _12288 = _11747 * _11273.y;
                int _12314 = _12251 + 3;
                float _12300 = ((_12288 * _11752) * ((0.25 * (_12282 * _12282)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12314])[1u])).y > 0.5);
                int _12344 = _12251 + 1;
                int _12348 = _12251 + 2;
                float2 _12360 = float2(as_type<half2>(_1954._m0[_12251].y));
                float2 _12369 = float2(as_type<half2>(_1954._m0[_12344].x));
                float2 _12378 = float2(as_type<half2>(_1954._m0[_12344].w));
                float2 _12387 = float2(as_type<half2>(_1954._m0[_12348].z));
                float3 _12475 = (((((((float3(float2(as_type<half2>(_1954._m0[_12251].x)), _12360.x) * 0.2820949852466583251953125) + (float3(_12360.y, float2(as_type<half2>(_1954._m0[_12251].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_12251].w)), _12369.x) * _11631)) + (float3(_12369.y, float2(as_type<half2>(_1954._m0[_12344].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_12344].z)), _12378.x) * _11642)) + (float3(_12378.y, float2(as_type<half2>(_1954._m0[_12348].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_12348].y)), _12387.x) * _11656)) + (float3(_12387.y, float2(as_type<half2>(_1954._m0[_12348].w))) * _11662);
                int3 _12503 = min((_11269 + int3(1, 1, 0)), _11695);
                int _12520 = _11525 + ((_12503.x + (_11701 * (_12503.y + (_11705 * _12503.z)))) * 4);
                float3 _12541 = (((((float3(_12503) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _12551 = dot(_12541 * rsqrt(fast::max(dot(_12541, _12541), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                float _12557 = _11273.x * _11273.y;
                int _12583 = _12520 + 3;
                float _12569 = ((_12557 * _11752) * ((0.25 * (_12551 * _12551)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12583])[1u])).y > 0.5);
                int _12613 = _12520 + 1;
                int _12617 = _12520 + 2;
                float2 _12629 = float2(as_type<half2>(_1954._m0[_12520].y));
                float2 _12638 = float2(as_type<half2>(_1954._m0[_12613].x));
                float2 _12647 = float2(as_type<half2>(_1954._m0[_12613].w));
                float2 _12656 = float2(as_type<half2>(_1954._m0[_12617].z));
                float3 _12744 = (((((((float3(float2(as_type<half2>(_1954._m0[_12520].x)), _12629.x) * 0.2820949852466583251953125) + (float3(_12629.y, float2(as_type<half2>(_1954._m0[_12520].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_12520].w)), _12638.x) * _11631)) + (float3(_12638.y, float2(as_type<half2>(_1954._m0[_12613].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_12613].z)), _12647.x) * _11642)) + (float3(_12647.y, float2(as_type<half2>(_1954._m0[_12617].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_12617].y)), _12656.x) * _11656)) + (float3(_12656.y, float2(as_type<half2>(_1954._m0[_12617].w))) * _11662);
                int3 _12772 = min((_11269 + int3(0, 0, 1)), _11695);
                int _12789 = _11525 + ((_12772.x + (_11701 * (_12772.y + (_11705 * _12772.z)))) * 4);
                float3 _12810 = (((((float3(_12772) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _12820 = dot(_12810 * rsqrt(fast::max(dot(_12810, _12810), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                int _12852 = _12789 + 3;
                float _12838 = ((_11750 * _11273.z) * ((0.25 * (_12820 * _12820)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_12852])[1u])).y > 0.5);
                int _12882 = _12789 + 1;
                int _12886 = _12789 + 2;
                float2 _12898 = float2(as_type<half2>(_1954._m0[_12789].y));
                float2 _12907 = float2(as_type<half2>(_1954._m0[_12882].x));
                float2 _12916 = float2(as_type<half2>(_1954._m0[_12882].w));
                float2 _12925 = float2(as_type<half2>(_1954._m0[_12886].z));
                float3 _13013 = (((((((float3(float2(as_type<half2>(_1954._m0[_12789].x)), _12898.x) * 0.2820949852466583251953125) + (float3(_12898.y, float2(as_type<half2>(_1954._m0[_12789].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_12789].w)), _12907.x) * _11631)) + (float3(_12907.y, float2(as_type<half2>(_1954._m0[_12882].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_12882].z)), _12916.x) * _11642)) + (float3(_12916.y, float2(as_type<half2>(_1954._m0[_12886].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_12886].y)), _12925.x) * _11656)) + (float3(_12925.y, float2(as_type<half2>(_1954._m0[_12886].w))) * _11662);
                float4 _11340 = (((float4((_11937 + (float3(float2(as_type<half2>(_1954._m0[_11776].x)), float2(as_type<half2>(_1954._m0[_11776].y)).x) * _11676)) * _11762, _11762) + float4((_12206 + (float3(float2(as_type<half2>(_1954._m0[_12045].x)), float2(as_type<half2>(_1954._m0[_12045].y)).x) * _11676)) * _12031, _12031)) + float4((_12475 + (float3(float2(as_type<half2>(_1954._m0[_12314].x)), float2(as_type<half2>(_1954._m0[_12314].y)).x) * _11676)) * _12300, _12300)) + float4((_12744 + (float3(float2(as_type<half2>(_1954._m0[_12583].x)), float2(as_type<half2>(_1954._m0[_12583].y)).x) * _11676)) * _12569, _12569)) + float4((_13013 + (float3(float2(as_type<half2>(_1954._m0[_12852].x)), float2(as_type<half2>(_1954._m0[_12852].y)).x) * _11676)) * _12838, _12838);
                int3 _13041 = min((_11269 + int3(1, 0, 1)), _11695);
                int _13058 = _11525 + ((_13041.x + (_11701 * (_13041.y + (_11705 * _13041.z)))) * 4);
                float3 _13079 = (((((float3(_13041) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _13089 = dot(_13079 * rsqrt(fast::max(dot(_13079, _13079), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                int _13121 = _13058 + 3;
                float _13107 = ((_12019 * _11273.z) * ((0.25 * (_13089 * _13089)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_13121])[1u])).y > 0.5);
                int _13151 = _13058 + 1;
                int _13155 = _13058 + 2;
                float2 _13167 = float2(as_type<half2>(_1954._m0[_13058].y));
                float2 _13176 = float2(as_type<half2>(_1954._m0[_13151].x));
                float2 _13185 = float2(as_type<half2>(_1954._m0[_13151].w));
                float2 _13194 = float2(as_type<half2>(_1954._m0[_13155].z));
                float3 _13282 = (((((((float3(float2(as_type<half2>(_1954._m0[_13058].x)), _13167.x) * 0.2820949852466583251953125) + (float3(_13167.y, float2(as_type<half2>(_1954._m0[_13058].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_13058].w)), _13176.x) * _11631)) + (float3(_13176.y, float2(as_type<half2>(_1954._m0[_13151].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_13151].z)), _13185.x) * _11642)) + (float3(_13185.y, float2(as_type<half2>(_1954._m0[_13155].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_13155].y)), _13194.x) * _11656)) + (float3(_13194.y, float2(as_type<half2>(_1954._m0[_13155].w))) * _11662);
                int3 _13310 = min((_11269 + int3(0, 1, 1)), _11695);
                int _13327 = _11525 + ((_13310.x + (_11701 * (_13310.y + (_11705 * _13310.z)))) * 4);
                float3 _13348 = (((((float3(_13310) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _13358 = dot(_13348 * rsqrt(fast::max(dot(_13348, _13348), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                int _13390 = _13327 + 3;
                float _13376 = ((_12288 * _11273.z) * ((0.25 * (_13358 * _13358)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_13390])[1u])).y > 0.5);
                int _13420 = _13327 + 1;
                int _13424 = _13327 + 2;
                float2 _13436 = float2(as_type<half2>(_1954._m0[_13327].y));
                float2 _13445 = float2(as_type<half2>(_1954._m0[_13420].x));
                float2 _13454 = float2(as_type<half2>(_1954._m0[_13420].w));
                float2 _13463 = float2(as_type<half2>(_1954._m0[_13424].z));
                float3 _13551 = (((((((float3(float2(as_type<half2>(_1954._m0[_13327].x)), _13436.x) * 0.2820949852466583251953125) + (float3(_13436.y, float2(as_type<half2>(_1954._m0[_13327].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_13327].w)), _13445.x) * _11631)) + (float3(_13445.y, float2(as_type<half2>(_1954._m0[_13420].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_13420].z)), _13454.x) * _11642)) + (float3(_13454.y, float2(as_type<half2>(_1954._m0[_13424].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_13424].y)), _13463.x) * _11656)) + (float3(_13463.y, float2(as_type<half2>(_1954._m0[_13424].w))) * _11662);
                int3 _13579 = min((_11269 + int3(1)), _11695);
                int _13596 = _11525 + ((_13579.x + (_11701 * (_13579.y + (_11705 * _13579.z)))) * 4);
                float3 _13617 = (((((float3(_13579) + float3(0.5)) / _11221) * _11210) * 2.0) - _11210) - _11448;
                float _13627 = dot(_13617 * rsqrt(fast::max(dot(_13617, _13617), 1.0000000133514319600180897396058e-10)), _11548) + 1.0;
                int _13659 = _13596 + 3;
                float _13645 = ((_12557 * _11273.z) * ((0.25 * (_13627 * _13627)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_13659])[1u])).y > 0.5);
                int _13689 = _13596 + 1;
                int _13693 = _13596 + 2;
                float2 _13705 = float2(as_type<half2>(_1954._m0[_13596].y));
                float2 _13714 = float2(as_type<half2>(_1954._m0[_13689].x));
                float2 _13723 = float2(as_type<half2>(_1954._m0[_13689].w));
                float2 _13732 = float2(as_type<half2>(_1954._m0[_13693].z));
                float3 _13820 = (((((((float3(float2(as_type<half2>(_1954._m0[_13596].x)), _13705.x) * 0.2820949852466583251953125) + (float3(_13705.y, float2(as_type<half2>(_1954._m0[_13596].z))) * _11628)) + (float3(float2(as_type<half2>(_1954._m0[_13596].w)), _13714.x) * _11631)) + (float3(_13714.y, float2(as_type<half2>(_1954._m0[_13689].y))) * _11634)) + (float3(float2(as_type<half2>(_1954._m0[_13689].z)), _13723.x) * _11642)) + (float3(_13723.y, float2(as_type<half2>(_1954._m0[_13693].x))) * _11648)) + (float3(float2(as_type<half2>(_1954._m0[_13693].y)), _13732.x) * _11656)) + (float3(_13732.y, float2(as_type<half2>(_1954._m0[_13693].w))) * _11662);
                float4 _11379 = ((_11340 + float4((_13282 + (float3(float2(as_type<half2>(_1954._m0[_13121].x)), float2(as_type<half2>(_1954._m0[_13121].y)).x) * _11676)) * _13107, _13107)) + float4((_13551 + (float3(float2(as_type<half2>(_1954._m0[_13390].x)), float2(as_type<half2>(_1954._m0[_13390].y)).x) * _11676)) * _13376, _13376)) + float4((_13820 + (float3(float2(as_type<half2>(_1954._m0[_13659].x)), float2(as_type<half2>(_1954._m0[_13659].y)).x) * _11676)) * _13645, _13645);
                float _11383 = _11379.w;
                float3 _43568;
                if (_11383 > 9.9999997473787516355514526367188e-06)
                {
                    _43568 = mix(_42303, (fast::max(_11379.xyz, float3(0.0)) / float3(_11383)) * _11519.z, float3(_43407));
                }
                else
                {
                    _43568 = _42303;
                }
                _43567 = _43568;
            }
            _42313 = _7282 + ((_41098 * (_42303 - _42297)) * _41184);
        }
        else
        {
            _42313 = _7282;
        }
        float3 _42312;
        if (_458._m13.w > 0.5)
        {
            float2 _13858 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
            uint _13886 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4236) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _13858.y) * _458._m13.x) + _13858.x);
            uint _13888 = _13886 >> uint(2);
            uint _13890 = _13886 & 3u;
            uint _13894 = _4364._m0[_13888][_13890] & 65535u;
            uint _13896 = _4364._m0[_13888][_13890] >> uint(16);
            float3 _42314;
            _42314 = _42313;
            float3 _7399;
            spvUnsafeArray<float2, 3> _14460;
            spvUnsafeArray<float2, 3> _14461;
            spvUnsafeArray<float2, 3> _14823;
            spvUnsafeArray<float2, 3> _14824;
            for (uint _42310 = _13894; _42310 < (_13894 + _13896); _42314 = _7399, _42310++)
            {
                uint _13902 = _42310 / 3u;
                uint _13915 = (_4385._m0[_13902 >> uint(2)][_13902 & 3u] >> ((_42310 - (_13902 * 3u)) * 10u)) & 1023u;
                float3 _13932 = _4229._m0[_13915].xyz - in.m_4236;
                float _13935 = dot(_13932, _13932);
                float _13939 = _13935 * _4229._m0[_13915].w;
                float _13944 = fast::clamp(1.0 - (_13939 * _13939), 0.0, 1.0);
                float3 _13949 = _13932 * rsqrt(fast::max(_13935, 9.9999999392252902907785028219223e-09));
                float _13967 = fast::clamp((dot(-_13949, _4271._m0[_13915].xyz) * _4263._m0[_13915].w) + _4271._m0[_13915].w, 0.0, 1.0);
                float3 _13980 = _4263._m0[_13915].xyz * ((((_13944 * _13944) * _13967) * _13967) / fast::max(_13935, 9.9999997473787516355514526367188e-05));
                float3 _43364;
                if (_7120)
                {
                    float _43301;
                    do
                    {
                        uint _14018 = uint(_458._m21.z);
                        if (_13915 < _14018)
                        {
                            float _14040 = _458._m26[_13915].z * fast::max((_458._m15[_13915] * float4(in.m_4236, 1.0)).w, 0.0);
                            float4 _14064 = _458._m15[_13915] * float4((in.m_4236 + (_7115 * (_14040 * _458._m25.x))) + (_13949 * (_14040 * _458._m25.y)), 1.0);
                            float _14066 = _14064.w;
                            if (_14066 <= 0.0)
                            {
                                _43301 = 1.0;
                                break;
                            }
                            float3 _14075 = _14064.xyz / float3(_14066);
                            float _14077 = _14075.x;
                            bool _14078 = _14077 < 0.0;
                            bool _14085;
                            if (!_14078)
                            {
                                _14085 = _14077 > 1.0;
                            }
                            else
                            {
                                _14085 = _14078;
                            }
                            bool _14092;
                            if (!_14085)
                            {
                                _14092 = _14075.y < 0.0;
                            }
                            else
                            {
                                _14092 = _14085;
                            }
                            bool _14099;
                            if (!_14092)
                            {
                                _14099 = _14075.y > 1.0;
                            }
                            else
                            {
                                _14099 = _14092;
                            }
                            bool _14106;
                            if (!_14099)
                            {
                                _14106 = _14075.z > 1.0;
                            }
                            else
                            {
                                _14106 = _14099;
                            }
                            if (_14106)
                            {
                                _43301 = 1.0;
                                break;
                            }
                            float _14112 = _14075.z;
                            float2 _14285 = _458._m26[_13915].xy + (_14075.xy * _458._m23.zw);
                            float2 _14298 = _458._m22.xy * 0.5;
                            float4 _14311 = float4(_458._m26[_13915].xy + _14298, (_458._m26[_13915].xy + _458._m23.zw) - _14298);
                            float _43299;
                            do
                            {
                                int _14328 = int(_458._m25.z);
                                if (_14328 > 0)
                                {
                                    float2 _14362 = _458._m22.xy * _458._m25.w;
                                    float _14364 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _14372 = 1.0 / float(_14328);
                                    float _43297;
                                    float _43298;
                                    float2 _43300;
                                    _43300 = float2(cos(_14364), sin(_14364));
                                    _43298 = 0.0;
                                    _43297 = 0.0;
                                    for (int _43296 = 0; _43296 < _14328; )
                                    {
                                        float _14383 = (float(_43296) + 0.5) * _14372;
                                        float2 _14387 = _43300 * sqrt(_14383);
                                        float _14390 = 1.0 - (0.5 * _14383);
                                        _43300 = float2((_43300.x * (-0.7373688220977783203125)) - (_43300.y * 0.675490319728851318359375), (_43300.x * 0.675490319728851318359375) + (_43300.y * (-0.7373688220977783203125)));
                                        _43298 += _14390;
                                        _43297 += (_14390 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14285 + (_14387 * _14362), _14311.xy, _14311.zw), _14112).xy, _14112));
                                        _43296++;
                                        continue;
                                    }
                                    _43299 = _43297 / _43298;
                                    break;
                                }
                                float _43295;
                                do
                                {
                                    int _14476 = int(_458._m22.z);
                                    if (_14476 <= 0)
                                    {
                                        float2 _14486 = fast::clamp(_14285, _14311.xy, _14311.zw);
                                        _43295 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_14486, _14112).xy, _14112);
                                        break;
                                    }
                                    float2 _14499 = (_14285 / _458._m22.xy) + float2(0.5);
                                    float2 _14500 = floor(_14499);
                                    float2 _14505 = _14499 - _14500;
                                    float2 _14508 = _14500 - float2(0.5);
                                    bool _14512 = _14476 == 1;
                                    if (_14512)
                                    {
                                        float2 _14515 = _14505 * 2.0;
                                        _14460[0] = float2(3.0) - _14515;
                                        _14460[1] = float2(1.0) + _14515;
                                        _14461[0] = ((float2(2.0) - _14505) / _14460[0]) - float2(1.0);
                                        _14461[1] = (_14505 / _14460[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _14542 = _14505 * 3.0;
                                        _14460[0] = float2(4.0) - _14542;
                                        _14460[1] = float2(7.0);
                                        _14460[2] = float2(1.0) + _14542;
                                        _14461[0] = ((float2(3.0) - (_14505 * 2.0)) / _14460[0]) - float2(2.0);
                                        _14461[1] = (float2(3.0) + _14505) / _14460[1];
                                        _14461[2] = (_14505 / _14460[2]) + float2(2.0);
                                    }
                                    int _43811 = _14512 ? 2 : 3;
                                    int _43285;
                                    float _43288;
                                    _43288 = 0.0;
                                    _43285 = 0;
                                    float _43294;
                                    for (; _43285 < _43811; _43288 = _43294, _43285++)
                                    {
                                        _43294 = _43288;
                                        for (int _43291 = 0; _43291 < _43811; )
                                        {
                                            _43294 += ((_14460[_43291].x * _14460[_43285].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14508 + float2(_14461[_43291].x, _14461[_43285].y)), _14311.xy, _14311.zw), _14112).xy, _14112));
                                            _43291++;
                                            continue;
                                        }
                                    }
                                    _43295 = _43288 * (_14512 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _43299 = _43295;
                                break;
                            } while(false);
                            _43301 = _43299;
                            break;
                        }
                        uint _14124 = _13915 - _14018;
                        if (_14124 >= uint(_458._m21.w))
                        {
                            _43301 = 1.0;
                            break;
                        }
                        float _14145 = _458._m27[_14124].w * length(in.m_4236 - _458._m27[_14124].xyz);
                        float3 _14163 = ((in.m_4236 + (_7115 * (_14145 * _458._m25.x))) + (_13949 * (_14145 * _458._m25.y))) - _458._m27[_14124].xyz;
                        float3 _14165 = abs(_14163);
                        float _14167 = _14165.x;
                        float _14169 = _14165.y;
                        bool _14170 = _14167 >= _14169;
                        bool _14178;
                        if (_14170)
                        {
                            _14178 = _14167 >= _14165.z;
                        }
                        else
                        {
                            _14178 = _14170;
                        }
                        float _43265;
                        int _43267;
                        if (_14178)
                        {
                            _43267 = (_14163.x > 0.0) ? 0 : 1;
                            _43265 = _14167;
                        }
                        else
                        {
                            float _14190 = _14165.z;
                            bool _14191 = _14169 >= _14190;
                            int _43268;
                            if (_14191)
                            {
                                _43268 = (_14163.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _43268 = (_14163.z > 0.0) ? 4 : 5;
                            }
                            _43267 = _43268;
                            _43265 = _14191 ? _14169 : _14190;
                        }
                        if (_43265 <= 0.0)
                        {
                            _43301 = 1.0;
                            break;
                        }
                        float2 _14228 = float2(dot(_14163, _1449[_43267]), dot(_14163, _1458[_43267])) / float2(_43265 * _458._m24.z);
                        float _14235 = _458._m28[_14124].z + (_458._m28[_14124].w / _43265);
                        if (_14235 > 1.0)
                        {
                            _43301 = 1.0;
                            break;
                        }
                        float2 _14253 = _458._m28[_14124].xy + (float2(float(spvSMod(_43267, 3)), float(_43267 / 3)) * _458._m24.xy);
                        float2 _14648 = _14253 + (float2(0.5 + (0.5 * _14228.x), 0.5 - (0.5 * _14228.y)) * _458._m24.xy);
                        float2 _14661 = _458._m22.xy * 0.5;
                        float4 _14674 = float4(_14253 + _14661, (_14253 + _458._m24.xy) - _14661);
                        float _43283;
                        do
                        {
                            int _14691 = int(_458._m25.z);
                            if (_14691 > 0)
                            {
                                float2 _14725 = _458._m22.xy * _458._m25.w;
                                float _14727 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _14735 = 1.0 / float(_14691);
                                float _43281;
                                float _43282;
                                float2 _43284;
                                _43284 = float2(cos(_14727), sin(_14727));
                                _43282 = 0.0;
                                _43281 = 0.0;
                                for (int _43280 = 0; _43280 < _14691; )
                                {
                                    float _14746 = (float(_43280) + 0.5) * _14735;
                                    float2 _14750 = _43284 * sqrt(_14746);
                                    float _14753 = 1.0 - (0.5 * _14746);
                                    _43284 = float2((_43284.x * (-0.7373688220977783203125)) - (_43284.y * 0.675490319728851318359375), (_43284.x * 0.675490319728851318359375) + (_43284.y * (-0.7373688220977783203125)));
                                    _43282 += _14753;
                                    _43281 += (_14753 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14648 + (_14750 * _14725), _14674.xy, _14674.zw), _14235).xy, _14235));
                                    _43280++;
                                    continue;
                                }
                                _43283 = _43281 / _43282;
                                break;
                            }
                            float _43279;
                            do
                            {
                                int _14839 = int(_458._m22.z);
                                if (_14839 <= 0)
                                {
                                    _43279 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_14648, _14674.xy, _14674.zw), _14235).xy, _14235);
                                    break;
                                }
                                float2 _14862 = (_14648 / _458._m22.xy) + float2(0.5);
                                float2 _14863 = floor(_14862);
                                float2 _14868 = _14862 - _14863;
                                float2 _14871 = _14863 - float2(0.5);
                                bool _14875 = _14839 == 1;
                                if (_14875)
                                {
                                    float2 _14878 = _14868 * 2.0;
                                    _14823[0] = float2(3.0) - _14878;
                                    _14823[1] = float2(1.0) + _14878;
                                    _14824[0] = ((float2(2.0) - _14868) / _14823[0]) - float2(1.0);
                                    _14824[1] = (_14868 / _14823[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _14905 = _14868 * 3.0;
                                    _14823[0] = float2(4.0) - _14905;
                                    _14823[1] = float2(7.0);
                                    _14823[2] = float2(1.0) + _14905;
                                    _14824[0] = ((float2(3.0) - (_14868 * 2.0)) / _14823[0]) - float2(2.0);
                                    _14824[1] = (float2(3.0) + _14868) / _14823[1];
                                    _14824[2] = (_14868 / _14823[2]) + float2(2.0);
                                }
                                int _43814 = _14875 ? 2 : 3;
                                int _43269;
                                float _43272;
                                _43272 = 0.0;
                                _43269 = 0;
                                float _43278;
                                for (; _43269 < _43814; _43272 = _43278, _43269++)
                                {
                                    _43278 = _43272;
                                    for (int _43275 = 0; _43275 < _43814; )
                                    {
                                        _43278 += ((_14823[_43275].x * _14823[_43269].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_14871 + float2(_14824[_43275].x, _14824[_43269].y)), _14674.xy, _14674.zw), _14235).xy, _14235));
                                        _43275++;
                                        continue;
                                    }
                                }
                                _43279 = _43272 * (_14875 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _43283 = _43279;
                            break;
                        } while(false);
                        _43301 = _43283;
                        break;
                    } while(false);
                    _43364 = _13980 * _43301;
                }
                else
                {
                    _43364 = _13980;
                }
                float _7370 = dot(_41116, _13949);
                _7399 = _42314 + (((_41098 * fast::max(_7370, 0.0)) * _43364) + (_43364 * ((powr(fast::max(dot(_41116, fast::normalize(_13949 + _7104)), 0.0), _3548._m1.w) * _3548._m1.z) * step(0.0, _7370))));
            }
            _42312 = _42314;
        }
        else
        {
            _42312 = _42313;
        }
        _42943 = float3(0.0);
        _42311 = _42312;
    }
    else
    {
        float4 _40943;
        if (_6783)
        {
            float4 _40927;
            if (_40079.x > 0.0)
            {
                _40927 = _7196.sample(_3205, _40098, gradient2d(_40117.xy, _40117.zw)) * _40079.x;
            }
            else
            {
                _40927 = float4(0.0);
            }
            float4 _40941;
            if (_40079.y > 0.0)
            {
                _40941 = _40927 + (_7196.sample(_3205, _40142, gradient2d(_40162.xy, _40162.zw)) * _40079.y);
            }
            else
            {
                _40941 = _40927;
            }
            float4 _40942;
            if (_40079.z > 0.0)
            {
                _40942 = _40941 + (_7196.sample(_3205, _40189, gradient2d(_40211.xy, _40211.zw)) * _40079.z);
            }
            else
            {
                _40942 = _40941;
            }
            _40943 = _40942;
        }
        else
        {
            _40943 = _7196.sample(_3205, _6779);
        }
        float _7422 = fast::clamp(_3548._m4.x * _40943.z, 0.0, 1.0);
        float _7429 = fast::clamp(_3548._m4.y * _40943.y, 0.04500000178813934326171875, 1.0);
        float _41185;
        float _41186;
        if (_40960 > 0.0)
        {
            _41186 = mix(_7422, _41033.y, _40960);
            _41185 = mix(_7429, fast::max(_41033.x, 0.04500000178813934326171875), _40960);
        }
        else
        {
            _41186 = _7422;
            _41185 = _7429;
        }
        float3 _42315;
        float3 _42952;
        if (_4479._m1.z > 0.5)
        {
            float2 _15169 = (in.m_6203 - float2(0.5)) * 2.0;
            float _15171 = length(_15169);
            bool _15177 = _15171 > 1.0;
            float2 _41951;
            if (_15177)
            {
                _41951 = _15169 / float2(_15171);
            }
            else
            {
                _41951 = _15169;
            }
            float3 _15676;
            float3 _41952;
            do
            {
                float _15636 = asin(fast::min(length(_41951), 1.0));
                float _15639 = asin(fast::clamp(_4479._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _15643 = fast::min(_15636 / _15639, 1.0);
                float _15647 = 1.0 - (_15643 * _15643);
                float _15659 = precise::atan2(_41951.y, _41951.x + 9.999999717180685365747194737196e-10);
                float _15661 = sin(_15636);
                float _15663 = cos(_15659);
                float _15668 = sin(_15659);
                float _15671 = cos(_15636);
                float3 _15672 = float3(_15661 * _15663, _15661 * _15668, _15671);
                float _15675 = 1.0 + ((0.07999999821186065673828125 * _15647) * _15647);
                _15676 = _15672 * _15675;
                if (_15636 >= _15639)
                {
                    _41952 = _15672;
                    break;
                }
                _41952 = fast::normalize(_15672 + ((float3(_15671 * _15663, _15671 * _15668, -_15661) * (((0.319999992847442626953125 * _15643) * _15647) / _15639)) / float3(_15675)));
                break;
            } while(false);
            float3 _41953;
            if (_15177)
            {
                _41953 = float3(_41952.xy, -_41952.z);
            }
            else
            {
                _41953 = _41952;
            }
            float3 _41956;
            float3 _41957;
            float3 _41958;
            if (dot(in.m_3622.xyz, in.m_3622.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _15213 = fast::normalize(cross(_7115, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _41958 = _7115;
                _41957 = _15213;
                _41956 = cross(_15213, _7115);
            }
            else
            {
                float3 _15219 = fast::normalize(in.m_3622.xyz);
                float3 _15225 = _7115 - (_15219 * _41953.x);
                float _15227 = length(_15225);
                float2 _15235 = _41953.yz / float2(fast::max(length(_41953.yz), 9.9999999747524270787835121154785e-07));
                float3 _41954;
                if (_15227 > 9.9999999747524270787835121154785e-07)
                {
                    _41954 = _15225 / float3(_15227);
                }
                else
                {
                    _41954 = _7115;
                }
                float3 _15249 = cross(_15219, _41954);
                float _15251 = _15235.x;
                float _15255 = _15235.y;
                _41958 = (_41954 * _15255) + (_15249 * _15251);
                _41957 = (_41954 * _15251) - (_15249 * _15255);
                _41956 = _15219;
            }
            float _15281 = 1.08000004291534423828125 - _4479._m6.z;
            bool _15283 = _15171 < 1.0;
            bool _15290;
            if (_15283)
            {
                _15290 = _15676.z > _15281;
            }
            else
            {
                _15290 = _15283;
            }
            float3 _41963;
            float _41967;
            float _41969;
            if (_15290)
            {
                float3 _15295 = refract(-float3(dot(_7104, _41956), dot(_7104, _41957), dot(_7104, _41958)), _41953, 0.7485029697418212890625);
                float _15298 = _15295.z;
                float2 _41962;
                if (_15298 < (-0.001000000047497451305389404296875))
                {
                    _41962 = _15676.xy + (_15295.xy * ((_15281 - _15676.z) / _15298));
                }
                else
                {
                    _41962 = _15169;
                }
                float _15320 = length(_41962);
                float _15321 = smoothstep(_4479._m4.w - 0.0350000001490116119384765625, _4479._m4.w + 0.014999999664723873138427734375, _15320);
                float _15733 = _15320 / _4479._m4.w;
                float _15739 = precise::atan2(_41962.y, _41962.x + 9.999999717180685365747194737196e-10);
                float2 _15744 = float2(cos(_15739), sin(_15739));
                float3 _15751 = float3(_15744 * 26.0, _15733 * 2.2000000476837158203125);
                float3 _15836 = floor(_15751);
                float3 _15839 = _15751 - _15836;
                float3 _15847 = (_15839 * _15839) * (float3(3.0) - (_15839 * 2.0));
                uint3 _15914 = uint3(int3(_15836));
                uint _15927 = (((_15914.x * 1597334677u) ^ (_15914.y * 3812015801u)) ^ (_15914.z * 2798796415u)) * 1597334677u;
                uint3 _15942 = uint3(int3(_15836 + float3(1.0, 0.0, 0.0)));
                uint _15955 = (((_15942.x * 1597334677u) ^ (_15942.y * 3812015801u)) ^ (_15942.z * 2798796415u)) * 1597334677u;
                float _15856 = _15847.x;
                uint3 _15970 = uint3(int3(_15836 + float3(0.0, 1.0, 0.0)));
                uint _15983 = (((_15970.x * 1597334677u) ^ (_15970.y * 3812015801u)) ^ (_15970.z * 2798796415u)) * 1597334677u;
                uint3 _15998 = uint3(int3(_15836 + float3(1.0, 1.0, 0.0)));
                uint _16011 = (((_15998.x * 1597334677u) ^ (_15998.y * 3812015801u)) ^ (_15998.z * 2798796415u)) * 1597334677u;
                float _15872 = _15847.y;
                uint3 _16026 = uint3(int3(_15836 + float3(0.0, 0.0, 1.0)));
                uint _16039 = (((_16026.x * 1597334677u) ^ (_16026.y * 3812015801u)) ^ (_16026.z * 2798796415u)) * 1597334677u;
                uint3 _16054 = uint3(int3(_15836 + float3(1.0, 0.0, 1.0)));
                uint _16067 = (((_16054.x * 1597334677u) ^ (_16054.y * 3812015801u)) ^ (_16054.z * 2798796415u)) * 1597334677u;
                uint3 _16082 = uint3(int3(_15836 + float3(0.0, 1.0, 1.0)));
                uint _16095 = (((_16082.x * 1597334677u) ^ (_16082.y * 3812015801u)) ^ (_16082.z * 2798796415u)) * 1597334677u;
                uint3 _16110 = uint3(int3(_15836 + float3(1.0)));
                uint _16123 = (((_16110.x * 1597334677u) ^ (_16110.y * 3812015801u)) ^ (_16110.z * 2798796415u)) * 1597334677u;
                float3 _15761 = float3(_15744 * 61.0, (_15733 * 4.0) + 7.0);
                float3 _16149 = floor(_15761);
                float3 _16152 = _15761 - _16149;
                float3 _16160 = (_16152 * _16152) * (float3(3.0) - (_16152 * 2.0));
                uint3 _16227 = uint3(int3(_16149));
                uint _16240 = (((_16227.x * 1597334677u) ^ (_16227.y * 3812015801u)) ^ (_16227.z * 2798796415u)) * 1597334677u;
                uint3 _16255 = uint3(int3(_16149 + float3(1.0, 0.0, 0.0)));
                uint _16268 = (((_16255.x * 1597334677u) ^ (_16255.y * 3812015801u)) ^ (_16255.z * 2798796415u)) * 1597334677u;
                float _16169 = _16160.x;
                uint3 _16283 = uint3(int3(_16149 + float3(0.0, 1.0, 0.0)));
                uint _16296 = (((_16283.x * 1597334677u) ^ (_16283.y * 3812015801u)) ^ (_16283.z * 2798796415u)) * 1597334677u;
                uint3 _16311 = uint3(int3(_16149 + float3(1.0, 1.0, 0.0)));
                uint _16324 = (((_16311.x * 1597334677u) ^ (_16311.y * 3812015801u)) ^ (_16311.z * 2798796415u)) * 1597334677u;
                float _16185 = _16160.y;
                uint3 _16339 = uint3(int3(_16149 + float3(0.0, 0.0, 1.0)));
                uint _16352 = (((_16339.x * 1597334677u) ^ (_16339.y * 3812015801u)) ^ (_16339.z * 2798796415u)) * 1597334677u;
                uint3 _16367 = uint3(int3(_16149 + float3(1.0, 0.0, 1.0)));
                uint _16380 = (((_16367.x * 1597334677u) ^ (_16367.y * 3812015801u)) ^ (_16367.z * 2798796415u)) * 1597334677u;
                uint3 _16395 = uint3(int3(_16149 + float3(0.0, 1.0, 1.0)));
                uint _16408 = (((_16395.x * 1597334677u) ^ (_16395.y * 3812015801u)) ^ (_16395.z * 2798796415u)) * 1597334677u;
                uint3 _16423 = uint3(int3(_16149 + float3(1.0)));
                uint _16436 = (((_16423.x * 1597334677u) ^ (_16423.y * 3812015801u)) ^ (_16423.z * 2798796415u)) * 1597334677u;
                float3 _15772 = float3(_15744 * 9.0, (_15733 * 7.0) + 3.0);
                float3 _16462 = floor(_15772);
                float3 _16465 = _15772 - _16462;
                float3 _16473 = (_16465 * _16465) * (float3(3.0) - (_16465 * 2.0));
                uint3 _16540 = uint3(int3(_16462));
                uint _16553 = (((_16540.x * 1597334677u) ^ (_16540.y * 3812015801u)) ^ (_16540.z * 2798796415u)) * 1597334677u;
                uint3 _16568 = uint3(int3(_16462 + float3(1.0, 0.0, 0.0)));
                uint _16581 = (((_16568.x * 1597334677u) ^ (_16568.y * 3812015801u)) ^ (_16568.z * 2798796415u)) * 1597334677u;
                float _16482 = _16473.x;
                uint3 _16596 = uint3(int3(_16462 + float3(0.0, 1.0, 0.0)));
                uint _16609 = (((_16596.x * 1597334677u) ^ (_16596.y * 3812015801u)) ^ (_16596.z * 2798796415u)) * 1597334677u;
                uint3 _16624 = uint3(int3(_16462 + float3(1.0, 1.0, 0.0)));
                uint _16637 = (((_16624.x * 1597334677u) ^ (_16624.y * 3812015801u)) ^ (_16624.z * 2798796415u)) * 1597334677u;
                float _16498 = _16473.y;
                uint3 _16652 = uint3(int3(_16462 + float3(0.0, 0.0, 1.0)));
                uint _16665 = (((_16652.x * 1597334677u) ^ (_16652.y * 3812015801u)) ^ (_16652.z * 2798796415u)) * 1597334677u;
                uint3 _16680 = uint3(int3(_16462 + float3(1.0, 0.0, 1.0)));
                uint _16693 = (((_16680.x * 1597334677u) ^ (_16680.y * 3812015801u)) ^ (_16680.z * 2798796415u)) * 1597334677u;
                uint3 _16708 = uint3(int3(_16462 + float3(0.0, 1.0, 1.0)));
                uint _16721 = (((_16708.x * 1597334677u) ^ (_16708.y * 3812015801u)) ^ (_16708.z * 2798796415u)) * 1597334677u;
                uint3 _16736 = uint3(int3(_16462 + float3(1.0)));
                uint _16749 = (((_16736.x * 1597334677u) ^ (_16736.y * 3812015801u)) ^ (_16736.z * 2798796415u)) * 1597334677u;
                float _15776 = 1.10000002384185791015625 * ((mix(mix(mix(float((_15927 ^ (_15927 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_15955 ^ (_15955 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15856), mix(float((_15983 ^ (_15983 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16011 ^ (_16011 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15856), _15872), mix(mix(float((_16039 ^ (_16039 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16067 ^ (_16067 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15856), mix(float((_16095 ^ (_16095 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16123 ^ (_16123 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _15856), _15872), _15847.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_16240 ^ (_16240 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16268 ^ (_16268 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16169), mix(float((_16296 ^ (_16296 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16324 ^ (_16324 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16169), _16185), mix(mix(float((_16352 ^ (_16352 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16380 ^ (_16380 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16169), mix(float((_16408 ^ (_16408 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16436 ^ (_16436 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16169), _16185), _16160.z) * 0.3499999940395355224609375));
                float3 _15799 = mix((_4479._m4.xyz * (0.449999988079071044921875 + _15776)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_16553 ^ (_16553 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16581 ^ (_16581 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16482), mix(float((_16609 ^ (_16609 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16637 ^ (_16637 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16482), _16498), mix(mix(float((_16665 ^ (_16665 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16693 ^ (_16693 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16482), mix(float((_16721 ^ (_16721 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16749 ^ (_16749 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16482), _16498), _16473.z))), (_4479._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_15733 - (_4479._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _16779 = _15169 / float2(fast::max(_15171, 9.9999997473787516355514526367188e-05));
                float3 _16787 = float3(_16779 * 6.0, (_15171 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _16848 = floor(_16787);
                float3 _16851 = _16787 - _16848;
                float3 _16859 = (_16851 * _16851) * (float3(3.0) - (_16851 * 2.0));
                uint3 _16926 = uint3(int3(_16848));
                uint _16939 = (((_16926.x * 1597334677u) ^ (_16926.y * 3812015801u)) ^ (_16926.z * 2798796415u)) * 1597334677u;
                uint3 _16954 = uint3(int3(_16848 + float3(1.0, 0.0, 0.0)));
                uint _16967 = (((_16954.x * 1597334677u) ^ (_16954.y * 3812015801u)) ^ (_16954.z * 2798796415u)) * 1597334677u;
                float _16868 = _16859.x;
                uint3 _16982 = uint3(int3(_16848 + float3(0.0, 1.0, 0.0)));
                uint _16995 = (((_16982.x * 1597334677u) ^ (_16982.y * 3812015801u)) ^ (_16982.z * 2798796415u)) * 1597334677u;
                uint3 _17010 = uint3(int3(_16848 + float3(1.0, 1.0, 0.0)));
                uint _17023 = (((_17010.x * 1597334677u) ^ (_17010.y * 3812015801u)) ^ (_17010.z * 2798796415u)) * 1597334677u;
                float _16884 = _16859.y;
                uint3 _17038 = uint3(int3(_16848 + float3(0.0, 0.0, 1.0)));
                uint _17051 = (((_17038.x * 1597334677u) ^ (_17038.y * 3812015801u)) ^ (_17038.z * 2798796415u)) * 1597334677u;
                uint3 _17066 = uint3(int3(_16848 + float3(1.0, 0.0, 1.0)));
                uint _17079 = (((_17066.x * 1597334677u) ^ (_17066.y * 3812015801u)) ^ (_17066.z * 2798796415u)) * 1597334677u;
                uint3 _17094 = uint3(int3(_16848 + float3(0.0, 1.0, 1.0)));
                uint _17107 = (((_17094.x * 1597334677u) ^ (_17094.y * 3812015801u)) ^ (_17094.z * 2798796415u)) * 1597334677u;
                uint3 _17122 = uint3(int3(_16848 + float3(1.0)));
                uint _17135 = (((_17122.x * 1597334677u) ^ (_17122.y * 3812015801u)) ^ (_17122.z * 2798796415u)) * 1597334677u;
                float3 _16796 = float3(_16779 * 15.0, (_15171 * 5.0) + 9.30000019073486328125);
                float3 _17161 = floor(_16796);
                float3 _17164 = _16796 - _17161;
                float3 _17172 = (_17164 * _17164) * (float3(3.0) - (_17164 * 2.0));
                uint3 _17239 = uint3(int3(_17161));
                uint _17252 = (((_17239.x * 1597334677u) ^ (_17239.y * 3812015801u)) ^ (_17239.z * 2798796415u)) * 1597334677u;
                uint3 _17267 = uint3(int3(_17161 + float3(1.0, 0.0, 0.0)));
                uint _17280 = (((_17267.x * 1597334677u) ^ (_17267.y * 3812015801u)) ^ (_17267.z * 2798796415u)) * 1597334677u;
                float _17181 = _17172.x;
                uint3 _17295 = uint3(int3(_17161 + float3(0.0, 1.0, 0.0)));
                uint _17308 = (((_17295.x * 1597334677u) ^ (_17295.y * 3812015801u)) ^ (_17295.z * 2798796415u)) * 1597334677u;
                uint3 _17323 = uint3(int3(_17161 + float3(1.0, 1.0, 0.0)));
                uint _17336 = (((_17323.x * 1597334677u) ^ (_17323.y * 3812015801u)) ^ (_17323.z * 2798796415u)) * 1597334677u;
                float _17197 = _17172.y;
                uint3 _17351 = uint3(int3(_17161 + float3(0.0, 0.0, 1.0)));
                uint _17364 = (((_17351.x * 1597334677u) ^ (_17351.y * 3812015801u)) ^ (_17351.z * 2798796415u)) * 1597334677u;
                uint3 _17379 = uint3(int3(_17161 + float3(1.0, 0.0, 1.0)));
                uint _17392 = (((_17379.x * 1597334677u) ^ (_17379.y * 3812015801u)) ^ (_17379.z * 2798796415u)) * 1597334677u;
                uint3 _17407 = uint3(int3(_17161 + float3(0.0, 1.0, 1.0)));
                uint _17420 = (((_17407.x * 1597334677u) ^ (_17407.y * 3812015801u)) ^ (_17407.z * 2798796415u)) * 1597334677u;
                uint3 _17435 = uint3(int3(_17161 + float3(1.0)));
                uint _17448 = (((_17435.x * 1597334677u) ^ (_17435.y * 3812015801u)) ^ (_17435.z * 2798796415u)) * 1597334677u;
                float _16813 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17252 ^ (_17252 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17280 ^ (_17280 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17181), mix(float((_17308 ^ (_17308 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17336 ^ (_17336 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17181), _17197), mix(mix(float((_17364 ^ (_17364 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17392 ^ (_17392 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17181), mix(float((_17420 ^ (_17420 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17448 ^ (_17448 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17181), _17197), _17172.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15171);
                float _16822 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_16939 ^ (_16939 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_16967 ^ (_16967 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16868), mix(float((_16995 ^ (_16995 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17023 ^ (_17023 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16868), _16884), mix(mix(float((_17051 ^ (_17051 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17079 ^ (_17079 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16868), mix(float((_17107 ^ (_17107 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17135 ^ (_17135 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _16868), _16884), _16859.z)) - 1.0), 24.0) + _16813) * smoothstep(_4479._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15171);
                _41969 = _15321;
                _41967 = 1.0 - _15321;
                _41963 = mix(mix(float3(0.0040000001899898052215576171875), _15799 * (1.0 - ((_4479._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _15733))), float3(smoothstep(_4479._m5.w - 0.02500000037252902984619140625, _4479._m5.w + 0.02500000037252902984619140625, _15733))), mix(_4479._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15171))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_16822 * _4479._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _4479._m6.x)), float3(_15321));
            }
            else
            {
                float2 _17478 = _15169 / float2(fast::max(_15171, 9.9999997473787516355514526367188e-05));
                float3 _17486 = float3(_17478 * 6.0, (_15171 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _17547 = floor(_17486);
                float3 _17550 = _17486 - _17547;
                float3 _17558 = (_17550 * _17550) * (float3(3.0) - (_17550 * 2.0));
                uint3 _17625 = uint3(int3(_17547));
                uint _17638 = (((_17625.x * 1597334677u) ^ (_17625.y * 3812015801u)) ^ (_17625.z * 2798796415u)) * 1597334677u;
                uint3 _17653 = uint3(int3(_17547 + float3(1.0, 0.0, 0.0)));
                uint _17666 = (((_17653.x * 1597334677u) ^ (_17653.y * 3812015801u)) ^ (_17653.z * 2798796415u)) * 1597334677u;
                float _17567 = _17558.x;
                uint3 _17681 = uint3(int3(_17547 + float3(0.0, 1.0, 0.0)));
                uint _17694 = (((_17681.x * 1597334677u) ^ (_17681.y * 3812015801u)) ^ (_17681.z * 2798796415u)) * 1597334677u;
                uint3 _17709 = uint3(int3(_17547 + float3(1.0, 1.0, 0.0)));
                uint _17722 = (((_17709.x * 1597334677u) ^ (_17709.y * 3812015801u)) ^ (_17709.z * 2798796415u)) * 1597334677u;
                float _17583 = _17558.y;
                uint3 _17737 = uint3(int3(_17547 + float3(0.0, 0.0, 1.0)));
                uint _17750 = (((_17737.x * 1597334677u) ^ (_17737.y * 3812015801u)) ^ (_17737.z * 2798796415u)) * 1597334677u;
                uint3 _17765 = uint3(int3(_17547 + float3(1.0, 0.0, 1.0)));
                uint _17778 = (((_17765.x * 1597334677u) ^ (_17765.y * 3812015801u)) ^ (_17765.z * 2798796415u)) * 1597334677u;
                uint3 _17793 = uint3(int3(_17547 + float3(0.0, 1.0, 1.0)));
                uint _17806 = (((_17793.x * 1597334677u) ^ (_17793.y * 3812015801u)) ^ (_17793.z * 2798796415u)) * 1597334677u;
                uint3 _17821 = uint3(int3(_17547 + float3(1.0)));
                uint _17834 = (((_17821.x * 1597334677u) ^ (_17821.y * 3812015801u)) ^ (_17821.z * 2798796415u)) * 1597334677u;
                float3 _17495 = float3(_17478 * 15.0, (_15171 * 5.0) + 9.30000019073486328125);
                float3 _17860 = floor(_17495);
                float3 _17863 = _17495 - _17860;
                float3 _17871 = (_17863 * _17863) * (float3(3.0) - (_17863 * 2.0));
                uint3 _17938 = uint3(int3(_17860));
                uint _17951 = (((_17938.x * 1597334677u) ^ (_17938.y * 3812015801u)) ^ (_17938.z * 2798796415u)) * 1597334677u;
                uint3 _17966 = uint3(int3(_17860 + float3(1.0, 0.0, 0.0)));
                uint _17979 = (((_17966.x * 1597334677u) ^ (_17966.y * 3812015801u)) ^ (_17966.z * 2798796415u)) * 1597334677u;
                float _17880 = _17871.x;
                uint3 _17994 = uint3(int3(_17860 + float3(0.0, 1.0, 0.0)));
                uint _18007 = (((_17994.x * 1597334677u) ^ (_17994.y * 3812015801u)) ^ (_17994.z * 2798796415u)) * 1597334677u;
                uint3 _18022 = uint3(int3(_17860 + float3(1.0, 1.0, 0.0)));
                uint _18035 = (((_18022.x * 1597334677u) ^ (_18022.y * 3812015801u)) ^ (_18022.z * 2798796415u)) * 1597334677u;
                float _17896 = _17871.y;
                uint3 _18050 = uint3(int3(_17860 + float3(0.0, 0.0, 1.0)));
                uint _18063 = (((_18050.x * 1597334677u) ^ (_18050.y * 3812015801u)) ^ (_18050.z * 2798796415u)) * 1597334677u;
                uint3 _18078 = uint3(int3(_17860 + float3(1.0, 0.0, 1.0)));
                uint _18091 = (((_18078.x * 1597334677u) ^ (_18078.y * 3812015801u)) ^ (_18078.z * 2798796415u)) * 1597334677u;
                uint3 _18106 = uint3(int3(_17860 + float3(0.0, 1.0, 1.0)));
                uint _18119 = (((_18106.x * 1597334677u) ^ (_18106.y * 3812015801u)) ^ (_18106.z * 2798796415u)) * 1597334677u;
                uint3 _18134 = uint3(int3(_17860 + float3(1.0)));
                uint _18147 = (((_18134.x * 1597334677u) ^ (_18134.y * 3812015801u)) ^ (_18134.z * 2798796415u)) * 1597334677u;
                float _17512 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_17951 ^ (_17951 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17979 ^ (_17979 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17880), mix(float((_18007 ^ (_18007 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18035 ^ (_18035 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17880), _17896), mix(mix(float((_18063 ^ (_18063 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18091 ^ (_18091 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17880), mix(float((_18119 ^ (_18119 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_18147 ^ (_18147 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17880), _17896), _17871.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _15171);
                float _17521 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_17638 ^ (_17638 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17666 ^ (_17666 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17567), mix(float((_17694 ^ (_17694 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17722 ^ (_17722 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17567), _17583), mix(mix(float((_17750 ^ (_17750 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17778 ^ (_17778 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17567), mix(float((_17806 ^ (_17806 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_17834 ^ (_17834 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _17567), _17583), _17558.z)) - 1.0), 24.0) + _17512) * smoothstep(_4479._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _15171);
                _41969 = 1.0;
                _41967 = 0.0;
                _41963 = mix(_4479._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _15171))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_17521 * _4479._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_4479._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_4479._m4.w, _4479._m4.w + 0.070000000298023223876953125, _15171))));
            }
            float _15381 = _15169.y;
            float _15396 = _15177 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_15169.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _15381)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_15381))));
            float _15398 = mix(1.0, _15396, 0.60000002384185791015625);
            float _15401 = dot(_7115, _7097);
            float3 _15435 = mix(_7115, _41958, float3(_41967));
            float3 _15439 = reflect(-_7104, _7115);
            bool _18172 = _458._m29.x > 0.5;
            float3 _41987;
            float3 _41997;
            if (_18172)
            {
                float _18259 = _15435.x;
                float _18264 = _15435.z;
                float _18266 = (_458._m29.z * _18259) - (_458._m29.w * _18264);
                float _18268 = _15435.y;
                float _18279 = (_458._m29.w * _18259) + (_458._m29.z * _18264);
                float _18297 = 1.09254801273345947265625 * _18266;
                spvUnsafeArray<float, 9> _37451 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _18268, 0.48860299587249755859375 * _18279, 0.48860299587249755859375 * _18266, _18297 * _18268, (1.09254801273345947265625 * _18268) * _18279, 0.3153919875621795654296875 * (((3.0 * _18279) * _18279) - 1.0), _18297 * _18279, 0.546274006366729736328125 * ((_18266 * _18266) - (_18268 * _18268)) });
                spvUnsafeArray<float, 9> _18211 = _37451;
                float3 _41972;
                _41972 = float3(0.0);
                for (int _41971 = 0; _41971 < 9; )
                {
                    _41972 += (_3203.read(uint2((int2(496, 256) + int2(_41971, 0))), 0).xyz * _18211[_41971]);
                    _41971++;
                    continue;
                }
                float _18392 = _15439.x;
                float _18397 = _15439.z;
                float2 _18429 = float2((precise::atan2((_458._m29.z * _18392) - (_458._m29.w * _18397), -((_458._m29.w * _18392) + (_458._m29.z * _18397))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15439.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _18450 = (_18429 * float2(512.0, 256.0)) - float2(0.5);
                float2 _18452 = floor(_18450);
                float2 _18455 = _18450 - _18452;
                int _18458 = int(_18452.x);
                int _18461 = int(_18452.y);
                int _41973;
                if (_18458 < 0)
                {
                    _41973 = _18458 + 512;
                }
                else
                {
                    _41973 = _18458;
                }
                int _41974;
                if (_41973 >= 512)
                {
                    _41974 = _41973 - 512;
                }
                else
                {
                    _41974 = _41973;
                }
                int _18481 = _41974 + 1;
                int _43815 = (_18481 == 512) ? 0 : _18481;
                int _18496 = min((_18461 + 1), 255);
                int _18498 = max(_18461, 0);
                float3 _18551 = float3(_18455.x);
                float2 _18583 = (_18429 * float2(256.0, 128.0)) - float2(0.5);
                float2 _18585 = floor(_18583);
                float2 _18588 = _18583 - _18585;
                int _18591 = int(_18585.x);
                int _18594 = int(_18585.y);
                int _41980;
                if (_18591 < 0)
                {
                    _41980 = _18591 + 256;
                }
                else
                {
                    _41980 = _18591;
                }
                int _41981;
                if (_41980 >= 256)
                {
                    _41981 = _41980 - 256;
                }
                else
                {
                    _41981 = _41980;
                }
                int _18614 = _41981 + 1;
                int _43816 = (_18614 == 256) ? 0 : _18614;
                int _18629 = min((_18594 + 1), 127);
                int _18631 = max(_18594, 0);
                float3 _18684 = float3(_18588.x);
                _41997 = mix(mix(mix(_3203.read(uint2(int2(_41974, _18498)), 0).xyz, _3203.read(uint2(int2(_43815, _18498)), 0).xyz, _18551), mix(_3203.read(uint2(int2(_41974, _18496)), 0).xyz, _3203.read(uint2(int2(_43815, _18496)), 0).xyz, _18551), float3(_18455.y)), mix(mix(_3203.read(uint2((int2(0, 256) + int2(_41981, _18631))), 0).xyz, _3203.read(uint2((int2(0, 256) + int2(_43816, _18631))), 0).xyz, _18684), mix(_3203.read(uint2((int2(0, 256) + int2(_41981, _18629))), 0).xyz, _3203.read(uint2((int2(0, 256) + int2(_43816, _18629))), 0).xyz, _18684), float3(_18588.y)), float3(0.3499999940395355224609375)) * _458._m29.y;
                _41987 = fast::max(_41972, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _18712 = mix(_458._m9.xyz, _458._m8.xyz, float3((_15435.y * 0.5) + 0.5)) * _458._m8.w;
                _41997 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_15439.y * 0.5) + 0.5)) * _458._m8.w, _18712, float3(0.070000000298023223876953125));
                _41987 = _18712;
            }
            float3 _42088;
            if (_458._m34.y > 0.5)
            {
                int _18849 = int(_458._m34.y);
                int _18852 = int(_458._m34.x);
                float3 _41995;
                _41995 = _41987;
                float3 _43545;
                for (int _41994 = 0; _41994 < _18849; _41995 = _43545, _41994++)
                {
                    int _18864 = 8 * (_18852 + _41994);
                    float4 _19073 = as_type<float4>(_1954._m0[_18864 + 3]);
                    float4 _19117 = as_type<float4>(_1954._m0[_18864]);
                    float4 _19123 = as_type<float4>(_1954._m0[_18864 + 1]);
                    float4 _19129 = as_type<float4>(_1954._m0[_18864 + 2]);
                    float3 _19091 = _19117.xyz;
                    float _19095 = _19117.w;
                    float3 _19098 = _19123.xyz;
                    float _19102 = _19123.w;
                    float3 _19105 = _19129.xyz;
                    float _19109 = _19129.w;
                    float3 _19111 = float3(dot(_19091, in.m_4236) + _19095, dot(_19098, in.m_4236) + _19102, dot(_19105, in.m_4236) + _19109);
                    float3 _18873 = _19073.xyz;
                    float _18875 = _19073.w;
                    float _42279;
                    do
                    {
                        float3 _19141 = _18873 - abs(_19111);
                        float _19149 = fast::min(_19141.x, fast::min(_19141.y, _19141.z));
                        if (_19149 <= 0.0)
                        {
                            _42279 = 0.0;
                            break;
                        }
                        if (_18875 <= 0.0)
                        {
                            _42279 = 1.0;
                            break;
                        }
                        float _19161 = fast::min(_19149 / _18875, 1.0);
                        _42279 = (_19161 * _19161) * (3.0 - (2.0 * _19161));
                        break;
                    } while(false);
                    if (_42279 <= 0.0)
                    {
                        _43545 = _41995;
                        continue;
                    }
                    float3 _18884 = as_type<float4>(_1954._m0[_18864 + 4]).xyz;
                    float4 _19182 = as_type<float4>(_1954._m0[_18864 + 5]);
                    int _19188 = int(((device uint*)&_1954._m0[_18864 + 6])[0u]);
                    float _19198 = dot(_19091, _15435);
                    float _19204 = dot(_19098, _15435);
                    float _19210 = dot(_19105, _15435);
                    float3 _19211 = float3(_19198, _19204, _19210);
                    float3 _18904 = (in.m_4236 + (_15435 * _19182.x)) + (_7104 * _19182.y);
                    float3 _18923 = fast::clamp((((float3(dot(_19091, _18904) + _19095, dot(_19098, _18904) + _19102, dot(_19105, _18904) + _19109) + _18873) / fast::max(_18873 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _18884) - float3(0.5), float3(0.0), _18884 - float3(1.0));
                    int3 _18925 = int3(_18884);
                    int3 _18932 = min(int3(_18923), max((_18925 - int3(2)), int3(0)));
                    float3 _18936 = _18923 - float3(_18932);
                    float _19291 = 0.48860299587249755859375 * _19204;
                    float _19294 = 0.48860299587249755859375 * _19210;
                    float _19297 = 0.48860299587249755859375 * _19198;
                    float _19302 = 1.09254801273345947265625 * _19198;
                    float _19305 = _19302 * _19204;
                    float _19311 = (1.09254801273345947265625 * _19204) * _19210;
                    float _19319 = 0.3153919875621795654296875 * (((3.0 * _19210) * _19210) - 1.0);
                    float _19325 = _19302 * _19210;
                    float _19339 = 0.546274006366729736328125 * ((_19198 * _19198) - (_19204 * _19204));
                    int3 _19358 = _18925 - int3(1);
                    int3 _19359 = min(_18932, _19358);
                    int _19364 = _18925.x;
                    int _19368 = _18925.y;
                    int _19376 = _19188 + ((_19359.x + (_19364 * (_19359.y + (_19368 * _19359.z)))) * 4);
                    float3 _19379 = float3(1.0) - _18936;
                    float3 _19397 = (((((float3(_19359) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _19407 = dot(_19397 * rsqrt(fast::max(dot(_19397, _19397), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    float _19410 = _19379.x;
                    float _19412 = _19379.y;
                    float _19413 = _19410 * _19412;
                    float _19415 = _19379.z;
                    int _19439 = _19376 + 3;
                    float _19425 = ((_19413 * _19415) * ((0.25 * (_19407 * _19407)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_19439])[1u])).y > 0.5);
                    int _19469 = _19376 + 1;
                    int _19473 = _19376 + 2;
                    float2 _19485 = float2(as_type<half2>(_1954._m0[_19376].y));
                    float2 _19494 = float2(as_type<half2>(_1954._m0[_19469].x));
                    float2 _19503 = float2(as_type<half2>(_1954._m0[_19469].w));
                    float2 _19512 = float2(as_type<half2>(_1954._m0[_19473].z));
                    float3 _19600 = (((((((float3(float2(as_type<half2>(_1954._m0[_19376].x)), _19485.x) * 0.2820949852466583251953125) + (float3(_19485.y, float2(as_type<half2>(_1954._m0[_19376].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_19376].w)), _19494.x) * _19294)) + (float3(_19494.y, float2(as_type<half2>(_1954._m0[_19469].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_19469].z)), _19503.x) * _19305)) + (float3(_19503.y, float2(as_type<half2>(_1954._m0[_19473].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_19473].y)), _19512.x) * _19319)) + (float3(_19512.y, float2(as_type<half2>(_1954._m0[_19473].w))) * _19325);
                    int3 _19628 = min((_18932 + int3(1, 0, 0)), _19358);
                    int _19645 = _19188 + ((_19628.x + (_19364 * (_19628.y + (_19368 * _19628.z)))) * 4);
                    float3 _19666 = (((((float3(_19628) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _19676 = dot(_19666 * rsqrt(fast::max(dot(_19666, _19666), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    float _19679 = _18936.x;
                    float _19682 = _19679 * _19412;
                    int _19708 = _19645 + 3;
                    float _19694 = ((_19682 * _19415) * ((0.25 * (_19676 * _19676)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_19708])[1u])).y > 0.5);
                    int _19738 = _19645 + 1;
                    int _19742 = _19645 + 2;
                    float2 _19754 = float2(as_type<half2>(_1954._m0[_19645].y));
                    float2 _19763 = float2(as_type<half2>(_1954._m0[_19738].x));
                    float2 _19772 = float2(as_type<half2>(_1954._m0[_19738].w));
                    float2 _19781 = float2(as_type<half2>(_1954._m0[_19742].z));
                    float3 _19869 = (((((((float3(float2(as_type<half2>(_1954._m0[_19645].x)), _19754.x) * 0.2820949852466583251953125) + (float3(_19754.y, float2(as_type<half2>(_1954._m0[_19645].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_19645].w)), _19763.x) * _19294)) + (float3(_19763.y, float2(as_type<half2>(_1954._m0[_19738].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_19738].z)), _19772.x) * _19305)) + (float3(_19772.y, float2(as_type<half2>(_1954._m0[_19742].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_19742].y)), _19781.x) * _19319)) + (float3(_19781.y, float2(as_type<half2>(_1954._m0[_19742].w))) * _19325);
                    int3 _19897 = min((_18932 + int3(0, 1, 0)), _19358);
                    int _19914 = _19188 + ((_19897.x + (_19364 * (_19897.y + (_19368 * _19897.z)))) * 4);
                    float3 _19935 = (((((float3(_19897) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _19945 = dot(_19935 * rsqrt(fast::max(dot(_19935, _19935), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    float _19950 = _18936.y;
                    float _19951 = _19410 * _19950;
                    int _19977 = _19914 + 3;
                    float _19963 = ((_19951 * _19415) * ((0.25 * (_19945 * _19945)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_19977])[1u])).y > 0.5);
                    int _20007 = _19914 + 1;
                    int _20011 = _19914 + 2;
                    float2 _20023 = float2(as_type<half2>(_1954._m0[_19914].y));
                    float2 _20032 = float2(as_type<half2>(_1954._m0[_20007].x));
                    float2 _20041 = float2(as_type<half2>(_1954._m0[_20007].w));
                    float2 _20050 = float2(as_type<half2>(_1954._m0[_20011].z));
                    float3 _20138 = (((((((float3(float2(as_type<half2>(_1954._m0[_19914].x)), _20023.x) * 0.2820949852466583251953125) + (float3(_20023.y, float2(as_type<half2>(_1954._m0[_19914].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_19914].w)), _20032.x) * _19294)) + (float3(_20032.y, float2(as_type<half2>(_1954._m0[_20007].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_20007].z)), _20041.x) * _19305)) + (float3(_20041.y, float2(as_type<half2>(_1954._m0[_20011].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_20011].y)), _20050.x) * _19319)) + (float3(_20050.y, float2(as_type<half2>(_1954._m0[_20011].w))) * _19325);
                    int3 _20166 = min((_18932 + int3(1, 1, 0)), _19358);
                    int _20183 = _19188 + ((_20166.x + (_19364 * (_20166.y + (_19368 * _20166.z)))) * 4);
                    float3 _20204 = (((((float3(_20166) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _20214 = dot(_20204 * rsqrt(fast::max(dot(_20204, _20204), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    float _20220 = _19679 * _19950;
                    int _20246 = _20183 + 3;
                    float _20232 = ((_20220 * _19415) * ((0.25 * (_20214 * _20214)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_20246])[1u])).y > 0.5);
                    int _20276 = _20183 + 1;
                    int _20280 = _20183 + 2;
                    float2 _20292 = float2(as_type<half2>(_1954._m0[_20183].y));
                    float2 _20301 = float2(as_type<half2>(_1954._m0[_20276].x));
                    float2 _20310 = float2(as_type<half2>(_1954._m0[_20276].w));
                    float2 _20319 = float2(as_type<half2>(_1954._m0[_20280].z));
                    float3 _20407 = (((((((float3(float2(as_type<half2>(_1954._m0[_20183].x)), _20292.x) * 0.2820949852466583251953125) + (float3(_20292.y, float2(as_type<half2>(_1954._m0[_20183].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_20183].w)), _20301.x) * _19294)) + (float3(_20301.y, float2(as_type<half2>(_1954._m0[_20276].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_20276].z)), _20310.x) * _19305)) + (float3(_20310.y, float2(as_type<half2>(_1954._m0[_20280].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_20280].y)), _20319.x) * _19319)) + (float3(_20319.y, float2(as_type<half2>(_1954._m0[_20280].w))) * _19325);
                    int3 _20435 = min((_18932 + int3(0, 0, 1)), _19358);
                    int _20452 = _19188 + ((_20435.x + (_19364 * (_20435.y + (_19368 * _20435.z)))) * 4);
                    float3 _20473 = (((((float3(_20435) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _20483 = dot(_20473 * rsqrt(fast::max(dot(_20473, _20473), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    float _20491 = _18936.z;
                    int _20515 = _20452 + 3;
                    float _20501 = ((_19413 * _20491) * ((0.25 * (_20483 * _20483)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_20515])[1u])).y > 0.5);
                    int _20545 = _20452 + 1;
                    int _20549 = _20452 + 2;
                    float2 _20561 = float2(as_type<half2>(_1954._m0[_20452].y));
                    float2 _20570 = float2(as_type<half2>(_1954._m0[_20545].x));
                    float2 _20579 = float2(as_type<half2>(_1954._m0[_20545].w));
                    float2 _20588 = float2(as_type<half2>(_1954._m0[_20549].z));
                    float3 _20676 = (((((((float3(float2(as_type<half2>(_1954._m0[_20452].x)), _20561.x) * 0.2820949852466583251953125) + (float3(_20561.y, float2(as_type<half2>(_1954._m0[_20452].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_20452].w)), _20570.x) * _19294)) + (float3(_20570.y, float2(as_type<half2>(_1954._m0[_20545].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_20545].z)), _20579.x) * _19305)) + (float3(_20579.y, float2(as_type<half2>(_1954._m0[_20549].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_20549].y)), _20588.x) * _19319)) + (float3(_20588.y, float2(as_type<half2>(_1954._m0[_20549].w))) * _19325);
                    float4 _19003 = (((float4((_19600 + (float3(float2(as_type<half2>(_1954._m0[_19439].x)), float2(as_type<half2>(_1954._m0[_19439].y)).x) * _19339)) * _19425, _19425) + float4((_19869 + (float3(float2(as_type<half2>(_1954._m0[_19708].x)), float2(as_type<half2>(_1954._m0[_19708].y)).x) * _19339)) * _19694, _19694)) + float4((_20138 + (float3(float2(as_type<half2>(_1954._m0[_19977].x)), float2(as_type<half2>(_1954._m0[_19977].y)).x) * _19339)) * _19963, _19963)) + float4((_20407 + (float3(float2(as_type<half2>(_1954._m0[_20246].x)), float2(as_type<half2>(_1954._m0[_20246].y)).x) * _19339)) * _20232, _20232)) + float4((_20676 + (float3(float2(as_type<half2>(_1954._m0[_20515].x)), float2(as_type<half2>(_1954._m0[_20515].y)).x) * _19339)) * _20501, _20501);
                    int3 _20704 = min((_18932 + int3(1, 0, 1)), _19358);
                    int _20721 = _19188 + ((_20704.x + (_19364 * (_20704.y + (_19368 * _20704.z)))) * 4);
                    float3 _20742 = (((((float3(_20704) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _20752 = dot(_20742 * rsqrt(fast::max(dot(_20742, _20742), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    int _20784 = _20721 + 3;
                    float _20770 = ((_19682 * _20491) * ((0.25 * (_20752 * _20752)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_20784])[1u])).y > 0.5);
                    int _20814 = _20721 + 1;
                    int _20818 = _20721 + 2;
                    float2 _20830 = float2(as_type<half2>(_1954._m0[_20721].y));
                    float2 _20839 = float2(as_type<half2>(_1954._m0[_20814].x));
                    float2 _20848 = float2(as_type<half2>(_1954._m0[_20814].w));
                    float2 _20857 = float2(as_type<half2>(_1954._m0[_20818].z));
                    float3 _20945 = (((((((float3(float2(as_type<half2>(_1954._m0[_20721].x)), _20830.x) * 0.2820949852466583251953125) + (float3(_20830.y, float2(as_type<half2>(_1954._m0[_20721].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_20721].w)), _20839.x) * _19294)) + (float3(_20839.y, float2(as_type<half2>(_1954._m0[_20814].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_20814].z)), _20848.x) * _19305)) + (float3(_20848.y, float2(as_type<half2>(_1954._m0[_20818].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_20818].y)), _20857.x) * _19319)) + (float3(_20857.y, float2(as_type<half2>(_1954._m0[_20818].w))) * _19325);
                    int3 _20973 = min((_18932 + int3(0, 1, 1)), _19358);
                    int _20990 = _19188 + ((_20973.x + (_19364 * (_20973.y + (_19368 * _20973.z)))) * 4);
                    float3 _21011 = (((((float3(_20973) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _21021 = dot(_21011 * rsqrt(fast::max(dot(_21011, _21011), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    int _21053 = _20990 + 3;
                    float _21039 = ((_19951 * _20491) * ((0.25 * (_21021 * _21021)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_21053])[1u])).y > 0.5);
                    int _21083 = _20990 + 1;
                    int _21087 = _20990 + 2;
                    float2 _21099 = float2(as_type<half2>(_1954._m0[_20990].y));
                    float2 _21108 = float2(as_type<half2>(_1954._m0[_21083].x));
                    float2 _21117 = float2(as_type<half2>(_1954._m0[_21083].w));
                    float2 _21126 = float2(as_type<half2>(_1954._m0[_21087].z));
                    float3 _21214 = (((((((float3(float2(as_type<half2>(_1954._m0[_20990].x)), _21099.x) * 0.2820949852466583251953125) + (float3(_21099.y, float2(as_type<half2>(_1954._m0[_20990].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_20990].w)), _21108.x) * _19294)) + (float3(_21108.y, float2(as_type<half2>(_1954._m0[_21083].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_21083].z)), _21117.x) * _19305)) + (float3(_21117.y, float2(as_type<half2>(_1954._m0[_21087].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_21087].y)), _21126.x) * _19319)) + (float3(_21126.y, float2(as_type<half2>(_1954._m0[_21087].w))) * _19325);
                    int3 _21242 = min((_18932 + int3(1)), _19358);
                    int _21259 = _19188 + ((_21242.x + (_19364 * (_21242.y + (_19368 * _21242.z)))) * 4);
                    float3 _21280 = (((((float3(_21242) + float3(0.5)) / _18884) * _18873) * 2.0) - _18873) - _19111;
                    float _21290 = dot(_21280 * rsqrt(fast::max(dot(_21280, _21280), 1.0000000133514319600180897396058e-10)), _19211) + 1.0;
                    int _21322 = _21259 + 3;
                    float _21308 = ((_20220 * _20491) * ((0.25 * (_21290 * _21290)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_21322])[1u])).y > 0.5);
                    int _21352 = _21259 + 1;
                    int _21356 = _21259 + 2;
                    float2 _21368 = float2(as_type<half2>(_1954._m0[_21259].y));
                    float2 _21377 = float2(as_type<half2>(_1954._m0[_21352].x));
                    float2 _21386 = float2(as_type<half2>(_1954._m0[_21352].w));
                    float2 _21395 = float2(as_type<half2>(_1954._m0[_21356].z));
                    float3 _21483 = (((((((float3(float2(as_type<half2>(_1954._m0[_21259].x)), _21368.x) * 0.2820949852466583251953125) + (float3(_21368.y, float2(as_type<half2>(_1954._m0[_21259].z))) * _19291)) + (float3(float2(as_type<half2>(_1954._m0[_21259].w)), _21377.x) * _19294)) + (float3(_21377.y, float2(as_type<half2>(_1954._m0[_21352].y))) * _19297)) + (float3(float2(as_type<half2>(_1954._m0[_21352].z)), _21386.x) * _19305)) + (float3(_21386.y, float2(as_type<half2>(_1954._m0[_21356].x))) * _19311)) + (float3(float2(as_type<half2>(_1954._m0[_21356].y)), _21395.x) * _19319)) + (float3(_21395.y, float2(as_type<half2>(_1954._m0[_21356].w))) * _19325);
                    float4 _19042 = ((_19003 + float4((_20945 + (float3(float2(as_type<half2>(_1954._m0[_20784].x)), float2(as_type<half2>(_1954._m0[_20784].y)).x) * _19339)) * _20770, _20770)) + float4((_21214 + (float3(float2(as_type<half2>(_1954._m0[_21053].x)), float2(as_type<half2>(_1954._m0[_21053].y)).x) * _19339)) * _21039, _21039)) + float4((_21483 + (float3(float2(as_type<half2>(_1954._m0[_21322].x)), float2(as_type<half2>(_1954._m0[_21322].y)).x) * _19339)) * _21308, _21308);
                    float _19046 = _19042.w;
                    float3 _43546;
                    if (_19046 > 9.9999997473787516355514526367188e-06)
                    {
                        _43546 = mix(_41995, (fast::max(_19042.xyz, float3(0.0)) / float3(_19046)) * _19182.z, float3(_42279));
                    }
                    else
                    {
                        _43546 = _41995;
                    }
                    _43545 = _43546;
                }
                _42088 = _41995;
            }
            else
            {
                _42088 = _41987;
            }
            float3 _42109;
            if (_458._m34.x > 0.5)
            {
                int _21531 = int(_458._m34.x);
                float _42000;
                float3 _42066;
                _42066 = float3(0.0);
                _42000 = 0.0;
                float _43550;
                float3 _43551;
                for (int _41999 = 0; _41999 < _21531; _42066 = _43551, _42000 = _43550, _41999++)
                {
                    if (_42000 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _21543 = _41999 * 8;
                    float4 _21658 = as_type<float4>(_1954._m0[_21543]);
                    float4 _21664 = as_type<float4>(_1954._m0[_21543 + 1]);
                    float4 _21670 = as_type<float4>(_1954._m0[_21543 + 2]);
                    float3 _21632 = _21658.xyz;
                    float3 _21639 = _21664.xyz;
                    float3 _21646 = _21670.xyz;
                    float3 _21652 = float3(dot(_21632, in.m_4236) + _21658.w, dot(_21639, in.m_4236) + _21664.w, dot(_21646, in.m_4236) + _21670.w);
                    float4 _21676 = as_type<float4>(_1954._m0[_21543 + 3]);
                    float _21554 = _21676.w;
                    float _42001;
                    do
                    {
                        float3 _21688 = _21676.xyz - abs(_21652);
                        float _21696 = fast::min(_21688.x, fast::min(_21688.y, _21688.z));
                        if (_21696 <= 0.0)
                        {
                            _42001 = 0.0;
                            break;
                        }
                        if (_21554 <= 0.0)
                        {
                            _42001 = 1.0;
                            break;
                        }
                        float _21708 = fast::min(_21696 / _21554, 1.0);
                        _42001 = (_21708 * _21708) * (3.0 - (2.0 * _21708));
                        break;
                    } while(false);
                    if (_42001 <= 0.0)
                    {
                        _43551 = _42066;
                        _43550 = _42000;
                        continue;
                    }
                    float4 _21723 = as_type<float4>(_1954._m0[_21543 + 4]);
                    float4 _21729 = as_type<float4>(_1954._m0[_21543 + 5]);
                    float3 _21752 = float3(dot(_21632, _15439), dot(_21639, _15439), dot(_21646, _15439));
                    float3 _42003;
                    if (_21723.w > 0.5)
                    {
                        float3 _21576 = _21723.xyz;
                        float3 _21782 = -_21576;
                        float3 _21784 = fast::clamp(_21652, _21782, _21576);
                        float3 _21794 = step(float3(9.9999999747524270787835121154785e-07), abs(_21752));
                        float3 _21804 = mix(float3(1000000015047466219876688855040.0), (mix(_21782, _21576, step(float3(0.0), _21752)) - _21784) / mix(float3(9.9999999747524270787835121154785e-07), _21752, _21794), _21794);
                        float3 _21820 = (_21784 + (_21752 * fast::max(fast::min(_21804.x, fast::min(_21804.y, _21804.z)), 0.0))) - _21729.xyz;
                        float3 _42002;
                        if (dot(_21820, _21820) > 9.9999999600419720025001879548654e-13)
                        {
                            _42002 = fast::normalize(_21820);
                        }
                        else
                        {
                            _42002 = _21752;
                        }
                        _42003 = _42002;
                    }
                    else
                    {
                        _42003 = _21752;
                    }
                    int _21837 = int(((device uint*)&_1954._m0[_21543 + 6])[0u]);
                    float2 _21887 = float2((precise::atan2(_42003.x, -_42003.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_42003.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float2 _21934 = (_21887 * float2(256.0, 128.0)) - float2(0.5);
                    float2 _21936 = floor(_21934);
                    float2 _21939 = _21934 - _21936;
                    int _21942 = int(_21936.x);
                    int _21945 = int(_21936.y);
                    int _42004;
                    if (_21942 < 0)
                    {
                        _42004 = _21942 + 256;
                    }
                    else
                    {
                        _42004 = _21942;
                    }
                    int _42005;
                    if (_42004 >= 256)
                    {
                        _42005 = _42004 - 256;
                    }
                    else
                    {
                        _42005 = _42004;
                    }
                    int _21965 = _42005 + 1;
                    int _43817 = (_21965 == 256) ? 0 : _21965;
                    int _22033 = _21837 + (max(_21945, 0) * 256);
                    int _22035 = _22033 + _42005;
                    int _22037 = _22035 >> 1;
                    uint2 _42011;
                    if ((_22035 & 1) == 0)
                    {
                        _42011 = _1954._m0[_22037].xy;
                    }
                    else
                    {
                        _42011 = _1954._m0[_22037].zw;
                    }
                    int _22073 = _22033 + _43817;
                    int _22075 = _22073 >> 1;
                    uint2 _42013;
                    if ((_22073 & 1) == 0)
                    {
                        _42013 = _1954._m0[_22075].xy;
                    }
                    else
                    {
                        _42013 = _1954._m0[_22075].zw;
                    }
                    int _22109 = _21837 + (min((_21945 + 1), 127) * 256);
                    int _22111 = _22109 + _42005;
                    int _22113 = _22111 >> 1;
                    uint2 _42016;
                    if ((_22111 & 1) == 0)
                    {
                        _42016 = _1954._m0[_22113].xy;
                    }
                    else
                    {
                        _42016 = _1954._m0[_22113].zw;
                    }
                    int _22149 = _22109 + _43817;
                    int _22151 = _22149 >> 1;
                    uint2 _42017;
                    if ((_22149 & 1) == 0)
                    {
                        _42017 = _1954._m0[_22151].xy;
                    }
                    else
                    {
                        _42017 = _1954._m0[_22151].zw;
                    }
                    float3 _22011 = float3(_21939.x);
                    int _22214 = _21837 + 32768;
                    float2 _22221 = (_21887 * float2(128.0, 64.0)) - float2(0.5);
                    float2 _22223 = floor(_22221);
                    float2 _22226 = _22221 - _22223;
                    int _22229 = int(_22223.x);
                    int _22232 = int(_22223.y);
                    int _42018;
                    if (_22229 < 0)
                    {
                        _42018 = _22229 + 128;
                    }
                    else
                    {
                        _42018 = _22229;
                    }
                    int _42019;
                    if (_42018 >= 128)
                    {
                        _42019 = _42018 - 128;
                    }
                    else
                    {
                        _42019 = _42018;
                    }
                    int _22252 = _42019 + 1;
                    int _43818 = (_22252 == 128) ? 0 : _22252;
                    int _22320 = _22214 + (max(_22232, 0) * 128);
                    int _22322 = _22320 + _42019;
                    int _22324 = _22322 >> 1;
                    uint2 _42025;
                    if ((_22322 & 1) == 0)
                    {
                        _42025 = _1954._m0[_22324].xy;
                    }
                    else
                    {
                        _42025 = _1954._m0[_22324].zw;
                    }
                    int _22360 = _22320 + _43818;
                    int _22362 = _22360 >> 1;
                    uint2 _42027;
                    if ((_22360 & 1) == 0)
                    {
                        _42027 = _1954._m0[_22362].xy;
                    }
                    else
                    {
                        _42027 = _1954._m0[_22362].zw;
                    }
                    int _22396 = _22214 + (min((_22232 + 1), 63) * 128);
                    int _22398 = _22396 + _42019;
                    int _22400 = _22398 >> 1;
                    uint2 _42030;
                    if ((_22398 & 1) == 0)
                    {
                        _42030 = _1954._m0[_22400].xy;
                    }
                    else
                    {
                        _42030 = _1954._m0[_22400].zw;
                    }
                    int _22436 = _22396 + _43818;
                    int _22438 = _22436 >> 1;
                    uint2 _42031;
                    if ((_22436 & 1) == 0)
                    {
                        _42031 = _1954._m0[_22438].xy;
                    }
                    else
                    {
                        _42031 = _1954._m0[_22438].zw;
                    }
                    float3 _22298 = float3(_22226.x);
                    float3 _21592 = mix(mix(mix(float3(float2(as_type<half2>(_42011.x)), float2(as_type<half2>(_42011.y)).x), float3(float2(as_type<half2>(_42013.x)), float2(as_type<half2>(_42013.y)).x), _22011), mix(float3(float2(as_type<half2>(_42016.x)), float2(as_type<half2>(_42016.y)).x), float3(float2(as_type<half2>(_42017.x)), float2(as_type<half2>(_42017.y)).x), _22011), float3(_21939.y)), mix(mix(float3(float2(as_type<half2>(_42025.x)), float2(as_type<half2>(_42025.y)).x), float3(float2(as_type<half2>(_42027.x)), float2(as_type<half2>(_42027.y)).x), _22298), mix(float3(float2(as_type<half2>(_42030.x)), float2(as_type<half2>(_42030.y)).x), float3(float2(as_type<half2>(_42031.x)), float2(as_type<half2>(_42031.y)).x), _22298), float3(_22226.y)), float3(0.3499999940395355224609375)) * _21729.w;
                    float _21596 = _42001 * (1.0 - _42000);
                    _43551 = _42066 + (_21592 * _21596);
                    _43550 = _42000 + _21596;
                }
                _42109 = _42066 + (_41997 * (1.0 - _42000));
            }
            else
            {
                _42109 = _41997;
            }
            float3 _15451 = (((float3((fast::max((dot(_41958, _7097) * 0.64999997615814208984375) + (_15401 * 0.3499999940395355224609375), 0.0) * _41967) + (fast::max((_15401 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41969)) * _7159) * _41169) * _15398) + ((_42088 * _41184) * _15396);
            float _15455 = fast::max(dot(_7115, _7104), 9.9999997473787516355514526367188e-05);
            float _15461 = fast::clamp(_15401, 0.0, 1.0);
            float _15474 = fast::clamp(dot(_7115, _7109), 0.0, 1.0);
            float _22487 = ((_15474 * _15474) * (-0.999975979328155517578125)) + 1.0;
            float _22511 = sqrt(((_15455 * _15455) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _15492 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7104, _7109), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22487) * _22487) * fast::max((_15461 * _22511) + (_15455 * sqrt(((_15461 * _15461) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15461) * _7159) * _41169) * _15398;
            float3 _42144;
            float3 _42181;
            if (_458._m13.w > 0.5)
            {
                float2 _22556 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _22584 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4236) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _22556.y) * _458._m13.x) + _22556.x);
                uint _22586 = _22584 >> uint(2);
                uint _22588 = _22584 & 3u;
                uint _22592 = _4364._m0[_22586][_22588] & 65535u;
                uint _22594 = _4364._m0[_22586][_22588] >> uint(16);
                float3 _42145;
                float3 _42182;
                _42182 = _15451;
                _42145 = _15492;
                for (uint _42141 = _22592; _42141 < (_22592 + _22594); )
                {
                    uint _22600 = _42141 / 3u;
                    uint _22613 = (_4385._m0[_22600 >> uint(2)][_22600 & 3u] >> ((_42141 - (_22600 * 3u)) * 10u)) & 1023u;
                    float3 _22630 = _4229._m0[_22613].xyz - in.m_4236;
                    float _22633 = dot(_22630, _22630);
                    float _22637 = _22633 * _4229._m0[_22613].w;
                    float _22642 = fast::clamp(1.0 - (_22637 * _22637), 0.0, 1.0);
                    float3 _22647 = _22630 * rsqrt(fast::max(_22633, 9.9999999392252902907785028219223e-09));
                    float _22665 = fast::clamp((dot(-_22647, _4271._m0[_22613].xyz) * _4263._m0[_22613].w) + _4271._m0[_22613].w, 0.0, 1.0);
                    float3 _15518 = (_4263._m0[_22613].xyz * ((((_22642 * _22642) * _22665) * _22665) / fast::max(_22633, 9.9999997473787516355514526367188e-05))) * _15398;
                    float _15522 = dot(_7115, _22647);
                    float3 _15553 = fast::normalize(_22647 + _7104);
                    float _15555 = fast::clamp(_15522, 0.0, 1.0);
                    float _15568 = fast::clamp(dot(_7115, _15553), 0.0, 1.0);
                    float _22704 = ((_15568 * _15568) * (-0.999975979328155517578125)) + 1.0;
                    _42182 += (float3((fast::max((dot(_41958, _22647) * 0.64999997615814208984375) + (_15522 * 0.3499999940395355224609375), 0.0) * _41967) + (fast::max((_15522 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _41969)) * _15518);
                    _42145 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_7104, _15553), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _22704) * _22704) * fast::max((_15555 * _22511) + (_15455 * sqrt(((_15555 * _15555) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _15555) * _15518);
                    _42141++;
                    continue;
                }
                _42181 = _42182;
                _42144 = _42145;
            }
            else
            {
                _42181 = _15451;
                _42144 = _15492;
            }
            float2 _42142;
            if (_18172)
            {
                _42142 = _3304.sample(_3306, (((float2(_15455, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _42142 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _15455)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _15600 = (float3(0.02500000037252902984619140625) * _42142.x) + float3(_42142.y);
            float3 _15608 = _42144 + ((_15600 * _42109) * mix(1.0, _15396, 0.699999988079071044921875));
            _42952 = _15608;
            _42315 = (((_41963 * _41098) * _42181) * (float3(1.0) - _15600)) + _15608;
        }
        else
        {
            float3 _41187;
            do
            {
                if ((_4479._m3.x <= 0.0) || (_4479._m3.y <= 0.0))
                {
                    _41187 = _41116;
                    break;
                }
                float3 _23314 = dfdx(in.m_3650);
                float3 _23316 = dfdy(in.m_3650);
                float _23323 = fast::max(length(_23314), length(_23316)) * _4479._m3.y;
                float _23326 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _23323);
                if (_23326 <= 0.0)
                {
                    _41187 = _41116;
                    break;
                }
                float3 _23334 = in.m_3650 * _4479._m3.y;
                float3 _23445 = floor(_23334);
                float3 _23448 = _23334 - _23445;
                float3 _23456 = (_23448 * _23448) * (float3(3.0) - (_23448 * 2.0));
                uint3 _23655 = uint3(int3(_23445));
                uint _23668 = (((_23655.x * 1597334677u) ^ (_23655.y * 3812015801u)) ^ (_23655.z * 2798796415u)) * 1597334677u;
                float _23675 = float((_23668 ^ (_23668 >> uint(16))) & 65535u);
                float _23676 = _23675 * 1.525902189314365386962890625e-05;
                uint3 _23683 = uint3(int3(_23445 + float3(1.0, 0.0, 0.0)));
                uint _23696 = (((_23683.x * 1597334677u) ^ (_23683.y * 3812015801u)) ^ (_23683.z * 2798796415u)) * 1597334677u;
                float _23704 = float((_23696 ^ (_23696 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23711 = uint3(int3(_23445 + float3(0.0, 1.0, 0.0)));
                uint _23724 = (((_23711.x * 1597334677u) ^ (_23711.y * 3812015801u)) ^ (_23711.z * 2798796415u)) * 1597334677u;
                float _23732 = float((_23724 ^ (_23724 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23739 = uint3(int3(_23445 + float3(1.0, 1.0, 0.0)));
                uint _23752 = (((_23739.x * 1597334677u) ^ (_23739.y * 3812015801u)) ^ (_23739.z * 2798796415u)) * 1597334677u;
                float _23760 = float((_23752 ^ (_23752 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23767 = uint3(int3(_23445 + float3(0.0, 0.0, 1.0)));
                uint _23780 = (((_23767.x * 1597334677u) ^ (_23767.y * 3812015801u)) ^ (_23767.z * 2798796415u)) * 1597334677u;
                float _23788 = float((_23780 ^ (_23780 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23795 = uint3(int3(_23445 + float3(1.0, 0.0, 1.0)));
                uint _23808 = (((_23795.x * 1597334677u) ^ (_23795.y * 3812015801u)) ^ (_23795.z * 2798796415u)) * 1597334677u;
                float _23816 = float((_23808 ^ (_23808 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23823 = uint3(int3(_23445 + float3(0.0, 1.0, 1.0)));
                uint _23836 = (((_23823.x * 1597334677u) ^ (_23823.y * 3812015801u)) ^ (_23823.z * 2798796415u)) * 1597334677u;
                float _23844 = float((_23836 ^ (_23836 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _23851 = uint3(int3(_23445 + float3(1.0)));
                uint _23864 = (((_23851.x * 1597334677u) ^ (_23851.y * 3812015801u)) ^ (_23851.z * 2798796415u)) * 1597334677u;
                float _23488 = _23704 - _23676;
                float _23491 = _23732 - _23676;
                float _23494 = _23788 - _23676;
                float _23497 = _23676 - _23704;
                float _23501 = (_23497 - _23732) + _23760;
                float _23508 = ((_23676 - _23732) - _23788) + _23844;
                float _23515 = (_23497 - _23788) + _23816;
                float _23531 = (((((((_23675 * (-1.525902189314365386962890625e-05)) + _23704) + _23732) - _23760) + _23788) - _23816) - _23844) + (float((_23864 ^ (_23864 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23535 = _23456.x;
                float _23540 = _23456.y;
                float _23545 = _23456.z;
                float _23551 = _23501 * _23535;
                float _23559 = _23508 * _23540;
                float _23567 = _23515 * _23545;
                float _23578 = (_23531 * _23535) * _23540;
                float _23582 = ((((((_23676 + (_23488 * _23535)) + (_23491 * _23540)) + (_23494 * _23545)) + (_23551 * _23540)) + (_23559 * _23545)) + (_23567 * _23535)) + (_23578 * _23545);
                float _23339 = 1.0 - _23582;
                float3 _23351 = (_23334 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _23905 = floor(_23351);
                float3 _23908 = _23351 - _23905;
                float3 _23916 = (_23908 * _23908) * (float3(3.0) - (_23908 * 2.0));
                uint3 _24115 = uint3(int3(_23905));
                uint _24128 = (((_24115.x * 1597334677u) ^ (_24115.y * 3812015801u)) ^ (_24115.z * 2798796415u)) * 1597334677u;
                float _24135 = float((_24128 ^ (_24128 >> uint(16))) & 65535u);
                float _24136 = _24135 * 1.525902189314365386962890625e-05;
                uint3 _24143 = uint3(int3(_23905 + float3(1.0, 0.0, 0.0)));
                uint _24156 = (((_24143.x * 1597334677u) ^ (_24143.y * 3812015801u)) ^ (_24143.z * 2798796415u)) * 1597334677u;
                float _24164 = float((_24156 ^ (_24156 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24171 = uint3(int3(_23905 + float3(0.0, 1.0, 0.0)));
                uint _24184 = (((_24171.x * 1597334677u) ^ (_24171.y * 3812015801u)) ^ (_24171.z * 2798796415u)) * 1597334677u;
                float _24192 = float((_24184 ^ (_24184 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24199 = uint3(int3(_23905 + float3(1.0, 1.0, 0.0)));
                uint _24212 = (((_24199.x * 1597334677u) ^ (_24199.y * 3812015801u)) ^ (_24199.z * 2798796415u)) * 1597334677u;
                float _24220 = float((_24212 ^ (_24212 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24227 = uint3(int3(_23905 + float3(0.0, 0.0, 1.0)));
                uint _24240 = (((_24227.x * 1597334677u) ^ (_24227.y * 3812015801u)) ^ (_24227.z * 2798796415u)) * 1597334677u;
                float _24248 = float((_24240 ^ (_24240 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24255 = uint3(int3(_23905 + float3(1.0, 0.0, 1.0)));
                uint _24268 = (((_24255.x * 1597334677u) ^ (_24255.y * 3812015801u)) ^ (_24255.z * 2798796415u)) * 1597334677u;
                float _24276 = float((_24268 ^ (_24268 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24283 = uint3(int3(_23905 + float3(0.0, 1.0, 1.0)));
                uint _24296 = (((_24283.x * 1597334677u) ^ (_24283.y * 3812015801u)) ^ (_24283.z * 2798796415u)) * 1597334677u;
                float _24304 = float((_24296 ^ (_24296 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _24311 = uint3(int3(_23905 + float3(1.0)));
                uint _24324 = (((_24311.x * 1597334677u) ^ (_24311.y * 3812015801u)) ^ (_24311.z * 2798796415u)) * 1597334677u;
                float _23957 = _24136 - _24164;
                float _23961 = (_23957 - _24192) + _24220;
                float _23968 = ((_24136 - _24192) - _24248) + _24304;
                float _23975 = (_23957 - _24248) + _24276;
                float _23991 = (((((((_24135 * (-1.525902189314365386962890625e-05)) + _24164) + _24192) - _24220) + _24248) - _24276) - _24304) + (float((_24324 ^ (_24324 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _23995 = _23916.x;
                float _24000 = _23916.y;
                float _24005 = _23916.z;
                float3 _23368 = ((float4(_23582, ((_23448 * 6.0) * (float3(1.0) - _23448)) * float3(((_23488 + (_23501 * _23540)) + _23567) + ((_23531 * _23540) * _23545), ((_23491 + (_23508 * _23545)) + _23551) + ((_23531 * _23545) * _23535), ((_23494 + (_23515 * _23535)) + _23559) + _23578)).yzw * (((4.0 * _23339) * _23339) * _23339)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_43790, ((_23908 * 6.0) * (float3(1.0) - _23908)) * float3((((_24164 - _24136) + (_23961 * _24000)) + (_23975 * _24005)) + ((_23991 * _24000) * _24005), (((_24192 - _24136) + (_23968 * _24005)) + (_23961 * _23995)) + ((_23991 * _24005) * _23995), (((_24248 - _24136) + (_23975 * _23995)) + (_23968 * _24000)) + ((_23991 * _23995) * _24000))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _23323 * 2.900000095367431640625)))) * ((0.25 * _4479._m3.x) * _23326);
                float3 _23376 = dfdx(in.m_4236);
                float3 _23378 = dfdy(in.m_4236);
                float3 _23381 = cross(_23378, _41116);
                float _23387 = dot(_23376, _23381);
                float _23389 = abs(_23387);
                if (_23389 < 9.9999996826552253889678874634872e-21)
                {
                    _41187 = _41116;
                    break;
                }
                _41187 = fast::normalize((_41116 * _23389) - (((_23381 * dot(_23368, _23314)) + (cross(_41116, _23376) * dot(_23368, _23316))) * sign(_23387)));
                break;
            } while(false);
            float _22914 = fast::max(dot(_41187, _7104), 9.9999997473787516355514526367188e-05);
            float3 _22922 = mix(float3(0.0280000008642673492431640625), _41098, float3(_41186));
            float3 _22928 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _4479._m0.w, float3(0.0), float3(1.0));
            bool _22931 = _4479._m0.w > 0.0;
            bool _22937;
            if (_22931)
            {
                _22937 = _4479._m1.x > 0.0;
            }
            else
            {
                _22937 = _22931;
            }
            bool _22944 = _22937 && (isunordered(_4479._m1.w, 0.5) || _4479._m1.w <= 0.5);
            float _41188;
            if (_22937)
            {
                _41188 = _4479._m1.y;
            }
            else
            {
                _41188 = 0.0;
            }
            bool _22954 = _41188 > 0.0;
            float _41189;
            if (_22944 || _22954)
            {
                _41189 = fast::clamp(length(fwidth(_7115)) / fast::max(length(fwidth(in.m_4236)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _41189 = 0.0;
            }
            float _22968 = fast::max(_41189, 2.0);
            spvUnsafeArray<float3, 2> _4731;
            spvUnsafeArray<float3, 2> _4738;
            spvUnsafeArray<float3, 2> _4744;
            spvUnsafeArray<float3, 2> _4751;
            if (_22944)
            {
                float3 _24345 = (_4479._m0.xyz * (_4479._m1.x * 0.5)) * _41189;
                for (int _41190 = 0; _41190 < 2; )
                {
                    float3 _24355 = _24345 * ((_41190 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _24358 = _24355 * 1.35562622547149658203125;
                    _4731[_41190] = cos(_24358);
                    _4738[_41190] = sin(_24358);
                    float3 _24368 = _24355 * 2.8569700717926025390625;
                    _4744[_41190] = cos(_24368);
                    _4751[_41190] = sin(_24368);
                    _41190++;
                    continue;
                }
            }
            float3 _41196;
            if (_22944)
            {
                _41196 = fast::normalize(mix(_41187, _7115, float3(_22928.x)));
            }
            else
            {
                _41196 = _41187;
            }
            float3 _41198;
            if (_22944)
            {
                _41198 = fast::normalize(mix(_41187, _7115, float3(_22928.y * 0.60000002384185791015625)));
            }
            else
            {
                _41198 = _41187;
            }
            float3 _41200;
            if (_22944)
            {
                _41200 = fast::normalize(mix(_41187, _7115, float3(_22928.z * 0.4000000059604644775390625)));
            }
            else
            {
                _41200 = _41187;
            }
            float _23021 = dot(_41198, _7097);
            float3 _23025 = float3(dot(_41196, _7097), _23021, dot(_41200, _7097));
            float3 _41203;
            if (_22944)
            {
                float3 _24390 = fast::clamp(_23025, float3(-1.0), float3(1.0));
                float3 _24397 = sqrt(fast::max(float3(1.0) - (_24390 * _24390), float3(0.0)));
                float3 _41202;
                _41202 = float3(0.0);
                for (int _41201 = 0; _41201 < 2; )
                {
                    _41202 += ((((fast::max(_24390, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_24390 * _4731[_41201]) - (_24397 * _4738[_41201]), float3(0.0)) + fast::max((_24390 * _4731[_41201]) + (_24397 * _4738[_41201]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_24390 * _4744[_41201]) - (_24397 * _4751[_41201]), float3(0.0)) + fast::max((_24390 * _4744[_41201]) + (_24397 * _4751[_41201]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41201 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _41201++;
                    continue;
                }
                _41203 = mix(fast::max(_23025, float3(0.0)), _41202, _22928);
            }
            else
            {
                _41203 = float3(fast::max(_23021, 0.0));
            }
            float3 _23042 = (_41203 * _7159) * _41169;
            float3 _41210;
            do
            {
                float _24511 = fast::clamp(dot(_41187, _7097), 0.0, 1.0);
                if (_24511 <= 0.0)
                {
                    _41210 = float3(0.0);
                    break;
                }
                float _24519 = fast::clamp(dot(_41187, _7109), 0.0, 1.0);
                float _24530 = fast::clamp(_41185 * _4479._m2.x, 0.04500000178813934326171875, 1.0);
                float _24533 = _24530 * _24530;
                float _24593 = _24533 * _24533;
                float _24596 = _24519 * _24519;
                float _24600 = (_24596 * (_24593 - 1.0)) + 1.0;
                float _24618 = _22914 * _22914;
                float _24620 = 1.0 - _24593;
                float _24629 = _24511 * _24511;
                float _24541 = (_24593 / ((3.1415927410125732421875 * _24600) * _24600)) * (0.5 / fast::max((_24511 * sqrt((_24618 * _24620) + _24593)) + (_22914 * sqrt((_24629 * _24620) + _24593)), 9.9999997473787516355514526367188e-06));
                float _41209;
                if (_4479._m2.w > 0.5)
                {
                    float _24550 = fast::clamp(_41185 * _4479._m2.y, 0.04500000178813934326171875, 1.0);
                    float _24553 = _24550 * _24550;
                    float _24648 = _24553 * _24553;
                    float _24655 = (_24596 * (_24648 - 1.0)) + 1.0;
                    float _24675 = 1.0 - _24648;
                    _41209 = mix(_24541, (_24648 / ((3.1415927410125732421875 * _24655) * _24655)) * (0.5 / fast::max((_24511 * sqrt((_24618 * _24675) + _24648)) + (_22914 * sqrt((_24629 * _24675) + _24648)), 9.9999997473787516355514526367188e-06)), _4479._m2.z);
                }
                else
                {
                    _41209 = _24541;
                }
                _41210 = (_22922 + ((float3(1.0) - _22922) * powr(1.0 - fast::clamp(dot(_7104, _7109), 0.0, 1.0), 5.0))) * ((_41209 * 3.1415927410125732421875) * _24511);
                break;
            } while(false);
            float3 _23055 = (_41210 * _7159) * _41169;
            bool _23066;
            if (_22954)
            {
                _23066 = dot(_7115, _7097) < 0.100000001490116119384765625;
            }
            else
            {
                _23066 = _22954;
            }
            bool _23072;
            if (_23066)
            {
                _23072 = _458._m4.w > 0.0;
            }
            else
            {
                _23072 = _23066;
            }
            float3 _41510;
            if (_23072)
            {
                float3 _41291;
                if (_7120)
                {
                    float3 _41290;
                    do
                    {
                        int _24724 = int(_458._m21.x);
                        if ((_458._m5.w < 0.5) || (_24724 == 0))
                        {
                            float _24832 = (1200.0 / _22968) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _24839 = (-_24832) * _24832;
                            _41290 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24839 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24839 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24839 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24839 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24839 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24839 * 0.13495276868343353271484375));
                            break;
                        }
                        float _24743 = dot(_458._m20.xyz, in.m_4236) + _458._m20.w;
                        int _41215;
                        _41215 = 0;
                        for (;;)
                        {
                            bool _24749 = _41215 < (_24724 - 1);
                            bool _24757;
                            if (_24749)
                            {
                                _24757 = _24743 > _458._m16[_41215];
                            }
                            else
                            {
                                _24757 = _24749;
                            }
                            if (_24757)
                            {
                                _41215++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_24743 > _458._m16[_41215])
                        {
                            float _24877 = (1200.0 / _22968) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _24884 = (-_24877) * _24877;
                            _41290 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_24884 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_24884 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_24884 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_24884 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_24884 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_24884 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _24929;
                        float3 _24781 = in.m_4236 - (_7115 * fast::max(_458._m18[_41215] * 2.0, 0.0040000001899898052215576171875));
                        float _41234;
                        do
                        {
                            _24929 = _458._m14[_41215];
                            float4 _24935 = _24929 * float4(_24781 + (_7097 * 0.0199999995529651641845703125), 1.0);
                            float _24938 = _24935.x;
                            bool _24939 = _24938 < 0.0;
                            bool _24946;
                            if (!_24939)
                            {
                                _24946 = _24938 > 1.0;
                            }
                            else
                            {
                                _24946 = _24939;
                            }
                            bool _24953;
                            if (!_24946)
                            {
                                _24953 = _24935.y < 0.0;
                            }
                            else
                            {
                                _24953 = _24946;
                            }
                            bool _24960;
                            if (!_24953)
                            {
                                _24960 = _24935.y > 1.0;
                            }
                            else
                            {
                                _24960 = _24953;
                            }
                            if (_24960)
                            {
                                _41234 = 1.0;
                                break;
                            }
                            float _24997;
                            float2 _24973 = float2(float(_41215 & 1), float(_41215 >> 1)) * _458._m23.xy;
                            float _24976 = fast::min(_24935.z, 1.0);
                            float _41217;
                            do
                            {
                                _24997 = _458._m25.z;
                                if (_24997 <= 0.0)
                                {
                                    _41217 = _458._m22.z;
                                    break;
                                }
                                _41217 = fast::max(_458._m25.w * (length(float3(_24929[0].x, _24929[1].x, _24929[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _25047 = _24973 + (_24935.xy * _458._m23.xy);
                            float2 _25060 = _458._m22.xy * 0.5;
                            float4 _25073 = float4(_24973 + _25060, (_24973 + _458._m23.xy) - _25060);
                            float _41232;
                            do
                            {
                                int _25090 = int(_24997);
                                if (_25090 > 0)
                                {
                                    float2 _25124 = _458._m22.xy * _41217;
                                    float _25126 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _25134 = 1.0 / float(_25090);
                                    float _41230;
                                    float _41231;
                                    float2 _41233;
                                    _41233 = float2(cos(_25126), sin(_25126));
                                    _41231 = 0.0;
                                    _41230 = 0.0;
                                    for (int _41229 = 0; _41229 < _25090; )
                                    {
                                        float _25145 = (float(_41229) + 0.5) * _25134;
                                        float2 _25149 = _41233 * sqrt(_25145);
                                        float _25152 = 1.0 - (0.5 * _25145);
                                        _41233 = float2((_41233.x * (-0.7373688220977783203125)) - (_41233.y * 0.675490319728851318359375), (_41233.x * 0.675490319728851318359375) + (_41233.y * (-0.7373688220977783203125)));
                                        _41231 += _25152;
                                        _41230 += (_25152 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25047 + (_25149 * _25124), _25073.xy, _25073.zw), _24976).xy, _24976));
                                        _41229++;
                                        continue;
                                    }
                                    _41232 = _41230 / _41231;
                                    break;
                                }
                                float _41228;
                                do
                                {
                                    int _25238 = int(_458._m22.z);
                                    if (_25238 <= 0)
                                    {
                                        _41228 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25047, _25073.xy, _25073.zw), _24976).xy, _24976);
                                        break;
                                    }
                                    float2 _25261 = (_25047 / _458._m22.xy) + float2(0.5);
                                    float2 _25262 = floor(_25261);
                                    float2 _25267 = _25261 - _25262;
                                    float2 _25270 = _25262 - float2(0.5);
                                    bool _25274 = _25238 == 1;
                                    spvUnsafeArray<float2, 3> _25222;
                                    spvUnsafeArray<float2, 3> _25223;
                                    if (_25274)
                                    {
                                        float2 _25277 = _25267 * 2.0;
                                        _25222[0] = float2(3.0) - _25277;
                                        _25222[1] = float2(1.0) + _25277;
                                        _25223[0] = ((float2(2.0) - _25267) / _25222[0]) - float2(1.0);
                                        _25223[1] = (_25267 / _25222[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _25304 = _25267 * 3.0;
                                        _25222[0] = float2(4.0) - _25304;
                                        _25222[1] = float2(7.0);
                                        _25222[2] = float2(1.0) + _25304;
                                        _25223[0] = ((float2(3.0) - (_25267 * 2.0)) / _25222[0]) - float2(2.0);
                                        _25223[1] = (float2(3.0) + _25267) / _25222[1];
                                        _25223[2] = (_25267 / _25222[2]) + float2(2.0);
                                    }
                                    int _43820 = _25274 ? 2 : 3;
                                    int _41218;
                                    float _41221;
                                    _41221 = 0.0;
                                    _41218 = 0;
                                    float _41227;
                                    for (; _41218 < _43820; _41221 = _41227, _41218++)
                                    {
                                        _41227 = _41221;
                                        for (int _41224 = 0; _41224 < _43820; )
                                        {
                                            _41227 += ((_25222[_41224].x * _25222[_41218].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25270 + float2(_25223[_41224].x, _25223[_41218].y)), _25073.xy, _25073.zw), _24976).xy, _24976));
                                            _41224++;
                                            continue;
                                        }
                                    }
                                    _41228 = _41221 * (_25274 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41232 = _41228;
                                break;
                            } while(false);
                            _41234 = _41232;
                            break;
                        } while(false);
                        if (_41234 <= 0.0)
                        {
                            _41290 = float3(0.0);
                            break;
                        }
                        float3 _41236;
                        float3 _41237;
                        _41237 = float3(1.0);
                        _41236 = float3(0.0);
                        float3 _24815;
                        float3 _25442;
                        spvUnsafeArray<float2, 3> _25751;
                        spvUnsafeArray<float2, 3> _25752;
                        for (int _41235 = 0; _41235 < 4; _41237 = _25442, _41236 = _24815, _41235++)
                        {
                            float _25406 = (_4584[_41235] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _25413 = (-_25406) * _25406;
                            _25442 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25413 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25413 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25413 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25413 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25413 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25413 * 0.13495276868343353271484375));
                            float _41267;
                            do
                            {
                                float4 _25464 = _24929 * float4(_24781 + (_7097 * _4584[_41235]), 1.0);
                                float _25467 = _25464.x;
                                bool _25468 = _25467 < 0.0;
                                bool _25475;
                                if (!_25468)
                                {
                                    _25475 = _25467 > 1.0;
                                }
                                else
                                {
                                    _25475 = _25468;
                                }
                                bool _25482;
                                if (!_25475)
                                {
                                    _25482 = _25464.y < 0.0;
                                }
                                else
                                {
                                    _25482 = _25475;
                                }
                                bool _25489;
                                if (!_25482)
                                {
                                    _25489 = _25464.y > 1.0;
                                }
                                else
                                {
                                    _25489 = _25482;
                                }
                                if (_25489)
                                {
                                    _41267 = 1.0;
                                    break;
                                }
                                float _25526;
                                float2 _25502 = float2(float(_41215 & 1), float(_41215 >> 1)) * _458._m23.xy;
                                float _25505 = fast::min(_25464.z, 1.0);
                                float _41250;
                                do
                                {
                                    _25526 = _458._m25.z;
                                    if (_25526 <= 0.0)
                                    {
                                        _41250 = _458._m22.z;
                                        break;
                                    }
                                    _41250 = fast::max(_458._m25.w * (length(float3(_24929[0].x, _24929[1].x, _24929[2].x)) / length(float3(_458._m14[0][0].x, _458._m14[0][1].x, _458._m14[0][2].x))), fast::min(_458._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _25576 = _25502 + (_25464.xy * _458._m23.xy);
                                float2 _25589 = _458._m22.xy * 0.5;
                                float4 _25602 = float4(_25502 + _25589, (_25502 + _458._m23.xy) - _25589);
                                float _41265;
                                do
                                {
                                    int _25619 = int(_25526);
                                    if (_25619 > 0)
                                    {
                                        float2 _25653 = _458._m22.xy * _41250;
                                        float _25655 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _25663 = 1.0 / float(_25619);
                                        float _41263;
                                        float _41264;
                                        float2 _41266;
                                        _41266 = float2(cos(_25655), sin(_25655));
                                        _41264 = 0.0;
                                        _41263 = 0.0;
                                        for (int _41262 = 0; _41262 < _25619; )
                                        {
                                            float _25674 = (float(_41262) + 0.5) * _25663;
                                            float _25681 = 1.0 - (0.5 * _25674);
                                            float2 _25691 = fast::clamp(_25576 + ((_41266 * sqrt(_25674)) * _25653), _25602.xy, _25602.zw);
                                            _41266 = float2((_41266.x * (-0.7373688220977783203125)) - (_41266.y * 0.675490319728851318359375), (_41266.x * 0.675490319728851318359375) + (_41266.y * (-0.7373688220977783203125)));
                                            _41264 += _25681;
                                            _41263 += (_25681 * spvDepthCast(_478).sample_compare(_478Smplr, float3(_25691, _25505).xy, _25505));
                                            _41262++;
                                            continue;
                                        }
                                        _41265 = _41263 / _41264;
                                        break;
                                    }
                                    float _41261;
                                    do
                                    {
                                        int _25767 = int(_458._m22.z);
                                        if (_25767 <= 0)
                                        {
                                            _41261 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_25576, _25602.xy, _25602.zw), _25505).xy, _25505);
                                            break;
                                        }
                                        float2 _25790 = (_25576 / _458._m22.xy) + float2(0.5);
                                        float2 _25791 = floor(_25790);
                                        float2 _25796 = _25790 - _25791;
                                        float2 _25799 = _25791 - float2(0.5);
                                        bool _25803 = _25767 == 1;
                                        if (_25803)
                                        {
                                            float2 _25806 = _25796 * 2.0;
                                            _25751[0] = float2(3.0) - _25806;
                                            _25751[1] = float2(1.0) + _25806;
                                            _25752[0] = ((float2(2.0) - _25796) / _25751[0]) - float2(1.0);
                                            _25752[1] = (_25796 / _25751[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _25833 = _25796 * 3.0;
                                            _25751[0] = float2(4.0) - _25833;
                                            _25751[1] = float2(7.0);
                                            _25751[2] = float2(1.0) + _25833;
                                            _25752[0] = ((float2(3.0) - (_25796 * 2.0)) / _25751[0]) - float2(2.0);
                                            _25752[1] = (float2(3.0) + _25796) / _25751[1];
                                            _25752[2] = (_25796 / _25751[2]) + float2(2.0);
                                        }
                                        int _43822 = _25803 ? 2 : 3;
                                        int _41251;
                                        float _41254;
                                        _41254 = 0.0;
                                        _41251 = 0;
                                        float _41260;
                                        for (; _41251 < _43822; _41254 = _41260, _41251++)
                                        {
                                            _41260 = _41254;
                                            for (int _41257 = 0; _41257 < _43822; )
                                            {
                                                _41260 += ((_25751[_41257].x * _25751[_41251].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_25799 + float2(_25752[_41257].x, _25752[_41251].y)), _25602.xy, _25602.zw), _25505).xy, _25505));
                                                _41257++;
                                                continue;
                                            }
                                        }
                                        _41261 = _41254 * (_25803 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41265 = _41261;
                                    break;
                                } while(false);
                                _41267 = _41265;
                                break;
                            } while(false);
                            _24815 = _41236 + ((_41237 - _25442) * _41267);
                        }
                        _41290 = _41236;
                        break;
                    } while(false);
                    _41291 = _41290;
                }
                else
                {
                    float _25935 = (1200.0 / _22968) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                    float _25942 = (-_25935) * _25935;
                    _41291 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_25942 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_25942 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_25942 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_25942 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_25942 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_25942 * 0.13495276868343353271484375));
                }
                float _23089 = dot(_7115, _7097);
                _41510 = _23042 + ((_41291 * _7159) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23089) * fast::clamp(0.300000011920928955078125 - _23089, 0.0, 1.0)) * _41188) * 2.0));
            }
            else
            {
                _41510 = _23042;
            }
            float3 _41509;
            float3 _41544;
            if (_458._m13.w > 0.5)
            {
                float2 _26007 = fast::clamp(floor(gl_FragCoord.xy * _458._m12.xy), float2(0.0), _458._m13.xy - float2(1.0));
                uint _26035 = uint((((fast::clamp(floor((log2(fast::max(dot(_458._m11.xyz, in.m_4236) + _458._m11.w, 9.9999999747524270787835121154785e-07)) * _458._m12.z) + _458._m12.w), 0.0, _458._m13.z - 1.0) * _458._m13.y) + _26007.y) * _458._m13.x) + _26007.x);
                uint _26037 = _26035 >> uint(2);
                uint _26039 = _26035 & 3u;
                uint _26043 = _4364._m0[_26037][_26039] & 65535u;
                uint _26045 = _4364._m0[_26037][_26039] >> uint(16);
                float3 _41511;
                float3 _41575;
                _41575 = _23055;
                _41511 = _41510;
                float3 _23175;
                spvUnsafeArray<float2, 3> _26609;
                spvUnsafeArray<float2, 3> _26610;
                spvUnsafeArray<float2, 3> _26972;
                spvUnsafeArray<float2, 3> _26973;
                spvUnsafeArray<float2, 3> _28076;
                spvUnsafeArray<float2, 3> _28077;
                spvUnsafeArray<float2, 3> _28439;
                spvUnsafeArray<float2, 3> _28440;
                spvUnsafeArray<float2, 3> _29139;
                spvUnsafeArray<float2, 3> _29140;
                spvUnsafeArray<float2, 3> _29502;
                spvUnsafeArray<float2, 3> _29503;
                float3 _43487;
                for (uint _41323 = _26043; _41323 < (_26043 + _26045); _41575 = _23175, _41511 = _43487, _41323++)
                {
                    uint _26051 = _41323 / 3u;
                    uint _26064 = (_4385._m0[_26051 >> uint(2)][_26051 & 3u] >> ((_41323 - (_26051 * 3u)) * 10u)) & 1023u;
                    float3 _26081 = _4229._m0[_26064].xyz - in.m_4236;
                    float _26084 = dot(_26081, _26081);
                    float _26088 = _26084 * _4229._m0[_26064].w;
                    float _26093 = fast::clamp(1.0 - (_26088 * _26088), 0.0, 1.0);
                    float3 _26098 = _26081 * rsqrt(fast::max(_26084, 9.9999999392252902907785028219223e-09));
                    float _26116 = fast::clamp((dot(-_26098, _4271._m0[_26064].xyz) * _4263._m0[_26064].w) + _4271._m0[_26064].w, 0.0, 1.0);
                    float3 _26129 = _4263._m0[_26064].xyz * ((((_26093 * _26093) * _26116) * _26116) / fast::max(_26084, 9.9999997473787516355514526367188e-05));
                    float _41639;
                    if (_7120)
                    {
                        float _41638;
                        do
                        {
                            uint _26167 = uint(_458._m21.z);
                            if (_26064 < _26167)
                            {
                                float _26189 = _458._m26[_26064].z * fast::max((_458._m15[_26064] * float4(in.m_4236, 1.0)).w, 0.0);
                                float4 _26213 = _458._m15[_26064] * float4((in.m_4236 + (_7115 * (_26189 * _458._m25.x))) + (_26098 * (_26189 * _458._m25.y)), 1.0);
                                float _26215 = _26213.w;
                                if (_26215 <= 0.0)
                                {
                                    _41638 = 1.0;
                                    break;
                                }
                                float3 _26224 = _26213.xyz / float3(_26215);
                                float _26226 = _26224.x;
                                bool _26227 = _26226 < 0.0;
                                bool _26234;
                                if (!_26227)
                                {
                                    _26234 = _26226 > 1.0;
                                }
                                else
                                {
                                    _26234 = _26227;
                                }
                                bool _26241;
                                if (!_26234)
                                {
                                    _26241 = _26224.y < 0.0;
                                }
                                else
                                {
                                    _26241 = _26234;
                                }
                                bool _26248;
                                if (!_26241)
                                {
                                    _26248 = _26224.y > 1.0;
                                }
                                else
                                {
                                    _26248 = _26241;
                                }
                                bool _26255;
                                if (!_26248)
                                {
                                    _26255 = _26224.z > 1.0;
                                }
                                else
                                {
                                    _26255 = _26248;
                                }
                                if (_26255)
                                {
                                    _41638 = 1.0;
                                    break;
                                }
                                float _26261 = _26224.z;
                                float2 _26434 = _458._m26[_26064].xy + (_26224.xy * _458._m23.zw);
                                float2 _26447 = _458._m22.xy * 0.5;
                                float4 _26460 = float4(_458._m26[_26064].xy + _26447, (_458._m26[_26064].xy + _458._m23.zw) - _26447);
                                float _41636;
                                do
                                {
                                    int _26477 = int(_458._m25.z);
                                    if (_26477 > 0)
                                    {
                                        float2 _26511 = _458._m22.xy * _458._m25.w;
                                        float _26513 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _26521 = 1.0 / float(_26477);
                                        float _41634;
                                        float _41635;
                                        float2 _41637;
                                        _41637 = float2(cos(_26513), sin(_26513));
                                        _41635 = 0.0;
                                        _41634 = 0.0;
                                        for (int _41633 = 0; _41633 < _26477; )
                                        {
                                            float _26532 = (float(_41633) + 0.5) * _26521;
                                            float2 _26536 = _41637 * sqrt(_26532);
                                            float _26539 = 1.0 - (0.5 * _26532);
                                            _41637 = float2((_41637.x * (-0.7373688220977783203125)) - (_41637.y * 0.675490319728851318359375), (_41637.x * 0.675490319728851318359375) + (_41637.y * (-0.7373688220977783203125)));
                                            _41635 += _26539;
                                            _41634 += (_26539 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26434 + (_26536 * _26511), _26460.xy, _26460.zw), _26261).xy, _26261));
                                            _41633++;
                                            continue;
                                        }
                                        _41636 = _41634 / _41635;
                                        break;
                                    }
                                    float _41632;
                                    do
                                    {
                                        int _26625 = int(_458._m22.z);
                                        if (_26625 <= 0)
                                        {
                                            float2 _26635 = fast::clamp(_26434, _26460.xy, _26460.zw);
                                            _41632 = spvDepthCast(_478).sample_compare(_478Smplr, float3(_26635, _26261).xy, _26261);
                                            break;
                                        }
                                        float2 _26648 = (_26434 / _458._m22.xy) + float2(0.5);
                                        float2 _26649 = floor(_26648);
                                        float2 _26654 = _26648 - _26649;
                                        float2 _26657 = _26649 - float2(0.5);
                                        bool _26661 = _26625 == 1;
                                        if (_26661)
                                        {
                                            float2 _26664 = _26654 * 2.0;
                                            _26609[0] = float2(3.0) - _26664;
                                            _26609[1] = float2(1.0) + _26664;
                                            _26610[0] = ((float2(2.0) - _26654) / _26609[0]) - float2(1.0);
                                            _26610[1] = (_26654 / _26609[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _26691 = _26654 * 3.0;
                                            _26609[0] = float2(4.0) - _26691;
                                            _26609[1] = float2(7.0);
                                            _26609[2] = float2(1.0) + _26691;
                                            _26610[0] = ((float2(3.0) - (_26654 * 2.0)) / _26609[0]) - float2(2.0);
                                            _26610[1] = (float2(3.0) + _26654) / _26609[1];
                                            _26610[2] = (_26654 / _26609[2]) + float2(2.0);
                                        }
                                        int _43824 = _26661 ? 2 : 3;
                                        int _41622;
                                        float _41625;
                                        _41625 = 0.0;
                                        _41622 = 0;
                                        float _41631;
                                        for (; _41622 < _43824; _41625 = _41631, _41622++)
                                        {
                                            _41631 = _41625;
                                            for (int _41628 = 0; _41628 < _43824; )
                                            {
                                                _41631 += ((_26609[_41628].x * _26609[_41622].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_26657 + float2(_26610[_41628].x, _26610[_41622].y)), _26460.xy, _26460.zw), _26261).xy, _26261));
                                                _41628++;
                                                continue;
                                            }
                                        }
                                        _41632 = _41625 * (_26661 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _41636 = _41632;
                                    break;
                                } while(false);
                                _41638 = _41636;
                                break;
                            }
                            uint _26273 = _26064 - _26167;
                            if (_26273 >= uint(_458._m21.w))
                            {
                                _41638 = 1.0;
                                break;
                            }
                            float _26294 = _458._m27[_26273].w * length(in.m_4236 - _458._m27[_26273].xyz);
                            float3 _26312 = ((in.m_4236 + (_7115 * (_26294 * _458._m25.x))) + (_26098 * (_26294 * _458._m25.y))) - _458._m27[_26273].xyz;
                            float3 _26314 = abs(_26312);
                            float _26316 = _26314.x;
                            float _26318 = _26314.y;
                            bool _26319 = _26316 >= _26318;
                            bool _26327;
                            if (_26319)
                            {
                                _26327 = _26316 >= _26314.z;
                            }
                            else
                            {
                                _26327 = _26319;
                            }
                            float _41602;
                            int _41604;
                            if (_26327)
                            {
                                _41604 = (_26312.x > 0.0) ? 0 : 1;
                                _41602 = _26316;
                            }
                            else
                            {
                                float _26339 = _26314.z;
                                bool _26340 = _26318 >= _26339;
                                int _41605;
                                if (_26340)
                                {
                                    _41605 = (_26312.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _41605 = (_26312.z > 0.0) ? 4 : 5;
                                }
                                _41604 = _41605;
                                _41602 = _26340 ? _26318 : _26339;
                            }
                            if (_41602 <= 0.0)
                            {
                                _41638 = 1.0;
                                break;
                            }
                            float2 _26377 = float2(dot(_26312, _1449[_41604]), dot(_26312, _1458[_41604])) / float2(_41602 * _458._m24.z);
                            float _26384 = _458._m28[_26273].z + (_458._m28[_26273].w / _41602);
                            if (_26384 > 1.0)
                            {
                                _41638 = 1.0;
                                break;
                            }
                            float2 _26402 = _458._m28[_26273].xy + (float2(float(spvSMod(_41604, 3)), float(_41604 / 3)) * _458._m24.xy);
                            float2 _26797 = _26402 + (float2(0.5 + (0.5 * _26377.x), 0.5 - (0.5 * _26377.y)) * _458._m24.xy);
                            float2 _26810 = _458._m22.xy * 0.5;
                            float4 _26823 = float4(_26402 + _26810, (_26402 + _458._m24.xy) - _26810);
                            float _41620;
                            do
                            {
                                int _26840 = int(_458._m25.z);
                                if (_26840 > 0)
                                {
                                    float2 _26874 = _458._m22.xy * _458._m25.w;
                                    float _26876 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _26884 = 1.0 / float(_26840);
                                    float _41618;
                                    float _41619;
                                    float2 _41621;
                                    _41621 = float2(cos(_26876), sin(_26876));
                                    _41619 = 0.0;
                                    _41618 = 0.0;
                                    for (int _41617 = 0; _41617 < _26840; )
                                    {
                                        float _26895 = (float(_41617) + 0.5) * _26884;
                                        float2 _26899 = _41621 * sqrt(_26895);
                                        float _26902 = 1.0 - (0.5 * _26895);
                                        _41621 = float2((_41621.x * (-0.7373688220977783203125)) - (_41621.y * 0.675490319728851318359375), (_41621.x * 0.675490319728851318359375) + (_41621.y * (-0.7373688220977783203125)));
                                        _41619 += _26902;
                                        _41618 += (_26902 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26797 + (_26899 * _26874), _26823.xy, _26823.zw), _26384).xy, _26384));
                                        _41617++;
                                        continue;
                                    }
                                    _41620 = _41618 / _41619;
                                    break;
                                }
                                float _41616;
                                do
                                {
                                    int _26988 = int(_458._m22.z);
                                    if (_26988 <= 0)
                                    {
                                        _41616 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_26797, _26823.xy, _26823.zw), _26384).xy, _26384);
                                        break;
                                    }
                                    float2 _27011 = (_26797 / _458._m22.xy) + float2(0.5);
                                    float2 _27012 = floor(_27011);
                                    float2 _27017 = _27011 - _27012;
                                    float2 _27020 = _27012 - float2(0.5);
                                    bool _27024 = _26988 == 1;
                                    if (_27024)
                                    {
                                        float2 _27027 = _27017 * 2.0;
                                        _26972[0] = float2(3.0) - _27027;
                                        _26972[1] = float2(1.0) + _27027;
                                        _26973[0] = ((float2(2.0) - _27017) / _26972[0]) - float2(1.0);
                                        _26973[1] = (_27017 / _26972[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _27054 = _27017 * 3.0;
                                        _26972[0] = float2(4.0) - _27054;
                                        _26972[1] = float2(7.0);
                                        _26972[2] = float2(1.0) + _27054;
                                        _26973[0] = ((float2(3.0) - (_27017 * 2.0)) / _26972[0]) - float2(2.0);
                                        _26973[1] = (float2(3.0) + _27017) / _26972[1];
                                        _26973[2] = (_27017 / _26972[2]) + float2(2.0);
                                    }
                                    int _43827 = _27024 ? 2 : 3;
                                    int _41606;
                                    float _41609;
                                    _41609 = 0.0;
                                    _41606 = 0;
                                    float _41615;
                                    for (; _41606 < _43827; _41609 = _41615, _41606++)
                                    {
                                        _41615 = _41609;
                                        for (int _41612 = 0; _41612 < _43827; )
                                        {
                                            _41615 += ((_26972[_41612].x * _26972[_41606].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_27020 + float2(_26973[_41612].x, _26973[_41606].y)), _26823.xy, _26823.zw), _26384).xy, _26384));
                                            _41612++;
                                            continue;
                                        }
                                    }
                                    _41616 = _41609 * (_27024 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _41620 = _41616;
                                break;
                            } while(false);
                            _41638 = _41620;
                            break;
                        } while(false);
                        _41639 = _41638;
                    }
                    else
                    {
                        _41639 = 1.0;
                    }
                    float _23139 = dot(_41198, _26098);
                    float3 _23143 = float3(dot(_41196, _26098), _23139, dot(_41200, _26098));
                    float3 _41642;
                    if (_22944)
                    {
                        float3 _27158 = fast::clamp(_23143, float3(-1.0), float3(1.0));
                        float3 _27165 = sqrt(fast::max(float3(1.0) - (_27158 * _27158), float3(0.0)));
                        float3 _41641;
                        _41641 = float3(0.0);
                        for (int _41640 = 0; _41640 < 2; )
                        {
                            _41641 += ((((fast::max(_27158, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_27158 * _4731[_41640]) - (_27165 * _4738[_41640]), float3(0.0)) + fast::max((_27158 * _4731[_41640]) + (_27165 * _4738[_41640]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_27158 * _4744[_41640]) - (_27165 * _4751[_41640]), float3(0.0)) + fast::max((_27158 * _4744[_41640]) + (_27165 * _4751[_41640]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_41640 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _41640++;
                            continue;
                        }
                        _41642 = mix(fast::max(_23143, float3(0.0)), _41641, _22928);
                    }
                    else
                    {
                        _41642 = float3(fast::max(_23139, 0.0));
                    }
                    float3 _23162 = _41511 + ((_41642 * _26129) * _41639);
                    float3 _41690;
                    do
                    {
                        float3 _27275 = fast::normalize(_26098 + _7104);
                        float _27279 = fast::clamp(dot(_41187, _26098), 0.0, 1.0);
                        if (_27279 <= 0.0)
                        {
                            _41690 = float3(0.0);
                            break;
                        }
                        float _27287 = fast::clamp(dot(_41187, _27275), 0.0, 1.0);
                        float _27298 = fast::clamp(_41185 * _4479._m2.x, 0.04500000178813934326171875, 1.0);
                        float _27301 = _27298 * _27298;
                        float _27361 = _27301 * _27301;
                        float _27364 = _27287 * _27287;
                        float _27368 = (_27364 * (_27361 - 1.0)) + 1.0;
                        float _27386 = _22914 * _22914;
                        float _27388 = 1.0 - _27361;
                        float _27397 = _27279 * _27279;
                        float _27309 = (_27361 / ((3.1415927410125732421875 * _27368) * _27368)) * (0.5 / fast::max((_27279 * sqrt((_27386 * _27388) + _27361)) + (_22914 * sqrt((_27397 * _27388) + _27361)), 9.9999997473787516355514526367188e-06));
                        float _41689;
                        if (_4479._m2.w > 0.5)
                        {
                            float _27318 = fast::clamp(_41185 * _4479._m2.y, 0.04500000178813934326171875, 1.0);
                            float _27321 = _27318 * _27318;
                            float _27416 = _27321 * _27321;
                            float _27423 = (_27364 * (_27416 - 1.0)) + 1.0;
                            float _27443 = 1.0 - _27416;
                            _41689 = mix(_27309, (_27416 / ((3.1415927410125732421875 * _27423) * _27423)) * (0.5 / fast::max((_27279 * sqrt((_27386 * _27443) + _27416)) + (_22914 * sqrt((_27397 * _27443) + _27416)), 9.9999997473787516355514526367188e-06)), _4479._m2.z);
                        }
                        else
                        {
                            _41689 = _27309;
                        }
                        _41690 = (_22922 + ((float3(1.0) - _22922) * powr(1.0 - fast::clamp(dot(_7104, _27275), 0.0, 1.0), 5.0))) * ((_41689 * 3.1415927410125732421875) * _27279);
                        break;
                    } while(false);
                    _23175 = _41575 + ((_41690 * _26129) * _41639);
                    bool _23184;
                    if (_22954)
                    {
                        _23184 = dot(_7115, _26098) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _23184 = _22954;
                    }
                    if (_23184)
                    {
                        float3 _41834;
                        if (_7120)
                        {
                            float3 _41833;
                            do
                            {
                                if (_26064 >= uint(_458._m21.z + _458._m21.w))
                                {
                                    float _27560 = (1200.0 / _22968) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                                    float _27567 = (-_27560) * _27560;
                                    _41833 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_27567 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_27567 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_27567 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_27567 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_27567 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_27567 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _27634;
                                bool _27637;
                                float3 _27505 = in.m_4236 - (_7115 * 0.0040000001899898052215576171875);
                                float3 _27509 = _27505 + (_26098 * 0.0199999995529651641845703125);
                                float _41752;
                                do
                                {
                                    _27634 = uint(_458._m21.z);
                                    _27637 = _26064 < _27634;
                                    if (_27637)
                                    {
                                        float _27656 = _458._m26[_26064].z * fast::max((_458._m15[_26064] * float4(_27509, 1.0)).w, 0.0);
                                        float4 _27680 = _458._m15[_26064] * float4((_27509 + (_7115 * (_27656 * _458._m25.x))) + (_26098 * (_27656 * _458._m25.y)), 1.0);
                                        float _27682 = _27680.w;
                                        if (_27682 <= 0.0)
                                        {
                                            _41752 = 1.0;
                                            break;
                                        }
                                        float3 _27691 = _27680.xyz / float3(_27682);
                                        float _27693 = _27691.x;
                                        bool _27694 = _27693 < 0.0;
                                        bool _27701;
                                        if (!_27694)
                                        {
                                            _27701 = _27693 > 1.0;
                                        }
                                        else
                                        {
                                            _27701 = _27694;
                                        }
                                        bool _27708;
                                        if (!_27701)
                                        {
                                            _27708 = _27691.y < 0.0;
                                        }
                                        else
                                        {
                                            _27708 = _27701;
                                        }
                                        bool _27715;
                                        if (!_27708)
                                        {
                                            _27715 = _27691.y > 1.0;
                                        }
                                        else
                                        {
                                            _27715 = _27708;
                                        }
                                        bool _27722;
                                        if (!_27715)
                                        {
                                            _27722 = _27691.z > 1.0;
                                        }
                                        else
                                        {
                                            _27722 = _27715;
                                        }
                                        if (_27722)
                                        {
                                            _41752 = 1.0;
                                            break;
                                        }
                                        float _27728 = _27691.z;
                                        float2 _27901 = _458._m26[_26064].xy + (_27691.xy * _458._m23.zw);
                                        float2 _27914 = _458._m22.xy * 0.5;
                                        float4 _27927 = float4(_458._m26[_26064].xy + _27914, (_458._m26[_26064].xy + _458._m23.zw) - _27914);
                                        float _41750;
                                        do
                                        {
                                            int _27944 = int(_458._m25.z);
                                            if (_27944 > 0)
                                            {
                                                float2 _27978 = _458._m22.xy * _458._m25.w;
                                                float _27980 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _27988 = 1.0 / float(_27944);
                                                float _41748;
                                                float _41749;
                                                float2 _41751;
                                                _41751 = float2(cos(_27980), sin(_27980));
                                                _41749 = 0.0;
                                                _41748 = 0.0;
                                                for (int _41747 = 0; _41747 < _27944; )
                                                {
                                                    float _27999 = (float(_41747) + 0.5) * _27988;
                                                    float2 _28003 = _41751 * sqrt(_27999);
                                                    float _28006 = 1.0 - (0.5 * _27999);
                                                    _41751 = float2((_41751.x * (-0.7373688220977783203125)) - (_41751.y * 0.675490319728851318359375), (_41751.x * 0.675490319728851318359375) + (_41751.y * (-0.7373688220977783203125)));
                                                    _41749 += _28006;
                                                    _41748 += (_28006 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27901 + (_28003 * _27978), _27927.xy, _27927.zw), _27728).xy, _27728));
                                                    _41747++;
                                                    continue;
                                                }
                                                _41750 = _41748 / _41749;
                                                break;
                                            }
                                            float _41746;
                                            do
                                            {
                                                int _28092 = int(_458._m22.z);
                                                if (_28092 <= 0)
                                                {
                                                    _41746 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_27901, _27927.xy, _27927.zw), _27728).xy, _27728);
                                                    break;
                                                }
                                                float2 _28115 = (_27901 / _458._m22.xy) + float2(0.5);
                                                float2 _28116 = floor(_28115);
                                                float2 _28121 = _28115 - _28116;
                                                float2 _28124 = _28116 - float2(0.5);
                                                bool _28128 = _28092 == 1;
                                                if (_28128)
                                                {
                                                    float2 _28131 = _28121 * 2.0;
                                                    _28076[0] = float2(3.0) - _28131;
                                                    _28076[1] = float2(1.0) + _28131;
                                                    _28077[0] = ((float2(2.0) - _28121) / _28076[0]) - float2(1.0);
                                                    _28077[1] = (_28121 / _28076[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _28158 = _28121 * 3.0;
                                                    _28076[0] = float2(4.0) - _28158;
                                                    _28076[1] = float2(7.0);
                                                    _28076[2] = float2(1.0) + _28158;
                                                    _28077[0] = ((float2(3.0) - (_28121 * 2.0)) / _28076[0]) - float2(2.0);
                                                    _28077[1] = (float2(3.0) + _28121) / _28076[1];
                                                    _28077[2] = (_28121 / _28076[2]) + float2(2.0);
                                                }
                                                int _43829 = _28128 ? 2 : 3;
                                                int _41736;
                                                float _41739;
                                                _41739 = 0.0;
                                                _41736 = 0;
                                                float _41745;
                                                for (; _41736 < _43829; _41739 = _41745, _41736++)
                                                {
                                                    _41745 = _41739;
                                                    for (int _41742 = 0; _41742 < _43829; )
                                                    {
                                                        _41745 += ((_28076[_41742].x * _28076[_41736].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28124 + float2(_28077[_41742].x, _28077[_41736].y)), _27927.xy, _27927.zw), _27728).xy, _27728));
                                                        _41742++;
                                                        continue;
                                                    }
                                                }
                                                _41746 = _41739 * (_28128 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41750 = _41746;
                                            break;
                                        } while(false);
                                        _41752 = _41750;
                                        break;
                                    }
                                    uint _27740 = _26064 - _27634;
                                    if (_27740 >= uint(_458._m21.w))
                                    {
                                        _41752 = 1.0;
                                        break;
                                    }
                                    float _27761 = _458._m27[_27740].w * length(_27509 - _458._m27[_27740].xyz);
                                    float3 _27779 = ((_27509 + (_7115 * (_27761 * _458._m25.x))) + (_26098 * (_27761 * _458._m25.y))) - _458._m27[_27740].xyz;
                                    float3 _27781 = abs(_27779);
                                    float _27783 = _27781.x;
                                    float _27785 = _27781.y;
                                    bool _27786 = _27783 >= _27785;
                                    bool _27794;
                                    if (_27786)
                                    {
                                        _27794 = _27783 >= _27781.z;
                                    }
                                    else
                                    {
                                        _27794 = _27786;
                                    }
                                    float _41716;
                                    int _41718;
                                    if (_27794)
                                    {
                                        _41718 = (_27779.x > 0.0) ? 0 : 1;
                                        _41716 = _27783;
                                    }
                                    else
                                    {
                                        float _27806 = _27781.z;
                                        bool _27807 = _27785 >= _27806;
                                        int _41719;
                                        if (_27807)
                                        {
                                            _41719 = (_27779.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _41719 = (_27779.z > 0.0) ? 4 : 5;
                                        }
                                        _41718 = _41719;
                                        _41716 = _27807 ? _27785 : _27806;
                                    }
                                    if (_41716 <= 0.0)
                                    {
                                        _41752 = 1.0;
                                        break;
                                    }
                                    float2 _27844 = float2(dot(_27779, _1449[_41718]), dot(_27779, _1458[_41718])) / float2(_41716 * _458._m24.z);
                                    float _27851 = _458._m28[_27740].z + (_458._m28[_27740].w / _41716);
                                    if (_27851 > 1.0)
                                    {
                                        _41752 = 1.0;
                                        break;
                                    }
                                    float2 _27869 = _458._m28[_27740].xy + (float2(float(spvSMod(_41718, 3)), float(_41718 / 3)) * _458._m24.xy);
                                    float2 _28264 = _27869 + (float2(0.5 + (0.5 * _27844.x), 0.5 - (0.5 * _27844.y)) * _458._m24.xy);
                                    float2 _28277 = _458._m22.xy * 0.5;
                                    float4 _28290 = float4(_27869 + _28277, (_27869 + _458._m24.xy) - _28277);
                                    float _41734;
                                    do
                                    {
                                        int _28307 = int(_458._m25.z);
                                        if (_28307 > 0)
                                        {
                                            float2 _28341 = _458._m22.xy * _458._m25.w;
                                            float _28343 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _28351 = 1.0 / float(_28307);
                                            float _41732;
                                            float _41733;
                                            float2 _41735;
                                            _41735 = float2(cos(_28343), sin(_28343));
                                            _41733 = 0.0;
                                            _41732 = 0.0;
                                            for (int _41731 = 0; _41731 < _28307; )
                                            {
                                                float _28362 = (float(_41731) + 0.5) * _28351;
                                                float2 _28366 = _41735 * sqrt(_28362);
                                                float _28369 = 1.0 - (0.5 * _28362);
                                                _41735 = float2((_41735.x * (-0.7373688220977783203125)) - (_41735.y * 0.675490319728851318359375), (_41735.x * 0.675490319728851318359375) + (_41735.y * (-0.7373688220977783203125)));
                                                _41733 += _28369;
                                                _41732 += (_28369 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28264 + (_28366 * _28341), _28290.xy, _28290.zw), _27851).xy, _27851));
                                                _41731++;
                                                continue;
                                            }
                                            _41734 = _41732 / _41733;
                                            break;
                                        }
                                        float _41730;
                                        do
                                        {
                                            int _28455 = int(_458._m22.z);
                                            if (_28455 <= 0)
                                            {
                                                _41730 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28264, _28290.xy, _28290.zw), _27851).xy, _27851);
                                                break;
                                            }
                                            float2 _28478 = (_28264 / _458._m22.xy) + float2(0.5);
                                            float2 _28479 = floor(_28478);
                                            float2 _28484 = _28478 - _28479;
                                            float2 _28487 = _28479 - float2(0.5);
                                            bool _28491 = _28455 == 1;
                                            if (_28491)
                                            {
                                                float2 _28494 = _28484 * 2.0;
                                                _28439[0] = float2(3.0) - _28494;
                                                _28439[1] = float2(1.0) + _28494;
                                                _28440[0] = ((float2(2.0) - _28484) / _28439[0]) - float2(1.0);
                                                _28440[1] = (_28484 / _28439[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _28521 = _28484 * 3.0;
                                                _28439[0] = float2(4.0) - _28521;
                                                _28439[1] = float2(7.0);
                                                _28439[2] = float2(1.0) + _28521;
                                                _28440[0] = ((float2(3.0) - (_28484 * 2.0)) / _28439[0]) - float2(2.0);
                                                _28440[1] = (float2(3.0) + _28484) / _28439[1];
                                                _28440[2] = (_28484 / _28439[2]) + float2(2.0);
                                            }
                                            int _43832 = _28491 ? 2 : 3;
                                            int _41720;
                                            float _41723;
                                            _41723 = 0.0;
                                            _41720 = 0;
                                            float _41729;
                                            for (; _41720 < _43832; _41723 = _41729, _41720++)
                                            {
                                                _41729 = _41723;
                                                for (int _41726 = 0; _41726 < _43832; )
                                                {
                                                    _41729 += ((_28439[_41726].x * _28439[_41720].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_28487 + float2(_28440[_41726].x, _28440[_41720].y)), _28290.xy, _28290.zw), _27851).xy, _27851));
                                                    _41726++;
                                                    continue;
                                                }
                                            }
                                            _41730 = _41723 * (_28491 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _41734 = _41730;
                                        break;
                                    } while(false);
                                    _41752 = _41734;
                                    break;
                                } while(false);
                                if (_41752 <= 0.0)
                                {
                                    _41833 = float3(0.0);
                                    break;
                                }
                                float3 _41754;
                                float3 _41755;
                                _41755 = float3(1.0);
                                _41754 = float3(0.0);
                                float3 _27543;
                                float3 _28659;
                                for (int _41753 = 0; _41753 < 4; _41755 = _28659, _41754 = _27543, _41753++)
                                {
                                    float _28623 = (_4584[_41753] * 1000.0) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                                    float _28630 = (-_28623) * _28623;
                                    _28659 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_28630 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_28630 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_28630 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_28630 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_28630 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_28630 * 0.13495276868343353271484375));
                                    float3 _27536 = _27505 + (_26098 * _4584[_41753]);
                                    float _41792;
                                    do
                                    {
                                        if (_27637)
                                        {
                                            float _28719 = _458._m26[_26064].z * fast::max((_458._m15[_26064] * float4(_27536, 1.0)).w, 0.0);
                                            float4 _28743 = _458._m15[_26064] * float4((_27536 + (_7115 * (_28719 * _458._m25.x))) + (_26098 * (_28719 * _458._m25.y)), 1.0);
                                            float _28745 = _28743.w;
                                            if (_28745 <= 0.0)
                                            {
                                                _41792 = 1.0;
                                                break;
                                            }
                                            float3 _28754 = _28743.xyz / float3(_28745);
                                            float _28756 = _28754.x;
                                            bool _28757 = _28756 < 0.0;
                                            bool _28764;
                                            if (!_28757)
                                            {
                                                _28764 = _28756 > 1.0;
                                            }
                                            else
                                            {
                                                _28764 = _28757;
                                            }
                                            bool _28771;
                                            if (!_28764)
                                            {
                                                _28771 = _28754.y < 0.0;
                                            }
                                            else
                                            {
                                                _28771 = _28764;
                                            }
                                            bool _28778;
                                            if (!_28771)
                                            {
                                                _28778 = _28754.y > 1.0;
                                            }
                                            else
                                            {
                                                _28778 = _28771;
                                            }
                                            bool _28785;
                                            if (!_28778)
                                            {
                                                _28785 = _28754.z > 1.0;
                                            }
                                            else
                                            {
                                                _28785 = _28778;
                                            }
                                            if (_28785)
                                            {
                                                _41792 = 1.0;
                                                break;
                                            }
                                            float _28791 = _28754.z;
                                            float2 _28964 = _458._m26[_26064].xy + (_28754.xy * _458._m23.zw);
                                            float2 _28977 = _458._m22.xy * 0.5;
                                            float4 _28990 = float4(_458._m26[_26064].xy + _28977, (_458._m26[_26064].xy + _458._m23.zw) - _28977);
                                            float _41790;
                                            do
                                            {
                                                int _29007 = int(_458._m25.z);
                                                if (_29007 > 0)
                                                {
                                                    float2 _29041 = _458._m22.xy * _458._m25.w;
                                                    float _29043 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _29051 = 1.0 / float(_29007);
                                                    float _41788;
                                                    float _41789;
                                                    float2 _41791;
                                                    _41791 = float2(cos(_29043), sin(_29043));
                                                    _41789 = 0.0;
                                                    _41788 = 0.0;
                                                    for (int _41787 = 0; _41787 < _29007; )
                                                    {
                                                        float _29062 = (float(_41787) + 0.5) * _29051;
                                                        float2 _29066 = _41791 * sqrt(_29062);
                                                        float _29069 = 1.0 - (0.5 * _29062);
                                                        _41791 = float2((_41791.x * (-0.7373688220977783203125)) - (_41791.y * 0.675490319728851318359375), (_41791.x * 0.675490319728851318359375) + (_41791.y * (-0.7373688220977783203125)));
                                                        _41789 += _29069;
                                                        _41788 += (_29069 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28964 + (_29066 * _29041), _28990.xy, _28990.zw), _28791).xy, _28791));
                                                        _41787++;
                                                        continue;
                                                    }
                                                    _41790 = _41788 / _41789;
                                                    break;
                                                }
                                                float _41786;
                                                do
                                                {
                                                    int _29155 = int(_458._m22.z);
                                                    if (_29155 <= 0)
                                                    {
                                                        _41786 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_28964, _28990.xy, _28990.zw), _28791).xy, _28791);
                                                        break;
                                                    }
                                                    float2 _29178 = (_28964 / _458._m22.xy) + float2(0.5);
                                                    float2 _29179 = floor(_29178);
                                                    float2 _29184 = _29178 - _29179;
                                                    float2 _29187 = _29179 - float2(0.5);
                                                    bool _29191 = _29155 == 1;
                                                    if (_29191)
                                                    {
                                                        float2 _29194 = _29184 * 2.0;
                                                        _29139[0] = float2(3.0) - _29194;
                                                        _29139[1] = float2(1.0) + _29194;
                                                        _29140[0] = ((float2(2.0) - _29184) / _29139[0]) - float2(1.0);
                                                        _29140[1] = (_29184 / _29139[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _29221 = _29184 * 3.0;
                                                        _29139[0] = float2(4.0) - _29221;
                                                        _29139[1] = float2(7.0);
                                                        _29139[2] = float2(1.0) + _29221;
                                                        _29140[0] = ((float2(3.0) - (_29184 * 2.0)) / _29139[0]) - float2(2.0);
                                                        _29140[1] = (float2(3.0) + _29184) / _29139[1];
                                                        _29140[2] = (_29184 / _29139[2]) + float2(2.0);
                                                    }
                                                    int _43834 = _29191 ? 2 : 3;
                                                    int _41776;
                                                    float _41779;
                                                    _41779 = 0.0;
                                                    _41776 = 0;
                                                    float _41785;
                                                    for (; _41776 < _43834; _41779 = _41785, _41776++)
                                                    {
                                                        _41785 = _41779;
                                                        for (int _41782 = 0; _41782 < _43834; )
                                                        {
                                                            _41785 += ((_29139[_41782].x * _29139[_41776].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29187 + float2(_29140[_41782].x, _29140[_41776].y)), _28990.xy, _28990.zw), _28791).xy, _28791));
                                                            _41782++;
                                                            continue;
                                                        }
                                                    }
                                                    _41786 = _41779 * (_29191 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _41790 = _41786;
                                                break;
                                            } while(false);
                                            _41792 = _41790;
                                            break;
                                        }
                                        uint _28803 = _26064 - _27634;
                                        if (_28803 >= uint(_458._m21.w))
                                        {
                                            _41792 = 1.0;
                                            break;
                                        }
                                        float _28824 = _458._m27[_28803].w * length(_27536 - _458._m27[_28803].xyz);
                                        float3 _28842 = ((_27536 + (_7115 * (_28824 * _458._m25.x))) + (_26098 * (_28824 * _458._m25.y))) - _458._m27[_28803].xyz;
                                        float3 _28844 = abs(_28842);
                                        float _28846 = _28844.x;
                                        float _28848 = _28844.y;
                                        bool _28849 = _28846 >= _28848;
                                        bool _28857;
                                        if (_28849)
                                        {
                                            _28857 = _28846 >= _28844.z;
                                        }
                                        else
                                        {
                                            _28857 = _28849;
                                        }
                                        float _41756;
                                        int _41758;
                                        if (_28857)
                                        {
                                            _41758 = (_28842.x > 0.0) ? 0 : 1;
                                            _41756 = _28846;
                                        }
                                        else
                                        {
                                            float _28869 = _28844.z;
                                            bool _28870 = _28848 >= _28869;
                                            int _41759;
                                            if (_28870)
                                            {
                                                _41759 = (_28842.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _41759 = (_28842.z > 0.0) ? 4 : 5;
                                            }
                                            _41758 = _41759;
                                            _41756 = _28870 ? _28848 : _28869;
                                        }
                                        if (_41756 <= 0.0)
                                        {
                                            _41792 = 1.0;
                                            break;
                                        }
                                        float2 _28907 = float2(dot(_28842, _1449[_41758]), dot(_28842, _1458[_41758])) / float2(_41756 * _458._m24.z);
                                        float _28914 = _458._m28[_28803].z + (_458._m28[_28803].w / _41756);
                                        if (_28914 > 1.0)
                                        {
                                            _41792 = 1.0;
                                            break;
                                        }
                                        float2 _28932 = _458._m28[_28803].xy + (float2(float(spvSMod(_41758, 3)), float(_41758 / 3)) * _458._m24.xy);
                                        float2 _29327 = _28932 + (float2(0.5 + (0.5 * _28907.x), 0.5 - (0.5 * _28907.y)) * _458._m24.xy);
                                        float2 _29340 = _458._m22.xy * 0.5;
                                        float4 _29353 = float4(_28932 + _29340, (_28932 + _458._m24.xy) - _29340);
                                        float _41774;
                                        do
                                        {
                                            int _29370 = int(_458._m25.z);
                                            if (_29370 > 0)
                                            {
                                                float2 _29404 = _458._m22.xy * _458._m25.w;
                                                float _29406 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _458._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _29414 = 1.0 / float(_29370);
                                                float _41772;
                                                float _41773;
                                                float2 _41775;
                                                _41775 = float2(cos(_29406), sin(_29406));
                                                _41773 = 0.0;
                                                _41772 = 0.0;
                                                for (int _41771 = 0; _41771 < _29370; )
                                                {
                                                    float _29425 = (float(_41771) + 0.5) * _29414;
                                                    float2 _29429 = _41775 * sqrt(_29425);
                                                    float _29432 = 1.0 - (0.5 * _29425);
                                                    _41775 = float2((_41775.x * (-0.7373688220977783203125)) - (_41775.y * 0.675490319728851318359375), (_41775.x * 0.675490319728851318359375) + (_41775.y * (-0.7373688220977783203125)));
                                                    _41773 += _29432;
                                                    _41772 += (_29432 * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29327 + (_29429 * _29404), _29353.xy, _29353.zw), _28914).xy, _28914));
                                                    _41771++;
                                                    continue;
                                                }
                                                _41774 = _41772 / _41773;
                                                break;
                                            }
                                            float _41770;
                                            do
                                            {
                                                int _29518 = int(_458._m22.z);
                                                if (_29518 <= 0)
                                                {
                                                    _41770 = spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_29327, _29353.xy, _29353.zw), _28914).xy, _28914);
                                                    break;
                                                }
                                                float2 _29541 = (_29327 / _458._m22.xy) + float2(0.5);
                                                float2 _29542 = floor(_29541);
                                                float2 _29547 = _29541 - _29542;
                                                float2 _29550 = _29542 - float2(0.5);
                                                bool _29554 = _29518 == 1;
                                                if (_29554)
                                                {
                                                    float2 _29557 = _29547 * 2.0;
                                                    _29502[0] = float2(3.0) - _29557;
                                                    _29502[1] = float2(1.0) + _29557;
                                                    _29503[0] = ((float2(2.0) - _29547) / _29502[0]) - float2(1.0);
                                                    _29503[1] = (_29547 / _29502[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _29584 = _29547 * 3.0;
                                                    _29502[0] = float2(4.0) - _29584;
                                                    _29502[1] = float2(7.0);
                                                    _29502[2] = float2(1.0) + _29584;
                                                    _29503[0] = ((float2(3.0) - (_29547 * 2.0)) / _29502[0]) - float2(2.0);
                                                    _29503[1] = (float2(3.0) + _29547) / _29502[1];
                                                    _29503[2] = (_29547 / _29502[2]) + float2(2.0);
                                                }
                                                int _43837 = _29554 ? 2 : 3;
                                                int _41760;
                                                float _41763;
                                                _41763 = 0.0;
                                                _41760 = 0;
                                                float _41769;
                                                for (; _41760 < _43837; _41763 = _41769, _41760++)
                                                {
                                                    _41769 = _41763;
                                                    for (int _41766 = 0; _41766 < _43837; )
                                                    {
                                                        _41769 += ((_29502[_41766].x * _29502[_41760].y) * spvDepthCast(_478).sample_compare(_478Smplr, float3(fast::clamp(_458._m22.xy * (_29550 + float2(_29503[_41766].x, _29503[_41760].y)), _29353.xy, _29353.zw), _28914).xy, _28914));
                                                        _41766++;
                                                        continue;
                                                    }
                                                }
                                                _41770 = _41763 * (_29554 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _41774 = _41770;
                                            break;
                                        } while(false);
                                        _41792 = _41774;
                                        break;
                                    } while(false);
                                    _27543 = _41754 + ((_41755 - _28659) * _41792);
                                }
                                _41833 = _41754;
                                break;
                            } while(false);
                            _41834 = _41833;
                        }
                        else
                        {
                            float _29686 = (1200.0 / _22968) / (0.60000002384185791015625 + (6.0 * _4479._m1.y));
                            float _29693 = (-_29686) * _29686;
                            _41834 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_29693 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_29693 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_29693 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_29693 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_29693 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_29693 * 0.13495276868343353271484375));
                        }
                        float _23202 = dot(_7115, _26098);
                        _43487 = _23162 + ((_41834 * _26129) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _23202) * fast::clamp(0.300000011920928955078125 - _23202, 0.0, 1.0)) * _41188) * 2.0));
                    }
                    else
                    {
                        _43487 = _23162;
                    }
                }
                _41544 = _41575;
                _41509 = _41511;
            }
            else
            {
                _41544 = _23055;
                _41509 = _41510;
            }
            float _23229 = fast::clamp(_41185 * mix(_4479._m2.x, _4479._m2.y, _4479._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _23233 = reflect(-_7104, _41187);
            bool _29747 = _458._m29.x > 0.5;
            float3 _41374;
            float3 _41384;
            if (_29747)
            {
                float _29841 = (_458._m29.z * _41187.x) - (_458._m29.w * _41187.z);
                float _29854 = (_458._m29.w * _41187.x) + (_458._m29.z * _41187.z);
                float _29872 = 1.09254801273345947265625 * _29841;
                spvUnsafeArray<float, 9> _37313 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41187.y, 0.48860299587249755859375 * _29854, 0.48860299587249755859375 * _29841, _29872 * _41187.y, (1.09254801273345947265625 * _41187.y) * _29854, 0.3153919875621795654296875 * (((3.0 * _29854) * _29854) - 1.0), _29872 * _29854, 0.546274006366729736328125 * ((_29841 * _29841) - (_41187.y * _41187.y)) });
                spvUnsafeArray<float, 9> _29786 = _37313;
                float3 _41359;
                _41359 = float3(0.0);
                for (int _41358 = 0; _41358 < 9; )
                {
                    _41359 += (_3203.read(uint2((int2(496, 256) + int2(_41358, 0))), 0).xyz * _29786[_41358]);
                    _41358++;
                    continue;
                }
                float _29967 = _23233.x;
                float _29972 = _23233.z;
                float2 _30004 = float2((precise::atan2((_458._m29.z * _29967) - (_458._m29.w * _29972), -((_458._m29.w * _29967) + (_458._m29.z * _29972))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_23233.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _29936 = _23229 * 5.0;
                int _29939 = min(int(_29936), 4);
                float2 _30025 = (_30004 * float2(_3260[_29939].zw)) - float2(0.5);
                float2 _30027 = floor(_30025);
                float2 _30030 = _30025 - _30027;
                int _30033 = int(_30027.x);
                int _30036 = int(_30027.y);
                int _41360;
                if (_30033 < 0)
                {
                    _41360 = _30033 + _3260[_29939].z;
                }
                else
                {
                    _41360 = _30033;
                }
                int _41361;
                if (_41360 >= _3260[_29939].z)
                {
                    _41361 = _41360 - _3260[_29939].z;
                }
                else
                {
                    _41361 = _41360;
                }
                int _30056 = _41361 + 1;
                int _43838 = (_30056 == _3260[_29939].z) ? 0 : _30056;
                int _30071 = min((_30036 + 1), (_3260[_29939].w - 1));
                int _30073 = max(_30036, 0);
                float3 _30126 = float3(_30030.x);
                int _29946 = _29939 + 1;
                float2 _30158 = (_30004 * float2(_3260[_29946].zw)) - float2(0.5);
                float2 _30160 = floor(_30158);
                float2 _30163 = _30158 - _30160;
                int _30166 = int(_30160.x);
                int _30169 = int(_30160.y);
                int _41367;
                if (_30166 < 0)
                {
                    _41367 = _30166 + _3260[_29946].z;
                }
                else
                {
                    _41367 = _30166;
                }
                int _41368;
                if (_41367 >= _3260[_29946].z)
                {
                    _41368 = _41367 - _3260[_29946].z;
                }
                else
                {
                    _41368 = _41367;
                }
                int _30189 = _41368 + 1;
                int _43839 = (_30189 == _3260[_29946].z) ? 0 : _30189;
                int _30204 = min((_30169 + 1), (_3260[_29946].w - 1));
                int _30206 = max(_30169, 0);
                float3 _30259 = float3(_30163.x);
                float3 _29961 = mix(mix(mix(_3203.read(uint2((_3260[_29939].xy + int2(_41361, _30073))), 0).xyz, _3203.read(uint2((_3260[_29939].xy + int2(_43838, _30073))), 0).xyz, _30126), mix(_3203.read(uint2((_3260[_29939].xy + int2(_41361, _30071))), 0).xyz, _3203.read(uint2((_3260[_29939].xy + int2(_43838, _30071))), 0).xyz, _30126), float3(_30030.y)), mix(mix(_3203.read(uint2((_3260[_29946].xy + int2(_41368, _30206))), 0).xyz, _3203.read(uint2((_3260[_29946].xy + int2(_43839, _30206))), 0).xyz, _30259), mix(_3203.read(uint2((_3260[_29946].xy + int2(_41368, _30204))), 0).xyz, _3203.read(uint2((_3260[_29946].xy + int2(_43839, _30204))), 0).xyz, _30259), float3(_30163.y)), float3(_29936 - float(_29939))) * _458._m29.y;
                _41384 = _29961;
                _41374 = fast::max(_41359, float3(0.0)) * _458._m29.y;
            }
            else
            {
                float3 _30287 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41187.y * 0.5) + 0.5)) * _458._m8.w;
                _41384 = mix(mix(_458._m9.xyz, _458._m8.xyz, float3((_23233.y * 0.5) + 0.5)) * _458._m8.w, _30287, float3(_23229));
                _41374 = _30287;
            }
            float3 _41475;
            if (_458._m34.y > 0.5)
            {
                int _30424 = int(_458._m34.y);
                int _30427 = int(_458._m34.x);
                float3 _41382;
                _41382 = _41374;
                float3 _43480;
                for (int _41381 = 0; _41381 < _30424; _41382 = _43480, _41381++)
                {
                    int _30439 = 8 * (_30427 + _41381);
                    float4 _30648 = as_type<float4>(_1954._m0[_30439 + 3]);
                    float4 _30692 = as_type<float4>(_1954._m0[_30439]);
                    float4 _30698 = as_type<float4>(_1954._m0[_30439 + 1]);
                    float4 _30704 = as_type<float4>(_1954._m0[_30439 + 2]);
                    float3 _30666 = _30692.xyz;
                    float _30670 = _30692.w;
                    float3 _30673 = _30698.xyz;
                    float _30677 = _30698.w;
                    float3 _30680 = _30704.xyz;
                    float _30684 = _30704.w;
                    float3 _30686 = float3(dot(_30666, in.m_4236) + _30670, dot(_30673, in.m_4236) + _30677, dot(_30680, in.m_4236) + _30684);
                    float3 _30448 = _30648.xyz;
                    float _30450 = _30648.w;
                    float _41597;
                    do
                    {
                        float3 _30716 = _30448 - abs(_30686);
                        float _30724 = fast::min(_30716.x, fast::min(_30716.y, _30716.z));
                        if (_30724 <= 0.0)
                        {
                            _41597 = 0.0;
                            break;
                        }
                        if (_30450 <= 0.0)
                        {
                            _41597 = 1.0;
                            break;
                        }
                        float _30736 = fast::min(_30724 / _30450, 1.0);
                        _41597 = (_30736 * _30736) * (3.0 - (2.0 * _30736));
                        break;
                    } while(false);
                    if (_41597 <= 0.0)
                    {
                        _43480 = _41382;
                        continue;
                    }
                    float3 _30459 = as_type<float4>(_1954._m0[_30439 + 4]).xyz;
                    float4 _30757 = as_type<float4>(_1954._m0[_30439 + 5]);
                    int _30763 = int(((device uint*)&_1954._m0[_30439 + 6])[0u]);
                    float _30773 = dot(_30666, _41187);
                    float _30779 = dot(_30673, _41187);
                    float _30785 = dot(_30680, _41187);
                    float3 _30786 = float3(_30773, _30779, _30785);
                    float3 _30479 = (in.m_4236 + (_41187 * _30757.x)) + (_7104 * _30757.y);
                    float3 _30498 = fast::clamp((((float3(dot(_30666, _30479) + _30670, dot(_30673, _30479) + _30677, dot(_30680, _30479) + _30684) + _30448) / fast::max(_30448 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _30459) - float3(0.5), float3(0.0), _30459 - float3(1.0));
                    int3 _30500 = int3(_30459);
                    int3 _30507 = min(int3(_30498), max((_30500 - int3(2)), int3(0)));
                    float3 _30511 = _30498 - float3(_30507);
                    float _30866 = 0.48860299587249755859375 * _30779;
                    float _30869 = 0.48860299587249755859375 * _30785;
                    float _30872 = 0.48860299587249755859375 * _30773;
                    float _30877 = 1.09254801273345947265625 * _30773;
                    float _30880 = _30877 * _30779;
                    float _30886 = (1.09254801273345947265625 * _30779) * _30785;
                    float _30894 = 0.3153919875621795654296875 * (((3.0 * _30785) * _30785) - 1.0);
                    float _30900 = _30877 * _30785;
                    float _30914 = 0.546274006366729736328125 * ((_30773 * _30773) - (_30779 * _30779));
                    int3 _30933 = _30500 - int3(1);
                    int3 _30934 = min(_30507, _30933);
                    int _30939 = _30500.x;
                    int _30943 = _30500.y;
                    int _30951 = _30763 + ((_30934.x + (_30939 * (_30934.y + (_30943 * _30934.z)))) * 4);
                    float3 _30954 = float3(1.0) - _30511;
                    float3 _30972 = (((((float3(_30934) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _30982 = dot(_30972 * rsqrt(fast::max(dot(_30972, _30972), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    float _30985 = _30954.x;
                    float _30987 = _30954.y;
                    float _30988 = _30985 * _30987;
                    float _30990 = _30954.z;
                    int _31014 = _30951 + 3;
                    float _31000 = ((_30988 * _30990) * ((0.25 * (_30982 * _30982)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31014])[1u])).y > 0.5);
                    int _31044 = _30951 + 1;
                    int _31048 = _30951 + 2;
                    float2 _31060 = float2(as_type<half2>(_1954._m0[_30951].y));
                    float2 _31069 = float2(as_type<half2>(_1954._m0[_31044].x));
                    float2 _31078 = float2(as_type<half2>(_1954._m0[_31044].w));
                    float2 _31087 = float2(as_type<half2>(_1954._m0[_31048].z));
                    float3 _31175 = (((((((float3(float2(as_type<half2>(_1954._m0[_30951].x)), _31060.x) * 0.2820949852466583251953125) + (float3(_31060.y, float2(as_type<half2>(_1954._m0[_30951].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_30951].w)), _31069.x) * _30869)) + (float3(_31069.y, float2(as_type<half2>(_1954._m0[_31044].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_31044].z)), _31078.x) * _30880)) + (float3(_31078.y, float2(as_type<half2>(_1954._m0[_31048].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_31048].y)), _31087.x) * _30894)) + (float3(_31087.y, float2(as_type<half2>(_1954._m0[_31048].w))) * _30900);
                    int3 _31203 = min((_30507 + int3(1, 0, 0)), _30933);
                    int _31220 = _30763 + ((_31203.x + (_30939 * (_31203.y + (_30943 * _31203.z)))) * 4);
                    float3 _31241 = (((((float3(_31203) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _31251 = dot(_31241 * rsqrt(fast::max(dot(_31241, _31241), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    float _31257 = _30511.x * _30987;
                    int _31283 = _31220 + 3;
                    float _31269 = ((_31257 * _30990) * ((0.25 * (_31251 * _31251)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31283])[1u])).y > 0.5);
                    int _31313 = _31220 + 1;
                    int _31317 = _31220 + 2;
                    float2 _31329 = float2(as_type<half2>(_1954._m0[_31220].y));
                    float2 _31338 = float2(as_type<half2>(_1954._m0[_31313].x));
                    float2 _31347 = float2(as_type<half2>(_1954._m0[_31313].w));
                    float2 _31356 = float2(as_type<half2>(_1954._m0[_31317].z));
                    float3 _31444 = (((((((float3(float2(as_type<half2>(_1954._m0[_31220].x)), _31329.x) * 0.2820949852466583251953125) + (float3(_31329.y, float2(as_type<half2>(_1954._m0[_31220].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_31220].w)), _31338.x) * _30869)) + (float3(_31338.y, float2(as_type<half2>(_1954._m0[_31313].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_31313].z)), _31347.x) * _30880)) + (float3(_31347.y, float2(as_type<half2>(_1954._m0[_31317].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_31317].y)), _31356.x) * _30894)) + (float3(_31356.y, float2(as_type<half2>(_1954._m0[_31317].w))) * _30900);
                    int3 _31472 = min((_30507 + int3(0, 1, 0)), _30933);
                    int _31489 = _30763 + ((_31472.x + (_30939 * (_31472.y + (_30943 * _31472.z)))) * 4);
                    float3 _31510 = (((((float3(_31472) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _31520 = dot(_31510 * rsqrt(fast::max(dot(_31510, _31510), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    float _31526 = _30985 * _30511.y;
                    int _31552 = _31489 + 3;
                    float _31538 = ((_31526 * _30990) * ((0.25 * (_31520 * _31520)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31552])[1u])).y > 0.5);
                    int _31582 = _31489 + 1;
                    int _31586 = _31489 + 2;
                    float2 _31598 = float2(as_type<half2>(_1954._m0[_31489].y));
                    float2 _31607 = float2(as_type<half2>(_1954._m0[_31582].x));
                    float2 _31616 = float2(as_type<half2>(_1954._m0[_31582].w));
                    float2 _31625 = float2(as_type<half2>(_1954._m0[_31586].z));
                    float3 _31713 = (((((((float3(float2(as_type<half2>(_1954._m0[_31489].x)), _31598.x) * 0.2820949852466583251953125) + (float3(_31598.y, float2(as_type<half2>(_1954._m0[_31489].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_31489].w)), _31607.x) * _30869)) + (float3(_31607.y, float2(as_type<half2>(_1954._m0[_31582].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_31582].z)), _31616.x) * _30880)) + (float3(_31616.y, float2(as_type<half2>(_1954._m0[_31586].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_31586].y)), _31625.x) * _30894)) + (float3(_31625.y, float2(as_type<half2>(_1954._m0[_31586].w))) * _30900);
                    int3 _31741 = min((_30507 + int3(1, 1, 0)), _30933);
                    int _31758 = _30763 + ((_31741.x + (_30939 * (_31741.y + (_30943 * _31741.z)))) * 4);
                    float3 _31779 = (((((float3(_31741) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _31789 = dot(_31779 * rsqrt(fast::max(dot(_31779, _31779), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    float _31795 = _30511.x * _30511.y;
                    int _31821 = _31758 + 3;
                    float _31807 = ((_31795 * _30990) * ((0.25 * (_31789 * _31789)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_31821])[1u])).y > 0.5);
                    int _31851 = _31758 + 1;
                    int _31855 = _31758 + 2;
                    float2 _31867 = float2(as_type<half2>(_1954._m0[_31758].y));
                    float2 _31876 = float2(as_type<half2>(_1954._m0[_31851].x));
                    float2 _31885 = float2(as_type<half2>(_1954._m0[_31851].w));
                    float2 _31894 = float2(as_type<half2>(_1954._m0[_31855].z));
                    float3 _31982 = (((((((float3(float2(as_type<half2>(_1954._m0[_31758].x)), _31867.x) * 0.2820949852466583251953125) + (float3(_31867.y, float2(as_type<half2>(_1954._m0[_31758].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_31758].w)), _31876.x) * _30869)) + (float3(_31876.y, float2(as_type<half2>(_1954._m0[_31851].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_31851].z)), _31885.x) * _30880)) + (float3(_31885.y, float2(as_type<half2>(_1954._m0[_31855].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_31855].y)), _31894.x) * _30894)) + (float3(_31894.y, float2(as_type<half2>(_1954._m0[_31855].w))) * _30900);
                    int3 _32010 = min((_30507 + int3(0, 0, 1)), _30933);
                    int _32027 = _30763 + ((_32010.x + (_30939 * (_32010.y + (_30943 * _32010.z)))) * 4);
                    float3 _32048 = (((((float3(_32010) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _32058 = dot(_32048 * rsqrt(fast::max(dot(_32048, _32048), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    int _32090 = _32027 + 3;
                    float _32076 = ((_30988 * _30511.z) * ((0.25 * (_32058 * _32058)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32090])[1u])).y > 0.5);
                    int _32120 = _32027 + 1;
                    int _32124 = _32027 + 2;
                    float2 _32136 = float2(as_type<half2>(_1954._m0[_32027].y));
                    float2 _32145 = float2(as_type<half2>(_1954._m0[_32120].x));
                    float2 _32154 = float2(as_type<half2>(_1954._m0[_32120].w));
                    float2 _32163 = float2(as_type<half2>(_1954._m0[_32124].z));
                    float3 _32251 = (((((((float3(float2(as_type<half2>(_1954._m0[_32027].x)), _32136.x) * 0.2820949852466583251953125) + (float3(_32136.y, float2(as_type<half2>(_1954._m0[_32027].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_32027].w)), _32145.x) * _30869)) + (float3(_32145.y, float2(as_type<half2>(_1954._m0[_32120].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_32120].z)), _32154.x) * _30880)) + (float3(_32154.y, float2(as_type<half2>(_1954._m0[_32124].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_32124].y)), _32163.x) * _30894)) + (float3(_32163.y, float2(as_type<half2>(_1954._m0[_32124].w))) * _30900);
                    float4 _30578 = (((float4((_31175 + (float3(float2(as_type<half2>(_1954._m0[_31014].x)), float2(as_type<half2>(_1954._m0[_31014].y)).x) * _30914)) * _31000, _31000) + float4((_31444 + (float3(float2(as_type<half2>(_1954._m0[_31283].x)), float2(as_type<half2>(_1954._m0[_31283].y)).x) * _30914)) * _31269, _31269)) + float4((_31713 + (float3(float2(as_type<half2>(_1954._m0[_31552].x)), float2(as_type<half2>(_1954._m0[_31552].y)).x) * _30914)) * _31538, _31538)) + float4((_31982 + (float3(float2(as_type<half2>(_1954._m0[_31821].x)), float2(as_type<half2>(_1954._m0[_31821].y)).x) * _30914)) * _31807, _31807)) + float4((_32251 + (float3(float2(as_type<half2>(_1954._m0[_32090].x)), float2(as_type<half2>(_1954._m0[_32090].y)).x) * _30914)) * _32076, _32076);
                    int3 _32279 = min((_30507 + int3(1, 0, 1)), _30933);
                    int _32296 = _30763 + ((_32279.x + (_30939 * (_32279.y + (_30943 * _32279.z)))) * 4);
                    float3 _32317 = (((((float3(_32279) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _32327 = dot(_32317 * rsqrt(fast::max(dot(_32317, _32317), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    int _32359 = _32296 + 3;
                    float _32345 = ((_31257 * _30511.z) * ((0.25 * (_32327 * _32327)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32359])[1u])).y > 0.5);
                    int _32389 = _32296 + 1;
                    int _32393 = _32296 + 2;
                    float2 _32405 = float2(as_type<half2>(_1954._m0[_32296].y));
                    float2 _32414 = float2(as_type<half2>(_1954._m0[_32389].x));
                    float2 _32423 = float2(as_type<half2>(_1954._m0[_32389].w));
                    float2 _32432 = float2(as_type<half2>(_1954._m0[_32393].z));
                    float3 _32520 = (((((((float3(float2(as_type<half2>(_1954._m0[_32296].x)), _32405.x) * 0.2820949852466583251953125) + (float3(_32405.y, float2(as_type<half2>(_1954._m0[_32296].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_32296].w)), _32414.x) * _30869)) + (float3(_32414.y, float2(as_type<half2>(_1954._m0[_32389].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_32389].z)), _32423.x) * _30880)) + (float3(_32423.y, float2(as_type<half2>(_1954._m0[_32393].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_32393].y)), _32432.x) * _30894)) + (float3(_32432.y, float2(as_type<half2>(_1954._m0[_32393].w))) * _30900);
                    int3 _32548 = min((_30507 + int3(0, 1, 1)), _30933);
                    int _32565 = _30763 + ((_32548.x + (_30939 * (_32548.y + (_30943 * _32548.z)))) * 4);
                    float3 _32586 = (((((float3(_32548) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _32596 = dot(_32586 * rsqrt(fast::max(dot(_32586, _32586), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    int _32628 = _32565 + 3;
                    float _32614 = ((_31526 * _30511.z) * ((0.25 * (_32596 * _32596)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32628])[1u])).y > 0.5);
                    int _32658 = _32565 + 1;
                    int _32662 = _32565 + 2;
                    float2 _32674 = float2(as_type<half2>(_1954._m0[_32565].y));
                    float2 _32683 = float2(as_type<half2>(_1954._m0[_32658].x));
                    float2 _32692 = float2(as_type<half2>(_1954._m0[_32658].w));
                    float2 _32701 = float2(as_type<half2>(_1954._m0[_32662].z));
                    float3 _32789 = (((((((float3(float2(as_type<half2>(_1954._m0[_32565].x)), _32674.x) * 0.2820949852466583251953125) + (float3(_32674.y, float2(as_type<half2>(_1954._m0[_32565].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_32565].w)), _32683.x) * _30869)) + (float3(_32683.y, float2(as_type<half2>(_1954._m0[_32658].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_32658].z)), _32692.x) * _30880)) + (float3(_32692.y, float2(as_type<half2>(_1954._m0[_32662].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_32662].y)), _32701.x) * _30894)) + (float3(_32701.y, float2(as_type<half2>(_1954._m0[_32662].w))) * _30900);
                    int3 _32817 = min((_30507 + int3(1)), _30933);
                    int _32834 = _30763 + ((_32817.x + (_30939 * (_32817.y + (_30943 * _32817.z)))) * 4);
                    float3 _32855 = (((((float3(_32817) + float3(0.5)) / _30459) * _30448) * 2.0) - _30448) - _30686;
                    float _32865 = dot(_32855 * rsqrt(fast::max(dot(_32855, _32855), 1.0000000133514319600180897396058e-10)), _30786) + 1.0;
                    int _32897 = _32834 + 3;
                    float _32883 = ((_31795 * _30511.z) * ((0.25 * (_32865 * _32865)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_32897])[1u])).y > 0.5);
                    int _32927 = _32834 + 1;
                    int _32931 = _32834 + 2;
                    float2 _32943 = float2(as_type<half2>(_1954._m0[_32834].y));
                    float2 _32952 = float2(as_type<half2>(_1954._m0[_32927].x));
                    float2 _32961 = float2(as_type<half2>(_1954._m0[_32927].w));
                    float2 _32970 = float2(as_type<half2>(_1954._m0[_32931].z));
                    float3 _33058 = (((((((float3(float2(as_type<half2>(_1954._m0[_32834].x)), _32943.x) * 0.2820949852466583251953125) + (float3(_32943.y, float2(as_type<half2>(_1954._m0[_32834].z))) * _30866)) + (float3(float2(as_type<half2>(_1954._m0[_32834].w)), _32952.x) * _30869)) + (float3(_32952.y, float2(as_type<half2>(_1954._m0[_32927].y))) * _30872)) + (float3(float2(as_type<half2>(_1954._m0[_32927].z)), _32961.x) * _30880)) + (float3(_32961.y, float2(as_type<half2>(_1954._m0[_32931].x))) * _30886)) + (float3(float2(as_type<half2>(_1954._m0[_32931].y)), _32970.x) * _30894)) + (float3(_32970.y, float2(as_type<half2>(_1954._m0[_32931].w))) * _30900);
                    float4 _30617 = ((_30578 + float4((_32520 + (float3(float2(as_type<half2>(_1954._m0[_32359].x)), float2(as_type<half2>(_1954._m0[_32359].y)).x) * _30914)) * _32345, _32345)) + float4((_32789 + (float3(float2(as_type<half2>(_1954._m0[_32628].x)), float2(as_type<half2>(_1954._m0[_32628].y)).x) * _30914)) * _32614, _32614)) + float4((_33058 + (float3(float2(as_type<half2>(_1954._m0[_32897].x)), float2(as_type<half2>(_1954._m0[_32897].y)).x) * _30914)) * _32883, _32883);
                    float _30621 = _30617.w;
                    float3 _43481;
                    if (_30621 > 9.9999997473787516355514526367188e-06)
                    {
                        _43481 = mix(_41382, (fast::max(_30617.xyz, float3(0.0)) / float3(_30621)) * _30757.z, float3(_41597));
                    }
                    else
                    {
                        _43481 = _41382;
                    }
                    _43480 = _43481;
                }
                _41475 = _41382;
            }
            else
            {
                _41475 = _41374;
            }
            float3 _41496;
            if (_458._m34.x > 0.5)
            {
                int _33106 = int(_458._m34.x);
                float _41387;
                float3 _41453;
                _41453 = float3(0.0);
                _41387 = 0.0;
                float _43485;
                float3 _43486;
                for (int _41386 = 0; _41386 < _33106; _41453 = _43486, _41387 = _43485, _41386++)
                {
                    if (_41387 > 0.999000012874603271484375)
                    {
                        break;
                    }
                    int _33118 = _41386 * 8;
                    float4 _33233 = as_type<float4>(_1954._m0[_33118]);
                    float4 _33239 = as_type<float4>(_1954._m0[_33118 + 1]);
                    float4 _33245 = as_type<float4>(_1954._m0[_33118 + 2]);
                    float3 _33207 = _33233.xyz;
                    float3 _33214 = _33239.xyz;
                    float3 _33221 = _33245.xyz;
                    float3 _33227 = float3(dot(_33207, in.m_4236) + _33233.w, dot(_33214, in.m_4236) + _33239.w, dot(_33221, in.m_4236) + _33245.w);
                    float4 _33251 = as_type<float4>(_1954._m0[_33118 + 3]);
                    float _33129 = _33251.w;
                    float _41388;
                    do
                    {
                        float3 _33263 = _33251.xyz - abs(_33227);
                        float _33271 = fast::min(_33263.x, fast::min(_33263.y, _33263.z));
                        if (_33271 <= 0.0)
                        {
                            _41388 = 0.0;
                            break;
                        }
                        if (_33129 <= 0.0)
                        {
                            _41388 = 1.0;
                            break;
                        }
                        float _33283 = fast::min(_33271 / _33129, 1.0);
                        _41388 = (_33283 * _33283) * (3.0 - (2.0 * _33283));
                        break;
                    } while(false);
                    if (_41388 <= 0.0)
                    {
                        _43486 = _41453;
                        _43485 = _41387;
                        continue;
                    }
                    float4 _33298 = as_type<float4>(_1954._m0[_33118 + 4]);
                    float4 _33304 = as_type<float4>(_1954._m0[_33118 + 5]);
                    float3 _33327 = float3(dot(_33207, _23233), dot(_33214, _23233), dot(_33221, _23233));
                    float3 _41390;
                    if (_33298.w > 0.5)
                    {
                        float3 _33151 = _33298.xyz;
                        float3 _33357 = -_33151;
                        float3 _33359 = fast::clamp(_33227, _33357, _33151);
                        float3 _33369 = step(float3(9.9999999747524270787835121154785e-07), abs(_33327));
                        float3 _33379 = mix(float3(1000000015047466219876688855040.0), (mix(_33357, _33151, step(float3(0.0), _33327)) - _33359) / mix(float3(9.9999999747524270787835121154785e-07), _33327, _33369), _33369);
                        float3 _33395 = (_33359 + (_33327 * fast::max(fast::min(_33379.x, fast::min(_33379.y, _33379.z)), 0.0))) - _33304.xyz;
                        float3 _41389;
                        if (dot(_33395, _33395) > 9.9999999600419720025001879548654e-13)
                        {
                            _41389 = fast::normalize(_33395);
                        }
                        else
                        {
                            _41389 = _33327;
                        }
                        _41390 = _41389;
                    }
                    else
                    {
                        _41390 = _33327;
                    }
                    int _33412 = int(((device uint*)&_1954._m0[_33118 + 6])[0u]);
                    float2 _33462 = float2((precise::atan2(_41390.x, -_41390.z) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_41390.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                    float _33428 = _23229 * 5.0;
                    int _33431 = min(int(_33428), 4);
                    int _33502 = _33412 + _2025[_33431].x;
                    float2 _33509 = (_33462 * float2(_2025[_33431].yz)) - float2(0.5);
                    float2 _33511 = floor(_33509);
                    float2 _33514 = _33509 - _33511;
                    int _33517 = int(_33511.x);
                    int _33520 = int(_33511.y);
                    int _41391;
                    if (_33517 < 0)
                    {
                        _41391 = _33517 + _2025[_33431].y;
                    }
                    else
                    {
                        _41391 = _33517;
                    }
                    int _41392;
                    if (_41391 >= _2025[_33431].y)
                    {
                        _41392 = _41391 - _2025[_33431].y;
                    }
                    else
                    {
                        _41392 = _41391;
                    }
                    int _33540 = _41392 + 1;
                    int _43840 = (_33540 == _2025[_33431].y) ? 0 : _33540;
                    int _33608 = _33502 + (max(_33520, 0) * _2025[_33431].y);
                    int _33610 = _33608 + _41392;
                    int _33612 = _33610 >> 1;
                    uint2 _41398;
                    if ((_33610 & 1) == 0)
                    {
                        _41398 = _1954._m0[_33612].xy;
                    }
                    else
                    {
                        _41398 = _1954._m0[_33612].zw;
                    }
                    int _33648 = _33608 + _43840;
                    int _33650 = _33648 >> 1;
                    uint2 _41400;
                    if ((_33648 & 1) == 0)
                    {
                        _41400 = _1954._m0[_33650].xy;
                    }
                    else
                    {
                        _41400 = _1954._m0[_33650].zw;
                    }
                    int _33684 = _33502 + (min((_33520 + 1), (_2025[_33431].z - 1)) * _2025[_33431].y);
                    int _33686 = _33684 + _41392;
                    int _33688 = _33686 >> 1;
                    uint2 _41403;
                    if ((_33686 & 1) == 0)
                    {
                        _41403 = _1954._m0[_33688].xy;
                    }
                    else
                    {
                        _41403 = _1954._m0[_33688].zw;
                    }
                    int _33724 = _33684 + _43840;
                    int _33726 = _33724 >> 1;
                    uint2 _41404;
                    if ((_33724 & 1) == 0)
                    {
                        _41404 = _1954._m0[_33726].xy;
                    }
                    else
                    {
                        _41404 = _1954._m0[_33726].zw;
                    }
                    float3 _33586 = float3(_33514.x);
                    int _33437 = _33431 + 1;
                    int _33789 = _33412 + _2025[_33437].x;
                    float2 _33796 = (_33462 * float2(_2025[_33437].yz)) - float2(0.5);
                    float2 _33798 = floor(_33796);
                    float2 _33801 = _33796 - _33798;
                    int _33804 = int(_33798.x);
                    int _33807 = int(_33798.y);
                    int _41405;
                    if (_33804 < 0)
                    {
                        _41405 = _33804 + _2025[_33437].y;
                    }
                    else
                    {
                        _41405 = _33804;
                    }
                    int _41406;
                    if (_41405 >= _2025[_33437].y)
                    {
                        _41406 = _41405 - _2025[_33437].y;
                    }
                    else
                    {
                        _41406 = _41405;
                    }
                    int _33827 = _41406 + 1;
                    int _43841 = (_33827 == _2025[_33437].y) ? 0 : _33827;
                    int _33895 = _33789 + (max(_33807, 0) * _2025[_33437].y);
                    int _33897 = _33895 + _41406;
                    int _33899 = _33897 >> 1;
                    uint2 _41412;
                    if ((_33897 & 1) == 0)
                    {
                        _41412 = _1954._m0[_33899].xy;
                    }
                    else
                    {
                        _41412 = _1954._m0[_33899].zw;
                    }
                    int _33935 = _33895 + _43841;
                    int _33937 = _33935 >> 1;
                    uint2 _41414;
                    if ((_33935 & 1) == 0)
                    {
                        _41414 = _1954._m0[_33937].xy;
                    }
                    else
                    {
                        _41414 = _1954._m0[_33937].zw;
                    }
                    int _33971 = _33789 + (min((_33807 + 1), (_2025[_33437].z - 1)) * _2025[_33437].y);
                    int _33973 = _33971 + _41406;
                    int _33975 = _33973 >> 1;
                    uint2 _41417;
                    if ((_33973 & 1) == 0)
                    {
                        _41417 = _1954._m0[_33975].xy;
                    }
                    else
                    {
                        _41417 = _1954._m0[_33975].zw;
                    }
                    int _34011 = _33971 + _43841;
                    int _34013 = _34011 >> 1;
                    uint2 _41418;
                    if ((_34011 & 1) == 0)
                    {
                        _41418 = _1954._m0[_34013].xy;
                    }
                    else
                    {
                        _41418 = _1954._m0[_34013].zw;
                    }
                    float3 _33873 = float3(_33801.x);
                    float3 _33167 = mix(mix(mix(float3(float2(as_type<half2>(_41398.x)), float2(as_type<half2>(_41398.y)).x), float3(float2(as_type<half2>(_41400.x)), float2(as_type<half2>(_41400.y)).x), _33586), mix(float3(float2(as_type<half2>(_41403.x)), float2(as_type<half2>(_41403.y)).x), float3(float2(as_type<half2>(_41404.x)), float2(as_type<half2>(_41404.y)).x), _33586), float3(_33514.y)), mix(mix(float3(float2(as_type<half2>(_41412.x)), float2(as_type<half2>(_41412.y)).x), float3(float2(as_type<half2>(_41414.x)), float2(as_type<half2>(_41414.y)).x), _33873), mix(float3(float2(as_type<half2>(_41417.x)), float2(as_type<half2>(_41417.y)).x), float3(float2(as_type<half2>(_41418.x)), float2(as_type<half2>(_41418.y)).x), _33873), float3(_33801.y)), float3(_33428 - float(_33431))) * _33304.w;
                    float _33171 = _41388 * (1.0 - _41387);
                    _43486 = _41453 + (_33167 * _33171);
                    _43485 = _41387 + _33171;
                }
                _41496 = _41453 + (_41384 * (1.0 - _41387));
            }
            else
            {
                _41496 = _41384;
            }
            float2 _41497;
            if (_29747)
            {
                _41497 = _3304.sample(_3306, (((float2(_22914, _23229) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _34080 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _23229) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _34082 = _34080.x;
                _41497 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_34082 * _34082, exp2((-9.27999973297119140625) * _22914)) * _34082) + _34080.y)) + _34080.zw;
            }
            float3 _23250 = (_22922 * _41497.x) + float3(_41497.y);
            float3 _23268 = _41544 + ((_23250 * _41496) * _41184);
            _42952 = _23268;
            _42315 = ((_41098 * (1.0 - _41186)) * ((_41509 * (float3(1.0) - _22922)) + (((float3(1.0) - _23250) * _41475) * _41184))) + _23268;
        }
        _42943 = _42952;
        _42311 = _42315;
    }
    float4 _7505 = _7500.sample(_3205, _6779);
    float _7523 = -length(_7103);
    float _42520;
    if (_458._m9.w != 0.0)
    {
        float _7547 = _458._m9.w * (in.m_4236 - _458._m6.xyz).y;
        float _42517;
        if (abs(_7547) < 9.9999997473787516355514526367188e-05)
        {
            _42517 = 1.0 - (0.5 * _7547);
        }
        else
        {
            _42517 = (1.0 - exp(fast::min(-_7547, 60.0))) / _7547;
        }
        _42520 = 1.0 - exp((_7523 * (_458._m7.w * exp(fast::min((-_458._m9.w) * (_458._m6.y - _458._m6.w), 30.0)))) * _42517);
    }
    else
    {
        _42520 = 1.0 - exp(_7523 * _458._m7.w);
    }
    float3 _42938;
    if (_458._m34.z > 0.5)
    {
        float3 _42726;
        if (_458._m29.x > 0.5)
        {
            float _34158 = (_458._m29.z * _41116.x) - (_458._m29.w * _41116.z);
            float _34171 = (_458._m29.w * _41116.x) + (_458._m29.z * _41116.z);
            float _34189 = 1.09254801273345947265625 * _34158;
            spvUnsafeArray<float, 9> _37175 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _41116.y, 0.48860299587249755859375 * _34171, 0.48860299587249755859375 * _34158, _34189 * _41116.y, (1.09254801273345947265625 * _41116.y) * _34171, 0.3153919875621795654296875 * (((3.0 * _34171) * _34171) - 1.0), _34189 * _34171, 0.546274006366729736328125 * ((_34158 * _34158) - (_41116.y * _41116.y)) });
            spvUnsafeArray<float, 9> _34103 = _37175;
            float3 _42725;
            _42725 = float3(0.0);
            for (int _42724 = 0; _42724 < 9; )
            {
                _42725 += (_3203.read(uint2((int2(496, 256) + int2(_42724, 0))), 0).xyz * _34103[_42724]);
                _42724++;
                continue;
            }
            _42726 = fast::max(_42725, float3(0.0)) * _458._m29.y;
        }
        else
        {
            _42726 = mix(_458._m9.xyz, _458._m8.xyz, float3((_41116.y * 0.5) + 0.5)) * _458._m8.w;
        }
        float3 _42731;
        if (_458._m34.y > 0.5)
        {
            int _34366 = int(_458._m34.y);
            int _34369 = int(_458._m34.x);
            float3 _42730;
            _42730 = _42726;
            float3 _43581;
            for (int _42729 = 0; _42729 < _34366; _42730 = _43581, _42729++)
            {
                int _34381 = 8 * (_34369 + _42729);
                float4 _34590 = as_type<float4>(_1954._m0[_34381 + 3]);
                float4 _34634 = as_type<float4>(_1954._m0[_34381]);
                float4 _34640 = as_type<float4>(_1954._m0[_34381 + 1]);
                float4 _34646 = as_type<float4>(_1954._m0[_34381 + 2]);
                float3 _34608 = _34634.xyz;
                float _34612 = _34634.w;
                float3 _34615 = _34640.xyz;
                float _34619 = _34640.w;
                float3 _34622 = _34646.xyz;
                float _34626 = _34646.w;
                float3 _34628 = float3(dot(_34608, in.m_4236) + _34612, dot(_34615, in.m_4236) + _34619, dot(_34622, in.m_4236) + _34626);
                float3 _34390 = _34590.xyz;
                float _34392 = _34590.w;
                float _43260;
                do
                {
                    float3 _34658 = _34390 - abs(_34628);
                    float _34666 = fast::min(_34658.x, fast::min(_34658.y, _34658.z));
                    if (_34666 <= 0.0)
                    {
                        _43260 = 0.0;
                        break;
                    }
                    if (_34392 <= 0.0)
                    {
                        _43260 = 1.0;
                        break;
                    }
                    float _34678 = fast::min(_34666 / _34392, 1.0);
                    _43260 = (_34678 * _34678) * (3.0 - (2.0 * _34678));
                    break;
                } while(false);
                if (_43260 <= 0.0)
                {
                    _43581 = _42730;
                    continue;
                }
                float3 _34401 = as_type<float4>(_1954._m0[_34381 + 4]).xyz;
                float4 _34699 = as_type<float4>(_1954._m0[_34381 + 5]);
                int _34705 = int(((device uint*)&_1954._m0[_34381 + 6])[0u]);
                float _34715 = dot(_34608, _41116);
                float _34721 = dot(_34615, _41116);
                float _34727 = dot(_34622, _41116);
                float3 _34728 = float3(_34715, _34721, _34727);
                float3 _34421 = (in.m_4236 + (_41116 * _34699.x)) + (_7104 * _34699.y);
                float3 _34440 = fast::clamp((((float3(dot(_34608, _34421) + _34612, dot(_34615, _34421) + _34619, dot(_34622, _34421) + _34626) + _34390) / fast::max(_34390 * 2.0, float3(9.9999999747524270787835121154785e-07))) * _34401) - float3(0.5), float3(0.0), _34401 - float3(1.0));
                int3 _34442 = int3(_34401);
                int3 _34449 = min(int3(_34440), max((_34442 - int3(2)), int3(0)));
                float3 _34453 = _34440 - float3(_34449);
                float _34808 = 0.48860299587249755859375 * _34721;
                float _34811 = 0.48860299587249755859375 * _34727;
                float _34814 = 0.48860299587249755859375 * _34715;
                float _34819 = 1.09254801273345947265625 * _34715;
                float _34822 = _34819 * _34721;
                float _34828 = (1.09254801273345947265625 * _34721) * _34727;
                float _34836 = 0.3153919875621795654296875 * (((3.0 * _34727) * _34727) - 1.0);
                float _34842 = _34819 * _34727;
                float _34856 = 0.546274006366729736328125 * ((_34715 * _34715) - (_34721 * _34721));
                int3 _34875 = _34442 - int3(1);
                int3 _34876 = min(_34449, _34875);
                int _34881 = _34442.x;
                int _34885 = _34442.y;
                int _34893 = _34705 + ((_34876.x + (_34881 * (_34876.y + (_34885 * _34876.z)))) * 4);
                float3 _34896 = float3(1.0) - _34453;
                float3 _34914 = (((((float3(_34876) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _34924 = dot(_34914 * rsqrt(fast::max(dot(_34914, _34914), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                float _34927 = _34896.x;
                float _34929 = _34896.y;
                float _34930 = _34927 * _34929;
                float _34932 = _34896.z;
                int _34956 = _34893 + 3;
                float _34942 = ((_34930 * _34932) * ((0.25 * (_34924 * _34924)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_34956])[1u])).y > 0.5);
                int _34986 = _34893 + 1;
                int _34990 = _34893 + 2;
                float2 _35002 = float2(as_type<half2>(_1954._m0[_34893].y));
                float2 _35011 = float2(as_type<half2>(_1954._m0[_34986].x));
                float2 _35020 = float2(as_type<half2>(_1954._m0[_34986].w));
                float2 _35029 = float2(as_type<half2>(_1954._m0[_34990].z));
                float3 _35117 = (((((((float3(float2(as_type<half2>(_1954._m0[_34893].x)), _35002.x) * 0.2820949852466583251953125) + (float3(_35002.y, float2(as_type<half2>(_1954._m0[_34893].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_34893].w)), _35011.x) * _34811)) + (float3(_35011.y, float2(as_type<half2>(_1954._m0[_34986].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_34986].z)), _35020.x) * _34822)) + (float3(_35020.y, float2(as_type<half2>(_1954._m0[_34990].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_34990].y)), _35029.x) * _34836)) + (float3(_35029.y, float2(as_type<half2>(_1954._m0[_34990].w))) * _34842);
                int3 _35145 = min((_34449 + int3(1, 0, 0)), _34875);
                int _35162 = _34705 + ((_35145.x + (_34881 * (_35145.y + (_34885 * _35145.z)))) * 4);
                float3 _35183 = (((((float3(_35145) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _35193 = dot(_35183 * rsqrt(fast::max(dot(_35183, _35183), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                float _35199 = _34453.x * _34929;
                int _35225 = _35162 + 3;
                float _35211 = ((_35199 * _34932) * ((0.25 * (_35193 * _35193)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_35225])[1u])).y > 0.5);
                int _35255 = _35162 + 1;
                int _35259 = _35162 + 2;
                float2 _35271 = float2(as_type<half2>(_1954._m0[_35162].y));
                float2 _35280 = float2(as_type<half2>(_1954._m0[_35255].x));
                float2 _35289 = float2(as_type<half2>(_1954._m0[_35255].w));
                float2 _35298 = float2(as_type<half2>(_1954._m0[_35259].z));
                float3 _35386 = (((((((float3(float2(as_type<half2>(_1954._m0[_35162].x)), _35271.x) * 0.2820949852466583251953125) + (float3(_35271.y, float2(as_type<half2>(_1954._m0[_35162].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_35162].w)), _35280.x) * _34811)) + (float3(_35280.y, float2(as_type<half2>(_1954._m0[_35255].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_35255].z)), _35289.x) * _34822)) + (float3(_35289.y, float2(as_type<half2>(_1954._m0[_35259].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_35259].y)), _35298.x) * _34836)) + (float3(_35298.y, float2(as_type<half2>(_1954._m0[_35259].w))) * _34842);
                int3 _35414 = min((_34449 + int3(0, 1, 0)), _34875);
                int _35431 = _34705 + ((_35414.x + (_34881 * (_35414.y + (_34885 * _35414.z)))) * 4);
                float3 _35452 = (((((float3(_35414) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _35462 = dot(_35452 * rsqrt(fast::max(dot(_35452, _35452), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                float _35468 = _34927 * _34453.y;
                int _35494 = _35431 + 3;
                float _35480 = ((_35468 * _34932) * ((0.25 * (_35462 * _35462)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_35494])[1u])).y > 0.5);
                int _35524 = _35431 + 1;
                int _35528 = _35431 + 2;
                float2 _35540 = float2(as_type<half2>(_1954._m0[_35431].y));
                float2 _35549 = float2(as_type<half2>(_1954._m0[_35524].x));
                float2 _35558 = float2(as_type<half2>(_1954._m0[_35524].w));
                float2 _35567 = float2(as_type<half2>(_1954._m0[_35528].z));
                float3 _35655 = (((((((float3(float2(as_type<half2>(_1954._m0[_35431].x)), _35540.x) * 0.2820949852466583251953125) + (float3(_35540.y, float2(as_type<half2>(_1954._m0[_35431].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_35431].w)), _35549.x) * _34811)) + (float3(_35549.y, float2(as_type<half2>(_1954._m0[_35524].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_35524].z)), _35558.x) * _34822)) + (float3(_35558.y, float2(as_type<half2>(_1954._m0[_35528].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_35528].y)), _35567.x) * _34836)) + (float3(_35567.y, float2(as_type<half2>(_1954._m0[_35528].w))) * _34842);
                int3 _35683 = min((_34449 + int3(1, 1, 0)), _34875);
                int _35700 = _34705 + ((_35683.x + (_34881 * (_35683.y + (_34885 * _35683.z)))) * 4);
                float3 _35721 = (((((float3(_35683) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _35731 = dot(_35721 * rsqrt(fast::max(dot(_35721, _35721), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                float _35737 = _34453.x * _34453.y;
                int _35763 = _35700 + 3;
                float _35749 = ((_35737 * _34932) * ((0.25 * (_35731 * _35731)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_35763])[1u])).y > 0.5);
                int _35793 = _35700 + 1;
                int _35797 = _35700 + 2;
                float2 _35809 = float2(as_type<half2>(_1954._m0[_35700].y));
                float2 _35818 = float2(as_type<half2>(_1954._m0[_35793].x));
                float2 _35827 = float2(as_type<half2>(_1954._m0[_35793].w));
                float2 _35836 = float2(as_type<half2>(_1954._m0[_35797].z));
                float3 _35924 = (((((((float3(float2(as_type<half2>(_1954._m0[_35700].x)), _35809.x) * 0.2820949852466583251953125) + (float3(_35809.y, float2(as_type<half2>(_1954._m0[_35700].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_35700].w)), _35818.x) * _34811)) + (float3(_35818.y, float2(as_type<half2>(_1954._m0[_35793].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_35793].z)), _35827.x) * _34822)) + (float3(_35827.y, float2(as_type<half2>(_1954._m0[_35797].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_35797].y)), _35836.x) * _34836)) + (float3(_35836.y, float2(as_type<half2>(_1954._m0[_35797].w))) * _34842);
                int3 _35952 = min((_34449 + int3(0, 0, 1)), _34875);
                int _35969 = _34705 + ((_35952.x + (_34881 * (_35952.y + (_34885 * _35952.z)))) * 4);
                float3 _35990 = (((((float3(_35952) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _36000 = dot(_35990 * rsqrt(fast::max(dot(_35990, _35990), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                int _36032 = _35969 + 3;
                float _36018 = ((_34930 * _34453.z) * ((0.25 * (_36000 * _36000)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36032])[1u])).y > 0.5);
                int _36062 = _35969 + 1;
                int _36066 = _35969 + 2;
                float2 _36078 = float2(as_type<half2>(_1954._m0[_35969].y));
                float2 _36087 = float2(as_type<half2>(_1954._m0[_36062].x));
                float2 _36096 = float2(as_type<half2>(_1954._m0[_36062].w));
                float2 _36105 = float2(as_type<half2>(_1954._m0[_36066].z));
                float3 _36193 = (((((((float3(float2(as_type<half2>(_1954._m0[_35969].x)), _36078.x) * 0.2820949852466583251953125) + (float3(_36078.y, float2(as_type<half2>(_1954._m0[_35969].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_35969].w)), _36087.x) * _34811)) + (float3(_36087.y, float2(as_type<half2>(_1954._m0[_36062].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_36062].z)), _36096.x) * _34822)) + (float3(_36096.y, float2(as_type<half2>(_1954._m0[_36066].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_36066].y)), _36105.x) * _34836)) + (float3(_36105.y, float2(as_type<half2>(_1954._m0[_36066].w))) * _34842);
                float4 _34520 = (((float4((_35117 + (float3(float2(as_type<half2>(_1954._m0[_34956].x)), float2(as_type<half2>(_1954._m0[_34956].y)).x) * _34856)) * _34942, _34942) + float4((_35386 + (float3(float2(as_type<half2>(_1954._m0[_35225].x)), float2(as_type<half2>(_1954._m0[_35225].y)).x) * _34856)) * _35211, _35211)) + float4((_35655 + (float3(float2(as_type<half2>(_1954._m0[_35494].x)), float2(as_type<half2>(_1954._m0[_35494].y)).x) * _34856)) * _35480, _35480)) + float4((_35924 + (float3(float2(as_type<half2>(_1954._m0[_35763].x)), float2(as_type<half2>(_1954._m0[_35763].y)).x) * _34856)) * _35749, _35749)) + float4((_36193 + (float3(float2(as_type<half2>(_1954._m0[_36032].x)), float2(as_type<half2>(_1954._m0[_36032].y)).x) * _34856)) * _36018, _36018);
                int3 _36221 = min((_34449 + int3(1, 0, 1)), _34875);
                int _36238 = _34705 + ((_36221.x + (_34881 * (_36221.y + (_34885 * _36221.z)))) * 4);
                float3 _36259 = (((((float3(_36221) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _36269 = dot(_36259 * rsqrt(fast::max(dot(_36259, _36259), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                int _36301 = _36238 + 3;
                float _36287 = ((_35199 * _34453.z) * ((0.25 * (_36269 * _36269)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36301])[1u])).y > 0.5);
                int _36331 = _36238 + 1;
                int _36335 = _36238 + 2;
                float2 _36347 = float2(as_type<half2>(_1954._m0[_36238].y));
                float2 _36356 = float2(as_type<half2>(_1954._m0[_36331].x));
                float2 _36365 = float2(as_type<half2>(_1954._m0[_36331].w));
                float2 _36374 = float2(as_type<half2>(_1954._m0[_36335].z));
                float3 _36462 = (((((((float3(float2(as_type<half2>(_1954._m0[_36238].x)), _36347.x) * 0.2820949852466583251953125) + (float3(_36347.y, float2(as_type<half2>(_1954._m0[_36238].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_36238].w)), _36356.x) * _34811)) + (float3(_36356.y, float2(as_type<half2>(_1954._m0[_36331].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_36331].z)), _36365.x) * _34822)) + (float3(_36365.y, float2(as_type<half2>(_1954._m0[_36335].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_36335].y)), _36374.x) * _34836)) + (float3(_36374.y, float2(as_type<half2>(_1954._m0[_36335].w))) * _34842);
                int3 _36490 = min((_34449 + int3(0, 1, 1)), _34875);
                int _36507 = _34705 + ((_36490.x + (_34881 * (_36490.y + (_34885 * _36490.z)))) * 4);
                float3 _36528 = (((((float3(_36490) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _36538 = dot(_36528 * rsqrt(fast::max(dot(_36528, _36528), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                int _36570 = _36507 + 3;
                float _36556 = ((_35468 * _34453.z) * ((0.25 * (_36538 * _36538)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36570])[1u])).y > 0.5);
                int _36600 = _36507 + 1;
                int _36604 = _36507 + 2;
                float2 _36616 = float2(as_type<half2>(_1954._m0[_36507].y));
                float2 _36625 = float2(as_type<half2>(_1954._m0[_36600].x));
                float2 _36634 = float2(as_type<half2>(_1954._m0[_36600].w));
                float2 _36643 = float2(as_type<half2>(_1954._m0[_36604].z));
                float3 _36731 = (((((((float3(float2(as_type<half2>(_1954._m0[_36507].x)), _36616.x) * 0.2820949852466583251953125) + (float3(_36616.y, float2(as_type<half2>(_1954._m0[_36507].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_36507].w)), _36625.x) * _34811)) + (float3(_36625.y, float2(as_type<half2>(_1954._m0[_36600].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_36600].z)), _36634.x) * _34822)) + (float3(_36634.y, float2(as_type<half2>(_1954._m0[_36604].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_36604].y)), _36643.x) * _34836)) + (float3(_36643.y, float2(as_type<half2>(_1954._m0[_36604].w))) * _34842);
                int3 _36759 = min((_34449 + int3(1)), _34875);
                int _36776 = _34705 + ((_36759.x + (_34881 * (_36759.y + (_34885 * _36759.z)))) * 4);
                float3 _36797 = (((((float3(_36759) + float3(0.5)) / _34401) * _34390) * 2.0) - _34390) - _34628;
                float _36807 = dot(_36797 * rsqrt(fast::max(dot(_36797, _36797), 1.0000000133514319600180897396058e-10)), _34728) + 1.0;
                int _36839 = _36776 + 3;
                float _36825 = ((_35737 * _34453.z) * ((0.25 * (_36807 * _36807)) + 0.20000000298023223876953125)) * float(float2(as_type<half2>(((device uint*)&_1954._m0[_36839])[1u])).y > 0.5);
                int _36869 = _36776 + 1;
                int _36873 = _36776 + 2;
                float2 _36885 = float2(as_type<half2>(_1954._m0[_36776].y));
                float2 _36894 = float2(as_type<half2>(_1954._m0[_36869].x));
                float2 _36903 = float2(as_type<half2>(_1954._m0[_36869].w));
                float2 _36912 = float2(as_type<half2>(_1954._m0[_36873].z));
                float3 _37000 = (((((((float3(float2(as_type<half2>(_1954._m0[_36776].x)), _36885.x) * 0.2820949852466583251953125) + (float3(_36885.y, float2(as_type<half2>(_1954._m0[_36776].z))) * _34808)) + (float3(float2(as_type<half2>(_1954._m0[_36776].w)), _36894.x) * _34811)) + (float3(_36894.y, float2(as_type<half2>(_1954._m0[_36869].y))) * _34814)) + (float3(float2(as_type<half2>(_1954._m0[_36869].z)), _36903.x) * _34822)) + (float3(_36903.y, float2(as_type<half2>(_1954._m0[_36873].x))) * _34828)) + (float3(float2(as_type<half2>(_1954._m0[_36873].y)), _36912.x) * _34836)) + (float3(_36912.y, float2(as_type<half2>(_1954._m0[_36873].w))) * _34842);
                float4 _34559 = ((_34520 + float4((_36462 + (float3(float2(as_type<half2>(_1954._m0[_36301].x)), float2(as_type<half2>(_1954._m0[_36301].y)).x) * _34856)) * _36287, _36287)) + float4((_36731 + (float3(float2(as_type<half2>(_1954._m0[_36570].x)), float2(as_type<half2>(_1954._m0[_36570].y)).x) * _34856)) * _36556, _36556)) + float4((_37000 + (float3(float2(as_type<half2>(_1954._m0[_36839].x)), float2(as_type<half2>(_1954._m0[_36839].y)).x) * _34856)) * _36825, _36825);
                float _34563 = _34559.w;
                float3 _43582;
                if (_34563 > 9.9999997473787516355514526367188e-06)
                {
                    _43582 = mix(_42730, (fast::max(_34559.xyz, float3(0.0)) / float3(_34563)) * _34699.z, float3(_43260));
                }
                else
                {
                    _43582 = _42730;
                }
                _43581 = _43582;
            }
            _42731 = _42730;
        }
        else
        {
            _42731 = _42726;
        }
        _42938 = _42731 * _41184;
    }
    else
    {
        _42938 = mix(mix(_42311, _41098, float3(_3548._m1.y)) + ((_3548._m5.xyz * _7505.xyz) * (float3(1.0) + in.m_7117.yzw)), _458._m7.xyz, float3(_42520));
    }
    float3 _42967;
    if (_458._m33.w > 0.5)
    {
        _42967 = _42938 / (float3(1.0) + _42938);
    }
    else
    {
        _42967 = _42938;
    }
    bool _7648 = _4479._m1.w > 0.5;
    bool _7654;
    if (_7648)
    {
        _7654 = _458._m33.w < 0.5;
    }
    else
    {
        _7654 = _7648;
    }
    float _42968;
    if (_7654)
    {
        _42968 = (-1.0) - fast::max(dot(_42943 * (1.0 - _42520), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _42968 = (in.m_6798.w * _3548._m0.w) * _40041.w;
    }
    out.m_7671 = float4(_42967, _42968);
    float2 _43259;
    do
    {
        if (in.m_7681.w <= 0.0)
        {
            _43259 = float2(0.0);
            break;
        }
        _43259 = ((in.m_7681.xy / float2(in.m_7681.w)) - (in.m_7680.xy / float2(in.m_7680.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_7679 = _43259;
    return out;
}

