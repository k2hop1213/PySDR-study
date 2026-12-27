# 1주차 주파수 영역
- 모든 것은 시간 영역에서 본래의 형태로 존재한다. (다 시간 영역에서 측정이 되고 주파수 영역은 계산을 거쳐 샘플링이 됨)

## 푸리에 급수
- 모든 신호를 사인파의 합으로 나타낼 수 있다.
- 신호를 사인파 또는 정현파로 분해하는 방법을 이해하려면 먼저 사인파의 세 가지 속성을 살펴봐야한다.

1. 진폭
2. 주기
3. 위상

![image_0.png](frequency_domain_media/image_0.png)

- 사인과 코사인의 유일한 차이점은 위상차이다.

## 시간\-주파수 쌍
- 주파수 영역은 신호가 어떤 주파수 대역에 얼마나 분포되어 있는지를 나타낸다.
- 시간에서 짧고 날카로울수록 주파수에서는 넓게 퍼짐 (사인파 하나로는 만들기 어려워서)
- 반대로 시간에서 일정한 신호가 오면 주파수 영역에서는 스파이크가 발생함 (0Hz)

## 푸리에 변환

![image_1.png](frequency_domain_media/image_1.png)

- 주파수와 라디안/초 단위 변환시 사용

## 시간\-주파수 속성
1. 선형성 속성 : 시간 영역에서 두 신호를 더하면 주파수 영역에서의 결과도 두 주파수 영역 신호를 더한 것과 같다. 두 신호 중 하나에 스케일링 계수를 곱하면 주파수 영역 신호도 같은 비율로 스케일링 된다는 것을 알 수 있다.
2. 주파수 이동 속성

 ![image_2.png](frequency_domain_media/image_2.png)

![image_3.png](frequency_domain_media/image_3.png)

&#160;&#160;&#160;&#160; 3. 시간 속성에서의 스케일링: 시간을 축소할수록 주파수 대역은 넓어짐

&#160;&#160;&#160;&#160; 4. 시간 속성의 합성: **시간에서 컨볼루션** ↔ **주파수에서 곱셈,** 두 개의 신호를 합쳐 새로운 세 번째 신호를 만들어냄, 마스크를 곱하여 원하지 않는 신호를 필터링할 수 있음

&#160;&#160;&#160;&#160; 5. 주파수 속성에서의 컨볼루션: **시간에서 곱셈** ↔ **주파수에서 컨볼루션,** 컨볼루션 속성은 역으로도 작동한다

## 고속 푸리에 변환(FFT)
- 코딩할 때 주로 사용
- 입력과 출력의 크기는 항상 같다
- 입력의 크기를 늘리면 더 나은 해상도를 얻을 수 있지만 이것이 곧 더 많은 주파수를 볼 수 있다는 뜻은 아님
- 유일한 방법은 샘플링 속도를 높이는 것이다

![image_4.png](frequency_domain_media/image_4.png)

![image_5.png](frequency_domain_media/image_5.png)

- 출력이 볼 수 있는 범위는 \-fs/2 ~ fs/2까지이다. (fs: 샘플링 속도, 1Hz: 1초에 한 번 샘플링)

## 음의 주파수
- 실제로는 음의 주파수라는 것은 존재하지 않지만 표현 방식일 뿐이다
- 수학적으로는 화살표가 반대 방향으로 도는 것이다
- 실수 신호에는 양과 음이 항상 짝으로 들어 있다

## 시간 순서는 중요하지 않다
- 시간 영역에서 사건의 순서를 바꾸더라도 신호의 주파수 성분은 변하지 않는다

## FFT 구현하기
```matlab
t = 0:99;
s = sin(0.15*2*pi*t);
plot(t,s,"-o",MarkerFaceColor="b",MarkerSize=3)
grid("on")
ylabel("Signal Amplitude")
xlabel("Sample Index")
axis([-5 105 -1.1 1.1])
```

![figure_0.png](frequency_domain_media/figure_0.png)

```matlab


S = fft(s);
S_mag = abs(S);
S_phase = angle(S);


plot(t,S_mag,'.-')
axis([-5 105 -5 55])
grid("on")
ylabel("FFT Magnitude")
xlabel("FFT Index")
```

