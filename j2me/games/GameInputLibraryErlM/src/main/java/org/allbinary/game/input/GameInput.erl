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
% package org.allbinary.game.input
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('GameInput').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, gameKeyEventList, undefined),
    allbinary_java:init_field(This, removalGameKeyEventList, undefined),
    allbinary_java:init_field(This, isRemoveDuplicateKeyPresses, false),
    ok.


new(GameKeyEventList, RemovalGameKeyEventList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameKeyEventList, RemovalGameKeyEventList),
    This.

'$init'(This, GameKeyEventList, RemovalGameKeyEventList) ->
    init_fields(This),
        erlang:put({This, gameKeyEventList}, GameKeyEventList),
        erlang:put({This, removalGameKeyEventList}, RemovalGameKeyEventList),
        erlang:put({This, isRemoveDuplicateKeyPresses}, (fun(Target_N66053) -> (erlang:get({Target_N66053, '$class'})):isFeature(Target_N66053, erlang:get({'InputFeatureFactory':getInstance(), 'REMOVE_DUPLICATE_KEY_PRESSES'})) end)('Features':getInstance())).

add(This, GameKeyEvent) ->
        try
        case (erlang:get({This, isRemoveDuplicateKeyPresses}) andalso (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):contains(Target_N66197, GameKeyEvent) end)(erlang:get({This, gameKeyEventList}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (GameKeyEvent =/= undefined) of
            true ->
            (fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):add(Target_N66334, GameKeyEvent) end)(erlang:get({This, gameKeyEventList}));
            false ->
            (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):putF(Target_N66275, "Danger Passed Null GameKeyEvent", This, erlang:get({erlang:get({This, commonStrings}), 'ADD'})) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addForRemoval(This, GameKeyEvent) ->
        (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):add(Target_N66420, GameKeyEvent) end)(erlang:get({This, removalGameKeyEventList})).

isForRemoval(This, GameKeyEvent) ->
        (fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):contains(Target_N66503, GameKeyEvent) end)(erlang:get({This, removalGameKeyEventList})).

clear(This) ->
        (fun(Target_N66587) -> (erlang:get({Target_N66587, '$class'})):clear(Target_N66587) end)(erlang:get({This, gameKeyEventList})).

removeNonAIInputGameKeyEvents(This) ->
        List = erlang:get({This, gameKeyEventList}),
        erlang:put({local, ?MODULE, 'N66628', gameKeyEvent}, undefined),
        erlang:put({local, ?MODULE, 'N66628', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66628', index}, erlang:get({local, ?MODULE, 'N66628', index}) - 1), erlang:get({local, ?MODULE, 'N66628', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66628', gameKeyEvent}, array:get(erlang:get({local, ?MODULE, 'N66628', index}), erlang:get({List, objectArray}))),
            case ((fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):getSourceId(Target_N66777) end)(erlang:get({local, ?MODULE, 'N66628', gameKeyEvent})) =/= 1) of
                true ->
                (erlang:get({List, '$class'})):removeAt(List, erlang:get({local, ?MODULE, 'N66628', index}));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

update(This) ->
        RemoveList = erlang:get({This, removalGameKeyEventList}),
        List = erlang:get({This, gameKeyEventList}),
        Size = (erlang:get({RemoveList, '$class'})):size(RemoveList),
        lists:foreach(fun(Index) ->
            AnyType = array:get(Index, erlang:get({RemoveList, objectArray})),
            erlang:put({local, ?MODULE, 'N66925', index2}, (erlang:get({List, '$class'})):size(List)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66925', index2}, erlang:get({local, ?MODULE, 'N66925', index2}) - 1), erlang:get({local, ?MODULE, 'N66925', index2}) end >= 0) of true ->
                case (array:get(erlang:get({local, ?MODULE, 'N66925', index2}), erlang:get({List, objectArray})) =:= AnyType) of
                    true ->
                    (erlang:get({List, '$class'})):removeAt(List, erlang:get({local, ?MODULE, 'N66925', index2}));
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        end, lists:seq(0, Size - 1)),
        (erlang:get({RemoveList, '$class'})):clear(RemoveList).

getRemovalGameKeyEventList(This) ->
        erlang:get({This, removalGameKeyEventList}).

getGameKeyEventList(This) ->
        erlang:get({This, gameKeyEventList}).

