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
% import java.io.File
% import javax.swing.DefaultListModel
% import javax.swing.ImageIcon
% import javax.swing.Icon
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.ImageUnifierCell
% import org.allbinary.media.image.ImageUnifierProperties
% import org.allbinary.media.image.ImageUnifierUtil
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.media.image.ImagesRatioUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.KeyAdapter
% import java.awt.event.KeyEvent
% import java.beans.PropertyChangeEvent
% import java.beans.PropertyChangeListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('ImageUnifierJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageProcessorInputCompositeInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['ImageProcessorInputCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, imageStrings}, 'ImageStrings':getInstance()),
    put({This, imagesRatioUtil}, 'ImagesRatioUtil':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, icon, undefined),
    allbinary_java:init_field(This, imageUnifierProperties, undefined),
    allbinary_java:init_field(This, result, undefined),
    put({This, isImageFillIn}, true),
    allbinary_java:init_field(This, avgRatioJTextField, undefined),
    allbinary_java:init_field(This, cellHeightJTextField, undefined),
    allbinary_java:init_field(This, cellRatioJTextField, undefined),
    allbinary_java:init_field(This, cellWidthJTextField, undefined),
    allbinary_java:init_field(This, columnsJTextField, undefined),
    allbinary_java:init_field(This, downJButton, undefined),
    allbinary_java:init_field(This, fudgeItJButton, undefined),
    allbinary_java:init_field(This, imageJList, undefined),
    allbinary_java:init_field(This, jButton1, undefined),
    allbinary_java:init_field(This, jButton2, undefined),
    allbinary_java:init_field(This, jButtonOrder, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jScrollPane1, undefined),
    allbinary_java:init_field(This, jScrollPane2, undefined),
    allbinary_java:init_field(This, rowsJTextField, undefined),
    allbinary_java:init_field(This, upJButton, undefined),
    ok.


new(ImageProcessorInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This),
        (get({This, '$class'})):setImageProcessorInput(This, ImageProcessorInput).

init(This) ->
        try
            ImageProcessorInput = (get({This, '$class'})):getImageProcessorInput(This),
            BufferedImageArray = (get({ImageProcessorInput, '$class'})):getBufferedImageArray(ImageProcessorInput),
            put({This, icon}, array:new(array:size(BufferedImageArray), {default, undefined})),
            DefaultListModel = 'DefaultListModel':new(),
            lists:foreach(fun(Index) ->
                Width = (fun(Target_N67190) -> (get({Target_N67190, '$class'})):getWidth(Target_N67190) end)(array:get(Index, BufferedImageArray)),
                Height = (fun(Target_N67248) -> (get({Target_N67248, '$class'})):getHeight(Target_N67248) end)(array:get(Index, BufferedImageArray)),
                NewWidth = 52,
                OldRatio = (Width / Height),
                NewHeight = trunc(((float(NewWidth) / OldRatio))),
                IconBufferedImage = (fun(Target_N67454) -> (get({Target_N67454, '$class'})):createBufferedImage(Target_N67454, array:get(Index, BufferedImageArray), NewWidth, NewHeight, true) end)('ImageUtil':getInstance()),
                put({This, icon}, array:set(Index, 'ImageIconUnique':new(IconBufferedImage, Index), get({This, icon}))),
                (get({DefaultListModel, '$class'})):addElement(DefaultListModel, array:get(Index, get({This, icon})))
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            (get({get({This, imageJList}), '$class'})):setModel(get({This, imageJList}), DefaultListModel),
            (get({This, '$class'})):updateOnPropertiesChange(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'INIT'}), E)
        end.

