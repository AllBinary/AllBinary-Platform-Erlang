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
    erlang:put({?MODULE, instance}, 'WeblisketFinder':new()),
    erlang:put({?MODULE, 'KEY'}, "installerdata.dat"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, subDirectory}, 'SubDirectory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('WeblisketFinder', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

findAll(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        try
            (fun(Target_N66225) -> (erlang:get({Target_N66225, '$class'})):putF(Target_N66225, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "findAll") end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):search(Target_N66277, erlang:get(allbinary_java:static_key('WeblisketFinder', 'KEY')), 'AbFile':createAbFile(Path)) end)(erlang:get({This, subDirectory}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):put(Target_N66358, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "findAll", E) end)(erlang:get({This, logUtil})),
            case (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):contains(Target_N66418, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):put(Target_N66477, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "findAll", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstallationPath(This, File) ->
        try
        try
            FilePath = (erlang:get({File, '$class'})):getPath(File),
            End = allbinary_java:index_of(FilePath, erlang:get(allbinary_java:static_key('WeblisketFinder', 'KEY'))),
            case (End < 0) of
                true ->
                throw({'$return', undefined});
                false -> ok
            end,
            throw({'$return', string:slice(FilePath, 0, (End) - (0))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):contains(Target_N66810, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):put(Target_N66869, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getInstallationPath", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        StringUtil = 'StringUtil':getInstance(),
        Vector = (fun(Target_N67080) -> (erlang:get({Target_N67080, '$class'})):findAll(Target_N67080, erlang:get({StringUtil, 'EMPTY_STRING'})) end)('WeblisketFinder':getInstance()),
        io:format("~ts~n", [allbinary_java:to_string((erlang:get({Vector, '$class'})):size(Vector))]).

