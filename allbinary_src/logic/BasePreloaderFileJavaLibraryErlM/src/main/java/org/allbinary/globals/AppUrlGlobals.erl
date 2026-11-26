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
% import org.allbinary.logic.string.StringUtil

-module('AppUrlGlobals').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['UrlGlobalsInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('UrlGlobalsInterface', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_APP_URL_GLOBALS'}, 'AppUrlGlobals':new()),
    ok.

init_fields(This) ->
    erlang:put({This, path}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'UrlGlobalsInterface':'$init'(This),
    init_fields(This).


isTestingMode(This) ->
        false.

getWebappPath(This) ->
        erlang:get({This, path}).

setWebappPath(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({This, path}, Path),
        case (not (lists:suffix("\\", erlang:get({This, path})) orelse lists:suffix("/", erlang:get({This, path})))) of
            true ->
            erlang:put({This, path}, allbinary_java:string_concat([erlang:get({This, path}), "\\"]));
            false -> ok
        end;
setWebappPath(This, Argument1) ->
    'UrlGlobalsInterface':setWebappPath(This, Argument1).

getTestHtmlPath(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

% throws Exception
getMainPath(This) ->
        erlang:get({This, path}).

