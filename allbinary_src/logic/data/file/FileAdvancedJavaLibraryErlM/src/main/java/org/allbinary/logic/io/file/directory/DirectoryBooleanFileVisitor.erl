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
% package org.allbinary.logic.io.file.directory
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.util.visitor.VisitorInterface

-module('DirectoryBooleanFileVisitor').
-allbinary_package('org.allbinary.logic.io.file.directory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VisitorInterface
-allbinary_implements(['VisitorInterface']).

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

visit(This, AnyType) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AnyType, 'AbFile')), visit__LAbFile_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65692} -> apply(?MODULE, AllBinaryOverload_N65692, [This, AnyType]);
        false -> visit__LAny_2(This, AnyType)
    end
% unreachable Java overload visit(AbFile file) has the same guards as an earlier clause
.

visit__LAny_2(This, AnyType) ->
        (erlang:get({This, '$class'})):visit(This, AnyType).

visit__LAbFile_2(This, File) ->
        try
        case (erlang:get({File, '$class'})):isDirectory(File) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


