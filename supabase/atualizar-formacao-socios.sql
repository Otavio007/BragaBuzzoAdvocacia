-- Mantém somente formação acadêmica e especializações nas biografias dos sócios.
-- Preserva nomes, fotos, OAB, ordem dos perfis e demais conteúdos.
begin;
select version from public.site_meta where id=1 for update;
update public.lawyers set data=jsonb_set(data,'{bio}','"Formação Acadêmica:\nBacharel em Direito pela Pontifícia Universidade Católica de Campinas - PUC (2000).\n\nCursos de Especialização:\n• Especialização Lato Sensu em Direito Processual Civil pela Universidade Metodista de Piracicaba – UNIMEP, 2002/2005.\n• Especialização Lato Sensu em Direito Previdenciário pela Escola Paulista de Direito – EPD, 2007/2008."'::jsonb) where id='luiz-gustavo-fornaziero-buzzo';
update public.lawyers set data=jsonb_set(data,'{bio}','"Formação Acadêmica:\nBacharel em Direito pela Universidade São Francisco (2001)."'::jsonb) where id='roberto-braga';
update public.site_meta set version=version+1 where id=1;
commit;
