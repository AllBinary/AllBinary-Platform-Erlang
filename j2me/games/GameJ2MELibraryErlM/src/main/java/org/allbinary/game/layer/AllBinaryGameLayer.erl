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
% package org.allbinary.game.layer
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.view.event.ViewPositionEvent
% import org.allbinary.view.event.ViewPositionEventListenerInterface

-module('AllBinaryGameLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ViewPositionEventListenerInterface
% implements OpenGLSurfaceChangedInterface
-allbinary_super(['AllBinaryLayer']).
-allbinary_implements(['ViewPositionEventListenerInterface', 'OpenGLSurfaceChangedInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    erlang:put({This, 'RED'}, erlang:get({'BasicColorFactory':getInstance(), 'RED'})),
    erlang:put({This, paintable}, createPaintable()),
    erlang:put({This, gameKeyEventList}, 'BasicArrayListD':new()),
    ok.


createPaintable() ->
        try
        case erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) of
            true ->
            throw({'$return', 'SWTBlackPaintable':new()});
            false -> ok
        end,
        'NullPaintable':getInstance()
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Name, LayerInfo, ViewPosition) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, LayerInfo, ViewPosition),
    This.

'$init'(This, Name, LayerInfo, ViewPosition) when (is_list(Name) orelse Name =:= undefined) ->
        'AllBinaryLayer':'$init'(This, Name, LayerInfo, ViewPosition),
        init_fields(This).

% throws Exception
set(This, Gl) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

move(This) ->
        ok.

getGameKeyEventList(This) ->
        erlang:get({This, gameKeyEventList}).

% throws Exception
processInput(This, AllBinaryLayerManager) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onViewPositionChangeEvent(This) ->
        (erlang:get({This, '$class'})):onChangeEvent(This, erlang:get({This, viewPositionEvent})).

% throws Exception
onChangeEvent(This, LayerManagerEvent) ->
        case 'GameLayerUtil':isOnScreen(This) of
            true ->
            (erlang:get({This, '$class'})):setVisible(This, true);
            false ->
            (erlang:get({This, '$class'})):setVisible(This, false)
        end.

paintFirst(This, Graphics) ->
        (fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):paint(Target_N67401, Graphics) end)(erlang:get({This, paintable})).

paintDebug(This, Graphics) ->
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        (fun(Target_N67628) -> (erlang:get({Target_N67628, '$class'})):setBasicColorP(Target_N67628, Graphics, erlang:get({This, 'RED'})) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, ViewX, ViewY, (erlang:get({This, '$class'})):getWidth(This), (erlang:get({This, '$class'})):getHeight(This)).

setWidth(This, Width) when is_integer(Width) ->
        'AllBinaryLayer':setLayerWidth(This, Width),
        (erlang:get({This, '$class'})):setHalfWidth(This, (Width bsr 1));
setWidth(This, Argument1) ->
    'AllBinaryLayer':setWidth(This, Argument1).

setHeight(This, Height) when is_integer(Height) ->
        'AllBinaryLayer':setLayerHeight(This, Height),
        (erlang:get({This, '$class'})):setHalfHeight(This, (Height bsr 1));
setHeight(This, Argument1) ->
    'AllBinaryLayer':setHeight(This, Argument1).

