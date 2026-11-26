% Generated Code Do Not Modify
% package org.allbinary.configuration
% import java.io.Closeable
% import java.io.InputStream
% import java.io.OutputStream
% import org.allbinary.game.configuration.feature.Feature
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.AbDataInputStream
% import org.allbinary.logic.io.AbDataOutputStream
% import org.allbinary.logic.io.FileStreamFactory
% import org.allbinary.logic.io.NullCloseable
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.FileFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('ApplicationConfiguration').
-allbinary_package('org.allbinary.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, fullscreen}, true),
    erlang:put({This, showTitleBar}, false),
    erlang:put({This, progressBarView}, false),
    erlang:put({This, 'FILE'}, "ReloadConfiguration.dat"),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('ApplicationConfiguration', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('ApplicationConfiguration', instance), 'ApplicationConfiguration':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('ApplicationConfiguration', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            case (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):isFile(Target_N66487, erlang:get({This, 'FILE'})) end)('FileFactory':getInstance()) of
                true ->
                (erlang:get({This, '$class'})):read(This);
                false ->
                (erlang:get({This, '$class'})):write(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):put(Target_N66635, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
read(This) ->
        FileInputStreamFactory = 'FileStreamFactory':getInstance(),
        FileInputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileInputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, 'FILE'})),
        DataInputStream = 'AbDataInputStream':new(FileInputStream),
        FullScreen = (erlang:get({DataInputStream, '$class'})):readInt(DataInputStream),
        case (FullScreen =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setFullscreen(This, false);
            false ->
            case (FullScreen =:= 1) of
            true ->
            (erlang:get({This, '$class'})):setFullscreen(This, true);
            false ->
            erlang:error({'Exception', "Invalid FullScreen ActivityConfiguration"})
        end
        end,
        ProgressBarView = (erlang:get({DataInputStream, '$class'})):readInt(DataInputStream),
        case (ProgressBarView =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setProgressBarView(This, false);
            false ->
            case (ProgressBarView =:= 1) of
            true ->
            (erlang:get({This, '$class'})):setProgressBarView(This, true);
            false ->
            erlang:error({'Exception', "Invalid ProgressBarView ActivityConfiguration"})
        end
        end,
        ShowTitleBar = (erlang:get({DataInputStream, '$class'})):readInt(DataInputStream),
        case (ShowTitleBar =:= 0) of
            true ->
            (erlang:get({This, '$class'})):setShowTitleBar(This, false);
            false ->
            case (ShowTitleBar =:= 1) of
            true ->
            (erlang:get({This, '$class'})):setShowTitleBar(This, true);
            false ->
            erlang:error({'Exception', "Invalid ShowTitleBar ActivityConfiguration"})
        end
        end,
        (fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):putF(Target_N67464, allbinary_java:string_concat(["Read Configuration: ", (erlang:get({This, '$class'})):toString(This)]), This, "read") end)(erlang:get({This, logUtil})).

% throws Exception
write(This) ->
        erlang:put({local, ?MODULE, 'N67546', closeable}, erlang:get(allbinary_java:static_key('NullCloseable', 'NULL_CLOSEABLE'))),
        try
            (fun(Target_N67654) -> (erlang:get({Target_N67654, '$class'})):putF(Target_N67654, allbinary_java:string_concat(["Write Configuration: ", (erlang:get({This, '$class'})):toString(This)]), This, "write") end)(erlang:get({This, logUtil})),
            FileInputStreamFactory = 'FileStreamFactory':getInstance(),
            FileOutputStream = (erlang:get({FileInputStreamFactory, '$class'})):getFileOutputStreamInstance(FileInputStreamFactory, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, 'FILE'})),
            DataOutputStream = 'AbDataOutputStream':new(FileOutputStream),
            erlang:put({local, ?MODULE, 'N67546', closeable}, DataOutputStream),
            case (erlang:get({This, '$class'})):isFullscreen(This) of
                true ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 1);
                false ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 0)
            end,
            case (erlang:get({This, '$class'})):isProgressBarView(This) of
                true ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 1);
                false ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 0)
            end,
            case (erlang:get({This, '$class'})):isShowTitleBar(This) of
                true ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 1);
                false ->
                (erlang:get({DataOutputStream, '$class'})):writeInt(DataOutputStream, 0)
            end,
            (erlang:get({DataOutputStream, '$class'})):flush(DataOutputStream)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        after
            (fun(Target_N67608) -> (erlang:get({Target_N67608, '$class'})):close(Target_N67608, erlang:get({local, ?MODULE, 'N67546', closeable})) end)('StreamUtil':getInstance())
        end.

% throws Exception
update(This, GameFeature) ->
        case (GameFeature =:= erlang:get({'MainFeatureFactory':getInstance(), 'FULL_SCREEN'})) of
            true ->
            Features = 'Features':getInstance(),
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                case (not (erlang:get({This, '$class'})):isFullscreen(This)) of
                    true ->
                    (erlang:get({This, '$class'})):setFullscreen(This, true),
                    (erlang:get({This, '$class'})):write(This);
                    false -> ok
                end;
                false ->
                case (erlang:get({This, '$class'})):isFullscreen(This) of
                    true ->
                    (erlang:get({This, '$class'})):setFullscreen(This, false),
                    (erlang:get({This, '$class'})):write(This);
                    false -> ok
                end
            end;
            false -> ok
        end.

setFullscreen(This, Fullscreen) when is_boolean(Fullscreen) ->
        erlang:put({This, fullscreen}, Fullscreen).

isFullscreen(This) ->
        erlang:get({This, fullscreen}).

setShowTitleBar(This, ShowTitleBar) when is_boolean(ShowTitleBar) ->
        erlang:put({This, showTitleBar}, ShowTitleBar).

isShowTitleBar(This) ->
        erlang:get({This, showTitleBar}).

setProgressBarView(This, ProgressBarView) when is_boolean(ProgressBarView) ->
        erlang:put({This, progressBarView}, ProgressBarView).

isProgressBarView(This) ->
        erlang:get({This, progressBarView}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "isFullscreen: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isFullscreen(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isProgressBarView: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isProgressBarView(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " isShowTitleBar: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isShowTitleBar(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

