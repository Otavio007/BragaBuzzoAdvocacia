-- Execute uma vez no SQL Editor do Supabase existente.
-- Altera apenas o nome da área e o texto Sobre nós; preserva imóveis e contatos.
begin;
select version from public.site_meta where id=1 for update;
update public.settings set data=jsonb_set(data,'{estateTitle}','"Negócios Imobiliários"'::jsonb) where id=1;
update public.site_content set data=jsonb_set(jsonb_set(data,'{aboutText}','"Fundada em abril de 2002, a Braga e Buzzo Advogados Associados, por meio de seus sócios, Luiz Gustavo Fornaziero Buzzo e Roberto Braga, construiu sua trajetória pautada pela ética, pela excelência técnica e pelo compromisso com seus clientes.\n\nAo longo de mais de duas décadas de atuação, consolidamos experiência e credibilidade, sempre valorizando a confiança, a responsabilidade e a qualidade dos serviços jurídicos prestados.\n\nNossa atuação é orientada pelo atendimento personalizado, pelo relacionamento direto com nossos clientes e pela busca de soluções jurídicas eficazes, conduzidas com transparência, dedicação e rigor técnico, tendo como propósito oferecer segurança e tranquilidade em cada etapa de sua demanda."'::jsonb),'{estateEyebrow}','"BRAGA E BUZZO · NEGÓCIOS IMOBILIÁRIOS"'::jsonb) where id=1;
update public.site_meta set version=version+1 where id=1;
commit;
