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
% package org.allbinary.business.user.commerce.money.payment.gateway.processor
% import org.allbinary.business.user.commerce.money.payment.PaymentException
% import org.allbinary.data.tree.dom.DomNodeInterface

-module('PaymentProcessorInterface').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.processor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DomNodeInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('DomNodeInterface', Function, Arguments).


% throws PaymentException, Exception
process(This) ->
    erlang:error({abstract_method, process}).

