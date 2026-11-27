% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.thread.ConcurrentImageLoadingProcessor
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.ConcurrentImageLoadingProcessor

-module('ImageCacheRunnable').
-allbinary_package('org.allbinary.thread.ConcurrentImageLoadingProcessor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABRunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, imageCache, undefined),
    ok.


new(Jouter, ImageCache) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, ImageCache),
    This.

'$init'(This, Jouter, ImageCache) ->
    'ABRunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, imageCache}, ImageCache).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            (erlang:get({This, '$class'})):setRunning(This, true),
            (fun(Target_N66011) -> (erlang:get({Target_N66011, '$class'})):waitForLoadNow(Target_N66011) end)(erlang:get({This, imageCache})),
            (fun(Target_N66038) -> (erlang:get({Target_N66038, '$class'})):loadImages(Target_N66038) end)(erlang:get({This, imageCache})),
            (fun(Target_N66065) -> (erlang:get({Target_N66065, '$class'})):loadRemainingAnimations(Target_N66065) end)(erlang:get({This, imageCache})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            case (not erlang:get({ProgressCanvas, inProgress})) of
                true ->
                (erlang:get({ProgressCanvas, '$class'})):endFromInitialLazyLoadingComplete(ProgressCanvas);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({This, '$class'})):setRunning(This, false),
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

