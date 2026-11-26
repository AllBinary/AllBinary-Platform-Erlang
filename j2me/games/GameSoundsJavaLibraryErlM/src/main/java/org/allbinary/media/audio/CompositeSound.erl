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
% package org.allbinary.media.audio

-module('CompositeSound').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Sound']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Sound', Function, Arguments).

init_fields(This) ->
    ok.


new(Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resource),
    This.

'$init'(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        'Sound':'$init'(This, Resource),
        init_fields(This).

% throws Exception
init(This) ->
        (erlang:get({This, '$class'})):setPlayerP(This, 'PlayerComposite':new('AllBinaryMediaManager':createPlayer((erlang:get({This, '$class'})):getResource(This)), 570)).

