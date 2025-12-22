function quadratic_detrend(data)

	if typeof(data)==Data
        y=data.data
    else
        y=data
    end

	n=size(y,1)
	X=[ones(n) [1:1:n;] [1:1:n;].^2 ]
	B=(X'*X)\(X'*y)
	yhat=y-X*B

	return yhat
end
