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
% package org.allbinary.input.media.image.capture
% import org.allbinary.logic.util.event.BasicEventListenerInterface

-module('CapturedImageWorkerResultsListener').
-allbinary_package('org.allbinary.input.media.image.capture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicEventListenerInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventListenerInterface', Function, Arguments).


onCaptureEvent(This, Capturedimageworkerresultsevent) ->
    erlang:error({abstract_method, onCaptureEvent}).

