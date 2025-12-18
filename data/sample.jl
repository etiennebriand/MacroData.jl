"""
## SUMMARY
Creates the largest matching sample from a vector of Data type.
"""
function match_sample(dataStructure::Vector{Data})

    n = size(dataStructure,1)

    lowerT = maximum([x.dates[1] for x in dataStructure])
    upperT = minimum([x.dates[end] for x in dataStructure])

    itmpL = [findfirst(==(lowerT), x.dates) for x in dataStructure]
    itmpU = [findfirst(==(upperT), x.dates) for x in dataStructure]

    dataSample=Array{Data}(undef,n)
    for i = 1:n
        label=dataStructure[i].label
        description=dataStructure[i].description
        data=dataStructure[i].data[itmpL[i]:itmpU[i]]
        frequency=dataStructure[i].frequency
        dates=dataStructure[i].dates[itmpL[i]:itmpU[i]]
        dataSample[i]=Data(label,description,data,frequency,dates)
    end

    return dataSample
end


"""
## SUMMARY
Creates the sample T0-T1 from a vector of Data type.
"""
function get_sample(dataStructure::Vector{Data},T0::Float64,T1::Float64)

    n = size(dataStructure,1)

    itmp0 = [findfirst(==(T0), x.dates) for x in dataStructure]
    itmp1 = [findfirst(==(T1), x.dates) for x in dataStructure]

    dataSample=Array{Data}(undef,n)
    for i = 1:n
        label=dataStructure[i].label
        description=dataStructure[i].description
        data=dataStructure[i].data[itmp0[i]:itmp1[i]]
        frequency=dataStructure[i].frequency
        dates=dataStructure[i].dates[itmp0[i]:itmp1[i]]
        dataSample[i]=Data(label,description,data,frequency,dates)
    end

    return dataSample
end
