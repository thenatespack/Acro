// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 4107dd8319ea1891
// glsl-fnv1a64: 627f5b11fb0fb02b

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

constant float3 _11264 = {};
constant float2 _11302 = {};
constant float4 _11317 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1785 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4253 [[color(0)]];
    float2 m_4261 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2767 [[user(locn0)]];
    float3 m_2144 [[user(locn1)]];
    float2 m_3134 [[user(locn2)]];
    float4 m_3167 [[user(locn3)]];
    float3 m_2178 [[user(locn4)]];
    float4 m_3501 [[user(locn5)]];
    float4 m_4262 [[user(locn6)]];
    float4 m_4263 [[user(locn7)]];
    float4 m_2149 [[user(locn8)]];
    float3 m_2285 [[user(locn11)]];
    float3 m_2287 [[user(locn12)]];
    float3 m_2289 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2073& _2075 [[buffer(2)]], constant _2758& _2760 [[buffer(3)]], constant _2792& _2794 [[buffer(4)]], constant _2800& _2802 [[buffer(5)]], constant _2894& _2896 [[buffer(6)]], constant _2915& _2917 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1377& _1379 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3158 [[texture(1)]], texture2d<float> _3580 [[texture(2)]], texture2d<float> _2542 [[texture(3)]], texture2d<float> _3081 [[texture(4)]], texture2d<float> _4143 [[texture(5)]], texture2d<float> _1723 [[texture(6)]], texture2d<float> _1829 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1725 [[sampler(1)]], sampler _1831 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3148 = float2(dot(_2075._m2.xy, in.m_3134) + _2075._m2.z, dot(_2075._m3.xy, in.m_3134) + _2075._m3.z);
    bool _3152 = _2075._m7.x > 0.0;
    float4 _11233;
    float3 _11251;
    float3 _11271;
    float2 _11290;
    float4 _11309;
    float2 _11334;
    float4 _11354;
    float2 _11381;
    float4 _11403;
    if (_3152)
    {
        float3 _4390 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * fast::normalize(in.m_2144));
        float3 _4396 = fast::max(abs(_4390) - float3(0.5), float3(0.0));
        float3 _4399 = _4396 * _4396;
        float3 _4411 = _4399 / float3(fast::max((_4399.x + _4399.y) + _4399.z, 9.9999999392252902907785028219223e-09));
        float3 _4414 = in.m_2178 * _2075._m7.x;
        float3 _4416 = dfdx(in.m_2178);
        float3 _4418 = _4416 * _2075._m7.x;
        float3 _4420 = dfdy(in.m_2178);
        float3 _4422 = _4420 * _2075._m7.x;
        bool _4481 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float2 _11221;
        if (_4481)
        {
            _11221 = _4414.yz;
        }
        else
        {
            _11221 = float2(_4414.z, -_4414.y);
        }
        float2 _4430 = _11221 + _2075._m7.zw;
        bool _4498 = _2075._m7.y > 1.5;
        float2 _11222;
        if (_4498)
        {
            _11222 = _4414.zx;
        }
        else
        {
            _11222 = _4414.xz;
        }
        float2 _4435 = _11222 + _2075._m7.zw;
        float2 _11223;
        if (_4481)
        {
            _11223 = _4414.yx;
        }
        else
        {
            _11223 = float2(_4414.x, -_4414.y);
        }
        float2 _4440 = _11223 + _2075._m7.zw;
        float2 _11224;
        if (_4481)
        {
            _11224 = _4418.yz;
        }
        else
        {
            _11224 = float2(_4418.z, -_4418.y);
        }
        float2 _11225;
        if (_4481)
        {
            _11225 = _4422.yz;
        }
        else
        {
            _11225 = float2(_4422.z, -_4422.y);
        }
        float4 _4451 = float4(_11224, _11225);
        float2 _11226;
        if (_4498)
        {
            _11226 = _4418.zx;
        }
        else
        {
            _11226 = _4418.xz;
        }
        float2 _11227;
        if (_4498)
        {
            _11227 = _4422.zx;
        }
        else
        {
            _11227 = _4422.xz;
        }
        float4 _4462 = float4(_11226, _11227);
        float2 _11228;
        if (_4481)
        {
            _11228 = _4418.yx;
        }
        else
        {
            _11228 = float2(_4418.x, -_4418.y);
        }
        float2 _11229;
        if (_4481)
        {
            _11229 = _4422.yx;
        }
        else
        {
            _11229 = float2(_4422.x, -_4422.y);
        }
        float4 _4473 = float4(_11228, _11229);
        float _4637 = _4411.x;
        float4 _11230;
        if (_4637 > 0.0)
        {
            _11230 = _3158.sample(_1725, _4430, gradient2d(_4451.xy, _4451.zw)) * _4637;
        }
        else
        {
            _11230 = float4(0.0);
        }
        float _4656 = _4411.y;
        float4 _11231;
        if (_4656 > 0.0)
        {
            _11231 = _11230 + (_3158.sample(_1725, _4435, gradient2d(_4462.xy, _4462.zw)) * _4656);
        }
        else
        {
            _11231 = _11230;
        }
        float _4675 = _4411.z;
        float4 _11232;
        if (_4675 > 0.0)
        {
            _11232 = _11231 + (_3158.sample(_1725, _4440, gradient2d(_4473.xy, _4473.zw)) * _4675);
        }
        else
        {
            _11232 = _11231;
        }
        _11403 = _4473;
        _11381 = _4440;
        _11354 = _4462;
        _11334 = _4435;
        _11309 = _4451;
        _11290 = _4430;
        _11271 = _4411;
        _11251 = _4390;
        _11233 = _11232;
    }
    else
    {
        _11403 = _11317;
        _11381 = _11302;
        _11354 = _11317;
        _11334 = _11302;
        _11309 = _11317;
        _11290 = _11302;
        _11271 = _11264;
        _11251 = _11264;
        _11233 = _3158.sample(_1725, _3148);
    }
    float3 _3176 = (in.m_3167.xyz * _2075._m0.xyz) * _11233.xyz;
    if ((_2075._m0.w * _11233.w) < _2075._m6.x)
    {
        discard_fragment();
    }
    float3 _11236;
    if (_2075._m1.x > 0.5)
    {
        float2 _3210 = floor(in.m_2767.xz * float2(0.5));
        _11236 = _3176 * ((mod(abs(_3210.x + _3210.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11236 = _3176;
    }
    float3 _11572;
    float _12152;
    float2 _12225;
    if (_2075._m3.w > 0.5)
    {
        float3 _4752;
        float2 _4759;
        float _11234;
        do
        {
            float3 _4723 = float4(_2075._m2.w, _2075._m3.w, 0.0, 0.0).xyy;
            float3 _4726 = floor(_4723 * float3(1.52587890625e-05));
            float3 _4731 = _4723 - (_4726 * 65536.0);
            float3 _4734 = floor(_4731 * float3(0.00390625));
            float3 _4742 = _4731 - (_4734 * 256.0);
            _4752 = (float3(_4742.x, _4734.x, _4726.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4759 = float2(_4742.y, _4734.y) * float2(0.0039215688593685626983642578125);
            float _4762 = _4726.y - 128.0;
            float _4768 = floor(_4762 * 0.03125) * 0.3333333432674407958984375;
            float3 _4774 = fast::normalize(in.m_2144);
            float _4778 = dot(_4774, in.m_2149.xyz);
            float _4790 = (_4778 / fast::max(length(in.m_2149.xyz - (_4774 * _4778)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4790) < (-2.0))
            {
                _11234 = 0.0;
                break;
            }
            float3 _4798 = in.m_2178 * (4.0 * exp2(mod(_4762, 32.0) * 0.3333333432674407958984375));
            float3 _4842 = floor(_4798);
            float3 _4845 = _4798 - _4842;
            float3 _4853 = (_4845 * _4845) * (float3(3.0) - (_4845 * 2.0));
            uint3 _4920 = uint3(int3(_4842));
            uint _4933 = (((_4920.x * 1597334677u) ^ (_4920.y * 3812015801u)) ^ (_4920.z * 2798796415u)) * 1597334677u;
            uint3 _4948 = uint3(int3(_4842 + float3(1.0, 0.0, 0.0)));
            uint _4961 = (((_4948.x * 1597334677u) ^ (_4948.y * 3812015801u)) ^ (_4948.z * 2798796415u)) * 1597334677u;
            float _4862 = _4853.x;
            uint3 _4976 = uint3(int3(_4842 + float3(0.0, 1.0, 0.0)));
            uint _4989 = (((_4976.x * 1597334677u) ^ (_4976.y * 3812015801u)) ^ (_4976.z * 2798796415u)) * 1597334677u;
            uint3 _5004 = uint3(int3(_4842 + float3(1.0, 1.0, 0.0)));
            uint _5017 = (((_5004.x * 1597334677u) ^ (_5004.y * 3812015801u)) ^ (_5004.z * 2798796415u)) * 1597334677u;
            float _4878 = _4853.y;
            uint3 _5032 = uint3(int3(_4842 + float3(0.0, 0.0, 1.0)));
            uint _5045 = (((_5032.x * 1597334677u) ^ (_5032.y * 3812015801u)) ^ (_5032.z * 2798796415u)) * 1597334677u;
            uint3 _5060 = uint3(int3(_4842 + float3(1.0, 0.0, 1.0)));
            uint _5073 = (((_5060.x * 1597334677u) ^ (_5060.y * 3812015801u)) ^ (_5060.z * 2798796415u)) * 1597334677u;
            uint3 _5088 = uint3(int3(_4842 + float3(0.0, 1.0, 1.0)));
            uint _5101 = (((_5088.x * 1597334677u) ^ (_5088.y * 3812015801u)) ^ (_5088.z * 2798796415u)) * 1597334677u;
            uint3 _5116 = uint3(int3(_4842 + float3(1.0)));
            uint _5129 = (((_5116.x * 1597334677u) ^ (_5116.y * 3812015801u)) ^ (_5116.z * 2798796415u)) * 1597334677u;
            float3 _4804 = (_4798 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5155 = floor(_4804);
            float3 _5158 = _4804 - _5155;
            float3 _5166 = (_5158 * _5158) * (float3(3.0) - (_5158 * 2.0));
            uint3 _5233 = uint3(int3(_5155));
            uint _5246 = (((_5233.x * 1597334677u) ^ (_5233.y * 3812015801u)) ^ (_5233.z * 2798796415u)) * 1597334677u;
            uint3 _5261 = uint3(int3(_5155 + float3(1.0, 0.0, 0.0)));
            uint _5274 = (((_5261.x * 1597334677u) ^ (_5261.y * 3812015801u)) ^ (_5261.z * 2798796415u)) * 1597334677u;
            float _5175 = _5166.x;
            uint3 _5289 = uint3(int3(_5155 + float3(0.0, 1.0, 0.0)));
            uint _5302 = (((_5289.x * 1597334677u) ^ (_5289.y * 3812015801u)) ^ (_5289.z * 2798796415u)) * 1597334677u;
            uint3 _5317 = uint3(int3(_5155 + float3(1.0, 1.0, 0.0)));
            uint _5330 = (((_5317.x * 1597334677u) ^ (_5317.y * 3812015801u)) ^ (_5317.z * 2798796415u)) * 1597334677u;
            float _5191 = _5166.y;
            uint3 _5345 = uint3(int3(_5155 + float3(0.0, 0.0, 1.0)));
            uint _5358 = (((_5345.x * 1597334677u) ^ (_5345.y * 3812015801u)) ^ (_5345.z * 2798796415u)) * 1597334677u;
            uint3 _5373 = uint3(int3(_5155 + float3(1.0, 0.0, 1.0)));
            uint _5386 = (((_5373.x * 1597334677u) ^ (_5373.y * 3812015801u)) ^ (_5373.z * 2798796415u)) * 1597334677u;
            uint3 _5401 = uint3(int3(_5155 + float3(0.0, 1.0, 1.0)));
            uint _5414 = (((_5401.x * 1597334677u) ^ (_5401.y * 3812015801u)) ^ (_5401.z * 2798796415u)) * 1597334677u;
            uint3 _5429 = uint3(int3(_5155 + float3(1.0)));
            uint _5442 = (((_5429.x * 1597334677u) ^ (_5429.y * 3812015801u)) ^ (_5429.z * 2798796415u)) * 1597334677u;
            float _4809 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4768);
            float _4813 = ((mix(mix(mix(float((_4933 ^ (_4933 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4961 ^ (_4961 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4862), mix(float((_4989 ^ (_4989 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5017 ^ (_5017 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4862), _4878), mix(mix(float((_5045 ^ (_5045 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5073 ^ (_5073 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4862), mix(float((_5101 ^ (_5101 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5129 ^ (_5129 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4862), _4878), _4853.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5246 ^ (_5246 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5274 ^ (_5274 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5175), mix(float((_5302 ^ (_5302 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5330 ^ (_5330 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5175), _5191), mix(mix(float((_5358 ^ (_5358 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5386 ^ (_5386 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5175), mix(float((_5414 ^ (_5414 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5442 ^ (_5442 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5175), _5191), _5166.z) * 0.3499999940395355224609375)) - 0.5;
            _11234 = smoothstep(-_4809, _4809, (_4790 + (-24.450000762939453125)) + (_4813 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4768)));
            break;
        } while(false);
        _12225 = _4759;
        _12152 = _11234;
        _11572 = mix(_11236, (in.m_3167.xyz * _4752) * mix(float3(1.0), _11233.xyz * 2.0, float3(0.5)), float3(_11234));
    }
    else
    {
        _12225 = float2(0.0);
        _12152 = 0.0;
        _11572 = _11236;
    }
    float3 _3252 = fast::normalize(in.m_2144);
    bool _3256 = _2075._m6.w < (-0.5);
    float3 _11240;
    float3 _11248;
    float4 _12036;
    if (_3256)
    {
        float4 _3266 = _3081.sample(_1725, in.m_3134);
        float3 _3276 = in.m_2149.xyz - (_3252 * dot(_3252, in.m_2149.xyz));
        float3 _11239;
        if (dot(_3276, _3276) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3285 = fast::normalize(_3276);
            _11239 = fast::normalize(((_3285 * ((_3266.x * 2.0) - 1.0)) + ((cross(_3252, _3285) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * ((_3266.y * 2.0) - 1.0))) + (_3252 * ((_3266.z * 2.0) - 1.0)));
        }
        else
        {
            _11239 = _3252;
        }
        float3 _11266;
        if (_3152)
        {
            _11266 = fast::normalize(transpose(float3x3(in.m_2285, in.m_2287, in.m_2289)) * _11239);
        }
        else
        {
            _11266 = _11251;
        }
        _12036 = _3266;
        _11248 = _11266;
        _11240 = _11239;
    }
    else
    {
        _12036 = float4(0.5, 0.5, 1.0, 1.0);
        _11248 = _11251;
        _11240 = _3252;
    }
    bool _3341 = _2075._m6.y > 0.5;
    float3 _11426;
    if (_3341 && _3152)
    {
        bool _5489 = (_2075._m7.y > 0.5) && (_2075._m7.y < 1.5);
        float3 _5492 = sign(_11248 + float3(9.9999999747524270787835121154785e-07));
        float3 _11372;
        if (_11271.x > 0.0)
        {
            bool3 _5498 = bool3(_5489);
            float3 _5499 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5498);
            float3 _5502 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5498);
            float3 _5507 = float3(_5492.x, 0.0, 0.0);
            float4 _5620 = _2542.sample(_1725, _11290, gradient2d(_11309.xy, _11309.zw));
            float3 _11322;
            if (_2075._m6.z > 0.5)
            {
                float2 _11321;
                if (_2075._m6.z > 1.5)
                {
                    _11321 = _5620.xw;
                }
                else
                {
                    _11321 = _5620.xy;
                }
                float2 _5682 = (_11321 * 2.0) - float2(1.0);
                _11322 = float3(_5682, sqrt(fast::clamp(1.0 - dot(_5682, _5682), 0.0, 1.0)));
            }
            else
            {
                _11322 = (_5620.xyz * 2.0) - float3(1.0);
            }
            float2 _5704 = _11322.xy * _2075._m4.z;
            float3 _10938 = _11322;
            _10938.x = _5704.x;
            _10938.y = _5704.y;
            float3 _5632 = float3(dot(_11248, _5499), dot(_11248, _5502), dot(_11248, _5507)) + float3(0.0, 0.0, 1.0);
            float3 _5634 = _10938 * float3(-1.0, -1.0, 1.0);
            float3 _5645 = ((_5632 * dot(_5632, _5634)) / float3(_5632.z)) - _5634;
            _11372 = (((_5499 * _5645.x) + (_5502 * _5645.y)) + (_5507 * _5645.z)) * _11271.x;
        }
        else
        {
            _11372 = float3(0.0);
        }
        float3 _11421;
        if (_11271.y > 0.0)
        {
            bool3 _5523 = bool3(_2075._m7.y > 1.5);
            float3 _5524 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5523);
            float3 _5528 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5523);
            float3 _5533 = float3(0.0, _5492.y, 0.0);
            float4 _5725 = _2542.sample(_1725, _11334, gradient2d(_11354.xy, _11354.zw));
            float3 _11366;
            if (_2075._m6.z > 0.5)
            {
                float2 _11365;
                if (_2075._m6.z > 1.5)
                {
                    _11365 = _5725.xw;
                }
                else
                {
                    _11365 = _5725.xy;
                }
                float2 _5787 = (_11365 * 2.0) - float2(1.0);
                _11366 = float3(_5787, sqrt(fast::clamp(1.0 - dot(_5787, _5787), 0.0, 1.0)));
            }
            else
            {
                _11366 = (_5725.xyz * 2.0) - float3(1.0);
            }
            float2 _5809 = _11366.xy * _2075._m4.z;
            float3 _10949 = _11366;
            _10949.x = _5809.x;
            _10949.y = _5809.y;
            float3 _5737 = float3(dot(_11248, _5524), dot(_11248, _5528), dot(_11248, _5533)) + float3(0.0, 0.0, 1.0);
            float3 _5739 = _10949 * float3(-1.0, -1.0, 1.0);
            float3 _5750 = ((_5737 * dot(_5737, _5739)) / float3(_5737.z)) - _5739;
            _11421 = _11372 + ((((_5524 * _5750.x) + (_5528 * _5750.y)) + (_5533 * _5750.z)) * _11271.y);
        }
        else
        {
            _11421 = _11372;
        }
        float3 _11422;
        if (_11271.z > 0.0)
        {
            bool3 _5548 = bool3(_5489);
            float3 _5549 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5548);
            float3 _5552 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5548);
            float3 _5557 = float3(0.0, 0.0, _5492.z);
            float4 _5830 = _2542.sample(_1725, _11381, gradient2d(_11403.xy, _11403.zw));
            float3 _11415;
            if (_2075._m6.z > 0.5)
            {
                float2 _11414;
                if (_2075._m6.z > 1.5)
                {
                    _11414 = _5830.xw;
                }
                else
                {
                    _11414 = _5830.xy;
                }
                float2 _5892 = (_11414 * 2.0) - float2(1.0);
                _11415 = float3(_5892, sqrt(fast::clamp(1.0 - dot(_5892, _5892), 0.0, 1.0)));
            }
            else
            {
                _11415 = (_5830.xyz * 2.0) - float3(1.0);
            }
            float2 _5914 = _11415.xy * _2075._m4.z;
            float3 _10960 = _11415;
            _10960.x = _5914.x;
            _10960.y = _5914.y;
            float3 _5842 = float3(dot(_11248, _5549), dot(_11248, _5552), dot(_11248, _5557)) + float3(0.0, 0.0, 1.0);
            float3 _5844 = _10960 * float3(-1.0, -1.0, 1.0);
            float3 _5855 = ((_5842 * dot(_5842, _5844)) / float3(_5842.z)) - _5844;
            _11422 = _11421 + ((((_5549 * _5855.x) + (_5552 * _5855.y)) + (_5557 * _5855.z)) * _11271.z);
        }
        else
        {
            _11422 = _11421;
        }
        float3 _5578 = cross(in.m_2285, in.m_2287);
        _11426 = fast::normalize((float3x3(cross(in.m_2287, in.m_2289), cross(in.m_2289, in.m_2285), _5578) * _11422) * ((dot(_5578, in.m_2289) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11427;
        if (_3341)
        {
            float3 _3362 = in.m_2149.xyz - (_11240 * dot(_11240, in.m_2149.xyz));
            float3 _11428;
            if (dot(_3362, _3362) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3370 = fast::normalize(_3362);
                float4 _3385 = _2542.sample(_1725, _3148);
                float3 _11243;
                if (_2075._m6.z > 0.5)
                {
                    float2 _11242;
                    if (_2075._m6.z > 1.5)
                    {
                        _11242 = _3385.xw;
                    }
                    else
                    {
                        _11242 = _3385.xy;
                    }
                    float2 _3406 = (_11242 * 2.0) - float2(1.0);
                    _11243 = float3(_3406, sqrt(fast::clamp(1.0 - dot(_3406, _3406), 0.0, 1.0)));
                }
                else
                {
                    _11243 = (_3385.xyz * 2.0) - float3(1.0);
                }
                float2 _3428 = _11243.xy * _2075._m4.z;
                _11428 = fast::normalize(((_3370 * _3428.x) + ((cross(_11240, _3370) * ((in.m_2149.w < 0.0) ? (-1.0) : 1.0)) * _3428.y)) + (_11240 * _11243.z));
            }
            else
            {
                _11428 = _11240;
            }
            _11427 = _11428;
        }
        else
        {
            _11427 = _11240;
        }
        _11426 = _11427;
    }
    bool _3451 = _2075._m5.w > 0.5;
    float _11423;
    if (_3451)
    {
        _11423 = fast::clamp(_2075._m1.z, 0.0, 1.0);
    }
    else
    {
        _11423 = 0.0;
    }
    bool _3469;
    if (_3451)
    {
        _3469 = !gl_FrontFacing;
    }
    else
    {
        _3469 = _3451;
    }
    float3 _12310;
    if (_3469 && (_11423 <= 0.0))
    {
        _12310 = -_11426;
    }
    else
    {
        _12310 = _11426;
    }
    float3 _3481 = fast::normalize(_260._m4.xyz);
    float3 _3487 = _260._m6.xyz - in.m_2767;
    float3 _3488 = fast::normalize(_3487);
    float3 _3493 = fast::normalize(_3481 + _3488);
    float3 _3499 = _3252 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3504 = in.m_3501.x > 0.5;
    float3 _12291;
    float _12371;
    if ((_260._m5.w > 0.5) && _3504)
    {
        float _5956;
        float _11506;
        float3 _11507;
        do
        {
            int _5948 = int(_260._m21.x);
            _5956 = dot(_260._m20.xyz, in.m_2767) + _260._m20.w;
            int _11429;
            _11429 = 0;
            for (;;)
            {
                bool _5962 = _11429 < (_5948 - 1);
                bool _5970;
                if (_5962)
                {
                    _5970 = _5956 > _260._m16[_11429];
                }
                else
                {
                    _5970 = _5962;
                }
                if (_5970)
                {
                    _11429++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5956 > _260._m16[_11429])
            {
                _11507 = float3(1.0);
                _11506 = 1.0;
                break;
            }
            float _6091;
            bool _6092;
            float _5988 = dot(_3499, _3481);
            float _5994 = sqrt(fast::max(1.0 - (_5988 * _5988), 0.0));
            float _11431;
            do
            {
                _6091 = _260._m25.z;
                _6092 = _6091 <= 0.0;
                if (_6092)
                {
                    _11431 = _260._m22.z;
                    break;
                }
                _11431 = fast::max(_260._m25.w * (length(float3(_260._m14[_11429][0].x, _260._m14[_11429][1].x, _260._m14[_11429][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11449;
            do
            {
                float4 _6149 = _260._m14[_11429] * float4(in.m_2767 + (_3499 * (_260._m18[_11429] * (1.0 + (_11431 * _5994)))), 1.0);
                float _6152 = _6149.x;
                bool _6153 = _6152 < 0.0;
                bool _6160;
                if (!_6153)
                {
                    _6160 = _6152 > 1.0;
                }
                else
                {
                    _6160 = _6153;
                }
                bool _6167;
                if (!_6160)
                {
                    _6167 = _6149.y < 0.0;
                }
                else
                {
                    _6167 = _6160;
                }
                bool _6174;
                if (!_6167)
                {
                    _6174 = _6149.y > 1.0;
                }
                else
                {
                    _6174 = _6167;
                }
                if (_6174)
                {
                    _11449 = 1.0;
                    break;
                }
                float2 _6187 = float2(float(_11429 & 1), float(_11429 >> 1)) * _260._m23.xy;
                float _6194 = fast::min(_6149.z, 1.0) - _260._m19[_11429];
                float2 _6217 = _6187 + (_6149.xy * _260._m23.xy);
                float2 _6230 = _260._m22.xy * 0.5;
                float4 _6243 = float4(_6187 + _6230, (_6187 + _260._m23.xy) - _6230);
                float _11447;
                do
                {
                    int _6260 = int(_6091);
                    if (_6260 > 0)
                    {
                        float2 _6294 = _260._m22.xy * _11431;
                        float _6296 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6304 = 1.0 / float(_6260);
                        float _11445;
                        float _11446;
                        float2 _11448;
                        _11448 = float2(cos(_6296), sin(_6296));
                        _11446 = 0.0;
                        _11445 = 0.0;
                        for (int _11444 = 0; _11444 < _6260; )
                        {
                            float _6315 = (float(_11444) + 0.5) * _6304;
                            float _6322 = 1.0 - (0.5 * _6315);
                            float2 _6332 = fast::clamp(_6217 + ((_11448 * sqrt(_6315)) * _6294), _6243.xy, _6243.zw);
                            _11448 = float2((_11448.x * (-0.7373688220977783203125)) - (_11448.y * 0.675490319728851318359375), (_11448.x * 0.675490319728851318359375) + (_11448.y * (-0.7373688220977783203125)));
                            _11446 += _6322;
                            _11445 += (_6322 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6332, _6194).xy, _6194));
                            _11444++;
                            continue;
                        }
                        _11447 = _11445 / _11446;
                        break;
                    }
                    float _11443;
                    do
                    {
                        int _6408 = int(_260._m22.z);
                        if (_6408 <= 0)
                        {
                            _11443 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6217, _6243.xy, _6243.zw), _6194).xy, _6194);
                            break;
                        }
                        float2 _6431 = (_6217 / _260._m22.xy) + float2(0.5);
                        float2 _6432 = floor(_6431);
                        float2 _6437 = _6431 - _6432;
                        float2 _6440 = _6432 - float2(0.5);
                        bool _6444 = _6408 == 1;
                        spvUnsafeArray<float2, 3> _6392;
                        spvUnsafeArray<float2, 3> _6393;
                        if (_6444)
                        {
                            float2 _6447 = _6437 * 2.0;
                            _6392[0] = float2(3.0) - _6447;
                            _6392[1] = float2(1.0) + _6447;
                            _6393[0] = ((float2(2.0) - _6437) / _6392[0]) - float2(1.0);
                            _6393[1] = (_6437 / _6392[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6474 = _6437 * 3.0;
                            _6392[0] = float2(4.0) - _6474;
                            _6392[1] = float2(7.0);
                            _6392[2] = float2(1.0) + _6474;
                            _6393[0] = ((float2(3.0) - (_6437 * 2.0)) / _6392[0]) - float2(2.0);
                            _6393[1] = (float2(3.0) + _6437) / _6392[1];
                            _6393[2] = (_6437 / _6392[2]) + float2(2.0);
                        }
                        int _13059 = _6444 ? 2 : 3;
                        int _11433;
                        float _11436;
                        _11436 = 0.0;
                        _11433 = 0;
                        float _11442;
                        for (; _11433 < _13059; _11436 = _11442, _11433++)
                        {
                            _11442 = _11436;
                            for (int _11439 = 0; _11439 < _13059; )
                            {
                                float2 _6536 = fast::clamp(_260._m22.xy * (_6440 + float2(_6393[_11439].x, _6393[_11433].y)), _6243.xy, _6243.zw);
                                _11442 += ((_6392[_11439].x * _6392[_11433].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6536, _6194).xy, _6194));
                                _11439++;
                                continue;
                            }
                        }
                        _11443 = _11436 * (_6444 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11447 = _11443;
                    break;
                } while(false);
                _11449 = _11447;
                break;
            } while(false);
            float3 _11501;
            float _11504;
            if (_5956 > _260._m17[_11429])
            {
                float _6030 = (_5956 - _260._m17[_11429]) / (_260._m16[_11429] - _260._m17[_11429]);
                int _6032 = _11429 + 1;
                float3 _11502;
                float _11505;
                if (_6032 < _5948)
                {
                    float _11460;
                    do
                    {
                        if (_6092)
                        {
                            _11460 = _260._m22.z;
                            break;
                        }
                        _11460 = fast::max(_260._m25.w * (length(float3(_260._m14[_6032][0].x, _260._m14[_6032][1].x, _260._m14[_6032][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11479;
                    do
                    {
                        float4 _6635 = _260._m14[_6032] * float4(in.m_2767 + (_3499 * (_260._m18[_6032] * (1.0 + (_11460 * _5994)))), 1.0);
                        float _6638 = _6635.x;
                        bool _6639 = _6638 < 0.0;
                        bool _6646;
                        if (!_6639)
                        {
                            _6646 = _6638 > 1.0;
                        }
                        else
                        {
                            _6646 = _6639;
                        }
                        bool _6653;
                        if (!_6646)
                        {
                            _6653 = _6635.y < 0.0;
                        }
                        else
                        {
                            _6653 = _6646;
                        }
                        bool _6660;
                        if (!_6653)
                        {
                            _6660 = _6635.y > 1.0;
                        }
                        else
                        {
                            _6660 = _6653;
                        }
                        if (_6660)
                        {
                            _11479 = 1.0;
                            break;
                        }
                        float2 _6673 = float2(float(_6032 & 1), float(_6032 >> 1)) * _260._m23.xy;
                        float _6680 = fast::min(_6635.z, 1.0) - _260._m19[_6032];
                        float2 _6703 = _6673 + (_6635.xy * _260._m23.xy);
                        float2 _6716 = _260._m22.xy * 0.5;
                        float4 _6729 = float4(_6673 + _6716, (_6673 + _260._m23.xy) - _6716);
                        float _11477;
                        do
                        {
                            int _6746 = int(_6091);
                            if (_6746 > 0)
                            {
                                float2 _6780 = _260._m22.xy * _11460;
                                float _6782 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6790 = 1.0 / float(_6746);
                                float _11475;
                                float _11476;
                                float2 _11478;
                                _11478 = float2(cos(_6782), sin(_6782));
                                _11476 = 0.0;
                                _11475 = 0.0;
                                for (int _11474 = 0; _11474 < _6746; )
                                {
                                    float _6801 = (float(_11474) + 0.5) * _6790;
                                    float _6808 = 1.0 - (0.5 * _6801);
                                    float2 _6818 = fast::clamp(_6703 + ((_11478 * sqrt(_6801)) * _6780), _6729.xy, _6729.zw);
                                    _11478 = float2((_11478.x * (-0.7373688220977783203125)) - (_11478.y * 0.675490319728851318359375), (_11478.x * 0.675490319728851318359375) + (_11478.y * (-0.7373688220977783203125)));
                                    _11476 += _6808;
                                    _11475 += (_6808 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6818, _6680).xy, _6680));
                                    _11474++;
                                    continue;
                                }
                                _11477 = _11475 / _11476;
                                break;
                            }
                            float _11473;
                            do
                            {
                                int _6894 = int(_260._m22.z);
                                if (_6894 <= 0)
                                {
                                    _11473 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6703, _6729.xy, _6729.zw), _6680).xy, _6680);
                                    break;
                                }
                                float2 _6917 = (_6703 / _260._m22.xy) + float2(0.5);
                                float2 _6918 = floor(_6917);
                                float2 _6923 = _6917 - _6918;
                                float2 _6926 = _6918 - float2(0.5);
                                bool _6930 = _6894 == 1;
                                spvUnsafeArray<float2, 3> _6878;
                                spvUnsafeArray<float2, 3> _6879;
                                if (_6930)
                                {
                                    float2 _6933 = _6923 * 2.0;
                                    _6878[0] = float2(3.0) - _6933;
                                    _6878[1] = float2(1.0) + _6933;
                                    _6879[0] = ((float2(2.0) - _6923) / _6878[0]) - float2(1.0);
                                    _6879[1] = (_6923 / _6878[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6960 = _6923 * 3.0;
                                    _6878[0] = float2(4.0) - _6960;
                                    _6878[1] = float2(7.0);
                                    _6878[2] = float2(1.0) + _6960;
                                    _6879[0] = ((float2(3.0) - (_6923 * 2.0)) / _6878[0]) - float2(2.0);
                                    _6879[1] = (float2(3.0) + _6923) / _6878[1];
                                    _6879[2] = (_6923 / _6878[2]) + float2(2.0);
                                }
                                int _13061 = _6930 ? 2 : 3;
                                int _11463;
                                float _11466;
                                _11466 = 0.0;
                                _11463 = 0;
                                float _11472;
                                for (; _11463 < _13061; _11466 = _11472, _11463++)
                                {
                                    _11472 = _11466;
                                    for (int _11469 = 0; _11469 < _13061; )
                                    {
                                        float2 _7022 = fast::clamp(_260._m22.xy * (_6926 + float2(_6879[_11469].x, _6879[_11463].y)), _6729.xy, _6729.zw);
                                        _11472 += ((_6878[_11469].x * _6878[_11463].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7022, _6680).xy, _6680));
                                        _11469++;
                                        continue;
                                    }
                                }
                                _11473 = _11466 * (_6930 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11477 = _11473;
                            break;
                        } while(false);
                        _11479 = _11477;
                        break;
                    } while(false);
                    _11505 = mix(_11449, _11479, _6030);
                    _11502 = mix(_864[_11429], _864[_6032], float3(_6030));
                }
                else
                {
                    _11505 = mix(_11449, 1.0, _6030);
                    _11502 = _864[_11429];
                }
                _11504 = _11505;
                _11501 = _11502;
            }
            else
            {
                _11504 = _11449;
                _11501 = _864[_11429];
            }
            _11507 = select(float3(1.0), _11501, bool3(_260._m22.w > 0.5));
            _11506 = _11504;
            break;
        } while(false);
        float _12372;
        if (_11506 > 0.0)
        {
            float _11552;
            do
            {
                float _7079 = smoothstep(0.0, 0.100000001490116119384765625, dot(_3499, _3481));
                if ((_260._m21.y < 0.5) || (_7079 <= 0.0))
                {
                    _11552 = 1.0;
                    break;
                }
                int _7090 = int(_260._m24.w);
                int2 _7093 = int2(gl_FragCoord.xy);
                float2 _7100 = float2(_7093) / float2(float(1 << _7090));
                int2 _7104 = _7093 >> int2(_7090);
                int _7107 = int(_260._m21.y);
                float _7118 = (0.00999999977648258209228515625 * _5956) + 0.00200000009499490261077880859375;
                float _11536;
                float _11537;
                _11537 = 0.0;
                _11536 = 0.0;
                float _11543;
                float _11547;
                for (int _11535 = -1; _11535 <= 1; _11537 = _11543, _11536 = _11547, _11535++)
                {
                    _11547 = _11536;
                    _11543 = _11537;
                    float _12988;
                    float _12989;
                    for (int _11538 = -1; _11538 <= 1; _11547 = _12989, _11543 = _12988, _11538++)
                    {
                        int2 _7133 = _7104 + int2(_11538, _11535);
                        int _7135 = _7133.x;
                        bool _7136 = _7135 < 0;
                        bool _7143;
                        if (!_7136)
                        {
                            _7143 = _7133.y < 0;
                        }
                        else
                        {
                            _7143 = _7136;
                        }
                        bool _7151;
                        if (!_7143)
                        {
                            _7151 = _7135 >= _7107;
                        }
                        else
                        {
                            _7151 = _7143;
                        }
                        if (_7151)
                        {
                            _12989 = _11547;
                            _12988 = _11543;
                            continue;
                        }
                        float2 _7160 = fast::max(float2(1.5) - abs(_7100 - float2(_7133)), float2(0.0));
                        float _7165 = _7160.x * _7160.y;
                        int _7172 = (_7133.y * _7107) + _7135;
                        bool _7176 = _7165 <= 0.0;
                        bool _7188;
                        if (!_7176)
                        {
                            _7188 = abs(as_type<float>(_1379._m0[_7172] & 4294967040u) - _5956) > _7118;
                        }
                        else
                        {
                            _7188 = _7176;
                        }
                        if (_7188)
                        {
                            _12989 = _11547;
                            _12988 = _11543;
                            continue;
                        }
                        _12989 = _11547 + _7165;
                        _12988 = _11543 + (_7165 * float(_1379._m0[_7172] & 255u));
                    }
                }
                if (_11536 <= 0.0)
                {
                    _11552 = 1.0;
                    break;
                }
                _11552 = mix(1.0, _11537 / (255.0 * _11536), _7079);
                break;
            } while(false);
            _12372 = _11506 * _11552;
        }
        else
        {
            _12372 = _11506;
        }
        _12371 = _12372;
        _12291 = _11572 * _11507;
    }
    else
    {
        _12371 = 1.0;
        _12291 = _11572;
    }
    float3 _3543 = _260._m5.xyz * _260._m4.w;
    bool _3547 = _2075._m6.w > 0.5;
    float _11983;
    if (_3547)
    {
        _11983 = 1.0;
    }
    else
    {
        float4 _11982;
        if (_3152)
        {
            float4 _11878;
            if (_11271.x > 0.0)
            {
                _11878 = _3081.sample(_1725, _11290, gradient2d(_11309.xy, _11309.zw)) * _11271.x;
            }
            else
            {
                _11878 = float4(0.0);
            }
            float4 _11980;
            if (_11271.y > 0.0)
            {
                _11980 = _11878 + (_3081.sample(_1725, _11334, gradient2d(_11354.xy, _11354.zw)) * _11271.y);
            }
            else
            {
                _11980 = _11878;
            }
            float4 _11981;
            if (_11271.z > 0.0)
            {
                _11981 = _11980 + (_3081.sample(_1725, _11381, gradient2d(_11403.xy, _11403.zw)) * _11271.z);
            }
            else
            {
                _11981 = _11980;
            }
            _11982 = _11981;
        }
        else
        {
            _11982 = _3081.sample(_1725, _3148);
        }
        _11983 = 1.0 + (_2075._m4.w * (_11982.x - 1.0));
    }
    float _12089;
    if (_3256)
    {
        float4 _12022;
        if (_3152)
        {
            float4 _12008;
            if (_11271.x > 0.0)
            {
                _12008 = _3580.sample(_1725, _11290, gradient2d(_11309.xy, _11309.zw)) * _11271.x;
            }
            else
            {
                _12008 = float4(0.0);
            }
            float4 _12020;
            if (_11271.y > 0.0)
            {
                _12020 = _12008 + (_3580.sample(_1725, _11334, gradient2d(_11354.xy, _11354.zw)) * _11271.y);
            }
            else
            {
                _12020 = _12008;
            }
            float4 _12021;
            if (_11271.z > 0.0)
            {
                _12021 = _12020 + (_3580.sample(_1725, _11381, gradient2d(_11403.xy, _11403.zw)) * _11271.z);
            }
            else
            {
                _12021 = _12020;
            }
            _12022 = _12021;
        }
        else
        {
            _12022 = _3580.sample(_1725, _3148);
        }
        _12089 = (1.0 + (_2075._m4.w * (_12022.x - 1.0))) * _12036.w;
    }
    else
    {
        _12089 = _11983;
    }
    float _3599 = abs(in.m_2149.w);
    float _12474;
    if (_3599 > 0.0)
    {
        _12474 = _12089 * fast::min(_3599, 1.0);
    }
    else
    {
        _12474 = _12089;
    }
    float3 _12662;
    if (!_3451)
    {
        float _3615 = dot(_12310, _3481);
        float3 _12654;
        if (_260._m29.x > 0.5)
        {
            float _7401 = (_260._m29.z * _12310.x) - (_260._m29.w * _12310.z);
            float _7414 = (_260._m29.w * _12310.x) + (_260._m29.z * _12310.z);
            float _7432 = 1.09254801273345947265625 * _7401;
            spvUnsafeArray<float, 9> _10837 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12310.y, 0.48860299587249755859375 * _7414, 0.48860299587249755859375 * _7401, _7432 * _12310.y, (1.09254801273345947265625 * _12310.y) * _7414, 0.3153919875621795654296875 * (((3.0 * _7414) * _7414) - 1.0), _7432 * _7414, 0.546274006366729736328125 * ((_7401 * _7401) - (_12310.y * _12310.y)) });
            spvUnsafeArray<float, 9> _7346 = _10837;
            float3 _12653;
            _12653 = float3(0.0);
            for (int _12652 = 0; _12652 < 9; )
            {
                _12653 += (_1723.read(uint2((int2(496, 256) + int2(_12652, 0))), 0).xyz * _7346[_12652]);
                _12652++;
                continue;
            }
            _12654 = fast::max(_12653, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12654 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12310.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3665 = (_12291 * ((_12654 * _12474) + ((_3543 * fast::max(_3615, 0.0)) * _12371))) + ((_3543 * ((powr(fast::max(dot(_12310, _3493), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3615))) * _12371);
        float3 _12663;
        if (_260._m13.w > 0.5)
        {
            float2 _7517 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7545 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7517.y) * _260._m13.x) + _7517.x);
            uint _7547 = _7545 >> uint(2);
            uint _7549 = _7545 & 3u;
            uint _7553 = _2896._m0[_7547][_7549] & 65535u;
            uint _7555 = _2896._m0[_7547][_7549] >> uint(16);
            float3 _12664;
            _12664 = _3665;
            float3 _3746;
            spvUnsafeArray<float2, 3> _8119;
            spvUnsafeArray<float2, 3> _8120;
            spvUnsafeArray<float2, 3> _8482;
            spvUnsafeArray<float2, 3> _8483;
            for (uint _12661 = _7553; _12661 < (_7553 + _7555); _12664 = _3746, _12661++)
            {
                uint _7561 = _12661 / 3u;
                uint _7574 = (_2917._m0[_7561 >> uint(2)][_7561 & 3u] >> ((_12661 - (_7561 * 3u)) * 10u)) & 1023u;
                float3 _7591 = _2760._m0[_7574].xyz - in.m_2767;
                float _7594 = dot(_7591, _7591);
                float _7598 = _7594 * _2760._m0[_7574].w;
                float _7603 = fast::clamp(1.0 - (_7598 * _7598), 0.0, 1.0);
                float3 _7608 = _7591 * rsqrt(fast::max(_7594, 9.9999999392252902907785028219223e-09));
                float _7626 = fast::clamp((dot(-_7608, _2802._m0[_7574].xyz) * _2794._m0[_7574].w) + _2802._m0[_7574].w, 0.0, 1.0);
                float3 _7639 = _2794._m0[_7574].xyz * ((((_7603 * _7603) * _7626) * _7626) / fast::max(_7594, 9.9999997473787516355514526367188e-05));
                float3 _12939;
                if (_3504)
                {
                    float _12873;
                    do
                    {
                        uint _7677 = uint(_260._m21.z);
                        if (_7574 < _7677)
                        {
                            float _7699 = _260._m26[_7574].z * fast::max((_260._m15[_7574] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _7723 = _260._m15[_7574] * float4((in.m_2767 + (_3499 * (_7699 * _260._m25.x))) + (_7608 * (_7699 * _260._m25.y)), 1.0);
                            float _7725 = _7723.w;
                            if (_7725 <= 0.0)
                            {
                                _12873 = 1.0;
                                break;
                            }
                            float3 _7734 = _7723.xyz / float3(_7725);
                            float _7736 = _7734.x;
                            bool _7737 = _7736 < 0.0;
                            bool _7744;
                            if (!_7737)
                            {
                                _7744 = _7736 > 1.0;
                            }
                            else
                            {
                                _7744 = _7737;
                            }
                            bool _7751;
                            if (!_7744)
                            {
                                _7751 = _7734.y < 0.0;
                            }
                            else
                            {
                                _7751 = _7744;
                            }
                            bool _7758;
                            if (!_7751)
                            {
                                _7758 = _7734.y > 1.0;
                            }
                            else
                            {
                                _7758 = _7751;
                            }
                            bool _7765;
                            if (!_7758)
                            {
                                _7765 = _7734.z > 1.0;
                            }
                            else
                            {
                                _7765 = _7758;
                            }
                            if (_7765)
                            {
                                _12873 = 1.0;
                                break;
                            }
                            float _7771 = _7734.z;
                            float2 _7944 = _260._m26[_7574].xy + (_7734.xy * _260._m23.zw);
                            float2 _7957 = _260._m22.xy * 0.5;
                            float4 _7970 = float4(_260._m26[_7574].xy + _7957, (_260._m26[_7574].xy + _260._m23.zw) - _7957);
                            float _12871;
                            do
                            {
                                int _7987 = int(_260._m25.z);
                                if (_7987 > 0)
                                {
                                    float2 _8021 = _260._m22.xy * _260._m25.w;
                                    float _8023 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8031 = 1.0 / float(_7987);
                                    float _12869;
                                    float _12870;
                                    float2 _12872;
                                    _12872 = float2(cos(_8023), sin(_8023));
                                    _12870 = 0.0;
                                    _12869 = 0.0;
                                    for (int _12868 = 0; _12868 < _7987; )
                                    {
                                        float _8042 = (float(_12868) + 0.5) * _8031;
                                        float2 _8046 = _12872 * sqrt(_8042);
                                        float _8049 = 1.0 - (0.5 * _8042);
                                        _12872 = float2((_12872.x * (-0.7373688220977783203125)) - (_12872.y * 0.675490319728851318359375), (_12872.x * 0.675490319728851318359375) + (_12872.y * (-0.7373688220977783203125)));
                                        _12870 += _8049;
                                        _12869 += (_8049 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7944 + (_8046 * _8021), _7970.xy, _7970.zw), _7771).xy, _7771));
                                        _12868++;
                                        continue;
                                    }
                                    _12871 = _12869 / _12870;
                                    break;
                                }
                                float _12867;
                                do
                                {
                                    int _8135 = int(_260._m22.z);
                                    if (_8135 <= 0)
                                    {
                                        float2 _8145 = fast::clamp(_7944, _7970.xy, _7970.zw);
                                        _12867 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8145, _7771).xy, _7771);
                                        break;
                                    }
                                    float2 _8158 = (_7944 / _260._m22.xy) + float2(0.5);
                                    float2 _8159 = floor(_8158);
                                    float2 _8164 = _8158 - _8159;
                                    float2 _8167 = _8159 - float2(0.5);
                                    bool _8171 = _8135 == 1;
                                    if (_8171)
                                    {
                                        float2 _8174 = _8164 * 2.0;
                                        _8119[0] = float2(3.0) - _8174;
                                        _8119[1] = float2(1.0) + _8174;
                                        _8120[0] = ((float2(2.0) - _8164) / _8119[0]) - float2(1.0);
                                        _8120[1] = (_8164 / _8119[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8201 = _8164 * 3.0;
                                        _8119[0] = float2(4.0) - _8201;
                                        _8119[1] = float2(7.0);
                                        _8119[2] = float2(1.0) + _8201;
                                        _8120[0] = ((float2(3.0) - (_8164 * 2.0)) / _8119[0]) - float2(2.0);
                                        _8120[1] = (float2(3.0) + _8164) / _8119[1];
                                        _8120[2] = (_8164 / _8119[2]) + float2(2.0);
                                    }
                                    int _13065 = _8171 ? 2 : 3;
                                    int _12857;
                                    float _12860;
                                    _12860 = 0.0;
                                    _12857 = 0;
                                    float _12866;
                                    for (; _12857 < _13065; _12860 = _12866, _12857++)
                                    {
                                        _12866 = _12860;
                                        for (int _12863 = 0; _12863 < _13065; )
                                        {
                                            _12866 += ((_8119[_12863].x * _8119[_12857].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8167 + float2(_8120[_12863].x, _8120[_12857].y)), _7970.xy, _7970.zw), _7771).xy, _7771));
                                            _12863++;
                                            continue;
                                        }
                                    }
                                    _12867 = _12860 * (_8171 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12871 = _12867;
                                break;
                            } while(false);
                            _12873 = _12871;
                            break;
                        }
                        uint _7783 = _7574 - _7677;
                        if (_7783 >= uint(_260._m21.w))
                        {
                            _12873 = 1.0;
                            break;
                        }
                        float _7804 = _260._m27[_7783].w * length(in.m_2767 - _260._m27[_7783].xyz);
                        float3 _7822 = ((in.m_2767 + (_3499 * (_7804 * _260._m25.x))) + (_7608 * (_7804 * _260._m25.y))) - _260._m27[_7783].xyz;
                        float3 _7824 = abs(_7822);
                        float _7826 = _7824.x;
                        float _7828 = _7824.y;
                        bool _7829 = _7826 >= _7828;
                        bool _7837;
                        if (_7829)
                        {
                            _7837 = _7826 >= _7824.z;
                        }
                        else
                        {
                            _7837 = _7829;
                        }
                        float _12837;
                        int _12839;
                        if (_7837)
                        {
                            _12839 = (_7822.x > 0.0) ? 0 : 1;
                            _12837 = _7826;
                        }
                        else
                        {
                            float _7849 = _7824.z;
                            bool _7850 = _7828 >= _7849;
                            int _12840;
                            if (_7850)
                            {
                                _12840 = (_7822.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12840 = (_7822.z > 0.0) ? 4 : 5;
                            }
                            _12839 = _12840;
                            _12837 = _7850 ? _7828 : _7849;
                        }
                        if (_12837 <= 0.0)
                        {
                            _12873 = 1.0;
                            break;
                        }
                        float2 _7887 = float2(dot(_7822, _1181[_12839]), dot(_7822, _1190[_12839])) / float2(_12837 * _260._m24.z);
                        float _7894 = _260._m28[_7783].z + (_260._m28[_7783].w / _12837);
                        if (_7894 > 1.0)
                        {
                            _12873 = 1.0;
                            break;
                        }
                        float2 _7912 = _260._m28[_7783].xy + (float2(float(spvSMod(_12839, 3)), float(_12839 / 3)) * _260._m24.xy);
                        float2 _8307 = _7912 + (float2(0.5 + (0.5 * _7887.x), 0.5 - (0.5 * _7887.y)) * _260._m24.xy);
                        float2 _8320 = _260._m22.xy * 0.5;
                        float4 _8333 = float4(_7912 + _8320, (_7912 + _260._m24.xy) - _8320);
                        float _12855;
                        do
                        {
                            int _8350 = int(_260._m25.z);
                            if (_8350 > 0)
                            {
                                float2 _8384 = _260._m22.xy * _260._m25.w;
                                float _8386 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8394 = 1.0 / float(_8350);
                                float _12853;
                                float _12854;
                                float2 _12856;
                                _12856 = float2(cos(_8386), sin(_8386));
                                _12854 = 0.0;
                                _12853 = 0.0;
                                for (int _12852 = 0; _12852 < _8350; )
                                {
                                    float _8405 = (float(_12852) + 0.5) * _8394;
                                    float2 _8409 = _12856 * sqrt(_8405);
                                    float _8412 = 1.0 - (0.5 * _8405);
                                    _12856 = float2((_12856.x * (-0.7373688220977783203125)) - (_12856.y * 0.675490319728851318359375), (_12856.x * 0.675490319728851318359375) + (_12856.y * (-0.7373688220977783203125)));
                                    _12854 += _8412;
                                    _12853 += (_8412 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8307 + (_8409 * _8384), _8333.xy, _8333.zw), _7894).xy, _7894));
                                    _12852++;
                                    continue;
                                }
                                _12855 = _12853 / _12854;
                                break;
                            }
                            float _12851;
                            do
                            {
                                int _8498 = int(_260._m22.z);
                                if (_8498 <= 0)
                                {
                                    _12851 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8307, _8333.xy, _8333.zw), _7894).xy, _7894);
                                    break;
                                }
                                float2 _8521 = (_8307 / _260._m22.xy) + float2(0.5);
                                float2 _8522 = floor(_8521);
                                float2 _8527 = _8521 - _8522;
                                float2 _8530 = _8522 - float2(0.5);
                                bool _8534 = _8498 == 1;
                                if (_8534)
                                {
                                    float2 _8537 = _8527 * 2.0;
                                    _8482[0] = float2(3.0) - _8537;
                                    _8482[1] = float2(1.0) + _8537;
                                    _8483[0] = ((float2(2.0) - _8527) / _8482[0]) - float2(1.0);
                                    _8483[1] = (_8527 / _8482[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8564 = _8527 * 3.0;
                                    _8482[0] = float2(4.0) - _8564;
                                    _8482[1] = float2(7.0);
                                    _8482[2] = float2(1.0) + _8564;
                                    _8483[0] = ((float2(3.0) - (_8527 * 2.0)) / _8482[0]) - float2(2.0);
                                    _8483[1] = (float2(3.0) + _8527) / _8482[1];
                                    _8483[2] = (_8527 / _8482[2]) + float2(2.0);
                                }
                                int _13068 = _8534 ? 2 : 3;
                                int _12841;
                                float _12844;
                                _12844 = 0.0;
                                _12841 = 0;
                                float _12850;
                                for (; _12841 < _13068; _12844 = _12850, _12841++)
                                {
                                    _12850 = _12844;
                                    for (int _12847 = 0; _12847 < _13068; )
                                    {
                                        _12850 += ((_8482[_12847].x * _8482[_12841].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8530 + float2(_8483[_12847].x, _8483[_12841].y)), _8333.xy, _8333.zw), _7894).xy, _7894));
                                        _12847++;
                                        continue;
                                    }
                                }
                                _12851 = _12844 * (_8534 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12855 = _12851;
                            break;
                        } while(false);
                        _12873 = _12855;
                        break;
                    } while(false);
                    _12939 = _7639 * _12873;
                }
                else
                {
                    _12939 = _7639;
                }
                float _3717 = dot(_12310, _7608);
                _3746 = _12664 + (((_12291 * fast::max(_3717, 0.0)) * _12939) + (_12939 * ((powr(fast::max(dot(_12310, fast::normalize(_7608 + _3488)), 0.0), _2075._m1.w) * _2075._m1.z) * step(0.0, _3717))));
            }
            _12663 = _12664;
        }
        else
        {
            _12663 = _3665;
        }
        _12662 = _12663;
    }
    else
    {
        float4 _12135;
        if (_3152)
        {
            float4 _12119;
            if (_11271.x > 0.0)
            {
                _12119 = _3580.sample(_1725, _11290, gradient2d(_11309.xy, _11309.zw)) * _11271.x;
            }
            else
            {
                _12119 = float4(0.0);
            }
            float4 _12133;
            if (_11271.y > 0.0)
            {
                _12133 = _12119 + (_3580.sample(_1725, _11334, gradient2d(_11354.xy, _11354.zw)) * _11271.y);
            }
            else
            {
                _12133 = _12119;
            }
            float4 _12134;
            if (_11271.z > 0.0)
            {
                _12134 = _12133 + (_3580.sample(_1725, _11381, gradient2d(_11403.xy, _11403.zw)) * _11271.z);
            }
            else
            {
                _12134 = _12133;
            }
            _12135 = _12134;
        }
        else
        {
            _12135 = _3580.sample(_1725, _3148);
        }
        float _3769 = fast::clamp(_2075._m4.x * _12135.z, 0.0, 1.0);
        float _3777 = fast::clamp(_2075._m4.y * _12135.y, 0.04500000178813934326171875, 1.0);
        float _12282;
        float _12300;
        if (_12152 > 0.0)
        {
            _12300 = mix(_3769, _12225.y, _12152);
            _12282 = mix(_3777, fast::max(_12225.x, 0.04500000178813934326171875), _12152);
        }
        else
        {
            _12300 = _3769;
            _12282 = _3777;
        }
        float _3796 = _12282 * _12282;
        float3 _3801 = _12291 * (1.0 - _12300);
        float3 _3807 = mix(float3(0.039999999105930328369140625), _12291, float3(_12300));
        bool _3811 = _11423 > 0.0;
        float3 _12355;
        if (_3811)
        {
            float3 _3816 = dfdx(in.m_2767);
            float3 _3818 = dfdy(in.m_2767);
            float3 _3819 = cross(_3816, _3818);
            float3 _12356;
            if (dot(_3819, _3819) > 9.9999996826552253889678874634872e-21)
            {
                _12356 = fast::normalize((fast::normalize(_3819) * ((dot(_3819, _3488) < 0.0) ? (-1.0) : 1.0)) + (_12310 - _3252));
            }
            else
            {
                _12356 = _12310;
            }
            _12355 = _12356;
        }
        else
        {
            _12355 = _12310;
        }
        float _3845 = fast::max(dot(_12355, _3488), 9.9999997473787516355514526367188e-05);
        float _3854 = dot(_12355, _3481);
        float _3855 = fast::clamp(_3854, 0.0, 1.0);
        float _3860 = fast::clamp(dot(_12355, _3493), 0.0, 1.0);
        float _3865 = fast::clamp(dot(_3488, _3493), 0.0, 1.0);
        float _12359;
        float _12360;
        if (_3811)
        {
            _12360 = fast::max(_3845, 0.5);
            _12359 = fast::max(_3865, 0.5);
        }
        else
        {
            _12360 = _3845;
            _12359 = _3865;
        }
        float3 _8727 = float3(1.0) - _3807;
        float3 _8730 = _3807 + (_8727 * powr(1.0 - _12359, 5.0));
        float _8737 = _3796 * _3796;
        float _8742 = _8737 - 1.0;
        float _8744 = ((_3860 * _3860) * _8742) + 1.0;
        float _8764 = 1.0 - _8737;
        float _8768 = sqrt(((_12360 * _12360) * _8764) + _8737);
        float3 _3911 = (((((float3(1.0) - _8730) * _3801) * fast::clamp(dot(_12310, _3481), 0.0, 1.0)) + (((_8730 * ((_8737 / ((3.1415927410125732421875 * _8744) * _8744)) * (0.5 / fast::max((_3855 * _8768) + (_12360 * sqrt(((_3855 * _3855) * _8764) + _8737)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3855)) * _3543) * _12371;
        float3 _12488;
        if (_3811)
        {
            _12488 = _3911 + (((((_3801 * _3543) * _12371) * _11423) * fast::clamp(-_3854, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3488, _3481), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12488 = _3911;
        }
        float3 _12410;
        float2 _12434;
        float3 _12446;
        if (_260._m29.x > 0.5)
        {
            float4 _8801 = _1829.sample(_1831, (((float2(_12360, _12282) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8860 = (_260._m29.z * _12310.x) - (_260._m29.w * _12310.z);
            float _8873 = (_260._m29.w * _12310.x) + (_260._m29.z * _12310.z);
            float _8891 = 1.09254801273345947265625 * _8860;
            spvUnsafeArray<float, 9> _10818 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12310.y, 0.48860299587249755859375 * _8873, 0.48860299587249755859375 * _8860, _8891 * _12310.y, (1.09254801273345947265625 * _12310.y) * _8873, 0.3153919875621795654296875 * (((3.0 * _8873) * _8873) - 1.0), _8891 * _8873, 0.546274006366729736328125 * ((_8860 * _8860) - (_12310.y * _12310.y)) });
            spvUnsafeArray<float, 9> _8805 = _10818;
            float3 _12392;
            _12392 = float3(0.0);
            for (int _12391 = 0; _12391 < 9; )
            {
                _12392 += (_1723.read(uint2((int2(496, 256) + int2(_12391, 0))), 0).xyz * _8805[_12391]);
                _12391++;
                continue;
            }
            float3 _3963 = reflect(-_3488, _12355);
            float _8986 = _3963.x;
            float _8991 = _3963.z;
            float2 _9023 = float2((precise::atan2((_260._m29.z * _8986) - (_260._m29.w * _8991), -((_260._m29.w * _8986) + (_260._m29.z * _8991))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3963.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8955 = _12282 * 5.0;
            int _8958 = min(int(_8955), 4);
            float2 _9044 = (_9023 * float2(_1785[_8958].zw)) - float2(0.5);
            float2 _9046 = floor(_9044);
            float2 _9049 = _9044 - _9046;
            int _9052 = int(_9046.x);
            int _9055 = int(_9046.y);
            int _12395;
            if (_9052 < 0)
            {
                _12395 = _9052 + _1785[_8958].z;
            }
            else
            {
                _12395 = _9052;
            }
            int _12396;
            if (_12395 >= _1785[_8958].z)
            {
                _12396 = _12395 - _1785[_8958].z;
            }
            else
            {
                _12396 = _12395;
            }
            int _9075 = _12396 + 1;
            int _13069 = (_9075 == _1785[_8958].z) ? 0 : _9075;
            int _9090 = min((_9055 + 1), (_1785[_8958].w - 1));
            int _9092 = max(_9055, 0);
            float3 _9145 = float3(_9049.x);
            int _8965 = _8958 + 1;
            float2 _9177 = (_9023 * float2(_1785[_8965].zw)) - float2(0.5);
            float2 _9179 = floor(_9177);
            float2 _9182 = _9177 - _9179;
            int _9185 = int(_9179.x);
            int _9188 = int(_9179.y);
            int _12402;
            if (_9185 < 0)
            {
                _12402 = _9185 + _1785[_8965].z;
            }
            else
            {
                _12402 = _9185;
            }
            int _12403;
            if (_12402 >= _1785[_8965].z)
            {
                _12403 = _12402 - _1785[_8965].z;
            }
            else
            {
                _12403 = _12402;
            }
            int _9208 = _12403 + 1;
            int _13070 = (_9208 == _1785[_8965].z) ? 0 : _9208;
            int _9223 = min((_9188 + 1), (_1785[_8965].w - 1));
            int _9225 = max(_9188, 0);
            float3 _9278 = float3(_9182.x);
            float3 _8980 = mix(mix(mix(_1723.read(uint2((_1785[_8958].xy + int2(_12396, _9092))), 0).xyz, _1723.read(uint2((_1785[_8958].xy + int2(_13069, _9092))), 0).xyz, _9145), mix(_1723.read(uint2((_1785[_8958].xy + int2(_12396, _9090))), 0).xyz, _1723.read(uint2((_1785[_8958].xy + int2(_13069, _9090))), 0).xyz, _9145), float3(_9049.y)), mix(mix(_1723.read(uint2((_1785[_8965].xy + int2(_12403, _9225))), 0).xyz, _1723.read(uint2((_1785[_8965].xy + int2(_13070, _9225))), 0).xyz, _9278), mix(_1723.read(uint2((_1785[_8965].xy + int2(_12403, _9223))), 0).xyz, _1723.read(uint2((_1785[_8965].xy + int2(_13070, _9223))), 0).xyz, _9278), float3(_9182.y)), float3(_8955 - float(_8958))) * _260._m29.y;
            _12446 = fast::max(_12392, float3(0.0)) * _260._m29.y;
            _12434 = _8801.xy;
            _12410 = _8980;
        }
        else
        {
            float4 _9296 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12282) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9298 = _9296.x;
            float3 _9333 = mix(_260._m9.xyz, _260._m8.xyz, float3((_12310.y * 0.5) + 0.5)) * _260._m8.w;
            _12446 = _9333;
            _12434 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9298 * _9298, exp2((-9.27999973297119140625) * _12360)) * _9298) + _9296.y)) + _9296.zw;
            _12410 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3488, _12355).y * 0.5) + 0.5)) * _260._m8.w, _9333, float3(_12282));
        }
        bool _3995;
        if (_3547)
        {
            _3995 = _260._m33.z > 0.5;
        }
        else
        {
            _3995 = _3547;
        }
        float3 _12455;
        if (_3995)
        {
            float3 _12431;
            do
            {
                float _9412 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2767) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3499, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12282));
                if (_9412 <= 0.0)
                {
                    _12431 = _12410;
                    break;
                }
                float4 _9437 = _260._m30 * float4(in.m_2767 + ((_12310 - (_260._m31.xyz * dot(_12310, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9450 = ((float2(_9437.x, -_9437.y) / float2(_9437.w)) * 0.5) + float2(0.5);
                float _9454 = _260._m32.z * _12282;
                float3 _12429;
                float _12430;
                _12430 = 0.0;
                _12429 = float3(0.0);
                for (int _12428 = 0; _12428 < 12; )
                {
                    float _9461 = float(_12428);
                    float _9469 = _9461 * 2.3999631404876708984375;
                    float2 _9481 = _9450 + (float2(cos(_9469) * _260._m33.y, sin(_9469)) * (sqrt((_9461 + 0.5) * 0.083333335816860198974609375) * _9454));
                    float2 _9486 = fast::min(_9481, float2(1.0) - _9481);
                    float _9492 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9486.x, _9486.y));
                    float4 _9500 = _3081.sample(_1725, fast::clamp(_9481, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9502 = _9500.xyz;
                    _12430 += (_9500.w * _9492);
                    _12429 += ((_9502 / (float3(1.0) - fast::min(_9502, float3(0.99500000476837158203125)))) * _9492);
                    _12428++;
                    continue;
                }
                _12431 = mix(_12410, (_12429 * float3(0.083333335816860198974609375)) + (_12410 * (1.0 - (_12430 * 0.083333335816860198974609375))), float3(_9412));
                break;
            } while(false);
            _12455 = _12431;
        }
        else
        {
            _12455 = _12410;
        }
        float3 _4015 = (_3807 * _12434.x) + float3(_12434.y);
        float3 _4031 = _12488 + (((((float3(1.0) - _4015) * _3801) * _12446) + (_4015 * _12455)) * _12474);
        float3 _12665;
        if (_260._m13.w > 0.5)
        {
            float2 _9566 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9594 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2767) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9566.y) * _260._m13.x) + _9566.x);
            uint _9596 = _9594 >> uint(2);
            uint _9598 = _9594 & 3u;
            uint _9602 = _2896._m0[_9596][_9598] & 65535u;
            uint _9604 = _2896._m0[_9596][_9598] >> uint(16);
            float3 _12610;
            _12610 = _4031;
            float3 _4131;
            spvUnsafeArray<float2, 3> _10168;
            spvUnsafeArray<float2, 3> _10169;
            spvUnsafeArray<float2, 3> _10531;
            spvUnsafeArray<float2, 3> _10532;
            for (uint _12491 = _9602; _12491 < (_9602 + _9604); _12610 = _4131, _12491++)
            {
                uint _9610 = _12491 / 3u;
                uint _9623 = (_2917._m0[_9610 >> uint(2)][_9610 & 3u] >> ((_12491 - (_9610 * 3u)) * 10u)) & 1023u;
                float3 _9640 = _2760._m0[_9623].xyz - in.m_2767;
                float _9643 = dot(_9640, _9640);
                float _9647 = _9643 * _2760._m0[_9623].w;
                float _9652 = fast::clamp(1.0 - (_9647 * _9647), 0.0, 1.0);
                float3 _9657 = _9640 * rsqrt(fast::max(_9643, 9.9999999392252902907785028219223e-09));
                float _9675 = fast::clamp((dot(-_9657, _2802._m0[_9623].xyz) * _2794._m0[_9623].w) + _2802._m0[_9623].w, 0.0, 1.0);
                float3 _9688 = _2794._m0[_9623].xyz * ((((_9652 * _9652) * _9675) * _9675) / fast::max(_9643, 9.9999997473787516355514526367188e-05));
                float3 _12608;
                if (_3504)
                {
                    float _12528;
                    do
                    {
                        uint _9726 = uint(_260._m21.z);
                        if (_9623 < _9726)
                        {
                            float _9748 = _260._m26[_9623].z * fast::max((_260._m15[_9623] * float4(in.m_2767, 1.0)).w, 0.0);
                            float4 _9772 = _260._m15[_9623] * float4((in.m_2767 + (_3499 * (_9748 * _260._m25.x))) + (_9657 * (_9748 * _260._m25.y)), 1.0);
                            float _9774 = _9772.w;
                            if (_9774 <= 0.0)
                            {
                                _12528 = 1.0;
                                break;
                            }
                            float3 _9783 = _9772.xyz / float3(_9774);
                            float _9785 = _9783.x;
                            bool _9786 = _9785 < 0.0;
                            bool _9793;
                            if (!_9786)
                            {
                                _9793 = _9785 > 1.0;
                            }
                            else
                            {
                                _9793 = _9786;
                            }
                            bool _9800;
                            if (!_9793)
                            {
                                _9800 = _9783.y < 0.0;
                            }
                            else
                            {
                                _9800 = _9793;
                            }
                            bool _9807;
                            if (!_9800)
                            {
                                _9807 = _9783.y > 1.0;
                            }
                            else
                            {
                                _9807 = _9800;
                            }
                            bool _9814;
                            if (!_9807)
                            {
                                _9814 = _9783.z > 1.0;
                            }
                            else
                            {
                                _9814 = _9807;
                            }
                            if (_9814)
                            {
                                _12528 = 1.0;
                                break;
                            }
                            float _9820 = _9783.z;
                            float2 _9993 = _260._m26[_9623].xy + (_9783.xy * _260._m23.zw);
                            float2 _10006 = _260._m22.xy * 0.5;
                            float4 _10019 = float4(_260._m26[_9623].xy + _10006, (_260._m26[_9623].xy + _260._m23.zw) - _10006);
                            float _12526;
                            do
                            {
                                int _10036 = int(_260._m25.z);
                                if (_10036 > 0)
                                {
                                    float2 _10070 = _260._m22.xy * _260._m25.w;
                                    float _10072 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10080 = 1.0 / float(_10036);
                                    float _12524;
                                    float _12525;
                                    float2 _12527;
                                    _12527 = float2(cos(_10072), sin(_10072));
                                    _12525 = 0.0;
                                    _12524 = 0.0;
                                    for (int _12523 = 0; _12523 < _10036; )
                                    {
                                        float _10091 = (float(_12523) + 0.5) * _10080;
                                        float2 _10095 = _12527 * sqrt(_10091);
                                        float _10098 = 1.0 - (0.5 * _10091);
                                        _12527 = float2((_12527.x * (-0.7373688220977783203125)) - (_12527.y * 0.675490319728851318359375), (_12527.x * 0.675490319728851318359375) + (_12527.y * (-0.7373688220977783203125)));
                                        _12525 += _10098;
                                        _12524 += (_10098 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_9993 + (_10095 * _10070), _10019.xy, _10019.zw), _9820).xy, _9820));
                                        _12523++;
                                        continue;
                                    }
                                    _12526 = _12524 / _12525;
                                    break;
                                }
                                float _12522;
                                do
                                {
                                    int _10184 = int(_260._m22.z);
                                    if (_10184 <= 0)
                                    {
                                        float2 _10194 = fast::clamp(_9993, _10019.xy, _10019.zw);
                                        _12522 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10194, _9820).xy, _9820);
                                        break;
                                    }
                                    float2 _10207 = (_9993 / _260._m22.xy) + float2(0.5);
                                    float2 _10208 = floor(_10207);
                                    float2 _10213 = _10207 - _10208;
                                    float2 _10216 = _10208 - float2(0.5);
                                    bool _10220 = _10184 == 1;
                                    if (_10220)
                                    {
                                        float2 _10223 = _10213 * 2.0;
                                        _10168[0] = float2(3.0) - _10223;
                                        _10168[1] = float2(1.0) + _10223;
                                        _10169[0] = ((float2(2.0) - _10213) / _10168[0]) - float2(1.0);
                                        _10169[1] = (_10213 / _10168[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10250 = _10213 * 3.0;
                                        _10168[0] = float2(4.0) - _10250;
                                        _10168[1] = float2(7.0);
                                        _10168[2] = float2(1.0) + _10250;
                                        _10169[0] = ((float2(3.0) - (_10213 * 2.0)) / _10168[0]) - float2(2.0);
                                        _10169[1] = (float2(3.0) + _10213) / _10168[1];
                                        _10169[2] = (_10213 / _10168[2]) + float2(2.0);
                                    }
                                    int _13072 = _10220 ? 2 : 3;
                                    int _12512;
                                    float _12515;
                                    _12515 = 0.0;
                                    _12512 = 0;
                                    float _12521;
                                    for (; _12512 < _13072; _12515 = _12521, _12512++)
                                    {
                                        _12521 = _12515;
                                        for (int _12518 = 0; _12518 < _13072; )
                                        {
                                            _12521 += ((_10168[_12518].x * _10168[_12512].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10216 + float2(_10169[_12518].x, _10169[_12512].y)), _10019.xy, _10019.zw), _9820).xy, _9820));
                                            _12518++;
                                            continue;
                                        }
                                    }
                                    _12522 = _12515 * (_10220 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12526 = _12522;
                                break;
                            } while(false);
                            _12528 = _12526;
                            break;
                        }
                        uint _9832 = _9623 - _9726;
                        if (_9832 >= uint(_260._m21.w))
                        {
                            _12528 = 1.0;
                            break;
                        }
                        float _9853 = _260._m27[_9832].w * length(in.m_2767 - _260._m27[_9832].xyz);
                        float3 _9871 = ((in.m_2767 + (_3499 * (_9853 * _260._m25.x))) + (_9657 * (_9853 * _260._m25.y))) - _260._m27[_9832].xyz;
                        float3 _9873 = abs(_9871);
                        float _9875 = _9873.x;
                        float _9877 = _9873.y;
                        bool _9878 = _9875 >= _9877;
                        bool _9886;
                        if (_9878)
                        {
                            _9886 = _9875 >= _9873.z;
                        }
                        else
                        {
                            _9886 = _9878;
                        }
                        float _12492;
                        int _12494;
                        if (_9886)
                        {
                            _12494 = (_9871.x > 0.0) ? 0 : 1;
                            _12492 = _9875;
                        }
                        else
                        {
                            float _9898 = _9873.z;
                            bool _9899 = _9877 >= _9898;
                            int _12495;
                            if (_9899)
                            {
                                _12495 = (_9871.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12495 = (_9871.z > 0.0) ? 4 : 5;
                            }
                            _12494 = _12495;
                            _12492 = _9899 ? _9877 : _9898;
                        }
                        if (_12492 <= 0.0)
                        {
                            _12528 = 1.0;
                            break;
                        }
                        float2 _9936 = float2(dot(_9871, _1181[_12494]), dot(_9871, _1190[_12494])) / float2(_12492 * _260._m24.z);
                        float _9943 = _260._m28[_9832].z + (_260._m28[_9832].w / _12492);
                        if (_9943 > 1.0)
                        {
                            _12528 = 1.0;
                            break;
                        }
                        float2 _9961 = _260._m28[_9832].xy + (float2(float(spvSMod(_12494, 3)), float(_12494 / 3)) * _260._m24.xy);
                        float2 _10356 = _9961 + (float2(0.5 + (0.5 * _9936.x), 0.5 - (0.5 * _9936.y)) * _260._m24.xy);
                        float2 _10369 = _260._m22.xy * 0.5;
                        float4 _10382 = float4(_9961 + _10369, (_9961 + _260._m24.xy) - _10369);
                        float _12510;
                        do
                        {
                            int _10399 = int(_260._m25.z);
                            if (_10399 > 0)
                            {
                                float2 _10433 = _260._m22.xy * _260._m25.w;
                                float _10435 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10443 = 1.0 / float(_10399);
                                float _12508;
                                float _12509;
                                float2 _12511;
                                _12511 = float2(cos(_10435), sin(_10435));
                                _12509 = 0.0;
                                _12508 = 0.0;
                                for (int _12507 = 0; _12507 < _10399; )
                                {
                                    float _10454 = (float(_12507) + 0.5) * _10443;
                                    float2 _10458 = _12511 * sqrt(_10454);
                                    float _10461 = 1.0 - (0.5 * _10454);
                                    _12511 = float2((_12511.x * (-0.7373688220977783203125)) - (_12511.y * 0.675490319728851318359375), (_12511.x * 0.675490319728851318359375) + (_12511.y * (-0.7373688220977783203125)));
                                    _12509 += _10461;
                                    _12508 += (_10461 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10356 + (_10458 * _10433), _10382.xy, _10382.zw), _9943).xy, _9943));
                                    _12507++;
                                    continue;
                                }
                                _12510 = _12508 / _12509;
                                break;
                            }
                            float _12506;
                            do
                            {
                                int _10547 = int(_260._m22.z);
                                if (_10547 <= 0)
                                {
                                    _12506 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10356, _10382.xy, _10382.zw), _9943).xy, _9943);
                                    break;
                                }
                                float2 _10570 = (_10356 / _260._m22.xy) + float2(0.5);
                                float2 _10571 = floor(_10570);
                                float2 _10576 = _10570 - _10571;
                                float2 _10579 = _10571 - float2(0.5);
                                bool _10583 = _10547 == 1;
                                if (_10583)
                                {
                                    float2 _10586 = _10576 * 2.0;
                                    _10531[0] = float2(3.0) - _10586;
                                    _10531[1] = float2(1.0) + _10586;
                                    _10532[0] = ((float2(2.0) - _10576) / _10531[0]) - float2(1.0);
                                    _10532[1] = (_10576 / _10531[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10613 = _10576 * 3.0;
                                    _10531[0] = float2(4.0) - _10613;
                                    _10531[1] = float2(7.0);
                                    _10531[2] = float2(1.0) + _10613;
                                    _10532[0] = ((float2(3.0) - (_10576 * 2.0)) / _10531[0]) - float2(2.0);
                                    _10532[1] = (float2(3.0) + _10576) / _10531[1];
                                    _10532[2] = (_10576 / _10531[2]) + float2(2.0);
                                }
                                int _13075 = _10583 ? 2 : 3;
                                int _12496;
                                float _12499;
                                _12499 = 0.0;
                                _12496 = 0;
                                float _12505;
                                for (; _12496 < _13075; _12499 = _12505, _12496++)
                                {
                                    _12505 = _12499;
                                    for (int _12502 = 0; _12502 < _13075; )
                                    {
                                        _12505 += ((_10531[_12502].x * _10531[_12496].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10579 + float2(_10532[_12502].x, _10532[_12496].y)), _10382.xy, _10382.zw), _9943).xy, _9943));
                                        _12502++;
                                        continue;
                                    }
                                }
                                _12506 = _12499 * (_10583 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12510 = _12506;
                            break;
                        } while(false);
                        _12528 = _12510;
                        break;
                    } while(false);
                    _12608 = _9688 * _12528;
                }
                else
                {
                    _12608 = _9688;
                }
                float3 _4083 = fast::normalize(_9657 + _3488);
                float _4088 = fast::clamp(dot(_12310, _9657), 0.0, 1.0);
                float _4093 = fast::clamp(dot(_12310, _4083), 0.0, 1.0);
                float3 _10718 = _3807 + (_8727 * powr(1.0 - fast::clamp(dot(_3488, _4083), 0.0, 1.0), 5.0));
                float _10732 = ((_4093 * _4093) * _8742) + 1.0;
                _4131 = _12610 + (((((float3(1.0) - _10718) * _3801) + ((_10718 * ((_8737 / ((3.1415927410125732421875 * _10732) * _10732)) * (0.5 / fast::max((_4088 * _8768) + (_12360 * sqrt(((_4088 * _4088) * _8764) + _8737)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4088) * _12608);
            }
            _12665 = _12610;
        }
        else
        {
            _12665 = _4031;
        }
        _12662 = _12665;
    }
    float4 _4148 = _4143.sample(_1725, _3148);
    float _4166 = -length(_3487);
    float _12711;
    if (_260._m9.w != 0.0)
    {
        float _4190 = _260._m9.w * (in.m_2767 - _260._m6.xyz).y;
        float _12708;
        if (abs(_4190) < 9.9999997473787516355514526367188e-05)
        {
            _12708 = 1.0 - (0.5 * _4190);
        }
        else
        {
            _12708 = (1.0 - exp(fast::min(-_4190, 60.0))) / _4190;
        }
        _12711 = 1.0 - exp((_4166 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12708);
    }
    else
    {
        _12711 = 1.0 - exp(_4166 * _260._m7.w);
    }
    float3 _4241 = mix(mix(_12662, _12291, float3(_2075._m1.y)) + ((_2075._m5.xyz * _4148.xyz) * (float3(1.0) + in.m_3501.yzw)), _260._m7.xyz, float3(_12711));
    float3 _12712;
    if (_260._m33.w > 0.5)
    {
        _12712 = _4241 / (float3(1.0) + _4241);
    }
    else
    {
        _12712 = _4241;
    }
    out.m_4253 = float4(_12712, in.m_3167.w);
    float2 _12836;
    do
    {
        if (in.m_4263.w <= 0.0)
        {
            _12836 = float2(0.0);
            break;
        }
        _12836 = ((in.m_4263.xy / float2(in.m_4263.w)) - (in.m_4262.xy / float2(in.m_4262.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4261 = _12836;
    return out;
}

