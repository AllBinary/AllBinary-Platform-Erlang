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
% package org.allbinary.input
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AllBinarySensorManager').
-allbinary_package('org.allbinary.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'ORIENTATION_SENSOR_INPUT'}, "Orientation Sensor Input"),
    erlang:put({This, 'ORIENTATION_TYPE'}, "Orientation Type"),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('AllBinarySensorManager', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('AllBinarySensorManager', instance), 'AllBinarySensorManager':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('AllBinarySensorManager', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This) ->
        ok.

getSensorNamesList(This) ->
        erlang:get({This, list}).

shutdown(This) ->
        ok.

