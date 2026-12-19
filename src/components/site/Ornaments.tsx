import { cn } from "@/lib/utils";

export function TreeRings({ className }: { className?: string }) {
  const rings = Array.from({ length: 14 }, (_, i) => i);
  return (
    <svg
      viewBox="0 0 400 400"
      className={cn("pointer-events-none", className)}
      aria-hidden="true"
      fill="none"
    >
      {rings.map((i) => {
        const r = 12 + i * 13.5;
        const wob = (i % 3) * 2.5;
        return (
          <path
            key={i}
            stroke="currentColor"
            strokeWidth={i % 4 === 0 ? 1.4 : 0.7}
            opacity={0.9 - i * 0.04}
            d={`M ${200 - r} 200 C ${200 - r} ${200 - r - wob}, ${200 + r + wob} ${200 - r}, ${200 + r} 200 S ${200 - r + wob} ${200 + r + wob}, ${200 - r} 200 Z`}
          />
        );
      })}
      <path d="M200 200 L 330 120" stroke="currentColor" strokeWidth="0.8" opacity="0.5" />
    </svg>
  );
}

export function Leaf({ className }: { className?: string }) {
  return (
    <svg
      viewBox="0 0 60 100"
      className={cn("pointer-events-none", className)}
      aria-hidden="true"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.3"
      strokeLinecap="round"
    >
      <path d="M30 98 C 30 70, 30 40, 30 6" />
      <path d="M30 8 C 6 24, 4 58, 30 80 C 56 58, 54 24, 30 8 Z" />
      {[24, 36, 48, 60].map((y) => (
        <g key={y}>
          <path d={`M30 ${y + 8} L ${14} ${y}`} />
          <path d={`M30 ${y + 8} L ${46} ${y}`} />
        </g>
      ))}
    </svg>
  );
}

export function Sprig({ className }: { className?: string }) {
  return (
    <svg
      viewBox="0 0 160 60"
      className={cn("pointer-events-none", className)}
      aria-hidden="true"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.2"
      strokeLinecap="round"
    >
      <path d="M4 50 C 50 40, 100 30, 156 10" />
      {[30, 60, 90, 120].map((x, i) => (
        <g key={x}>
          <path d={`M${x} ${44 - i * 8} c 4 -12 14 -16 20 -16 c -2 10 -10 16 -20 16Z`} />
          <path d={`M${x + 6} ${46 - i * 8} c 8 6 18 6 22 2 c -8 -6 -16 -6 -22 -2Z`} />
        </g>
      ))}
    </svg>
  );
}

/** Organski talas između sekcija. Boja = currentColor (boja naredne sekcije). */
export function Wave({ className, flip }: { className?: string; flip?: boolean }) {
  return (
    <svg
      viewBox="0 0 1440 80"
      preserveAspectRatio="none"
      className={cn("block w-full h-[clamp(28px,5vw,80px)]", flip && "rotate-180", className)}
      aria-hidden="true"
    >
      <path
        fill="currentColor"
        d="M0 48 C 220 10, 420 78, 720 44 S 1180 6, 1440 40 L 1440 80 L 0 80 Z"
      />
    </svg>
  );
}

export function Signature({
  className,
  name = "Saša Nastić",
}: {
  className?: string;
  name?: string;
}) {
  return (
    <span className={cn("hand text-3xl text-olive", className)} aria-label={`Potpis: ${name}`}>
      {name}
    </span>
  );
}
