import { useEffect, useState } from 'react'
import UnitCard from './components/UnitCard'
import FactionFilter from './components/FactionFilter'

interface Unit {
  id: number
  name: string
  type: 'ofn' | 'cleansing'
  category: 'hq' | 'troop' | 'elite'
  points: number
  count: number
  abilities?: string[]
}

function App() {
  const [units, setUnits] = useState<Unit[]>([])
  const [faction, setFaction] = useState<'all' | 'ofn' | 'cleansing'>('all')

  useEffect(() => {
    fetch('http://localhost:3001/api/all-units')
      .then((res) => res.json())
      .then(setUnits)
  }, [])

  const filteredUnits = units.filter(
    (u) => faction === 'all' || u.type === faction
  )
  const totalPoints = filteredUnits.reduce(
    (sum, u) => sum + u.points * u.count,
    0
  )

  return (
    <div className="p-6 space-y-6">
      <h1 className="text-3xl font-heading">Army Builder</h1>

      <FactionFilter faction={faction} setFaction={setFaction} />

      <div className="grid gap-4">
        {filteredUnits.map((unit) => (
          <UnitCard
            key={unit.id}
            name={unit.name}
            type={unit.type}
            category={unit.category}
            count={unit.count}
            points={unit.points}
            abilities={unit.abilities}
          />
        ))}
      </div>

      <div className="text-xl font-bold mt-4">Total Points: {totalPoints}</div>
    </div>
  )
}

export default App
