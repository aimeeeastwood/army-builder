import { useEffect, useState } from 'react'

type ValidationRow = {
  Faction: string
  Category: string
  Selected: number
  MinUnits: number
  MaxUnits: number | null
  QuantityStatus: string
  RequiresKeyword: string | null
  MatchingKeyword: number
  KeywordStatus: string
}

export default function ArmyValidationTable() {
  const [rows, setRows] = useState<ValidationRow[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    async function fetchValidation() {
      try {
        const response = await fetch('/api/validateArmy')
        if (!response.ok) throw new Error('Network response was not ok')
        const data: ValidationRow[] = await response.json()
        setRows(data)
      } catch (err: any) {
        setError(err.message || 'Error fetching validation')
      } finally {
        setLoading(false)
      }
    }

    fetchValidation()
  }, [])

  if (loading) return <p>Loading army validation...</p>
  if (error) return <p>Error: {error}</p>

  // Helper function for colors
  const getStatusColor = (status: string) => {
    switch (status) {
      case 'OK':
        return 'bg-green-200'
      case 'TOO FEW':
        return 'bg-red-200'
      case 'TOO MANY':
        return 'bg-yellow-200'
      case 'MISSING REQUIRED KEYWORD':
        return 'bg-red-300'
      default:
        return ''
    }
  }

  return (
    <table className="border-collapse border border-gray-400 w-full text-center">
      <thead>
        <tr>
          <th className="border border-gray-400 p-2">Faction</th>
          <th className="border border-gray-400 p-2">Category</th>
          <th className="border border-gray-400 p-2">Selected</th>
          <th className="border border-gray-400 p-2">Min</th>
          <th className="border border-gray-400 p-2">Max</th>
          <th className="border border-gray-400 p-2">Quantity Status</th>
          <th className="border border-gray-400 p-2">Required Keyword</th>
          <th className="border border-gray-400 p-2">Matching Keyword</th>
          <th className="border border-gray-400 p-2">Keyword Status</th>
        </tr>
      </thead>
      <tbody>
        {rows.map((row, idx) => (
          <tr key={idx}>
            <td className="border border-gray-400 p-2">{row.Faction}</td>
            <td className="border border-gray-400 p-2">{row.Category}</td>
            <td className="border border-gray-400 p-2">{row.Selected}</td>
            <td className="border border-gray-400 p-2">{row.MinUnits}</td>
            <td className="border border-gray-400 p-2">
              {row.MaxUnits ?? '-'}
            </td>
            <td
              className={`border border-gray-400 p-2 ${getStatusColor(
                row.QuantityStatus
              )}`}
            >
              {row.QuantityStatus}
            </td>
            <td className="border border-gray-400 p-2">
              {row.RequiresKeyword ?? '-'}
            </td>
            <td className="border border-gray-400 p-2">
              {row.MatchingKeyword}
            </td>
            <td
              className={`border border-gray-400 p-2 ${getStatusColor(
                row.KeywordStatus
              )}`}
            >
              {row.KeywordStatus}
            </td>
          </tr>
        ))}
      </tbody>
    </table>
  )
}
