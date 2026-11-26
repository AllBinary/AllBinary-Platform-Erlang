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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Screen
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.graphics.form.item.ABCustomItemInterface
% import org.allbinary.graphics.color.BasicColor

-module('TileLayerItem').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ABCustomItemInterface
-allbinary_super(['ABCustomItem']).
-allbinary_implements(['ABCustomItemInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABCustomItem', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, tiledLayer, undefined),
    ok.


new(Label, TiledLayer, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, TiledLayer, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Label, TiledLayer, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
        'ABCustomItem':'$init'(This, Label, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        erlang:put({This, tiledLayer}, TiledLayer).

setOwner(This, Owner) ->
        ok.

getMinimumWidth(This) ->
        (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):getWidth(Target_N66043) end)(erlang:get({This, tiledLayer})).

getMinimumHeight(This) ->
        (fun(Target_N66103) -> (erlang:get({Target_N66103, '$class'})):getHeight(Target_N66103) end)(erlang:get({This, tiledLayer})).

getMinContentHeight(This) ->
        (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):getHeight(Target_N66163) end)(erlang:get({This, tiledLayer})).

getMinContentWidth(This) ->
        (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):getWidth(Target_N66212) end)(erlang:get({This, tiledLayer})).

getPrefContentHeight(This, Width) when is_integer(Width) ->
        (fun(Target_N66261) -> (erlang:get({Target_N66261, '$class'})):getHeight(Target_N66261) end)(erlang:get({This, tiledLayer}));
getPrefContentHeight(This, Argument1) ->
    'ABCustomItem':getPrefContentHeight(This, Argument1).

getPrefContentWidth(This, Height) when is_integer(Height) ->
        (fun(Target_N66326) -> (erlang:get({Target_N66326, '$class'})):getWidth(Target_N66326) end)(erlang:get({This, tiledLayer}));
getPrefContentWidth(This, Argument1) ->
    'ABCustomItem':getPrefContentWidth(This, Argument1).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66391) -> (erlang:get({Target_N66391, '$class'})):setPosition(Target_N66391, X, Y, (fun(Target_N66427) -> (erlang:get({Target_N66427, '$class'})):getZP(Target_N66427) end)(erlang:get({This, tiledLayer}))) end)(erlang:get({This, tiledLayer})),
        (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):paint(Target_N66456, Graphics) end)(erlang:get({This, tiledLayer}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ABCustomItem':paintXY(This, Argument1, Argument2, Argument3).

paintUnselected(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
paintUnselected(This, Argument1, Argument2, Argument3) ->
    'ABCustomItem':paintUnselected(This, Argument1, Argument2, Argument3).

getLabel(This) ->
        'ABCustomItem':getLabel(This).

