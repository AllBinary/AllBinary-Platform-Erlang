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
% package org.allbinary.logic.io.file.path
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FilePathData
% import org.allbinary.logic.io.path.AbFilePath
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbPathUtilOld').
-allbinary_package('org.allbinary.logic.io.file.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbPathUtilOld':new()),
    erlang:put({?MODULE, 'MIN'}, 4),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abPathData}, 'AbPathData':getInstance()),
    erlang:put({This, filePathData}, 'FilePathData':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbPathUtilOld', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getExtension(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        case (string:length(FilePath) < erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))) of
            true ->
            erlang:error({'Exception', "Could not be a file path since its less that 4 characters"});
            false -> ok
        end,
        BeginIndex = (string:length(FilePath) - erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))),
        Extension = string:slice(FilePath, (BeginIndex + 1)),
        case (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):contains(Target_N66635, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):putF(Target_N66694, allbinary_java:string_concat(["FileExtension: ", Extension]), This, "getExtension()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Extension;
% throws Exception
getExtension(This, AbFilePath) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AbFilePath, 'AbPath')), getExtension__LAbPath_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N66236} -> apply(?MODULE, AllBinaryOverload_N66236, [This, AbFilePath]);
        false -> getExtension__LAbFilePath_2(This, AbFilePath)
    end
% unreachable Java overload getExtension(AbPath abPath) has the same guards as an earlier clause
.

% throws Exception
getExtension__LAbFilePath_2(This, AbFilePath) ->
        (erlang:get({This, '$class'})):getExtension(This, (erlang:get({AbFilePath, '$class'})):toString(AbFilePath)).

% throws Exception
getExtension__LAbPath_2(This, AbPath) ->
        (erlang:get({This, '$class'})):getExtension(This, (erlang:get({AbPath, '$class'})):toString(AbPath)).

% throws Exception
getExtension__LString_2(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        case (string:length(FilePath) < erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))) of
            true ->
            erlang:error({'Exception', "Could not be a file path since its less that 4 characters"});
            false -> ok
        end,
        BeginIndex = (string:length(FilePath) - erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))),
        Extension = string:slice(FilePath, (BeginIndex + 1)),
        case (fun(Target_N66635) -> (erlang:get({Target_N66635, '$class'})):contains(Target_N66635, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):putF(Target_N66694, allbinary_java:string_concat(["FileExtension: ", Extension]), This, "getExtension()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Extension.



% throws Exception
getWithoutExtension(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        case (string:length(FilePath) < erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))) of
            true ->
            erlang:error({'Exception', "Could not be a file path since its less that 4 characters"});
            false -> ok
        end,
        EndIndex = (string:length(FilePath) - erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))),
        PathWithoutExtension = string:slice(FilePath, 0, (EndIndex) - (0)),
        case (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):contains(Target_N67203, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):putF(Target_N67262, allbinary_java:string_concat(["FileWithoutExtension: ", PathWithoutExtension]), This, "getWithoutExtension()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        PathWithoutExtension;
% throws Exception
getWithoutExtension(This, AbFilePath) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AbFilePath, 'AbPath')), getWithoutExtension__LAbPath_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N66809} -> apply(?MODULE, AllBinaryOverload_N66809, [This, AbFilePath]);
        false -> getWithoutExtension__LAbFilePath_2(This, AbFilePath)
    end
% unreachable Java overload getWithoutExtension(AbPath abPath) has the same guards as an earlier clause
.

% throws Exception
getWithoutExtension__LAbFilePath_2(This, AbFilePath) ->
        (erlang:get({This, '$class'})):getWithoutExtension(This, (erlang:get({AbFilePath, '$class'})):toString(AbFilePath)).

% throws Exception
getWithoutExtension__LAbPath_2(This, AbPath) ->
        (erlang:get({This, '$class'})):getWithoutExtension(This, (erlang:get({AbPath, '$class'})):toString(AbPath)).

