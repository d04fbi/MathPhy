% SPDX-License-Identifier: MIT
% Copyright (c) 2026 Fredrik Bierich
function main()
    circularsectorfractalfigure(0);
    circularsectorfractalfigure(1);
    circularsectorfractalfigure(2);
    circularsectorsequencefigure();
    circularsectorfigure();
    simpleharmonicmotionfigure();
    uniformcircularmotionfigure();
    function circularsectorfractalfigure(n)
        validateattributes(n, {'double'}, {'scalar', 'integer', 'nonnegative'});
        O = [0; 0];
        r = 1;
        s1 = 0;
        s2 = 1.0472;
        f = figure('Visible', 'off');
        ax = axes(f, 'NextPlot', 'add');
        pl_O = circulararc(O, r, s1, s2);
        plot(ax, pl_O(1, :), pl_O(2, :), 'LineStyle', ':');
        drawcircularsectorfractal(s1, s2, n);
        axis(ax, 'equal', 'off');
        print2tex(f, ['circular_sector_fractal_', int2str(n), '.tex']);
        close(f);
        function drawcircularsectorfractal(left, right, j)
            pleft = point(O, r, left);
            pright = point(O, r, right);
            plot(ax, [pleft(1), pright(1)], [pleft(2), pright(2)]);
            if j > 0
                mid = (left + right) / 2;
                pmid = point(O, r, mid);
                plot(ax, [O(1), pmid(1)], [O(2), pmid(2)]);
                k = j - 1;
                drawcircularsectorfractal(left, mid, k);
                drawcircularsectorfractal(mid, right, k);
            else
                plot(ax, [O(1), pleft(1)], [O(2), pleft(2)]);
                plot(ax, [O(1), pright(1)], [O(2), pright(2)]);
            end
        end
    end
    function circularsectorsequencefigure()
        O = [0; 0];
        r = 1;
        s1 = 0;
        s2 = 1.0472;
        f = figure('Visible', 'off');
        ax = axes(f, 'NextPlot', 'add');
        [pl_O, ~] = drawcircularsector(ax, O, r, s1, s2);
        axis(ax, 'equal', 'off');
        plot(ax, pl_O(1, [1, end]), pl_O(2, [1, end]));
        text(ax, -0.08, -0.0877, '$O$');
        text(ax, 0.485, 0.957, '$A$');
        t1 = text(ax, 0.4795, -0.0877, '$B_0$');
        t2 = text(ax, 1.0415, -0.0877, '$C_0$');
        print2tex(f, 'circular_sector_sequence_base_case.tex');
        mid = (s1 + s2) / 2;
        pmid = point(O, r, mid);
        plot(ax, [O(1), pmid(1)], [O(2), pmid(2)]);
        plot(ax, [pmid(1), pl_O(1, 1)], [pmid(2), pl_O(2, 1)]);
        plot(ax, [pmid(1), pl_O(1, end)], [pmid(2), pl_O(2, end)]);
        set(t1, 'string', '$B_{n-1}$');
        set(t2, 'string', '$C_{n-1}$');
        text(ax, 0.689, 0.3031, '$B_n$');
        text(ax, 0.9185, 0.5506, '$C_n$');
        print2tex(f, 'circular_sector_sequence_recursive_step.tex');
        close(f);
    end
    function circularsectorfigure()
        f = figure('Visible', 'off');
        ax = axes(f);
        drawcircularsector(ax);
        axis(ax, 'equal', 'off');
        text(ax, 0.1675, 0.49, '$r$');
        text(ax, 0.9185, 0.5506, '$s$');
        text(ax, 0.235, -0.0877, '$x$');
        text(ax, 0.5775, 0.431, '$y$');
        print2tex(f, 'circular_sector.tex');
        close(f);
    end
    function simpleharmonicmotionfigure()
        r = 1;
        Qr = Q(r);
        t1 = -3 * Qr;
        t2 = -Qr;
        t3 = Qr;
        f = figure('Visible', 'off');
        ax = axes(f, 'NextPlot', 'add');
        fplot(@(t) cos2(r, t), [t1, t3]);
        text(ax, -3.925, 0.525, '$\omega = \pm \lim \limits_{\Delta t \to 0^+} \frac{|\Delta x|}{\Delta t}$', 'FontSize', 9);
        annotation('arrow', [0.365 0.4988], [0.6575 0.5015], 'HeadWidth', 3, 'HeadLength', 4.5);
        box(ax, 'on');
        legend(ax, 'off');
        grid on;
        set(ax, 'XTick', [t1, t2, t3]);
        set(ax, 'XTickLabel', {'$-\frac{3T}{4}$', '$-\frac{T}{4}$', '$\frac{T}{4}$'});
        set(ax, 'YTick', [-r, 0, r]);
        set(ax, 'YTickLabel', {'$-r$', '$0$', '$r$'});
        xlabel('$t$');
        ylabel('$x(t) = \cos(r,\omega t)$');
        pbaspect(ax, [4 3 1]);
        print2tex(f, 'simple_harmonic_motion.tex');
        close(f);
    end
    function uniformcircularmotionfigure()
        O = [0; 0];
        r = 0.03;
        f = figure('Visible', 'off');
        ax = axes(f, 'NextPlot', 'add');
        [pl_O, q_O] = drawcircularsector(ax, O);
        axis(ax, 'equal', 'off');
        fillcircle(ax, pl_O(:, end), r);
        t1 = text(ax, 0.1675, 0.49, '$r$');
        text(ax, 0.9185, 0.5506, '$s$');
        t2 = text(ax, 0.235, -0.0877, '$x$');
        t3 = text(ax, 0.5775, 0.431, '$y$');
        print2tex(f, 'uniform_circular_motion_spatial_position_diagram.tex');
        drawarrow(ax, O, q_O);
        drawarrow(ax, q_O, translate2(q_O, pl_O(:, end), -r));
        drawarrow(ax, O, translate2(O, pl_O(:, end), -r));
        set(t1, 'string', '$\vec{r}$');
        set(t2, 'string', '$\vec{r}_x$');
        set(t3, 'string', '$\vec{r}_y$');
        print2tex(f, 'uniform_circular_motion_position_vector_diagram.tex');
        close(f);
    end
