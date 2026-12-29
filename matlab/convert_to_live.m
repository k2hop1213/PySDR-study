%% convert_to_live.m : 이 폴더의 .m 스크립트를 모두 라이브 스크립트(.mlx)로 바꿉니다
% 사용법: MATLAB에서 이 matlab 폴더를 현재 폴더로 연 뒤, 명령 창에 convert_to_live 를 입력하세요.
%
% - 원본 .m 파일은 그대로 둡니다.
% - 결과는 옆의 ../matlab_live 폴더에 같은 구조로 저장됩니다.
%   (같은 폴더에 week01_problems.m 과 week01_problems.mlx 가 함께 있으면
%    MATLAB이 어느 쪽을 실행할지 헷갈리므로 폴더를 나눴습니다.)
% - "%% 제목" 바로 아래의 % 주석 줄은 라이브 스크립트에서 서식 있는 글로 바뀝니다.
% - 맨 아래의 로컬 함수(문제 함수, 채점 함수)는 그대로 유지됩니다.
%
% 내부적으로 MATLAB의 비공개 함수 matlab.internal.liveeditor.openAndSave 를 씁니다.
% 버전에 따라 동작하지 않으면, 각 파일을 오른쪽 클릭 → "Open as Live Script" → 다른 이름으로 저장(.mlx)
% 하면 같은 결과가 나옵니다.

srcRoot = fileparts(mfilename('fullpath'));
dstRoot = fullfile(fileparts(srcRoot), 'matlab_live');

files = dir(fullfile(srcRoot, '**', '*.m'));
me = [mfilename '.m'];
nOk = 0; nFail = 0;

for k = 1:numel(files)
    if strcmp(files(k).name, me)
        continue;  % 이 변환 스크립트 자신은 건너뜀
    end
    src = fullfile(files(k).folder, files(k).name);
    rel = erase(files(k).folder, srcRoot);          % 예: \exercises\solutions
    outDir = fullfile(dstRoot, rel);
    if ~exist(outDir, 'dir'); mkdir(outDir); end
    [~, base] = fileparts(files(k).name);
    dst = fullfile(outDir, [base '.mlx']);
    try
        matlab.internal.liveeditor.openAndSave(src, dst);
        fprintf('✅ %s\n', fullfile(rel, [base '.mlx']));
        nOk = nOk + 1;
    catch err
        fprintf(2, '❌ %s : %s\n', files(k).name, err.message);
        nFail = nFail + 1;
    end
end

fprintf('\n완료: %d개 변환, %d개 실패\n결과 폴더: %s\n', nOk, nFail, dstRoot);
if nFail > 0
    fprintf('실패한 파일은 오른쪽 클릭 → "Open as Live Script"로 직접 바꿔 주세요.\n');
end
