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
% package org.allbinary.log
% import java.io.BufferedReader
% import java.io.BufferedWriter
% import java.io.File
% import java.io.FileReader
% import java.io.FileWriter
% import java.io.RandomAccessFile
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogFormatUtil
% import org.allbinary.logic.string.StringMaker

-module('FileLog').
-allbinary_package('org.allbinary.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({?MODULE, logLength}, 33000000),
    erlang:put({?MODULE, logPath}, "g:\\log\\"),
    erlang:put({?MODULE, extension}, allbinary_java:to_string("dat")),
    erlang:put({?MODULE, fileName}, allbinary_java:to_string(allbinary_java:string_concat(["log.", erlang:get(allbinary_java:static_key('FileLog', extension))]))),
    erlang:put({?MODULE, backupFileName}, (fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):concat(Target_N66118, ".bak") end)(erlang:get(allbinary_java:static_key('FileLog', fileName)))),
    erlang:put({?MODULE, 'ORG_ALLBINARY'}, "org.allbinary: "),
    erlang:put({?MODULE, firstTime}, true),
    erlang:put({?MODULE, logFile}, 'JavaFile':new(erlang:get(allbinary_java:static_key('FileLog', logPath)), erlang:get(allbinary_java:static_key('FileLog', fileName)))),
    erlang:put({?MODULE, logFileBak}, undefined),
    erlang:put({?MODULE, fileOut}, undefined),
    erlang:put({?MODULE, backupIndex}, 0),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

createLogFile() ->
        try
        try
            erlang:put(allbinary_java:static_key('FileLog', logFile), 'JavaFile':new(erlang:get(allbinary_java:static_key('FileLog', logPath)), erlang:get(allbinary_java:static_key('FileLog', fileName)))),
            case (not erlang:get(allbinary_java:static_key('FileLog', firstTime))) of
                true ->
                erlang:put(allbinary_java:static_key('FileLog', fileOut), 'BufferedWriter':new('FileWriter':new(erlang:get(allbinary_java:static_key('FileLog', logFile)))));
                false ->
                erlang:put(allbinary_java:static_key('FileLog', firstTime), false),
                RaFile = 'RandomAccessFile':new(erlang:get(allbinary_java:static_key('FileLog', logFile)), "rw"),
                (erlang:get({RaFile, '$class'})):seek(RaFile, (erlang:get({RaFile, '$class'})):length(RaFile)),
                erlang:put(allbinary_java:static_key('FileLog', fileOut), 'BufferedWriter':new('FileWriter':new((erlang:get({RaFile, '$class'})):getFD(RaFile))))
            end,
            CanWrite = (fun(Target_N66815) -> (erlang:get({Target_N66815, '$class'})):canWrite(Target_N66815) end)(erlang:get(allbinary_java:static_key('FileLog', logFile))),
            throw({'$return', CanWrite})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["Error Creating Log: ", E]))]),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createLogFileBackup() ->
        try
        try
            StringMaker = 'StringMaker':new(),
            erlang:put(allbinary_java:static_key('FileLog', logFileBak), 'JavaFile':new(erlang:get(allbinary_java:static_key('FileLog', logPath)), (fun(Target_N67085) -> (erlang:get({Target_N67085, '$class'})):toString(Target_N67085) end)((fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):appendint(Target_N67092, erlang:get(allbinary_java:static_key('FileLog', backupIndex))) end)((fun(Target_N67099) -> (erlang:get({Target_N67099, '$class'})):append(Target_N67099, erlang:get({'CommonSeps':getInstance(), 'PERIOD'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get(allbinary_java:static_key('FileLog', backupFileName)))))))),
            (fun Loop() -> case (fun(Target_N67393) -> (erlang:get({Target_N67393, '$class'})):isFile(Target_N67393) end)(erlang:get(allbinary_java:static_key('FileLog', logFileBak))) of true ->
                erlang:put(allbinary_java:static_key('FileLog', backupIndex), erlang:get(allbinary_java:static_key('FileLog', backupIndex)) + 1),
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                erlang:put(allbinary_java:static_key('FileLog', logFileBak), 'JavaFile':new(erlang:get(allbinary_java:static_key('FileLog', logPath)), (fun(Target_N67298) -> (erlang:get({Target_N67298, '$class'})):toString(Target_N67298) end)((fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):appendint(Target_N67305, erlang:get(allbinary_java:static_key('FileLog', backupIndex))) end)((fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):append(Target_N67312, erlang:get({'CommonSeps':getInstance(), 'PERIOD'})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get(allbinary_java:static_key('FileLog', backupFileName)))))))),
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N66979', line}, ""),
            TmpOut = 'BufferedWriter':new('FileWriter':new(erlang:get(allbinary_java:static_key('FileLog', logFileBak)))),
            TmpIn = 'BufferedReader':new('FileReader':new(erlang:get(allbinary_java:static_key('FileLog', logFile)))),
            (fun Loop() -> case (erlang:get({TmpIn, '$class'})):ready(TmpIn) of true ->
                erlang:put({local, ?MODULE, 'N66979', line}, (erlang:get({TmpIn, '$class'})):readLine(TmpIn)),
                (erlang:get({TmpOut, '$class'})):write(TmpOut, erlang:get({local, ?MODULE, 'N66979', line}), 0, string:length(erlang:get({local, ?MODULE, 'N66979', line}))),
                (erlang:get({TmpOut, '$class'})):newLine(TmpOut),
                Loop();
            false -> ok end end)(),
            (erlang:get({TmpOut, '$class'})):flush(TmpOut),
            (erlang:get({TmpOut, '$class'})):close(TmpOut),
            (erlang:get({TmpIn, '$class'})):close(TmpIn),
            (fun(Target_N67793) -> (erlang:get({Target_N67793, '$class'})):delete(Target_N67793) end)(erlang:get(allbinary_java:static_key('FileLog', logFile))),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat(["Error Creating Backup: ", E]))]),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

