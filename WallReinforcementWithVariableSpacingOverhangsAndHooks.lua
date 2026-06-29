-- WallReinforcementWithVariableSpacingOverhangsAndHooks.lua
-- Армирование стены: переменный шаг поперечной арматуры, выпуски с отгибами и крюками, усиление торцов

function SetStyleParameterStates(parameters)
    local values = parameters:GetParameterValues()
    
    -- Начальная зона - наружный ряд
    local startOuterUseBend = values.TransverseStartZone.OuterUseBend
    parameters:GetParameter("TransverseStartZone", "OuterBendLength1"):SetVisible(startOuterUseBend)
    parameters:GetParameter("TransverseStartZone", "OuterBendLength2"):SetVisible(startOuterUseBend)
    parameters:GetParameter("TransverseStartZone", "OuterBendAngle"):SetVisible(startOuterUseBend)
    
    local startOuterUseHook = values.TransverseStartZone.OuterUseHook
    parameters:GetParameter("TransverseStartZone", "OuterHookAngle"):SetVisible(startOuterUseHook)
    parameters:GetParameter("TransverseStartZone", "OuterHookLength"):SetVisible(startOuterUseHook)
    parameters:GetParameter("TransverseStartZone", "OuterHookRotation"):SetVisible(startOuterUseHook)
    
    -- Начальная зона - внутренний ряд
    local startInnerUseBend = values.TransverseStartZone.InnerUseBend
    parameters:GetParameter("TransverseStartZone", "InnerBendLength1"):SetVisible(startInnerUseBend)
    parameters:GetParameter("TransverseStartZone", "InnerBendLength2"):SetVisible(startInnerUseBend)
    parameters:GetParameter("TransverseStartZone", "InnerBendAngle"):SetVisible(startInnerUseBend)
    
    local startInnerUseHook = values.TransverseStartZone.InnerUseHook
    parameters:GetParameter("TransverseStartZone", "InnerHookAngle"):SetVisible(startInnerUseHook)
    parameters:GetParameter("TransverseStartZone", "InnerHookLength"):SetVisible(startInnerUseHook)
    parameters:GetParameter("TransverseStartZone", "InnerHookRotation"):SetVisible(startInnerUseHook)
    
    -- Основная зона - наружный ряд
    local mainOuterUseBend = values.TransverseMainZone.OuterUseBend
    parameters:GetParameter("TransverseMainZone", "OuterBendLength1"):SetVisible(mainOuterUseBend)
    parameters:GetParameter("TransverseMainZone", "OuterBendLength2"):SetVisible(mainOuterUseBend)
    parameters:GetParameter("TransverseMainZone", "OuterBendAngle"):SetVisible(mainOuterUseBend)
    
    local mainOuterUseHook = values.TransverseMainZone.OuterUseHook
    parameters:GetParameter("TransverseMainZone", "OuterHookAngle"):SetVisible(mainOuterUseHook)
    parameters:GetParameter("TransverseMainZone", "OuterHookLength"):SetVisible(mainOuterUseHook)
    parameters:GetParameter("TransverseMainZone", "OuterHookRotation"):SetVisible(mainOuterUseHook)
    
    -- Основная зона - внутренний ряд
    local mainInnerUseBend = values.TransverseMainZone.InnerUseBend
    parameters:GetParameter("TransverseMainZone", "InnerBendLength1"):SetVisible(mainInnerUseBend)
    parameters:GetParameter("TransverseMainZone", "InnerBendLength2"):SetVisible(mainInnerUseBend)
    parameters:GetParameter("TransverseMainZone", "InnerBendAngle"):SetVisible(mainInnerUseBend)
    
    local mainInnerUseHook = values.TransverseMainZone.InnerUseHook
    parameters:GetParameter("TransverseMainZone", "InnerHookAngle"):SetVisible(mainInnerUseHook)
    parameters:GetParameter("TransverseMainZone", "InnerHookLength"):SetVisible(mainInnerUseHook)
    parameters:GetParameter("TransverseMainZone", "InnerHookRotation"):SetVisible(mainInnerUseHook)
    
    -- Конечная зона - наружный ряд
    local endOuterUseBend = values.TransverseEndZone.OuterUseBend
    parameters:GetParameter("TransverseEndZone", "OuterBendLength1"):SetVisible(endOuterUseBend)
    parameters:GetParameter("TransverseEndZone", "OuterBendLength2"):SetVisible(endOuterUseBend)
    parameters:GetParameter("TransverseEndZone", "OuterBendAngle"):SetVisible(endOuterUseBend)
    
    local endOuterUseHook = values.TransverseEndZone.OuterUseHook
    parameters:GetParameter("TransverseEndZone", "OuterHookAngle"):SetVisible(endOuterUseHook)
    parameters:GetParameter("TransverseEndZone", "OuterHookLength"):SetVisible(endOuterUseHook)
    parameters:GetParameter("TransverseEndZone", "OuterHookRotation"):SetVisible(endOuterUseHook)
    
    -- Конечная зона - внутренний ряд
    local endInnerUseBend = values.TransverseEndZone.InnerUseBend
    parameters:GetParameter("TransverseEndZone", "InnerBendLength1"):SetVisible(endInnerUseBend)
    parameters:GetParameter("TransverseEndZone", "InnerBendLength2"):SetVisible(endInnerUseBend)
    parameters:GetParameter("TransverseEndZone", "InnerBendAngle"):SetVisible(endInnerUseBend)
    
    local endInnerUseHook = values.TransverseEndZone.InnerUseHook
    parameters:GetParameter("TransverseEndZone", "InnerHookAngle"):SetVisible(endInnerUseHook)
    parameters:GetParameter("TransverseEndZone", "InnerHookLength"):SetVisible(endInnerUseHook)
    parameters:GetParameter("TransverseEndZone", "InnerHookRotation"):SetVisible(endInnerUseHook)
    
    -- Усиление торцов
    local useEdgeReinf = values.General.UseEdgeReinforcement
    parameters:GetParameterGroup("EdgeReinforcement"):SetVisible(useEdgeReinf)
    
    if useEdgeReinf then
        local leftUseHook = values.EdgeReinforcement.LeftUseHook
        parameters:GetParameter("EdgeReinforcement", "LeftHookLength"):SetVisible(leftUseHook)
        parameters:GetParameter("EdgeReinforcement", "LeftHookAngle"):SetVisible(leftUseHook)
        parameters:GetParameter("EdgeReinforcement", "LeftHookRotation"):SetVisible(leftUseHook)
        
        local rightUseHook = values.EdgeReinforcement.RightUseHook
        parameters:GetParameter("EdgeReinforcement", "RightHookLength"):SetVisible(rightUseHook)
        parameters:GetParameter("EdgeReinforcement", "RightHookAngle"):SetVisible(rightUseHook)
        parameters:GetParameter("EdgeReinforcement", "RightHookRotation"):SetVisible(rightUseHook)
    end
