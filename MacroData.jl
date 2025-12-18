#module MacroData

    #---------------------------------------------------------------------------
    # Load dependencies
    #---------------------------------------------------------------------------
    using FredData
    using XLSX
    using CSV
    using MAT
    using JLD2
    using Dates
    using Printf
    using StatsBase
    using Dierckx   #for CubicSplines
    using DataFrames
    using Plots
    pyplot()
    #---------------------------------------------------------------------------

    #---------------------------------------------------------------------------
    # User's Fred key
    #---------------------------------------------------------------------------
    global fkey = Fred("60a08a2578e62768c9f7e22d5087b903")
    #---------------------------------------------------------------------------

    #---------------------------------------------------------------------------
    # Load scripts
    #---------------------------------------------------------------------------
        ## Data handling functions
        include("data/Data.jl")
        include("data/load_fred_data.jl");
        include("data/end_of_quarter.jl");
        include("data/quarterly_mean.jl");  #TODO: check
        include("data/quarterly_sum.jl");   #TODO: check
        include("data/end_of_month.jl");
        include("data/sample.jl");
        include("data/remove_outliers.jl");
        include("data/remove_missings.jl");
        include("data/dates2float.jl");
        include("data/sample.jl");
        #include("data/float2dates.jl"); #FIXME
        #TODO: splines, interpolation, etc.

        ## Filters
        include("filters/demean.jl")
        include("filters/linear_detrend.jl")
        include("filters/quadratic_detrend.jl")
        include("filters/cffilter.jl")
        include("filters/bkfilter.jl")
        include("filters/hfilter.jl")
        include("filters/hpfilter.jl")
        #---------------------------------------------------------------------------

    #---------------------------------------------------------------------------
    # Export functions
    #---------------------------------------------------------------------------
    #export name_of_the_function
    #...

#end
