"""
## SUMMARY
Plots a the time-series held in a Data type with the
NBER recessions over the corresponding period.

## ARGUMENTS
`data`: a Data type holding the time-series.
"""
function nber_recessions(data::Data)

    data_rec=load_fred_data(["USREC"])[1]

    data_tmp=[data
              data_rec]

    if data.frequency == "Quarterly"

        data_tmp[2]=end_of_quarter(data_tmp[2])
        data_tmp=match_sample(data_tmp)

    elseif occursin("Daily", frequency)

        data_tmp[1]=end_of_month(data_tmp[1])
        data_tmp=match_sample(data_tmp)

    end

    p_rec=plot(data_tmp[1].dates,data_tmp[1].data,label="",grid=false,framestyle=:box)
    rec=data_tmp[2].data
    rec_padded = [0.; rec; 0.]
    rec_start = findall(diff(rec_padded) .== 1)
    rec_end   = findall(diff(rec_padded) .== -1)
    for (s, e) in zip(rec_start, rec_end)
        vspan!([data_tmp[1].dates[s], data_tmp[1].dates[e]], color=:grey, alpha=.5, label=false)
    end
    title!(data.label)
    display(p_rec)

    return p_rec
end
