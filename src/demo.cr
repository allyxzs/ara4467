# Command-line demo for ARA 4467 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4467"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4467.summary(lang)
puts Ara4467.privacy_note(lang)
puts
puts "== Ideas =="
Ara4467::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4467.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4467.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4467.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4467::Task.new("venue", true), Ara4467::Task.new("cake")]
guests = [Ara4467::Guest.new("Ana", 1, true), Ara4467::Guest.new("Bob", 1)]
moments = [Ara4467::Moment.new("19:00", "arrival"), Ara4467::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4467.tasks_done(tasks)}/#{tasks.size} (#{Ara4467.progress(Ara4467.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4467.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4467.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4467.budget_share(195.5, guests.size)}"
puts Ara4467.retrospective(moments, lang)
puts Ara4467.welcome("Allyson", lang)
