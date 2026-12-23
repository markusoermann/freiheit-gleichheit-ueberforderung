-- Schreibt typografische Anfuehrungszeichen unveraendert ins PDF. Der Typst-Writer von
-- Pandoc wandelt “ und ’ sonst in gerade Zeichen um, und Typst setzt daraus im Deutschen
-- falsche („Westen„ statt „Westen“). Nur fuer das PDF; HTML und EPUB sind nicht betroffen.
local zeichen = { ["“"] = true, ["”"] = true, ["‘"] = true, ["’"] = true }

function Str(el)
  if not FORMAT:match("typst") then return nil end
  local out, puffer, treffer = pandoc.List(), "", false
  for _, c in utf8.codes(el.text) do
    local z = utf8.char(c)
    if zeichen[z] then
      treffer = true
      if puffer ~= "" then out:insert(pandoc.Str(puffer)); puffer = "" end
      out:insert(pandoc.RawInline("typst", z))
    else
      puffer = puffer .. z
    end
  end
  if not treffer then return nil end
  if puffer ~= "" then out:insert(pandoc.Str(puffer)) end
  return out
end
