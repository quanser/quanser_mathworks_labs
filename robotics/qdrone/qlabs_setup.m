% caseNum = 1; % Twin-room
caseNum = 2; % Hex-room

% Stop previously running real-time (RT) applications gracefully
try
    qc_stop_model('tcpip://localhost:17000', 'QDrone2_Workspace')
    pause(1)
    qc_stop_model('tcpip://localhost:17000', 'virtual_qdrone_dronestack')
catch error
end
pause(1)

% Connect to QLabs
qlabs = QuanserInteractiveLabs();
connection_established = qlabs.open('localhost');
if connection_established == false
    disp("Failed to open connection.")
    return
end
disp('Connected to Quanser Interactive Labs')

% Build scenario based on caseNum
scenario_builder()

% Run RT applications for QBot Platform
pause(0.25)
quarc_cmd   = 'quarc_run -D -r -t tcpip://localhost:17000 ';
rtApp1      = 'QDrone2_Workspace.rt-win64';
system([quarc_cmd, which(rtApp1)])
pause(1)

% Close QLabs connection
qlabs.close()

function scenario_builder()
    %% Communications
    
    try
        qlabs = QuanserInteractiveLabs();
    catch ME
         if (strcmp(ME.identifier,'MATLAB:UndefinedFunction'))
             disp('Please make sure the QLabs API is in your Matlab path to use this script.')
         else
             rethrow(ME)
         end
         return
    end

    connection_established = qlabs.open('localhost');
    
    if connection_established == false
        disp("Failed to open connection to QLabs.  Please ensure QLabs is running and an open world environment is loaded.")
        return
    end

    disp('Connected to QLabs.')

    %% Reset environment
    
    num_destroyed = qlabs.destroy_all_spawned_actors();
    disp('Destroyed all actors.')



    %% Spawn new actors
    hShape = QLabsBasicShape(qlabs, true);
    
    box_mass = 10.0;
    location_1 = -4;
    location_2 = -6;
    location_3 = -8;
    location_4 = -10;
    
    % hShape.spawn([location_1,-1,0.25], [0,0,0], [1,1,0.5], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.8,0,0], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);   
    % hShape.spawn([location_1,1,0.25], [0,0,0], [1,1,0.5], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.8,0,0], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    hShape.spawn([location_1,0,0.3], [0,0,0], [1,3,0.6], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.6,0,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_1,-1,1.2], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.8,0,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_1,1,1.2], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.8,0,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_1,0,1.85], [0,0,0], [1,3,0.5], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.6,0,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);

    % hShape.spawn([location_2,-1,0.5], [0,0,0], [1,1,1.0], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0,0.8,0], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);   
    % hShape.spawn([location_2,1,0.5], [0,0,0], [1,1,1.0], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0,0.8,0], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    hShape.spawn([location_2,0,0.6], [0,0,0], [1,3,1.1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0,0.6,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_2,-1,1.7], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0,0.8,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_2,1,1.7], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0,0.8,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_2,0,2.2], [0,0,0], [1,3,0.1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0,0.6,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);

    % hShape.spawn([location_3,-1,0.25], [0,0,0], [1,1,0.5], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.8,0.8,0], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);   
    % hShape.spawn([location_3,1,0.25], [0,0,0], [1,1,0.5], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.8,0.8,0], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    hShape.spawn([location_3,0,0.3], [0,0,0], [1,3,0.6], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.6,0.6,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_3,-1,1.2], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.8,0.8,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_3,1,1.2], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.8,0.8,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    hShape.spawn([location_3,0,1.85], [0,0,0], [1,3,0.5], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.6,0.6,0], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);

    hShape.spawn([location_4,-1,0.5], [0,0,0], [1,1,1.0], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.8,0,0.8], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);   
    pause(0.25);
    hShape.spawn([location_4,1,0.5], [0,0,0], [1,1,1.0], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.8,0,0.8], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);
    % hShape.spawn([location_4,0,1.1], [0,0,0], [1,3,0.1], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.6,0,0.6], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    % pause(0.25);
    % hShape.spawn([location_4,-1,1.7], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.8,0,0.8], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    % hShape.spawn([location_4,1,1.7], [0,0,0], [1,1,1], hShape.SHAPE_CUBE, true);
    % hShape.set_material_properties([0.8,0,0.8], 1, false, true);
    % hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    hShape.spawn([location_4,0,1.6], [0,0,0], [1,3,1.1], hShape.SHAPE_CUBE, true);
    hShape.set_material_properties([0.6,0,0.6], 1, false, true);
    hShape.set_physics_properties(true, box_mass, 0.01, 0.0, 0.0, 0.7, hShape.COMBINE_AVERAGE, 0.3, hShape.COMBINE_AVERAGE, true);
    pause(0.25);



    % Destroy the previous QDrone2 and respawn it in a starting position
    % 
    hQDrone = QLabsQDrone2(qlabs, true);
    hQDrone.spawn_id_degrees(0, [0, 0, 0.1], [0,0,0], [1,1,1], 0);
    hQDrone.possess(hQDrone.VIEWPOINT_TRAILING);

    fprintf('Created QDrone 2 with actor number %u.\n', hQDrone.actorNumber);


    %% Close communications
    qlabs.close()
    disp("Closed connection to QLabs.")
    disp("Done!")

end