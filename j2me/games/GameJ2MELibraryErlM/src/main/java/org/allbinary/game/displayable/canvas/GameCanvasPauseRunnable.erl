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
% import org.allbinary.AndroidUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('GameCanvasPauseRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameRunnable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, allBinaryGameCanvas, undefined),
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
        ok.

% throws Exception
processLoopSleep(This) ->
        try
            Features = 'Features':getInstance(),
            IsOpenGL = (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})),
            case IsOpenGL of
                true ->
                (fun(Target_N66088) -> (erlang:get({Target_N66088, '$class'})):processSleep(Target_N66088) end)(erlang:get({This, allBinaryGameCanvas}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66180) -> (erlang:get({Target_N66180, '$class'})):put(Target_N66180, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

