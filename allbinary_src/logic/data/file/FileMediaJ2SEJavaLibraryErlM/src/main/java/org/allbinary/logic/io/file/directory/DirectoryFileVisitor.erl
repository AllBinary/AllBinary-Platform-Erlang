% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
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
% import java.io.File
% import java.io.FileFilter
% import org.allbinary.logic.util.visitor.VisitorInterface

-module('DirectoryFileVisitor').
-allbinary_package('org.allbinary.logic.io.file.directory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VisitorInterface
% implements FileFilter
-allbinary_implements(['VisitorInterface', 'FileFilter']).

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

accept(This, Arg0) ->
        (fun(Target_N65716) -> (erlang:get({Target_N65716, '$class'})):booleanValue(Target_N65716) end)(((erlang:get({This, '$class'})):visit(This, Arg0))).

visit(This, AnyType) ->
        try
        File = AnyType,
        erlang:put({local, ?MODULE, 'N65813', index}, 1),
        erlang:put({local, ?MODULE, 'N65813', aFile}, (erlang:get({File, '$class'})):getParentFile(File)),
        (fun Loop() -> case ((begin erlang:put({local, ?MODULE, 'N65813', aFile}, (fun(Target_N65984) -> (erlang:get({Target_N65984, '$class'})):getParentFile(Target_N65984) end)(erlang:get({local, ?MODULE, 'N65813', aFile}))), erlang:get({local, ?MODULE, 'N65813', aFile}) end) =/= undefined) of true ->
            erlang:put({local, ?MODULE, 'N65813', index}, erlang:get({local, ?MODULE, 'N65813', index}) + 1),
            Loop();
        false -> ok end end)(),
        case ((erlang:get({File, '$class'})):isDirectory(File) andalso (erlang:get({local, ?MODULE, 'N65813', index}) < 5)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

