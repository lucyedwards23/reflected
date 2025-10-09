# Clear out existing data to avoid duplicates if you run this multiple times
AccessNeed.destroy_all
IePgoal.destroy_all
EducationLevel.destroy_all

puts "Seeding database with initial data..."

# Create Access Needs
AccessNeed.create!([
  { name: 'Autism Spectrum Disorder (ASD)' },
  { name: 'Attention-Deficit/Hyperactivity Disorder (ADHD)' },
  { name: 'Dyslexia' },
  { name: 'Dyscalculia' },
  { name: 'Auditory Processing Disorder' }
])

# Create IEP Goals
IePgoal.create!([
  { name: 'Improve Reading Comprehension' },
  { name: 'Increase Time on Task' },
  { name: 'Develop Social Skills' },
  { name: 'Improve Written Expression' },
  { name: 'Master Basic Math Facts' }
])

# Create Education Levels
EducationLevel.create!([
  { name: 'Early Years (Ages 0-5)' },
  { name: 'Primary (Ages 5-11)' },
  { name: 'Secondary (Ages 11-16)' },
  { name: 'Post-16 / College' }
])

puts "Seeding complete!"