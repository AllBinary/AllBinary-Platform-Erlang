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
% package org.allbinary.graphics.canvas.transition.progress
% import org.allbinary.canvas.Processor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.image.ImageCacheFactory

-module('LazyProgressCanvas').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ProgressCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProgressCanvas', Function, Arguments).

init_fields(This) ->
    ok.


new(Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'ProgressCanvas':'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This).

start(This) ->
        'ProgressCanvas':start(This),
        erlang:put({This, hasPainted}, false).

'end'(This) ->
        try
            (fun(Target_N65941) -> (erlang:get({Target_N65941, '$class'})):putF(Target_N65941, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):endActual(This),
            erlang:put({This, paintable}, erlang:get({This, 'GAUGE_PAINTABLE'})),
            (fun(Target_N66054) -> (erlang:get({Target_N66054, '$class'})):runTask(Target_N66054) end)('ImageCacheFactory':getInstance()),
            (fun(Target_N66082) -> (erlang:get({Target_N66082, '$class'})):progressEnded(Target_N66082) end)('ImageCacheFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66122) -> (erlang:get({Target_N66122, '$class'})):putF(Target_N66122, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'})) end)(erlang:get({This, logUtil}))
        end.

inGame(This) ->
        erlang:put({This, inGameProcessor}, 'Processor':getInstance()).

endFromInitialLazyLoadingComplete(This) ->
        'ProgressCanvas':endFromInitialLazyLoadingComplete(This),
        erlang:put({This, paintable}, 'NullPaintable':getInstance()).

endIfPaintedSinceStart(This) ->
        case ((erlang:get({This, paintable}) =:= erlang:get({This, 'GAUGE_PAINTABLE'})) andalso erlang:get({This, hasPainted})) of
            true ->
            (erlang:get({This, '$class'})):endFromInitialLazyLoadingComplete(This);
            false -> ok
        end.

