ENTRY(cp905_capture_hook)
SECTIONS
{
  . = 0x0006e500;
  .text : {
    KEEP(*(.text.entry))
    *(.text*)
    *(.rodata*)
  }
  /DISCARD/ : { *(.comment*) *(.ARM.attributes*) *(.note*) }
}
