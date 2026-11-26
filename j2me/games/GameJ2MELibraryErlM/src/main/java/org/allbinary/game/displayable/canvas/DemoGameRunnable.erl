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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory

-module('DemoGameRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameRunnable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, demoCanvas, undefined),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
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
        erlang:put({This, demoCanvas}, DemoCanvas).

run(This) ->
        try
            (fun(Target_N65932) -> (erlang:get({Target_N65932, '$class'})):setStartTime(Target_N65932, (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):setStartTime(Target_N65960) end)(erlang:get({This, gameTickTimeDelayHelper}))) end)((fun(Target_N65939) -> (erlang:get({Target_N65939, '$class'})):getLoopTimeHelperP(Target_N65939) end)(erlang:get({This, demoCanvas}))),
            (fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):processGame(Target_N65989) end)(erlang:get({This, demoCanvas}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66074) -> (erlang:get({Target_N66074, '$class'})):put(Target_N66074, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
processLoopSleep(This) ->
        (fun(Target_N66201) -> (erlang:get({Target_N66201, '$class'})):processLoopSleep(Target_N66201) end)(erlang:get({This, demoCanvas})).

