
function demean(data)

    if typeof(data)==Data
        y=data.data
    else
        y=data
    end

    return y .- mean(y)
end
