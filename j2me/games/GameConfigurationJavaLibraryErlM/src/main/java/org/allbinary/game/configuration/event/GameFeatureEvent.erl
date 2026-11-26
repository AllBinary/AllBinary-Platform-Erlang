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
% package org.allbinary.game.configuration.event
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GameFeatureEvent').
-allbinary_package('org.allbinary.game.configuration.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, whatChanged, undefined),
    ok.


new(AnyType, WhatChanged) when (is_list(WhatChanged) orelse WhatChanged =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType, WhatChanged),
    This.

'$init'(This, AnyType, WhatChanged) when (is_list(WhatChanged) orelse WhatChanged =:= undefined) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This),
        erlang:put({This, whatChanged}, WhatChanged).

getWhatChanged(This) ->
        erlang:get({This, whatChanged}).

getGameOption(This) ->
        (erlang:get({This, '$class'})):getSource(This).

