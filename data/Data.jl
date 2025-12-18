"""
## SUMMARY
A structure that holds time-series data for one variable.
"""
Base.@kwdef mutable struct Data
    label = nothing
    description = nothing
    data = nothing
    frequency = nothing
    dates = nothing
end


"""
## SUMMARY
A structure that holds time-series data for multiple variable.
"""
Base.@kwdef mutable struct Dataset
    labels = nothing
    descriptions = nothing
    data = nothing
    frequency = nothing
    dates = nothing
end
