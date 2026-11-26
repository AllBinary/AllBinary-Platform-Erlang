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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import views.admin.payment.PaymentProcessorComponent

-module('PaymentProcessHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, paymentProcessorComponent, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        TransformInfoInterface = 'TransformInfoHttpFactory':getInstance(PropertiesHashMap, PageContext),
        erlang:put({This, paymentProcessorComponent}, 'PaymentProcessorComponent':new(TransformInfoInterface)).

% throws Exception
process(This) ->
        (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):view(Target_N65962) end)(erlang:get({This, paymentProcessorComponent})).

