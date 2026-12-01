function Sol = Constructive(n,m,P,Rec,Pred)

<<<<<<< HEAD
Ti    = zeros(1,n*m);
Tf    = zeros(1,n*m);
Tm    = zeros(m,1);

Sol.Cmax = 0;
Sol.S = zeros(1,n*m);
E = 1:n;

act = 0;
while act < n*m
    act = act+1;
    sel.job = 0;
    sel.inicio = Inf;
    sel.fin = Inf;
    sel.pos = 0;
    pos = 0;
    for i = E
        pos = pos + 1;
        if sum(Pred(:,i)) == 0
            inicio = Tm(Rec(i));
            fin = inicio + P(i);
        else
            inicio = max(Tm(Rec(i)),Tf(i-n));
            fin = inicio + P(i);
        end
        if fin <= sel.fin
            sel.job = i;
            sel.inicio = inicio;
            sel.fin = fin;
            sel.pos = pos;
        end
    end
    Sol.S(act) = sel.job;
    Ti(sel.job) = sel.inicio;
    Tf(sel.job) = sel.fin;
    Tm(Rec(sel.job)) = sel.fin;
    if sel.job+n > n*m
        E(sel.pos) = [];
        if sel.fin > Sol.Cmax
            Sol.Cmax = sel.fin;
        end
    else
        E(sel.pos) = E(sel.pos) + n;
    end
=======
proc  = ones(1,n);
maq   = ones(1,m);

Sol.Seq  = zeros(m,n);
Sol.Pr   = zeros(n,m);
Sol.MaqS = zeros(m,n);
Sol.MaqF = zeros(m,n);
Sol.Cmax = 0;

act = 0;
while act < n*m
    finish = 0;
    sel.job = 0;
    sel.start = Inf;
    sel.finish = Inf;
    sel.maq = 0;
    i=0;
    while i < n
        i = i+1;
        if proc(i) <= m
            if proc(i) == 1
                start = max(Sol.MaqF(Rec(i,proc(i)),:));
                finish = start + P(i,proc(i));
            else
                start = max(Sol.finish(i,proc(i)-1),max(Sol.MaqF(Rec(i,proc(i)),:)));
                finish = start + P(i,proc(i));
            end
            if finish <= sel.finish
                sel.job = i;
                sel.finish = finish;
                sel.start = start;
                sel.maq = Rec(i,proc(i));
            end
        end
    end
    act = act+1;
    Sol.Seq(sel.maq,maq(sel.maq)) = sel.job;
    Sol.Pr(sel.job,proc(sel.job)) = act;
    Sol.start(sel.job,proc(sel.job)) = sel.start;
    Sol.finish(sel.job,proc(sel.job)) = sel.finish;
    Sol.MaqS(sel.maq,maq(sel.maq)) = sel.start;
    Sol.MaqF(sel.maq,maq(sel.maq)) = sel.finish;
    proc(sel.job) = proc(sel.job)+1;
    maq(sel.maq) = maq(sel.maq)+1;

    if proc(sel.job) == m+1
        if sel.finish > Sol.Cmax
            Sol.Cmax = sel.finish;
        end
    end

end

for i = 1:n*m
    Sol.id(Sol.Pr(i))=i;
>>>>>>> c0542e4714fb1a0dadbf4e40b9118dceb60bf278
end

Sol.Ti = Ti;
Sol.Tf = Tf;
Sol.Tm = Tm;

end