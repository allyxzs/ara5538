# Command-line demo for ARA 5538 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5538"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5538.summary(lang)
puts Ara5538.privacy_note(lang)
puts
puts "== Ideas =="
Ara5538::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5538.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5538.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5538.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5538::Task.new("venue", true), Ara5538::Task.new("cake")]
guests = [Ara5538::Guest.new("Ana", 1, true), Ara5538::Guest.new("Bob", 1)]
moments = [Ara5538::Moment.new("19:00", "arrival"), Ara5538::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5538.tasks_done(tasks)}/#{tasks.size} (#{Ara5538.progress(Ara5538.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5538.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5538.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5538.budget_share(195.5, guests.size)}"
puts Ara5538.retrospective(moments, lang)
puts Ara5538.welcome("Allyson", lang)
