"""
## SUMMARY
Applies the Baxter-King filter to separate time-series into additive
trend and cyclical components.

some recomended values:
--------------------------------------------------------
Frequency	    Lead/lag	Lower limit	    Upper limit
Annual	        3	        2	            8
Semi-annual	    6	        3	            16
Quarterly	    12	        6	            32
Monthly	        36	        8	            96
Weekly	        156	        78	            416

!!! note: the "trend" also contains high frequency components.

## ARGUMENTS
`pl`: lower limit
`pu`: upper limmit
`L`: lead/lag
"""
function bkfilter(data;pl=6,pu=32,L=12)

    if typeof(data)==Data
        y=data.data
    else
        y=data
    end

    pl<2.0 ? error("Lower cut-off cannot be smaller than 2!") : nothing
    pl>=pu ? error("Lower cut-off cannot be bigger than upper cut-off!") : nothing

    T = length(y)

    wL = 2.0*pi/pl
    wU = 2.0*pi/pu
    b0 = (wL - wU)/pi
    b  = zeros(L)

    @inbounds for j in 1:L
        b[j] = (sin(wL*j) - sin(wU*j))/(j*pi)
    end

    meanB = (b0 + 2.0*sum(b))/(2*L + 1)

    b0 -= meanB
    b .-= meanB
    B = [reverse(b); b0; b]

    # will be losing L observation from start and end
    cyclical =  Array{Any}(undef,T)
    cyclical[1:L]     .= missing
    cyclical[T+1-L:T] .= missing

    @inbounds for t in (L + 1):(T - L)
        cyclical[t]  = dot(B,y[t-L:t+L])
    end

    trend= y-cyclical

    return cyclical,trend
end
