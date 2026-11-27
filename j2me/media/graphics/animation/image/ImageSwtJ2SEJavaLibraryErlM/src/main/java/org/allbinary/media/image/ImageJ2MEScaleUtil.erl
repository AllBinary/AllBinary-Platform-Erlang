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
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage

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
        erlang:put({local, ?MODULE, 'N65739', scaledImages}, array:new(array:size(Images), {default, undefined})),
        erlang:put({local, ?MODULE, 'N65739', index}, array:size(Images)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N65739', index}, erlang:get({local, ?MODULE, 'N65739', index}) - 1), erlang:get({local, ?MODULE, 'N65739', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N65739', scaledImages}, array:set(erlang:get({local, ?MODULE, 'N65739', index}), (erlang:get({This, '$class'})):scale(This, array:get(erlang:get({local, ?MODULE, 'N65739', index}), Images), Width, Height), erlang:get({local, ?MODULE, 'N65739', scaledImages}))),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N65739', scaledImages}).

% throws Exception
scale(This, Image, Width, Height) when is_integer(Width), is_integer(Height) ->
        ScaledImage = (fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):createImageWH(Target_N66123, Image, Width, Height, true) end)('ImageCopyUtil':getInstance()),
        ScaledImage.

