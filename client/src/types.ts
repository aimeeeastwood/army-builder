// /client/src/types.ts
export interface Unit {
  id: number
  factionId: number
  name: string
  category: string
  points: number
  cc: number
  bs: number
  de: number
  fw: number
  w: number
  wip: number
  s: number
  mov: string
  equipment: string
  specialRules: string[]
}

export interface ValidationRow {
  faction: string
  category: string
  selected: number
  minUnits: number
  maxUnits: number | null
  quantityStatus: string
  requiresKeyword: string | null
  matchingKeyword: number
  keywordStatus: string
}

export interface FactionTheme {
  background: string
  text: string
  accent: string
  highlight: string
}
