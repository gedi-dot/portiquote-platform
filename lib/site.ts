// Central site identity. All SEO metadata follows from here.
export const SITE_NAME =
  process.env.NEXT_PUBLIC_SITE_NAME ?? "PortiQuote";

// The registered entity, for the footer, terms and privacy. The business is
// registered as GassDi Caravan; the platform trades as PortiQuote. They stay
// separate for two reasons. Terms bind a legal person, and "PortiQuote
// Logistics" is not one — nothing by that name is registered, so naming it
// here left the terms naming a company that does not exist. And the Paybill is
// issued against the registration, so this is also the name Safaricom shows in
// the M-Pesa prompt and confirmation SMS.
//
// SITE_NAME stays the short brand: it drives every page title, and the full
// registered name there would spend 20 characters of a ~60 character budget
// before Google sees a word about the page.
export const SITE_LEGAL_NAME = "GassDi Caravan";

// The site's canonical public address, and the only value here baked in at
// build time. Canonical and Open Graph URLs are written into statically
// rendered HTML, so they cannot vary per container — meaning this is always
// production's address, including inside the staging container. That is
// deliberate: staging is noindex and behind basic auth, so it must never
// advertise itself as canonical. Anything a user actually follows back into the
// app — email links, payment returns — uses appOrigin() from lib/runtime.ts.
export const SITE_URL = (
  process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000"
).replace(/\/$/, "");

export const SITE_DESCRIPTION =
  "Post a shipment once and let vetted African freight forwarders compete — " +
  "ocean, air, road and RoRo across all 54 African countries, on lanes to " +
  "Europe, Asia, the Middle East and the Americas.";
