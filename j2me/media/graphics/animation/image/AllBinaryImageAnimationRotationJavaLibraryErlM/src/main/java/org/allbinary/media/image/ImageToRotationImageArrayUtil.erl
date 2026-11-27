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
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage

-module('ImageToRotationImageArrayUtil').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ImageToRotationImageArrayUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ImageToRotationImageArrayUtil', instance)).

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
generate(This, Image, AngleIncrement, TotalAngle) when is_integer(AngleIncrement), is_integer(TotalAngle) ->
        ImageRotationUtil = 'ImageRotationUtil':getInstance(),
        TotalFrames = (TotalAngle div AngleIncrement),
        erlang:put({local, ?MODULE, 'N65735', imageArray}, array:new(TotalFrames, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65735', imageArray}, array:set(0, Image, erlang:get({local, ?MODULE, 'N65735', imageArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65735', imageArray}, array:set(Index, (erlang:get({ImageRotationUtil, '$class'})):createRotatedImage(ImageRotationUtil, Image, (Index * AngleIncrement)), erlang:get({local, ?MODULE, 'N65735', imageArray})))
        end, lists:seq(1, TotalFrames - 1)),
        erlang:get({local, ?MODULE, 'N65735', imageArray}).