end

-- Создание ряда с защитой граней
function rebarRowParameters(group)
    local row = RebarRowParameters(group.RebarStyleId, RebarRowEdgeProtectionLayout(group.Step))
    if group.BendingFactor then
        row.BendingFactor = group.BendingFactor
    end
    return row
end

-- Применение выпусков к ряду (один набор параметров)
function applyOverhangToRow(row, zone, prefix)
    local overhangValues = { zone[prefix .. "TopOverhang1"], zone[prefix .. "TopOverhang2"] }
    local useBend = zone[prefix .. "UseBend"]
    local useHook = zone[prefix .. "UseHook"]
    local hookRotation = math.rad(zone[prefix .. "HookRotation"] or 0)
    
    local overhangParams
    
    if useBend then
        local bendLengths = { zone[prefix .. "BendLength1"], zone[prefix .. "BendLength2"] }
        local bendAngleRad = math.rad(zone[prefix .. "BendAngle"] or 0)
        
        local shapes = {}
        for i = 1, 2 do
            local segments = { RebarBendingSegment(math.pi / 2, bendLengths[i]) }
            shapes[i] = RebarOverhangShape(segments, bendAngleRad)
        end
        
        if useHook then
            local hook = RebarHookParameters(
                math.rad(zone[prefix .. "HookAngle"] or 180),
                zone[prefix .. "HookLength"] or 150,
                hookRotation
            )
            overhangParams = RebarOverhangParameters(overhangValues, shapes, hook)
        else
            overhangParams = RebarOverhangParameters(overhangValues, shapes)
        end
    else
        if useHook then
            local hook = RebarHookParameters(
                math.rad(zone[prefix .. "HookAngle"] or 180),
                zone[prefix .. "HookLength"] or 150,
                hookRotation
            )
            overhangParams = RebarOverhangParameters(overhangValues, hook)
        else
            overhangParams = RebarOverhangParameters(overhangValues)
        end
    end
    
    row.OverhangRules = { { ObjectSideSelector(WallSide.Top), overhangParams } }
end

-- Создание зонированного ряда для наружной сетки (Back)
function createZonedTransverseRowOuter(styleParameters)
    local startZone = styleParameters.TransverseStartZone
    local mainZone = styleParameters.TransverseMainZone
    local endZone = styleParameters.TransverseEndZone
    
    local startRow = rebarRowParameters(startZone)
    applyOverhangToRow(startRow, startZone, "Outer")
    
    local mainRow = rebarRowParameters(mainZone)
    applyOverhangToRow(mainRow, mainZone, "Outer")
    
    local endRow = rebarRowParameters(endZone)
    applyOverhangToRow(endRow, endZone, "Outer")
    
    local zonedRow = ZonedRebarRowParameters(mainRow)
    zonedRow.StartZones = { { startRow, startZone.ZoneSize } }
    zonedRow.EndZones = { { endRow, endZone.ZoneSize } }
    zonedRow.MinClearance = 25
    
    return zonedRow
