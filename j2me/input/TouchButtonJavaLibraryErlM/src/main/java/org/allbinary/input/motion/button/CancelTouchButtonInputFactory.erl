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
% package org.allbinary.input.motion.button
% import org.allbinary.game.input.InputFactory
% import org.allbinary.logic.NullUtil

-module('CancelTouchButtonInputFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, cancelInputArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('CancelTouchButtonInputFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('CancelTouchButtonInputFactory', instance), 'CancelTouchButtonInputFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('CancelTouchButtonInputFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        BasicTouchInputFactory = 'BasicTouchInputFactory':getInstance(),
        lists:foreach(fun(Index) ->
            erlang:put({This, cancelInputArray}, array:set(Index, erlang:get({BasicTouchInputFactory, 'NONE'}), erlang:get({This, cancelInputArray})))
        end, lists:seq((array:size(erlang:get({This, cancelInputArray})) - 1), 0, -1)),
        erlang:put({This, cancelInputArray}, array:set((fun(Target_N66152) -> (erlang:get({Target_N66152, '$class'})):getSourceId(Target_N66152) end)(erlang:get({BasicTouchInputFactory, 'UP'})), erlang:get({BasicTouchInputFactory, 'DOWN'}), erlang:get({This, cancelInputArray}))),
        erlang:put({This, cancelInputArray}, array:set((fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):getSourceId(Target_N66220) end)(erlang:get({BasicTouchInputFactory, 'DOWN'})), erlang:get({BasicTouchInputFactory, 'UP'}), erlang:get({This, cancelInputArray}))),
        erlang:put({This, cancelInputArray}, array:set((fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):getSourceId(Target_N66284) end)(erlang:get({BasicTouchInputFactory, 'LEFT'})), erlang:get({BasicTouchInputFactory, 'RIGHT'}), erlang:get({This, cancelInputArray}))),
        erlang:put({This, cancelInputArray}, array:set((fun(Target_N66348) -> (erlang:get({Target_N66348, '$class'})):getSourceId(Target_N66348) end)(erlang:get({BasicTouchInputFactory, 'RIGHT'})), erlang:get({BasicTouchInputFactory, 'LEFT'}), erlang:get({This, cancelInputArray}))).

getCancel(This, TouchButtonInput) ->
        array:get((erlang:get({TouchButtonInput, '$class'})):getSourceId(TouchButtonInput), erlang:get({This, cancelInputArray})).

