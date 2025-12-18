"""
## SUMMARY
Loads the most recent vintage for the variables in vector dataList form the
FRED database.

## ARGUMENTS
-`dataList`: a vector of strings with the FRED names of the time-series to
             to load.

## OPTIONAL ARGUMENTS
-`daily`: boolean, when set to false transform daily time-series to monthly
          frequency by taking the end of the month value.
"""
function load_fred_data(dataList::Vector{String};daily=false)

    #-------------------------- Initialize -------------------------------------
    n = size(dataList,1) #number of time-series
    dataStructure= Array{Data}(undef,n)
    #------------------------ Load Raw Data ------------------------------------
    for i = 1:n
        try
            tmp=get_data(fkey,dataList[i])
            label=dataList[i]
            description=tmp.title
            frequency=tmp.freq
            data=tmp.data.value

            if any(isnan,data)
               data=replace(tmp.data.value,NaN=>missing)
            end

            if frequency == "Daily" && !daily
                data=end_of_month(data,tmp.data.date)
                frequency = "Monthly"
            end

            dates=dates2float(tmp.data.date,tmp.freq)

            dataStructure[i]=Data(label,description,data,frequency,dates)

        catch e
            @printf("Warning: '%s' is not in the FRED database.\n", dataList[i])
        end
    end
    #---------------------------------------------------------------------------

    return dataStructure
end
