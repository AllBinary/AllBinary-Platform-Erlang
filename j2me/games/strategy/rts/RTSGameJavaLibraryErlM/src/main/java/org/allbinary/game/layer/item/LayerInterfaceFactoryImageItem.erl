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
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.form.item.ABCustomImageItem
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.layer.LayerInterfaceFactoryInterface

-module('LayerInterfaceFactoryImageItem').
-allbinary_package('org.allbinary.game.layer.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABCustomImageItem']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABCustomImageItem', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, animationArray, undefined),
    allbinary_java:init_field(This, layerInterfaceFactoryInterface, undefined),
    ok.


new(Label, Img, Layout, AltText, BasicColor, AnimationArray, LayerInterfaceFactoryInterface) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined), (is_tuple(AnimationArray) orelse AnimationArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Img, Layout, AltText, BasicColor, AnimationArray, LayerInterfaceFactoryInterface),
    This.

'$init'(This, Label, Img, Layout, AltText, BasicColor, AnimationArray, LayerInterfaceFactoryInterface) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined), (is_tuple(AnimationArray) orelse AnimationArray =:= undefined) ->
        'ABCustomImageItem':'$init'(This, Label, Img, Layout, AltText, BasicColor, 0),
        init_fields(This),
        erlang:put({This, animationArray}, AnimationArray),
        erlang:put({This, layerInterfaceFactoryInterface}, LayerInterfaceFactoryInterface).

getLayerInterfaceFactoryInterface(This) ->
        erlang:get({This, layerInterfaceFactoryInterface}).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'ABCustomImageItem':paintXY(This, Graphics, X, Y),
        erlang:put({local, ?MODULE, 'N66152', index}, array:size(erlang:get({This, animationArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66152', index}, erlang:get({local, ?MODULE, 'N66152', index}) - 1), erlang:get({local, ?MODULE, 'N66152', index}) end >= 0) of true ->
            (fun(Target_N66213) -> (erlang:get({Target_N66213, '$class'})):paintXY(Target_N66213, Graphics, X, Y) end)(array:get(erlang:get({local, ?MODULE, 'N66152', index}), erlang:get({This, animationArray}))),
            Loop();
        false -> ok end end)();
paintXY(This, Argument1, Argument2, Argument3) ->
    'ABCustomImageItem':paintXY(This, Argument1, Argument2, Argument3).

