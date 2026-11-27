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
% package org.allbinary.game.input.TestingInputSingleton
% import javax.microedition.lcdui.MidpCanvas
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
% import org.allbinary.game.input.TestingInputSingleton

-module('TestingInputSingleton_Anon_initInputProcessorsForTestInput_6').
-allbinary_package('org.allbinary.game.input.TestingInputSingleton').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameInputProcessor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, testInputInterface, undefined),
    ok.


new(TestInputInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TestInputInterface),
    This.

'$init'(This, TestInputInterface) ->
        'GameInputProcessor':'$init'(This),
        init_fields(This),
        erlang:put({This, testInputInterface}, TestInputInterface).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) ->
        (fun(Target_N66005) -> (erlang:get({Target_N66005, '$class'})):strafeRight(Target_N66005) end)(erlang:get({This, testInputInterface})).

