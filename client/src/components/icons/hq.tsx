interface IconProps {
  faction: 'ofn' | 'cleansing'
}

export default function HQIcon({ faction }: IconProps) {
  return (
    <div
      className={`w-6 h-6 rounded-full ${
        faction === 'ofn' ? 'bg-blue-500' : 'bg-red-500'
      }`}
    />
  )
}
