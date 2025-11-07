// /client/src/components/Controls.tsx
interface Props {
  onAddUnit: () => void
  onRemoveUnit: () => void
  onFactionChange: (factionId: number) => void
}

export default function Controls({
  onAddUnit,
  onRemoveUnit,
  onFactionChange,
}: Props) {
  return (
    <div className="flex gap-4 my-4">
      <button
        className="px-4 py-2 bg-blue-600 text-white hover:bg-blue-500 rounded"
        onClick={onAddUnit}
      >
        Add Unit
      </button>
      <button
        className="px-4 py-2 bg-red-600 text-white hover:bg-red-500 rounded"
        onClick={onRemoveUnit}
      >
        Remove Unit
      </button>
      <select
        className="px-4 py-2 rounded"
        onChange={(e) => onFactionChange(Number(e.target.value))}
      >
        <option value={1}>OFN</option>
        <option value={2}>Cleansing Light</option>
      </select>
    </div>
  )
}
