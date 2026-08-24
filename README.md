# Sonic-Piper

A simple wrapper of piper-tts for use in sonic pi(and on nix if you want)

# Example usage:

The wrapper will attempt to automatically download a model when you request it,
but this can take a while and if you or sonic-pi cancel it the model will be
half-download and broken in your .cache/voices folder- so you must manually
delete it.  For this reason its usually best to download the voice models
manually(if on Nix do this in `nix develop`):

```sh
# To list the voice model options
python3 -m piper.download_voices
# To download "en_US-lessac-medium" for example
python3 -m piper.download_voices en_US-lessac-medium --data-dir .cache/voices
```

Whether on nix or not, just clone the repo, set the environment variable, and
call the appropriate run_file(run `sonic-piper-nix.rb` on nix, `sonic-piper.rb`
otherwise):

```rb
ENV["SONIC_PIPER_DIR"] = "~/sonic-piper"
run_file("~/sonic-piper/sonic-piper.rb")
sample piper "en_US-lessac-medium", "Hello World"
```
