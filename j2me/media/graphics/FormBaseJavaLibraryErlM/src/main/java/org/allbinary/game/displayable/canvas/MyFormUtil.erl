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
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.threed.SWTJOGLProcessor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('MyFormUtil').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MyFormUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, popupMenuRectangle}, erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('MyFormUtil', instance)).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        Features = 'Features':getInstance(),
        IsOpenGL = (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})),
        TOTAL_CHAR_WIDTH = case ((fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):isJOGL(Target_N66442) end)('SWTJOGLProcessor':getInstance()) andalso IsOpenGL) of true -> 2; false -> 3 end,
        Width = 'MyFontProcessor':defaultStringWidth(Font, TOTAL_CHAR_WIDTH),
        PointFactory = 'PointFactory':getInstance(),
        case ((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) < 320) of
            true ->
            erlang:put({This, popupMenuRectangle}, 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, 0, 25), Width, ((((erlang:get({Font, '$class'})):getHeight(Font) * 4)) + 2)));
            false ->
            erlang:put({This, popupMenuRectangle}, 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, 0, ((erlang:get({DisplayInfo, '$class'})):getLastHalfHeight(DisplayInfo) - 70)), Width, (((erlang:get({Font, '$class'})):getHeight(Font) * 5))))
        end.

getPopupMenuRectangle(This) ->
        erlang:get({This, popupMenuRectangle}).

