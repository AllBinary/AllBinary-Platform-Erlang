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
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory

-module('GameFrameRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameRunnable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, gameTickDisplayInfoSingleton}, 'GameTickDisplayInfoSingleton':getInstance()),
    allbinary_java:init_field(This, allBinaryGameCanvas, undefined),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    ok.


new(AllBinaryGameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AllBinaryGameCanvas),
    This.

'$init'(This, AllBinaryGameCanvas) ->
    'GameRunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, allBinaryGameCanvas}, AllBinaryGameCanvas).

run(This) ->
        try
            AllBinaryGameCanvas = erlang:get({This, allBinaryGameCanvas}),
            (fun(Target_N66057) -> (erlang:get({Target_N66057, '$class'})):setStartTime(Target_N66057, (fun(Target_N66082) -> (erlang:get({Target_N66082, '$class'})):setStartTime(Target_N66082) end)(erlang:get({This, gameTickTimeDelayHelper}))) end)((erlang:get({AllBinaryGameCanvas, '$class'})):getLoopTimeHelperP(AllBinaryGameCanvas)),
            (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):update(Target_N66107) end)(erlang:get({This, gameTickDisplayInfoSingleton})),
            (erlang:get({AllBinaryGameCanvas, '$class'})):processGame(AllBinaryGameCanvas),
            case ((not (erlang:get({AllBinaryGameCanvas, '$class'})):isRunning(AllBinaryGameCanvas)) orelse (erlang:get({AllBinaryGameCanvas, '$class'})):isPaused(AllBinaryGameCanvas)) of
                true ->
                (erlang:get({AllBinaryGameCanvas, '$class'})):notifyDonePainting(AllBinaryGameCanvas);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66285) -> (erlang:get({Target_N66285, '$class'})):put(Target_N66285, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

