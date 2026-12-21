# PySDR 학습 폴더 (MATLAB)

무료 온라인 교재 **PySDR** ([https://pysdr.org/content/intro.html](https://pysdr.org/content/intro.html))를 따라가며
디지털 신호 처리와 SDR(소프트웨어 정의 무선) 개념을 공부하는 폴더입니다. 교재의 예제는 Python이지만, 실습 코드는 **모두 MATLAB으로** 작성합니다.

> 이 폴더는 **시뮬레이션 전용**입니다. SDR 하드웨어는 쓰지 않고, 실제 전파를 송신하는 코드는 다루지 않습니다.

## 폴더 구성

| 경로 | 내용 |
|------|------|
| `ch02_frequency_domain.m` | 2장 실습 예제: 신호 생성, FFT, 잡음 |
| `exercises/weekNN_problems.m` | 주차별 문제 (TODO 채우기) |
| `exercises/solutions/weekNN_solutions.m` | 해답 |
| `notes/` | 공부 노트, Live Script 정리(`frequency_domain.m`), 그림 |
| `plan/` | 겨울방학 학습 계획 |
| `rendered/` | Live Script를 Markdown으로 내보낸 결과 (GitHub에서 그래프·수식까지 보임). **직접 수정하지 말 것** |
| `tools/export_live_scripts.m` | `rendered/`를 다시 만드는 스크립트 |

📖 **바로 보기**: [1주차 주파수 영역 정리](rendered/notes/frequency_domain.md)

> 이전 Python 노트북 버전은 Git 태그 `python-version`에 남아 있습니다 (`git checkout python-version`으로 볼 수 있음).

## 사용 방법

1. MATLAB에서 이 폴더를 현재 폴더로 엽니다.
2. 스크립트를 열고 `%%`로 나뉜 섹션을 **Ctrl+Enter(섹션 실행)** 로 하나씩 실행합니다. F5는 전체 실행입니다.
3. 문제 파일은 **맨 아래 "문제 함수"** 의 `error('TODO ...')` 줄을 지우고 직접 코드를 채운 뒤, 해당 문제의 채점 섹션을 실행합니다. `✅ 문제 N 통과!`가 나오면 통과입니다.
4. 노트북처럼 보고 싶으면 파일 탭을 오른쪽 클릭 → **Open as Live Script**로 열 수 있습니다.

> MATLAB 스크립트에서는 로컬 함수가 **반드시 파일 맨 끝**에 있어야 합니다. 그래서 채점 섹션이 위에 있고, 답을 쓰는 함수가 아래에 모여 있습니다.

### 필요한 것

- MATLAB R2016b 이상 (스크립트 안 로컬 함수 지원). 한글 주석이 깨지면 R2020a 이상을 쓰거나 파일 인코딩을 UTF-8로 맞춰 주세요.
- **추가 툴박스는 필요 없습니다.** `hamming`, `sinc`, `upsample`, `pow2db` 같은 Signal Processing Toolbox 함수는 쓰지 않거나 직접 만들게 했습니다. 도전 과제의 `spectrogram`, `eyediagram`만 툴박스가 있으면 편합니다.

### 교재(Python) 코드를 MATLAB으로 옮길 때 주의할 점

| 항목 | Python (교재) | MATLAB |
|------|---------------|--------|
| 인덱스 | 0부터 | 1부터 (예: 필터 중심 탭 `h[50]` → `h(51)`) |
| 난수 | `np.random.default_rng(시드)` | `rng(시드)` 후 `randn`, `randi` |
| 주파수 축 | `np.fft.fftfreq` | `((0:N-1) - floor(N/2)) * fs / N` 로 직접 만듦 |
| FFT 중앙 정렬 | `np.fft.fftshift` | `fftshift` |
| 배열 모양 | 1차원 배열 | 행 벡터(1×N)로 통일 |
| 원소별 연산 | `*`, `/`, `**` | `.*`, `./`, `.^` (빠뜨리면 행렬 연산이 됨) |

## 추천 학습 순서

1. **2장 Frequency Domain** – 푸리에 변환, FFT, 주파수 축
2. **3장 IQ Sampling** – 복소 기저대역 신호, I/Q
3. **10장 Noise and Random Variables** – 잡음, SNR, 데시벨
4. **4장 Digital Modulation** – BPSK, QPSK, QAM, 성상도
5. **16장 Pulse Shaping** – 심볼 간 간섭(ISI), raised-cosine 필터
6. **15장 Multipath Fading** – 다중경로, 레일리 페이딩
7. 이후: **주파수 도약(Frequency Hopping) / 재밍 관련 이론** – 반드시 *시뮬레이션으로만* 학습

## 주차별 실습 문제 (`exercises/`)

| 주차 | 파일 | 교재 | 문제 |
|------|------|------|------|
| 1주 | `week01_problems.m` | 2장 | 에일리어싱 계산, 주파수 축 만들기, 숨은 톤 찾기, 창 함수와 누설 |
| 2주 | `week02_problems.m` | 3·10장 | dB 변환, 복소 AWGN, 주파수 이동, PSD로 SNR 추정 |
| 3주 | `week03_problems.m` | 4장 | QPSK 변조/복조, 성상도, **BER 곡선 vs 이론값** |
| 4주 | `week04_problems.m` | 16·15장 | 업샘플링, raised-cosine 필터, 레일리 페이딩, **페이딩 vs AWGN BER** |

각 주차 마지막에는 채점 없는 🔥 도전 과제가 있습니다. 한 주의 흐름은 다음을 권장합니다.

1. 교재 읽기
2. 교재 예제를 MATLAB으로 옮겨 `chXX_*.m`으로 실습
3. 이번 주 문제 풀기
4. `notes/`에 정리

## 작업 저장 (Git)

Live Script를 고쳐서 커밋하면 **pre-commit hook이 자동으로 MATLAB을 실행해 `rendered/`를 갱신**하고 같은 커밋에 넣습니다 (약 30초).
새 PC에서 clone한 뒤에는 hook을 한 번 켜 주세요.

```powershell
git config core.hooksPath .githooks
```

> 급할 때는 `git commit --no-verify`로 건너뛸 수 있습니다. MATLAB이 없는 PC에서는 경고만 띄우고 넘어갑니다.

수동으로 갱신하려면 MATLAB 명령 창에서:

```matlab
addpath tools
export_live_scripts        % 저장된 실행 결과로 내보내기
export_live_scripts(true)  % 전부 다시 실행해서 내보내기
```

그다음 커밋하고 push 합니다.

```powershell
git add -A
git commit -m "3주차 QPSK 문제 풀이"
git push
```