updateImage(This) ->
        try
            BufferedImageArray = (fun(Target_N67929) -> (get({Target_N67929, '$class'})):getBufferedImageArray(Target_N67929) end)((get({This, '$class'})):getImageProcessorInput(This)),
            TempBufferedImageArray = array:new(array:size(BufferedImageArray), {default, undefined}),
            lists:foreach(fun(Index) ->
                IndexedImageIcon = (fun(Target_N68072) -> (get({Target_N68072, '$class'})):getElementAt(Target_N68072, Index) end)((get({get({This, imageJList}), '$class'})):getModel(get({This, imageJList}))),
                BufferedImage = (fun(Target_N68153) -> (get({Target_N68153, '$class'})):createBufferedImage(Target_N68153, array:get((get({IndexedImageIcon, '$class'})):getId(IndexedImageIcon), BufferedImageArray), (fun(Target_N68206) -> (get({Target_N68206, '$class'})):getWidth(Target_N68206) end)((get({get({This, imageUnifierProperties}), '$class'})):getImageUnifierCell(get({This, imageUnifierProperties}))), (fun(Target_N68233) -> (get({Target_N68233, '$class'})):getHeight(Target_N68233) end)((get({get({This, imageUnifierProperties}), '$class'})):getImageUnifierCell(get({This, imageUnifierProperties}))), false) end)('ImageUtil':getInstance()),
                array:set(Index, BufferedImage, TempBufferedImageArray)
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            TotalImages = ((get({get({This, imageUnifierProperties}), '$class'})):getRows(get({This, imageUnifierProperties})) * (get({get({This, imageUnifierProperties}), '$class'})):getColumns(get({This, imageUnifierProperties}))),
            AverageRatio = (get({get({This, imagesRatioUtil}), '$class'})):getAverage(get({This, imagesRatioUtil}), TempBufferedImageArray, TotalImages),
            put({local, averageRatioString}, (get({AverageRatio, '$class'})):toString(AverageRatio)),
            case (string:length(get({local, averageRatioString})) > 4) of
                true ->
                put({local, averageRatioString}, string:slice(get({local, averageRatioString}), 0, (4) - (0)));
                false -> ok
            end,
            (get({get({This, avgRatioJTextField}), '$class'})):setText(get({This, avgRatioJTextField}), get({local, averageRatioString})),
            (get({get({This, fudgeItJButton}), '$class'})):setEnabled(get({This, fudgeItJButton}), false),
            case (not (get({get({This, imagesRatioUtil}), '$class'})):isEqual(get({This, imagesRatioUtil}), TempBufferedImageArray, TotalImages)) of
                true ->
                case get({This, isImageFillIn}) of
                    true ->
                    (get({get({This, fudgeItJButton}), '$class'})):setEnabled(get({This, fudgeItJButton}), true);
                    false -> ok
                end;
                false -> ok
            end,
            (get({This, '$class'})):updateImage(This, TempBufferedImageArray)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "updateImage", E)
        end.

updateImageWithFudgedImages(This) ->
        try
            BufferedImageArray = (fun(Target_N69007) -> (get({Target_N69007, '$class'})):getBufferedImageArray(Target_N69007) end)((get({This, '$class'})):getImageProcessorInput(This)),
            TempBufferedImageArray = array:new(array:size(BufferedImageArray), {default, undefined}),
            lists:foreach(fun(Index) ->
                IndexedImageIcon = (fun(Target_N69150) -> (get({Target_N69150, '$class'})):getElementAt(Target_N69150, Index) end)((get({get({This, imageJList}), '$class'})):getModel(get({This, imageJList}))),
                BufferedImage = (fun(Target_N69231) -> (get({Target_N69231, '$class'})):createBufferedImage(Target_N69231, array:get((get({IndexedImageIcon, '$class'})):getId(IndexedImageIcon), BufferedImageArray), (fun(Target_N69284) -> (get({Target_N69284, '$class'})):getWidth(Target_N69284) end)((get({get({This, imageUnifierProperties}), '$class'})):getImageUnifierCell(get({This, imageUnifierProperties}))), (fun(Target_N69311) -> (get({Target_N69311, '$class'})):getHeight(Target_N69311) end)((get({get({This, imageUnifierProperties}), '$class'})):getImageUnifierCell(get({This, imageUnifierProperties}))), false) end)('ImageUtil':getInstance()),
                array:set(Index, BufferedImage, TempBufferedImageArray)
            end, lists:seq(0, array:size(BufferedImageArray) - 1)),
            TotalImages = ((get({get({This, imageUnifierProperties}), '$class'})):getRows(get({This, imageUnifierProperties})) * (get({get({This, imageUnifierProperties}), '$class'})):getColumns(get({This, imageUnifierProperties}))),
            AverageRatio = (get({get({This, imagesRatioUtil}), '$class'})):getAverage(get({This, imagesRatioUtil}), TempBufferedImageArray, TotalImages),
            FudgedBufferedImageArray = (get({get({This, imagesRatioUtil}), '$class'})):fudge(get({This, imagesRatioUtil}), TempBufferedImageArray, TotalImages, AverageRatio),
            (get({This, '$class'})):updateImage(This, FudgedBufferedImageArray)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "updateImageWithFudgedImages", E)
        end.

