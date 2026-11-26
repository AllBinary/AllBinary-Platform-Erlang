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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.draw.CanvasDrawLineString
% import org.allbinary.graphics.paint.InitUpdatePaintable

-module('PreGameSelectorPaintable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InitUpdatePaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitUpdatePaintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, canvasDrawLineString, undefined),
    allbinary_java:init_field(This, preGameScrollSelectionForm, undefined),
    ok.


new(Title, PreGameScrollSelectionForm) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, PreGameScrollSelectionForm),
    This.

'$init'(This, Title, PreGameScrollSelectionForm) when (is_list(Title) orelse Title =:= undefined) ->
    'InitUpdatePaintable':'$init'(This),
    init_fields(This),
        erlang:put({This, title}, Title),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        erlang:put({This, canvasDrawLineString}, 'CanvasDrawLineString':new((erlang:get({DisplayInfo, '$class'})):getLastHalfWidth(DisplayInfo), 0)),
        erlang:put({This, preGameScrollSelectionForm}, PreGameScrollSelectionForm).

update(This) ->
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        erlang:put({This, canvasDrawLineString}, 'CanvasDrawLineString':new((erlang:get({DisplayInfo, '$class'})):getLastHalfWidth(DisplayInfo), 0)).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N66221) -> (erlang:get({Target_N66221, '$class'})):intValue(Target_N66221) end)(erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
        (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):paint(Target_N66259, Graphics, erlang:get({This, title}), 0) end)(erlang:get({This, canvasDrawLineString})),
        (fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):paint(Target_N66305, Graphics) end)((erlang:get({This, '$class'})):getPreGameSelectionForm(This)).

getPreGameSelectionForm(This) ->
        erlang:get({This, preGameScrollSelectionForm}).

