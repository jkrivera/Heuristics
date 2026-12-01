function [BestSol,nsol] = InsertUp_BI(n,m,P,Rec,Pred,PredInd,Sol,nsol)

BestSol.Cmax = Inf;
i = 0;
while i < n*m
    i=i+1;
    j=i;
    while j < n*m
        j=j+1;
        if PredInd(Sol.S(i),Sol.S(j))==0
            if Rec(Sol.S(i)) == Rec(Sol.S(j))
                nsol = nsol + 1;
                NewSol.S = [Sol.S(1:i-1) Sol.S(i+1:j) Sol.S(i) Sol.S(j+1:end)];
                NewSol = Makespan(n,m,P,Rec,Pred,NewSol);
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