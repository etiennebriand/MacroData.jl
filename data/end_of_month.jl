"""
##SUMMARY

"""
function end_of_month(data::Vector{Union{Missing,Float64}},dates::Vector{Date})

    X=dates2float(dates,"Daily")
    N = size(X,1)
    dataM=zeros(N)

    for i = 1:N
        x=X[i]
        ytmp=floor(x)
        mtmp=round((x-floor(x))*12)+1
        tmp=findall(x -> year(x) == ytmp && month(x) == mtmp, dates)
        #dataM[i]=data[tmp[end]]
        for j in reverse(eachindex(tmp))
            if data[tmp[j]] !== missing
                dataM[i] = data[tmp[j]]
                break
            end
        end
    end

    return dataM
end
