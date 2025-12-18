#TODO: compare w/ matlab ...
# Interpolate somwhow missing values ...


using Statistics, Interpolations, DSP

X=[1 2 3 4 missing 4 5 9 10]'
x=X

function removeMissing(X,options::NamedTuple)

    T, N = size(X)
    k = 2 #options.winsize
    indMissing = ismissing.(X)

    function moving_average(x)
        w = ones(2k+1) / (2k+1)
        padded = vcat(fill(x[1], k), x, fill(x[end], k))
        return filt(w, 1, padded)[2k+1:end]
    end

    function nanmedian(x)
        return median(skipmissing(x))
    end

    function spline_fill(x)
        isMissingx = ismissing.(x)
        t = collect(1:length(x))
        t_known = t[.!isMissingx]
        x_known = x[.!isMissingx]
        itp = CubicSplineInterpolation(t_known, x_known, extrapolation_bc=Line())
        x[t[isnanx]] .= itp(t[isnanx])
        return x
    end

    if options.method == 1
        for i in 1:N
            x = X[:, i]
            x[indNaN[:, i]] .= nanmedian(x)
            x_MA = moving_average(x)
            x[indNaN[:, i]] .= x_MA[indNaN[:, i]]
            X[:, i] = x
        end

    elseif options.method == 2
        rem1 = sum(indNaN, dims=2) .> N * 0.8
        nanLead = cumsum(rem1) .== collect(1:T)
        nanEnd = reverse(cumsum(reverse(rem1)) .== collect(1:T))
        nanLE = nanLead .| nanEnd
        X = X[.!vec(nanLE), :]
        indNaN = isnan.(X)
        T = size(X, 1)
        for i in 1:N
            x = X[:, i]
            isnanx = isnan.(x)
            t1 = findfirst(!isnanx)
            t2 = findlast(!isnanx)
            x[t1:t2] .= spline_fill(x[t1:t2])
            isnanx = isnan.(x)
            x[isnanx] .= nanmedian(x)
            x_MA = moving_average(x)
            x[isnanx] .= x_MA[isnanx]
            X[:, i] = x
        end

    elseif options.method == 3
        rem1 = any(indNaN, dims=2)
        nanLead = cumsum(rem1) .== collect(1:T)
        nanEnd = reverse(cumsum(reverse(rem1)) .== collect(1:T))
        nanLE = nanLead .| nanEnd
        X = X[.!vec(nanLE), :]
        indNaN = isnan.(X)

    elseif options.method == 4
        rem1 = sum(indNaN, dims=2) .== N
        nanLead = cumsum(rem1) .== collect(1:T)
        nanEnd = reverse(cumsum(reverse(rem1)) .== collect(1:T))
        nanLE = nanLead .| nanEnd
        X = X[.!vec(nanLE), :]
        indNaN = isnan.(X)
        T = size(X, 1)
        for i in 1:N
            x = X[:, i]
            isnanx = isnan.(x)
            t1 = findfirst(!isnanx)
            t2 = findlast(!isnanx)
            x[t1:t2] .= spline_fill(x[t1:t2])
            isnanx = isnan.(x)
            x[isnanx] .= nanmedian(x)
            x_MA = moving_average(x)
            x[isnanx] .= x_MA[isnanx]
            X[:, i] = x
        end

    elseif options.method == 5
        for i in 1:N
            x = X[:, i]
            isnanx = isnan.(x)
            t1 = findfirst(!isnanx)
            t2 = findlast(!isnanx)
            x[t1:t2] .= spline_fill(x[t1:t2])
            isnanx = isnan.(x)
            x[isnanx] .= nanmedian(x)
            x_MA = moving_average(x)
            x[isnanx] .= x_MA[isnanx]
            X[:, i] = x
        end
    end

    return X, indNaN
end
