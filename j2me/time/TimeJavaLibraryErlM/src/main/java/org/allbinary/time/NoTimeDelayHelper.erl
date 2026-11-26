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
% package org.allbinary.time

-module('NoTimeDelayHelper').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TimeDelayHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TimeDelayHelper', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NoTimeDelayHelper':new()),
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
        'TimeDelayHelper':'$init'(This, 0),
        init_fields(This).

isTimeTNT(This) ->
        true.

isTimeSinceTNT(This, Delay) when is_integer(Delay) ->
        true;
isTimeSinceTNT(This, Argument1) ->
    'TimeDelayHelper':isTimeSinceTNT(This, Argument1).

isTime(This, CurrentTime) when is_integer(CurrentTime) ->
        true;
isTime(This, Argument1) ->
    'TimeDelayHelper':isTime(This, Argument1).

isTimeSince(This, Delay, CurrentTime) when is_integer(Delay), is_integer(CurrentTime) ->
        true;
isTimeSince(This, Argument1, Argument2) ->
    'TimeDelayHelper':isTimeSince(This, Argument1, Argument2).

