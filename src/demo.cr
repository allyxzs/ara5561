# Command-line demo for ARA 5561 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5561"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5561.summary(lang)
puts Ara5561.privacy_note(lang)
puts
puts "== Ideas =="
Ara5561::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5561.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5561.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5561.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5561::Task.new("venue", true), Ara5561::Task.new("cake")]
guests = [Ara5561::Guest.new("Ana", 1, true), Ara5561::Guest.new("Bob", 1)]
moments = [Ara5561::Moment.new("19:00", "arrival"), Ara5561::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5561.tasks_done(tasks)}/#{tasks.size} (#{Ara5561.progress(Ara5561.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5561.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5561.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5561.budget_share(195.5, guests.size)}"
puts Ara5561.retrospective(moments, lang)
puts Ara5561.welcome("Allyson", lang)
