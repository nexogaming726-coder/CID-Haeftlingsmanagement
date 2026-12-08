term.clear()
term.setCursorPos(1, 1)

local DB_FILE = "CID_Boss.db"

local function saveList(list)
    local file = fs.open(DB_FILE, "w")
    file.write(textutils.serialize(list))
    file.close()
end

local function loadList()
    if not fs.exists(DB_FILE) then
        return {}
    end
    local file = fs.open(DB_FILE, "r")
    local list = textutils.unserialize(file.readAll())
    file.close()
    return list
end

local CIDlist = loadList()

local function Vorstrafenregister()
    while true do
        print("Herzlich Willkommen im CID Vorstrafenregister!!!")
        print()
        print("==========     ==      ======== ")
        print("==             ==      ==     ==")
        print("==             ==      ==      =")
        print("==             ==      ==      =")
        print("==             ==      ==     ==")
        print("==========     ==      ======== ")
        print()
        print("Hier tragen sie Verbrechen von Personen ein!")
        print()
        print("==========Was moechten sie machen?===========|")
        print("                                             |")
        print("-Personen hinzufuegen (1)                    |")
        print("-Personen loeschen    (2)                    |")
        print("-Alle Personen anzeigen (3)                  |")
        print("                                             |")
        print("=============================================|")
        term.write("Eingabe > ")
        local eingabe = read()

        if eingabe == "1" then
            while true do
                print("Wen moechten sie eintragen?")
                print("(Name), (Alter), (Strafe)")
                term.write("> ")
                local eintragen = read()
                if eintragen == "back" then
                    break
                end
                while true do
                    print("Wollen sie noch weitere person eintragen?")
                    print("(Name), (Alter), (Strafe)")
                    print("Wenn 'Nein' dann geben sie 'Nein' ein!")
                    term.write("> ")
                    local weiter = read()
                    if weiter == "Nein" then
                        break
                    end
                    table.insert(CIDlist, weiter)
                    saveList(CIDlist)
                end
                table.insert(CIDlist, eintragen)
                saveList(CIDlist)
            end
            elseif eingabe == "2" then
            while true do
                print("Wen moechten sie entfernen?")
                term.write("> ")
                local entfernen = read()
                if entfernen == "back" then
                    break
                end
                print("Entfernt: " .. CIDlist[tonumber(entfernen)])
                table.remove(CIDlist, tonumber(entfernen))
                saveList(CIDlist)    
            end
            elseif eingabe == "3" then
                print("=====================================")
                print("Eingetragene Personen")
                print("=====================================")
                for i,v in ipairs(CIDlist) do
                    print(i,v)
                end
                print()
                print("Press Enter to exit")
                read()
            end
    end
end

local function manager()
    while true do
        print("Herzlich Willkommen im CID Haeftlingsmanager!!!")
        print()
        print("==========     ==      ======== ")
        print("==             ==      ==     ==")
        print("==             ==      ==      =")
        print("==             ==      ==      =")
        print("==             ==      ==     ==")
        print("==========     ==      ======== ")
        print()
        print("Hier kontrollieren sie daten der Haeftlinge!")
        print()
        print("==========Was moechten sie machen?===========|")
        print("                                             |")
        print("-Haefling(e) hinzufuegen (1)                 |")
        print("-Haefling(e) loeschen    (2)                 |")
        print("-Alle Haeftlinge anzeigen (3)                |")
        print("                                             |")
        print("=============================================|")
        term.write("Eingabe > ")
        local eingabe = read()

        if eingabe == "1" then
            while true do
                print("Wen moechten sie eintragen?")
                term.write("> ")
                local eintragen = read()
                if eintragen == "back" then
                    break
                end
                while true do
                    print("Wollen sie noch weitere person eintragen?")
                    print("Wenn 'Nein' dann geben sie 'Nein' ein!")
                    term.write("> ")
                    local weiter = read()
                    if weiter == "Nein" then
                        break
                    end
                    table.insert(CIDlist, weiter)
                    saveList(CIDlist)
                end
                table.insert(CIDlist, eintragen)
                saveList(CIDlist)
            end
        elseif eingabe == "2" then
            while true do
                print("Wen moechten sie entfernen?")
                term.write("> ")
                local entfernen = read()
                if entfernen == "back" then
                    break
                end
                print("Entfernt: " .. CIDlist[tonumber(entfernen)])
                table.remove(CIDlist, tonumber(entfernen))
                saveList(CIDlist)    
            end
        elseif eingabe == "3" then
            print("=====================================")
            print("Eingetragene Haeftlinge")
            print("=====================================")
            for i,v in ipairs(CIDlist) do
                print(i,v)
            end
            print()
            print("Press Enter to exit")
            read()
        end
    end
end
local function Boss()
   while true do
        print("Herzlich Willkommen im CID Boss Computer!!!")
        print()
        print("==========     ==      ======== ")
        print("==             ==      ==     ==")
        print("==             ==      ==      =")
        print("==             ==      ==      =")
        print("==             ==      ==     ==")
        print("==========     ==      ======== ")
        print()
        print("Hier kontrollieren sie ALLES!!!")
        print()
        print("==========Was moechten sie machen?===========|")
        print("                                             |")
        print("-Haeftlingsmanager oeffnen (A)               |")
        print("                                             |")
        print("-Vorstrafenregister oeffnen (B)              |")
        print("                                             |")
        print("=============================================|")
        term.write("Eingabe > ")
        local eingabe = read()

        if eingabe == "A" then
            manager()
        end

        if eingabe == "B" then
            Vorstrafenregister()
        end
    end 
end

Boss()