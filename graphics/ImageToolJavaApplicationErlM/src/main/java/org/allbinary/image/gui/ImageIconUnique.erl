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
% package org.allbinary.image.gui
% import java.awt.image.BufferedImage
% import javax.swing.ImageIcon

-module('ImageIconUnique').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageIcon']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageIcon', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, id, 0),
    ok.


new(BufferedImage, Index) when is_integer(Index) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BufferedImage, Index),
    This.

'$init'(This, BufferedImage, Index) when is_integer(Index) ->
        'ImageIcon':'$init'(This, BufferedImage),
        init_fields(This),
        (erlang:get({This, '$class'})):setId(This, Index).

getId(This) ->
        erlang:get({This, id}).

setId(This, Id) when is_integer(Id) ->
        erlang:put({This, id}, Id);
setId(This, Argument1) ->
    'ImageIcon':setId(This, Argument1).

