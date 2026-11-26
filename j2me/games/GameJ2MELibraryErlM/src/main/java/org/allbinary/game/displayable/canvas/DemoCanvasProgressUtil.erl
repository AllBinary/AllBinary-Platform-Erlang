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
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.paint.PaintableComposite
% import org.allbinary.graphics.paint.PaintableInterface

-module('DemoCanvasProgressUtil').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


showProgress(DemoCanvas) ->
        'DemoCanvasProgressUtil':showProgressOptionallyInTheBackground(DemoCanvas, false).

showProgressOptionallyInTheBackground(DemoCanvas, Background) when is_boolean(Background) ->
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):startBackground(ProgressCanvas, Background),
        erlang:put({local, ?MODULE, 'N65812', paintableArray}, array:new(2, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65812', paintableArray}, array:set(0, ProgressCanvas, erlang:get({local, ?MODULE, 'N65812', paintableArray}))),
        erlang:put({local, ?MODULE, 'N65812', paintableArray}, array:set(1, (erlang:get({DemoCanvas, '$class'})):getDefaultPaintableInterface(DemoCanvas), erlang:get({local, ?MODULE, 'N65812', paintableArray}))),
        (erlang:get({DemoCanvas, '$class'})):setDefaultPaintableInterface(DemoCanvas, 'PaintableComposite':new(erlang:get({local, ?MODULE, 'N65812', paintableArray}))),
        (erlang:get({DemoCanvas, '$class'})):setPaintableInterface(DemoCanvas, (erlang:get({DemoCanvas, '$class'})):getDefaultPaintableInterface(DemoCanvas)).

