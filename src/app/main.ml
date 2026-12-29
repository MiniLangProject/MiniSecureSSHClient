/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Entry point of the desktop client.
import ui.app as shell
import app.paths as paths

// @internal
function main(args)
  paths.privateDefaults()
  return shell.run(args)
end function
