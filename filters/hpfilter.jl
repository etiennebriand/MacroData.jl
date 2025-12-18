"""
## SUMMARY
Applies the Hodrick-Prescott filter to separate a time series into additive
trend and cyclical components.
!!! note: default smoothing parameter is set to 1600 (for quarterly ts)
"""
function hpfilter(data;w=1600)

    if typeof(data)==Data
        y=data.data
    else
        y=data
    end

    t=size(y,1)
    a=6*w+1
    b=-4*w
    c=w
    d=[c b a;]
    d=ones(t,1)*d
    m=diagm(d[:,3])+diagm(1 => d[1:t-1, 2])+diagm(-1 => d[1:t-1, 2])
    m=m+diagm(2 => d[1:t-2,1])+diagm(-2 => d[1:t-2,1])
    m[1,1]=1+w;       m[1,2]=-2*w
    m[2,1]=-2*w;      m[2,2]=5*w+1
    m[t-1,t-1]=5*w+1; m[t-1,t]=-2*w
    m[t,t-1]=-2*w;    m[t,t]=1+w

    trend=inv(m)*y;

    cyclical = y-trend

    return cyclical,trend
end
