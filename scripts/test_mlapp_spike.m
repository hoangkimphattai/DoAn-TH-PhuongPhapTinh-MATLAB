% Phase 0.5 Spike Test: Verify MLAPPSerializer -> MLAPPDeserializer + Runtime + exportapp
outDir = 'C:\Users\PT\.gemini\antigravity\brain\da3846c7-2800-40d7-8ef7-00da0bfc6b1f\scratch';
mlappFile = fullfile(outDir, 'SpikeTest.mlapp');
pngFile = fullfile(outDir, 'SpikeTest_preview.png');

% 1. Create design-time UIFigure (Visible = 'off')
fig = uifigure('Visible', 'off');
fig.Position = [100 100 640 420];
fig.Name = 'Spike Test App';
fig.Color = [0.945 0.961 0.976];
attachDTP(fig, 'UIFigure', { ...
    'app.UIFigure = uifigure(''Visible'', ''off'');', ...
    'app.UIFigure.Position = [100 100 640 420];', ...
    'app.UIFigure.Name = ''Spike Test App'';'});

tg = uitabgroup(fig);
tg.Position = [12 12 616 396];
attachDTP(tg, 'TabGroup', { ...
    'app.TabGroup = uitabgroup(app.UIFigure);', ...
    'app.TabGroup.Position = [12 12 616 396];'});

t1 = uitab(tg);
t1.Title = 'Nghiệm (Spike)';
attachDTP(t1, 'Tab1', { ...
    'app.Tab1 = uitab(app.TabGroup);', ...
    'app.Tab1.Title = ''Nghiệm (Spike)'';'});

gl = uigridlayout(t1, [2 2]);
gl.ColumnWidth = {200, '1x'};
gl.RowHeight = {44, '1x'};
attachDTP(gl, 'GridLayout', { ...
    'app.GridLayout = uigridlayout(app.Tab1);', ...
    'app.GridLayout.ColumnWidth = {200, ''1x''};', ...
    'app.GridLayout.RowHeight = {44, ''1x''};'});

btn = uibutton(gl, 'push');
btn.Text = 'Chạy thử nghiệm';
btn.Layout.Row = 1;
btn.Layout.Column = 1;
btn.ButtonPushedFcn = 'BtnTestPushed'; % design-time char callback name
attachDTP(btn, 'BtnTest', { ...
    'app.BtnTest = uibutton(app.GridLayout, ''push'');', ...
    'app.BtnTest.ButtonPushedFcn = createCallbackFcn(app, @BtnTestPushed, true);', ...
    'app.BtnTest.Layout.Row = 1;', ...
    'app.BtnTest.Layout.Column = 1;', ...
    'app.BtnTest.Text = ''Chạy thử nghiệm'';'});

lbl = uilabel(gl);
lbl.Text = 'Chưa chạy';
lbl.Layout.Row = 1;
lbl.Layout.Column = 2;
attachDTP(lbl, 'LblOut', { ...
    'app.LblOut = uilabel(app.GridLayout);', ...
    'app.LblOut.Layout.Row = 1;', ...
    'app.LblOut.Layout.Column = 2;', ...
    'app.LblOut.Text = ''Chưa chạy'';'});

ax = uiaxes(gl);
title(ax, 'Đồ thị kiểm thử');
xlabel(ax, 'x');
ylabel(ax, 'f(x)');
ax.Layout.Row = 2;
ax.Layout.Column = [1 2];
attachDTP(ax, 'UIAxes', { ...
    'app.UIAxes = uiaxes(app.GridLayout);', ...
    'title(app.UIAxes, ''Đồ thị kiểm thử'')', ...
    'xlabel(app.UIAxes, ''x'')', ...
    'ylabel(app.UIAxes, ''f(x)'')', ...
    'app.UIAxes.Layout.Row = 2;', ...
    'app.UIAxes.Layout.Column = [1 2];'});

