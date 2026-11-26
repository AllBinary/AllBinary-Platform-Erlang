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
% package org.allbinary.logic.system
% import org.allbinary.KotlinUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('SoftwareInformation').
-allbinary_package('org.allbinary.logic.system').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, shortName, undefined),
    allbinary_java:init_field(This, version, undefined),
    ok.


new(Name, Version, ShortName) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Version, ShortName),
    This.

'$init'(This, Name, Version, ShortName) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, version}, Version),
        erlang:put({This, shortName}, (fun(Target_N65842) -> (erlang:get({Target_N65842, '$class'})):toString(Target_N65842) end)((fun(Target_N65849) -> (erlang:get({Target_N65849, '$class'})):append(Target_N65849, 'KotlinUtil':getShortName()) end)((fun(Target_N65856) -> (erlang:get({Target_N65856, '$class'})):append(Target_N65856, ShortName) end)('StringMaker':new())))).

getName(This) ->
        erlang:get({This, name}).

getVersion(This) ->
        erlang:get({This, version}).

toShortString(This) ->
        erlang:get({This, shortName}).

toString(This) ->
        NAME = "Name: ",
        VERSION = "Version: ",
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, NAME),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, VERSION),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getVersion(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

