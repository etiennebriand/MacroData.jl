function linear_detrend(data)

	if typeof(data)==Data
        y=data.data
    else
        y=data
    end

	n=size(y,1)
	X=[ones(n) [1:1:n;]]
	B=(X'*X)\(X'*y)
	yhat=y-X*B

	return yhat
end
