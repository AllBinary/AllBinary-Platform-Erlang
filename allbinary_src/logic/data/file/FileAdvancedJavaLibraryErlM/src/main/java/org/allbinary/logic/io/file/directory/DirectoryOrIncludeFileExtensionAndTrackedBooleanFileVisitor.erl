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
% import org.allbinary.java.runtime.process.git.GitProcessHelper
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.CommonDataFileStrings
% import org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor').
-allbinary_package('org.allbinary.logic.io.file.directory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IncludeFileExtensionsBooleanFileVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IncludeFileExtensionsBooleanFileVisitor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, trackedStrings}, 'TrackedStrings':getInstance()),
    erlang:put({This, gitProcessHelper}, 'GitProcessHelper':getInstance()),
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
        case ((erlang:get({This, includesString}) =:= undefined) orelse ((fun(Target_N66228) -> (erlang:get({Target_N66228, '$class'})):indexOf(Target_N66228, erlang:get({This, includesString})) end)((erlang:get({File, '$class'})):getAbsolutePath(File)) >= 0)) of
            true ->
            throw({'$return', 'IncludeFileExtensionsBooleanFileVisitor':visit(This, File)});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

visit(This, File, FileNameString) when (is_list(FileNameString) orelse FileNameString =:= undefined) ->
        try
        FilePath = (erlang:get({File, '$class'})):getPath(File),
        case 'IncludeFileExtensionsBooleanFileVisitor':visit(This, File, FileNameString) of
            true ->
            case (not (((string:find(FilePath, erlang:get({erlang:get({This, trackedStrings}), 'APPLICATION'})) =/= nomatch) orelse (string:find(FilePath, erlang:get({erlang:get({This, trackedStrings}), 'APP'})) =/= nomatch)) orelse (string:find(FilePath, erlang:get({erlang:get({This, trackedStrings}), 'HTML_TEMP'})) =/= nomatch))) of
                true ->
                case (not ((string:find(FilePath, erlang:get({erlang:get({This, trackedStrings}), 'TARGET_PATH_WINDOWS'})) =/= nomatch) orelse (string:find(FilePath, erlang:get({erlang:get({This, trackedStrings}), 'TARGET_PATH_UNIX'})) =/= nomatch))) of
                    true ->
                    case (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):isTracked(Target_N66730, File) end)(erlang:get({This, gitProcessHelper})) of
                        true ->
                        throw({'$return', true});
                        false ->
                        ok
                    end;
                    false ->
                    ok
                end;
                false ->
                ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
visit(This, Argument1, Argument2) ->
    'IncludeFileExtensionsBooleanFileVisitor':visit(This, Argument1, Argument2).

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        CommonFileStrings = 'CommonDataFileStrings':getInstance(),
        List = 'BasicArrayListD':new(),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonFileStrings, 'JAVA'})),
        FilePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java",
        Result = (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):visit(Target_N67106, 'AbFile':createAbFileFromRawPath(FilePath)) end)('DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor':new(List)),
        io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat([allbinary_java:string_concat([FilePath, " is Tracked: "]), Result]))]);
main(Argument1) ->
    'IncludeFileExtensionsBooleanFileVisitor':main(Argument1).

