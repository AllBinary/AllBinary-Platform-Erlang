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
% package org.allbinary.input.automation.module.generic.configuration.profile
% import org.allbinary.input.media.image.InputImageType

-module('SavedCaptureGenericProfileDataWorkerType').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GenericProfileDataWorkerType']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GenericProfileDataWorkerType', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SAVED_CAPTURE'}, 'SavedCaptureGenericProfileDataWorkerType':new(allbinary_java:string_concat(["Saved ", (fun(Target_N65689) -> (erlang:get({Target_N65689, '$class'})):getName(Target_N65689) end)(erlang:get(allbinary_java:static_key('InputImageType', 'CAPTURE')))]), "c:\\share\\captures\\2\\", 100)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, path, undefined),
    allbinary_java:init_field(This, lastFrame, 0),
    ok.


new(Name, Path, LastFrame) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_integer(LastFrame) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Path, LastFrame),
    This.

'$init'(This, Name, Path, LastFrame) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_integer(LastFrame) ->
        'GenericProfileDataWorkerType':'$init'(This, Name),
        init_fields(This),
        (erlang:get({This, '$class'})):setPath(This, Path),
        (erlang:get({This, '$class'})):setLastFrame(This, LastFrame).

getPath(This) ->
        erlang:get({This, path}).

setPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({This, path}, Path);
setPath(This, Argument1) ->
    'GenericProfileDataWorkerType':setPath(This, Argument1).

getLastFrame(This) ->
        erlang:get({This, lastFrame}).

setLastFrame(This, LastFrame) when is_integer(LastFrame) ->
        erlang:put({This, lastFrame}, LastFrame);
setLastFrame(This, Argument1) ->
    'GenericProfileDataWorkerType':setLastFrame(This, Argument1).

