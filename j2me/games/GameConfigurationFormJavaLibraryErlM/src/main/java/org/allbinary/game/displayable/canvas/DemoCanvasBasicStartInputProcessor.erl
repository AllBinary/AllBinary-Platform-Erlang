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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.NullCanvas
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList

-module('DemoCanvasBasicStartInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicMenuInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicMenuInputProcessor', Function, Arguments).

init_fields(This) ->
    ok.


new(GameKeyEventList, GameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameKeyEventList, GameCanvas),
    This.

'$init'(This, GameKeyEventList, GameCanvas) ->
        'BasicMenuInputProcessor':'$init'(This, GameKeyEventList, (-1), GameCanvas),
        init_fields(This).

% throws Exception
processInputList(This) ->
        List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N65921', gameKeyEvent}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65921', gameKeyEvent}, array:get(Index, erlang:get({List, objectArray}))),
            (fun(Target_N66101) -> (erlang:get({Target_N66101, '$class'})):putF(Target_N66101, (fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):toString(Target_N66121) end)((fun(Target_N66128) -> (erlang:get({Target_N66128, '$class'})):append(Target_N66128, (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):toString(Target_N66164, erlang:get({local, ?MODULE, 'N65921', gameKeyEvent})) end)('StringUtil':getInstance())) end)((fun(Target_N66135) -> (erlang:get({Target_N66135, '$class'})):append(Target_N66135, "Start GameKey: ") end)('StringMaker':new()))), This, erlang:get({'GameInputStrings':getInstance(), 'PROCESS_INPUT'})) end)(erlang:get({This, logUtil}))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):commandAction(Target_N66301, erlang:get({'GameCommandsFactory':getInstance(), 'START_COMMAND'}), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) end)((fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):getCustomCommandListener(Target_N66308) end)((erlang:get({This, '$class'})):getCanvas(This))),
        Size.

