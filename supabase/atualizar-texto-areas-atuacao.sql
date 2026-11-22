-- Atualiza apenas o texto das áreas de atuação. Preserva serviços e demais dados.
begin;
select version from public.site_meta where id=1 for update;
update public.site_content set data=jsonb_set(data,'{servicesText}','"Orientados pela busca constante de aprimoramento e pela excelência na prestação de serviços jurídicos, atuamos tanto na esfera consultiva e administrativa quanto na contenciosa, abrangendo as seguintes áreas do Direito:\n\nAcreditamos que uma advocacia de qualidade se constrói a partir da proximidade, da confiança e da compreensão das necessidades de cada cliente. Por isso, privilegiamos o atendimento direto e personalizado, dedicando-nos à análise de cada caso e à busca de soluções práticas e eficazes, com ética, transparência, comprometimento e responsabilidade."'::jsonb) where id=1;
update public.site_meta set version=version+1 where id=1;
commit;
