import { cva, type VariantProps } from "class-variance-authority";

export const btn = cva(
  "group/btn relative inline-flex items-center justify-center gap-2 min-h-11 rounded-full font-semibold tracking-tight transition-[transform,background-color,color,box-shadow] duration-300 active:scale-[0.97] disabled:opacity-50 disabled:pointer-events-none whitespace-nowrap",
  {
    variants: {
      variant: {
        amber: "bg-amber text-amber-foreground elev-1 hover:brightness-105 hover:shadow-soft",
        spruce: "bg-spruce text-spruce-foreground elev-1 hover:bg-spruce/90",
        outline: "border border-current/30 text-current hover:bg-foreground/5",
        ghostLight:
          "border border-spruce-foreground/40 text-spruce-foreground hover:bg-spruce-foreground/10",
        kraft: "bg-kraft text-kraft-foreground hover:brightness-95",
        link: "min-h-0 rounded-none px-0 py-0 link-underline",
      },
      size: {
        sm: "px-4 py-2 text-sm",
        md: "px-6 py-3 text-[0.95rem]",
        lg: "px-8 py-4 text-base",
        icon: "h-11 w-11 p-0",
      },
    },
    defaultVariants: { variant: "spruce", size: "md" },
  },
);
export type BtnProps = VariantProps<typeof btn>;
