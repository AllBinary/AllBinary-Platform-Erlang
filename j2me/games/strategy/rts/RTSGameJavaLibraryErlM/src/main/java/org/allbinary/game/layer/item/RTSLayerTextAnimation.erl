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
% package org.allbinary.game.layer.item
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor

-module('RTSLayerTextAnimation').
-allbinary_package('org.allbinary.game.layer.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Animation']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, text, undefined),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, fontHeight}, 0),
    ok.


new(Text, Image) when (is_list(Text) orelse Text =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text, Image),
    This.

'$init'(This, Text, Image) when (is_list(Text) orelse Text =:= undefined) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, text}, Text),
        erlang:put({This, image}, Image).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):process(Target_N66284, Graphics) end)(erlang:get({This, myFontProcessor})),
        'Animation':paintXY(This, Graphics, X, Y),
        AdjustedCostY = ((fun(Target_N66379) -> (erlang:get({Target_N66379, '$class'})):getHeight(Target_N66379) end)(erlang:get({This, image})) - erlang:get({This, fontHeight})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, text}), X, (Y + AdjustedCostY), 0);
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

