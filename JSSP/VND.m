function [Sol,nsol] = VND(n,m,P,Rec,Pred,PredInd,Sol,nsol)

k=1;
while k<4
    if k==2
        [NewSol,nsol] = InsertUp_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if k==1
        [NewSol,nsol] = InsertDown_BI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if k==3
        [NewSol,nsol] = Interchange_FI(n,m,P,Rec,Pred,PredInd,Sol,nsol);
    end
    if Sol.Cmax > NewSol.Cmax
        Sol = NewSol;
        k=1;
    else
        k=k+1;
    end
end

end