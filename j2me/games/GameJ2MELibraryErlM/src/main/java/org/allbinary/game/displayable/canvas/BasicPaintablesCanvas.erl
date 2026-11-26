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
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.paint.ColorFillBasePaintable
% import org.allbinary.game.paint.ColorFillPaintableFactory
% import org.allbinary.graphics.paint.Paintable

-module('BasicPaintablesCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameCommandCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameCommandCanvas', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, paintableArray, undefined),
    allbinary_java:init_field(This, colorFillPaintable, undefined),
    ok.


new(CmdListener, Name, AllBinaryGameLayerManager, PaintableArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(PaintableArray) orelse PaintableArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CmdListener, Name, AllBinaryGameLayerManager, PaintableArray),
    This.

'$init'(This, CmdListener, Name, AllBinaryGameLayerManager, PaintableArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(PaintableArray) orelse PaintableArray =:= undefined) ->
        'GameCommandCanvas':'$init'(This, CmdListener, Name, (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), (erlang:get({AllBinaryGameLayerManager, '$class'})):getForegroundBasicColor(AllBinaryGameLayerManager)),
        init_fields(This),
        erlang:put({This, paintableArray}, PaintableArray),
        erlang:put({This, colorFillPaintable}, (fun(Target_N65952) -> (erlang:get({Target_N65952, '$class'})):getInstance(Target_N65952, (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), false) end)('ColorFillPaintableFactory':getInstance())).

paint(This, Graphics) ->
        (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):paint(Target_N66141, Graphics) end)(erlang:get({This, colorFillPaintable})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, foregroundColor})),
        lists:foreach(fun(Index) ->
            (fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):paint(Target_N66217, Graphics) end)(array:get(Index, erlang:get({This, paintableArray})))
        end, lists:seq((array:size(erlang:get({This, paintableArray})) - 1), 0, -1)),
        'GameCommandCanvas':paint(This, Graphics).

