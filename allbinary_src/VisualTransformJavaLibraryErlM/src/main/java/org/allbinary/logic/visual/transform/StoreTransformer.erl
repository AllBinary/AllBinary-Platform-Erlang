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
% package org.allbinary.logic.visual.transform
% import javax.xml.transform.URIResolver
% import org.allbinary.data.tree.dom.BasicUriResolver
% import org.allbinary.data.tree.dom.StoreUriResolver
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface

-module('StoreTransformer').
-allbinary_package('org.allbinary.logic.visual.transform').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicTransformer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicTransformer', Function, Arguments).

init_fields(This) ->
    ok.


new(AbeClientInformation, TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, TransformInfoInterface),
    This.

'$init'(This, AbeClientInformation, TransformInfoInterface) ->
        'BasicTransformer':'$init'(This, AbeClientInformation, TransformInfoInterface),
        init_fields(This),
        (erlang:get({This, '$class'})):setURIResolver(This, 'StoreUriResolver':new((erlang:get({This, '$class'})):getTransformInfoInterface(This), (erlang:get({This, '$class'})):getURIResolver(This))).

