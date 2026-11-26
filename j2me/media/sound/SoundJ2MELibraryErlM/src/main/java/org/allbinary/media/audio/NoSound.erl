% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.media.audio
% import org.allbinary.logic.string.StringUtil

-module('NoSound').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Sound']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Sound', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'NoSound':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NoSound', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'Sound':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        (erlang:get({This, '$class'})):setPlayerP(This, erlang:get(allbinary_java:static_key('NoPlayer', 'NO_PLAYER'))).

