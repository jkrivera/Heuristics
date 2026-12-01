function [BestSol,nsol] = InsertDown_BI(n,m,P,Rec,Pred,PredInd,Sol,nsol)

BestSol.Cmax = Inf;
i = 0;
while i < n*m
    i=i+1;
    j=i;
    while j > 1
        j=j-1;
        if PredInd(Sol.S(j),Sol.S(i))==0
            if Rec(Sol.S(i)) == Rec(Sol.S(j))
                nsol = nsol + 1;
                NewSol = Sol;
                NewSol.S = [Sol.S(1:j-1) Sol.S(i) Sol.S(j:i-1) Sol.S(i+1:end)];
                NewSol = Makespan(n,m,P,Rec,Pred,NewSol);
                Sol = Makespan(n,m,P,Rec,Pred,Sol);
                if NewSol.Cmax < BestSol.Cmax
                    BestSol = NewSol;
                end
            end
        else
            break
        end
    end
end
end