updateImage(This, TempBufferedImageArray) when (is_tuple(TempBufferedImageArray) orelse TempBufferedImageArray =:= undefined) ->
        put({This, result}, (fun(Target_N69857) -> (get({Target_N69857, '$class'})):getImage(Target_N69857, TempBufferedImageArray, get({This, imageUnifierProperties})) end)('ImageUnifierUtil':getInstance())),
        Image = 'ImageIcon':new(get({This, result})),
        Label = 'JLabel':new(Image),
        (fun(Target_N70025) -> (get({Target_N70025, '$class'})):add(Target_N70025, Label) end)((get({get({This, jScrollPane2}), '$class'})):getViewport(get({This, jScrollPane2}))),
        (get({This, '$class'})):updateUI(This);
updateImage(This, Argument1) ->
    'JPanel':updateImage(This, Argument1).

updateOnPropertiesChange(This) ->
        case (((((fun(Target_N70155) -> (get({Target_N70155, '$class'})):length(Target_N70155) end)((get({get({This, rowsJTextField}), '$class'})):getText(get({This, rowsJTextField}))) > 0) andalso ((fun(Target_N70191) -> (get({Target_N70191, '$class'})):length(Target_N70191) end)((get({get({This, columnsJTextField}), '$class'})):getText(get({This, columnsJTextField}))) > 0)) andalso ((fun(Target_N70228) -> (get({Target_N70228, '$class'})):length(Target_N70228) end)((get({get({This, cellWidthJTextField}), '$class'})):getText(get({This, cellWidthJTextField}))) > 0)) andalso ((fun(Target_N70265) -> (get({Target_N70265, '$class'})):length(Target_N70265) end)((get({get({This, cellHeightJTextField}), '$class'})):getText(get({This, cellHeightJTextField}))) > 0)) of
            true ->
            put({This, imageUnifierProperties}, 'ImageUnifierProperties':new()),
            (get({get({This, imageUnifierProperties}), '$class'})):setRows(get({This, imageUnifierProperties}), (get({get({This, rowsJTextField}), '$class'})):getText(get({This, rowsJTextField}))),
            (get({get({This, imageUnifierProperties}), '$class'})):setColumns(get({This, imageUnifierProperties}), (get({get({This, columnsJTextField}), '$class'})):getText(get({This, columnsJTextField}))),
            ImageUnifierCell = 'ImageUnifierCell':new((get({get({This, cellWidthJTextField}), '$class'})):getText(get({This, cellWidthJTextField})), (get({get({This, cellHeightJTextField}), '$class'})):getText(get({This, cellHeightJTextField}))),
            (get({get({This, imageUnifierProperties}), '$class'})):setImageUnifierCell(get({This, imageUnifierProperties}), ImageUnifierCell),
            CellRatio = ((float((get({ImageUnifierCell, '$class'})):getWidth(ImageUnifierCell)) / (get({ImageUnifierCell, '$class'})):getHeight(ImageUnifierCell))),
            put({local, cellRatioString}, (get({CellRatio, '$class'})):toString(CellRatio)),
            case (string:length(get({local, cellRatioString})) > 4) of
                true ->
                put({local, cellRatioString}, string:slice(get({local, cellRatioString}), 0, (4) - (0)));
                false -> ok
            end,
            (get({get({This, cellRatioJTextField}), '$class'})):setText(get({This, cellRatioJTextField}), get({local, cellRatioString})),
            (get({This, '$class'})):updateImage(This);
            false -> ok
        end.

