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
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath

-module('InitInfo2').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InitInfo2':new()),
    ok.

init_fields(This) ->
    erlang:put({This, directory}, 'Directory':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('InitInfo2', instance)).

isTestHtmlPathValid(This, Value) ->
        (fun(Target_N65823) -> (erlang:get({Target_N65823, '$class'})):create(Target_N65823, Value) end)(erlang:get({This, directory})).

isMainPathValid(This, Value) ->
        (fun(Target_N65903) -> (erlang:get({Target_N65903, '$class'})):create(Target_N65903, Value) end)(erlang:get({This, directory})).

