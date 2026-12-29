# 4주차: 펄스 셰이핑 + 다중경로 페이딩 (16장, 15장) — 해답 (MATLAB)

읽을 범위: 16장 Pulse Shaping  [https://pysdr.org/content/pulse\_shaping.html](https://pysdr.org/content/pulse_shaping.html) 15장 Multipath Fading  [https://pysdr.org/content/multipath\_fading.html](https://pysdr.org/content/multipath_fading.html)

푸는 법: 파일 맨 아래 "문제 함수"의 TODO를 채운 뒤, 각 문제의 채점 섹션을 Ctrl+Enter(섹션 실행)로 실행하세요. "✅ 문제 N 통과!"가 나오면 통과입니다. 인덱스 주의: Python은 0부터, MATLAB은 1부터 셉니다. 필터 중심 탭이 Python에서 h\[50\]이면 MATLAB에서는 h(51)입니다.

```matlab
clear; close all; clc;
set(0, 'DefaultAxesFontName', 'Malgun Gothic');
set(0, 'DefaultAxesXGrid', 'on', 'DefaultAxesYGrid', 'on');
```

# 문제 1. 업샘플링 (0 삽입) — 채점

심볼 배열을 sps(samples per symbol)배로 늘리는 upsample(symbols, sps)를 작성하세요. 각 심볼 뒤에 0을 sps\-1개 넣습니다. 예: \[1, \-1\], sps=3 → \[1, 0, 0, \-1, 0, 0\] (Signal Processing Toolbox의 upsample과 같은 동작입니다. 여기서는 직접 만든 함수가 우선 쓰입니다.)

```matlab
assert(isequal(upsample([1 -1], 3), [1 0 0 -1 0 0]));
assert(numel(upsample(ones(1, 10), 8)) == 80);
ok('문제 1');
```

# 문제 2. Raised\-cosine 필터 — 채점

raised\-cosine 임펄스 응답(행 벡터)을 반환하는 raised\_cosine(num\_taps, beta, sps)를 작성하세요. \- 샘플 인덱스 t = (0:num\_taps\-1) \- floor((num\_taps\-1)/2) (단위: 샘플, 심볼 주기 Ts = sps) \- h(t) = sinc(t/Ts) \* cos(pi\*beta\*t/Ts) / (1 \- (2\*beta\*t/Ts)^2) \- 분모가 0이 되는 t = ±Ts/(2\*beta)에서는 h = (pi/4) \* sinc(1/(2\*beta)) \- sinc는 Signal Processing Toolbox 함수라서, 파일 아래의 my\_sinc를 쓰세요 (sin(pi\*x)/(pi\*x)). 핵심 성질: 심볼 간격(sps의 배수)마다 0 → ISI 없음!

```matlab
sps = 8;
h = raised_cosine(101, 0.35, sps);
c = 51;   % 중심 탭 (Python의 h[50])
assert(isclose(h(c), 1));
assert(all(abs(h(c+sps:sps:end)) < 1e-12) && all(abs(h(c-sps:-sps:1)) < 1e-12), '심볼 간격마다 0이어야 합니다');
assert(all(isfinite(raised_cosine(101, 0.25, 8))), '특이점 처리 필요 (beta=0.25)');
% 파형 확인
rng(7);
sym = 1 - 2*randi([0 1], 1, 20);
y = conv(upsample(sym, sps), h);
figure;
plot(y); hold on;
plot((0:19)*sps + c, sym, 'o');
title('펄스 셰이핑된 BPSK (점 = 심볼 시점)');
ys = y(c:sps:end);
assert(all(abs(ys(1:20) - sym) < 1e-9), '심볼 시점에서 원래 심볼 값이 나와야 합니다 (ISI 없음)');
ok('문제 2');
```

# 문제 3. 레일리 페이딩 계수 — 채점

평균 전력 1인 레일리 페이딩 채널 계수 n개(행 벡터)를 만드는 rayleigh\_h(n)을 작성하세요. (복소 가우시안: I, Q 각각 분산 1/2)

```matlab
rng(8);
h = rayleigh_h(200000);
assert(abs(mean(abs(h).^2) - 1) < 0.02);
assert(abs(mean(abs(h)) - sqrt(pi)/2) < 0.01, '|h| 평균은 sqrt(pi)/2 (레일리 분포)');
figure;
histogram(abs(h), 100, 'Normalization', 'pdf');
title('|h| 분포 (레일리)');
ok('문제 3');
```

# 문제 4. 페이딩 vs AWGN BER ⭐ — 채점

BPSK를 (a) AWGN만, (b) 심볼마다 독립적인 레일리 페이딩 + AWGN (수신기가 h를 완벽히 안다고 가정 → rx ./ h로 보정) 두 경우에 대해 BER을 반환하는 bpsk\_ber(ebn0\_db, n\_bits, fading)을 작성하세요. 이론값 (gamma = Eb/N0, 선형): AWGN : 0.5\*erfc(sqrt(gamma)) 레일리: 0.5\*(1 \- sqrt(gamma/(1+gamma)))

```matlab
rng(9);
ebn0 = 0:2:20;
g = 10.^(ebn0/10);
awgn = zeros(size(ebn0)); fad = zeros(size(ebn0));
for i = 1:numel(ebn0)
    awgn(i) = bpsk_ber(ebn0(i), 300000, false);
    fad(i)  = bpsk_ber(ebn0(i), 300000, true);
end
th_awgn = 0.5*erfc(sqrt(g));
th_fad  = 0.5*(1 - sqrt(g./(1+g)));
figure;
semilogy(ebn0, th_awgn, 'k-', ebn0, th_fad, 'k--'); hold on;
semilogy(ebn0, awgn, 'o', ebn0, fad, 's');
ylim([1e-6 1]); xlabel('Eb/N0 [dB]'); ylabel('BER');
legend('이론 AWGN', '이론 레일리', 'AWGN', '레일리 페이딩');
m = th_awgn > 1e-5;
assert(all(abs(log10(awgn(m)) - log10(th_awgn(m))) < 0.2));
assert(all(abs(log10(fad) - log10(th_fad)) < 0.1));
fprintf('10 dB에서 페이딩 BER / AWGN BER = %.0f배\n', fad(6)/awgn(6));
ok('문제 4');
```

#  도전 과제 (채점 없음)

1. 다이버시티: 안테나 2개로 독립적인 h1, h2를 받고 MRC(최대비 결합)로 합치면 BER 곡선의 기울기가 어떻게 바뀌나요? 2. 2\-tap 다중경로 채널 \[1, 0, 0.5\]를 통과한 펄스 셰이핑 신호의 아이 다이어그램을 그려 보세요. ISI가 눈에 보이나요? (Communications Toolbox: eyediagram, 없으면 sps\*2 길이로 잘라 겹쳐 plot) 3. 다음 단계: 주파수 도약(FH)을 시뮬레이션으로 해 봅니다. 여러 채널 중 하나에 협대역 간섭을 넣고, 도약 패턴에 따라 BER이 어떻게 평균화되는지 확인해 보세요.

# ===== 문제 함수: 여기를 채우세요 (스크립트의 로컬 함수는 파일 맨 끝에 있어야 합니다) =====
```matlab
function out = upsample(symbols, sps)
    out = zeros(1, numel(symbols)*sps);
    out(1:sps:end) = symbols;
end


function h = raised_cosine(num_taps, beta, sps)
    t = ((0:num_taps-1) - floor((num_taps-1)/2)) / sps;
    den = 1 - (2*beta*t).^2;
    h = zeros(1, num_taps);
    sing = abs(den) < 1e-10;
    h(~sing) = my_sinc(t(~sing)) .* cos(pi*beta*t(~sing)) ./ den(~sing);
    h(sing) = pi/4 * my_sinc(1/(2*beta));
end


function h = rayleigh_h(n)
    h = (randn(1, n) + 1j*randn(1, n)) / sqrt(2);
end


function ber = bpsk_ber(ebn0_db, n_bits, fading)
    bits = randi([0 1], 1, n_bits);
    s = 1 - 2*bits;
    if fading
        h = rayleigh_h(n_bits);
    else
        h = ones(1, n_bits);
    end
    n0 = 10^(-ebn0_db/10);
    noise = sqrt(n0/2) * (randn(1, n_bits) + 1j*randn(1, n_bits));
    rx = (h.*s + noise) ./ h;
    ber = mean((real(rx) < 0) ~= bits);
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


function y = my_sinc(x)
    % 정규화 sinc: sin(pi*x)/(pi*x), x=0에서 1 (numpy.sinc와 같음)
    y = ones(size(x));
    nz = x ~= 0;
    y(nz) = sin(pi*x(nz)) ./ (pi*x(nz));
end
```