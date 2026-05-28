var $vo_layer : cs:C1710.layer
var $vl_current_layer : Integer

Case of 
	: (Form event code:C388=On Before Data Entry:K2:39)
		
		If (Form:C1466.listCurrent#Null:C1517)
			Form:C1466.listCurrent.name:=Form:C1466.listCurrent.realName
		End if 
		
	: (Form event code:C388=On Losing Focus:K2:8)
		
		If (Form:C1466.listCurrent#Null:C1517)
			
			hmRep_SET LAYER PROPERTY(Form:C1466.area; Form:C1466.listCurrent.id; hmRep_lprop_Name; 0; Form:C1466.listCurrent.name)
			Form:C1466.listCurrent.realName:=Form:C1466.listCurrent.name
			
			$vl_current_layer:=hmRep_Get Current Layer(Form:C1466.area)
			
			For each ($vo_layer; Form:C1466.list)
				$vo_layer.updateName($vl_current_layer)
			End for each 
			
			Form:C1466.list:=Form:C1466.list
			
		End if 
		
End case 
