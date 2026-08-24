# Sonic-Piper

A simple wrapper of piper-tts for use in sonic pi(and on nix if you want)

# Example usage:

Whether on nix or not, just clone the repo, set the environment variable, and
call the appropriate run_file(run `sonic-piper-nix.rb` on nix, `sonic-piper.rb`
otherwise):

```rb
ENV["SONIC_PIPER_DIR"] = "~/sonic-piper"
run_file("~/sonic-piper/sonic-piper.rb")
sample piper "en_US-lessac-medium", "Hello World"
```
