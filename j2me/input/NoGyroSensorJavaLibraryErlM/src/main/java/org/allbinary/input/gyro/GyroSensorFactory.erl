%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.input.gyro

-module('GyroSensorFactory').
-allbinary_package('org.allbinary.input.gyro').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, allBinaryGyroSensor}, erlang:get(allbinary_java:static_key('AllBinaryOrientationSensor', 'NULL_ALLBINARY_ORIENTATION_SENSOR'))),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
init() ->
        erlang:put(allbinary_java:static_key('GyroSensorFactory', allBinaryGyroSensor), 'NoGyroSensor':new()).

getInstance() ->
        erlang:get(allbinary_java:static_key('GyroSensorFactory', allBinaryGyroSensor)).

