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
% package org.allbinary.business.init
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.directory.SubDirectory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('WeblisketFinder').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'WeblisketFinder':new()),
    put({?MODULE, 'KEY'}, "installerdata.dat"),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, subDirectory}, 'SubDirectory':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('WeblisketFinder', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

findAll(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "findAll"),
            throw({'$return', (get({get({This, subDirectory}), '$class'})):search(get({This, subDirectory}), get(allbinary_java:static_key('WeblisketFinder', 'KEY')), 'AbFile':createAbFile(Path))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "findAll", E),
            case (fun(Target_N66418) -> (get({Target_N66418, '$class'})):contains(Target_N66418, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "findAll", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstallationPath(This, File) ->
        try
        try
            FilePath = (get({File, '$class'})):getPath(File),
            End = allbinary_java:index_of(FilePath, get(allbinary_java:static_key('WeblisketFinder', 'KEY'))),
            case (End < 0) of
                true ->
                throw({'$return', undefined});
                false -> ok
            end,
            throw({'$return', string:slice(FilePath, 0, (End) - (0))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66810) -> (get({Target_N66810, '$class'})):contains(Target_N66810, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getInstallationPath", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        StringUtil = 'StringUtil':getInstance(),
        Vector = (fun(Target_N67080) -> (get({Target_N67080, '$class'})):findAll(Target_N67080, get({StringUtil, 'EMPTY_STRING'})) end)('WeblisketFinder':getInstance()),
        io:format("~ts~n", [allbinary_java:to_string((get({Vector, '$class'})):size(Vector))]).

