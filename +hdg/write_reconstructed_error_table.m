function write_reconstructed_error_table(results, outBase)
%WRITE_RECONSTRUCTED_ERROR_TABLE Save supplementary tables for 
% reconstructed-variable convergence.

csvFile = [outBase, '.csv'];
texFile = [outBase, '.tex'];

orderTu = local_build_orders(results.errTu);
orderTg = local_build_orders(results.errTg);

fid = fopen(csvFile, 'w');
fprintf(fid, 'k,N,Etu,order_tu,Etg,order_tg\n');
for ik = 1:numel(results.kList)
    k = results.kList(ik);
    for in = 1:numel(results.NList)
        fprintf(fid, '%d,%d,%.16e,%.16e,%.16e,%.16e\n', ...
            k, results.NList(in), ...
            results.errTu(ik, in), orderTu(ik, in), ...
            results.errTg(ik, in), orderTg(ik, in));
    end
end
fclose(fid);

fid = fopen(texFile, 'w');
fprintf(fid, '\\begin{tabular}{cccccc}\n');
fprintf(fid, '\\hline\n');
fprintf(fid, '$k$ & $N$ & $\\|\\tilde u_{\\mathrm{ref}}-\\tilde u_h\\|_{L^2}$ & order & $\\|\\tilde g_{\\mathrm{ref}}-\\tilde g_h\\|_{L^2}$ & order \\\\\n');
fprintf(fid, '\\hline\n');
for ik = 1:numel(results.kList)
    k = results.kList(ik);
    for in = 1:numel(results.NList)
        fprintf(fid, '%d & %d & %.4e & %s & %.4e & %s \\\\\n', ...
            k, results.NList(in), ...
            results.errTu(ik, in), local_fmt(orderTu(ik, in)), ...
            results.errTg(ik, in), local_fmt(orderTg(ik, in)));
    end
    fprintf(fid, '\\hline\n');
end
fprintf(fid, '\\end{tabular}\n');
fclose(fid);
end

function order = local_build_orders(err)
order = nan(size(err));
for ik = 1:size(err, 1)
    for in = 2:size(err, 2)
        order(ik, in) = log(err(ik, in-1) / err(ik, in)) / log(2);
    end
end
end

function txt = local_fmt(val)
if isnan(val)
    txt = '--';
else
    txt = sprintf('%.2f', val);
end
end
