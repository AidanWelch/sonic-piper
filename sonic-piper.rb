if __FILE__ == $0
  $dir = ARGV[0]
  require "digest"
else
  $dir = ENV["SONIC_PIPER_DIR"]
  assert $dir, "You must set the environment var SONIC_PIPER_DIR to the path of sonic piper" 
end

def piper(voice, text)
  cache_dir = "#{$dir}/.cache"
  sound_cache_dir = "#{cache_dir}/sounds"
  sound_hash = nil
  if __FILE__ == $0
    sound_hash = Digest::SHA1.hexdigest("#{voice} #{text}")
  else
    sound_hash = `python3 #{$hash_helper_dir}/hash_helper.py #{voice} #{text}`[0..-2]
  end
  sound_path = "#{sound_cache_dir}/#{sound_hash}.wav" 
  voice_cache_dir = "#{cache_dir}/voices"
  system <<~CMD
    mkdir -p #{cache_dir}
    mkdir -p #{voice_cache_dir}
    mkdir -p #{sound_cache_dir}

    python3 -m piper.download_voices #{voice} --data-dir #{voice_cache_dir} &>/dev/null

    if [ ! -f "#{sound_path}" ]; then
      python3 -m piper -m #{voice} --data-dir #{voice_cache_dir} -f #{sound_path} -- '#{text}'
    fi
  CMD
  
  return sound_path
end

if __FILE__ == $0
  print(piper(ARGV[1], ARGV[2..].join(" ")))
end

