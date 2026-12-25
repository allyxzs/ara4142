# Command-line demo for ARA 4142 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4142"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4142.summary(lang)
puts Ara4142.privacy_note(lang)
puts
puts "== Ideas =="
Ara4142::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4142.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4142.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4142.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4142::Task.new("venue", true), Ara4142::Task.new("cake")]
guests = [Ara4142::Guest.new("Ana", 1, true), Ara4142::Guest.new("Bob", 1)]
moments = [Ara4142::Moment.new("19:00", "arrival"), Ara4142::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4142.tasks_done(tasks)}/#{tasks.size} (#{Ara4142.progress(Ara4142.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4142.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4142.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4142.budget_share(195.5, guests.size)}"
puts Ara4142.retrospective(moments, lang)
puts Ara4142.welcome("Allyson", lang)
