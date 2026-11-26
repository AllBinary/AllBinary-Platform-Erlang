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
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.NullCanvas
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.paint.ProcessPaintable
% import org.allbinary.util.CircularIndexUtil

-module('BufferedGameCanvasPaintHelper').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ProcessPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProcessPaintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'MAX_IMAGES'}, 4),
    ok.

init_fields(This) ->
    erlang:put({This, gameCanvas}, erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))),
    erlang:put({This, offScreenImage}, array:new(erlang:get(allbinary_java:static_key('BufferedGameCanvasPaintHelper', 'MAX_IMAGES')), {default, undefined})),
    erlang:put({This, previousImage}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(erlang:get(allbinary_java:static_key('BufferedGameCanvasPaintHelper', 'MAX_IMAGES')))),
    erlang:put({This, drawCircularIndexUtil}, 'CircularIndexUtil':createInstanceAt((erlang:get(allbinary_java:static_key('BufferedGameCanvasPaintHelper', 'MAX_IMAGES')) - 1), erlang:get(allbinary_java:static_key('BufferedGameCanvasPaintHelper', 'MAX_IMAGES')))),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(GameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas),
    This.

'$init'(This, GameCanvas) ->
    'ProcessPaintable':'$init'(This),
    init_fields(This),
        erlang:error({'Exception', "No Longer Used"}).

process(This) ->
        MyCanvas = (erlang:get({This, gameCanvas})),
        (erlang:get({MyCanvas, '$class'})):draw(MyCanvas, (fun(Target_N66370) -> (erlang:get({Target_N66370, '$class'})):getGraphics(Target_N66370) end)(array:get((fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):getIndex(Target_N66380) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, offScreenImage})))),
        (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):next(Target_N66418) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):next(Target_N66441) end)(erlang:get({This, drawCircularIndexUtil})).

paint(This, Graphics) ->
        erlang:put({This, previousImage}, array:get((fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):getIndex(Target_N66560) end)(erlang:get({This, drawCircularIndexUtil})), erlang:get({This, offScreenImage}))),
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, previousImage}), 0, 0, erlang:get({This, anchor})).

