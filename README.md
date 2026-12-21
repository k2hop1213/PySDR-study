# PySDR 학습 폴더

무료 온라인 교재 **PySDR** ([https://pysdr.org/content/intro.html](https://pysdr.org/content/intro.html))를 따라가며
Python으로 디지털 신호 처리와 SDR(소프트웨어 정의 무선) 개념을 공부하기 위한 폴더입니다.

> 이 폴더는 **시뮬레이션 전용**입니다. SDR 하드웨어 드라이버는 설치하지 않았고, 실제 전파를 송신하는 코드는 다루지 않습니다.

## 폴더 구성

| 경로 | 내용 |
|------|------|
| `.venv/` | Python 가상환경 (numpy, scipy, matplotlib, jupyterlab, ipykernel) |
| `requirements.txt` | 설치된 패키지 목록 |
| `notebooks/` | 장별 실습 노트북 (`ch02_frequency_domain.ipynb`부터 시작) |
| `notes/` | 공부 노트, 그림 저장용 |

## 사용 방법 (PowerShell)

1. 폴더로 이동하고 가상환경 활성화

   ```powershell
   cd C:\Users\k2hop\Desktop\PySDR-study
   .venv\Scripts\activate
   ```

   > PowerShell에서 스크립트 실행이 막혀 있다면 한 번만 다음을 실행하세요:
   > `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`

2. Jupyter Lab 실행

   ```powershell
   jupyter lab
   ```

   > ⚠️ 이 PC에서는 Windows **스마트 앱 컨트롤(애플리케이션 제어 정책)** 이 `jupyter.exe` 실행 파일을 차단합니다.
   > 위 명령이 "애플리케이션 제어 정책에서 이 파일을 차단했습니다" 오류를 내면 아래처럼 실행하세요 (같은 기능):
   >
   > ```powershell
   > python -m jupyterlab
   > ```
   >
   > 노트북을 명령줄에서 실행할 때도 `python -m nbconvert --to notebook --execute --inplace 파일.ipynb` 형태를 쓰면 됩니다.

   브라우저가 열리면 `notebooks/ch02_frequency_domain.ipynb`를 열어 위에서부터 실행합니다.

3. 패키지를 다시 설치해야 할 때

   ```powershell
   pip install -r requirements.txt
   ```

   > numpy는 **2.4.4로 고정**되어 있습니다. 최신 2.5.5는 스마트 앱 컨트롤이 `numpy.fft`/`numpy.random`의 DLL을 차단해서 FFT 코드가 실패합니다. numpy를 업그레이드하지 마세요.

## 추천 학습 순서

1. **2장 Frequency Domain** – 푸리에 변환, FFT, 주파수 축
2. **3장 IQ Sampling** – 복소 기저대역 신호, I/Q
3. **10장 Noise and Random Variables** – 잡음, SNR, 데시벨
4. **4장 Digital Modulation** – BPSK, QPSK, QAM, 성상도
5. **16장 Pulse Shaping** – 심볼 간 간섭(ISI), raised-cosine 필터
6. **15장 Multipath Fading** – 다중경로, 레일리 페이딩
7. 이후: **주파수 도약(Frequency Hopping) / 재밍 관련 이론** – 반드시 *시뮬레이션으로만* 학습

## 주차별 실습 문제 (`exercises/`)

매주 문제 노트북을 하나씩 풉니다. 각 문제의 `TODO`를 채우고 바로 아래 **채점 셀**을 실행해서 ✅가 나오면 통과입니다.
해답은 `exercises/solutions/`에 있으며, 직접 풀어 본 뒤에 확인하는 걸 권장합니다.

| 주차 | 파일 | 교재 | 문제 |
|------|------|------|------|
| 1주 | `week01_problems.ipynb` | 2장 | 에일리어싱 계산, 주파수 축 만들기, 숨은 톤 찾기, 창 함수와 누설 |
| 2주 | `week02_problems.ipynb` | 3·10장 | dB 변환, 복소 AWGN, 주파수 이동, PSD로 SNR 추정 |
| 3주 | `week03_problems.ipynb` | 4장 | QPSK 변조/복조, 성상도, **BER 곡선 vs 이론값** |
| 4주 | `week04_problems.ipynb` | 16·15장 | 업샘플링, raised-cosine 필터, 레일리 페이딩, **페이딩 vs AWGN BER** |

각 주차 마지막에는 채점 없는 🔥 도전 과제가 있습니다. 한 주의 흐름은 다음을 권장합니다.

1. 교재 읽기
2. `notebooks/` 예제 실행
3. 이번 주 문제 풀기
4. `notes/weekNN.md`에 정리

각 장을 읽은 뒤 `notebooks/chXX_*.ipynb` 형태로 직접 실습 노트북을 만들고, 정리한 내용은 `notes/`에 남기는 것을 권장합니다.
