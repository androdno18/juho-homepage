profile = Profile.first_or_initialize
profile.assign_attributes(
  name: "Juho Kim",
  headline: "Aspiring Developer focused on Ruby on Rails",
  bio: "I am building practical products to become a backend and full-stack engineer."
)
profile.save!

unless profile.photo.attached?
  placeholder = Rails.root.join("app/assets/images/profile-placeholder.svg")
  profile.photo.attach(io: File.open(placeholder), filename: "profile-placeholder.svg", content_type: "image/svg+xml")
end

seed_portfolios = [
  {
    period: "2025.09 - 2026.02",
    title: "Portfolio Homepage",
    main_content: "Built a personal portfolio website with searchable project cards and admin CRUD.",
    tech_stack: "Ruby on Rails 8, SQLite, Docker",
    notes: "Focused on clean structure and test coverage.",
    share_url: "https://example.com/portfolio-home"
  },
  {
    period: "2025.03 - 2025.08",
    title: "Team Study Tracker",
    main_content: "Created a web app for study group task management and activity tracking.",
    tech_stack: "Ruby, Rails, Hotwire",
    notes: "Improved consistency by introducing shared components.",
    share_url: "https://example.com/study-tracker"
  }
]

seed_portfolios.each do |attributes|
  portfolio = Portfolio.find_or_initialize_by(title: attributes[:title], period: attributes[:period])
  portfolio.update!(attributes)
end
