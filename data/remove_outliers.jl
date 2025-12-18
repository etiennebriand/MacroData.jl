"""
"""
function remove_outliers(data,m=3.,dif=false)

    x = data
    n = size(x,1)
    dataNew=Array{Any}(undef,n)

    if dif==true
        x = diff(data)
        n = size(x,1)
    end

    mu = mean(skipmissing(x))
    sd = std(skipmissing(x))

    ubound = mu + m * sd
    lbound = mu - m * sd


    if dif==false
        for i = 1:n
            if !ismissing(x[i]) && (x[i] > ubound || x[i] < lbound)
                dataNew[i] = missing
            else
                dataNew[i+1] = data[i+1]
            end
        end
    else
        dataNew[1]=data[1]
        for i = 1:n
            if !ismissing(x[i]) && (x[i] > ubound || x[i] < lbound)
                dataNew[i+1] = missing
            else
                dataNew[i+1] = data[i+1]
            end
        end
    end

    return x
end
