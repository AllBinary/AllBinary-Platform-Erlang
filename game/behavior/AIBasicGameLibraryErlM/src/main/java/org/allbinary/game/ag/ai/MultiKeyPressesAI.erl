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
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable

-module('MultiKeyPressesAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['KeyPressesAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('KeyPressesAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, toggleTimeHelper}, 'TimeDelayHelper':new(600)),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'KeyPressesAI':'$init'(This, Hashtable, OwnerLayerInterface, GameInput),
        init_fields(This),
        (erlang:get({This, '$class'})):update(This).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        ok.

% throws Exception
update(This) ->
        GameInput = (erlang:get({This, '$class'})):getGameInput(This),
        Keys = erlang:get({This, keys}),
        Size = array:size(Keys),
        case (erlang:get({This, '$class'})):isOn(This) of
            true ->
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66126', key}, (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):intValue(Target_N66527) end)(array:get(Index, Keys))),
                case (erlang:get({local, ?MODULE, 'N66126', key}) =/= (-1)) of
                    true ->
                    (erlang:get({GameInput, '$class'})):add(GameInput, (fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):getInstanceForKey(Target_N66617, This, erlang:get({local, ?MODULE, 'N66126', key})) end)(erlang:get({This, gameKeyEventFactory})));
                    false -> ok
                end
            end, lists:seq(0, Size - 1));
            false ->
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66126', key}, (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):intValue(Target_N66306) end)(array:get(Index, Keys))),
                case (erlang:get({local, ?MODULE, 'N66126', key}) =/= (-1)) of
                    true ->
                    (erlang:get({GameInput, '$class'})):addForRemoval(GameInput, (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):getInstanceForKey(Target_N66396, This, erlang:get({local, ?MODULE, 'N66126', key})) end)(erlang:get({This, gameKeyEventFactory})));
                    false -> ok
                end
            end, lists:seq(0, Size - 1))
        end.

% throws Exception
toggle(This) ->
        case (fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):isTime(Target_N66764, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, toggleTimeHelper})) of
            true ->
            'KeyPressesAI':toggle(This),
            (erlang:get({This, '$class'})):update(This);
            false -> ok
        end.

% throws Exception
disable(This) ->
        case (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):isTime(Target_N66893, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, toggleTimeHelper})) of
            true ->
            'KeyPressesAI':disable(This),
            (erlang:get({This, '$class'})):update(This);
            false -> ok
        end.

% throws Exception
enable(This) ->
        case (fun(Target_N67022) -> (erlang:get({Target_N67022, '$class'})):isTime(Target_N67022, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, toggleTimeHelper})) of
            true ->
            'KeyPressesAI':enable(This),
            (erlang:get({This, '$class'})):update(This);
            false -> ok
        end.

