% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.building.BuildingInfoHudPaintable
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.ag.layer.hud.basic.NumberStringHud
% import org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory
% import org.allbinary.game.layer.SelectionHudPaintable
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.game.layer.building.BuildingInfoHudPaintable

-module('BuildingNumberHud').
-allbinary_package('org.allbinary.game.layer.building.BuildingInfoHudPaintable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['NumberStringHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('NumberStringHud', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, baseTextX, 0),
    allbinary_java:init_field(This, baseY, 0),
    allbinary_java:init_field(This, row, 0),
    allbinary_java:init_field(This, prefixLength, 0),
    allbinary_java:init_field(This, positionBeforeMeasurement, false),
    ok.


new(Label, Maximum, BasicHudFactory, BasicColor, BaseTextX, BaseY, Row, PrefixLength, PositionBeforeMeasurement) when (is_list(Label) orelse Label =:= undefined), is_integer(Maximum), is_integer(BaseTextX), is_integer(BaseY), is_integer(Row), is_integer(PrefixLength), is_boolean(PositionBeforeMeasurement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Maximum, BasicHudFactory, BasicColor, BaseTextX, BaseY, Row, PrefixLength, PositionBeforeMeasurement),
    This.

'$init'(This, Label, Maximum, BasicHudFactory, BasicColor, BaseTextX, BaseY, Row, PrefixLength, PositionBeforeMeasurement) when (is_list(Label) orelse Label =:= undefined), is_integer(Maximum), is_integer(BaseTextX), is_integer(BaseY), is_integer(Row), is_integer(PrefixLength), is_boolean(PositionBeforeMeasurement) ->
        'NumberStringHud':'$init'(This, Label, Maximum, erlang:get({BasicHudFactory, 'ABSOLUTE'}), erlang:get({BasicHudFactory, 'HORIZONTAL'}), 0, BasicColor),
        init_fields(This),
        erlang:put({This, baseTextX}, BaseTextX),
        erlang:put({This, baseY}, BaseY),
        erlang:put({This, row}, Row),
        erlang:put({This, prefixLength}, PrefixLength),
        erlang:put({This, positionBeforeMeasurement}, PositionBeforeMeasurement).

updateMeasurement(This, Graphics) ->
        case (not erlang:get({This, positionBeforeMeasurement})) of
            true ->
            'NumberStringHud':updateMeasurement(This, Graphics);
            false -> ok
        end,
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, updateMaxWidth}, (erlang:get({This, baseTextX}) + (erlang:get({This, prefixLength}) * (erlang:get({Font, '$class'})):getHeight(Font)))),
        erlang:put({This, updateMaxHeight}, (erlang:get({This, baseY}) + (erlang:get({This, row}) * (erlang:get({Font, '$class'})):getHeight(Font)))),
        case erlang:get({This, positionBeforeMeasurement}) of
            true ->
            'NumberStringHud':updateMeasurement(This, Graphics);
            false -> ok
        end.

