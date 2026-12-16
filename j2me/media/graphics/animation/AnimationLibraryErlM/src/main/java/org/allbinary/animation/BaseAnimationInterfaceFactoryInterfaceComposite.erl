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
% package org.allbinary.animation
% import org.allbinary.media.ScaleProperties

-module('BaseAnimationInterfaceFactoryInterfaceComposite').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, 'basicAnimationInterfaceFactoryInterfaceArray_pBaseAnimationInterfaceFactoryInterfaceComposite', undefined),
    ok.


new(BasicAnimationInterfaceFactoryInterfaceArray) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicAnimationInterfaceFactoryInterfaceArray),
    This.

'$init'(This, BasicAnimationInterfaceFactoryInterfaceArray) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'basicAnimationInterfaceFactoryInterfaceArray_pBaseAnimationInterfaceFactoryInterfaceComposite'}, BasicAnimationInterfaceFactoryInterfaceArray).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        (fun(Target_N65735) -> (erlang:get({Target_N65735, '$class'})):getInstance(Target_N65735, 0) end)('NullAnimationFactory':getFactoryInstance()).

getBasicAnimationInterfaceFactoryInterfaceArray(This) ->
        erlang:get({This, 'basicAnimationInterfaceFactoryInterfaceArray_pBaseAnimationInterfaceFactoryInterfaceComposite'}).

setBasicAnimationInterfaceFactoryInterfaceArray(This, BasicAnimationInterfaceFactoryInterfaceArray) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined) ->
        erlang:put({This, 'basicAnimationInterfaceFactoryInterfaceArray_pBaseAnimationInterfaceFactoryInterfaceComposite'}, BasicAnimationInterfaceFactoryInterfaceArray).

setInitialScale(This, ScaleProperties) ->
        ok.

