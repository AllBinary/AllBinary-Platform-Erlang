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
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.string.CommonLabels
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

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
            SoundInterfaceCanBeNull = array:get(I, SoundInterfaceArray),
            case (SoundInterfaceCanBeNull =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66087', indexInteger}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, I)),
                erlang:put({local, ?MODULE, 'N66087', indexString}, (fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):toString(Target_N66631) end)(erlang:get({local, ?MODULE, 'N66087', indexInteger}))),
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'INDEX_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N66087', indexString})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, soundStrings}), 'SOUND'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({SoundInterfaceCanBeNull, '$class'}))),
                (fun(Target_N66854) -> (erlang:get({Target_N66854, '$class'})):putF(Target_N66854, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})),
                (erlang:get({SoundInterfaceCanBeNull, '$class'})):init(SoundInterfaceCanBeNull),
                (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, 100, (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):toString(Target_N66959) end)((fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):append(Target_N66966, erlang:get({local, ?MODULE, 'N66087', indexString})) end)((fun(Target_N66973) -> (erlang:get({Target_N66973, '$class'})):append(Target_N66973, erlang:get({erlang:get({This, soundStrings}), 'INIT_SOUND'})) end)('StringMaker':new()))));
                false -> ok
            end
        end, lists:seq(0, array:size(SoundInterfaceArray) - 1)),
        (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):setInitialized(Target_N67111, true) end)(erlang:get({This, soundsFactoryInterface})),
        (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):putF(Target_N67141, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil})).

% throws Exception
stopAll(This) ->
        (fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):putF(Target_N67244, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, soundStrings}), 'STOP_ALL'})) end)(erlang:get({This, logUtil})),
        SoundInterfaceArray = (fun(Target_N67326) -> (erlang:get({Target_N67326, '$class'})):getSoundInterfaceArray(Target_N67326) end)(erlang:get({This, soundsFactoryInterface})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67233', player}, undefined),
        lists:foreach(fun(Index) ->
            case (array:get(Index, SoundInterfaceArray) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67233', player}, (fun(Target_N67502) -> (erlang:get({Target_N67502, '$class'})):getPlayerP(Target_N67502) end)(array:get(Index, SoundInterfaceArray))),
                case (erlang:get({local, ?MODULE, 'N67233', player}) =/= undefined) of
                    true ->
                    (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):stop(Target_N67559) end)(erlang:get({local, ?MODULE, 'N67233', player})),
                    (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, 100, erlang:get({erlang:get({This, soundStrings}), 'STOPPING_SOUND'}), Index);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(SoundInterfaceArray) - 1)).

% throws Exception
closeAll(This) ->
        (fun(Target_N67749) -> (erlang:get({Target_N67749, '$class'})):putF(Target_N67749, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, soundStrings}), 'CLOSE_ALL'})) end)(erlang:get({This, logUtil})),
        SoundInterfaceArray = (fun(Target_N67831) -> (erlang:get({Target_N67831, '$class'})):getSoundInterfaceArray(Target_N67831) end)(erlang:get({This, soundsFactoryInterface})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67738', player}, undefined),
        lists:foreach(fun(Index) ->
            case (array:get(Index, SoundInterfaceArray) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67738', player}, (fun(Target_N68007) -> (erlang:get({Target_N68007, '$class'})):getPlayerP(Target_N68007) end)(array:get(Index, SoundInterfaceArray))),
                case (erlang:get({local, ?MODULE, 'N67738', player}) =/= undefined) of
                    true ->
                    (fun(Target_N68064) -> (erlang:get({Target_N68064, '$class'})):close(Target_N68064) end)(erlang:get({local, ?MODULE, 'N67738', player})),
                    (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, 100, erlang:get({erlang:get({This, soundStrings}), 'CLOSING_SOUND'}), Index);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(SoundInterfaceArray) - 1)).

