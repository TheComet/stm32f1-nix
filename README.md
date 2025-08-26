# Nix STM32F1 Example

## Build project with Nix

```sh
nix build
```

Binaries will be in ```./result```

## Enter shell with build environment

```sh
nix develop
```

Now you  can  run  ```make```  to  compile  the  project. Various tools such as
```openocd```  and  ```arm-none-eabi-gdb```  are also available in  the  shell.
