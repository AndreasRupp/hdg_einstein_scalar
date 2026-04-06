function L = barycentric_eval_basis(xNodes, baryW, xEval)
%BARYCENTRIC_EVAL_BASIS Evaluate all Lagrange basis functions at xEval.

xNodes = xNodes(:);
baryW = baryW(:);
xEval = xEval(:);

ns = numel(xNodes);
ne = numel(xEval);

L = zeros(ne, ns);
tol = 100 * eps;

for i = 1:ne
    diff = xEval(i) - xNodes;
    hit = find(abs(diff) < tol, 1, 'first');

    if ~isempty(hit)
        L(i, hit) = 1.0;
    else
        tmp = baryW ./ diff;
        L(i, :) = (tmp ./ sum(tmp)).';
    end
end
end
