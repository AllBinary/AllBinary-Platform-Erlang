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
% package org.allbinary.data.tree.dom
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileData
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.io.path.PathUtil

-module('FileTableMapping').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TableMappingInterface
-allbinary_implements(['TableMappingInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, file, undefined),
    ok.


new(File) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, File),
    This.

'$init'(This, File) ->
    init_fields(This),
        erlang:put({This, file}, File).

% throws Exception
getKey(This) ->
        (fun(Target_N65978) -> (erlang:get({Target_N65978, '$class'})):getPath(Target_N65978) end)(erlang:get({This, file})).

% throws Exception
toVector(This) ->
        FilePropertyVector = 'BasicArrayListD':new(),
        (erlang:get({FilePropertyVector, '$class'})):add(FilePropertyVector, (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):getAbsolutePath(Target_N66114) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyVector, '$class'})):add(FilePropertyVector, (fun(Target_N66156) -> (erlang:get({Target_N66156, '$class'})):getCanonicalPath(Target_N66156) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyVector, '$class'})):add(FilePropertyVector, (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):getName(Target_N66198) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyVector, '$class'})):add(FilePropertyVector, (fun(Target_N66240) -> (erlang:get({Target_N66240, '$class'})):getParent(Target_N66240) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyVector, '$class'})):add(FilePropertyVector, (fun(Target_N66282) -> (erlang:get({Target_N66282, '$class'})):getPath(Target_N66282) end)(erlang:get({This, file}))),
        FilePropertyVector.

% throws Exception
toHashMap(This) ->
        FilePropertyHashMap = (fun(Target_N66379) -> (erlang:get({Target_N66379, '$class'})):createHashMap(Target_N66379) end)('StdUtil':getInstance()),
        PathData = 'AbPathData':getInstance(),
        PathUtil = 'PathUtil':getInstance(),
        RootFileName = (erlang:get({PathData, '$class'})):getNameFromPath(PathData, (erlang:get({PathUtil, '$class'})):getWithoutExtension(PathUtil, (fun(Target_N66571) -> (erlang:get({Target_N66571, '$class'})):getPath(Target_N66571) end)(erlang:get({This, file})))),
        FileData = 'FileData':getInstance(),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'ROOT_NAME'}), RootFileName),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'ISFILE'}), (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):toString(Target_N66743) end)(allbinary_java:to_string((fun(Target_N66767) -> (erlang:get({Target_N66767, '$class'})):isFile(Target_N66767) end)(erlang:get({This, file}))))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'ISDIRECTORY'}), (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):toString(Target_N66828) end)(allbinary_java:to_string((fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):isDirectory(Target_N66852) end)(erlang:get({This, file}))))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'ISHIDDEN'}), (fun(Target_N66913) -> (erlang:get({Target_N66913, '$class'})):toString(Target_N66913) end)(allbinary_java:to_string((fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):isHidden(Target_N66937) end)(erlang:get({This, file}))))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'ISABSOLUTE'}), (fun(Target_N66998) -> (erlang:get({Target_N66998, '$class'})):toString(Target_N66998) end)(allbinary_java:to_string((fun(Target_N67022) -> (erlang:get({Target_N67022, '$class'})):isAbsolute(Target_N67022) end)(erlang:get({This, file}))))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'ABSOLUTE_PATH'}), (fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):getAbsolutePath(Target_N67083) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'CANONICAL_PATH'}), (fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):getCanonicalPath(Target_N67138) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'NAME'}), (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):getName(Target_N67193) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'PARENT'}), (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):getParent(Target_N67248) end)(erlang:get({This, file}))),
        (erlang:get({FilePropertyHashMap, '$class'})):put(FilePropertyHashMap, erlang:get({FileData, 'PATH'}), (fun(Target_N67303) -> (erlang:get({Target_N67303, '$class'})):getPath(Target_N67303) end)(erlang:get({This, file}))),
        FilePropertyHashMap.

