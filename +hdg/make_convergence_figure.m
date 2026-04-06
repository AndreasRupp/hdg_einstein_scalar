function fig = make_convergence_figure(results, saveFile, varargin)


parser = inputParser;
addParameter(parser, 'showTitles', false);
addParameter(parser, 'slopeOffsets', [1, 2]);
addParameter(parser, 'legendLocation', 'best');
addParameter(parser, 'legendFontSize', 13.2);
addParameter(parser, 'captionFontSize', 12.2);
addParameter(parser, 'panelCaptions', { ...
    '(a) $u_h$ errors; guide slopes $k+1$.', ...
    '(b) $g_h$ errors; guide slopes $k+2$.'});
parse(parser, varargin{:});
opts = parser.Results;

hdg.default_plot_style();

h = results.hList(:).';
x = log(h);

fig = figure('Color', 'w', 'Units', 'inches', 'Position', [0.5, 0.5, 8.3, 9.0]);
tl = tiledlayout(fig, 8, 1, 'TileSpacing', 'compact', 'Padding', 'tight');

markerList = {'o', 's', 'd', '^', 'v', '>', '<', 'p', 'h', 'x'};
dataList = {results.errU, results.errG};
yLabels = {'$\log(E_u)$', '$\log(E_g)$'};
titleList = {'Convergence of $u_h$', 'Convergence of $g_h$'};
axList = gobjects(2, 1);

for panel = 1:2
    ax = nexttile(tl, [3 1]);
    axList(panel) = ax;
    hold(ax, 'on');
    box(ax, 'on');
    grid(ax, 'off');

    Y = log(max(dataList{panel}, realmin));

    for ik = 1:numel(results.kList)
        mk = markerList{mod(ik-1, numel(markerList)) + 1};
        plot(ax, x, Y(ik, :), '-', ...
            'Marker', mk, ...
            'LineWidth', 1.8, ...
            'MarkerSize', 7.8, ...
            'DisplayName', sprintf('$k=%d$', results.kList(ik)));

        refSlope = results.kList(ik) + opts.slopeOffsets(panel);
        yRef = Y(ik, end) + refSlope * (x - x(end));
        plot(ax, x, yRef, '--', 'LineWidth', 1.0, 'HandleVisibility', 'off');
    end

    xlabel(ax, '$\log(h)$');
    ylabel(ax, yLabels{panel});
    ax.Layer = 'top';
    ax.XGrid = 'off';
    ax.YGrid = 'off';

    if opts.showTitles
        title(ax, titleList{panel});
    end

    lgd = legend(ax, 'Location', opts.legendLocation, 'NumColumns', 2);
    lgd.FontSize = opts.legendFontSize;
    lgd.ItemTokenSize = [22, 13];
    lgd.Box = 'on';

    capAx = nexttile(tl, [1 1]);
axis(capAx, 'off');
xlim(capAx, [0, 1]);
ylim(capAx, [0, 1]);
text(capAx, 0.5, 0.52, opts.panelCaptions{panel}, ...
    'Interpreter', 'latex', ...
    'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'middle', ...
    'FontSize', opts.captionFontSize);

    % capAx = nexttile(tl, [1 1]);
    % axis(capAx, 'off');
    % xlim(capAx, [0, 1]);
    % ylim(capAx, [0, 1]);
    % text(capAx, 0.5, 0.42, opts.panelCaptions{panel}, ...
    %     'Interpreter', 'latex', ...
    %     'HorizontalAlignment', 'center', ...
    %     'VerticalAlignment', 'middle', ...
    %     'FontSize', opts.captionFontSize);
end

drawnow;
hdg.export_pdf(tl, saveFile);
end
