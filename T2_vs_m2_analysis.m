function T2_vs_m2_analysis(p)
    m2_vals = logspace(-0.5, 3, 100);
    T2_vals = zeros(size(m2_vals));
    for i = 1:length(m2_vals)
        p.m2 = m2_vals(i);
        [T2_vals(i), ~] = newton_T2(p, 50, 1e-10, false);
    end

    figure;
    semilogx(m2_vals, T2_vals, 'b-o', 'LineWidth', 1.5);
    xlabel('Cooling Fluid Flow Rate (kg/s)');
    ylabel('Outlet Temperature T2 (°C)');
    title('T2 vs Cooling Flow Rate');
    grid on;
end