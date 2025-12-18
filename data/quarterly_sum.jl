"""
## SUMMARY

!! notes
Careful that all quarters are complete.
"""
function quarterly_sum(data::Data)
    #-------------------------- Initialize -------------------------------------
    x=data.dates
    n=size(x,1)
    c=1/12
    itmp1=findfirst(x->isapprox(mod(x, 0.25), 0.0; atol=1e-4),x.-floor.(x)) #Start of Q
    itmp2=findlast(x->isapprox(mod(x+c,0.25),0.0; atol=1e-4),x.-floor.(x))  #End of Q
    #itmp2=findall(x->isapprox(mod(x, 0.25), 0.0; atol=1e-8),x.-floor.(x))
    #----------------------- Update to Quarterly -------------------------------
    if itmp1==1 && (itmp2-2)==n
        datesQ=data.dates[itmp1:3:itmp2]
        dataQ=[sum(data.data[i:i+2]) for i in 1:3:length(data.data)]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    elseif itmp1==1 && (itmp2-2)!=n
        datesQ=[data.dates[itmp1:3:itmp2];data.dates[itmp2]+0.25]
        dataQ=[[sum(data.data[i:i+2]) for i in 1:3:length(data.dates[itmp1:itmp2])];
                sum(data.data[itmp2+1:end])]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    elseif itmp1!=1 && (itmp2+2)==n
        datesQ=[data.dates[itmp2]-0.25;data.dates[itmp1:3:itmp2]]
        dataQ=[ sum(data.data[1:itmp1-1]);
                [sum(data.data[i:i+2]) for i in itmp1:3:length(data.dates[itmp1:itmp2])+2]]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    else
        datesQ=[data.dates[itmp1]-0.25;data.dates[itmp1:3:itmp2];data.dates[itmp2]+0.25]
        dataQ=[ sum(data.data[1:itmp1-1]);
               [sum(data.data[i:i+2]) for i in itmp1:3:length(data.dates[itmp1:itmp2])];
                sum(data.data[itmp2+1:end])]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    end
    #---------------------------------------------------------------------------
end

#OLD
#=
function quarterly_sum(data::Data)
    #-------------------------- Initialize -------------------------------------
    x=data.dates
    n=size(x,1)
    itmp1=findfirst(x->isapprox(mod(x, 0.25), 0.0; atol=1e-8),x.-floor.(x))
    itmp2=findlast(x->isapprox(mod(x, 0.25), 0.0; atol=1e-8),x.-floor.(x))
    #----------------------- Update to Quarterly -------------------------------
    if itmp1==1 && (itmp2+2)==n
        datesQ=data.dates[itmp1:3:itmp2]
        dataQ=[sum(data.data[i:i+2]) for i in 1:3:length(data.data)]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    elseif itmp1==1 && (itmp2+2)!=n
        datesQ=[data.dates[itmp1:3:itmp2];data.dates[itmp2]+0.25]
        dataQ=[[sum(data.data[i:i+2]) for i in 1:3:length(data.dates[itmp1:itmp2])+2];
                   sum(data.data[itmp2+3:end])]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    elseif itmp1!=1 && (itmp2+2)==n
        datesQ=[data.dates[itmp1]-0.25;data.dates[itmp1:3:itmp2]]
        dataQ=[ sum(data.data[1:itmp1-1]);
            [sum(data.data[i:i+2]) for i in itmp1:3:length(data.dates[itmp1:itmp2])+2]]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    else
        datesQ=[data.dates[itmp1]-0.25;data.dates[itmp1:3:itmp2];data.dates[itmp2]+0.25]
        dataQ=[sum(data.data[1:itmp1-1]);
               [sum(data.data[i:i+2]) for i in itmp1:3:length(data.dates[itmp1:itmp2])+2];
               sum(data.data[itmp2+3:end])]
        return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
    end
    #---------------------------------------------------------------------------
end
=#
