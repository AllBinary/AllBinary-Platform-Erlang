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
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('RunnableCanvasSingleThreadStartRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameRunnable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, runnableCanvas, undefined),
    ok.


new(DemoCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DemoCanvas),
    This.

'$init'(This, DemoCanvas) ->
    'GameRunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, runnableCanvas}, DemoCanvas).

run(This) ->
        try
            (fun(Target_N65857) -> (erlang:get({Target_N65857, '$class'})):run(Target_N65857) end)(erlang:get({This, runnableCanvas}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N65942) -> (erlang:get({Target_N65942, '$class'})):put(Target_N65942, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
processLoopSleep(This) ->
        (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):processLoopSleep(Target_N66069) end)(erlang:get({This, runnableCanvas})).

