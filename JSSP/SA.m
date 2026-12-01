function [Best,nsol,it] = SA(n,m,P,Rec,Pred,PredInd,Sol,nsol,Tmax)

To = 100;
Tf = 0.1;
rho = 0.9;
Lo = 100;

tic

[Sol,nsol] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,3,nsol);

Best = Sol;

it=0;
while toc < Tmax
    it = it + 1;
    T = To;
    L = Lo;
    while T > Tf && toc < Tmax
        for l = 1:L
            [NewSol,nsol] = InsertUp_R(n,m,P,Rec,Pred,PredInd,Sol,nsol);
            if NewSol.Cmax <= Sol.Cmax
                Sol = NewSol;
                if Sol.Cmax < Best.Cmax
                    Best = Sol;
                end
            else
                r = rand();
                if r < exp(-(NewSol.Cmax-Sol.Cmax)/T)
                    Sol = NewSol;
                end
            end
            if toc < Tmax
                break
            end
        end
        T = T*rho;
        L = L * 1.1;
    end
end
end