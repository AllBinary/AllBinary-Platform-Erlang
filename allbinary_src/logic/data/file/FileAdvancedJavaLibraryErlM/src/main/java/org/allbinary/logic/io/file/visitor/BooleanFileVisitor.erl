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
% package org.allbinary.logic.io.file.visitor
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.util.visitor.VisitorInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList

-module('BooleanFileVisitor').
-allbinary_package('org.allbinary.logic.io.file.visitor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VisitorInterface
-allbinary_implements(['VisitorInterface']).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, filterStringBasicArrayList, undefined),
    ok.


new(FilterStringBasicArrayList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FilterStringBasicArrayList),
    This.

'$init'(This, FilterStringBasicArrayList) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setFilterStringBasicArrayList(This, FilterStringBasicArrayList),
        'PreLogUtil':put(allbinary_java:string_concat(["Filter BasicArrayList: ", (fun(Target_N65905) -> (erlang:get({Target_N65905, '$class'})):toString(Target_N65905) end)((erlang:get({This, '$class'})):getFilterStringBasicArrayList(This))]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})).

visit(This, AnyType) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AnyType, 'AbFile')), visit__LAbFile_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65984} -> apply(?MODULE, AllBinaryOverload_N65984, [This, AnyType]);
        false -> visit__LAny_2(This, AnyType)
    end
% unreachable Java overload visit(AbFile file) has the same guards as an earlier clause
.

visit__LAny_2(This, AnyType) ->
        (erlang:get({This, '$class'})):visit(This, AnyType).

visit__LAbFile_2(This, File) ->
        try
        List = (erlang:get({This, '$class'})):getFilterStringBasicArrayList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66095', nextFileFilterString}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66095', nextFileFilterString}, (erlang:get({List, '$class'})):get(List, Index)),
            case (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):booleanValue(Target_N66288) end)((erlang:get({This, '$class'})):visit(This, File, erlang:get({local, ?MODULE, 'N66095', nextFileFilterString}))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


getFilterStringBasicArrayList(This) ->
        erlang:get({This, filterStringBasicArrayList}).

setFilterStringBasicArrayList(This, FilterStringBasicArrayList) ->
        erlang:put({This, filterStringBasicArrayList}, FilterStringBasicArrayList).

visit(This, File, FileNameString) when (is_list(FileNameString) orelse FileNameString =:= undefined) ->
        false.

