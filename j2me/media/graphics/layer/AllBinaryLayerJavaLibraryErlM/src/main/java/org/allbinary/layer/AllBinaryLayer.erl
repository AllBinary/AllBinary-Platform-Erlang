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
% package org.allbinary.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureUtil
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.view.event.ViewPositionEvent

-module('AllBinaryLayer').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LayerInterface
-allbinary_super(['Layer']).
-allbinary_implements(['LayerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Layer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_ALLBINARY_LAYER'}, 'AllBinaryLayer':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), erlang:get(allbinary_java:static_key('ViewPositionBase', 'NULL_VIEW_POSITION')))),
    erlang:put({?MODULE, 'TYPE'}, "Type: "),
    ok.

init_fields(This) ->
    erlang:put({This, viewPositionEvent}, 'ViewPositionEvent':new(This)),
    allbinary_java:init_field(This, halfWidth, 0),
    allbinary_java:init_field(This, halfHeight, 0),
    allbinary_java:init_field(This, name, undefined),
    erlang:put({This, viewPosition}, erlang:get(allbinary_java:static_key('ViewPositionBase', 'NULL_VIEW_POSITION'))),
    ok.


new(Name, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Rectangle, ViewPosition),
    This.

'$init'(This, Name, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined) ->
        'Layer':'$init'(This, (erlang:get({Rectangle, '$class'})):getWidth(Rectangle), (erlang:get({Rectangle, '$class'})):getHeight(Rectangle)),
        init_fields(This),
        erlang:put({local, ?MODULE, 'N66295', localName}, undefined),
        erlang:put({local, ?MODULE, 'N66295', localName}, (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):toString(Target_N66392) end)((fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):append(Target_N66399, integer_to_list((fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):hashCode(Target_N66491, This) end)('TsUtil':getInstance()), 16)) end)((fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):append(Target_N66406, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N66413) -> (erlang:get({Target_N66413, '$class'})):append(Target_N66413, Name) end)('StringMaker':new()))))),
        erlang:put({This, name}, erlang:get({local, ?MODULE, 'N66295', localName})),
        Point = (erlang:get({Rectangle, '$class'})):getPoint(Rectangle),
        (erlang:get({This, '$class'})):setPosition(This, (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point), (erlang:get({Point, '$class'})):getZ(Point)),
        (erlang:get({This, '$class'})):setHalfWidth(This, (((erlang:get({This, '$class'})):getWidth(This) bsr 1))),
        (erlang:get({This, '$class'})):setHalfHeight(This, (((erlang:get({This, '$class'})):getHeight(This) bsr 1))),
        erlang:put({This, viewPosition}, ViewPosition),
        (fun(Target_N66795) -> (erlang:get({Target_N66795, '$class'})):setAllbinaryLayer(Target_N66795, This) end)(erlang:get({This, viewPosition})).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        'Layer':setPosition(This, X, Y, Z);
setPosition(This, Argument1, Argument2, Argument3) ->
    'Layer':setPosition(This, Argument1, Argument2, Argument3).

moveDXYZ(This, Dx, Dy, Dz) when is_integer(Dx), is_integer(Dy), is_integer(Dz) ->
        'Layer':moveDXYZ(This, Dx, Dy, Dz);
moveDXYZ(This, Argument1, Argument2, Argument3) ->
    'Layer':moveDXYZ(This, Argument1, Argument2, Argument3).

getXP(This) ->
        'Layer':getXP(This).

getYP(This) ->
        'Layer':getYP(This).

getZP(This) ->
        'Layer':getZP(This).

getWidth(This) ->
        'Layer':getWidth(This).

getHeight(This) ->
        'Layer':getHeight(This).

setVisible(This, Visible) when is_boolean(Visible) ->
        'Layer':setVisible(This, Visible);
setVisible(This, Argument1) ->
    'Layer':setVisible(This, Argument1).

isVisible(This) ->
        'Layer':isVisible(This).

paint(This, Graphics) ->
        'Layer':paint(This, Graphics).

% throws Exception
onChangeEvent(This, LayerManagerEvent) ->
        ok.

paintThreed(This, Graphics) ->
        ok.

getX2(This) ->
        ((erlang:get({This, '$class'})):getXP(This) + (erlang:get({This, '$class'})):getWidth(This)).

getY2(This) ->
        ((erlang:get({This, '$class'})):getYP(This) + (erlang:get({This, '$class'})):getHeight(This)).

getZ2(This) ->
        trunc((((erlang:get({This, '$class'})):getZP(This) + (erlang:get({This, '$class'})):getDepth(This)))).

getName(This) ->
        erlang:get({This, name}).

setHalfWidth(This, HalfWidth) when is_integer(HalfWidth) ->
        erlang:put({This, halfWidth}, HalfWidth);
setHalfWidth(This, Argument1) ->
    'Layer':setHalfWidth(This, Argument1).

getHalfWidth(This) ->
        erlang:get({This, halfWidth}).

setHalfHeight(This, HalfHeight) when is_integer(HalfHeight) ->
        erlang:put({This, halfHeight}, HalfHeight);
setHalfHeight(This, Argument1) ->
    'Layer':setHalfHeight(This, Argument1).

getHalfHeight(This) ->
        erlang:get({This, halfHeight}).

getHalfDepth(This) ->
        (trunc((erlang:get({This, '$class'})):getDepth(This)) div 2).

getViewPosition(This) ->
        erlang:get({This, viewPosition}).

setViewPosition(This, ViewPosition) ->
        erlang:put({This, viewPosition}, ViewPosition).

getGroupInterface(This) ->
        erlang:get({'BasicGroupFactory':getInstance(), 'NONE_ARRAY'}).

implmentsTickableInterface(This) ->
        false.

implmentsGameInputInterface(This) ->
        false.

implmentsArtificialIntelligenceCompositeInterface(This) ->
        false.

implmentsCollidableInterface(This) ->
        false.

implementsThreedInterface(This) ->
        (fun(Target_N68814) -> (erlang:get({Target_N68814, '$class'})):isAnyThreed(Target_N68814) end)('OpenGLFeatureUtil':getInstance()).

getType(This) ->
        (-1).

getMultiPlayerType(This) ->
        (-1).

toStringAppend(This, StringBuffer) ->
        CommonSeps = 'CommonSeps':getInstance(),
        PositionStrings = 'PositionStrings':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COLON'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'TYPE'))),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getType(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'X_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getXP(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Y_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getYP(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Z_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getZP(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getWidth(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getHeight(This)).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({This, '$class'})):toStringAppend(This, StringBuffer),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

