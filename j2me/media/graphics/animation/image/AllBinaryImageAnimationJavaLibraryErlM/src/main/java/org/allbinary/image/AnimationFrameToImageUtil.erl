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
% package org.allbinary.image
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.Animation

-module('AnimationFrameToImageUtil').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AnimationFrameToImageUtil':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AnimationFrameToImageUtil', instance)).

% throws Exception
getInstanceTranslate(This, Width, Height, AnimationInterface) when is_integer(Width), is_integer(Height) ->
        Image = (fun(Target_N65777) -> (erlang:get({Target_N65777, '$class'})):get(Target_N65777, 'Class':getName(erlang:get({erlang:get(allbinary_java:static_key('AnimationFrameToImageUtil', instance)), '$class'})), ((((Width * 3)) bsr 1)), ((((Height * 3)) bsr 1))) end)('GameFeatureImageCacheFactory':getInstance()),
        Graphics = (erlang:get({Image, '$class'})):getGraphics(Image),
        TranlateX = ((Width bsr 2)),
        TranlateY = ((Height bsr 2)),
        (erlang:get({Graphics, '$class'})):translate(Graphics, TranlateX, TranlateY),
        (erlang:get({AnimationInterface, '$class'})):paintXY(AnimationInterface, Graphics, 0, 0),
        (erlang:get({Graphics, '$class'})):translate(Graphics, (-TranlateX), (-TranlateY)),
        Image.

% throws Exception
getInstanceWH(This, Width, Height, AnimationInterface) when is_integer(Width), is_integer(Height) ->
        Image = (fun(Target_N66290) -> (erlang:get({Target_N66290, '$class'})):get(Target_N66290, 'Class':getName(erlang:get({erlang:get(allbinary_java:static_key('AnimationFrameToImageUtil', instance)), '$class'})), Width, Height) end)('GameFeatureImageCacheFactory':getInstance()),
        Graphics = (erlang:get({Image, '$class'})):getGraphics(Image),
        (erlang:get({AnimationInterface, '$class'})):paintXY(AnimationInterface, Graphics, 0, 0),
        Image.

