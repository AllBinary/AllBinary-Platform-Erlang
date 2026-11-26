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
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('AllBinarySensor').
-allbinary_package('org.allbinary.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinarySensorListener
-allbinary_implements(['AllBinarySensorListener']).

static_init() ->
    erlang:put({?MODULE, 'NULL_ALLBINARY_SENSOR'}, 'AllBinarySensor':new()),
    erlang:put({?MODULE, max}, 100),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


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

% throws Exception
update(This) ->
        ok.

setMax(Max) when is_integer(Max) ->
        erlang:put(allbinary_java:static_key('AllBinarySensor', max), Max).

getMax() ->
        erlang:get(allbinary_java:static_key('AllBinarySensor', max)).

getId(This) ->
        'AllBinarySensor':getMax().

shutdown(This) ->
        (fun(Target_N66124) -> (erlang:get({Target_N66124, '$class'})):putF(Target_N66124, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "shutdown") end)(erlang:get({This, logUtil})).

onSensorChange(This) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This).

