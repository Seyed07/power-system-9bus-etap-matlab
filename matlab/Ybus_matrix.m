function Ybus = Ybus_matrix()
%         |  From |  To   |   R      |   X     |     Y     |  X'mer  |
%         |  Bus  | Bus   |  pu      |  pu     |     pu    | TAP (a) |
linedata = [  1      2       0.0170     0.0920      0.17     16.5/230    
              2      3       0.0529     0.44965     0.17        1
              2      4       0.08993    0.48668     0.17        1
              3      6       0.16928    0.85169     0.17        1
              4      8       0.20631    0.0850      0.17        1
              6      7       0.044965   0.38088     0.17        1
              5      6       0.0390    0.1700       0.17     18/230
              7      8       0.062951   0.38088     0.17        1
              8      9       0.0119     0.1008      0.17     13.5/230];
          
init_bus = linedata(:,1);       % From bus number
final_bus = linedata(:,2);      % To bus number
r = linedata(:,3);              % Resistance, R
x = linedata(:,4);              % Reactance, X
s = linedata(:,6);              % Tap Transformers
z = r + 1i*x;                   % Impedance
y = 1/z;                 
s = 1i*s;                       
tot_buses = 9;   
tot_branches = length(init_bus);              
Ybus = zeros(tot_buses,tot_branches);            

sbus = zeros(tot_buses,tot_branches);           

for a = 1:tot_buses
    Ybus(init_bus(a),final_bus(a)) = -y(a);
    Ybus(final_bus(a),init_bus(a)) = -y(a);
end
for b = 1:tot_buses

    sbus(init_bus(b),final_bus(b)) = s(b);
    sbus(final_bus(b),init_bus(b)) = s(b);
end
for b = 1:tot_buses

    for c = 1:tot_buses

        if c ~= b
            Ybus(b,b) = Ybus(b,b) - Ybus(b,c) + sbus(b,c);
        end

    end
end 
end
