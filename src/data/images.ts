// Sve fotografije i alt tekstovi na jednom mestu — zamenite ih svojim fotografijama.
import hero from "@/assets/hero-rasadnik.webp";
import vocke from "@/assets/kat-vocke.webp";
import cetinari from "@/assets/kat-cetinari.webp";
import siblje from "@/assets/kat-siblje.webp";
import ruze from "@/assets/kat-ruze.webp";
import bilje from "@/assets/kat-bilje.webp";
import porodica from "@/assets/porodica.webp";
import ruke from "@/assets/ruke-zemlja.webp";

export const images = {
  hero: {
    src: hero,
    alt: "Redovi mladih četinara i voćnih sadnica u rasadniku Zlatna Sadnica u jutarnjoj izmaglici",
    w: 1920,
    h: 1088,
  },
  vocke: {
    src: vocke,
    alt: "Mlade sadnice jabuke i trešnje u saksijama, pored korpe sa trešnjama i borovnicama",
    w: 1024,
    h: 1280,
  },
  cetinari: {
    src: cetinari,
    alt: "Stubaste kleke, patuljaste plave smrče i tuje u kontejnerima",
    w: 1024,
    h: 1280,
  },
  siblje: {
    src: siblje,
    alt: "Plave hortenzije, žuta forzicija i oblikovan šimšir u bašti",
    w: 1024,
    h: 1280,
  },
  ruze: {
    src: ruze,
    alt: "Ruže penjačice i glicinija na drvenom luku u večernjem svetlu",
    w: 1024,
    h: 1280,
  },
  bilje: {
    src: bilje,
    alt: "Lavanda, ruzmarin, žalfija i timijan u glinenim saksijama sa kraft etiketama",
    w: 1024,
    h: 1280,
  },
  porodica: {
    src: porodica,
    alt: "Deda i unuk zajedno sade mladu sadnicu u rasadniku",
    w: 1280,
    h: 1536,
  },
  ruke: { src: ruke, alt: "Ruke koje drže plodnu zemlju sa malom zelenom klicom", w: 1280, h: 960 },
} as const;
