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
% package org.allbinary.logic.system.loader
% import java.lang.reflect.Constructor
% import java.lang.reflect.Method
% import org.allbinary.string.CommonStrings

-module('NativeLibraryHelperWrapper').
-allbinary_package('org.allbinary.logic.system.loader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, libraryName, undefined),
    allbinary_java:init_field(This, loader, undefined),
    allbinary_java:init_field(This, anyType, undefined),
    ok.


new(LibraryName) when (is_list(LibraryName) orelse LibraryName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LibraryName),
    This.

'$init'(This, LibraryName) when (is_list(LibraryName) orelse LibraryName =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setLibraryName(This, LibraryName).

% throws Exception
load(This) ->
        erlang:put({local, ?MODULE, 'N65821', params}, array:new(1, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65821', params}, array:set(0, (erlang:get({This, '$class'})):getLibraryName(This), erlang:get({local, ?MODULE, 'N65821', params}))),
        erlang:put({local, ?MODULE, 'N65821', classes}, array:new(1, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65821', classes}, array:set(0, erlang:get({(erlang:get({This, '$class'})):getLibraryName(This), '$class'}), erlang:get({local, ?MODULE, 'N65821', classes}))),
        erlang:put({This, loader}, 'NativeLibraryClassLoader':new((fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):getClassLoader(Target_N66050) end)(erlang:get({This, '$class'})))),
        MyClass = (fun(Target_N66084) -> (erlang:get({Target_N66084, '$class'})):loadClass(Target_N66084, "dynamic.NativeLibraryHelper") end)(erlang:get({This, loader})),
        Constructor = 'Class':getConstructor(MyClass, erlang:get({local, ?MODULE, 'N65821', classes})),
        erlang:put({This, anyType}, (erlang:get({Constructor, '$class'})):newInstance(Constructor, erlang:get({local, ?MODULE, 'N65821', params}))),
        CommonStrings = 'CommonStrings':getInstance(),
        Method = (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):getMethod(Target_N66288, erlang:get({CommonStrings, 'LOAD'}), undefined) end)(erlang:get({erlang:get({This, anyType}), '$class'})),
        (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined).

unload(This) ->
        erlang:put({This, anyType}, undefined),
        erlang:put({This, loader}, undefined),
        erlang:garbage_collect(),
        erlang:garbage_collect().

toString(This) ->
        allbinary_java:string_concat(["Library: ", (erlang:get({This, '$class'})):getLibraryName(This)]).

getLibraryName(This) ->
        erlang:get({This, libraryName}).

setLibraryName(This, LibraryName) when (is_list(LibraryName) orelse LibraryName =:= undefined) ->
        erlang:put({This, libraryName}, LibraryName).

