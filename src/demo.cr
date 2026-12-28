# Command-line demo for ARA 5543 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5543"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5543.summary(lang)
puts Ara5543.privacy_note(lang)
puts
puts "== Ideas =="
Ara5543::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5543.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5543.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5543.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5543::Task.new("venue", true), Ara5543::Task.new("cake")]
guests = [Ara5543::Guest.new("Ana", 1, true), Ara5543::Guest.new("Bob", 1)]
moments = [Ara5543::Moment.new("19:00", "arrival"), Ara5543::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5543.tasks_done(tasks)}/#{tasks.size} (#{Ara5543.progress(Ara5543.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5543.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5543.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5543.budget_share(195.5, guests.size)}"
puts Ara5543.retrospective(moments, lang)
puts Ara5543.welcome("Allyson", lang)
