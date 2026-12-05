local function ArasakaBoot()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local player = Players.LocalPlayer
local Utils = { Name = "Utils", PerfMarks = {} }
local Core = {
    Name = "Core",
    Modules = {},
    States = {},
    Connections = {},
    Cleanups = {},
    Workers = {},
    WorkerGeneration = {},
    Config = {
        notifications = true, compactStatus = false,
        memPauseNotices = false, memPauseShop = false,
        memPauseDashboard = false, memPauseProcessPanel = false,
        memPauseHud = false,
    },
    MemAuditCounters = { noticesPoll = 0, shopQueries = 0, shopRebuilds = 0, watchedButtons = 0 },
    Version = "Premium Plus 5G Pro Max Ultra Deluxe Edition",
    StartedAt = os.clock(),
}
local UI = { Name = "UI" }
local ArasakaI18n = {
    Language = "pt", Active = false,
    Sources = setmetatable({}, {__mode = "k"}),
    Rendered = setmetatable({}, {__mode = "k"}),
    Connections = {},
}
local LANGUAGE_ORDER = {"pt", "en"}
local TRANSLATIONS = {
    en = {
        {"PULAR >", "SKIP >"},
        {"CHAT REMOTO TEMPORARIAMENTE DESATIVADO", "REMOTE CHAT TEMPORARILY DISABLED"},
        {"PREMIUM  /  PAINEL DE CONTROLE", "PREMIUM / CONTROL PANEL"},
        {"Nenhuma oferta disponível. Clique em ABRIR / ATUALIZAR LOJA MEDAL.", "No offers available. Click OPEN / REFRESH MEDAL SHOP."},
        {"AUTO COLETAR PASSE", "AUTO CLAIM PASS"},
        {"AUTO COMPRA", "AUTO BUY"},
        {"SEM IMAGEM", "NO IMAGE"},
        {"SELECIONADOS", "SELECTED"},
        {"SELECIONADO", "SELECTED"},
        {"LOJA", "SHOP"},
        {"PASSE", "PASS"},
        {"VENDA", "SELL"},
        {"EVOLUIR", "EVOLVE"},
        {"Pesquisar...", "Search..."},
        {"SALVAR & INICIAR FARM", "SAVE & START FARM"},
        {"MODO CONTROLADO", "CONTROLLED MODE"},
        {"CICLO CONTROLADOR", "CONTROL CYCLE"},
        {"TODOS", "ALL"},
        {"aguardando ativação", "waiting for activation"},
        {"aguardando spawn dos bosses selecionados", "waiting for selected bosses to spawn"},
        {"procurando bosses do evento", "searching for event bosses"},
        {"retornando ao farm sem cair", "returning to farm safely"},
        {"detectado: transição segura", "detected: safe transition"},
        {"desligado manualmente", "disabled manually"},
        {"desligue Auto Boss e Auto Quest antes de ativar Halloween", "disable Auto Boss and Auto Quest before enabling Halloween"},
        {"Imagens atualizadas a partir dos pets disponíveis no inventário.", "Images updated from pets in your inventory."},
        {"Evolução detectada; intervalo reiniciado.", "Evolution detected; interval reset."},
        {"Nenhuma evolução confirmada. Próxima verificação", "No evolution confirmed. Next check"},
        {"Venda solicitada", "Sale requested"},
        {"Falha ao solicitar venda", "Failed to request sale"},
        {"Abertura x10 solicitada", "Opening x10 requested"},
        {"Abertura falhou", "Opening failed"},
        {"Clique num item para selecionar", "Click an item to select it"},
        {"NÃO CONFIRMADO", "UNCONFIRMED"},
        {"ARASAKA // PAINEL DO SISTEMA", "ARASAKA // SYSTEM PANEL"},
        {"NOTIFICAÇÕES", "NOTIFICATIONS"},
        {"STATUS COMPACTO", "COMPACT STATUS"},
        {"TEMPO RESTANTE", "TIME REMAINING"},
        {"DANO BOSS", "BOSS DAMAGE"},
        {"VERSÃO TEMPORÁRIA // SEM KEY", "TEMPORARY VERSION // NO KEY"},
        {"PROCURAR MELHOR PING", "FIND BETTER PING"},
        {"USAR TODOS OS BOOSTS", "USE ALL BOOSTS"},
        {"GIRAR ROLETA", "SPIN WHEEL"},
        {"CONSTRUTO ATIVO", "CONSTRUCT ACTIVE"},
        {"CRISTAIS", "CRYSTALS"},
        {"ENCHANTAMENTOS", "ENCHANTMENTS"},
        {"INVENTÁRIO", "INVENTORY"},
        {"ALTURA", "HEIGHT"},
        {"Ilha Principal", "Main Island"},
        {"Muscle King Academia", "Muscle King Gym"},
        {"Legends Academia", "Legends Gym"},
        {"Jungle Academia", "Jungle Gym"},
        {"Infernal Academia", "Infernal Gym"},
        {"Mythical Academia", "Mythical Gym"},
