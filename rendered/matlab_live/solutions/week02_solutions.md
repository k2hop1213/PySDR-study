# 2주차: IQ 샘플링 + 잡음과 dB (3장, 10장) — 해답 (MATLAB)

읽을 범위: 3장 IQ Sampling  [https://pysdr.org/content/sampling.html](https://pysdr.org/content/sampling.html) 10장 Noise and Random  [https://pysdr.org/content/noise.html](https://pysdr.org/content/noise.html)

푸는 법: 파일 맨 아래 "문제 함수"의 TODO를 채운 뒤, 각 문제의 채점 섹션을 Ctrl+Enter(섹션 실행)로 실행하세요. "✅ 문제 N 통과!"가 나오면 통과입니다.

Python 버전과 다른 점: numpy는 난수 생성기(rng)를 함수 인자로 넘기지만, MATLAB은 rng(시드)로 전역 난수 상태를 정하고 randn을 그냥 부릅니다. 그래서 함수 인자에서 rng가 빠졌습니다.

```matlab
clear; close all; clc;
set(0, 'DefaultAxesFontName', 'Malgun Gothic');
set(0, 'DefaultAxesXGrid', 'on', 'DefaultAxesYGrid', 'on');
```

# 문제 1. dB ↔ 선형 변환 — 채점

다음 네 함수를 작성하세요. pow2db(p) : 전력비 → dB db2pow(db) : dB → 전력비 avg\_power(x) : 신호의 평균 전력 (복소 신호도 지원: mean(`x`^2)) avg\_power\_db(x) : 평균 전력을 dB로 참고: Python 버전의 power()는 MATLAB 내장 함수 power(.^ 연산)와 이름이 겹쳐서 avg\_power로 바꿨습니다. pow2db/db2pow는 Signal Processing Toolbox에도 있지만, 여기서는 직접 만들어 봅니다.

```matlab
assert(isclose(pow2db(100), 20) && isclose(pow2db(2), 3.0103, 1e-3));
assert(isclose(db2pow(-30), 1e-3));
assert(isclose(avg_power(exp(1j*linspace(0, 10, 100))), 1.0));
assert(isclose(avg_power(sin(2*pi*(0:999)/100)), 0.5));
assert(isclose(avg_power_db(2*ones(1, 10)), pow2db(4)));
ok('문제 1');
```

# 문제 2. 복소 AWGN 추가 — 채점

복소 신호 x에 목표 SNR(dB)의 복소 백색 가우시안 잡음을 더해 반환하는 add\_awgn(x, snr\_db)를 작성하세요. 힌트: 복소 잡음 전력 Pn → I와 Q 각각의 분산은 Pn/2. randn(size(x))를 사용하세요.

```matlab
rng(2);
x = 3*exp(2j*pi*0.05*(0:199999));
for snr = [20, 5, -5]
    n = add_awgn(x, snr) - x;
    meas = avg_power_db(x) - avg_power_db(n);
    assert(abs(meas - snr) < 0.1, sprintf('SNR %d dB 목표, 측정 %.2f dB', snr, meas));
    assert(abs(avg_power_db(real(n)) - avg_power_db(imag(n))) < 0.1, 'I/Q 잡음 전력이 같아야 합니다');
end
ok('문제 2');
```

# 문제 3. 주파수 이동 (믹싱) — 채점

복소 기저대역 신호 x를 f\_shift만큼 주파수 이동시키는 freq\_shift(x, f\_shift, fs)를 작성하세요. 힌트: exp(1j\*2\*pi\*f\_shift\*t)를 곱한다. (원소별 곱셈은 .\*)

```matlab
fs = 1e6; N = 1000;
t = (0:N-1) / fs;
x = exp(2j*pi*100e3*t);
y = freq_shift(x, -250e3, fs);
f = ref_freq_axis(N, fs);
[~, k] = max(abs(fftshift(fft(y))));
fprintf('이동 후 피크: %g Hz\n', f(k));
assert(isclose(f(k), -150e3));
ok('문제 3');
```

# 문제 4. PSD로 SNR 추정하기 — 채점

잡음 섞인 신호의 SNR을 FFT만 보고 추정하는 estimate\_snr\_db(x, fs, f\_sig, bw)를 작성하세요. \- PSD = `FFT`^2 (fftshift) \- `f - f_sig` <= bw/2 구간 = 신호(+그 구간의 잡음), 나머지 = 잡음 \- 나머지 구간의 평균으로 잡음 밀도를 구해, 신호 구간에서 잡음 몫을 빼고 SNR을 계산 (완벽할 필요는 없고 ±1 dB 이내면 통과)

```matlab
rng(3);
fs = 1e6; N = 10000;
x = exp(2j*pi*120e3*(0:N-1)/fs);
for snr = [10, 0, -10]
    est = estimate_snr_db(add_awgn(x, snr), fs, 120e3, 2e3);
    fprintf('실제 %d dB → 추정 %.2f dB\n', snr, est);
    assert(abs(est - snr) < 1);
end
ok('문제 4');
```

#  도전 과제 (채점 없음)

1. SNR \-20 dB에서는 시간 영역 파형만 보면 신호가 안 보입니다. 그런데 FFT 길이 N을 늘리면 피크가 다시 보입니다. 왜 그럴까요? (처리 이득, processing gain) 2. I/Q 불균형: Q 채널에만 진폭 1.1배, 위상 5°를 넣으면 스펙트럼에 무엇이 생기나요? (이미지 주파수)

# ===== 문제 함수: 여기를 채우세요 (스크립트의 로컬 함수는 파일 맨 끝에 있어야 합니다) =====
```matlab
function db = pow2db(p)
    db = 10*log10(p);
end


function p = db2pow(db)
    p = 10.^(db/10);
end


function p = avg_power(x)
    p = mean(abs(x).^2);
end


function db = avg_power_db(x)
    db = pow2db(avg_power(x));
end


function y = add_awgn(x, snr_db)
    pn = avg_power(x) / db2pow(snr_db);
    y = x + sqrt(pn/2) * (randn(size(x)) + 1j*randn(size(x)));
end


function y = freq_shift(x, f_shift, fs)
    t = (0:numel(x)-1) / fs;
    y = x .* exp(2j*pi*f_shift*t);
end


function snr = estimate_snr_db(x, fs, f_sig, bw)
    N = numel(x);
    P = abs(fftshift(fft(x))).^2;
    f = ((0:N-1) - floor(N/2)) * fs / N;
    inband = abs(f - f_sig) <= bw/2;
    noise_per_bin = mean(P(~inband));
    p_sig = sum(P(inband)) - noise_per_bin * sum(inband);
    p_noise = noise_per_bin * N;
    snr = pow2db(p_sig / p_noise);
end
```

# ===== 채점·도우미 함수 (수정하지 마세요) =====
```matlab
function ok(name)
    fprintf('✅ %s 통과!\n', name);
end


function tf = isclose(a, b, atol)
    % numpy.isclose와 같은 기준 (rtol = 1e-5)
    if nargin < 3, atol = 1e-8; end
    tf = all(abs(a - b) <= atol + 1e-5*abs(b));
end


function f = ref_freq_axis(N, fs)
    % numpy의 fftshift(fftfreq(N, 1/fs))와 같은 결과 (채점용)
    k = 0:N-1;
    k(k >= ceil(N/2)) = k(k >= ceil(N/2)) - N;
    f = fftshift(k) * fs / N;
end
```