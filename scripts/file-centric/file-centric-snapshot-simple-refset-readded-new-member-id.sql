
/******************************************************************************** 
	file-centric-snapshot-simple-refset-readded-new-member-id

	Assertion:
	A component was added back to a simple refset under a new member id; the
	inactive member could have been reactivated instead.

	Reports each member that is active, is new in this release (<VERSION>,
	not in the previous snapshot), and whose key (refsetId,
	referencedComponentId) also has an inactive member. The new active member
	is reported. Later changes to either member, and re-adds made in earlier
	releases, are not reported.

********************************************************************************/
	insert into qa_result (runid, assertionuuid, concept_id, details, component_id, table_name)
	select 
		<RUNID>,
		'<ASSERTIONUUID>',
		a.referencedcomponentid,
		concat('Refset id:', a.refsetid, ' and referencedcomponent Id:', a.referencedcomponentid, ' were added back as new member id:', a.id, ' while an inactive member exists for the same key in the simple refset snapshot file.'),
		a.id,
		'curr_simplerefset_s'
	from curr_simplerefset_s a
	where a.active = 1
		and a.effectivetime = '<VERSION>'
		and not exists (
			select 1 from prev_simplerefset_s p
			where p.id = a.id)
		and exists (
			select 1 from curr_simplerefset_s b
			where b.refsetid = a.refsetid
				and b.referencedcomponentid = a.referencedcomponentid
				and b.id <> a.id
				and b.active = 0);
