%
% AllBinary Open License Version 1
% Copyright (c) 2023 AllBinary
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
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.image.GameFeatureImageCacheFactory

-module('ImageJ2MEScaleUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageJ2MEScaleUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageJ2MEScaleUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
scaleArray(This, Images, Width, Height) when (is_tuple(Images) orelse Images =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N65764', images}, Images),
        try
        lists:foreach(fun(Index) ->
            Image = array:get(Index, erlang:get({local, ?MODULE, 'N65764', images})),
            erlang:put({local, ?MODULE, 'N65764', images}, array:set(Index, (fun(Target_N65855) -> (erlang:get({Target_N65855, '$class'})):createImage2(Target_N65855, 'GameFeatureImageCacheFactory':getInstance(), Image, (float(Width) / 2.0), float((erlang:get({Image, '$class'})):getWidth(Image)), float(Height), float((erlang:get({Image, '$class'})):getHeight(Image)), false) end)('ImageScaleUtil':getInstance()), erlang:get({local, ?MODULE, 'N65764', images})))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N65764', images})) - 1)),
        erlang:get({local, ?MODULE, 'N65764', images})
        after
            allbinary_java:publish_array_update(Images, erlang:get({local, ?MODULE, 'N65764', images})),
            ok end.

% throws Exception
scale(This, Image, Width, Height) when is_integer(Width), is_integer(Height) ->
        (fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):createImage2(Target_N66189, 'GameFeatureImageCacheFactory':getInstance(), Image, float(Width), float((erlang:get({Image, '$class'})):getWidth(Image)), float(Height), float((erlang:get({Image, '$class'})):getHeight(Image)), false) end)('ImageScaleUtil':getInstance()).

