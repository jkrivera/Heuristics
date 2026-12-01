<<<<<<< HEAD
function [Sol,nsol] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,nn,nsol)

it = 0;
stop = false;
while stop == false
    stop = true;
    it = it+1;
    if nn==1
        [NewSol,nsol] = InsertUp_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if nn==2
        [NewSol,nsol] = InsertUp_BI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if nn==3
        [NewSol,nsol] = InsertDown_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if nn==4
        [NewSol,nsol] = InsertDown_BI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if nn==5
        [NewSol,nsol] = Interchange_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if nn==6
        [NewSol,nsol] = Interchange_BI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if Sol.Cmax > NewSol.Cmax
        Sol = NewSol;
        stop = false;
    end
=======
function [Sol,it] = LocalSearch(n,m,P,Rec,Sol)

it = 0;
stop = 0;

while stop == 0
    it=it+1;
    stop = 1;

    for i = 1:n*m
        for j = i+1:n*m
            Vec = Interchange(n,m,P,Rec,Sol,i,j);
            if Vec.Cmax < Sol.Cmax
                Sol = Vec;
                stop = 0;
                break;
            end
        end
        if stop==0
            break;
        end
    end

>>>>>>> c0542e4714fb1a0dadbf4e40b9118dceb60bf278
end

end