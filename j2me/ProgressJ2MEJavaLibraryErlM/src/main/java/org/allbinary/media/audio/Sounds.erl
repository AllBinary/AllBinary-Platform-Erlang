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
% import javax.microedition.media.Player
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('Sounds').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, soundStrings}, 'SoundStrings':getInstance()),
    allbinary_java:init_field(This, soundsFactoryInterface, undefined),
    ok.


new(SoundsFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SoundsFactoryInterface),
    This.

'$init'(This, SoundsFactoryInterface) ->
    init_fields(This),
        erlang:put({This, soundsFactoryInterface}, SoundsFactoryInterface).

% throws Exception
init(This) ->
        (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):putF(Target_N66098, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
        CommonLabels = 'CommonLabels':getInstance(),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (fun(Target_N66265) -> (erlang:get({Target_N66265, '$class'})):init(Target_N66265) end)(erlang:get({This, soundsFactoryInterface})),
        SoundInterfaceArray = (fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):getSoundInterfaceArray(Target_N66303) end)(erlang:get({This, soundsFactoryInterface})),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66087', indexInteger}, undefined),
        erlang:put({local, ?MODULE, 'N66087', indexString}, undefined),
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(I) ->
            SoundInterface = array:get(I, SoundInterfaceArray),
            case (SoundInterface =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66087', indexInteger}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, I)),
                erlang:put({local, ?MODULE, 'N66087', indexString}, (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):toString(Target_N66638) end)(erlang:get({local, ?MODULE, 'N66087', indexInteger}))),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'INDEX_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N66087', indexString})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, soundStrings}), 'SOUND'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({SoundInterface, '$class'}))),
                (fun(Target_N66861) -> (erlang:get({Target_N66861, '$class'})):putF(Target_N66861, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                (erlang:get({SoundInterface, '$class'})):init(SoundInterface),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 100, (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):toString(Target_N66966) end)((fun(Target_N66973) -> (erlang:get({Target_N66973, '$class'})):append(Target_N66973, erlang:get({local, ?MODULE, 'N66087', indexString})) end)((fun(Target_N66980) -> (erlang:get({Target_N66980, '$class'})):append(Target_N66980, erlang:get({erlang:get({This, soundStrings}), 'INIT_SOUND'})) end)('StringMaker':new()))));
                false -> ok
            end
        end, lists:seq(0, array:size(SoundInterfaceArray) - 1)),
        (fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):setInitialized(Target_N67118, true) end)(erlang:get({This, soundsFactoryInterface})),
        (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):putF(Target_N67148, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})).

% throws Exception
stopAll(This) ->
        (fun(Target_N67251) -> (erlang:get({Target_N67251, '$class'})):putF(Target_N67251, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, soundStrings}), 'STOP_ALL'})) end)(erlang:get({This, logUtil})),
        SoundInterfaceArray = (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):getSoundInterfaceArray(Target_N67333) end)(erlang:get({This, soundsFactoryInterface})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67240', player}, undefined),
        lists:foreach(fun(Index) ->
            case (array:get(Index, SoundInterfaceArray) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67240', player}, (fun(Target_N67509) -> (erlang:get({Target_N67509, '$class'})):getPlayerP(Target_N67509) end)(array:get(Index, SoundInterfaceArray))),
                case (erlang:get({local, ?MODULE, 'N67240', player}) =/= undefined) of
                    true ->
                    (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):stop(Target_N67566) end)(erlang:get({local, ?MODULE, 'N67240', player})),
                    (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, 100, erlang:get({erlang:get({This, soundStrings}), 'STOPPING_SOUND'}), Index);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(SoundInterfaceArray) - 1)).

% throws Exception
closeAll(This) ->
        (fun(Target_N67756) -> (erlang:get({Target_N67756, '$class'})):putF(Target_N67756, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, soundStrings}), 'CLOSE_ALL'})) end)(erlang:get({This, logUtil})),
        SoundInterfaceArray = (fun(Target_N67838) -> (erlang:get({Target_N67838, '$class'})):getSoundInterfaceArray(Target_N67838) end)(erlang:get({This, soundsFactoryInterface})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67745', player}, undefined),
        lists:foreach(fun(Index) ->
            case (array:get(Index, SoundInterfaceArray) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67745', player}, (fun(Target_N68014) -> (erlang:get({Target_N68014, '$class'})):getPlayerP(Target_N68014) end)(array:get(Index, SoundInterfaceArray))),
                case (erlang:get({local, ?MODULE, 'N67745', player}) =/= undefined) of
                    true ->
                    (fun(Target_N68071) -> (erlang:get({Target_N68071, '$class'})):close(Target_N68071) end)(erlang:get({local, ?MODULE, 'N67745', player})),
                    (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, 100, erlang:get({erlang:get({This, soundStrings}), 'CLOSING_SOUND'}), Index);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(SoundInterfaceArray) - 1)).

