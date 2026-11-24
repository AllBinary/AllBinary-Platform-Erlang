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
    put({?MODULE, stringUtil}, 'StringUtil':getInstance()),
    put({?MODULE, logLength}, 33000000),
    put({?MODULE, logPath}, "g:\\log\\"),
    put({?MODULE, extension}, allbinary_java:to_string("dat")),
    put({?MODULE, fileName}, allbinary_java:to_string(allbinary_java:string_concat(["log.", get(allbinary_java:static_key('FileLog', extension))]))),
    put({?MODULE, backupFileName}, (fun(Target_N66118) -> (get({Target_N66118, '$class'})):concat(Target_N66118, ".bak") end)(get(allbinary_java:static_key('FileLog', fileName)))),
    put({?MODULE, 'ORG_ALLBINARY'}, "org.allbinary: "),
    put({?MODULE, firstTime}, true),
    put({?MODULE, logFile}, 'JavaFile':new(get(allbinary_java:static_key('FileLog', logPath)), get(allbinary_java:static_key('FileLog', fileName)))),
    put({?MODULE, logFileBak}, undefined),
    put({?MODULE, fileOut}, undefined),
    put({?MODULE, backupIndex}, 0),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

createLogFile() ->
        try
        try
            put(allbinary_java:static_key('FileLog', logFile), 'JavaFile':new(get(allbinary_java:static_key('FileLog', logPath)), get(allbinary_java:static_key('FileLog', fileName)))),
            case (not get(allbinary_java:static_key('FileLog', firstTime))) of
                true ->
                put(allbinary_java:static_key('FileLog', fileOut), 'BufferedWriter':new('FileWriter':new(get(allbinary_java:static_key('FileLog', logFile)))));
                false ->
                put(allbinary_java:static_key('FileLog', firstTime), false),
                RaFile = 'RandomAccessFile':new(get(allbinary_java:static_key('FileLog', logFile)), "rw"),
                (get({RaFile, '$class'})):seek(RaFile, (get({RaFile, '$class'})):length(RaFile)),
                put(allbinary_java:static_key('FileLog', fileOut), 'BufferedWriter':new('FileWriter':new((get({RaFile, '$class'})):getFD(RaFile))))
            end,
            CanWrite = (fun(Target_N66815) -> (get({Target_N66815, '$class'})):canWrite(Target_N66815) end)(get(allbinary_java:static_key('FileLog', logFile))),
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
            put(allbinary_java:static_key('FileLog', logFileBak), 'JavaFile':new(get(allbinary_java:static_key('FileLog', logPath)), (fun(Target_N67085) -> (get({Target_N67085, '$class'})):toString(Target_N67085) end)((fun(Target_N67092) -> (get({Target_N67092, '$class'})):appendint(Target_N67092, get(allbinary_java:static_key('FileLog', backupIndex))) end)((fun(Target_N67099) -> (get({Target_N67099, '$class'})):append(Target_N67099, get({'CommonSeps':getInstance(), 'PERIOD'})) end)((get({StringMaker, '$class'})):append(StringMaker, get(allbinary_java:static_key('FileLog', backupFileName)))))))),
            (fun Loop() -> case (fun(Target_N67393) -> (get({Target_N67393, '$class'})):isFile(Target_N67393) end)(get(allbinary_java:static_key('FileLog', logFileBak))) of true ->
                put(allbinary_java:static_key('FileLog', backupIndex), get(allbinary_java:static_key('FileLog', backupIndex)) + 1),
                (get({StringMaker, '$class'})):delete(StringMaker, 0, (get({StringMaker, '$class'})):length(StringMaker)),
                put(allbinary_java:static_key('FileLog', logFileBak), 'JavaFile':new(get(allbinary_java:static_key('FileLog', logPath)), (fun(Target_N67298) -> (get({Target_N67298, '$class'})):toString(Target_N67298) end)((fun(Target_N67305) -> (get({Target_N67305, '$class'})):appendint(Target_N67305, get(allbinary_java:static_key('FileLog', backupIndex))) end)((fun(Target_N67312) -> (get({Target_N67312, '$class'})):append(Target_N67312, get({'CommonSeps':getInstance(), 'PERIOD'})) end)((get({StringMaker, '$class'})):append(StringMaker, get(allbinary_java:static_key('FileLog', backupFileName)))))))),
                Loop();
            false -> ok end end)(),
            put({local, line}, ""),
            TmpOut = 'BufferedWriter':new('FileWriter':new(get(allbinary_java:static_key('FileLog', logFileBak)))),
            TmpIn = 'BufferedReader':new('FileReader':new(get(allbinary_java:static_key('FileLog', logFile)))),
            (fun Loop() -> case (get({TmpIn, '$class'})):ready(TmpIn) of true ->
                put({local, line}, (get({TmpIn, '$class'})):readLine(TmpIn)),
                (get({TmpOut, '$class'})):write(TmpOut, get({local, line}), 0, string:length(get({local, line}))),
                (get({TmpOut, '$class'})):newLine(TmpOut),
                Loop();
            false -> ok end end)(),
            (get({TmpOut, '$class'})):flush(TmpOut),
            (get({TmpOut, '$class'})):close(TmpOut),
            (get({TmpIn, '$class'})):close(TmpIn),
            (fun(Target_N67793) -> (get({Target_N67793, '$class'})):delete(Target_N67793) end)(get(allbinary_java:static_key('FileLog', logFile))),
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
        put({local, specialMessage}, SpecialMessage),
        put({local, functionName}, FunctionName),
        try
        try
            case (get(allbinary_java:static_key('FileLog', firstTime)) =:= true) of
                true ->
                'FileLog':createLogFileBackup(),
                case (createLogFile() =:= false) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Log File Creation Error")});
                    false -> ok
                end;
                false -> ok
            end,
            Length = (fun(Target_N69393) -> (get({Target_N69393, '$class'})):length(Target_N69393) end)(get(allbinary_java:static_key('FileLog', logFile))),
            case (Length > get(allbinary_java:static_key('FileLog', logLength))) of
                true ->
                case ((not createLogFileBackup()) orelse (createLogFile() =:= false)) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Couldn't Create a Backup file")});
                    false -> ok
                end;
                false -> ok
            end,
            case (get({local, functionName}) =:= undefined) of
                true ->
                put({local, functionName}, allbinary_java:to_string(get({get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            case (get({local, specialMessage}) =:= undefined) of
                true ->
                put({local, specialMessage}, allbinary_java:to_string(get({get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            Message = (fun(Target_N69712) -> (get({Target_N69712, '$class'})):get(Target_N69712, ClassName, get({local, functionName}), get({local, specialMessage}), Exception) end)('LogFormatUtil':getInstance()),
            (fun(Target_N69790) -> (get({Target_N69790, '$class'})):write(Target_N69790, Message, 0, string:length(Message)) end)(get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N69849) -> (get({Target_N69849, '$class'})):newLine(Target_N69849) end)(get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N69877) -> (get({Target_N69877, '$class'})):flush(Target_N69877) end)(get(allbinary_java:static_key('FileLog', fileOut))),
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat([get(allbinary_java:static_key('FileLog', 'ORG_ALLBINARY')), Message]))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat(["Error: ", E]))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
put(SpecialMessage, AnyType, FunctionName, Exception) when (is_list(SpecialMessage) orelse SpecialMessage =:= undefined), (is_list(FunctionName) orelse FunctionName =:= undefined) ->
        put({local, specialMessage}, SpecialMessage),
        put({local, functionName}, FunctionName),
        try
        try
            case (get(allbinary_java:static_key('FileLog', firstTime)) =:= true) of
                true ->
                'FileLog':createLogFileBackup(),
                case (createLogFile() =:= false) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Log File Creation Error")});
                    false -> ok
                end;
                false -> ok
            end,
            Length = (fun(Target_N68218) -> (get({Target_N68218, '$class'})):length(Target_N68218) end)(get(allbinary_java:static_key('FileLog', logFile))),
            case (Length > get(allbinary_java:static_key('FileLog', logLength))) of
                true ->
                case ((not createLogFileBackup()) orelse (createLogFile() =:= false)) of
                    true ->
                    throw({'$return', allbinary_java:to_string("Couldn't Create a Backup file")});
                    false -> ok
                end;
                false -> ok
            end,
            put({local, className}, allbinary_java:to_string(get({get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'}))),
            case (get({local, functionName}) =:= undefined) of
                true ->
                put({local, functionName}, allbinary_java:to_string(get({get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            case (get({local, specialMessage}) =:= undefined) of
                true ->
                put({local, specialMessage}, allbinary_java:to_string(get({get(allbinary_java:static_key('FileLog', stringUtil)), 'NULL_STRING'})));
                false -> ok
            end,
            case (atom_to_list(get({AnyType, '$class'})) =/= undefined) of
                true ->
                put({local, className}, allbinary_java:to_string(atom_to_list(get({AnyType, '$class'}))));
                false -> ok
            end,
            Message = (fun(Target_N68687) -> (get({Target_N68687, '$class'})):get(Target_N68687, get({local, className}), get({local, functionName}), get({local, specialMessage}), Exception) end)('LogFormatUtil':getInstance()),
            (fun(Target_N68765) -> (get({Target_N68765, '$class'})):write(Target_N68765, Message, 0, string:length(Message)) end)(get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N68824) -> (get({Target_N68824, '$class'})):newLine(Target_N68824) end)(get(allbinary_java:static_key('FileLog', fileOut))),
            (fun(Target_N68852) -> (get({Target_N68852, '$class'})):flush(Target_N68852) end)(get(allbinary_java:static_key('FileLog', fileOut))),
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat([get(allbinary_java:static_key('FileLog', 'ORG_ALLBINARY')), Message]))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', allbinary_java:to_string(allbinary_java:string_concat(["Error: ", E]))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



getFilePath() ->
        allbinary_java:string_concat([get(allbinary_java:static_key('FileLog', logPath)), get(allbinary_java:static_key('FileLog', fileName))]).

