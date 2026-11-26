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
% import org.allbinary.input.AllBinarySensorListener
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.Orientation

-module('NoGyroSensor').
-allbinary_package('org.allbinary.input.gyro').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinarySensorListener
-allbinary_super(['AllBinaryOrientationSensor']).
-allbinary_implements(['AllBinarySensorListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryOrientationSensor', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'AllBinaryOrientationSensor':'$init'(This),
    init_fields(This),
        (fun(Target_N65706) -> (erlang:get({Target_N65706, '$class'})):putF(Target_N65706, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

% throws Exception
getOrientation(This) ->
        erlang:get(allbinary_java:static_key('Orientation', 'NONE')).

onSensorChange(This) ->
        ok.

