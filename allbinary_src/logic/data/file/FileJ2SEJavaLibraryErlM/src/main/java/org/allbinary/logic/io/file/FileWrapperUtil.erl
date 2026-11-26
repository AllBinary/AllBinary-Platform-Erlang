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
% package org.allbinary.logic.io.file
% import java.io.File
% import org.allbinary.logic.communication.log.PreLogUtil

-module('FileWrapperUtil').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


wrapFiles(Files) when (is_tuple(Files) orelse Files =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N65643', abFileArray}, array:new(array:size(Files), {default, undefined})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65643', abFileArray}, array:set(Index, 'AbFile':new(array:get(Index, Files)), erlang:get({local, ?MODULE, 'N65643', abFileArray})))
            end, lists:seq((array:size(Files) - 1), 0, -1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N65643', abFileArray})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putSE("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", E),
            throw({'$return', array:new(0, {default, undefined})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

wrapFile(File) ->
        try
        try
            throw({'$return', 'AbFile':new(File)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putSE("Exception Wrapping File", "FileWrapperUtil", "wrapFile", E),
            throw({'$return', erlang:get(allbinary_java:static_key('AbFile', 'NULL_FILE'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

