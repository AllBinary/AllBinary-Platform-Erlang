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

-module('URLGLOBALS').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, urlGlobalsInterface}, erlang:get(allbinary_java:static_key('AppUrlGlobals', 'NULL_APP_URL_GLOBALS'))),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


init(UrlGlobalsInterface) ->
        erlang:put(allbinary_java:static_key('URLGLOBALS', urlGlobalsInterface), UrlGlobalsInterface).

isTestingMode() ->
        (fun(Target_N65718) -> (erlang:get({Target_N65718, '$class'})):isTestingMode(Target_N65718) end)(erlang:get(allbinary_java:static_key('URLGLOBALS', urlGlobalsInterface))).

getWebappPath() ->
        (fun(Target_N65776) -> (erlang:get({Target_N65776, '$class'})):getWebappPath(Target_N65776) end)(erlang:get(allbinary_java:static_key('URLGLOBALS', urlGlobalsInterface))).

getTestHtmlPath() ->
        (fun(Target_N65838) -> (erlang:get({Target_N65838, '$class'})):getTestHtmlPath(Target_N65838) end)(erlang:get(allbinary_java:static_key('URLGLOBALS', urlGlobalsInterface))).

% throws Exception
getMainPath() ->
        (fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):getMainPath(Target_N65900) end)(erlang:get(allbinary_java:static_key('URLGLOBALS', urlGlobalsInterface))).

