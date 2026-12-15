-- Services and lanes for the seeded directory (companion to 009).
--
-- SERVICES. Restores what the old hosted project held, which is less than it
-- sounds. 464 of its 469 companies carried one of exactly two service sets,
-- decided solely by country: Kenya got customs-brokerage, everywhere else got
-- customs-brokerage plus ocean-fcl. That was a default applied when the
-- listings were first collected, not something the companies stated. It is
-- written here as the rule it actually is rather than as 826 near-identical
-- rows, so nobody mistakes it for declared data.
--
-- Only five companies had real service lists, from people who claimed a
-- listing and filled it in. Those are set out individually below, and they are
-- the shape every listing should eventually take.
--
-- Treat the two defaults as placeholders. They make a profile look complete
-- and make the directory's service filter technically work, but a filter where
-- 'customs brokerage' matches 467 of 468 companies tells a shipper nothing.
-- They should be replaced as forwarders claim their listings, not built on.
--
-- LANES. Only five real lanes ever existed, all entered by people who claimed
-- a listing. They are migrated as-is. The routes page stays nearly empty until
-- forwarders add their own, which is correct: a lane is a claim that a named
-- company runs a named corridor, and inventing those would send shippers to
-- post RFQs on routes nobody actually serves.

-- Default: every Kenyan listing does customs brokerage.
insert into forwarder_services (forwarder_id, service_id)
select f.id, s.id
from forwarder_companies f
cross join services s
where f.hq_country = 'Kenya'
  and s.slug = 'customs-brokerage'
  and f.slug not in (
    -- These four filled in their own services. Applying a default on top would
    -- hand Yasmin an ocean-FCL capability and West Matterhorn a customs-brokerage
    -- one that neither of them claimed.
    'kesland-freight', 'gama-transit-group', 'yasmin-logistics', 'west-matterhorn'
  )

  and not exists (
    select 1 from forwarder_services fs
    where fs.forwarder_id = f.id and fs.service_id = s.id
  );

-- Default: every listing outside Kenya does customs brokerage and ocean FCL.
insert into forwarder_services (forwarder_id, service_id)
select f.id, s.id
from forwarder_companies f
cross join services s
where f.hq_country <> 'Kenya'
  and s.slug in ('customs-brokerage', 'ocean-fcl')
  and f.slug not in (
    -- These four filled in their own services. Applying a default on top would
    -- hand Yasmin an ocean-FCL capability and West Matterhorn a customs-brokerage
    -- one that neither of them claimed.
    'kesland-freight', 'gama-transit-group', 'yasmin-logistics', 'west-matterhorn'
  )

  and not exists (
    select 1 from forwarder_services fs
    where fs.forwarder_id = f.id and fs.service_id = s.id
  );

-- The five companies that stated their own services.
insert into forwarder_services (forwarder_id, service_id)
select f.id, s.id
from (values
  ('kesland-freight', 'air-freight'), ('kesland-freight', 'break-bulk'),
  ('kesland-freight', 'cargo-insurance'), ('kesland-freight', 'dangerous-goods'),
  ('kesland-freight', 'documentation'), ('kesland-freight', 'door-to-door'),
  ('kesland-freight', 'ocean-lcl'), ('kesland-freight', 'project-cargo'),
  ('kesland-freight', 'road-freight'), ('kesland-freight', 'roro'),
  ('kesland-freight', 'warehousing'), ('kesland-freight', 'ocean-fcl'),
  ('kesland-freight', 'customs-brokerage'),
  ('gama-transit-group', 'air-freight'), ('gama-transit-group', 'cargo-insurance'),
  ('gama-transit-group', 'dangerous-goods'), ('gama-transit-group', 'documentation'),
  ('gama-transit-group', 'door-to-door'), ('gama-transit-group', 'ocean-lcl'),
  ('gama-transit-group', 'road-freight'), ('gama-transit-group', 'roro'),
  ('gama-transit-group', 'warehousing'),
  ('gama-transit-group', 'customs-brokerage'), ('gama-transit-group', 'ocean-fcl'),
  ('yasmin-logistics', 'air-freight'), ('yasmin-logistics', 'break-bulk'),
  ('yasmin-logistics', 'cargo-insurance'), ('yasmin-logistics', 'dangerous-goods'),
  ('yasmin-logistics', 'ocean-lcl'), ('yasmin-logistics', 'road-freight'),
  ('yasmin-logistics', 'warehousing'), ('yasmin-logistics', 'customs-brokerage'),
  ('west-matterhorn', 'documentation'), ('west-matterhorn', 'door-to-door'),
  ('west-matterhorn', 'roro'), ('west-matterhorn', 'ocean-fcl')
) as v(company_slug, service_slug)
join forwarder_companies f on f.slug = v.company_slug
join services s on s.slug = v.service_slug
where not exists (
  select 1 from forwarder_services fs
  where fs.forwarder_id = f.id and fs.service_id = s.id
);

-- The five real lanes.
insert into forwarder_lanes (forwarder_id, origin_country, destination_country)
select f.id, v.origin, v.destination
from (values
  ('kesland-freight',  'Kenya',         'Germany'),
  ('yasmin-logistics', 'Kuwait',        'Kenya'),
  ('west-matterhorn',  'Japan',         'United Arab Emirates'),
  ('west-matterhorn',  'South Korea',   'United Arab Emirates'),
  ('west-matterhorn',  'United States', 'Netherlands')
) as v(company_slug, origin, destination)
join forwarder_companies f on f.slug = v.company_slug
where not exists (
  select 1 from forwarder_lanes l
  where l.forwarder_id = f.id
    and l.origin_country = v.origin
    and l.destination_country = v.destination
);
