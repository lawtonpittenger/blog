# Ruby 3.2 removed the legacy taint-checking API (Object#tainted?/#untaint).
# liquid 4.0.3, pinned transitively by the github-pages gem to match
# GitHub's actual Pages build environment, still calls it on every value
# (strings, arrays, hashes, ...) while rendering templates. No-op shim so
# local builds work on current Ruby. Loaded via RUBYOPT by bin/serve and
# bin/build, not required anywhere else.
unless Object.method_defined?(:tainted?)
  class Object
    def tainted?
      false
    end

    def untaint
      self
    end
  end
end
