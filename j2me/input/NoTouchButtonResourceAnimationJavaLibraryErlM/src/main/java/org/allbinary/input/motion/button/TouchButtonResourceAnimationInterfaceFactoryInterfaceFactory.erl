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
% package org.allbinary.input.motion.button
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.logic.StdUtil

-module('TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) ->
    ok.


createFactory() ->
        'TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory':new("TouchButton Animations").

new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, Name, (fun(Target_N65878) -> (erlang:get({Target_N65878, '$class'})):createHashtable(Target_N65878) end)('StdUtil':getInstance()), (fun(Target_N65902) -> (erlang:get({Target_N65902, '$class'})):createHashtable(Target_N65902) end)('StdUtil':getInstance()), (fun(Target_N65926) -> (erlang:get({Target_N65926, '$class'})):createHashtable(Target_N65926) end)('StdUtil':getInstance())),
        init_fields(This).

% throws Exception
init(This, Level) when is_integer(Level) ->
        (erlang:get({This, '$class'})):initImageCache(This, 'ImageCacheFactory':getInstance(), Level);
init(This, Argument1) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1).

% throws Exception
initImageCache(This, ImageCache, Level) when is_integer(Level) ->
        try
        case (erlang:get({This, '$class'})):isInitialized(This) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
initImageCache(This, Argument1, Argument2) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':initImageCache(This, Argument1, Argument2).

isLoadingLevel(This, Level) when is_integer(Level) ->
        try
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case (Level =:= (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):getLevel(Target_N66288) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_TOUCH'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', 'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Level)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isLoadingLevel(This, Argument1) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Argument1).

isFeature(This) ->
        try
        case (not (fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):isDefault(Target_N66422, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) end)('Features':getInstance())) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

