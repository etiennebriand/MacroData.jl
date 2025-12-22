#---------------------------------------------------------------------------
# Mnemonics for the Time-Series
#---------------------------------------------------------------------------
dataList=[ "A939RX0Q048SBEA"    #RGDP per capita, Chained 2017$, SAAR, Q
           "DNDGRE1Q156NBEA"    #CND share of GDP, Percent, NSA, Q
           "DSERRE1Q156NBEA"    #CS share of GDP, Percent, NSA, Q
           "DDURRE1Q156NBEA"    #CD share of GDP, Percent, NSA, Q
           "A006RE1Q156NBEA"    #GPDI share of GDP, Percent, NSA, Q
           "PRS85006023"        #Avg weekly hours, Index, SA, Q
           "COMPRNFB"           #Real hourly compensation, Index, SA, Q
           "GDPDEF"             #GDP price deflator, Index, SA, Q
           "FEDFUNDS"           #FFR, Percent, NSA, M
           "CNP16OV"            #Pop, level, Thousands, NSA, M
           "CE16OV"             #Emp. level, Thousands, SA, M
          ]
#---------------------------------------------------------------------------
# Load raw data
#---------------------------------------------------------------------------
dataStructure=load_fred_data(dataList)
#---------------------------------------------------------------------------
# Transform monthly data to quarterly frequency
#---------------------------------------------------------------------------
dataStructure[9]=quarterly_mean(dataStructure[9])   #Ave Fed funds
dataStructure[10]=end_of_quarter(dataStructure[10]) #EoP population
dataStructure[11]=end_of_quarter(dataStructure[11]) #EoP employment
#---------------------------------------------------------------------------
# Desired sample
#---------------------------------------------------------------------------
T0=1960.0;T1=2019.75
T0=1966.0;T1=2018.75 #SW sample
dataStructure=match_sample(dataStructure)
Tmin=minimum([dataStructure[i].dates[1] for i=1:length(dataStructure)])
Tmax=maximum([dataStructure[i].dates[end] for i=1:length(dataStructure)])
if Tmin-.25>T0
    T0=Tmin
    println("Sample available from $Tmin")
end
if Tmax<T1
    T1=Tmax
    println("Sample available up to $Tmax")
end
dataStructure=get_sample(dataStructure,T0-.25,T1)
#-------------------------------------------------------------------------------
# Define observables (all qantites are expresssed per capita)
#-------------------------------------------------------------------------------
lY=100*log.(dataStructure[1].data)
dlY=diff(lY)
lC=100*log.((dataStructure[2].data.+dataStructure[3].data).*dataStructure[1].data)
dlC=diff(lC)
lI=100*log.((dataStructure[4].data.+dataStructure[5].data).*dataStructure[1].data)
dlI=diff(lI)
lH=100*log.(dataStructure[6].data.*dataStructure[11].data./dataStructure[10].data)
lW=100*log.(0.01.*dataStructure[7].data)
dlW=diff(lW)
lP=100*log.(0.01.*dataStructure[8].data)
dlP=diff(lP)
lR=dataStructure[9].data./4
#-------------------------------------------------------------------------------
# Create datasets
#-------------------------------------------------------------------------------
# Qty in growth rates
labels=["dlY","dlC","dlI","lH","dlW","dlP","lR"]
dates=dataStructure[1].dates[2:end]
data=[dlY dlC dlI lH[2:end] dlW dlP lR[2:end]]
Dataset(labels,nothing,data,"Quarterly",dates)
# Qty in levels
labels=["lY","lC","lI","lH","lW","dlP","lR"]
dates=dataStructure[1].dates[2:end]
data=[lY[2:end] lC[2:end] lI[2:end] lH[2:end] lW[2:end] dlP lR[2:end]]
Dataset(labels,nothing,data,"Quarterly",dates)
# Filtered data (bandpass)
labels=["lY","lC","lI","lH","lW","dlP","lR"]
dates=dataStructure[1].dates[2:end]
data=[lY[2:end] lC[2:end] lI[2:end] lH[2:end] lW[2:end] dlP lR[2:end]]
data=hcat([cffilter(data[:,i])[1] for i =1:size(data,2)]...)
Dataset(labels,nothing,data,"Quarterly",dates)
#@save "dsge_obs_filt.jld2" dat
#-------------------------------------------------------------------------------
# No trends, no means
lY=linear_detrend(100*log.(dataStructure[1].data))
dlY=diff(lY)
lC=linear_detrend(100*log.((dataStructure[2].data.+dataStructure[3].data).*dataStructure[1].data))
dlC=diff(lC)
lI=linear_detrend(100*log.((dataStructure[4].data.+dataStructure[5].data).*dataStructure[1].data))
dlI=diff(lI)
lH=linear_detrend(100*log.(dataStructure[6].data.*dataStructure[11].data./dataStructure[10].data))
lW=linear_detrend(100*log.(0.01.*dataStructure[7].data))
dlW=diff(lW)
lP=100*log.(0.01.*dataStructure[8].data)
dlP=demean(diff(lP))
lR=demean(dataStructure[9].data./4)
#-------------------------------------------------------------------------------
# Qty in growth rates
labels=["dlY","dlC","dlI","lH","dlW","dlP","lR"]
dates=dataStructure[1].dates[2:end]
data=[dlY dlC dlI lH[2:end] dlW dlP lR[2:end]]
dat=Dataset(labels,nothing,data,"Quarterly",dates)
#@save "dsge_dobs.jld2" dat
# Qty in levels (time-series remain non-stationnary)
labels=["lY","lC","lI","lH","lW","dlP","lR"]
dates=dataStructure[1].dates[2:end]
data=[lY[2:end] lC[2:end] lI[2:end] lH[2:end] lW[2:end] dlP lR[2:end]]
dat=Dataset(labels,nothing,data,"Quarterly",dates)
#@save "dsge_obs.jld2" dat
