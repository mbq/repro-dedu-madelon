library(praznik)
data(MadelonD)

read.table('MADELON/madelon_train.data')->Xr
read.table('MADELON/madelon_train.labels')->Yr
read.table('MADELON/madelon_valid.data')->Xv
read.table('madelon_valid.labels')->Yv
names(MadelonD$X)->names(Xr)
names(MadelonD$X)->names(Xv)

rownames(Xr)<-sprintf("tr%d",1:nrow(Xr))
rownames(Xv)<-sprintf("va%d",1:nrow(Xv))
Xr$Y<-Yr[,1]
Xv$Y<-Yv[,1]
rbind(Xr,Xv)->X
X$Y<-factor(X$Y)

X[,-501]->Xz
Xz*1000->Xz
set.seed(1)
Xz+floor(runif(prod(dim(Xz)),0,1000))->Xz

list(X=X[,-501],Xdd=Xz,Y=X[,501])->Mad
for(e in 1:500) Mad$Xdd[,e]<-as.integer(Mad$Xdd[,e])

saveRDS(Mad,'DeduMadelon.RDS',compress="xz")
