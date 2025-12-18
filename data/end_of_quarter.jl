"""
## SUMMARY
For monthly data, construct a quarterly time-series, observations take the
value of the last month from each quarter.
"""
function end_of_quarter(data::Data)

    #-------------------------- Initialize -------------------------------------
    x=data.dates
    n=size(x,1)
    itmp=findfirst(x->isapprox(mod(x, 0.25), 0.0; atol=1e-8),x.-floor.(x))
    #----------------------- Update to Quarterly -------------------------------
    datesQ=data.dates[itmp:3:end]
    dataQ=data.data[itmp:3:end]

    return Data(data.label,data.description,dataQ,"Quarterly",datesQ)
end
