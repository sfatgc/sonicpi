use_bpm :link

use_midi_defaults port: "usb_midi_interface"

SCALE = :f


PATTERN = {
  :drum1  => "x---x---x---x---",
  :drum2  => "--x---x---x---x-",
  :drum3  => "----x--x-----x-x",
  :drum4  => "--x-x------x-x--",
  :drum5  => "-x-x-x-x-x-x-x-x",
  :drum6  => "------x-x-x-----",
  :bass1  => "-x-xx--xx--xx-xx",
  :synth1 => "x----x----x--x--",
  :synth2 => "-x-x--------x---",
}

def play_notes(steps, midi_channel)
  current_step = 0
  16.times do |index|
    step = steps[current_step]
    
    midi note(:c3), sustain: 0.25, port: "usb_midi_interface", channel: midi_channel if step !='-'
    
    current_step = (current_step + 1) % steps.length
    
    sleep 0.25
  end
  return current_step
end

live_loop :drum1 do
  link
  drum1_step = play_notes(PATTERN[:drum1], 1)
end

live_loop :drum2 do
  link
  play_notes(PATTERN[:drum2], 2)
end

live_loop :drum3 do
  link
  play_notes(PATTERN[:drum3], 3)
end

live_loop :drum4 do
  link
  play_notes(PATTERN[:drum4], 4)
end

live_loop :drum5 do
  link
  play_notes(PATTERN[:drum5], 5)
end

live_loop :drum6 do
  link
  play_notes(PATTERN[:drum6], 6)
end

live_loop :bass1 do
  link
  play_notes(PATTERN[:bass1], 7)
end

live_loop :synth1 do
  link
  play_notes(PATTERN[:synth1], 8)
end

live_loop :synth2 do
  link
  play_notes(PATTERN[:synth2], 9)
end
