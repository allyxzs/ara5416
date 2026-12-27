# Command-line demo for ARA 5416 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5416"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5416.summary(lang)
puts Ara5416.privacy_note(lang)
puts
puts "== Ideas =="
Ara5416::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5416.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5416.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5416.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5416::Task.new("venue", true), Ara5416::Task.new("cake")]
guests = [Ara5416::Guest.new("Ana", 1, true), Ara5416::Guest.new("Bob", 1)]
moments = [Ara5416::Moment.new("19:00", "arrival"), Ara5416::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5416.tasks_done(tasks)}/#{tasks.size} (#{Ara5416.progress(Ara5416.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5416.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5416.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5416.budget_share(195.5, guests.size)}"
puts Ara5416.retrospective(moments, lang)
puts Ara5416.welcome("Allyson", lang)
