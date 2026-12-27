# Command-line demo for ARA 5259 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5259"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5259.summary(lang)
puts Ara5259.privacy_note(lang)
puts
puts "== Ideas =="
Ara5259::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5259.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5259.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5259.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5259::Task.new("venue", true), Ara5259::Task.new("cake")]
guests = [Ara5259::Guest.new("Ana", 1, true), Ara5259::Guest.new("Bob", 1)]
moments = [Ara5259::Moment.new("19:00", "arrival"), Ara5259::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5259.tasks_done(tasks)}/#{tasks.size} (#{Ara5259.progress(Ara5259.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5259.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5259.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5259.budget_share(195.5, guests.size)}"
puts Ara5259.retrospective(moments, lang)
puts Ara5259.welcome("Allyson", lang)
