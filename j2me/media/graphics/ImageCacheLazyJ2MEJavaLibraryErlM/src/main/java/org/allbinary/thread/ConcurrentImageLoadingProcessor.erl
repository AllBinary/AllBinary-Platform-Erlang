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
% package org.allbinary.thread
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.BaseImageLoadingProcessor
% import org.allbinary.thread.ConcurrentImageLoadingProcessor.ImageCacheRunnable
% import org.allbinary.thread.ImageThreadPool

-module('ConcurrentImageLoadingProcessor').
-allbinary_package('org.allbinary.thread').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageLoadingProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageLoadingProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, runnable, undefined),
    ok.


new(ImageCache) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageCache),
    This.

'$init'(This, ImageCache) ->
    'BaseImageLoadingProcessor':'$init'(This),
    init_fields(This),
        erlang:put({This, runnable}, 'ImageCacheRunnable':new(This, ImageCache)).

runTask(This) ->
        case (not (fun(Target_N66002) -> (erlang:get({Target_N66002, '$class'})):isRunning(Target_N66002) end)(erlang:get({This, runnable}))) of
            true ->
            (fun(Target_N66030) -> (erlang:get({Target_N66030, '$class'})):runTask(Target_N66030, erlang:get({This, runnable})) end)('ImageThreadPool':getInstance());
            false -> ok
        end.