![figure_1.png](frequency_domain_media/figure_1.png)

```matlab


plot(t,S_phase,'.-')
axis([-5 105 -4 4])
grid("on")
ylabel("FFT Phase[radians]")
xlabel("FFT Index")
```

![figure_2.png](frequency_domain_media/figure_2.png)

- 음의 주파수가 가운데 기준 왼쪽으로 오게 하기 위해서 fftshift 함수 사용

```matlab
S = fftshift(fft(s));
S_mag = abs(S);
S_phase = angle(S);


Fs = 1;
N = 100;
f = (-N/2 : N/2-1) * Fs/N;


figure
plot(f, S_mag, '.-')
axis([-0.55 0.55 -5 55])
grid on
ylabel("FFT Magnitude")
xlabel("Frequency [Hz]")
```

![figure_3.png](frequency_domain_media/figure_3.png)

```matlab


figure
plot(f, S_phase, '.-')
axis([-0.55 0.55 -4 4])
grid on
ylabel("FFT Phase [radians]")
xlabel("Frequency [Hz]")
```

![figure_4.png](frequency_domain_media/figure_4.png)

## 윈도우링
- FFT는 넣어 준 조각이 끝없이 반복된다고 가정한다.
- 이어지는 부분이 매끄럽지 않으면 가짜 주파수가 생긴다.
- 그래서 첫 샘플과 마지막 샘플이 비슷해야함
- 윈도우 함수를 곱해서 양끝을 0으로 만든다.

```matlab
s = s*hamming(N);
```

## FFT 크기 조정
- 일반적으로 2의 거듭제곱의 크기를 사용
- 샘플의 갯수가 많은 경우 여러번 나눠서 FFT 수행
- 신호가 항상 켜져있다고 가정하면 일부만 FFT를 수행해도 됨

## 스펙트로그램/워터폴
- 시간에 따른 주파수의  편화를 나타내는 그래프
- 여러개의 FFT 결과를 세로로 쌓아 올린 것과 같다.

```matlab
sample_rate = 1e6;


t = (0:1024*1000 - 1)/sample_rate;
f = 50e3;
x = sin(2*pi*f*t) + 0.2*randn(size(t));


plot(0:199,x(1:200))
```

![figure_5.png](frequency_domain_media/figure_5.png)

## FFT 구현
- 이 알고리즘의 기본 버전은 2의 거듭제곱 크기의 FFT를 사용하면 복소수 입력에 적합. 실수 입력에도 적용 가능
- 이 알고리즘의 핵심 구성 요소는 버터플라이이며, 이는 본질적으로 두 개의 곱셈과 두 개의 덧셈으로 구성된 N=2 크기의 FFT이다.

```matlab
function res = myfft(x)
    N = length(x);
    if N == 1
        res = x;
        return
    end
    % 원을 시계 방향으로 N등분한 화살표 N/2
    twiddle_factors = exp(-2j*pi*(0:N/2-1)/N); 
    x_even = myfft(x(1:2:end));
    x_odd = myfft(x(2:2:end));
    res = [x_even + twiddle_factors.*x_odd, x_even - twiddle_factors .* x_odd];
end


sample_rate = 1e6;
f_offset = 0.2e6;          
N = 1024;
t = (0:N-1)/sample_rate;
s = exp(2j*pi*f_offset*t);
n = (randn(1,N) + 1j*randn(1,N))/sqrt(2);   
r = s + n;                 


X = myfft(r);
X_shifted = circshift(X, N/2);     
X_mag = 10*log10(abs(X_shifted).^2);


f = (-N/2 : N/2-1) * sample_rate/N / 1e6;
[mx, idx] = max(X_mag);


figure
plot(f, X_mag); hold on
plot(f(idx), mx, 'rx')    
grid on
xlabel("Frequency [MHz]")
ylabel("Magnitude [dB]")
```

![figure_6.png](frequency_domain_media/figure_6.png)

## 박스카와 싱크
- 박스의 스펙트럼은 sinc 모양이다.
- 퍼지는 이유는 날카로운 모서리 때문이다.
- N/T가 될 때마다 0이됨
- 박스가 넓을수록 sinc는 좁아진다.