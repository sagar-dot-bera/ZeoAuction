import type { CSSProperties } from "react";
import { cn } from "@/lib/cn";

/* Abstract flat shapes (rings, discs, squares, a triangle) that sit behind content and keep moving.
   Pure decoration: aria-hidden, pointer-events-none, no gradients. `tone="night"` is for dark bands.
   Colors read the CSS variables directly and the motion classes live in index.css, so neither
   depends on the Tailwind config being reloaded. */
export function Shapes({ tone = "light", className }: { tone?: "light" | "night"; className?: string }) {
  const night = tone === "night";
  const ring = night ? "border-white/25" : "border-ink/25";
  const brand = night ? "bg-[rgb(var(--brand)/0.55)]" : "bg-[rgb(var(--brand)/0.22)]";
  const accent = night ? "bg-[rgb(var(--accent)/0.5)]" : "bg-[rgb(var(--accent))]";
  const r = (deg: number): CSSProperties => ({ ["--r" as string]: `${deg}deg` });
  return (
    <div aria-hidden className={cn("pointer-events-none absolute inset-0 overflow-hidden", className)}>
      <span className={cn("shape-spin absolute -right-28 -top-28 size-[30rem] rounded-full border-2", ring)} />
      <span className={cn("shape-bob absolute right-[8%] top-28 size-36 rounded-full", brand)} />
      <span style={r(12)} className={cn("shape-drift absolute -left-20 bottom-8 size-72 rounded-4xl [animation-delay:-5s]", accent)} />
      <span style={r(45)} className={cn("shape-spin absolute bottom-1/4 right-1/3 size-28 border-2 [animation-duration:25s]", ring)} />
      <span className={cn("shape-bob absolute left-1/3 top-14 size-5 rounded-full [animation-delay:-2s]", night ? "bg-[rgb(var(--accent))]" : "bg-[rgb(var(--brand))]")} />
      <span
        style={{ clipPath: "polygon(50% 0, 100% 100%, 0 100%)" }}
        className={cn("shape-drift absolute right-[18%] bottom-12 h-32 w-36 [animation-delay:-8s]", brand)}
      />
      <span className={cn("shape-bob absolute left-[12%] top-1/2 size-12 rounded-full border-4 [animation-delay:-4s]", ring)} />
    </div>
  );
}
