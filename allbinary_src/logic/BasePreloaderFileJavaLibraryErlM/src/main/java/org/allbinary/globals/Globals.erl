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
% package org.allbinary.globals
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.system.loader.WebappClassLoaderInfo
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('Globals').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'Globals':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('Globals', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This, ClassLoader, PathString) when (is_list(PathString) orelse PathString =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        AppUrlGlobals = 'AppUrlGlobals':new(),
        (erlang:get({AppUrlGlobals, '$class'})):setWebappPath(AppUrlGlobals, PathString),
        'URLGLOBALS':init(AppUrlGlobals),
        'WebappClassLoaderInfo':setLoader(ClassLoader),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Setting Up AllBinary System Configuration Args: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PathString),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " ClassLoader: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({ClassLoader, '$class'}))),
        (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):putF(Target_N66312, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, PathString) of
            true ->
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "No Path Provided. Using Process Path: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, PathString),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'EQUALS'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
            (fun(Target_N66739) -> (erlang:get({Target_N66739, '$class'})):putF(Target_N66739, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Webapp Path Set To: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getWebappPath()),
        (fun(Target_N66916) -> (erlang:get({Target_N66916, '$class'})):putF(Target_N66916, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})).

