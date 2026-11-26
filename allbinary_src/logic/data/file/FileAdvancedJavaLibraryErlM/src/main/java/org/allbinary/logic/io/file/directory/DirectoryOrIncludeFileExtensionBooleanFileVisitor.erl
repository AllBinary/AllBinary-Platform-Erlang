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
% import org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor
% import org.allbinary.util.BasicArrayList

-module('DirectoryOrIncludeFileExtensionBooleanFileVisitor').
-allbinary_package('org.allbinary.logic.io.file.directory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IncludeFileExtensionsBooleanFileVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IncludeFileExtensionsBooleanFileVisitor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, includesString, undefined),
    ok.


new(FilterStringBasicArrayList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FilterStringBasicArrayList),
    This.

'$init'(This, FilterStringBasicArrayList) ->
        'IncludeFileExtensionsBooleanFileVisitor':'$init'(This, FilterStringBasicArrayList),
        init_fields(This),
        erlang:put({This, includesString}, undefined).

new(FilterStringBasicArrayList, IncludesString) when (is_list(IncludesString) orelse IncludesString =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FilterStringBasicArrayList, IncludesString),
    This.

'$init'(This, FilterStringBasicArrayList, IncludesString) when (is_list(IncludesString) orelse IncludesString =:= undefined) ->
        'IncludeFileExtensionsBooleanFileVisitor':'$init'(This, FilterStringBasicArrayList),
        init_fields(This),
        erlang:put({This, includesString}, IncludesString).

visit(This, File) ->
        try
        case (erlang:get({File, '$class'})):isDirectory(File) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case ((erlang:get({This, includesString}) =:= undefined) orelse ((fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):indexOf(Target_N66028, erlang:get({This, includesString})) end)((erlang:get({File, '$class'})):getAbsolutePath(File)) >= 0)) of
            true ->
            throw({'$return', 'IncludeFileExtensionsBooleanFileVisitor':visit(This, File)});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

