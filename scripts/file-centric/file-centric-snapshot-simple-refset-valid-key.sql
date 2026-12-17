
/******************************************************************************** 
	file-centric-snapshot-simple-refset-valid-key

	Assertion:
	There is a 1:1 relationship between the id and the key values in the SIMPLE REFSET snapshot.

	A key (refsetId, referencedComponentId) is reported when more than one of
	its members is active; one of the active members is reported. A key with
	one active member and one or more inactive members is not an error: a
	component added back under a new member id is reported as a warning by
	file-centric-snapshot-simple-refset-readded-new-member-id.

********************************************************************************/
	insert into qa_result (runid, assertionuuid, concept_id, details, component_id, table_name)
	select 
		<RUNID>,
		'<ASSERTIONUUID>',
		a.referencedcomponentid,
		concat('Refset id:',a.refsetid, ' and referencedcomponent Id:', a.referencedcomponentid, ' are duplicated in the simple refset snapshot file.'),
		max(case when a.active = 1 then a.id end),
		'curr_simplerefset_s'
	from curr_simplerefset_s a 
	group by a.refsetid , a.referencedcomponentid
	having sum(a.active = 1) > 1;
