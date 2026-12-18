var/worldlog //The worldlog variable

var/editlog // the edit log variable

proc/WorldLogSave()//Saves the log with the proc WorldLogSave()
	var/savefile/F = new("Log.sav")//Name of log file
	F["worldlog"] << worldlog

proc/WorldLogLoad()//Loads the log with the proc WorldLogSave()
	var/savefile/F = new("Log.sav")//Name of log file
	F["worldlog"] >> worldlog

proc/editlogSave()//Saves the log with the proc editlogogSave()
	var/savefile/F = new("editLog.sav")//Name of log file
	F["editlog"] << editlog

proc/editlogLoad()//Loads the log with the proc editlogSave()
	var/savefile/F = new("editLog.sav")//Name of log file
	F["editlog"] >> editlog

mob/Admin
	verb//The verb to view the log and delete it!
		View_Log()//Shows you the log in byond browser!
			set category="GM"
			usr <<browse("<font size = 2>"+"<font color=white>"+"[worldlog]"+"<body bgcolor=black>")

		Log_delete()//Deletes the log!
			set category="GM"
			worldlog = ""
			WorldLogSave()


mob/Admin
	verb//The verb to view the log and delete it!
		View_editlog()//Shows you the log in byond browser!
			set category="GM"
			usr <<browse("<font size = 2>"+"<font color=white>"+"[editlog]"+"<body bgcolor=black>")

		EditLog_delete()//Deletes the log!
			set category="GM"
			editlog = ""
			editlogSave()

//To make this work you need//

//worldlog += "Thing you want recorded!"+"<br>"
//WorldLogSave() then saves it!




