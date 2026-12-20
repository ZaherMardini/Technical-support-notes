SELECT 

--dep.FLDUID, 
dep.FLDCODE            "—„“ «·ÊÕœ…",
dep.FLDLNAME           "«·ÊÕœ…",
def.fldlname           " ’‰Ì› «·ÊÕœ…",
def.fldlevel           "„” ÊÏ «·ÊÕœ…",
dep.FLDTYPE            "‰Ê⁄ «·ÊÕœ…",
parentDep.fldlname     "«·√»",
parentDep.Fldtype      "‰Ê⁄ «·√»",
--dep.FLDPARENTID, 
mainparentdep.fldlname "≈œ«—… «·ÊÕœ…",
mainparentdep.fldtype  "‰Ê⁄ ≈œ«—… «·ÊÕœ…",
--dep.FLDMAINPARENTID, 
--dep.FLDACTIVE, 
dep.FLDISMAIN          "ÃÂ…  «»⁄…" 
--dep.FLDDEFINITIONID,   
--dep.FLDISHIDEBOOKMARK, 
--dep.FLDROOTTREEBOOKMARK,  
--dep.FLDFOLDERID, 
--(SELECT COUNT(FLDUID) FROM TSDEPARTMENT D WHERE D.FLDPARENTID = dep.FLDUID) AS DeptChildCount, 
--(SELECT COUNT(FLDUID) FROM TSDEPARTMENT D WHERE D.FLDPARENTID = dep.FLDUID and D.FLDISMAIN = 0) AS NotERsChildCount, 
--(SELECT COUNT(FLDUID) FROM TSDEPARTMENT D WHERE D.FLDPARENTID = dep.FLDUID and D.FLDACTIVE = 1) AS DeptActiveChildCount,  
--dep.FLDFOLDERID ,  

FROM 

TSDEPARTMENT dep 
LEFT JOIN TSDEPARTMENT ParentDep ON     dep.fldparentid = parentdep.flduid
LEFT JOIN TSDEPARTMENT MainParentDep ON dep.fldmainparentid = mainparentdep.flduid
LEFT JOIN MSDEFINITIONS DEF ON          dep.FLDDEFINITIONID = DEF.FLDUID  AND DEF.FLDTYPE = 0
order by dep.fldcode asc;


