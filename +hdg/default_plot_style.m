function default_plot_style()
%DEFAULT_PLOT_STYLE Uniform plotting defaults for all figures.

set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

set(groot, 'defaultAxesFontName', 'Times');
set(groot, 'defaultTextFontName', 'Times');

set(groot, 'defaultAxesFontSize', 13);
set(groot, 'defaultTextFontSize', 13);
set(groot, 'defaultAxesLineWidth', 1.0);
set(groot, 'defaultLineLineWidth', 1.8);

set(groot, 'defaultFigureColor', 'w');
set(groot, 'defaultAxesBox', 'on');
set(groot, 'defaultAxesXGrid', 'off');
set(groot, 'defaultAxesYGrid', 'off');
set(groot, 'defaultAxesGridAlpha', 0.20);
set(groot, 'defaultAxesMinorGridAlpha', 0.10);
end
