# A sky130 current-steering 1GSPS DAC

An experiment with open source sky130 pdk, trying to remember university lessons on VLSI design.

Results:
- Transistor level simulation of unit current generators
- Octave code to generate input stimulus and output analysis
- SFDR about 60 dB over temperature and process in mismatch simulation

## Spice simulation

Edit sim.spice to refer to your pdk installation and run simulation:

```
cd spice && ngspice sim.spice
```

## Octave simulation


```
cd octave && octave --persist plot_sim_output.m 
```

There is also an INL simulation that can be chosen from make_sim_input.m as well as dynamic element matching can be chosen from a few alternatives.