function [n,m,P,Rec,Pred,PredInd]=readingJSSP(insid)

file=['JSSP' num2str(insid) '.txt'];
txt = textread(file);

n = txt(1,1);
m = txt(1,2);

P = txt(2:1+n,1:m);
Rec = txt(2+n:end,1:m);

Pred = zeros(n*m,n*m);
PredInd = zeros(n*m,n*m);
for i = 1:n*m-n
    Pred(i,i+n)=1;
    j = i+n;
    while j<n*m
        PredInd(i,j)=1;
        j = j+n;
    end
end

if insid == 7
    P = P*60;
end

end