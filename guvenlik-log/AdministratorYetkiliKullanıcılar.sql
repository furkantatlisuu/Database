SELECT sp.name ,sp2.name FROM sys.server_role_members SRM 
JOIN sys.server_principals SP ON SP.principal_id=SRM.role_principal_id
JOIN sys.server_principals sp2 ON
sp2.principal_id = SRM.member_principal_id