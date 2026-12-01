begin;

update indique_ganhe_influencer.influencers
set prize_cents = 10000
where id = 'thais';

do $$
begin
  if not exists (
    select 1
    from indique_ganhe_influencer.influencers
    where id = 'thais' and prize_cents = 10000
  ) then
    raise exception 'A conta da Thais não foi encontrada; o prêmio não foi alterado.';
  end if;
end;
$$;

commit;
