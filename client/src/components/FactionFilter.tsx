interface FactionFilterProps {
  faction: 'all' | 'ofn' | 'cleansing'
  setFaction: (faction: 'all' | 'ofn' | 'cleansing') => void
}

export default function FactionFilter({
  faction,
  setFaction,
}: FactionFilterProps) {
  return (
    <div className="mb-4">
      <label className="mr-2 font-bold">Filter by Faction:</label>
      <select
        value={faction}
        onChange={(e) =>
          setFaction(e.target.value as 'all' | 'ofn' | 'cleansing')
        }
        className="p-1 border rounded"
      >
        <option value="all">All</option>
        <option value="ofn">Oceanic Federal Navy</option>
        <option value="cleansing">Cleansing Light</option>
      </select>
    </div>
  )
}
