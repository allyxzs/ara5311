# Command-line demo for ARA 5311 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5311"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5311.summary(lang)
puts Ara5311.privacy_note(lang)
puts
puts "== Ideas =="
Ara5311::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5311.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5311.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5311.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5311::Task.new("venue", true), Ara5311::Task.new("cake")]
guests = [Ara5311::Guest.new("Ana", 1, true), Ara5311::Guest.new("Bob", 1)]
moments = [Ara5311::Moment.new("19:00", "arrival"), Ara5311::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5311.tasks_done(tasks)}/#{tasks.size} (#{Ara5311.progress(Ara5311.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5311.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5311.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5311.budget_share(195.5, guests.size)}"
puts Ara5311.retrospective(moments, lang)
puts Ara5311.welcome("Allyson", lang)
