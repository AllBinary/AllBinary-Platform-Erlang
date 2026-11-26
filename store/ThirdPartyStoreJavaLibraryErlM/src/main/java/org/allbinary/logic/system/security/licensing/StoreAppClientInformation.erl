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
% package org.allbinary.logic.system.security.licensing
% import org.allbinary.thirdparty.store.LongArrayIdentifierInterface

-module('StoreAppClientInformation').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LongArrayIdentifierInterface
-allbinary_super(['AbeClientInformation']).
-allbinary_implements(['LongArrayIdentifierInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbeClientInformation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, longArrayIdentifier, undefined),
    ok.


new(Name, Version, SpecialName, ShortName, LongArrayIdentifier) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(SpecialName) orelse SpecialName =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined), (is_tuple(LongArrayIdentifier) orelse LongArrayIdentifier =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Version, SpecialName, ShortName, LongArrayIdentifier),
    This.

'$init'(This, Name, Version, SpecialName, ShortName, LongArrayIdentifier) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(SpecialName) orelse SpecialName =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined), (is_tuple(LongArrayIdentifier) orelse LongArrayIdentifier =:= undefined) ->
        'AbeClientInformation':'$init'(This, Name, Version, SpecialName, ShortName),
        init_fields(This),
        erlang:put({This, longArrayIdentifier}, LongArrayIdentifier).

getLongArrayIdentifier(This) ->
        erlang:get({This, longArrayIdentifier}).

