        addi $1, $0, 1        # Start with pattern 0000_0001
        addi $8, $0, 8        # Limit value for wrap (8)

loop:
        sw   $1, 0($0)        # Optional: store for debug / waveform
        add  $1, $1, $1       # Shift left: 1 → 2 → 4 → 8
        beq  $1, $8, reset    # If $1 == 8, wrap
        j    loop             # Otherwise continue loop

reset:
        addi $1, $0, 1        # Wrap back to 1
        j    loop             # Repeat forever


