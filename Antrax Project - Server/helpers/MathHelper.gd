extends Object
class_name MathHelper
## Curves that can be used for stats calculation


## f(x) = 2 - (150/(150 - x)) (only if x >= 0 and x <= 150)

## f(x) = 35/(35 + x)
static func diminishing_return(value: float, factor: = 35.0) -> float:
	return factor / (factor + value)


## f(x) = 1 - (1/(1 + (x/100))
static func increasing_return(value: float, factor: = 1.0) -> float:
	return 1 - factor / (factor + (value / 50.0))
