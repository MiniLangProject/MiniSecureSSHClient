/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

#if TARGET_OS == "minux" and defined(MSSSH_TERMINAL)
import app.minux as client
#else
import ui.app as shell
import app.paths as paths
#endif

// @internal
function main(args)
#if TARGET_OS == "minux" and defined(MSSSH_TERMINAL)
  return client.run(args)
#else
  paths.privateDefaults()
  return shell.run(args)
#endif
end function
