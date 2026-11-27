% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.input.motion.button.CommonButtons
% import org.allbinary.input.motion.button.TouchButtonLocationHelper
% import org.allbinary.logic.math.PrimitiveLongUtil

-module('SelectionHudPaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['InitUpdatePaintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitUpdatePaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, y}, (erlang:get({'CommonButtons':getInstance(), 'STANDARD_BUTTON_SIZE'}) + 17)),
    allbinary_java:init_field(This, primitiveLongUtil, undefined),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, textX, 0),
    allbinary_java:init_field(This, imageX, 0),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'})),
    allbinary_java:init_field(This, color, 0),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, animationInterface}, (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):getInstance(Target_N66523, 0) end)('NullAnimationFactory':getFactoryInstance())),
    erlang:put({This, backgroundColor}, (fun(Target_N66588) -> (erlang:get({Target_N66588, '$class'})):intValue(Target_N66588) end)(erlang:get({'BasicColorFactory':getInstance(), 'GREY'}))),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'InitUpdatePaintable':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):update(This),
        erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(10000)).

updateMeasurement(This, Graphics) ->
        CommonButtons = 'CommonButtons':getInstance(),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (erlang:get({This, '$class'})):setHeight(This, (erlang:get({CommonButtons, 'STANDARD_BUTTON_SIZE'}) + (erlang:get({Font, '$class'})):getHeight(Font))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

update(This) ->
        CommonButtons = 'CommonButtons':getInstance(),
        TouchButtonLocationHelper = 'TouchButtonLocationHelper':new(),
        DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
        erlang:put({This, x}, (erlang:get({CommonButtons, 'STANDARD_BUTTON_SIZE'}) + (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper))),
        erlang:put({This, textX}, ((erlang:get({This, '$class'})):getX(This) + 4)),
        erlang:put({This, width}, ((erlang:get({DisplayInfoSingleton, '$class'})):getLastWidth(DisplayInfoSingleton) - ((erlang:get({This, '$class'})):getX(This) * 2))),
        erlang:put({This, imageX}, (((erlang:get({This, '$class'})):getWidth(This) + (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper)) - 10)),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

updateSelectionInfo(This) ->
        ok.

updateInfo(This) ->
        ok.

getPrimitiveLongUtil(This) ->
        erlang:get({This, primitiveLongUtil}).

setAnimationInterface(This, AnimationInterface) ->
        erlang:put({This, animationInterface}, AnimationInterface).

getAnimationInterface(This) ->
        erlang:get({This, animationInterface}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name);
setName(This, Argument1) ->
    'InitUpdatePaintable':setName(This, Argument1).

getName(This) ->
        erlang:get({This, name}).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor),
        (erlang:get({This, '$class'})):setColor(This, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setColor(This, Color) when is_integer(Color) ->
        erlang:put({This, color}, Color);
setColor(This, Argument1) ->
    'InitUpdatePaintable':setColor(This, Argument1).

getColor(This) ->
        erlang:get({This, color}).

getWidth(This) ->
        erlang:get({This, width}).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height);
setHeight(This, Argument1) ->
    'InitUpdatePaintable':setHeight(This, Argument1).

getHeight(This) ->
        erlang:get({This, height}).

getX(This) ->
        erlang:get({This, x}).

paint(This, Graphics) ->
        (fun(Target_N68205) -> (erlang:get({Target_N68205, '$class'})):process(Target_N68205, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, backgroundColor})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, (erlang:get({This, '$class'})):getX(This), erlang:get({This, y}), (erlang:get({This, '$class'})):getWidth(This), (erlang:get({This, '$class'})):getHeight(This)),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (erlang:get({This, '$class'})):getColor(This)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getName(This), erlang:get({This, textX}), erlang:get({This, y}), 0).

