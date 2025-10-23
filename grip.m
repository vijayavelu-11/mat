import simscape.Value;

% Basic parameters
nFingers = 2; % number of fingers
palm = Value([8 40],'mm');
seg = Value([30 8; 30 6; 40 5],'mm');
tipR = Value(9,'mm');
angles = Value([-30 30 25],'deg');
clr = [0 0 .7; .5 .4 0; .8 .6 0; 1 .9 0; 1 1 1];

% Create and visualize gripper
[g, op] = robotGripper(nFingers, palm, seg, tipR, angles, clr);
cmb = compile(g);
visualize(cmb, computeState(cmb, op), 'GripperView');

% Optional: create Simulink model
makeBlockDiagram(g, op, 'GripperSim');
