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
% package org.allbinary.input.motion.gesture.configuration
% import org.allbinary.game.input.CompleteMotionGestureInputEvent
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('MotionGestureConfiguration').
-allbinary_package('org.allbinary.input.motion.gesture.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, diagonalMotionGestureAllowed}, true),
    erlang:put({This, diagonalTolerance}, 7),
    erlang:put({This, minimumMotionGesture}, 9),
    erlang:put({This, button}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, color}, erlang:get({'BasicColorFactory':getInstance(), 'BLUE'})),
    erlang:put({This, executingActions}, true),
    erlang:put({This, mouseButtonMask}, 0),
    erlang:put({This, activeCommands}, 'BasicArrayListD':new()),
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

addMotionGestureAction(This, List, CommandAction) ->
        (fun(Target_N66131) -> (erlang:get({Target_N66131, '$class'})):add(Target_N66131, 'MotionGestureToMotionGestureActionAssociation':new(List, CommandAction)) end)(erlang:get({This, activeCommands})).

clearMotionGestureAction(This) ->
        (fun(Target_N66254) -> (erlang:get({Target_N66254, '$class'})):clear(Target_N66254) end)(erlang:get({This, activeCommands})).

getAssociateCommandActionsList(This) ->
        erlang:get({This, activeCommands}).

isDiagonalMotionGestureAllowed(This) ->
        erlang:get({This, diagonalMotionGestureAllowed}).

isExecutingActionsAllowed(This) ->
        erlang:get({This, executingActions}).

setExecutingActionsAllowed(This, ExecutingActionAllowed) when is_boolean(ExecutingActionAllowed) ->
        erlang:put({This, executingActions}, ExecutingActionAllowed).

setDiagonalMotionGestureAllowed(This, DiagonalMotionGestureAllowed) when is_boolean(DiagonalMotionGestureAllowed) ->
        erlang:put({This, diagonalMotionGestureAllowed}, DiagonalMotionGestureAllowed).

getDiagonalTolerance(This) ->
        erlang:get({This, diagonalTolerance}).

setDiagonalTolerance(This, DiagonalTolerance) when is_integer(DiagonalTolerance) ->
        erlang:put({This, diagonalTolerance}, DiagonalTolerance).

getMinimumMotionGesture(This) ->
        erlang:get({This, minimumMotionGesture}).

setMinimumMotionGesture(This, MinimumMotionGesture) when is_integer(MinimumMotionGesture) ->
        erlang:put({This, minimumMotionGesture}, MinimumMotionGesture).

getButton(This) ->
        erlang:get({This, button}).

setButton(This, Button) when (is_list(Button) orelse Button =:= undefined) ->
        erlang:put({This, button}, Button).

getColor(This) ->
        erlang:get({This, color}).

setColor(This, Color) ->
        erlang:put({This, color}, Color).

getMouseButtonMask(This) ->
        erlang:get({This, mouseButtonMask}).

setMouseButtonMask(This, MouseButtonMask) when is_integer(MouseButtonMask) ->
        erlang:put({This, mouseButtonMask}, MouseButtonMask).

