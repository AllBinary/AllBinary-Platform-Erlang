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
% import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('OpenGLOptions').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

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


init(This) ->
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case (fun(Target_N65757) -> (erlang:get({Target_N65757, '$class'})):isFeature(Target_N65757, erlang:get({OpenGLFeatureFactory, 'OPENGL_OPTIONS'})) end)('Features':getInstance()) of
            true ->
            OpenGLMultipleList = 'BasicArrayListD':new(),
            (erlang:get({OpenGLMultipleList, '$class'})):add(OpenGLMultipleList, erlang:get({OpenGLFeatureFactory, 'OPENGL'})),
            (fun(Target_N65886) -> (erlang:get({Target_N65886, '$class'})):add(Target_N65886, "OpenGL (Complete Restart)", OpenGLMultipleList) end)('GameFeatureChoiceGroups':getMultipleInstance()),
            OpenGLVersionSelectorMultipleList = 'BasicArrayListD':new(),
            (erlang:get({OpenGLVersionSelectorMultipleList, '$class'})):add(OpenGLVersionSelectorMultipleList, erlang:get({OpenGLFeatureFactory, 'OPENGL_AUTO_SELECT'})),
            (erlang:get({OpenGLVersionSelectorMultipleList, '$class'})):add(OpenGLVersionSelectorMultipleList, erlang:get({OpenGLFeatureFactory, 'OPENGL_MINIMUM'})),
            (fun(Target_N66046) -> (erlang:get({Target_N66046, '$class'})):add(Target_N66046, "OpenGL Version Selector", OpenGLVersionSelectorMultipleList) end)('GameFeatureChoiceGroups':getExclusiveInstance()),
            OpenGLImageColorMultipleList = 'BasicArrayListD':new(),
            (erlang:get({OpenGLImageColorMultipleList, '$class'})):add(OpenGLImageColorMultipleList, erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'})),
            (erlang:get({OpenGLImageColorMultipleList, '$class'})):add(OpenGLImageColorMultipleList, erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_8888'})),
            (fun(Target_N66214) -> (erlang:get({Target_N66214, '$class'})):add(Target_N66214, "OpenGL Image Color RGBA", OpenGLImageColorMultipleList) end)('GameFeatureChoiceGroups':getExclusiveInstance());
            false -> ok
        end.

