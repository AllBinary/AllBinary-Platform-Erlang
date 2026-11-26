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
    erlang:put({?MODULE, instance}, 'AbSqlTableUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'EXTENSION'}, ".adb"),
    erlang:put({This, 'END'}, "')\n"),
    erlang:put({This, 'SAVING_BACKUP_PATH'}, "Saving Backup: Path: "),
    erlang:put({This, 'FILE_LABEL'}, " File: "),
    erlang:put({This, 'METHOD_RESTORE_TABLE'}, "restoreTable()"),
    erlang:put({This, 'METHOD_BACKUP_TABLE'}, "backupTable()"),
    erlang:put({This, 'METHOD_BACKUP_FILE'}, "backupFile()"),
    erlang:put({This, 'METHOD_GET_OUTPUT_STREAM'}, "getOutputStream()"),
    erlang:put({This, 'TABLE_CREATION_SUCCESS'}, "Table Creation Successful: "),
    erlang:put({This, 'DROPPED_SUCCESS'}, " Dropped Successfully"),
    erlang:put({This, 'SAVING'}, "Saving: "),
    erlang:put({This, 'APPENDING'}, "Appending: "),
    erlang:put({This, 'TABLE_LABEL'}, "Table: "),
    erlang:put({This, 'BACKUP_SUCCESS'}, " Backup Success"),
    erlang:put({This, 'ERROR_CREATING'}, "Error Creating: "),
    erlang:put({This, 'TOTAL_LABEL'}, " Total: "),
    erlang:put({This, 'SECTION_LABEL'}, " Section: "),
    erlang:put({This, 'DASH'}, " - "),
    erlang:put({This, 'PORTION_RESTORED'}, " Portion Restored"),
    erlang:put({This, specialCharArray}, array:from_list([$\n, $\f, $\r])),
    erlang:put({This, 'NEW_LINE'}, "\\n"),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, sqlStrings}, 'SqlStrings':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AbSqlTableUtil', instance)).