% throws Exception
getWithoutExtension__LString_2(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        case (string:length(FilePath) < erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))) of
            true ->
            erlang:error({'Exception', "Could not be a file path since its less that 4 characters"});
            false -> ok
        end,
        EndIndex = (string:length(FilePath) - erlang:get(allbinary_java:static_key('AbPathUtilOld', 'MIN'))),
        PathWithoutExtension = string:slice(FilePath, 0, (EndIndex) - (0)),
        case (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):contains(Target_N67203, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67262) -> (erlang:get({Target_N67262, '$class'})):putF(Target_N67262, allbinary_java:string_concat(["FileWithoutExtension: ", PathWithoutExtension]), This, "getWithoutExtension()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        PathWithoutExtension.



isValid(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case (erlang:get({This, '$class'})):isValidStart(This, Path) of
            true ->
            case (erlang:get({This, '$class'})):isValidEnd(This, Path) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValidStart(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case (lists:nth((0) + 1, Path) =:= erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValidEnd(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):isEmpty(Target_N67643, Path) end)('StringValidationUtil':getInstance()) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (lists:nth(((string:length(Path) - 1)) + 1, Path) =:= erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

adjustStart(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67834', path}, Path),
        case (not (erlang:get({This, '$class'})):isValidStart(This, erlang:get({local, ?MODULE, 'N67834', path}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67834', path}, allbinary_java:string_concat([erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'}), erlang:get({local, ?MODULE, 'N67834', path})]));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67834', path}).

adjustEnd(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67983', path}, Path),
        case (not (erlang:get({This, '$class'})):isValidEnd(This, erlang:get({local, ?MODULE, 'N67983', path}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67983', path}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67983', path}), erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'})]));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67983', path}).

adjust(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68132', path}, Path),
        try
        case (fun(Target_N68143) -> (erlang:get({Target_N68143, '$class'})):isEmpty(Target_N68143, erlang:get({local, ?MODULE, 'N68132', path})) end)('StringValidationUtil':getInstance()) of
            true ->
            throw({'$return', erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'})});
            false -> ok
        end,
        case (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N68132', path}), "\\") >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68132', path}, (fun(Target_N68264) -> (erlang:get({Target_N68264, '$class'})):replace(Target_N68264, $\\, erlang:get({erlang:get({This, abPathData}), 'SEPARATORCHAR'})) end)(erlang:get({local, ?MODULE, 'N68132', path})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68132', path})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getNameFromPath(This, CategoryPath) when (is_list(CategoryPath) orelse CategoryPath =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N68373', endIndex}, allbinary_java:last_index_of(CategoryPath, erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'}))),
        case (erlang:get({local, ?MODULE, 'N68373', endIndex}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68373', endIndex}, allbinary_java:last_index_of(CategoryPath, erlang:get({erlang:get({This, filePathData}), 'SEPARATORCHAR'})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N68373', endIndex}) < 0) of
            true ->
            throw({'$return', CategoryPath});
            false -> ok
        end,
        case (string:length(CategoryPath) =:= (erlang:get({local, ?MODULE, 'N68373', endIndex}) + 1)) of
            true ->
            erlang:put({local, ?MODULE, 'N68373', categoryName}, string:slice(CategoryPath, 0, (erlang:get({local, ?MODULE, 'N68373', endIndex})) - (0))),
            throw({'$return', (erlang:get({This, '$class'})):getNameFromPath(This, erlang:get({local, ?MODULE, 'N68373', categoryName}))});
            false ->
            erlang:put({local, ?MODULE, 'N68373', categoryName}, string:slice(CategoryPath, (erlang:get({local, ?MODULE, 'N68373', endIndex}) + 1))),
            throw({'$return', erlang:get({local, ?MODULE, 'N68373', categoryName})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
removeNameFromPath(This, CategoryPath) when (is_list(CategoryPath) orelse CategoryPath =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N68823', endIndex}, allbinary_java:last_index_of(CategoryPath, erlang:get({erlang:get({This, abPathData}), 'SEPARATOR'}))),
        case (erlang:get({local, ?MODULE, 'N68823', endIndex}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N68823', endIndex}, allbinary_java:last_index_of(CategoryPath, erlang:get({erlang:get({This, filePathData}), 'SEPARATORCHAR'})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N68823', endIndex}) < 0) of
            true ->
            throw({'$return', 'AbPath':createAbPath()});
            false -> ok
        end,
        case (string:length(CategoryPath) =:= (erlang:get({local, ?MODULE, 'N68823', endIndex}) + 1)) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):removeNameFromPath(This, string:slice(CategoryPath, 0, ((erlang:get({local, ?MODULE, 'N68823', endIndex}) - 1)) - (0)))});
            false ->
            CategoryName = string:slice(CategoryPath, 0, (erlang:get({local, ?MODULE, 'N68823', endIndex})) - (0)),
            throw({'$return', 'AbPath':new(CategoryName, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

