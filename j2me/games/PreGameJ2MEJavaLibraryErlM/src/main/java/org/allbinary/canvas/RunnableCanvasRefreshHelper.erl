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
% package org.allbinary.canvas
% import org.allbinary.graphics.displayable.MyCanvas

-module('RunnableCanvasRefreshHelper').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, runnableCanvas, undefined),
    ok.


new(RunnableCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, RunnableCanvas),
    This.

'$init'(This, RunnableCanvas) ->
    'Processor':'$init'(This),
    init_fields(This),
        put({This, runnableCanvas}, RunnableCanvas).

process(This) ->
        (get({get({This, runnableCanvas}), '$class'})):repaint(get({This, runnableCanvas})).

