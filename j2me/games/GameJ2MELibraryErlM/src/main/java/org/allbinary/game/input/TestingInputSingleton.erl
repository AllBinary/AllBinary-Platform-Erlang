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
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.layer.AllBinaryGameLayer
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.view.ViewPosition

-module('TestingInputSingleton').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameInputInterface
-allbinary_super(['AllBinaryGameLayer']).
-allbinary_implements(['GameInputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryGameLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'TestingInputSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, inputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This, testInputPaintable}, 'NullPaintable':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TestingInputSingleton', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AllBinaryGameLayer':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), 'ViewPosition':getInstanceD()),
        init_fields(This),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

initInputProcessors(This) ->
        ok.

initInputProcessorsForTestInput(This, ATestInputInterface) ->
        TestInputInterface = ATestInputInterface,
        erlang:put({This, testInputPaintable}, TestInputInterface),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'UP')), 'GameInputProcessor':new() % Java anonymous class body: implement it as a module
%             ok % processEvent
, erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'DOWN')), 'GameInputProcessor':new() % Java anonymous class body: implement it as a module
%             ok % processEvent
, erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), 'GameInputProcessor':new() % Java anonymous class body: implement it as a module
%             ok % processEvent
, erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), 'GameInputProcessor':new() % Java anonymous class body: implement it as a module
%             ok % processEvent
, erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM7')), 'GameInputProcessor':new() % Java anonymous class body: implement it as a module
%             ok % processEvent
, erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM9')), 'GameInputProcessor':new() % Java anonymous class body: implement it as a module
%             ok % processEvent
, erlang:get({This, inputProcessorArray}))),
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

% throws Exception
processInputList(This, AllbinaryLayerManager, List) ->
        erlang:put({local, ?MODULE, 'N67331', key}, 0),
        erlang:put({local, ?MODULE, 'N67331', gameKeyEvent}, undefined),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67331', gameKeyEvent}, (array:get(Index, erlang:get({List, objectArray})))),
            erlang:put({local, ?MODULE, 'N67331', key}, (fun(Target_N67523) -> (erlang:get({Target_N67523, '$class'})):getKey(Target_N67523) end)(erlang:get({local, ?MODULE, 'N67331', gameKeyEvent}))),
            (fun(Target_N67544) -> (erlang:get({Target_N67544, '$class'})):processEvent(Target_N67544, AllbinaryLayerManager, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(erlang:get({local, ?MODULE, 'N67331', key}), erlang:get({This, inputProcessorArray})))
        end, lists:seq(0, Size - 1)).

% throws Exception
processInput(This, AllbinaryLayerManager) ->
        (erlang:get({This, '$class'})):processInputList(This, AllbinaryLayerManager, (erlang:get({This, '$class'})):getGameKeyEventList(This)),
        (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):clear(Target_N67800) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)).

paint(This, Graphics) ->
        (fun(Target_N67894) -> (erlang:get({Target_N67894, '$class'})):paint(Target_N67894, Graphics) end)(erlang:get({This, testInputPaintable})).

implmentsGameInputInterface(This) ->
        true.

