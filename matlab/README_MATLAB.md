# PySDR 학습 폴더: MATLAB 버전

`PySDR-study`의 Python 노트북을 MATLAB 스크립트(.m)로 옮긴 것입니다. 원래 Python 파일은 그대로 두었습니다.

## 파일 구성

| 경로 | 원본 (Python) | 내용 |
|------|---------------|------|
| `ch02_frequency_domain.m` | `notebooks/ch02_frequency_domain.ipynb` | 2장 실습: 신호 생성, FFT, 잡음 |
| `exercises/week01_problems.m` ~ `week04_problems.m` | `exercises/weekNN_problems.ipynb` | 주차별 문제 (TODO 채우기) |
| `exercises/solutions/week01_solutions.m` ~ `week04_solutions.m` | `exercises/solutions/weekNN_solutions.ipynb` | 해답 |

## 사용 방법

1. MATLAB에서 이 `matlab` 폴더를 현재 폴더로 엽니다.
2. 스크립트를 열고 `%%`로 나뉜 섹션을 **Ctrl+Enter(섹션 실행)** 로 하나씩 실행합니다. F5는 전체 실행입니다.
3. 문제 파일은 **맨 아래 "문제 함수"** 의 `error('TODO ...')` 줄을 지우고 직접 코드를 채운 뒤, 해당 문제의 채점 섹션을 실행합니다. `✅ 문제 N 통과!`가 나오면 통과입니다.
4. 노트북처럼 보고 싶으면 파일 탭을 오른쪽 클릭 → **Open as Live Script**로 열 수 있습니다.

> MATLAB 스크립트에서는 로컬 함수가 **반드시 파일 맨 끝**에 있어야 합니다. 그래서 Python처럼 "문제 → 답 → 채점" 순서가 아니라, 채점 섹션이 위에 있고 답을 쓰는 함수가 아래에 모여 있습니다.

## 필요한 것

- MATLAB R2016b 이상 (스크립트 안 로컬 함수 지원). 한글 주석이 깨지면 R2020a 이상을 쓰거나 파일 인코딩을 UTF-8로 맞춰 주세요.
- **추가 툴박스는 필요 없습니다.** `hamming`, `sinc`, `upsample`, `pow2db` 같은 Signal Processing Toolbox 함수는 쓰지 않거나 직접 만들게 했습니다. 도전 과제의 `spectrogram`, `eyediagram`만 툴박스가 있으면 편합니다.

## Python 버전과 달라진 점

| 항목 | Python | MATLAB |
|------|--------|--------|
| 인덱스 | 0부터 | 1부터 (예: 필터 중심 탭 `h[50]` → `h(51)`) |
| 난수 | `rng = np.random.default_rng(시드)`를 함수에 넘김 | `rng(시드)`로 전역 상태를 정하고 `randn`, `randi` 호출. 그래서 함수 인자에서 `rng`가 빠졌습니다 |
| 난수 값 | | 시드가 같아도 numpy와 값은 다릅니다. 채점은 통계적 기준이라 결과에는 영향이 없습니다 |
| 주파수 축 | `np.fft.fftfreq` | 없음. `((0:N-1) - floor(N/2)) * fs / N` 로 직접 만듭니다 |
| 함수 이름 | `power(x)`, `power_db(x)` | `avg_power(x)`, `avg_power_db(x)` (MATLAB 내장 `power`와 겹치지 않게) |
| 배열 모양 | 1차원 배열 | 행 벡터(1×N)로 통일 |
| 원소별 연산 | `*`, `/`, `**` | `.*`, `./`, `.^` (빠뜨리면 행렬 연산이 되어 오류가 납니다) |

## 검증

해답 4개와 2장 스크립트는 GNU Octave 8.4에서 끝까지 실행해 모든 채점 셀이 통과하는 것을 확인했습니다. 실제 MATLAB에서는 아직 실행해 보지 않았습니다. 그래프 모양과 한글 글꼴 표시는 MATLAB에서 직접 확인해 주세요.