end

-- Создание зонированного ряда для внутренней сетки (Front)
function createZonedTransverseRowInner(styleParameters)
    local startZone = styleParameters.TransverseStartZone
    local mainZone = styleParameters.TransverseMainZone
    local endZone = styleParameters.TransverseEndZone
    
    local startRow = rebarRowParameters(startZone)
    applyOverhangToRow(startRow, startZone, "Inner")
    
    local mainRow = rebarRowParameters(mainZone)
    applyOverhangToRow(mainRow, mainZone, "Inner")
    
    local endRow = rebarRowParameters(endZone)
    applyOverhangToRow(endRow, endZone, "Inner")
    
    local zonedRow = ZonedRebarRowParameters(mainRow)
    zonedRow.StartZones = { { startRow, startZone.ZoneSize } }
    zonedRow.EndZones = { { endRow, endZone.ZoneSize } }
    zonedRow.MinClearance = 25
    
    return zonedRow
end

-- Усиление торцов П-образными хомутами
function buildEdgeReinforcement(params)
    local detail = UShapedRebarParameters(params.RebarStyleId, 1, params.LegLength, params.LegLength)
    detail.BendingFactor = params.BendingFactor
    
    if params.LeftUseHook then
        detail.LeftHook = RebarHookParameters(
            math.rad(params.LeftHookAngle),
            params.LeftHookLength,
            math.rad(params.LeftHookRotation)
        )
    end
    if params.RightUseHook then
        detail.RightHook = RebarHookParameters(
            math.rad(params.RightHookAngle),
            params.RightHookLength,
            math.rad(params.RightHookRotation)
        )
    end
    
    local layout = EdgeReinforcementCenteredLayout(params.Step)
    local selectors = { ObjectSideSelector(WallSide.Left), ObjectSideSelector(WallSide.Right) }
    
    return EdgeReinforcementParameters(detail, layout, selectors)
end

-- Параметры сеток
function meshParameters(styleParameters)
    -- Продольная (горизонтальная) арматура
    local horizontalParams = rebarRowParameters(styleParameters.LongitudinalRebar)
    
    -- Поперечная (вертикальная) арматура с зонами
    local verticalParamsFront = createZonedTransverseRowInner(styleParameters)
    local verticalParamsBack = createZonedTransverseRowOuter(styleParameters)
    
    -- Передняя сетка (внутренняя)
    local frontMesh = ReinforcingMeshParameters(horizontalParams, verticalParamsFront)
    frontMesh.RowsOrder = ReinforcingMeshRowsOrder.TransverseInFront
    
    -- Задняя сетка (наружная)
    local backMesh = ReinforcingMeshParameters(horizontalParams, verticalParamsBack)
    
    -- С-образные фиксаторы
    local cShaped = CShapedRebarParameters(
        styleParameters.CShapedFixator.RebarStyleId,
        1,
        styleParameters.CShapedFixator.LegLength
    )
    cShaped.BendingFactor = 1.25
    
    local layout = ReinforcingMeshSupportsCellLayout(
        styleParameters.CShapedFixator.HorizontalStep,
        styleParameters.CShapedFixator.VerticalStep
    )
    if styleParameters.CShapedFixator.UseChessOrder then
        layout.Displacements = {1, 0}
    end
    
    local doubleMesh = DoubleReinforcingMeshParameters(frontMesh, backMesh)
    doubleMesh.Supports = ReinforcingMeshSupportsParameters(cShaped, layout)
    
    return doubleMesh
end

-- Основная функция армирования
function CreateObjectReinforcement(object, styleParameters)
    local clearCoverRules = {
        {ObjectSideSelector(WallSide.Front), styleParameters.ClearCover.ClearCoverInner},
        {ObjectSideSelector(WallSide.Back), styleParameters.ClearCover.ClearCoverOuter},
        {ObjectSideSelector(WallSide.Left), styleParameters.ClearCover.ClearCoverLeft},
        {ObjectSideSelector(WallSide.Right), styleParameters.ClearCover.ClearCoverRight},
        {ObjectSideSelector(WallSide.Top), styleParameters.ClearCover.ClearCoverTop},
        {ObjectSideSelector(WallSide.Bottom), styleParameters.ClearCover.ClearCoverBottom},
        {VoidingSelector(ModelObjectType.Window), styleParameters.ClearCover.ClearCoverOpenings},
        {VoidingSelector(ModelObjectType.Door), styleParameters.ClearCover.ClearCoverOpenings}
    }
    
    local meshParams = meshParameters(styleParameters)
    
    if styleParameters.General.UseEdgeReinforcement then
        return CreateDoubleReinforcingMeshInBaseLayer(
            object,
            clearCoverRules,
            meshParams,
            buildEdgeReinforcement(styleParameters.EdgeReinforcement)
        )
    end
    
    return CreateDoubleReinforcingMeshInBaseLayer(object, clearCoverRules, meshParams)
end