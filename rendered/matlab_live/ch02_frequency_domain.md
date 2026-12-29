# 2장 주파수 영역 (Frequency Domain) 실습 — MATLAB 버전

PySDR 교재 2장: [https://pysdr.org/content/frequency\_domain.html](https://pysdr.org/content/frequency_domain.html)

이 스크립트에서 할 일: 1. 1 kHz + 3 kHz 사인파의 합을 20 kHz로 샘플링해 신호 만들기 2. 시간 영역 그래프 그리기 3. FFT를 계산하고 fftshift와 올바른 주파수 축으로 크기(dB) 스펙트럼 그리기 4. 백색 가우시안 잡음(AWGN)을 더해 시간/주파수 영역에서 비교하기

실행: 섹션(%%)마다 Ctrl+Enter, 또는 F5로 전체 실행

```matlab
clear; close all; clc;
set(0, 'DefaultAxesFontName', 'Malgun Gothic');   % 그래프 한글 표시
set(0, 'DefaultAxesXGrid', 'on', 'DefaultAxesYGrid', 'on');
```

# (a) 신호 생성

\- 샘플링 주파수 fs = 20 kHz → 표현 가능한 주파수 범위는 \-fs/2 ~ +fs/2 (\-10 kHz ~ +10 kHz) \- 신호: x(t) = sin(2\*pi\*1000\*t) + 0.5\*sin(2\*pi\*3000\*t) \- 샘플 수 N = 1000 → 길이 50 ms, 주파수 해상도 fs/N = 20 Hz (MATLAB은 인덱스가 1부터 시작하지만, 시간은 0부터 시작하도록 (0:N\-1)을 씁니다.)

```matlab
fs = 20000;          % 샘플링 주파수 [Hz]
N  = 1000;           % 샘플 수
t  = (0:N-1) / fs;   % 행 벡터


f1 = 1000; f2 = 11000;
x = exp(1j*2*pi*f1*t) + 0.5*sin(2*pi*f2*t);


fprintf('신호 길이: %.1f ms, 주파수 해상도: %.1f Hz\n', N/fs*1e3, fs/N);
```

```matlabTextOutput
신호 길이: 50.0 ms, 주파수 해상도: 20.0 Hz
```

# (b) 시간 영역 그래프

처음 5 ms만 확대해서 봅니다. 1 kHz 주기(1 ms) 위에 3 kHz 성분이 얹혀 있는 모습이 보입니다.

```matlab
n_show = round(5e-3 * fs);   % 5 ms
figure;
plot(t(1:n_show)*1e3, x(1:n_show), '.-');
```

```matlabTextOutput
경고: 복소수 X 및/또는 Y 인수의 허수부는 무시됩니다.
```

```matlab
xlabel('시간 [ms]'); ylabel('진폭');
title('시간 영역: 1 kHz + 9.5 kHz');
```

![figure_0.png](ch02_frequency_domain_media/figure_0.png)

# (c) FFT 크기 스펙트럼 (dB)

\- fft 출력 순서는 \[0, +양의 주파수..., \-음의 주파수...\] 이므로 fftshift로 0 Hz를 가운데로 옮깁니다. \- MATLAB에는 numpy의 fftfreq가 없으므로 주파수 축을 직접 만듭니다: f = ((0:N\-1) \- floor(N/2)) \* fs / N (fftshift 된 순서와 일치) \- 크기를 N/2로 나누면 진폭 1인 실수 사인파가 0 dB로 표시됩니다. \- 실수 신호이므로 스펙트럼이 ±주파수에 대칭으로 나타납니다. \- spectrum\_db 함수는 파일 맨 아래에 있습니다.

```matlab
[f, X_db] = spectrum_db(x, fs);


figure;
plot(f/1e3, X_db);
xlabel('주파수 [kHz]'); ylabel('크기 [dB]');
title('FFT 크기 스펙트럼 (fftshift 적용)');
ylim([-120 10]);
```

![figure_1.png](ch02_frequency_domain_media/figure_1.png)

```matlab


% 피크 위치 확인
[~, idx] = sort(X_db, 'descend');
fprintf('가장 큰 4개 피크 [Hz]: %s\n', mat2str(sort(f(idx(1:4)))));
```

```matlabTextOutput
가장 큰 4개 피크 [Hz]: [-9000 -8980 1000 9000]
```

# (d) 백색 가우시안 잡음(AWGN) 추가

SNR(신호 대 잡음비)을 dB로 지정해 잡음을 더합니다. SNR\_dB = 10\*log10(P\_signal / P\_noise) \- 시간 영역에서는 파형이 지저분해지지만, \- 주파수 영역에서는 잡음이 전 대역에 고르게 퍼지므로(잡음 바닥, noise floor) 1 kHz, 3 kHz 피크는 여전히 뚜렷하게 보입니다.

```matlab
rng(0);   % 재현 가능하도록 시드 고정 (numpy와 난수 값 자체는 다릅니다)


snr_db   = 10;
p_signal = mean(x.^2);
p_noise  = p_signal / 10^(snr_db/10);
noise    = sqrt(p_noise) * randn(1, N);
x_noisy  = x + noise;


fprintf('신호 전력 %.3f, 잡음 전력 %.3f, 실제 SNR %.2f dB\n', ...
        p_signal, p_noise, 10*log10(p_signal/mean(noise.^2)));
```

```matlabTextOutput
신호 전력 0.125, 잡음 전력 0.013, 실제 SNR 10.01 dB
```

```matlab


figure('Position', [100 100 900 650]);


subplot(2,1,1);
plot(t(1:n_show)*1e3, x(1:n_show)); hold on;
```

```matlabTextOutput
경고: 복소수 X 및/또는 Y 인수의 허수부는 무시됩니다.
```

```matlab
plot(t(1:n_show)*1e3, x_noisy(1:n_show));
```

```matlabTextOutput
경고: 복소수 X 및/또는 Y 인수의 허수부는 무시됩니다.
```

```matlab
xlabel('시간 [ms]'); ylabel('진폭');
legend('원신호', sprintf('잡음 추가 (SNR %d dB)', snr_db));
title('시간 영역 비교');


[f, Xn_db] = spectrum_db(x_noisy, fs);
subplot(2,1,2);
plot(f/1e3, X_db); hold on;
plot(f/1e3, Xn_db);
xlabel('주파수 [kHz]'); ylabel('크기 [dB]');
legend('원신호', sprintf('잡음 추가 (SNR %d dB)', snr_db));
ylim([-120 10]);
title('주파수 영역 비교: 잡음 바닥이 올라오지만 피크는 그대로');
```

![figure_2.png](ch02_frequency_domain_media/figure_2.png)

# (e) 직접 해보기

1. f2를 3 kHz → 9.5 kHz, 그다음 11 kHz로 바꿔 보세요. 11 kHz는 어디에 나타나나요? (에일리어싱, 나이퀴스트 주파수 fs/2) 2. N을 100, 10000으로 바꿔 주파수 해상도(fs/N)와 피크 모양 변화를 관찰하세요. 3. f1을 1010 Hz처럼 FFT 빈(bin) 사이에 오도록 바꾸면 스펙트럼 누설(leakage)이 생깁니다. 해밍 창 0.54 \- 0.46\*cos(2\*pi\*(0:N\-1)/(N\-1)) 을 곱해 비교해 보세요. (Signal Processing Toolbox가 있으면 hamming(N).' 으로도 됩니다.) 4. snr\_db를 20, 0, \-10 dB로 바꿔 보세요. 잡음 바닥이 어떻게 변하고, 언제 피크가 잡음에 묻히나요? 5. 실수 사인파 대신 복소 지수 exp(1j\*2\*pi\*f1\*t)를 쓰면 스펙트럼이 어떻게 달라지나요? (3장 IQ 샘플링 예습)

# ===== 함수 정의 (MATLAB 스크립트의 로컬 함수는 파일 맨 끝에 있어야 합니다) =====
```matlab
function [f, mag_db] = spectrum_db(sig, fs)
    n = numel(sig);
    X = fftshift(fft(sig));
    f = ((0:n-1) - floor(n/2)) * fs / n;
    mag_db = 20*log10(abs(X) / (n/2) + 1e-12);   % 1e-12: log(0) 방지
end
```