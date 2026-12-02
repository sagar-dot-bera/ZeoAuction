import type { ReactNode } from "react";
import { Link } from "react-router-dom";
import { useAuth } from "@/app/auth";
import { ButtonLink } from "@/components/ui";
import { cn } from "@/lib/cn";
import { formatMoney } from "@/lib/money";
import { photoFor } from "@/lib/photos";
import { duration, policy } from "@/lib/policy";
import { auctionApi, bidApi, type Auction } from "@/lib/api";
import { parseMoney, type Cents } from "@/lib/money";
import { useAsync } from "@/lib/useAsync";
import { Shapes } from "@/components/layout/Shapes";
import { RecommendedFeedSection } from "@/components/recommendations/RecommendedFeedSection";

interface Row {
  auction: Auction;
  price: Cents | null;
  bids: number;
}

async function loadLandingAuctions(): Promise<Row[]> {
  const auctions = (await auctionApi.list()).filter((a) => a.state !== "DRAFT" && a.state !== "CANCELLED");
  return Promise.all(
    auctions.map(async (auction) => {
      try {
        const page = await bidApi.list(auction.auction_id, 1, 1);
        return { auction, price: page.items[0] ? parseMoney(page.items[0].amount) : null, bids: page.total };
      } catch {
        return { auction, price: null, bids: 0 };
      }
    }),
  );
}

const fee = formatMoney(policy.feeCents, policy.currency);
const CATEGORIES = ["watches", "cameras", "jewelry", "music", "furniture", "books", "art", "electronics"];

