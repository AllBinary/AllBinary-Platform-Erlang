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
% package org.allbinary.logic.communication.http
% import org.allbinary.string.CommonSeps

-module('HttpData').
-allbinary_package('org.allbinary.logic.communication.http').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'HttpData':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'EQUALS', undefined),
    allbinary_java:init_field(This, 'PARAM_SEP', undefined),
    allbinary_java:init_field(This, 'URL_PARAM_SEP', undefined),
    erlang:put({This, 'URL_LABEL'}, "Url: "),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('HttpData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        CommonSeps = 'CommonSeps':getInstance(),
        erlang:put({This, 'EQUALS'}, erlang:get({CommonSeps, 'EQUALS'})),
        erlang:put({This, 'PARAM_SEP'}, erlang:get({CommonSeps, 'AMPERSAND'})),
        erlang:put({This, 'URL_PARAM_SEP'}, erlang:get({CommonSeps, 'QUESTION'})).

