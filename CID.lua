term.clear()
term.setCursorPos(1, 1)

print("Herzlich Willkommen im CID system")
print()
print("Sie sind im Datenprogramm wo sie die Verbrecher eintragen!")
print("=========Was moechten sie machen?==========")
print("                                          |")
print("-Hinzufuegen                              |")
print("-Loeschen                                 |")
print("-Alles anzeigen                           |")
print("                                          |")
print("===========================================")

local DB_FILE = "CID.db"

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

while true do
    term.write("Eingabe > ")
    local eingabe = read()

    if eingabe == "Hinzufuegen" then
        while true do
            print("Wen moechten sie eintragen?")
            term.write("> ")
            local eintragen = read()
            if eintragen == "back" then
                break
            end
            table.insert(CIDlist, eintragen)
            saveList(CIDlist)
        end
        elseif eingabe == "Loeschen" then
        while true do
            print("Wen moechten sie entfernen?")
            term.write("> ")
            local entfernen = read()
            if entfernen == "back" then
                break
            end
            for i, v in ipairs(CIDlist) do
                if v == entfernen then
                    table.remove(CIDlist, i)
                    saveList(CIDlist)
                    print("Entfernt: " .. v)
                    break
                end
            end
        end
    elseif eingabe == "Alles anzeigen" then
        for i,v in ipairs(CIDlist) do
            print(i,v)
        end
    end
end