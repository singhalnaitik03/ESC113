function [T2_result, iterates] = newton_T2(p, T2_guess, tol, show_iter)
    
    T2 = T2_guess;
    max_iter = 100;
    T2vals = zeros(max_iter,1);
    M = p.m1 * p.cp1 / (p.m2 * p.cp2);
    for k = 1:max_iter
        
        denLMTD = log((p.T2prime - T2) / (p.T2prime - M*T2 - (1 - M)*p.T1));
        f = p.m1*p.cp1*(T2 - p.T1) - p.U*p.A*(1 - M)*(p.T1 - T2) / denLMTD;
        df = p.m1*p.cp1 + p.U*p.A*(1 - M) * (denLMTD + (1 - M)*(p.T1 - T2)*(p.T1 - p.T2prime) / ((p.T2prime - T2)*(p.T2prime - M*T2 - (1 - M)*p.T1))) / denLMTD^2;
        
        T2_new = T2 - f / df;
        T2vals(k) = T2_new;
        if show_iter
            fprintf("Iter #%d: T2 = %.15f\n", k, T2_new);
        end
        if abs(T2_new - T2) < tol
            break;
        end
        T2 = T2_new;
    end
    iterates = T2vals(1:k);
    T2_result = T2;
end