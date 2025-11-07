// /client/src/components/ArmyTable.tsx
import { ValidationRow, FactionTheme } from '../types'

interface Props {
  rows: ValidationRow[]
  theme: FactionTheme
}

export default function ArmyTable({ rows, theme }: Props) {
  const getStatusColor = (status: string) => {
    switch (status) {
      case 'OK':
        return 'bg-green-200'
      case 'TOO FEW':
        return 'bg-red-400'
      case 'TOO MANY':
        return 'bg-yellow-300'
      case 'MISSING REQUIRED KEYWORD':
        return 'bg-red-600 text-white'
      default:
        return ''
    }
  }

  return (
    <table className={`border-collapse w-full text-center ${theme.text}`}>
      <thead className={theme.accent}>
        <tr>
          <th className="p-2 border">Faction</th>
          <th className="p-2 border">Category</th>
          <th className="p-2 border">Selected</th>
          <th className="p-2 border">Min</th>
          <th className="p-2 border">Max</th>
          <th className="p-2 border">Quantity Status</th>
          <th className="p-2 border">Required Keyword</th>
          <th className="p-2 border">Matching Keyword</th>
          <th className="p-2 border">Keyword Status</th>
        </tr>
      </thead>
      <tbody className={theme.background}>
        {rows.map((row, idx) => (
          <tr key={idx} className="hover:opacity-90 transition">
            <td className="border p-2">{row.faction}</td>
            <td className="border p-2">{row.category}</td>
            <td className="border p-2">{row.selected}</td>
            <td className="border p-2">{row.minUnits}</td>
            <td className="border p-2">{row.maxUnits ?? '-'}</td>
            <td className={`border p-2 ${getStatusColor(row.quantityStatus)}`}>
              {row.quantityStatus}
            </td>
            <td className="border p-2">{row.requiresKeyword ?? '-'}</td>
            <td className="border p-2">{row.matchingKeyword}</td>
            <td className={`border p-2 ${getStatusColor(row.keywordStatus)}`}>
              {row.keywordStatus}
            </td>
          </tr>
        ))}
      </tbody>
    </table>
  )
}
