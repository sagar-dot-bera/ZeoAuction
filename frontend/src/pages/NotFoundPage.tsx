import { ButtonLink } from "@/components/ui";

export function NotFoundPage() {
  return (
    <div className="mx-auto max-w-page px-4 py-20 text-center sm:px-6">
      <p className="font-display text-[clamp(7rem,28vw,18rem)] font-bold leading-none tracking-[-0.05em] text-transparent [-webkit-text-stroke:3px_rgb(var(--ink))]">404</p>
      <h1 className="mt-2 inline-block -rotate-2 bg-[rgb(var(--accent))] px-3 text-3xl font-bold uppercase text-night sm:text-5xl">Page not found</h1>
      <p className="mx-auto mt-6 max-w-md text-ink-muted">The page you're looking for doesn't exist or has moved.</p>
      <div className="mt-8">
        <ButtonLink to="/auctions" size="lg">Browse auctions →</ButtonLink>
      </div>
    </div>
  );
}
