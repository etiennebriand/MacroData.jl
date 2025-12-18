
""" Arguments
- `y::AbstractVector` : data to be filtered
- `h::Integer` : Time horizon that we are likely to predict incorrectly.
                 Original paper recommends 2 for annual data, 8 for quarterly data,
                 24 for monthly data.
- `p::Integer` : Number of lags in regression. Should be greater than `h`
Note: For seasonal data, it's desirable for `p` and `h` to be integer multiples
      of the number of obsevations in a year.
      e.g. For quarterly data, `h = 8` and `p = 4` are recommended.
##### Returns
- `y_cycle::Vector` : cyclical component
- `y_trend::Vector` : trend component
"""
function hfilter(y;h=8,p=4)

    #y = Vector(y)
    T = length(y)
    cyclical = fill(NaN, T)

    # construct X matrix of lags
    X = ones(T-p-h+1)
    for j = 1:p
        X = hcat(X, y[p-j+1:T-h-j+1])
    end

    # do OLS regression
    b = (X'*X)\(X'*y[p+h:T])
    cyclical[p+h:T] .= y[p+h:T] - X*b
    trend = vcat(fill(NaN, p+h-1), X*b)

    cyclical=replace(cyclical, NaN => missing)
    trend=replace(trend, NaN => missing)

    return cyclical,trend
end

"""
This function applies "Hamilton filter" to `<:AbstractVector`
under random walk assumption.

http://econweb.ucsd.edu/~jhamilto/hp.pdf

##### Arguments
- `y::AbstractVector` : data to be filtered
- `h::Integer` : Time horizon that we are likely to predict incorrectly.
                 Original paper recommends 2 for annual data, 8 for quarterly data,
                 24 for monthly data.
Note: For seasonal data, it's desirable for `h` to be an integer multiple
      of the number of obsevations in a year.
      e.g. For quarterly data, `h = 8` is recommended.
##### Returns
- `y_cycle::Vector` : cyclical component
- `y_trend::Vector` : trend component
"""
function hfilter(y,h)
    #y = Vector(y)
    T = length(y)
    cyclical = fill(NaN, T)
    cyclical[h+1:T] = y[h+1:T] - y[1:T-h]
    trend = y - cyclical

    cyclical=replace(cyclical, NaN => missing)
    trend=replace(trend, NaN => missing)

    return cyclical,trend
end
