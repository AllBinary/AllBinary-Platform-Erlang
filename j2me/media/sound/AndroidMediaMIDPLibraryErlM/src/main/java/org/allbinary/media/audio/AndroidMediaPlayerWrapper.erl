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
% package org.allbinary.media.audio
% import javax.microedition.media.MediaException
% import javax.microedition.media.Player
% import javax.microedition.media.PlayerListener
% import android.media.MediaPlayer
% import org.allbinary.android.NullAndroidCanvas
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('AndroidMediaPlayerWrapper').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicPlayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicPlayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_ANDROID_MEDIA_PLAYER_WRAPPER'}, 'AndroidMediaPlayerWrapper':createPlayerWrapper()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, mediaPlayer}, erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))),
    ok.


createPlayerWrapper() ->
        try
        try
            throw({'$return', 'AndroidMediaPlayerWrapper':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resource),
    This.

'$init'(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    'BasicPlayer':'$init'(This),
    init_fields(This),
        try
            case (Resource =:= erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) of
                true ->
                ok;
                false ->
                ResourceUtil = 'ResourceUtil':getInstance(),
                MediaPlayer = 'MediaPlayer':create((erlang:get({ResourceUtil, '$class'})):getContext(ResourceUtil), (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):intValue(Target_N66315) end)((erlang:get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Resource))),
                case (MediaPlayer =:= undefined) of
                    true ->
                    erlang:error({'Exception', (fun(Target_N66408) -> (erlang:get({Target_N66408, '$class'})):toString(Target_N66408) end)((fun(Target_N66415) -> (erlang:get({Target_N66415, '$class'})):append(Target_N66415, (fun(Target_N66485) -> (erlang:get({Target_N66485, '$class'})):toString(Target_N66485) end)((erlang:get({ResourceUtil, '$class'})):getResourceId(ResourceUtil, Resource))) end)((fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):append(Target_N66422, " with id: ") end)((fun(Target_N66429) -> (erlang:get({Target_N66429, '$class'})):append(Target_N66429, Resource) end)((fun(Target_N66436) -> (erlang:get({Target_N66436, '$class'})):append(Target_N66436, "Failed to create media player for: ") end)('StringMaker':new())))))});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):setMediaPlayer(This, MediaPlayer),
                (fun(Target_N66558) -> (erlang:get({Target_N66558, '$class'})):setLooping(Target_N66558, false) end)(erlang:get({This, mediaPlayer}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):put(Target_N66610, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), Resource]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end.

setLoopCount(This, Count) when is_integer(Count) ->
        'BasicPlayer':setLoopCount(This, Count),
        case ((erlang:get({This, mediaPlayer}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) andalso (erlang:get({This, mediaPlayer}) =/= undefined)) of
            true ->
            case (Count =:= 0) of
                true ->
                (fun(Target_N66907) -> (erlang:get({Target_N66907, '$class'})):setLooping(Target_N66907, false) end)(erlang:get({This, mediaPlayer}));
                false ->
                ok
            end;
            false -> ok
        end;
setLoopCount(This, Argument1) ->
    'BasicPlayer':setLoopCount(This, Argument1).

addPlayerListener(This, PlayerListener) ->
        'BasicPlayer':addPlayerListener(This, PlayerListener).

removePlayerListener(This, PlayerListener) ->
        'BasicPlayer':removePlayerListener(This, PlayerListener).

getState(This) ->
        try
        case (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):isPlaying(Target_N67167) end)(erlang:get({This, mediaPlayer})) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('Player', 'STARTED'))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('Player', 'PREFETCHED'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

close(This) ->
        try
            (fun(Target_N67289) -> (erlang:get({Target_N67289, '$class'})):release(Target_N67289) end)(erlang:get({This, mediaPlayer})),
            erlang:put({This, mediaPlayer}, erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER')))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67360) -> (erlang:get({Target_N67360, '$class'})):put(Target_N67360, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLOSE'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws MediaException
start(This) ->
        try
            case (fun(Target_N67501) -> (erlang:get({Target_N67501, '$class'})):isPlaying(Target_N67501) end)(erlang:get({This, mediaPlayer})) of
                true ->
                (fun(Target_N67528) -> (erlang:get({Target_N67528, '$class'})):pause(Target_N67528) end)(erlang:get({This, mediaPlayer})),
                (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):seekTo(Target_N67551, 0) end)(erlang:get({This, mediaPlayer}));
                false -> ok
            end,
            (fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):start(Target_N67588) end)(erlang:get({This, mediaPlayer})),
            'BasicPlayer':start(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):put(Target_N67642, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws MediaException
stop(This) ->
        try
            (fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):stop(Target_N67798) end)(erlang:get({This, mediaPlayer})),
            (fun(Target_N67821) -> (erlang:get({Target_N67821, '$class'})):prepare(Target_N67821) end)(erlang:get({This, mediaPlayer})),
            'BasicPlayer':stop(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):put(Target_N67871, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "stop", E) end)(erlang:get({This, logUtil}))
        end.

update(This, Event) when (is_list(Event) orelse Event =:= undefined) ->
        (fun(Target_N68004) -> (erlang:get({Target_N68004, '$class'})):putF(Target_N68004, allbinary_java:string_concat(["LineEvent: ", Event]), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        Size = (fun(Target_N68077) -> (erlang:get({Target_N68077, '$class'})):size(Target_N68077) end)(erlang:get({This, listenersList})),
        lists:foreach(fun(Index) ->
            Listener = array:get(Index, erlang:get({erlang:get({This, listenersList}), objectArray})),
            (erlang:get({Listener, '$class'})):playerUpdate(Listener, This, Event, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}))
        end, lists:seq(0, Size - 1));
update(This, Argument1) ->
    'BasicPlayer':update(This, Argument1).

setVolume(This, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        (fun(Target_N68358) -> (erlang:get({Target_N68358, '$class'})):setVolume(Target_N68358, ((float(LeftVolume)) / 100.0), ((float(RightVolume)) / 100.0)) end)(erlang:get({This, mediaPlayer}));
setVolume(This, Argument1, Argument2) ->
    'BasicPlayer':setVolume(This, Argument1, Argument2).

getDuration(This) ->
        trunc((fun(Target_N68524) -> (erlang:get({Target_N68524, '$class'})):getDuration(Target_N68524) end)(erlang:get({This, mediaPlayer}))).

setMediaPlayer(This, MediaPlayer) ->
        erlang:put({This, mediaPlayer}, MediaPlayer).

getMediaPlayer(This) ->
        erlang:get({This, mediaPlayer}).

