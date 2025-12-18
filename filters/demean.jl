function demean(y)

    if typeof(data)==Data
        y=data.data
    else
        y=data
    end

    return y .- mean(y)
end
