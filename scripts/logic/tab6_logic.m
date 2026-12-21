%#CALLBACK:T6GithubPushed
try
    web('https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB', '-browser');
catch ME
    showErr(app, 'Không thể mở trình duyệt', ME.message);
end
