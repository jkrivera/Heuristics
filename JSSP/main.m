%clear
clc
format 'bank';

<<<<<<< HEAD
Suma = zeros(1,10);
Gap = zeros(1,10);
TimeLimit = [2	2	2	2	75	75	75	75	75	75	150	150	300	300	1800 1800];
R = [];

for ins = 1:16
    [n,m,P,Rec,Pred,PredInd] = readingJSSP(ins);
    
    LB = max(sum(P'));

    tic
    
    [Sol] = Constructive(n,m,P,Rec,Pred);
    Sol1 = Sol;
    nsol1 = 1;
    Suma(1)=Suma(1)+Sol1.Cmax;
    Gap(1) = Gap(1) + (Sol1.Cmax-LB)/LB;
%     [ins 1 LB nsol1 Sol1.Cmax (Sol1.Cmax-LB)/LB*100 toc]
    
%     [Sol2,nsol2] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,1,nsol1);
%     Suma(2)=Suma(2)+Sol2.Cmax;
%     Gap(2) = Gap(2) + (Sol2.Cmax-LB)/LB;
%     R = [R;[ins 2 nsol2 Sol2.Cmax toc]]
    
%     [Sol3,nsol3] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,2,nsol1);
%     Suma(3)=Suma(3)+Sol3.Cmax;
%     Gap(3) = Gap(3) + (Sol3.Cmax-LB)/LB;
%     R = [R;[ins 3 nsol3 Sol3.Cmax (Sol3.Cmax-LB)/LB*100 toc]]
% 
%     [Sol4,nsol4] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,3,nsol1);
%     Suma(4)=Suma(4)+Sol4.Cmax;
%     Gap(4) = Gap(4) + (Sol4.Cmax-LB)/LB;
%     R = [R;[ins 4 nsol4 Sol4.Cmax toc]]
%     
%     [Sol5,nsol5] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,4,nsol1);
%     Suma(5)=Suma(5)+Sol5.Cmax;
%     Gap(5) = Gap(5) + (Sol5.Cmax-LB)/LB;
%     R = [R;[ins 5 nsol5 Sol5.Cmax toc]]
%     
%     [Sol6,nsol6] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,5,nsol1);
%     Suma(6)=Suma(6)+Sol6.Cmax;
%     Gap(6) = Gap(6) + (Sol6.Cmax-LB)/LB;
%     R = [R;[ins 6 nsol6 Sol6.Cmax toc]]
% 
%     [Sol7,nsol7] = LocalSearch(n,m,P,Rec,Pred,PredInd,Sol,6,nsol1);
%     Suma(7)=Suma(7)+Sol7.Cmax;
%     Gap(7) = Gap(7) + (Sol7.Cmax-LB)/LB;
%     R = [R;[ins 7 nsol7 Sol7.Cmax toc]]
% 
%     [Sol8,nsol8] = VND(n,m,P,Rec,Pred,PredInd,Sol,nsol1);
%     Suma(8)=Suma(8)+Sol8.Cmax;
%     Gap(8) = Gap(8) + (Sol8.Cmax-LB)/LB;
%     R = [R;[ins 8 nsol8 Sol8.Cmax toc]]

%     [Sol9,nsol9,it] = ILS(n,m,P,Rec,Pred,PredInd,Sol,nsol1,TimeLimit(ins));
%     Suma(9)=Suma(9)+Sol9.Cmax;
%     Gap(9) = Gap(9) + (Sol9.Cmax-LB)/LB;
%     R = [R;[ins 9 nsol9 Sol9.Cmax toc it]]

    [Sol10,nsol10,it] = SA(n,m,P,Rec,Pred,PredInd,Sol,nsol1,TimeLimit(ins));
    Suma(10)=Suma(10)+Sol10.Cmax;
    Gap(10) = Gap(10) + (Sol10.Cmax-LB)/LB;
    R = [R;[ins 10 nsol10 Sol10.Cmax toc it]]
=======
RC = [];
RI = [];

for ins = 0:16
    [n,m,P,Rec] = readingJSSP(ins);
    
    tic
    [Sol] = Constructive(n,m,P,Rec);
    t0 = toc;

    [Imp,it] = LocalSearch(n,m,P,Rec,Sol);
    RI = [RI;ins Sol.Cmax t0 Imp.Cmax (Sol.Cmax-Imp.Cmax)/Sol.Cmax*100 it toc]
>>>>>>> c0542e4714fb1a0dadbf4e40b9118dceb60bf278
end