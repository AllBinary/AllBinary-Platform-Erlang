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
% package org.allbinary.game.ag.ai.scroller
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.util.ABHashtable

-module('RandomPatrolAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasePatrolAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasePatrolAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, changedDirection}, true),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'BasePatrolAI':'$init'(This, Hashtable, OwnerLayerInterface, GameInput),
        init_fields(This),
        (erlang:get({This, '$class'})):updateRandomDistance(This).

updateRandomDistance(This) ->
        erlang:put({This, currentDistance}, (fun(Target_N65995) -> (erlang:get({Target_N65995, '$class'})):getAbsoluteNextInt(Target_N65995, (fun(Target_N66020) -> (erlang:get({Target_N66020, '$class'})):intValue(Target_N66020) end)(erlang:get({This, maxDistance}))) end)('MyRandomFactory':getInstance())).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        'BasePatrolAI':update(This),
        'BasePatrolAI':processKeyAI(This, erlang:get({This, keyDirection})),
        case erlang:get({This, changedDirection}) of
            true ->
            'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1'))),
            (erlang:get({This, '$class'})):updateRandomDistance(This),
            erlang:put({This, changedDirection}, false);
            false -> ok
        end.

nextDirection(This) ->
        'BasePatrolAI':nextDirection(This),
        erlang:put({This, changedDirection}, true).

