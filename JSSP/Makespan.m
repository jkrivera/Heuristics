function Sol = Makespan(n,m,P,Rec,Pred,Sol)

Ti    = zeros(1,n*m);
Tf    = zeros(1,n*m);
Tm    = zeros(m,1);

Sol.Cmax = 0;
E = 1:n;

act = 0;
while act < n*m
    act = act+1;
    i = Sol.S(act);
    if sum(i == E) == 0
        Sol.Cmax = Inf;
        break;
    end
    if sum(Pred(:,i)) == 0
        inicio = Tm(Rec(i));
        fin = inicio + P(i);
    else
        inicio = max(Tm(Rec(i)),Tf(i-n));
        fin = inicio + P(i);
    end
    
    Ti(i) = inicio;
    Tf(i) = fin;
    Tm(Rec(i)) = fin;
    pos = find(i==E);
    if i+n > n*m
        E(pos) = [];
        if fin > Sol.Cmax
            Sol.Cmax = fin;
        end
    else
        E(pos) = E(pos) + n;
    end
end

Sol.Ti = Ti;
Sol.Tf = Tf;
Sol.Tm = Tm;

end