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
% package org.allbinary.game.layer.resources
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeature
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.opengles.OpenGLFeatureUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('GameGraphicsResourceUtil').
-allbinary_package('org.allbinary.game.layer.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'SPRITE'}, "_sprite"),
    erlang:put({This, 'QUARTER'}, "_quarter"),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameGraphicsResourceUtil', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameGraphicsResourceUtil', instance), 'GameGraphicsResourceUtil':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameGraphicsResourceUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            erlang:put({This, name}, (erlang:get({This, '$class'})):getString(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):put(Target_N66411, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
getString(This) ->
        GraphicsFeatureFactory = 'GraphicsFeatureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66513', graphicsFeature}, erlang:get({GraphicsFeatureFactory, 'NONE'})),
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66513', graphicsFeature}, erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'}));
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'SPRITE_FULL_GRAPHICS'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66513', graphicsFeature}, erlang:get({GraphicsFeatureFactory, 'SPRITE_FULL_GRAPHICS'}));
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'SPRITE_QUARTER_ROTATION_GRAPHICS'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66513', graphicsFeature}, erlang:get({GraphicsFeatureFactory, 'SPRITE_QUARTER_ROTATION_GRAPHICS'}));
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_ROTATION_ON_THE_FLY'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66513', graphicsFeature}, erlang:get({GraphicsFeatureFactory, 'IMAGE_ROTATION_ON_THE_FLY'}));
            false -> ok
        end
        end
        end
        end,
        (erlang:get({This, '$class'})):getStringForFeature(This, erlang:get({local, ?MODULE, 'N66513', graphicsFeature})).

% throws Exception
getStringForFeature(This, GraphicsFeature) ->
        StringBuffer = 'StringMaker':new(),
        GraphicsFeatureFactory = 'GraphicsFeatureFactory':getInstance(),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        Features = 'Features':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'VECTOR_GRAPHICS'})) of
            true ->
            ok;
            false ->
            case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_GRAPHICS'})) of
            true ->
            case ((GraphicsFeature =:= erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'})) orelse (GraphicsFeature =:= erlang:get({GraphicsFeatureFactory, 'IMAGE_ROTATION_ON_THE_FLY'}))) of
                true ->
                ok;
                false ->
                case (GraphicsFeature =:= erlang:get({GraphicsFeatureFactory, 'SPRITE_FULL_GRAPHICS'})) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPRITE'}));
                false ->
                case (GraphicsFeature =:= erlang:get({GraphicsFeatureFactory, 'SPRITE_QUARTER_ROTATION_GRAPHICS'})) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'QUARTER'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SPRITE'}));
                false ->
                erlang:error({'Exception', "None/Unknown Sub Image Resource Type Specified"})
            end
            end
            end;
            false ->
            case (fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):isAnyThreed(Target_N67315) end)('OpenGLFeatureUtil':getInstance()) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CanvasStrings':getInstance(), 'OBJ_MODEL'}));
            false ->
            erlang:error({'Exception', "None/Unknown Main Image Resource Type Specified"})
        end
        end
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getName(This) ->
        erlang:get({This, name}).

