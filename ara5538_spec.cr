require "spec"
require "../src/ara5538"

describe Ara5538 do
  it "identifies itself in three languages" do
    Ara5538.summary("en").should contain("ARA 5538")
    Ara5538.summary("pt").should contain("ARA 5538")
    Ara5538.summary("es").should contain("ARA 5538")
  end

  it "has ideas in EN, PT and ES" do
    Ara5538::IDEAS.size.should eq(4)
    Ara5538::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5538.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5538::Task.new("a", true), Ara5538::Task.new("b")]
    Ara5538.tasks_done(tasks).should eq(1)
    guests = [Ara5538::Guest.new("Ana", 1, true), Ara5538::Guest.new("Bob", 2)]
    Ara5538.confirmed_count(guests).should eq(1)
    Ara5538.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5538.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5538::Moment.new("20:00", "toast"), Ara5538::Moment.new("19:00", "arrival")]
    Ara5538.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5538.search_ideas("", "en").size.should eq(4)
    Ara5538.privacy_note("en").should contain("device")
    Ara5538.privacy_note("pt").should contain("aparelho")
    Ara5538.privacy_note("es").should contain("dispositivo")
  end
end
