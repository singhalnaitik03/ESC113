function quadratic_convergence(x_star,iterates)
    errors = abs(iterates - x_star);
    log_e_k   = log(errors(1:end-2));
    log_e_k1  = log(errors(2:end-1));
    
    figure;
    plot(log_e_k, log_e_k1, '-o', 'LineWidth', 2);
    xlabel('log(e_k)');
    ylabel('log(e_{k+1})');
    title('Order of Convergence Plot (log-log of successive errors)');
    grid on;
    
    % calculating slope between successive points on graph
    slopes = diff(log_e_k1) ./ diff(log_e_k);
    for i = 1:length(slopes)
        x_mid = (log_e_k(i) + log_e_k(i+1)) / 2;
        y_mid = (log_e_k1(i) + log_e_k1(i+1)) / 2;
        slope = sprintf('%.2f', slopes(i));
        text(x_mid, y_mid, ['\leftarrow slope = ', slope], 'FontSize', 10);
    end
end
