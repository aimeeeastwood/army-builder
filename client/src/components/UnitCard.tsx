import { useState } from 'react'
import HQIcon from './icons/hq'
import TroopIcon from './icons/troop'
import EliteIcon from './icons/elite'

interface UnitCardProps {
  name: string
  type: 'ofn' | 'cleansing'
  category: 'hq' | 'troop' | 'elite'
  points: number
  count: number
  abilities?: string[]
}

export default function UnitCard({
  name,
  type,
  category,
  points,
  count,
  abilities,
}: UnitCardProps) {
  const [showTooltip, setShowTooltip] = useState(false)

  // Tailwind classes for faction card styling
  const cardClass =
    type === 'ofn'
      ? 'bg-blue-100 border border-blue-400'
      : 'bg-red-100 border border-red-400'

  const Icon =
    category === 'hq' ? HQIcon : category === 'troop' ? TroopIcon : EliteIcon

  return (
    <div
      className={`${cardClass} flex items-center justify-between p-4 rounded-lg shadow hover:scale-105 transition-transform relative group`}
      onMouseEnter={() => setShowTooltip(true)}
      onMouseLeave={() => setShowTooltip(false)}
    >
      {/* Left side: icon + name */}
      <div className="flex items-center space-x-3">
        <Icon faction={type} />
        <div className="text-gray-800 font-semibold text-lg">{name}</div>
      </div>

      {/* Right side: count + points */}
      <div className="text-right text-gray-700">
        <div>Count: {count}</div>
        <div>Points: {points}</div>
      </div>

      {/* Tooltip for abilities */}
      {abilities && abilities.length > 0 && (
        <div
          className={`absolute top-full mt-2 left-1/2 -translate-x-1/2 w-52 p-2 bg-gray-800 text-white text-sm rounded shadow-lg opacity-0 group-hover:opacity-100 transition-opacity z-10`}
        >
          <strong>Abilities:</strong>
          <ul className="list-disc list-inside mt-1">
            {abilities.map((ab, i) => (
              <li key={i}>{ab}</li>
            ))}
          </ul>
        </div>
      )}
    </div>
  )
}