end
function x = cos2(r, s, m = 10)
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(s, {'double'}, {'nonempty'});
    validateattributes(m, {'double'}, {'scalar', 'integer', 'nonnegative'});
    a = 1 - s .^ 2 / (2 ^ (2 * m + 1) * r ^ 2);
    for k = 1 : m
        a = 2 * a .^ 2 - 1;
    end
    x = r * a;
end
function y = sin2(r, s, m = 10)
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(s, {'double'}, {'nonempty'});
    validateattributes(m, {'double'}, {'scalar', 'integer', 'nonnegative'});
    y = cos2(r, Q(r, m) - s, m);
end
function s = Q(r, m = 10)
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(m, {'double'}, {'scalar', 'integer', 'nonnegative'});
    a = 0;
    for k = 1 : m
        a = sqrt(2 + a);
    end
    s = r * 2 ^ m * sqrt(2 - a);
end
function p_O = point(O, r, s)
    validateattributes(O, {'double'}, {'size', [2 1]});
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(s, {'double'}, {'nonempty'});
    p_O = O + [cos2(r, s); sin2(r, s)];
end
function pl_O = circulararc(O, r, s1, s2)
    validateattributes(O, {'double'}, {'size', [2 1]});
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(s1, {'double'}, {'scalar'});
    validateattributes(s2, {'double'}, {'scalar'});
    assert(s1 ~= s2);
    l = linspace(s1, s2);
    pl_O = point(O, r, l);
end
function ptranslate2 = translate2(O, p, d)
    validateattributes(O, {'double'}, {'size', [2 1]});
    validateattributes(p, {'double'}, {'size', [2 1]});
    validateattributes(d, {'double'}, {'scalar', 'nonzero'});
    ptranslate2 = p + d * normalize2(p - O);
end
function pnormalize2 = normalize2(p)
    validateattributes(p, {'double'}, {'size', [2 1]});
    pnorm = norm(p);
    assert(pnorm > 0);
    pnormalize2 = p / pnorm;
end
function pperp = perp(p)
    validateattributes(p, {'double'}, {'size', [2 1]});
    pperp = [-p(2); p(1)];
