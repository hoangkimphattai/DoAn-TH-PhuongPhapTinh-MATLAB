classdef DoAnPPT < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure          matlab.ui.Figure
        MainGrid          matlab.ui.container.GridLayout
        HeaderPanel       matlab.ui.container.Panel
        HeaderGrid        matlab.ui.container.GridLayout
        HeaderTitleLabel  matlab.ui.control.Label
        HeaderMetaLabel   matlab.ui.control.Label
        ThemeToggleBtn    matlab.ui.control.Button
        BodyGrid          matlab.ui.container.GridLayout
        TabGroup          matlab.ui.container.TabGroup
        Tab1Nghiem        matlab.ui.container.Tab
        T1Grid            matlab.ui.container.GridLayout
        T1InputPanel      matlab.ui.container.Panel
        T1InputGrid       matlab.ui.container.GridLayout
        T1PresetLbl       matlab.ui.control.Label
        T1PresetDD        matlab.ui.control.DropDown
        T1FxLbl           matlab.ui.control.Label
        T1FxEdit          matlab.ui.control.EditField
        T1ALbl            matlab.ui.control.Label
        T1AEdit           matlab.ui.control.NumericEditField
        T1BLbl            matlab.ui.control.Label
        T1BEdit           matlab.ui.control.NumericEditField
        T1EpsLbl          matlab.ui.control.Label
        T1EpsEdit         matlab.ui.control.NumericEditField
        T1MethodLbl       matlab.ui.control.Label
        T1MethodDD        matlab.ui.control.DropDown
        T1AutoPhiCB       matlab.ui.control.CheckBox
        T1PhiLbl          matlab.ui.control.Label
        T1PhiEdit         matlab.ui.control.EditField
        T1PlotModeLbl     matlab.ui.control.Label
        T1PlotModeDD      matlab.ui.control.DropDown
        T1CalcBtn         matlab.ui.control.Button
        T1CompareBtn      matlab.ui.control.Button
        T1ClearBtn        matlab.ui.control.Button
        T1HintLbl         matlab.ui.control.Label
        T1RightGrid       matlab.ui.container.GridLayout
        T1KpiGrid         matlab.ui.container.GridLayout
        T1KpiRootPanel    matlab.ui.container.Panel
        T1KpiRootGrid     matlab.ui.container.GridLayout
        T1KpiRootTitle    matlab.ui.control.Label
        T1KpiRootVal      matlab.ui.control.Label
        T1KpiIterPanel    matlab.ui.container.Panel
        T1KpiIterGrid     matlab.ui.container.GridLayout
        T1KpiIterTitle    matlab.ui.control.Label
        T1KpiIterVal      matlab.ui.control.Label
        T1KpiErrPanel     matlab.ui.container.Panel
        T1KpiErrGrid      matlab.ui.container.GridLayout
        T1KpiErrTitle     matlab.ui.control.Label
        T1KpiErrVal       matlab.ui.control.Label
        T1StatusGrid      matlab.ui.container.GridLayout
        T1NoteLbl         matlab.ui.control.Label
        T1ExportHtmlBtn   matlab.ui.control.Button
        T1ExportPngBtn    matlab.ui.control.Button
        T1ExportCsvBtn    matlab.ui.control.Button
        T1CopyBtn         matlab.ui.control.Button
        T1AxesPanel       matlab.ui.container.Panel
        T1AxesGrid        matlab.ui.container.GridLayout
        T1Axes            matlab.ui.control.UIAxes
        T1Table           matlab.ui.control.Table
        Tab2NoiSuy        matlab.ui.container.Tab
        T2Grid            matlab.ui.container.GridLayout
        T2InputPanel      matlab.ui.container.Panel
        T2InputGrid       matlab.ui.container.GridLayout
        T2PresetLbl       matlab.ui.control.Label
        T2PresetDD        matlab.ui.control.DropDown
        T2XLbl            matlab.ui.control.Label
        T2XEdit           matlab.ui.control.TextArea
        T2YLbl            matlab.ui.control.Label
        T2YEdit           matlab.ui.control.TextArea
        T2XqLbl           matlab.ui.control.Label
        T2XqEdit          matlab.ui.control.NumericEditField
        T2MethodLbl       matlab.ui.control.Label
        T2MethodDD        matlab.ui.control.DropDown
        T2CalcBtn         matlab.ui.control.Button
        T2CompareBtn      matlab.ui.control.Button
        T2ToolGrid        matlab.ui.container.GridLayout
        T2ImportBtn       matlab.ui.control.Button
        T2ClearBtn        matlab.ui.control.Button
        T2PolyTitleLbl    matlab.ui.control.Label
        T2PolyArea        matlab.ui.control.TextArea
        T2RightGrid       matlab.ui.container.GridLayout
        T2KpiGrid         matlab.ui.container.GridLayout
        T2KpiValPanel     matlab.ui.container.Panel
        T2KpiValGrid      matlab.ui.container.GridLayout
        T2KpiValTitle     matlab.ui.control.Label
        T2KpiValVal       matlab.ui.control.Label
        T2KpiDegPanel     matlab.ui.container.Panel
        T2KpiDegGrid      matlab.ui.container.GridLayout
        T2KpiDegTitle     matlab.ui.control.Label
        T2KpiDegVal       matlab.ui.control.Label
        T2KpiDiffPanel    matlab.ui.container.Panel
        T2KpiDiffGrid     matlab.ui.container.GridLayout
        T2KpiDiffTitle    matlab.ui.control.Label
        T2KpiDiffVal      matlab.ui.control.Label
        T2StatusGrid      matlab.ui.container.GridLayout
        T2NoteLbl         matlab.ui.control.Label
        T2ExportHtmlBtn   matlab.ui.control.Button
        T2ExportPngBtn    matlab.ui.control.Button
        T2ExportCsvBtn    matlab.ui.control.Button
        T2CopyBtn         matlab.ui.control.Button
        T2AxesPanel       matlab.ui.container.Panel
        T2AxesGrid        matlab.ui.container.GridLayout
        T2Axes            matlab.ui.control.UIAxes
        T2Table           matlab.ui.control.Table
        Tab3HoiQuy        matlab.ui.container.Tab
        T3Grid            matlab.ui.container.GridLayout
        T3InputPanel      matlab.ui.container.Panel
        T3InputGrid       matlab.ui.container.GridLayout
        T3PresetLbl       matlab.ui.control.Label
        T3PresetDD        matlab.ui.control.DropDown
        T3XLbl            matlab.ui.control.Label
        T3XEdit           matlab.ui.control.TextArea
        T3YLbl            matlab.ui.control.Label
        T3YEdit           matlab.ui.control.TextArea
        T3XqLbl           matlab.ui.control.Label
        T3XqEdit          matlab.ui.control.NumericEditField
        T3MethodLbl       matlab.ui.control.Label
        T3MethodDD        matlab.ui.control.DropDown
        T3DegLbl          matlab.ui.control.Label
        T3DegEdit         matlab.ui.control.NumericEditField
        T3CalcBtn         matlab.ui.control.Button
        T3CompareBtn      matlab.ui.control.Button
        T3ToolGrid        matlab.ui.container.GridLayout
        T3ImportBtn       matlab.ui.control.Button
        T3ClearBtn        matlab.ui.control.Button
        T3EqTitleLbl      matlab.ui.control.Label
        T3EqArea          matlab.ui.control.TextArea
        T3HintLbl         matlab.ui.control.Label
        T3RightGrid       matlab.ui.container.GridLayout
        T3KpiGrid         matlab.ui.container.GridLayout
        T3KpiPredPanel    matlab.ui.container.Panel
        T3KpiPredGrid     matlab.ui.container.GridLayout
        T3KpiPredTitle    matlab.ui.control.Label
        T3KpiPredVal      matlab.ui.control.Label
        T3KpiR2Panel      matlab.ui.container.Panel
        T3KpiR2Grid       matlab.ui.container.GridLayout
        T3KpiR2Title      matlab.ui.control.Label
        T3KpiR2Val        matlab.ui.control.Label
        T3KpiRmsePanel    matlab.ui.container.Panel
        T3KpiRmseGrid     matlab.ui.container.GridLayout
        T3KpiRmseTitle    matlab.ui.control.Label
        T3KpiRmseVal      matlab.ui.control.Label
        T3StatusGrid      matlab.ui.container.GridLayout
        T3NoteLbl         matlab.ui.control.Label
        T3ExportHtmlBtn   matlab.ui.control.Button
        T3ExportPngBtn    matlab.ui.control.Button
        T3ExportCsvBtn    matlab.ui.control.Button
        T3CopyBtn         matlab.ui.control.Button
        T3AxesPanel       matlab.ui.container.Panel
        T3AxesGrid        matlab.ui.container.GridLayout
        T3Axes            matlab.ui.control.UIAxes
        T3Table           matlab.ui.control.Table
        Tab4DaoHam        matlab.ui.container.Tab
        T4Grid            matlab.ui.container.GridLayout
        T4InputPanel      matlab.ui.container.Panel
        T4InputGrid       matlab.ui.container.GridLayout
        T4PresetLbl       matlab.ui.control.Label
        T4PresetDD        matlab.ui.control.DropDown
        T4ModeLbl         matlab.ui.control.Label
        T4ModeDD          matlab.ui.control.DropDown
        T4FxLbl           matlab.ui.control.Label
        T4FxEdit          matlab.ui.control.EditField
        T4XLbl            matlab.ui.control.Label
        T4XEdit           matlab.ui.control.TextArea
        T4YLbl            matlab.ui.control.Label
        T4YEdit           matlab.ui.control.TextArea
        T4X0Lbl           matlab.ui.control.Label
        T4X0Edit          matlab.ui.control.NumericEditField
        T4HLbl            matlab.ui.control.Label
        T4HEdit           matlab.ui.control.NumericEditField
        T4MethodLbl       matlab.ui.control.Label
        T4MethodDD        matlab.ui.control.DropDown
        T4OrderLbl        matlab.ui.control.Label
        T4OrderDD         matlab.ui.control.DropDown
        T4CalcBtn         matlab.ui.control.Button
        T4CompareBtn      matlab.ui.control.Button
        T4ToolGrid        matlab.ui.container.GridLayout
        T4ImportBtn       matlab.ui.control.Button
        T4ClearBtn        matlab.ui.control.Button
        T4FormulaLbl      matlab.ui.control.Label
        T4FormulaArea     matlab.ui.control.TextArea
        T4RightGrid       matlab.ui.container.GridLayout
        T4KpiGrid         matlab.ui.container.GridLayout
        T4KpiDyPanel      matlab.ui.container.Panel
        T4KpiDyGrid       matlab.ui.container.GridLayout
        T4KpiDyTitle      matlab.ui.control.Label
        T4KpiDyVal        matlab.ui.control.Label
        T4KpiExactPanel   matlab.ui.container.Panel
        T4KpiExactGrid    matlab.ui.container.GridLayout
        T4KpiExactTitle   matlab.ui.control.Label
        T4KpiExactVal     matlab.ui.control.Label
        T4KpiErrPanel     matlab.ui.container.Panel
        T4KpiErrGrid      matlab.ui.container.GridLayout
        T4KpiErrTitle     matlab.ui.control.Label
        T4KpiErrVal       matlab.ui.control.Label
        T4StatusGrid      matlab.ui.container.GridLayout
        T4NoteLbl         matlab.ui.control.Label
        T4ExportHtmlBtn   matlab.ui.control.Button
        T4ExportPngBtn    matlab.ui.control.Button
        T4ExportCsvBtn    matlab.ui.control.Button
        T4CopyBtn         matlab.ui.control.Button
        T4AxesPanel       matlab.ui.container.Panel
        T4AxesGrid        matlab.ui.container.GridLayout
        T4Axes            matlab.ui.control.UIAxes
        T4Table           matlab.ui.control.Table
        Tab5TichPhan      matlab.ui.container.Tab
        T5Grid            matlab.ui.container.GridLayout
        T5InputPanel      matlab.ui.container.Panel
        T5InputGrid       matlab.ui.container.GridLayout
        T5PresetLbl       matlab.ui.control.Label
        T5PresetDD        matlab.ui.control.DropDown
        T5ModeLbl         matlab.ui.control.Label
        T5ModeDD          matlab.ui.control.DropDown
        T5FxLbl           matlab.ui.control.Label
        T5FxEdit          matlab.ui.control.EditField
        T5XLbl            matlab.ui.control.Label
        T5XEdit           matlab.ui.control.TextArea
        T5YLbl            matlab.ui.control.Label
        T5YEdit           matlab.ui.control.TextArea
        T5ALbl            matlab.ui.control.Label
        T5AEdit           matlab.ui.control.NumericEditField
        T5BLbl            matlab.ui.control.Label
        T5BEdit           matlab.ui.control.NumericEditField
        T5NLbl            matlab.ui.control.Label
        T5NEdit           matlab.ui.control.NumericEditField
        T5MethodLbl       matlab.ui.control.Label
        T5MethodDD        matlab.ui.control.DropDown
        T5GaussLbl        matlab.ui.control.Label
        T5GaussPtsDD      matlab.ui.control.DropDown
        T5CalcBtn         matlab.ui.control.Button
        T5CompareBtn      matlab.ui.control.Button
        T5ToolGrid        matlab.ui.container.GridLayout
        T5ImportBtn       matlab.ui.control.Button
        T5ClearBtn        matlab.ui.control.Button
        T5HintLbl         matlab.ui.control.Label
        T5RightGrid       matlab.ui.container.GridLayout
        T5KpiGrid         matlab.ui.container.GridLayout
        T5KpiValPanel     matlab.ui.container.Panel
        T5KpiValGrid      matlab.ui.container.GridLayout
        T5KpiValTitle     matlab.ui.control.Label
        T5KpiValVal       matlab.ui.control.Label
        T5KpiExactPanel   matlab.ui.container.Panel
        T5KpiExactGrid    matlab.ui.container.GridLayout
        T5KpiExactTitle   matlab.ui.control.Label
        T5KpiExactVal     matlab.ui.control.Label
        T5KpiErrPanel     matlab.ui.container.Panel
        T5KpiErrGrid      matlab.ui.container.GridLayout
        T5KpiErrTitle     matlab.ui.control.Label
        T5KpiErrVal       matlab.ui.control.Label
        T5StatusGrid      matlab.ui.container.GridLayout
        T5NoteLbl         matlab.ui.control.Label
        T5ExportHtmlBtn   matlab.ui.control.Button
        T5ExportPngBtn    matlab.ui.control.Button
        T5ExportCsvBtn    matlab.ui.control.Button
        T5CopyBtn         matlab.ui.control.Button
        T5AxesPanel       matlab.ui.container.Panel
        T5AxesGrid        matlab.ui.container.GridLayout
        T5Axes            matlab.ui.control.UIAxes
        T5Table           matlab.ui.control.Table
        Tab6GioiThieu     matlab.ui.container.Tab
        T6Grid            matlab.ui.container.GridLayout
        T6HeroPanel       matlab.ui.container.Panel
        T6HeroGrid        matlab.ui.container.GridLayout
        T6HeroTitle       matlab.ui.control.Label
        T6HeroSub         matlab.ui.control.Label
        T6HeroMeta        matlab.ui.control.Label
        T6GithubBtn       matlab.ui.control.Button
        T6MembersGrid     matlab.ui.container.GridLayout
        T6Mem1Panel       matlab.ui.container.Panel
        T6Mem1Grid        matlab.ui.container.GridLayout
        T6Mem1Name        matlab.ui.control.Label
        T6Mem1Role        matlab.ui.control.Label
        T6Mem1Gh          matlab.ui.control.Label
        T6Mem1Duty        matlab.ui.control.Label
        T6Mem2Panel       matlab.ui.container.Panel
        T6Mem2Grid        matlab.ui.container.GridLayout
        T6Mem2Name        matlab.ui.control.Label
        T6Mem2Role        matlab.ui.control.Label
        T6Mem2Gh          matlab.ui.control.Label
        T6Mem2Duty        matlab.ui.control.Label
        T6Mem3Panel       matlab.ui.container.Panel
        T6Mem3Grid        matlab.ui.container.GridLayout
        T6Mem3Name        matlab.ui.control.Label
        T6Mem3Role        matlab.ui.control.Label
        T6Mem3Gh          matlab.ui.control.Label
        T6Mem3Duty        matlab.ui.control.Label
        T6SummaryPanel    matlab.ui.container.Panel
        T6SummaryGrid     matlab.ui.container.GridLayout
        T6FeatureTable    matlab.ui.control.Table
        Tab7HePT          matlab.ui.container.Tab
        T7Grid            matlab.ui.container.GridLayout
        T7InputPanel      matlab.ui.container.Panel
        T7InputGrid       matlab.ui.container.GridLayout
        T7PresetLbl       matlab.ui.control.Label
        T7PresetDD        matlab.ui.control.DropDown
        T7MatALbl         matlab.ui.control.Label
        T7MatrixAEdit     matlab.ui.control.TextArea
        T7VecBLbl         matlab.ui.control.Label
        T7VecBEdit        matlab.ui.control.EditField
        T7X0Lbl           matlab.ui.control.Label
        T7X0Edit          matlab.ui.control.EditField
        T7TolLbl          matlab.ui.control.Label
        T7TolEdit         matlab.ui.control.NumericEditField
        T7MaxIterLbl      matlab.ui.control.Label
        T7MaxIterEdit     matlab.ui.control.NumericEditField
        T7MethodLbl       matlab.ui.control.Label
        T7MethodDD        matlab.ui.control.DropDown
        T7PlotModeLbl     matlab.ui.control.Label
        T7PlotModeDD      matlab.ui.control.DropDown
        T7SolveBtn        matlab.ui.control.Button
        T7CompareBtn      matlab.ui.control.Button
        T7ToolGrid        matlab.ui.container.GridLayout
        T7ImportCsvBtn    matlab.ui.control.Button
        T7ClearBtn        matlab.ui.control.Button
        T7HintLbl         matlab.ui.control.Label
        T7RightGrid       matlab.ui.container.GridLayout
        T7KpiGrid         matlab.ui.container.GridLayout
        T7KpiStatusPanel  matlab.ui.container.Panel
        T7KpiStatusGrid   matlab.ui.container.GridLayout
        T7KpiStatusTitle  matlab.ui.control.Label
        T7KpiStatusVal    matlab.ui.control.Label
        T7KpiResPanel     matlab.ui.container.Panel
        T7KpiResGrid      matlab.ui.container.GridLayout
        T7KpiResTitle     matlab.ui.control.Label
        T7KpiResVal       matlab.ui.control.Label
        T7KpiCondPanel    matlab.ui.container.Panel
        T7KpiCondGrid     matlab.ui.container.GridLayout
        T7KpiCondTitle    matlab.ui.control.Label
        T7KpiCondVal      matlab.ui.control.Label
        T7StatusGrid      matlab.ui.container.GridLayout
        T7NoteLbl         matlab.ui.control.Label
        T7ExportHtmlBtn   matlab.ui.control.Button
        T7ExportPngBtn    matlab.ui.control.Button
        T7ExportCsvBtn    matlab.ui.control.Button
        T7CopyBtn         matlab.ui.control.Button
        T7AxesPanel       matlab.ui.container.Panel
        T7AxesGrid        matlab.ui.container.GridLayout
        T7Axes            matlab.ui.control.UIAxes
        T7Table           matlab.ui.control.Table
        Tab8ODE           matlab.ui.container.Tab
        T8Grid            matlab.ui.container.GridLayout
        T8InputPanel      matlab.ui.container.Panel
        T8InputGrid       matlab.ui.container.GridLayout
        T8PresetLbl       matlab.ui.control.Label
        T8PresetDD        matlab.ui.control.DropDown
        T8FuncLbl         matlab.ui.control.Label
        T8FuncEdit        matlab.ui.control.EditField
        T8ExactLbl        matlab.ui.control.Label
        T8ExactEdit       matlab.ui.control.EditField
        T8X0Lbl           matlab.ui.control.Label
        T8X0Edit          matlab.ui.control.NumericEditField
        T8Y0Lbl           matlab.ui.control.Label
        T8Y0Edit          matlab.ui.control.NumericEditField
        T8XEndLbl         matlab.ui.control.Label
        T8XEndEdit        matlab.ui.control.NumericEditField
        T8HLbl            matlab.ui.control.Label
        T8HEdit           matlab.ui.control.NumericEditField
        T8MethodLbl       matlab.ui.control.Label
        T8MethodDD        matlab.ui.control.DropDown
        T8PlotModeLbl     matlab.ui.control.Label
        T8PlotModeDD      matlab.ui.control.DropDown
        T8SolveBtn        matlab.ui.control.Button
        T8CompareBtn      matlab.ui.control.Button
        T8ClearBtn        matlab.ui.control.Button
        T8HintLbl         matlab.ui.control.Label
        T8RightGrid       matlab.ui.container.GridLayout
        T8KpiGrid         matlab.ui.container.GridLayout
        T8KpiYEndPanel    matlab.ui.container.Panel
        T8KpiYEndGrid     matlab.ui.container.GridLayout
        T8KpiYEndTitle    matlab.ui.control.Label
        T8KpiYEndVal      matlab.ui.control.Label
        T8KpiMaxErrPanel  matlab.ui.container.Panel
        T8KpiMaxErrGrid   matlab.ui.container.GridLayout
        T8KpiMaxErrTitle  matlab.ui.control.Label
        T8KpiMaxErrVal    matlab.ui.control.Label
        T8KpiStepsPanel   matlab.ui.container.Panel
        T8KpiStepsGrid    matlab.ui.container.GridLayout
        T8KpiStepsTitle   matlab.ui.control.Label
        T8KpiStepsVal     matlab.ui.control.Label
        T8StatusGrid      matlab.ui.container.GridLayout
        T8NoteLbl         matlab.ui.control.Label
        T8ExportHtmlBtn   matlab.ui.control.Button
        T8ExportPngBtn    matlab.ui.control.Button
        T8ExportCsvBtn    matlab.ui.control.Button
        T8CopyBtn         matlab.ui.control.Button
        T8AxesPanel       matlab.ui.container.Panel
        T8AxesGrid        matlab.ui.container.GridLayout
        T8Axes            matlab.ui.control.UIAxes
        T8Table           matlab.ui.control.Table
    end

    properties (GetAccess = public, SetAccess = private)
        IsDarkTheme logical = false
    end

    properties (Access = private)
        SilentAlerts logical = false
        TestFileOverride char = ''
        LastT1 struct
        LastT7 struct
        LastT8 struct
        LastSummary struct
    end

    methods (Access = public, Hidden = true)

        function setTestFileOverride(app, filePath)
            app.TestFileOverride = char(filePath);
        end
    end

    methods (Access = private)

        function pathOut = consumeTestFileOverride(app)
            pathOut = app.TestFileOverride;
            app.TestFileOverride = '';
        end

        function P = getThemePalette(~, isDark)
            if isDark
                P.canvas       = [0.059 0.090 0.165]; % #0F172A
                P.cardBg       = [0.118 0.161 0.231]; % #1E293B
                P.headerBg     = [0.039 0.098 0.220]; % #0A1938
                P.headerTitle  = [0.973 0.980 0.988]; % #F8FAFC
                P.headerSub    = [0.576 0.773 0.992]; % #93C5FD
                P.primary      = [0.145 0.388 0.922]; % #2563EB
                P.white        = [1.000 1.000 1.000];
                P.secBg        = [0.118 0.227 0.373]; % #1E3A5F
                P.secFg        = [0.749 0.859 0.996]; % #BFDBFE
                P.neuBg        = [0.200 0.255 0.333]; % #334155
                P.kpiBg        = [0.090 0.149 0.259]; % #172642
                P.kpiVal       = [0.576 0.773 0.992]; % #93C5FD
                P.border       = [0.278 0.333 0.412]; % #475569
                P.textDark     = [0.945 0.961 0.976]; % #F1F5F9
                P.textMuted    = [0.690 0.745 0.820]; % #B0BED1
                P.accentText   = [0.576 0.773 0.992]; % #93C5FD
                P.panelTitle   = [0.576 0.773 0.992]; % #93C5FD
                P.inputBg      = [0.075 0.114 0.192]; % #131D31
                P.readonlyBg   = [0.094 0.133 0.212]; % #182236
                P.exportBg     = [0.165 0.220 0.306]; % #2A384E
                P.exportFg     = [0.886 0.933 0.996]; % #E2EEFE
                P.themeBtnBg   = [0.180 0.282 0.459]; % #2E4875
                P.themeBtnFg   = [0.973 0.980 0.988]; % #F8FAFC
                P.tableBg      = [0.118 0.161 0.231; 0.153 0.204 0.286];
                P.axesBg       = [0.094 0.133 0.204]; % #182234
                P.axesText     = [0.886 0.910 0.941]; % #E2E8F0
                P.axesTitle    = [0.576 0.773 0.992]; % #93C5FD
                P.axesGrid     = [0.392 0.455 0.545]; % #64748B
                P.axesGridA    = 0.32;
                P.legendBg     = [0.118 0.161 0.231];
                P.legendEdge   = [0.278 0.333 0.412];
                P.seriesAccent = [0.376 0.647 0.980]; % #60A5FA
                P.noteNormal   = [0.796 0.835 0.882]; % #CBD5E1 (>= 12:1)
                P.noteOk       = [0.204 0.827 0.600]; % #34D399 (>= 9.5:1)
                P.noteWarn     = [0.984 0.749 0.141]; % #FBBF24 (>= 11:1)
                P.noteErr      = [0.973 0.443 0.443]; % #F87171 (>= 6.8:1)
            else
                P.canvas       = [0.945 0.961 0.976]; % #F1F5F9
                P.cardBg       = [1.000 1.000 1.000]; % #FFFFFF
                P.headerBg     = [0.059 0.165 0.373]; % #0F2A5F
                P.headerTitle  = [1.000 1.000 1.000]; % #FFFFFF
                P.headerSub    = [0.820 0.890 1.000]; % #D1E3FF
                P.primary      = [0.114 0.306 0.847]; % #1D4ED8
                P.white        = [1.000 1.000 1.000];
                P.secBg        = [0.878 0.906 1.000]; % #E0E7FF
                P.secFg        = [0.118 0.227 0.541]; % #1E3A8A
                P.neuBg        = [0.973 0.980 0.988]; % #F8FAFC
                P.kpiBg        = [0.937 0.965 1.000]; % #EFF6FF
                P.kpiVal       = [0.059 0.165 0.373]; % #0F2A5F
                P.border       = [0.796 0.835 0.882]; % #CBD5E1
                P.textDark     = [0.059 0.090 0.165]; % #0F172A
                P.textMuted    = [0.278 0.333 0.412]; % #475569
                P.accentText   = [0.059 0.165 0.373]; % #0F2A5F
                P.panelTitle   = [0.059 0.165 0.373]; % #0F2A5F
                P.inputBg      = [1.000 1.000 1.000]; % #FFFFFF
                P.readonlyBg   = [0.973 0.980 0.988]; % #F8FAFC
                P.exportBg     = [1.000 1.000 1.000]; % #FFFFFF
                P.exportFg     = [0.059 0.165 0.373]; % #0F2A5F
                P.themeBtnBg   = [0.125 0.275 0.550]; % #20468C
                P.themeBtnFg   = [0.945 0.969 1.000]; % #F1F7FF
                P.tableBg      = [1.000 1.000 1.000; 0.973 0.980 0.988];
                P.axesBg       = [1.000 1.000 1.000];
                P.axesText     = [0.059 0.090 0.165];
                P.axesTitle    = [0.059 0.165 0.373];
                P.axesGrid     = [0.580 0.639 0.722];
                P.axesGridA    = 0.25;
                P.legendBg     = [1.000 1.000 1.000];
                P.legendEdge   = [0.796 0.835 0.882];
                P.seriesAccent = [0.114 0.306 0.847]; % #1D4ED8
                P.noteNormal   = [0.278 0.333 0.412]; % #475569 (>= 6.8:1)
                P.noteOk       = [0.020 0.478 0.333]; % #057A55 (>= 4.9:1)
                P.noteWarn     = [0.706 0.325 0.035]; % #B45309 (>= 4.6:1)
                P.noteErr      = [0.725 0.110 0.110]; % #B91C1C (>= 5.9:1)
            end
        end

        function cOut = remapPlotColor(~, cIn, isDark)
            cOut = cIn;
            if ~isnumeric(cIn) || numel(cIn) ~= 3
                return;
            end
            cRow = double(cIn(:).');
            % Cap mau song anh 1-1 giua Light va Dark de dao qua lai khong meo mau
            lightTbl = [ ...
                0.059 0.165 0.373; ... % Navy
                0.114 0.306 0.847; ... % Royal Blue
                0.725 0.110 0.110; ... % Dark Crimson
                0.390 0.450 0.550; ... % Dark Gray
                0.059 0.090 0.165];    % Dark Slate
            darkTbl = [ ...
                0.749 0.859 0.996; ... % Sky-200
                0.376 0.647 0.980; ... % Sky-400
                0.988 0.647 0.647; ... % Red-300
                0.740 0.800 0.880; ... % Light Gray
                0.886 0.910 0.941];    % Slate-200
            if isDark
                srcTbl = lightTbl; dstTbl = darkTbl;
            else
                srcTbl = darkTbl; dstTbl = lightTbl;
            end
            for i = 1:size(srcTbl, 1)
                if max(abs(cRow - srcTbl(i, :))) < 0.03
                    cOut = dstTbl(i, :);
                    return;
                end
            end
        end

        function applyAxesTheme(app, ax, isDark)
            if isempty(ax) || ~isvalid(ax)
                return;
            end
            ax.Tag = 'role:axes';
            P = getThemePalette(app, isDark);
            ax.Color = P.axesBg;
            ax.XColor = P.axesText;
            ax.YColor = P.axesText;
            ax.GridColor = P.axesGrid;
            ax.GridAlpha = P.axesGridA;
            if isprop(ax, 'Title') && ~isempty(ax.Title) && isvalid(ax.Title)
                ax.Title.Color = P.axesTitle;
            end
            if isprop(ax, 'XLabel') && ~isempty(ax.XLabel) && isvalid(ax.XLabel)
                ax.XLabel.Color = P.axesText;
            end
            if isprop(ax, 'YLabel') && ~isempty(ax.YLabel) && isvalid(ax.YLabel)
                ax.YLabel.Color = P.axesText;
            end
            if isprop(ax, 'Legend') && ~isempty(ax.Legend) && isvalid(ax.Legend)
                ax.Legend.Color = P.legendBg;
                ax.Legend.TextColor = P.axesText;
                ax.Legend.EdgeColor = P.legendEdge;
            end

            ch = ax.Children;
            colorProps = {'Color', 'MarkerEdgeColor', 'MarkerFaceColor', 'FaceColor', 'EdgeColor'};
            for k = 1:numel(ch)
                h = ch(k);
                if ~isvalid(h)
                    continue;
                end
                for p = 1:numel(colorProps)
                    pr = colorProps{p};
                    if isprop(h, pr)
                        val = h.(pr);
                        if isnumeric(val) && numel(val) == 3
                            newVal = remapPlotColor(app, val, isDark);
                            if ~isequal(newVal, val)
                                h.(pr) = newVal;
                            end
                        end
                    end
                end
            end
        end

        function applyAppTheme(app, isDark)
            isDark = logical(isDark);
            app.IsDarkTheme = isDark;
            P = getThemePalette(app, isDark);

            if isprop(app.UIFigure, 'Theme')
                try
                    if isDark
                        app.UIFigure.Theme = 'dark';
                    else
                        app.UIFigure.Theme = 'light';
                    end
                catch
                end
            end

            if isDark
                app.ThemeToggleBtn.Text = 'Chế độ: Tối';
            else
                app.ThemeToggleBtn.Text = 'Chế độ: Sáng';
            end

            allComps = findall(app.UIFigure);
            for k = 1:numel(allComps)
                c = allComps(k);
                if ~isvalid(c)
                    continue;
                end
                if isa(c, 'matlab.ui.control.UIAxes')
                    applyAxesTheme(app, c, isDark);
                    continue;
                end
                if ~isprop(c, 'Tag')
                    continue;
                end
                tag = char(c.Tag);
                if isempty(tag) || ~startsWith(tag, 'role:')
                    continue;
                end
                switch tag
                    case 'role:canvas'
                        if isa(c, 'matlab.ui.Figure')
                            c.Color = P.canvas;
                        elseif isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.canvas;
                        end
                    case 'role:header'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.headerBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            c.ForegroundColor = P.headerBg;
                        end
                    case 'role:headerTitle'
                        c.FontColor = P.headerTitle;
                    case 'role:headerSub'
                        c.FontColor = P.headerSub;
                    case 'role:card'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.cardBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            if ~isempty(strtrim(char(c.Title)))
                                c.ForegroundColor = P.panelTitle;
                            else
                                c.ForegroundColor = P.border;
                            end
                        end
                    case 'role:hero'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.kpiBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            c.ForegroundColor = P.primary;
                        end
                    case 'role:kpiCard'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.kpiBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            c.ForegroundColor = P.border;
                        end
                    case 'role:kpiTitle'
                        c.FontColor = P.textMuted;
                    case 'role:kpiVal'
                        c.FontColor = P.kpiVal;
                    case 'role:textDark'
                        c.FontColor = P.textDark;
                    case 'role:textMuted'
                        c.FontColor = P.textMuted;
                    case 'role:textAccent'
                        c.FontColor = P.accentText;
                    case 'role:note'
                        mode = 'normal';
                        if ischar(c.UserData) && ~isempty(c.UserData)
                            mode = c.UserData;
                        end
                        if strcmp(mode, 'ok')
                            c.FontColor = P.noteOk;
                        elseif strcmp(mode, 'warn')
                            c.FontColor = P.noteWarn;
                        elseif strcmp(mode, 'err')
                            c.FontColor = P.noteErr;
                        else
                            c.FontColor = P.noteNormal;
                        end
                    case 'role:input'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.inputBg;
                        end
                        if isprop(c, 'FontColor')
                            c.FontColor = P.textDark;
                        end
                    case 'role:readonly'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.readonlyBg;
                        end
                        if isprop(c, 'FontColor')
                            c.FontColor = P.textDark;
                        end
                    case 'role:btnPrimary'
                        c.BackgroundColor = P.primary;
                        c.FontColor = P.white;
                    case 'role:btnSecondary'
                        c.BackgroundColor = P.secBg;
                        c.FontColor = P.secFg;
                    case 'role:btnNeutral'
                        c.BackgroundColor = P.neuBg;
                        c.FontColor = P.textDark;
                    case 'role:btnExport'
                        c.BackgroundColor = P.exportBg;
                        c.FontColor = P.exportFg;
                    case 'role:btnTheme'
                        c.BackgroundColor = P.themeBtnBg;
                        c.FontColor = P.themeBtnFg;
                    case 'role:table'
                        c.ForegroundColor = P.textDark;
                        c.BackgroundColor = P.tableBg;
                    case 'role:axes'
                        applyAxesTheme(app, c, isDark);
                end
            end
            drawnow;
        end

        function restoreAxesDark(app, ax)
            if isvalid(app) && isvalid(ax) && app.IsDarkTheme
                applyAxesTheme(app, ax, true);
                drawnow;
            end
        end

        function exportAxesLightPng(app, ax, outPath)
            if app.IsDarkTheme
                applyAxesTheme(app, ax, false);
                drawnow;
                restoreObj = onCleanup(@() restoreAxesDark(app, ax)); %#ok<NASGU>
            end
            exportgraphics(ax, outPath, 'Resolution', 300, 'BackgroundColor', 'white');
        end

        function safeDeleteFile(~, fPath)
            if ~isempty(fPath) && isfile(fPath)
                try
                    delete(fPath);
                catch
                end
            end
        end

        function txt = joinText(~, val)
            if iscell(val)
                txt = strtrim(strjoin(val, ' '));
            elseif isstring(val)
                txt = strtrim(char(strjoin(val, ' ')));
            else
                txt = strtrim(char(val));
            end
        end

        function txt = fmtVectorText(~, v)
            parts = arrayfun(@(z) sprintf('%.8g', z), double(v(:).'), 'UniformOutput', false);
            txt = strjoin(parts, ', ');
        end

        function showErr(app, titleStr, msgStr, noteLbl)
            if nargin >= 4 && ~isempty(noteLbl) && isvalid(noteLbl)
                setNote(app, noteLbl, ['Lỗi: ' char(msgStr)], 'err');
            end
            if ~app.SilentAlerts && ~batchStartupOptionUsed
                uialert(app.UIFigure, char(msgStr), char(titleStr), 'Icon', 'error');
            end
        end

        function setNote(app, lbl, txt, mode)
            if nargin < 4 || isempty(mode)
                mode = 'normal';
            end
            P = getThemePalette(app, app.IsDarkTheme);
            lbl.Text = char(txt);
            lbl.UserData = char(mode);
            if strcmp(mode, 'normal')
                lbl.FontColor = P.noteNormal;
            elseif strcmp(mode, 'ok')
                lbl.FontColor = P.noteOk;
            elseif strcmp(mode, 'warn')
                lbl.FontColor = P.noteWarn;
            else
                lbl.FontColor = P.noteErr;
            end
        end

        function exportAxesPng(app, ax, defaultName, noteLbl)
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    outPath = overridePath;
                    [~, fBase, fExt] = fileparts(outPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uiputfile('*.png', 'Xuất ảnh đồ thị PNG nền sáng (300 DPI)', defaultName);
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    outPath = fullfile(pName, fName);
                end
                exportAxesLightPng(app, ax, outPath);
                setNote(app, noteLbl, sprintf('Đã xuất ảnh đồ thị nền sáng 300 DPI: %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất ảnh PNG', ME.message, noteLbl);
            end
        end

        function exportTableDataCsv(app, tbl, defaultName, noteLbl)
            overridePath = consumeTestFileOverride(app);
            try
                if isempty(tbl.Data)
                    setNote(app, noteLbl, 'Bảng kết quả đang trống, hãy chạy tính toán trước khi xuất CSV.', 'warn');
                    return;
                end
                if ~isempty(overridePath)
                    outPath = overridePath;
                    [~, fBase, fExt] = fileparts(outPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uiputfile('*.csv', 'Xuất bảng kết quả CSV (UTF-8 cho Excel)', defaultName);
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    outPath = fullfile(pName, fName);
                end
                exportTableCsv(outPath, tbl.ColumnName, tbl.Data);
                setNote(app, noteLbl, sprintf('Đã xuất tệp CSV (UTF-8 BOM): %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất CSV', ME.message, noteLbl);
            end
        end

        function exportTabHtml(app, ax, tbl, defaultName, reportMeta, noteLbl)
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    outPath = overridePath;
                    [~, fBase, fExt] = fileparts(outPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uiputfile('*.html', 'Xuất báo cáo HTML5 độc lập (chuẩn in A4)', defaultName);
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    outPath = fullfile(pName, fName);
                end

                tmpPng = [tempname '.png'];
                cPng = onCleanup(@() safeDeleteFile(app, tmpPng)); %#ok<NASGU>
                exportAxesLightPng(app, ax, tmpPng);

                reportData = struct();
                reportData.title      = reportMeta.title;
                reportData.tabName    = reportMeta.tabName;
                reportData.methodName = reportMeta.methodName;
                reportData.inputs     = reportMeta.inputs;
                reportData.kpis       = reportMeta.kpis;
                reportData.note       = char(noteLbl.Text);
                reportData.colNames   = tbl.ColumnName;
                reportData.tableData  = tbl.Data;
                reportData.pngPath    = tmpPng;
                reportData.timestamp  = char(datetime('now', 'Format', 'dd/MM/yyyy HH:mm:ss'));

                exportReportHtml(outPath, reportData);
                setNote(app, noteLbl, sprintf('Đã xuất báo cáo HTML5 chuẩn in A4: %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất báo cáo HTML', ME.message, noteLbl);
            end
        end

        function copySummaryText(app, tabKey, noteLbl)
            txt = '';
            if isfield(app.LastSummary, tabKey)
                txt = app.LastSummary.(tabKey);
            end
            if isempty(strtrim(txt))
                setNote(app, noteLbl, 'Chưa có kết quả tính toán để sao chép.', 'warn');
                return;
            end
            try
                clipboard('copy', txt);
                setNote(app, noteLbl, 'Đã sao chép tóm tắt kết quả vào clipboard.', 'ok');
            catch
                setNote(app, noteLbl, 'Không thể truy cập clipboard trong phiên chạy hiện tại.', 'warn');
            end
        end

        function ok = importXYFromFile(app, xEdit, yEdit, noteLbl)
            ok = false;
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    fullPath = overridePath;
                    [~, fBase, fExt] = fileparts(fullPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uigetfile( ...
                        {'*.csv;*.txt;*.tsv;*.xlsx;*.xls', 'Tệp dữ liệu (*.csv, *.txt, *.tsv, *.xlsx, *.xls)'}, ...
                        'Chọn tệp bảng dữ liệu (x, y)');
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    fullPath = fullfile(pName, fName);
                end
                [xData, yData, fInfo] = parseTableFile(fullPath);
                xEdit.Value = {fmtVectorText(app, xData)};
                yEdit.Value = {fmtVectorText(app, yData)};
                setNote(app, noteLbl, sprintf('Tệp %s: %s', fName, fInfo.note), 'ok');
                ok = true;
            catch ME
                showErr(app, 'Lỗi nhập tệp dữ liệu', ME.message, noteLbl);
            end
        end

        function ok = importMatrixFromFile(app, matEdit, bEdit, x0Edit, noteLbl)
            ok = false;
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    fullPath = overridePath;
                    [~, fBase, fExt] = fileparts(fullPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uigetfile( ...
                        {'*.csv;*.txt;*.tsv', 'Tệp ma trận mở rộng [A|b] (*.csv, *.txt, *.tsv)'}, ...
                        'Chọn tệp CSV chứa ma trận mở rộng [A | b]');
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    fullPath = fullfile(pName, fName);
                end
                [A, b, fInfo] = parseMatrixFile(fullPath);
                mRows = size(A, 1);
                nCols = size(A, 2);
                lines = cell(mRows, 1);
                for r = 1:mRows
                    lines{r} = fmtVectorText(app, A(r, :));
                end
                matEdit.Value = lines;
                bEdit.Value = fmtVectorText(app, b);
                if ~isempty(x0Edit) && isvalid(x0Edit)
                    x0Edit.Value = fmtVectorText(app, zeros(1, nCols));
                end
                setNote(app, noteLbl, sprintf('Tệp %s: %s', fName, fInfo.note), 'ok');
                ok = true;
            catch ME
                showErr(app, 'Lỗi nhập tệp CSV [A|b]', ME.message, noteLbl);
            end
        end

        function styleAxes(app, ax, ttl, xl, yl)
            title(ax, ttl, 'FontName', 'Segoe UI', 'FontSize', 11, 'FontWeight', 'bold', 'Interpreter', 'none');
            xlabel(ax, xl, 'FontName', 'Segoe UI', 'FontSize', 10, 'Interpreter', 'none');
            ylabel(ax, yl, 'FontName', 'Segoe UI', 'FontSize', 10, 'Interpreter', 'none');
            ax.FontName = 'Segoe UI';
            ax.FontSize = 9.5;
            ax.Box = 'on';
            grid(ax, 'on');
            applyAxesTheme(app, ax, app.IsDarkTheme);
        end

        function y = safePlotCurve(~, fcn, xVec, yRef)
            yRaw = double(fcn(xVec));
            y = real(yRaw);
            bad = ~isfinite(yRaw) | abs(imag(yRaw)) > 1e-12;
            y(bad) = NaN;

            if nargin >= 4 && ~isempty(yRef)
                yRefFin = real(yRef(isfinite(yRef) & abs(imag(yRef)) <= 1e-12));
                if ~isempty(yRefFin)
                    yMinR = min(yRefFin);
                    yMaxR = max(yRefFin);
                    ySpan = max([yMaxR - yMinR, max(abs(yRefFin)), 1]);
                    y(y < yMinR - 5 * ySpan | y > yMaxR + 5 * ySpan) = NaN;
                    jumpIdx = find(abs(diff(y)) > 6 * ySpan);
                    if ~isempty(jumpIdx)
                        y(jumpIdx) = NaN;
                    end
                end
            else
                yFin = y(isfinite(y));
                if numel(yFin) >= 5
                    ySort = sort(yFin);
                    nF = numel(ySort);
                    q25 = ySort(max(1, round(0.25 * nF)));
                    med = ySort(max(1, round(0.50 * nF)));
                    q75 = ySort(min(nF, round(0.75 * nF)));
                    iqrVal = max([q75 - q25, 0.1 * abs(med), 1]);
                    y(abs(y - med) > max(25 * iqrVal, 100)) = NaN;
                    jumpIdx = find(abs(diff(y)) > max(12 * iqrVal, 50));
                    if ~isempty(jumpIdx)
                        y(jumpIdx) = NaN;
                    end
                end
            end
        end

        function [dyOut, infoOut] = evalRichardson2Out(~, fxStrIn, x0In, hIn)
            [dyOut, ~, infoOut] = DaoHamRichardson(fxStrIn, x0In, hIn, 5, 1e-10);
        end

        function [iOut, infoOut] = evalRomberg2Out(~, fxStrIn, aIn, bIn)
            [iOut, ~, infoOut] = TichPhanRomberg(fxStrIn, aIn, bIn, 1e-10, 10);
        end

        function s = fmtErrPair(~, absErr, relPct)
            if ~isfinite(absErr)
                s = 'N/A (Dữ liệu rời rạc)';
            elseif isfinite(relPct)
                s = sprintf('%.2e (%.4g%%)', absErr, relPct);
            else
                s = sprintf('%.2e', absErr);
            end
        end

        function s = fmtFinite(~, val, fmtStr, fallback)
            if isfinite(val)
                s = sprintf(fmtStr, val);
            else
                s = fallback;
            end
        end

        function tbl = setTableSchema(app, tbl, data, colNames, colWidths)
            P = getThemePalette(app, app.IsDarkTheme);
            prevDataCols = size(tbl.Data, 2);
            prevHdrCols = 0;
            if iscell(tbl.ColumnName)
                prevHdrCols = numel(tbl.ColumnName);
            end
            prevCols = max(prevDataCols, prevHdrCols);
            newCols = numel(colNames);
            prevHdr = {};
            if iscell(tbl.ColumnName)
                prevHdr = tbl.ColumnName(:);
            end
            schemaChanged = (prevCols ~= newCols) || ~isequal(prevHdr, colNames(:));

            if schemaChanged && isvalid(tbl) && ~isempty(tbl.Parent) && isvalid(tbl.Parent)
                parentGrid = tbl.Parent;
                rowIdx = tbl.Layout.Row;
                colIdx = tbl.Layout.Column;
                fName = tbl.FontName;
                fSize = tbl.FontSize;
                tagVal = tbl.Tag;
                if isempty(tagVal)
                    tagVal = 'role:table';
                end
                delete(tbl);
                tbl = uitable(parentGrid, ...
                    'Data', data, ...
                    'ColumnName', colNames, ...
                    'ColumnWidth', colWidths, ...
                    'RowName', {}, ...
                    'FontName', fName, ...
                    'FontSize', fSize, ...
                    'ForegroundColor', P.textDark, ...
                    'BackgroundColor', P.tableBg, ...
                    'Tag', tagVal);
                tbl.Layout.Row = rowIdx;
                tbl.Layout.Column = colIdx;
                drawnow;
            else
                tbl.Data = data;
                tbl.ColumnName = colNames;
                tbl.ColumnWidth = colWidths;
                tbl.ForegroundColor = P.textDark;
                tbl.BackgroundColor = P.tableBg;
                drawnow;
            end
        end

        function updateT1Controls(app)
            isLap = strcmp(app.T1MethodDD.Value, 'Lặp đơn');
            if isLap
                app.T1AutoPhiCB.Enable = 'on';
                if app.T1AutoPhiCB.Value
                    app.T1PhiEdit.Enable = 'off';
                else
                    app.T1PhiEdit.Enable = 'on';
                end
            else
                app.T1AutoPhiCB.Enable = 'off';
                app.T1PhiEdit.Enable = 'off';
            end
        end

        function updateT4Controls(app)
            mVal = app.T4MethodDD.Value;
            isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
            if isFunc
                app.T4FxEdit.Enable = 'on';
                app.T4HEdit.Enable = 'on';
                app.T4XEdit.Enable = 'off';
                app.T4YEdit.Enable = 'off';
            else
                app.T4FxEdit.Enable = 'off';
                app.T4HEdit.Enable = 'off';
                app.T4XEdit.Enable = 'on';
                app.T4YEdit.Enable = 'on';
                try
                    xv = sort(parseNumericVector(joinText(app, app.T4XEdit.Value), 'x'));
                    if numel(xv) >= 2
                        hEst = mean(diff(xv));
                        if isfinite(hEst) && hEst > 0
                            app.T4HEdit.Value = hEst;
                        end
                    end
                catch
                end
            end

            % Dieu khien bac sai so hop le theo tung phuong phap (khong bay khoa)
            if strcmp(mVal, 'Đạo hàm cấp 2 (Trung tâm)')
                cur = app.T4OrderDD.Value;
                app.T4OrderDD.Items = {'O(h²)', 'O(h⁴)'};
                if any(strcmp(cur, {'O(h²)', 'O(h⁴)'}))
                    app.T4OrderDD.Value = cur;
                else
                    app.T4OrderDD.Value = 'O(h²)';
                end
                app.T4OrderDD.Enable = 'on';
            elseif strcmp(mVal, 'Xấp xỉ trung tâm')
                app.T4OrderDD.Items = {'O(h)', 'O(h²)'};
                app.T4OrderDD.Value = 'O(h²)';
                app.T4OrderDD.Enable = 'off';
            elseif any(strcmp(mVal, {'Đạo hàm nội suy Lagrange', 'Ngoại suy Richardson'}))
                app.T4OrderDD.Enable = 'off';
            else
                cur = app.T4OrderDD.Value;
                app.T4OrderDD.Items = {'O(h)', 'O(h²)'};
                if any(strcmp(cur, {'O(h)', 'O(h²)'}))
                    app.T4OrderDD.Value = cur;
                else
                    app.T4OrderDD.Value = 'O(h²)';
                end
                app.T4OrderDD.Enable = 'on';
            end
        end

        function updateT5Controls(app)
            isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
            mVal = app.T5MethodDD.Value;
            isRomberg = strcmp(mVal, 'Tích phân Romberg');
            isGauss = strcmp(mVal, 'Gauss-Legendre');

            if isFunc
                app.T5FxEdit.Enable = 'on';
                app.T5AEdit.Enable = 'on';
                app.T5BEdit.Enable = 'on';
                if isRomberg
                    app.T5NEdit.Enable = 'off';
                else
                    app.T5NEdit.Enable = 'on';
                end
                if isGauss
                    app.T5GaussPtsDD.Enable = 'on';
                else
                    app.T5GaussPtsDD.Enable = 'off';
                end
                app.T5XEdit.Enable = 'off';
                app.T5YEdit.Enable = 'off';
            else
                app.T5FxEdit.Enable = 'off';
                app.T5AEdit.Enable = 'off';
                app.T5BEdit.Enable = 'off';
                app.T5NEdit.Enable = 'off';
                app.T5GaussPtsDD.Enable = 'off';
                app.T5XEdit.Enable = 'on';
                app.T5YEdit.Enable = 'on';
                try
                    xv = sort(parseNumericVector(joinText(app, app.T5XEdit.Value), 'x'));
                    if numel(xv) >= 2
                        app.T5AEdit.Value = xv(1);
                        app.T5BEdit.Value = xv(end);
                        app.T5NEdit.Value = numel(xv) - 1;
                    end
                catch
                end
            end
        end

        function updateT7Controls(app)
            isIter = any(strcmp(app.T7MethodDD.Value, {'Lặp Jacobi', 'Lặp Gauss-Seidel'}));
            if isIter
                app.T7X0Edit.Enable = 'on';
            else
                app.T7X0Edit.Enable = 'off';
            end
        end

        function populateAboutTable(app)
            app.T6FeatureTable.Data = { ...
                '1. Tìm nghiệm',      'Chia đôi, Lặp đơn, Tiếp tuyến (Newton), Dây cung (#7-#10)', ...
                'Dây cung Illinois, Cát tuyến (Secant), so sánh 6 PP, đồ thị hội tụ log10|e_k|', 'functions/nghiem/'; ...
                '2. Nội suy',         'Nội suy Lagrange & Newton: giá trị và đa thức (#11-#14)', ...
                'Spline bậc 3 tự nhiên (Thomas O(n)), đối chiếu hiện tượng Runge, nhập CSV/Excel', 'functions/noisuy/'; ...
                '3. Hồi quy',         'Tuyến tính, Hàm mũ a·x^b, Mũ e a·e^(bx) (#15-#17)', ...
                'Logarit, Bão hòa, Đa thức bậc 2..6 (chuẩn hóa QR), xếp hạng 6 mô hình & R² hiệu chỉnh', 'functions/hoiquy/'; ...
                '4. Đạo hàm',         'Tiến/Lùi/Trung tâm bậc O(h) & O(h²) từ f(x) và (x,y) (#18-#20)', ...
                'Đạo hàm Lagrange, Ngoại suy Richardson, Đạo hàm cấp 2 O(h²)/O(h⁴), bảng so sánh', 'functions/daoham/'; ...
                '5. Tích phân',       'Hình thang (x,y) & f(x), Simpson 1/3, Simpson 3/8 (#21-#24)', ...
                'Simpson hỗn hợp (mọi N≥3), Romberg, Gauss-Legendre 2..5 điểm, so sánh 6 PP', 'functions/tichphan/'; ...
                '7. Hệ PT (Ax=b)',    'Khử Gauss, Gauss-Jordan (RREF), Phân tích LU (Chương 9)', ...
                'Lặp Jacobi, Gauss-Seidel, bán kính phổ ρ(B), cond₂(A), tham số hóa RREF, nhập CSV [A|b]', 'functions/hept/'; ...
                '8. Vi phân (ODE)',   'Euler hiện (6.38), Heun (6.43), Runge-Kutta bậc 4 (6.50) (Ch.11-12)', ...
                'So sánh 3 PP với y(x) hoặc ode45 tự động, đồ thị sai số log10|e(x)|, chống bùng nổ', 'functions/ode/'; ...
                'Tiện ích chung',     'Kiến trúc mô-đun scripts/ui & scripts/logic, quản trị GitHub (#6, #25)', ...
                '50 hàm thuần số (0 Symbolic), 84 unit + 16 UI test, HTML5/PNG/CSV, Sáng/Tối', 'functions/common/'};
        end

        function renderT1Axes(app)
            if isempty(app.LastT1) || ~isfield(app.LastT1, 'fx')
                return;
            end
            if strcmp(app.T1PlotModeDD.Value, 'Hội tụ log10|e_k|')
                plotConvergenceCurves(app, app.LastT1);
            else
                plotRootCurve(app, app.LastT1.fx, app.LastT1.a, app.LastT1.b, app.LastT1.rootVal, app.LastT1.label);
            end
        end

        function plotRootCurve(app, fx, a, b, rootVal, methodLabel)
            ax = app.T1Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            pad = max(0.15 * abs(b - a), 0.25);
            xMin = min([a, b, rootVal]) - pad;
            xMax = max([a, b, rootVal]) + pad;
            xs = linspace(xMin, xMax, 400);
            ys = safePlotCurve(app, fx, xs);

            plot(ax, [xMin xMax], [0 0], '--', 'Color', [0.58 0.64 0.72], 'LineWidth', 1.0, 'DisplayName', 'y = 0');
            plot(ax, xs, ys, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
            ya = double(fx(a)); yb = double(fx(b)); yr = double(fx(rootVal));
            if isfinite(ya) && isreal(ya) && isfinite(yb) && isreal(yb)
                plot(ax, [a b], [ya, yb], 's', 'Color', [0.851 0.467 0.024], ...
                    'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 6, 'DisplayName', 'Khoảng [a, b]');
            end
            if isfinite(yr) && isreal(yr)
                plot(ax, rootVal, yr, 'o', 'Color', [0.725 0.110 0.110], ...
                    'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('Nghiệm x* = %.6g', rootVal));
            end
            hold(ax, 'off');
            yl = ylim(ax);
            ySpan = max(yl(2) - yl(1), 0.1);
            ylim(ax, [yl(1) - 0.06 * ySpan, yl(2) + 0.12 * ySpan]);
            legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Đồ thị f(x) - %s', methodLabel), 'x', 'f(x)');
        end

        function plotConvergenceCurves(app, st)
            ax = app.T1Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            colors = [ ...
                0.114 0.306 0.847; ...
                0.020 0.588 0.412; ...
                0.863 0.149 0.149; ...
                0.851 0.467 0.024; ...
                0.486 0.227 0.929; ...
                0.031 0.569 0.698];
            markers = {'o', 's', '^', 'd', 'v', 'p'};
            maxK = 1;
            nPlotted = 0;
            for idx = 1:numel(st.curves)
                cv = st.curves{idx};
                if isempty(cv.k)
                    continue;
                end
                kVec = double(cv.k(:));
                eVec = log10(max(abs(double(cv.err(:))), 1e-16));
                cIdx = mod(idx - 1, size(colors, 1)) + 1;
                mIdx = mod(idx - 1, numel(markers)) + 1;
                plot(ax, kVec, eVec, ['-' markers{mIdx}], ...
                    'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                    'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', cv.name);
                maxK = max(maxK, max(kVec));
                nPlotted = nPlotted + 1;
            end
            if isfield(st, 'epsTol') && isfinite(st.epsTol) && st.epsTol > 0
                yTol = log10(st.epsTol);
                plot(ax, [0, max(maxK, 1)], [yTol, yTol], '--', 'Color', [0.39 0.45 0.55], ...
                    'LineWidth', 1.1, 'DisplayName', sprintf('Ngưỡng log10(ε) = %.2f', yTol));
            end
            hold(ax, 'off');
            if nPlotted > 0
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            end
            styleAxes(app, ax, sprintf('Tốc độ hội tụ log10|e_k| - %s', st.label), 'Bước lặp k', 'log10(Sai số bước)');
        end

        function plotIntegralArea(app, fx, info, methodLabel)
            ax = app.T5Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            xNodes = info.xNodes(:).';
            yNodes = info.yNodes(:).';
            [xSorted, perm] = sort(xNodes);
            ySorted = yNodes(perm);
            aLo = min(info.a, info.b);
            bHi = max(info.a, info.b);

            if aLo == bHi
                hCurve = plot(ax, xSorted, ySorted, 'o', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.114 0.306 0.847], 'MarkerSize', 7);
                hold(ax, 'off');
                legend(ax, hCurve, {'Cận trùng nhau (a = b, I = 0)'}, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Tích phân xác định - %s (I = 0)', methodLabel), 'x', 'f(x)');
                return;
            end

            if ~isempty(fx)
                xFine = linspace(aLo, bHi, 350);
                yFine = safePlotCurve(app, fx, xFine, ySorted);
                validFill = isfinite(yFine);
                hFill = fill(ax, [xFine(validFill), fliplr(xFine(validFill))], [yFine(validFill), zeros(1, sum(validFill))], ...
                    [0.114 0.306 0.847], 'FaceAlpha', 0.18, 'EdgeColor', 'none');
                hCurve = plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0);
                legLabels = {'Miền diện tích tích phân', 'f(x)', sprintf('Nút đánh giá (%d điểm)', numel(xSorted))};
            else
                hFill = fill(ax, [xSorted, fliplr(xSorted)], [ySorted, zeros(size(ySorted))], [0.114 0.306 0.847], ...
                    'FaceAlpha', 0.18, 'EdgeColor', 'none');
                hCurve = plot(ax, xSorted, ySorted, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 1.8);
                legLabels = {'Miền hình thang (x, y)', 'Đường gấp khúc (x, y)', sprintf('Nút chia (N = %d)', info.N)};
            end
            plot(ax, [aLo bHi], [0 0], '-', 'Color', [0.58 0.64 0.72], 'LineWidth', 1.0, 'HandleVisibility', 'off');
            if numel(xSorted) <= 400
                xVert = [xSorted; xSorted; nan(size(xSorted))];
                yVert = [zeros(size(ySorted)); ySorted; nan(size(ySorted))];
                plot(ax, xVert(:), yVert(:), ':', 'Color', [0.39 0.45 0.55], 'LineWidth', 0.9, 'HandleVisibility', 'off');
            end
            hNodes = plot(ax, xSorted, ySorted, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 5);
            hold(ax, 'off');
            axis(ax, 'tight');
            yl = ylim(ax);
            yLo = min(0, yl(1));
            yHi = max(0, yl(2));
            ySpan = max(yHi - yLo, 0.1);
            ylim(ax, [yLo - 0.08 * ySpan, yHi + 0.14 * ySpan]);
            legend(ax, [hFill, hCurve, hNodes], legLabels, 'Location', 'northwest', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Tích phân xác định - %s (I = %.6g)', methodLabel, info.IVal), 'x', 'f(x)');
        end

        function renderT7Axes(app)
            st = app.LastT7;
            if isempty(st) || ~isfield(st, 'mode')
                return;
            end
            ax = app.T7Axes;
            cla(ax, 'reset');

            if strcmp(app.T7PlotModeDD.Value, 'Hội tụ log10‖Δx_k‖∞')
                if isfield(st, 'curves') && ~isempty(st.curves)
                    hold(ax, 'on');
                    colors = [0.114 0.306 0.847; 0.020 0.588 0.412; 0.863 0.149 0.149; 0.851 0.467 0.024];
                    markers = {'o', 's', '^', 'd'};
                    maxK = 1;
                    nPlotted = 0;
                    for idx = 1:numel(st.curves)
                        cv = st.curves{idx};
                        if isempty(cv.k)
                            continue;
                        end
                        kVec = double(cv.k(:));
                        eVec = log10(max(abs(double(cv.err(:))), 1e-16));
                        cIdx = mod(idx - 1, size(colors, 1)) + 1;
                        mIdx = mod(idx - 1, numel(markers)) + 1;
                        plot(ax, kVec, eVec, ['-' markers{mIdx}], ...
                            'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                            'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', cv.name);
                        maxK = max(maxK, max(kVec));
                        nPlotted = nPlotted + 1;
                    end
                    if isfield(st, 'tol') && isfinite(st.tol) && st.tol > 0
                        yTol = log10(st.tol);
                        plot(ax, [0, max(maxK, 1)], [yTol, yTol], '--', 'Color', [0.390 0.450 0.550], ...
                            'LineWidth', 1.1, 'DisplayName', sprintf('Ngưỡng log10(ε) = %.2f', yTol));
                    end
                    hold(ax, 'off');
                    if nPlotted > 0
                        legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                    end
                    styleAxes(app, ax, sprintf('Hội tụ lặp log10‖Δx_k‖∞ - %s', st.label), 'Bước lặp k', 'log10‖Δx_k‖∞');
                    return;
                else
                    text(ax, 0.5, 0.5, 'Phương pháp trực tiếp không sinh chuỗi lặp. Hãy chọn Lặp Jacobi / Gauss-Seidel hoặc So sánh 5 PP.', ...
                        'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 10, ...
                        'Color', [0.390 0.450 0.550]);
                    styleAxes(app, ax, sprintf('Hội tụ lặp - %s', st.label), 'Bước lặp k', 'log10‖Δx_k‖∞');
                    return;
                end
            end

            % Che do mac dinh: Bieu do cot nghiem x_i (toi da 30 an dau)
            if strcmp(st.mode, 'inconsistent')
                text(ax, 0.5, 0.5, sprintf('Hệ vô nghiệm: rank(A) = %d < rank([A|b]) = %d', st.rankA, st.rankAb), ...
                    'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 11, ...
                    'FontWeight', 'bold', 'Color', [0.725 0.110 0.110]);
                styleAxes(app, ax, sprintf('Kết quả RREF - %s', st.label), 'Chỉ số ẩn i', 'Giá trị x_i');
                return;
            end

            if strcmp(st.mode, 'infinite')
                nShow = min(numel(st.xPart), 30);
                nNullShow = min(size(st.nullBasis, 2), 3);
                Ymat = [st.xPart(1:nShow), st.nullBasis(1:nShow, 1:nNullShow)];
                hb = bar(ax, 1:nShow, Ymat, 'grouped');
                barCols = [0.114 0.306 0.847; 0.020 0.588 0.412; 0.851 0.467 0.024; 0.486 0.227 0.929];
                hb(1).FaceColor = barCols(1, :);
                hb(1).DisplayName = 'Nghiệm riêng x_p';
                for j = 1:nNullShow
                    hb(j + 1).FaceColor = barCols(j + 1, :);
                    hb(j + 1).DisplayName = sprintf('Cơ sở hạt nhân v_%d', j);
                end
                xticks(ax, 1:nShow);
                xticklabels(ax, arrayfun(@(i) sprintf('x_%d', i), 1:nShow, 'UniformOutput', false));
                yl = ylim(ax);
                ySpan = max(yl(2) - yl(1), 0.5);
                ylim(ax, [yl(1), yl(2) + 0.28 * ySpan]);
                legend(ax, 'Location', 'north', 'Orientation', 'horizontal', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Họ nghiệm tham số RREF (%d biến tự do) - %s', st.nFree, st.label), 'Ẩn số', 'Giá trị thành phần');
                return;
            end

            xSol = st.x(:);
            if isempty(xSol) || ~any(isfinite(xSol))
                text(ax, 0.5, 0.5, 'Nghiệm không hữu hạn (phương pháp lặp phân kỳ).', ...
                    'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 11, ...
                    'FontWeight', 'bold', 'Color', [0.725 0.110 0.110]);
                styleAxes(app, ax, sprintf('Biểu đồ nghiệm x_i - %s', st.label), 'Ẩn số', 'Giá trị x_i');
                return;
            end

            nTot = numel(xSol);
            nShow = min(nTot, 30);
            hb = bar(ax, 1:nShow, xSol(1:nShow), 0.58, 'FaceColor', [0.114 0.306 0.847], 'EdgeColor', 'none');
            hb.DisplayName = 'Nghiệm x_i';
            if nShow <= 15
                xticks(ax, 1:nShow);
                xticklabels(ax, arrayfun(@(i) sprintf('x_%d', i), 1:nShow, 'UniformOutput', false));
            end
            ttl = sprintf('Biểu đồ nghiệm x_i - %s', st.label);
            if nTot > 30
                ttl = sprintf('Biểu đồ 30/%d ẩn đầu tiên - %s', nTot, st.label);
            end
            styleAxes(app, ax, ttl, 'Chỉ số ẩn i', 'Giá trị x_i');
        end

        function renderT8Axes(app)
            st = app.LastT8;
            if isempty(st) || ~isfield(st, 'xGrid')
                return;
            end
            ax = app.T8Axes;
            cla(ax, 'reset');
            hold(ax, 'on');

            if strcmp(app.T8PlotModeDD.Value, 'Sai số toàn cục log10|e(x)|')
                colors = [0.863 0.149 0.149; 0.851 0.467 0.024; 0.114 0.306 0.847];
                markers = {'^', 's', 'o'};
                nPlotted = 0;
                for idx = 1:numel(st.errCurves)
                    ec = st.errCurves{idx};
                    valid = isfinite(ec.err);
                    if ~any(valid)
                        continue;
                    end
                    xV = double(ec.x(valid));
                    eV = log10(max(abs(double(ec.err(valid))), 1e-16));
                    cIdx = mod(idx - 1, size(colors, 1)) + 1;
                    mIdx = mod(idx - 1, numel(markers)) + 1;
                    if numel(xV) <= 45
                        lSpec = ['-' markers{mIdx}];
                    else
                        lSpec = '-';
                    end
                    plot(ax, xV, eV, lSpec, 'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                        'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', ec.name);
                    nPlotted = nPlotted + 1;
                end
                hold(ax, 'off');
                if nPlotted > 0
                    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                else
                    text(ax, 0.5, 0.5, 'Không có dữ liệu sai số hữu hạn để hiển thị.', ...
                        'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 10, ...
                        'Color', [0.390 0.450 0.550]);
                end
                styleAxes(app, ax, sprintf('Sai số toàn cục log10|e(x)| - %s (tham chiếu: %s)', st.label, st.refSource), 'x', 'log10|y_num - y_ref|');
                return;
            end

            % Duong cong nghiem y(x)
            if isfield(st, 'yRef') && ~isempty(st.yRef) && any(isfinite(st.yRef))
                plot(ax, st.xRef, st.yRef, '--', 'Color', [0.059 0.090 0.165], 'LineWidth', 1.8, ...
                    'DisplayName', ['Tham chiếu (' st.refSource ')']);
            end
            colors = [0.863 0.149 0.149; 0.851 0.467 0.024; 0.114 0.306 0.847];
            markers = {'^', 's', 'o'};
            for idx = 1:numel(st.solCurves)
                sc = st.solCurves{idx};
                cIdx = mod(idx - 1, size(colors, 1)) + 1;
                mIdx = mod(idx - 1, numel(markers)) + 1;
                if numel(sc.x) <= 45
                    lSpec = ['-' markers{mIdx}];
                else
                    lSpec = '-';
                end
                plot(ax, sc.x, sc.y, lSpec, 'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                    'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', sc.name);
            end
            hold(ax, 'off');
            legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Đường cong nghiệm y(x) - %s', st.label), 'x', 'y(x)');
        end
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
            % Khoa Light Theme tren MATLAB R2025a+ de dong bo bang mau sang
            if isprop(app.UIFigure, 'Theme')
                try
                    app.UIFigure.Theme = 'light';
                catch
                end
            end

            % Tu dong them thu muc functions/ vao MATLAB path du mo App tu bat ky thu muc nao
            appPath = fileparts(mfilename('fullpath'));
            if isempty(appPath) || ~isfolder(fullfile(appPath, 'functions'))
                whichPath = fileparts(which('DoAnPPT'));
                if ~isempty(whichPath) && isfolder(fullfile(whichPath, 'functions'))
                    appPath = whichPath;
                elseif isfolder(fullfile(pwd, 'functions'))
                    appPath = pwd;
                end
            end
            funcDir = fullfile(appPath, 'functions');
            if isfolder(funcDir)
                addpath(genpath(funcDir));
            end

            % Khoi tao trang thai giao dien ban dau
            app.SilentAlerts = false;
            app.IsDarkTheme = false;
            app.TestFileOverride = '';
            app.LastT1 = struct();
            app.LastT7 = struct();
            app.LastT8 = struct();
            app.LastSummary = struct('t1', '', 't2', '', 't3', '', 't4', '', 't5', '', 't7', '', 't8', '');
            updateT1Controls(app);
            updateT4Controls(app);
            updateT5Controls(app);
            updateT7Controls(app);
            populateAboutTable(app);
        end

        % Callback function: UIFigureKeyPress
        function UIFigureKeyPress(app, event)
            if isempty(event)
                return;
            end
            isCtrl = any(strcmpi(event.Modifier, 'control'));
            isEnter = any(strcmpi(event.Key, {'return', 'enter'}));
            if ~(isCtrl && isEnter)
                return;
            end
            sel = app.TabGroup.SelectedTab;
            if isequal(sel, app.Tab1Nghiem)
                T1CalcPushed(app, event);
            elseif isequal(sel, app.Tab2NoiSuy)
                T2CalcPushed(app, event);
            elseif isequal(sel, app.Tab3HoiQuy)
                T3CalcPushed(app, event);
            elseif isequal(sel, app.Tab4DaoHam)
                T4CalcPushed(app, event);
            elseif isequal(sel, app.Tab5TichPhan)
                T5CalcPushed(app, event);
            elseif isequal(sel, app.Tab7HePT)
                T7SolvePushed(app, event);
            elseif isequal(sel, app.Tab8ODE)
                T8SolvePushed(app, event);
            end
        end

        % Callback function: ThemeTogglePushed
        function ThemeTogglePushed(app, event)
            applyAppTheme(app, ~app.IsDarkTheme);
        end

        % Callback function: T1PresetChanged
        function T1PresetChanged(app, event)
            switch app.T1PresetDD.Value
                case 'Lab3 2a: x - sin(x) - 0.25'
                    app.T1FxEdit.Value = 'x - sin(x) - 0.25';
                    app.T1AEdit.Value = -1; app.T1BEdit.Value = 2; app.T1EpsEdit.Value = 5e-5;
                    app.T1PhiEdit.Value = 'sin(x) + 0.25'; app.T1AutoPhiCB.Value = false;
                    msg = 'Lab3 Bài 2a: x - sin(x) - 0.25 = 0 trên [-1, 2].';
                case 'Lab3 2c (Fourier): x^2 - sin(pi*x)'
                    app.T1FxEdit.Value = 'x^2 - sin(pi*x)';
                    app.T1AEdit.Value = -0.4; app.T1BEdit.Value = 0.5; app.T1EpsEdit.Value = 5e-5;
                    app.T1PhiEdit.Value = ''; app.T1AutoPhiCB.Value = true;
                    msg = 'Lab3 Bài 2c (thử thách Fourier): x² - sin(πx) = 0 trên [-0.4, 0.5].';
                case 'Siêu việt: e^x - 3*x'
                    app.T1FxEdit.Value = 'e^x - 3*x';
                    app.T1AEdit.Value = 0; app.T1BEdit.Value = 1; app.T1EpsEdit.Value = 1e-5;
                    app.T1PhiEdit.Value = 'e^x / 3'; app.T1AutoPhiCB.Value = false;
                    msg = 'Phương trình siêu việt e^x - 3x = 0 trên [0, 1].';
                case 'Thử thách Illinois: x^10 - 1'
                    app.T1FxEdit.Value = 'x^10 - 1';
                    app.T1AEdit.Value = 0; app.T1BEdit.Value = 1.5; app.T1EpsEdit.Value = 1e-6;
                    app.T1PhiEdit.Value = ''; app.T1AutoPhiCB.Value = true;
                    app.T1MethodDD.Value = 'Dây cung (Illinois)';
                    msg = 'Thử thách kẹt đầu mút: x^10 - 1 = 0 trên [0, 1.5] (Illinois vượt xa Dây cung thường).';
                otherwise
                    app.T1FxEdit.Value = 'x = cos(x)';
                    app.T1AEdit.Value = 0; app.T1BEdit.Value = 1; app.T1EpsEdit.Value = 1e-6;
                    app.T1PhiEdit.Value = 'cos(x)'; app.T1AutoPhiCB.Value = false;
                    msg = 'Phương trình có dấu bằng x = cos(x) trên [0, 1] (tự chuyển thành x - cos(x) = 0).';
            end
            updateT1Controls(app);
            setNote(app, app.T1NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T1MethodChanged
        function T1MethodChanged(app, event)
            updateT1Controls(app);
        end

        % Callback function: T1AutoPhiChanged
        function T1AutoPhiChanged(app, event)
            updateT1Controls(app);
        end

        % Callback function: T1PlotModeChanged
        function T1PlotModeChanged(app, event)
            if ~isempty(app.LastT1) && isfield(app.LastT1, 'fx')
                renderT1Axes(app);
            end
        end

        % Callback function: T1CalcPushed
        function T1CalcPushed(app, event)
            try
                fxStr = strtrim(app.T1FxEdit.Value);
                [fx, ~] = parseFunctionInput(fxStr);
                a = app.T1AEdit.Value;
                b = app.T1BEdit.Value;
                epsTol = app.T1EpsEdit.Value;
                method = app.T1MethodDD.Value;

                switch method
                    case 'Chia đôi'
                        [rootVal, nIter, histMat, info] = chiadoi(fxStr, a, b, epsTol);
                        colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số (b-a)'};
                        colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
                    case 'Lặp đơn'
                        if app.T1AutoPhiCB.Value
                            fpArg = '';
                        else
                            fpArg = strtrim(app.T1PhiEdit.Value);
                        end
                        [rootVal, nIter, histMat, info] = lap(fxStr, fpArg, a, b, epsTol);
                        if app.T1AutoPhiCB.Value && isfield(info, 'phiFormula') && ~isempty(info.phiFormula)
                            app.T1PhiEdit.Value = info.phiFormula;
                        end
                        colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
                        colWidths = {60, '1x', '1x', '1x', '1x'};
                    case 'Tiếp tuyến (Newton)'
                        [rootVal, nIter, histMat, info] = tieptuyen(fxStr, a, b, epsTol);
                        colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
                        colWidths = {60, '1x', '1x', '1x', '1x'};
                    case 'Dây cung'
                        [rootVal, nIter, histMat, info] = daycung(fxStr, a, b, epsTol, 500, 'standard');
                        colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số Δc'};
                        colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
                    case 'Dây cung (Illinois)'
                        [rootVal, nIter, histMat, info] = daycung(fxStr, a, b, epsTol, 500, 'illinois');
                        colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số Δc'};
                        colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
                    case 'Cát tuyến (Secant)'
                        [rootVal, nIter, histMat, info] = cattuyen(fxStr, a, b, epsTol);
                        colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
                        colWidths = {60, '1x', '1x', '1x', '1x'};
                end

                app.T1KpiRootVal.Text = sprintf('%.8f', rootVal);
                app.T1KpiIterVal.Text = sprintf('%d bước', nIter);
                app.T1KpiErrVal.Text  = sprintf('%.2e | %.2e', abs(info.fRoot), info.error);
                noteMode = 'ok';
                noteTxt = info.note;
                if isfield(info, 'converged') && ~info.converged
                    noteMode = 'warn';
                elseif isfield(info, 'warningMsg') && ~isempty(info.warningMsg)
                    noteMode = 'warn';
                    noteTxt = [noteTxt ' ' info.warningMsg];
                end
                setNote(app, app.T1NoteLbl, noteTxt, noteMode);

                nRows = size(histMat, 1);
                nCols = size(histMat, 2);
                tblCell = cell(nRows, nCols);
                for r = 1:nRows
                    tblCell{r, 1} = sprintf('%d', round(histMat(r, 1)));
                    for c = 2:nCols
                        tblCell{r, c} = sprintf('%.6g', histMat(r, c));
                    end
                end
                app.T1Table = setTableSchema(app, app.T1Table, tblCell, colNames, colWidths);

                if isempty(histMat)
                    kVec = 0; errVec = abs(info.error);
                else
                    kVec = histMat(:, 1); errVec = histMat(:, end);
                end
                app.LastT1 = struct( ...
                    'fx', fx, 'a', a, 'b', b, 'epsTol', epsTol, ...
                    'rootVal', rootVal, 'label', info.method, ...
                    'curves', {{struct('name', info.method, 'k', kVec, 'err', errVec)}});
                app.LastSummary.t1 = sprintf('[Tìm nghiệm - %s] f(x) = %s trên [%.6g, %.6g], ε = %.2e => x* = %.10f (%d bước, |f(x*)| = %.2e, sai số = %.2e)', ...
                    info.method, fxStr, a, b, epsTol, rootVal, nIter, abs(info.fRoot), info.error);
                renderT1Axes(app);
            catch ME
                showErr(app, 'Lỗi tìm nghiệm', ME.message, app.T1NoteLbl);
            end
        end

        % Callback function: T1ComparePushed
        function T1ComparePushed(app, event)
            try
                fxStr = strtrim(app.T1FxEdit.Value);
                [fx, ~] = parseFunctionInput(fxStr);
                a = app.T1AEdit.Value;
                b = app.T1BEdit.Value;
                epsTol = app.T1EpsEdit.Value;
                if app.T1AutoPhiCB.Value
                    fpArg = '';
                else
                    fpArg = strtrim(app.T1PhiEdit.Value);
                end

                names = {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung', 'Dây cung (Illinois)', 'Cát tuyến (Secant)'};
                shortNames = {'Chia đôi', 'Lặp đơn', 'Newton', 'Dây cung', 'Illinois', 'Cát tuyến'};
                runners = { ...
                    @() chiadoi(fxStr, a, b, epsTol), ...
                    @() lap(fxStr, fpArg, a, b, epsTol), ...
                    @() tieptuyen(fxStr, a, b, epsTol), ...
                    @() daycung(fxStr, a, b, epsTol, 500, 'standard'), ...
                    @() daycung(fxStr, a, b, epsTol, 500, 'illinois'), ...
                    @() cattuyen(fxStr, a, b, epsTol)};

                nM = numel(names);
                tblCell = cell(nM, 5);
                curves = {};
                bestRoot = NaN;
                bestIter = inf;
                bestName = '';
                bestShort = '';
                bestF = NaN;
                bestErr = NaN;

                for k = 1:nM
                    tblCell{k, 1} = names{k};
                    try
                        [rVal, nIt, hk, infK] = runners{k}();
                        if k == 2 && app.T1AutoPhiCB.Value && isfield(infK, 'phiFormula') && ~isempty(infK.phiFormula)
                            app.T1PhiEdit.Value = infK.phiFormula;
                        end
                        tblCell{k, 2} = sprintf('%.8f', rVal);
                        tblCell{k, 3} = sprintf('%d', nIt);
                        tblCell{k, 4} = sprintf('%.2e', abs(infK.fRoot));
                        isConv = ~isfield(infK, 'converged') || infK.converged;
                        if ~isConv
                            tblCell{k, 5} = sprintf('Chưa đạt ε sau %d bước (sai số = %.2e)', nIt, infK.error);
                        elseif k == 1
                            tblCell{k, 5} = sprintf('Hội tụ (|b - a| = %.2e)', infK.error);
                        elseif k == 2
                            if infK.autoGenerated
                                tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (tự sinh φ)', infK.x0);
                            else
                                tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (%s)', infK.x0, infK.phiDescription);
                            end
                        elseif k == 3
                            tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (Fourier, %s)', infK.x0, infK.derivMode);
                        elseif k == 4
                            tblCell{k, 5} = sprintf('Hội tụ (|Δc| = %.2e)', infK.error);
                        elseif k == 5
                            tblCell{k, 5} = sprintf('Hội tụ nhanh Illinois (|Δc| = %.2e)', infK.error);
                        else
                            tblCell{k, 5} = sprintf('Hội tụ siêu tuyến tính (|Δx| = %.2e)', infK.error);
                        end
                        if ~isempty(hk)
                            curves{end+1} = struct('name', shortNames{k}, 'k', hk(:, 1), 'err', hk(:, end)); %#ok<AGROW>
                        end
                        if isConv && nIt < bestIter
                            bestIter = nIt;
                            bestRoot = rVal;
                            bestName = names{k};
                            bestShort = shortNames{k};
                            bestF = abs(infK.fRoot);
                            bestErr = infK.error;
                        end
                    catch MEk
                        tblCell{k, 2} = 'Không hội tụ';
                        tblCell{k, 3} = '—';
                        tblCell{k, 4} = '—';
                        tblCell{k, 5} = MEk.message;
                    end
                end

                app.T1Table = setTableSchema(app, app.T1Table, tblCell, ...
                    {'Phương pháp', 'Nghiệm x*', 'Bước', 'Độ lớn f(x*)', 'Trạng thái / Ghi chú'}, ...
                    {152, 96, 54, 96, '1x'});

                if isfinite(bestRoot)
                    app.T1KpiRootVal.Text = sprintf('%.8f', bestRoot);
                    app.T1KpiIterVal.Text = sprintf('%d (%s)', bestIter, bestShort);
                    app.T1KpiErrVal.Text  = sprintf('%.2e | %.2e', bestF, bestErr);
                    setNote(app, app.T1NoteLbl, sprintf('So sánh 6 PP hoàn tất: %s hội tụ nhanh nhất (%d bước).', bestName, bestIter), 'ok');
                    app.LastT1 = struct( ...
                        'fx', fx, 'a', a, 'b', b, 'epsTol', epsTol, ...
                        'rootVal', bestRoot, 'label', ['So sánh 6 PP - Nhanh nhất: ' bestShort], ...
                        'curves', {curves});
                    app.LastSummary.t1 = sprintf('[So sánh 6 PP tìm nghiệm] f(x) = %s trên [%.6g, %.6g], ε = %.2e => Nhanh nhất: %s (%d bước), x* = %.10f', ...
                        fxStr, a, b, epsTol, bestName, bestIter, bestRoot);
                    renderT1Axes(app);
                else
                    showErr(app, 'So sánh thất bại', 'Không có phương pháp nào hội tụ trên khoảng [a, b] đã nhập.', app.T1NoteLbl);
                end
            catch ME
                showErr(app, 'Lỗi so sánh 6 phương pháp', ME.message, app.T1NoteLbl);
            end
        end

        % Callback function: T1ClearPushed
        function T1ClearPushed(app, event)
            app.T1KpiRootVal.Text = '—';
            app.T1KpiIterVal.Text = '—';
            app.T1KpiErrVal.Text  = '—';
            app.T1Table.Data = {};
            app.LastT1 = struct();
            app.LastSummary.t1 = '';
            cla(app.T1Axes, 'reset');
            styleAxes(app, app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');
            setNote(app, app.T1NoteLbl, 'Đã xóa kết quả Tab 1.', 'normal');
        end

        % Callback function: T1ExportHtmlPushed
        function T1ExportHtmlPushed(app, event)
            meta = struct( ...
                'title', 'Báo cáo kết quả - Tìm nghiệm phương trình f(x) = 0', ...
                'tabName', '1. Tìm nghiệm', ...
                'methodName', char(app.T1MethodDD.Value), ...
                'inputs', {{ ...
                    'Hàm số f(x)', char(app.T1FxEdit.Value); ...
                    'Khoảng phân ly [a, b]', sprintf('[%.6g, %.6g]', app.T1AEdit.Value, app.T1BEdit.Value); ...
                    'Sai số ε', sprintf('%.6g', app.T1EpsEdit.Value); ...
                    'Phương pháp chọn', char(app.T1MethodDD.Value)}}, ...
                'kpis', {{ ...
                    char(app.T1KpiRootTitle.Text), char(app.T1KpiRootVal.Text); ...
                    char(app.T1KpiIterTitle.Text), char(app.T1KpiIterVal.Text); ...
                    char(app.T1KpiErrTitle.Text),  char(app.T1KpiErrVal.Text)}});
            exportTabHtml(app, app.T1Axes, app.T1Table, 'baocao_tab1_tim_nghiem.html', meta, app.T1NoteLbl);
        end

        % Callback function: T1ExportPngPushed
        function T1ExportPngPushed(app, event)
            exportAxesPng(app, app.T1Axes, 'tab1_tim_nghiem.png', app.T1NoteLbl);
        end

        % Callback function: T1ExportCsvPushed
        function T1ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T1Table, 'tab1_tim_nghiem.csv', app.T1NoteLbl);
        end

        % Callback function: T1CopyPushed
        function T1CopyPushed(app, event)
            copySummaryText(app, 't1', app.T1NoteLbl);
        end

        % Callback function: T2PresetChanged
        function T2PresetChanged(app, event)
            switch app.T2PresetDD.Value
                case 'Lab5: Bảng sin(x) (4 mốc)'
                    app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};
                    app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};
                    app.T2XqEdit.Value = 0.14;
                    app.T2MethodDD.Value = 'Nội suy Newton';
                    msg = 'Lab5: bảng sin(x) tại x* = 0.14.';
                case 'Đa thức bậc 3 lưới không đều'
                    app.T2XEdit.Value = {'-1, 0, 2, 3'};
                    app.T2YEdit.Value = {'-11, -5, 1, 25'};
                    app.T2XqEdit.Value = 1.5;
                    app.T2MethodDD.Value = 'Nội suy Lagrange';
                    msg = 'Đa thức chính xác 2x³ - 3x² + x - 5 trên lưới không đều tại x* = 1.5.';
                case 'Hàm mũ e^x (5 mốc)'
                    app.T2XEdit.Value = {'0, 1, 2.5, 4, 5'};
                    app.T2YEdit.Value = {'1.0, 2.718, 12.182, 54.598, 148.413'};
                    app.T2XqEdit.Value = 3.0;
                    app.T2MethodDD.Value = 'Nội suy Newton';
                    msg = 'Dữ liệu e^x trên 5 mốc không đều tại x* = 3.0.';
                otherwise
                    xr = linspace(-1, 1, 11);
                    yr = 1 ./ (1 + 25 .* xr.^2);
                    app.T2XEdit.Value = {fmtVectorText(app, xr)};
                    app.T2YEdit.Value = {fmtVectorText(app, yr)};
                    app.T2XqEdit.Value = 0.85;
                    app.T2MethodDD.Value = 'Spline bậc 3 tự nhiên';
                    msg = 'Hiện tượng Runge f(x) = 1/(1+25x²) trên 11 mốc [-1, 1] tại x* = 0.85 (hãy nhấn So sánh 3 PP!).';
            end
            setNote(app, app.T2NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T2CalcPushed
        function T2CalcPushed(app, event)
            try
                x = parseNumericVector(joinText(app, app.T2XEdit.Value), 'x');
                y = parseNumericVector(joinText(app, app.T2YEdit.Value), 'y');
                xq = app.T2XqEdit.Value;
                method = app.T2MethodDD.Value;

                if strcmp(method, 'Spline bậc 3 tự nhiên')
                    [yVal, sInfo] = SplineBacBa(x, y, xq);
                    diffSN = NaN;
                    try
                        yN = NewtonInterpolation(x, y, xq);
                        diffSN = abs(yVal - yN);
                    catch
                    end

                    app.T2KpiValTitle.Text  = 'Giá trị Spline S(x*)';
                    app.T2KpiDegTitle.Text  = 'Số đoạn Spline';
                    app.T2KpiDiffTitle.Text = 'Chênh lệch vs Newton';
                    app.T2KpiValVal.Text    = sprintf('%.8f', yVal);
                    app.T2KpiDegVal.Text    = sprintf('%d đoạn (%d mốc)', sInfo.nSegments, numel(x));
                    app.T2KpiDiffVal.Text   = fmtFinite(app, diffSN, '%.2e', '—');
                    app.T2PolyArea.Value    = sInfo.segmentEqs;

                    if sInfo.isExtrapolation
                        setNote(app, app.T2NoteLbl, sInfo.warningMsg, 'warn');
                    else
                        setNote(app, app.T2NoteLbl, [sInfo.note sprintf(' S(%.5g) = %.8f.', xq, yVal)], 'ok');
                    end

                    nSeg = sInfo.nSegments;
                    tblCell = cell(nSeg, 6);
                    for i = 1:nSeg
                        tblCell{i, 1} = sprintf('%d', i);
                        tblCell{i, 2} = sprintf('[%.4g, %.4g]', sInfo.xNodes(i), sInfo.xNodes(i + 1));
                        tblCell{i, 3} = sprintf('%.6g', sInfo.coeffs(i, 1));
                        tblCell{i, 4} = sprintf('%.6g', sInfo.coeffs(i, 2));
                        tblCell{i, 5} = sprintf('%.6g', sInfo.coeffs(i, 3));
                        tblCell{i, 6} = sprintf('%.6g', sInfo.coeffs(i, 4));
                    end
                    app.T2Table = setTableSchema(app, app.T2Table, tblCell, ...
                        {'Đoạn i', 'Khoảng x', 'a_i', 'b_i', 'c_i', 'd_i'}, ...
                        {56, 128, '1x', '1x', '1x', '1x'});

                    ax = app.T2Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    xLo = min([x(:); xq]);
                    xHi = max([x(:); xq]);
                    pad = max(0.06 * (xHi - xLo), 0.08);
                    xFine = linspace(xLo - pad, xHi + pad, 350);
                    yFine = sInfo.evalFcn(xFine);
                    plot(ax, xFine, yFine, '-', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.2, 'DisplayName', 'Spline bậc 3 tự nhiên S(x)');
                    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x_i, y_i)');
                    plot(ax, xq, yVal, 'p', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.114 0.306 0.847], 'MarkerSize', 11, 'DisplayName', sprintf('S(%.5g) = %.6g', xq, yVal));
                    hold(ax, 'off');
                    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                    styleAxes(app, ax, sprintf('Spline bậc 3 tự nhiên (%d đoạn, trơn C²)', nSeg), 'x', 'y');
                    app.LastSummary.t2 = sprintf('[Nội suy - Spline bậc 3] %d mốc (%d đoạn), x* = %.6g => S(x*) = %.10f (|S - P_N| = %s)', ...
                        numel(x), nSeg, xq, yVal, fmtFinite(app, diffSN, '%.2e', 'N/A'));
                    return;
                end

                [yN, ~, ddTbl] = NewtonInterpolation(x, y, xq);
                yL = Lagrange(x, y, xq);
                diffVal = abs(yN - yL);

                if strcmp(method, 'Nội suy Newton')
                    [coeffs, polyStr, newtonStr] = NewtonPoly(x, y);
                    yVal = yN;
                    app.T2PolyArea.Value = {['Dạng rút gọn: ' polyStr], '', ['Dạng Newton: ' newtonStr]};
                else
                    [coeffs, polyStr] = LagrangePoly(x, y);
                    yVal = yL;
                    app.T2PolyArea.Value = {['Dạng rút gọn: ' polyStr]};
                end

                app.T2KpiValTitle.Text  = 'Giá trị nội suy P(x*)';
                app.T2KpiDegTitle.Text  = 'Bậc đa thức n';
                app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';
                app.T2KpiValVal.Text    = sprintf('%.8f', yVal);
                app.T2KpiDegVal.Text    = sprintf('Bậc %d (%d mốc)', numel(x) - 1, numel(x));
                app.T2KpiDiffVal.Text   = sprintf('%.2e', diffVal);

                if xq < min(x) || xq > max(x)
                    setNote(app, app.T2NoteLbl, sprintf('Cảnh báo ngoại suy: x* = %.6g nằm ngoài [%.5g, %.5g], đa thức bậc cao có thể dao động mạnh.', xq, min(x), max(x)), 'warn');
                else
                    setNote(app, app.T2NoteLbl, sprintf('%s thành công (thuần số, khớp đa thức với độ lệch %.2e).', method, diffVal), 'ok');
                end

                n = numel(x);
                colNames = cell(1, n + 1);
                colNames{1} = 'x_i';
                colNames{2} = 'f[x_i]';
                for c = 3:(n + 1)
                    colNames{c} = sprintf('Tỷ hiệu bậc %d', c - 2);
                end
                tblCell = cell(n, n + 1);
                for r = 1:n
                    tblCell{r, 1} = sprintf('%.5g', x(r));
                    for c = 1:(n - r + 1)
                        tblCell{r, c + 1} = sprintf('%.6g', ddTbl(r, c));
                    end
                    for c = (n - r + 2):n
                        tblCell{r, c + 1} = '';
                    end
                end
                app.T2Table = setTableSchema(app, app.T2Table, tblCell, colNames, repmat({'1x'}, 1, n + 1));

                ax = app.T2Axes;
                cla(ax, 'reset');
                hold(ax, 'on');
                xLo = min([x(:); xq]);
                xHi = max([x(:); xq]);
                pad = max(0.08 * (xHi - xLo), 0.1);
                xFine = linspace(xLo - pad, xHi + pad, 300);
                yFine = polyval(coeffs, xFine);
                plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', ['Đa thức ' method]);
                plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x_i, y_i)');
                plot(ax, xq, yVal, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 11, 'DisplayName', sprintf('P(%.5g) = %.6g', xq, yVal));
                hold(ax, 'off');
                legend(ax, 'Location', 'northwest', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Đường cong %s (bậc %d)', method, numel(x) - 1), 'x', 'y');
                app.LastSummary.t2 = sprintf('[%s] %d mốc (bậc %d), x* = %.6g => P(x*) = %.10f | %s', ...
                    method, numel(x), numel(x) - 1, xq, yVal, polyStr);
            catch ME
                showErr(app, 'Lỗi nội suy', ME.message, app.T2NoteLbl);
            end
        end

        % Callback function: T2ComparePushed
        function T2ComparePushed(app, event)
            try
                x = parseNumericVector(joinText(app, app.T2XEdit.Value), 'x');
                y = parseNumericVector(joinText(app, app.T2YEdit.Value), 'y');
                xq = app.T2XqEdit.Value;

                yL = Lagrange(x, y, xq);
                yN = NewtonInterpolation(x, y, xq);
                [yS, sInfo] = SplineBacBa(x, y, xq);
                [cL, sL] = LagrangePoly(x, y);
                [cN, sN, nStr] = NewtonPoly(x, y);
                valDiffNL = abs(yN - yL);
                valDiffSN = abs(yS - yN);

                app.T2KpiValTitle.Text  = 'Giá trị Spline / Newton';
                app.T2KpiDegTitle.Text  = 'Bậc đa thức / Đoạn';
                app.T2KpiDiffTitle.Text = 'Độ lệch |S - P_N|';
                app.T2KpiValVal.Text    = sprintf('%.6f / %.6f', yS, yN);
                app.T2KpiDegVal.Text    = sprintf('Bậc %d / %d đoạn', numel(x) - 1, sInfo.nSegments);
                app.T2KpiDiffVal.Text   = sprintf('%.2e', valDiffSN);
                app.T2PolyArea.Value    = {['Đa thức rút gọn: ' sN], '', ['Dạng Newton: ' nStr], '', sInfo.note};

                app.T2Table = setTableSchema(app, app.T2Table, { ...
                    'Nội suy Newton',        sprintf('%.10f', yN), '0',                    sN; ...
                    'Nội suy Lagrange',      sprintf('%.10f', yL), sprintf('%.2e', valDiffNL), sL; ...
                    'Spline bậc 3 tự nhiên', sprintf('%.10f', yS), sprintf('%.2e', valDiffSN), sInfo.note}, ...
                    {'Phương pháp', 'Giá trị tại x*', 'Chênh lệch', 'Biểu diễn / Ghi chú'}, ...
                    {148, 108, 96, '1x'});

                setNote(app, app.T2NoteLbl, sprintf('Đối chiếu 3 PP xong: |P_N - P_L| = %.2e; |S(x*) - P_N(x*)| = %.2e.', valDiffNL, valDiffSN), 'ok');

                ax = app.T2Axes;
                cla(ax, 'reset');
                hold(ax, 'on');
                xFine = linspace(min([x(:); xq]), max([x(:); xq]), 360);
                plot(ax, xFine, polyval(cN, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.2, 'DisplayName', 'Đa thức Newton');
                plot(ax, xFine, polyval(cL, xFine), '--', 'Color', [0.020 0.588 0.412], 'LineWidth', 1.7, 'DisplayName', 'Đa thức Lagrange');
                plot(ax, xFine, sInfo.evalFcn(xFine), '-', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.2, 'DisplayName', 'Spline bậc 3 tự nhiên');
                plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 6.5, 'DisplayName', 'Mốc dữ liệu');
                plot(ax, xq, yS, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('S(%.5g) = %.5g', xq, yS));
                hold(ax, 'off');
                yl2 = ylim(ax);
                ySpan2 = max(yl2(2) - yl2(1), 0.2);
                ylim(ax, [yl2(1), yl2(2) + 0.24 * ySpan2]);
                legend(ax, 'Location', 'north', 'NumColumns', 2, 'FontName', 'Segoe UI', 'FontSize', 8.0, 'Interpreter', 'none');
                styleAxes(app, ax, 'So sánh đa thức Newton, Lagrange và Spline bậc 3 tự nhiên', 'x', 'y');
                app.LastSummary.t2 = sprintf('[So sánh 3 PP nội suy] %d mốc, x* = %.6g => Newton = %.8f, Lagrange = %.8f, Spline = %.8f', ...
                    numel(x), xq, yN, yL, yS);
            catch ME
                showErr(app, 'Lỗi so sánh nội suy', ME.message, app.T2NoteLbl);
            end
        end

        % Callback function: T2ImportPushed
        function T2ImportPushed(app, event)
            importXYFromFile(app, app.T2XEdit, app.T2YEdit, app.T2NoteLbl);
        end

        % Callback function: T2ClearPushed
        function T2ClearPushed(app, event)
            app.T2KpiValTitle.Text  = 'Giá trị nội suy P(x*)';
            app.T2KpiDegTitle.Text  = 'Bậc đa thức n';
            app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';
            app.T2KpiValVal.Text    = '—';
            app.T2KpiDegVal.Text    = '—';
            app.T2KpiDiffVal.Text   = '—';
            app.T2PolyArea.Value    = {'Chưa tính nội suy.'};
            app.T2Table.Data = {};
            app.LastSummary.t2 = '';
            cla(app.T2Axes, 'reset');
            styleAxes(app, app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');
            setNote(app, app.T2NoteLbl, 'Đã xóa kết quả Tab 2.', 'normal');
        end

        % Callback function: T2ExportHtmlPushed
        function T2ExportHtmlPushed(app, event)
            meta = struct( ...
                'title', 'Báo cáo kết quả - Nội suy đa thức & Spline bậc 3', ...
                'tabName', '2. Nội suy', ...
                'methodName', char(app.T2MethodDD.Value), ...
                'inputs', {{ ...
                    'Mảng mốc x', joinText(app, app.T2XEdit.Value); ...
                    'Mảng giá trị y', joinText(app, app.T2YEdit.Value); ...
                    'Điểm tính x*', sprintf('%.8g', app.T2XqEdit.Value); ...
                    'Phương pháp chọn', char(app.T2MethodDD.Value)}}, ...
                'kpis', {{ ...
                    char(app.T2KpiValTitle.Text),  char(app.T2KpiValVal.Text); ...
                    char(app.T2KpiDegTitle.Text),  char(app.T2KpiDegVal.Text); ...
                    char(app.T2KpiDiffTitle.Text), char(app.T2KpiDiffVal.Text)}});
            exportTabHtml(app, app.T2Axes, app.T2Table, 'baocao_tab2_noi_suy.html', meta, app.T2NoteLbl);
        end

        % Callback function: T2ExportPngPushed
        function T2ExportPngPushed(app, event)
            exportAxesPng(app, app.T2Axes, 'tab2_noi_suy.png', app.T2NoteLbl);
        end

        % Callback function: T2ExportCsvPushed
        function T2ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T2Table, 'tab2_noi_suy.csv', app.T2NoteLbl);
        end

        % Callback function: T2CopyPushed
        function T2CopyPushed(app, event)
            copySummaryText(app, 't2', app.T2NoteLbl);
        end

        % Callback function: T3PresetChanged
        function T3PresetChanged(app, event)
            switch app.T3PresetDD.Value
                case 'Lab6 Bài 2: Hàm mũ a·x^b'
                    app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};
                    app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};
                    app.T3XqEdit.Value = 9;
                    app.T3MethodDD.Value = 'Hàm mũ (y = a·x^b)';
                    app.T3DegEdit.Value = 2;
                    msg = 'Lab6 Bài 2: bộ dữ liệu hàm mũ a·x^b.';
                case 'Lab6 Bài 1: Hồi quy tuyến tính'
                    app.T3XEdit.Value = {'1, 2, 3, 4, 5, 6, 7'};
                    app.T3YEdit.Value = {'0.5, 2.5, 2.0, 4.0, 3.5, 6.0, 5.5'};
                    app.T3XqEdit.Value = 4.5;
                    app.T3MethodDD.Value = 'Tuyến tính (y = a₀ + a₁x)';
                    app.T3DegEdit.Value = 2;
                    msg = 'Lab6 Bài 1: hồi quy tuyến tính.';
                case 'Tăng trưởng: Hàm mũ e (a·e^(bx))'
                    app.T3XEdit.Value = {'0, 1, 2, 3, 4, 5'};
                    app.T3YEdit.Value = {'3.2, 5.02, 7.87, 12.34, 19.36, 30.36'};
                    app.T3XqEdit.Value = 2.5;
                    app.T3MethodDD.Value = 'Hàm mũ e (y = a·e^(bx))';
                    app.T3DegEdit.Value = 2;
                    msg = 'Dữ liệu tăng trưởng hàm mũ cơ số e.';
                case 'Bão hòa Michaelis-Menten'
                    app.T3XEdit.Value = {'1, 2, 3, 5, 8, 12'};
                    app.T3YEdit.Value = {'2.86, 4.44, 5.45, 6.67, 7.62, 8.28'};
                    app.T3XqEdit.Value = 6;
                    app.T3MethodDD.Value = 'Bão hòa (y = ax/(b+x))';
                    app.T3DegEdit.Value = 2;
                    msg = 'Mô hình bão hòa Michaelis-Menten y = ax/(b+x).';
                case 'Parabol bậc 2 (có x âm)'
                    app.T3XEdit.Value = {'-3, -2, -1, 0, 1, 2, 3'};
                    app.T3YEdit.Value = {'16.1, 6.9, 1.8, 0.9, 4.1, 10.8, 22.2'};
                    app.T3XqEdit.Value = 1.5;
                    app.T3MethodDD.Value = 'Đa thức bậc m';
                    app.T3DegEdit.Value = 2;
                    msg = 'Dữ liệu parabol có x âm (chỉ Tuyến tính & Đa thức bậc m khả dụng).';
                case 'Logarit: y = a + b·ln(x)'
                    app.T3XEdit.Value = {'1, 2, 4, 8, 16, 32'};
                    app.T3YEdit.Value = {'2.0, 4.08, 6.16, 8.24, 10.32, 12.40'};
                    app.T3XqEdit.Value = 10;
                    app.T3MethodDD.Value = 'Logarit (y = a + b·ln(x))';
                    app.T3DegEdit.Value = 2;
                    msg = 'Dữ liệu logarit y = 2 + 3·ln(x).';
                otherwise
                    app.T3XEdit.Value = {'2020, 2021, 2022, 2023, 2024, 2025'};
                    app.T3YEdit.Value = {'10.2, 13.5, 19.1, 27.4, 38.0, 51.3'};
                    app.T3XqEdit.Value = 2026;
                    app.T3MethodDD.Value = 'Đa thức bậc m';
                    app.T3DegEdit.Value = 2;
                    msg = 'Chuỗi năm 2020-2025: kiểm chứng hồi quy đa thức chuẩn hóa u=(x-μ)/σ + QR chống tràn số.';
            end
            setNote(app, app.T3NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T3CalcPushed
        function T3CalcPushed(app, event)
            try
                x = parseNumericVector(joinText(app, app.T3XEdit.Value), 'x');
                y = parseNumericVector(joinText(app, app.T3YEdit.Value), 'y');
                xq = app.T3XqEdit.Value;
                modelName = app.T3MethodDD.Value;
                n = numel(x);
                nParams = 2;

                switch modelName
                    case 'Tuyến tính (y = a₀ + a₁x)'
                        [~, ~, ~, info] = HoiQuyTuyenTinh(x, y);
                    case 'Hàm mũ (y = a·x^b)'
                        [~, ~, ~, info] = HoiQuyHamMu(x, y);
                    case 'Hàm mũ e (y = a·e^(bx))'
                        [~, ~, ~, info] = HoiQuyMuE(x, y);
                    case 'Logarit (y = a + b·ln(x))'
                        [~, ~, ~, info] = HoiQuyLogarit(x, y);
                    case 'Bão hòa (y = ax/(b+x))'
                        [~, ~, ~, info] = HoiQuyBaoHoa(x, y);
                    case 'Đa thức bậc m'
                        polyDeg = round(app.T3DegEdit.Value);
                        nParams = polyDeg + 1;
                        [~, ~, ~, info] = HoiQuyDaThuc(x, y, polyDeg);
                end

                if isfield(info, 'r2Adj')
                    r2AdjVal = info.r2Adj;
                elseif n > nParams && isfinite(info.r2Original)
                    r2AdjVal = 1 - (1 - info.r2Original) * (n - 1) / (n - nParams);
                else
                    r2AdjVal = NaN;
                end

                yPred = info.predictFcn(xq);
                predOk = isfinite(yPred) && isreal(yPred);
                app.T3EqArea.Value = {info.eqStr, ...
                    sprintf('R² gốc = %.6f | R² hiệu chỉnh = %s | R² tuyến tính = %.6f', ...
                    info.r2Original, fmtFinite(app, r2AdjVal, '%.6f', 'N/A'), info.r2Linear)};
                if predOk
                    app.T3KpiPredVal.Text = sprintf('%.6f', yPred);
                else
                    app.T3KpiPredVal.Text = 'Ngoài miền XĐ';
                end
                app.T3KpiR2Val.Text   = sprintf('%.5f / %s', info.r2Original, fmtFinite(app, r2AdjVal, '%.5f', 'N/A'));
                app.T3KpiRmseVal.Text = sprintf('%.5g', info.rmse);

                hasWarn = (isfield(info, 'hasPoleInRange') && info.hasPoleInRange) || ...
                          (isfield(info, 'warningMsg') && ~isempty(info.warningMsg));
                if hasWarn
                    setNote(app, app.T3NoteLbl, info.warningMsg, 'warn');
                elseif ~predOk
                    setNote(app, app.T3NoteLbl, sprintf('Hồi quy %s xong, nhưng điểm dự đoán x = %.5g nằm ngoài miền xác định.', info.modelName, xq), 'warn');
                else
                    setNote(app, app.T3NoteLbl, sprintf('Hồi quy %s thành công (R² = %.5f, RMSE = %.5g, ŷ(%.5g) = %.6g).', info.modelName, info.r2Original, info.rmse, xq, yPred), 'ok');
                end

                yFit = info.predictFcn(x);
                tblCell = cell(n, 5);
                for k = 1:n
                    tblCell{k, 1} = sprintf('%d', k);
                    tblCell{k, 2} = sprintf('%.5g', x(k));
                    tblCell{k, 3} = sprintf('%.5g', y(k));
                    tblCell{k, 4} = sprintf('%.5g', yFit(k));
                    tblCell{k, 5} = sprintf('%.3e', y(k) - yFit(k));
                end
                app.T3Table = setTableSchema(app, app.T3Table, tblCell, ...
                    {'STT', 'x_i', 'y_i thực tế', 'ŷ_i mô hình', 'Phần dư e_i'}, ...
                    {48, '1x', '1x', '1x', '1x'});

                ax = app.T3Axes;
                cla(ax, 'reset');
                hold(ax, 'on');
                xLo = min([x(:); xq]);
                xHi = max([x(:); xq]);
                if any(strcmp(info.key, {'hammu', 'logarit'}))
                    xLo = max(xLo, max(1e-3, 0.5 * min(x)));
                end
                xFine = linspace(xLo, xHi, 300);
                yFine = safePlotCurve(app, info.predictFcn, xFine, y);

                plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Dữ liệu thực nghiệm');
                plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.2, 'DisplayName', info.eqStr);
                if predOk
                    plot(ax, xq, yPred, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 11, ...
                        'DisplayName', sprintf('Dự đoán ŷ(%.5g) = %.5g', xq, yPred));
                end
                hold(ax, 'off');
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Hồi quy %s (R² = %.5f)', info.modelName, info.r2Original), 'x', 'y');
                app.LastSummary.t3 = sprintf('[Hồi quy - %s] %s | R² gốc = %.6f, R²_adj = %s, RMSE = %.5g, ŷ(%.5g) = %s', ...
                    info.modelName, info.eqStr, info.r2Original, fmtFinite(app, r2AdjVal, '%.6f', 'N/A'), info.rmse, xq, app.T3KpiPredVal.Text);
            catch ME
                showErr(app, 'Lỗi hồi quy', ME.message, app.T3NoteLbl);
            end
        end

        % Callback function: T3ComparePushed
        function T3ComparePushed(app, event)
            try
                x = parseNumericVector(joinText(app, app.T3XEdit.Value), 'x');
                y = parseNumericVector(joinText(app, app.T3YEdit.Value), 'y');
                xq = app.T3XqEdit.Value;
                polyDeg = round(app.T3DegEdit.Value);

                [res, best] = SoSanhHoiQuy(x, y, polyDeg);
                if isempty(best)
                    error('PPT:NoValidRegression', 'Không có mô hình hồi quy nào khả dụng cho bộ dữ liệu này.');
                end

                yPredBest = best.predictFcn(xq);
                predOk = isfinite(yPredBest) && isreal(yPredBest);
                app.T3EqArea.Value = {['Tốt nhất (#1): ' best.name], best.eqStr};
                if predOk
                    app.T3KpiPredVal.Text = sprintf('%.6f', yPredBest);
                else
                    app.T3KpiPredVal.Text = 'Ngoài miền XĐ';
                end
                app.T3KpiR2Val.Text   = sprintf('%.5f / %s', best.r2Original, fmtFinite(app, best.r2Adj, '%.5f', 'N/A'));
                app.T3KpiRmseVal.Text = sprintf('%.5g', best.rmse);

                if (isfield(best, 'hasPoleInRange') && best.hasPoleInRange) || (isfield(best, 'warningMsg') && ~isempty(best.warningMsg))
                    setNote(app, app.T3NoteLbl, [sprintf('Mô hình #1: %s (R² = %.5f). ', best.name, best.r2Original) best.warningMsg], 'warn');
                else
                    setNote(app, app.T3NoteLbl, sprintf('Xếp hạng 6 mô hình: #1 %s (R² = %.5f, R²_adj = %s, RMSE = %.4g).', ...
                        best.name, best.r2Original, fmtFinite(app, best.r2Adj, '%.5f', 'N/A'), best.rmse), 'ok');
                end

                nM = numel(res);
                tblCell = cell(nM, 7);
                for k = 1:nM
                    if res(k).valid
                        tblCell{k, 1} = sprintf('#%d', k);
                        tblCell{k, 2} = res(k).name;
                        tblCell{k, 3} = res(k).eqStr;
                        tblCell{k, 4} = sprintf('%.5f', res(k).r2Original);
                        tblCell{k, 5} = fmtFinite(app, res(k).r2Adj, '%.5f', 'N/A');
                        tblCell{k, 6} = sprintf('%.5f', res(k).r2Linear);
                        tblCell{k, 7} = sprintf('%.4g', res(k).rmse);
                    else
                        tblCell{k, 1} = '—';
                        tblCell{k, 2} = res(k).name;
                        tblCell{k, 3} = 'Không thỏa miền xác định';
                        tblCell{k, 4} = '—';
                        tblCell{k, 5} = '—';
                        tblCell{k, 6} = '—';
                        tblCell{k, 7} = '—';
                    end
                end
                ax = app.T3Axes;
                cla(ax, 'reset');
                hold(ax, 'on');
                plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Dữ liệu thực nghiệm');
                colors = [ ...
                    0.114 0.306 0.847; ...
                    0.020 0.588 0.412; ...
                    0.851 0.467 0.024; ...
                    0.486 0.227 0.929; ...
                    0.031 0.569 0.698; ...
                    0.863 0.149 0.149];
                xLo = min(x); xHi = max(x);
                xFine = linspace(xLo, xHi, 250);
                for k = 1:nM
                    if res(k).valid
                        yF = safePlotCurve(app, res(k).predictFcn, xFine, y);
                        lw = 1.4;
                        if k == 1
                            lw = 2.5;
                        end
                        cIdx = mod(k - 1, size(colors, 1)) + 1;
                        plot(ax, xFine, yF, '-', 'Color', colors(cIdx, :), 'LineWidth', lw, ...
                            'DisplayName', sprintf('#%d %s (R²=%.4f)', k, res(k).name, res(k).r2Original));
                    end
                end
                hold(ax, 'off');
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.0, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('So sánh 6 mô hình hồi quy (gồm Đa thức bậc %d)', polyDeg), 'x', 'y');
                app.T3Table = setTableSchema(app, app.T3Table, tblCell, ...
                    {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² h.chỉnh', 'R² t.tính', 'RMSE'}, ...
                    {50, 124, '1x', 66, 78, 74, 62});
                app.LastSummary.t3 = sprintf('[So sánh 6 mô hình hồi quy] #1 %s | %s | R² gốc = %.6f, R²_adj = %s, RMSE = %.5g', ...
                    best.name, best.eqStr, best.r2Original, fmtFinite(app, best.r2Adj, '%.6f', 'N/A'), best.rmse);
            catch ME
                showErr(app, 'Lỗi so sánh 6 mô hình', ME.message, app.T3NoteLbl);
            end
        end

        % Callback function: T3ImportPushed
        function T3ImportPushed(app, event)
            importXYFromFile(app, app.T3XEdit, app.T3YEdit, app.T3NoteLbl);
        end

        % Callback function: T3ClearPushed
        function T3ClearPushed(app, event)
            app.T3KpiPredVal.Text = '—';
            app.T3KpiR2Val.Text   = '—';
            app.T3KpiRmseVal.Text = '—';
            app.T3EqArea.Value    = {'Chưa chạy mô hình hồi quy.'};
            app.T3Table.Data = {};
            app.LastSummary.t3 = '';
            cla(app.T3Axes, 'reset');
            styleAxes(app, app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');
            setNote(app, app.T3NoteLbl, 'Đã xóa kết quả Tab 3.', 'normal');
        end

        % Callback function: T3ExportHtmlPushed
        function T3ExportHtmlPushed(app, event)
            meta = struct( ...
                'title', 'Báo cáo kết quả - Hồi quy thực nghiệm', ...
                'tabName', '3. Hồi quy', ...
                'methodName', char(app.T3MethodDD.Value), ...
                'inputs', {{ ...
                    'Mảng x', joinText(app, app.T3XEdit.Value); ...
                    'Mảng y', joinText(app, app.T3YEdit.Value); ...
                    'Điểm dự đoán x', sprintf('%.8g', app.T3XqEdit.Value); ...
                    'Mô hình / Bậc đa thức', sprintf('%s (m = %d)', char(app.T3MethodDD.Value), round(app.T3DegEdit.Value))}}, ...
                'kpis', {{ ...
                    char(app.T3KpiPredTitle.Text), char(app.T3KpiPredVal.Text); ...
                    char(app.T3KpiR2Title.Text),   char(app.T3KpiR2Val.Text); ...
                    char(app.T3KpiRmseTitle.Text), char(app.T3KpiRmseVal.Text)}});
            exportTabHtml(app, app.T3Axes, app.T3Table, 'baocao_tab3_hoi_quy.html', meta, app.T3NoteLbl);
        end

        % Callback function: T3ExportPngPushed
        function T3ExportPngPushed(app, event)
            exportAxesPng(app, app.T3Axes, 'tab3_hoi_quy.png', app.T3NoteLbl);
        end

        % Callback function: T3ExportCsvPushed
        function T3ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T3Table, 'tab3_hoi_quy.csv', app.T3NoteLbl);
        end

        % Callback function: T3CopyPushed
        function T3CopyPushed(app, event)
            copySummaryText(app, 't3', app.T3NoteLbl);
        end

        % Callback function: T4PresetChanged
        function T4PresetChanged(app, event)
            switch app.T4PresetDD.Value
                case 'Hàm số: e^x tại x₀ = 1'
                    app.T4ModeDD.Value = 'Hàm số f(x)';
                    app.T4FxEdit.Value = 'exp(x)';
                    app.T4X0Edit.Value = 1.0;
                    app.T4HEdit.Value = 0.05;
                    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                    msg = 'Hàm số f(x) = e^x tại x₀ = 1, h = 0.05 (Trung tâm O(h²)).';
                case 'Dữ liệu (x,y): sin(x) tại x₀ = 0.5'
                    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                    app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};
                    app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};
                    app.T4X0Edit.Value = 0.5;
                    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                    msg = 'Dữ liệu (x, y): bảng sin(x) tại x₀ = 0.5 (tự suy bước h = 0.1).';
                case 'Lagrange lưới không đều (x₀ = 0.85)'
                    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                    app.T4XEdit.Value = {'0, 0.3, 1.1, 2.5'};
                    app.T4YEdit.Value = {'-1, 0.401, 6.073, 45.875'};
                    app.T4X0Edit.Value = 0.85;
                    app.T4MethodDD.Value = 'Đạo hàm nội suy Lagrange';
                    msg = 'Đạo hàm nội suy Lagrange trên lưới không đều tại điểm ngoài mốc x₀ = 0.85.';
                case 'Ngoại suy Richardson: sin(x)*e^(0.3x)'
                    app.T4ModeDD.Value = 'Hàm số f(x)';
                    app.T4FxEdit.Value = 'sin(x) * exp(0.3*x)';
                    app.T4X0Edit.Value = 1.2;
                    app.T4HEdit.Value = 0.2;
                    app.T4MethodDD.Value = 'Ngoại suy Richardson';
                    msg = 'Ngoại suy Richardson khử sai số từ bước thô h = 0.2 xuống độ chính xác ~1e-12.';
                otherwise
                    app.T4ModeDD.Value = 'Hàm số f(x)';
                    app.T4FxEdit.Value = 'x^4 - 2*x^2';
                    app.T4X0Edit.Value = 1.0;
                    app.T4HEdit.Value = 0.05;
                    app.T4MethodDD.Value = 'Đạo hàm cấp 2 (Trung tâm)';
                    updateT4Controls(app);
                    app.T4OrderDD.Value = 'O(h⁴)';
                    msg = 'Đạo hàm cấp 2 của x⁴ - 2x² tại x₀ = 1 (giá trị đúng f''''(1) = 8, bậc O(h⁴) đạt chính xác tuyệt đối).';
            end
            updateT4Controls(app);
            setNote(app, app.T4NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T4ModeChanged
        function T4ModeChanged(app, event)
            if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)') && strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange')
                app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Đạo hàm nội suy Lagrange chỉ dùng cho dữ liệu (x, y)).', 'normal');
            elseif strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)') && strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson')
                app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Ngoại suy Richardson yêu cầu chế độ Hàm số f(x)).', 'normal');
            end
            updateT4Controls(app);
        end

        % Callback function: T4MethodChanged
        function T4MethodChanged(app, event)
            if strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange') && strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
                app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Dữ liệu (x, y) cho Đạo hàm nội suy Lagrange.', 'normal');
            elseif strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson') && strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)')
                app.T4ModeDD.Value = 'Hàm số f(x)';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Hàm số f(x) cho Ngoại suy Richardson.', 'normal');
            end
            updateT4Controls(app);
        end

        % Callback function: T4XChanged
        function T4XChanged(app, event)
            updateT4Controls(app);
        end

        % Callback function: T4CalcPushed
        function T4CalcPushed(app, event)
            try
                isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
                x0 = app.T4X0Edit.Value;
                methodUi = app.T4MethodDD.Value;
                orderUi = app.T4OrderDD.Value;

                if strcmp(orderUi, 'O(h)')
                    orderKey = 'Oh';
                elseif strcmp(orderUi, 'O(h⁴)')
                    orderKey = 'Oh4';
                else
                    orderKey = 'Oh2';
                end

                isSecond = startsWith(methodUi, 'Đạo hàm cấp 2');
                isRich = strcmp(methodUi, 'Ngoại suy Richardson');
                isLag = strcmp(methodUi, 'Đạo hàm nội suy Lagrange');

                switch methodUi
                    case {'Xấp xỉ tiến', 'Đạo hàm cấp 2 (Tiến)'}
                        mKey = 'tien';
                    case {'Xấp xỉ lùi', 'Đạo hàm cấp 2 (Lùi)'}
                        mKey = 'lui';
                    case {'Xấp xỉ trung tâm', 'Đạo hàm cấp 2 (Trung tâm)'}
                        mKey = 'trungtam';
                        if ~isSecond
                            orderKey = 'Oh2';
                        end
                    case 'Đạo hàm nội suy Lagrange'
                        mKey = 'lagrange';
                    otherwise
                        mKey = 'richardson';
                end

                if isSecond
                    app.T4KpiDyTitle.Text = 'Đạo hàm cấp 2 f''''(x₀)';
                    derivSym = 'f''''';
                else
                    app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';
                    derivSym = 'f''';
                end

                Rtbl = [];
                if isFunc && ~isLag
                    fxStr = strtrim(app.T4FxEdit.Value);
                    [fx, ~] = parseFunctionInput(fxStr);
                    h = app.T4HEdit.Value;

                    if isRich
                        [dy, Rtbl, info] = DaoHamRichardson(fxStr, x0, h, 5, 1e-10);
                    elseif isSecond
                        [dy, info] = DaoHamCap2(fxStr, x0, h, mKey, orderKey);
                    else
                        [dy, info] = DaoHamHamSo(fxStr, x0, h, mKey, orderKey);
                    end

                    app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
                    app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
                    app.T4KpiExactVal.Text = fmtFinite(app, info.exactDy, '%.8f', 'N/A');
                    app.T4KpiErrVal.Text   = fmtErrPair(app, info.absErr, info.relErrPct);
                    app.T4FormulaArea.Value = {info.formulaStr, sprintf('Bậc: %s | h = %.5g | Tham chiếu: %s', info.orderLabel, info.h, info.exactSource)};

                    if isRich && ~isempty(Rtbl)
                        nL = size(Rtbl, 1);
                        rCols = cell(1, nL + 2);
                        rCols{1} = 'Tầng k';
                        rCols{2} = 'Bước h_k';
                        for j = 1:nL
                            rCols{j + 2} = sprintf('D(k,%d) O(h^%d)', j, 2 * j);
                        end
                        rData = cell(nL, nL + 2);
                        for r = 1:nL
                            rData{r, 1} = sprintf('%d', r);
                            rData{r, 2} = sprintf('%.5g', h / (2 ^ (r - 1)));
                            for j = 1:nL
                                if isfinite(Rtbl(r, j))
                                    rData{r, j + 2} = sprintf('%.10f', Rtbl(r, j));
                                else
                                    rData{r, j + 2} = '';
                                end
                            end
                        end
                        app.T4Table = setTableSchema(app, app.T4Table, rData, rCols, [{54, 78}, repmat({'1x'}, 1, nL)]);
                    else
                        app.T4Table = setTableSchema(app, app.T4Table, { ...
                            info.methodLabel, info.orderLabel, sprintf('%.10f', dy), ...
                            fmtFinite(app, info.absErr, '%.2e', '—'), info.formulaStr}, ...
                            {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Công thức / Ghi chú'}, ...
                            {152, 76, 114, 92, '1x'});
                    end

                    ax = app.T4Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    span = max(8 * h, 1.0);
                    xPlot = linspace(x0 - span, x0 + span, 300);
                    yPlot = safePlotCurve(app, fx, xPlot);
                    xLoc = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
                    plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
                    if isSecond
                        slope1 = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
                        if ~isfinite(slope1) || ~isreal(slope1), slope1 = 0; end
                        yOsc = info.y0 + slope1 .* (xLoc - x0) + 0.5 * dy .* ((xLoc - x0) .^ 2);
                        plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Parabol mật tiếp (f''''=%.5g)', dy));
                    else
                        yTan = info.y0 + dy .* (xLoc - x0);
                        plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến (f''=%.5g)', dy));
                    end
                    plot(ax, x0, info.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('(x₀, y₀) = (%.4g, %.4g)', x0, info.y0));
                else
                    x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
                    y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
                    if isLag
                        [dy, info] = DaoHamNoiSuyLagrange(x, y, x0);
                    elseif isSecond
                        [dy, info] = DaoHamCap2(x, y, x0, mKey, orderKey);
                    else
                        [dy, info] = DaoHamDuLieu(x, y, x0, mKey, orderKey);
                    end
                    app.T4HEdit.Value = info.h;
                    app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
                    app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
                    app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
                    app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', info.h, info.orderLabel);
                    app.T4FormulaArea.Value = {info.formulaStr, sprintf('Chế độ: %s | %s', info.mode, info.orderLabel)};

                    app.T4Table = setTableSchema(app, app.T4Table, { ...
                        info.methodLabel, info.orderLabel, sprintf('%.10f', dy), '—', info.formulaStr}, ...
                        {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Công thức / Ghi chú'}, ...
                        {152, 76, 114, 92, '1x'});

                    ax = app.T4Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    [xs, perm] = sort(x); ys = y(perm);
                    span = max(0.28 * (xs(end) - xs(1)), 0.3);
                    xLoc = linspace(x0 - span, x0 + span, 80);
                    if isLag
                        xFine = linspace(min([xs(:); x0]), max([xs(:); x0]), 250);
                        plot(ax, xFine, polyval(info.coeffs, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'Đa thức nội suy Lagrange P(x)');
                        plot(ax, xs, ys, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x, y)');
                    else
                        plot(ax, xs, ys, '-o', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.961 0.620 0.043], 'LineWidth', 1.6, 'MarkerSize', 6, 'DisplayName', 'Dữ liệu (x, y)');
                    end
                    if isSecond
                        [~, iNear] = min(abs(xs - x0));
                        if iNear > 1 && iNear < numel(xs)
                            slope1 = (ys(iNear + 1) - ys(iNear - 1)) / (xs(iNear + 1) - xs(iNear - 1));
                        elseif iNear == 1
                            slope1 = (ys(2) - ys(1)) / (xs(2) - xs(1));
                        else
                            slope1 = (ys(end) - ys(end - 1)) / (xs(end) - xs(end - 1));
                        end
                        yOsc = info.y0 + slope1 .* (xLoc - x0) + 0.5 * dy .* ((xLoc - x0) .^ 2);
                        plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Parabol mật tiếp (f''''=%.5g)', dy));
                    else
                        yTan = info.y0 + dy .* (xLoc - x0);
                        plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Tiếp tuyến tại x₀ (f''=%.5g)', dy));
                    end
                    plot(ax, x0, info.y0, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('Điểm tính x₀ = %.4g', x0));
                end

                hold(ax, 'off');
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Đạo hàm số - %s (%s)', info.methodLabel, info.orderLabel), 'x', 'y');
                noteTxt = sprintf('Hoàn tất: %s(%.5g) ≈ %.8f (%s, %s).', derivSym, x0, dy, info.methodLabel, info.orderLabel);
                noteMode = 'ok';
                if isfield(info, 'note') && ~isempty(info.note)
                    noteTxt = [noteTxt ' ' info.note];
                end
                if isfield(info, 'warningMsg') && ~isempty(info.warningMsg)
                    noteTxt = [noteTxt ' ' info.warningMsg];
                    noteMode = 'warn';
                end
                setNote(app, app.T4NoteLbl, noteTxt, noteMode);
                app.LastSummary.t4 = sprintf('[%s - %s] %s(%.5g) = %.10f (tham chiếu: %s, sai số: %s)', ...
                    info.methodLabel, info.orderLabel, derivSym, x0, dy, app.T4KpiExactVal.Text, app.T4KpiErrVal.Text);
            catch ME
                showErr(app, 'Lỗi tính đạo hàm', ME.message, app.T4NoteLbl);
            end
        end

        % Callback function: T4ComparePushed
        function T4ComparePushed(app, event)
            try
                isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
                x0 = app.T4X0Edit.Value;
                isSecond = startsWith(app.T4MethodDD.Value, 'Đạo hàm cấp 2');

                if isSecond
                    app.T4KpiDyTitle.Text = 'Đạo hàm cấp 2 f''''(x₀)';
                    derivSym = 'f''''';
                    if isFunc
                        fxStr = strtrim(app.T4FxEdit.Value);
                        [fx, ~] = parseFunctionInput(fxStr);
                        h = app.T4HEdit.Value;
                        specs = { ...
                            'Cấp 2 Tiến',      'O(h)',  @() DaoHamCap2(fxStr, x0, h, 'tien', 'Oh'); ...
                            'Cấp 2 Tiến',      'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'tien', 'Oh2'); ...
                            'Cấp 2 Lùi',       'O(h)',  @() DaoHamCap2(fxStr, x0, h, 'lui', 'Oh'); ...
                            'Cấp 2 Lùi',       'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'lui', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'trungtam', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h⁴)', @() DaoHamCap2(fxStr, x0, h, 'trungtam', 'Oh4')};
                    else
                        x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
                        y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
                        fx = [];
                        specs = { ...
                            'Cấp 2 Tiến',      'O(h)',  @() DaoHamCap2(x, y, x0, 'tien', 'Oh'); ...
                            'Cấp 2 Tiến',      'O(h²)', @() DaoHamCap2(x, y, x0, 'tien', 'Oh2'); ...
                            'Cấp 2 Lùi',       'O(h)',  @() DaoHamCap2(x, y, x0, 'lui', 'Oh'); ...
                            'Cấp 2 Lùi',       'O(h²)', @() DaoHamCap2(x, y, x0, 'lui', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h²)', @() DaoHamCap2(x, y, x0, 'trungtam', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h⁴)', @() DaoHamCap2(x, y, x0, 'trungtam', 'Oh4')};
                    end
                else
                    app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';
                    derivSym = 'f''';
                    if isFunc
                        fxStr = strtrim(app.T4FxEdit.Value);
                        [fx, ~] = parseFunctionInput(fxStr);
                        h = app.T4HEdit.Value;
                        specs = { ...
                            'Xấp xỉ tiến',          'O(h)',   @() DaoHamHamSo(fxStr, x0, h, 'tien', 'Oh'); ...
                            'Xấp xỉ tiến',          'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'tien', 'Oh2'); ...
                            'Xấp xỉ lùi',           'O(h)',   @() DaoHamHamSo(fxStr, x0, h, 'lui', 'Oh'); ...
                            'Xấp xỉ lùi',           'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'lui', 'Oh2'); ...
                            'Xấp xỉ trung tâm',     'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'trungtam', 'Oh2'); ...
                            'Ngoại suy Richardson', 'O(h^2k)', @() evalRichardson2Out(app, fxStr, x0, h)};
                    else
                        x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
                        y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
                        fx = [];
                        specs = { ...
                            'Xấp xỉ tiến',             'O(h)',    @() DaoHamDuLieu(x, y, x0, 'tien', 'Oh'); ...
                            'Xấp xỉ tiến',             'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'tien', 'Oh2'); ...
                            'Xấp xỉ lùi',              'O(h)',    @() DaoHamDuLieu(x, y, x0, 'lui', 'Oh'); ...
                            'Xấp xỉ lùi',              'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'lui', 'Oh2'); ...
                            'Xấp xỉ trung tâm',        'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'trungtam', 'Oh2'); ...
                            'Đạo hàm nội suy Lagrange', 'Đa thức', @() DaoHamNoiSuyLagrange(x, y, x0)};
                    end
                end

                nS = size(specs, 1);
                tblCell = cell(nS, 5);
                bestInfo = [];
                bestDy = NaN;
                bestErr = inf;
                firstInfo = [];
                firstDy = NaN;

                for k = 1:nS
                    tblCell{k, 1} = specs{k, 1};
                    tblCell{k, 2} = specs{k, 2};
                    try
                        [dk, infK] = specs{k, 3}();
                        tblCell{k, 2} = infK.orderLabel;
                        tblCell{k, 3} = sprintf('%.10f', dk);
                        tblCell{k, 4} = fmtFinite(app, infK.absErr, '%.2e', '—');
                        if isfield(infK, 'note') && ~isempty(infK.note)
                            tblCell{k, 5} = infK.note;
                        else
                            tblCell{k, 5} = infK.formulaStr;
                        end
                        if isempty(firstInfo)
                            firstInfo = infK;
                            firstDy = dk;
                        end
                        if isfinite(infK.absErr) && infK.absErr < bestErr
                            bestErr = infK.absErr;
                            bestInfo = infK;
                            bestDy = dk;
                        end
                    catch MEk
                        tblCell{k, 3} = 'Không áp dụng';
                        tblCell{k, 4} = '—';
                        tblCell{k, 5} = MEk.message;
                    end
                end

                app.T4Table = setTableSchema(app, app.T4Table, tblCell, ...
                    {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Ghi chú'}, ...
                    {152, 76, 114, 92, '1x'});

                if isempty(bestInfo)
                    bestInfo = firstInfo;
                    bestDy = firstDy;
                end
                if isempty(bestInfo)
                    error('PPT:NoValidDeriv', 'Không có công thức đạo hàm nào áp dụng được tại x₀ đã nhập.');
                end

                app.T4KpiDyVal.Text = sprintf('%.8f', bestDy);
                app.T4FormulaArea.Value = {['Chính xác nhất: ' bestInfo.methodLabel ' (' bestInfo.orderLabel ')'], bestInfo.formulaStr};
                if isFunc
                    app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
                    app.T4KpiExactVal.Text = fmtFinite(app, bestInfo.exactDy, '%.8f', 'N/A');
                    app.T4KpiErrVal.Text   = fmtErrPair(app, bestInfo.absErr, bestInfo.relErrPct);
                    setNote(app, app.T4NoteLbl, sprintf('So sánh hoàn tất: %s (%s) đạt sai số nhỏ nhất %.2e.', ...
                        bestInfo.methodLabel, bestInfo.orderLabel, bestInfo.absErr), 'ok');

                    ax = app.T4Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    span = max(8 * h, 1.0);
                    xPlot = linspace(x0 - span, x0 + span, 300);
                    yPlot = safePlotCurve(app, fx, xPlot);
                    xLoc = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
                    plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
                    if isSecond
                        slope1 = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
                        if ~isfinite(slope1) || ~isreal(slope1), slope1 = 0; end
                        yOsc = bestInfo.y0 + slope1 .* (xLoc - x0) + 0.5 * bestDy .* ((xLoc - x0) .^ 2);
                        plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Parabol mật tiếp (%s)', bestInfo.orderLabel));
                    else
                        yTan = bestInfo.y0 + bestDy .* (xLoc - x0);
                        plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến tối ưu (%s)', bestInfo.methodLabel));
                    end
                    plot(ax, x0, bestInfo.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('x₀ = %.4g', x0));
                    hold(ax, 'off');
                    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                    styleAxes(app, ax, sprintf('So sánh đạo hàm - Tối ưu: %s (%s)', bestInfo.methodLabel, bestInfo.orderLabel), 'x', 'y');
                else
                    app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
                    app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
                    app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', bestInfo.h, bestInfo.orderLabel);
                    setNote(app, app.T4NoteLbl, sprintf('Đã đối chiếu các công thức đạo hàm cho dữ liệu (x, y) tại x₀ = %.5g.', x0), 'ok');
                end
                app.LastSummary.t4 = sprintf('[So sánh đạo hàm] %s(%.5g) tối ưu = %.10f (%s, %s)', ...
                    derivSym, x0, bestDy, bestInfo.methodLabel, bestInfo.orderLabel);
            catch ME
                showErr(app, 'Lỗi so sánh đạo hàm', ME.message, app.T4NoteLbl);
            end
        end

        % Callback function: T4ImportPushed
        function T4ImportPushed(app, event)
            if importXYFromFile(app, app.T4XEdit, app.T4YEdit, app.T4NoteLbl)
                app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                if strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson')
                    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                end
                updateT4Controls(app);
            end
        end

        % Callback function: T4ClearPushed
        function T4ClearPushed(app, event)
            app.T4KpiDyTitle.Text  = 'Đạo hàm gần đúng f''(x₀)';
            app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
            app.T4KpiDyVal.Text    = '—';
            app.T4KpiExactVal.Text = '—';
            app.T4KpiErrVal.Text   = '—';
            app.T4FormulaArea.Value = {'Chưa tính đạo hàm.'};
            app.T4Table.Data = {};
            app.LastSummary.t4 = '';
            cla(app.T4Axes, 'reset');
            styleAxes(app, app.T4Axes, 'Đồ thị hàm số và tiếp tuyến / độ cong tại x₀', 'x', 'y');
            setNote(app, app.T4NoteLbl, 'Đã xóa kết quả Tab 4.', 'normal');
        end

        % Callback function: T4ExportHtmlPushed
        function T4ExportHtmlPushed(app, event)
            if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
                srcVal = char(app.T4FxEdit.Value);
            else
                srcVal = ['x = ' joinText(app, app.T4XEdit.Value) '; y = ' joinText(app, app.T4YEdit.Value)];
            end
            meta = struct( ...
                'title', 'Báo cáo kết quả - Đạo hàm số cấp 1, cấp 2 & Richardson', ...
                'tabName', '4. Đạo hàm', ...
                'methodName', sprintf('%s (%s)', char(app.T4MethodDD.Value), char(app.T4OrderDD.Value)), ...
                'inputs', {{ ...
                    'Chế độ nhập', char(app.T4ModeDD.Value); ...
                    'Hàm số / Dữ liệu', srcVal; ...
                    'Điểm tính x₀ & Bước h', sprintf('x₀ = %.8g, h = %.6g', app.T4X0Edit.Value, app.T4HEdit.Value); ...
                    'Phương pháp chọn', char(app.T4MethodDD.Value)}}, ...
                'kpis', {{ ...
                    char(app.T4KpiDyTitle.Text),    char(app.T4KpiDyVal.Text); ...
                    char(app.T4KpiExactTitle.Text), char(app.T4KpiExactVal.Text); ...
                    char(app.T4KpiErrTitle.Text),   char(app.T4KpiErrVal.Text)}});
            exportTabHtml(app, app.T4Axes, app.T4Table, 'baocao_tab4_dao_ham.html', meta, app.T4NoteLbl);
        end

        % Callback function: T4ExportPngPushed
        function T4ExportPngPushed(app, event)
            exportAxesPng(app, app.T4Axes, 'tab4_dao_ham.png', app.T4NoteLbl);
        end

        % Callback function: T4ExportCsvPushed
        function T4ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T4Table, 'tab4_dao_ham.csv', app.T4NoteLbl);
        end

        % Callback function: T4CopyPushed
        function T4CopyPushed(app, event)
            copySummaryText(app, 't4', app.T4NoteLbl);
        end

        % Callback function: T5PresetChanged
        function T5PresetChanged(app, event)
            switch app.T5PresetDD.Value
                case 'Lab7: x^3*sin(x) trên [0, 1] (N=12)'
                    app.T5ModeDD.Value = 'Hàm số f(x)';
                    app.T5FxEdit.Value = 'x^3 * sin(x)';
                    app.T5AEdit.Value = 0; app.T5BEdit.Value = 1; app.T5NEdit.Value = 12;
                    app.T5MethodDD.Value = 'Simpson 1/3';
                    app.T5GaussPtsDD.Value = '3 điểm';
                    msg = 'Lab7: tích phân x³·sin(x) trên [0, 1] với N = 12 (chia hết cho cả 2 và 3).';
                case 'Đa thức bậc 3 (N=7 lẻ, Simpson hỗn hợp)'
                    app.T5ModeDD.Value = 'Hàm số f(x)';
                    app.T5FxEdit.Value = '4*x^3 - 2*x^2 + 3*x + 1';
                    app.T5AEdit.Value = 0; app.T5BEdit.Value = 2; app.T5NEdit.Value = 7;
                    app.T5MethodDD.Value = 'Simpson hỗn hợp (1/3 + 3/8)';
                    msg = 'N = 7 lẻ: Simpson hỗn hợp (1/3 + 3/8) cho giá trị chính xác 56/3 ≈ 18.666667.';
                case 'Dữ liệu (x,y) lưới không đều'
                    app.T5ModeDD.Value = 'Dữ liệu (x, y)';
                    app.T5XEdit.Value = {'0, 0.5, 1.7, 3.1, 4.0'};
                    app.T5YEdit.Value = {'1, 2, 4.4, 7.2, 9'};
                    app.T5MethodDD.Value = 'Hình thang';
                    msg = 'Dữ liệu (x, y) lưới không đều: Hình thang (tự khóa cận a, b, N).';
                case 'Hàm âm: sin(x) - 1.5 trên [0, pi]'
                    app.T5ModeDD.Value = 'Hàm số f(x)';
                    app.T5FxEdit.Value = 'sin(x) - 1.5';
                    app.T5AEdit.Value = 0; app.T5BEdit.Value = pi; app.T5NEdit.Value = 12;
                    app.T5MethodDD.Value = 'Tích phân Romberg';
                    msg = 'Hàm nhận giá trị âm trên [0, π]: Romberg hội tụ nhanh tới 2 - 1.5π ≈ -2.712389.';
                otherwise
                    app.T5ModeDD.Value = 'Hàm số f(x)';
                    app.T5FxEdit.Value = 'x^9 - 3*x^5 + 2*x^2 + 1';
                    app.T5AEdit.Value = -1; app.T5BEdit.Value = 1; app.T5NEdit.Value = 1;
                    app.T5MethodDD.Value = 'Gauss-Legendre';
                    app.T5GaussPtsDD.Value = '5 điểm';
                    msg = 'Đa thức bậc 9 trên [-1, 1]: Gauss-Legendre 5 điểm (N=1) đạt chính xác tuyệt đối 10/3 ≈ 3.333333.';
            end
            updateT5Controls(app);
            setNote(app, app.T5NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T5ModeChanged
        function T5ModeChanged(app, event)
            if strcmp(app.T5ModeDD.Value, 'Dữ liệu (x, y)') && any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'}))
                app.T5MethodDD.Value = 'Hình thang';
                setNote(app, app.T5NoteLbl, 'Đã tự chuyển sang Hình thang (Romberg và Gauss-Legendre yêu cầu chế độ Hàm số f(x)).', 'normal');
            end
            updateT5Controls(app);
        end

        % Callback function: T5XChanged
        function T5XChanged(app, event)
            updateT5Controls(app);
        end

        % Callback function: T5MethodChanged
        function T5MethodChanged(app, event)
            if any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'})) && strcmp(app.T5ModeDD.Value, 'Dữ liệu (x, y)')
                app.T5ModeDD.Value = 'Hàm số f(x)';
                setNote(app, app.T5NoteLbl, sprintf('Đã tự chuyển sang chế độ Hàm số f(x) cho %s.', app.T5MethodDD.Value), 'normal');
            end
            updateT5Controls(app);
        end

        % Callback function: T5CalcPushed
        function T5CalcPushed(app, event)
            try
                isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
                method = app.T5MethodDD.Value;
                fxPlot = [];
                Rtbl = [];

                if isFunc
                    fxStr = strtrim(app.T5FxEdit.Value);
                    [fxPlot, ~] = parseFunctionInput(fxStr);
                    a = app.T5AEdit.Value;
                    b = app.T5BEdit.Value;
                    N = round(app.T5NEdit.Value);
                    switch method
                        case 'Hình thang'
                            [IVal, info] = TichPhanHinhThang(fxStr, a, b, N);
                        case 'Simpson 1/3'
                            [IVal, info] = TichPhanSimpson13(fxStr, a, b, N);
                        case 'Simpson 3/8'
                            [IVal, info] = TichPhanSimpson38(fxStr, a, b, N);
                        case 'Simpson hỗn hợp (1/3 + 3/8)'
                            [IVal, info] = TichPhanSimpsonHonHop(fxStr, a, b, N);
                        case 'Tích phân Romberg'
                            [IVal, Rtbl, info] = TichPhanRomberg(fxStr, a, b, 1e-10, 10);
                        case 'Gauss-Legendre'
                            nPts = sscanf(app.T5GaussPtsDD.Value, '%d');
                            [IVal, info] = TichPhanGaussLegendre(fxStr, a, b, nPts, N);
                    end
                else
                    x = parseNumericVector(joinText(app, app.T5XEdit.Value), 'x');
                    y = parseNumericVector(joinText(app, app.T5YEdit.Value), 'y');
                    switch method
                        case 'Hình thang'
                            [IVal, info] = TichPhanHinhThangXY(x, y);
                        case 'Simpson 1/3'
                            [IVal, info] = TichPhanSimpson13(x, y);
                        case 'Simpson 3/8'
                            [IVal, info] = TichPhanSimpson38(x, y);
                        case 'Simpson hỗn hợp (1/3 + 3/8)'
                            [IVal, info] = TichPhanSimpsonHonHop(x, y);
                    end
                    app.T5AEdit.Value = info.a;
                    app.T5BEdit.Value = info.b;
                    app.T5NEdit.Value = info.N;
                end

                info.IVal = IVal;
                app.T5KpiValVal.Text = sprintf('%.8f', IVal);
                if isfinite(info.exactI)
                    app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
                    app.T5KpiExactVal.Text = sprintf('%.8f', info.exactI);
                    app.T5KpiErrVal.Text   = fmtErrPair(app, info.absErr, info.relErrPct);
                else
                    app.T5KpiErrTitle.Text = 'Số đoạn N & Bước lưới h';
                    app.T5KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
                    app.T5KpiErrVal.Text   = sprintf('N = %d | h ≈ %.4g', info.N, info.h);
                end
                setNote(app, app.T5NoteLbl, info.note, 'ok');

                if strcmp(method, 'Tích phân Romberg') && ~isempty(Rtbl)
                    nL = size(Rtbl, 1);
                    rData = cell(nL, 5);
                    for r = 1:nL
                        rData{r, 1} = sprintf('Tầng %d', r);
                        rData{r, 2} = sprintf('%d', 2 ^ (r - 1));
                        rData{r, 3} = sprintf('%.10f', Rtbl(r, 1));
                        rData{r, 4} = sprintf('%.10f', Rtbl(r, r));
                        if r == 1
                            rData{r, 5} = '—';
                        else
                            rData{r, 5} = sprintf('%.2e', abs(Rtbl(r, r) - Rtbl(r - 1, r - 1)));
                        end
                    end
                    app.T5Table = setTableSchema(app, app.T5Table, rData, ...
                        {'Tầng k', 'Số đoạn N', 'R(k,1) Hình thang', 'R(k,k) Romberg', 'Ước lượng sai số'}, ...
                        {70, 78, '1x', '1x', 110});
                else
                    app.T5Table = setTableSchema(app, app.T5Table, { ...
                        info.methodLabel, sprintf('%.10f', IVal), ...
                        fmtFinite(app, info.absErr, '%.2e', '—'), ...
                        fmtFinite(app, info.relErrPct, '%.4g%%', '—'), info.note}, ...
                        {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'}, ...
                        {142, 96, 76, 76, '1x'});
                end

                plotIntegralArea(app, fxPlot, info, info.methodLabel);
                app.LastSummary.t5 = sprintf('[Tích phân - %s] [%.5g, %.5g] => I = %.10f (tham chiếu: %s, sai số: %s)', ...
                    info.methodLabel, info.a, info.b, IVal, app.T5KpiExactVal.Text, app.T5KpiErrVal.Text);
            catch ME
                showErr(app, 'Lỗi tính tích phân', ME.message, app.T5NoteLbl);
            end
        end

        % Callback function: T5ComparePushed
        function T5ComparePushed(app, event)
            try
                isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
                fxPlot = [];

                if isFunc
                    fxStr = strtrim(app.T5FxEdit.Value);
                    [fxPlot, ~] = parseFunctionInput(fxStr);
                    a = app.T5AEdit.Value;
                    b = app.T5BEdit.Value;
                    N = round(app.T5NEdit.Value);
                    nPts = sscanf(app.T5GaussPtsDD.Value, '%d');
                    methods = { ...
                        'Hình thang', 'Simpson 1/3', 'Simpson 3/8', ...
                        'Simpson hỗn hợp (1/3 + 3/8)', 'Tích phân Romberg', ...
                        sprintf('Gauss-Legendre (%d điểm)', nPts)};
                    runners = { ...
                        @() TichPhanHinhThang(fxStr, a, b, N), ...
                        @() TichPhanSimpson13(fxStr, a, b, N), ...
                        @() TichPhanSimpson38(fxStr, a, b, N), ...
                        @() TichPhanSimpsonHonHop(fxStr, a, b, N), ...
                        @() evalRomberg2Out(app, fxStr, a, b), ...
                        @() TichPhanGaussLegendre(fxStr, a, b, nPts, N)};
                else
                    x = parseNumericVector(joinText(app, app.T5XEdit.Value), 'x');
                    y = parseNumericVector(joinText(app, app.T5YEdit.Value), 'y');
                    methods = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)'};
                    runners = { ...
                        @() TichPhanHinhThangXY(x, y), ...
                        @() TichPhanSimpson13(x, y), ...
                        @() TichPhanSimpson38(x, y), ...
                        @() TichPhanSimpsonHonHop(x, y)};
                end

                nM = numel(methods);
                tblCell = cell(nM, 5);
                bestInfo = [];
                bestI = NaN;
                bestErr = inf;
                firstValidInfo = [];
                firstValidI = NaN;

                for k = 1:nM
                    tblCell{k, 1} = methods{k};
                    try
                        [Ik, infK] = runners{k}();
                        tblCell{k, 2} = sprintf('%.10f', Ik);
                        if isfinite(infK.absErr)
                            tblCell{k, 3} = sprintf('%.2e', infK.absErr);
                            tblCell{k, 4} = sprintf('%.4g%%', infK.relErrPct);
                        else
                            tblCell{k, 3} = '—';
                            tblCell{k, 4} = '—';
                        end
                        tblCell{k, 5} = infK.note;
                        if isempty(firstValidInfo)
                            firstValidInfo = infK;
                            firstValidI = Ik;
                        end
                        if isfinite(infK.absErr) && infK.absErr < bestErr
                            bestErr = infK.absErr;
                            bestInfo = infK;
                            bestI = Ik;
                        end
                    catch MEk
                        tblCell{k, 2} = 'Không áp dụng';
                        tblCell{k, 3} = '—';
                        tblCell{k, 4} = '—';
                        tblCell{k, 5} = MEk.message;
                    end
                end

                app.T5Table = setTableSchema(app, app.T5Table, tblCell, ...
                    {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'}, ...
                    {142, 96, 76, 76, '1x'});

                if isempty(bestInfo)
                    bestInfo = firstValidInfo;
                    bestI = firstValidI;
                end
                if isempty(bestInfo)
                    error('PPT:NoValidIntegral', 'Không có phương pháp tích phân nào hợp lệ với dữ liệu đã nhập.');
                end

                bestInfo.IVal = bestI;
                if ~isFunc
                    app.T5AEdit.Value = bestInfo.a;
                    app.T5BEdit.Value = bestInfo.b;
                    app.T5NEdit.Value = bestInfo.N;
                end
                app.T5KpiValVal.Text = sprintf('%.8f', bestI);
                if isfinite(bestInfo.exactI)
                    app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
                    app.T5KpiExactVal.Text = sprintf('%.8f', bestInfo.exactI);
                    app.T5KpiErrVal.Text   = fmtErrPair(app, bestInfo.absErr, bestInfo.relErrPct);
                    setNote(app, app.T5NoteLbl, sprintf('So sánh %d PP xong: %s cho sai số nhỏ nhất (%.2e).', nM, bestInfo.methodLabel, bestInfo.absErr), 'ok');
                else
                    app.T5KpiErrTitle.Text = 'Số đoạn N & Bước lưới h';
                    app.T5KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
                    app.T5KpiErrVal.Text   = sprintf('N = %d | h ≈ %.4g', bestInfo.N, bestInfo.h);
                    setNote(app, app.T5NoteLbl, sprintf('So sánh xong %d phương pháp tích phân cho dữ liệu (x, y) (N = %d).', nM, bestInfo.N), 'ok');
                end
                plotIntegralArea(app, fxPlot, bestInfo, ['So sánh - ' bestInfo.methodLabel]);
                app.LastSummary.t5 = sprintf('[So sánh %d PP tích phân] [%.5g, %.5g] => Tốt nhất: %s, I = %.10f (sai số = %s)', ...
                    nM, bestInfo.a, bestInfo.b, bestInfo.methodLabel, bestI, fmtFinite(app, bestInfo.absErr, '%.2e', 'N/A'));
            catch ME
                showErr(app, 'Lỗi so sánh tích phân', ME.message, app.T5NoteLbl);
            end
        end

        % Callback function: T5ImportPushed
        function T5ImportPushed(app, event)
            if importXYFromFile(app, app.T5XEdit, app.T5YEdit, app.T5NoteLbl)
                app.T5ModeDD.Value = 'Dữ liệu (x, y)';
                if any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'}))
                    app.T5MethodDD.Value = 'Hình thang';
                end
                updateT5Controls(app);
            end
        end

        % Callback function: T5ClearPushed
        function T5ClearPushed(app, event)
            app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
            app.T5KpiValVal.Text   = '—';
            app.T5KpiExactVal.Text = '—';
            app.T5KpiErrVal.Text   = '—';
            app.T5Table.Data = {};
            app.LastSummary.t5 = '';
            cla(app.T5Axes, 'reset');
            styleAxes(app, app.T5Axes, 'Miền diện tích tích phân xác định', 'x', 'f(x)');
            setNote(app, app.T5NoteLbl, 'Đã xóa kết quả Tab 5.', 'normal');
        end

        % Callback function: T5ExportHtmlPushed
        function T5ExportHtmlPushed(app, event)
            if strcmp(app.T5ModeDD.Value, 'Hàm số f(x)')
                srcVal = char(app.T5FxEdit.Value);
            else
                srcVal = ['x = ' joinText(app, app.T5XEdit.Value) '; y = ' joinText(app, app.T5YEdit.Value)];
            end
            meta = struct( ...
                'title', 'Báo cáo kết quả - Tích phân số, Romberg & Gauss-Legendre', ...
                'tabName', '5. Tích phân', ...
                'methodName', char(app.T5MethodDD.Value), ...
                'inputs', {{ ...
                    'Chế độ nhập', char(app.T5ModeDD.Value); ...
                    'Hàm số / Dữ liệu', srcVal; ...
                    'Cận [a, b] & Số đoạn N', sprintf('[%.6g, %.6g], N = %d', app.T5AEdit.Value, app.T5BEdit.Value, round(app.T5NEdit.Value)); ...
                    'Phương pháp chọn', char(app.T5MethodDD.Value)}}, ...
                'kpis', {{ ...
                    char(app.T5KpiValTitle.Text),   char(app.T5KpiValVal.Text); ...
                    char(app.T5KpiExactTitle.Text), char(app.T5KpiExactVal.Text); ...
                    char(app.T5KpiErrTitle.Text),   char(app.T5KpiErrVal.Text)}});
            exportTabHtml(app, app.T5Axes, app.T5Table, 'baocao_tab5_tich_phan.html', meta, app.T5NoteLbl);
        end

        % Callback function: T5ExportPngPushed
        function T5ExportPngPushed(app, event)
            exportAxesPng(app, app.T5Axes, 'tab5_tich_phan.png', app.T5NoteLbl);
        end

        % Callback function: T5ExportCsvPushed
        function T5ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T5Table, 'tab5_tich_phan.csv', app.T5NoteLbl);
        end

        % Callback function: T5CopyPushed
        function T5CopyPushed(app, event)
            copySummaryText(app, 't5', app.T5NoteLbl);
        end

        % Callback function: T6GithubPushed
        function T6GithubPushed(app, event)
            try
                web('https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB', '-browser');
            catch ME
                showErr(app, 'Không thể mở trình duyệt', ME.message);
            end
        end

        % Callback function: T7PresetChanged
        function T7PresetChanged(app, event)
            switch app.T7PresetDD.Value
                case 'Chéo trội 3×3 (nghiệm [1; 2; -1])'
                    app.T7MatrixAEdit.Value = {'4, -1, 0'; '-1, 4, -1'; '0, -1, 4'};
                    app.T7VecBEdit.Value = '2, 8, -6';
                    app.T7X0Edit.Value = '0, 0, 0';
                    app.T7TolEdit.Value = 1e-6;
                    app.T7MaxIterEdit.Value = 200;
                    app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
                    msg = 'Hệ chéo trội nghiêm ngặt 3×3 (nghiệm đúng x = [1; 2; -1], cả 5 PP hội tụ nhanh).';
                case 'Mạch điện ĐTVT 4 nút (KCL)'
                    app.T7MatrixAEdit.Value = {'4, -1, -1, 0'; '-1, 2, 0, -1'; '-1, 0, 2, -1'; '0, -1, -1, 4'};
                    app.T7VecBEdit.Value = '10, 0, 0, 0';
                    app.T7X0Edit.Value = '0, 0, 0, 0';
                    app.T7TolEdit.Value = 1e-6;
                    app.T7MaxIterEdit.Value = 200;
                    app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
                    msg = 'Mạch cầu điện trở 4 nút nguồn 5 V (KCL): điện áp nút V = [3.75; 2.5; 2.5; 1.25] V.';
                case 'Không chéo trội: Jacobi phân kỳ, GS hội tụ'
                    app.T7MatrixAEdit.Value = {'2, -1, 1'; '2, 2, 2'; '-1, -1, 2'};
                    app.T7VecBEdit.Value = '3, 6, -3';
                    app.T7X0Edit.Value = '0, 0, 0';
                    app.T7TolEdit.Value = 1e-6;
                    app.T7MaxIterEdit.Value = 300;
                    app.T7MethodDD.Value = 'Lặp Gauss-Seidel';
                    msg = 'Hệ không chéo trội (x = [2; 1; 0]): ρ(B_J) ≈ 1.118 > 1 (Jacobi phân kỳ), ρ(B_GS) = 0.5 < 1 (GS hội tụ).';
                case 'Vô số nghiệm (RREF tham số hóa)'
                    app.T7MatrixAEdit.Value = {'1, 2, -1'; '2, 4, -2'; '1, -1, 2'};
                    app.T7VecBEdit.Value = '3, 6, 0';
                    app.T7X0Edit.Value = '0, 0, 0';
                    app.T7TolEdit.Value = 1e-6;
                    app.T7MaxIterEdit.Value = 200;
                    app.T7MethodDD.Value = 'Gauss-Jordan (RREF)';
                    msg = 'Hệ hạng 2 < 3: Gauss-Jordan (RREF) tham số hóa x₁ = 1 - t, x₂ = 1 + t, x₃ = t.';
                case 'Ma trận Hilbert 4×4 (điều kiện xấu)'
                    app.T7MatrixAEdit.Value = { ...
                        '1, 1/2, 1/3, 1/4'; ...
                        '1/2, 1/3, 1/4, 1/5'; ...
                        '1/3, 1/4, 1/5, 1/6'; ...
                        '1/4, 1/5, 1/6, 1/7'};
                    app.T7VecBEdit.Value = '25/12, 77/60, 57/60, 319/420';
                    app.T7X0Edit.Value = '0, 0, 0, 0';
                    app.T7TolEdit.Value = 1e-6;
                    app.T7MaxIterEdit.Value = 200;
                    app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
                    msg = 'Ma trận Hilbert 4×4 (x = [1; 1; 1; 1], cond₂ ≈ 1.55e4): minh họa hệ điều kiện xấu.';
                otherwise
                    app.T7MatrixAEdit.Value = {'1, 1, 1'; '2, 2, 2'; '1, -1, 2'};
                    app.T7VecBEdit.Value = '3, 7, 1';
                    app.T7X0Edit.Value = '0, 0, 0';
                    app.T7TolEdit.Value = 1e-6;
                    app.T7MaxIterEdit.Value = 200;
                    app.T7MethodDD.Value = 'Gauss-Jordan (RREF)';
                    msg = 'Hệ vô nghiệm (rank(A) = 2 < rank([A|b]) = 3): kiểm chứng phát hiện mâu thuẫn RREF.';
            end
            updateT7Controls(app);
            setNote(app, app.T7NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T7MethodChanged
        function T7MethodChanged(app, event)
            updateT7Controls(app);
        end

        % Callback function: T7PlotModeChanged
        function T7PlotModeChanged(app, event)
            if ~isempty(app.LastT7) && isfield(app.LastT7, 'mode')
                renderT7Axes(app);
            end
        end

        % Callback function: T7SolvePushed
        function T7SolvePushed(app, event)
            try
                method = app.T7MethodDD.Value;
                allowRect = strcmp(method, 'Gauss-Jordan (RREF)');
                [A, b] = parseMatrixInput(app.T7MatrixAEdit.Value, app.T7VecBEdit.Value, allowRect);
                [m, n] = size(A);
                tol = app.T7TolEdit.Value;
                maxIter = round(app.T7MaxIterEdit.Value);
                x0Str = strtrim(char(app.T7X0Edit.Value));
                if isempty(x0Str)
                    x0Arg = [];
                else
                    x0Arg = x0Str;
                end

                switch method
                    case 'Khử Gauss (chọn trụ)'
                        [xSol, info] = GiaiGauss(A, b);
                        app.T7KpiStatusVal.Text = sprintf('Duy nhất (%d hoán vị)', info.swaps);
                        app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
                        app.T7KpiCondVal.Text   = sprintf('cond₂ = %.3g', info.condA);

                        resVec = A * xSol - b;
                        tblCell = cell(n, 4);
                        for i = 1:n
                            tblCell{i, 1} = sprintf('x_%d', i);
                            tblCell{i, 2} = sprintf('%.8g', xSol(i));
                            tblCell{i, 3} = sprintf('%.6g', b(i));
                            tblCell{i, 4} = sprintf('%.2e', resVec(i));
                        end
                        app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                            {'Ẩn x_i', 'Giá trị nghiệm', 'Vế phải b_i', 'Sai số dư (Ax − b)_i'}, ...
                            {78, '1x', '1x', '1x'});

                        noteMode = 'ok';
                        noteTxt = info.note;
                        if ~isempty(info.condWarning)
                            noteMode = 'warn';
                            if ~contains(noteTxt, info.condWarning)
                                noteTxt = [noteTxt ' ' info.condWarning];
                            end
                        end
                        setNote(app, app.T7NoteLbl, noteTxt, noteMode);

                        app.LastT7 = struct('mode', 'unique', 'x', xSol, 'label', 'Khử Gauss (chọn trụ)', 'curves', {{}}, 'tol', tol);
                        app.LastSummary.t7 = sprintf('[Hệ PT - Khử Gauss] %dx%d, ‖Ax-b‖∞ = %.2e, cond₂ = %.3g => x = [%s]', ...
                            m, n, info.resInf, info.condA, fmtVectorText(app, xSol));

                    case 'Gauss-Jordan (RREF)'
                        [xPart, nullBasis, info] = GiaiGaussJordan(A, b);
                        if strcmp(info.status, 'NGHIEM_DUY_NHAT')
                            app.T7KpiStatusVal.Text = sprintf('Duy nhất (rank = %d)', info.rankA);
                            app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
                            if isfinite(info.condA)
                                app.T7KpiCondVal.Text = sprintf('cond₂ = %.3g', info.condA);
                            else
                                app.T7KpiCondVal.Text = sprintf('Hệ %d×%d', m, n);
                            end

                            resVec = A * xPart - b;
                            tblCell = cell(n, 4);
                            for i = 1:n
                                tblCell{i, 1} = sprintf('x_%d', i);
                                tblCell{i, 2} = sprintf('%.8g', xPart(i));
                                if i <= m
                                    tblCell{i, 3} = sprintf('%.6g', b(i));
                                    tblCell{i, 4} = sprintf('%.2e', resVec(i));
                                else
                                    tblCell{i, 3} = '—';
                                    tblCell{i, 4} = '—';
                                end
                            end
                            app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                                {'Ẩn x_i', 'Giá trị nghiệm', 'Vế phải b_i', 'Sai số dư (Ax − b)_i'}, ...
                                {78, '1x', '1x', '1x'});
                            setNote(app, app.T7NoteLbl, info.note, 'ok');
                            app.LastT7 = struct('mode', 'unique', 'x', xPart, 'label', 'Gauss-Jordan (RREF)', 'curves', {{}}, 'tol', tol);
                            app.LastSummary.t7 = sprintf('[Hệ PT - Gauss-Jordan RREF] %dx%d, Nghiệm duy nhất, ‖Ax-b‖∞ = %.2e => x = [%s]', ...
                                m, n, info.resInf, fmtVectorText(app, xPart));

                        elseif strcmp(info.status, 'VO_NGHIEM')
                            app.T7KpiStatusVal.Text = sprintf('Vô nghiệm (r=%d < %d)', info.rankA, info.rankAb);
                            app.T7KpiResVal.Text    = 'Không tồn tại';
                            app.T7KpiCondVal.Text   = sprintf('rank(A)=%d, [A|b]=%d', info.rankA, info.rankAb);

                            rrefAug = info.rrefAug;
                            nShowC = min(n, 6);
                            colNames = cell(1, nShowC + 2);
                            colNames{1} = 'Hàng RREF';
                            for c = 1:nShowC
                                colNames{c + 1} = sprintf('Cột %d', c);
                            end
                            colNames{end} = 'Vế phải RREF';
                            tblCell = cell(m, nShowC + 2);
                            for r = 1:m
                                tblCell{r, 1} = sprintf('Hàng %d', r);
                                for c = 1:nShowC
                                    tblCell{r, c + 1} = sprintf('%.5g', rrefAug(r, c));
                                end
                                tblCell{r, end} = sprintf('%.5g', rrefAug(r, end));
                            end
                            app.T7Table = setTableSchema(app, app.T7Table, tblCell, colNames, [{84}, repmat({'1x'}, 1, nShowC + 1)]);
                            setNote(app, app.T7NoteLbl, info.note, 'warn');
                            app.LastT7 = struct('mode', 'inconsistent', 'rankA', info.rankA, 'rankAb', info.rankAb, ...
                                'label', 'Gauss-Jordan (RREF)', 'curves', {{}}, 'tol', tol);
                            app.LastSummary.t7 = sprintf('[Hệ PT - Gauss-Jordan RREF] %dx%d => Vô nghiệm (rank(A)=%d < rank([A|b])=%d).', ...
                                m, n, info.rankA, info.rankAb);

                        else
                            app.T7KpiStatusVal.Text = sprintf('Vô số (%d tham số)', info.nFree);
                            app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
                            app.T7KpiCondVal.Text   = sprintf('rank = %d / %d ẩn', info.rankA, n);

                            tblCell = cell(n, 4);
                            for i = 1:n
                                tblCell{i, 1} = sprintf('x_%d', i);
                                tblCell{i, 2} = sprintf('%.6g', xPart(i));
                                tblCell{i, 3} = info.paramFormula{i};
                                if i == 1
                                    tblCell{i, 4} = sprintf('t=0: %.2e; t=1: %.2e', info.resInf, info.resCheckT1);
                                else
                                    tblCell{i, 4} = '—';
                                end
                            end
                            app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                                {'Ẩn x_i', 'Nghiệm riêng x_p', 'Biểu thức tham số RREF', 'Kiểm tra chuẩn dư'}, ...
                                {64, 128, '1x', 194});
                            setNote(app, app.T7NoteLbl, info.note, 'ok');
                            app.LastT7 = struct('mode', 'infinite', 'xPart', xPart, 'nullBasis', nullBasis, ...
                                'nFree', info.nFree, 'label', 'Gauss-Jordan (RREF)', 'curves', {{}}, 'tol', tol);
                            app.LastSummary.t7 = sprintf('[Hệ PT - Gauss-Jordan RREF] %dx%d => Vô số nghiệm (%d tham số): %s', ...
                                m, n, info.nFree, strjoin(info.paramFormula, '; '));
                        end

                    case 'Phân tích LU (PA = LU)'
                        [xSol, ~, ~, ~, info] = PhanTichLU(A, b);
                        app.T7KpiStatusVal.Text = sprintf('Duy nhất (det=%.4g)', info.detA);
                        app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
                        app.T7KpiCondVal.Text   = sprintf('‖PA-LU‖=%.2e', info.factErr);

                        resVec = A * xSol - b;
                        tblCell = cell(n, 4);
                        for i = 1:n
                            tblCell{i, 1} = sprintf('x_%d', i);
                            tblCell{i, 2} = sprintf('%.8g', xSol(i));
                            tblCell{i, 3} = sprintf('%.6g', info.y(i));
                            tblCell{i, 4} = sprintf('%.2e', resVec(i));
                        end
                        app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                            {'Ẩn x_i', 'Nghiệm x_i (Ux=y)', 'Trung gian y_i (Ly=Pb)', 'Sai số dư (Ax − b)_i'}, ...
                            {72, '1x', '1x', '1x'});

                        noteMode = 'ok';
                        noteTxt = info.note;
                        if ~isempty(info.condWarning)
                            noteMode = 'warn';
                            if ~contains(noteTxt, info.condWarning)
                                noteTxt = [noteTxt ' ' info.condWarning];
                            end
                        end
                        setNote(app, app.T7NoteLbl, noteTxt, noteMode);
                        app.LastT7 = struct('mode', 'unique', 'x', xSol, 'label', 'Phân tích LU (PA = LU)', 'curves', {{}}, 'tol', tol);
                        app.LastSummary.t7 = sprintf('[Hệ PT - Phân tích LU] %dx%d, ‖PA-LU‖∞ = %.2e, ‖Ax-b‖∞ = %.2e, det(A) = %.6g => x = [%s]', ...
                            m, n, info.factErr, info.resInf, info.detA, fmtVectorText(app, xSol));

                    otherwise
                        isGS = strcmp(method, 'Lặp Gauss-Seidel');
                        if isGS
                            [xSol, nIter, histMat, info] = LapGaussSeidel(A, b, x0Arg, tol, maxIter);
                            shortLbl = 'Gauss-Seidel';
                            rhoLbl = 'ρ(B_GS)';
                        else
                            [xSol, nIter, histMat, info] = LapJacobi(A, b, x0Arg, tol, maxIter);
                            shortLbl = 'Jacobi';
                            rhoLbl = 'ρ(B_J)';
                        end

                        if info.converged
                            stStr = sprintf('Hội tụ (%d bước)', nIter);
                            noteMode = 'ok';
                        elseif info.diverged
                            stStr = sprintf('Phân kỳ (bước %d)', nIter);
                            noteMode = 'warn';
                        elseif info.spectralRadius >= 1 && (~isfinite(info.resInf) || info.resInf > 10 * max(1, norm(b, inf)))
                            stStr = sprintf('Phân kỳ (ρ=%.3f)', info.spectralRadius);
                            noteMode = 'warn';
                        else
                            stStr = sprintf('Chưa đạt ε (%d bước)', nIter);
                            noteMode = 'warn';
                        end
                        app.T7KpiStatusVal.Text = stStr;
                        app.T7KpiResVal.Text    = fmtFinite(app, info.resInf, '%.2e', 'Phân kỳ');
                        app.T7KpiCondVal.Text   = sprintf('%s = %.4f', rhoLbl, info.spectralRadius);

                        setNote(app, app.T7NoteLbl, info.note, noteMode);

                        % Bang lich su lap: gioi han toi da 6 cot x_i de on dinh hieu nang den n = 200
                        nDispX = min(n, 6);
                        colNames = cell(1, 3 + nDispX);
                        colNames{1} = 'Bước k';
                        colNames{2} = 'Sai số bước ‖Δx‖∞';
                        colNames{3} = 'Chuẩn dư ‖Ax − b‖∞';
                        for c = 1:nDispX
                            colNames{3 + c} = sprintf('x_%d', c);
                        end
                        nRowsAll = size(histMat, 1);
                        if nRowsAll > 300
                            idxRows = unique([1:100, round(linspace(101, nRowsAll, 200)), nRowsAll]);
                        else
                            idxRows = 1:nRowsAll;
                        end
                        tblCell = cell(numel(idxRows), 3 + nDispX);
                        for r = 1:numel(idxRows)
                            rr = idxRows(r);
                            tblCell{r, 1} = sprintf('%d', round(histMat(rr, 1)));
                            tblCell{r, 2} = fmtFinite(app, histMat(rr, 2), '%.3e', 'Phân kỳ');
                            tblCell{r, 3} = fmtFinite(app, histMat(rr, 3), '%.3e', 'Phân kỳ');
                            for c = 1:nDispX
                                tblCell{r, 3 + c} = fmtFinite(app, histMat(rr, 3 + c), '%.6g', 'Inf');
                            end
                        end
                        colWidths = [{56, 106, 108}, repmat({'1x'}, 1, nDispX)];
                        app.T7Table = setTableSchema(app, app.T7Table, tblCell, colNames, colWidths);

                        curves = {};
                        if ~isempty(histMat)
                            curves = {struct('name', shortLbl, 'k', histMat(:, 1), 'err', histMat(:, 2))};
                        end
                        app.LastT7 = struct('mode', 'unique', 'x', xSol, 'label', method, 'curves', {curves}, 'tol', tol);
                        app.LastSummary.t7 = sprintf('[Hệ PT - %s] %dx%d, %s, %s = %.4f, ‖Ax-b‖∞ = %s', ...
                            method, m, n, stStr, rhoLbl, info.spectralRadius, app.T7KpiResVal.Text);
                end

                renderT7Axes(app);
            catch ME
                showErr(app, 'Lỗi giải hệ Ax = b', ME.message, app.T7NoteLbl);
            end
        end

        % Callback function: T7ComparePushed
        function T7ComparePushed(app, event)
            try
                [A, b] = parseMatrixInput(app.T7MatrixAEdit.Value, app.T7VecBEdit.Value, true);
                tol = app.T7TolEdit.Value;
                maxIter = round(app.T7MaxIterEdit.Value);
                x0Str = strtrim(char(app.T7X0Edit.Value));
                if isempty(x0Str)
                    x0Arg = [];
                else
                    x0Arg = x0Str;
                end

                [~, details] = SoSanhHePT(A, b, x0Arg, tol, maxIter);
                res = details.results;
                nM = numel(res);
                tblCell = cell(nM, 7);
                for k = 1:nM
                    tblCell{k, 1} = res(k).name;
                    tblCell{k, 2} = res(k).status;
                    tblCell{k, 3} = fmtFinite(app, res(k).nIter, '%.0f', '—');
                    tblCell{k, 4} = fmtFinite(app, res(k).resInf, '%.2e', '—');
                    tblCell{k, 5} = fmtFinite(app, res(k).errVsRef, '%.2e', '—');
                    tblCell{k, 6} = strrep(res(k).metricLabel, '‖PA-LU‖∞ = ', '‖PA-LU‖=');
                    if ~res(k).valid
                        tblCell{k, 7} = res(k).note;
                    elseif strcmp(res(k).key, 'gauss')
                        if isfield(res(k).info, 'condWarning') && ~isempty(res(k).info.condWarning)
                            tblCell{k, 7} = 'Điều kiện xấu (cond lớn)';
                        else
                            tblCell{k, 7} = 'Trực tiếp · chọn trụ';
                        end
                    elseif strcmp(res(k).key, 'gaussjordan')
                        if strcmp(res(k).status, 'Vô nghiệm')
                            tblCell{k, 7} = 'rank(A) < rank([A|b])';
                        elseif contains(res(k).status, 'Vô số')
                            tblCell{k, 7} = 'Tham số hóa RREF';
                        else
                            tblCell{k, 7} = 'Khử RREF toàn phần';
                        end
                    elseif strcmp(res(k).key, 'lu')
                        tblCell{k, 7} = 'Phân tích PA = LU';
                    elseif strcmp(res(k).key, 'jacobi')
                        if res(k).converged
                            tblCell{k, 7} = sprintf('Hội tụ (%d bước)', res(k).nIter);
                        elseif isfield(res(k).info, 'diverged') && res(k).info.diverged
                            tblCell{k, 7} = 'Phân kỳ (ρ ≥ 1)';
                        else
                            tblCell{k, 7} = 'Chưa đạt ngưỡng ε';
                        end
                    else
                        if res(k).converged
                            tblCell{k, 7} = sprintf('Hội tụ nhanh (%d bước)', res(k).nIter);
                        elseif isfield(res(k).info, 'diverged') && res(k).info.diverged
                            tblCell{k, 7} = 'Phân kỳ (ρ ≥ 1)';
                        else
                            tblCell{k, 7} = 'Chưa đạt ngưỡng ε';
                        end
                    end
                end
                app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                    {'Phương pháp', 'Trạng thái', 'Bước', 'Chuẩn dư', 'Lệch chuẩn', 'Chỉ số (cond / ρ)', 'Ghi chú'}, ...
                    {142, 108, 44, 74, 78, 122, '1x'});

                curves = {};
                if ~isempty(res(4).history)
                    curves{end+1} = struct('name', 'Lặp Jacobi', 'k', res(4).history(:, 1), 'err', res(4).history(:, 2)); %#ok<AGROW>
                end
                if ~isempty(res(5).history)
                    curves{end+1} = struct('name', 'Lặp Gauss-Seidel', 'k', res(5).history(:, 1), 'err', res(5).history(:, 2)); %#ok<AGROW>
                end

                if strcmp(details.gjStatus, 'VO_NGHIEM')
                    app.T7KpiStatusVal.Text = sprintf('Vô nghiệm (r=%d<%d)', details.rankA, details.rankAb);
                    app.T7KpiResVal.Text    = 'Không tồn tại';
                    app.T7KpiCondVal.Text   = sprintf('rank(A)=%d', details.rankA);
                    app.LastT7 = struct('mode', 'inconsistent', 'rankA', details.rankA, 'rankAb', details.rankAb, ...
                        'label', 'So sánh 5 PP', 'curves', {curves}, 'tol', tol);
                    setNote(app, app.T7NoteLbl, [details.note ' Hệ vô nghiệm theo Gauss-Jordan (RREF).'], 'warn');
                elseif strcmp(details.gjStatus, 'VO_SO_NGHIEM')
                    app.T7KpiStatusVal.Text = sprintf('Vô số (%d tham số)', details.infoGJ.nFree);
                    app.T7KpiResVal.Text    = sprintf('%.2e', details.infoGJ.resInf);
                    app.T7KpiCondVal.Text   = sprintf('rank = %d / %d ẩn', details.rankA, details.n);
                    app.LastT7 = struct('mode', 'infinite', 'xPart', details.xPartGJ, 'nullBasis', details.nullBasisGJ, ...
                        'nFree', details.infoGJ.nFree, 'label', 'So sánh 5 PP', 'curves', {curves}, 'tol', tol);
                    setNote(app, app.T7NoteLbl, [details.note ' Hệ có vô số nghiệm (RREF tham số hóa).'], 'ok');
                else
                    xBest = details.xRef;
                    if isempty(xBest)
                        xBest = details.xPartGJ;
                    end
                    resBest = norm(A * xBest - b, inf);
                    app.T7KpiStatusVal.Text = sprintf('Nghiệm duy nhất (r=%d)', details.rankA);
                    app.T7KpiResVal.Text    = sprintf('%.2e', resBest);
                    if isfinite(details.condA)
                        app.T7KpiCondVal.Text = sprintf('cond₂ = %.3g', details.condA);
                    else
                        app.T7KpiCondVal.Text = sprintf('Hệ %d×%d', details.m, details.n);
                    end
                    app.LastT7 = struct('mode', 'unique', 'x', xBest, 'label', 'So sánh 5 PP', 'curves', {curves}, 'tol', tol);
                    noteMode = 'ok';
                    if isfinite(details.condA) && details.condA >= 1e3
                        noteMode = 'warn';
                    end
                    setNote(app, app.T7NoteLbl, details.note, noteMode);
                end

                app.LastSummary.t7 = sprintf('[So sánh 5 PP Hệ PT] %dx%d, trạng thái: %s, chuẩn: %s', ...
                    details.m, details.n, app.T7KpiStatusVal.Text, details.refSource);
                renderT7Axes(app);
            catch ME
                showErr(app, 'Lỗi so sánh 5 phương pháp', ME.message, app.T7NoteLbl);
            end
        end

        % Callback function: T7ImportCsvPushed
        function T7ImportCsvPushed(app, event)
            importMatrixFromFile(app, app.T7MatrixAEdit, app.T7VecBEdit, app.T7X0Edit, app.T7NoteLbl);
        end

        % Callback function: T7ClearPushed
        function T7ClearPushed(app, event)
            app.T7KpiStatusVal.Text = '—';
            app.T7KpiResVal.Text    = '—';
            app.T7KpiCondVal.Text   = '—';
            app.T7Table.Data = {};
            app.LastT7 = struct();
            app.LastSummary.t7 = '';
            cla(app.T7Axes, 'reset');
            styleAxes(app, app.T7Axes, 'Biểu đồ nghiệm x_i của hệ Ax = b', 'Chỉ số ẩn i', 'Giá trị x_i');
            setNote(app, app.T7NoteLbl, 'Đã xóa kết quả Tab 7.', 'normal');
        end

        % Callback function: T7ExportHtmlPushed
        function T7ExportHtmlPushed(app, event)
            matPreview = strjoin(cellstr(app.T7MatrixAEdit.Value), ' ; ');
            meta = struct( ...
                'title', 'Báo cáo kết quả - Hệ phương trình tuyến tính Ax = b', ...
                'tabName', '7. Hệ PT (Ax=b)', ...
                'methodName', char(app.T7MethodDD.Value), ...
                'inputs', {{ ...
                    'Ma trận A', matPreview; ...
                    'Vector b', char(app.T7VecBEdit.Value); ...
                    'Sai số ε & Max lặp', sprintf('ε = %.6g, Max = %d', app.T7TolEdit.Value, round(app.T7MaxIterEdit.Value)); ...
                    'Phương pháp chọn', char(app.T7MethodDD.Value)}}, ...
                'kpis', {{ ...
                    char(app.T7KpiStatusTitle.Text), char(app.T7KpiStatusVal.Text); ...
                    char(app.T7KpiResTitle.Text),    char(app.T7KpiResVal.Text); ...
                    char(app.T7KpiCondTitle.Text),   char(app.T7KpiCondVal.Text)}});
            exportTabHtml(app, app.T7Axes, app.T7Table, 'baocao_tab7_he_pt.html', meta, app.T7NoteLbl);
        end

        % Callback function: T7ExportPngPushed
        function T7ExportPngPushed(app, event)
            exportAxesPng(app, app.T7Axes, 'tab7_he_pt.png', app.T7NoteLbl);
        end

        % Callback function: T7ExportCsvPushed
        function T7ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T7Table, 'tab7_he_pt.csv', app.T7NoteLbl);
        end

        % Callback function: T7CopyPushed
        function T7CopyPushed(app, event)
            copySummaryText(app, 't7', app.T7NoteLbl);
        end

        % Callback function: T8PresetChanged
        function T8PresetChanged(app, event)
            switch app.T8PresetDD.Value
                case 'Mạch RC ĐTVT: y'' = (5 - y)/2'
                    app.T8FuncEdit.Value  = '(5 - y)/2';
                    app.T8ExactEdit.Value = '5*(1 - exp(-x/2))';
                    app.T8X0Edit.Value    = 0;
                    app.T8Y0Edit.Value    = 0;
                    app.T8XEndEdit.Value  = 10;
                    app.T8HEdit.Value     = 0.5;
                    app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
                    msg = 'Mạch nạp tụ RC nguồn 5 V (τ = 2 s) trên [0, 10], h = 0.5.';
                case 'Giáo trình Cauchy: y'' = y - x^2 + 1'
                    app.T8FuncEdit.Value  = 'y - x^2 + 1';
                    app.T8ExactEdit.Value = '(x + 1)^2 - 0.5*exp(x)';
                    app.T8X0Edit.Value    = 0;
                    app.T8Y0Edit.Value    = 0.5;
                    app.T8XEndEdit.Value  = 2;
                    app.T8HEdit.Value     = 0.2;
                    app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
                    msg = 'Bài toán Cauchy chuẩn giáo trình trên [0, 2], h = 0.2 (minh họa rõ bậc O(h), O(h²), O(h⁴)).';
                case 'Suy giảm Gauss: y'' = -2*x*y'
                    app.T8FuncEdit.Value  = '-2*x*y';
                    app.T8ExactEdit.Value = 'exp(-x^2)';
                    app.T8X0Edit.Value    = 0;
                    app.T8Y0Edit.Value    = 1;
                    app.T8XEndEdit.Value  = 2;
                    app.T8HEdit.Value     = 0.2;
                    app.T8MethodDD.Value  = 'Heun / Euler cải tiến (6.43)';
                    msg = 'Bài toán suy giảm Gauss y'' = -2xy trên [0, 2], nghiệm đúng y(x) = exp(-x²).';
                case 'BTVN Ch.11-12 (gần tiệm cận): y'' = y^2 + y/x'
                    app.T8FuncEdit.Value  = 'y^2 + y/x';
                    app.T8ExactEdit.Value = '2*x/(5 - x^2)';
                    app.T8X0Edit.Value    = 2;
                    app.T8Y0Edit.Value    = 4;
                    app.T8XEndEdit.Value  = 2.2;
                    app.T8HEdit.Value     = 0.02;
                    app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
                    msg = 'BTVN Ch.11-12 gần tiệm cận đứng x* = √5 ≈ 2.236: Euler lệch lớn (~11.38), Heun (~2.23), RK4 chỉ (~0.027).';
                otherwise
                    app.T8FuncEdit.Value  = 'cos(x) - y';
                    app.T8ExactEdit.Value = '0.5*(sin(x) + cos(x) - exp(-x))';
                    app.T8X0Edit.Value    = 0;
                    app.T8Y0Edit.Value    = 0;
                    app.T8XEndEdit.Value  = 6;
                    app.T8HEdit.Value     = 0.25;
                    app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
                    msg = 'Đáp ứng cưỡng bức mạch RC với nguồn cos(x) trên [0, 6], h = 0.25.';
            end
            setNote(app, app.T8NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T8MethodChanged
        function T8MethodChanged(app, event)
            switch app.T8MethodDD.Value
                case 'Euler hiện (6.38)'
                    setNote(app, app.T8NoteLbl, 'Đã chọn Euler hiện (6.38): y_{n+1} = y_n + h·f(x_n, y_n), sai số toàn cục O(h).', 'normal');
                case 'Heun / Euler cải tiến (6.43)'
                    setNote(app, app.T8NoteLbl, 'Đã chọn Heun / Euler cải tiến (6.43): dự báo - hiệu chỉnh hình thang, sai số O(h²).', 'normal');
                otherwise
                    setNote(app, app.T8NoteLbl, 'Đã chọn Runge-Kutta bậc 4 (6.50): trung bình trọng số 4 hệ số dốc k₁..k₄, sai số O(h⁴).', 'normal');
            end
        end

        % Callback function: T8PlotModeChanged
        function T8PlotModeChanged(app, event)
            if ~isempty(app.LastT8) && isfield(app.LastT8, 'xGrid')
                renderT8Axes(app);
            end
        end

        % Callback function: T8SolvePushed
        function T8SolvePushed(app, event)
            try
                fxyStr = strtrim(char(app.T8FuncEdit.Value));
                exactStr = strtrim(char(app.T8ExactEdit.Value));
                x0 = app.T8X0Edit.Value;
                y0 = app.T8Y0Edit.Value;
                xEnd = app.T8XEndEdit.Value;
                h = app.T8HEdit.Value;
                method = app.T8MethodDD.Value;

                [fHandle, ~] = parseOdeInput(fxyStr);
                switch method
                    case 'Euler hiện (6.38)'
                        [xGrid, yNum, info] = OdeEuler(fHandle, x0, y0, xEnd, h);
                    case 'Heun / Euler cải tiến (6.43)'
                        [xGrid, yNum, info] = OdeHeun(fHandle, x0, y0, xEnd, h);
                    otherwise
                        [xGrid, yNum, info] = OdeRK4(fHandle, x0, y0, xEnd, h);
                end

                % Tinh nghiem tham chieu yRef tren cung luoi (y(x) hoac ode45 an toan)
                nPts = numel(xGrid);
                yRef = NaN(1, nPts);
                refTruncated = false;
                refStoppedAt = NaN;
                if ~isempty(exactStr)
                    refSource = 'Nghiệm đúng y(x)';
                    fEx = parseFunctionInput(exactStr);
                    vals = double(fEx(xGrid));
                    if isscalar(vals)
                        vals = repmat(vals, size(xGrid));
                    end
                    vals = vals(:).';
                    vals(~isfinite(vals) | ~isreal(vals) | abs(vals) > 1e12) = NaN;
                    yRef = real(vals);
                else
                    refSource = 'ode45 (tự động)';
                    wState = warning('off', 'MATLAB:ode45:IntegrationTolNotMet');
                    wClean = onCleanup(@() warning(wState)); %#ok<NASGU>
                    lastwarn('');
                    try
                        opts = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
                        [T, Y] = ode45(@(tx, ty) double(fHandle(tx, ty)), xGrid, double(y0), opts);
                        [~, warnId] = lastwarn;
                        if ~isempty(T)
                            if nPts == 2
                                yRef(1) = double(Y(1));
                                if abs(T(end) - xGrid(2)) <= 1e-7 * max(1, abs(xGrid(2)))
                                    yRef(2) = double(Y(end));
                                else
                                    refTruncated = true; refStoppedAt = T(end);
                                end
                            else
                                maxCheck = min(numel(T), nPts);
                                nMatched = 0;
                                for j = 1:maxCheck
                                    if abs(T(j) - xGrid(j)) <= 1e-7 * max(1, abs(xGrid(j))) && isfinite(Y(j)) && abs(Y(j)) <= 1e12
                                        yRef(j) = double(Y(j));
                                        nMatched = j;
                                    else
                                        refTruncated = true; refStoppedAt = T(min(j, numel(T)));
                                        break;
                                    end
                                end
                                if nMatched < nPts || strcmp(warnId, 'MATLAB:ode45:IntegrationTolNotMet')
                                    refTruncated = true;
                                    if isnan(refStoppedAt)
                                        refStoppedAt = T(end);
                                    end
                                end
                            end
                        else
                            refTruncated = true; refStoppedAt = xGrid(1);
                        end
                    catch
                        refTruncated = true; refStoppedAt = xGrid(1);
                    end
                end

                errVec = abs(yNum - yRef);
                errVec(~isfinite(yNum) | ~isfinite(yRef)) = NaN;
                validErr = errVec(isfinite(errVec));
                if ~isempty(validErr)
                    maxErr = max(validErr);
                else
                    maxErr = NaN;
                end

                if info.blewUp
                    app.T8KpiYEndVal.Text = 'Bùng nổ (NaN)';
                else
                    app.T8KpiYEndVal.Text = sprintf('%.8f', yNum(end));
                end
                app.T8KpiMaxErrVal.Text = fmtFinite(app, maxErr, '%.3e', 'N/A');
                if info.order == 1
                    ordLbl = 'O(h)';
                elseif info.order == 2
                    ordLbl = 'O(h²)';
                elseif info.order == 4
                    ordLbl = 'O(h⁴)';
                else
                    ordLbl = sprintf('O(h^%d)', info.order);
                end
                app.T8KpiStepsVal.Text  = sprintf('%d bước (%s)', info.nSteps, ordLbl);

                % Bang gia tri tung buoc (gioi han <= 400 dong hien thi de muot UI)
                if nPts > 400
                    rowIdx = unique([1, round(linspace(2, nPts - 1, 398)), nPts]);
                else
                    rowIdx = 1:nPts;
                end
                nR = numel(rowIdx);

                if strcmp(method, 'Euler hiện (6.38)')
                    tblCell = cell(nR, 6);
                    for r = 1:nR
                        idx = rowIdx(r);
                        tblCell{r, 1} = sprintf('%d', idx - 1);
                        tblCell{r, 2} = sprintf('%.6g', xGrid(idx));
                        tblCell{r, 3} = fmtFinite(app, yNum(idx), '%.8g', 'NaN');
                        if idx <= numel(info.k1)
                            tblCell{r, 4} = fmtFinite(app, info.k1(idx), '%.6g', 'NaN');
                        else
                            tblCell{r, 4} = '—';
                        end
                        tblCell{r, 5} = fmtFinite(app, yRef(idx), '%.8g', '—');
                        tblCell{r, 6} = fmtFinite(app, errVec(idx), '%.2e', '—');
                    end
                    app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
                        {'Bước n', 'x_n', 'y_n', 'f(x_n, y_n)', 'Tham chiếu', 'Sai số tuyệt đối'}, ...
                        {56, 74, '1x', '1x', '1x', 96});
                elseif strcmp(method, 'Heun / Euler cải tiến (6.43)')
                    tblCell = cell(nR, 7);
                    for r = 1:nR
                        idx = rowIdx(r);
                        tblCell{r, 1} = sprintf('%d', idx - 1);
                        tblCell{r, 2} = sprintf('%.6g', xGrid(idx));
                        tblCell{r, 3} = fmtFinite(app, yNum(idx), '%.8g', 'NaN');
                        if idx <= numel(info.k1)
                            tblCell{r, 4} = fmtFinite(app, info.k1(idx), '%.5g', 'NaN');
                            tblCell{r, 5} = fmtFinite(app, info.yPred(idx), '%.6g', 'NaN');
                            tblCell{r, 6} = fmtFinite(app, info.k2(idx), '%.5g', 'NaN');
                        else
                            tblCell{r, 4} = '—'; tblCell{r, 5} = '—'; tblCell{r, 6} = '—';
                        end
                        tblCell{r, 7} = fmtFinite(app, errVec(idx), '%.2e', '—');
                    end
                    app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
                        {'Bước n', 'x_n', 'y_n', 'k₁', 'y dự báo', 'k₂', 'Sai số tuyệt đối'}, ...
                        {54, 68, '1x', 84, 88, 84, 92});
                else
                    tblCell = cell(nR, 8);
                    for r = 1:nR
                        idx = rowIdx(r);
                        tblCell{r, 1} = sprintf('%d', idx - 1);
                        tblCell{r, 2} = sprintf('%.6g', xGrid(idx));
                        tblCell{r, 3} = fmtFinite(app, yNum(idx), '%.8g', 'NaN');
                        if idx <= numel(info.k1)
                            tblCell{r, 4} = fmtFinite(app, info.k1(idx), '%.5g', 'NaN');
                            tblCell{r, 5} = fmtFinite(app, info.k2(idx), '%.5g', 'NaN');
                            tblCell{r, 6} = fmtFinite(app, info.k3(idx), '%.5g', 'NaN');
                            tblCell{r, 7} = fmtFinite(app, info.k4(idx), '%.5g', 'NaN');
                        else
                            tblCell{r, 4} = '—'; tblCell{r, 5} = '—'; tblCell{r, 6} = '—'; tblCell{r, 7} = '—';
                        end
                        tblCell{r, 8} = fmtFinite(app, errVec(idx), '%.2e', '—');
                    end
                    app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
                        {'Bước n', 'x_n', 'y_n', 'k₁', 'k₂', 'k₃', 'k₄', 'Sai số'}, ...
                        {52, 66, 94, 78, 78, 78, 78, 84});
                end

                noteMode = 'ok';
                noteTxt = info.note;
                if info.blewUp
                    noteMode = 'warn';
                elseif refTruncated
                    noteMode = 'warn';
                    noteTxt = [noteTxt sprintf(' Tham chiếu %s dừng sớm tại x ≈ %.5g.', refSource, refStoppedAt)];
                elseif isfinite(maxErr)
                    noteTxt = [noteTxt sprintf(' max|e| = %.3e (so với %s).', maxErr, refSource)];
                end
                setNote(app, app.T8NoteLbl, noteTxt, noteMode);

                xRefPlot = xGrid;
                yRefPlot = yRef;
                if ~isempty(exactStr)
                    xRefPlot = linspace(min(xGrid), max(xGrid), 300);
                    yRefPlot = safePlotCurve(app, fEx, xRefPlot);
                end
                app.LastT8 = struct( ...
                    'xGrid', xGrid, 'xRef', xRefPlot, 'yRef', yRefPlot, 'refSource', refSource, ...
                    'label', method, ...
                    'solCurves', {{struct('name', method, 'x', xGrid, 'y', yNum)}}, ...
                    'errCurves', {{struct('name', method, 'x', xGrid, 'err', errVec)}});
                app.LastSummary.t8 = sprintf('[ODE - %s] y'' = %s, y(%.5g) = %.5g, x_cuối = %.5g, h = %.5g (%d bước) => y_cuối = %s, max|e| = %s', ...
                    method, fxyStr, x0, y0, xEnd, h, info.nSteps, app.T8KpiYEndVal.Text, app.T8KpiMaxErrVal.Text);
                renderT8Axes(app);
            catch ME
                showErr(app, 'Lỗi giải phương trình vi phân', ME.message, app.T8NoteLbl);
            end
        end

        % Callback function: T8ComparePushed
        function T8ComparePushed(app, event)
            try
                fxyStr = strtrim(char(app.T8FuncEdit.Value));
                exactStr = strtrim(char(app.T8ExactEdit.Value));
                x0 = app.T8X0Edit.Value;
                y0 = app.T8Y0Edit.Value;
                xEnd = app.T8XEndEdit.Value;
                h = app.T8HEdit.Value;

                [summaryTbl, details] = SoSanhODE(fxyStr, x0, y0, xEnd, h, exactStr);
                nM = height(summaryTbl);
                tblCell = cell(nM, 8);
                for k = 1:nM
                    tblCell{k, 1} = summaryTbl.Method{k};
                    ordTxt = strrep(strrep(summaryTbl.Order{k}, 'O(h^2)', 'O(h²)'), 'O(h^4)', 'O(h⁴)');
                    tblCell{k, 2} = ordTxt;
                    tblCell{k, 3} = summaryTbl.Status{k};
                    tblCell{k, 4} = fmtFinite(app, summaryTbl.YEnd(k), '%.7f', 'Bùng nổ');
                    tblCell{k, 5} = fmtFinite(app, summaryTbl.EndErr(k), '%.2e', '—');
                    tblCell{k, 6} = fmtFinite(app, summaryTbl.MaxErr(k), '%.2e', '—');
                    tblCell{k, 7} = sprintf('%d', summaryTbl.Steps(k));
                    if ~strcmp(summaryTbl.Status{k}, 'Hoàn tất')
                        tblCell{k, 8} = 'Bùng nổ / dừng sớm';
                    elseif k == 1
                        tblCell{k, 8} = 'Bậc 1 · ổn định';
                    elseif k == 2
                        tblCell{k, 8} = 'Bậc 2 · cải tiến';
                    else
                        tblCell{k, 8} = 'Bậc 4 · tối ưu';
                    end
                end
                app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
                    {'Phương pháp', 'Bậc', 'Trạng thái', 'y(x_cuối)', 'Sai số cuối', 'Sai số max', 'Bước', 'Ghi chú'}, ...
                    {174, 48, 82, 84, 82, 80, 44, '1x'});

                app.T8KpiYEndVal.Text   = fmtFinite(app, details.yRK4(end), '%.8f', 'Bùng nổ (NaN)');
                app.T8KpiMaxErrVal.Text = fmtFinite(app, details.maxErr(3), '%.3e', 'N/A');
                app.T8KpiStepsVal.Text  = sprintf('%d bước (RK4 O(h⁴))', details.infoRK4.nSteps);

                noteMode = 'ok';
                if details.refTruncated || details.infoEuler.blewUp || details.infoHeun.blewUp || details.infoRK4.blewUp
                    noteMode = 'warn';
                end
                setNote(app, app.T8NoteLbl, details.note, noteMode);

                xGrid = details.xGrid;
                xRefPlot = xGrid;
                yRefPlot = details.yRef;
                if ~isempty(exactStr)
                    fEx = parseFunctionInput(exactStr);
                    xRefPlot = linspace(min(xGrid), max(xGrid), 300);
                    yRefPlot = safePlotCurve(app, fEx, xRefPlot);
                end
                app.LastT8 = struct( ...
                    'xGrid', xGrid, 'xRef', xRefPlot, 'yRef', yRefPlot, 'refSource', details.refSource, ...
                    'label', 'So sánh 3 PP ODE', ...
                    'solCurves', {{ ...
                        struct('name', 'Euler hiện (6.38)', 'x', xGrid, 'y', details.yEuler), ...
                        struct('name', 'Heun (6.43)',       'x', xGrid, 'y', details.yHeun), ...
                        struct('name', 'RK4 (6.50)',        'x', xGrid, 'y', details.yRK4)}}, ...
                    'errCurves', {{ ...
                        struct('name', 'Euler (O(h))',  'x', xGrid, 'err', details.errEuler), ...
                        struct('name', 'Heun (O(h²))',  'x', xGrid, 'err', details.errHeun), ...
                        struct('name', 'RK4 (O(h⁴))',   'x', xGrid, 'err', details.errRK4)}});
                app.LastSummary.t8 = sprintf('[So sánh 3 PP ODE] y'' = %s trên [%.5g, %.5g], h = %.5g (%s) => max|e|: Euler=%.3e, Heun=%.3e, RK4=%.3e', ...
                    fxyStr, x0, xEnd, h, details.refSource, details.maxErr(1), details.maxErr(2), details.maxErr(3));
                renderT8Axes(app);
            catch ME
                showErr(app, 'Lỗi so sánh 3 phương pháp ODE', ME.message, app.T8NoteLbl);
            end
        end

        % Callback function: T8ClearPushed
        function T8ClearPushed(app, event)
            app.T8KpiYEndVal.Text   = '—';
            app.T8KpiMaxErrVal.Text = '—';
            app.T8KpiStepsVal.Text  = '—';
            app.T8Table.Data = {};
            app.LastT8 = struct();
            app.LastSummary.t8 = '';
            cla(app.T8Axes, 'reset');
            styleAxes(app, app.T8Axes, 'Đường cong nghiệm bài toán Cauchy y'' = f(x, y)', 'x', 'y(x)');
            setNote(app, app.T8NoteLbl, 'Đã xóa kết quả Tab 8.', 'normal');
        end

        % Callback function: T8ExportHtmlPushed
        function T8ExportHtmlPushed(app, event)
            exShow = strtrim(char(app.T8ExactEdit.Value));
            if isempty(exShow)
                exShow = 'Tự động (ode45)';
            end
            meta = struct( ...
                'title', 'Báo cáo kết quả - Phương trình vi phân thường (ODE Cauchy)', ...
                'tabName', '8. Vi phân (ODE)', ...
                'methodName', char(app.T8MethodDD.Value), ...
                'inputs', {{ ...
                    'Phương trình y'' = f(x, y)', char(app.T8FuncEdit.Value); ...
                    'Nghiệm tham chiếu y(x)', exShow; ...
                    'Điều kiện đầu & Miền', sprintf('y(%.6g) = %.6g đến x_cuối = %.6g, h = %.6g', app.T8X0Edit.Value, app.T8Y0Edit.Value, app.T8XEndEdit.Value, app.T8HEdit.Value); ...
                    'Phương pháp chọn', char(app.T8MethodDD.Value)}}, ...
                'kpis', {{ ...
                    char(app.T8KpiYEndTitle.Text),   char(app.T8KpiYEndVal.Text); ...
                    char(app.T8KpiMaxErrTitle.Text), char(app.T8KpiMaxErrVal.Text); ...
                    char(app.T8KpiStepsTitle.Text),  char(app.T8KpiStepsVal.Text)}});
            exportTabHtml(app, app.T8Axes, app.T8Table, 'baocao_tab8_ode.html', meta, app.T8NoteLbl);
        end

        % Callback function: T8ExportPngPushed
        function T8ExportPngPushed(app, event)
            exportAxesPng(app, app.T8Axes, 'tab8_ode.png', app.T8NoteLbl);
        end

        % Callback function: T8ExportCsvPushed
        function T8ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T8Table, 'tab8_ode.csv', app.T8NoteLbl);
        end

        % Callback function: T8CopyPushed
        function T8CopyPushed(app, event)
            copySummaryText(app, 't8', app.T8NoteLbl);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Color = [0.945 0.961 0.976];
            app.UIFigure.Position = [70 50 1180 710];
            app.UIFigure.Name = 'Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)';
            app.UIFigure.Tag = 'role:canvas';
            app.UIFigure.WindowKeyPressFcn = createCallbackFcn(app, @UIFigureKeyPress, true);

            % Create MainGrid
            app.MainGrid = uigridlayout(app.UIFigure);
            app.MainGrid.ColumnWidth = {'1x'};
            app.MainGrid.RowHeight = {54, '1x'};
            app.MainGrid.ColumnSpacing = 0;
            app.MainGrid.RowSpacing = 0;
            app.MainGrid.Padding = [0 0 0 0];
            app.MainGrid.BackgroundColor = [0.945 0.961 0.976];
            app.MainGrid.Tag = 'role:canvas';

            % Create HeaderPanel
            app.HeaderPanel = uipanel(app.MainGrid);
            app.HeaderPanel.ForegroundColor = [0.059 0.165 0.373];
            app.HeaderPanel.BorderType = 'none';
            app.HeaderPanel.Title = '';
            app.HeaderPanel.BackgroundColor = [0.059 0.165 0.373];
            app.HeaderPanel.FontName = 'Segoe UI';
            app.HeaderPanel.FontWeight = 'bold';
            app.HeaderPanel.FontSize = 11;
            app.HeaderPanel.Layout.Row = 1;
            app.HeaderPanel.Layout.Column = 1;
            app.HeaderPanel.Tag = 'role:header';

            % Create HeaderGrid
            app.HeaderGrid = uigridlayout(app.HeaderPanel);
            app.HeaderGrid.ColumnWidth = {'1x', 330, 118};
            app.HeaderGrid.RowHeight = {'1x'};
            app.HeaderGrid.ColumnSpacing = 12;
            app.HeaderGrid.RowSpacing = 0;
            app.HeaderGrid.Padding = [20 8 16 8];
            app.HeaderGrid.BackgroundColor = [0.059 0.165 0.373];
            app.HeaderGrid.Tag = 'role:header';

            % Create HeaderTitleLabel
            app.HeaderTitleLabel = uilabel(app.HeaderGrid);
            app.HeaderTitleLabel.HorizontalAlignment = 'left';
            app.HeaderTitleLabel.FontName = 'Segoe UI';
            app.HeaderTitleLabel.FontSize = 15;
            app.HeaderTitleLabel.FontWeight = 'bold';
            app.HeaderTitleLabel.FontColor = [1 1 1];
            app.HeaderTitleLabel.Layout.Row = 1;
            app.HeaderTitleLabel.Layout.Column = 1;
            app.HeaderTitleLabel.Tag = 'role:headerTitle';
            app.HeaderTitleLabel.Text = 'PHƯƠNG PHÁP TÍNH   |   Đồ án Thực hành MATLAB';

            % Create HeaderMetaLabel
            app.HeaderMetaLabel = uilabel(app.HeaderGrid);
            app.HeaderMetaLabel.HorizontalAlignment = 'right';
            app.HeaderMetaLabel.FontName = 'Segoe UI';
            app.HeaderMetaLabel.FontSize = 11;
            app.HeaderMetaLabel.FontWeight = 'normal';
            app.HeaderMetaLabel.FontColor = [0.82 0.89 1];
            app.HeaderMetaLabel.Layout.Row = 1;
            app.HeaderMetaLabel.Layout.Column = 2;
            app.HeaderMetaLabel.Tag = 'role:headerSub';
            app.HeaderMetaLabel.Text = 'ĐH KHTN TP.HCM · Khoa ĐTVT · Lớp 24DTV_DKD1';

            % Create ThemeToggleBtn
            app.ThemeToggleBtn = uibutton(app.HeaderGrid, 'push');
            app.ThemeToggleBtn.ButtonPushedFcn = createCallbackFcn(app, @ThemeTogglePushed, true);
            app.ThemeToggleBtn.BackgroundColor = [0.125 0.275 0.55];
            app.ThemeToggleBtn.FontName = 'Segoe UI';
            app.ThemeToggleBtn.FontSize = 11;
            app.ThemeToggleBtn.FontWeight = 'bold';
            app.ThemeToggleBtn.FontColor = [0.945 0.969 1];
            app.ThemeToggleBtn.Layout.Row = 1;
            app.ThemeToggleBtn.Layout.Column = 3;
            app.ThemeToggleBtn.Tag = 'role:btnTheme';
            app.ThemeToggleBtn.Text = 'Chế độ: Sáng';
            app.ThemeToggleBtn.FontSize = 10;
            app.ThemeToggleBtn.Tooltip = {'Chuyển đổi giao diện Sáng / Tối (PNG và HTML luôn xuất nền sáng chuẩn in A4)'};

            % Create BodyGrid
            app.BodyGrid = uigridlayout(app.MainGrid);
            app.BodyGrid.ColumnWidth = {'1x'};
            app.BodyGrid.RowHeight = {'1x'};
            app.BodyGrid.ColumnSpacing = 0;
            app.BodyGrid.RowSpacing = 0;
            app.BodyGrid.Padding = [10 10 10 10];
            app.BodyGrid.BackgroundColor = [0.945 0.961 0.976];
            app.BodyGrid.Tag = 'role:canvas';
            app.BodyGrid.Layout.Row = 2;
            app.BodyGrid.Layout.Column = 1;

            % Create TabGroup
            app.TabGroup = uitabgroup(app.BodyGrid);
            app.TabGroup.Layout.Row = 1;
            app.TabGroup.Layout.Column = 1;

            % Create Tab1Nghiem
            app.Tab1Nghiem = uitab(app.TabGroup);
            app.Tab1Nghiem.Title = '1. Tìm nghiệm';
            app.Tab1Nghiem.BackgroundColor = [0.945 0.961 0.976];
            app.Tab1Nghiem.Tag = 'role:canvas';

            % Create T1Grid
            app.T1Grid = uigridlayout(app.Tab1Nghiem);
            app.T1Grid.ColumnWidth = {365, '1x'};
            app.T1Grid.RowHeight = {'1x'};
            app.T1Grid.ColumnSpacing = 10;
            app.T1Grid.RowSpacing = 10;
            app.T1Grid.Padding = [10 10 10 10];
            app.T1Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T1Grid.Tag = 'role:canvas';

            % Create T1InputPanel
            app.T1InputPanel = uipanel(app.T1Grid);
            app.T1InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T1InputPanel.BorderType = 'line';
            app.T1InputPanel.Title = 'Thông số phương trình f(x) = 0';
            app.T1InputPanel.BackgroundColor = [1 1 1];
            app.T1InputPanel.FontName = 'Segoe UI';
            app.T1InputPanel.FontWeight = 'bold';
            app.T1InputPanel.FontSize = 11;
            app.T1InputPanel.Layout.Row = 1;
            app.T1InputPanel.Layout.Column = 1;
            app.T1InputPanel.Tag = 'role:card';

            % Create T1InputGrid
            app.T1InputGrid = uigridlayout(app.T1InputPanel);
            app.T1InputGrid.ColumnWidth = {112, '1x'};
            app.T1InputGrid.RowHeight = {26, 26, 26, 26, 26, 26, 22, 26, 26, 32, 30, 28, '1x'};
            app.T1InputGrid.ColumnSpacing = 8;
            app.T1InputGrid.RowSpacing = 6;
            app.T1InputGrid.Padding = [10 8 10 8];
            app.T1InputGrid.BackgroundColor = [1 1 1];
            app.T1InputGrid.Tag = 'role:card';

            % Create T1PresetLbl
            app.T1PresetLbl = uilabel(app.T1InputGrid);
            app.T1PresetLbl.HorizontalAlignment = 'left';
            app.T1PresetLbl.FontName = 'Segoe UI';
            app.T1PresetLbl.FontSize = 10.5;
            app.T1PresetLbl.FontWeight = 'bold';
            app.T1PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T1PresetLbl.Layout.Row = 1;
            app.T1PresetLbl.Layout.Column = 1;
            app.T1PresetLbl.Tag = 'role:textDark';
            app.T1PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T1PresetDD
            app.T1PresetDD = uidropdown(app.T1InputGrid);
            app.T1PresetDD.Items = {'Lab3 2a: x - sin(x) - 0.25', 'Lab3 2c (Fourier): x^2 - sin(pi*x)', 'Siêu việt: e^x - 3*x', 'Thử thách Illinois: x^10 - 1', 'Dạng phương trình: x = cos(x)'};
            app.T1PresetDD.ValueChangedFcn = createCallbackFcn(app, @T1PresetChanged, true);
            app.T1PresetDD.FontName = 'Segoe UI';
            app.T1PresetDD.FontSize = 10.5;
            app.T1PresetDD.FontColor = [0.059 0.09 0.165];
            app.T1PresetDD.BackgroundColor = [1 1 1];
            app.T1PresetDD.Layout.Row = 1;
            app.T1PresetDD.Layout.Column = 2;
            app.T1PresetDD.Tag = 'role:input';
            app.T1PresetDD.Value = 'Lab3 2a: x - sin(x) - 0.25';
            app.T1PresetDD.Tooltip = {'Chọn nhanh bài toán mẫu để nạp hàm f(x), khoảng [a, b] và sai số'};

            % Create T1FxLbl
            app.T1FxLbl = uilabel(app.T1InputGrid);
            app.T1FxLbl.HorizontalAlignment = 'left';
            app.T1FxLbl.FontName = 'Segoe UI';
            app.T1FxLbl.FontSize = 10.5;
            app.T1FxLbl.FontWeight = 'bold';
            app.T1FxLbl.FontColor = [0.059 0.09 0.165];
            app.T1FxLbl.Layout.Row = 2;
            app.T1FxLbl.Layout.Column = 1;
            app.T1FxLbl.Tag = 'role:textDark';
            app.T1FxLbl.Text = 'Hàm số f(x):';

            % Create T1FxEdit
            app.T1FxEdit = uieditfield(app.T1InputGrid, 'text');
            app.T1FxEdit.FontName = 'Consolas';
            app.T1FxEdit.FontSize = 10.5;
            app.T1FxEdit.FontColor = [0.059 0.09 0.165];
            app.T1FxEdit.BackgroundColor = [1 1 1];
            app.T1FxEdit.Layout.Row = 2;
            app.T1FxEdit.Layout.Column = 2;
            app.T1FxEdit.Tag = 'role:input';
            app.T1FxEdit.Value = 'x - sin(x) - 0.25';
            app.T1FxEdit.Tooltip = {'Hỗ trợ sin, cos, tan, ln, lg, sqrt, e^x, pi, nhân ẩn (2x^2) và dạng LHS = RHS'};

            % Create T1ALbl
            app.T1ALbl = uilabel(app.T1InputGrid);
            app.T1ALbl.HorizontalAlignment = 'left';
            app.T1ALbl.FontName = 'Segoe UI';
            app.T1ALbl.FontSize = 10.5;
            app.T1ALbl.FontWeight = 'bold';
            app.T1ALbl.FontColor = [0.059 0.09 0.165];
            app.T1ALbl.Layout.Row = 3;
            app.T1ALbl.Layout.Column = 1;
            app.T1ALbl.Tag = 'role:textDark';
            app.T1ALbl.Text = 'Cận trái a:';

            % Create T1AEdit
            app.T1AEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1AEdit.ValueDisplayFormat = '%.8g';
            app.T1AEdit.FontName = 'Consolas';
            app.T1AEdit.FontSize = 11;
            app.T1AEdit.FontColor = [0.059 0.09 0.165];
            app.T1AEdit.BackgroundColor = [1 1 1];
            app.T1AEdit.Layout.Row = 3;
            app.T1AEdit.Layout.Column = 2;
            app.T1AEdit.Tag = 'role:input';
            app.T1AEdit.Value = -1;

            % Create T1BLbl
            app.T1BLbl = uilabel(app.T1InputGrid);
            app.T1BLbl.HorizontalAlignment = 'left';
            app.T1BLbl.FontName = 'Segoe UI';
            app.T1BLbl.FontSize = 10.5;
            app.T1BLbl.FontWeight = 'bold';
            app.T1BLbl.FontColor = [0.059 0.09 0.165];
            app.T1BLbl.Layout.Row = 4;
            app.T1BLbl.Layout.Column = 1;
            app.T1BLbl.Tag = 'role:textDark';
            app.T1BLbl.Text = 'Cận phải b:';

            % Create T1BEdit
            app.T1BEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1BEdit.ValueDisplayFormat = '%.8g';
            app.T1BEdit.FontName = 'Consolas';
            app.T1BEdit.FontSize = 11;
            app.T1BEdit.FontColor = [0.059 0.09 0.165];
            app.T1BEdit.BackgroundColor = [1 1 1];
            app.T1BEdit.Layout.Row = 4;
            app.T1BEdit.Layout.Column = 2;
            app.T1BEdit.Tag = 'role:input';
            app.T1BEdit.Value = 2;

            % Create T1EpsLbl
            app.T1EpsLbl = uilabel(app.T1InputGrid);
            app.T1EpsLbl.HorizontalAlignment = 'left';
            app.T1EpsLbl.FontName = 'Segoe UI';
            app.T1EpsLbl.FontSize = 10.5;
            app.T1EpsLbl.FontWeight = 'bold';
            app.T1EpsLbl.FontColor = [0.059 0.09 0.165];
            app.T1EpsLbl.Layout.Row = 5;
            app.T1EpsLbl.Layout.Column = 1;
            app.T1EpsLbl.Tag = 'role:textDark';
            app.T1EpsLbl.Text = 'Sai số ε:';

            % Create T1EpsEdit
            app.T1EpsEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1EpsEdit.ValueDisplayFormat = '%.6g';
            app.T1EpsEdit.FontName = 'Consolas';
            app.T1EpsEdit.FontSize = 11;
            app.T1EpsEdit.FontColor = [0.059 0.09 0.165];
            app.T1EpsEdit.BackgroundColor = [1 1 1];
            app.T1EpsEdit.Layout.Row = 5;
            app.T1EpsEdit.Layout.Column = 2;
            app.T1EpsEdit.Tag = 'role:input';
            app.T1EpsEdit.Value = 5e-05;
            app.T1EpsEdit.Limits = [1e-12 Inf];
            app.T1EpsEdit.Tooltip = {'Ngưỡng dừng hội tụ (tối thiểu 1e-12)'};

            % Create T1MethodLbl
            app.T1MethodLbl = uilabel(app.T1InputGrid);
            app.T1MethodLbl.HorizontalAlignment = 'left';
            app.T1MethodLbl.FontName = 'Segoe UI';
            app.T1MethodLbl.FontSize = 10.5;
            app.T1MethodLbl.FontWeight = 'bold';
            app.T1MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T1MethodLbl.Layout.Row = 6;
            app.T1MethodLbl.Layout.Column = 1;
            app.T1MethodLbl.Tag = 'role:textDark';
            app.T1MethodLbl.Text = 'Phương pháp:';

            % Create T1MethodDD
            app.T1MethodDD = uidropdown(app.T1InputGrid);
            app.T1MethodDD.Items = {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung', 'Dây cung (Illinois)', 'Cát tuyến (Secant)'};
            app.T1MethodDD.ValueChangedFcn = createCallbackFcn(app, @T1MethodChanged, true);
            app.T1MethodDD.FontName = 'Segoe UI';
            app.T1MethodDD.FontSize = 10.5;
            app.T1MethodDD.FontColor = [0.059 0.09 0.165];
            app.T1MethodDD.BackgroundColor = [1 1 1];
            app.T1MethodDD.Layout.Row = 6;
            app.T1MethodDD.Layout.Column = 2;
            app.T1MethodDD.Tag = 'role:input';
            app.T1MethodDD.Value = 'Chia đôi';
            app.T1MethodDD.Tooltip = {'Gồm 4 phương pháp cốt lõi và 2 phương pháp tăng tốc (Illinois, Cát tuyến)'};

            % Create T1AutoPhiCB
            app.T1AutoPhiCB = uicheckbox(app.T1InputGrid);
            app.T1AutoPhiCB.ValueChangedFcn = createCallbackFcn(app, @T1AutoPhiChanged, true);
            app.T1AutoPhiCB.Text = 'Tự động tạo φ(x) = x - λ·f(x) (cho Lặp đơn)';
            app.T1AutoPhiCB.FontName = 'Segoe UI';
            app.T1AutoPhiCB.FontSize = 10;
            app.T1AutoPhiCB.FontColor = [0.059 0.09 0.165];
            app.T1AutoPhiCB.Layout.Row = 7;
            app.T1AutoPhiCB.Layout.Column = [1 2];
            app.T1AutoPhiCB.Tag = 'role:textDark';
            app.T1AutoPhiCB.Value = true;
            app.T1AutoPhiCB.Tooltip = {'Tự chọn hệ số λ tối ưu theo đạo hàm trên [a, b] để thỏa điều kiện co |φ''(x)| < 1'};

            % Create T1PhiLbl
            app.T1PhiLbl = uilabel(app.T1InputGrid);
            app.T1PhiLbl.HorizontalAlignment = 'left';
            app.T1PhiLbl.FontName = 'Segoe UI';
            app.T1PhiLbl.FontSize = 10.5;
            app.T1PhiLbl.FontWeight = 'bold';
            app.T1PhiLbl.FontColor = [0.059 0.09 0.165];
            app.T1PhiLbl.Layout.Row = 8;
            app.T1PhiLbl.Layout.Column = 1;
            app.T1PhiLbl.Tag = 'role:textDark';
            app.T1PhiLbl.Text = 'Hàm lặp φ(x):';

            % Create T1PhiEdit
            app.T1PhiEdit = uieditfield(app.T1InputGrid, 'text');
            app.T1PhiEdit.FontName = 'Consolas';
            app.T1PhiEdit.FontSize = 10.5;
            app.T1PhiEdit.FontColor = [0.059 0.09 0.165];
            app.T1PhiEdit.BackgroundColor = [1 1 1];
            app.T1PhiEdit.Layout.Row = 8;
            app.T1PhiEdit.Layout.Column = 2;
            app.T1PhiEdit.Tag = 'role:input';
            app.T1PhiEdit.Value = 'sin(x) + 0.25';
            app.T1PhiEdit.Tooltip = {'Khi bật Tự động, ô này hiển thị công thức φ(x) thực tế vừa được sinh'};

            % Create T1PlotModeLbl
            app.T1PlotModeLbl = uilabel(app.T1InputGrid);
            app.T1PlotModeLbl.HorizontalAlignment = 'left';
            app.T1PlotModeLbl.FontName = 'Segoe UI';
            app.T1PlotModeLbl.FontSize = 10.5;
            app.T1PlotModeLbl.FontWeight = 'bold';
            app.T1PlotModeLbl.FontColor = [0.059 0.09 0.165];
            app.T1PlotModeLbl.Layout.Row = 9;
            app.T1PlotModeLbl.Layout.Column = 1;
            app.T1PlotModeLbl.Tag = 'role:textDark';
            app.T1PlotModeLbl.Text = 'Kiểu đồ thị:';

            % Create T1PlotModeDD
            app.T1PlotModeDD = uidropdown(app.T1InputGrid);
            app.T1PlotModeDD.Items = {'Đồ thị f(x)', 'Hội tụ log10|e_k|'};
            app.T1PlotModeDD.ValueChangedFcn = createCallbackFcn(app, @T1PlotModeChanged, true);
            app.T1PlotModeDD.FontName = 'Segoe UI';
            app.T1PlotModeDD.FontSize = 10.5;
            app.T1PlotModeDD.FontColor = [0.059 0.09 0.165];
            app.T1PlotModeDD.BackgroundColor = [1 1 1];
            app.T1PlotModeDD.Layout.Row = 9;
            app.T1PlotModeDD.Layout.Column = 2;
            app.T1PlotModeDD.Tag = 'role:input';
            app.T1PlotModeDD.Value = 'Đồ thị f(x)';
            app.T1PlotModeDD.Tooltip = {'Chuyển đổi tức thì giữa đồ thị hàm số f(x) và đường cong hội tụ sai số log10|e_k|'};

            % Create T1CalcBtn
            app.T1CalcBtn = uibutton(app.T1InputGrid, 'push');
            app.T1CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T1CalcPushed, true);
            app.T1CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T1CalcBtn.FontName = 'Segoe UI';
            app.T1CalcBtn.FontSize = 11;
            app.T1CalcBtn.FontWeight = 'bold';
            app.T1CalcBtn.FontColor = [1 1 1];
            app.T1CalcBtn.Layout.Row = 10;
            app.T1CalcBtn.Layout.Column = [1 2];
            app.T1CalcBtn.Tag = 'role:btnPrimary';
            app.T1CalcBtn.Text = 'Tìm nghiệm (Ctrl+Enter)';
            app.T1CalcBtn.Tooltip = {'Chạy phương pháp tìm nghiệm đang chọn (phím tắt Ctrl+Enter)'};

            % Create T1CompareBtn
            app.T1CompareBtn = uibutton(app.T1InputGrid, 'push');
            app.T1CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ComparePushed, true);
            app.T1CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T1CompareBtn.FontName = 'Segoe UI';
            app.T1CompareBtn.FontSize = 11;
            app.T1CompareBtn.FontWeight = 'bold';
            app.T1CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T1CompareBtn.Layout.Row = 11;
            app.T1CompareBtn.Layout.Column = [1 2];
            app.T1CompareBtn.Tag = 'role:btnSecondary';
            app.T1CompareBtn.Text = 'So sánh cả 6 phương pháp';
            app.T1CompareBtn.Tooltip = {'Chạy song song cả 6 phương pháp và so sánh tốc độ hội tụ trên cùng [a, b]'};

            % Create T1ClearBtn
            app.T1ClearBtn = uibutton(app.T1InputGrid, 'push');
            app.T1ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ClearPushed, true);
            app.T1ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T1ClearBtn.FontName = 'Segoe UI';
            app.T1ClearBtn.FontSize = 11;
            app.T1ClearBtn.FontWeight = 'normal';
            app.T1ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T1ClearBtn.Layout.Row = 12;
            app.T1ClearBtn.Layout.Column = [1 2];
            app.T1ClearBtn.Tag = 'role:btnNeutral';
            app.T1ClearBtn.Text = 'Xóa kết quả';

            % Create T1HintLbl
            app.T1HintLbl = uilabel(app.T1InputGrid);
            app.T1HintLbl.VerticalAlignment = 'top';
            app.T1HintLbl.WordWrap = 'on';
            app.T1HintLbl.FontName = 'Segoe UI';
            app.T1HintLbl.FontSize = 9.2;
            app.T1HintLbl.FontColor = [0.278 0.333 0.412];
            app.T1HintLbl.Layout.Row = 13;
            app.T1HintLbl.Layout.Column = [1 2];
            app.T1HintLbl.Tag = 'role:textMuted';
            app.T1HintLbl.Text = ['Cú pháp: sin, cos, tan, ln, lg, sqrt, e^x, pi, 2x^2, 3sin(x), hoặc LHS = RHS.' newline 'Mẹo: dùng "So sánh cả 6 phương pháp" rồi chuyển sang "Hội tụ log10|e_k|" để quan sát tốc độ hội tụ bậc 1 / 1.62 / 2.'];

            % Create T1RightGrid
            app.T1RightGrid = uigridlayout(app.T1Grid);
            app.T1RightGrid.ColumnWidth = {'1x'};
            app.T1RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T1RightGrid.ColumnSpacing = 8;
            app.T1RightGrid.RowSpacing = 8;
            app.T1RightGrid.Padding = [0 0 0 0];
            app.T1RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T1RightGrid.Tag = 'role:canvas';
            app.T1RightGrid.Layout.Row = 1;
            app.T1RightGrid.Layout.Column = 2;

            % Create T1KpiGrid
            app.T1KpiGrid = uigridlayout(app.T1RightGrid);
            app.T1KpiGrid.ColumnWidth = {'1.15x', '0.95x', '1.25x'};
            app.T1KpiGrid.RowHeight = {'1x'};
            app.T1KpiGrid.ColumnSpacing = 8;
            app.T1KpiGrid.RowSpacing = 0;
            app.T1KpiGrid.Padding = [0 0 0 0];
            app.T1KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T1KpiGrid.Tag = 'role:canvas';
            app.T1KpiGrid.Layout.Row = 1;
            app.T1KpiGrid.Layout.Column = 1;

            % Create T1KpiRootPanel
            app.T1KpiRootPanel = uipanel(app.T1KpiGrid);
            app.T1KpiRootPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1KpiRootPanel.BorderType = 'line';
            app.T1KpiRootPanel.Title = '';
            app.T1KpiRootPanel.BackgroundColor = [0.937 0.965 1];
            app.T1KpiRootPanel.FontName = 'Segoe UI';
            app.T1KpiRootPanel.FontWeight = 'bold';
            app.T1KpiRootPanel.FontSize = 11;
            app.T1KpiRootPanel.Layout.Row = 1;
            app.T1KpiRootPanel.Layout.Column = 1;
            app.T1KpiRootPanel.Tag = 'role:kpiCard';

            % Create T1KpiRootGrid
            app.T1KpiRootGrid = uigridlayout(app.T1KpiRootPanel);
            app.T1KpiRootGrid.ColumnWidth = {'1x'};
            app.T1KpiRootGrid.RowHeight = {20, '1x'};
            app.T1KpiRootGrid.ColumnSpacing = 0;
            app.T1KpiRootGrid.RowSpacing = 2;
            app.T1KpiRootGrid.Padding = [10 6 10 6];
            app.T1KpiRootGrid.BackgroundColor = [0.937 0.965 1];
            app.T1KpiRootGrid.Tag = 'role:kpiCard';

            % Create T1KpiRootTitle
            app.T1KpiRootTitle = uilabel(app.T1KpiRootGrid);
            app.T1KpiRootTitle.HorizontalAlignment = 'left';
            app.T1KpiRootTitle.FontName = 'Segoe UI';
            app.T1KpiRootTitle.FontSize = 9.5;
            app.T1KpiRootTitle.FontWeight = 'bold';
            app.T1KpiRootTitle.FontColor = [0.278 0.333 0.412];
            app.T1KpiRootTitle.Layout.Row = 1;
            app.T1KpiRootTitle.Layout.Column = 1;
            app.T1KpiRootTitle.Tag = 'role:kpiTitle';
            app.T1KpiRootTitle.Text = 'Nghiệm gần đúng x*';

            % Create T1KpiRootVal
            app.T1KpiRootVal = uilabel(app.T1KpiRootGrid);
            app.T1KpiRootVal.FontName = 'Consolas';
            app.T1KpiRootVal.FontSize = 13.5;
            app.T1KpiRootVal.FontWeight = 'bold';
            app.T1KpiRootVal.FontColor = [0.059 0.165 0.373];
            app.T1KpiRootVal.Layout.Row = 2;
            app.T1KpiRootVal.Layout.Column = 1;
            app.T1KpiRootVal.Tag = 'role:kpiVal';
            app.T1KpiRootVal.Text = '—';

            % Create T1KpiIterPanel
            app.T1KpiIterPanel = uipanel(app.T1KpiGrid);
            app.T1KpiIterPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1KpiIterPanel.BorderType = 'line';
            app.T1KpiIterPanel.Title = '';
            app.T1KpiIterPanel.BackgroundColor = [0.937 0.965 1];
            app.T1KpiIterPanel.FontName = 'Segoe UI';
            app.T1KpiIterPanel.FontWeight = 'bold';
            app.T1KpiIterPanel.FontSize = 11;
            app.T1KpiIterPanel.Layout.Row = 1;
            app.T1KpiIterPanel.Layout.Column = 2;
            app.T1KpiIterPanel.Tag = 'role:kpiCard';

            % Create T1KpiIterGrid
            app.T1KpiIterGrid = uigridlayout(app.T1KpiIterPanel);
            app.T1KpiIterGrid.ColumnWidth = {'1x'};
            app.T1KpiIterGrid.RowHeight = {20, '1x'};
            app.T1KpiIterGrid.ColumnSpacing = 0;
            app.T1KpiIterGrid.RowSpacing = 2;
            app.T1KpiIterGrid.Padding = [10 6 10 6];
            app.T1KpiIterGrid.BackgroundColor = [0.937 0.965 1];
            app.T1KpiIterGrid.Tag = 'role:kpiCard';

            % Create T1KpiIterTitle
            app.T1KpiIterTitle = uilabel(app.T1KpiIterGrid);
            app.T1KpiIterTitle.HorizontalAlignment = 'left';
            app.T1KpiIterTitle.FontName = 'Segoe UI';
            app.T1KpiIterTitle.FontSize = 9.5;
            app.T1KpiIterTitle.FontWeight = 'bold';
            app.T1KpiIterTitle.FontColor = [0.278 0.333 0.412];
            app.T1KpiIterTitle.Layout.Row = 1;
            app.T1KpiIterTitle.Layout.Column = 1;
            app.T1KpiIterTitle.Tag = 'role:kpiTitle';
            app.T1KpiIterTitle.Text = 'Số bước lặp n';

            % Create T1KpiIterVal
            app.T1KpiIterVal = uilabel(app.T1KpiIterGrid);
            app.T1KpiIterVal.FontName = 'Consolas';
            app.T1KpiIterVal.FontSize = 13.5;
            app.T1KpiIterVal.FontWeight = 'bold';
            app.T1KpiIterVal.FontColor = [0.059 0.165 0.373];
            app.T1KpiIterVal.Layout.Row = 2;
            app.T1KpiIterVal.Layout.Column = 1;
            app.T1KpiIterVal.Tag = 'role:kpiVal';
            app.T1KpiIterVal.Text = '—';

            % Create T1KpiErrPanel
            app.T1KpiErrPanel = uipanel(app.T1KpiGrid);
            app.T1KpiErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1KpiErrPanel.BorderType = 'line';
            app.T1KpiErrPanel.Title = '';
            app.T1KpiErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T1KpiErrPanel.FontName = 'Segoe UI';
            app.T1KpiErrPanel.FontWeight = 'bold';
            app.T1KpiErrPanel.FontSize = 11;
            app.T1KpiErrPanel.Layout.Row = 1;
            app.T1KpiErrPanel.Layout.Column = 3;
            app.T1KpiErrPanel.Tag = 'role:kpiCard';

            % Create T1KpiErrGrid
            app.T1KpiErrGrid = uigridlayout(app.T1KpiErrPanel);
            app.T1KpiErrGrid.ColumnWidth = {'1x'};
            app.T1KpiErrGrid.RowHeight = {20, '1x'};
            app.T1KpiErrGrid.ColumnSpacing = 0;
            app.T1KpiErrGrid.RowSpacing = 2;
            app.T1KpiErrGrid.Padding = [10 6 10 6];
            app.T1KpiErrGrid.BackgroundColor = [0.937 0.965 1];
            app.T1KpiErrGrid.Tag = 'role:kpiCard';

            % Create T1KpiErrTitle
            app.T1KpiErrTitle = uilabel(app.T1KpiErrGrid);
            app.T1KpiErrTitle.HorizontalAlignment = 'left';
            app.T1KpiErrTitle.FontName = 'Segoe UI';
            app.T1KpiErrTitle.FontSize = 9.5;
            app.T1KpiErrTitle.FontWeight = 'bold';
            app.T1KpiErrTitle.FontColor = [0.278 0.333 0.412];
            app.T1KpiErrTitle.Layout.Row = 1;
            app.T1KpiErrTitle.Layout.Column = 1;
            app.T1KpiErrTitle.Tag = 'role:kpiTitle';
            app.T1KpiErrTitle.Text = '|f(x*)|  &  Sai số bước cuối';

            % Create T1KpiErrVal
            app.T1KpiErrVal = uilabel(app.T1KpiErrGrid);
            app.T1KpiErrVal.FontName = 'Consolas';
            app.T1KpiErrVal.FontSize = 13.5;
            app.T1KpiErrVal.FontWeight = 'bold';
            app.T1KpiErrVal.FontColor = [0.059 0.165 0.373];
            app.T1KpiErrVal.Layout.Row = 2;
            app.T1KpiErrVal.Layout.Column = 1;
            app.T1KpiErrVal.Tag = 'role:kpiVal';
            app.T1KpiErrVal.Text = '—';

            % Create T1StatusGrid
            app.T1StatusGrid = uigridlayout(app.T1RightGrid);
            app.T1StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T1StatusGrid.RowHeight = {'1x'};
            app.T1StatusGrid.ColumnSpacing = 6;
            app.T1StatusGrid.RowSpacing = 0;
            app.T1StatusGrid.Padding = [0 0 0 0];
            app.T1StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T1StatusGrid.Tag = 'role:canvas';
            app.T1StatusGrid.Layout.Row = 2;
            app.T1StatusGrid.Layout.Column = 1;

            % Create T1NoteLbl
            app.T1NoteLbl = uilabel(app.T1StatusGrid);
            app.T1NoteLbl.VerticalAlignment = 'top';
            app.T1NoteLbl.WordWrap = 'on';
            app.T1NoteLbl.FontName = 'Segoe UI';
            app.T1NoteLbl.FontSize = 9.5;
            app.T1NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T1NoteLbl.Layout.Row = 1;
            app.T1NoteLbl.Layout.Column = 1;
            app.T1NoteLbl.Tag = 'role:note';
            app.T1NoteLbl.Text = 'Nhấn "Tìm nghiệm" (Ctrl+Enter) hoặc "So sánh cả 6 phương pháp" để bắt đầu.';

            % Create T1ExportHtmlBtn
            app.T1ExportHtmlBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ExportHtmlPushed, true);
            app.T1ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T1ExportHtmlBtn.FontName = 'Segoe UI';
            app.T1ExportHtmlBtn.FontSize = 9.5;
            app.T1ExportHtmlBtn.FontWeight = 'bold';
            app.T1ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T1ExportHtmlBtn.Layout.Row = 1;
            app.T1ExportHtmlBtn.Layout.Column = 2;
            app.T1ExportHtmlBtn.Tag = 'role:btnExport';
            app.T1ExportHtmlBtn.Text = 'Xuất HTML';
            app.T1ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T1ExportPngBtn
            app.T1ExportPngBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ExportPngPushed, true);
            app.T1ExportPngBtn.BackgroundColor = [1 1 1];
            app.T1ExportPngBtn.FontName = 'Segoe UI';
            app.T1ExportPngBtn.FontSize = 9.5;
            app.T1ExportPngBtn.FontWeight = 'bold';
            app.T1ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T1ExportPngBtn.Layout.Row = 1;
            app.T1ExportPngBtn.Layout.Column = 3;
            app.T1ExportPngBtn.Tag = 'role:btnExport';
            app.T1ExportPngBtn.Text = 'Xuất PNG';
            app.T1ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T1ExportCsvBtn
            app.T1ExportCsvBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ExportCsvPushed, true);
            app.T1ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T1ExportCsvBtn.FontName = 'Segoe UI';
            app.T1ExportCsvBtn.FontSize = 9.5;
            app.T1ExportCsvBtn.FontWeight = 'bold';
            app.T1ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T1ExportCsvBtn.Layout.Row = 1;
            app.T1ExportCsvBtn.Layout.Column = 4;
            app.T1ExportCsvBtn.Tag = 'role:btnExport';
            app.T1ExportCsvBtn.Text = 'Xuất CSV';
            app.T1ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T1CopyBtn
            app.T1CopyBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T1CopyPushed, true);
            app.T1CopyBtn.BackgroundColor = [1 1 1];
            app.T1CopyBtn.FontName = 'Segoe UI';
            app.T1CopyBtn.FontSize = 9.5;
            app.T1CopyBtn.FontWeight = 'bold';
            app.T1CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T1CopyBtn.Layout.Row = 1;
            app.T1CopyBtn.Layout.Column = 5;
            app.T1CopyBtn.Tag = 'role:btnExport';
            app.T1CopyBtn.Text = 'Sao chép';
            app.T1CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T1AxesPanel
            app.T1AxesPanel = uipanel(app.T1RightGrid);
            app.T1AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1AxesPanel.BorderType = 'line';
            app.T1AxesPanel.Title = '';
            app.T1AxesPanel.BackgroundColor = [1 1 1];
            app.T1AxesPanel.FontName = 'Segoe UI';
            app.T1AxesPanel.FontWeight = 'bold';
            app.T1AxesPanel.FontSize = 11;
            app.T1AxesPanel.Layout.Row = 3;
            app.T1AxesPanel.Layout.Column = 1;
            app.T1AxesPanel.Tag = 'role:card';

            % Create T1AxesGrid
            app.T1AxesGrid = uigridlayout(app.T1AxesPanel);
            app.T1AxesGrid.ColumnWidth = {'1x'};
            app.T1AxesGrid.RowHeight = {'1x'};
            app.T1AxesGrid.ColumnSpacing = 0;
            app.T1AxesGrid.RowSpacing = 0;
            app.T1AxesGrid.Padding = [4 4 4 4];
            app.T1AxesGrid.BackgroundColor = [1 1 1];
            app.T1AxesGrid.Tag = 'role:card';

            % Create T1Axes
            app.T1Axes = uiaxes(app.T1AxesGrid);
            title(app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm')
            xlabel(app.T1Axes, 'x')
            ylabel(app.T1Axes, 'f(x)')
            app.T1Axes.FontName = 'Segoe UI';
            app.T1Axes.FontSize = 10;
            app.T1Axes.Color = [1 1 1];
            app.T1Axes.XColor = [0.059 0.09 0.165];
            app.T1Axes.YColor = [0.059 0.09 0.165];
            app.T1Axes.GridColor = [0.58 0.639 0.722];
            app.T1Axes.Box = 'on';
            app.T1Axes.XGrid = 'on';
            app.T1Axes.YGrid = 'on';
            app.T1Axes.GridAlpha = 0.25;
            app.T1Axes.Layout.Row = 1;
            app.T1Axes.Layout.Column = 1;
            app.T1Axes.Tag = 'role:axes';

            % Create T1Table
            app.T1Table = uitable(app.T1RightGrid);
            app.T1Table.ColumnName = {'Bước k', 'a / x(k-1)', 'b / x_k', 'c / f(x_k)', 'Sai số'};
            app.T1Table.ColumnWidth = {64, '1x', '1x', '1x', '1x'};
            app.T1Table.RowName = {};
            app.T1Table.FontName = 'Segoe UI';
            app.T1Table.FontSize = 10;
            app.T1Table.ForegroundColor = [0.059 0.09 0.165];
            app.T1Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T1Table.Layout.Row = 4;
            app.T1Table.Layout.Column = 1;
            app.T1Table.Tag = 'role:table';

            % Create Tab2NoiSuy
            app.Tab2NoiSuy = uitab(app.TabGroup);
            app.Tab2NoiSuy.Title = '2. Nội suy';
            app.Tab2NoiSuy.BackgroundColor = [0.945 0.961 0.976];
            app.Tab2NoiSuy.Tag = 'role:canvas';

            % Create T2Grid
            app.T2Grid = uigridlayout(app.Tab2NoiSuy);
            app.T2Grid.ColumnWidth = {365, '1x'};
            app.T2Grid.RowHeight = {'1x'};
            app.T2Grid.ColumnSpacing = 10;
            app.T2Grid.RowSpacing = 10;
            app.T2Grid.Padding = [10 10 10 10];
            app.T2Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T2Grid.Tag = 'role:canvas';

            % Create T2InputPanel
            app.T2InputPanel = uipanel(app.T2Grid);
            app.T2InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T2InputPanel.BorderType = 'line';
            app.T2InputPanel.Title = 'Dữ liệu mốc & Điểm cần nội suy';
            app.T2InputPanel.BackgroundColor = [1 1 1];
            app.T2InputPanel.FontName = 'Segoe UI';
            app.T2InputPanel.FontWeight = 'bold';
            app.T2InputPanel.FontSize = 11;
            app.T2InputPanel.Layout.Row = 1;
            app.T2InputPanel.Layout.Column = 1;
            app.T2InputPanel.Tag = 'role:card';

            % Create T2InputGrid
            app.T2InputGrid = uigridlayout(app.T2InputPanel);
            app.T2InputGrid.ColumnWidth = {108, '1x'};
            app.T2InputGrid.RowHeight = {26, 46, 46, 26, 26, 32, 30, 28, 18, '1x'};
            app.T2InputGrid.ColumnSpacing = 8;
            app.T2InputGrid.RowSpacing = 6;
            app.T2InputGrid.Padding = [10 8 10 8];
            app.T2InputGrid.BackgroundColor = [1 1 1];
            app.T2InputGrid.Tag = 'role:card';

            % Create T2PresetLbl
            app.T2PresetLbl = uilabel(app.T2InputGrid);
            app.T2PresetLbl.HorizontalAlignment = 'left';
            app.T2PresetLbl.FontName = 'Segoe UI';
            app.T2PresetLbl.FontSize = 10.5;
            app.T2PresetLbl.FontWeight = 'bold';
            app.T2PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T2PresetLbl.Layout.Row = 1;
            app.T2PresetLbl.Layout.Column = 1;
            app.T2PresetLbl.Tag = 'role:textDark';
            app.T2PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T2PresetDD
            app.T2PresetDD = uidropdown(app.T2InputGrid);
            app.T2PresetDD.Items = {'Lab5: Bảng sin(x) (4 mốc)', 'Đa thức bậc 3 lưới không đều', 'Hàm mũ e^x (5 mốc)', 'Hiện tượng Runge: 1/(1+25x^2) (11 mốc)'};
            app.T2PresetDD.ValueChangedFcn = createCallbackFcn(app, @T2PresetChanged, true);
            app.T2PresetDD.FontName = 'Segoe UI';
            app.T2PresetDD.FontSize = 10.5;
            app.T2PresetDD.FontColor = [0.059 0.09 0.165];
            app.T2PresetDD.BackgroundColor = [1 1 1];
            app.T2PresetDD.Layout.Row = 1;
            app.T2PresetDD.Layout.Column = 2;
            app.T2PresetDD.Tag = 'role:input';
            app.T2PresetDD.Value = 'Lab5: Bảng sin(x) (4 mốc)';
            app.T2PresetDD.Tooltip = {'Chọn bộ mốc mẫu; chọn Hiện tượng Runge để thấy ưu thế của Spline bậc 3'};

            % Create T2XLbl
            app.T2XLbl = uilabel(app.T2InputGrid);
            app.T2XLbl.HorizontalAlignment = 'left';
            app.T2XLbl.FontName = 'Segoe UI';
            app.T2XLbl.FontSize = 10.5;
            app.T2XLbl.FontWeight = 'bold';
            app.T2XLbl.FontColor = [0.059 0.09 0.165];
            app.T2XLbl.Layout.Row = 2;
            app.T2XLbl.Layout.Column = 1;
            app.T2XLbl.Tag = 'role:textDark';
            app.T2XLbl.Text = 'Mảng x:';

            % Create T2XEdit
            app.T2XEdit = uitextarea(app.T2InputGrid);
            app.T2XEdit.Editable = 'on';
            app.T2XEdit.FontName = 'Consolas';
            app.T2XEdit.FontSize = 10;
            app.T2XEdit.FontColor = [0.059 0.09 0.165];
            app.T2XEdit.BackgroundColor = [1 1 1];
            app.T2XEdit.Layout.Row = 2;
            app.T2XEdit.Layout.Column = 2;
            app.T2XEdit.Tag = 'role:input';
            app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};

            % Create T2YLbl
            app.T2YLbl = uilabel(app.T2InputGrid);
            app.T2YLbl.HorizontalAlignment = 'left';
            app.T2YLbl.FontName = 'Segoe UI';
            app.T2YLbl.FontSize = 10.5;
            app.T2YLbl.FontWeight = 'bold';
            app.T2YLbl.FontColor = [0.059 0.09 0.165];
            app.T2YLbl.Layout.Row = 3;
            app.T2YLbl.Layout.Column = 1;
            app.T2YLbl.Tag = 'role:textDark';
            app.T2YLbl.Text = 'Mảng y:';

            % Create T2YEdit
            app.T2YEdit = uitextarea(app.T2InputGrid);
            app.T2YEdit.Editable = 'on';
            app.T2YEdit.FontName = 'Consolas';
            app.T2YEdit.FontSize = 10;
            app.T2YEdit.FontColor = [0.059 0.09 0.165];
            app.T2YEdit.BackgroundColor = [1 1 1];
            app.T2YEdit.Layout.Row = 3;
            app.T2YEdit.Layout.Column = 2;
            app.T2YEdit.Tag = 'role:input';
            app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};

            % Create T2XqLbl
            app.T2XqLbl = uilabel(app.T2InputGrid);
            app.T2XqLbl.HorizontalAlignment = 'left';
            app.T2XqLbl.FontName = 'Segoe UI';
            app.T2XqLbl.FontSize = 10.5;
            app.T2XqLbl.FontWeight = 'bold';
            app.T2XqLbl.FontColor = [0.059 0.09 0.165];
            app.T2XqLbl.Layout.Row = 4;
            app.T2XqLbl.Layout.Column = 1;
            app.T2XqLbl.Tag = 'role:textDark';
            app.T2XqLbl.Text = 'Điểm tính x*:';

            % Create T2XqEdit
            app.T2XqEdit = uieditfield(app.T2InputGrid, 'numeric');
            app.T2XqEdit.ValueDisplayFormat = '%.8g';
            app.T2XqEdit.FontName = 'Consolas';
            app.T2XqEdit.FontSize = 11;
            app.T2XqEdit.FontColor = [0.059 0.09 0.165];
            app.T2XqEdit.BackgroundColor = [1 1 1];
            app.T2XqEdit.Layout.Row = 4;
            app.T2XqEdit.Layout.Column = 2;
            app.T2XqEdit.Tag = 'role:input';
            app.T2XqEdit.Value = 0.14;

            % Create T2MethodLbl
            app.T2MethodLbl = uilabel(app.T2InputGrid);
            app.T2MethodLbl.HorizontalAlignment = 'left';
            app.T2MethodLbl.FontName = 'Segoe UI';
            app.T2MethodLbl.FontSize = 10.5;
            app.T2MethodLbl.FontWeight = 'bold';
            app.T2MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T2MethodLbl.Layout.Row = 5;
            app.T2MethodLbl.Layout.Column = 1;
            app.T2MethodLbl.Tag = 'role:textDark';
            app.T2MethodLbl.Text = 'Phương pháp:';

            % Create T2MethodDD
            app.T2MethodDD = uidropdown(app.T2InputGrid);
            app.T2MethodDD.Items = {'Nội suy Newton', 'Nội suy Lagrange', 'Spline bậc 3 tự nhiên'};
            app.T2MethodDD.FontName = 'Segoe UI';
            app.T2MethodDD.FontSize = 10.5;
            app.T2MethodDD.FontColor = [0.059 0.09 0.165];
            app.T2MethodDD.BackgroundColor = [1 1 1];
            app.T2MethodDD.Layout.Row = 5;
            app.T2MethodDD.Layout.Column = 2;
            app.T2MethodDD.Tag = 'role:input';
            app.T2MethodDD.Value = 'Nội suy Newton';
            app.T2MethodDD.Tooltip = {'Newton & Lagrange cho đa thức toàn cục; Spline bậc 3 trơn C² chống dao động biên'};

            % Create T2CalcBtn
            app.T2CalcBtn = uibutton(app.T2InputGrid, 'push');
            app.T2CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T2CalcPushed, true);
            app.T2CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T2CalcBtn.FontName = 'Segoe UI';
            app.T2CalcBtn.FontSize = 11;
            app.T2CalcBtn.FontWeight = 'bold';
            app.T2CalcBtn.FontColor = [1 1 1];
            app.T2CalcBtn.Layout.Row = 6;
            app.T2CalcBtn.Layout.Column = [1 2];
            app.T2CalcBtn.Tag = 'role:btnPrimary';
            app.T2CalcBtn.Text = 'Tính nội suy & Biểu thức (Ctrl+Enter)';
            app.T2CalcBtn.Tooltip = {'Tính giá trị tại x*, hiển thị đa thức hoặc các đoạn Spline bậc 3'};

            % Create T2CompareBtn
            app.T2CompareBtn = uibutton(app.T2InputGrid, 'push');
            app.T2CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ComparePushed, true);
            app.T2CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T2CompareBtn.FontName = 'Segoe UI';
            app.T2CompareBtn.FontSize = 11;
            app.T2CompareBtn.FontWeight = 'bold';
            app.T2CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T2CompareBtn.Layout.Row = 7;
            app.T2CompareBtn.Layout.Column = [1 2];
            app.T2CompareBtn.Tag = 'role:btnSecondary';
            app.T2CompareBtn.Text = 'So sánh Newton, Lagrange & Spline';
            app.T2CompareBtn.Tooltip = {'Vẽ chồng cả 3 đường cong nội suy để đối chiếu trực quan'};

            % Create T2ToolGrid
            app.T2ToolGrid = uigridlayout(app.T2InputGrid);
            app.T2ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T2ToolGrid.RowHeight = {'1x'};
            app.T2ToolGrid.ColumnSpacing = 8;
            app.T2ToolGrid.RowSpacing = 0;
            app.T2ToolGrid.Padding = [0 0 0 0];
            app.T2ToolGrid.BackgroundColor = [1 1 1];
            app.T2ToolGrid.Tag = 'role:card';
            app.T2ToolGrid.Layout.Row = 8;
            app.T2ToolGrid.Layout.Column = [1 2];

            % Create T2ImportBtn
            app.T2ImportBtn = uibutton(app.T2ToolGrid, 'push');
            app.T2ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ImportPushed, true);
            app.T2ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T2ImportBtn.FontName = 'Segoe UI';
            app.T2ImportBtn.FontSize = 11;
            app.T2ImportBtn.FontWeight = 'normal';
            app.T2ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T2ImportBtn.Layout.Row = 1;
            app.T2ImportBtn.Layout.Column = 1;
            app.T2ImportBtn.Tag = 'role:btnNeutral';
            app.T2ImportBtn.Text = 'Nhập CSV/Excel';
            app.T2ImportBtn.Tooltip = {'Đọc cặp mảng (x, y) từ tệp .csv, .txt, .tsv, .xlsx hoặc .xls'};

            % Create T2ClearBtn
            app.T2ClearBtn = uibutton(app.T2ToolGrid, 'push');
            app.T2ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ClearPushed, true);
            app.T2ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T2ClearBtn.FontName = 'Segoe UI';
            app.T2ClearBtn.FontSize = 11;
            app.T2ClearBtn.FontWeight = 'normal';
            app.T2ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T2ClearBtn.Layout.Row = 1;
            app.T2ClearBtn.Layout.Column = 2;
            app.T2ClearBtn.Tag = 'role:btnNeutral';
            app.T2ClearBtn.Text = 'Xóa kết quả';

            % Create T2PolyTitleLbl
            app.T2PolyTitleLbl = uilabel(app.T2InputGrid);
            app.T2PolyTitleLbl.HorizontalAlignment = 'left';
            app.T2PolyTitleLbl.FontName = 'Segoe UI';
            app.T2PolyTitleLbl.FontSize = 10;
            app.T2PolyTitleLbl.FontWeight = 'bold';
            app.T2PolyTitleLbl.FontColor = [0.059 0.165 0.373];
            app.T2PolyTitleLbl.Layout.Row = 9;
            app.T2PolyTitleLbl.Layout.Column = [1 2];
            app.T2PolyTitleLbl.Tag = 'role:textAccent';
            app.T2PolyTitleLbl.Text = 'Đa thức nội suy P(x) / Các đoạn Spline:';

            % Create T2PolyArea
            app.T2PolyArea = uitextarea(app.T2InputGrid);
            app.T2PolyArea.Editable = 'off';
            app.T2PolyArea.FontName = 'Consolas';
            app.T2PolyArea.FontSize = 9.5;
            app.T2PolyArea.FontColor = [0.059 0.09 0.165];
            app.T2PolyArea.BackgroundColor = [0.973 0.98 0.988];
            app.T2PolyArea.Layout.Row = 10;
            app.T2PolyArea.Layout.Column = [1 2];
            app.T2PolyArea.Tag = 'role:readonly';
            app.T2PolyArea.Value = {'Chưa tính nội suy.'};

            % Create T2RightGrid
            app.T2RightGrid = uigridlayout(app.T2Grid);
            app.T2RightGrid.ColumnWidth = {'1x'};
            app.T2RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T2RightGrid.ColumnSpacing = 8;
            app.T2RightGrid.RowSpacing = 8;
            app.T2RightGrid.Padding = [0 0 0 0];
            app.T2RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2RightGrid.Tag = 'role:canvas';
            app.T2RightGrid.Layout.Row = 1;
            app.T2RightGrid.Layout.Column = 2;

            % Create T2KpiGrid
            app.T2KpiGrid = uigridlayout(app.T2RightGrid);
            app.T2KpiGrid.ColumnWidth = {'1.25x', '0.85x', '1.15x'};
            app.T2KpiGrid.RowHeight = {'1x'};
            app.T2KpiGrid.ColumnSpacing = 8;
            app.T2KpiGrid.RowSpacing = 0;
            app.T2KpiGrid.Padding = [0 0 0 0];
            app.T2KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2KpiGrid.Tag = 'role:canvas';
            app.T2KpiGrid.Layout.Row = 1;
            app.T2KpiGrid.Layout.Column = 1;

            % Create T2KpiValPanel
            app.T2KpiValPanel = uipanel(app.T2KpiGrid);
            app.T2KpiValPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2KpiValPanel.BorderType = 'line';
            app.T2KpiValPanel.Title = '';
            app.T2KpiValPanel.BackgroundColor = [0.937 0.965 1];
            app.T2KpiValPanel.FontName = 'Segoe UI';
            app.T2KpiValPanel.FontWeight = 'bold';
            app.T2KpiValPanel.FontSize = 11;
            app.T2KpiValPanel.Layout.Row = 1;
            app.T2KpiValPanel.Layout.Column = 1;
            app.T2KpiValPanel.Tag = 'role:kpiCard';

            % Create T2KpiValGrid
            app.T2KpiValGrid = uigridlayout(app.T2KpiValPanel);
            app.T2KpiValGrid.ColumnWidth = {'1x'};
            app.T2KpiValGrid.RowHeight = {20, '1x'};
            app.T2KpiValGrid.ColumnSpacing = 0;
            app.T2KpiValGrid.RowSpacing = 2;
            app.T2KpiValGrid.Padding = [10 6 10 6];
            app.T2KpiValGrid.BackgroundColor = [0.937 0.965 1];
            app.T2KpiValGrid.Tag = 'role:kpiCard';

            % Create T2KpiValTitle
            app.T2KpiValTitle = uilabel(app.T2KpiValGrid);
            app.T2KpiValTitle.HorizontalAlignment = 'left';
            app.T2KpiValTitle.FontName = 'Segoe UI';
            app.T2KpiValTitle.FontSize = 9.5;
            app.T2KpiValTitle.FontWeight = 'bold';
            app.T2KpiValTitle.FontColor = [0.278 0.333 0.412];
            app.T2KpiValTitle.Layout.Row = 1;
            app.T2KpiValTitle.Layout.Column = 1;
            app.T2KpiValTitle.Tag = 'role:kpiTitle';
            app.T2KpiValTitle.Text = 'Giá trị nội suy P(x*)';

            % Create T2KpiValVal
            app.T2KpiValVal = uilabel(app.T2KpiValGrid);
            app.T2KpiValVal.FontName = 'Consolas';
            app.T2KpiValVal.FontSize = 13.5;
            app.T2KpiValVal.FontWeight = 'bold';
            app.T2KpiValVal.FontColor = [0.059 0.165 0.373];
            app.T2KpiValVal.Layout.Row = 2;
            app.T2KpiValVal.Layout.Column = 1;
            app.T2KpiValVal.Tag = 'role:kpiVal';
            app.T2KpiValVal.Text = '—';

            % Create T2KpiDegPanel
            app.T2KpiDegPanel = uipanel(app.T2KpiGrid);
            app.T2KpiDegPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2KpiDegPanel.BorderType = 'line';
            app.T2KpiDegPanel.Title = '';
            app.T2KpiDegPanel.BackgroundColor = [0.937 0.965 1];
            app.T2KpiDegPanel.FontName = 'Segoe UI';
            app.T2KpiDegPanel.FontWeight = 'bold';
            app.T2KpiDegPanel.FontSize = 11;
            app.T2KpiDegPanel.Layout.Row = 1;
            app.T2KpiDegPanel.Layout.Column = 2;
            app.T2KpiDegPanel.Tag = 'role:kpiCard';

            % Create T2KpiDegGrid
            app.T2KpiDegGrid = uigridlayout(app.T2KpiDegPanel);
            app.T2KpiDegGrid.ColumnWidth = {'1x'};
            app.T2KpiDegGrid.RowHeight = {20, '1x'};
            app.T2KpiDegGrid.ColumnSpacing = 0;
            app.T2KpiDegGrid.RowSpacing = 2;
            app.T2KpiDegGrid.Padding = [10 6 10 6];
            app.T2KpiDegGrid.BackgroundColor = [0.937 0.965 1];
            app.T2KpiDegGrid.Tag = 'role:kpiCard';

            % Create T2KpiDegTitle
            app.T2KpiDegTitle = uilabel(app.T2KpiDegGrid);
            app.T2KpiDegTitle.HorizontalAlignment = 'left';
            app.T2KpiDegTitle.FontName = 'Segoe UI';
            app.T2KpiDegTitle.FontSize = 9.5;
            app.T2KpiDegTitle.FontWeight = 'bold';
            app.T2KpiDegTitle.FontColor = [0.278 0.333 0.412];
            app.T2KpiDegTitle.Layout.Row = 1;
            app.T2KpiDegTitle.Layout.Column = 1;
            app.T2KpiDegTitle.Tag = 'role:kpiTitle';
            app.T2KpiDegTitle.Text = 'Bậc đa thức n';

            % Create T2KpiDegVal
            app.T2KpiDegVal = uilabel(app.T2KpiDegGrid);
            app.T2KpiDegVal.FontName = 'Consolas';
            app.T2KpiDegVal.FontSize = 13.5;
            app.T2KpiDegVal.FontWeight = 'bold';
            app.T2KpiDegVal.FontColor = [0.059 0.165 0.373];
            app.T2KpiDegVal.Layout.Row = 2;
            app.T2KpiDegVal.Layout.Column = 1;
            app.T2KpiDegVal.Tag = 'role:kpiVal';
            app.T2KpiDegVal.Text = '—';

            % Create T2KpiDiffPanel
            app.T2KpiDiffPanel = uipanel(app.T2KpiGrid);
            app.T2KpiDiffPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2KpiDiffPanel.BorderType = 'line';
            app.T2KpiDiffPanel.Title = '';
            app.T2KpiDiffPanel.BackgroundColor = [0.937 0.965 1];
            app.T2KpiDiffPanel.FontName = 'Segoe UI';
            app.T2KpiDiffPanel.FontWeight = 'bold';
            app.T2KpiDiffPanel.FontSize = 11;
            app.T2KpiDiffPanel.Layout.Row = 1;
            app.T2KpiDiffPanel.Layout.Column = 3;
            app.T2KpiDiffPanel.Tag = 'role:kpiCard';

            % Create T2KpiDiffGrid
            app.T2KpiDiffGrid = uigridlayout(app.T2KpiDiffPanel);
            app.T2KpiDiffGrid.ColumnWidth = {'1x'};
            app.T2KpiDiffGrid.RowHeight = {20, '1x'};
            app.T2KpiDiffGrid.ColumnSpacing = 0;
            app.T2KpiDiffGrid.RowSpacing = 2;
            app.T2KpiDiffGrid.Padding = [10 6 10 6];
            app.T2KpiDiffGrid.BackgroundColor = [0.937 0.965 1];
            app.T2KpiDiffGrid.Tag = 'role:kpiCard';

            % Create T2KpiDiffTitle
            app.T2KpiDiffTitle = uilabel(app.T2KpiDiffGrid);
            app.T2KpiDiffTitle.HorizontalAlignment = 'left';
            app.T2KpiDiffTitle.FontName = 'Segoe UI';
            app.T2KpiDiffTitle.FontSize = 9.5;
            app.T2KpiDiffTitle.FontWeight = 'bold';
            app.T2KpiDiffTitle.FontColor = [0.278 0.333 0.412];
            app.T2KpiDiffTitle.Layout.Row = 1;
            app.T2KpiDiffTitle.Layout.Column = 1;
            app.T2KpiDiffTitle.Tag = 'role:kpiTitle';
            app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';

            % Create T2KpiDiffVal
            app.T2KpiDiffVal = uilabel(app.T2KpiDiffGrid);
            app.T2KpiDiffVal.FontName = 'Consolas';
            app.T2KpiDiffVal.FontSize = 13.5;
            app.T2KpiDiffVal.FontWeight = 'bold';
            app.T2KpiDiffVal.FontColor = [0.059 0.165 0.373];
            app.T2KpiDiffVal.Layout.Row = 2;
            app.T2KpiDiffVal.Layout.Column = 1;
            app.T2KpiDiffVal.Tag = 'role:kpiVal';
            app.T2KpiDiffVal.Text = '—';

            % Create T2StatusGrid
            app.T2StatusGrid = uigridlayout(app.T2RightGrid);
            app.T2StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T2StatusGrid.RowHeight = {'1x'};
            app.T2StatusGrid.ColumnSpacing = 6;
            app.T2StatusGrid.RowSpacing = 0;
            app.T2StatusGrid.Padding = [0 0 0 0];
            app.T2StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2StatusGrid.Tag = 'role:canvas';
            app.T2StatusGrid.Layout.Row = 2;
            app.T2StatusGrid.Layout.Column = 1;

            % Create T2NoteLbl
            app.T2NoteLbl = uilabel(app.T2StatusGrid);
            app.T2NoteLbl.VerticalAlignment = 'top';
            app.T2NoteLbl.WordWrap = 'on';
            app.T2NoteLbl.FontName = 'Segoe UI';
            app.T2NoteLbl.FontSize = 9.5;
            app.T2NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T2NoteLbl.Layout.Row = 1;
            app.T2NoteLbl.Layout.Column = 1;
            app.T2NoteLbl.Tag = 'role:note';
            app.T2NoteLbl.Text = 'Hỗ trợ Newton, Lagrange (thuần số không cần Symbolic) và Spline bậc 3 tự nhiên.';

            % Create T2ExportHtmlBtn
            app.T2ExportHtmlBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ExportHtmlPushed, true);
            app.T2ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T2ExportHtmlBtn.FontName = 'Segoe UI';
            app.T2ExportHtmlBtn.FontSize = 9.5;
            app.T2ExportHtmlBtn.FontWeight = 'bold';
            app.T2ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T2ExportHtmlBtn.Layout.Row = 1;
            app.T2ExportHtmlBtn.Layout.Column = 2;
            app.T2ExportHtmlBtn.Tag = 'role:btnExport';
            app.T2ExportHtmlBtn.Text = 'Xuất HTML';
            app.T2ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T2ExportPngBtn
            app.T2ExportPngBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ExportPngPushed, true);
            app.T2ExportPngBtn.BackgroundColor = [1 1 1];
            app.T2ExportPngBtn.FontName = 'Segoe UI';
            app.T2ExportPngBtn.FontSize = 9.5;
            app.T2ExportPngBtn.FontWeight = 'bold';
            app.T2ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T2ExportPngBtn.Layout.Row = 1;
            app.T2ExportPngBtn.Layout.Column = 3;
            app.T2ExportPngBtn.Tag = 'role:btnExport';
            app.T2ExportPngBtn.Text = 'Xuất PNG';
            app.T2ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T2ExportCsvBtn
            app.T2ExportCsvBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ExportCsvPushed, true);
            app.T2ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T2ExportCsvBtn.FontName = 'Segoe UI';
            app.T2ExportCsvBtn.FontSize = 9.5;
            app.T2ExportCsvBtn.FontWeight = 'bold';
            app.T2ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T2ExportCsvBtn.Layout.Row = 1;
            app.T2ExportCsvBtn.Layout.Column = 4;
            app.T2ExportCsvBtn.Tag = 'role:btnExport';
            app.T2ExportCsvBtn.Text = 'Xuất CSV';
            app.T2ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T2CopyBtn
            app.T2CopyBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T2CopyPushed, true);
            app.T2CopyBtn.BackgroundColor = [1 1 1];
            app.T2CopyBtn.FontName = 'Segoe UI';
            app.T2CopyBtn.FontSize = 9.5;
            app.T2CopyBtn.FontWeight = 'bold';
            app.T2CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T2CopyBtn.Layout.Row = 1;
            app.T2CopyBtn.Layout.Column = 5;
            app.T2CopyBtn.Tag = 'role:btnExport';
            app.T2CopyBtn.Text = 'Sao chép';
            app.T2CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T2AxesPanel
            app.T2AxesPanel = uipanel(app.T2RightGrid);
            app.T2AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2AxesPanel.BorderType = 'line';
            app.T2AxesPanel.Title = '';
            app.T2AxesPanel.BackgroundColor = [1 1 1];
            app.T2AxesPanel.FontName = 'Segoe UI';
            app.T2AxesPanel.FontWeight = 'bold';
            app.T2AxesPanel.FontSize = 11;
            app.T2AxesPanel.Layout.Row = 3;
            app.T2AxesPanel.Layout.Column = 1;
            app.T2AxesPanel.Tag = 'role:card';

            % Create T2AxesGrid
            app.T2AxesGrid = uigridlayout(app.T2AxesPanel);
            app.T2AxesGrid.ColumnWidth = {'1x'};
            app.T2AxesGrid.RowHeight = {'1x'};
            app.T2AxesGrid.ColumnSpacing = 0;
            app.T2AxesGrid.RowSpacing = 0;
            app.T2AxesGrid.Padding = [4 4 4 4];
            app.T2AxesGrid.BackgroundColor = [1 1 1];
            app.T2AxesGrid.Tag = 'role:card';

            % Create T2Axes
            app.T2Axes = uiaxes(app.T2AxesGrid);
            title(app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu')
            xlabel(app.T2Axes, 'x')
            ylabel(app.T2Axes, 'y')
            app.T2Axes.FontName = 'Segoe UI';
            app.T2Axes.FontSize = 10;
            app.T2Axes.Color = [1 1 1];
            app.T2Axes.XColor = [0.059 0.09 0.165];
            app.T2Axes.YColor = [0.059 0.09 0.165];
            app.T2Axes.GridColor = [0.58 0.639 0.722];
            app.T2Axes.Box = 'on';
            app.T2Axes.XGrid = 'on';
            app.T2Axes.YGrid = 'on';
            app.T2Axes.GridAlpha = 0.25;
            app.T2Axes.Layout.Row = 1;
            app.T2Axes.Layout.Column = 1;
            app.T2Axes.Tag = 'role:axes';

            % Create T2Table
            app.T2Table = uitable(app.T2RightGrid);
            app.T2Table.ColumnName = {'x_i', 'f[x_i]', 'Tỷ hiệu bậc 1', 'Tỷ hiệu bậc 2', 'Tỷ hiệu bậc 3'};
            app.T2Table.ColumnWidth = {'1x', '1x', '1x', '1x', '1x'};
            app.T2Table.RowName = {};
            app.T2Table.FontName = 'Segoe UI';
            app.T2Table.FontSize = 10;
            app.T2Table.ForegroundColor = [0.059 0.09 0.165];
            app.T2Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T2Table.Layout.Row = 4;
            app.T2Table.Layout.Column = 1;
            app.T2Table.Tag = 'role:table';

            % Create Tab3HoiQuy
            app.Tab3HoiQuy = uitab(app.TabGroup);
            app.Tab3HoiQuy.Title = '3. Hồi quy';
            app.Tab3HoiQuy.BackgroundColor = [0.945 0.961 0.976];
            app.Tab3HoiQuy.Tag = 'role:canvas';

            % Create T3Grid
            app.T3Grid = uigridlayout(app.Tab3HoiQuy);
            app.T3Grid.ColumnWidth = {365, '1x'};
            app.T3Grid.RowHeight = {'1x'};
            app.T3Grid.ColumnSpacing = 10;
            app.T3Grid.RowSpacing = 10;
            app.T3Grid.Padding = [10 10 10 10];
            app.T3Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T3Grid.Tag = 'role:canvas';

            % Create T3InputPanel
            app.T3InputPanel = uipanel(app.T3Grid);
            app.T3InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T3InputPanel.BorderType = 'line';
            app.T3InputPanel.Title = 'Dữ liệu thực nghiệm & Mô hình hồi quy';
            app.T3InputPanel.BackgroundColor = [1 1 1];
            app.T3InputPanel.FontName = 'Segoe UI';
            app.T3InputPanel.FontWeight = 'bold';
            app.T3InputPanel.FontSize = 11;
            app.T3InputPanel.Layout.Row = 1;
            app.T3InputPanel.Layout.Column = 1;
            app.T3InputPanel.Tag = 'role:card';

            % Create T3InputGrid
            app.T3InputGrid = uigridlayout(app.T3InputPanel);
            app.T3InputGrid.ColumnWidth = {108, '1x'};
            app.T3InputGrid.RowHeight = {26, 44, 44, 26, 26, 26, 32, 30, 28, 18, 66, '1x'};
            app.T3InputGrid.ColumnSpacing = 8;
            app.T3InputGrid.RowSpacing = 5;
            app.T3InputGrid.Padding = [10 8 10 8];
            app.T3InputGrid.BackgroundColor = [1 1 1];
            app.T3InputGrid.Tag = 'role:card';

            % Create T3PresetLbl
            app.T3PresetLbl = uilabel(app.T3InputGrid);
            app.T3PresetLbl.HorizontalAlignment = 'left';
            app.T3PresetLbl.FontName = 'Segoe UI';
            app.T3PresetLbl.FontSize = 10.5;
            app.T3PresetLbl.FontWeight = 'bold';
            app.T3PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T3PresetLbl.Layout.Row = 1;
            app.T3PresetLbl.Layout.Column = 1;
            app.T3PresetLbl.Tag = 'role:textDark';
            app.T3PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T3PresetDD
            app.T3PresetDD = uidropdown(app.T3InputGrid);
            app.T3PresetDD.Items = {'Lab6 Bài 2: Hàm mũ a·x^b', 'Lab6 Bài 1: Hồi quy tuyến tính', 'Tăng trưởng: Hàm mũ e (a·e^(bx))', 'Bão hòa Michaelis-Menten', 'Parabol bậc 2 (có x âm)', 'Logarit: y = a + b·ln(x)', 'Chuỗi năm 2020-2025 (đa thức QR)'};
            app.T3PresetDD.ValueChangedFcn = createCallbackFcn(app, @T3PresetChanged, true);
            app.T3PresetDD.FontName = 'Segoe UI';
            app.T3PresetDD.FontSize = 10.5;
            app.T3PresetDD.FontColor = [0.059 0.09 0.165];
            app.T3PresetDD.BackgroundColor = [1 1 1];
            app.T3PresetDD.Layout.Row = 1;
            app.T3PresetDD.Layout.Column = 2;
            app.T3PresetDD.Tag = 'role:input';
            app.T3PresetDD.Value = 'Lab6 Bài 2: Hàm mũ a·x^b';
            app.T3PresetDD.Tooltip = {'Chọn bộ dữ liệu thực nghiệm mẫu để kiểm chứng từng mô hình'};

            % Create T3XLbl
            app.T3XLbl = uilabel(app.T3InputGrid);
            app.T3XLbl.HorizontalAlignment = 'left';
            app.T3XLbl.FontName = 'Segoe UI';
            app.T3XLbl.FontSize = 10.5;
            app.T3XLbl.FontWeight = 'bold';
            app.T3XLbl.FontColor = [0.059 0.09 0.165];
            app.T3XLbl.Layout.Row = 2;
            app.T3XLbl.Layout.Column = 1;
            app.T3XLbl.Tag = 'role:textDark';
            app.T3XLbl.Text = 'Mảng x:';

            % Create T3XEdit
            app.T3XEdit = uitextarea(app.T3InputGrid);
            app.T3XEdit.Editable = 'on';
            app.T3XEdit.FontName = 'Consolas';
            app.T3XEdit.FontSize = 10;
            app.T3XEdit.FontColor = [0.059 0.09 0.165];
            app.T3XEdit.BackgroundColor = [1 1 1];
            app.T3XEdit.Layout.Row = 2;
            app.T3XEdit.Layout.Column = 2;
            app.T3XEdit.Tag = 'role:input';
            app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};

            % Create T3YLbl
            app.T3YLbl = uilabel(app.T3InputGrid);
            app.T3YLbl.HorizontalAlignment = 'left';
            app.T3YLbl.FontName = 'Segoe UI';
            app.T3YLbl.FontSize = 10.5;
            app.T3YLbl.FontWeight = 'bold';
            app.T3YLbl.FontColor = [0.059 0.09 0.165];
            app.T3YLbl.Layout.Row = 3;
            app.T3YLbl.Layout.Column = 1;
            app.T3YLbl.Tag = 'role:textDark';
            app.T3YLbl.Text = 'Mảng y:';

            % Create T3YEdit
            app.T3YEdit = uitextarea(app.T3InputGrid);
            app.T3YEdit.Editable = 'on';
            app.T3YEdit.FontName = 'Consolas';
            app.T3YEdit.FontSize = 10;
            app.T3YEdit.FontColor = [0.059 0.09 0.165];
            app.T3YEdit.BackgroundColor = [1 1 1];
            app.T3YEdit.Layout.Row = 3;
            app.T3YEdit.Layout.Column = 2;
            app.T3YEdit.Tag = 'role:input';
            app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};

            % Create T3XqLbl
            app.T3XqLbl = uilabel(app.T3InputGrid);
            app.T3XqLbl.HorizontalAlignment = 'left';
            app.T3XqLbl.FontName = 'Segoe UI';
            app.T3XqLbl.FontSize = 10.5;
            app.T3XqLbl.FontWeight = 'bold';
            app.T3XqLbl.FontColor = [0.059 0.09 0.165];
            app.T3XqLbl.Layout.Row = 4;
            app.T3XqLbl.Layout.Column = 1;
            app.T3XqLbl.Tag = 'role:textDark';
            app.T3XqLbl.Text = 'Dự đoán tại x:';

            % Create T3XqEdit
            app.T3XqEdit = uieditfield(app.T3InputGrid, 'numeric');
            app.T3XqEdit.ValueDisplayFormat = '%.8g';
            app.T3XqEdit.FontName = 'Consolas';
            app.T3XqEdit.FontSize = 11;
            app.T3XqEdit.FontColor = [0.059 0.09 0.165];
            app.T3XqEdit.BackgroundColor = [1 1 1];
            app.T3XqEdit.Layout.Row = 4;
            app.T3XqEdit.Layout.Column = 2;
            app.T3XqEdit.Tag = 'role:input';
            app.T3XqEdit.Value = 9;

            % Create T3MethodLbl
            app.T3MethodLbl = uilabel(app.T3InputGrid);
            app.T3MethodLbl.HorizontalAlignment = 'left';
            app.T3MethodLbl.FontName = 'Segoe UI';
            app.T3MethodLbl.FontSize = 10.5;
            app.T3MethodLbl.FontWeight = 'bold';
            app.T3MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T3MethodLbl.Layout.Row = 5;
            app.T3MethodLbl.Layout.Column = 1;
            app.T3MethodLbl.Tag = 'role:textDark';
            app.T3MethodLbl.Text = 'Mô hình:';

            % Create T3MethodDD
            app.T3MethodDD = uidropdown(app.T3InputGrid);
            app.T3MethodDD.Items = {'Tuyến tính (y = a₀ + a₁x)', 'Hàm mũ (y = a·x^b)', 'Hàm mũ e (y = a·e^(bx))', 'Logarit (y = a + b·ln(x))', 'Bão hòa (y = ax/(b+x))', 'Đa thức bậc m'};
            app.T3MethodDD.FontName = 'Segoe UI';
            app.T3MethodDD.FontSize = 10.5;
            app.T3MethodDD.FontColor = [0.059 0.09 0.165];
            app.T3MethodDD.BackgroundColor = [1 1 1];
            app.T3MethodDD.Layout.Row = 5;
            app.T3MethodDD.Layout.Column = 2;
            app.T3MethodDD.Tag = 'role:input';
            app.T3MethodDD.Value = 'Hàm mũ (y = a·x^b)';
            app.T3MethodDD.Tooltip = {'Chọn mô hình hồi quy cần khớp; hỗ trợ đa thức bậc 2..6 chuẩn hóa QR'};

            % Create T3DegLbl
            app.T3DegLbl = uilabel(app.T3InputGrid);
            app.T3DegLbl.HorizontalAlignment = 'left';
            app.T3DegLbl.FontName = 'Segoe UI';
            app.T3DegLbl.FontSize = 10.5;
            app.T3DegLbl.FontWeight = 'bold';
            app.T3DegLbl.FontColor = [0.059 0.09 0.165];
            app.T3DegLbl.Layout.Row = 6;
            app.T3DegLbl.Layout.Column = 1;
            app.T3DegLbl.Tag = 'role:textDark';
            app.T3DegLbl.Text = 'Bậc đa thức m:';

            % Create T3DegEdit
            app.T3DegEdit = uieditfield(app.T3InputGrid, 'numeric');
            app.T3DegEdit.ValueDisplayFormat = '%.0f';
            app.T3DegEdit.FontName = 'Consolas';
            app.T3DegEdit.FontSize = 11;
            app.T3DegEdit.FontColor = [0.059 0.09 0.165];
            app.T3DegEdit.BackgroundColor = [1 1 1];
            app.T3DegEdit.Layout.Row = 6;
            app.T3DegEdit.Layout.Column = 2;
            app.T3DegEdit.Tag = 'role:input';
            app.T3DegEdit.Value = 2;
            app.T3DegEdit.Limits = [2 6];
            app.T3DegEdit.RoundFractionalValues = 'on';
            app.T3DegEdit.Tooltip = {'Bậc đa thức m (từ 2 đến 6) dùng cho mô hình Đa thức bậc m và bảng So sánh 6 mô hình'};

            % Create T3CalcBtn
            app.T3CalcBtn = uibutton(app.T3InputGrid, 'push');
            app.T3CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T3CalcPushed, true);
            app.T3CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T3CalcBtn.FontName = 'Segoe UI';
            app.T3CalcBtn.FontSize = 11;
            app.T3CalcBtn.FontWeight = 'bold';
            app.T3CalcBtn.FontColor = [1 1 1];
            app.T3CalcBtn.Layout.Row = 7;
            app.T3CalcBtn.Layout.Column = [1 2];
            app.T3CalcBtn.Tag = 'role:btnPrimary';
            app.T3CalcBtn.Text = 'Hồi quy & Dự đoán (Ctrl+Enter)';
            app.T3CalcBtn.Tooltip = {'Khớp mô hình đang chọn và dự đoán giá trị tại x'};

            % Create T3CompareBtn
            app.T3CompareBtn = uibutton(app.T3InputGrid, 'push');
            app.T3CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ComparePushed, true);
            app.T3CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T3CompareBtn.FontName = 'Segoe UI';
            app.T3CompareBtn.FontSize = 11;
            app.T3CompareBtn.FontWeight = 'bold';
            app.T3CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T3CompareBtn.Layout.Row = 8;
            app.T3CompareBtn.Layout.Column = [1 2];
            app.T3CompareBtn.Tag = 'role:btnSecondary';
            app.T3CompareBtn.Text = 'So sánh & Xếp hạng 6 mô hình';
            app.T3CompareBtn.Tooltip = {'Chạy tất cả 6 mô hình (gồm Đa thức bậc m), hiển thị R² gốc và R² hiệu chỉnh'};

            % Create T3ToolGrid
            app.T3ToolGrid = uigridlayout(app.T3InputGrid);
            app.T3ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T3ToolGrid.RowHeight = {'1x'};
            app.T3ToolGrid.ColumnSpacing = 8;
            app.T3ToolGrid.RowSpacing = 0;
            app.T3ToolGrid.Padding = [0 0 0 0];
            app.T3ToolGrid.BackgroundColor = [1 1 1];
            app.T3ToolGrid.Tag = 'role:card';
            app.T3ToolGrid.Layout.Row = 9;
            app.T3ToolGrid.Layout.Column = [1 2];

            % Create T3ImportBtn
            app.T3ImportBtn = uibutton(app.T3ToolGrid, 'push');
            app.T3ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ImportPushed, true);
            app.T3ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T3ImportBtn.FontName = 'Segoe UI';
            app.T3ImportBtn.FontSize = 11;
            app.T3ImportBtn.FontWeight = 'normal';
            app.T3ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T3ImportBtn.Layout.Row = 1;
            app.T3ImportBtn.Layout.Column = 1;
            app.T3ImportBtn.Tag = 'role:btnNeutral';
            app.T3ImportBtn.Text = 'Nhập CSV/Excel';
            app.T3ImportBtn.Tooltip = {'Đọc cặp dữ liệu (x, y) từ tệp .csv, .txt, .tsv, .xlsx hoặc .xls'};

            % Create T3ClearBtn
            app.T3ClearBtn = uibutton(app.T3ToolGrid, 'push');
            app.T3ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ClearPushed, true);
            app.T3ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T3ClearBtn.FontName = 'Segoe UI';
            app.T3ClearBtn.FontSize = 11;
            app.T3ClearBtn.FontWeight = 'normal';
            app.T3ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T3ClearBtn.Layout.Row = 1;
            app.T3ClearBtn.Layout.Column = 2;
            app.T3ClearBtn.Tag = 'role:btnNeutral';
            app.T3ClearBtn.Text = 'Xóa kết quả';

            % Create T3EqTitleLbl
            app.T3EqTitleLbl = uilabel(app.T3InputGrid);
            app.T3EqTitleLbl.HorizontalAlignment = 'left';
            app.T3EqTitleLbl.FontName = 'Segoe UI';
            app.T3EqTitleLbl.FontSize = 10;
            app.T3EqTitleLbl.FontWeight = 'bold';
            app.T3EqTitleLbl.FontColor = [0.059 0.165 0.373];
            app.T3EqTitleLbl.Layout.Row = 10;
            app.T3EqTitleLbl.Layout.Column = [1 2];
            app.T3EqTitleLbl.Tag = 'role:textAccent';
            app.T3EqTitleLbl.Text = 'Phương trình hồi quy:';

            % Create T3EqArea
            app.T3EqArea = uitextarea(app.T3InputGrid);
            app.T3EqArea.Editable = 'off';
            app.T3EqArea.FontName = 'Consolas';
            app.T3EqArea.FontSize = 9.5;
            app.T3EqArea.FontColor = [0.059 0.09 0.165];
            app.T3EqArea.BackgroundColor = [0.973 0.98 0.988];
            app.T3EqArea.Layout.Row = 11;
            app.T3EqArea.Layout.Column = [1 2];
            app.T3EqArea.Tag = 'role:readonly';
            app.T3EqArea.Value = {'Chưa chạy mô hình hồi quy.'};

            % Create T3HintLbl
            app.T3HintLbl = uilabel(app.T3InputGrid);
            app.T3HintLbl.VerticalAlignment = 'top';
            app.T3HintLbl.WordWrap = 'on';
            app.T3HintLbl.FontName = 'Segoe UI';
            app.T3HintLbl.FontSize = 9;
            app.T3HintLbl.FontColor = [0.278 0.333 0.412];
            app.T3HintLbl.Layout.Row = 12;
            app.T3HintLbl.Layout.Column = [1 2];
            app.T3HintLbl.Tag = 'role:textMuted';
            app.T3HintLbl.Text = 'Miền XĐ: Mũ (x>0, y>0); Mũ e (y>0); Log (x>0); Bão hòa (x≠0, y≠0); Đa thức nhận mọi x thực và báo R² hiệu chỉnh để tránh quá khớp.';

            % Create T3RightGrid
            app.T3RightGrid = uigridlayout(app.T3Grid);
            app.T3RightGrid.ColumnWidth = {'1x'};
            app.T3RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T3RightGrid.ColumnSpacing = 8;
            app.T3RightGrid.RowSpacing = 8;
            app.T3RightGrid.Padding = [0 0 0 0];
            app.T3RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3RightGrid.Tag = 'role:canvas';
            app.T3RightGrid.Layout.Row = 1;
            app.T3RightGrid.Layout.Column = 2;

            % Create T3KpiGrid
            app.T3KpiGrid = uigridlayout(app.T3RightGrid);
            app.T3KpiGrid.ColumnWidth = {'1.10x', '1.35x', '0.95x'};
            app.T3KpiGrid.RowHeight = {'1x'};
            app.T3KpiGrid.ColumnSpacing = 8;
            app.T3KpiGrid.RowSpacing = 0;
            app.T3KpiGrid.Padding = [0 0 0 0];
            app.T3KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3KpiGrid.Tag = 'role:canvas';
            app.T3KpiGrid.Layout.Row = 1;
            app.T3KpiGrid.Layout.Column = 1;

            % Create T3KpiPredPanel
            app.T3KpiPredPanel = uipanel(app.T3KpiGrid);
            app.T3KpiPredPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T3KpiPredPanel.BorderType = 'line';
            app.T3KpiPredPanel.Title = '';
            app.T3KpiPredPanel.BackgroundColor = [0.937 0.965 1];
            app.T3KpiPredPanel.FontName = 'Segoe UI';
            app.T3KpiPredPanel.FontWeight = 'bold';
            app.T3KpiPredPanel.FontSize = 11;
            app.T3KpiPredPanel.Layout.Row = 1;
            app.T3KpiPredPanel.Layout.Column = 1;
            app.T3KpiPredPanel.Tag = 'role:kpiCard';

            % Create T3KpiPredGrid
            app.T3KpiPredGrid = uigridlayout(app.T3KpiPredPanel);
            app.T3KpiPredGrid.ColumnWidth = {'1x'};
            app.T3KpiPredGrid.RowHeight = {20, '1x'};
            app.T3KpiPredGrid.ColumnSpacing = 0;
            app.T3KpiPredGrid.RowSpacing = 2;
            app.T3KpiPredGrid.Padding = [10 6 10 6];
            app.T3KpiPredGrid.BackgroundColor = [0.937 0.965 1];
            app.T3KpiPredGrid.Tag = 'role:kpiCard';

            % Create T3KpiPredTitle
            app.T3KpiPredTitle = uilabel(app.T3KpiPredGrid);
            app.T3KpiPredTitle.HorizontalAlignment = 'left';
            app.T3KpiPredTitle.FontName = 'Segoe UI';
            app.T3KpiPredTitle.FontSize = 9.5;
            app.T3KpiPredTitle.FontWeight = 'bold';
            app.T3KpiPredTitle.FontColor = [0.278 0.333 0.412];
            app.T3KpiPredTitle.Layout.Row = 1;
            app.T3KpiPredTitle.Layout.Column = 1;
            app.T3KpiPredTitle.Tag = 'role:kpiTitle';
            app.T3KpiPredTitle.Text = 'Giá trị dự đoán ŷ(x)';

            % Create T3KpiPredVal
            app.T3KpiPredVal = uilabel(app.T3KpiPredGrid);
            app.T3KpiPredVal.FontName = 'Consolas';
            app.T3KpiPredVal.FontSize = 13.5;
            app.T3KpiPredVal.FontWeight = 'bold';
            app.T3KpiPredVal.FontColor = [0.059 0.165 0.373];
            app.T3KpiPredVal.Layout.Row = 2;
            app.T3KpiPredVal.Layout.Column = 1;
            app.T3KpiPredVal.Tag = 'role:kpiVal';
            app.T3KpiPredVal.Text = '—';

            % Create T3KpiR2Panel
            app.T3KpiR2Panel = uipanel(app.T3KpiGrid);
            app.T3KpiR2Panel.ForegroundColor = [0.796 0.835 0.882];
            app.T3KpiR2Panel.BorderType = 'line';
            app.T3KpiR2Panel.Title = '';
            app.T3KpiR2Panel.BackgroundColor = [0.937 0.965 1];
            app.T3KpiR2Panel.FontName = 'Segoe UI';
            app.T3KpiR2Panel.FontWeight = 'bold';
            app.T3KpiR2Panel.FontSize = 11;
            app.T3KpiR2Panel.Layout.Row = 1;
            app.T3KpiR2Panel.Layout.Column = 2;
            app.T3KpiR2Panel.Tag = 'role:kpiCard';

            % Create T3KpiR2Grid
            app.T3KpiR2Grid = uigridlayout(app.T3KpiR2Panel);
            app.T3KpiR2Grid.ColumnWidth = {'1x'};
            app.T3KpiR2Grid.RowHeight = {20, '1x'};
            app.T3KpiR2Grid.ColumnSpacing = 0;
            app.T3KpiR2Grid.RowSpacing = 2;
            app.T3KpiR2Grid.Padding = [10 6 10 6];
            app.T3KpiR2Grid.BackgroundColor = [0.937 0.965 1];
            app.T3KpiR2Grid.Tag = 'role:kpiCard';

            % Create T3KpiR2Title
            app.T3KpiR2Title = uilabel(app.T3KpiR2Grid);
            app.T3KpiR2Title.HorizontalAlignment = 'left';
            app.T3KpiR2Title.FontName = 'Segoe UI';
            app.T3KpiR2Title.FontSize = 9.5;
            app.T3KpiR2Title.FontWeight = 'bold';
            app.T3KpiR2Title.FontColor = [0.278 0.333 0.412];
            app.T3KpiR2Title.Layout.Row = 1;
            app.T3KpiR2Title.Layout.Column = 1;
            app.T3KpiR2Title.Tag = 'role:kpiTitle';
            app.T3KpiR2Title.Text = 'R² gốc / R² hiệu chỉnh';

            % Create T3KpiR2Val
            app.T3KpiR2Val = uilabel(app.T3KpiR2Grid);
            app.T3KpiR2Val.FontName = 'Consolas';
            app.T3KpiR2Val.FontSize = 13.5;
            app.T3KpiR2Val.FontWeight = 'bold';
            app.T3KpiR2Val.FontColor = [0.059 0.165 0.373];
            app.T3KpiR2Val.Layout.Row = 2;
            app.T3KpiR2Val.Layout.Column = 1;
            app.T3KpiR2Val.Tag = 'role:kpiVal';
            app.T3KpiR2Val.Text = '—';

            % Create T3KpiRmsePanel
            app.T3KpiRmsePanel = uipanel(app.T3KpiGrid);
            app.T3KpiRmsePanel.ForegroundColor = [0.796 0.835 0.882];
            app.T3KpiRmsePanel.BorderType = 'line';
            app.T3KpiRmsePanel.Title = '';
            app.T3KpiRmsePanel.BackgroundColor = [0.937 0.965 1];
            app.T3KpiRmsePanel.FontName = 'Segoe UI';
            app.T3KpiRmsePanel.FontWeight = 'bold';
            app.T3KpiRmsePanel.FontSize = 11;
            app.T3KpiRmsePanel.Layout.Row = 1;
            app.T3KpiRmsePanel.Layout.Column = 3;
            app.T3KpiRmsePanel.Tag = 'role:kpiCard';

            % Create T3KpiRmseGrid
            app.T3KpiRmseGrid = uigridlayout(app.T3KpiRmsePanel);
            app.T3KpiRmseGrid.ColumnWidth = {'1x'};
            app.T3KpiRmseGrid.RowHeight = {20, '1x'};
            app.T3KpiRmseGrid.ColumnSpacing = 0;
            app.T3KpiRmseGrid.RowSpacing = 2;
            app.T3KpiRmseGrid.Padding = [10 6 10 6];
            app.T3KpiRmseGrid.BackgroundColor = [0.937 0.965 1];
            app.T3KpiRmseGrid.Tag = 'role:kpiCard';

            % Create T3KpiRmseTitle
            app.T3KpiRmseTitle = uilabel(app.T3KpiRmseGrid);
            app.T3KpiRmseTitle.HorizontalAlignment = 'left';
            app.T3KpiRmseTitle.FontName = 'Segoe UI';
            app.T3KpiRmseTitle.FontSize = 9.5;
            app.T3KpiRmseTitle.FontWeight = 'bold';
            app.T3KpiRmseTitle.FontColor = [0.278 0.333 0.412];
            app.T3KpiRmseTitle.Layout.Row = 1;
            app.T3KpiRmseTitle.Layout.Column = 1;
            app.T3KpiRmseTitle.Tag = 'role:kpiTitle';
            app.T3KpiRmseTitle.Text = 'Sai số RMSE';

            % Create T3KpiRmseVal
            app.T3KpiRmseVal = uilabel(app.T3KpiRmseGrid);
            app.T3KpiRmseVal.FontName = 'Consolas';
            app.T3KpiRmseVal.FontSize = 13.5;
            app.T3KpiRmseVal.FontWeight = 'bold';
            app.T3KpiRmseVal.FontColor = [0.059 0.165 0.373];
            app.T3KpiRmseVal.Layout.Row = 2;
            app.T3KpiRmseVal.Layout.Column = 1;
            app.T3KpiRmseVal.Tag = 'role:kpiVal';
            app.T3KpiRmseVal.Text = '—';

            % Create T3StatusGrid
            app.T3StatusGrid = uigridlayout(app.T3RightGrid);
            app.T3StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T3StatusGrid.RowHeight = {'1x'};
            app.T3StatusGrid.ColumnSpacing = 6;
            app.T3StatusGrid.RowSpacing = 0;
            app.T3StatusGrid.Padding = [0 0 0 0];
            app.T3StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3StatusGrid.Tag = 'role:canvas';
            app.T3StatusGrid.Layout.Row = 2;
            app.T3StatusGrid.Layout.Column = 1;

            % Create T3NoteLbl
            app.T3NoteLbl = uilabel(app.T3StatusGrid);
            app.T3NoteLbl.VerticalAlignment = 'top';
            app.T3NoteLbl.WordWrap = 'on';
            app.T3NoteLbl.FontName = 'Segoe UI';
            app.T3NoteLbl.FontSize = 9.5;
            app.T3NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T3NoteLbl.Layout.Row = 1;
            app.T3NoteLbl.Layout.Column = 1;
            app.T3NoteLbl.Tag = 'role:note';
            app.T3NoteLbl.Text = 'Nhấn "Hồi quy & Dự đoán" (Ctrl+Enter) hoặc "So sánh & Xếp hạng 6 mô hình".';

            % Create T3ExportHtmlBtn
            app.T3ExportHtmlBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ExportHtmlPushed, true);
            app.T3ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T3ExportHtmlBtn.FontName = 'Segoe UI';
            app.T3ExportHtmlBtn.FontSize = 9.5;
            app.T3ExportHtmlBtn.FontWeight = 'bold';
            app.T3ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T3ExportHtmlBtn.Layout.Row = 1;
            app.T3ExportHtmlBtn.Layout.Column = 2;
            app.T3ExportHtmlBtn.Tag = 'role:btnExport';
            app.T3ExportHtmlBtn.Text = 'Xuất HTML';
            app.T3ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T3ExportPngBtn
            app.T3ExportPngBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ExportPngPushed, true);
            app.T3ExportPngBtn.BackgroundColor = [1 1 1];
            app.T3ExportPngBtn.FontName = 'Segoe UI';
            app.T3ExportPngBtn.FontSize = 9.5;
            app.T3ExportPngBtn.FontWeight = 'bold';
            app.T3ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T3ExportPngBtn.Layout.Row = 1;
            app.T3ExportPngBtn.Layout.Column = 3;
            app.T3ExportPngBtn.Tag = 'role:btnExport';
            app.T3ExportPngBtn.Text = 'Xuất PNG';
            app.T3ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T3ExportCsvBtn
            app.T3ExportCsvBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ExportCsvPushed, true);
            app.T3ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T3ExportCsvBtn.FontName = 'Segoe UI';
            app.T3ExportCsvBtn.FontSize = 9.5;
            app.T3ExportCsvBtn.FontWeight = 'bold';
            app.T3ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T3ExportCsvBtn.Layout.Row = 1;
            app.T3ExportCsvBtn.Layout.Column = 4;
            app.T3ExportCsvBtn.Tag = 'role:btnExport';
            app.T3ExportCsvBtn.Text = 'Xuất CSV';
            app.T3ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T3CopyBtn
            app.T3CopyBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T3CopyPushed, true);
            app.T3CopyBtn.BackgroundColor = [1 1 1];
            app.T3CopyBtn.FontName = 'Segoe UI';
            app.T3CopyBtn.FontSize = 9.5;
            app.T3CopyBtn.FontWeight = 'bold';
            app.T3CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T3CopyBtn.Layout.Row = 1;
            app.T3CopyBtn.Layout.Column = 5;
            app.T3CopyBtn.Tag = 'role:btnExport';
            app.T3CopyBtn.Text = 'Sao chép';
            app.T3CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T3AxesPanel
            app.T3AxesPanel = uipanel(app.T3RightGrid);
            app.T3AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T3AxesPanel.BorderType = 'line';
            app.T3AxesPanel.Title = '';
            app.T3AxesPanel.BackgroundColor = [1 1 1];
            app.T3AxesPanel.FontName = 'Segoe UI';
            app.T3AxesPanel.FontWeight = 'bold';
            app.T3AxesPanel.FontSize = 11;
            app.T3AxesPanel.Layout.Row = 3;
            app.T3AxesPanel.Layout.Column = 1;
            app.T3AxesPanel.Tag = 'role:card';

            % Create T3AxesGrid
            app.T3AxesGrid = uigridlayout(app.T3AxesPanel);
            app.T3AxesGrid.ColumnWidth = {'1x'};
            app.T3AxesGrid.RowHeight = {'1x'};
            app.T3AxesGrid.ColumnSpacing = 0;
            app.T3AxesGrid.RowSpacing = 0;
            app.T3AxesGrid.Padding = [4 4 4 4];
            app.T3AxesGrid.BackgroundColor = [1 1 1];
            app.T3AxesGrid.Tag = 'role:card';

            % Create T3Axes
            app.T3Axes = uiaxes(app.T3AxesGrid);
            title(app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán')
            xlabel(app.T3Axes, 'x')
            ylabel(app.T3Axes, 'y')
            app.T3Axes.FontName = 'Segoe UI';
            app.T3Axes.FontSize = 10;
            app.T3Axes.Color = [1 1 1];
            app.T3Axes.XColor = [0.059 0.09 0.165];
            app.T3Axes.YColor = [0.059 0.09 0.165];
            app.T3Axes.GridColor = [0.58 0.639 0.722];
            app.T3Axes.Box = 'on';
            app.T3Axes.XGrid = 'on';
            app.T3Axes.YGrid = 'on';
            app.T3Axes.GridAlpha = 0.25;
            app.T3Axes.Layout.Row = 1;
            app.T3Axes.Layout.Column = 1;
            app.T3Axes.Tag = 'role:axes';

            % Create T3Table
            app.T3Table = uitable(app.T3RightGrid);
            app.T3Table.ColumnName = {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² h.chỉnh', 'R² t.tính', 'RMSE'};
            app.T3Table.ColumnWidth = {50, 124, '1x', 66, 78, 74, 62};
            app.T3Table.RowName = {};
            app.T3Table.FontName = 'Segoe UI';
            app.T3Table.FontSize = 10;
            app.T3Table.ForegroundColor = [0.059 0.09 0.165];
            app.T3Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T3Table.Layout.Row = 4;
            app.T3Table.Layout.Column = 1;
            app.T3Table.Tag = 'role:table';

            % Create Tab4DaoHam
            app.Tab4DaoHam = uitab(app.TabGroup);
            app.Tab4DaoHam.Title = '4. Đạo hàm';
            app.Tab4DaoHam.BackgroundColor = [0.945 0.961 0.976];
            app.Tab4DaoHam.Tag = 'role:canvas';

            % Create T4Grid
            app.T4Grid = uigridlayout(app.Tab4DaoHam);
            app.T4Grid.ColumnWidth = {365, '1x'};
            app.T4Grid.RowHeight = {'1x'};
            app.T4Grid.ColumnSpacing = 10;
            app.T4Grid.RowSpacing = 10;
            app.T4Grid.Padding = [10 10 10 10];
            app.T4Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T4Grid.Tag = 'role:canvas';

            % Create T4InputPanel
            app.T4InputPanel = uipanel(app.T4Grid);
            app.T4InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T4InputPanel.BorderType = 'line';
            app.T4InputPanel.Title = 'Thiết lập tính đạo hàm cấp 1 & cấp 2';
            app.T4InputPanel.BackgroundColor = [1 1 1];
            app.T4InputPanel.FontName = 'Segoe UI';
            app.T4InputPanel.FontWeight = 'bold';
            app.T4InputPanel.FontSize = 11;
            app.T4InputPanel.Layout.Row = 1;
            app.T4InputPanel.Layout.Column = 1;
            app.T4InputPanel.Tag = 'role:card';

            % Create T4InputGrid
            app.T4InputGrid = uigridlayout(app.T4InputPanel);
            app.T4InputGrid.ColumnWidth = {108, '1x'};
            app.T4InputGrid.RowHeight = {25, 25, 25, 38, 38, 25, 25, 25, 25, 30, 28, 26, 18, '1x'};
            app.T4InputGrid.ColumnSpacing = 8;
            app.T4InputGrid.RowSpacing = 5;
            app.T4InputGrid.Padding = [10 8 10 8];
            app.T4InputGrid.BackgroundColor = [1 1 1];
            app.T4InputGrid.Tag = 'role:card';

            % Create T4PresetLbl
            app.T4PresetLbl = uilabel(app.T4InputGrid);
            app.T4PresetLbl.HorizontalAlignment = 'left';
            app.T4PresetLbl.FontName = 'Segoe UI';
            app.T4PresetLbl.FontSize = 10.5;
            app.T4PresetLbl.FontWeight = 'bold';
            app.T4PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T4PresetLbl.Layout.Row = 1;
            app.T4PresetLbl.Layout.Column = 1;
            app.T4PresetLbl.Tag = 'role:textDark';
            app.T4PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T4PresetDD
            app.T4PresetDD = uidropdown(app.T4InputGrid);
            app.T4PresetDD.Items = {'Hàm số: e^x tại x₀ = 1', 'Dữ liệu (x,y): sin(x) tại x₀ = 0.5', 'Lagrange lưới không đều (x₀ = 0.85)', 'Ngoại suy Richardson: sin(x)*e^(0.3x)', 'Đạo hàm cấp 2: x^4 - 2x^2 tại x₀ = 1'};
            app.T4PresetDD.ValueChangedFcn = createCallbackFcn(app, @T4PresetChanged, true);
            app.T4PresetDD.FontName = 'Segoe UI';
            app.T4PresetDD.FontSize = 10.5;
            app.T4PresetDD.FontColor = [0.059 0.09 0.165];
            app.T4PresetDD.BackgroundColor = [1 1 1];
            app.T4PresetDD.Layout.Row = 1;
            app.T4PresetDD.Layout.Column = 2;
            app.T4PresetDD.Tag = 'role:input';
            app.T4PresetDD.Value = 'Hàm số: e^x tại x₀ = 1';
            app.T4PresetDD.Tooltip = {'Chọn nhanh bài toán đạo hàm cấp 1, cấp 2, Richardson hoặc Lagrange'};

            % Create T4ModeLbl
            app.T4ModeLbl = uilabel(app.T4InputGrid);
            app.T4ModeLbl.HorizontalAlignment = 'left';
            app.T4ModeLbl.FontName = 'Segoe UI';
            app.T4ModeLbl.FontSize = 10.5;
            app.T4ModeLbl.FontWeight = 'bold';
            app.T4ModeLbl.FontColor = [0.059 0.09 0.165];
            app.T4ModeLbl.Layout.Row = 2;
            app.T4ModeLbl.Layout.Column = 1;
            app.T4ModeLbl.Tag = 'role:textDark';
            app.T4ModeLbl.Text = 'Chế độ nhập:';

            % Create T4ModeDD
            app.T4ModeDD = uidropdown(app.T4InputGrid);
            app.T4ModeDD.Items = {'Hàm số f(x)', 'Dữ liệu (x, y)'};
            app.T4ModeDD.ValueChangedFcn = createCallbackFcn(app, @T4ModeChanged, true);
            app.T4ModeDD.FontName = 'Segoe UI';
            app.T4ModeDD.FontSize = 10.5;
            app.T4ModeDD.FontColor = [0.059 0.09 0.165];
            app.T4ModeDD.BackgroundColor = [1 1 1];
            app.T4ModeDD.Layout.Row = 2;
            app.T4ModeDD.Layout.Column = 2;
            app.T4ModeDD.Tag = 'role:input';
            app.T4ModeDD.Value = 'Hàm số f(x)';

            % Create T4FxLbl
            app.T4FxLbl = uilabel(app.T4InputGrid);
            app.T4FxLbl.HorizontalAlignment = 'left';
            app.T4FxLbl.FontName = 'Segoe UI';
            app.T4FxLbl.FontSize = 10.5;
            app.T4FxLbl.FontWeight = 'bold';
            app.T4FxLbl.FontColor = [0.059 0.09 0.165];
            app.T4FxLbl.Layout.Row = 3;
            app.T4FxLbl.Layout.Column = 1;
            app.T4FxLbl.Tag = 'role:textDark';
            app.T4FxLbl.Text = 'Hàm số f(x):';

            % Create T4FxEdit
            app.T4FxEdit = uieditfield(app.T4InputGrid, 'text');
            app.T4FxEdit.FontName = 'Consolas';
            app.T4FxEdit.FontSize = 10.5;
            app.T4FxEdit.FontColor = [0.059 0.09 0.165];
            app.T4FxEdit.BackgroundColor = [1 1 1];
            app.T4FxEdit.Layout.Row = 3;
            app.T4FxEdit.Layout.Column = 2;
            app.T4FxEdit.Tag = 'role:input';
            app.T4FxEdit.Value = 'exp(x)';

            % Create T4XLbl
            app.T4XLbl = uilabel(app.T4InputGrid);
            app.T4XLbl.HorizontalAlignment = 'left';
            app.T4XLbl.FontName = 'Segoe UI';
            app.T4XLbl.FontSize = 10.5;
            app.T4XLbl.FontWeight = 'bold';
            app.T4XLbl.FontColor = [0.059 0.09 0.165];
            app.T4XLbl.Layout.Row = 4;
            app.T4XLbl.Layout.Column = 1;
            app.T4XLbl.Tag = 'role:textDark';
            app.T4XLbl.Text = 'Mảng x:';

            % Create T4XEdit
            app.T4XEdit = uitextarea(app.T4InputGrid);
            app.T4XEdit.ValueChangedFcn = createCallbackFcn(app, @T4XChanged, true);
            app.T4XEdit.Editable = 'on';
            app.T4XEdit.FontName = 'Consolas';
            app.T4XEdit.FontSize = 9.5;
            app.T4XEdit.FontColor = [0.059 0.09 0.165];
            app.T4XEdit.BackgroundColor = [1 1 1];
            app.T4XEdit.Layout.Row = 4;
            app.T4XEdit.Layout.Column = 2;
            app.T4XEdit.Tag = 'role:input';
            app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};

            % Create T4YLbl
            app.T4YLbl = uilabel(app.T4InputGrid);
            app.T4YLbl.HorizontalAlignment = 'left';
            app.T4YLbl.FontName = 'Segoe UI';
            app.T4YLbl.FontSize = 10.5;
            app.T4YLbl.FontWeight = 'bold';
            app.T4YLbl.FontColor = [0.059 0.09 0.165];
            app.T4YLbl.Layout.Row = 5;
            app.T4YLbl.Layout.Column = 1;
            app.T4YLbl.Tag = 'role:textDark';
            app.T4YLbl.Text = 'Mảng y:';

            % Create T4YEdit
            app.T4YEdit = uitextarea(app.T4InputGrid);
            app.T4YEdit.Editable = 'on';
            app.T4YEdit.FontName = 'Consolas';
            app.T4YEdit.FontSize = 9.5;
            app.T4YEdit.FontColor = [0.059 0.09 0.165];
            app.T4YEdit.BackgroundColor = [1 1 1];
            app.T4YEdit.Layout.Row = 5;
            app.T4YEdit.Layout.Column = 2;
            app.T4YEdit.Tag = 'role:input';
            app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};

            % Create T4X0Lbl
            app.T4X0Lbl = uilabel(app.T4InputGrid);
            app.T4X0Lbl.HorizontalAlignment = 'left';
            app.T4X0Lbl.FontName = 'Segoe UI';
            app.T4X0Lbl.FontSize = 10.5;
            app.T4X0Lbl.FontWeight = 'bold';
            app.T4X0Lbl.FontColor = [0.059 0.09 0.165];
            app.T4X0Lbl.Layout.Row = 6;
            app.T4X0Lbl.Layout.Column = 1;
            app.T4X0Lbl.Tag = 'role:textDark';
            app.T4X0Lbl.Text = 'Điểm tính x₀:';

            % Create T4X0Edit
            app.T4X0Edit = uieditfield(app.T4InputGrid, 'numeric');
            app.T4X0Edit.ValueDisplayFormat = '%.8g';
            app.T4X0Edit.FontName = 'Consolas';
            app.T4X0Edit.FontSize = 11;
            app.T4X0Edit.FontColor = [0.059 0.09 0.165];
            app.T4X0Edit.BackgroundColor = [1 1 1];
            app.T4X0Edit.Layout.Row = 6;
            app.T4X0Edit.Layout.Column = 2;
            app.T4X0Edit.Tag = 'role:input';
            app.T4X0Edit.Value = 1;

            % Create T4HLbl
            app.T4HLbl = uilabel(app.T4InputGrid);
            app.T4HLbl.HorizontalAlignment = 'left';
            app.T4HLbl.FontName = 'Segoe UI';
            app.T4HLbl.FontSize = 10.5;
            app.T4HLbl.FontWeight = 'bold';
            app.T4HLbl.FontColor = [0.059 0.09 0.165];
            app.T4HLbl.Layout.Row = 7;
            app.T4HLbl.Layout.Column = 1;
            app.T4HLbl.Tag = 'role:textDark';
            app.T4HLbl.Text = 'Bước tính h:';

            % Create T4HEdit
            app.T4HEdit = uieditfield(app.T4InputGrid, 'numeric');
            app.T4HEdit.ValueDisplayFormat = '%.8g';
            app.T4HEdit.FontName = 'Consolas';
            app.T4HEdit.FontSize = 11;
            app.T4HEdit.FontColor = [0.059 0.09 0.165];
            app.T4HEdit.BackgroundColor = [1 1 1];
            app.T4HEdit.Layout.Row = 7;
            app.T4HEdit.Layout.Column = 2;
            app.T4HEdit.Tag = 'role:input';
            app.T4HEdit.Value = 0.05;
            app.T4HEdit.Limits = [1e-12 Inf];

            % Create T4MethodLbl
            app.T4MethodLbl = uilabel(app.T4InputGrid);
            app.T4MethodLbl.HorizontalAlignment = 'left';
            app.T4MethodLbl.FontName = 'Segoe UI';
            app.T4MethodLbl.FontSize = 10.5;
            app.T4MethodLbl.FontWeight = 'bold';
            app.T4MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T4MethodLbl.Layout.Row = 8;
            app.T4MethodLbl.Layout.Column = 1;
            app.T4MethodLbl.Tag = 'role:textDark';
            app.T4MethodLbl.Text = 'Phương pháp:';

            % Create T4MethodDD
            app.T4MethodDD = uidropdown(app.T4InputGrid);
            app.T4MethodDD.Items = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đạo hàm nội suy Lagrange', 'Ngoại suy Richardson', 'Đạo hàm cấp 2 (Tiến)', 'Đạo hàm cấp 2 (Lùi)', 'Đạo hàm cấp 2 (Trung tâm)'};
            app.T4MethodDD.ValueChangedFcn = createCallbackFcn(app, @T4MethodChanged, true);
            app.T4MethodDD.FontName = 'Segoe UI';
            app.T4MethodDD.FontSize = 10.5;
            app.T4MethodDD.FontColor = [0.059 0.09 0.165];
            app.T4MethodDD.BackgroundColor = [1 1 1];
            app.T4MethodDD.Layout.Row = 8;
            app.T4MethodDD.Layout.Column = 2;
            app.T4MethodDD.Tag = 'role:input';
            app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
            app.T4MethodDD.Tooltip = {'Hỗ trợ đạo hàm cấp 1 (sai phân, Lagrange, Richardson) và đạo hàm cấp 2'};

            % Create T4OrderLbl
            app.T4OrderLbl = uilabel(app.T4InputGrid);
            app.T4OrderLbl.HorizontalAlignment = 'left';
            app.T4OrderLbl.FontName = 'Segoe UI';
            app.T4OrderLbl.FontSize = 10.5;
            app.T4OrderLbl.FontWeight = 'bold';
            app.T4OrderLbl.FontColor = [0.059 0.09 0.165];
            app.T4OrderLbl.Layout.Row = 9;
            app.T4OrderLbl.Layout.Column = 1;
            app.T4OrderLbl.Tag = 'role:textDark';
            app.T4OrderLbl.Text = 'Bậc sai số:';

            % Create T4OrderDD
            app.T4OrderDD = uidropdown(app.T4InputGrid);
            app.T4OrderDD.Items = {'O(h)', 'O(h²)', 'O(h⁴)'};
            app.T4OrderDD.FontName = 'Segoe UI';
            app.T4OrderDD.FontSize = 10.5;
            app.T4OrderDD.FontColor = [0.059 0.09 0.165];
            app.T4OrderDD.BackgroundColor = [1 1 1];
            app.T4OrderDD.Layout.Row = 9;
            app.T4OrderDD.Layout.Column = 2;
            app.T4OrderDD.Tag = 'role:input';
            app.T4OrderDD.Value = 'O(h²)';

            % Create T4CalcBtn
            app.T4CalcBtn = uibutton(app.T4InputGrid, 'push');
            app.T4CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T4CalcPushed, true);
            app.T4CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T4CalcBtn.FontName = 'Segoe UI';
            app.T4CalcBtn.FontSize = 11;
            app.T4CalcBtn.FontWeight = 'bold';
            app.T4CalcBtn.FontColor = [1 1 1];
            app.T4CalcBtn.Layout.Row = 10;
            app.T4CalcBtn.Layout.Column = [1 2];
            app.T4CalcBtn.Tag = 'role:btnPrimary';
            app.T4CalcBtn.Text = 'Tính đạo hàm (Ctrl+Enter)';
            app.T4CalcBtn.Tooltip = {'Tính đạo hàm cấp 1 hoặc cấp 2 tại x₀ và vẽ tiếp tuyến / parabol mật tiếp'};

            % Create T4CompareBtn
            app.T4CompareBtn = uibutton(app.T4InputGrid, 'push');
            app.T4CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ComparePushed, true);
            app.T4CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T4CompareBtn.FontName = 'Segoe UI';
            app.T4CompareBtn.FontSize = 11;
            app.T4CompareBtn.FontWeight = 'bold';
            app.T4CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T4CompareBtn.Layout.Row = 11;
            app.T4CompareBtn.Layout.Column = [1 2];
            app.T4CompareBtn.Tag = 'role:btnSecondary';
            app.T4CompareBtn.Text = 'So sánh các phương pháp';
            app.T4CompareBtn.Tooltip = {'Đối chiếu sai số giữa tất cả các công thức cùng cấp đạo hàm'};

            % Create T4ToolGrid
            app.T4ToolGrid = uigridlayout(app.T4InputGrid);
            app.T4ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T4ToolGrid.RowHeight = {'1x'};
            app.T4ToolGrid.ColumnSpacing = 8;
            app.T4ToolGrid.RowSpacing = 0;
            app.T4ToolGrid.Padding = [0 0 0 0];
            app.T4ToolGrid.BackgroundColor = [1 1 1];
            app.T4ToolGrid.Tag = 'role:card';
            app.T4ToolGrid.Layout.Row = 12;
            app.T4ToolGrid.Layout.Column = [1 2];

            % Create T4ImportBtn
            app.T4ImportBtn = uibutton(app.T4ToolGrid, 'push');
            app.T4ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ImportPushed, true);
            app.T4ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T4ImportBtn.FontName = 'Segoe UI';
            app.T4ImportBtn.FontSize = 11;
            app.T4ImportBtn.FontWeight = 'normal';
            app.T4ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T4ImportBtn.Layout.Row = 1;
            app.T4ImportBtn.Layout.Column = 1;
            app.T4ImportBtn.Tag = 'role:btnNeutral';
            app.T4ImportBtn.Text = 'Nhập CSV/Excel';
            app.T4ImportBtn.Tooltip = {'Nhập bảng (x, y) từ tệp ngoài và tự chuyển sang chế độ Dữ liệu (x, y)'};

            % Create T4ClearBtn
            app.T4ClearBtn = uibutton(app.T4ToolGrid, 'push');
            app.T4ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ClearPushed, true);
            app.T4ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T4ClearBtn.FontName = 'Segoe UI';
            app.T4ClearBtn.FontSize = 11;
            app.T4ClearBtn.FontWeight = 'normal';
            app.T4ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T4ClearBtn.Layout.Row = 1;
            app.T4ClearBtn.Layout.Column = 2;
            app.T4ClearBtn.Tag = 'role:btnNeutral';
            app.T4ClearBtn.Text = 'Xóa kết quả';

            % Create T4FormulaLbl
            app.T4FormulaLbl = uilabel(app.T4InputGrid);
            app.T4FormulaLbl.HorizontalAlignment = 'left';
            app.T4FormulaLbl.FontName = 'Segoe UI';
            app.T4FormulaLbl.FontSize = 10;
            app.T4FormulaLbl.FontWeight = 'bold';
            app.T4FormulaLbl.FontColor = [0.059 0.165 0.373];
            app.T4FormulaLbl.Layout.Row = 13;
            app.T4FormulaLbl.Layout.Column = [1 2];
            app.T4FormulaLbl.Tag = 'role:textAccent';
            app.T4FormulaLbl.Text = 'Công thức áp dụng:';

            % Create T4FormulaArea
            app.T4FormulaArea = uitextarea(app.T4InputGrid);
            app.T4FormulaArea.Editable = 'off';
            app.T4FormulaArea.FontName = 'Consolas';
            app.T4FormulaArea.FontSize = 9.5;
            app.T4FormulaArea.FontColor = [0.059 0.09 0.165];
            app.T4FormulaArea.BackgroundColor = [0.973 0.98 0.988];
            app.T4FormulaArea.Layout.Row = 14;
            app.T4FormulaArea.Layout.Column = [1 2];
            app.T4FormulaArea.Tag = 'role:readonly';
            app.T4FormulaArea.Value = {'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)'};

            % Create T4RightGrid
            app.T4RightGrid = uigridlayout(app.T4Grid);
            app.T4RightGrid.ColumnWidth = {'1x'};
            app.T4RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T4RightGrid.ColumnSpacing = 8;
            app.T4RightGrid.RowSpacing = 8;
            app.T4RightGrid.Padding = [0 0 0 0];
            app.T4RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T4RightGrid.Tag = 'role:canvas';
            app.T4RightGrid.Layout.Row = 1;
            app.T4RightGrid.Layout.Column = 2;

            % Create T4KpiGrid
            app.T4KpiGrid = uigridlayout(app.T4RightGrid);
            app.T4KpiGrid.ColumnWidth = {'1.15x', '1.15x', '1.25x'};
            app.T4KpiGrid.RowHeight = {'1x'};
            app.T4KpiGrid.ColumnSpacing = 8;
            app.T4KpiGrid.RowSpacing = 0;
            app.T4KpiGrid.Padding = [0 0 0 0];
            app.T4KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T4KpiGrid.Tag = 'role:canvas';
            app.T4KpiGrid.Layout.Row = 1;
            app.T4KpiGrid.Layout.Column = 1;

            % Create T4KpiDyPanel
            app.T4KpiDyPanel = uipanel(app.T4KpiGrid);
            app.T4KpiDyPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4KpiDyPanel.BorderType = 'line';
            app.T4KpiDyPanel.Title = '';
            app.T4KpiDyPanel.BackgroundColor = [0.937 0.965 1];
            app.T4KpiDyPanel.FontName = 'Segoe UI';
            app.T4KpiDyPanel.FontWeight = 'bold';
            app.T4KpiDyPanel.FontSize = 11;
            app.T4KpiDyPanel.Layout.Row = 1;
            app.T4KpiDyPanel.Layout.Column = 1;
            app.T4KpiDyPanel.Tag = 'role:kpiCard';

            % Create T4KpiDyGrid
            app.T4KpiDyGrid = uigridlayout(app.T4KpiDyPanel);
            app.T4KpiDyGrid.ColumnWidth = {'1x'};
            app.T4KpiDyGrid.RowHeight = {20, '1x'};
            app.T4KpiDyGrid.ColumnSpacing = 0;
            app.T4KpiDyGrid.RowSpacing = 2;
            app.T4KpiDyGrid.Padding = [10 6 10 6];
            app.T4KpiDyGrid.BackgroundColor = [0.937 0.965 1];
            app.T4KpiDyGrid.Tag = 'role:kpiCard';

            % Create T4KpiDyTitle
            app.T4KpiDyTitle = uilabel(app.T4KpiDyGrid);
            app.T4KpiDyTitle.HorizontalAlignment = 'left';
            app.T4KpiDyTitle.FontName = 'Segoe UI';
            app.T4KpiDyTitle.FontSize = 9.5;
            app.T4KpiDyTitle.FontWeight = 'bold';
            app.T4KpiDyTitle.FontColor = [0.278 0.333 0.412];
            app.T4KpiDyTitle.Layout.Row = 1;
            app.T4KpiDyTitle.Layout.Column = 1;
            app.T4KpiDyTitle.Tag = 'role:kpiTitle';
            app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';

            % Create T4KpiDyVal
            app.T4KpiDyVal = uilabel(app.T4KpiDyGrid);
            app.T4KpiDyVal.FontName = 'Consolas';
            app.T4KpiDyVal.FontSize = 13.5;
            app.T4KpiDyVal.FontWeight = 'bold';
            app.T4KpiDyVal.FontColor = [0.059 0.165 0.373];
            app.T4KpiDyVal.Layout.Row = 2;
            app.T4KpiDyVal.Layout.Column = 1;
            app.T4KpiDyVal.Tag = 'role:kpiVal';
            app.T4KpiDyVal.Text = '—';

            % Create T4KpiExactPanel
            app.T4KpiExactPanel = uipanel(app.T4KpiGrid);
            app.T4KpiExactPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4KpiExactPanel.BorderType = 'line';
            app.T4KpiExactPanel.Title = '';
            app.T4KpiExactPanel.BackgroundColor = [0.937 0.965 1];
            app.T4KpiExactPanel.FontName = 'Segoe UI';
            app.T4KpiExactPanel.FontWeight = 'bold';
            app.T4KpiExactPanel.FontSize = 11;
            app.T4KpiExactPanel.Layout.Row = 1;
            app.T4KpiExactPanel.Layout.Column = 2;
            app.T4KpiExactPanel.Tag = 'role:kpiCard';

            % Create T4KpiExactGrid
            app.T4KpiExactGrid = uigridlayout(app.T4KpiExactPanel);
            app.T4KpiExactGrid.ColumnWidth = {'1x'};
            app.T4KpiExactGrid.RowHeight = {20, '1x'};
            app.T4KpiExactGrid.ColumnSpacing = 0;
            app.T4KpiExactGrid.RowSpacing = 2;
            app.T4KpiExactGrid.Padding = [10 6 10 6];
            app.T4KpiExactGrid.BackgroundColor = [0.937 0.965 1];
            app.T4KpiExactGrid.Tag = 'role:kpiCard';

            % Create T4KpiExactTitle
            app.T4KpiExactTitle = uilabel(app.T4KpiExactGrid);
            app.T4KpiExactTitle.HorizontalAlignment = 'left';
            app.T4KpiExactTitle.FontName = 'Segoe UI';
            app.T4KpiExactTitle.FontSize = 9.5;
            app.T4KpiExactTitle.FontWeight = 'bold';
            app.T4KpiExactTitle.FontColor = [0.278 0.333 0.412];
            app.T4KpiExactTitle.Layout.Row = 1;
            app.T4KpiExactTitle.Layout.Column = 1;
            app.T4KpiExactTitle.Tag = 'role:kpiTitle';
            app.T4KpiExactTitle.Text = 'Đạo hàm tham chiếu';

            % Create T4KpiExactVal
            app.T4KpiExactVal = uilabel(app.T4KpiExactGrid);
            app.T4KpiExactVal.FontName = 'Consolas';
            app.T4KpiExactVal.FontSize = 13.5;
            app.T4KpiExactVal.FontWeight = 'bold';
            app.T4KpiExactVal.FontColor = [0.059 0.165 0.373];
            app.T4KpiExactVal.Layout.Row = 2;
            app.T4KpiExactVal.Layout.Column = 1;
            app.T4KpiExactVal.Tag = 'role:kpiVal';
            app.T4KpiExactVal.Text = '—';

            % Create T4KpiErrPanel
            app.T4KpiErrPanel = uipanel(app.T4KpiGrid);
            app.T4KpiErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4KpiErrPanel.BorderType = 'line';
            app.T4KpiErrPanel.Title = '';
            app.T4KpiErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T4KpiErrPanel.FontName = 'Segoe UI';
            app.T4KpiErrPanel.FontWeight = 'bold';
            app.T4KpiErrPanel.FontSize = 11;
            app.T4KpiErrPanel.Layout.Row = 1;
            app.T4KpiErrPanel.Layout.Column = 3;
            app.T4KpiErrPanel.Tag = 'role:kpiCard';

            % Create T4KpiErrGrid
            app.T4KpiErrGrid = uigridlayout(app.T4KpiErrPanel);
            app.T4KpiErrGrid.ColumnWidth = {'1x'};
            app.T4KpiErrGrid.RowHeight = {20, '1x'};
            app.T4KpiErrGrid.ColumnSpacing = 0;
            app.T4KpiErrGrid.RowSpacing = 2;
            app.T4KpiErrGrid.Padding = [10 6 10 6];
            app.T4KpiErrGrid.BackgroundColor = [0.937 0.965 1];
            app.T4KpiErrGrid.Tag = 'role:kpiCard';

            % Create T4KpiErrTitle
            app.T4KpiErrTitle = uilabel(app.T4KpiErrGrid);
            app.T4KpiErrTitle.HorizontalAlignment = 'left';
            app.T4KpiErrTitle.FontName = 'Segoe UI';
            app.T4KpiErrTitle.FontSize = 9.5;
            app.T4KpiErrTitle.FontWeight = 'bold';
            app.T4KpiErrTitle.FontColor = [0.278 0.333 0.412];
            app.T4KpiErrTitle.Layout.Row = 1;
            app.T4KpiErrTitle.Layout.Column = 1;
            app.T4KpiErrTitle.Tag = 'role:kpiTitle';
            app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';

            % Create T4KpiErrVal
            app.T4KpiErrVal = uilabel(app.T4KpiErrGrid);
            app.T4KpiErrVal.FontName = 'Consolas';
            app.T4KpiErrVal.FontSize = 13.5;
            app.T4KpiErrVal.FontWeight = 'bold';
            app.T4KpiErrVal.FontColor = [0.059 0.165 0.373];
            app.T4KpiErrVal.Layout.Row = 2;
            app.T4KpiErrVal.Layout.Column = 1;
            app.T4KpiErrVal.Tag = 'role:kpiVal';
            app.T4KpiErrVal.Text = '—';

            % Create T4StatusGrid
            app.T4StatusGrid = uigridlayout(app.T4RightGrid);
            app.T4StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T4StatusGrid.RowHeight = {'1x'};
            app.T4StatusGrid.ColumnSpacing = 6;
            app.T4StatusGrid.RowSpacing = 0;
            app.T4StatusGrid.Padding = [0 0 0 0];
            app.T4StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T4StatusGrid.Tag = 'role:canvas';
            app.T4StatusGrid.Layout.Row = 2;
            app.T4StatusGrid.Layout.Column = 1;

            % Create T4NoteLbl
            app.T4NoteLbl = uilabel(app.T4StatusGrid);
            app.T4NoteLbl.VerticalAlignment = 'top';
            app.T4NoteLbl.WordWrap = 'on';
            app.T4NoteLbl.FontName = 'Segoe UI';
            app.T4NoteLbl.FontSize = 9.5;
            app.T4NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T4NoteLbl.Layout.Row = 1;
            app.T4NoteLbl.Layout.Column = 1;
            app.T4NoteLbl.Tag = 'role:note';
            app.T4NoteLbl.Text = 'Đồ thị hiển thị tiếp tuyến (cấp 1) hoặc parabol mật tiếp (cấp 2); bảng bên dưới hiển thị Richardson / so sánh.';

            % Create T4ExportHtmlBtn
            app.T4ExportHtmlBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ExportHtmlPushed, true);
            app.T4ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T4ExportHtmlBtn.FontName = 'Segoe UI';
            app.T4ExportHtmlBtn.FontSize = 9.5;
            app.T4ExportHtmlBtn.FontWeight = 'bold';
            app.T4ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T4ExportHtmlBtn.Layout.Row = 1;
            app.T4ExportHtmlBtn.Layout.Column = 2;
            app.T4ExportHtmlBtn.Tag = 'role:btnExport';
            app.T4ExportHtmlBtn.Text = 'Xuất HTML';
            app.T4ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T4ExportPngBtn
            app.T4ExportPngBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ExportPngPushed, true);
            app.T4ExportPngBtn.BackgroundColor = [1 1 1];
            app.T4ExportPngBtn.FontName = 'Segoe UI';
            app.T4ExportPngBtn.FontSize = 9.5;
            app.T4ExportPngBtn.FontWeight = 'bold';
            app.T4ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T4ExportPngBtn.Layout.Row = 1;
            app.T4ExportPngBtn.Layout.Column = 3;
            app.T4ExportPngBtn.Tag = 'role:btnExport';
            app.T4ExportPngBtn.Text = 'Xuất PNG';
            app.T4ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T4ExportCsvBtn
            app.T4ExportCsvBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ExportCsvPushed, true);
            app.T4ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T4ExportCsvBtn.FontName = 'Segoe UI';
            app.T4ExportCsvBtn.FontSize = 9.5;
            app.T4ExportCsvBtn.FontWeight = 'bold';
            app.T4ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T4ExportCsvBtn.Layout.Row = 1;
            app.T4ExportCsvBtn.Layout.Column = 4;
            app.T4ExportCsvBtn.Tag = 'role:btnExport';
            app.T4ExportCsvBtn.Text = 'Xuất CSV';
            app.T4ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T4CopyBtn
            app.T4CopyBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T4CopyPushed, true);
            app.T4CopyBtn.BackgroundColor = [1 1 1];
            app.T4CopyBtn.FontName = 'Segoe UI';
            app.T4CopyBtn.FontSize = 9.5;
            app.T4CopyBtn.FontWeight = 'bold';
            app.T4CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T4CopyBtn.Layout.Row = 1;
            app.T4CopyBtn.Layout.Column = 5;
            app.T4CopyBtn.Tag = 'role:btnExport';
            app.T4CopyBtn.Text = 'Sao chép';
            app.T4CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T4AxesPanel
            app.T4AxesPanel = uipanel(app.T4RightGrid);
            app.T4AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4AxesPanel.BorderType = 'line';
            app.T4AxesPanel.Title = '';
            app.T4AxesPanel.BackgroundColor = [1 1 1];
            app.T4AxesPanel.FontName = 'Segoe UI';
            app.T4AxesPanel.FontWeight = 'bold';
            app.T4AxesPanel.FontSize = 11;
            app.T4AxesPanel.Layout.Row = 3;
            app.T4AxesPanel.Layout.Column = 1;
            app.T4AxesPanel.Tag = 'role:card';

            % Create T4AxesGrid
            app.T4AxesGrid = uigridlayout(app.T4AxesPanel);
            app.T4AxesGrid.ColumnWidth = {'1x'};
            app.T4AxesGrid.RowHeight = {'1x'};
            app.T4AxesGrid.ColumnSpacing = 0;
            app.T4AxesGrid.RowSpacing = 0;
            app.T4AxesGrid.Padding = [4 4 4 4];
            app.T4AxesGrid.BackgroundColor = [1 1 1];
            app.T4AxesGrid.Tag = 'role:card';

            % Create T4Axes
            app.T4Axes = uiaxes(app.T4AxesGrid);
            title(app.T4Axes, 'Đồ thị hàm số và tiếp tuyến / độ cong tại x₀')
            xlabel(app.T4Axes, 'x')
            ylabel(app.T4Axes, 'y')
            app.T4Axes.FontName = 'Segoe UI';
            app.T4Axes.FontSize = 10;
            app.T4Axes.Color = [1 1 1];
            app.T4Axes.XColor = [0.059 0.09 0.165];
            app.T4Axes.YColor = [0.059 0.09 0.165];
            app.T4Axes.GridColor = [0.58 0.639 0.722];
            app.T4Axes.Box = 'on';
            app.T4Axes.XGrid = 'on';
            app.T4Axes.YGrid = 'on';
            app.T4Axes.GridAlpha = 0.25;
            app.T4Axes.Layout.Row = 1;
            app.T4Axes.Layout.Column = 1;
            app.T4Axes.Tag = 'role:axes';

            % Create T4Table
            app.T4Table = uitable(app.T4RightGrid);
            app.T4Table.ColumnName = {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Ghi chú'};
            app.T4Table.ColumnWidth = {152, 76, 114, 92, '1x'};
            app.T4Table.RowName = {};
            app.T4Table.FontName = 'Segoe UI';
            app.T4Table.FontSize = 10;
            app.T4Table.ForegroundColor = [0.059 0.09 0.165];
            app.T4Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T4Table.Layout.Row = 4;
            app.T4Table.Layout.Column = 1;
            app.T4Table.Tag = 'role:table';

            % Create Tab5TichPhan
            app.Tab5TichPhan = uitab(app.TabGroup);
            app.Tab5TichPhan.Title = '5. Tích phân';
            app.Tab5TichPhan.BackgroundColor = [0.945 0.961 0.976];
            app.Tab5TichPhan.Tag = 'role:canvas';

            % Create T5Grid
            app.T5Grid = uigridlayout(app.Tab5TichPhan);
            app.T5Grid.ColumnWidth = {365, '1x'};
            app.T5Grid.RowHeight = {'1x'};
            app.T5Grid.ColumnSpacing = 10;
            app.T5Grid.RowSpacing = 10;
            app.T5Grid.Padding = [10 10 10 10];
            app.T5Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T5Grid.Tag = 'role:canvas';

            % Create T5InputPanel
            app.T5InputPanel = uipanel(app.T5Grid);
            app.T5InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T5InputPanel.BorderType = 'line';
            app.T5InputPanel.Title = 'Thiết lập tính tích phân xác định';
            app.T5InputPanel.BackgroundColor = [1 1 1];
            app.T5InputPanel.FontName = 'Segoe UI';
            app.T5InputPanel.FontWeight = 'bold';
            app.T5InputPanel.FontSize = 11;
            app.T5InputPanel.Layout.Row = 1;
            app.T5InputPanel.Layout.Column = 1;
            app.T5InputPanel.Tag = 'role:card';

            % Create T5InputGrid
            app.T5InputGrid = uigridlayout(app.T5InputPanel);
            app.T5InputGrid.ColumnWidth = {108, '1x'};
            app.T5InputGrid.RowHeight = {25, 25, 25, 38, 38, 25, 25, 25, 25, 25, 30, 28, 26, '1x'};
            app.T5InputGrid.ColumnSpacing = 8;
            app.T5InputGrid.RowSpacing = 5;
            app.T5InputGrid.Padding = [10 8 10 8];
            app.T5InputGrid.BackgroundColor = [1 1 1];
            app.T5InputGrid.Tag = 'role:card';

            % Create T5PresetLbl
            app.T5PresetLbl = uilabel(app.T5InputGrid);
            app.T5PresetLbl.HorizontalAlignment = 'left';
            app.T5PresetLbl.FontName = 'Segoe UI';
            app.T5PresetLbl.FontSize = 10.5;
            app.T5PresetLbl.FontWeight = 'bold';
            app.T5PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T5PresetLbl.Layout.Row = 1;
            app.T5PresetLbl.Layout.Column = 1;
            app.T5PresetLbl.Tag = 'role:textDark';
            app.T5PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T5PresetDD
            app.T5PresetDD = uidropdown(app.T5InputGrid);
            app.T5PresetDD.Items = {'Lab7: x^3*sin(x) trên [0, 1] (N=12)', 'Đa thức bậc 3 (N=7 lẻ, Simpson hỗn hợp)', 'Dữ liệu (x,y) lưới không đều', 'Hàm âm: sin(x) - 1.5 trên [0, pi]', 'Đa thức bậc 9 (Gauss-Legendre 5 điểm)'};
            app.T5PresetDD.ValueChangedFcn = createCallbackFcn(app, @T5PresetChanged, true);
            app.T5PresetDD.FontName = 'Segoe UI';
            app.T5PresetDD.FontSize = 10.5;
            app.T5PresetDD.FontColor = [0.059 0.09 0.165];
            app.T5PresetDD.BackgroundColor = [1 1 1];
            app.T5PresetDD.Layout.Row = 1;
            app.T5PresetDD.Layout.Column = 2;
            app.T5PresetDD.Tag = 'role:input';
            app.T5PresetDD.Value = 'Lab7: x^3*sin(x) trên [0, 1] (N=12)';
            app.T5PresetDD.Tooltip = {'Chọn nhanh bài toán tích phân mẫu gồm cả hàm âm, Romberg và Gauss-Legendre'};

            % Create T5ModeLbl
            app.T5ModeLbl = uilabel(app.T5InputGrid);
            app.T5ModeLbl.HorizontalAlignment = 'left';
            app.T5ModeLbl.FontName = 'Segoe UI';
            app.T5ModeLbl.FontSize = 10.5;
            app.T5ModeLbl.FontWeight = 'bold';
            app.T5ModeLbl.FontColor = [0.059 0.09 0.165];
            app.T5ModeLbl.Layout.Row = 2;
            app.T5ModeLbl.Layout.Column = 1;
            app.T5ModeLbl.Tag = 'role:textDark';
            app.T5ModeLbl.Text = 'Chế độ nhập:';

            % Create T5ModeDD
            app.T5ModeDD = uidropdown(app.T5InputGrid);
            app.T5ModeDD.Items = {'Hàm số f(x)', 'Dữ liệu (x, y)'};
            app.T5ModeDD.ValueChangedFcn = createCallbackFcn(app, @T5ModeChanged, true);
            app.T5ModeDD.FontName = 'Segoe UI';
            app.T5ModeDD.FontSize = 10.5;
            app.T5ModeDD.FontColor = [0.059 0.09 0.165];
            app.T5ModeDD.BackgroundColor = [1 1 1];
            app.T5ModeDD.Layout.Row = 2;
            app.T5ModeDD.Layout.Column = 2;
            app.T5ModeDD.Tag = 'role:input';
            app.T5ModeDD.Value = 'Hàm số f(x)';

            % Create T5FxLbl
            app.T5FxLbl = uilabel(app.T5InputGrid);
            app.T5FxLbl.HorizontalAlignment = 'left';
            app.T5FxLbl.FontName = 'Segoe UI';
            app.T5FxLbl.FontSize = 10.5;
            app.T5FxLbl.FontWeight = 'bold';
            app.T5FxLbl.FontColor = [0.059 0.09 0.165];
            app.T5FxLbl.Layout.Row = 3;
            app.T5FxLbl.Layout.Column = 1;
            app.T5FxLbl.Tag = 'role:textDark';
            app.T5FxLbl.Text = 'Hàm số f(x):';

            % Create T5FxEdit
            app.T5FxEdit = uieditfield(app.T5InputGrid, 'text');
            app.T5FxEdit.FontName = 'Consolas';
            app.T5FxEdit.FontSize = 10.5;
            app.T5FxEdit.FontColor = [0.059 0.09 0.165];
            app.T5FxEdit.BackgroundColor = [1 1 1];
            app.T5FxEdit.Layout.Row = 3;
            app.T5FxEdit.Layout.Column = 2;
            app.T5FxEdit.Tag = 'role:input';
            app.T5FxEdit.Value = 'x^3 * sin(x)';

            % Create T5XLbl
            app.T5XLbl = uilabel(app.T5InputGrid);
            app.T5XLbl.HorizontalAlignment = 'left';
            app.T5XLbl.FontName = 'Segoe UI';
            app.T5XLbl.FontSize = 10.5;
            app.T5XLbl.FontWeight = 'bold';
            app.T5XLbl.FontColor = [0.059 0.09 0.165];
            app.T5XLbl.Layout.Row = 4;
            app.T5XLbl.Layout.Column = 1;
            app.T5XLbl.Tag = 'role:textDark';
            app.T5XLbl.Text = 'Mảng x:';

            % Create T5XEdit
            app.T5XEdit = uitextarea(app.T5InputGrid);
            app.T5XEdit.ValueChangedFcn = createCallbackFcn(app, @T5XChanged, true);
            app.T5XEdit.Editable = 'on';
            app.T5XEdit.FontName = 'Consolas';
            app.T5XEdit.FontSize = 9.5;
            app.T5XEdit.FontColor = [0.059 0.09 0.165];
            app.T5XEdit.BackgroundColor = [1 1 1];
            app.T5XEdit.Layout.Row = 4;
            app.T5XEdit.Layout.Column = 2;
            app.T5XEdit.Tag = 'role:input';
            app.T5XEdit.Value = {'0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5'};

            % Create T5YLbl
            app.T5YLbl = uilabel(app.T5InputGrid);
            app.T5YLbl.HorizontalAlignment = 'left';
            app.T5YLbl.FontName = 'Segoe UI';
            app.T5YLbl.FontSize = 10.5;
            app.T5YLbl.FontWeight = 'bold';
            app.T5YLbl.FontColor = [0.059 0.09 0.165];
            app.T5YLbl.Layout.Row = 5;
            app.T5YLbl.Layout.Column = 1;
            app.T5YLbl.Tag = 'role:textDark';
            app.T5YLbl.Text = 'Mảng y:';

            % Create T5YEdit
            app.T5YEdit = uitextarea(app.T5InputGrid);
            app.T5YEdit.Editable = 'on';
            app.T5YEdit.FontName = 'Consolas';
            app.T5YEdit.FontSize = 9.5;
            app.T5YEdit.FontColor = [0.059 0.09 0.165];
            app.T5YEdit.BackgroundColor = [1 1 1];
            app.T5YEdit.Layout.Row = 5;
            app.T5YEdit.Layout.Column = 2;
            app.T5YEdit.Tag = 'role:input';
            app.T5YEdit.Value = {'0, 0.00386, 0.05993, 0.28759, 0.84147, 1.85348, 3.36654'};

            % Create T5ALbl
            app.T5ALbl = uilabel(app.T5InputGrid);
            app.T5ALbl.HorizontalAlignment = 'left';
            app.T5ALbl.FontName = 'Segoe UI';
            app.T5ALbl.FontSize = 10.5;
            app.T5ALbl.FontWeight = 'bold';
            app.T5ALbl.FontColor = [0.059 0.09 0.165];
            app.T5ALbl.Layout.Row = 6;
            app.T5ALbl.Layout.Column = 1;
            app.T5ALbl.Tag = 'role:textDark';
            app.T5ALbl.Text = 'Cận dưới a:';

            % Create T5AEdit
            app.T5AEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5AEdit.ValueDisplayFormat = '%.8g';
            app.T5AEdit.FontName = 'Consolas';
            app.T5AEdit.FontSize = 11;
            app.T5AEdit.FontColor = [0.059 0.09 0.165];
            app.T5AEdit.BackgroundColor = [1 1 1];
            app.T5AEdit.Layout.Row = 6;
            app.T5AEdit.Layout.Column = 2;
            app.T5AEdit.Tag = 'role:input';
            app.T5AEdit.Value = 0;

            % Create T5BLbl
            app.T5BLbl = uilabel(app.T5InputGrid);
            app.T5BLbl.HorizontalAlignment = 'left';
            app.T5BLbl.FontName = 'Segoe UI';
            app.T5BLbl.FontSize = 10.5;
            app.T5BLbl.FontWeight = 'bold';
            app.T5BLbl.FontColor = [0.059 0.09 0.165];
            app.T5BLbl.Layout.Row = 7;
            app.T5BLbl.Layout.Column = 1;
            app.T5BLbl.Tag = 'role:textDark';
            app.T5BLbl.Text = 'Cận trên b:';

            % Create T5BEdit
            app.T5BEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5BEdit.ValueDisplayFormat = '%.8g';
            app.T5BEdit.FontName = 'Consolas';
            app.T5BEdit.FontSize = 11;
            app.T5BEdit.FontColor = [0.059 0.09 0.165];
            app.T5BEdit.BackgroundColor = [1 1 1];
            app.T5BEdit.Layout.Row = 7;
            app.T5BEdit.Layout.Column = 2;
            app.T5BEdit.Tag = 'role:input';
            app.T5BEdit.Value = 1;

            % Create T5NLbl
            app.T5NLbl = uilabel(app.T5InputGrid);
            app.T5NLbl.HorizontalAlignment = 'left';
            app.T5NLbl.FontName = 'Segoe UI';
            app.T5NLbl.FontSize = 10.5;
            app.T5NLbl.FontWeight = 'bold';
            app.T5NLbl.FontColor = [0.059 0.09 0.165];
            app.T5NLbl.Layout.Row = 8;
            app.T5NLbl.Layout.Column = 1;
            app.T5NLbl.Tag = 'role:textDark';
            app.T5NLbl.Text = 'Số đoạn N:';

            % Create T5NEdit
            app.T5NEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5NEdit.ValueDisplayFormat = '%.0f';
            app.T5NEdit.FontName = 'Consolas';
            app.T5NEdit.FontSize = 11;
            app.T5NEdit.FontColor = [0.059 0.09 0.165];
            app.T5NEdit.BackgroundColor = [1 1 1];
            app.T5NEdit.Layout.Row = 8;
            app.T5NEdit.Layout.Column = 2;
            app.T5NEdit.Tag = 'role:input';
            app.T5NEdit.Value = 12;
            app.T5NEdit.Limits = [1 1000000];
            app.T5NEdit.RoundFractionalValues = 'on';
            app.T5NEdit.Tooltip = {'Số đoạn chia N (với Gauss-Legendre: số đoạn con chia ghép; Romberg tự chia 2^k)'};

            % Create T5MethodLbl
            app.T5MethodLbl = uilabel(app.T5InputGrid);
            app.T5MethodLbl.HorizontalAlignment = 'left';
            app.T5MethodLbl.FontName = 'Segoe UI';
            app.T5MethodLbl.FontSize = 10.5;
            app.T5MethodLbl.FontWeight = 'bold';
            app.T5MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T5MethodLbl.Layout.Row = 9;
            app.T5MethodLbl.Layout.Column = 1;
            app.T5MethodLbl.Tag = 'role:textDark';
            app.T5MethodLbl.Text = 'Phương pháp:';

            % Create T5MethodDD
            app.T5MethodDD = uidropdown(app.T5InputGrid);
            app.T5MethodDD.Items = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)', 'Tích phân Romberg', 'Gauss-Legendre'};
            app.T5MethodDD.ValueChangedFcn = createCallbackFcn(app, @T5MethodChanged, true);
            app.T5MethodDD.FontName = 'Segoe UI';
            app.T5MethodDD.FontSize = 10.5;
            app.T5MethodDD.FontColor = [0.059 0.09 0.165];
            app.T5MethodDD.BackgroundColor = [1 1 1];
            app.T5MethodDD.Layout.Row = 9;
            app.T5MethodDD.Layout.Column = 2;
            app.T5MethodDD.Tag = 'role:input';
            app.T5MethodDD.Value = 'Simpson 1/3';
            app.T5MethodDD.Tooltip = {'Gồm Hình thang, Simpson 1/3, 3/8, Hỗn hợp, Romberg và cầu phương Gauss-Legendre'};

            % Create T5GaussLbl
            app.T5GaussLbl = uilabel(app.T5InputGrid);
            app.T5GaussLbl.HorizontalAlignment = 'left';
            app.T5GaussLbl.FontName = 'Segoe UI';
            app.T5GaussLbl.FontSize = 10.5;
            app.T5GaussLbl.FontWeight = 'bold';
            app.T5GaussLbl.FontColor = [0.059 0.09 0.165];
            app.T5GaussLbl.Layout.Row = 10;
            app.T5GaussLbl.Layout.Column = 1;
            app.T5GaussLbl.Tag = 'role:textDark';
            app.T5GaussLbl.Text = 'Nút Gauss:';

            % Create T5GaussPtsDD
            app.T5GaussPtsDD = uidropdown(app.T5InputGrid);
            app.T5GaussPtsDD.Items = {'2 điểm', '3 điểm', '4 điểm', '5 điểm'};
            app.T5GaussPtsDD.FontName = 'Segoe UI';
            app.T5GaussPtsDD.FontSize = 10.5;
            app.T5GaussPtsDD.FontColor = [0.059 0.09 0.165];
            app.T5GaussPtsDD.BackgroundColor = [1 1 1];
            app.T5GaussPtsDD.Layout.Row = 10;
            app.T5GaussPtsDD.Layout.Column = 2;
            app.T5GaussPtsDD.Tag = 'role:input';
            app.T5GaussPtsDD.Value = '3 điểm';
            app.T5GaussPtsDD.Tooltip = {'Số nút cầu phương Gauss-Legendre trên mỗi đoạn con (chính xác đa thức bậc 2m-1)'};

            % Create T5CalcBtn
            app.T5CalcBtn = uibutton(app.T5InputGrid, 'push');
            app.T5CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T5CalcPushed, true);
            app.T5CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T5CalcBtn.FontName = 'Segoe UI';
            app.T5CalcBtn.FontSize = 11;
            app.T5CalcBtn.FontWeight = 'bold';
            app.T5CalcBtn.FontColor = [1 1 1];
            app.T5CalcBtn.Layout.Row = 11;
            app.T5CalcBtn.Layout.Column = [1 2];
            app.T5CalcBtn.Tag = 'role:btnPrimary';
            app.T5CalcBtn.Text = 'Tính tích phân I (Ctrl+Enter)';
            app.T5CalcBtn.Tooltip = {'Tính tích phân xác định bằng phương pháp đang chọn'};

            % Create T5CompareBtn
            app.T5CompareBtn = uibutton(app.T5InputGrid, 'push');
            app.T5CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ComparePushed, true);
            app.T5CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T5CompareBtn.FontName = 'Segoe UI';
            app.T5CompareBtn.FontSize = 11;
            app.T5CompareBtn.FontWeight = 'bold';
            app.T5CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T5CompareBtn.Layout.Row = 12;
            app.T5CompareBtn.Layout.Column = [1 2];
            app.T5CompareBtn.Tag = 'role:btnSecondary';
            app.T5CompareBtn.Text = 'So sánh các phương pháp';
            app.T5CompareBtn.Tooltip = {'Đối chiếu sai số giữa 6 phương pháp (chế độ Hàm số) hoặc 4 phương pháp (chế độ Dữ liệu)'};

            % Create T5ToolGrid
            app.T5ToolGrid = uigridlayout(app.T5InputGrid);
            app.T5ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T5ToolGrid.RowHeight = {'1x'};
            app.T5ToolGrid.ColumnSpacing = 8;
            app.T5ToolGrid.RowSpacing = 0;
            app.T5ToolGrid.Padding = [0 0 0 0];
            app.T5ToolGrid.BackgroundColor = [1 1 1];
            app.T5ToolGrid.Tag = 'role:card';
            app.T5ToolGrid.Layout.Row = 13;
            app.T5ToolGrid.Layout.Column = [1 2];

            % Create T5ImportBtn
            app.T5ImportBtn = uibutton(app.T5ToolGrid, 'push');
            app.T5ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ImportPushed, true);
            app.T5ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T5ImportBtn.FontName = 'Segoe UI';
            app.T5ImportBtn.FontSize = 11;
            app.T5ImportBtn.FontWeight = 'normal';
            app.T5ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T5ImportBtn.Layout.Row = 1;
            app.T5ImportBtn.Layout.Column = 1;
            app.T5ImportBtn.Tag = 'role:btnNeutral';
            app.T5ImportBtn.Text = 'Nhập CSV/Excel';
            app.T5ImportBtn.Tooltip = {'Nhập bảng (x, y) từ tệp ngoài và tự chuyển sang chế độ Dữ liệu (x, y)'};

            % Create T5ClearBtn
            app.T5ClearBtn = uibutton(app.T5ToolGrid, 'push');
            app.T5ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ClearPushed, true);
            app.T5ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T5ClearBtn.FontName = 'Segoe UI';
            app.T5ClearBtn.FontSize = 11;
            app.T5ClearBtn.FontWeight = 'normal';
            app.T5ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T5ClearBtn.Layout.Row = 1;
            app.T5ClearBtn.Layout.Column = 2;
            app.T5ClearBtn.Tag = 'role:btnNeutral';
            app.T5ClearBtn.Text = 'Xóa kết quả';

            % Create T5HintLbl
            app.T5HintLbl = uilabel(app.T5InputGrid);
            app.T5HintLbl.VerticalAlignment = 'top';
            app.T5HintLbl.WordWrap = 'on';
            app.T5HintLbl.FontName = 'Segoe UI';
            app.T5HintLbl.FontSize = 9;
            app.T5HintLbl.FontColor = [0.278 0.333 0.412];
            app.T5HintLbl.Layout.Row = 14;
            app.T5HintLbl.Layout.Column = [1 2];
            app.T5HintLbl.Tag = 'role:textMuted';
            app.T5HintLbl.Text = 'Simpson 1/3 cần N chẵn · 3/8 cần N⋮3 · Hỗn hợp mọi N≥3 · Romberg tự tăng tầng · Gauss-Legendre chính xác đa thức bậc 2m-1.';

            % Create T5RightGrid
            app.T5RightGrid = uigridlayout(app.T5Grid);
            app.T5RightGrid.ColumnWidth = {'1x'};
            app.T5RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T5RightGrid.ColumnSpacing = 8;
            app.T5RightGrid.RowSpacing = 8;
            app.T5RightGrid.Padding = [0 0 0 0];
            app.T5RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T5RightGrid.Tag = 'role:canvas';
            app.T5RightGrid.Layout.Row = 1;
            app.T5RightGrid.Layout.Column = 2;

            % Create T5KpiGrid
            app.T5KpiGrid = uigridlayout(app.T5RightGrid);
            app.T5KpiGrid.ColumnWidth = {'1.15x', '1.15x', '1.25x'};
            app.T5KpiGrid.RowHeight = {'1x'};
            app.T5KpiGrid.ColumnSpacing = 8;
            app.T5KpiGrid.RowSpacing = 0;
            app.T5KpiGrid.Padding = [0 0 0 0];
            app.T5KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T5KpiGrid.Tag = 'role:canvas';
            app.T5KpiGrid.Layout.Row = 1;
            app.T5KpiGrid.Layout.Column = 1;

            % Create T5KpiValPanel
            app.T5KpiValPanel = uipanel(app.T5KpiGrid);
            app.T5KpiValPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5KpiValPanel.BorderType = 'line';
            app.T5KpiValPanel.Title = '';
            app.T5KpiValPanel.BackgroundColor = [0.937 0.965 1];
            app.T5KpiValPanel.FontName = 'Segoe UI';
            app.T5KpiValPanel.FontWeight = 'bold';
            app.T5KpiValPanel.FontSize = 11;
            app.T5KpiValPanel.Layout.Row = 1;
            app.T5KpiValPanel.Layout.Column = 1;
            app.T5KpiValPanel.Tag = 'role:kpiCard';

            % Create T5KpiValGrid
            app.T5KpiValGrid = uigridlayout(app.T5KpiValPanel);
            app.T5KpiValGrid.ColumnWidth = {'1x'};
            app.T5KpiValGrid.RowHeight = {20, '1x'};
            app.T5KpiValGrid.ColumnSpacing = 0;
            app.T5KpiValGrid.RowSpacing = 2;
            app.T5KpiValGrid.Padding = [10 6 10 6];
            app.T5KpiValGrid.BackgroundColor = [0.937 0.965 1];
            app.T5KpiValGrid.Tag = 'role:kpiCard';

            % Create T5KpiValTitle
            app.T5KpiValTitle = uilabel(app.T5KpiValGrid);
            app.T5KpiValTitle.HorizontalAlignment = 'left';
            app.T5KpiValTitle.FontName = 'Segoe UI';
            app.T5KpiValTitle.FontSize = 9.5;
            app.T5KpiValTitle.FontWeight = 'bold';
            app.T5KpiValTitle.FontColor = [0.278 0.333 0.412];
            app.T5KpiValTitle.Layout.Row = 1;
            app.T5KpiValTitle.Layout.Column = 1;
            app.T5KpiValTitle.Tag = 'role:kpiTitle';
            app.T5KpiValTitle.Text = 'Giá trị tích phân I';

            % Create T5KpiValVal
            app.T5KpiValVal = uilabel(app.T5KpiValGrid);
            app.T5KpiValVal.FontName = 'Consolas';
            app.T5KpiValVal.FontSize = 13.5;
            app.T5KpiValVal.FontWeight = 'bold';
            app.T5KpiValVal.FontColor = [0.059 0.165 0.373];
            app.T5KpiValVal.Layout.Row = 2;
            app.T5KpiValVal.Layout.Column = 1;
            app.T5KpiValVal.Tag = 'role:kpiVal';
            app.T5KpiValVal.Text = '—';

            % Create T5KpiExactPanel
            app.T5KpiExactPanel = uipanel(app.T5KpiGrid);
            app.T5KpiExactPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5KpiExactPanel.BorderType = 'line';
            app.T5KpiExactPanel.Title = '';
            app.T5KpiExactPanel.BackgroundColor = [0.937 0.965 1];
            app.T5KpiExactPanel.FontName = 'Segoe UI';
            app.T5KpiExactPanel.FontWeight = 'bold';
            app.T5KpiExactPanel.FontSize = 11;
            app.T5KpiExactPanel.Layout.Row = 1;
            app.T5KpiExactPanel.Layout.Column = 2;
            app.T5KpiExactPanel.Tag = 'role:kpiCard';

            % Create T5KpiExactGrid
            app.T5KpiExactGrid = uigridlayout(app.T5KpiExactPanel);
            app.T5KpiExactGrid.ColumnWidth = {'1x'};
            app.T5KpiExactGrid.RowHeight = {20, '1x'};
            app.T5KpiExactGrid.ColumnSpacing = 0;
            app.T5KpiExactGrid.RowSpacing = 2;
            app.T5KpiExactGrid.Padding = [10 6 10 6];
            app.T5KpiExactGrid.BackgroundColor = [0.937 0.965 1];
            app.T5KpiExactGrid.Tag = 'role:kpiCard';

            % Create T5KpiExactTitle
            app.T5KpiExactTitle = uilabel(app.T5KpiExactGrid);
            app.T5KpiExactTitle.HorizontalAlignment = 'left';
            app.T5KpiExactTitle.FontName = 'Segoe UI';
            app.T5KpiExactTitle.FontSize = 9.5;
            app.T5KpiExactTitle.FontWeight = 'bold';
            app.T5KpiExactTitle.FontColor = [0.278 0.333 0.412];
            app.T5KpiExactTitle.Layout.Row = 1;
            app.T5KpiExactTitle.Layout.Column = 1;
            app.T5KpiExactTitle.Tag = 'role:kpiTitle';
            app.T5KpiExactTitle.Text = 'Tham chiếu integral()';

            % Create T5KpiExactVal
            app.T5KpiExactVal = uilabel(app.T5KpiExactGrid);
            app.T5KpiExactVal.FontName = 'Consolas';
            app.T5KpiExactVal.FontSize = 13.5;
            app.T5KpiExactVal.FontWeight = 'bold';
            app.T5KpiExactVal.FontColor = [0.059 0.165 0.373];
            app.T5KpiExactVal.Layout.Row = 2;
            app.T5KpiExactVal.Layout.Column = 1;
            app.T5KpiExactVal.Tag = 'role:kpiVal';
            app.T5KpiExactVal.Text = '—';

            % Create T5KpiErrPanel
            app.T5KpiErrPanel = uipanel(app.T5KpiGrid);
            app.T5KpiErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5KpiErrPanel.BorderType = 'line';
            app.T5KpiErrPanel.Title = '';
            app.T5KpiErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T5KpiErrPanel.FontName = 'Segoe UI';
            app.T5KpiErrPanel.FontWeight = 'bold';
            app.T5KpiErrPanel.FontSize = 11;
            app.T5KpiErrPanel.Layout.Row = 1;
            app.T5KpiErrPanel.Layout.Column = 3;
            app.T5KpiErrPanel.Tag = 'role:kpiCard';

            % Create T5KpiErrGrid
            app.T5KpiErrGrid = uigridlayout(app.T5KpiErrPanel);
            app.T5KpiErrGrid.ColumnWidth = {'1x'};
            app.T5KpiErrGrid.RowHeight = {20, '1x'};
            app.T5KpiErrGrid.ColumnSpacing = 0;
            app.T5KpiErrGrid.RowSpacing = 2;
            app.T5KpiErrGrid.Padding = [10 6 10 6];
            app.T5KpiErrGrid.BackgroundColor = [0.937 0.965 1];
            app.T5KpiErrGrid.Tag = 'role:kpiCard';

            % Create T5KpiErrTitle
            app.T5KpiErrTitle = uilabel(app.T5KpiErrGrid);
            app.T5KpiErrTitle.HorizontalAlignment = 'left';
            app.T5KpiErrTitle.FontName = 'Segoe UI';
            app.T5KpiErrTitle.FontSize = 9.5;
            app.T5KpiErrTitle.FontWeight = 'bold';
            app.T5KpiErrTitle.FontColor = [0.278 0.333 0.412];
            app.T5KpiErrTitle.Layout.Row = 1;
            app.T5KpiErrTitle.Layout.Column = 1;
            app.T5KpiErrTitle.Tag = 'role:kpiTitle';
            app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';

            % Create T5KpiErrVal
            app.T5KpiErrVal = uilabel(app.T5KpiErrGrid);
            app.T5KpiErrVal.FontName = 'Consolas';
            app.T5KpiErrVal.FontSize = 13.5;
            app.T5KpiErrVal.FontWeight = 'bold';
            app.T5KpiErrVal.FontColor = [0.059 0.165 0.373];
            app.T5KpiErrVal.Layout.Row = 2;
            app.T5KpiErrVal.Layout.Column = 1;
            app.T5KpiErrVal.Tag = 'role:kpiVal';
            app.T5KpiErrVal.Text = '—';

            % Create T5StatusGrid
            app.T5StatusGrid = uigridlayout(app.T5RightGrid);
            app.T5StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T5StatusGrid.RowHeight = {'1x'};
            app.T5StatusGrid.ColumnSpacing = 6;
            app.T5StatusGrid.RowSpacing = 0;
            app.T5StatusGrid.Padding = [0 0 0 0];
            app.T5StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T5StatusGrid.Tag = 'role:canvas';
            app.T5StatusGrid.Layout.Row = 2;
            app.T5StatusGrid.Layout.Column = 1;

            % Create T5NoteLbl
            app.T5NoteLbl = uilabel(app.T5StatusGrid);
            app.T5NoteLbl.VerticalAlignment = 'top';
            app.T5NoteLbl.WordWrap = 'on';
            app.T5NoteLbl.FontName = 'Segoe UI';
            app.T5NoteLbl.FontSize = 9.5;
            app.T5NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T5NoteLbl.Layout.Row = 1;
            app.T5NoteLbl.Layout.Column = 1;
            app.T5NoteLbl.Tag = 'role:note';
            app.T5NoteLbl.Text = 'Đồ thị tô bóng miền diện tích tích phân (hỗ trợ cả hàm âm và cận đảo a > b).';

            % Create T5ExportHtmlBtn
            app.T5ExportHtmlBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ExportHtmlPushed, true);
            app.T5ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T5ExportHtmlBtn.FontName = 'Segoe UI';
            app.T5ExportHtmlBtn.FontSize = 9.5;
            app.T5ExportHtmlBtn.FontWeight = 'bold';
            app.T5ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T5ExportHtmlBtn.Layout.Row = 1;
            app.T5ExportHtmlBtn.Layout.Column = 2;
            app.T5ExportHtmlBtn.Tag = 'role:btnExport';
            app.T5ExportHtmlBtn.Text = 'Xuất HTML';
            app.T5ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T5ExportPngBtn
            app.T5ExportPngBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ExportPngPushed, true);
            app.T5ExportPngBtn.BackgroundColor = [1 1 1];
            app.T5ExportPngBtn.FontName = 'Segoe UI';
            app.T5ExportPngBtn.FontSize = 9.5;
            app.T5ExportPngBtn.FontWeight = 'bold';
            app.T5ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T5ExportPngBtn.Layout.Row = 1;
            app.T5ExportPngBtn.Layout.Column = 3;
            app.T5ExportPngBtn.Tag = 'role:btnExport';
            app.T5ExportPngBtn.Text = 'Xuất PNG';
            app.T5ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T5ExportCsvBtn
            app.T5ExportCsvBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ExportCsvPushed, true);
            app.T5ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T5ExportCsvBtn.FontName = 'Segoe UI';
            app.T5ExportCsvBtn.FontSize = 9.5;
            app.T5ExportCsvBtn.FontWeight = 'bold';
            app.T5ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T5ExportCsvBtn.Layout.Row = 1;
            app.T5ExportCsvBtn.Layout.Column = 4;
            app.T5ExportCsvBtn.Tag = 'role:btnExport';
            app.T5ExportCsvBtn.Text = 'Xuất CSV';
            app.T5ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T5CopyBtn
            app.T5CopyBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T5CopyPushed, true);
            app.T5CopyBtn.BackgroundColor = [1 1 1];
            app.T5CopyBtn.FontName = 'Segoe UI';
            app.T5CopyBtn.FontSize = 9.5;
            app.T5CopyBtn.FontWeight = 'bold';
            app.T5CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T5CopyBtn.Layout.Row = 1;
            app.T5CopyBtn.Layout.Column = 5;
            app.T5CopyBtn.Tag = 'role:btnExport';
            app.T5CopyBtn.Text = 'Sao chép';
            app.T5CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T5AxesPanel
            app.T5AxesPanel = uipanel(app.T5RightGrid);
            app.T5AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5AxesPanel.BorderType = 'line';
            app.T5AxesPanel.Title = '';
            app.T5AxesPanel.BackgroundColor = [1 1 1];
            app.T5AxesPanel.FontName = 'Segoe UI';
            app.T5AxesPanel.FontWeight = 'bold';
            app.T5AxesPanel.FontSize = 11;
            app.T5AxesPanel.Layout.Row = 3;
            app.T5AxesPanel.Layout.Column = 1;
            app.T5AxesPanel.Tag = 'role:card';

            % Create T5AxesGrid
            app.T5AxesGrid = uigridlayout(app.T5AxesPanel);
            app.T5AxesGrid.ColumnWidth = {'1x'};
            app.T5AxesGrid.RowHeight = {'1x'};
            app.T5AxesGrid.ColumnSpacing = 0;
            app.T5AxesGrid.RowSpacing = 0;
            app.T5AxesGrid.Padding = [4 4 4 4];
            app.T5AxesGrid.BackgroundColor = [1 1 1];
            app.T5AxesGrid.Tag = 'role:card';

            % Create T5Axes
            app.T5Axes = uiaxes(app.T5AxesGrid);
            title(app.T5Axes, 'Miền diện tích tích phân xác định')
            xlabel(app.T5Axes, 'x')
            ylabel(app.T5Axes, 'f(x)')
            app.T5Axes.FontName = 'Segoe UI';
            app.T5Axes.FontSize = 10;
            app.T5Axes.Color = [1 1 1];
            app.T5Axes.XColor = [0.059 0.09 0.165];
            app.T5Axes.YColor = [0.059 0.09 0.165];
            app.T5Axes.GridColor = [0.58 0.639 0.722];
            app.T5Axes.Box = 'on';
            app.T5Axes.XGrid = 'on';
            app.T5Axes.YGrid = 'on';
            app.T5Axes.GridAlpha = 0.25;
            app.T5Axes.Layout.Row = 1;
            app.T5Axes.Layout.Column = 1;
            app.T5Axes.Tag = 'role:axes';

            % Create T5Table
            app.T5Table = uitable(app.T5RightGrid);
            app.T5Table.ColumnName = {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'};
            app.T5Table.ColumnWidth = {142, 96, 76, 76, '1x'};
            app.T5Table.RowName = {};
            app.T5Table.FontName = 'Segoe UI';
            app.T5Table.FontSize = 10;
            app.T5Table.ForegroundColor = [0.059 0.09 0.165];
            app.T5Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T5Table.Layout.Row = 4;
            app.T5Table.Layout.Column = 1;
            app.T5Table.Tag = 'role:table';

            % Create Tab6GioiThieu
            app.Tab6GioiThieu = uitab(app.TabGroup);
            app.Tab6GioiThieu.Title = '6. Giới thiệu nhóm';
            app.Tab6GioiThieu.BackgroundColor = [0.945 0.961 0.976];
            app.Tab6GioiThieu.Tag = 'role:canvas';

            % Create T6Grid
            app.T6Grid = uigridlayout(app.Tab6GioiThieu);
            app.T6Grid.ColumnWidth = {'1x'};
            app.T6Grid.RowHeight = {102, 184, '1x'};
            app.T6Grid.ColumnSpacing = 12;
            app.T6Grid.RowSpacing = 12;
            app.T6Grid.Padding = [14 12 14 12];
            app.T6Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T6Grid.Tag = 'role:canvas';

            % Create T6HeroPanel
            app.T6HeroPanel = uipanel(app.T6Grid);
            app.T6HeroPanel.ForegroundColor = [0.114 0.306 0.847];
            app.T6HeroPanel.BorderType = 'line';
            app.T6HeroPanel.Title = '';
            app.T6HeroPanel.BackgroundColor = [0.937 0.965 1];
            app.T6HeroPanel.FontName = 'Segoe UI';
            app.T6HeroPanel.FontWeight = 'bold';
            app.T6HeroPanel.FontSize = 11;
            app.T6HeroPanel.Layout.Row = 1;
            app.T6HeroPanel.Layout.Column = 1;
            app.T6HeroPanel.Tag = 'role:hero';

            % Create T6HeroGrid
            app.T6HeroGrid = uigridlayout(app.T6HeroPanel);
            app.T6HeroGrid.ColumnWidth = {'1x', 155};
            app.T6HeroGrid.RowHeight = {28, 30, 22};
            app.T6HeroGrid.ColumnSpacing = 12;
            app.T6HeroGrid.RowSpacing = 2;
            app.T6HeroGrid.Padding = [16 8 16 8];
            app.T6HeroGrid.BackgroundColor = [0.937 0.965 1];
            app.T6HeroGrid.Tag = 'role:hero';

            % Create T6HeroTitle
            app.T6HeroTitle = uilabel(app.T6HeroGrid);
            app.T6HeroTitle.HorizontalAlignment = 'left';
            app.T6HeroTitle.FontName = 'Segoe UI';
            app.T6HeroTitle.FontSize = 14.2;
            app.T6HeroTitle.FontWeight = 'bold';
            app.T6HeroTitle.FontColor = [0.059 0.165 0.373];
            app.T6HeroTitle.Layout.Row = 1;
            app.T6HeroTitle.Layout.Column = 1;
            app.T6HeroTitle.Tag = 'role:textAccent';
            app.T6HeroTitle.Text = 'ĐỒ ÁN THỰC HÀNH PHƯƠNG PHÁP TÍNH - ỨNG DỤNG MATLAB APP DESIGNER';

            % Create T6HeroSub
            app.T6HeroSub = uilabel(app.T6HeroGrid);
            app.T6HeroSub.HorizontalAlignment = 'left';
            app.T6HeroSub.FontName = 'Segoe UI';
            app.T6HeroSub.FontSize = 11;
            app.T6HeroSub.FontWeight = 'bold';
            app.T6HeroSub.FontColor = [0.118 0.227 0.541];
            app.T6HeroSub.Layout.Row = 2;
            app.T6HeroSub.Layout.Column = 1;
            app.T6HeroSub.Tag = 'role:textAccent';
            app.T6HeroSub.Text = 'Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM   |   Khoa Điện tử - Viễn thông   |   Lớp: 24DTV_DKD1';

            % Create T6HeroMeta
            app.T6HeroMeta = uilabel(app.T6HeroGrid);
            app.T6HeroMeta.HorizontalAlignment = 'left';
            app.T6HeroMeta.FontName = 'Segoe UI';
            app.T6HeroMeta.FontSize = 10.2;
            app.T6HeroMeta.FontWeight = 'normal';
            app.T6HeroMeta.FontColor = [0.278 0.333 0.412];
            app.T6HeroMeta.Layout.Row = 3;
            app.T6HeroMeta.Layout.Column = 1;
            app.T6HeroMeta.Tag = 'role:textMuted';
            app.T6HeroMeta.Text = 'Giảng viên hướng dẫn: Huỳnh Quốc Thịnh   ·   Hạn nộp: 26/12/2026   ·   GitHub: github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB';

            % Create T6GithubBtn
            app.T6GithubBtn = uibutton(app.T6HeroGrid, 'push');
            app.T6GithubBtn.ButtonPushedFcn = createCallbackFcn(app, @T6GithubPushed, true);
            app.T6GithubBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T6GithubBtn.FontName = 'Segoe UI';
            app.T6GithubBtn.FontSize = 11;
            app.T6GithubBtn.FontWeight = 'bold';
            app.T6GithubBtn.FontColor = [1 1 1];
            app.T6GithubBtn.Layout.Row = 2;
            app.T6GithubBtn.Layout.Column = 2;
            app.T6GithubBtn.Tag = 'role:btnPrimary';
            app.T6GithubBtn.Text = 'Mở kho GitHub';
            app.T6GithubBtn.Tooltip = {'Mở trang kho mã nguồn GitHub của nhóm trên trình duyệt'};

            % Create T6MembersGrid
            app.T6MembersGrid = uigridlayout(app.T6Grid);
            app.T6MembersGrid.ColumnWidth = {'1x', '1x', '1x'};
            app.T6MembersGrid.RowHeight = {'1x'};
            app.T6MembersGrid.ColumnSpacing = 12;
            app.T6MembersGrid.RowSpacing = 0;
            app.T6MembersGrid.Padding = [0 0 0 0];
            app.T6MembersGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T6MembersGrid.Tag = 'role:canvas';
            app.T6MembersGrid.Layout.Row = 2;
            app.T6MembersGrid.Layout.Column = 1;

            % Create T6Mem1Panel
            app.T6Mem1Panel = uipanel(app.T6MembersGrid);
            app.T6Mem1Panel.ForegroundColor = [0.114 0.306 0.847];
            app.T6Mem1Panel.BorderType = 'line';
            app.T6Mem1Panel.Title = '';
            app.T6Mem1Panel.BackgroundColor = [1 1 1];
            app.T6Mem1Panel.FontName = 'Segoe UI';
            app.T6Mem1Panel.FontWeight = 'bold';
            app.T6Mem1Panel.FontSize = 11;
            app.T6Mem1Panel.Layout.Row = 1;
            app.T6Mem1Panel.Layout.Column = 1;
            app.T6Mem1Panel.Tag = 'role:card';

            % Create T6Mem1Grid
            app.T6Mem1Grid = uigridlayout(app.T6Mem1Panel);
            app.T6Mem1Grid.ColumnWidth = {'1x'};
            app.T6Mem1Grid.RowHeight = {26, 20, 20, '1x'};
            app.T6Mem1Grid.ColumnSpacing = 0;
            app.T6Mem1Grid.RowSpacing = 4;
            app.T6Mem1Grid.Padding = [12 10 12 10];
            app.T6Mem1Grid.BackgroundColor = [1 1 1];
            app.T6Mem1Grid.Tag = 'role:card';

            % Create T6Mem1Name
            app.T6Mem1Name = uilabel(app.T6Mem1Grid);
            app.T6Mem1Name.HorizontalAlignment = 'left';
            app.T6Mem1Name.FontName = 'Segoe UI';
            app.T6Mem1Name.FontSize = 12.5;
            app.T6Mem1Name.FontWeight = 'bold';
            app.T6Mem1Name.FontColor = [0.114 0.306 0.847];
            app.T6Mem1Name.Layout.Row = 1;
            app.T6Mem1Name.Layout.Column = 1;
            app.T6Mem1Name.Tag = 'role:textAccent';
            app.T6Mem1Name.Text = 'HOÀNG KIM PHÁT TÀI';

            % Create T6Mem1Role
            app.T6Mem1Role = uilabel(app.T6Mem1Grid);
            app.T6Mem1Role.HorizontalAlignment = 'left';
            app.T6Mem1Role.FontName = 'Segoe UI';
            app.T6Mem1Role.FontSize = 10.5;
            app.T6Mem1Role.FontWeight = 'bold';
            app.T6Mem1Role.FontColor = [0.059 0.09 0.165];
            app.T6Mem1Role.Layout.Row = 2;
            app.T6Mem1Role.Layout.Column = 1;
            app.T6Mem1Role.Tag = 'role:textDark';
            app.T6Mem1Role.Text = 'MSSV: 24207039  ·  Nhóm trưởng';

            % Create T6Mem1Gh
            app.T6Mem1Gh = uilabel(app.T6Mem1Grid);
            app.T6Mem1Gh.HorizontalAlignment = 'left';
            app.T6Mem1Gh.FontName = 'Segoe UI';
            app.T6Mem1Gh.FontSize = 9.5;
            app.T6Mem1Gh.FontWeight = 'normal';
            app.T6Mem1Gh.FontColor = [0.118 0.227 0.541];
            app.T6Mem1Gh.Layout.Row = 3;
            app.T6Mem1Gh.Layout.Column = 1;
            app.T6Mem1Gh.Tag = 'role:textAccent';
            app.T6Mem1Gh.Text = 'GitHub: @hoangkimphattai (Owner)';

            % Create T6Mem1Duty
            app.T6Mem1Duty = uilabel(app.T6Mem1Grid);
            app.T6Mem1Duty.VerticalAlignment = 'top';
            app.T6Mem1Duty.WordWrap = 'on';
            app.T6Mem1Duty.FontName = 'Segoe UI';
            app.T6Mem1Duty.FontSize = 10;
            app.T6Mem1Duty.FontColor = [0.278 0.333 0.412];
            app.T6Mem1Duty.Layout.Row = 4;
            app.T6Mem1Duty.Layout.Column = 1;
            app.T6Mem1Duty.Tag = 'role:textMuted';
            app.T6Mem1Duty.Text = 'Kiến trúc mô-đun & giao diện .mlapp 8 tab, quản trị Git/GitHub, Tab 1 (Tìm nghiệm), Tab 6, Tab 7 (Hệ PTTT), chế độ Sáng/Tối, xuất HTML và kiểm thử tích hợp.';

            % Create T6Mem2Panel
            app.T6Mem2Panel = uipanel(app.T6MembersGrid);
            app.T6Mem2Panel.ForegroundColor = [0.059 0.165 0.373];
            app.T6Mem2Panel.BorderType = 'line';
            app.T6Mem2Panel.Title = '';
            app.T6Mem2Panel.BackgroundColor = [1 1 1];
            app.T6Mem2Panel.FontName = 'Segoe UI';
            app.T6Mem2Panel.FontWeight = 'bold';
            app.T6Mem2Panel.FontSize = 11;
            app.T6Mem2Panel.Layout.Row = 1;
            app.T6Mem2Panel.Layout.Column = 2;
            app.T6Mem2Panel.Tag = 'role:card';

            % Create T6Mem2Grid
            app.T6Mem2Grid = uigridlayout(app.T6Mem2Panel);
            app.T6Mem2Grid.ColumnWidth = {'1x'};
            app.T6Mem2Grid.RowHeight = {26, 20, 20, '1x'};
            app.T6Mem2Grid.ColumnSpacing = 0;
            app.T6Mem2Grid.RowSpacing = 4;
            app.T6Mem2Grid.Padding = [12 10 12 10];
            app.T6Mem2Grid.BackgroundColor = [1 1 1];
            app.T6Mem2Grid.Tag = 'role:card';

            % Create T6Mem2Name
            app.T6Mem2Name = uilabel(app.T6Mem2Grid);
            app.T6Mem2Name.HorizontalAlignment = 'left';
            app.T6Mem2Name.FontName = 'Segoe UI';
            app.T6Mem2Name.FontSize = 12.5;
            app.T6Mem2Name.FontWeight = 'bold';
            app.T6Mem2Name.FontColor = [0.059 0.165 0.373];
            app.T6Mem2Name.Layout.Row = 1;
            app.T6Mem2Name.Layout.Column = 1;
            app.T6Mem2Name.Tag = 'role:textAccent';
            app.T6Mem2Name.Text = 'VÕ MINH HUY';

            % Create T6Mem2Role
            app.T6Mem2Role = uilabel(app.T6Mem2Grid);
            app.T6Mem2Role.HorizontalAlignment = 'left';
            app.T6Mem2Role.FontName = 'Segoe UI';
            app.T6Mem2Role.FontSize = 10.5;
            app.T6Mem2Role.FontWeight = 'bold';
            app.T6Mem2Role.FontColor = [0.059 0.09 0.165];
            app.T6Mem2Role.Layout.Row = 2;
            app.T6Mem2Role.Layout.Column = 1;
            app.T6Mem2Role.Tag = 'role:textDark';
            app.T6Mem2Role.Text = 'MSSV: 24207017  ·  Thành viên';

            % Create T6Mem2Gh
            app.T6Mem2Gh = uilabel(app.T6Mem2Grid);
            app.T6Mem2Gh.HorizontalAlignment = 'left';
            app.T6Mem2Gh.FontName = 'Segoe UI';
            app.T6Mem2Gh.FontSize = 9.5;
            app.T6Mem2Gh.FontWeight = 'normal';
            app.T6Mem2Gh.FontColor = [0.118 0.227 0.541];
            app.T6Mem2Gh.Layout.Row = 3;
            app.T6Mem2Gh.Layout.Column = 1;
            app.T6Mem2Gh.Tag = 'role:textAccent';
            app.T6Mem2Gh.Text = 'GitHub: @vominhhuy3406-del (Collaborator)';

            % Create T6Mem2Duty
            app.T6Mem2Duty = uilabel(app.T6Mem2Grid);
            app.T6Mem2Duty.VerticalAlignment = 'top';
            app.T6Mem2Duty.WordWrap = 'on';
            app.T6Mem2Duty.FontName = 'Segoe UI';
            app.T6Mem2Duty.FontSize = 10;
            app.T6Mem2Duty.FontColor = [0.278 0.333 0.412];
            app.T6Mem2Duty.Layout.Row = 4;
            app.T6Mem2Duty.Layout.Column = 1;
            app.T6Mem2Duty.Tag = 'role:textMuted';
            app.T6Mem2Duty.Text = 'Thuật toán, lưu đồ, kiểm thử và báo cáo cho Tab 2 (Nội suy Newton, Lagrange, Spline bậc 3) và Tab 3 (Hồi quy 6 mô hình & R² hiệu chỉnh).';

            % Create T6Mem3Panel
            app.T6Mem3Panel = uipanel(app.T6MembersGrid);
            app.T6Mem3Panel.ForegroundColor = [0.059 0.165 0.373];
            app.T6Mem3Panel.BorderType = 'line';
            app.T6Mem3Panel.Title = '';
            app.T6Mem3Panel.BackgroundColor = [1 1 1];
            app.T6Mem3Panel.FontName = 'Segoe UI';
            app.T6Mem3Panel.FontWeight = 'bold';
            app.T6Mem3Panel.FontSize = 11;
            app.T6Mem3Panel.Layout.Row = 1;
            app.T6Mem3Panel.Layout.Column = 3;
            app.T6Mem3Panel.Tag = 'role:card';

            % Create T6Mem3Grid
            app.T6Mem3Grid = uigridlayout(app.T6Mem3Panel);
            app.T6Mem3Grid.ColumnWidth = {'1x'};
            app.T6Mem3Grid.RowHeight = {26, 20, 20, '1x'};
            app.T6Mem3Grid.ColumnSpacing = 0;
            app.T6Mem3Grid.RowSpacing = 4;
            app.T6Mem3Grid.Padding = [12 10 12 10];
            app.T6Mem3Grid.BackgroundColor = [1 1 1];
            app.T6Mem3Grid.Tag = 'role:card';

            % Create T6Mem3Name
            app.T6Mem3Name = uilabel(app.T6Mem3Grid);
            app.T6Mem3Name.HorizontalAlignment = 'left';
            app.T6Mem3Name.FontName = 'Segoe UI';
            app.T6Mem3Name.FontSize = 12.5;
            app.T6Mem3Name.FontWeight = 'bold';
            app.T6Mem3Name.FontColor = [0.059 0.165 0.373];
            app.T6Mem3Name.Layout.Row = 1;
            app.T6Mem3Name.Layout.Column = 1;
            app.T6Mem3Name.Tag = 'role:textAccent';
            app.T6Mem3Name.Text = 'LÊ TRUNG HƯNG';

            % Create T6Mem3Role
            app.T6Mem3Role = uilabel(app.T6Mem3Grid);
            app.T6Mem3Role.HorizontalAlignment = 'left';
            app.T6Mem3Role.FontName = 'Segoe UI';
            app.T6Mem3Role.FontSize = 10.5;
            app.T6Mem3Role.FontWeight = 'bold';
            app.T6Mem3Role.FontColor = [0.059 0.09 0.165];
            app.T6Mem3Role.Layout.Row = 2;
            app.T6Mem3Role.Layout.Column = 1;
            app.T6Mem3Role.Tag = 'role:textDark';
            app.T6Mem3Role.Text = 'MSSV: 24207053  ·  Thành viên';

            % Create T6Mem3Gh
            app.T6Mem3Gh = uilabel(app.T6Mem3Grid);
            app.T6Mem3Gh.HorizontalAlignment = 'left';
            app.T6Mem3Gh.FontName = 'Segoe UI';
            app.T6Mem3Gh.FontSize = 9.5;
            app.T6Mem3Gh.FontWeight = 'normal';
            app.T6Mem3Gh.FontColor = [0.118 0.227 0.541];
            app.T6Mem3Gh.Layout.Row = 3;
            app.T6Mem3Gh.Layout.Column = 1;
            app.T6Mem3Gh.Tag = 'role:textAccent';
            app.T6Mem3Gh.Text = 'GitHub: @lehung19 (Collaborator)';

            % Create T6Mem3Duty
            app.T6Mem3Duty = uilabel(app.T6Mem3Grid);
            app.T6Mem3Duty.VerticalAlignment = 'top';
            app.T6Mem3Duty.WordWrap = 'on';
            app.T6Mem3Duty.FontName = 'Segoe UI';
            app.T6Mem3Duty.FontSize = 10;
            app.T6Mem3Duty.FontColor = [0.278 0.333 0.412];
            app.T6Mem3Duty.Layout.Row = 4;
            app.T6Mem3Duty.Layout.Column = 1;
            app.T6Mem3Duty.Tag = 'role:textMuted';
            app.T6Mem3Duty.Text = 'Thuật toán, lưu đồ, kiểm thử và báo cáo cho Tab 4 (Đạo hàm cấp 1-2, Richardson), Tab 5 (Tích phân, Romberg, Gauss) và Tab 8 (Vi phân ODE).';

            % Create T6SummaryPanel
            app.T6SummaryPanel = uipanel(app.T6Grid);
            app.T6SummaryPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T6SummaryPanel.BorderType = 'line';
            app.T6SummaryPanel.Title = 'Tổng quan Kiến trúc Mô-đun (8 tab · 50 hàm thuần số) & Đáp ứng 25 Tiêu chí Rubric + Điểm cộng';
            app.T6SummaryPanel.BackgroundColor = [1 1 1];
            app.T6SummaryPanel.FontName = 'Segoe UI';
            app.T6SummaryPanel.FontWeight = 'bold';
            app.T6SummaryPanel.FontSize = 11;
            app.T6SummaryPanel.Layout.Row = 3;
            app.T6SummaryPanel.Layout.Column = 1;
            app.T6SummaryPanel.Tag = 'role:card';

            % Create T6SummaryGrid
            app.T6SummaryGrid = uigridlayout(app.T6SummaryPanel);
            app.T6SummaryGrid.ColumnWidth = {'1x'};
            app.T6SummaryGrid.RowHeight = {'1x'};
            app.T6SummaryGrid.ColumnSpacing = 0;
            app.T6SummaryGrid.RowSpacing = 0;
            app.T6SummaryGrid.Padding = [8 8 8 8];
            app.T6SummaryGrid.BackgroundColor = [1 1 1];
            app.T6SummaryGrid.Tag = 'role:card';

            % Create T6FeatureTable
            app.T6FeatureTable = uitable(app.T6SummaryGrid);
            app.T6FeatureTable.ColumnName = {'Phân hệ', 'Phương pháp cốt lõi (Rubric)', 'Tính năng mở rộng', 'Thư mục hàm độc lập'};
            app.T6FeatureTable.ColumnWidth = {125, '10x', '11x', 175};
            app.T6FeatureTable.RowName = {};
            app.T6FeatureTable.FontName = 'Segoe UI';
            app.T6FeatureTable.FontSize = 10;
            app.T6FeatureTable.ForegroundColor = [0.059 0.09 0.165];
            app.T6FeatureTable.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T6FeatureTable.Layout.Row = 1;
            app.T6FeatureTable.Layout.Column = 1;
            app.T6FeatureTable.Tag = 'role:table';

            % Create Tab7HePT
            app.Tab7HePT = uitab(app.TabGroup);
            app.Tab7HePT.Title = '7. Hệ PT (Ax=b)';
            app.Tab7HePT.BackgroundColor = [0.945 0.961 0.976];
            app.Tab7HePT.Tag = 'role:canvas';

            % Create T7Grid
            app.T7Grid = uigridlayout(app.Tab7HePT);
            app.T7Grid.ColumnWidth = {365, '1x'};
            app.T7Grid.RowHeight = {'1x'};
            app.T7Grid.ColumnSpacing = 10;
            app.T7Grid.RowSpacing = 10;
            app.T7Grid.Padding = [10 10 10 10];
            app.T7Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T7Grid.Tag = 'role:canvas';

            % Create T7InputPanel
            app.T7InputPanel = uipanel(app.T7Grid);
            app.T7InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T7InputPanel.BorderType = 'line';
            app.T7InputPanel.Title = 'Hệ phương trình tuyến tính Ax = b';
            app.T7InputPanel.BackgroundColor = [1 1 1];
            app.T7InputPanel.FontName = 'Segoe UI';
            app.T7InputPanel.FontWeight = 'bold';
            app.T7InputPanel.FontSize = 11;
            app.T7InputPanel.Layout.Row = 1;
            app.T7InputPanel.Layout.Column = 1;
            app.T7InputPanel.Tag = 'role:card';

            % Create T7InputGrid
            app.T7InputGrid = uigridlayout(app.T7InputPanel);
            app.T7InputGrid.ColumnWidth = {108, '1x'};
            app.T7InputGrid.RowHeight = {25, 96, 26, 25, 25, 25, 25, 25, 30, 28, 26, '1x'};
            app.T7InputGrid.ColumnSpacing = 8;
            app.T7InputGrid.RowSpacing = 5;
            app.T7InputGrid.Padding = [10 8 10 8];
            app.T7InputGrid.BackgroundColor = [1 1 1];
            app.T7InputGrid.Tag = 'role:card';

            % Create T7PresetLbl
            app.T7PresetLbl = uilabel(app.T7InputGrid);
            app.T7PresetLbl.HorizontalAlignment = 'left';
            app.T7PresetLbl.FontName = 'Segoe UI';
            app.T7PresetLbl.FontSize = 10.5;
            app.T7PresetLbl.FontWeight = 'bold';
            app.T7PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T7PresetLbl.Layout.Row = 1;
            app.T7PresetLbl.Layout.Column = 1;
            app.T7PresetLbl.Tag = 'role:textDark';
            app.T7PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T7PresetDD
            app.T7PresetDD = uidropdown(app.T7InputGrid);
            app.T7PresetDD.Items = {'Chéo trội 3×3 (nghiệm [1; 2; -1])', 'Mạch điện ĐTVT 4 nút (KCL)', 'Không chéo trội: Jacobi phân kỳ, GS hội tụ', 'Vô số nghiệm (RREF tham số hóa)', 'Ma trận Hilbert 4×4 (điều kiện xấu)', 'Hệ vô nghiệm (rank(A) < rank([A|b]))'};
            app.T7PresetDD.ValueChangedFcn = createCallbackFcn(app, @T7PresetChanged, true);
            app.T7PresetDD.FontName = 'Segoe UI';
            app.T7PresetDD.FontSize = 10.5;
            app.T7PresetDD.FontColor = [0.059 0.09 0.165];
            app.T7PresetDD.BackgroundColor = [1 1 1];
            app.T7PresetDD.Layout.Row = 1;
            app.T7PresetDD.Layout.Column = 2;
            app.T7PresetDD.Tag = 'role:input';
            app.T7PresetDD.Value = 'Chéo trội 3×3 (nghiệm [1; 2; -1])';
            app.T7PresetDD.Tooltip = {'Chọn nhanh 6 hệ phương trình mẫu (chéo trội, mạch KCL, không chéo trội, RREF, Hilbert, vô nghiệm)'};

            % Create T7MatALbl
            app.T7MatALbl = uilabel(app.T7InputGrid);
            app.T7MatALbl.HorizontalAlignment = 'left';
            app.T7MatALbl.FontName = 'Segoe UI';
            app.T7MatALbl.FontSize = 10.5;
            app.T7MatALbl.FontWeight = 'bold';
            app.T7MatALbl.FontColor = [0.059 0.09 0.165];
            app.T7MatALbl.Layout.Row = 2;
            app.T7MatALbl.Layout.Column = 1;
            app.T7MatALbl.Tag = 'role:textDark';
            app.T7MatALbl.Text = 'Ma trận A:';

            % Create T7MatrixAEdit
            app.T7MatrixAEdit = uitextarea(app.T7InputGrid);
            app.T7MatrixAEdit.Editable = 'on';
            app.T7MatrixAEdit.FontName = 'Consolas';
            app.T7MatrixAEdit.FontSize = 10;
            app.T7MatrixAEdit.FontColor = [0.059 0.09 0.165];
            app.T7MatrixAEdit.BackgroundColor = [1 1 1];
            app.T7MatrixAEdit.Layout.Row = 2;
            app.T7MatrixAEdit.Layout.Column = 2;
            app.T7MatrixAEdit.Tag = 'role:input';
            app.T7MatrixAEdit.Value = {'4, -1, 0', '-1, 4, -1', '0, -1, 4'};
            app.T7MatrixAEdit.Tooltip = {'Mỗi dòng là một hàng của ma trận A (hỗ trợ phân số 1/3, sqrt(2), phân cách dấu phẩy hoặc khoảng trắng)'};

            % Create T7VecBLbl
            app.T7VecBLbl = uilabel(app.T7InputGrid);
            app.T7VecBLbl.HorizontalAlignment = 'left';
            app.T7VecBLbl.FontName = 'Segoe UI';
            app.T7VecBLbl.FontSize = 10.5;
            app.T7VecBLbl.FontWeight = 'bold';
            app.T7VecBLbl.FontColor = [0.059 0.09 0.165];
            app.T7VecBLbl.Layout.Row = 3;
            app.T7VecBLbl.Layout.Column = 1;
            app.T7VecBLbl.Tag = 'role:textDark';
            app.T7VecBLbl.Text = 'Vector b:';

            % Create T7VecBEdit
            app.T7VecBEdit = uieditfield(app.T7InputGrid, 'text');
            app.T7VecBEdit.FontName = 'Consolas';
            app.T7VecBEdit.FontSize = 10;
            app.T7VecBEdit.FontColor = [0.059 0.09 0.165];
            app.T7VecBEdit.BackgroundColor = [1 1 1];
            app.T7VecBEdit.Layout.Row = 3;
            app.T7VecBEdit.Layout.Column = 2;
            app.T7VecBEdit.Tag = 'role:input';
            app.T7VecBEdit.Value = '2, 8, -6';
            app.T7VecBEdit.Tooltip = {'Vector vế phải b có đúng m phần tử bằng số hàng của A (hỗ trợ phân số 25/12, biểu thức số học)'};

            % Create T7X0Lbl
            app.T7X0Lbl = uilabel(app.T7InputGrid);
            app.T7X0Lbl.HorizontalAlignment = 'left';
            app.T7X0Lbl.FontName = 'Segoe UI';
            app.T7X0Lbl.FontSize = 10.5;
            app.T7X0Lbl.FontWeight = 'bold';
            app.T7X0Lbl.FontColor = [0.059 0.09 0.165];
            app.T7X0Lbl.Layout.Row = 4;
            app.T7X0Lbl.Layout.Column = 1;
            app.T7X0Lbl.Tag = 'role:textDark';
            app.T7X0Lbl.Text = 'Nghiệm đầu x⁽⁰⁾:';

            % Create T7X0Edit
            app.T7X0Edit = uieditfield(app.T7InputGrid, 'text');
            app.T7X0Edit.FontName = 'Consolas';
            app.T7X0Edit.FontSize = 10;
            app.T7X0Edit.FontColor = [0.059 0.09 0.165];
            app.T7X0Edit.BackgroundColor = [1 1 1];
            app.T7X0Edit.Layout.Row = 4;
            app.T7X0Edit.Layout.Column = 2;
            app.T7X0Edit.Tag = 'role:input';
            app.T7X0Edit.Value = '0, 0, 0';
            app.T7X0Edit.Tooltip = {'Vector khởi tạo cho Jacobi và Gauss-Seidel (để trống mặc định vector 0)'};

            % Create T7TolLbl
            app.T7TolLbl = uilabel(app.T7InputGrid);
            app.T7TolLbl.HorizontalAlignment = 'left';
            app.T7TolLbl.FontName = 'Segoe UI';
            app.T7TolLbl.FontSize = 10.5;
            app.T7TolLbl.FontWeight = 'bold';
            app.T7TolLbl.FontColor = [0.059 0.09 0.165];
            app.T7TolLbl.Layout.Row = 5;
            app.T7TolLbl.Layout.Column = 1;
            app.T7TolLbl.Tag = 'role:textDark';
            app.T7TolLbl.Text = 'Sai số ε:';

            % Create T7TolEdit
            app.T7TolEdit = uieditfield(app.T7InputGrid, 'numeric');
            app.T7TolEdit.ValueDisplayFormat = '%.6g';
            app.T7TolEdit.FontName = 'Consolas';
            app.T7TolEdit.FontSize = 11;
            app.T7TolEdit.FontColor = [0.059 0.09 0.165];
            app.T7TolEdit.BackgroundColor = [1 1 1];
            app.T7TolEdit.Layout.Row = 5;
            app.T7TolEdit.Layout.Column = 2;
            app.T7TolEdit.Tag = 'role:input';
            app.T7TolEdit.Value = 1e-06;
            app.T7TolEdit.Limits = [1e-12 Inf];
            app.T7TolEdit.Tooltip = {'Ngưỡng dừng chuẩn vô cùng ||x^(k) - x^(k-1)||_inf cho phương pháp lặp'};

            % Create T7MaxIterLbl
            app.T7MaxIterLbl = uilabel(app.T7InputGrid);
            app.T7MaxIterLbl.HorizontalAlignment = 'left';
            app.T7MaxIterLbl.FontName = 'Segoe UI';
            app.T7MaxIterLbl.FontSize = 10.5;
            app.T7MaxIterLbl.FontWeight = 'bold';
            app.T7MaxIterLbl.FontColor = [0.059 0.09 0.165];
            app.T7MaxIterLbl.Layout.Row = 6;
            app.T7MaxIterLbl.Layout.Column = 1;
            app.T7MaxIterLbl.Tag = 'role:textDark';
            app.T7MaxIterLbl.Text = 'Số lặp tối đa:';

            % Create T7MaxIterEdit
            app.T7MaxIterEdit = uieditfield(app.T7InputGrid, 'numeric');
            app.T7MaxIterEdit.ValueDisplayFormat = '%.0f';
            app.T7MaxIterEdit.FontName = 'Consolas';
            app.T7MaxIterEdit.FontSize = 11;
            app.T7MaxIterEdit.FontColor = [0.059 0.09 0.165];
            app.T7MaxIterEdit.BackgroundColor = [1 1 1];
            app.T7MaxIterEdit.Layout.Row = 6;
            app.T7MaxIterEdit.Layout.Column = 2;
            app.T7MaxIterEdit.Tag = 'role:input';
            app.T7MaxIterEdit.Value = 200;
            app.T7MaxIterEdit.Limits = [1 10000];
            app.T7MaxIterEdit.RoundFractionalValues = 'on';
            app.T7MaxIterEdit.Tooltip = {'Số bước lặp tối đa cho Jacobi và Gauss-Seidel (1 đến 10000)'};

            % Create T7MethodLbl
            app.T7MethodLbl = uilabel(app.T7InputGrid);
            app.T7MethodLbl.HorizontalAlignment = 'left';
            app.T7MethodLbl.FontName = 'Segoe UI';
            app.T7MethodLbl.FontSize = 10.5;
            app.T7MethodLbl.FontWeight = 'bold';
            app.T7MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T7MethodLbl.Layout.Row = 7;
            app.T7MethodLbl.Layout.Column = 1;
            app.T7MethodLbl.Tag = 'role:textDark';
            app.T7MethodLbl.Text = 'Phương pháp:';

            % Create T7MethodDD
            app.T7MethodDD = uidropdown(app.T7InputGrid);
            app.T7MethodDD.Items = {'Khử Gauss (chọn trụ)', 'Gauss-Jordan (RREF)', 'Phân tích LU (PA = LU)', 'Lặp Jacobi', 'Lặp Gauss-Seidel'};
            app.T7MethodDD.ValueChangedFcn = createCallbackFcn(app, @T7MethodChanged, true);
            app.T7MethodDD.FontName = 'Segoe UI';
            app.T7MethodDD.FontSize = 10.5;
            app.T7MethodDD.FontColor = [0.059 0.09 0.165];
            app.T7MethodDD.BackgroundColor = [1 1 1];
            app.T7MethodDD.Layout.Row = 7;
            app.T7MethodDD.Layout.Column = 2;
            app.T7MethodDD.Tag = 'role:input';
            app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
            app.T7MethodDD.Tooltip = {'Gồm 3 phương pháp trực tiếp (Gauss, Gauss-Jordan RREF, LU) và 2 phương pháp lặp (Jacobi, Gauss-Seidel)'};

            % Create T7PlotModeLbl
            app.T7PlotModeLbl = uilabel(app.T7InputGrid);
            app.T7PlotModeLbl.HorizontalAlignment = 'left';
            app.T7PlotModeLbl.FontName = 'Segoe UI';
            app.T7PlotModeLbl.FontSize = 10.5;
            app.T7PlotModeLbl.FontWeight = 'bold';
            app.T7PlotModeLbl.FontColor = [0.059 0.09 0.165];
            app.T7PlotModeLbl.Layout.Row = 8;
            app.T7PlotModeLbl.Layout.Column = 1;
            app.T7PlotModeLbl.Tag = 'role:textDark';
            app.T7PlotModeLbl.Text = 'Kiểu đồ thị:';

            % Create T7PlotModeDD
            app.T7PlotModeDD = uidropdown(app.T7InputGrid);
            app.T7PlotModeDD.Items = {'Biểu đồ nghiệm x_i', 'Hội tụ log10‖Δx_k‖∞'};
            app.T7PlotModeDD.ValueChangedFcn = createCallbackFcn(app, @T7PlotModeChanged, true);
            app.T7PlotModeDD.FontName = 'Segoe UI';
            app.T7PlotModeDD.FontSize = 10.5;
            app.T7PlotModeDD.FontColor = [0.059 0.09 0.165];
            app.T7PlotModeDD.BackgroundColor = [1 1 1];
            app.T7PlotModeDD.Layout.Row = 8;
            app.T7PlotModeDD.Layout.Column = 2;
            app.T7PlotModeDD.Tag = 'role:input';
            app.T7PlotModeDD.Value = 'Biểu đồ nghiệm x_i';
            app.T7PlotModeDD.Tooltip = {'Chuyển giữa biểu đồ cột nghiệm x_i và đường cong hội tụ sai số lặp log10||Δx_k||_inf'};

            % Create T7SolveBtn
            app.T7SolveBtn = uibutton(app.T7InputGrid, 'push');
            app.T7SolveBtn.ButtonPushedFcn = createCallbackFcn(app, @T7SolvePushed, true);
            app.T7SolveBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T7SolveBtn.FontName = 'Segoe UI';
            app.T7SolveBtn.FontSize = 11;
            app.T7SolveBtn.FontWeight = 'bold';
            app.T7SolveBtn.FontColor = [1 1 1];
            app.T7SolveBtn.Layout.Row = 9;
            app.T7SolveBtn.Layout.Column = [1 2];
            app.T7SolveBtn.Tag = 'role:btnPrimary';
            app.T7SolveBtn.Text = 'Giải hệ Ax = b (Ctrl+Enter)';
            app.T7SolveBtn.Tooltip = {'Giải hệ Ax = b bằng phương pháp đang chọn (phím tắt Ctrl+Enter)'};

            % Create T7CompareBtn
            app.T7CompareBtn = uibutton(app.T7InputGrid, 'push');
            app.T7CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T7ComparePushed, true);
            app.T7CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T7CompareBtn.FontName = 'Segoe UI';
            app.T7CompareBtn.FontSize = 11;
            app.T7CompareBtn.FontWeight = 'bold';
            app.T7CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T7CompareBtn.Layout.Row = 10;
            app.T7CompareBtn.Layout.Column = [1 2];
            app.T7CompareBtn.Tag = 'role:btnSecondary';
            app.T7CompareBtn.Text = 'So sánh cả 5 phương pháp';
            app.T7CompareBtn.Tooltip = {'Chạy độc lập cả 5 phương pháp, đối chiếu chuẩn dư, bán kính phổ ρ(B) và tốc độ hội tụ'};

            % Create T7ToolGrid
            app.T7ToolGrid = uigridlayout(app.T7InputGrid);
            app.T7ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T7ToolGrid.RowHeight = {'1x'};
            app.T7ToolGrid.ColumnSpacing = 8;
            app.T7ToolGrid.RowSpacing = 0;
            app.T7ToolGrid.Padding = [0 0 0 0];
            app.T7ToolGrid.BackgroundColor = [1 1 1];
            app.T7ToolGrid.Tag = 'role:card';
            app.T7ToolGrid.Layout.Row = 11;
            app.T7ToolGrid.Layout.Column = [1 2];

            % Create T7ImportCsvBtn
            app.T7ImportCsvBtn = uibutton(app.T7ToolGrid, 'push');
            app.T7ImportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T7ImportCsvPushed, true);
            app.T7ImportCsvBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T7ImportCsvBtn.FontName = 'Segoe UI';
            app.T7ImportCsvBtn.FontSize = 11;
            app.T7ImportCsvBtn.FontWeight = 'normal';
            app.T7ImportCsvBtn.FontColor = [0.059 0.09 0.165];
            app.T7ImportCsvBtn.Layout.Row = 1;
            app.T7ImportCsvBtn.Layout.Column = 1;
            app.T7ImportCsvBtn.Tag = 'role:btnNeutral';
            app.T7ImportCsvBtn.Text = 'Nhập CSV [A|b]';
            app.T7ImportCsvBtn.Tooltip = {'Đọc ma trận mở rộng [A | b] từ tệp .csv, .txt hoặc .tsv (tự nhận dấu , hoặc ; Excel VN)'};

            % Create T7ClearBtn
            app.T7ClearBtn = uibutton(app.T7ToolGrid, 'push');
            app.T7ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T7ClearPushed, true);
            app.T7ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T7ClearBtn.FontName = 'Segoe UI';
            app.T7ClearBtn.FontSize = 11;
            app.T7ClearBtn.FontWeight = 'normal';
            app.T7ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T7ClearBtn.Layout.Row = 1;
            app.T7ClearBtn.Layout.Column = 2;
            app.T7ClearBtn.Tag = 'role:btnNeutral';
            app.T7ClearBtn.Text = 'Xóa kết quả';
            app.T7ClearBtn.Tooltip = {'Xóa kết quả, đồ thị và bảng của Tab 7'};

            % Create T7HintLbl
            app.T7HintLbl = uilabel(app.T7InputGrid);
            app.T7HintLbl.VerticalAlignment = 'top';
            app.T7HintLbl.WordWrap = 'on';
            app.T7HintLbl.FontName = 'Segoe UI';
            app.T7HintLbl.FontSize = 9;
            app.T7HintLbl.FontColor = [0.278 0.333 0.412];
            app.T7HintLbl.Layout.Row = 12;
            app.T7HintLbl.Layout.Column = [1 2];
            app.T7HintLbl.Tag = 'role:textMuted';
            app.T7HintLbl.Text = ['Nhập A theo từng dòng (hỗ trợ 1/3, sqrt(2)). Gauss-Jordan (RREF) hỗ trợ cả hệ chữ nhật m×n, hệ vô nghiệm và tham số hóa vô số nghiệm.' newline 'Mẹo: dùng "So sánh cả 5 phương pháp" rồi chuyển sang "Hội tụ log10‖Δx_k‖∞" để so Jacobi với Gauss-Seidel.'];

            % Create T7RightGrid
            app.T7RightGrid = uigridlayout(app.T7Grid);
            app.T7RightGrid.ColumnWidth = {'1x'};
            app.T7RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T7RightGrid.ColumnSpacing = 8;
            app.T7RightGrid.RowSpacing = 8;
            app.T7RightGrid.Padding = [0 0 0 0];
            app.T7RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T7RightGrid.Tag = 'role:canvas';
            app.T7RightGrid.Layout.Row = 1;
            app.T7RightGrid.Layout.Column = 2;

            % Create T7KpiGrid
            app.T7KpiGrid = uigridlayout(app.T7RightGrid);
            app.T7KpiGrid.ColumnWidth = {'1.25x', '1.00x', '1.15x'};
            app.T7KpiGrid.RowHeight = {'1x'};
            app.T7KpiGrid.ColumnSpacing = 8;
            app.T7KpiGrid.RowSpacing = 0;
            app.T7KpiGrid.Padding = [0 0 0 0];
            app.T7KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T7KpiGrid.Tag = 'role:canvas';
            app.T7KpiGrid.Layout.Row = 1;
            app.T7KpiGrid.Layout.Column = 1;

            % Create T7KpiStatusPanel
            app.T7KpiStatusPanel = uipanel(app.T7KpiGrid);
            app.T7KpiStatusPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T7KpiStatusPanel.BorderType = 'line';
            app.T7KpiStatusPanel.Title = '';
            app.T7KpiStatusPanel.BackgroundColor = [0.937 0.965 1];
            app.T7KpiStatusPanel.FontName = 'Segoe UI';
            app.T7KpiStatusPanel.FontWeight = 'bold';
            app.T7KpiStatusPanel.FontSize = 11;
            app.T7KpiStatusPanel.Layout.Row = 1;
            app.T7KpiStatusPanel.Layout.Column = 1;
            app.T7KpiStatusPanel.Tag = 'role:kpiCard';

            % Create T7KpiStatusGrid
            app.T7KpiStatusGrid = uigridlayout(app.T7KpiStatusPanel);
            app.T7KpiStatusGrid.ColumnWidth = {'1x'};
            app.T7KpiStatusGrid.RowHeight = {20, '1x'};
            app.T7KpiStatusGrid.ColumnSpacing = 0;
            app.T7KpiStatusGrid.RowSpacing = 2;
            app.T7KpiStatusGrid.Padding = [10 6 10 6];
            app.T7KpiStatusGrid.BackgroundColor = [0.937 0.965 1];
            app.T7KpiStatusGrid.Tag = 'role:kpiCard';

            % Create T7KpiStatusTitle
            app.T7KpiStatusTitle = uilabel(app.T7KpiStatusGrid);
            app.T7KpiStatusTitle.HorizontalAlignment = 'left';
            app.T7KpiStatusTitle.FontName = 'Segoe UI';
            app.T7KpiStatusTitle.FontSize = 9.5;
            app.T7KpiStatusTitle.FontWeight = 'bold';
            app.T7KpiStatusTitle.FontColor = [0.278 0.333 0.412];
            app.T7KpiStatusTitle.Layout.Row = 1;
            app.T7KpiStatusTitle.Layout.Column = 1;
            app.T7KpiStatusTitle.Tag = 'role:kpiTitle';
            app.T7KpiStatusTitle.Text = 'Trạng thái / Hạng / Số bước';

            % Create T7KpiStatusVal
            app.T7KpiStatusVal = uilabel(app.T7KpiStatusGrid);
            app.T7KpiStatusVal.FontName = 'Consolas';
            app.T7KpiStatusVal.FontSize = 13.5;
            app.T7KpiStatusVal.FontWeight = 'bold';
            app.T7KpiStatusVal.FontColor = [0.059 0.165 0.373];
            app.T7KpiStatusVal.Layout.Row = 2;
            app.T7KpiStatusVal.Layout.Column = 1;
            app.T7KpiStatusVal.Tag = 'role:kpiVal';
            app.T7KpiStatusVal.Text = '—';

            % Create T7KpiResPanel
            app.T7KpiResPanel = uipanel(app.T7KpiGrid);
            app.T7KpiResPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T7KpiResPanel.BorderType = 'line';
            app.T7KpiResPanel.Title = '';
            app.T7KpiResPanel.BackgroundColor = [0.937 0.965 1];
            app.T7KpiResPanel.FontName = 'Segoe UI';
            app.T7KpiResPanel.FontWeight = 'bold';
            app.T7KpiResPanel.FontSize = 11;
            app.T7KpiResPanel.Layout.Row = 1;
            app.T7KpiResPanel.Layout.Column = 2;
            app.T7KpiResPanel.Tag = 'role:kpiCard';

            % Create T7KpiResGrid
            app.T7KpiResGrid = uigridlayout(app.T7KpiResPanel);
            app.T7KpiResGrid.ColumnWidth = {'1x'};
            app.T7KpiResGrid.RowHeight = {20, '1x'};
            app.T7KpiResGrid.ColumnSpacing = 0;
            app.T7KpiResGrid.RowSpacing = 2;
            app.T7KpiResGrid.Padding = [10 6 10 6];
            app.T7KpiResGrid.BackgroundColor = [0.937 0.965 1];
            app.T7KpiResGrid.Tag = 'role:kpiCard';

            % Create T7KpiResTitle
            app.T7KpiResTitle = uilabel(app.T7KpiResGrid);
            app.T7KpiResTitle.HorizontalAlignment = 'left';
            app.T7KpiResTitle.FontName = 'Segoe UI';
            app.T7KpiResTitle.FontSize = 9.5;
            app.T7KpiResTitle.FontWeight = 'bold';
            app.T7KpiResTitle.FontColor = [0.278 0.333 0.412];
            app.T7KpiResTitle.Layout.Row = 1;
            app.T7KpiResTitle.Layout.Column = 1;
            app.T7KpiResTitle.Tag = 'role:kpiTitle';
            app.T7KpiResTitle.Text = 'Chuẩn dư ‖Ax − b‖∞';

            % Create T7KpiResVal
            app.T7KpiResVal = uilabel(app.T7KpiResGrid);
            app.T7KpiResVal.FontName = 'Consolas';
            app.T7KpiResVal.FontSize = 13.5;
            app.T7KpiResVal.FontWeight = 'bold';
            app.T7KpiResVal.FontColor = [0.059 0.165 0.373];
            app.T7KpiResVal.Layout.Row = 2;
            app.T7KpiResVal.Layout.Column = 1;
            app.T7KpiResVal.Tag = 'role:kpiVal';
            app.T7KpiResVal.Text = '—';

            % Create T7KpiCondPanel
            app.T7KpiCondPanel = uipanel(app.T7KpiGrid);
            app.T7KpiCondPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T7KpiCondPanel.BorderType = 'line';
            app.T7KpiCondPanel.Title = '';
            app.T7KpiCondPanel.BackgroundColor = [0.937 0.965 1];
            app.T7KpiCondPanel.FontName = 'Segoe UI';
            app.T7KpiCondPanel.FontWeight = 'bold';
            app.T7KpiCondPanel.FontSize = 11;
            app.T7KpiCondPanel.Layout.Row = 1;
            app.T7KpiCondPanel.Layout.Column = 3;
            app.T7KpiCondPanel.Tag = 'role:kpiCard';

            % Create T7KpiCondGrid
            app.T7KpiCondGrid = uigridlayout(app.T7KpiCondPanel);
            app.T7KpiCondGrid.ColumnWidth = {'1x'};
            app.T7KpiCondGrid.RowHeight = {20, '1x'};
            app.T7KpiCondGrid.ColumnSpacing = 0;
            app.T7KpiCondGrid.RowSpacing = 2;
            app.T7KpiCondGrid.Padding = [10 6 10 6];
            app.T7KpiCondGrid.BackgroundColor = [0.937 0.965 1];
            app.T7KpiCondGrid.Tag = 'role:kpiCard';

            % Create T7KpiCondTitle
            app.T7KpiCondTitle = uilabel(app.T7KpiCondGrid);
            app.T7KpiCondTitle.HorizontalAlignment = 'left';
            app.T7KpiCondTitle.FontName = 'Segoe UI';
            app.T7KpiCondTitle.FontSize = 9.5;
            app.T7KpiCondTitle.FontWeight = 'bold';
            app.T7KpiCondTitle.FontColor = [0.278 0.333 0.412];
            app.T7KpiCondTitle.Layout.Row = 1;
            app.T7KpiCondTitle.Layout.Column = 1;
            app.T7KpiCondTitle.Tag = 'role:kpiTitle';
            app.T7KpiCondTitle.Text = 'cond₂(A) hoặc ρ(B)';

            % Create T7KpiCondVal
            app.T7KpiCondVal = uilabel(app.T7KpiCondGrid);
            app.T7KpiCondVal.FontName = 'Consolas';
            app.T7KpiCondVal.FontSize = 13.5;
            app.T7KpiCondVal.FontWeight = 'bold';
            app.T7KpiCondVal.FontColor = [0.059 0.165 0.373];
            app.T7KpiCondVal.Layout.Row = 2;
            app.T7KpiCondVal.Layout.Column = 1;
            app.T7KpiCondVal.Tag = 'role:kpiVal';
            app.T7KpiCondVal.Text = '—';

            % Create T7StatusGrid
            app.T7StatusGrid = uigridlayout(app.T7RightGrid);
            app.T7StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T7StatusGrid.RowHeight = {'1x'};
            app.T7StatusGrid.ColumnSpacing = 6;
            app.T7StatusGrid.RowSpacing = 0;
            app.T7StatusGrid.Padding = [0 0 0 0];
            app.T7StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T7StatusGrid.Tag = 'role:canvas';
            app.T7StatusGrid.Layout.Row = 2;
            app.T7StatusGrid.Layout.Column = 1;

            % Create T7NoteLbl
            app.T7NoteLbl = uilabel(app.T7StatusGrid);
            app.T7NoteLbl.VerticalAlignment = 'top';
            app.T7NoteLbl.WordWrap = 'on';
            app.T7NoteLbl.FontName = 'Segoe UI';
            app.T7NoteLbl.FontSize = 9.5;
            app.T7NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T7NoteLbl.Layout.Row = 1;
            app.T7NoteLbl.Layout.Column = 1;
            app.T7NoteLbl.Tag = 'role:note';
            app.T7NoteLbl.Text = 'Nhấn "Giải hệ Ax = b" (Ctrl+Enter) hoặc "So sánh cả 5 phương pháp" để bắt đầu.';

            % Create T7ExportHtmlBtn
            app.T7ExportHtmlBtn = uibutton(app.T7StatusGrid, 'push');
            app.T7ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T7ExportHtmlPushed, true);
            app.T7ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T7ExportHtmlBtn.FontName = 'Segoe UI';
            app.T7ExportHtmlBtn.FontSize = 9.5;
            app.T7ExportHtmlBtn.FontWeight = 'bold';
            app.T7ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T7ExportHtmlBtn.Layout.Row = 1;
            app.T7ExportHtmlBtn.Layout.Column = 2;
            app.T7ExportHtmlBtn.Tag = 'role:btnExport';
            app.T7ExportHtmlBtn.Text = 'Xuất HTML';
            app.T7ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T7ExportPngBtn
            app.T7ExportPngBtn = uibutton(app.T7StatusGrid, 'push');
            app.T7ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T7ExportPngPushed, true);
            app.T7ExportPngBtn.BackgroundColor = [1 1 1];
            app.T7ExportPngBtn.FontName = 'Segoe UI';
            app.T7ExportPngBtn.FontSize = 9.5;
            app.T7ExportPngBtn.FontWeight = 'bold';
            app.T7ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T7ExportPngBtn.Layout.Row = 1;
            app.T7ExportPngBtn.Layout.Column = 3;
            app.T7ExportPngBtn.Tag = 'role:btnExport';
            app.T7ExportPngBtn.Text = 'Xuất PNG';
            app.T7ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T7ExportCsvBtn
            app.T7ExportCsvBtn = uibutton(app.T7StatusGrid, 'push');
            app.T7ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T7ExportCsvPushed, true);
            app.T7ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T7ExportCsvBtn.FontName = 'Segoe UI';
            app.T7ExportCsvBtn.FontSize = 9.5;
            app.T7ExportCsvBtn.FontWeight = 'bold';
            app.T7ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T7ExportCsvBtn.Layout.Row = 1;
            app.T7ExportCsvBtn.Layout.Column = 4;
            app.T7ExportCsvBtn.Tag = 'role:btnExport';
            app.T7ExportCsvBtn.Text = 'Xuất CSV';
            app.T7ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T7CopyBtn
            app.T7CopyBtn = uibutton(app.T7StatusGrid, 'push');
            app.T7CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T7CopyPushed, true);
            app.T7CopyBtn.BackgroundColor = [1 1 1];
            app.T7CopyBtn.FontName = 'Segoe UI';
            app.T7CopyBtn.FontSize = 9.5;
            app.T7CopyBtn.FontWeight = 'bold';
            app.T7CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T7CopyBtn.Layout.Row = 1;
            app.T7CopyBtn.Layout.Column = 5;
            app.T7CopyBtn.Tag = 'role:btnExport';
            app.T7CopyBtn.Text = 'Sao chép';
            app.T7CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T7AxesPanel
            app.T7AxesPanel = uipanel(app.T7RightGrid);
            app.T7AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T7AxesPanel.BorderType = 'line';
            app.T7AxesPanel.Title = '';
            app.T7AxesPanel.BackgroundColor = [1 1 1];
            app.T7AxesPanel.FontName = 'Segoe UI';
            app.T7AxesPanel.FontWeight = 'bold';
            app.T7AxesPanel.FontSize = 11;
            app.T7AxesPanel.Layout.Row = 3;
            app.T7AxesPanel.Layout.Column = 1;
            app.T7AxesPanel.Tag = 'role:card';

            % Create T7AxesGrid
            app.T7AxesGrid = uigridlayout(app.T7AxesPanel);
            app.T7AxesGrid.ColumnWidth = {'1x'};
            app.T7AxesGrid.RowHeight = {'1x'};
            app.T7AxesGrid.ColumnSpacing = 0;
            app.T7AxesGrid.RowSpacing = 0;
            app.T7AxesGrid.Padding = [4 4 4 4];
            app.T7AxesGrid.BackgroundColor = [1 1 1];
            app.T7AxesGrid.Tag = 'role:card';

            % Create T7Axes
            app.T7Axes = uiaxes(app.T7AxesGrid);
            title(app.T7Axes, 'Biểu đồ nghiệm x_i của hệ Ax = b')
            xlabel(app.T7Axes, 'Chỉ số ẩn i')
            ylabel(app.T7Axes, 'Giá trị x_i')
            app.T7Axes.FontName = 'Segoe UI';
            app.T7Axes.FontSize = 10;
            app.T7Axes.Color = [1 1 1];
            app.T7Axes.XColor = [0.059 0.09 0.165];
            app.T7Axes.YColor = [0.059 0.09 0.165];
            app.T7Axes.GridColor = [0.58 0.639 0.722];
            app.T7Axes.Box = 'on';
            app.T7Axes.XGrid = 'on';
            app.T7Axes.YGrid = 'on';
            app.T7Axes.GridAlpha = 0.25;
            app.T7Axes.Layout.Row = 1;
            app.T7Axes.Layout.Column = 1;
            app.T7Axes.Tag = 'role:axes';

            % Create T7Table
            app.T7Table = uitable(app.T7RightGrid);
            app.T7Table.ColumnName = {'Ẩn x_i', 'Giá trị nghiệm', 'Vế phải b_i', 'Sai số dư (Ax − b)_i'};
            app.T7Table.ColumnWidth = {84, '1x', '1x', '1x'};
            app.T7Table.RowName = {};
            app.T7Table.FontName = 'Segoe UI';
            app.T7Table.FontSize = 10;
            app.T7Table.ForegroundColor = [0.059 0.09 0.165];
            app.T7Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T7Table.Layout.Row = 4;
            app.T7Table.Layout.Column = 1;
            app.T7Table.Tag = 'role:table';

            % Create Tab8ODE
            app.Tab8ODE = uitab(app.TabGroup);
            app.Tab8ODE.Title = '8. Vi phân (ODE)';
            app.Tab8ODE.BackgroundColor = [0.945 0.961 0.976];
            app.Tab8ODE.Tag = 'role:canvas';

            % Create T8Grid
            app.T8Grid = uigridlayout(app.Tab8ODE);
            app.T8Grid.ColumnWidth = {365, '1x'};
            app.T8Grid.RowHeight = {'1x'};
            app.T8Grid.ColumnSpacing = 10;
            app.T8Grid.RowSpacing = 10;
            app.T8Grid.Padding = [10 10 10 10];
            app.T8Grid.BackgroundColor = [0.945 0.961 0.976];
            app.T8Grid.Tag = 'role:canvas';

            % Create T8InputPanel
            app.T8InputPanel = uipanel(app.T8Grid);
            app.T8InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T8InputPanel.BorderType = 'line';
            app.T8InputPanel.Title = 'Bài toán Cauchy: y'' = f(x, y), y(x₀) = y₀';
            app.T8InputPanel.BackgroundColor = [1 1 1];
            app.T8InputPanel.FontName = 'Segoe UI';
            app.T8InputPanel.FontWeight = 'bold';
            app.T8InputPanel.FontSize = 11;
            app.T8InputPanel.Layout.Row = 1;
            app.T8InputPanel.Layout.Column = 1;
            app.T8InputPanel.Tag = 'role:card';

            % Create T8InputGrid
            app.T8InputGrid = uigridlayout(app.T8InputPanel);
            app.T8InputGrid.ColumnWidth = {112, '1x'};
            app.T8InputGrid.RowHeight = {25, 27, 27, 25, 25, 25, 25, 25, 25, 30, 28, 26, '1x'};
            app.T8InputGrid.ColumnSpacing = 8;
            app.T8InputGrid.RowSpacing = 5;
            app.T8InputGrid.Padding = [10 8 10 8];
            app.T8InputGrid.BackgroundColor = [1 1 1];
            app.T8InputGrid.Tag = 'role:card';

            % Create T8PresetLbl
            app.T8PresetLbl = uilabel(app.T8InputGrid);
            app.T8PresetLbl.HorizontalAlignment = 'left';
            app.T8PresetLbl.FontName = 'Segoe UI';
            app.T8PresetLbl.FontSize = 10.5;
            app.T8PresetLbl.FontWeight = 'bold';
            app.T8PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T8PresetLbl.Layout.Row = 1;
            app.T8PresetLbl.Layout.Column = 1;
            app.T8PresetLbl.Tag = 'role:textDark';
            app.T8PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T8PresetDD
            app.T8PresetDD = uidropdown(app.T8InputGrid);
            app.T8PresetDD.Items = {'Mạch RC ĐTVT: y'' = (5 - y)/2', 'Giáo trình Cauchy: y'' = y - x^2 + 1', 'Suy giảm Gauss: y'' = -2*x*y', 'BTVN Ch.11-12 (gần tiệm cận): y'' = y^2 + y/x', 'Đáp ứng cưỡng bức (RC nguồn cos): y'' = cos(x) - y'};
            app.T8PresetDD.ValueChangedFcn = createCallbackFcn(app, @T8PresetChanged, true);
            app.T8PresetDD.FontName = 'Segoe UI';
            app.T8PresetDD.FontSize = 10.5;
            app.T8PresetDD.FontColor = [0.059 0.09 0.165];
            app.T8PresetDD.BackgroundColor = [1 1 1];
            app.T8PresetDD.Layout.Row = 1;
            app.T8PresetDD.Layout.Column = 2;
            app.T8PresetDD.Tag = 'role:input';
            app.T8PresetDD.Value = 'Mạch RC ĐTVT: y'' = (5 - y)/2';
            app.T8PresetDD.Tooltip = {'Chọn nhanh 5 bài toán Cauchy mẫu gồm mạch RC ĐTVT, giáo trình và BTVN Chương 11-12'};

            % Create T8FuncLbl
            app.T8FuncLbl = uilabel(app.T8InputGrid);
            app.T8FuncLbl.HorizontalAlignment = 'left';
            app.T8FuncLbl.FontName = 'Segoe UI';
            app.T8FuncLbl.FontSize = 10.5;
            app.T8FuncLbl.FontWeight = 'bold';
            app.T8FuncLbl.FontColor = [0.059 0.09 0.165];
            app.T8FuncLbl.Layout.Row = 2;
            app.T8FuncLbl.Layout.Column = 1;
            app.T8FuncLbl.Tag = 'role:textDark';
            app.T8FuncLbl.Text = 'PT y'' = f(x, y):';

            % Create T8FuncEdit
            app.T8FuncEdit = uieditfield(app.T8InputGrid, 'text');
            app.T8FuncEdit.FontName = 'Consolas';
            app.T8FuncEdit.FontSize = 10.5;
            app.T8FuncEdit.FontColor = [0.059 0.09 0.165];
            app.T8FuncEdit.BackgroundColor = [1 1 1];
            app.T8FuncEdit.Layout.Row = 2;
            app.T8FuncEdit.Layout.Column = 2;
            app.T8FuncEdit.Tag = 'role:input';
            app.T8FuncEdit.Value = '(5 - y)/2';
            app.T8FuncEdit.Tooltip = {'Nhập vế phải f(x, y); hỗ trợ y''=, dy/dx=, sin, cos, ln, exp, e^x, 2xy'};

            % Create T8ExactLbl
            app.T8ExactLbl = uilabel(app.T8InputGrid);
            app.T8ExactLbl.HorizontalAlignment = 'left';
            app.T8ExactLbl.FontName = 'Segoe UI';
            app.T8ExactLbl.FontSize = 10.5;
            app.T8ExactLbl.FontWeight = 'bold';
            app.T8ExactLbl.FontColor = [0.059 0.09 0.165];
            app.T8ExactLbl.Layout.Row = 3;
            app.T8ExactLbl.Layout.Column = 1;
            app.T8ExactLbl.Tag = 'role:textDark';
            app.T8ExactLbl.Text = 'y(x) (tùy chọn):';

            % Create T8ExactEdit
            app.T8ExactEdit = uieditfield(app.T8InputGrid, 'text');
            app.T8ExactEdit.FontName = 'Consolas';
            app.T8ExactEdit.FontSize = 10;
            app.T8ExactEdit.FontColor = [0.059 0.09 0.165];
            app.T8ExactEdit.BackgroundColor = [1 1 1];
            app.T8ExactEdit.Layout.Row = 3;
            app.T8ExactEdit.Layout.Column = 2;
            app.T8ExactEdit.Tag = 'role:input';
            app.T8ExactEdit.Value = '5*(1 - exp(-x/2))';
            app.T8ExactEdit.Tooltip = {'Nghiệm giải tích y(x) để tính sai số thực; để trống sẽ tự dùng ode45 làm chuẩn đối chiếu'};

            % Create T8X0Lbl
            app.T8X0Lbl = uilabel(app.T8InputGrid);
            app.T8X0Lbl.HorizontalAlignment = 'left';
            app.T8X0Lbl.FontName = 'Segoe UI';
            app.T8X0Lbl.FontSize = 10.5;
            app.T8X0Lbl.FontWeight = 'bold';
            app.T8X0Lbl.FontColor = [0.059 0.09 0.165];
            app.T8X0Lbl.Layout.Row = 4;
            app.T8X0Lbl.Layout.Column = 1;
            app.T8X0Lbl.Tag = 'role:textDark';
            app.T8X0Lbl.Text = 'Điểm đầu x₀:';

            % Create T8X0Edit
            app.T8X0Edit = uieditfield(app.T8InputGrid, 'numeric');
            app.T8X0Edit.ValueDisplayFormat = '%.8g';
            app.T8X0Edit.FontName = 'Consolas';
            app.T8X0Edit.FontSize = 11;
            app.T8X0Edit.FontColor = [0.059 0.09 0.165];
            app.T8X0Edit.BackgroundColor = [1 1 1];
            app.T8X0Edit.Layout.Row = 4;
            app.T8X0Edit.Layout.Column = 2;
            app.T8X0Edit.Tag = 'role:input';
            app.T8X0Edit.Value = 0;
            app.T8X0Edit.Tooltip = {'Hoành độ điều kiện ban đầu x₀'};

            % Create T8Y0Lbl
            app.T8Y0Lbl = uilabel(app.T8InputGrid);
            app.T8Y0Lbl.HorizontalAlignment = 'left';
            app.T8Y0Lbl.FontName = 'Segoe UI';
            app.T8Y0Lbl.FontSize = 10.5;
            app.T8Y0Lbl.FontWeight = 'bold';
            app.T8Y0Lbl.FontColor = [0.059 0.09 0.165];
            app.T8Y0Lbl.Layout.Row = 5;
            app.T8Y0Lbl.Layout.Column = 1;
            app.T8Y0Lbl.Tag = 'role:textDark';
            app.T8Y0Lbl.Text = 'Giá trị đầu y₀:';

            % Create T8Y0Edit
            app.T8Y0Edit = uieditfield(app.T8InputGrid, 'numeric');
            app.T8Y0Edit.ValueDisplayFormat = '%.8g';
            app.T8Y0Edit.FontName = 'Consolas';
            app.T8Y0Edit.FontSize = 11;
            app.T8Y0Edit.FontColor = [0.059 0.09 0.165];
            app.T8Y0Edit.BackgroundColor = [1 1 1];
            app.T8Y0Edit.Layout.Row = 5;
            app.T8Y0Edit.Layout.Column = 2;
            app.T8Y0Edit.Tag = 'role:input';
            app.T8Y0Edit.Value = 0;
            app.T8Y0Edit.Tooltip = {'Giá trị ban đầu y(x₀) = y₀'};

            % Create T8XEndLbl
            app.T8XEndLbl = uilabel(app.T8InputGrid);
            app.T8XEndLbl.HorizontalAlignment = 'left';
            app.T8XEndLbl.FontName = 'Segoe UI';
            app.T8XEndLbl.FontSize = 10.5;
            app.T8XEndLbl.FontWeight = 'bold';
            app.T8XEndLbl.FontColor = [0.059 0.09 0.165];
            app.T8XEndLbl.Layout.Row = 6;
            app.T8XEndLbl.Layout.Column = 1;
            app.T8XEndLbl.Tag = 'role:textDark';
            app.T8XEndLbl.Text = 'Điểm cuối x_cuối:';

            % Create T8XEndEdit
            app.T8XEndEdit = uieditfield(app.T8InputGrid, 'numeric');
            app.T8XEndEdit.ValueDisplayFormat = '%.8g';
            app.T8XEndEdit.FontName = 'Consolas';
            app.T8XEndEdit.FontSize = 11;
            app.T8XEndEdit.FontColor = [0.059 0.09 0.165];
            app.T8XEndEdit.BackgroundColor = [1 1 1];
            app.T8XEndEdit.Layout.Row = 6;
            app.T8XEndEdit.Layout.Column = 2;
            app.T8XEndEdit.Tag = 'role:input';
            app.T8XEndEdit.Value = 10;
            app.T8XEndEdit.Tooltip = {'Điểm kết thúc x_cuối (hỗ trợ cả tích phân lùi khi x_cuối < x₀)'};

            % Create T8HLbl
            app.T8HLbl = uilabel(app.T8InputGrid);
            app.T8HLbl.HorizontalAlignment = 'left';
            app.T8HLbl.FontName = 'Segoe UI';
            app.T8HLbl.FontSize = 10.5;
            app.T8HLbl.FontWeight = 'bold';
            app.T8HLbl.FontColor = [0.059 0.09 0.165];
            app.T8HLbl.Layout.Row = 7;
            app.T8HLbl.Layout.Column = 1;
            app.T8HLbl.Tag = 'role:textDark';
            app.T8HLbl.Text = 'Bước h (> 0):';

            % Create T8HEdit
            app.T8HEdit = uieditfield(app.T8InputGrid, 'numeric');
            app.T8HEdit.ValueDisplayFormat = '%.8g';
            app.T8HEdit.FontName = 'Consolas';
            app.T8HEdit.FontSize = 11;
            app.T8HEdit.FontColor = [0.059 0.09 0.165];
            app.T8HEdit.BackgroundColor = [1 1 1];
            app.T8HEdit.Layout.Row = 7;
            app.T8HEdit.Layout.Column = 2;
            app.T8HEdit.Tag = 'role:input';
            app.T8HEdit.Value = 0.5;
            app.T8HEdit.Limits = [1e-9 Inf];
            app.T8HEdit.Tooltip = {'Độ dài bước dương h > 0 (chiều tiến/lùi tự xác định theo x_cuối - x₀)'};

            % Create T8MethodLbl
            app.T8MethodLbl = uilabel(app.T8InputGrid);
            app.T8MethodLbl.HorizontalAlignment = 'left';
            app.T8MethodLbl.FontName = 'Segoe UI';
            app.T8MethodLbl.FontSize = 10.5;
            app.T8MethodLbl.FontWeight = 'bold';
            app.T8MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T8MethodLbl.Layout.Row = 8;
            app.T8MethodLbl.Layout.Column = 1;
            app.T8MethodLbl.Tag = 'role:textDark';
            app.T8MethodLbl.Text = 'Phương pháp:';

            % Create T8MethodDD
            app.T8MethodDD = uidropdown(app.T8InputGrid);
            app.T8MethodDD.Items = {'Euler hiện (6.38)', 'Heun / Euler cải tiến (6.43)', 'Runge-Kutta bậc 4 (6.50)'};
            app.T8MethodDD.ValueChangedFcn = createCallbackFcn(app, @T8MethodChanged, true);
            app.T8MethodDD.FontName = 'Segoe UI';
            app.T8MethodDD.FontSize = 10.5;
            app.T8MethodDD.FontColor = [0.059 0.09 0.165];
            app.T8MethodDD.BackgroundColor = [1 1 1];
            app.T8MethodDD.Layout.Row = 8;
            app.T8MethodDD.Layout.Column = 2;
            app.T8MethodDD.Tag = 'role:input';
            app.T8MethodDD.Value = 'Runge-Kutta bậc 4 (6.50)';
            app.T8MethodDD.Tooltip = {'Chọn công thức giải ODE: Euler hiện O(h), Heun O(h²), hoặc Runge-Kutta bậc 4 O(h⁴)'};

            % Create T8PlotModeLbl
            app.T8PlotModeLbl = uilabel(app.T8InputGrid);
            app.T8PlotModeLbl.HorizontalAlignment = 'left';
            app.T8PlotModeLbl.FontName = 'Segoe UI';
            app.T8PlotModeLbl.FontSize = 10.5;
            app.T8PlotModeLbl.FontWeight = 'bold';
            app.T8PlotModeLbl.FontColor = [0.059 0.09 0.165];
            app.T8PlotModeLbl.Layout.Row = 9;
            app.T8PlotModeLbl.Layout.Column = 1;
            app.T8PlotModeLbl.Tag = 'role:textDark';
            app.T8PlotModeLbl.Text = 'Kiểu đồ thị:';

            % Create T8PlotModeDD
            app.T8PlotModeDD = uidropdown(app.T8InputGrid);
            app.T8PlotModeDD.Items = {'Đường cong nghiệm y(x)', 'Sai số toàn cục log10|e(x)|'};
            app.T8PlotModeDD.ValueChangedFcn = createCallbackFcn(app, @T8PlotModeChanged, true);
            app.T8PlotModeDD.FontName = 'Segoe UI';
            app.T8PlotModeDD.FontSize = 10.5;
            app.T8PlotModeDD.FontColor = [0.059 0.09 0.165];
            app.T8PlotModeDD.BackgroundColor = [1 1 1];
            app.T8PlotModeDD.Layout.Row = 9;
            app.T8PlotModeDD.Layout.Column = 2;
            app.T8PlotModeDD.Tag = 'role:input';
            app.T8PlotModeDD.Value = 'Đường cong nghiệm y(x)';
            app.T8PlotModeDD.Tooltip = {'Chuyển giữa đường cong nghiệm y(x) và đường cong sai số toàn cục log10|e(x)|'};

            % Create T8SolveBtn
            app.T8SolveBtn = uibutton(app.T8InputGrid, 'push');
            app.T8SolveBtn.ButtonPushedFcn = createCallbackFcn(app, @T8SolvePushed, true);
            app.T8SolveBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T8SolveBtn.FontName = 'Segoe UI';
            app.T8SolveBtn.FontSize = 11;
            app.T8SolveBtn.FontWeight = 'bold';
            app.T8SolveBtn.FontColor = [1 1 1];
            app.T8SolveBtn.Layout.Row = 10;
            app.T8SolveBtn.Layout.Column = [1 2];
            app.T8SolveBtn.Tag = 'role:btnPrimary';
            app.T8SolveBtn.Text = 'Giải bài toán Cauchy (Ctrl+Enter)';
            app.T8SolveBtn.Tooltip = {'Giải bài toán Cauchy bằng phương pháp đang chọn (phím tắt Ctrl+Enter)'};

            % Create T8CompareBtn
            app.T8CompareBtn = uibutton(app.T8InputGrid, 'push');
            app.T8CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T8ComparePushed, true);
            app.T8CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T8CompareBtn.FontName = 'Segoe UI';
            app.T8CompareBtn.FontSize = 11;
            app.T8CompareBtn.FontWeight = 'bold';
            app.T8CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T8CompareBtn.Layout.Row = 11;
            app.T8CompareBtn.Layout.Column = [1 2];
            app.T8CompareBtn.Tag = 'role:btnSecondary';
            app.T8CompareBtn.Text = 'So sánh cả 3 phương pháp';
            app.T8CompareBtn.Tooltip = {'Chạy song song Euler, Heun và RK4 trên cùng lưới và đối chiếu sai số với y(x) hoặc ode45'};

            % Create T8ClearBtn
            app.T8ClearBtn = uibutton(app.T8InputGrid, 'push');
            app.T8ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T8ClearPushed, true);
            app.T8ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T8ClearBtn.FontName = 'Segoe UI';
            app.T8ClearBtn.FontSize = 11;
            app.T8ClearBtn.FontWeight = 'normal';
            app.T8ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T8ClearBtn.Layout.Row = 12;
            app.T8ClearBtn.Layout.Column = [1 2];
            app.T8ClearBtn.Tag = 'role:btnNeutral';
            app.T8ClearBtn.Text = 'Xóa kết quả';
            app.T8ClearBtn.Tooltip = {'Xóa kết quả, đồ thị và bảng của Tab 8'};

            % Create T8HintLbl
            app.T8HintLbl = uilabel(app.T8InputGrid);
            app.T8HintLbl.VerticalAlignment = 'top';
            app.T8HintLbl.WordWrap = 'on';
            app.T8HintLbl.FontName = 'Segoe UI';
            app.T8HintLbl.FontSize = 9;
            app.T8HintLbl.FontColor = [0.278 0.333 0.412];
            app.T8HintLbl.Layout.Row = 13;
            app.T8HintLbl.Layout.Column = [1 2];
            app.T8HintLbl.Tag = 'role:textMuted';
            app.T8HintLbl.Text = ['Euler hiện (6.38) bậc O(h) · Heun (6.43) bậc O(h²) · RK4 (6.50) bậc O(h⁴).' newline 'Để trống ô y(x) sẽ tự đối chiếu bằng ode45 (RelTol = 1e-10). Chuyển "Sai số toàn cục" để thấy khoảng cách giữa 3 bậc hội tụ.'];

            % Create T8RightGrid
            app.T8RightGrid = uigridlayout(app.T8Grid);
            app.T8RightGrid.ColumnWidth = {'1x'};
            app.T8RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T8RightGrid.ColumnSpacing = 8;
            app.T8RightGrid.RowSpacing = 8;
            app.T8RightGrid.Padding = [0 0 0 0];
            app.T8RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T8RightGrid.Tag = 'role:canvas';
            app.T8RightGrid.Layout.Row = 1;
            app.T8RightGrid.Layout.Column = 2;

            % Create T8KpiGrid
            app.T8KpiGrid = uigridlayout(app.T8RightGrid);
            app.T8KpiGrid.ColumnWidth = {'1.15x', '1.15x', '1.10x'};
            app.T8KpiGrid.RowHeight = {'1x'};
            app.T8KpiGrid.ColumnSpacing = 8;
            app.T8KpiGrid.RowSpacing = 0;
            app.T8KpiGrid.Padding = [0 0 0 0];
            app.T8KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T8KpiGrid.Tag = 'role:canvas';
            app.T8KpiGrid.Layout.Row = 1;
            app.T8KpiGrid.Layout.Column = 1;

            % Create T8KpiYEndPanel
            app.T8KpiYEndPanel = uipanel(app.T8KpiGrid);
            app.T8KpiYEndPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T8KpiYEndPanel.BorderType = 'line';
            app.T8KpiYEndPanel.Title = '';
            app.T8KpiYEndPanel.BackgroundColor = [0.937 0.965 1];
            app.T8KpiYEndPanel.FontName = 'Segoe UI';
            app.T8KpiYEndPanel.FontWeight = 'bold';
            app.T8KpiYEndPanel.FontSize = 11;
            app.T8KpiYEndPanel.Layout.Row = 1;
            app.T8KpiYEndPanel.Layout.Column = 1;
            app.T8KpiYEndPanel.Tag = 'role:kpiCard';

            % Create T8KpiYEndGrid
            app.T8KpiYEndGrid = uigridlayout(app.T8KpiYEndPanel);
            app.T8KpiYEndGrid.ColumnWidth = {'1x'};
            app.T8KpiYEndGrid.RowHeight = {20, '1x'};
            app.T8KpiYEndGrid.ColumnSpacing = 0;
            app.T8KpiYEndGrid.RowSpacing = 2;
            app.T8KpiYEndGrid.Padding = [10 6 10 6];
            app.T8KpiYEndGrid.BackgroundColor = [0.937 0.965 1];
            app.T8KpiYEndGrid.Tag = 'role:kpiCard';

            % Create T8KpiYEndTitle
            app.T8KpiYEndTitle = uilabel(app.T8KpiYEndGrid);
            app.T8KpiYEndTitle.HorizontalAlignment = 'left';
            app.T8KpiYEndTitle.FontName = 'Segoe UI';
            app.T8KpiYEndTitle.FontSize = 9.5;
            app.T8KpiYEndTitle.FontWeight = 'bold';
            app.T8KpiYEndTitle.FontColor = [0.278 0.333 0.412];
            app.T8KpiYEndTitle.Layout.Row = 1;
            app.T8KpiYEndTitle.Layout.Column = 1;
            app.T8KpiYEndTitle.Tag = 'role:kpiTitle';
            app.T8KpiYEndTitle.Text = 'Nghiệm cuối y(x_cuối)';

            % Create T8KpiYEndVal
            app.T8KpiYEndVal = uilabel(app.T8KpiYEndGrid);
            app.T8KpiYEndVal.FontName = 'Consolas';
            app.T8KpiYEndVal.FontSize = 13.5;
            app.T8KpiYEndVal.FontWeight = 'bold';
            app.T8KpiYEndVal.FontColor = [0.059 0.165 0.373];
            app.T8KpiYEndVal.Layout.Row = 2;
            app.T8KpiYEndVal.Layout.Column = 1;
            app.T8KpiYEndVal.Tag = 'role:kpiVal';
            app.T8KpiYEndVal.Text = '—';

            % Create T8KpiMaxErrPanel
            app.T8KpiMaxErrPanel = uipanel(app.T8KpiGrid);
            app.T8KpiMaxErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T8KpiMaxErrPanel.BorderType = 'line';
            app.T8KpiMaxErrPanel.Title = '';
            app.T8KpiMaxErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T8KpiMaxErrPanel.FontName = 'Segoe UI';
            app.T8KpiMaxErrPanel.FontWeight = 'bold';
            app.T8KpiMaxErrPanel.FontSize = 11;
            app.T8KpiMaxErrPanel.Layout.Row = 1;
            app.T8KpiMaxErrPanel.Layout.Column = 2;
            app.T8KpiMaxErrPanel.Tag = 'role:kpiCard';

            % Create T8KpiMaxErrGrid
            app.T8KpiMaxErrGrid = uigridlayout(app.T8KpiMaxErrPanel);
            app.T8KpiMaxErrGrid.ColumnWidth = {'1x'};
            app.T8KpiMaxErrGrid.RowHeight = {20, '1x'};
            app.T8KpiMaxErrGrid.ColumnSpacing = 0;
            app.T8KpiMaxErrGrid.RowSpacing = 2;
            app.T8KpiMaxErrGrid.Padding = [10 6 10 6];
            app.T8KpiMaxErrGrid.BackgroundColor = [0.937 0.965 1];
            app.T8KpiMaxErrGrid.Tag = 'role:kpiCard';

            % Create T8KpiMaxErrTitle
            app.T8KpiMaxErrTitle = uilabel(app.T8KpiMaxErrGrid);
            app.T8KpiMaxErrTitle.HorizontalAlignment = 'left';
            app.T8KpiMaxErrTitle.FontName = 'Segoe UI';
            app.T8KpiMaxErrTitle.FontSize = 9.5;
            app.T8KpiMaxErrTitle.FontWeight = 'bold';
            app.T8KpiMaxErrTitle.FontColor = [0.278 0.333 0.412];
            app.T8KpiMaxErrTitle.Layout.Row = 1;
            app.T8KpiMaxErrTitle.Layout.Column = 1;
            app.T8KpiMaxErrTitle.Tag = 'role:kpiTitle';
            app.T8KpiMaxErrTitle.Text = 'Sai số cực đại max|e|';

            % Create T8KpiMaxErrVal
            app.T8KpiMaxErrVal = uilabel(app.T8KpiMaxErrGrid);
            app.T8KpiMaxErrVal.FontName = 'Consolas';
            app.T8KpiMaxErrVal.FontSize = 13.5;
            app.T8KpiMaxErrVal.FontWeight = 'bold';
            app.T8KpiMaxErrVal.FontColor = [0.059 0.165 0.373];
            app.T8KpiMaxErrVal.Layout.Row = 2;
            app.T8KpiMaxErrVal.Layout.Column = 1;
            app.T8KpiMaxErrVal.Tag = 'role:kpiVal';
            app.T8KpiMaxErrVal.Text = '—';

            % Create T8KpiStepsPanel
            app.T8KpiStepsPanel = uipanel(app.T8KpiGrid);
            app.T8KpiStepsPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T8KpiStepsPanel.BorderType = 'line';
            app.T8KpiStepsPanel.Title = '';
            app.T8KpiStepsPanel.BackgroundColor = [0.937 0.965 1];
            app.T8KpiStepsPanel.FontName = 'Segoe UI';
            app.T8KpiStepsPanel.FontWeight = 'bold';
            app.T8KpiStepsPanel.FontSize = 11;
            app.T8KpiStepsPanel.Layout.Row = 1;
            app.T8KpiStepsPanel.Layout.Column = 3;
            app.T8KpiStepsPanel.Tag = 'role:kpiCard';

            % Create T8KpiStepsGrid
            app.T8KpiStepsGrid = uigridlayout(app.T8KpiStepsPanel);
            app.T8KpiStepsGrid.ColumnWidth = {'1x'};
            app.T8KpiStepsGrid.RowHeight = {20, '1x'};
            app.T8KpiStepsGrid.ColumnSpacing = 0;
            app.T8KpiStepsGrid.RowSpacing = 2;
            app.T8KpiStepsGrid.Padding = [10 6 10 6];
            app.T8KpiStepsGrid.BackgroundColor = [0.937 0.965 1];
            app.T8KpiStepsGrid.Tag = 'role:kpiCard';

            % Create T8KpiStepsTitle
            app.T8KpiStepsTitle = uilabel(app.T8KpiStepsGrid);
            app.T8KpiStepsTitle.HorizontalAlignment = 'left';
            app.T8KpiStepsTitle.FontName = 'Segoe UI';
            app.T8KpiStepsTitle.FontSize = 9.5;
            app.T8KpiStepsTitle.FontWeight = 'bold';
            app.T8KpiStepsTitle.FontColor = [0.278 0.333 0.412];
            app.T8KpiStepsTitle.Layout.Row = 1;
            app.T8KpiStepsTitle.Layout.Column = 1;
            app.T8KpiStepsTitle.Tag = 'role:kpiTitle';
            app.T8KpiStepsTitle.Text = 'Số bước N & Bậc PP';

            % Create T8KpiStepsVal
            app.T8KpiStepsVal = uilabel(app.T8KpiStepsGrid);
            app.T8KpiStepsVal.FontName = 'Consolas';
            app.T8KpiStepsVal.FontSize = 13.5;
            app.T8KpiStepsVal.FontWeight = 'bold';
            app.T8KpiStepsVal.FontColor = [0.059 0.165 0.373];
            app.T8KpiStepsVal.Layout.Row = 2;
            app.T8KpiStepsVal.Layout.Column = 1;
            app.T8KpiStepsVal.Tag = 'role:kpiVal';
            app.T8KpiStepsVal.Text = '—';

            % Create T8StatusGrid
            app.T8StatusGrid = uigridlayout(app.T8RightGrid);
            app.T8StatusGrid.ColumnWidth = {'1x', 84, 74, 72, 78};
            app.T8StatusGrid.RowHeight = {'1x'};
            app.T8StatusGrid.ColumnSpacing = 6;
            app.T8StatusGrid.RowSpacing = 0;
            app.T8StatusGrid.Padding = [0 0 0 0];
            app.T8StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T8StatusGrid.Tag = 'role:canvas';
            app.T8StatusGrid.Layout.Row = 2;
            app.T8StatusGrid.Layout.Column = 1;

            % Create T8NoteLbl
            app.T8NoteLbl = uilabel(app.T8StatusGrid);
            app.T8NoteLbl.VerticalAlignment = 'top';
            app.T8NoteLbl.WordWrap = 'on';
            app.T8NoteLbl.FontName = 'Segoe UI';
            app.T8NoteLbl.FontSize = 9.5;
            app.T8NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T8NoteLbl.Layout.Row = 1;
            app.T8NoteLbl.Layout.Column = 1;
            app.T8NoteLbl.Tag = 'role:note';
            app.T8NoteLbl.Text = 'Nhấn "Giải bài toán Cauchy" (Ctrl+Enter) hoặc "So sánh cả 3 phương pháp" để bắt đầu.';

            % Create T8ExportHtmlBtn
            app.T8ExportHtmlBtn = uibutton(app.T8StatusGrid, 'push');
            app.T8ExportHtmlBtn.ButtonPushedFcn = createCallbackFcn(app, @T8ExportHtmlPushed, true);
            app.T8ExportHtmlBtn.BackgroundColor = [1 1 1];
            app.T8ExportHtmlBtn.FontName = 'Segoe UI';
            app.T8ExportHtmlBtn.FontSize = 9.5;
            app.T8ExportHtmlBtn.FontWeight = 'bold';
            app.T8ExportHtmlBtn.FontColor = [0.059 0.165 0.373];
            app.T8ExportHtmlBtn.Layout.Row = 1;
            app.T8ExportHtmlBtn.Layout.Column = 2;
            app.T8ExportHtmlBtn.Tag = 'role:btnExport';
            app.T8ExportHtmlBtn.Text = 'Xuất HTML';
            app.T8ExportHtmlBtn.Tooltip = {'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả'};

            % Create T8ExportPngBtn
            app.T8ExportPngBtn = uibutton(app.T8StatusGrid, 'push');
            app.T8ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T8ExportPngPushed, true);
            app.T8ExportPngBtn.BackgroundColor = [1 1 1];
            app.T8ExportPngBtn.FontName = 'Segoe UI';
            app.T8ExportPngBtn.FontSize = 9.5;
            app.T8ExportPngBtn.FontWeight = 'bold';
            app.T8ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T8ExportPngBtn.Layout.Row = 1;
            app.T8ExportPngBtn.Layout.Column = 3;
            app.T8ExportPngBtn.Tag = 'role:btnExport';
            app.T8ExportPngBtn.Text = 'Xuất PNG';
            app.T8ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI'};

            % Create T8ExportCsvBtn
            app.T8ExportCsvBtn = uibutton(app.T8StatusGrid, 'push');
            app.T8ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T8ExportCsvPushed, true);
            app.T8ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T8ExportCsvBtn.FontName = 'Segoe UI';
            app.T8ExportCsvBtn.FontSize = 9.5;
            app.T8ExportCsvBtn.FontWeight = 'bold';
            app.T8ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T8ExportCsvBtn.Layout.Row = 1;
            app.T8ExportCsvBtn.Layout.Column = 4;
            app.T8ExportCsvBtn.Tag = 'role:btnExport';
            app.T8ExportCsvBtn.Text = 'Xuất CSV';
            app.T8ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T8CopyBtn
            app.T8CopyBtn = uibutton(app.T8StatusGrid, 'push');
            app.T8CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T8CopyPushed, true);
            app.T8CopyBtn.BackgroundColor = [1 1 1];
            app.T8CopyBtn.FontName = 'Segoe UI';
            app.T8CopyBtn.FontSize = 9.5;
            app.T8CopyBtn.FontWeight = 'bold';
            app.T8CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T8CopyBtn.Layout.Row = 1;
            app.T8CopyBtn.Layout.Column = 5;
            app.T8CopyBtn.Tag = 'role:btnExport';
            app.T8CopyBtn.Text = 'Sao chép';
            app.T8CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

            % Create T8AxesPanel
            app.T8AxesPanel = uipanel(app.T8RightGrid);
            app.T8AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T8AxesPanel.BorderType = 'line';
            app.T8AxesPanel.Title = '';
            app.T8AxesPanel.BackgroundColor = [1 1 1];
            app.T8AxesPanel.FontName = 'Segoe UI';
            app.T8AxesPanel.FontWeight = 'bold';
            app.T8AxesPanel.FontSize = 11;
            app.T8AxesPanel.Layout.Row = 3;
            app.T8AxesPanel.Layout.Column = 1;
            app.T8AxesPanel.Tag = 'role:card';

            % Create T8AxesGrid
            app.T8AxesGrid = uigridlayout(app.T8AxesPanel);
            app.T8AxesGrid.ColumnWidth = {'1x'};
            app.T8AxesGrid.RowHeight = {'1x'};
            app.T8AxesGrid.ColumnSpacing = 0;
            app.T8AxesGrid.RowSpacing = 0;
            app.T8AxesGrid.Padding = [4 4 4 4];
            app.T8AxesGrid.BackgroundColor = [1 1 1];
            app.T8AxesGrid.Tag = 'role:card';

            % Create T8Axes
            app.T8Axes = uiaxes(app.T8AxesGrid);
            title(app.T8Axes, 'Đường cong nghiệm bài toán Cauchy y'' = f(x, y)')
            xlabel(app.T8Axes, 'x')
            ylabel(app.T8Axes, 'y(x)')
            app.T8Axes.FontName = 'Segoe UI';
            app.T8Axes.FontSize = 10;
            app.T8Axes.Color = [1 1 1];
            app.T8Axes.XColor = [0.059 0.09 0.165];
            app.T8Axes.YColor = [0.059 0.09 0.165];
            app.T8Axes.GridColor = [0.58 0.639 0.722];
            app.T8Axes.Box = 'on';
            app.T8Axes.XGrid = 'on';
            app.T8Axes.YGrid = 'on';
            app.T8Axes.GridAlpha = 0.25;
            app.T8Axes.Layout.Row = 1;
            app.T8Axes.Layout.Column = 1;
            app.T8Axes.Tag = 'role:axes';

            % Create T8Table
            app.T8Table = uitable(app.T8RightGrid);
            app.T8Table.ColumnName = {'Bước n', 'x_n', 'y_n', 'k₁', 'k₂', 'k₃', 'k₄', 'Sai số'};
            app.T8Table.ColumnWidth = {54, 68, 96, 84, 84, 84, 84, 88};
            app.T8Table.RowName = {};
            app.T8Table.FontName = 'Segoe UI';
            app.T8Table.FontSize = 10;
            app.T8Table.ForegroundColor = [0.059 0.09 0.165];
            app.T8Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T8Table.Layout.Row = 4;
            app.T8Table.Layout.Column = 1;
            app.T8Table.Tag = 'role:table';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = DoAnPPT

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end