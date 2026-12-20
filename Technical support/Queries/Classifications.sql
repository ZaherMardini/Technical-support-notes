SELECT 

Def.fldLName              " ’‰Ì› «·ÊÕœ…", 
Def.fldLevel              "„” ÊÏ «·ÊÕœ…", 
AddressToHighDef.fldLName "«·Õœ «·√⁄·Ï  ÊÃÌÂ ≈·Ï", 
AddressToLowDef.fldLName  "«·Õœ «·√œ‰Ï  ÊÃÌÂ ≈·Ï", 
CopyToHighDef.fldLName    "«·Õœ «·√⁄·Ï ‰”Œ… ≈·Ï",  
CopyToLowDef.fldLName     "«·Õœ «·√œ‰Ï ‰”Œ… ≈·Ï", 
ResendToHighDef.fldLName  "«·Õœ «·√⁄·Ï ≈⁄«œ… ≈—”«·",
ResendToLowDef.fldLName   "«·Õœ «·√œ‰Ï ≈⁄«œ… ≈—”«·"

FROM 

MSDEFINITIONS Def 
LEFT JOIN MSDEFINITIONS AddressToHighDef ON AddressToHighDef.fldUID = Def.fldAddressToHighDefinitionID 
LEFT JOIN MSDEFINITIONS CopyToHighDef    ON CopyToHighDef.fldUID = Def.fldCopyToHighDefinitionID
LEFT JOIN MSDEFINITIONS ResendToHighDef  ON ResendToHighDef.fldUID = Def.fldResendToHighDefinitionID 
LEFT JOIN MSDEFINITIONS AddressToLowDef  ON AddressToLowDef.fldUID = Def.fldAddressToLowDefinitionID 
LEFT JOIN MSDEFINITIONS CopyToLowDef     ON CopyToLowDef.fldUID = Def.fldCopyToLowDefinitionID 
LEFT JOIN MSDEFINITIONS ResendToLowDef   ON ResendToLowDef.fldUID = Def.fldResendToLowDefinitionID 

where Def.FLDTYPE = 0 
ORDER BY Def.Fldlname