% 2. Build matching runnable MATLAB class code
codeLines = {
    'classdef SpikeTest < matlab.apps.AppBase'
    ''
    '    % Properties that correspond to app components'
    '    properties (Access = public)'
    '        UIFigure    matlab.ui.Figure'
    '        TabGroup    matlab.ui.container.TabGroup'
    '        Tab1        matlab.ui.container.Tab'
    '        GridLayout  matlab.ui.container.GridLayout'
    '        UIAxes      matlab.ui.control.UIAxes'
    '        LblOut      matlab.ui.control.Label'
    '        BtnTest     matlab.ui.control.Button'
    '    end'
    ''
    '    % Callbacks that handle component events'
    '    methods (Access = private)'
    ''
    '        % Button pushed function: BtnTest'
    '        function BtnTestPushed(app, event)'
    '            x = linspace(0, 2*pi, 100);'
    '            plot(app.UIAxes, x, sin(x), ''LineWidth'', 2);'
    '            grid(app.UIAxes, ''on'');'
    '            app.LblOut.Text = ''OK: sin(x) đã vẽ thành công!'';'
    '        end'
    '    end'
    ''
    '    % Component initialization'
    '    methods (Access = private)'
    ''
    '        % Create UIFigure and components'
    '        function createComponents(app)'
    ''
    '            % Create UIFigure and hide until all components are created'
    '            app.UIFigure = uifigure(''Visible'', ''off'');'
    '            app.UIFigure.Color = [0.945 0.961 0.976];'
    '            app.UIFigure.Position = [100 100 640 420];'
    '            app.UIFigure.Name = ''Spike Test App'';'
    ''
    '            % Create TabGroup'
    '            app.TabGroup = uitabgroup(app.UIFigure);'
    '            app.TabGroup.Position = [12 12 616 396];'
    ''
    '            % Create Tab1'
    '            app.Tab1 = uitab(app.TabGroup);'
    '            app.Tab1.Title = ''Nghiệm (Spike)'';'
    ''
    '            % Create GridLayout'
    '            app.GridLayout = uigridlayout(app.Tab1);'
    '            app.GridLayout.ColumnWidth = {200, ''1x''};'
    '            app.GridLayout.RowHeight = {44, ''1x''};'
    ''
    '            % Create BtnTest'
    '            app.BtnTest = uibutton(app.GridLayout, ''push'');'
    '            app.BtnTest.ButtonPushedFcn = createCallbackFcn(app, @BtnTestPushed, true);'
    '            app.BtnTest.Layout.Row = 1;'
    '            app.BtnTest.Layout.Column = 1;'
    '            app.BtnTest.Text = ''Chạy thử nghiệm'';'
    ''
    '            % Create LblOut'
    '            app.LblOut = uilabel(app.GridLayout);'
    '            app.LblOut.Layout.Row = 1;'
    '            app.LblOut.Layout.Column = 2;'
    '            app.LblOut.Text = ''Chưa chạy'';'
    ''
    '            % Create UIAxes'
    '            app.UIAxes = uiaxes(app.GridLayout);'
    '            title(app.UIAxes, ''Đồ thị kiểm thử'')'
    '            xlabel(app.UIAxes, ''x'')'
    '            ylabel(app.UIAxes, ''f(x)'')'
    '            app.UIAxes.Layout.Row = 2;'
    '            app.UIAxes.Layout.Column = [1 2];'
    ''
    '            % Show the figure after all components are created'
    '            app.UIFigure.Visible = ''on'';'
    '        end'
    '    end'
    ''
    '    % App creation and deletion'
    '    methods (Access = public)'
    ''
    '        % Construct app'
    '        function app = SpikeTest'
    ''
    '            % Create UIFigure and components'
    '            createComponents(app)'
    ''
    '            % Register the app with App Designer'
    '            registerApp(app, app.UIFigure)'
    ''
    '            if nargout == 0'
    '                clear app'
    '            end'
    '        end'
    ''
    '        % Code that executes before app deletion'
    '        function delete(app)'
    ''
    '            % Delete UIFigure when app is deleted'
    '            delete(app.UIFigure)'
    '        end'
    '    end'
    'end'
    };
