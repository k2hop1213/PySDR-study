# 3주차: 디지털 변조 (4장) — 해답 (MATLAB)

읽을 범위: 4장 Digital Modulation  [https://pysdr.org/content/digital\_modulation.html](https://pysdr.org/content/digital_modulation.html) 이번 주 목표: QPSK 송신 → AWGN → 수신 → BER 곡선을 직접 만들어 이론값과 비교하기.

푸는 법: 파일 맨 아래 "문제 함수"의 TODO를 채운 뒤, 각 문제의 채점 섹션을 Ctrl+Enter(섹션 실행)로 실행하세요. "✅ 문제 N 통과!"가 나오면 통과입니다. 비트 배열과 심볼 배열은 모두 "행 벡터"로 다룹니다.

```matlab
clear; close all; clc;
set(0, 'DefaultAxesFontName', 'Malgun Gothic');
set(0, 'DefaultAxesXGrid', 'on', 'DefaultAxesYGrid', 'on');
```

# 문제 1. QPSK 매핑 (Gray 코드) — 채점

비트 배열(길이 짝수)을 2비트씩 묶어 QPSK 심볼로 바꾸는 qpsk\_mod(bits)를 작성하세요. \- 첫 비트 → I, 둘째 비트 → Q, 비트 0 → +1, 비트 1 → \-1 \- 평균 심볼 에너지 1이 되도록 1/sqrt(2)로 정규화 힌트: reshape(bits, 2, \[\]) 하면 1행 = 첫 비트들, 2행 = 둘째 비트들 (MATLAB은 열 우선)

```matlab
s = qpsk_mod([0 0 0 1 1 0 1 1]);
assert(all(abs(s - [1+1j, 1-1j, -1+1j, -1-1j]/sqrt(2)) < 1e-12));
rng(0);
assert(isclose(mean(abs(qpsk_mod(randi([0 1], 1, 2000))).^2), 1));
ok('문제 1');
```

# 문제 2. QPSK 복조 (경판정) — 채점

수신 심볼 → 비트(행 벡터, double)로 되돌리는 qpsk\_demod(symbols)를 작성하세요. (실수부/허수부의 부호만 보면 됩니다.)

```matlab
rng(4);
bits = randi([0 1], 1, 1000);
assert(isequal(qpsk_demod(qpsk_mod(bits)), bits));
assert(isequal(qpsk_demod(qpsk_mod(bits)*0.3 + 0.01j), bits));
ok('문제 2');
```

# 문제 3. 성상도 그리기 — 채점 없음, 그림 확인

SNR 5 dB, 15 dB에서 QPSK 수신 심볼의 성상도(constellation)를 나란히 그려 보세요. add\_awgn은 2주차에서 만든 것과 같습니다 (파일 아래 "주어진 함수").

```matlab
rng(5);
tx = qpsk_mod(randi([0 1], 1, 2000));
figure('Position', [100 100 800 400]);
snrs = [5, 15];
for i = 1:2
    rx = add_awgn(tx, snrs(i));
    subplot(1, 2, i);
    scatter(real(rx), imag(rx), 3, 'filled');
    title(sprintf('QPSK, SNR %d dB', snrs(i)));
    axis equal; xlim([-2 2]); ylim([-2 2]);
end
ok('문제 3 (그림을 확인하세요)');
```

# 문제 4. BER 곡선 시뮬레이션 ⭐ — 채점

Eb/N0 (dB) 배열을 받아 QPSK의 시뮬레이션 BER 배열을 반환하는 simulate\_ber(ebn0\_db\_list, n\_bits)를 작성하세요. \- QPSK는 심볼당 2비트 → Es/N0 = Eb/N0 + 10\*log10(2) (dB). 심볼 에너지 1이면 이게 곧 SNR. \- 이론값: BER = 0.5\*erfc(sqrt(Eb/N0)) — BPSK와 같음! (erfc는 MATLAB 기본 함수)

```matlab
rng(6);
ebn0 = 0:8;
sim = simulate_ber(ebn0, 400000);
theory = 0.5*erfc(sqrt(10.^(ebn0/10)));
figure;
semilogy(ebn0, theory, 'k-'); hold on;
semilogy(ebn0, sim, 'o');
xlabel('Eb/N0 [dB]'); ylabel('BER'); legend('이론', '시뮬레이션'); title('QPSK BER');
assert(all(abs(log10(sim) - log10(theory)) < 0.15), '이론값과 많이 다릅니다');
ok('문제 4');
```

#  도전 과제 (채점 없음)

1. 16\-QAM 매핑/복조를 만들고 BER 곡선을 QPSK와 같은 그래프에 그려 보세요. 같은 BER을 얻으려면 몇 dB가 더 필요한가요? 2. 수신 심볼에 위상 오차 exp(1j\*theta) (theta = 10°, 30°, 50°)를 곱하면 BER이 어떻게 되나요? 왜 45°가 한계일까요?

# ===== 문제 함수: 여기를 채우세요 (스크립트의 로컬 함수는 파일 맨 끝에 있어야 합니다) =====
```matlab
function s = qpsk_mod(bits)
    b = reshape(bits, 2, []);
    s = ((1 - 2*b(1,:)) + 1j*(1 - 2*b(2,:))) / sqrt(2);
end


function bits = qpsk_demod(symbols)
    d = [real(symbols) < 0; imag(symbols) < 0];   % 2 x M
    bits = double(d(:).');                         % 열 우선으로 펼치면 I,Q,I,Q,... 순서
end


function ber = simulate_ber(ebn0_db_list, n_bits)
    ber = zeros(size(ebn0_db_list));
    for i = 1:numel(ebn0_db_list)
        bits = randi([0 1], 1, n_bits);
        rx = add_awgn(qpsk_mod(bits), ebn0_db_list(i) + 10*log10(2));
        ber(i) = mean(qpsk_demod(rx) ~= bits);
    end
end
```

# ===== 주어진 함수 (2주차와 같음) =====
```matlab
function y = add_awgn(x, snr_db)
    pn = mean(abs(x).^2) / 10^(snr_db/10);
    y = x + sqrt(pn/2) * (randn(size(x)) + 1j*randn(size(x)));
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
```