initComponents(This) ->
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        put({This, jScrollPane1}, 'JScrollPane':new()),
        put({This, imageJList}, 'JList':new()),
        put({This, jScrollPane2}, 'JScrollPane':new()),
        put({This, jPanel1}, 'JPanel':new()),
        put({This, jButton1}, 'JButton':new()),
        put({This, upJButton}, 'JButton':new()),
        put({This, downJButton}, 'JButton':new()),
        put({This, fudgeItJButton}, 'JButton':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, columnsJTextField}, 'JTextField':new()),
        put({This, jLabel1}, 'JLabel':new()),
        put({This, rowsJTextField}, 'JTextField':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, cellWidthJTextField}, 'JTextField':new()),
        put({This, jLabel4}, 'JLabel':new()),
        put({This, cellHeightJTextField}, 'JTextField':new()),
        put({This, jLabel5}, 'JLabel':new()),
        put({This, cellRatioJTextField}, 'JTextField':new()),
        put({This, jLabel6}, 'JLabel':new()),
        put({This, avgRatioJTextField}, 'JTextField':new()),
        put({This, jButton2}, 'JButton':new()),
        put({This, jButtonOrder}, 'JButton':new()),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(500, 375)),
        (get({This, '$class'})):setPreferredSize(This, 'Dimension':new(0, 0)),
        (get({get({This, imageJList}), '$class'})):setMinimumSize(get({This, imageJList}), 'Dimension':new(50, 0)),
        (get({get({This, jScrollPane1}), '$class'})):setViewportView(get({This, jScrollPane1}), get({This, imageJList})),
        (get({get({This, jButton1}), '$class'})):setText(get({This, jButton1}), "Save"),
        (get({get({This, jButton1}), '$class'})):addActionListener(get({This, jButton1}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, upJButton}), '$class'})):setText(get({This, upJButton}), "Up"),
        (get({get({This, upJButton}), '$class'})):addActionListener(get({This, upJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, downJButton}), '$class'})):setText(get({This, downJButton}), "Down"),
        (get({get({This, downJButton}), '$class'})):addActionListener(get({This, downJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, fudgeItJButton}), '$class'})):setText(get({This, fudgeItJButton}), "Fudge It!"),
        (get({get({This, fudgeItJButton}), '$class'})):addActionListener(get({This, fudgeItJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Columns:"),
        (get({get({This, columnsJTextField}), '$class'})):setText(get({This, columnsJTextField}), get({CommonPhoneStrings, 'TWO'})),
        (get({get({This, columnsJTextField}), '$class'})):addActionListener(get({This, columnsJTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, columnsJTextField}), '$class'})):addPropertyChangeListener(get({This, columnsJTextField}), 'PropertyChangeListener':new() % Java anonymous class body: implement it as a module
%             ok % propertyChange
),
        (get({get({This, columnsJTextField}), '$class'})):addKeyListener(get({This, columnsJTextField}), 'KeyAdapter':new() % Java anonymous class body: implement it as a module
%             ok % keyPressed
%             ok % keyTyped
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Rows:"),
        (get({get({This, rowsJTextField}), '$class'})):setText(get({This, rowsJTextField}), get({CommonPhoneStrings, 'TWO'})),
        (get({get({This, rowsJTextField}), '$class'})):addActionListener(get({This, rowsJTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Cell Width:"),
        (get({get({This, cellWidthJTextField}), '$class'})):setText(get({This, cellWidthJTextField}), "200"),
        (get({get({This, cellWidthJTextField}), '$class'})):addActionListener(get({This, cellWidthJTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel4}), '$class'})):setText(get({This, jLabel4}), "Cell Height:"),
        (get({get({This, cellHeightJTextField}), '$class'})):setText(get({This, cellHeightJTextField}), "150"),
        (get({get({This, cellHeightJTextField}), '$class'})):addActionListener(get({This, cellHeightJTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel5}), '$class'})):setText(get({This, jLabel5}), "Cell Ratio:"),
        (get({get({This, cellRatioJTextField}), '$class'})):setEditable(get({This, cellRatioJTextField}), false),
        (get({get({This, jLabel6}), '$class'})):setText(get({This, jLabel6}), "Avg Image Ratio:"),
        (get({get({This, avgRatioJTextField}), '$class'})):setEditable(get({This, avgRatioJTextField}), false),
        (get({get({This, jButton2}), '$class'})):setText(get({This, jButton2}), get({get({This, commonStrings}), 'UPDATE'})),
        (get({get({This, jButton2}), '$class'})):addActionListener(get({This, jButton2}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jButtonOrder}), '$class'})):setText(get({This, jButtonOrder}), "Order"),
        (get({get({This, jButtonOrder}), '$class'})):addActionListener(get({This, jButtonOrder}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N73878) -> (get({Target_N73878, '$class'})):addGroup(Target_N73878, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N73954) -> (get({Target_N73954, '$class'})):addContainerGap(Target_N73954) end)((fun(Target_N73961) -> (get({Target_N73961, '$class'})):addGroup(Target_N73961, (fun(Target_N73994) -> (get({Target_N73994, '$class'})):addComponent(Target_N73994, get({This, jButtonOrder}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74001) -> (get({Target_N74001, '$class'})):addGroup(Target_N74001, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N75206) -> (get({Target_N75206, '$class'})):addGroup(Target_N75206, (fun(Target_N75358) -> (get({Target_N75358, '$class'})):addGroup(Target_N75358, (fun(Target_N75465) -> (get({Target_N75465, '$class'})):addGap(Target_N75465, 1, 1, 1) end)((fun(Target_N75472) -> (get({Target_N75472, '$class'})):addComponent(Target_N75472, get({This, columnsJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 102, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N75365) -> (get({Target_N75365, '$class'})):addComponent(Target_N75365, get({This, rowsJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 103, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N75213) -> (get({Target_N75213, '$class'})):addPreferredGap(Target_N75213, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75220) -> (get({Target_N75220, '$class'})):addGroup(Target_N75220, (fun(Target_N75245) -> (get({Target_N75245, '$class'})):addComponent(Target_N75245, get({This, jLabel1})) end)((fun(Target_N75252) -> (get({Target_N75252, '$class'})):addComponent(Target_N75252, get({This, jLabel2})) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((fun(Target_N74008) -> (get({Target_N74008, '$class'})):addComponent(Target_N74008, get({This, jButton2}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74015) -> (get({Target_N74015, '$class'})):addComponent(Target_N74015, get({This, cellWidthJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74022) -> (get({Target_N74022, '$class'})):addComponent(Target_N74022, get({This, cellHeightJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74029) -> (get({Target_N74029, '$class'})):addComponent(Target_N74029, get({This, jLabel5}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74036) -> (get({Target_N74036, '$class'})):addComponent(Target_N74036, get({This, cellRatioJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74043) -> (get({Target_N74043, '$class'})):addComponent(Target_N74043, get({This, jLabel6}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74050) -> (get({Target_N74050, '$class'})):addComponent(Target_N74050, get({This, avgRatioJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74057) -> (get({Target_N74057, '$class'})):addGroup(Target_N74057, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N74584) -> (get({Target_N74584, '$class'})):addPreferredGap(Target_N74584, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 96, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74591) -> (get({Target_N74591, '$class'})):addComponent(Target_N74591, get({This, jLabel4})) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N74064) -> (get({Target_N74064, '$class'})):addGroup(Target_N74064, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N74466) -> (get({Target_N74466, '$class'})):addPreferredGap(Target_N74466, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 99, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74473) -> (get({Target_N74473, '$class'})):addComponent(Target_N74473, get({This, jLabel3})) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((fun(Target_N74071) -> (get({Target_N74071, '$class'})):addComponent(Target_N74071, get({This, fudgeItJButton}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((fun(Target_N74078) -> (get({Target_N74078, '$class'})):addGroup(Target_N74078, (fun(Target_N74185) -> (get({Target_N74185, '$class'})):addComponent(Target_N74185, get({This, downJButton}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 70, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74192) -> (get({Target_N74192, '$class'})):addPreferredGap(Target_N74192, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 10, 'Short':'MAX_VALUE'()) end)((fun(Target_N74199) -> (get({Target_N74199, '$class'})):addComponent(Target_N74199, get({This, upJButton}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 71, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((fun(Target_N74085) -> (get({Target_N74085, '$class'})):addComponent(Target_N74085, get({This, jButton1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 151, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))))))))))))))) end)((fun(Target_N73968) -> (get({Target_N73968, '$class'})):addContainerGap(Target_N73968) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N75641) -> (get({Target_N75641, '$class'})):addGroup(Target_N75641, (fun(Target_N75693) -> (get({Target_N75693, '$class'})):addGap(Target_N75693, 66, 66, 66) end)((fun(Target_N75700) -> (get({Target_N75700, '$class'})):addComponent(Target_N75700, get({This, avgRatioJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75707) -> (get({Target_N75707, '$class'})):addPreferredGap(Target_N75707, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75714) -> (get({Target_N75714, '$class'})):addComponent(Target_N75714, get({This, jLabel6})) end)((fun(Target_N75721) -> (get({Target_N75721, '$class'})):addGap(Target_N75721, 7, 7, 7) end)((fun(Target_N75728) -> (get({Target_N75728, '$class'})):addComponent(Target_N75728, get({This, cellRatioJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75735) -> (get({Target_N75735, '$class'})):addPreferredGap(Target_N75735, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N75742) -> (get({Target_N75742, '$class'})):addComponent(Target_N75742, get({This, jLabel5})) end)((fun(Target_N75749) -> (get({Target_N75749, '$class'})):addPreferredGap(Target_N75749, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75756) -> (get({Target_N75756, '$class'})):addComponent(Target_N75756, get({This, jButton2})) end)((fun(Target_N75763) -> (get({Target_N75763, '$class'})):addPreferredGap(Target_N75763, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75770) -> (get({Target_N75770, '$class'})):addComponent(Target_N75770, get({This, cellHeightJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75777) -> (get({Target_N75777, '$class'})):addPreferredGap(Target_N75777, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75784) -> (get({Target_N75784, '$class'})):addComponent(Target_N75784, get({This, jLabel4})) end)((fun(Target_N75791) -> (get({Target_N75791, '$class'})):addPreferredGap(Target_N75791, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75798) -> (get({Target_N75798, '$class'})):addComponent(Target_N75798, get({This, cellWidthJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75805) -> (get({Target_N75805, '$class'})):addPreferredGap(Target_N75805, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75812) -> (get({Target_N75812, '$class'})):addComponent(Target_N75812, get({This, jLabel3})) end)((fun(Target_N75819) -> (get({Target_N75819, '$class'})):addPreferredGap(Target_N75819, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75826) -> (get({Target_N75826, '$class'})):addGroup(Target_N75826, (fun(Target_N76323) -> (get({Target_N76323, '$class'})):addComponent(Target_N76323, get({This, rowsJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N76330) -> (get({Target_N76330, '$class'})):addComponent(Target_N76330, get({This, jLabel1})) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75833) -> (get({Target_N75833, '$class'})):addPreferredGap(Target_N75833, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75840) -> (get({Target_N75840, '$class'})):addGroup(Target_N75840, (fun(Target_N76162) -> (get({Target_N76162, '$class'})):addComponent(Target_N76162, get({This, columnsJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N76169) -> (get({Target_N76169, '$class'})):addComponent(Target_N76169, get({This, jLabel2})) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75847) -> (get({Target_N75847, '$class'})):addPreferredGap(Target_N75847, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75854) -> (get({Target_N75854, '$class'})):addComponent(Target_N75854, get({This, fudgeItJButton})) end)((fun(Target_N75861) -> (get({Target_N75861, '$class'})):addPreferredGap(Target_N75861, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75868) -> (get({Target_N75868, '$class'})):addComponent(Target_N75868, get({This, jButtonOrder})) end)((fun(Target_N75875) -> (get({Target_N75875, '$class'})):addPreferredGap(Target_N75875, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75882) -> (get({Target_N75882, '$class'})):addGroup(Target_N75882, (fun(Target_N75969) -> (get({Target_N75969, '$class'})):addComponent(Target_N75969, get({This, downJButton})) end)((fun(Target_N75976) -> (get({Target_N75976, '$class'})):addComponent(Target_N75976, get({This, upJButton})) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N75889) -> (get({Target_N75889, '$class'})):addPreferredGap(Target_N75889, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N75896) -> (get({Target_N75896, '$class'})):addComponent(Target_N75896, get({This, jButton1})) end)((fun(Target_N75903) -> (get({Target_N75903, '$class'})):addContainerGap(Target_N75903) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))))))))))))))))))))))))))))))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N77138) -> (get({Target_N77138, '$class'})):addGroup(Target_N77138, (fun(Target_N77190) -> (get({Target_N77190, '$class'})):addComponent(Target_N77190, get({This, jScrollPane2}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 527, 'Short':'MAX_VALUE'()) end)((fun(Target_N77197) -> (get({Target_N77197, '$class'})):addPreferredGap(Target_N77197, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N77204) -> (get({Target_N77204, '$class'})):addComponent(Target_N77204, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N77211) -> (get({Target_N77211, '$class'})):addPreferredGap(Target_N77211, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N77218) -> (get({Target_N77218, '$class'})):addComponent(Target_N77218, get({This, jScrollPane1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 84, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N77478) -> (get({Target_N77478, '$class'})):addGroup(Target_N77478, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N77554) -> (get({Target_N77554, '$class'})):addContainerGap(Target_N77554) end)((fun(Target_N77561) -> (get({Target_N77561, '$class'})):addGroup(Target_N77561, (fun(Target_N77586) -> (get({Target_N77586, '$class'})):addComponent(Target_N77586, get({This, jScrollPane1}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 445, 'Short':'MAX_VALUE'()) end)((fun(Target_N77593) -> (get({Target_N77593, '$class'})):addComponent(Target_N77593, get({This, jScrollPane2}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 445, 'Short':'MAX_VALUE'()) end)((fun(Target_N77600) -> (get({Target_N77600, '$class'})):addComponent(Target_N77600, get({This, jPanel1}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), 0, 445, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

jButton2ActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateOnPropertiesChange(This).

columnsJTextFieldKeyPressed(This, Evt) ->
        ok.

columnsJTextFieldKeyTyped(This, Evt) ->
        ok.

columnsJTextFieldPropertyChange(This, Evt) ->
        ok.

fudgeItJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateImageWithFudgedImages(This).

cellHeightJTextFieldActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateOnPropertiesChange(This).

cellWidthJTextFieldActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateOnPropertiesChange(This).

columnsJTextFieldActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateOnPropertiesChange(This).

rowsJTextFieldActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateOnPropertiesChange(This).

jButton1ActionPerformed(This, Evt) ->
        try
            FileArray = (get({get({This, imageProcessorInput}), '$class'})):getFiles(get({This, imageProcessorInput})),
            File = array:get(0, FileArray),
            put({local, filePath}, (get({File, '$class'})):getAbsolutePath(File)),
            ExtensionIndex = allbinary_java:index_of(get({local, filePath}), get({get({This, imageStrings}), 'PNG_EXTENSION'})),
            put({local, filePath}, (fun(Target_N78802) -> (get({Target_N78802, '$class'})):toString(Target_N78802) end)((fun(Target_N78809) -> (get({Target_N78809, '$class'})):append(Target_N78809, get({get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N78816) -> (get({Target_N78816, '$class'})):append(Target_N78816, "_Unified") end)((fun(Target_N78823) -> (get({Target_N78823, '$class'})):appendint(Target_N78823, trunc((get({get({This, imageUnifierProperties}), '$class'})):getRows(get({This, imageUnifierProperties})))) end)((fun(Target_N78830) -> (get({Target_N78830, '$class'})):append(Target_N78830, "_By_") end)((fun(Target_N78837) -> (get({Target_N78837, '$class'})):appendint(Target_N78837, trunc((get({get({This, imageUnifierProperties}), '$class'})):getColumns(get({This, imageUnifierProperties})))) end)((fun(Target_N78844) -> (get({Target_N78844, '$class'})):append(Target_N78844, get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N78851) -> (get({Target_N78851, '$class'})):append(Target_N78851, string:slice(get({local, filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new()))))))))),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["New File Path: ", get({local, filePath})]), This, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            OutputFile = 'JavaFile':new(get({local, filePath})),
            (fun(Target_N79151) -> (get({Target_N79151, '$class'})):saveWithBatik(Target_N79151, 'FileWrapperUtil':wrapFile(OutputFile), get({This, result})) end)('ImagePersistanceUtil':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "jButton1ActionPerformed", E)
        end.

downJButtonActionPerformed(This, Evt) ->
        Index = (get({get({This, imageJList}), '$class'})):getSelectedIndex(get({This, imageJList})),
        DefaultListModel = (get({get({This, imageJList}), '$class'})):getModel(get({This, imageJList})),
        case ((Index >= 0) andalso ((Index + 1) < (get({DefaultListModel, '$class'})):size(DefaultListModel))) of
            true ->
            IndexedImageIcon = (get({DefaultListModel, '$class'})):remove(DefaultListModel, Index),
            (get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Index + 1)),
            (get({get({This, imageJList}), '$class'})):setSelectedIndex(get({This, imageJList}), (Index + 1)),
            (get({This, '$class'})):updateImage(This);
            false -> ok
        end.

upJButtonActionPerformed(This, Evt) ->
        Index = (get({get({This, imageJList}), '$class'})):getSelectedIndex(get({This, imageJList})),
        case (Index > 0) of
            true ->
            DefaultListModel = (get({get({This, imageJList}), '$class'})):getModel(get({This, imageJList})),
            IndexedImageIcon = (get({DefaultListModel, '$class'})):remove(DefaultListModel, Index),
            (get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Index - 1)),
            (get({get({This, imageJList}), '$class'})):setSelectedIndex(get({This, imageJList}), (Index - 1)),
            (get({This, '$class'})):updateImage(This);
            false -> ok
        end.

jButtonOrderActionPerformed(This, Evt) ->
        DefaultListModel = (get({get({This, imageJList}), '$class'})):getModel(get({This, imageJList})),
        Size = (get({DefaultListModel, '$class'})):size(DefaultListModel),
        Last = (Size - 1),
        lists:foreach(fun(Index) ->
            IndexedImageIcon = (get({DefaultListModel, '$class'})):remove(DefaultListModel, Last),
            (get({DefaultListModel, '$class'})):insertElementAt(DefaultListModel, IndexedImageIcon, (Last - Index))
        end, lists:seq(Last, 0, -1)),
        case (Size > 0) of
            true ->
            (get({get({This, imageJList}), '$class'})):setSelectedIndex(get({This, imageJList}), 0),
            (get({This, '$class'})):updateImage(This);
            false -> ok
        end.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput),
        (get({This, '$class'})):init(This).

