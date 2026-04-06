function write_error_table(results, outBase)
%WRITE_ERROR_TABLE Save CSV and LaTeX versions of the convergence table.

csvFile = [outBase, '.csv'];
texFile = [outBase, '.tex'];

fid = fopen(csvFile, 'w');
fprintf(fid, 'k,N,Eu,order_u,Eg,order_g,Etu,order_tu,Etg,order_tg,cpu_seconds\n');
for ik = 1:numel(results.kList)
    k = results.kList(ik);
    for in = 1:numel(results.NList)
        ordTu = local_pick(results, 'orderTu', ik, in);
        ordTg = local_pick(results, 'orderTg', ik, in);
        fprintf(fid, '%d,%d,%.16e,%.16e,%.16e,%.16e,%.16e,%.16e,%.16e,%.16e,%.16e\n', ...
            k, results.NList(in), ...
            results.errU(ik, in), results.orderU(ik, in), ...
            results.errG(ik, in), results.orderG(ik, in), ...
            results.errTu(ik, in), ordTu, ...
            results.errTg(ik, in), ordTg, ...
            results.cpuSec(ik, in));
    end
end
fclose(fid);

fid = fopen(texFile, 'w');
fprintf(fid, '\\begin{tabular}{cccccc}\n');
fprintf(fid, '\\hline\n');
fprintf(fid, '$k$ & $N$ & $\\|u_{\\mathrm{ref}}-u_h\\|_{L^2}$ & order & $\\|g_{\\mathrm{ref}}-g_h\\|_{L^2}$ & order \\\\\n');
fprintf(fid, '\\hline\n');
for ik = 1:numel(results.kList)
    k = results.kList(ik);
    for in = 1:numel(results.NList)
        fprintf(fid, '%d & %d & %.4e & %s & %.4e & %s \\\\\n', ...
            k, results.NList(in), ...
            results.errU(ik, in), local_fmt(results.orderU(ik, in)), ...
            results.errG(ik, in), local_fmt(results.orderG(ik, in)));
    end
    fprintf(fid, '\\hline\n');
end
fprintf(fid, '\\end{tabular}\n');
fclose(fid);

hdg.write_reconstructed_error_table(results, [outBase, '_reconstructed']);
end

function val = local_pick(results, fieldName, ik, in)
if isfield(results, fieldName)
    val = results.(fieldName)(ik, in);
else
    val = NaN;
end
end

function txt = local_fmt(val)
if isnan(val)
    txt = '--';
else
    txt = sprintf('%.2f', val);
end
end
