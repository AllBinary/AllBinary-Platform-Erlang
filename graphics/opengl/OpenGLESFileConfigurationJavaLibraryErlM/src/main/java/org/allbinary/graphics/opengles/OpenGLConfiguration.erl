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
% import java.io.Closeable
% import java.io.DataInputStream
% import java.io.InputStream
% import java.io.OutputStream
% import org.allbinary.TsUtil
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.FileStreamFactory
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.FileFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.Feature
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.io.NullCloseable

-module('OpenGLConfiguration').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'FILE'}, "OpenGLConfiguration.dat"),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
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
        try
            case (fun(Target_N66832) -> (erlang:get({Target_N66832, '$class'})):isFile(Target_N66832, erlang:get({This, 'FILE'})) end)('FileFactory':getInstance()) of
                true ->
                (erlang:get({This, '$class'})):read(This);
                false ->
                (erlang:get({This, '$class'})):write(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66934) -> (erlang:get({Target_N66934, '$class'})):put(Target_N66934, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
read(This) ->
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        FileInputStreamFactory = 'FileStreamFactory':getInstance(),
        FileInputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileInputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, 'FILE'})),
        DataInputStream = 'DataInputStream':new(FileInputStream),
        OpenGLValue = (erlang:get({DataInputStream, '$class'})):readInt(DataInputStream),
        case (OpenGLValue =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setOpenGL(This, false);
            false ->
            case (OpenGLValue =:= 1) of
            true ->
            (erlang:get({This, '$class'})):setOpenGL(This, true);
            false ->
            erlang:error({'Exception', "Invalid OpenGL Setting"})
        end
        end,
        Version = (erlang:get({DataInputStream, '$class'})):readUTF(DataInputStream),
        case ((fun(Target_N67528) -> (erlang:get({Target_N67528, '$class'})):compareTo(Target_N67528, Version, (fun(Target_N67556) -> (erlang:get({Target_N67556, '$class'})):getName(Target_N67556) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_AUTO_SELECT'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setVersionSelector(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_AUTO_SELECT'}));
            false ->
            case ((fun(Target_N67594) -> (erlang:get({Target_N67594, '$class'})):compareTo(Target_N67594, Version, (fun(Target_N67622) -> (erlang:get({Target_N67622, '$class'})):getName(Target_N67622) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_MINIMUM'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setVersionSelector(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_MINIMUM'}));
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["OpenGLConfiguration: Error reading version selector: ", Version])})
        end
        end,
        Type = (erlang:get({DataInputStream, '$class'})):readUTF(DataInputStream),
        case ((fun(Target_N67837) -> (erlang:get({Target_N67837, '$class'})):compareTo(Target_N67837, Type, (fun(Target_N67865) -> (erlang:get({Target_N67865, '$class'})):getName(Target_N67865) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_AS_GAME_THREAD'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setType(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_AS_GAME_THREAD'}));
            false ->
            case ((fun(Target_N67903) -> (erlang:get({Target_N67903, '$class'})):compareTo(Target_N67903, Type, (fun(Target_N67931) -> (erlang:get({Target_N67931, '$class'})):getName(Target_N67931) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setType(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS'}));
            false ->
            erlang:error({'Exception', "OpenGLConfiguration: Error reading image color"})
        end
        end,
        ImageColor = (erlang:get({DataInputStream, '$class'})):readUTF(DataInputStream),
        case ((fun(Target_N68133) -> (erlang:get({Target_N68133, '$class'})):compareTo(Target_N68133, ImageColor, (fun(Target_N68161) -> (erlang:get({Target_N68161, '$class'})):getName(Target_N68161) end)(erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setImageColor(This, erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'}));
            false ->
            case ((fun(Target_N68199) -> (erlang:get({Target_N68199, '$class'})):compareTo(Target_N68199, ImageColor, (fun(Target_N68227) -> (erlang:get({Target_N68227, '$class'})):getName(Target_N68227) end)(erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setImageColor(This, erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'}));
            false ->
            case ((fun(Target_N68265) -> (erlang:get({Target_N68265, '$class'})):compareTo(Target_N68265, ImageColor, (fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):getName(Target_N68293) end)(erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setImageColor(This, erlang:get({OpenGLFeatureFactory, 'IMAGE_COLOR_DEPTH_4444'}));
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["OpenGLConfiguration: Error reading image color: ", ImageColor])})
        end
        end
        end,
        Color = (erlang:get({DataInputStream, '$class'})):readUTF(DataInputStream),
        case ((fun(Target_N68550) -> (erlang:get({Target_N68550, '$class'})):compareTo(Target_N68550, Color, (fun(Target_N68578) -> (erlang:get({Target_N68578, '$class'})):getName(Target_N68578) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_4444'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setColor(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_4444'}));
            false ->
            case ((fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):compareTo(Target_N68616, Color, (fun(Target_N68644) -> (erlang:get({Target_N68644, '$class'})):getName(Target_N68644) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_565'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setColor(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_565'}));
            false ->
            case ((fun(Target_N68682) -> (erlang:get({Target_N68682, '$class'})):compareTo(Target_N68682, Color, (fun(Target_N68710) -> (erlang:get({Target_N68710, '$class'})):getName(Target_N68710) end)(erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_8888'}))) end)(erlang:get({This, tsUtil})) =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setColor(This, erlang:get({OpenGLFeatureFactory, 'OPENGL_COLOR_DEPTH_8888'}));
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["OpenGLConfiguration: Error reading color: ", Color])})
        end
        end
        end,
        'PreLogUtil':put(allbinary_java:string_concat(["Read Configuration: ", (erlang:get({This, '$class'})):toString(This)]), This, "read").

% throws Exception
write(This) ->
        erlang:put({local, ?MODULE, 'N68988', closeable}, erlang:get(allbinary_java:static_key('NullCloseable', 'NULL_CLOSEABLE'))),
        try
            'PreLogUtil':put(allbinary_java:string_concat(["Write Configuration: ", (erlang:get({This, '$class'})):toString(This)]), This, "write"),
            FileInputStreamFactory = 'FileStreamFactory':getInstance(),
            FileOutputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileOutputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, 'FILE'})),
            DataOutputStream = 'AbDataOutputStream':new(FileOutputStream),
            erlang:put({local, ?MODULE, 'N68988', closeable}, DataOutputStream),
            case (erlang:get({This, '$class'})):isOpenGL(This) of
                true ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 1);
                false ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 0)
            end,
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, (fun(Target_N69470) -> (erlang:get({Target_N69470, '$class'})):getName(Target_N69470) end)((erlang:get({This, '$class'})):getVersionSelector(This))),
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, (fun(Target_N69512) -> (erlang:get({Target_N69512, '$class'})):getName(Target_N69512) end)((erlang:get({This, '$class'})):getType(This))),
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, (fun(Target_N69554) -> (erlang:get({Target_N69554, '$class'})):getName(Target_N69554) end)((erlang:get({This, '$class'})):getImageColor(This))),
            (erlang:get({DataOutputStream, '$class'})):writeUTF(DataOutputStream, (fun(Target_N69596) -> (erlang:get({Target_N69596, '$class'})):getName(Target_N69596) end)((erlang:get({This, '$class'})):getColor(This))),
            (erlang:get({DataOutputStream, '$class'})):flush(DataOutputStream)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            (fun(Target_N69050) -> (erlang:get({Target_N69050, '$class'})):close(Target_N69050, erlang:get({local, ?MODULE, 'N68988', closeable})) end)('StreamUtil':getInstance())
        end.

% throws Exception
init(This) ->
        Features = 'Features':getInstance(),
        case (fun(Target_N69773) -> (erlang:get({Target_N69773, '$class'})):isChangedFeature(Target_N69773, erlang:get({'MainFeatureFactory':getInstance(), 'STATIC'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
            case (erlang:get({This, '$class'})):isOpenGL(This) of
                true ->
                case (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'}))) of
                    true ->
                    case (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'}))) of
                        true ->
                        (fun(Target_N70329) -> (erlang:get({Target_N70329, '$class'})):putF(Target_N70329, "Turning on OpenGL as Default", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                        (erlang:get({Features, '$class'})):addDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})),
                        (fun(Target_N70428) -> (erlang:get({Target_N70428, '$class'})):putF(Target_N70428, allbinary_java:string_concat(["Using OpenGL Type Feature: ", (erlang:get({This, '$class'})):getType(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                        (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getType(This)),
                        (fun(Target_N70530) -> (erlang:get({Target_N70530, '$class'})):putF(Target_N70530, allbinary_java:string_concat(["Using OpenGL ImageColor Feature: ", (erlang:get({This, '$class'})):getImageColor(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                        (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getImageColor(This)),
                        (fun(Target_N70632) -> (erlang:get({Target_N70632, '$class'})):putF(Target_N70632, allbinary_java:string_concat(["Using OpenGL Color Feature: ", (erlang:get({This, '$class'})):getColor(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                        (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getColor(This)),
                        (fun(Target_N70734) -> (erlang:get({Target_N70734, '$class'})):putF(Target_N70734, allbinary_java:string_concat(["Using OpenGL Version Selector Feature: ", (erlang:get({This, '$class'})):getVersionSelector(This)]), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                        (erlang:get({Features, '$class'})):addDefault(Features, (erlang:get({This, '$class'})):getVersionSelector(This));
                        false -> ok
                    end;
                    false ->
                    (fun(Target_N70214) -> (erlang:get({Target_N70214, '$class'})):putF(Target_N70214, "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
                end;
                false ->
                (fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):putF(Target_N70032, "OpenGL is Off", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
            end;
            false ->
            case ((erlang:get({This, '$class'})):isOpenGL(This) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
                true ->
                'PreLogUtil':put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}));
                false -> ok
            end
        end,
        'PreLogUtil':put((erlang:get({This, '$class'})):toString(This), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})).

% throws Exception
update(This, GameFeature, ColorLocked) when is_boolean(ColorLocked) ->
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N70933', modified}, false),
        case (GameFeature =:= erlang:get({OpenGLFeatureFactory, 'OPENGL'})) of
            true ->
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case (not (erlang:get({This, '$class'})):isOpenGL(This)) of
                    true ->
                    (erlang:get({This, '$class'})):setOpenGL(This, true),
                    erlang:put({local, ?MODULE, 'N70933', modified}, true);
                    false -> ok
                end;
                false ->
                case (erlang:get({This, '$class'})):isOpenGL(This) of
                    true ->
                    (erlang:get({This, '$class'})):setOpenGL(This, false),
                    erlang:put({local, ?MODULE, 'N70933', modified}, true);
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
                    erlang:put({local, ?MODULE, 'N70933', modified}, true);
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
                    erlang:put({local, ?MODULE, 'N70933', modified}, true);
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
                    erlang:put({local, ?MODULE, 'N70933', modified}, true);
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
            erlang:put({local, ?MODULE, 'N70933', modified}, true);
            false -> ok
        end,
        case erlang:get({local, ?MODULE, 'N70933', modified}) of
            true ->
            (erlang:get({This, '$class'})):write(This);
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

