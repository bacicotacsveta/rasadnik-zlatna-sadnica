import { createFileRoute, redirect } from "@tanstack/react-router";

// /admin nema svoju stranicu — vodi na prvu stavku menija.
export const Route = createFileRoute("/admin/")({
  beforeLoad: () => {
    throw redirect({ to: "/admin/sadnice" });
  },
});