end
function [pl_O, q_O] = circularsector(O, r, s1, s2)
    validateattributes(O, {'double'}, {'size', [2 1]});
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(s1, {'double'}, {'scalar'});
    validateattributes(s2, {'double'}, {'scalar'});
    assert(s1 ~= s2);
    pl_O = circulararc(O, r, s1, s2);
    pl = pl_O - O;
    pl_1_dot_pl = pl(:, 1)' * pl;
    assert(all(pl_1_dot_pl > 0)); % circular sector must be acute
    %{
    q = ([cos2(r, s1 - (s2 - s1)); sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([cos2(r, s1 - s2 + s1); sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([cos2(r, 2 * s1 - s2); sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(cos2(r, 2 * s1) * cos2(r, s2) + sin2(r, 2 * s1) * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) * cos2(r, s1) - sin2(r, s1) * sin2(r, s1)) / r * cos2(r, s2) + sin2(r, 2 * s1) * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 - sin2(r, s1) * sin2(r, s1)) / r * cos2(r, s2) + sin2(r, 2 * s1) * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) / r * cos2(r, s2) + sin2(r, 2 * s1) * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) / r * cos2(r, s2) + (sin2(r, s1) * cos2(r, s1) + cos2(r, s1) * sin2(r, s1)) / r * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) / r * cos2(r, s2) + (sin2(r, s1) * cos2(r, s1) + sin2(r, s1) * cos2(r, s1)) / r * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) / r * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) / r * sin2(r, s2)) / r; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 + r ^ 2 - sin2(r, s1) ^ 2 - r ^ 2) * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((cos2(r, s1) ^ 2 + cos2(r, s1) ^ 2 - r ^ 2) * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([((2 * cos2(r, s1) ^ 2 - r ^ 2) * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) - r ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2) - r ^ 2 * cos2(r, s2)) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - r ^ 2 * cos2(r, s2) / r ^ 2; sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); sin2(r, s1 - (s2 - s1))] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); sin2(r, s1 - s2 + s1)] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); sin2(r, 2 * s1 - s2)] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (sin2(r, 2 * s1) * cos2(r, s2) - cos2(r, 2 * s1) * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); ((sin2(r, s1) * cos2(r, s1) + cos2(r, s1) * sin2(r, s1)) / r * cos2(r, s2) - cos2(r, 2 * s1) * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); ((sin2(r, s1) * cos2(r, s1) + sin2(r, s1) * cos2(r, s1)) / r * cos2(r, s2) - cos2(r, 2 * s1) * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) / r * cos2(r, s2) - cos2(r, 2 * s1) * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) / r * cos2(r, s2) - (cos2(r, s1) * cos2(r, s1) - sin2(r, s1) * sin2(r, s1)) / r * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) / r * cos2(r, s2) - (cos2(r, s1) ^ 2 - sin2(r, s1) * sin2(r, s1)) / r * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) / r * cos2(r, s2) - (cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) / r * sin2(r, s2)) / r] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) - (cos2(r, s1) ^ 2 - sin2(r, s1) ^ 2) * sin2(r, s2)) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + (-cos2(r, s1) ^ 2 + sin2(r, s1) ^ 2) * sin2(r, s2)) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + (r ^ 2 - cos2(r, s1) ^ 2 + sin2(r, s1) ^ 2 - r ^ 2) * sin2(r, s2)) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + (sin2(r, s1) ^ 2 + sin2(r, s1) ^ 2 - r ^ 2) * sin2(r, s2)) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + (2 * sin2(r, s1) ^ 2 - r ^ 2) * sin2(r, s2)) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2) - r ^ 2 * sin2(r, s2)) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)) / r ^ 2 - r ^ 2 * sin2(r, s2) / r ^ 2] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2 - cos2(r, s2); (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)) / r ^ 2 - sin2(r, s2)] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([(2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2)) / r ^ 2; (2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)) / r ^ 2] - [cos2(r, s2); sin2(r, s2)] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2); 2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2 - [cos2(r, s2); sin2(r, s2)] + [cos2(r, s1 + (s2 - s1)); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2); 2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2 - [cos2(r, s2); sin2(r, s2)] + [cos2(r, s1 + s2 - s1); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2); 2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2 - [cos2(r, s2); sin2(r, s2)] + [cos2(r, s2); sin2(r, s1 + (s2 - s1))]) / 2;
    q = ([2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2); 2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2 - [cos2(r, s2); sin2(r, s2)] + [cos2(r, s2); sin2(r, s1 + s2 - s1)]) / 2;
    q = ([2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2); 2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2 - [cos2(r, s2); sin2(r, s2)] + [cos2(r, s2); sin2(r, s2)]) / 2;
    q = ([2 * cos2(r, s1) ^ 2 * cos2(r, s2) + 2 * sin2(r, s1) * cos2(r, s1) * sin2(r, s2); 2 * sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + 2 * sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2) / 2;
    q = 2 * ([cos2(r, s1) ^ 2 * cos2(r, s2) + sin2(r, s1) * cos2(r, s1) * sin2(r, s2); sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2) / 2;
    q = [cos2(r, s1) ^ 2 * cos2(r, s2) + sin2(r, s1) * cos2(r, s1) * sin2(r, s2); sin2(r, s1) * cos2(r, s1) * cos2(r, s2) + sin2(r, s1) ^ 2 * sin2(r, s2)] / r ^ 2;
    q = [cos2(r, s1) ^ 2 sin2(r, s1) * cos2(r, s1); sin2(r, s1) * cos2(r, s1) sin2(r, s1) ^ 2] * [cos2(r, s2); sin2(r, s2)] / r ^ 2;
    q = [cos2(r, s1) ^ 2 cos2(r, s1) * sin2(r, s1); sin2(r, s1) * cos2(r, s1) sin2(r, s1) ^ 2] * [cos2(r, s2); sin2(r, s2)] / r ^ 2;
    q = [cos2(r, s1); sin2(r, s1)] * [cos2(r, s1) sin2(r, s1)] * [cos2(r, s2); sin2(r, s2)] / r ^ 2;
    q = [cos2(r, s1); sin2(r, s1)] * [cos2(r, s1); sin2(r, s1)]' * [cos2(r, s2); sin2(r, s2)] / r ^ 2;
    q = pl(:, 1) * [cos2(r, s1); sin2(r, s1)]' * [cos2(r, s2); sin2(r, s2)] / r ^ 2;
    q = pl(:, 1) * pl(:, 1)' * [cos2(r, s2); sin2(r, s2)] / r ^ 2;
    q = pl(:, 1) * pl(:, 1)' * pl(:, end) / r ^ 2;
    q = pl(:, 1) * (pl(:, 1)' * pl(:, end) / r ^ 2);
    q = pl(:, 1) * (pl_1_dot_pl(end) / r ^ 2);
    q = pl(:, 1) * (pl_1_dot_pl(end) / (pl(:, 1)' * pl(:, 1)));
    %}
    q = pl(:, 1) * (pl_1_dot_pl(end) / pl_1_dot_pl(1));
    q_O = O + q;
end
function [pl_O, q_O] = drawcircularsector(ax, O = [0; 0], r = 1, s1 = 0, s2 = 1.0472)
    validateattributes(ax, {'double'}, {'scalar'});
    assert(isgraphics(ax, 'axes'));
    nextPlot = get(ax, 'NextPlot');
    cleanupObj = onCleanup(@() set(ax, 'NextPlot', nextPlot));
    set(ax, 'NextPlot', 'add');
    [pl_O, q_O] = circularsector(O, r, s1, s2);
    plot(ax, [O(1), pl_O(1, 1)], [O(2), pl_O(2, 1)]);
    plot(ax, [O(1), pl_O(1, end)], [O(2), pl_O(2, end)]);
    plot(ax, [q_O(1), pl_O(1, end)], [q_O(2), pl_O(2, end)]);
    plot(ax, pl_O(1, :), pl_O(2, :));
end
function pl_O = circle(O, r, m = 10)
    validateattributes(O, {'double'}, {'size', [2 1]});
    validateattributes(r, {'double'}, {'scalar', 'positive'});
    validateattributes(m, {'double'}, {'scalar', 'integer', 'nonnegative'});
    l = linspace(0, 4 * Q(r, m));
    pl_O = point(O, r, l);
end
function fillcircle(ax, O = [0; 0], r = 0.03, m = 10, edgeColor = [0 0 0], faceColor = [0 0 0])
    validateattributes(ax, {'double'}, {'scalar'});
    validateattributes(edgeColor, {'double'}, {'size', [1 3]});
    validateattributes(faceColor, {'double'}, {'size', [1 3]});
    assert(isgraphics(ax, 'axes'));
    nextPlot = get(ax, 'NextPlot');
    cleanupObj = onCleanup(@() set(ax, 'NextPlot', nextPlot));
    set(ax, 'NextPlot', 'add');
    pl_O = circle(O, r, m);
    pl_O_length = length(pl_O);
    for k = 1 : pl_O_length
        triangle = [O, pl_O(:, [k, mod(k, pl_O_length) + 1])];
        patch(ax, triangle(1, :), triangle(2, :), 'EdgeColor', edgeColor, 'FaceColor', faceColor);
    end
end
function [shaft, head] = arrow(p1, p2, headWidth, headLength)
    validateattributes(p1, {'double'}, {'size', [2 1]});
    validateattributes(p2, {'double'}, {'size', [2 1]});
    validateattributes(headWidth, {'double'}, {'scalar', 'positive'});
    validateattributes(headLength, {'double'}, {'scalar', 'positive'});
    assert(~isequal(p1, p2));
    dp = p2 - p1;
    dpnorm = norm(dp);
    assert(dpnorm > headLength);
    dpnormalized = dp / dpnorm;
    q1 = p1 + dpnormalized * (dpnorm - headLength);
    shaft = [p1, q1];
    q2 = perp(dpnormalized) * (headWidth / 2);
    head = [q1 + q2, q1 - q2, p2];
end
function drawarrow(ax, p1, p2, headWidth = 0.025, headLength = 0.075, shaftColor = [0 0 0], headEdgeColor = [0 0 0], headFaceColor = [0 0 0])
    validateattributes(ax, {'double'}, {'scalar'});
    validateattributes(shaftColor, {'double'}, {'size', [1 3]});
    validateattributes(headEdgeColor, {'double'}, {'size', [1 3]});
    validateattributes(headFaceColor, {'double'}, {'size', [1 3]});
    assert(isgraphics(ax, 'axes'));
    nextPlot = get(ax, 'NextPlot');
    cleanupObj = onCleanup(@() set(ax, 'NextPlot', nextPlot));
    set(ax, 'NextPlot', 'add');
    [shaft, head] = arrow(p1, p2, headWidth, headLength);
    plot(ax, shaft(1, :), shaft(2, :), 'Color', shaftColor);
    patch(ax, head(1, :), head(2, :), 'EdgeColor', headEdgeColor, 'FaceColor', headFaceColor);
end
function print2tex(f, fileName, figureWidth = 5, figureHeight = 4, figureMargin = 0.5)
    validateattributes(f, {'double'}, {'scalar'});
    validateattributes(fileName, {'char', 'string'}, {'nonempty'});
    validateattributes(figureWidth, {'double'}, {'scalar', 'positive'});
    validateattributes(figureHeight, {'double'}, {'scalar', 'positive'});
    validateattributes(figureMargin, {'double'}, {'scalar', 'nonnegative'});
    assert(isgraphics(f, 'figure'));
    assert(endsWith(fileName, '.tex', 'IgnoreCase', true));
    units = get(f, 'Units');
    position = get(f, 'Position');
    paperPositionMode = get(f, 'PaperPositionMode');
    cleanupObj = onCleanup(@() set(f, 'Units', units, 'Position', position, 'PaperPositionMode', paperPositionMode));
    ax = get(f, 'CurrentAxes');
    set(ax, 'Units', 'normalized');
    left = figureMargin / figureWidth;
    bottom = figureMargin / figureHeight;
    axesWidth = 1 - 2 * left;
    axesHeight = 1 - 2 * bottom;
    assert(axesWidth > 0);
    assert(axesHeight > 0);
    set(ax, 'Position', [left, bottom, axesWidth, axesHeight]);
    set(f, 'Units', 'Inches');
    position = get(f, 'Position');
    set(f, 'Position', [position(1), position(2), figureWidth, figureHeight]);
    set(f, 'PaperPositionMode', 'auto');
    print(f, fileName, '-depslatex');
end
