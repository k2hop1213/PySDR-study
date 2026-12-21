function export_live_scripts(rerun)
%EXPORT_LIVE_SCRIPTS  Live Script(.m/.mlx)를 GitHub에서 볼 수 있는 Markdown으로 내보냅니다.
%   export_live_scripts        저장된 실행 결과를 그대로 내보냄 (빠름)
%   export_live_scripts(true)  모든 Live Script를 다시 실행한 뒤 내보냄
%
%   결과는 rendered/ 폴더에 원래 경로 구조 그대로 저장됩니다.
%   예: notes/frequency_domain.m -> rendered/notes/frequency_domain.md

    if nargin < 1, rerun = false; end

    root = fileparts(fileparts(mfilename('fullpath')));
    outRoot = fullfile(root, 'rendered');
    if isfolder(outRoot), rmdir(outRoot, 's'); end   % 지운 스크립트의 결과물도 정리

    files = [dir(fullfile(root, '**', '*.m')); dir(fullfile(root, '**', '*.mlx'))];
    n = 0;
    for k = 1:numel(files)
        src = fullfile(files(k).folder, files(k).name);
        rel = erase(src, [root filesep]);
        if startsWith(rel, ['rendered' filesep]) || startsWith(rel, ['tools' filesep])
            continue
        end
        if ~isLiveScript(src), continue, end

        [relDir, name] = fileparts(rel);
        outDir = fullfile(outRoot, relDir);
        if ~isfolder(outDir), mkdir(outDir); end
        dst = fullfile(outDir, [name '.md']);

        try
            export(src, dst, 'Run', rerun);
            fprintf('  %s -> %s\n', rel, erase(dst, [root filesep]));
            n = n + 1;
        catch err
            fprintf(2, '  ⚠️ %s 내보내기 실패: %s\n', rel, err.message);
        end
    end
    fprintf('Live Script %d개를 내보냈습니다.\n', n);
end

function tf = isLiveScript(f)
    [~, ~, ext] = fileparts(f);
    if strcmpi(ext, '.mlx'), tf = true; return, end
    txt = fileread(f);
    tf = contains(txt, '%[appendix]{"version"');   % 텍스트 형식 Live Script의 필수 표식
end
