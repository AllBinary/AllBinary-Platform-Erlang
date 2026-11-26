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
% package org.allbinary.graphics.opengles
% import org.allbinary.game.configuration.feature.Features

-module('OpenGLFeatureUtil').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLFeatureUtil':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, anyThreed, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLFeatureUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        OpenGLConfiguration = 'OpenGLConfiguration':getInstance(),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        erlang:put({This, anyThreed}, ((erlang:get({OpenGLConfiguration, '$class'})):isOpenGL(OpenGLConfiguration) andalso (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'})))))).

isAnyThreed(This) ->
        erlang:get({This, anyThreed}).

