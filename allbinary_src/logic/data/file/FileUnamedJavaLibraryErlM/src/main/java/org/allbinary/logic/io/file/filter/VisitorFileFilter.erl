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
% package org.allbinary.logic.io.file.filter
% import java.io.File
% import java.io.FileFilter
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.util.visitor.VisitorInterface

-module('VisitorFileFilter').
-allbinary_package('org.allbinary.logic.io.file.filter').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements FileFilter
-allbinary_implements(['FileFilter']).

init_fields(This) ->
    allbinary_java:init_field(This, booleanVisitorInterface, undefined),
    ok.


new(BooleanVisitorInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BooleanVisitorInterface),
    This.

'$init'(This, BooleanVisitorInterface) ->
    init_fields(This),
        erlang:put({This, booleanVisitorInterface}, BooleanVisitorInterface).

accept(This, File) ->
        AbFile = 'FileWrapperUtil':wrapFile(File),
        IsFileAcceptable = (fun(Target_N65926) -> (erlang:get({Target_N65926, '$class'})):booleanValue(Target_N65926) end)(((fun(Target_N65939) -> (erlang:get({Target_N65939, '$class'})):visit(Target_N65939, AbFile) end)(erlang:get({This, booleanVisitorInterface})))),
        (IsFileAcceptable orelse (erlang:get({File, '$class'})):isDirectory(File))
% unreachable Java overload accept(AbFile file) has the same guards as an earlier clause
.

accept__LFile_2(This, File) ->
        AbFile = 'FileWrapperUtil':wrapFile(File),
        IsFileAcceptable = (fun(Target_N65926) -> (erlang:get({Target_N65926, '$class'})):booleanValue(Target_N65926) end)(((fun(Target_N65939) -> (erlang:get({Target_N65939, '$class'})):visit(Target_N65939, AbFile) end)(erlang:get({This, booleanVisitorInterface})))),
        (IsFileAcceptable orelse (erlang:get({File, '$class'})):isDirectory(File)).

accept__LAbFile_2(This, File) ->
        IsFileAcceptable = (fun(Target_N66086) -> (erlang:get({Target_N66086, '$class'})):booleanValue(Target_N66086) end)(((fun(Target_N66099) -> (erlang:get({Target_N66099, '$class'})):visit(Target_N66099, File) end)(erlang:get({This, booleanVisitorInterface})))),
        (IsFileAcceptable orelse (erlang:get({File, '$class'})):isDirectory(File)).


