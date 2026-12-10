from batch_calculator import process_calculation

def test_divide_zero():
	assert process_calculation("/","3","0") == ("ERROR","","DIVISION_BY_ZERO")
def test_uknown_operator():
	assert process_calculation("@","4","7") == ("ERROR","","UNKNOWN_OPERATION")
def test_invalid_number():
	assert process_calculation("+","hello","world") == ("ERROR","","INVALID_NUMBER")
