function fig = make_time_series_figure(t, y, mainTitle, xLabel, yLabel, saveFile, varargin)
%MAKE_TIME_SERIES_FIGURE Single-panel time-series figure for diagnostics.

parser = inputParser;
addParameter(parser, 'xLim', []);
addParameter(parser, 'yLim', []);
addParameter(parser, 'legendLabel', '$M_h(t)$');
addParameter(parser, 'showLegend', true);
addParameter(parser, 'comparisonTime', []);
addParameter(parser, 'comparisonSeries', []);
addParameter(parser, 'comparisonLabel', '$M_{\mathrm{ref}}(t)$');
addParameter(parser, 'showTitle', false);
parse(parser, varargin{:});
opts = parser.Results;

hdg.default_plot_style();

fig = figure('Color', 'w', 'Units', 'inches', 'Position', [0.6, 0.6, 7.2, 4.2]);
ax = axes(fig);
plot(ax, t, y, '-', 'LineWidth', 1.8, 'DisplayName', opts.legendLabel);
hold(ax, 'on');

if ~isempty(opts.comparisonTime) && ~isempty(opts.comparisonSeries)
    plot(ax, opts.comparisonTime, opts.comparisonSeries, '--', ...
        'LineWidth', 1.2, 'DisplayName', opts.comparisonLabel);
end

box(ax, 'on');
ax.Layer = 'top';
ax.XGrid = 'off';
ax.YGrid = 'off';
ax.XMinorGrid = 'off';
ax.YMinorGrid = 'off';

if ~isempty(opts.xLim)
    xlim(ax, opts.xLim);
end
if ~isempty(opts.yLim)
    ylim(ax, opts.yLim);
end

xlabel(ax, xLabel);
ylabel(ax, yLabel);
if opts.showTitle && ~isempty(mainTitle)
    title(ax, mainTitle);
end

if opts.showLegend
    lgd = legend(ax, 'show', 'Location', 'best');
    lgd.FontSize = 13.2;
    lgd.ItemTokenSize = [22, 13];
    lgd.Box = 'on';
end

drawnow;
hdg.export_pdf(ax, saveFile);
end
