if __FILE__ == $0
  $dir = File.dirname(File.expand_path(__FILE__))
else
  $dir = ENV["SONIC_PIPER_DIR"]
  assert $dir, "You must set the environment var SONIC_PIPER_DIR to the path of sonic piper" 
end

def piper(voice, text)
  cache_dir = "#{$dir}/.cache"
  sound_cache_dir = "#{cache_dir}/sounds"
  sound_hash = `echo -n "#{voice} #{text}" | sha1sum | awk '{print $1}'`.chomp
  sound_path = "#{sound_cache_dir}/#{sound_hash}.wav" 
  voice_cache_dir = "#{cache_dir}/voices"
  system <<~CMD
    if [ ! -f "#{sound_path}" ]; then
      nix run #{$dir} -- #{$dir} #{voice} #{text}
    fi
  CMD
  
  return sound_path
end

if __FILE__ == $0
  print(piper(ARGV[0], ARGV[1..].join(" ")))
end

