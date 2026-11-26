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
% package org.allbinary.input.automation.log
% import java.io.File
% import java.io.FileOutputStream
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.automation.ImageOutputData
% import org.allbinary.logic.java.number.LongUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('FrameLog').
-allbinary_package('org.allbinary.input.automation.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, frameBytes}, (fun(Target_N65817) -> (erlang:get({Target_N65817, '$class'})):getBytes(Target_N65817) end)(allbinary_java:to_string("Frame: "))),
    erlang:put({?MODULE, info}, (fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):getBytes(Target_N65879) end)(allbinary_java:to_string("Info: \n"))),
    erlang:put({?MODULE, actions}, (fun(Target_N65941) -> (erlang:get({Target_N65941, '$class'})):getBytes(Target_N65941) end)(allbinary_java:to_string("Actions: \n"))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, frame, undefined),
    erlang:put({This, infoStringBuffer}, 'StringMaker':new()),
    erlang:put({This, actionsStringBuffer}, 'StringMaker':new()),
    ok.


new(Frame) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Frame),
    This.

'$init'(This, Frame) ->
    init_fields(This),
        erlang:put({This, frame}, Frame).

addInfo(This, InfoString) when (is_list(InfoString) orelse InfoString =:= undefined) ->
        (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):append(Target_N66194, InfoString) end)(erlang:get({This, infoStringBuffer})).

addActions(This, VectorOfStrings) ->
        Size = (erlang:get({VectorOfStrings, '$class'})):size(VectorOfStrings),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):addAction(This, (erlang:get({VectorOfStrings, '$class'})):get(VectorOfStrings, Index))
        end, lists:seq(0, Size - 1)).

addAction(This, Action) when (is_list(Action) orelse Action =:= undefined) ->
        (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):append(Target_N66495, Action) end)(erlang:get({This, actionsStringBuffer})),
        (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):append(Target_N66529, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)(erlang:get({This, actionsStringBuffer})).

% throws Exception
write(This) ->
        FilePathStringBuffer = 'StringMaker':new(),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, erlang:get(allbinary_java:static_key('ImageOutputData', 'SAVE_PATH'))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, 'LongUtil':fillIn((fun(Target_N66736) -> (erlang:get({Target_N66736, '$class'})):toString(Target_N66736) end)(erlang:get({This, frame})))),
        (erlang:get({FilePathStringBuffer, '$class'})):append(FilePathStringBuffer, ".txt"),
        FilePath = (erlang:get({FilePathStringBuffer, '$class'})):toString(FilePathStringBuffer),
        FileOutputStream = 'FileOutputStream':new('JavaFile':new(FilePath)),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, erlang:get(allbinary_java:static_key('FrameLog', frameBytes))),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, (fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):getBytes(Target_N66954) end)((fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):toString(Target_N66961) end)((erlang:get({This, '$class'})):getFrame(This)))),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, $\n),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, erlang:get(allbinary_java:static_key('FrameLog', info))),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, (fun(Target_N67067) -> (erlang:get({Target_N67067, '$class'})):getBytes(Target_N67067) end)((fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):toString(Target_N67074) end)(erlang:get({This, infoStringBuffer})))),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, $\n),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, erlang:get(allbinary_java:static_key('FrameLog', actions))),
        (erlang:get({FileOutputStream, '$class'})):write(FileOutputStream, (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getBytes(Target_N67183) end)((fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):toString(Target_N67190) end)(erlang:get({This, actionsStringBuffer})))),
        (erlang:get({FileOutputStream, '$class'})):close(FileOutputStream).

getFrame(This) ->
        erlang:get({This, frame}).