matlabCodeText = strjoin(codeLines, newline);

% 3. Serialize with official MLAPPSerializer
ser = appdesigner.internal.serialization.MLAPPSerializer(mlappFile, fig);
ser.OverwriteTargetFile = true;
ser.ClassName = 'SpikeTest';
ser.MatlabCodeText = matlabCodeText;
ser.Callbacks = struct( ...
    'Name', 'BtnTestPushed', ...
    'Code', {{ ...
        'x = linspace(0, 2*pi, 100);', ...
        'plot(app.UIAxes, x, sin(x), ''LineWidth'', 2);', ...
        'grid(app.UIAxes, ''on'');', ...
        'app.LblOut.Text = ''OK: sin(x) đã vẽ thành công!'';'}});
ser.AppTypeData = struct();
meta = appdesigner.internal.model.MetadataModel();
meta.Name = 'SpikeTest';
meta.Author = 'Hoang Kim Phat Tai';
meta.Version = '1.0';
meta.Summary = 'Phase 0.5 MLAPP Spike Test';
meta.MinimumSupportedMATLABRelease = 'R2020b';
ser.Metadata = meta;

fileHash = ser.save();
delete(fig);
fprintf('STEP1_SERIALIZE: OK (hash=%s, bytes=%d)\n', fileHash, dir(mlappFile).bytes);

% 4. Verify Design-Time Load using official MLAPPDeserializer + validators
validators = { ...
    appdesigner.internal.serialization.validator.deserialization.MLAPPReleaseValidator(), ...
    appdesigner.internal.serialization.validator.deserialization.MLAPPTypeValidator()};
deser = appdesigner.internal.serialization.MLAPPDeserializer(mlappFile, validators);
loadedData = deser.getAppData();
fprintf('STEP2_DESERIALIZE: OK (warnings=%d)\n', numel(deser.Warnings));
loadedComps = findall(loadedData.components.UIFigure, '-property', 'DesignTimeProperties');
fprintf('  Restored DTP components count: %d\n', numel(loadedComps));
fprintf('  Restored Callbacks count: %d\n', numel(loadedData.code.Callbacks));
if ~isempty(loadedData.code.Callbacks) && isfield(loadedData.code.Callbacks, 'ComponentData') && ~isempty(loadedData.code.Callbacks(1).ComponentData)
    cd = loadedData.code.Callbacks(1).ComponentData;
    fprintf('  Restored ComponentData: CodeName=%s, Prop=%s, Type=%s\n', ...
        cd(1).CodeName, cd(1).CallbackPropertyName, cd(1).ComponentType);
else
    error('ComponentData was NOT restored!');
end
delete(loadedData.components.UIFigure);

% 5. Verify Runtime Instantiation + Callback + exportapp
addpath(outDir);
rehash;
app = SpikeTest();
app.BtnTest.ButtonPushedFcn(app.BtnTest, []);
drawnow;
fprintf('STEP3_RUNTIME: OK (LblOut.Text=%s)\n', app.LblOut.Text);

try
    exportapp(app.UIFigure, pngFile);
    info = dir(pngFile);
    fprintf('STEP4_EXPORTAPP: OK (bytes=%d)\n', info.bytes);
catch me
    fprintf('STEP4_EXPORTAPP: FAILED (%s)\n', me.message);
end
delete(app);
rmpath(outDir);

function attachDTP(comp, codeName, compCode)
    if ~isprop(comp, 'DesignTimeProperties')
        addprop(comp, 'DesignTimeProperties');
    end
    comp.DesignTimeProperties = struct( ...
        'CodeName', codeName, ...
        'GroupId', '', ...
        'ComponentCode', {compCode(:)}, ...
        'ImageRelativePath', '', ...
        'DirtyProps', struct());
end
