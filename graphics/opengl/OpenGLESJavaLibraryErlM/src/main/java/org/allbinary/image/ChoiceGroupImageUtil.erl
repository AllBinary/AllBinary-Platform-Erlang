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
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.ChoiceGroupImageFactory
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Image
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features

-module('ChoiceGroupImageUtil').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ChoiceGroupImageUtil':new()),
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
        erlang:get(allbinary_java:static_key('ChoiceGroupImageUtil', instance)).

init(This) ->
        Features = 'Features':getInstance(),
        ChoiceGroupFactory = 'ChoiceGroupImageFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N65856', imageArray}, (erlang:get({ChoiceGroupFactory, '$class'})):getImageArray(ChoiceGroupFactory)),
        case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) of
            true ->
            PreResourceImageUtil = 'PreResourceImageUtil':getInstance(),
            Size = array:size(erlang:get({local, ?MODULE, 'N65856', imageArray})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65856', imageArray}, array:set(Index, (erlang:get({PreResourceImageUtil, '$class'})):encapsulate(PreResourceImageUtil, array:get(Index, erlang:get({local, ?MODULE, 'N65856', imageArray}))), erlang:get({local, ?MODULE, 'N65856', imageArray})))
            end, lists:seq(0, Size - 1)),
            (erlang:get({ChoiceGroupFactory, '$class'})):init(ChoiceGroupFactory, erlang:get({local, ?MODULE, 'N65856', imageArray}));
            false -> ok
        end.

update(This, Gl) ->
        Features = 'Features':getInstance(),
        ChoiceGroupFactory = 'ChoiceGroupImageFactory':getInstance(),
        ImageArray = (erlang:get({ChoiceGroupFactory, '$class'})):getImageArray(ChoiceGroupFactory),
        case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) of
            true ->
            PreResourceImageUtil = 'PreResourceImageUtil':getInstance(),
            Size = array:size(ImageArray),
            lists:foreach(fun(Index) ->
                (erlang:get({PreResourceImageUtil, '$class'})):updateGL(PreResourceImageUtil, Gl, array:get(Index, ImageArray))
            end, lists:seq(0, Size - 1));
            false -> ok
        end,
        (erlang:get({ChoiceGroupFactory, '$class'})):init(ChoiceGroupFactory, ImageArray)
% unreachable Java overload update(Graphics graphics) has the same guards as an earlier clause
.

update__LGL_2(This, Gl) ->
        Features = 'Features':getInstance(),
        ChoiceGroupFactory = 'ChoiceGroupImageFactory':getInstance(),
        ImageArray = (erlang:get({ChoiceGroupFactory, '$class'})):getImageArray(ChoiceGroupFactory),
        case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) of
            true ->
            PreResourceImageUtil = 'PreResourceImageUtil':getInstance(),
            Size = array:size(ImageArray),
            lists:foreach(fun(Index) ->
                (erlang:get({PreResourceImageUtil, '$class'})):updateGL(PreResourceImageUtil, Gl, array:get(Index, ImageArray))
            end, lists:seq(0, Size - 1));
            false -> ok
        end,
        (erlang:get({ChoiceGroupFactory, '$class'})):init(ChoiceGroupFactory, ImageArray).

update__LGraphics_2(This, Graphics) ->
        Features = 'Features':getInstance(),
        ChoiceGroupFactory = 'ChoiceGroupImageFactory':getInstance(),
        ImageArray = (erlang:get({ChoiceGroupFactory, '$class'})):getImageArray(ChoiceGroupFactory),
        case (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) of
            true ->
            PreResourceImageUtil = 'PreResourceImageUtil':getInstance(),
            Size = array:size(ImageArray),
            lists:foreach(fun(Index) ->
                (erlang:get({PreResourceImageUtil, '$class'})):update(PreResourceImageUtil, Graphics, array:get(Index, ImageArray))
            end, lists:seq(0, Size - 1));
            false -> ok
        end,
        (erlang:get({ChoiceGroupFactory, '$class'})):init(ChoiceGroupFactory, ImageArray).


