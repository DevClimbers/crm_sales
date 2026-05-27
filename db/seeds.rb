User.find_or_create_by!(email: ENV.fetch("ADMIN_EMAIL", "admin@example.com")) do |u|
  u.password = ENV.fetch("ADMIN_PASSWORD", "changeme123")
  u.password_confirmation = ENV.fetch("ADMIN_PASSWORD", "changeme123")
end

SearchConfig.current

stages = [
  { position: 1, name: "Nuevo",             color: "#6366f1", is_final: false },
  { position: 2, name: "Revisado",           color: "#8b5cf6", is_final: false },
  { position: 3, name: "Contactado",         color: "#f59e0b", is_final: false },
  { position: 4, name: "Llamada Agendada",   color: "#f97316", is_final: false },
  { position: 5, name: "Propuesta Enviada",  color: "#3b82f6", is_final: false },
  { position: 6, name: "En Negociación",     color: "#10b981", is_final: false },
  { position: 7, name: "Ganado",             color: "#22c55e", is_final: true  },
  { position: 8, name: "Perdido",            color: "#ef4444", is_final: true  },
  { position: 9, name: "Pausado",            color: "#6b7280", is_final: false },
]

stages.each do |attrs|
  stage = PipelineStage.find_or_initialize_by(position: attrs[:position])
  stage.assign_attributes(attrs)
  stage.save!
end

if Rails.env.development?
  stage      = PipelineStage.first
  stage_2    = PipelineStage.second
  stage_3    = PipelineStage.third

  prospects_data = [
    { place_id: "test_001", name: "Tacos El Gordo",        city: "Monterrey", stage: stage,   website: nil,                            phone: "+52 81 1234 5678", category: "Restaurantes" },
    { place_id: "test_002", name: "Ferretería La Paloma",  city: "Monterrey", stage: stage,   website: "http://ferreteria-paloma.com", phone: "+52 81 2345 6789", category: "Ferreterías" },
    { place_id: "test_003", name: "Taller Mecánico Pérez", city: "Guadalajara", stage: stage_2, website: "http://tallerperez.mx",        phone: "+52 33 3456 7890", category: "Talleres" },
    { place_id: "test_004", name: "Salón de Belleza Glow", city: "Guadalajara", stage: stage_2, website: "https://salonglow.com",        phone: "+52 33 4567 8901", category: "Salones" },
    { place_id: "test_005", name: "Panadería El Trigo",    city: "CDMX",       stage: stage_3, website: nil,                            phone: "+52 55 5678 9012", category: "Panaderías" },
  ]

  prospects_data.each do |data|
    Prospect.find_or_create_by!(google_maps_place_id: data[:place_id]) do |p|
      p.business_name   = data[:name]
      p.city            = data[:city]
      p.pipeline_stage  = data[:stage]
      p.website_url     = data[:website]
      p.phone           = data[:phone]
      p.category        = data[:category]
      p.source          = "google_maps"
      p.found_at        = rand(1..14).days.ago
    end
  end

  puts "Dev seeds: #{Prospect.count} prospectos creados"
end

puts "Seed completo: #{User.count} usuario, #{PipelineStage.count} etapas, #{SearchConfig.count} config"