getOutputStream(This, BackupPath, TableName) when (is_list(BackupPath) orelse BackupPath =:= undefined), (is_list(TableName) orelse TableName =:= undefined) ->
        try
        try
            FileName = allbinary_java:string_concat([TableName, erlang:get({This, 'EXTENSION'})]),
            case (fun(Target_N67491) -> (erlang:get({Target_N67491, '$class'})):contains(Target_N67491, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67550) -> (erlang:get({Target_N67550, '$class'})):putF(Target_N67550, allbinary_java:string_concat([erlang:get({This, 'SAVING'}), TableName]), This, erlang:get({This, 'METHOD_GET_OUTPUT_STREAM'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            BackupFilePath = 'AbPath':new(BackupPath, FileName),
            BackupFile = 'AbFile':createAbFile(BackupFilePath),
            case (erlang:get({BackupFile, '$class'})):exists(BackupFile) of
                true ->
                (erlang:get({This, '$class'})):backupFile(This, BackupFilePath, BackupPath, TableName),
                (erlang:get({BackupFile, '$class'})):delete(BackupFile);
                false -> ok
            end,
            (erlang:get({BackupFile, '$class'})):createNewFile(BackupFile),
            OutputStream = 'AbFileOutputStream':new(BackupFile),
            throw({'$return', OutputStream})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):contains(Target_N67912, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):put(Target_N67971, "Create File", This, erlang:get({This, 'METHOD_GET_OUTPUT_STREAM'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

backupFile(This, Path, BackupPath, TableName) when (is_list(BackupPath) orelse BackupPath =:= undefined), (is_list(TableName) orelse TableName =:= undefined) ->
        try
        try
            Calendar = 'JavaCalendar':getInstance(),
            TimeLong = (erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar),
            Time = (erlang:get({TimeLong, '$class'})):toString(TimeLong),
            StringBuffer = 'StringMaker':new(),
            FileName = allbinary_java:string_concat([TableName, erlang:get({This, 'EXTENSION'})]),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BackupPath),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Time),
            BackupAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N68542) -> (erlang:get({Target_N68542, '$class'})):contains(Target_N68542, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SAVING_BACKUP_PATH'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({BackupAbPath, '$class'})):toFileSystemString(BackupAbPath)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FILE_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, FileName),
                (fun(Target_N68782) -> (erlang:get({Target_N68782, '$class'})):putF(Target_N68782, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_BACKUP_FILE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            'Directory':create(BackupAbPath),
            BackupFileBak = 'AbFile':createAbFile((erlang:get({BackupAbPath, '$class'})):toFileSystemString(BackupAbPath)),
            (erlang:get({BackupFileBak, '$class'})):createNewFile(BackupFileBak),
            (fun(Target_N68954) -> (erlang:get({Target_N68954, '$class'})):copy(Target_N68954, Path, BackupAbPath) end)('FileUtil':getInstance()),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69021) -> (erlang:get({Target_N69021, '$class'})):contains(Target_N69021, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69080) -> (erlang:get({Target_N69080, '$class'})):put(Target_N69080, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'METHOD_BACKUP_FILE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

convertNewLines(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N69253', index}, 0),
        erlang:put({local, ?MODULE, 'N69253', lastIndex}, 0),
        try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69253', index}) < string:length(Value)) of true ->
            erlang:put({local, ?MODULE, 'N69253', index}, (erlang:get({Value, '$class'})):indexOf(Value, array:get(0, erlang:get({This, specialCharArray})), erlang:get({local, ?MODULE, 'N69253', lastIndex}))),
            case (erlang:get({local, ?MODULE, 'N69253', index}) =/= (-1)) of
                true ->
                NextLine = string:slice(Value, erlang:get({local, ?MODULE, 'N69253', lastIndex}), ((erlang:get({local, ?MODULE, 'N69253', index}) - 1)) - (erlang:get({local, ?MODULE, 'N69253', lastIndex}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, NextLine),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'NEW_LINE'})),
                erlang:put({local, ?MODULE, 'N69253', lastIndex}, (erlang:get({local, ?MODULE, 'N69253', index}) + 1));
                false ->
                throw('$break')
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        case (erlang:get({local, ?MODULE, 'N69253', lastIndex}) < string:length(Value)) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, string:slice(Value, erlang:get({local, ?MODULE, 'N69253', lastIndex}), (string:length(Value)) - (erlang:get({local, ?MODULE, 'N69253', lastIndex}))));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

backupTable(This, AbSqlTable) ->
        try
        TableName = (erlang:get({AbSqlTable, '$class'})):getTableName(AbSqlTable),
        try
            Count = 0,
            SqlStatement = allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'}), TableName]),
            Path = ('URLGLOBALS':getMainPath() + erlang:get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            case (not 'Directory':create('AbPath':new(Path))) of
                true ->
                case (fun(Target_N70125) -> (erlang:get({Target_N70125, '$class'})):contains(Target_N70125, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70184) -> (erlang:get({Target_N70184, '$class'})):putF(Target_N70184, allbinary_java:string_concat([erlang:get({This, 'ERROR_CREATING'}), Path]), This, erlang:get({This, 'METHOD_BACKUP_TABLE'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false -> ok
            end,
            Rset = (erlang:get({AbSqlTable, '$class'})):executeSQLStatement(AbSqlTable, SqlStatement),
            Rsmd = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            ColNum = (erlang:get({Rsmd, '$class'})):getColumnCount(Rsmd),
            QUERY_START = (fun(Target_N70402) -> (erlang:get({Target_N70402, '$class'})):toString(Target_N70402) end)((fun(Target_N70409) -> (erlang:get({Target_N70409, '$class'})):append(Target_N70409, erlang:get({erlang:get({This, sqlStrings}), 'VALUES'})) end)((fun(Target_N70416) -> (erlang:get({Target_N70416, '$class'})):append(Target_N70416, TableName) end)((fun(Target_N70423) -> (erlang:get({Target_N70423, '$class'})):append(Target_N70423, erlang:get({erlang:get({This, sqlStrings}), 'INSERT_INTO'})) end)('StringBuilder':new())))),
            StringBuffer = 'StringMaker':new(),
            OutputStream = (erlang:get({This, '$class'})):getOutputStream(This, Path, TableName),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, QUERY_START),
                lists:foreach(fun(I) ->
                    Value = (erlang:get({Rset, '$class'})):getString(Rset, I),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):convertNewLines(This, Value)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SINGLE_QUOTE_COMMA_SEP'}))
                end, lists:seq(1, ColNum - 1)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Rset, '$class'})):getString(Rset, ColNum)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'END'})),
                SqlStatementLine = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
                case (fun(Target_N71048) -> (erlang:get({Target_N71048, '$class'})):contains(Target_N71048, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N71107) -> (erlang:get({Target_N71107, '$class'})):putF(Target_N71107, allbinary_java:string_concat([erlang:get({This, 'APPENDING'}), SqlStatementLine]), This, erlang:get({This, 'METHOD_BACKUP_TABLE'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({OutputStream, '$class'})):write(OutputStream, (erlang:get({SqlStatementLine, '$class'})):getBytes(SqlStatementLine)),
                Loop();
            false -> ok end end)(),
            (fun(Target_N71232) -> (erlang:get({Target_N71232, '$class'})):close(Target_N71232, OutputStream) end)('StreamUtil':getInstance()),
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'TABLE_LABEL'}), TableName]), erlang:get({This, 'BACKUP_SUCCESS'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71327) -> (erlang:get({Target_N71327, '$class'})):contains(Target_N71327, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71386) -> (erlang:get({Target_N71386, '$class'})):put(Target_N71386, "Backup Table Failed\nSQL Statement", This, erlang:get({This, 'METHOD_BACKUP_TABLE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'TABLE_LABEL'}), TableName]), " Backup Failed"])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restoreTable(This, AbSqlTable, Portion) ->
        try
        TableName = (erlang:get({AbSqlTable, '$class'})):getTableName(AbSqlTable),
        try
            Path = ('URLGLOBALS':getMainPath() + erlang:get({'PATH_GLOBALS':getInstance(), 'BACKUP_PATH'})),
            Current = (fun(Target_N71696) -> (erlang:get({Target_N71696, '$class'})):intValue(Target_N71696) end)((erlang:get({Portion, '$class'})):getCurrent(Portion)),
            case (Current =:= 0) of
                true ->
                case 'Directory':create('AbPath':new(Path)) of
                    true ->
                    case (fun(Target_N71810) -> (erlang:get({Target_N71810, '$class'})):contains(Target_N71810, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N71869) -> (erlang:get({Target_N71869, '$class'})):putF(Target_N71869, allbinary_java:string_concat([erlang:get({This, 'ERROR_CREATING'}), Path]), This, erlang:get({This, 'METHOD_RESTORE_TABLE'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            BackupFile = 'AbFile':createAbFile(Path, allbinary_java:string_concat([TableName, erlang:get({This, 'EXTENSION'})])),
            BufferedLineReader = 'BufferedLineReader':new(BackupFile),
            Size = (erlang:get({BufferedLineReader, '$class'})):getSize(BufferedLineReader),
            Section = (allbinary_java:divide(Size, (fun(Target_N72133) -> (erlang:get({Target_N72133, '$class'})):intValue(Target_N72133) end)((erlang:get({Portion, '$class'})):getTotal(Portion))) + 1),
            Start = (Section * Current),
            erlang:put({local, ?MODULE, 'N71547', 'end'}, (Start + Section)),
            case (erlang:get({local, ?MODULE, 'N71547', 'end'}) > Size) of
                true ->
                erlang:put({local, ?MODULE, 'N71547', 'end'}, Size);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71547', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N72373) -> (erlang:get({Target_N72373, '$class'})):append(Target_N72373, erlang:get({This, 'TOTAL_LABEL'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N72407) -> (erlang:get({Target_N72407, '$class'})):append(Target_N72407, Size) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N72438) -> (erlang:get({Target_N72438, '$class'})):append(Target_N72438, erlang:get({This, 'SECTION_LABEL'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N72472) -> (erlang:get({Target_N72472, '$class'})):append(Target_N72472, Start) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N72503) -> (erlang:get({Target_N72503, '$class'})):append(Target_N72503, erlang:get({This, 'DASH'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N72537) -> (erlang:get({Target_N72537, '$class'})):append(Target_N72537, erlang:get({local, ?MODULE, 'N71547', 'end'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            case (fun(Target_N72568) -> (erlang:get({Target_N72568, '$class'})):contains(Target_N72568, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72627) -> (erlang:get({Target_N72627, '$class'})):putF(Target_N72627, (fun(Target_N72647) -> (erlang:get({Target_N72647, '$class'})):toString(Target_N72647) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})), This, erlang:get({This, 'METHOD_RESTORE_TABLE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({BufferedLineReader, '$class'})):readUpToLines(BufferedLineReader, Start),
            erlang:put({local, ?MODULE, 'N71547', line}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            (fun Loop() -> case (((erlang:get({BufferedLineReader, '$class'})):getCurrent(BufferedLineReader) < erlang:get({local, ?MODULE, 'N71547', 'end'})) andalso (erlang:get({BufferedLineReader, '$class'})):ready(BufferedLineReader)) of true ->
                erlang:put({local, ?MODULE, 'N71547', line}, (erlang:get({BufferedLineReader, '$class'})):readLine(BufferedLineReader)),
                case (string:length(erlang:get({local, ?MODULE, 'N71547', line})) > 1) of
                    true ->
                    (erlang:get({AbSqlTable, '$class'})):executeSQLStatement(AbSqlTable, erlang:get({local, ?MODULE, 'N71547', line}));
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            (fun(Target_N72932) -> (erlang:get({Target_N72932, '$class'})):append(Target_N72932, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N72974) -> (erlang:get({Target_N72974, '$class'})):append(Target_N72974, erlang:get({This, 'TABLE_LABEL'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N73008) -> (erlang:get({Target_N73008, '$class'})):append(Target_N73008, TableName) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N73039) -> (erlang:get({Target_N73039, '$class'})):append(Target_N73039, erlang:get({This, 'PORTION_RESTORED'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            throw({'$return', (fun(Target_N73073) -> (erlang:get({Target_N73073, '$class'})):toString(Target_N73073) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73105) -> (erlang:get({Target_N73105, '$class'})):contains(Target_N73105, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73164) -> (erlang:get({Target_N73164, '$class'})):put(Target_N73164, "Restore Table Failed\nSQL Statement", This, erlang:get({This, 'METHOD_RESTORE_TABLE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N71547', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N73258) -> (erlang:get({Target_N73258, '$class'})):append(Target_N73258, erlang:get({This, 'TABLE_LABEL'})) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N73292) -> (erlang:get({Target_N73292, '$class'})):append(Target_N73292, TableName) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            (fun(Target_N73323) -> (erlang:get({Target_N73323, '$class'})):append(Target_N73323, " Restoration Failed") end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer})),
            throw({'$return', (fun(Target_N73350) -> (erlang:get({Target_N73350, '$class'})):toString(Target_N73350) end)(erlang:get({local, ?MODULE, 'N71547', stringBuffer}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

