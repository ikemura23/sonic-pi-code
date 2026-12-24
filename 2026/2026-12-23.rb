osc_send "localhost", 41234, "/scene", "moonsea"

use_bpm 63

live_loop :met do
  sleep 0.5
end

live_loop :bd, sync: :met do
  sample :bd_tek, cutoff: 130, amp: 1.3
  sleep 0.5
end

live_loop :hhc1, sync: :met do
  with_fx :hpf, cutoff: 100, amp: 1.2 do
    sample :drum_cymbal_closed, amp: 0.2 , rate: 1
    sleep 0.125
    sample :drum_cymbal_closed, amp: 0.2, rate: 1
    sleep 0.125
    sample :drum_cymbal_closed, amp: 1.2, rate: 1
    sleep 0.125
    sample :drum_cymbal_closed, amp: 0.2, rate: 1
    sleep 0.125
  end
end

live_loop :snare_loop, sync: :met do
  ##| stop
  co = 100
  at = 0.00
  r=4
  a=1

  sleep 0.5

  sample :sn_generic, rate: r+1, cutoff: 90, amp: a, attack: at
  sample :sn_generic, rate: r, start: 0.02, cutoff: co, pan: 0.2, amp: a, attack: at

  sleep 0.5
end

live_loop :bass_loop, sync: :bd do
  ##| stop
  note = :C2
  ##| stop
  with_fx :reverb do
    use_synth :fm
    use_synth_defaults release: 0.3, amp: 1, attack_level: 1.2

    ##| play note
    ##| sleep 0.125
    play note
    sleep 0.25
    play note+7
    sleep 0.25

    play note+12
    sleep 0.125
    play note +5
    sleep 0.25
    play note
    sleep 0.25

    play note +12
    sleep 0.25
    play note
    sleep 0.25

    play note +5
    sleep 0.125
    play note
    sleep 0.25
  end
end

live_loop :mero1, sync: :met do
  ##| stop
  use_synth :dsaw
  c = chord(:eb3, :m7)
  pat = "x--- ---- -y-- ---- x--- ---- -y-- -z--"

  with_fx :reverb, mix: 0.5, room: 0.5, amp: 0.8  do
    with_fx :krush, mix: 0.1 do
      with_fx :lpf, cutoff: 120, mix: 0.7 do
        with_fx :wobble, phase: 0.25, wave: 0, mix: 0 do
          pat.delete(" ").each_char do |step|
            case step
            when "x" then play c, release: 0.375
            when "y" then play c+1, release: 0.25
            when "z" then play c+2, release: 0.25
            end
            sleep 0.125
          end
        end
      end
    end
  end
end

live_loop :chorus, sync: :met do
  stop
  use_synth :dtri
  with_fx :hpf, cutoff: 70, mix: 0.7 do
    with_fx :lpf, cutoff: 70, mix: 0.7 do
      play chord(:eb4, :m7, invert: 0), sustain: 3.5, attack: 0.1, amp: 0.2
      sleep 4
    end
  end
end

# ---- sample ----
live_loop :sample, sync: :met do
  ##| stop
  sample :tbd_voctone
  sleep 4
end

# ---- noise -----
live_loop :name, sync: :met do
  ##| stop
  use_synth :noise
  sleep 3.5

  with_fx :lpf, mix: 0.4 do
    play :c4, sustain: 0.5, release: 0,amp: 0.3
    sleep 0.5
  end
end
