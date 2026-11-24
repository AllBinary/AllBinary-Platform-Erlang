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
% package org.allbinary.logic.communication.sql
% import org.allbinary.logic.string.StringMaker
% import java.sql.ResultSet
% import java.sql.ResultSetMetaData
% import java.util.Calendar
% import org.allbinary.business.installer.Portion
% import org.allbinary.logic.io.AbFileOutputStream
% import org.allbinary.logic.io.BufferedLineReader
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.globals.PATH_GLOBALS
% import java.io.OutputStream
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbSqlTableUtil').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'AbSqlTableUtil':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'EXTENSION'}, ".adb"),
    put({This, 'END'}, "')\n"),
    put({This, 'SAVING_BACKUP_PATH'}, "Saving Backup: Path: "),
    put({This, 'FILE_LABEL'}, " File: "),
    put({This, 'METHOD_RESTORE_TABLE'}, "restoreTable()"),
    put({This, 'METHOD_BACKUP_TABLE'}, "backupTable()"),
    put({This, 'METHOD_BACKUP_FILE'}, "backupFile()"),
    put({This, 'METHOD_GET_OUTPUT_STREAM'}, "getOutputStream()"),
    put({This, 'TABLE_CREATION_SUCCESS'}, "Table Creation Successful: "),
    put({This, 'DROPPED_SUCCESS'}, " Dropped Successfully"),
    put({This, 'SAVING'}, "Saving: "),
    put({This, 'APPENDING'}, "Appending: "),
    put({This, 'TABLE_LABEL'}, "Table: "),
    put({This, 'BACKUP_SUCCESS'}, " Backup Success"),
    put({This, 'ERROR_CREATING'}, "Error Creating: "),
    put({This, 'TOTAL_LABEL'}, " Total: "),
    put({This, 'SECTION_LABEL'}, " Section: "),
    put({This, 'DASH'}, " - "),
    put({This, 'PORTION_RESTORED'}, " Portion Restored"),
    put({This, specialCharArray}, array:from_list([$\n, $\f, $\r])),
    put({This, 'NEW_LINE'}, "\\n"),
    put({This, stringUtil}, 'StringUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, commonSeps}, 'CommonSeps':getInstance()),
    put({This, sqlStrings}, 'SqlStrings':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('AbSqlTableUtil', instance)).

getOutputStream(This, BackupPath, TableName) when (is_list(BackupPath) orelse BackupPath =:= undefined), (is_list(TableName) orelse TableName =:= undefined) ->
        try
        try
            FileName = allbinary_java:string_concat([TableName, get({This, 'EXTENSION'})]),
            case (fun(Target_N67491) -> (get({Target_N67491, '$class'})):contains(Target_N67491, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'SAVING'}), TableName]), This, get({This, 'METHOD_GET_OUTPUT_STREAM'}));
                false -> ok
            end,
            BackupFilePath = 'AbPath':new(BackupPath, FileName),
            BackupFile = 'AbFile':createAbFile(BackupFilePath),
            case (get({BackupFile, '$class'})):exists(BackupFile) of
                true ->
                (get({This, '$class'})):backupFile(This, BackupFilePath, BackupPath, TableName),
                (get({BackupFile, '$class'})):delete(BackupFile);
                false -> ok
            end,
            (get({BackupFile, '$class'})):createNewFile(BackupFile),
            OutputStream = 'AbFileOutputStream':new(BackupFile),
            throw({'$return', OutputStream})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67912) -> (get({Target_N67912, '$class'})):contains(Target_N67912, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Create File", This, get({This, 'METHOD_GET_OUTPUT_STREAM'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backupFile(This, Path, BackupPath, TableName) when (is_list(BackupPath) orelse BackupPath =:= undefined), (is_list(TableName) orelse TableName =:= undefined) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            TimeLong = (get({Calendar, '$class'})):getTimeInMillis(Calendar),
            Time = (get({TimeLong, '$class'})):toString(TimeLong),
            StringBuffer = 'StringMaker':new(),
            FileName = allbinary_java:string_concat([TableName, get({This, 'EXTENSION'})]),
            (get({StringBuffer, '$class'})):append(StringBuffer, BackupPath),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({'AbPathData':getInstance(), 'SEPARATOR'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, Time),
            BackupAbPath = 'AbPath':new((get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N68542) -> (get({Target_N68542, '$class'})):contains(Target_N68542, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'SAVING_BACKUP_PATH'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({BackupAbPath, '$class'})):toFileSystemString(BackupAbPath)),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'FILE_LABEL'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, FileName),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({This, 'METHOD_BACKUP_FILE'}));
                false -> ok
            end,
            'Directory':create(BackupAbPath),
            BackupFileBak = 'AbFile':createAbFile((get({BackupAbPath, '$class'})):toFileSystemString(BackupAbPath)),
            (get({BackupFileBak, '$class'})):createNewFile(BackupFileBak),
            (fun(Target_N68954) -> (get({Target_N68954, '$class'})):copy(Target_N68954, Path, BackupAbPath) end)('FileUtil':getInstance()),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69021) -> (get({Target_N69021, '$class'})):contains(Target_N69021, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({This, 'METHOD_BACKUP_FILE'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

convertNewLines(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        put({local, index}, 0),
        put({local, lastIndex}, 0),
        try (fun Loop() -> case (get({local, index}) < string:length(Value)) of true ->
            put({local, index}, (get({Value, '$class'})):indexOf(Value, array:get(0, get({This, specialCharArray})), get({local, lastIndex}))),
            case (get({local, index}) =/= (-1)) of
                true ->
                NextLine = string:slice(Value, get({local, lastIndex}), ((get({local, index}) - 1)) - (get({local, lastIndex}))),
                (get({StringBuffer, '$class'})):append(StringBuffer, NextLine),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'NEW_LINE'})),
                put({local, lastIndex}, (get({local, index}) + 1));
                false ->
                throw('$break')
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        case (get({local, lastIndex}) < string:length(Value)) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, string:slice(Value, get({local, lastIndex}), (string:length(Value)) - (get({local, lastIndex}))));
            false -> ok
        end,
        (get({StringBuffer, '$class'})):toString(StringBuffer).

backupTable(This, AbSqlTable) ->
        try
        TableName = (get({AbSqlTable, '$class'})):getTableName(AbSqlTable),
        try
            Count = 0,
            SqlStatement = allbinary_java:string_concat([get({get({This, sqlStrings}), 'SELECT_ALL_FROM'}), TableName]),
            Path = ('URLGLOBALS':getMainPath() + get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            case (not 'Directory':create('AbPath':new(Path))) of
                true ->
                case (fun(Target_N70125) -> (get({Target_N70125, '$class'})):contains(Target_N70125, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'ERROR_CREATING'}), Path]), This, get({This, 'METHOD_BACKUP_TABLE'}));
                    false -> ok
                end;
                false -> ok
            end,
            Rset = (get({AbSqlTable, '$class'})):executeSQLStatement(AbSqlTable, SqlStatement),
            Rsmd = (get({Rset, '$class'})):getMetaData(Rset),
            ColNum = (get({Rsmd, '$class'})):getColumnCount(Rsmd),
            QUERY_START = (fun(Target_N70402) -> (get({Target_N70402, '$class'})):toString(Target_N70402) end)((fun(Target_N70409) -> (get({Target_N70409, '$class'})):append(Target_N70409, get({get({This, sqlStrings}), 'VALUES'})) end)((fun(Target_N70416) -> (get({Target_N70416, '$class'})):append(Target_N70416, TableName) end)((fun(Target_N70423) -> (get({Target_N70423, '$class'})):append(Target_N70423, get({get({This, sqlStrings}), 'INSERT_INTO'})) end)('StringBuilder':new())))),
            StringBuffer = 'StringMaker':new(),
            OutputStream = (get({This, '$class'})):getOutputStream(This, Path, TableName),
            (fun Loop() -> case (get({Rset, '$class'})):next(Rset) of true ->
                (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
                (get({StringBuffer, '$class'})):append(StringBuffer, QUERY_START),
                lists:foreach(fun(I) ->
                    Value = (get({Rset, '$class'})):getString(Rset, I),
                    (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):convertNewLines(This, Value)),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'SINGLE_QUOTE_COMMA_SEP'}))
                end, lists:seq(1, ColNum - 1)),
                (get({StringBuffer, '$class'})):append(StringBuffer, (get({Rset, '$class'})):getString(Rset, ColNum)),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, 'END'})),
                SqlStatementLine = (get({StringBuffer, '$class'})):toString(StringBuffer),
                case (fun(Target_N71048) -> (get({Target_N71048, '$class'})):contains(Target_N71048, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'APPENDING'}), SqlStatementLine]), This, get({This, 'METHOD_BACKUP_TABLE'}));
                    false -> ok
                end,
                (get({OutputStream, '$class'})):write(OutputStream, (get({SqlStatementLine, '$class'})):getBytes(SqlStatementLine)),
                Loop();
            false -> ok end end)(),
            (fun(Target_N71232) -> (get({Target_N71232, '$class'})):close(Target_N71232, OutputStream) end)('StreamUtil':getInstance()),
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([get({This, 'TABLE_LABEL'}), TableName]), get({This, 'BACKUP_SUCCESS'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71327) -> (get({Target_N71327, '$class'})):contains(Target_N71327, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Backup Table Failed\nSQL Statement", This, get({This, 'METHOD_BACKUP_TABLE'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([get({This, 'TABLE_LABEL'}), TableName]), " Backup Failed"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restoreTable(This, AbSqlTable, Portion) ->
        try
        TableName = (get({AbSqlTable, '$class'})):getTableName(AbSqlTable),
        try
            Path = ('URLGLOBALS':getMainPath() + get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            Current = (fun(Target_N71696) -> (get({Target_N71696, '$class'})):intValue(Target_N71696) end)((get({Portion, '$class'})):getCurrent(Portion)),
            case (Current =:= 0) of
                true ->
                case 'Directory':create('AbPath':new(Path)) of
                    true ->
                    case (fun(Target_N71810) -> (get({Target_N71810, '$class'})):contains(Target_N71810, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'ERROR_CREATING'}), Path]), This, get({This, 'METHOD_RESTORE_TABLE'}));
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            BackupFile = 'AbFile':createAbFile(Path, allbinary_java:string_concat([TableName, get({This, 'EXTENSION'})])),
            BufferedLineReader = 'BufferedLineReader':new(BackupFile),
            Size = (get({BufferedLineReader, '$class'})):getSize(BufferedLineReader),
            Section = ((Size / (fun(Target_N72133) -> (get({Target_N72133, '$class'})):intValue(Target_N72133) end)((get({Portion, '$class'})):getTotal(Portion))) + 1),
            Start = (Section * Current),
            put({local, 'end'}, (Start + Section)),
            case (get({local, 'end'}) > Size) of
                true ->
                put({local, 'end'}, Size);
                false -> ok
            end,
            put({local, stringBuffer}, 'StringMaker':new()),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'TOTAL_LABEL'})),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Size),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'SECTION_LABEL'})),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Start),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'DASH'})),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({local, 'end'})),
            case (fun(Target_N72568) -> (get({Target_N72568, '$class'})):contains(Target_N72568, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, get({This, 'METHOD_RESTORE_TABLE'}));
                false -> ok
            end,
            (get({BufferedLineReader, '$class'})):readUpToLines(BufferedLineReader, Start),
            put({local, line}, get({get({This, stringUtil}), 'EMPTY_STRING'})),
            (fun Loop() -> case (((get({BufferedLineReader, '$class'})):getCurrent(BufferedLineReader) < get({local, 'end'})) andalso (get({BufferedLineReader, '$class'})):ready(BufferedLineReader)) of true ->
                put({local, line}, (get({BufferedLineReader, '$class'})):readLine(BufferedLineReader)),
                case (string:length(get({local, line})) > 1) of
                    true ->
                    (get({AbSqlTable, '$class'})):executeSQLStatement(AbSqlTable, get({local, line}));
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({get({This, commonSeps}), 'SPACE'})),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'TABLE_LABEL'})),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), TableName),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'PORTION_RESTORED'})),
            throw({'$return', (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73105) -> (get({Target_N73105, '$class'})):contains(Target_N73105, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Restore Table Failed\nSQL Statement", This, get({This, 'METHOD_RESTORE_TABLE'}), E);
                false -> ok
            end,
            put({local, stringBuffer}, 'StringMaker':new()),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, 'TABLE_LABEL'})),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), TableName),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " Restoration Failed"),
            throw({'$return', (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

