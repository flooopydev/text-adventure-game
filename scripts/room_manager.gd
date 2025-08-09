extends Node

func _ready() -> void:
	# load vars
	var tools = load_item("tools")
	var tornclothes = load_item("tornclothes")
	var key = load_item("key")
	var sparekey = load_item("sparekey")
	var tankard = load_item("tankard")
	var headstone = load_item("headstone")
	var headstone2 = load_item("headstone2")
	var headstone3 = load_item("headstone3")
	var headstone4 = load_item("headstone4")
	var ferryman = load_npc("ferryman")
	var guard = load_npc("guard")
	var child = load_npc("child")
	var drunk = load_npc("drunk")
	var missionary = load_npc("missionary")
	var shopkeeper = load_npc("shopkeeper")
	var churchgoer = load_npc("churchgoer")
	var pastor = load_npc("pastor")
	var note = load_item("note")
	var talisman = load_item("talisman")
	var ashencicle = load_item("ashencircle")
	var rurik = load_npc("rurik")
	var mara = load_npc("mara")
	var merchant = load_npc("merchant")
	var villager = load_npc("villager")
	var apprentice = load_npc("apprentice")
	var elara = load_npc("elara")
	var kael = load_npc("kael")
	var frog = load_item("frog")
	var newspaper = load_item("newspaper")
	var journal = load_item("journal")
	var journal2 = load_item("journal2")
	var envelope = load_item("envelope")
	var journal3 = load_item("journal3")
	var vaultkey = load_item("vaultkey")
	var ledger = load_item("ledger")
	var torncoat = load_item("torncoat")
	var note2 = load_item("note2")
	var bible = load_item("bible")
	var oldwoman = load_npc("oldwoman")
	var guard2 = load_npc("guard2")
	var receptionist = load_npc("receptionist")
	
	#dense forest (done)
	$"Dense Forest".connect_exit_unlocked("south", $"Forest Trail")
	$"Dense Forest".add_item(tools)
	$"Dense Forest".add_item(tornclothes)
	
	#forest trail (done)
	$"Forest Trail".connect_exit_unlocked("south", $"River Bridge")
	
	#river bridge (done)
	$"River Bridge".connect_exit_unlocked("east", $"River Bank")
	$"River Bridge".add_item(sparekey)
	$"River Bridge".add_item(frog)
	
	# river bank (done)
	$"River Bank".add_npc(ferryman)
	$"River Bank".add_npc(guard)
	$"River Bank".add_item(key)
	var exit = $"River Bank".connect_exit_locked("inside", $"Village Square")
	guard.quest_reward = exit
	
	#village square (done)
	$"Village Square".add_npc(shopkeeper)
	$"Village Square".add_npc(child)
	$"Village Square".add_npc(missionary)
	$"Village Square".connect_exit_unlocked("path", $"Back Path")
	$"Village Square".connect_exit_unlocked("left", $Church)
	$"Village Square".connect_exit_unlocked("east", $"Market Street")
	$"Village Square".connect_exit_unlocked("inside", $"Residential Area")
	exit = $"Village Square".connect_exit_locked("north", $"Fisherman’s House")
	sparekey.use_value = exit
	 
	# back path (done)
	$"Back Path".connect_exit_unlocked("inside", $"Abandoned Cabin")
	$"Back Path".connect_exit_unlocked("east", $"Old Mill")
	
	#abandonded cabin (done)
	$"Abandoned Cabin".add_item(ashencicle)
	
	#oldmill (done)
	$"Old Mill".add_item(talisman)
	$"Old Mill".add_item(note)
	
	# fishermans house (done)
	$"Fisherman’s House".add_npc(elara)
	$"Fisherman’s House".add_item(journal)
	$"Fisherman’s House".add_item(journal2)
	$"Fisherman’s House".add_item(journal3)
	$"Fisherman’s House".connect_exit_unlocked("north", $"Fishing Dock")
	
	# fishing dock (done)
	$"Fishing Dock".add_npc(kael)
	
	# church (done)
	$Church.add_item(bible)
	$Church.add_npc(churchgoer)
	$Church.add_npc(pastor)
	$Church.connect_exit_unlocked("south", $Graveyard)
	
	#graveyard (done)
	$Graveyard.add_item(headstone)
	$Graveyard.add_item(headstone2)
	$Graveyard.add_item(headstone3)
	$Graveyard.add_item(headstone4)
	
	#market street (mostly done)
	$"Market Street".add_npc(villager)
	$"Market Street".add_npc(apprentice)
	$"Market Street".add_npc(merchant)
	$"Market Street".connect_exit_unlocked("inside", $Tavern)
	$"Market Street".connect_exit_unlocked("left", $"Blacksmith Shop")
	
	#tavern (done)
	$Tavern.add_npc(mara)
	$Tavern.add_npc(drunk)
	$Tavern.add_item(tankard)
	
	#Blacksmith shop (done)
	$"Blacksmith Shop".add_npc(rurik)
	
	#residential area
	$"Residential Area".add_item(newspaper)
	$"Residential Area".add_npc(oldwoman)
	$"Residential Area".add_npc(guard2)  
	exit = $"Residential Area".connect_exit_locked("path", $"Forest Path Out")
	guard2.quest_reward = exit
	$"Residential Area".connect_exit_unlocked("inside", $"Town Hall")
	
	#forest pathout
	$"Forest Path Out".add_item(torncoat)
	$"Forest Path Out".add_item(note2)
	
	#townhall
	$"Town Hall".add_npc(receptionist)
	exit = $"Town Hall".connect_exit_locked("inside", $Vault)
	vaultkey.use_value = exit
	 
	#vault 
	$Vault.add_item(envelope)
	$Vault.add_item(ledger)
	
	#TUTRORIAL
	#room 2
	#var exit = $Room2.connect_exit_locked("left", $Room3, "back")
	#key.use_value = exit
	
	#room 3
	#$Room3.add_npc(questgiver)
	#$Room3.add_item(questitem)
	#exit = $Room3.connect_exit_locked("forward", $Room4, "back")
	#questgiver.quest_reward = exit 
	

func load_item(item_name: String):
	return load("res://Resorces/" + item_name + ".tres")

func load_npc(npc_name: String):
	return load("res://Resorces/" + npc_name + ".tres")
