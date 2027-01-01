%[text] # 2주차 IQ 샘플링
%%
%[text] ### 샘플링 기본 사항
%[text] - SDR은 안테나로 전파를 감지하여 숫자로 출력함
%[text] - 어느 형태이든 디지털 방식으로 처리 또는 저장하려면 샘플링을 해야함
%[text] - 샘플링은 특정 시점의 값을 포착하여  디지털 방식으로 저장하는 것 \
%%
%[text] ### 나이퀴스트 샘플링
%[text] - DSP 이론에 따르면 우리가 겪고 있는 모호성을 없애려면 신호 주파수의 두 배로 샘플링 해야한다.
%[text] - 샘플링할 수 있는 최소 속도를 나이퀴스트 속도라고 한다.
%[text] - 샘플링 속도가 충분히 빠르지 않으면 에일리어싱 현상이 발생함
%[text] - SDR의 안티에일리어싱 필터는 통과 대역에서 차단 대역으로 즉시 전환되지 않고 샘플링 속도의 중앙 4/5만 사용 가능한 대역폭이라고 가정하는 것이 일반적이며 이를 션의 4/5법칙 이라고 함 \
%%
%[text] ### 직교 샘플링
%[text] - 직교라는 것은 90도 위상차가 있는 두 파동을 의미한다.
%[text] - 180도 위상차가 있는 두 파동은 -1을 곱한것과 같다.
%[text] - 복소수 샘플 하나로 기록하며 IQ 샘플에 의해 진폭과 위상이 결정된다.
%[text] - 진폭을 일정하게 유지하면서 위상을 원하는 값으로 조정할 수 있다.
%[text] - 진폭과 위상을 각각 조정하는 것보다 두 진폭을 조정하고 더하는 연산을 수행하는 것이 훨씬 쉽다. \
%%
%[text] ### 복소수
%[text] - I 가 실수이고 Q가 허수이다.
%[text] - 복소평면에 나타내면 크기과 각도를 알 수 있다.
%[text] - 실제로 전송하는 것은 특정한 크기와 위상을 가진 실수 신호이다. \
%%
%[text] ### FFT에서의 복소수
%[text] - FFT에서의 위상이란 지연이다.
%[text] - 이를 활용해 시간 영역 신호를 재구성할 수 있다.
%[text] - FFT의 출력은 복소수 배열이며 각 복소수는 크기와 위상을 나타내고, 해당 복소수의 인덱스는 주파수를 나타낸다.
%[text] - 해당 주파수/크기/위상으로 정현파를 생성하여 합산하면 원래 시간 영역 신호를 얻을 수 있다.
%[text] - 이것이 나이퀴스트 샘플링 정리가 적용되는 부분이다. \
%%
%[text] ### 수신측
%[text] - 입력되는 신호는 안테나로 수신된 실제 신호이다
%[text] - 두 개의 ADC를 사용하여 I와 Q분기 신호를 각각 샘플링 한 다음 이 쌍들을 결합하여 복소수로 저장한다. \
%%
%[text] ### 캐리어 및 다운컨버전
%[text] - 신호를 운반할 때 쓰이는 파동을 캐리어(반송파)라고 한다.
%[text] -  FM 라디오, 와이파이, 블루투스, LTE, GPS 등과 같은 무선 신호는 일반적으로 100MHz에서 6GHz 사이의 주파수(즉, 캐리어)를 사용한다.
%[text] - IQ 값을 빠르게 변경하면서 반송파를 전송하는 것을 반송파 변조라고한다.
%[text] - 2.4GHz 반송파를 샘플링하려면 적어도 4.8GHz로 샘플링 해야함 -\> 이는 너무 빠른 속도임
%[text] - 그래서  샘플링하려는 신호가 DC 또는 0Hz를 중심으로 하도록 다운컨버전을 함 \
%[text] ![](text:image:55a6)
%[text] 
%[text] - 시각화하면 다음과 같은 모양이다.
%[text] - 0Hz를 중심으로 할 때, 최대 주파수는 더 이상 2.4GHz가 아니라 반송하를 제거한 신호의 특성에 따라 결정된다.
%[text] - SDR에서 다운컨버전 과정이 자동으로 수행되므로 사용자는 튜닝할 주파수만 지정하면 된다. \
%%
%[text] ### 수신기 아키텍처
%[text] - 직접 변환에서는 RF 주파수가 기저대역으로 직접 변환된다
%[text] - 직접 샘플링 방식은 다운컨버전을 전혀 하지 않고, 0Hz부터 샘플링 속도의 절반까지 모든 주파수 대역을 매우 빠르게 샘플링한다.
%[text] - 슈퍼헤테로다인 방식은 다운컨버전을 하지만 0Hz까지 완전히 변환하지는 않는다.
%[text] - IF라고 하는 중간 주파수를 관심신호로 배치한다 \
%%
%[text] ### IF의 4배에서 샘플링
%[text] - 슈퍼헤테로다인 수신기는 중간 주파수에서 멈추고 단일 ADC로 디지털화한 다음, 기저대역으로의 최종변환을 디지털 방식으로 처리한다.
%[text] - 고전적인 방법은 샘플링 속도를 IF의 정확히 네 배로 설정하는 것이다.
%[text] - 각 샘플이 이전 샘플로부터  정확히 1/4 주기 뒤에 위치하게 되므로 디지털 LO의 cos과 sin 값은 항상 1,0,-1만 가지기 때문이다.
%[text] - 즉 LO는 4개의 샘플마다 반복되며, 실제 곱셈이 필요한 값을 절대 갖지 않는다.
%[text] - 샘플링 속도가 IF에 고정되어 있어 둘 중 하나만 자유롭게 변경할 수 없다. \
%%
%[text] ### 기저대역 및 대역통과 신호
%[text] - 0Hz를 중심으로 하는 신호를 베이스밴드라고 한다. 
%[text] - 밴드패스는 0Hz와는 전혀 상관없는 고주파수 대역에 존재하는 신호를 무선 전송을 위해 주파수를 높여서 사용하는 것이다
%[text] - 베이스밴드 RF 신호는 복소수 신호인 반면, 대역 통과 신호는 실수 신호이다.
%[text] - 안테나를 통해 입력되는 모든 신호는 실수여야한다.
%[text] - 복소수 신호는 신호의 음의 주파수 부분고 양의 주파수 부분이 정확히 같지 않다.
%[text] - 복소수는 음의 주파수를 표현할 수 있게 해준다.
%[text] - 신호에 허수 성분이 없다면 이는 위상 편이가 없는 코사인 신호만 존재한다는 것을 의미한다 (y축 대칭) \
%%
%[text] ### DC 스파이크 및 오프셋 조정
%[text] - SDR을 사용하면 FFT 그래프 중앙에 큰 스파이크가 나타나는 것을 볼 수 있다
%[text] - DC 스파이크가 나타난다고 해서 반드시 해당 주파수 대역에 신호가 존재한다는 것은 아니다.
%[text] - 이 추가 노이즈는 원하는 출력 신호에 가깝기 때문에 제거하기가 어렵다
%[text] - 일부러 오버샘플링을 하는 방식으로 오프셋 튜닝을 진행한다. (DC 스파이크를 내가 볼 신호가 없는 곳에 생기게 한다.)
%[text] - 그 후 소프트웨어 처리로 DC 스파이크 제거 \
%[text] 
%[text] 
%[text] 
%[text] 
%[text] 
%[text] 

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":22.1}
%---
%[text:image:55a6]
%   data: {"align":"baseline","height":131,"src":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAusAAACDCAYAAAA0wVUjAAABIGlDQ1BzUkdCAAAYlWNgYHzAAAQsDgwMuXklRUHuTgoRkVEKDEggMbm4gAEv+HaNgRFEX9YNLGHjwK8WA3AVAS0E0n+AWCQdzGYUALGTIGwVELu8pKAEyLYAsZMLikBsHyBbKTkjMQXIBrlPpygkyBnIngNkK6QjsZOQ2CmpxclA9h4gWwXhz\/z5DAwWXxgYmCcixJKmMTBsb2dgkLiDEFNZyMDA38rAsO0yQuyzP9jvjGKHcnNKk6F+AonwpOaFBgNpNiCWYfBj0GdwZGAoTjM2gqjgcWBgYL37\/\/9nLQYG9kkMDH\/7\/\/\/\/vej\/\/7+Lge64xcBwoL0gsSgRrJYZiJnS0hgYPi1nYOCNZGAQvgAMtmgc9nGA7StmCGJwZ3ACAHaFTnIw7xNCAAAACXBIWXMAAA7DAAAOwwHHb6hkAAAgAElEQVR4nO3deXRU5f0\/8PedmSyTFZAdEe0BZKksQmwKEakLIt9aS6kLtP3hTzn9CWJFxN1fv9VTT7FYSgtW6HFDPAr9uhy0C6uQilusgPBDQohsCSF7JrPf5Xme3x8xUyKhApl775C8X+cgnpvJc58ZJnfe+dxn0ZRSCkRERERElHI8bneAiIiIiIjax7BORERERJSiGNaJiIiIiFIUwzoRERERUYpiWCciIiIiSlEM60REREREKYphnYiIiIgoRTGsExERERGlKIZ1IiIiIqIUxbBORERERJSiGNaJiIiIiFIUwzoRERERUYpiWCciIiIiSlEM60REREREKYphnYiIiIgoRfnc7gB1PQoKcTOKmBmGUuqrIwraV787Ksiv\/v\/Mjqd505Gdngevh29nIiIi6lyYbshxSkl8eOhveO\/g\/0BIq51HaADUGR\/v5u+J+ZOeQU5GfpJ7SkREROQuhnVynFIK9ZEq6GYUQokOtxc1QogaQYZ1IiIi6nQY1slxCgo1oWNQ7VbPz54pDMTMaFLaIiKizkcqiagRgiWNr4ZfnjtN05Cdng+fNw0atCT1kOj0GNbJFU3Rug5fMFuZ0oAhYklpi4iIOh8hTbxS8huU1++BUrJDbWmaB3cU\/l+M6HsFNM2bpB4SnR5XgyHHmUJH3IwkrbIupIWoEU5ae0RE1LkopRAxmoGkFIkU6sLHk1ZwIvomDOvkKKUkmmMNMEQ8qe02RE5Ayo6Pfycios5HQSEYb0xaSaeq+TBkByv0RGeKYZ0cpdAyuTTZ9YiGyAnIJExWJSKizkVBwbBiiBphtL\/S2Fk32HJ3mGGdHMKwTo5SquX2YVIumCepCVUkZWUZIiLqXJRSqA0fT2pBJxRvglDtLT1MlHwM6+QoqSRqQ5VJb7cxUsNhMEREdAqlJKqDR5PXHhSiZhiCnznkEIZ1cpRUAk3R2mQX1qFbMYT15uQ2SkQdwul3lApkksM6AMTMMIdekmMY1slRUgnEreSviS6VQEhvSnq7RHRuGoJRCMExveQ+pSRqQhVJbTNqhE6zAzdR8jGsk6OEFIgaoaRX3ISyWir2RJQSjlQH8MxfdkA3GWjIXYbQ0RRL7ueDVBKBWB0nmZIjGNbJUVIJxMwkzcg\/iZDClrHwRHRuhFTYdyKOFzZ8DtMSyVnemugc6FYMpjCS3m5FoJzLN5IjGNbJQQqGFUfMtGcYTMyMcJMKohShAFieDHx0zMCarf8PhiX480muMEQclg1hvS5UyXHr5AiGdXKMVAr14SoIadrSfjDewKW0iFKKBpWRhy1lEby0cTdihsXATo6zq7J+vPkQK+vkCJ\/bHaCuQyqB6tAx29qPGM0Q0oLPk2bbOYg6SgFJ2vI8xSWeogaPvxt2HA0BW\/bgf08Zg3SfF5rmZueoK4mZEZhCT3q7DZFqWNJEBvxJb5voZAzr5BipJKqav7St\/bAe5Ox8SmlKKQTCcRhW5791HojE21bRM3Lxz0MB+Lbuxf+69jKk+7zudY66jJblgmugbFhIVEgTMSOC7PS8pLdNdDKGdXKMUhJVzUdsaz9sNHMXU0pphiXwm9f+iapw5y8rC6kgfNltPmQ8\/nwUfxlC3NiJOVPHIjOdH0FkL6kkGiM1trQtpIWI0Yye6GdL+0SteKUkx+hWHCG90bb2LWGiMVKN3Ixutp2DqCOUAiwpgbyBbnfFdh4AGfj6LyUaVEYu\/nUiBvWPXfg\/\/3U50rwcEkP2kVKgIVptS9uWtBAxgra0TXQyTjAlx0SNICxhz+RSAFBKoC583Lb2iZJG83T6P5rmQfspXIPl9aOkUmD15r0wLE46JftIJdAQPmFT2xbCesCWtolOxrBOjolbUVuHqUglGdaJzgstFfZt5VG8sGE3ojoDO9nDlCYao\/YMg5FKIqwHuTES2Y5hnRxj9\/bMUglUBspta5+IkqlllZgPKwRe3vQ5dJPrsFPyNcfqbV0LvTFazblSZDuGdXJMKN5kc1iXqAtXcd1bovNJei4+OGrilS17YQr+7FJyBaJ1ENK+MB2MN0Da2D4RwLBODpFKoNGm5bNOZog44mbE1nMQUXJ50jJQG4y53Q3qhBpjtbZultcc42Z8ZD+GdXKEkAKBWL3t55HSQswM234eIkoSK45LsiOY91+Xw+flRxIlV0RvtvVua3OsgXdzyXa8MpIjpBIIxu1btrGVkBaiRtj2Cj4RdZSCMqIYmhfHfT8sQLfsDHi4hiMlkVQCgVidrRNAdRFHswOFKOraGNbJEUJaaIrV2n4eS3HdW6LUp6AJA0PydSyaUYBuORnweBjUKbmEFIjo9n4eSClwwsbN\/ogAbopEDokYQYTj9q9Hq5RsqeAr4JT9WIhSRVdZ9URL\/OckCpo0MTAjiPunF8Kf7oPGijrZQCgLIb3J1nNIZd+mS0StGNbJEYFoHSwbV4JpJZVETfCY7echOmcKsMJd47a58vmR5s9pe8yIYnC+gYXTC5GbleFSz6graBkWGbL3HEqgKWr\/XWPq2hjWyRFNsVpb17ptpZRCY7QaLK1TKkr3ebHgx99FTLcS79CT\/251vh4\/+e99R+uw7tM6AP8O68qMYXgPC\/dP\/w4y072nvkBESWQKA7oVt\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\/fD5\/NB0zRIKWEYBgzDgM\/Xcsn0+Xzw+XwQQiAejyM3NxcAYBgGlFLwer3w+XxQSiEWi8GyLPh8PqSnp7c57vF4IISAlBLp6enIyGh5fyqlYBgGdF2Hpmnw+\/0QQkAplTi3lBKRSAR+vx9erxeaprnzQhOlgEC0DiKFlktsitVCKAEvYxYlQUoNg5FSwrJSZ6wznT2pBALR1Jlc2kooC7oVc7sbdAaUUpBSQoiOffAqpfDcc89h7ty5OHz4MKZOnYrS0lI8\/\/zzWLBgAR588EFcd911EEIgFArhlVdewYwZMzBlyhS89NJLME0TUkpUVVXhySefxKRJkzBv3jy89tprWLp0KSzLQmlpKb73ve8lzvnll19i+vTpMAwDQgiUlZVh0aJFuO666\/Czn\/0MBw4caNmHoLoakydPxubNm3H77bdjwoQJWLduXaLfDQ0NWL58Ob773e9i2rRp+Pvf\/459+\/Zh8uTJiMfjUEpB13XccMMNOHDgQIdeJ6LOIBCr73BYF6ZEsDYGYXV8Q6OmaC1kCg0HpfNbSoR1IQR0Xce+ffvw17\/+1e3uUAdIJRA2Ol4NTzYhBaJGGKmwrBf9Z0op7Ny5E3v27EmE3nMZ+6lpGmbMmIGLLroI8+bNw1tvvYWLL74Yu3btwqZNm3DppZdixYoVME0TixYtwvvvv48lS5Zg+fLlePLJJ3Hw4EHEYjE8+uijKCkpwYoVK1BQUIAHHngA\/fr1g2VZ2Lp1K0aNGpXo38cff4zc3NxEyL\/ttttQVFSEl19+GSNGjMCcOXMQjUZRXl6OI0eOYPny5bjzzjsxb948LFiwAAAQi8UwZ84c\/POf\/8SqVavw+OOP49ixltWMAoEAKisrIYRASUkJAoEABg0axKo6dXnN8YYOh+N42MSbv\/oURrTjRcOWXx5YfKTkcD2sCyHw4YcfYs6cOZg8eTJ27tzpdpeoA4S0UBeqdLsbpxDSRNhoZlQ\/D0gpUVpaiiuuuAKzZ8\/Ghx9+CNM8+3XyPR4PMjIyYJomioqKMGjQIADAkSNH8IMf\/AB33XUXxo8fj4MHD2Lnzp149NFHMWjQINTX18Pn8yEvLw\/vvfceysrKsGbNGkycOBGzZ8+Gx+PByJEjoZRCSUkJvvOd7yTOuWXLFgwYMABKKSxevBiTJk3C9OnTkZmZiUAggG7dukHTNOzduxf5+flYuXIlpkyZgpEjRyItLQ0AsHPnTpSVlWHx4sWYOHEirr\/+etx9993o27cv\/H4\/KisrEYlEsGzZMtx6662JoTNEXZVSCs1fjRFPFXEzmkJj6Ol859pgKsuyUF5ejkceeQSbNm2CYRiQUmLx4sX4\/e9\/f9rv0zSt3Spba2Xp619z6vjXv2bH8ZO\/lqrHpZIQ0kpMMO1I+8KSkELh2Z9s6XA\/NU3DH7R\/wOs59S2vlHKtMnm6cyfzOHD2\/w5f\/5qTx5VSEEJACIE33ngD69evx9SpU\/HLX\/4Sl112Gbxe7ynP83TC4TDq6uowbNgweDwehMNhHDlyBKtWrUq0s337dtTW1uL73\/8+MjMzkZubixUrVqBfv3548sknMWbMGFxwwQWQUuKLL75Ajx490L17d8RiMfzrX\/\/CPffcA03TEAwGUV5ejqKiIkSjUXzwwQdoamrCxo0b4ff7MWbMGLz00kvw+XzYu3cvpkyZgn79+kEIgf3792PChAkAgOLiYhQUFLSpmGuahvz8fHi9Xhw6dAg9e\/bEnj178Mc\/\/jExjp7Onq7riEQiyMvL4+t4HhPKQsQIut2NNqQSaI43onfuQLe7QmcgEonAMIxEQSXVuHZ1aq16ZWVlwePxQMqWMWJpaWnIyspyq1uUQqLRaMsPT143t7tCDlJKIR6PIx6PQwiBjIwMNDU1wTRNeDxnfjNQSon6+nrk5uaif\/\/+0DQN+\/btw9ChQ9GzZ8\/E4yorK\/GLX\/wCN954I\/x+P\/Ly8pCTkwOv14vS0lIUFRVB0zTE43EsX74c2dnZyMvLw9GjR5GRkYGePXtCCIEtW7agoqICQ4YMgWmaME0Tq1evxsCBA5GVlYX8\/PxEpf\/gwYN48MEHkZaWBl3X8f777yfGvjc0NKB\/\/\/4AWu48WpaVuFb269cP5eXl2LJlC+69915ceOGFKfnBkspaJ++WlpbiV7\/6FXr06IEVK1YwrJ\/HhBSImRG3u9GGVBKNkWqg12i3u0JnoKysDHfddRd+9KMfYfbs2ejVq9dZFYbs5mpYv\/jii7Fq1SrMnj0br7zyCjZu3Ig5c+bggQceSDzuP1XSU+m4E1LtObd3\/FzuTJyu7RdffBFLly7F3r17HXtOTkilf69UPC6lxPr167Fo0SJMmDABt9xyC2688Ubk5eWdVTC1LAs7d+5EYWFh4vtKSkrQv39\/ZGZmJh43atQovPnmmxgyZAhyc3NRV1eHK6+8Ev369cPYsWOxbds2vPrqq\/j000\/x4YcfYsyYMcjOzobX60U0GsW6deuQnp6OtWvXIiMjA4MHD0ZWVhb69OmDrVu3YvLkyTAMA16vF1dffTWEEDhw4ABGjRoFr9eLcDiM3bt3Y\/78+QCA4cOHY+nSpejduzeysrKwa9curFy5EpqmobCwEC+++CIuvPBC3HrrrQzqZykWi6GkpASvvfYa3nrrLQQCAQwePBhLliw5q7B+8nv3m64l33Q37OttSSnh8XhOaf9c77a1177dd\/PO9n3Z0XNY0sRHh7chGG9Ee6dWCmd03IgJ6BELu\/56FGmZpwa1M20HADyaF3XbXsDW3p+d0neg\/buabvy7nOnxs3nPf5P22jqTz4mz7atSKvGz9E0ZpLKyEnv37sWePXvwl7\/8BTNnzsTMmTPRu3fvxBBFN7laStA0DTk5OZgyZQqKiorw5Zdf4pNPPkksr0Zdm9\/vR1paGt8PXYyUEiNHjsTq1atxzTXXwO\/3n1VFvZVhGNixY0eb1Vqqq6tRUFDQ5uJ70003oaqqCn\/4wx+gaRqKioowbdo0AMDDDz+Mxx57DC+\/\/DLmzp2L48ePY8qUKfD5fLj00ktxzz33YO3atSgsLMRLL72EVatWoVevXsjIyMCzzz6Lp556Ctu3b8fAgQPx05\/+FEop1NXVoaCgAN27d4emaYjFYhg6dGiimn7zzTejpqYG69atwyWXXJII8VJKDB06FFJKLFu2DL179+7Iy9wllZaWYuHChdi\/f39iVZ3y8nIsXrz4nN5j1LlYlgUpgc\/\/ejwpd1p2ogLA3zveMbKdZVmJFcA+\/\/xzHD16FNu2bcPzzz+Pfv36ud09aMqt8iLRN\/jTn\/6E3\/72tzhy5IjbXaHziFItGyEdOnQIt956K1555RWMHt3xW9GxWAwFBQWJ9py+RVpbW4tbbrkFM2fOxJ133slhG+dASona2lq8\/fbbeOihh6DrOgoKCvDf\/\/3fyMzMbLdyeKYVRbsrj2eqI9XHrx8\/00rsyRX7r\/e3vcefaXX5dH082+d6pn0JBoO4\/fbbsXr1auTm5p728afr47n0\/XR3Ps7kdTyX4yfr6Hv2XH5OzqSt0x1P5l2Dr7\/nS0tLcd9990EIgSFDhuDXv\/41rrrqqrO+o2sXXu2JqFMxDAP3338\/SkpKcP3112P48OEdblMphVAohNraWlx66aWOB3XTNLFw4UKMHTsWs2bNYlA\/Rx6PB3379sXcuXMxa9YsrFy5EjU1NZgwYQKys7Pd7h657MSJE8jPz8cVV1yBXr16ud0dclBubi4mT56MGTNm4LbbboPf73e7S22wsk4p6+OPP8b27dvx8MMPu90VOo+0VtaFEPB6vUhPT09Ku1JKxONxZGZmujJkQtd1eDweeL1eDtlIAqVUYhM+vqYEtIT1oqIifPzxxwzrXUzLECiZuMamQjX9ZCzPUMoqKCjAuHHj3O4GnWc0TUtaQD+Zx+NxdaUqrqeeXJqmpcTEMSJyX6rfrUzt3lGX5vV6U2rpJCIi6rz8fj9GjhzJX4wp5XAYDBEREXV5rauBeDwe3nWhlMKwTrZoHTdsWVZiRnZaWtp\/vAC2fo9pmonHtjduTEoJy7IS400BJC6uXq8XSinEYrE2Y4tbv0fTNPh8vpQbj0ZERETUHs6oIVtEo1E8\/vjjKCwsxGWXXYYxY8ZgzZo1iZ1q22NZFp566ilccMEFePbZZyGEaPdxFRUVWLhwIUaPHo2xY8di+PDhuOWWW7B3714opRI7QEYi\/97RLhKJ4Oabb8bTTz8N0zST\/nyJiIiI7MCwTrbweDy4+uqrUVxcjM8\/\/xyjR4\/G66+\/jng83u7jDcPAG2+8gR07dsDj8WD48OHtjlfftWsXpk+fjurqahQXF2P37t3Yt28fZs6ciWPHjkFKiS+++AIDBw5ss7pDPB5HRUUFxo8fz3HwREREdN7gBFOyRWZmJq699lp4vV5IKZGfn49YLNZuULYsC0eOHMEzzzyDJ554AqWlpejbt+8pQ1Wam5vxyCOPoKCgAEuWLEFOTk5iY4Mf\/\/jH0DQNlmVhx44dGDJkSJuwrus6qqurMWzYMITDYdx1110oLy+HEAKapuHVV1\/FsGHDODyGiIiIUgrDOtmidWw4ANTV1WH37t2YPXv2KWPWlVKoqKjA3Llz8dhjjyEtLQ05OTm44IILTmlz\/\/79OHz4MJYtWwa\/34\/i4mKUlZVBKYVBgwbhmmuugWVZ+PTTT1FfX48XXngh0Yfq6mpkZ2fjwgsvhGma+MlPfoLa2lq8++67qK2tTWz1TkRERJRKGNbJNlJK1NfX4\/7778dll12G22+\/\/ZSNR5qbm7Fs2TIUFhbihhtuwKpVq9CzZ0907979lPbeeecdTJgwARdeeCEAYPv27fjkk09w+PBhjBgxAldddRUMw0BVVRWEEFi\/fj08Hg8sy8LRo0dRVFQEj8cDv9+PKVOmYNOmTTh8+DBWr16dMlsKExFR8kkpYRgGLMuCz+dLLEjwdaZpQikFn893ygIFAGzZw4Hom3DMOtlCCIFIJIL77rsPjY2N+M1vfoOcnJw2j5FS4ne\/+x0aGhowf\/586LqOPXv24LrrrgPQUnU\/2b59+5CXl5dY+eWJJ57Ahg0bMHnyZIwePRperxexWAy1tbVYs2YNNm7ciI0bN2L9+vUYMWIExowZk+jbwYMH8dhjj2HVqlUYNWoUgzoRUSdlWRZqamrwyCOPYMqUKfj5z3+emOP0dZ999hnuuOMORKPRxDHDMLBo0SJs3brVyW4TJTCsU9JJKVFWVoZp06ahT58+eP3119GnTx9omgalVOJPKBTChg0bsGHDBlx55ZW4\/PLLsXbtWjz77LN44YUX2izNCLTsaLp7925Eo9E27WzZsgUjRoyAz+dDfX09YrEYLrnkkkRVJBAI4IsvvkiE8srKStxxxx245557MH78eAZ1IqJO7ODBg5g6dSqklLj77rsRCoWwYMGCNoG8VUlJCaqqqtrcBQ6FQiguLsbAgQMBIPHZI6U8pahEZAcOg6GkUkrho48+wqxZszBt2jTMmDEDZWVlSE9Px5AhQyClxNKlS3H11VejsLAQO3bsSFz4gsEgBg8ejP3796Nbt26n3KK84447sG7dOsydOxfz5s1DVlYWPvvsM4RCIVx88cWQUmLXrl0YN25cm7HxFRUVAIABAwYgFArhpptuQmFhIYYNG4Y9e\/Zg8ODByM3NdfR1IiIi+0WjUfz5z3\/G2LFjsWTJEng8HowfPx433HAD4vF4mzu+Ukrs378fvXv3ht\/vTxw\/ePAg\/H4\/BgwYAMMwsG3btkRVPicnBwUFBcjMzHT8uVHXwbBOSaWUwgcffAApJTZt2oTi4mJomobu3bvjnXfegaZp2LBhA374wx\/C6\/UmQrVSCgcPHsTEiRORk5OTmBh6st69e+PNN9\/Eiy++iLlz58Lr9WLixIlYu3Ytvv3tbyd+UbjxxhvbVEWCwSC6d++O3r1748CBA2hubsbmzZtRXFyMnJwcrFmzBsOGDXPsNSIiImdUVFRgw4YNeOuttxLjzU9XnNF1HZWVlbjyyo87QlwAAAMkSURBVCsRCAQSx4uLizF06FBkZGSgtrYWL7\/8ciLY9+\/fH2+\/\/bYjz4W6Lu5gSkmllIKu66esp56Wlob09HRomoZ4PA6\/3w+Px5MYgqKUghACuq4jMzPztGuht04SMgwDSimkpaUhIyMDHo8nMQlIKdWmytE6qSgzMxNCCMTj8cSGS16vF5mZmdxamoioE1qzZg1WrlyJd999Fz169AAA\/OMf\/8DTTz+N9evXIz8\/P\/HYpqYmXHPNNQiHw+jTpw+Als+msrIy3HvvvXjooYcAALFYDB988AHmz5+PVatW4aqrrmq3wESULHx3UVJpmobMzMz\/eEvw6xNNW7\/P5\/N94wXP4\/Gctn2v19tuyE9PT09UVFonpxIRUedXWlqKrKysxOeOUgobN27EqFGjkJGR0eaxDQ0NCIfD2LhxI3JychJzqyZNmoRLLrkEXq8XQghUVlbiiSeewDPPPIOioiIGdbIdJ5gSERFRpxQMBpGeno60tDQopVBfX4+\/\/e1vGDdu3CnLML733nu4\/PLL0atXr8QfKSUyMzMxaNAgKKUQi8Uwf\/58zJgxA1OnTj0l8BPZgWGdiIiIOqVu3bohGAwiFApBCIHnnnsOPXr0wLXXXnvKvh\/bt2\/Ht771rTYB\/OjRowCAQYMGobGxEXPnzsXQoUMxf\/58pKenczUYcgTDOhEREXVKs2bNgmVZGDVqFEaNGoXi4mKsXbsWffv2bfM4wzBQUlKCIUOGJIa1tI5XHzJkCPLy8vDRRx\/hjTfewLZt2zBp0iRMnToVx48fd+NpURfDCaZERETUKVmWhXA4jHA4DI\/Hg6ysLOTm5p4yv0lKibq6OuTk5CA7OxsAEksKK6WQk5MDXdfR2NgITdMS86x69OjBeVBkO4Z1IiIiIqIUxWEwREREREQpimGdiIiIiChFMawTEREREaUohnUiIiIiohTFsE5ERERElKIY1omIiIiIUhTDOhERERFRimJYJyIiIiJKUQzrREREREQpimGdiIiIiChFMawTEREREaUohnUiIiIiohTFsE5ERERElKIY1omIiIiIUhTDOhERERFRivr\/YvFtXeO6obEAAAAASUVORK5CYII=","width":747}
%---
