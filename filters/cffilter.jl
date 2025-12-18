"""
## SUMMARY
Applies the Christiano-Fitzgerald filter to separate time-series into additive
trend and cyclical components.

!!! note: the "trend" also contains high frequency components.

## ARGUMENTS
`pl`: lower frequency targeted
`pl`: higher frequency targeted
`undrift`(optional): removes a linear trend
"""
function cffilter(data;pl=6,pu=32,undrift=false)

	if typeof(data)==Data
        y=data.data
    else
        y=data
    end

    if pu <= pl
       println("(bpass): pu must be larger than pl")
    end
    if pl < 2
       println("(bpass): pl less than 2 , reset to 2")
       pl = 2
    end

    T=size(y,1)

    # Removes the drift from a time series using the
	# formula: drift = (X(T) - X(1)) / (T-1).
    j =[1:1:T;]
    if undrift
       drift = (y[T,1]-y[1,1])/(T-1)
       y_un = y-[(j.-1)*drift;]
    else
       y_un = y
    end

	# Create the ideal B's then construct the AA matrix
    b=2*pi/pl
    a=2*pi/pu
    bnot=(b-a)/pi
    bhat=bnot/2

    B=[(sin.(j*b)-sin.(j*a))./(j*pi);]
    B[2:T,1]=B[1:T-1,1]
    B[1,1]=bnot

    AA=zeros(2*T,2*T)

    for i=1:T
       AA[i,i:i+T-1] = B'
       AA[i:i+T-1,i] = B
    end
    AA = AA[1:T,1:T]

    AA[1,1]=bhat
    AA[T,T]=bhat

    for i=1:T-1
        AA[i+1,1] = AA[i,1]-B[i,1]
	    AA[T-i,T] = AA[i,1]-B[i,1]
    end

    # Filter data using AA matrix
    cyclical = AA*y_un

	trend= y-cyclical

    return cyclical,trend
end
