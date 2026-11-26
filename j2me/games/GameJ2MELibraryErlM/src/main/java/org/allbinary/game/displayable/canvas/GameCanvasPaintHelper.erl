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
% import org.allbinary.graphics.paint.ProcessPaintable

-module('GameCanvasPaintHelper').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ProcessPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProcessPaintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, gameCanvas, undefined),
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
        erlang:put({This, gameCanvas}, GameCanvas).

process(This) ->
        ok.

paint(This, Graphics) ->
        (fun(Target_N65797) -> (erlang:get({Target_N65797, '$class'})):draw(Target_N65797, Graphics) end)(erlang:get({This, gameCanvas})).

