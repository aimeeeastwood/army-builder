interface IconProps {
  faction: 'ofn' | 'cleansing'
}

export default function TroopIcon({ faction }: IconProps) {
  return (
    <div
      className={`w-4 h-4 rounded-full ${
        faction === 'ofn' ? 'bg-blue-300' : 'bg-red-300'
      }`}
    />
  )
}
