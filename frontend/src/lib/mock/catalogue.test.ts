import { describe, expect, it } from "vitest";
import { seedState, topUpCatalogue } from "./seed";

describe("demo catalogue", () => {
  it("has enough listings, with unique ids, to exercise search and every tab", () => {
    const { auctions } = seedState();
    expect(auctions.length).toBeGreaterThanOrEqual(30);
    expect(new Set(auctions.map((a) => a.auction_id)).size).toBe(auctions.length);
    for (const state of ["OPEN", "SCHEDULED", "CLOSED"]) expect(auctions.some((a) => a.state === state)).toBe(true);
    expect(auctions.filter((a) => /vintage/i.test(a.title + a.description)).length).toBeGreaterThanOrEqual(3);
  });

  it("tops up an older stored state without touching existing listings and is idempotent", () => {
    const state = seedState();
    const kept = state.auctions.slice(0, 8);
    state.auctions = kept.map((a) => ({ ...a, title: "Edited by a tester" }));
    state.bids = [];
    topUpCatalogue(state);
    const count = state.auctions.length;
    expect(count).toBeGreaterThanOrEqual(30);
    expect(state.auctions.slice(0, 8).every((a) => a.title === "Edited by a tester")).toBe(true);
    topUpCatalogue(state);
    expect(state.auctions.length).toBe(count);
  });
});
