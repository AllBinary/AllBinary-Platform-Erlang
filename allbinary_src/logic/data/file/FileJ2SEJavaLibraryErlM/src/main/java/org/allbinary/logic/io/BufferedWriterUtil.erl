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
% package org.allbinary.logic.io
% import java.io.BufferedWriter
% import java.io.FileWriter
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.AbFileNativeUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('BufferedWriterUtil').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BufferedWriterUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonLabels}, 'CommonLabels':getInstance()),
    erlang:put({This, 'REMOVING_OLD'}, "Remove old for overwriting: "),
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
        erlang:get(allbinary_java:static_key('BufferedWriterUtil', instance)).

% throws Exception
overwrite(This, Path, Data) when (is_list(Path) orelse Path =:= undefined), (is_list(Data) orelse Data =:= undefined) ->
        AbFile = 'AbFile':createAbFile(Path),
        case (erlang:get({AbFile, '$class'})):exists(AbFile) of
            true ->
            (fun(Target_N66790) -> (erlang:get({Target_N66790, '$class'})):putF(Target_N66790, allbinary_java:string_concat([erlang:get({This, 'REMOVING_OLD'}), Path]), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})),
            (erlang:get({AbFile, '$class'})):delete(AbFile);
            false ->
            Name = (fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):removeNameFromPath(Target_N66250, Path) end)('AbPathData':getInstance()),
            AbFileDirectory = 'AbFile':createAbFile(Name),
            case (erlang:get({AbFileDirectory, '$class'})):exists(AbFileDirectory) of
                true ->
                ok;
                false ->
                StringBuilder = 'StringMaker':new(),
                (fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):putF(Target_N66439, (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):toString(Target_N66459) end)((fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):append(Target_N66466, Name) end)((fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):append(Target_N66473, erlang:get({erlang:get({This, commonLabels}), 'COLON_SEP'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, commonStrings}), 'CREATE'}))))), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})),
                Result = (erlang:get({AbFileDirectory, '$class'})):mkdirs(AbFileDirectory),
                (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
                (fun(Target_N66664) -> (erlang:get({Target_N66664, '$class'})):putF(Target_N66664, (fun(Target_N66684) -> (erlang:get({Target_N66684, '$class'})):toString(Target_N66684) end)((fun(Target_N66691) -> (erlang:get({Target_N66691, '$class'})):appendboolean(Target_N66691, Result) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, commonLabels}), 'RESULT_'})))), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil}))
            end
        end,
        (erlang:get({This, '$class'})):write(This, AbFile, Data);
% throws Exception
overwrite(This, AbFile, Data) when (is_list(Data) orelse Data =:= undefined) ->
        case (erlang:get({AbFile, '$class'})):exists(AbFile) of
            true ->
            (fun(Target_N67593) -> (erlang:get({Target_N67593, '$class'})):putF(Target_N67593, allbinary_java:string_concat([erlang:get({This, 'REMOVING_OLD'}), (erlang:get({AbFile, '$class'})):getPath(AbFile)]), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})),
            (erlang:get({AbFile, '$class'})):delete(AbFile);
            false ->
            Name = (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):removeNameFromPath(Target_N67045, (erlang:get({AbFile, '$class'})):getAbsolutePath(AbFile)) end)('AbPathData':getInstance()),
            AbFileDirectory = 'AbFile':createAbFile(Name),
            case (erlang:get({AbFileDirectory, '$class'})):exists(AbFileDirectory) of
                true ->
                ok;
                false ->
                StringBuilder = 'StringMaker':new(),
                (fun(Target_N67242) -> (erlang:get({Target_N67242, '$class'})):putF(Target_N67242, (fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):toString(Target_N67262) end)((fun(Target_N67269) -> (erlang:get({Target_N67269, '$class'})):append(Target_N67269, Name) end)((fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):append(Target_N67276, erlang:get({erlang:get({This, commonLabels}), 'COLON_SEP'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, commonStrings}), 'CREATE'}))))), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})),
                Result = (erlang:get({AbFileDirectory, '$class'})):mkdirs(AbFileDirectory),
                (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
                (fun(Target_N67467) -> (erlang:get({Target_N67467, '$class'})):putF(Target_N67467, (fun(Target_N67487) -> (erlang:get({Target_N67487, '$class'})):toString(Target_N67487) end)((fun(Target_N67494) -> (erlang:get({Target_N67494, '$class'})):appendboolean(Target_N67494, Result) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, commonLabels}), 'RESULT_'})))), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil}))
            end
        end,
        (erlang:get({This, '$class'})):write(This, AbFile, Data).


% throws Exception
write(This, AbFile, Data) when (is_list(Data) orelse Data =:= undefined) ->
        FileOut = 'BufferedWriter':new('FileWriter':new('AbFileNativeUtil':get(AbFile))),
        (erlang:get({FileOut, '$class'})):write(FileOut, Data, 0, string:length(Data)),
        (erlang:get({FileOut, '$class'})):newLine(FileOut),
        (erlang:get({FileOut, '$class'})):flush(FileOut).

