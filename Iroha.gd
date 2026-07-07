class_name Iroha extends Node
## A simple Uesugi cipher using a 7x7 grid of 48 characters from Iroha syllabary.
## The Uesugi cipher is a classical substitution cipher from 16th century Japan, utilizing a 7x7 grid filled with the 48 characters of the Iroha syllabary. Each character is encoded as a pair of numbers representing its row and column in the grid.


const board: Dictionary[int, String] = {
	11:"i",		12:"ro",	13:"ha",	14:"ni",	15:"ho",	16:"he",	17:"to",
	21:"chi",	22:"ri",	23:"nu",	24:"ru",	25:"wo",	26:"wa",	27:"ka",
	31:"yo",	32:"ta",	33:"re",	34:"so",	35:"tsu",	36:"ne",	37:"na",
	41:"ra",	42:"mu",	43:"u",		44:"wi",	45:"no",	46:"o",		47:"ku",
	51:"ya",	52:"ma",	53:"ke",	54:"fu",	55:"ko",	56:"e",		57:"te",
	61:"a",		62:"sa",	63:"ki",	64:"yu",	65:"me",	66:"mi",	67:"shi",
	71:"we",	72:"hi",	73:"mo",	74:"se",	75:"su",	76:"n" }

var num_input: int = 0
var writing := true
var num_array: Array[int] = []
var pair := ""
var ok_num_pairs: PackedStringArray = []


func make_uesugi_cipher(numbers: PackedStringArray) -> String:
	var syllables: PackedStringArray = []
	for num in numbers:
		syllables.append(board[int(num)])
	return "".join(syllables)


func list_the_syllables(numbers: PackedStringArray) -> String:
	var syllables: PackedStringArray = []
	for num in numbers:
		syllables.append(board[int(num)])
	return " ".join(syllables)


func list_valid_numbers(numbers: PackedStringArray) -> String:
	return " ".join(numbers)


func check_input(e: InputEvent) -> void:
	if e.keycode >= KEY_KP_0 and e.keycode <= KEY_KP_9:
		if writing == true:
			num_input = (e.keycode - KEY_KP_0)
			num_array.push_back(num_input)
	elif e.keycode == KEY_ENTER:
		writing = false

	if writing == true:
		var valid_inputs: PackedStringArray = []

		for i in range(0, "".join(num_array).length(), 2):
			pair = "".join(num_array).substr(i, 2)

			if board.has(int(pair)):
				pair = "[color=green]%s[/color]" % pair
			valid_inputs.append(pair)

		if board.has(int(pair)):
			ok_num_pairs.append(pair.replacen("[color=green]","").replacen("[/color]",""))

		prompt(valid_inputs)

	else:
		print_rich("[hr width=100% height=1]")
		print_rich("Valid numbers:\t\t",	list_valid_numbers(ok_num_pairs))
		print_rich("Iroha syllables:\t",	list_the_syllables(ok_num_pairs))
		print_rich("Uesugi cipher:\t\t",	make_uesugi_cipher(ok_num_pairs))


func prompt(inputs: PackedStringArray = []) -> void:
	var txt := {}
	if inputs.size() > 0:
		txt = { "newline": "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n", "inputs": "\t".join(inputs) }
	else: txt = { "newline": "", "inputs": "" }
	print_rich("{newline}Welcome to Iroha! This is a simple Uesugi cipher program.".format(txt))
	print_rich("Just input numbers and press enter to convert them.\n")
	print_rich("Number inputs:\t{inputs}\nPress ENTER to submit[wave]...[/wave]\n".format(txt))


func _ready() -> void:
	prompt()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		check_input(event)
