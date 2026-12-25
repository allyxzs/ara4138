# Command-line demo for ARA 4138 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4138"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4138.summary(lang)
puts Ara4138.privacy_note(lang)
puts
puts "== Ideas =="
Ara4138::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4138.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4138.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4138.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4138::Task.new("venue", true), Ara4138::Task.new("cake")]
guests = [Ara4138::Guest.new("Ana", 1, true), Ara4138::Guest.new("Bob", 1)]
moments = [Ara4138::Moment.new("19:00", "arrival"), Ara4138::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4138.tasks_done(tasks)}/#{tasks.size} (#{Ara4138.progress(Ara4138.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4138.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4138.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4138.budget_share(195.5, guests.size)}"
puts Ara4138.retrospective(moments, lang)
puts Ara4138.welcome("Allyson", lang)