put(SpecialMessage, ClassName, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        'FileLog':put(SpecialMessage, ClassName, FunctionName, undefined);
put(SpecialMessage, AnyType, FunctionName) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        'FileLog':put(SpecialMessage, AnyType, FunctionName, undefined).

put(SpecialMessage, ClassName, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69259', specialMessage}, SpecialMessage),
        erlang:put({local, ?MODULE, 'N69259', functionName}, FunctionName),
        try
        try
            case (erlang:get(allbinary_java:static_key('FileLog', firstTime)) =:= true) of
                true ->
                'FileLog':createLogFileBackup(),
                case (createLogFile() =:= false) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Log File Creation Error")});
                    false -> ok
                end;
                false -> ok
            end,
            Length = (fun(Target_N69393) -> (erlang:get({Target_N69393, '$class'})):length(Target_N69393) end)(erlang:get(allbinary_java:static_key('FileLog', logFile))),
            case (Length > erlang:get(allbinary_java:static_key('FileLog', logLength))) of
                true ->
                case ((not createLogFileBackup()) orelse (createLogFile() =:= false)) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Couldn't Create a Backup file")});
                    false -> ok
                end;
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N69259', functionName}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N69259', functionName}, allbinary_java:to_string(erlang:get({erlang:get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N69259', specialMessage}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N69259', specialMessage}, allbinary_java:to_string(erlang:get({erlang:get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            Message = (fun(Target_N69712) -> (erlang:get({Target_N69712, '$class'})):get(Target_N69712, ClassName, erlang:get({local, ?MODULE, 'N69259', functionName}), erlang:get({local, ?MODULE, 'N69259', specialMessage}), Exception) end)('LogFormatUtil':getInstance()),
            (fun(Target_N69790) -> (erlang:get({Target_N69790, '$class'})):write(Target_N69790, Message, 0, string:length(Message)) end)(erlang:get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N69849) -> (erlang:get({Target_N69849, '$class'})):newLine(Target_N69849) end)(erlang:get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N69877) -> (erlang:get({Target_N69877, '$class'})):flush(Target_N69877) end)(erlang:get(allbinary_java:static_key('FileLog', fileOut))),
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat([erlang:get(allbinary_java:static_key('FileLog', 'ORG_ALLBINARY')), Message]))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat(["Error: ", E]))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
put(SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68084', specialMessage}, SpecialMessage),
        erlang:put({local, ?MODULE, 'N68084', functionName}, FunctionName),
        try
        try
            case (erlang:get(allbinary_java:static_key('FileLog', firstTime)) =:= true) of
                true ->
                'FileLog':createLogFileBackup(),
                case (createLogFile() =:= false) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Log File Creation Error")});
                    false -> ok
                end;
                false -> ok
            end,
            Length = (fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):length(Target_N68218) end)(erlang:get(allbinary_java:static_key('FileLog', logFile))),
            case (Length > erlang:get(allbinary_java:static_key('FileLog', logLength))) of
                true ->
                case ((not createLogFileBackup()) orelse (createLogFile() =:= false)) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Couldn't Create a Backup file")});
                    false -> ok
                end;
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N68084', className}, allbinary_java:to_string(erlang:get({erlang:get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'}))),
            case (erlang:get({local, ?MODULE, 'N68084', functionName}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N68084', functionName}, allbinary_java:to_string(erlang:get({erlang:get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N68084', specialMessage}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N68084', specialMessage}, allbinary_java:to_string(erlang:get({erlang:get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            case ('Class':getName(erlang:get({AnyType, '$class'})) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N68084', className}, allbinary_java:to_string('Class':getName(erlang:get({AnyType, '$class'}))));
                false -> ok
            end,
            Message = (fun(Target_N68687) -> (erlang:get({Target_N68687, '$class'})):get(Target_N68687, erlang:get({local, ?MODULE, 'N68084', className}), erlang:get({local, ?MODULE, 'N68084', functionName}), erlang:get({local, ?MODULE, 'N68084', specialMessage}), Exception) end)('LogFormatUtil':getInstance()),
            (fun(Target_N68765) -> (erlang:get({Target_N68765, '$class'})):write(Target_N68765, Message, 0, string:length(Message)) end)(erlang:get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N68824) -> (erlang:get({Target_N68824, '$class'})):newLine(Target_N68824) end)(erlang:get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N68852) -> (erlang:get({Target_N68852, '$class'})):flush(Target_N68852) end)(erlang:get(allbinary_java:static_key('FileLog', fileOut))),
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat([erlang:get(allbinary_java:static_key('FileLog', 'ORG_ALLBINARY')), Message]))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat(["Error: ", E]))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



getFilePath() ->
        allbinary_java:string_concat([erlang:get(allbinary_java:static_key('FileLog', logPath)), erlang:get(allbinary_java:static_key('FileLog', fileName))]).