export function LandingPage() {
  const { status } = useAuth();
  const signedIn = status === "signed-in";
  const { data } = useAsync(loadLandingAuctions, []);

  return (
    <div className="overflow-x-clip">
      {/* Hero: oversized type on flat color blocks */}
      <section className="bg-midnight relative -mt-[68px] pt-[68px] text-white">
        <Shapes tone="night" />
        <div className="relative mx-auto grid max-w-page items-center gap-14 px-4 pb-24 pt-[40px] sm:px-6 lg:grid-cols-[1.05fr_1fr] lg:pb-32">
          <div className="animate-fade-up">
            <p className="inline-block -rotate-2 bg-[rgb(var(--accent))] px-3 py-1 font-display text-[13px] font-bold uppercase tracking-wider text-night">
              Live auctions · escrow-protected
            </p>
            <h1 className="mt-7 text-display font-bold uppercase">
              Bid <span className="text-brand">live.</span>
              <br />
              Know it's
              <br />
              <span className="inline-block -rotate-1 bg-[rgb(var(--accent))] px-3 text-night">safe.</span>
            </h1>
            <p className="mt-7 max-w-xl text-lg leading-relaxed text-white/70">
              See who's selling, exactly what you'll pay, and where your money waits until the item arrives, all before you place a single bid.
            </p>
            <div className="mt-10 flex flex-wrap items-center gap-3">
              <ButtonLink to="/auctions" size="lg">Browse live auctions →</ButtonLink>
              {!signedIn && (
                <Link to="/register" className="inline-flex h-[52px] items-center rounded-full border-2 border-white/30 px-7 text-[15px] font-semibold text-white transition-colors hover:bg-white hover:text-night">
                  Create a free account
                </Link>
              )}
            </div>

            <dl className="mt-14 grid max-w-xl grid-cols-3 gap-3">
              <Stat value={fee} label="flat fee, only if you win" tone="bg-brand text-brand-on" />
              <Stat value={`${policy.protectionDays} days`} label="buyer protection" tone="bg-[rgb(var(--accent))] text-night" />
              <Stat value={`+${duration(policy.extensionSeconds)}`} label="per last-moment bid" tone="bg-white text-night" />
            </dl>
          </div>

          <HeroCollage />
        </div>
      </section>

      {/* Category ticker: big outlined words, no pictures */}
      <section className="overflow-hidden border-y-2 border-ink bg-[rgb(var(--accent))] py-4 text-night" aria-label="Categories">
        <div className="flex w-max animate-marquee gap-10 hover:[animation-play-state:paused]">
          {[...CATEGORIES, ...CATEGORIES].map((category, index) => (
            <Link
              key={`${category}-${index}`}
              to="/auctions"
              aria-hidden={index >= CATEGORIES.length || undefined}
              tabIndex={index >= CATEGORIES.length ? -1 : undefined}
              className="font-display text-3xl font-bold uppercase tracking-tight transition-transform hover:-rotate-3 hover:scale-105"
            >
              {category} <span aria-hidden className="ml-10 inline-block size-3 rotate-45 bg-night align-middle" />
            </Link>
          ))}
        </div>
      </section>

      {signedIn && data && (
        <section className="mx-auto max-w-page px-4 pt-16 sm:px-6">
          <RecommendedFeedSection auctions={data} />
        </section>
      )}

      {/* Safeguards: a bento of flat colored blocks, numbered instead of iconed */}
      <section className="relative mx-auto max-w-page px-4 py-24 sm:px-6">
        <div className="grid gap-6 lg:grid-cols-[1.1fr_1fr] lg:items-end">
          <div>
            <p className="inline-block rotate-1 bg-ink px-2.5 py-1 text-[13px] font-bold uppercase tracking-wider text-canvas">Trust, built in</p>
            <h2 className="mt-4 text-5xl font-bold uppercase leading-[0.95] sm:text-[72px]">
              Six safeguards, <span className="text-brand">all on the page.</span>
            </h2>
          </div>
          <p className="max-w-lg text-lg leading-relaxed text-ink-muted lg:justify-self-end">
            Most auction sites keep these behind the curtain. Here each one shows up at the moment it matters.
          </p>
        </div>
        <div className="mt-14 grid gap-4 md:grid-cols-6">
          <Tile n="01" className="md:col-span-4" tone="brand" title={`${fee} flat fee, shown first`}>
            Added only if you win, and shown with your total before you bid. Losing bidders pay nothing, ever.
            <div className="mt-6 flex flex-wrap gap-2 text-sm">
              <span className="tnum rounded-full bg-white px-3 py-1.5 font-semibold text-night">Your bid {formatMoney(1_250_000, policy.currency)}</span>
              <span className="tnum rounded-full bg-white px-3 py-1.5 font-semibold text-night">+ {fee}</span>
              <span className="tnum rounded-full bg-night px-3 py-1.5 font-semibold text-white">= {formatMoney(1_250_000 + policy.feeCents, policy.currency)}</span>
            </div>
          </Tile>
          <Tile n="02" className="md:col-span-2" tone="accent" title="Verified sellers">
            Nobody lists before their Aadhaar e-KYC verifies.
          </Tile>
          <Tile n="03" className="md:col-span-2" tone="ink" title="Escrow until delivery">
            The seller is paid when you confirm receipt, or {policy.protectionDays} days after shipping with no dispute.
          </Tile>
          <Tile n="04" className="md:col-span-2" tone="soft" title="Server-ordered bids">
            The server numbers every accepted bid, so equal bids always resolve the same way.
          </Tile>
          <Tile n="05" className="md:col-span-2" tone="brand" title="No last-second sniping">
            A bid in the final {duration(policy.guardSeconds)} adds {duration(policy.extensionSeconds)}, up to {policy.maxExtensions} times.
          </Tile>
          <Tile n="06" className="md:col-span-6" tone="accent" title="Privacy by default">
            Bidders appear under per-auction nicknames, and the reserve amount stays private. Your name never shows on a bid list.
          </Tile>
        </div>
      </section>

      {/* How a sale settles: a big-number timeline */}
      <section className="bg-ink text-canvas">
        <div className="mx-auto max-w-page px-4 py-24 sm:px-6">
          <div className="max-w-3xl">
            <p className="inline-block -rotate-1 bg-[rgb(var(--accent))] px-2.5 py-1 text-[13px] font-bold uppercase tracking-wider text-night">From listing to payout</p>
            <h2 className="mt-4 text-5xl font-bold uppercase leading-[0.95] sm:text-[72px]">How a sale settles.</h2>
            <p className="mt-5 text-lg leading-relaxed text-canvas/70">
              The services enforce every step. The screens only show what the server has already decided.
            </p>
          </div>
          <ol className="mt-14 grid gap-x-8 sm:grid-cols-2 lg:grid-cols-3">
            {STEPS.map(([title, body], index) => (
              <li key={title} className="group border-t-2 border-canvas/25 py-8 transition-colors hover:border-[rgb(var(--accent))]">
                <span className="tnum font-display text-7xl font-bold leading-none text-transparent [-webkit-text-stroke:2px_rgb(var(--canvas))] transition-colors group-hover:text-[rgb(var(--accent))] group-hover:[-webkit-text-stroke-color:rgb(var(--accent))]">
                  {String(index + 1).padStart(2, "0")}
                </span>
                <p className="mt-5 font-display text-2xl font-semibold tracking-[-0.015em]">{title}</p>
                <p className="mt-2 leading-relaxed text-canvas/65">{body}</p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      {/* Roles: tilted photo cards */}
      <section className="mx-auto max-w-page px-4 py-24 sm:px-6">
        <div className="grid gap-8 md:grid-cols-3">
          <Role tilt="-rotate-1" photo={photoFor("", "watches").src} title="Buying" lead="Watch the price move without refreshing.">
            Bids, outbid alerts and extensions arrive as they happen. You only pay if you win.
          </Role>
          <Role tilt="rotate-1 md:mt-8" photo={photoFor("", "art").src} title="Selling" lead="Verify once, then list.">
            Opening an account asks for no documents. To sell, verify with Aadhaar e-KYC, then list and get paid from escrow.
          </Role>
          <Role tilt="-rotate-1" photo={photoFor("", "books").src} title="Administering" lead="Every decision leaves a record.">
            Review and approve seller verification submissions directly. Every decision goes to an append-only audit log.
          </Role>
        </div>
      </section>

      {/* CTA */}
      <section className="px-4 sm:px-6">
        <div className="relative mx-auto max-w-page overflow-hidden rounded-4xl bg-brand px-6 py-16 text-brand-on sm:px-14 sm:py-20">
          <span aria-hidden className="absolute -right-16 -top-16 size-72 rounded-full bg-[rgb(var(--accent))]" />
          <span aria-hidden className="absolute -bottom-20 right-1/3 size-56 rotate-12 rounded-4xl border-4 border-brand-on/30" />
          <div className="relative flex flex-col gap-8 md:flex-row md:items-center md:justify-between">
            <div>
              <h2 className="text-5xl font-bold uppercase leading-[0.95] sm:text-[68px]">The next lot is about to open.</h2>
              <p className="mt-4 max-w-lg text-lg text-brand-on/80">A display name, an email address and a password. That's all it takes to start bidding.</p>
            </div>
            <div className="flex shrink-0 flex-wrap gap-3">
              <Link to={signedIn ? "/auctions" : "/register"} className="inline-flex h-[52px] items-center rounded-full bg-brand-on px-7 text-[15px] font-semibold whitespace-nowrap text-brand transition-transform hover:-rotate-2 hover:scale-105">
                {signedIn ? "Go to auctions" : "Create account"} →
              </Link>
              {!signedIn && (
                <Link to="/login" className="inline-flex h-[52px] items-center rounded-full border-2 border-brand-on px-7 text-[15px] font-semibold text-brand-on transition-colors hover:bg-brand-on hover:text-brand">
                  Log in
                </Link>
              )}
            </div>
          </div>
        </div>
        <p className="mx-auto mt-4 max-w-page text-center text-xs text-ink-faint">
          Real-time live auction platform. Photos are Pexels stock images.
        </p>
      </section>
    </div>
  );
}

const STEPS = [
  ["Seller verified", "A UIDAI-signed Aadhaar e-KYC verification comes before the first listing."],
  ["Auction opens", "Watchers see the starting price and whether the reserve has been met."],
  ["Bids are numbered", "Each accepted bid gets the next sequence number and reaches every watcher live."],
  ["The close is protected", `Late bids extend the auction by ${duration(policy.extensionSeconds)} so everyone can answer.`],
  ["Payment is held", `The winning bid plus the ${fee} fee goes into secure escrow. The seller isn't paid yet.`],
  ["Funds are released", "After you confirm receipt, or the protection window passes with no dispute."],
] as const;


function Stat({ value, label, tone }: { value: string; label: string; tone: string }) {
  return (
    <div className={cn("rounded-2xl p-4 transition-transform hover:-rotate-2", tone)}>
      <dt className="sr-only">{label}</dt>
      <dd className="tnum font-display text-2xl font-bold tracking-[-0.03em] sm:text-[28px]">{value}</dd>
      <dd className="mt-1 text-xs font-medium leading-snug opacity-75 sm:text-[13px]">{label}</dd>
    </div>
  );
}

const TILE_TONES = {
  brand: "bg-brand text-brand-on [&_.tile-body]:text-brand-on/80",
  accent: "bg-[rgb(var(--accent))] text-night [&_.tile-body]:text-night/75",
  ink: "bg-ink text-canvas [&_.tile-body]:text-canvas/70",
  soft: "bg-surface-2 text-ink",
} as const;

function Tile({ tone, n, title, className, children }: { tone: keyof typeof TILE_TONES; n: string; title: string; className?: string; children: ReactNode }) {
  return (
    <div className={cn("rounded-3xl p-7 transition-transform duration-300 hover:-translate-y-1 hover:-rotate-[0.6deg]", TILE_TONES[tone], className)}>
      <span className="tnum font-display text-5xl font-bold leading-none opacity-40">{n}</span>
      <h3 className="mt-8 text-2xl font-bold tracking-[-0.02em]">{title}</h3>
      <div className="tile-body mt-2 max-w-xl leading-relaxed text-ink-muted">{children}</div>
    </div>
  );
}

function Role({ photo, title, lead, tilt, children }: { photo: string; title: string; lead: string; tilt: string; children: ReactNode }) {
  return (
    <div className={cn("group overflow-hidden rounded-3xl bg-surface transition-transform duration-300 hover:rotate-0", tilt)}>
      <div className="relative h-48 overflow-hidden">
        <img src={photo} alt="" loading="lazy" className="size-full object-cover grayscale transition duration-500 group-hover:scale-105 group-hover:grayscale-0" />
        <span className="absolute bottom-4 left-5 bg-[rgb(var(--accent))] px-3 py-1 font-display text-sm font-bold uppercase tracking-wide text-night">{title}</span>
      </div>
      <div className="p-6">
        <h3 className="text-xl font-bold leading-snug tracking-[-0.015em]">{lead}</h3>
        <p className="mt-2 leading-relaxed text-ink-muted">{children}</p>
      </div>
    </div>
  );
}

/** Illustrative lots. Labelled as an illustration; the numbers are fixed, not live data. */
function HeroCollage() {
  const bid = 120_000;
  const tiles = [
    { category: "watches", label: "Watches", className: "left-0 top-6 w-[46%] -rotate-[6deg]" },
    { category: "cameras", label: "Cameras", className: "right-0 top-0 w-[50%] rotate-[5deg]" },
    { category: "jewelry", label: "Jewellery", className: "bottom-0 left-[2%] w-[40%] rotate-[3deg]" },
  ];
  return (
    <div className="relative mx-auto aspect-[1/1] w-full max-w-[560px] animate-fade-up [animation-delay:120ms]" role="img" aria-label="Illustration of auction lots and a bid summary">
      {tiles.map((tile) => {
        const photo = photoFor("", tile.category);
        return (
          <div key={tile.category} className={cn("absolute overflow-hidden rounded-3xl border-4 border-white bg-night-2 transition-transform duration-500 hover:rotate-0", tile.className)}>
            <img src={photo.src} alt="" className="aspect-[4/5] w-full object-cover" />
            <span className="absolute left-3 top-3 bg-[rgb(var(--accent))] px-2.5 py-1 text-[11px] font-bold uppercase text-night">{tile.label}</span>
          </div>
        );
      })}

      <div className="absolute bottom-[6%] right-0 w-[60%] min-w-[250px] animate-float rounded-3xl border border-line-strong bg-surface p-5 text-ink shadow-float">
        <div className="flex items-center justify-between">
          <span className="inline-flex items-center gap-1.5 bg-brand px-2.5 py-1 text-xs font-bold uppercase text-brand-on">
            <span className="size-1.5 animate-pulse rounded-full bg-brand-on" /> Live
          </span>
          <span className="text-[11px] font-medium text-ink-faint">Illustration</span>
        </div>
        <p className="mt-3 font-display text-lg font-semibold leading-snug tracking-[-0.015em]">Rangefinder camera, 1957</p>
        <p className="mt-3 text-xs font-medium text-ink-faint">Current bid</p>
        <p className="tnum font-display text-[40px] font-bold leading-none tracking-[-0.04em]">{formatMoney(bid, policy.currency)}</p>
        <div className="mt-4 space-y-1.5 rounded-2xl bg-surface-2 p-3 text-[13px]">
          <Row label="Flat fee if you win" value={`+ ${fee}`} />
          <Row label="Total if you win" value={formatMoney(bid + 1_000 + policy.feeCents, policy.currency)} strong />
        </div>
        <p className="mt-3 text-xs text-ink-muted">Verified seller · <span className="font-semibold text-ink underline">Bid →</span></p>
      </div>

      <div className="absolute left-[16%] top-[-3%] z-10 hidden -rotate-2 bg-[rgb(var(--accent))] p-3 pr-4 text-night sm:block">
        <p className="text-xs font-bold uppercase">Bid #0142 accepted</p>
        <p className="text-xs opacity-70">Sequenced by the server</p>
      </div>
    </div>
  );
}

function Row({ label, value, strong }: { label: string; value: string; strong?: boolean }) {
  return (
    <div className="flex items-center justify-between">
      <span className={strong ? "font-semibold" : "text-ink-muted"}>{label}</span>
      <span className={cn("tnum", strong ? "font-bold" : "font-medium")}>{value}</span>
    </div>
  );
}
