// Generated from contact_shadows.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 2f3a96d4899f5ec5
// glsl-fnv1a64: daaa420ea733d838

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _33
{
    float4x4 _m0;
    float4x4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
};

struct _218
{
    uint _m0[1];
};

constant uint3 gl_WorkGroupSize [[maybe_unused]] = uint3(8u, 8u, 1u);

kernel void compute_main(constant _33& _35 [[buffer(2)]], device _218& _220 [[buffer(20)]], texture2d<float> _59 [[texture(1)]], sampler _63 [[sampler(1)]], uint3 gl_GlobalInvocationID [[thread_position_in_grid]])
{
    do
    {
        int2 _144 = int2(gl_GlobalInvocationID.xy);
        int2 _150 = int2(_35._m7.xy);
        int _153 = _144.x;
        int _155 = _150.x;
        bool _156 = _153 >= _155;
        bool _165;
        if (!_156)
        {
            _165 = _144.y >= _150.y;
        }
        else
        {
            _165 = _156;
        }
        if (_165)
        {
            break;
        }
        uint _179 = uint((_144.y * _155) + _153);
        int2 _192 = int2(_35._m5.xy) - int2(1);
        int2 _193 = min((_144 << int2(int(_35._m7.z))), _192);
        float4 _663 = _59.read(uint2(clamp(_193, int2(0), _192)), 0);
        float _664 = _663.x;
        bool _202 = _35._m4.z > 0.5;
        bool _834;
        if (_202)
        {
            _834 = _664 <= 0.0;
        }
        else
        {
            _834 = _664 >= 1.0;
        }
        if (_834)
        {
            _220._m0[_179] = 2139095039u;
            break;
        }
        float4 _259 = _35._m1 * float4((((float(_193.x) + 0.5) * _35._m5.z) * 2.0) - 1.0, 1.0 - (((float(_193.y) + 0.5) * _35._m5.w) * 2.0), _664, 1.0);
        float3 _268 = _259.xyz / float3(_259.w);
        float _278 = dot(_35._m2.xyz, _268) + _35._m2.w;
        float3 _296 = _268 + (_35._m3.xyz * _35._m3.w);
        float4 _314 = _35._m0 * float4(_268, 1.0);
        float4 _323 = _35._m0 * float4(_296, 1.0);
        float _326 = _323.w;
        float _836;
        if (_326 < 0.001000000047497451305389404296875)
        {
            float _332 = _314.w;
            _836 = (_332 - 0.001000000047497451305389404296875) / fast::max(_332 - _326, 9.9999999747524270787835121154785e-07);
        }
        else
        {
            _836 = 1.0;
        }
        float4 _346 = mix(_314, _323, float4(_836));
        float _670 = _314.w;
        float2 _685 = float2(((_314.x / _670) * 0.5) + 0.5, 0.5 - ((_314.y / _670) * 0.5)) * _35._m5.xy;
        float _691 = _346.w;
        float2 _367 = float2(_278 / _670, 1.0 / _670);
        float2 _376 = float2(mix(_278, dot(_35._m2.xyz, _296) + _35._m2.w, _836) / _691, 1.0 / _691);
        float2 _380 = (float2(((_346.x / _691) * 0.5) + 0.5, 0.5 - ((_346.y / _691) * 0.5)) * _35._m5.xy) - _685;
        float _383 = length(_380);
        float _869;
        if ((_383 >= 1.0) && (_836 > 0.0))
        {
            int2 _404 = select(int2(1, 0), int2(0, 1), bool2(abs(_380.x) > abs(_380.y)));
            int _408 = int(_35._m4.x);
            float _719 = fract(52.98291778564453125 * fract(dot(float2(_144) + float2(5.588237762451171875 * _35._m4.y), float2(0.067110560834407806396484375, 0.005837149918079376220703125))));
            int _420 = max((_408 / 6), 1);
            float4 _858;
            float _866;
            _866 = 0.0;
            _858 = float4(0.0);
            float4 _872;
            float _874;
            for (int _838 = 0; _838 < _408; _866 = _874, _858 = _872, _838++)
            {
                float _440 = (float(_838) + _719) / float(_408);
                if ((_440 * _383) < 1.0)
                {
                    _874 = _866;
                    _872 = _858;
                    continue;
                }
                float2 _453 = _685 + (_380 * _440);
                float _455 = _453.x;
                bool _456 = _455 < 0.0;
                bool _463;
                if (!_456)
                {
                    _463 = _453.y < 0.0;
                }
                else
                {
                    _463 = _456;
                }
                bool _472;
                if (!_463)
                {
                    _472 = _455 >= _35._m5.x;
                }
                else
                {
                    _472 = _463;
                }
                bool _481;
                if (!_472)
                {
                    _481 = _453.y >= _35._m5.y;
                }
                else
                {
                    _481 = _472;
                }
                if (_481)
                {
                    break;
                }
                int2 _487 = int2(_453);
                float4 _734 = _59.read(uint2(clamp(_487, int2(0), _192)), 0);
                float _735 = _734.x;
                bool _839;
                if (_202)
                {
                    _839 = _735 <= 0.0;
                }
                else
                {
                    _839 = _735 >= 1.0;
                }
                if (_839)
                {
                    _874 = _866;
                    _872 = _858;
                    continue;
                }
                float2 _510 = mix(_367, _376, float2(_440));
                float _516 = _510.x / _510.y;
                float _745 = (_35._m6.z * _735) + _35._m6.w;
                float _759 = abs(((_35._m6.x * _735) + _35._m6.y) / ((abs(_745) < 9.9999999600419720025001879548654e-13) ? 9.9999999600419720025001879548654e-13 : _745));
                float _524 = _516 - _759;
                float _528 = 0.00069999997504055500030517578125 * _516;
                bool _531 = _524 <= _528;
                bool _544;
                if (!_531)
                {
                    _544 = _524 >= ((_528 + _35._m4.w) + (0.0199999995529651641845703125 * _759));
                }
                else
                {
                    _544 = _531;
                }
                if (_544)
                {
                    _874 = _866;
                    _872 = _858;
                    continue;
                }
                float4 _774 = _59.read(uint2(clamp(_487 + _404, int2(0), _192)), 0);
                float _775 = _774.x;
                float _785 = (_35._m6.z * _775) + _35._m6.w;
                float _558 = abs(abs(((_35._m6.x * _775) + _35._m6.y) / ((abs(_785) < 9.9999999600419720025001879548654e-13) ? 9.9999999600419720025001879548654e-13 : _785)) - _759);
                float _567 = _528 + ((_558 > (0.0199999995529651641845703125 * _759)) ? 0.0 : _558);
                bool _570 = _524 <= _567;
                bool _579;
                if (!_570)
                {
                    _579 = _524 >= (_567 + _35._m4.w);
                }
                else
                {
                    _579 = _570;
                }
                if (_579)
                {
                    _874 = _866;
                    _872 = _858;
                    continue;
                }
                float _598 = fast::clamp((_524 - _567) / ((0.001000000047497451305389404296875 * _516) + 9.9999997473787516355514526367188e-05), 0.0, 1.0) * (1.0 - smoothstep(0.75, 1.0, _440));
                float4 _873;
                float _875;
                if (_838 < _420)
                {
                    _875 = fast::max(_866, _598);
                    _873 = _858;
                }
                else
                {
                    _875 = _866;
                    _873 = fast::max(_858, float4(int4(_838 & 3) == int4(0, 1, 2, 3)) * _598);
                }
                _874 = _875;
                _872 = _873;
            }
            _869 = 1.0 - fast::max(_866, dot(_858, float4(0.25)));
        }
        else
        {
            _869 = 1.0;
        }
        _220._m0[_179] = (as_type<uint>(fast::max(_278, 0.0)) & 4294967040u) | uint((fast::clamp(_869, 0.0, 1.0) * 255.0) + 0.5);
        break;
    } while(false);
}

