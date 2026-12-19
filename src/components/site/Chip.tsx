import { cn } from "@/lib/utils";

export function Chip({
  active,
  onClick,
  children,
}: {
  active: boolean;
  onClick: () => void;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-pressed={active}
      className={cn(
        "inline-flex min-h-11 shrink-0 items-center rounded-full border px-4 text-sm font-semibold transition-colors",
        active
          ? "border-spruce bg-spruce text-spruce-foreground"
          : "border-border bg-card hover:border-olive",
      )}
    >
      {children}
    </button>
  );
}
