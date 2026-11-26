% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.java.runtime.process.git
% import java.io.File
% import java.io.IOException
% import java.nio.charset.StandardCharsets
% import java.util.ArrayList
% import java.util.List
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.AbFileNativeUtil
% import org.allbinary.logic.io.file.directory.TrackedStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('GitProcessHelper').
-allbinary_package('org.allbinary.java.runtime.process.git').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GitProcessHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, trackedStrings}, 'TrackedStrings':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GitProcessHelper', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        THIS_IS_SLOW = "This is slow consider path exclusion instead",
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, THIS_IS_SLOW, This, erlang:get({CommonStrings, 'CONSTRUCTOR'})).

% throws IOException, InterruptedException
trackedFiles(This, RootAsString, Pathspec) when (is_list(RootAsString) orelse RootAsString =:= undefined), (is_list(Pathspec) orelse Pathspec =:= undefined) ->
        (erlang:get({This, '$class'})):trackedFiles(This, RootAsString, Pathspec, ".java").

% throws IOException, InterruptedException
trackedFiles(This, RootAsString, Pathspec, Suffix) when (is_list(RootAsString) orelse RootAsString =:= undefined), (is_list(Pathspec) orelse Pathspec =:= undefined), (is_list(Suffix) orelse Suffix =:= undefined) ->
        Process = (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):start(Target_N66445) end)((fun(Target_N66452) -> (erlang:get({Target_N66452, '$class'})):redirectError(Target_N66452, erlang:get({erlang:get(allbinary_java:static_key('ProcessBuilder', 'Redirect')), 'INHERIT'})) end)('ProcessBuilder':new(erlang:get({erlang:get({This, trackedStrings}), 'GIT_COMMAND'}), erlang:get({erlang:get({This, trackedStrings}), 'CHANGE_DIRECTORY_OPTION'}), RootAsString, erlang:get({erlang:get({This, trackedStrings}), 'LIST_FILES_COMMAND'}), erlang:get({erlang:get({This, trackedStrings}), 'SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE'}), erlang:get({erlang:get({This, trackedStrings}), 'PATHSPEC_SEPARATOR'}), Pathspec))),
        Output = (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):readAllBytes(Target_N66648) end)((erlang:get({Process, '$class'})):getInputStream(Process)),
        ExitCode = (erlang:get({Process, '$class'})):waitFor(Process),
        case (ExitCode =/= 0) of
            true ->
            erlang:error({'IllegalStateException', (fun(Target_N66776) -> (erlang:get({Target_N66776, '$class'})):toString(Target_N66776) end)((fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):appendint(Target_N66783, ExitCode) end)((fun(Target_N66790) -> (erlang:get({Target_N66790, '$class'})):append(Target_N66790, " with exit code ") end)((fun(Target_N66797) -> (erlang:get({Target_N66797, '$class'})):append(Target_N66797, RootAsString) end)((fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):append(Target_N66804, "git ls-files failed for ") end)('StringMaker':new())))))});
            false -> ok
        end,
        Files = 'ArrayList':new(),
        erlang:put({local, ?MODULE, 'N66419', start}, 0),
        erlang:put({local, ?MODULE, 'N66419', relativePath}, undefined),
        lists:foreach(fun(Index) ->
            case (array:get(Index, Output) =:= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66419', relativePath}, allbinary_java:to_string(Output, erlang:get({local, ?MODULE, 'N66419', start}), (Index - erlang:get({local, ?MODULE, 'N66419', start})), erlang:get(allbinary_java:static_key('StandardCharsets', 'UTF_8')))),
                case lists:suffix(Suffix, erlang:get({local, ?MODULE, 'N66419', relativePath})) of
                    true ->
                    (erlang:get({Files, '$class'})):add(Files, erlang:get({local, ?MODULE, 'N66419', relativePath}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66419', start}, (Index + 1));
                false -> ok
            end
        end, lists:seq(0, array:size(Output) - 1)),
        Files.

isTracked(This, File) ->
        try
        try
            NativeFile = 'AbFileNativeUtil':get(File),
            ParentFile = (erlang:get({NativeFile, '$class'})):getParentFile(NativeFile),
            Process = (fun(Target_N67577) -> (erlang:get({Target_N67577, '$class'})):start(Target_N67577) end)((fun(Target_N67584) -> (erlang:get({Target_N67584, '$class'})):redirectErrorStream(Target_N67584, true) end)('ProcessBuilder':new(erlang:get({erlang:get({This, trackedStrings}), 'GIT_COMMAND'}), erlang:get({erlang:get({This, trackedStrings}), 'CHANGE_DIRECTORY_OPTION'}), (erlang:get({ParentFile, '$class'})):getPath(ParentFile), erlang:get({erlang:get({This, trackedStrings}), 'LIST_FILES_COMMAND'}), erlang:get({erlang:get({This, trackedStrings}), 'ERROR_UNMATCH_OPTION'}), erlang:get({erlang:get({This, trackedStrings}), 'PATHSPEC_SEPARATOR'}), (erlang:get({NativeFile, '$class'})):getName(NativeFile)))),
            (fun(Target_N67761) -> (erlang:get({Target_N67761, '$class'})):readAllBytes(Target_N67761) end)((erlang:get({Process, '$class'})):getInputStream(Process)),
            throw({'$return', ((erlang:get({Process, '$class'})):waitFor(Process) =:= 0)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

