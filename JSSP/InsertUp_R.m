function [NewSol,nsol] = InsertUp_R(n,m,P,Rec,Pred,PredInd,Sol,nsol)

NewSol = Sol;

it = 0;
while it < 1
    i = randi(n*m);
    j = randi(n*m);
    while j == i
        i = randi(n*m);
        j = randi(n*m);
    end
    if i>j
        a=i;
        i=j;
        j=a;
    end
    ok = 1;
    okr = 0;
    for k = i+1 : j
        if PredInd(NewSol.S(i),NewSol.S(k)) == 1
            ok = 0;
            break
        end
        if Rec(NewSol.S(i)) == Rec(NewSol.S(k))
            okr = 1;
        end
    end
    if ok == 1 && okr == 1
        it = it+1;
        NewSol.S = [NewSol.S(1:i-1) NewSol.S(i+1:j) NewSol.S(i) NewSol.S(j+1:end)];
    end
end

NewSol = Makespan(n,m,P,Rec,Pred,NewSol);
nsol = nsol + 1;

end