# Command-line demo for ARA 4026 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4026"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4026.summary(lang)
puts Ara4026.privacy_note(lang)
puts
puts "== Ideas =="
Ara4026::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4026.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4026.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4026.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4026::Task.new("venue", true), Ara4026::Task.new("cake")]
guests = [Ara4026::Guest.new("Ana", 1, true), Ara4026::Guest.new("Bob", 1)]
moments = [Ara4026::Moment.new("19:00", "arrival"), Ara4026::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4026.tasks_done(tasks)}/#{tasks.size} (#{Ara4026.progress(Ara4026.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4026.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4026.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4026.budget_share(195.5, guests.size)}"
puts Ara4026.retrospective(moments, lang)
puts Ara4026.welcome("Allyson", lang)
