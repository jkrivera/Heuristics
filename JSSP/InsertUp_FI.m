function [NewSol,nsol] = InsertUp_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol)

stop = false;
i = 0;
while i < n*m && stop == false && nsol < 1000000
    i=i+1;
    j=i;
    while j < n*m && stop == false && nsol < 1000000
        j=j+1;
        if PredInd(Sol.S(i),Sol.S(j))==0
            if Rec(Sol.S(i)) == Rec(Sol.S(j))
                nsol = nsol + 1 ;
                NewSol.S = [Sol.S(1:i-1) Sol.S(i+1:j) Sol.S(i) Sol.S(j+1:end)];
                NewSol = Makespan(n,m,P,Rec,Pred,NewSol);
                if NewSol.Cmax < Sol.Cmax
                    stop = true;
                end
            end
        else
            break
        end
    end
end

end