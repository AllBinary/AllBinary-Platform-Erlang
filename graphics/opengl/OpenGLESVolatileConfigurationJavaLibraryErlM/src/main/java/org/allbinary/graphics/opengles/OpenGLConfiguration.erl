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
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Feature
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil

-module('OpenGLConfiguration').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, opengl}, false),
    erlang:put({This, type}, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL_AS_GAME_THREAD'})),
    erlang:put({This, imageColor}, erlang:get({'OpenGLFeatureFactory':getInstance(), 'IMAGE_COLOR_DEPTH_4444'})),
    erlang:put({This, color}, erlang:get({'OpenGLFeatureFactory':getInstance(), 'IMAGE_COLOR_DEPTH_4444'})),
    erlang:put({This, versionSelector}, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL_AUTO_SELECT'})),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('OpenGLConfiguration', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('OpenGLConfiguration', instance), 'OpenGLConfiguration':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('OpenGLConfiguration', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

write(This) ->
        ok.

% throws Exception
init(This) ->
        Features = 'Features':getInstance(),
        case (fun(Target_N66570) -> (erlang:get({Target_N66570, '$class'})):isChangedFeature(Target_N66570, erlang:get({'MainFeatureFactory':getInstance(), 'STATIC'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            case (erlang:get({This, '$class'})):isOpenGL(This) of
                true ->
                case (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'}))) of
                    true ->
                    (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):putF(Target_N66894, "Turning on OpenGL", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({Features, '$class'})):addDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})),
                    (fun(Target_N66993) -> (erlang:get({Target_N66993, '$class'})):putF(Target_N66993, allbinary_java:string_concat(["Using OpenGL Type Feature: ", (erlang:get({This, '$class'})):getType(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getType(This)),
                    (fun(Target_N67095) -> (erlang:get({Target_N67095, '$class'})):putF(Target_N67095, allbinary_java:string_concat(["Using OpenGL ImageColor Feature: ", (erlang:get({This, '$class'})):getImageColor(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getImageColor(This)),
                    (fun(Target_N67197) -> (erlang:get({Target_N67197, '$class'})):putF(Target_N67197, allbinary_java:string_concat(["Using OpenGL Color Feature: ", (erlang:get({This, '$class'})):getColor(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getColor(This)),
                    (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):putF(Target_N67299, allbinary_java:string_concat(["Using OpenGL Version Selector Feature: ", (erlang:get({This, '$class'})):getVersionSelector(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getVersionSelector(This));
                    false -> ok
                end;
                false ->
                (fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):putF(Target_N66779, "OpenGL is Off", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
            end;
            false ->
            case ((erlang:get({This, '$class'})):isOpenGL(This) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
                true ->
                'PreLogUtil':put("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}));
                false -> ok
            end
        end,
        'PreLogUtil':put((erlang:get({This, '$class'})):toString(This), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})).

% throws Exception
update(This, GameFeature, ColorLocked) when is_boolean(ColorLocked) ->
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67491', modified}, false),
        case (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL'})) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case (not (erlang:get({This, '$class'})):isOpenGL(This)) of
                    true ->
                    (erlang:get({This, '$class'})):setOpenGL(This, true),
                    erlang:put({local, ?MODULE, 'N67491', modified}, true);
                    false -> ok
                end;
                false ->
                case (erlang:get({This, '$class'})):isOpenGL(This) of
                    true ->
                    (erlang:get({This, '$class'})):setOpenGL(This, false),
                    erlang:put({local, ?MODULE, 'N67491', modified}, true);
                    false -> ok
                end
            end;
            false -> ok
        end,
        case ((GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS'})) orelse (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_AS_GAME_THREAD'}))) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case (GameFeature =/= (erlang:get({This, '$class'})):getType(This)) of
                    true ->
                    (erlang:get({This, '$class'})):setType(This, GameFeature),
                    erlang:put({local, ?MODULE, 'N67491', modified}, true);
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        case (((GameFeature =:= erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'})) orelse (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_565'}))) orelse (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_8888'}))) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case ((erlang:get({This, '$class'})):getImageColor(This) =/= GameFeature) of
                    true ->
                    (erlang:get({This, '$class'})):setImageColor(This, GameFeature),
                    case ColorLocked of
                        true ->
                        case (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'})) of
                            true ->
                            (erlang:get({This, '$class'})):setColor(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_4444'}));
                            false ->
                            case (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_565'})) of
                            true ->
                            (erlang:get({This, '$class'})):setColor(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_565'}));
                            false ->
                            case (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_8888'})) of
                            true ->
                            (erlang:get({This, '$class'})):setColor(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_8888'}));
                            false -> ok
                        end
                        end
                        end;
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N67491', modified}, true);
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        case (((GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_4444'})) orelse (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_565'}))) orelse (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_8888'}))) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case ((erlang:get({This, '$class'})):getColor(This) =/= GameFeature) of
                    true ->
                    (erlang:get({This, '$class'})):setColor(This, GameFeature),
                    erlang:put({local, ?MODULE, 'N67491', modified}, true);
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        case ((GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_AUTO_SELECT'})) orelse (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL_MINIMUM'}))) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                (erlang:get({This, '$class'})):setVersionSelector(This, GameFeature);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67491', modified}, true);
            false -> ok
        end.

setOpenGL(This, Opengl) when is_boolean(Opengl) ->
        erlang:put({This, opengl}, Opengl).

isOpenGL(This) ->
        erlang:get({This, opengl}).

setImageColor(This, ImageColor) ->
        erlang:put({This, imageColor}, ImageColor).

getImageColor(This) ->
        erlang:get({This, imageColor}).

setColor(This, Color) ->
        erlang:put({This, color}, Color).

getColor(This) ->
        erlang:get({This, color}).

setVersionSelector(This, VersionSelector) ->
        erlang:put({This, versionSelector}, VersionSelector).

getVersionSelector(This) ->
        erlang:get({This, versionSelector}).

setType(This, Type) ->
        erlang:put({This, type}, Type).

getType(This) ->
        erlang:get({This, type}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isOpenGL: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isOpenGL(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VersionSelector: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, (erlang:get({This, '$class'})):getVersionSelector(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Type: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, (erlang:get({This, '$class'})):getType(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Image Color: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, (erlang:get({This, '$class'})):getImageColor(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Color: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, (erlang:get({This, '$class'})):getColor(This))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

