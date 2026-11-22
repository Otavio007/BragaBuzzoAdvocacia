-- Atualiza apenas a foto institucional de Negócios Imobiliários.
-- O filtro cinza é aplicado pelo site, preservando o arquivo original.
begin;
select version from public.site_meta where id=1 for update;
update public.settings set data=jsonb_set(data,'{estateImage}','"/images/empresa/fachada-negocios-imobiliarios.png"'::jsonb) where id=1;
update public.site_content set data=jsonb_set(data,'{estateImage}','"/images/empresa/fachada-negocios-imobiliarios.png"'::jsonb) where id=1;
update public.site_meta set version=version+1 where id=1;
commit;
