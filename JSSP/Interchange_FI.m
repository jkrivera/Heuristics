function [NewSol,nsol] = Interchange_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol)

stop = false;
i = 0;
while i < n*m && stop == false
    i=i+1;
    j=i;
    while j < n*m && stop == false
        j=j+1;
        if PredInd(Sol.S(i),Sol.S(j))==0
            if Rec(Sol.S(i)) == Rec(Sol.S(j))
                cont = true;
                for k = i+1 : j-1
                    if PredInd(Sol.S(k),Sol.S(j))==1
                        cont = false;
                        break;
                    end
                end
                if cont == true
                    nsol = nsol + 1;
                    NewSol = Sol;
                    NewSol.S(j) = Sol.S(i);
                    NewSol.S(i) = Sol.S(j);
                    NewSol = Makespan(n,m,P,Rec,Pred,NewSol);
                    if NewSol.Cmax < Sol.Cmax
                        stop = true;
                    end
                end
            end
        else
            break
        end
    end
end

end