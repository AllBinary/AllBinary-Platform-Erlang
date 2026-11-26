% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.logic.io.file
% import org.allbinary.string.CommonSeps

-module('FileUnamedUtil').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FileUnamedUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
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
        erlang:get(allbinary_java:static_key('FileUnamedUtil', instance)).

process(This, String) when (is_list(String) orelse String =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65775', simplifiedString}, string:lowercase(String)),
        erlang:put({local, ?MODULE, 'N65775', simplifiedString}, (fun(Target_N65841) -> (erlang:get({Target_N65841, '$class'})):replace(Target_N65841, erlang:get({erlang:get({This, commonSeps}), 'SPACE'}), erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N65775', simplifiedString}))),
        erlang:put({local, ?MODULE, 'N65775', simplifiedString}, (fun(Target_N65915) -> (erlang:get({Target_N65915, '$class'})):replace(Target_N65915, erlang:get({erlang:get({This, commonSeps}), 'DASH'}), erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N65775', simplifiedString}))),
        erlang:get({local, ?MODULE, 'N65775', simplifiedString}).

