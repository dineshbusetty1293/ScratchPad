<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
	<xsl:template match="root/data">
		<env:Envelope
			xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
			xmlns:xsd="http://www.w3.org/2001/XMLSchema">
			<env:Body>
				<wd:Organization_Add_Update
					xmlns:wd="urn:com.workday/bsvc" wd:version="v44.1">
					<wd:Organization_Data
						wd:Effective_Date="2026-01-13">
						<wd:Organization_Reference_ID><xsl:value-of select="pgmCode"/></wd:Organization_Reference_ID>
						<wd:Include_Organization_ID_in_Name>false</wd:Include_Organization_ID_in_Name>
						<wd:Organization_Name><xsl:value-of select="groupName"/></wd:Organization_Name>
						<wd:Organization_Code><xsl:value-of select="pgmCode"/></wd:Organization_Code>
						<wd:Include_Organization_Code_In_Name>true</wd:Include_Organization_Code_In_Name>
						<wd:Availability_Date>1900-01-01</wd:Availability_Date>						
						<wd:Organization_Type_Reference>
							<wd:Organization_Type_Name>Product Group Major</wd:Organization_Type_Name>
						</wd:Organization_Type_Reference>
						<wd:Organization_Subtype_Reference>
							<wd:Organization_Subtype_Name>Product Group Major</wd:Organization_Subtype_Name>
						</wd:Organization_Subtype_Reference>
						<wd:Organization_Visibility_Reference>
							<wd:Organization_Visibility_Name>Everyone</wd:Organization_Visibility_Name>
						</wd:Organization_Visibility_Reference>
						<wd:Add_Container_Organization_Reference>
							<wd:ID wd:type="Organization_Reference_ID"><xsl:value-of select="translate(concat('AP',' ',class/code,' ',class/name), ' ', '_')" /></wd:ID>
						</wd:Add_Container_Organization_Reference>						
					</wd:Organization_Data>
				</wd:Organization_Add_Update>
			</env:Body>
		</env:Envelope>
	</xsl:template>
</xsl:stylesheet>