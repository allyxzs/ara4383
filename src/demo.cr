# Command-line demo for ARA 4383 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4383"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4383.summary(lang)
puts Ara4383.privacy_note(lang)
puts
puts "== Ideas =="
Ara4383::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4383.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4383.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4383.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4383::Task.new("venue", true), Ara4383::Task.new("cake")]
guests = [Ara4383::Guest.new("Ana", 1, true), Ara4383::Guest.new("Bob", 1)]
moments = [Ara4383::Moment.new("19:00", "arrival"), Ara4383::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4383.tasks_done(tasks)}/#{tasks.size} (#{Ara4383.progress(Ara4383.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4383.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4383.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4383.budget_share(195.5, guests.size)}"
puts Ara4383.retrospective(moments, lang)
puts Ara4383.welcome("Allyson", lang)
