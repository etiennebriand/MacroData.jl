"""
## SUMMARY
Transform a Dates type into a Float64 type. The convention is to assign
a number that reflects the beginning of the period associated with the
measurment. For example: (i) 1960.75 at the quarterly frequency stands for Q4
of the year 1960.

## ARGUMENTS
`dates`: a vector of dates in Date type.
`frequency`: a string specifying the frequency at which the data is measured.

## OUTPUT
`T`: a vector of Float64 representing the original vector dates.
"""
function dates2float(dates::Vector{Date},frequency::String)

    if frequency == "Quarterly"

        yBegin = Dates.year(dates[1])
        mBegin = Dates.month.(dates[1])
        yEnd = Dates.year(dates[end])
        mEnd = Dates.month.(dates[end])

        Q0=yBegin+month2quarter(mBegin)
        Q1=yEnd+month2quarter(mEnd)

        return T=[Q0:0.25:Q1;]

    elseif frequency == "Monthly"

        yBegin = Dates.year(dates[1])
        mBegin = Dates.month.(dates[1])
        yEnd = Dates.year(dates[end])
        mEnd = Dates.month.(dates[end])

        M0=yBegin+(mBegin-1)/12
        M1=yEnd+(mEnd-1)/12

        return T=[M0:1/12:M1;]

    elseif occursin("Daily", frequency)
           #frequency == "Daily

        return T = [ year(d) + (dayofyear(d) - 1) / (isleapyear(d) ? 366 : 365) for d in dates]

    end

end

"""
## SUMMARY
An auxiliary function that finds the corresponding quarter for a given month.
"""
function month2quarter(m)

    if m == 1
        q = 0.0
    elseif m == 4.
        q = 0.25
    elseif m == 7
        q = 0.5
    else
        q = 0.75
    end

    return q
end
