function [T1prime, A] = calculate_initials(p)
    Q = p.m1 * p.cp1 * (p.T2 - p.T1); % kW
    T1prime = p.T2prime - Q / (p.m2 * p.cp2);
    deltaT1 = T1prime - p.T1;
    deltaT2 = p.T2prime - p.T2;
    lmtd = (deltaT2 - deltaT1) / log(deltaT2 / deltaT1);
    A = Q / (p.U * lmtd);
end
