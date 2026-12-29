# 1주차: 주파수 영역 (2장) (MATLAB)

읽을 범위: 2장 Frequency Domain  [https://pysdr.org/content/frequency\_domain.html](https://pysdr.org/content/frequency_domain.html) 먼저 ch02\_frequency\_domain.m 을 실행해 본 뒤 이 문제들을 푸세요.

푸는 법: 파일 맨 아래 "문제 함수"의 TODO를 채운 뒤, 각 문제의 채점 섹션을 Ctrl+Enter(섹션 실행)로 실행하세요. "✅ 문제 N 통과!"가 나오면 통과입니다. "TODO" 오류나 assert 오류가 나오면 아직 덜 푼 것입니다. 막히면 PySDR 본문 코드를 다시 보거나 exercises/solutions/ 의 해답을 참고하세요.

```matlab
clear; close all; clc;
set(0, 'DefaultAxesFontName', 'Malgun Gothic');
set(0, 'DefaultAxesXGrid', 'on', 'DefaultAxesYGrid', 'on');
```

# 문제 1. 에일리어싱 주파수 계산 — 채점

샘플링 주파수 fs로 주파수 f인 "복소" 톤을 샘플링하면, 실제로는 \[\-fs/2, fs/2) 범위 안의 어떤 주파수로 보입니다. alias\_freq(f, fs)가 그 "보이는 주파수"를 반환하도록 작성하세요. 예: fs=20e3일 때 f=11e3 → \-9e3, f=25e3 → 5e3 힌트: mod 함수 (MATLAB의 mod는 음수에도 0 이상 값을 돌려줍니다. rem과 다릅니다.)

```matlab
assert(isclose(alias_freq(1e3, 20e3), 1e3));
assert(isclose(alias_freq(11e3, 20e3), -9e3));
assert(isclose(alias_freq(25e3, 20e3), 5e3));
assert(isclose(alias_freq(-12e3, 20e3), 8e3));
% FFT로도 확인
fs = 20e3; N = 200;
t = (0:N-1) / fs;
X = fftshift(fft(exp(2j*pi*27e3*t)));
f = ref_freq_axis(N, fs);
[~, k] = max(abs(X));
assert(isclose(f(k), alias_freq(27e3, fs)));
ok('문제 1');
```

```matlabTextOutput
✅ 문제 1 통과!
```

# 문제 2. FFT 주파수 축 직접 만들기 — 채점

fftshift된 FFT 결과에 맞는 주파수 축(행 벡터)을 반환하는 freq\_axis(N, fs)를 작성하세요. (N이 짝수/홀수일 때 모두 맞아야 합니다. MATLAB에는 numpy의 fftfreq가 없어서 늘 직접 만들게 됩니다.) 힌트: (0:N\-1), floor, 해상도는 fs/N

```matlab
for N = [8, 9, 1000, 1001]
    assert(all(abs(freq_axis(N, 1e6) - ref_freq_axis(N, 1e6)) < 1e-6), sprintf('N=%d에서 틀림', N));
end
ok('문제 2');
```

```matlabTextOutput
✅ 문제 2 통과!
```

# 문제 3. 숨은 톤 찾기 — 채점

아래 mystery 신호에는 잡음 속에 실수 사인파 2개가 숨어 있습니다 (fs = 48 kHz). FFT를 이용해 두 톤의 양의 주파수(Hz)를 작은 것부터 \[f\_low, f\_high\]로 반환하는 find\_two\_tones(x, fs)를 작성하세요. 힌트: 실수 신호 → 양수 쪽 절반(1 ~ floor(N/2)+1 번째 빈)만 보면 됨. 가장 큰 피크 2개 → sort(..., 'descend')

```matlab
rng(1);
fs = 48e3; N = 4800;
t = (0:N-1) / fs;
mystery = 0.8*sin(2*pi*6.2e3*t) + 0.3*sin(2*pi*15.7e3*t) + 0.5*randn(1, N);
found = find_two_tones(mystery, fs);
fprintf('찾은 주파수: %s\n', mat2str(found));
```

```matlabTextOutput
찾은 주파수: [6200 15700]
```

```matlab
assert(all(abs(found - [6.2e3, 15.7e3]) <= fs/N));
ok('문제 3');
```

```matlabTextOutput
✅ 문제 3 통과!
```

# 문제 4. 창 함수와 스펙트럼 누설 — 채점

FFT 빈 사이에 걸치는 주파수(예: 1010 Hz)는 에너지가 주변으로 새어 나갑니다(누설). sidelobe\_db(x, fs, f0, guard)를 작성하세요: x의 FFT 크기(dB, 최대값을 0 dB로 정규화)에서 `f - f0` > guard 인 영역의 최대값을 반환합니다. 그다음 사각 창(그냥 x)과 해밍 창(x .\* hamming\_win(N))의 결과를 비교해 보세요. (hamming\_win은 파일 아래에 있는 도우미 함수입니다. Signal Processing Toolbox의 hamming(N).'과 같습니다.)

```matlab
fs = 20e3; N = 1000; f0 = 1010;
t = (0:N-1) / fs;
x = exp(2j*pi*f0*t);
rect = sidelobe_db(x, fs, f0, 200);
hamm = sidelobe_db(x .* hamming_win(N), fs, f0, 200);
fprintf('사각 창: %.1f dB, 해밍 창: %.1f dB\n', rect, hamm);
```

```matlabTextOutput
사각 창: -26.4 dB, 해밍 창: -45.7 dB
```

```matlab
assert(rect > -35 && rect < -20, '사각 창 값이 이상합니다 (약 -26 dB 근처여야 함)');
assert(hamm < rect - 15, '해밍 창이 누설을 15 dB 이상 줄여야 합니다');
ok('문제 4');
```

```matlabTextOutput
✅ 문제 4 통과!
```

#  도전 과제 (채점 없음)

1. fs = 1 MHz로 0~600 kHz를 훑는 chirp 신호를 만들고 스펙트로그램을 그려 보세요. 500 kHz를 넘는 순간 무슨 일이 일어나나요? (Signal Processing Toolbox: spectrogram(x, 256, 192, 256, fs, 'yaxis') 툴박스가 없으면 구간별로 fft를 직접 계산해 imagesc로 그려 보세요. 좋은 연습입니다.) 2. 정리: notes/week01.md 에 "fs, N, 해상도, 에일리어싱"을 각각 한 줄로 설명해 보세요.

# ===== 문제 함수: 여기를 채우세요 (스크립트의 로컬 함수는 파일 맨 끝에 있어야 합니다) =====
```matlab
function fa = alias_freq(f, fs)
    if abs(f) < abs(fs/2)
        fa = f;
    else 
        fa = mod(f + fs/2, fs) - fs/2;
    end
    
    return
end


function f = freq_axis(N, fs)
    f = ((0:N-1) - floor(N/2))*fs/N;
    return
end


function tones = find_two_tones(x, fs)
    N = numel(x);
    X = fftshift(fft(x));
    f = freq_axis(N,fs);
    fpos = f(f>0);
    [~,idx] = sort(X(f>0),'descend');
    tones = fpos(idx(1:2));
    return
end


function s = sidelobe_db(x, fs, f0, guard)
    N = numel(x);
    X = abs(fftshift(fft(x)));
    X = 20*log10(X / max(X));
    f = freq_axis(N,fs);
    s = max(X(abs(f - f0) > guard));
    return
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


function w = hamming_win(N)
    % numpy.hamming(N), MATLAB hamming(N).' 과 같은 대칭 해밍 창 (행 벡터)
    w = 0.54 - 0.46*cos(2*pi*(0:N-1)/(N-1));
end
```