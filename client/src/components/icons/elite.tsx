interface IconProps {
  faction: 'ofn' | 'cleansing'
}

export default function EliteIcon({ faction }: IconProps) {
  return (
    <div
      className={`w-5 h-5 rounded-full border-2 ${
        faction === 'ofn' ? 'border-blue-700' : 'border-red-700'
      }`}
    />
  )
}
