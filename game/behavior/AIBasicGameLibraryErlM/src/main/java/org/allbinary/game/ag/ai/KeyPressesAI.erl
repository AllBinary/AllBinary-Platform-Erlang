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
% package org.allbinary.game.ag.ai
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.util.HashtableUtil
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.util.ABHashtable

-module('KeyPressesAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, on}, true),
    allbinary_java:init_field(This, keys, undefined),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, keys}, array:new((erlang:get({Hashtable, '$class'})):size(Hashtable), {default, undefined})),
        ObjectArray = (fun(Target_N65922) -> (erlang:get({Target_N65922, '$class'})):getKeysAsArray(Target_N65922, Hashtable) end)('HashtableUtil':getInstance()),
        Size = array:size(ObjectArray),
        lists:foreach(fun(Index) ->
            erlang:put({This, keys}, array:set(Index, (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, ObjectArray)), erlang:get({This, keys})))
        end, lists:seq(0, Size - 1)).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        case erlang:get({This, on}) of
            true ->
            lists:foreach(fun(Index) ->
                'BasicAI':processKeyAI(This, (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):intValue(Target_N66323) end)(array:get(Index, erlang:get({This, keys}))))
            end, lists:seq(0, array:size(erlang:get({This, keys})) - 1));
            false -> ok
        end.

% throws Exception
toggle(This) ->
        case (erlang:get({This, '$class'})):isOn(This) of
            true ->
            (erlang:get({This, '$class'})):setOn(This, false);
            false ->
            (erlang:get({This, '$class'})):setOn(This, true)
        end.

% throws Exception
disable(This) ->
        (erlang:get({This, '$class'})):setOn(This, false).

% throws Exception
enable(This) ->
        (erlang:get({This, '$class'})):setOn(This, true).

setOn(This, On) when is_boolean(On) ->
        erlang:put({This, on}, On);
setOn(This, Argument1) ->
    'BasicAI':setOn(This, Argument1).

isOn(This) ->
        erlang:get({This, on}).

